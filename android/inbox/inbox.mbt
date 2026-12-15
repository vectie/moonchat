///|
pub(all) struct Post {
  id : String
  room : String
  thread : String
  title : String
  body : String
  author : String
  source : String
  stamp : Double
  alert : Bool
}

///|
pub fn timeline(text : String) -> Array[Post] raise {
  guard @json.parse(text) is Array(raw) else { fail("invalid timeline") }
  let rows = []
  for row in raw {
    guard row
      is {
        "id": String(id),
        "room": String(room),
        "author": String(author),
        "title": String(title),
        "body": String(body),
        "thread": String(thread),
        "source": String(source),
        "time": time,
        "alert": alert,
        ..
      } else {
      fail("invalid record")
    }
    let stamp = match time {
      Number(n, ..) => n
      String(s) => @string.parse_double(s)
      _ => fail("timestamp")
    }
    guard stamp > 0 && stamp < 4102444800000.0 else {
      fail("timestamp out of range")
    }
    rows.push(Post::{
      id,
      room,
      author,
      title,
      body,
      thread,
      source,
      stamp,
      alert: alert is true,
    })
  }
  rows
}

///|
pub fn clock(stamp : Double) -> String {
  fn two(n : Int32) -> String {
    (if n < 10 { "0" } else { "" }) + n.to_string()
  }
  let min = (stamp / 60000.0).to_int() + 480
  let mut d = min / 1440
  let mut y = 1970
  fn leap(y : Int32) -> Bool {
    y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)
  }
  while d >= 365 {
    let n = if leap(y) { 366 } else { 365 }
    if d < n {
      break
    }
    d -= n
    y += 1
  }
  let mut m = 1
  for
    n in [
      31,
      if leap(y) {
        29
      } else {
        28
      },
      31,
      30,
      31,
      30,
      31,
      31,
      30,
      31,
      30,
      31,
    ] {
    if d < n {
      break
    }
    d -= n
    m += 1
  }
  two(m) + "-" + two(d + 1) + " " + two(min / 60 % 24) + ":" + two(min % 60)
}

///|
pub fn hex(bytes : Bytes) -> String {
  let out = StringBuilder()
  for b in bytes {
    if b < 16 {
      out.write_string("0")
    }
    out.write_string(b.to_string(radix=16))
  }
  out.to_string()
}

///|
pub let public_host : String = "kq.vectie.cc"

///|
pub fn private_host(host : String) -> Bool {
  let parts = host.split(".").collect()
  if parts.length() != 4 {
    return false
  }
  let digits = []
  for p in parts {
    if p.length() == 0 ||
      p.length() > 3 ||
      !p.iter().all(c => c is ('0'..<='9')) ||
      (p.length() > 1 && p.has_prefix("0")) {
      return false
    }
    let n = @string.parse_int(p) catch { _ => return false }
    if n > 255 {
      return false
    }
    digits.push(n)
  }
  digits[0] == 10 ||
  (digits[0] == 192 && digits[1] == 168) ||
  (digits[0] == 172 && digits[1] >= 16 && digits[1] <= 31)
}

///|
pub(all) enum Msg {
  Start
  Snooze
  Poll
  Back
  Settings
  Tab(String)
  Select(String)
  Evidence
  Refresh
  Edit(Int32)
  Edited(Int32, String)
  Connect
  Send
  Mute
  Scroll(Double)
  Response(Int32, Bytes)
}

///|
pub(all) enum Effect {
  Save(String, String)
  Cache(Bytes)
  Query(Int32, String, Bytes)
  Editor(Int32, String, String, Bool)
  Alarm(Int32)
  Notice(Int32, String)
  Permission
  Finish
}

///|
pub(all) struct Model {
  mut rows : Array[Post]
  mut host : String
  token : String
  mut pair : Bool
  mut setup : Bool
  mut code : String
  mut channel : String
  mut selected : String
  mut source : Bool
  mut offset : Double
  mut limit : Double
  mut warning : String
  mut busy : Bool
  mut watching : Bool
  mut retry_ms : Int32
  mut foreground : Bool
  mut pending : Bytes
  mut last : String
  options : Map[String, String]
}

///|
pub fn model(
  host : String,
  token : String,
  paired : Bool,
  cache : String,
  prefs : String,
) -> Model {
  let rows = timeline(cache) catch { _ => [] }
  let options : Map[String, String] = @json.from_json(@json.parse(prefs)) catch {
    _ => Map([])
  }
  {
    rows,
    host,
    token,
    pair: paired,
    setup: !paired,
    code: "",
    channel: "all",
    selected: "",
    source: false,
    offset: 0,
    limit: 0,
    warning: "",
    busy: false,
    watching: false,
    retry_ms: 2000,
    foreground: true,
    pending: b"",
    last: options.get("sync").unwrap_or(""),
    options,
  }
}

