///|
fn apply(effect : @inbox.Effect) -> Unit {
  match effect {
    Save(key, value) => @activity.put(key, value)
    Cache(data) => ignore(@activity.write_file(b"inbox.json", data))
    Query(tag, host, packet) =>
      @activity.exchange(
        tag,
        @utf8.encode(host),
        if host == @inbox.public_host {
          443
        } else {
          18643
        },
        packet,
        read_timeout_ms=if tag == 4 { 65000 } else { 12000 },
      )
    Editor(tag, label, value, secret) =>
      @activity.edit(tag, label, value, secret)
    Alarm(delay) => @activity.alarm(delay)
    Notice(id, title) => @activity.notify(id, title, "查看更新与证据")
    Permission =>
      if @activity.load("asked") != "true" {
        @activity.put("asked", "true")
        @activity.permission()
      }
    Finish => @activity.finish()
  }
}

///|
fn start() -> @inbox.Model {
  let saved = @activity.load("device")
  let token = if saved != "" {
    saved
  } else {
    let key = @inbox.hex(@activity.random(32))
    @activity.put("device", key)
    key
  }
  let previous = @activity.load("host")
  let bundled = @utf8.decode_lossy(@activity.asset(b"host"))
  let address = if bundled != @inbox.public_host &&
    @inbox.private_host(previous) {
    previous
  } else {
    bundled
  }
  @inbox.model(
    address,
    token,
    @activity.load("paired") == "true",
    @utf8.decode_lossy(@activity.read_file(b"inbox.json")),
    @activity.load("preferences"),
  )
}

///|
#export_name("loppia_app_open")
pub fn open(target : @native.FrameTarget) -> UInt64 {
  let program : @loppia.Program[@inbox.Model, @inbox.Msg] = @loppia.Program::new(
    init=fn() { (start(), @loppia.Cmd::none()) },
    update=fn(model, msg) {
      let nonce = if msg is Send {
        @inbox.hex(@activity.random(32))
      } else {
        ""
      }
      let effects = model.step(msg, @activity.now(), nonce)
      (
        model,
        @loppia.Cmd::perform(fn(_) {
          for action in effects {
            apply(action)
          }
        }),
      )
    },
    view=fn(model) {
      model.view(fn(text, size, width, max_lines) {
        target
        .text_lines(text, size~, width~, bold=false, max_lines~)
        .unwrap_or(1)
      })
    },
  )
  @activity.open(
    program,
    target,
    fn(e) {
      match e {
        Resume => Start
        Background => Snooze
        Alarm => Poll
        Edited(tag, s) => Edited(tag, s)
        Response(tag, bytes) => Response(tag, bytes)
        Back => Back
      }
    },
    on_event=fn(e) {
      match e {
        Scroll(_, dy) => Some(Scroll(dy))
        _ => None
      }
    },
  )
}
