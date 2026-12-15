///|
async fn exercise(
  gate : Gate,
  route : String,
  device : String,
  body : String,
) -> (Int32, String) {
  let data = route +
    " HTTP/1.1\r\nHost: localhost\r\n" +
    (if device == "" { "" } else { "Authorization: Bearer " + device + "\r\n" }) +
    "Content-Length: " +
    @utf8.encode(body).length().to_string() +
    "\r\nConnection: close\r\n\r\n" +
    body
  let stream = @io.MemoryReader(writer => writer.write(data))
  defer stream.close()
  gate.handle(stream)
}

///|
async test "edge authenticates the original device across a restart and replays only its reply" {
  let root = "/tmp/moonchat-edge-" + @env.now().to_string()
  let post = @bus.publish(
    root, "town", "MoonTown", "test", "话题", "消息", "ref",
  )
  guard post is { "id": String(parent), .. } else { fail("No parent") }
  let token = hash("paired device fixture")
  @fs.write_file(root + "/device.sha", hash(token), permission=0o600)
  let gate : Gate = { root, reset: 0UL, attempts: 0, pairing: false, }
  assert_eq(exercise(gate, "GET /messages", "", ""), (401, "{}"))
  let other = hash("another device")
  let fake : Json = { "device": other, "code": "000000000000" }
  assert_eq(exercise(gate, "POST /pair", "", fake.stringify()), (403, "{}"))
  let reply : Json = {
    "parent": parent,
    "body": "收到？",
    "nonce": "nonce-001",
  }
  assert_eq(
    exercise(gate, "POST /reply", other, reply.stringify()),
    (401, "{}"),
  )
  let accepted = exercise(gate, "POST /reply", token, reply.stringify())
  assert_eq(accepted.0, 200)
  let after : Gate = { root, reset: 0UL, attempts: 0, pairing: false, }
  assert_eq(exercise(after, "POST /reply", token, reply.stringify()), accepted)
  let (status, data) = exercise(after, "GET /messages", token, "")
  assert_eq(status, 200)
  assert_true(@json.parse(data) is [_, _])
  assert_true(
    @json.parse(accepted.1) is { "author": "owner", "body": "收到？", .. },
  )
  @fs.rmdir(root, recursive=true)
}

///|
async test "wake only for a new envelope and close idle waits, including an upload before subscribing" {
  let root = "/tmp/moonchat-watch-" + @env.now().to_string()
  @fs.mkdir(root, permission=0o700)
  defer @fs.rmdir(root, recursive=true)
  let gate : Gate = { root, reset: 0UL, attempts: 0, pairing: false, }
  assert_eq(exercise(gate, "GET /watch", "", ""), (401, "{}"))
  let token = hash("watch fixture")
  @fs.write_file(root + "/device.sha", hash(token), permission=0o600)
  assert_eq(exercise(gate, "GET /watch", token, ""), (400, "{}"))
  assert_false(changed(root, 0, 60))
  @async.with_task_group(group => {
    group.spawn_bg(() => {
      @async.sleep(100)
      ignore(
        @bus.publish(
          root, "lab", "test", "one", "hello", "from mirror", "fixture",
        ),
      )
    })
    assert_true(changed(root, 0, 2500))
  })
  let request = "GET /watch HTTP/1.1\r\nAuthorization: Bearer " +
    token +
    "\r\nX-MoonChat-Count: 0\r\n\r\n"
  let stream = @io.MemoryReader(writer => writer.write(request))
  defer stream.close()
  assert_eq(@async.with_timeout(500, () => gate.handle(stream)), (200, "{}"))
  assert_false(changed(root, 1, 60))
}
