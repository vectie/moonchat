///|
/// Each reader limits input before decoding. Retain this exact snapshot for the composer.
async fn read_file(path : String, mb~ : Int32 = 4) -> Bytes {
  guard @fs.kind(path) is Regular else { fail("Expected regular file") }
  let file = @fs.open(path, mode=ReadOnly)
  defer file.close()
  let n = file.size()
  guard file.kind() is Regular && n >= 0L && n <= (mb * 1048576).to_int64() else {
    fail("Input exceeds \{mb} MiB")
  }
  if n == 0L {
    return b""
  }
  let raw = file.read_exactly_at(n.to_int(), position=0)
  guard file.size() == n else { fail("Input changed while reading") }
  raw
}

///|
fn digest(raw : BytesView) -> String {
  "sha256:" + @crypto.bytes_to_hex_string(@crypto.sha256(raw.to_owned()))
}

///|
fn text(value : Json) -> String {
  value.stringify(indent=2, escape_slash=false) + "\n"
}

///|
fn obj(value : Json) -> Map[String, Json] raise {
  guard value is Object(o) else { fail("Expected object") }
  o
}

///|
fn field(value : Json, key : String) -> Json raise {
  guard obj(value).get(key) is Some(v) else { fail("Missing field " + key) }
  v
}

///|
fn value(item : Json, key : String) -> String raise {
  @json.from_json(field(item, key))
}

///|
fn required(item : Json, key : String) -> String raise {
  let s = value(item, key)
  guard !s.is_blank() else { fail("Expected nonempty " + key) }
  s
}

///|
fn list(item : Json, key : String) -> Array[Json] raise {
  guard field(item, key) is Array(a) else { fail("Expected array " + key) }
  a
}

///|
fn exact(item : Json, keys : Array[String]) -> Unit raise {
  let o = obj(item)
  guard o.length() == keys.length() && keys.all(k => o.contains(k)) else {
    fail("Expected exactly " + keys.join(", "))
  }
}

///|
fn integer(x : Json) -> Int32 raise {
  guard x is Number(n, repr~) &&
    (repr is None || repr.unwrap().iter().all(c => c.is_ascii_digit())) &&
    n.floor() == n &&
    n >= 0.0 &&
    n <= 2147483647.0 else {
    fail("Expected non-negative integer")
  }
  n.to_int()
}

///|
fn copy_json(x : Json) -> Json raise {
  @json.parse(x.stringify(), preserve_number_repr=true)
}

///|
fn load(raw : Bytes) -> Json raise {
  let s = @utf8.decode(raw)
  let result = @json.parse(
    s.strip_prefix("\u{feff}").unwrap_or(s[:]),
    reject_duplicate_keys=true,
    preserve_number_repr=true,
  )
  ignore(obj(result))
  result
}

///|
fn[T : ToJson] optional(v : T?) -> Json {
  match v {
    Some(data) => @json.to_json(data)
    None => Json::null()
  }
}

///|
fn identifier(name : String) -> Bool {
  !name.is_empty() &&
  name
  .iter()
  .all(c => {
    c.is_ascii_alphabetic() ||
    c.is_ascii_digit() ||
    c == '-' ||
    c == '_' ||
    c == '.'
  })
}

///|
let metadata : ReadOnlyArray[String] = [
  "review_id", "conversation_id", "source_artifact_ref", "source_revision_id", "recorded_at",
]

///|
fn check_shape(agenda : Json) -> Unit raise {
  let keys = [..metadata, "participants", "items"]
  if obj(agenda).contains("source_digest_constraint") {
    keys.push("source_digest_constraint")
    ignore(value(agenda, "source_digest_constraint"))
  }
  exact(agenda, keys)
  for k in metadata {
    ignore(required(agenda, k))
  }
  let roster = Map([])
  for person in list(agenda, "participants") {
    exact(person, ["participant_id", "display_name", "participant_kind"])
    let id = required(person, "participant_id")
    ignore(required(person, "display_name"))
    let kind = value(person, "participant_kind")
    guard !roster.contains(id) && (kind == "human" || kind == "agent") else {
      fail("Unique human or agent participant required")
    }
    roster[id] = kind
  }
  guard !roster.is_empty() else { fail("No participants") }
  let used = Map([])
  for row in list(agenda, "items") {
    exact(row, ["key", "kind", "author", "body", "evidence_refs", "decisions"])
    let key = required(row, "key")
    let kind = required(row, "kind")
    guard identifier(key) && !used.contains(key) else {
      fail("Item keys must be distinct safe identifiers")
    }
    used[key] = true
    guard ["question", "proposal", "objection"].contains(kind) &&
      roster.contains(required(row, "author")) else {
      fail("Unknown author or item kind")
    }
    ignore(required(row, "body"))
    for reference in list(row, "evidence_refs") {
      guard reference is String(reference_name) && !reference_name.is_blank() else {
        fail("Expected nonempty evidence references")
      }
    }
    let decisions = list(row, "decisions")
    guard kind != "objection" || !decisions.is_empty() else {
      fail("planning objection requires an explicit decision request")
    }
    let reviewers = Map([])
    for decision in decisions {
      exact(decision, ["reviewer", "prompt"])
      let reviewer = required(decision, "reviewer")
      ignore(required(decision, "prompt"))
      guard !reviewers.contains(reviewer) &&
        roster.get(reviewer) == Some("human") else {
        fail("Distinct existing human reviewers required")
      }
      reviewers[reviewer] = true
    }
  }
}

