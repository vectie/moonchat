///|
async fn exercise(
  gate : Gate,
  route : String,
  device : String,
  body : String,
  trial~ : Gate? = None,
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
  gate.handle(stream, trial~)
}

///|
async test "optional trial pairing keeps the owner, replies and changes isolated" {
  let root = "/tmp/moonchat-trial-" + @env.now().to_string()
  let trial_root = root + "/trial"
  @fs.mkdir(trial_root, permission=0o700, recursive=true)
  defer @fs.rmdir(root, recursive=true)
  let owner : Gate = { root, reset: 0UL, attempts: 0, pairing: false, }
  let second : Gate = { ..owner, root: trial_root, }
  let trial = Some(second)
  let a = hash("owner")
  let b = hash("other")
  let c = hash("unpaired")
  @fs.write_file(root + "/device.sha", hash(a), permission=0o600)
  @fs.write_file(trial_root + "/pairing.txt", "onetimetoken", permission=0o600)
  let sample = @bus.publish(root, "town", "host", "a", "a", "private", "owner")
  guard sample is { "id": String(parent), .. } else { fail("post") }
  let request : Json = { "device": b, "code": "onetimetoken" }
  assert_eq(exercise(owner, "POST /pair", "", request.stringify()).0, 403)
  assert_true(@fs.exists(trial_root + "/pairing.txt"))
  assert_eq(
    exercise(owner, "POST /pair", "", request.stringify(), trial~).0,
    200,
  )
  assert_false(@fs.exists(trial_root + "/pairing.txt"))
  assert_eq(@fs.read_file(root + "/device.sha").text(), hash(a))
  let replay : Json = { "device": c, "code": "onetimetoken" }
  assert_eq(
    exercise(owner, "POST /pair", "", replay.stringify(), trial~).0,
    403,
  )
  assert_eq(exercise(owner, "GET /messages", c, "", trial~).0, 401)
  assert_eq(exercise(owner, "GET /messages", b, "", trial~), (200, "[]"))
  assert_eq(exercise(owner, "GET /messages", b, "").0, 401)
  let foreign : Json = {
    "parent": parent,
    "nonce": "cross-box",
    "body": "reply",
  }
  let rejected = try
    exercise(owner, "POST /reply", b, foreign.stringify(), trial~).0 != 200
  catch {
    _ => true
  }
  assert_true(rejected)
  let packet = "GET /watch HTTP/1.1\r\nAuthorization: Bearer " +
    b +
    "\r\nX-MoonChat-Count: 0\r\n\r\n"
  let stream = @io.MemoryReader(writer => writer.write(packet))
  defer stream.close()
  @async.with_task_group(group => {
    group.spawn_bg(() => {
      @async.sleep(100)
      ignore(
        @bus.publish(trial_root, "town", "host", "b", "b", "test", "trial"),
      )
    })
    assert_eq(
      @async.with_timeout(2500, () => owner.handle(stream, trial~)),
      (200, "{}"),
    )
    assert_eq(
      @json.parse(exercise(owner, "GET /messages", b, "", trial~).1),
      Json::array(@bus.timeline(trial_root)),
    )
  })
  assert_eq(
    @json.parse(exercise(owner, "GET /messages", a, "", trial~).1),
    Json::array([sample]),
  )
  @fs.remove(trial_root + "/device.sha")
  assert_eq(exercise(owner, "GET /messages", b, "", trial~).0, 401)
  assert_eq(exercise(owner, "GET /messages", a, "", trial~).0, 200)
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
