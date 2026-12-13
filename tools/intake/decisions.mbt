///|
/// Only the compiler-emitted string placeholder is substituted. In particular,
/// values containing template delimiters or closing tags cannot change markup.
fn controller(source : String, data : Json) -> String raise {
  guard source.split("\"__MOONCHAT_REVIEW_DATA__\"").to_array() is [left, right] else {
    fail("Invalid controller template")
  }
  let payload = Json::string(data.stringify(indent=2, escape_slash=false))
    .stringify(escape_slash=false)
    .replace_all(old="<", new="\\u003c")
    .replace_all(old=">", new="\\u003e")
    .replace_all(old="&", new="\\u0026")
    .replace_all(old="\u{2028}", new="\\u2028")
    .replace_all(old="\u{2029}", new="\\u2029")
  left.to_owned() + payload + right.to_owned()
}

///|
fn escape(s : String) -> String {
  s
  .replace_all(old="&", new="&amp;")
  .replace_all(old="<", new="&lt;")
  .replace_all(old=">", new="&gt;")
  .replace_all(old="\"", new="&quot;")
  .replace_all(old="'", new="&#x27;")
}

///|
fn show_json(data : Json) -> String {
  escape(data.stringify(indent=2, escape_slash=false))
}

///|
fn csp_hash(s : String) -> String {
  @base64.encode(Bytes::from_array(@crypto.sha256(@utf8.encode(s))))
}

///|
fn render(template : String, fields : Map[String, String]) -> String raise {
  let out = StringBuilder()
  let mut rest = template[:]
  while rest.split_once("{{") is Some((prefix, suffix)) {
    guard suffix.split_once("}}") is Some((key, tail)) &&
      fields.get(key.to_owned()) is Some(data) else {
      fail("Unknown template slot")
    }
    out.write_string(prefix.to_owned())
    out.write_string(data)
    rest = tail
  }
  out.write_string(rest.to_owned())
  out.to_string()
}

///|
async fn decision_page(
  form_bytes : Bytes,
  bundle_bytes : Bytes,
  source : Bytes,
  decider : String,
) -> String {
  guard [form_bytes, bundle_bytes, source].all(raw => {
    !raw.is_empty() && raw.length() <= 2097152
  }) else {
    fail("Each input must contain 1 byte through 2 MiB")
  }
  let form = load(form_bytes)
  let bundle = load(bundle_bytes)
  let reviewer = required(form, "reviewer_participant_id")
  let original = @utf8.decode(source)
  guard original
    .iter()
    .all(c => c >= ' ' || c == '\n' || c == '\r' || c == '\t') else {
    fail("Source contains unsupported controls")
  }
  let temp = @fs.tmpdir(prefix="moonchat-decider-")
  defer @fs.rmdir(temp, recursive=true)
  @fs.write_file(temp + "/bundle.json", bundle_bytes, create_mode=CreateNew)
  @fs.write_file(temp + "/source.txt", source, create_mode=CreateNew)
  let exe = @fs.realpath(decider)
  let (status, out, err) = @async.with_timeout(20000, () => {
    @process.collect_output(exe, [
      "prepare",
      temp + "/bundle.json",
      temp + "/source.txt",
      reviewer,
    ])
  })
  guard status == 0 else { fail("Native prepare refused input: " + err.text()) }
  guard form == load(out.binary()) else {
    fail(
      "Use a fresh native prepare with blank choices. Reopen saved drafts in the page.",
    )
  }
  guard value(form, "source_digest") == digest(source) &&
    value(form, "base_bundle_digest") == digest(bundle_bytes) else {
    fail("Native form input identity mismatch")
  }
  let choices = list(form, "choices")
  let entries = list(form, "entries")
  guard !choices.is_empty() &&
    choices.length() <= 200 &&
    entries.length() <= 2000 else {
    fail("Expected 1–200 choices and at most 2000 discussion entries")
  }
  let prior = []
  let receipts = list(bundle, "decision_receipts")
  for receipt in receipts {
    prior.push(value(receipt, "receipt_id"))
  }
  let script = controller(@pages.decisions(), {
    "form": form,
    "prior_receipt_ids": prior,
  })
  let style = @pages.decision_css()
  let discussion = StringBuilder()
  for i, entry in entries {
    discussion.write_string(
      "<article id=\"entry-\{i}\"><h3>" +
      escape(value(entry, "entry_kind")) +
      " · " +
      escape(value(entry, "entry_id")) +
      "</h3><pre>" +
      escape(value(entry, "body")) +
      "</pre><details><summary>Read-only entry metadata and evidence references</summary><pre>" +
      show_json(entry) +
      "</pre></details></article>",
    )
  }
  let identity = obj(copy_json(form))
  identity.remove("entries")
  identity.remove("choices")
  render(@pages.decision_page(), {
    "controller": script,
    "style": style,
    "script_hash": csp_hash(script),
    "style_hash": csp_hash(style),
    "scope": show_json(Json::object(identity)),
    "source": escape(original),
    "discussion": discussion.to_string(),
    "requests": "<pre>" +
    show_json(field(bundle, "required_decisions")) +
    "</pre>",
    "participants": show_json(field(bundle, "participants")),
    "receipts": "<pre>" + show_json(Json::array(receipts)) + "</pre>",
    "reviewer": escape(value(form, "reviewer_name")),
  })
}

///|
pub async fn decision_editor() -> Unit {
  let opts = options(@env.args()[1:], flags=["--decider", "--output"])
  guard opts.args is [form, bundle, source] &&
    opts.flags.get("--decider") is Some(decider) &&
    opts.flags.get("--output") is Some(path) else {
    fail(
      "Expected FORM BUNDLE SOURCE --decider REVIEW_DECIDE --output NEW_HTML",
    )
  }
  let page = decision_page(
    read_file(form, mb=2),
    read_file(bundle, mb=2),
    read_file(source, mb=2),
    decider,
  )
  @fs.write_file(path, page, create_mode=CreateNew, permission=0o600)
}
