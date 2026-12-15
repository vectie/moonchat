///|
priv struct Gate {
  root : String
  mut reset : UInt64
  mut attempts : Int32
  mut pairing : Bool
}

///|
fn private_address(address : String) -> Bool {
  if address == "127.0.0.1" ||
    address.has_prefix("10.") ||
    address.has_prefix("192.168.") {
    return true
  }
  for n in 16..<=31 {
    if address.has_prefix("172." + n.to_string() + ".") {
      return true
    }
  }
  false
}

///|
fn hash(text : String) -> String {
  @crypto.bytes_to_hex_string(@crypto.sha256(@utf8.encode(text)))
}

///|
fn same(a : String, b : String) -> Bool {
  if a.length() != 64 || b.length() != 64 {
    return false
  }
  let mut diff = 0
  for i in 0..<64 {
    diff = diff.lor(a[i].to_int().lxor(b[i].to_int()))
  }
  diff == 0
}

///|
async fn Gate::authorized(g : Gate, device : String) -> Bool {
  let path = g.root + "/device.sha"
  device.length() == 64 &&
  device.iter().all(c => c is ('0'..<='9' | 'a'..<='f')) &&
  @fs.exists(path) &&
  same(hash(device), @fs.read_file(path).text().trim().to_owned())
}

///|
async fn Gate::claim(g : Gate, raw : String) -> Bool {
  guard @json.parse(raw, reject_duplicate_keys=true)
    is { "code": String(code), "device": String(device), .. } &&
    device.length() == 64 &&
    device.iter().all(c => c is ('0'..<='9' | 'a'..<='f')) &&
    !g.pairing else {
    return false
  }
  g.pairing = true
  defer {
    g.pairing = false
  }
  let ticket = g.root + "/pairing.txt"
  let paired = g.root + "/device.sha"
  if @fs.exists(paired) {
    return g.authorized(device)
  }
  if @env.now() >= g.reset {
    g.reset = @env.now() + 60000UL
    g.attempts = 0
  }
  g.attempts += 1
  guard g.attempts <= 6 &&
    @fs.exists(ticket) &&
    same(hash(code), hash(@fs.read_file(ticket).text().trim().to_owned())) else {
    return false
  }
  @fs.write_file(paired, hash(device), permission=0o600, create_mode=CreateNew)
  @fs.remove(ticket)
  true
}

///|
/// The mirror only appends envelopes. Subscribe before counting so a delivery
/// between the initial fetch and this request is also signalled.
async fn changed(root : String, count : Int32, wait_ms : Int32) -> Bool {
  let path = root + "/messages"
  @fs.mkdir(path, permission=0o700, recursive=true, allow_exist=true)
  let watcher = @fs.Watcher(path, ignored_paths=p => !p.has_suffix(".json"))
  defer watcher.close()
  let signal = @async.with_timeout_opt(wait_ms, () => {
    while @fs.readdir(path)
          .filter(p => p.length() == 69 && p.has_suffix(".json"))
          .length() ==
          count {
      watcher.wait_any()
    }
  })
  signal is Some(_)
}

///|
async fn Gate::handle(
  g : Gate,
  stream : &@io.Reader,
  trial~ : Gate? = None,
) -> (Int32, String) {
  let mut data = b""
  while data.find(b"\r\n\r\n") is None {
    guard data.length() < 8192 && stream.read_some(max_len=4096) is Some(chunk) else {
      return (400, "{}")
    }
    data = data + chunk
  }
  let end = data.find(b"\r\n\r\n").unwrap()
  let header = @utf8.decode(data[:end])
  let lines = header.split("\r\n").collect()
  let route = lines[0]
  let fields : Map[String, String] = Map([])
  for line in lines[1:] {
    guard line.split_once(":") is Some((k, v)) else { return (400, "{}") }
    let key = k.to_owned().to_lower()
    guard !fields.contains(key) && key != "transfer-encoding" else {
      return (400, "{}")
    }
    fields[key] = v.trim().to_owned()
  }
  let size = @string.parse_int(fields.get("content-length").unwrap_or("0"))
  guard size is (0..<=6000) else { return (413, "{}") }
  let pair = route == "POST /pair HTTP/1.1"
  // Select a store only by proof of possession. A trial phone never reads
  // the owner's timeline, including through the count and reply endpoints.
  let root = if pair {
    g.root
  } else {
    guard fields.get("authorization") is Some(auth) &&
      auth.has_prefix("Bearer ") else {
      return (401, "{}")
    }
    let device = auth[7:].to_owned()
    if g.authorized(device) {
      g.root
    } else if trial is Some(other) && other.authorized(device) {
      other.root
    } else {
      return (401, "{}")
    }
  }
  let mut body = data[end + 4:].to_owned()
  if body.length() < size {
    body = body + stream.read_exactly(size - body.length())
  }
  guard body.length() == size else { return (400, "{}") }
  if pair {
    let payload = @utf8.decode(body)
    if g.claim(payload) || (trial is Some(other) && other.claim(payload)) {
      return (200, "{}")
    }
    return (403, "{}")
  }
  if route == "GET /messages HTTP/1.1" {
    return (200, Json::array(@bus.timeline(root)).stringify())
  }
  if route == "GET /watch HTTP/1.1" {
    guard fields.get("x-moonchat-count") is Some(raw) &&
      raw.length() is (1..<=9) &&
      raw.iter().all(c => c is ('0'..<='9')) else {
      return (400, "{}")
    }
    // Never deliver content on a held connection. The subsequent read must
    // pass the current device check, even if the pairing changed mid-wait.
    if changed(root, @string.parse_int(raw), 50000) {
      return (200, "{}")
    }
    return (204, "")
  }
  if route == "POST /reply HTTP/1.1" {
    guard @json.parse(@utf8.decode(body), reject_duplicate_keys=true)
      is {
        "parent": String(parent),
        "nonce": String(nonce),
        "body": String(text),
        ..
      } else {
      return (400, "{}")
    }
    return (200, @bus.reply(root, parent, nonce, text).stringify())
  }
  (404, "{}")
}

