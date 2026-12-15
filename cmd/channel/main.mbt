///|
async fn main {
  guard @env.args() is [_, root, action] else {
    fail("Expected channel root and action")
  }
  let result = match action {
    "list" => Json::array(@bus.timeline(root))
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
