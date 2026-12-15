///|
async fn main {
  guard @env.args() is [_, root, action] else {
    fail("Expected channel root and action")
  }
  let result = match action {
    "list" => Json::array(@bus.timeline(root))
    "sync" => sync_mirror(root)
    "ping" => {
      let key = @stdio.stdin.read_all().text().trim().to_owned()
      guard key.length() is (1..<=32) &&
        key.iter().all(c => c is ('0'..<='9' | 'a'..<='z' | '-')) else {
        fail("Expected a short test identifier on stdin")
      }
      @bus.publish(
        root,
        "town",
        "MoonChat",
        "ping-" + key,
        "公网收信测试",
        "这条消息从小镇经 kq.vectie.cc 送达。测试编号 " +
        key +
        "。",
        "moonchat.network." + key,
        alert=true,
      )
    }
    "reply" => {
      guard @json.parse(
          @stdio.stdin.read_all().text(),
          reject_duplicate_keys=true,
        )
        is {
          "parent": String(parent),
          "nonce": String(nonce),
          "body": String(text),
          ..
        } else {
        fail("Expected reply")
      }
      @bus.reply(root, parent, nonce, text)
    }
    _ => fail("Unknown channel command")
  }
  println(result.stringify())
}

///|
async fn sync_mirror(root : String) -> Json {
  @bus.mirror_sync(root, packet => {
    let result = @shell.Cmd(
      "/usr/bin/ssh",
      [
        "-T",
        "-o",
        "BatchMode=yes",
        "-o",
        "StrictHostKeyChecking=yes",
        "-o",
        "IdentitiesOnly=yes",
        "-o",
        "ConnectTimeout=8",
        "-i",
        root + "/publisher",
        "moonchat@81.70.90.158",
        "sync",
      ],
      stdin=Text(packet.stringify()),
    ).output(timeout_ms=30000, max_output_bytes=16777216)
    guard result.exit_code() == 0 else { fail("MoonChat mirror unavailable") }
    @json.parse(result.stdout(), reject_duplicate_keys=true)
  })
  { "synced": true }
}
