///|
async test "scoped retries, private roots, timestamp compatibility and thread identity" {
  let root = "/tmp/moonchat-" + @env.now().to_string()
  let first = publish(
    root, "town", "resident", "event", "Question", "Evidence", "receipt",
  )
  assert_eq(
    first,
    publish(
      root, "town", "resident", "event", "Question", "Evidence", "receipt",
    ),
  )
  guard first is { "id": String(id), .. } else { fail("Missing event") }
  assert_true(
    (Some(
      publish(
        root, "town", "resident", "event", "Question", "Conflict", "receipt",
      ),
    ) catch {
      _ => None
    })
    is None,
  )
  assert_true(
    (Some(
      publish(root, "other", "owner", "n", "Ask", "Why", "receipt", reply=id),
    ) catch {
      _ => None
    })
    is None,
  )
  assert_true(
    (Some(reply(root + "-other", id, "nonce123", "Why?")) catch { _ => None })
    is None,
  )
  assert_true((Some(read(root, "../messages")) catch { _ => None }) is None)
  let follow = reply(root, id, "nonce123", "Why?")
  assert_eq(follow, reply(root, id, "nonce123", "Why?"))
  assert_true(
    follow is { "author": "owner", "thread": String(t), .. } && t == id,
  )
  let file = root + "/messages/" + id + ".json"
  guard first is Object(raw) else { fail("Missing metadata") }
  let copy = raw.copy()
  copy["time"] = "1600000000000"
  @fs.write_file(file, Json::object(copy).stringify())
  let rows = timeline(root)
  assert_eq(rows.length(), 2)
  assert_eq(rows[1], follow)
  @fs.rmdir(root, recursive=true)
}
