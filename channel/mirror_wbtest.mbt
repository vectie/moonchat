///|
async test "cloud inbox survives disconnects, dropped acknowledgements, reply and restore" {
  let workstation = "/tmp/moonchat-up-" + @env.now().to_string()
  let edge = workstation + "-edge"
  let item = publish(
    workstation, "town", "MoonTown", "first", "消息", "内容", "ref",
  )
  guard item is { "id": String(id), .. } else { fail("Missing id") }
  let failed = Some(
    mirror_sync(workstation, input => {
      ignore(mirror_exchange(edge, input))
      fail("lost acknowledgement")
    }),
  ) catch {
    _ => None
  }
  assert_true(failed is None)
  assert_false(@fs.exists(workstation + "/mirror.ids"))
  assert_eq(timeline(edge), [item])
  mirror_sync(workstation, data => mirror_exchange(edge, data))
  @async.sleep(2)
  let post = reply(edge, id, "my-nonce", "在吗？")
  assert_eq(reply(edge, id, "my-nonce", "在吗？"), post)
  assert_eq(timeline(workstation), [item])
  mirror_sync(workstation, input => {
    assert_true(input is { "upload": [], .. })
    mirror_exchange(edge, input)
  })
  mirror_sync(workstation, input => mirror_exchange(edge, input))
  assert_eq(timeline(workstation), [item, post])
  assert_eq(timeline(edge), timeline(workstation))
  @fs.rmdir(edge, recursive=true)
  mirror_sync(workstation, input => mirror_exchange(edge, input))
  assert_eq(timeline(edge), timeline(workstation))
  @fs.rmdir(workstation, recursive=true)
  @fs.rmdir(edge, recursive=true)
}

///|
async test "only a bound, same-thread owner reply can return to the workstation" {
  let root = "/tmp/moonchat-reject-" + @env.now().to_string()
  let item = publish(
    root, "lab", "resident", "key", "标题", "内容", "reference",
  )
  guard item is Object(post) && item is { "id": String(id), .. } else {
    fail("invalid")
  }
  let before = timeline(root)
  let spoof = post.copy()
  spoof["id"] = ToJson::to_json(digest("fake"))
  spoof["reply"] = ToJson::to_json(id)
  assert_true(
    (Some(install(root, Json::object(spoof), inbound=true)) catch { _ => None })
    is None,
  )
  spoof["author"] = "owner"
  spoof["room"] = "market"
  assert_true(
    (Some(install(root, Json::object(spoof), inbound=true)) catch { _ => None })
    is None,
  )
  spoof["room"] = "lab"
  spoof["source"] = "wrong"
  assert_true(
    (Some(install(root, Json::object(spoof), inbound=true)) catch { _ => None })
    is None,
  )
  spoof["source"] = "reference"
  spoof["id"] = "../file"
  assert_true(
    (Some(install(root, Json::object(spoof), inbound=true)) catch { _ => None })
    is None,
  )
  let changed = post.copy()
  changed["body"] = "altered"
  assert_true(
    (Some(install(root, Json::object(changed), inbound=false)) catch {
      _ => None
    })
    is None,
  )
  assert_eq(timeline(root), before)
  @fs.rmdir(root, recursive=true)
}