///|
async fn serve(
  g : Gate,
  reader : &@io.Reader,
  writer : &@io.Writer,
  trial~ : Gate? = None,
) -> Unit {
  let (status, payload) = g.handle(reader, trial~) catch { _ => (400, "{}") }
  let size = @utf8.encode(payload).length()
  let phrase = match status {
    200 => "OK"
    204 => "No Content"
    _ => "Rejected"
  }
  let length = if status == 204 {
    ""
  } else {
    "Content-Length: " + size.to_string() + "\r\n"
  }
  writer.write(
    "HTTP/1.1 " +
    status.to_string() +
    " " +
    phrase +
    "\r\nConnection: close\r\nCache-Control: no-store\r\nContent-Type: application/json\r\n" +
    length +
    "\r\n" +
    payload,
  )
}

///|
async fn listen(
  g : Gate,
  address : String,
  port : String,
  edge~ : Bool = false,
  trial~ : Gate? = None,
) -> Unit {
  let addr = @socket.Addr::parse(address + ":" + port)
  guard private_address(address) &&
    !addr.is_ipv6() &&
    (!edge || address == "127.0.0.1") else {
    fail("A private IPv4 address is required")
  }
  let server = @socket.TcpServer(addr, reuse_addr=true)
  defer server.close()
  server.run_forever(max_connections=6, allow_failure=true, (socket, from) => {
    defer socket.close()
    guard from.to_string().split_once(":") is Some((ip, _)) &&
      private_address(ip.to_owned()) else {
      return
    }
    @async.with_timeout(if edge { 56000 } else { 12000 }, () => {
      if edge {
        serve(g, socket, socket, trial~)
        return
      }
      let stream = @tls.Tls::server(
        socket,
        private_key_file=g.root + "/tls.key",
        private_key_type=PEM,
        certificate_file=g.root + "/tls.crt",
        certificate_type=PEM,
      )
      defer stream.close()
      serve(g, stream, stream)
      stream.shutdown()
    })
  })
}

///|
async fn main {
  if @env.args() is [_, root, "--sync"] && root.has_prefix("/") {
    let input = @json.parse(
      @stdio.stdin.read_all().text(),
      reject_duplicate_keys=true,
    )
    println(@bus.mirror_exchange(root, input).stringify())
    return
  }
  if @env.args() is [_, root, "--edge", .. options] && root.has_prefix("/") {
    guard @fs.exists(root + "/device.sha") || @fs.exists(root + "/pairing.txt") else {
      fail("Provision the paired device digest or a single-use ticket first")
    }
    let gate : Gate = { root, reset: 0UL, attempts: 0, pairing: false, }
    let trial : Gate? = match options {
      [] => None
      ["--trial"] => {
        let folder = root + "/trial"
        guard @fs.exists(root + "/device.sha") &&
          (
            @fs.exists(folder + "/pairing.txt") ||
            @fs.exists(folder + "/device.sha")
          ) else {
          fail("Pair the owner and provision a separate trial inbox first")
        }
        Some({ root: folder, reset: 0UL, attempts: 0, pairing: false, })
      }
      _ => fail("Expected --edge [--trial]")
    }
    listen(gate, "127.0.0.1", "18644", edge=true, trial~)
    return
  }
  guard @env.args() is [_, root, port, .. addresses] &&
    !addresses.is_empty() &&
    root.has_prefix("/") else {
    fail("relay <root> <port> <private IPv4> ...")
  }
  let gate : Gate = { root, reset: 0UL, attempts: 0, pairing: false, }
  let ticket = root + "/pairing.txt"
  if !@fs.exists(root + "/device.sha") && !@fs.exists(ticket) {
    let rng = @fs.open("/dev/urandom", mode=ReadOnly)
    defer rng.close()
    @fs.write_file(
      ticket,
      @crypto.bytes_to_hex_string(rng.read_exactly(6)) + "\n",
      permission=0o600,
      create_mode=CreateNew,
    )
  }
  @async.with_task_group(group => {
    for address in addresses {
      group.spawn_bg(() => listen(gate, address, port))
    }
  })
}
