///|
test "bounded LAN host, legacy timestamps, silent first sync and no notification on a retry" {
  assert_true(private_host("192.168.1.10"))
  assert_false(private_host("192.168.1.10\nHost: fake"))
  assert_false(private_host("172.32.4.1"))
  assert_false(private_host("10.555.1.1"))
  assert_eq(hex(b"\x00\x41\xaf"), "0041af")
  let state = model("192.168.0.2", hex(Bytes::make(32, 4)), true, "[]", "{}")
  fn packet(id : String, t : Json) -> Bytes {
    let items : Json = [
      {
        "room": "lab",
        "id": id,
        "thread": id,
        "alert": true,
        "time": t,
        "body": "研究讨论",
        "source": "s",
        "title": "假说",
        "author": "A",
      },
    ]
    @utf8.encode("HTTP/1.1 200 OK\r\n\r\n" + items.stringify())
  }
  let first = packet("a", "1797327832916")
  let second = packet("b", 1797327834000)
  assert_false(
    state
    .step(Response(3, first), 1797327832916, "")
    .any(op => op is Notice(_, _)),
  )
  assert_eq(state.rows[0].stamp, 1797327832916.0)
  assert_eq(clock(state.rows[0].stamp), "12-15 17:43")
  assert_true(
    state
    .step(Response(3, second), 1797327834000, "")
    .any(op => op is Notice(_, _)),
  )
  assert_false(
    state
    .step(Response(3, second), 1797327834000, "")
    .any(op => op is Notice(_, _)),
  )
  ignore(state.step(Response(3, b""), 0, ""))
  assert_eq(state.rows[0].body, "研究讨论")
}

///|
test "retry retains identity and draft, success clears both" {
  let state = model("10.0.1.5", hex(Bytes::make(32, 4)), true, "[]", "{}")
  ignore(state.step(Select("id"), 0, ""))
  ignore(state.step(Edited(2, "再确认一下"), 0, ""))
  ignore(state.step(Send, 0, "first"))
  let request = state.pending
  ignore(state.step(Response(2, b""), 0, ""))
  ignore(state.step(Send, 0, "second"))
  assert_eq(state.pending, request)
  ignore(state.step(Response(2, b"HTTP/1.1 200 OK\r\n\r\n{}"), 0, ""))
  assert_false(state.options.contains("draft.id"))
  assert_false(state.options.contains("nonce.id"))
}

///|
test "public build connects directly, keeps pairing offline and never forwards to loopback" {
  let state = model(public_host, hex(Bytes::make(32, 3)), true, "[]", "{}")
  let effects = state.step(Start, 0, "")
  assert_true(
    effects.any(op => {
      op is Query(3, "kq.vectie.cc", payload) &&
      @utf8.decode_lossy(payload).has_prefix(
        "GET /moonchat/v1/messages HTTP/1.1\r\nHost: kq.vectie.cc\r\n",
      )
    }),
  )
  assert_false(effects.any(op => op is Query(_, "127.0.0.1", _)))
  let retry = state.step(Response(3, b""), 0, "")
  assert_false(retry.any(op => op is Query(_, _, _)))
  assert_false(state.busy)
  assert_true(state.pair)
  ignore(state.step(Edited(0, "192.168.1.1"), 0, ""))
  assert_eq(state.host, public_host)
  ignore(state.step(Select("thread"), 0, ""))
  ignore(state.step(Edited(2, "追问"), 0, ""))
  let send = state.step(Send, 0, "first-nonce")
  assert_true(
    send.any(op => {
      op is Query(2, "kq.vectie.cc", raw) &&
      @utf8.decode_lossy(raw).has_prefix("POST /moonchat/v1/reply HTTP/1.1\r\n")
    }),
  )
  let forged = model(
    "kq.vectie.cc.attacker.test",
    state.token,
    true,
    "[]",
    "{}",
  )
  assert_false(forged.step(Start, 0, "").any(op => op is Query(_, _, _)))
}

///|
test "public pairing uses only the ticket until authenticated" {
  let state = model(public_host, hex(Bytes::make(32, 6)), false, "[]", "{}")
  ignore(state.step(Edited(1, "1234567890ab"), 0, ""))
  assert_true(
    state
    .step(Connect, 0, "")
    .any(op => {
      op is Query(1, "kq.vectie.cc", data) &&
      @utf8.decode_lossy(data).has_prefix("POST /moonchat/v1/pair HTTP/1.1\r\n") &&
      !@utf8.decode_lossy(data).contains("Authorization:")
    }),
  )
}

///|
test "background subscription renews, never blocks a reply and does not deliver stale content" {
  let state = model(public_host, hex(Bytes::make(32, 5)), true, "[]", "{}")
  let snapshot = b"HTTP/1.1 200 OK\r\n\r\n[]"
  let signal = b"HTTP/1.1 200 OK\r\n\r\n{}"
  let quiet = b"HTTP/1.1 204 No Content\r\n\r\n"
  ignore(state.step(Start, 0, ""))
  let sub = state.step(Response(3, snapshot), 0, "")
  assert_true(
    sub.any(op => {
      op is Query(4, "kq.vectie.cc", data) &&
      @utf8.decode_lossy(data).contains("GET /moonchat/v1/watch HTTP/1.1") &&
      @utf8.decode_lossy(data).contains("X-MoonChat-Count: 0\r\n")
    }),
  )
  assert_true(state.watching && !state.busy)
  assert_true(state.step(Snooze, 0, "").is_empty())
  assert_true(state.step(Response(4, quiet), 0, "") is [Query(4, _, _)])
  assert_true(state.step(Response(4, signal), 0, "") is [Query(3, _, _)])
  ignore(state.step(Response(3, snapshot), 0, ""))
  ignore(state.step(Select("post"), 0, ""))
  ignore(state.step(Edited(2, "hello"), 0, ""))
  assert_true(state.step(Send, 0, "nonce1234").any(op => op is Query(2, _, _)))
  let sending = state.pending
  assert_true(state.step(Response(4, signal), 0, "").is_empty())
  assert_true(state.busy && state.pending == sending && !state.watching)
  ignore(state.step(Response(2, signal), 0, ""))
  ignore(state.step(Response(3, snapshot), 0, ""))
  assert_true(state.watching && !state.busy)
  assert_true(state.step(Response(4, b""), 0, "") is [Alarm(2000)])
  assert_true(state.step(Poll, 0, "").any(op => op is Query(3, _, _)))
  assert_true(state.step(Response(3, b""), 0, "").any(op => op is Alarm(4000)))
  assert_false(state.watching)
}