///|
fn candidate(agenda : Json, plan : Json, hash : String) -> Json raise {
  check_shape(agenda)
  guard value(plan, "source_digest") == hash else {
    fail("Source digest differs. Catalog the original bytes again.")
  }
  let pin = obj(agenda).get("source_digest_constraint").unwrap_or("")
  guard pin == "" || pin == Json::string(hash) else {
    fail("Agenda source digest differs")
  }
  let next = copy_json(agenda)
  obj(next)["source_digest_constraint"] = Json::string(hash)
  next
}

///|
fn add_item(next : Json, item : Json, body : String) -> Unit raise {
  list(next, "items").push({
    "key": field(item, "key"),
    "kind": field(item, "kind"),
    "author": field(item, "author"),
    "body": body,
    "evidence_refs": [field(next, "source_artifact_ref")],
    "decisions": copy_json(field(item, "decisions")),
  })
}

///|
priv struct Options {
  args : Array[String]
  flags : Map[String, String]
}

///|
fn options(
  args : ArrayView[String],
  flags~ : Array[String],
  switches~ : Array[String] = [],
) -> Options raise {
  let positional = []
  let parsed = Map([])
  let mut i = 0
  while i < args.length() {
    let arg = args[i]
    i += 1
    if !arg.has_prefix("--") {
      positional.push(arg)
      continue
    }
    guard !parsed.contains(arg) else { fail("Repeated " + arg) }
    if switches.contains(arg) {
      parsed[arg] = "true"
      continue
    }
    guard flags.contains(arg) && i < args.length() else {
      fail("Unknown or missing value for " + arg)
    }
    parsed[arg] = args[i]
    i += 1
  }
  { args: positional, flags: parsed, }
}

///|
fn Options::number(self : Options, key : String) -> Int32? raise {
  match self.flags.get(key) {
    Some(n) => Some(@string.parse_int(n, radix=10))
    None => None
  }
}

///|
/// No validated agenda, preview or bundle is written before composer acceptance.
async fn compile(
  agenda : Json,
  raw : Bytes,
  composer : String,
  mode : String,
) -> String {
  guard composer.has_prefix("/") &&
    @fs.kind(composer) is Regular &&
    @fs.can_execute(composer) else {
    fail(
      "--composer must name an existing absolute trusted review_compose executable",
    )
  }
  let dir = @fs.tmpdir(prefix="moonchat-intake-")
  defer @fs.rmdir(dir, recursive=true)
  let body = text(agenda)
  @fs.write_file(dir + "/source", raw, create_mode=CreateNew)
  @fs.write_file(dir + "/agenda.json", body, create_mode=CreateNew)
  let command = if mode == "preview" { "preview" } else { "bundle" }
  let result = @async.with_timeout_opt(60000, () => {
    @process.collect_output(composer, [
      command,
      dir + "/agenda.json",
      dir + "/source",
    ])
  })
  guard result is Some((status, out, err)) else {
    fail("Native composer timeout")
  }
  guard status == 0 else {
    fail(
      "native composer rejected candidate: " +
      String::from_iter(err.text().iter().take(2048)),
    )
  }
  if mode == "agenda" {
    body
  } else {
    @utf8.decode(out.binary())
  }
}

///|
async fn output(
  name : String,
  action : async (ArrayView[String]) -> String,
  failure~ : Int32 = 2,
) -> Unit {
  let result = action(@env.args()[1:]) catch {
    reason => {
      @stdio.stderr.write(name + ": " + reason.to_string() + "\n")
      @env.exit(failure)
    }
  }
  @stdio.stdout.write(result)
}
