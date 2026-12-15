///|
/// Exchange immutable channel envelopes over the publisher's authenticated SSH
/// session. Never import workspace files, paths, identity or review receipts.
fn message_id(item : Json) -> String raise {
  guard item is { "contract": "moonchat.channel.v1", "id": String(id), .. } &&
    check_id(id) else {
    fail("Invalid mirror message")
  }
  id
}

///|
async fn install(root : String, item : Json, inbound~ : Bool) -> Unit {
  let id = message_id(item)
  guard item
    is {
      "room": String(room),
      "author": String(author),
      "thread": String(thread),
      "title": String(title),
      "body": String(body),
      "reply": String(parent),
      "source": String(source),
      "time": stamp,
      "alert": alert,
      ..
    } &&
    check_id(thread) &&
    (parent == "" || check_id(parent)) &&
    alert is (true | false) else {
    fail("Incomplete mirror message")
  }
  let time : Double = match stamp {
    Number(n, ..) => n
    String(s) => @json.from_json(@json.parse(s))
    _ => fail("Missing timestamp")
  }
  guard time > 0 && time < 4102444800000.0 else { fail("Invalid time") }
  // The phone can contribute only a reply to a message already on this Mac.
  if inbound {
    guard author == "owner" &&
      alert is false &&
      parent != id &&
      body.trim().length() > 0 &&
      body.length() <= 1200 &&
      item is Object(obj) &&
      obj.length() == 11 &&
      read(root, parent)
      is {
        "room": String(r),
        "thread": String(t),
        "title": String(subject),
        "source": String(receipt),
        ..
      } &&
      r == room &&
      t == thread &&
      subject == title &&
      receipt == source else {
      fail("Unrelated reply")
    }
  }
  let folder = root + "/messages"
  @fs.mkdir(folder, permission=0o700, recursive=true, allow_exist=true)
  let path = folder + "/" + id + ".json"
  let lock = @fs.open(
    root + "/write.lock",
    mode=ReadWrite,
    create_mode=OpenOrCreate,
  )
  defer lock.close()
  guard lock.try_lock(Exclusive) else { fail("Retry sync") }
  if @fs.exists(path) {
    guard read(root, id) == item else { fail("Conflicting mirror message") }
  } else {
    @fs.write_file(path + ".new", item.stringify(), permission=0o600)
    @fs.rename(path + ".new", path)
  }
}

///|
/// Server half. The forced command has no access to the phone's identity API.
pub async fn mirror_exchange(root : String, input : Json) -> Json {
  guard input is { "known": Array(ids), "upload": Array(items), .. } else {
    fail("Expected sync packet")
  }
  let known : Set[String] = Set([])
  for value in ids {
    guard value is String(id) && check_id(id) else { fail("Invalid inventory") }
    known.insert(id)
  }
  for item in items {
    guard known.contains(message_id(item)) else { fail("Unexpected upload") }
    install(root, item, inbound=false)
  }
  let replies : Array[Json] = []
  for item in timeline(root) {
    let id = message_id(item)
    if !known.contains(id) && item is { "author": "owner", .. } {
      replies.push(item)
    }
    known.remove(id)
  }
  { "replies": replies, "missing": !known.is_empty() }
}

///|
/// Rebuild a lost server replica automatically. A dropped ACK replays the same
/// envelopes and preserves the original timestamps and owner reply IDs.
pub async fn mirror_sync(
  root : String,
  transport : async (Json) -> Json,
) -> Unit {
  let checkpoint = root + "/mirror.ids"
  let ids : Array[String] = if @fs.exists(checkpoint) {
    @json.from_json(@json.parse(@fs.read_file(checkpoint).text()))
  } else {
    []
  }
  let acked = Set(ids)
  let rows = timeline(root)
  let known = []
  let upload = []
  for item in rows {
    let id = message_id(item)
    known.push(id)
    if !acked.contains(id) {
      upload.push(item)
    }
  }
  let inventory = ToJson::to_json(known)
  let first = transport({ "known": inventory, "upload": upload })
  let result = if first is { "missing": true, .. } {
    transport({ "known": inventory, "upload": rows })
  } else {
    first
  }
  guard result is { "missing": false, "replies": Array(replies), .. } else {
    fail("Incomplete sync")
  }
  for item in replies {
    install(root, item, inbound=true)
  }
  if known != ids || !@fs.exists(checkpoint) {
    @fs.write_file(checkpoint + ".new", inventory.stringify(), permission=0o600)
    @fs.rename(checkpoint + ".new", checkpoint)
  }
}
