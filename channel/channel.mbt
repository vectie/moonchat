///|
/// Each store belongs to one principal. Only deliberately published
/// evidence goes here. Workspace paths and private agent journals stay out.
fn digest(text : String) -> String {
  @crypto.bytes_to_hex_string(@crypto.sha256(@utf8.encode(text)))
}

///|
fn check_id(id : String) -> Bool {
  id.length() == 64 && id.iter().all(c => c is ('a'..<='f' | '0'..<='9'))
}

///|
pub async fn read(root : String, id : String) -> Json {
  guard check_id(id) else { fail("Invalid message id") }
  let value = @json.parse(
    @fs.read_file(root + "/messages/" + id + ".json").text(),
    reject_duplicate_keys=true,
  )
  guard value is { "contract": "moonchat.channel.v1", "id": String(key), .. } &&
    key == id else {
    fail("Changed message identity")
  }
  value
}

///|
/// Stable sender-scoped idempotency. A retry must contain the same body,
/// audience, parent and source. Reply chains cannot cross rooms.
pub async fn publish(
  root : String,
  room : String,
  author : String,
  key : String,
  title : String,
  body : String,
  source : String,
  reply~ : String = "",
  alert~ : Bool = false,
) -> Json {
  guard room.length() is (1..<=64) &&
    author.length() is (1..<=96) &&
    title.length() is (1..<=240) &&
    body.length() is (1..<=16000) &&
    source.length() <= 256 &&
    key.length() is (1..<=256) else {
    fail("Invalid channel envelope")
  }
  let id = digest(([room, author, key] : Json).stringify())
  let thread = if reply == "" {
    id
  } else {
    guard read(root, reply)
      is { "room": String(other), "thread": String(t), .. } &&
      other == room &&
      reply != id else {
      fail("Unrelated thread")
    }
    t
  }
  let payload : Json = {
    "contract": "moonchat.channel.v1",
    "room": room,
    "id": id,
    "author": author,
    "title": title,
    "body": body,
    "source": source,
    "reply": reply,
    "thread": thread,
    "alert": alert,
  }
  let folder = root + "/messages"
  @fs.mkdir(folder, permission=0o700, recursive=true, allow_exist=true)
  let path = folder + "/" + id + ".json"
  if !@fs.exists(path) {
    guard payload is Object(raw) else { fail("Bad message") }
    let item = raw.copy()
    item["time"] = ToJson::to_json(@env.now().to_double())
    let tmp = path + ".new"
    let lock = @fs.open(
      root + "/write.lock",
      mode=ReadWrite,
      create_mode=OpenOrCreate,
    )
    defer lock.close()
    guard lock.try_lock(Exclusive) else { fail("Retry message") }
    if !@fs.exists(path) {
      @fs.write_file(tmp, Json::object(item).stringify(), permission=0o600)
      @fs.rename(tmp, path)
    }
  }
  let stored = read(root, id)
  guard stored is Object(saved) else { fail("Bad record") }
  let submitted = saved.copy()
  submitted.remove("time")
  guard Json::object(submitted) == payload else { fail("Conflicting replay") }
  stored
}

///|
pub async fn reply(
  root : String,
  parent : String,
  nonce : String,
  body : String,
) -> Json {
  guard read(root, parent)
    is {
      "room": String(room),
      "source": String(source),
      "title": String(title),
      ..
    } &&
    nonce.length() is (8..<=96) &&
    body.trim().length() is (1..<=1200) else {
    fail("Invalid reply")
  }
  publish(
    root,
    room,
    "owner",
    nonce,
    title,
    body.trim().to_owned(),
    source,
    reply=parent,
  )
}

///|
pub async fn timeline(root : String) -> Array[Json] {
  let folder = root + "/messages"
  if !@fs.exists(folder) {
    return []
  }
  let rows : Array[(Double, String, Json)] = []
  for file in @fs.readdir(folder) {
    if file.has_suffix(".json") && file.length() == 69 {
      let item = read(root, file[:64].to_owned())
      let t = match item {
        { "time": Number(t, ..), .. } => t
        { "time": String(ms), .. } => @json.from_json(@json.parse(ms))
        _ => fail("Missing timestamp")
      }
      rows.push((t, file, item))
    }
  }
  rows.sort_by((a, b) => {
    if a.0 == b.0 {
      a.1.compare(b.1)
    } else {
      a.0.compare(b.0)
    }
  })
  rows.map(row => row.2)
}