///|
fn Model::fetch(
  self : Model,
  ops : Array[Effect],
  tag : Int32,
  body : String,
) -> Unit {
  let public_net = self.host == public_host
  guard self.token.length() == 64 &&
    self.token.iter().all(c => c is ('0'..<='9' | 'a'..<='f')) &&
    (public_net || private_host(self.host)) else {
    self.warning = "请核对地址和设备标识"
    return
  }
  let prefix = if public_net { "/moonchat/v1" } else { "" }
  let first = match tag {
    1 => "POST " + prefix + "/pair"
    2 => "POST " + prefix + "/reply"
    4 => "GET " + prefix + "/watch"
    _ => "GET " + prefix + "/messages"
  }
  let auth = if tag == 1 {
    ""
  } else {
    "Authorization: Bearer " + self.token + "\r\n"
  }
  let data = first +
    " HTTP/1.1\r\nHost: " +
    self.host +
    (if public_net { "" } else { ":18643" }) +
    "\r\nConnection: close\r\n" +
    auth +
    (if tag == 4 {
      "X-MoonChat-Count: " + self.rows.length().to_string() + "\r\n"
    } else {
      ""
    }) +
    "Content-Type: application/json\r\nContent-Length: " +
    @utf8.encode(body).length().to_string() +
    "\r\n\r\n" +
    body
  let packet = @utf8.encode(data)
  if tag == 4 {
    self.watching = true
  } else {
    self.busy = true
    self.pending = packet
  }
  ops.push(Query(tag, self.host, packet))
}

///|
fn Model::subscribe(self : Model, ops : Array[Effect]) -> Unit {
  if self.host == public_host &&
    self.pair &&
    !self.setup &&
    !self.busy &&
    !self.watching {
    self.fetch(ops, 4, "")
  }
}

///|
fn Model::retry(self : Model, ops : Array[Effect]) -> Unit {
  if self.host == public_host && self.pair && !self.setup {
    ops.push(Alarm(self.retry_ms))
    self.retry_ms = (self.retry_ms * 2).min(60000)
  }
}

///|
/// A watch never owns the UI's request slot. During a concurrent reply or
/// refresh, the next snapshot will recheck the count before waiting again.
fn Model::wake(self : Model, ops : Array[Effect], raw : Bytes) -> Unit {
  self.watching = false
  guard self.pair && !self.setup && !self.busy else { return }
  if raw.has_prefix(b"HTTP/1.1 204 ") {
    self.retry_ms = 2000
    self.subscribe(ops)
  } else if raw.has_prefix(b"HTTP/1.1 200 ") || raw.has_prefix(b"HTTP/1.1 401 ") {
    self.fetch(ops, 3, "")
  } else {
    self.retry(ops)
  }
}

///|
fn Model::receive(
  self : Model,
  ops : Array[Effect],
  tag : Int32,
  raw : Bytes,
  now : Double,
) -> Unit {
  self.busy = false
  self.pending = b""
  let step = tag
  let text = @utf8.decode_lossy(raw)
  guard text.split_once("\r\n\r\n") is Some((headers, body)) else {
    self.warning = if self.setup {
      "无法连接，请检查地址"
    } else if step == 2 {
      "发送未确认，点发送重试"
    } else {
      "离线 · 显示上次同步的内容"
    }
    return
  }
  guard headers.has_prefix("HTTP/1.1 200 ") else {
    if headers.has_prefix("HTTP/1.1 40") {
      self.warning = "请检查配对码或重新配对"
      if headers.has_prefix("HTTP/1.1 401 ") {
        self.setup = true
        self.pair = false
        ops.push(Save("paired", "false"))
      }
    } else {
      self.warning = "同步失败，请重试"
    }
    return
  }
  self.warning = ""
  if step == 1 {
    self.pair = true
    self.setup = false
    self.code = ""
    ops.push(Save("paired", "true"))
    ops.push(Save("host", self.host))
    ops.push(Permission)
    self.fetch(ops, 3, "")
  } else if step == 2 {
    self.options.remove("draft." + self.selected)
    self.options.remove("nonce." + self.selected)
    self.fetch(ops, 3, "")
  } else {
    let next = timeline(body.to_owned()) catch {
      _ => {
        self.warning = "消息不完整，保留原记录"
        return
      }
    }
    let known = Set(self.rows.map(p => p.id))
    if !self.last.is_empty() || !self.rows.is_empty() {
      for p in next {
        if !known.contains(p.id) &&
          p.alert &&
          self.options.get("mute." + p.room) != Some("1") {
          ops.push(Notice(p.thread.hash().to_int(), p.title))
        }
      }
    }
    if !self.selected.is_empty() &&
      next.any(p => p.thread == self.selected && !known.contains(p.id)) {
      self.offset = 10000000
    }
    self.rows = next
    self.last = clock(now)
    self.options["sync"] = self.last
    ops.push(Cache(@utf8.encode(body.to_owned())))
    self.subscribe(ops)
  }
}

