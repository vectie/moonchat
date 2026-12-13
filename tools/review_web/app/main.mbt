///|
fn main {
  let window = @bridge.global("window")
  let fetch = @bridge.call(@bridge.get(window, "fetch"), "bind", [window])
  ignore(@mailbox.mount(@bridge.get(window, "document"), fetch))
}
