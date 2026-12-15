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
  ignore(state.step(Response(13, b""), 0, ""))
  assert_eq(state.rows[0].body, "研究讨论")
}

///|
test "retry retains identity and draft, success clears both" {
  let state = model("10.0.1.5", hex(Bytes::make(32, 4)), true, "[]", "{}")
  ignore(state.step(Select("id"), 0, ""))
  ignore(state.step(Edited(2, "再确认一下"), 0, ""))
  ignore(state.step(Send, 0, "first"))
  let request = state.pending
  ignore(state.step(Response(12, b""), 0, ""))
  ignore(state.step(Send, 0, "second"))
  assert_eq(state.pending, request)
  ignore(state.step(Response(2, b"HTTP/1.1 200 OK\r\n\r\n{}"), 0, ""))
  assert_false(state.options.contains("draft.id"))
  assert_false(state.options.contains("nonce.id"))
}