///|
pub fn Model::step(
  self : Model,
  msg : Msg,
  now : Double,
  nonce : String,
) -> Array[Effect] {
  let ops = []
  let thread = self.selected
  let draft = "draft." + thread
  match msg {
    Start | Poll => {
      if msg is Start {
        self.foreground = true
        self.retry_ms = 2000
      }
      if !self.busy && !self.setup && self.pair {
        self.fetch(ops, 3, "")
      }
    }
    Snooze => self.foreground = false
    Settings =>
      if !self.busy {
        self.setup = true
        self.warning = ""
      }
    Back =>
      if self.setup && self.pair {
        self.setup = false
        self.warning = ""
        self.host = self.options.get("host").unwrap_or(self.host)
        self.subscribe(ops)
      } else if !thread.is_empty() {
        self.selected = ""
        self.offset = 0
        self.source = false
      } else {
        ops.push(Finish)
      }
    Tab(key) => {
      self.channel = key
      self.offset = 0
    }
    Mute => {
      let key = "mute." + self.channel
      if self.options.contains(key) {
        self.options.remove(key)
      } else {
        self.options[key] = "1"
      }
    }
    Select(key) => {
      self.selected = key
      self.offset = if self.rows.filter(p => p.thread == key).length() > 1 {
        10000000
      } else {
        0
      }
      self.source = false
    }
    Evidence => self.source = !self.source
    Edit(0) =>
      if self.host != public_host {
        ops.push(Editor(0, "Mac 地址", self.host, false))
      }
    Edit(1) => ops.push(Editor(1, "一次性配对码", self.code, true))
    Edit(_) =>
      if !self.busy {
        ops.push(
          Editor(
            2,
            "追问或提出异议",
            self.options.get(draft).unwrap_or(""),
            false,
          ),
        )
      }
    Edited(0, s) =>
      if self.host != public_host && private_host(s.trim().to_owned()) {
        self.host = s.trim().to_owned()
      }
    Edited(1, s) => self.code = s.trim().to_owned()
    Edited(_, s) => {
      let value = s.trim().to_owned()
      if Some(value) != self.options.get(draft) {
        self.options.remove("nonce." + thread)
      }
      self.options[draft] = value
    }
    Connect =>
      if !self.busy {
        if !self.pair && self.code.length() != 12 {
          self.warning = "请核对 12 位配对码"
        } else {
          self.fetch(
            ops,
            1,
            ({ "code": self.code, "device": self.token } : Json).stringify(),
          )
        }
      }
    Refresh => if !self.busy { self.fetch(ops, 3, "") }
    Send =>
      if !self.busy && !thread.is_empty() {
        let body = self.options.get(draft).unwrap_or("")
        if body.length() is (1..<=1200) {
          let key = "nonce." + thread
          if !self.options.contains(key) {
            self.options[key] = nonce
          }
          self.fetch(
            ops,
            2,
            (
              { "parent": thread, "body": body, "nonce": self.options[key] } :
              Json).stringify(),
          )
        } else {
          self.warning = "请输入 1 至 1200 字"
        }
      }
    Scroll(dy) => self.offset = (self.offset + dy).clamp(min=0, max=self.limit)
    Response(4, bytes) => {
      self.wake(ops, bytes)
      return ops
    }
    Response(tag, bytes) => {
      self.receive(ops, tag, bytes, now)
      if !self.busy && !self.watching && !self.warning.is_empty() {
        self.retry(ops)
      }
    }
  }
  if !self.selected.is_empty() {
    for post in self.rows {
      if post.thread == self.selected {
        self.options["read." + post.thread] = post.id
      }
    }
  }
  if msg is (Edited(_, _) | Mute | Select(_) | Send | Response(_, _) | Back) {
    ops.push(Save("preferences", ToJson::to_json(self.options).stringify()))
  }
  if self.host != public_host && msg is (Start | Snooze | Poll | Connect) {
    ops.push(Alarm(if self.foreground { 45000 } else { 900000 }))
  }
  ops
}
