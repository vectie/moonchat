///|
/// VTT and SubRip share interval ordering but retain distinct evidence shapes.
priv struct Cue {
  start : Int64
  end : Int64
  body : String
  row : Json
}

///|
fn decimal(s : StringView) -> Int32 raise {
  guard !s.is_empty() && s.iter().all(c => c.is_ascii_digit()) else {
    fail("Expected decimal digits")
  }
  @string.parse_int(s, radix=10)
}

///|
fn timestamp(s : StringView, vtt : Bool) -> Int64 raise {
  let (h, m, r) = match s.split(":").to_array() {
    [h, m, r] if h.length() >= 2 => (decimal(h), m, r)
    [m, r] if vtt => (0, m, r)
    _ => fail("Invalid transcript timestamp")
  }
  let sep = if vtt { "." } else { "," }
  guard m.length() == 2 &&
    r.split_once(sep) is Some((sec, frac)) &&
    sec.length() == 2 &&
    frac.length() == 3 else {
    fail("Expected exact millisecond timing")
  }
  let min = decimal(m)
  let seconds = decimal(sec)
  guard min < 60 && seconds < 60 else { fail("Minutes or seconds exceed 59") }
  h.to_int64() * 3600000L +
  (min * 60000 + seconds * 1000 + decimal(frac)).to_int64()
}

///|
fn labelled(word : String, kind : String) -> Bool {
  word == kind || word.has_prefix(kind + " ") || word.has_prefix(kind + "\t")
}

///|
fn transcript(raw : Bytes, vtt : Bool) -> Array[Cue] raise {
  guard raw.length() > 0 && raw.length() <= 2097152 else {
    fail("Expected transcript of 1 byte to 2 MiB")
  }
  let original = @utf8.decode(raw)
  guard !original.contains("\u{0}") else { fail("NUL in transcript") }
  let source = original.replace_all(old="\r\n", new="\n")
  guard vtt || !source.contains("\r") else { fail("Bare CR in SRT") }
  let cues : Array[Cue] = []
  let mut header = vtt
  let mut start = if original.has_prefix("\u{feff}") { 3 } else { 0 }
  let lines = []
  fn flush(end : Int32) -> Unit raise {
    if lines.is_empty() {
      return
    }
    let first = lines[0]
    if header {
      guard labelled(first, "WEBVTT") && !lines.any(l => l.contains("-->")) else {
        fail("WEBVTT header needs a blank separator")
      }
      header = false
      return
    }
    if vtt && (labelled(first, "NOTE") || first == "STYLE" || first == "REGION") {
      return
    }
    let index = if vtt && first.contains("-->") { 0 } else { 1 }
    let id = if index == 1 { first } else { "" }
    guard lines.length() >= index + 2 else {
      fail("Missing timing or cue text")
    }
    let timing = lines[index]
    let (a, b) = if vtt {
      let words = timing
        .replace_all(old="\t", new=" ")
        .split(" ")
        .filter(s => !s.is_empty())
        .to_array()
      guard words is [a, "-->", b, ..] else { fail("Malformed VTT timing") }
      (a, b)
    } else {
      guard !id.is_empty() &&
        id.length() <= 12 &&
        id.iter().all(c => c.is_ascii_digit()) &&
        timing.split_once(" --> ") is Some(pair) else {
        fail("Expected SRT number and timing without settings")
      }
      pair
    }
    let begin = timestamp(a, vtt)
    let finish = timestamp(b, vtt)
    guard begin < finish &&
      (cues.is_empty() || cues[cues.length() - 1].start <= begin) else {
      fail("Cue intervals must be positive with nondecreasing starts")
    }
    let body = lines[index + 1:].to_owned().join("\n")
    guard !body.is_blank() else { fail("Cue text is empty") }
    let ordinal = cues.length() + 1
    guard ordinal <= 10000 else { fail("Transcript exceeds 10000 cues") }
    let row : Json = if vtt {
      {
        "cue": ordinal,
        "identifier": id,
        "start": a.to_owned(),
        "end": b.to_owned(),
        "start_ms": begin.to_double(),
        "end_ms": finish.to_double(),
        "text": body,
      }
    } else {
      {
        "ordinal": ordinal,
        "identifier": id,
        "cue_locator": "srt/cue/" + ordinal.to_string(),
        "source_start_byte": start,
        "source_end_byte": end,
        "cue_digest": digest(raw[start:end]),
        "start_ms": begin.to_double(),
        "end_ms": finish.to_double(),
        "timing": timing,
        "text": body,
      }
    }
    cues.push({ start: begin, end: finish, body, row, })
  }
  let mut pos = start
  let mut end = pos
  while pos < raw.length() {
    let before = pos
    while pos < raw.length() && raw[pos] != 10 && raw[pos] != 13 {
      pos += 1
    }
    let line = @utf8.decode(raw[before:pos])
    let next = if pos >= raw.length() {
      pos
    } else if raw[pos] == 13 && pos + 1 < raw.length() && raw[pos + 1] == 10 {
      pos + 2
    } else {
      pos + 1
    }
    if line.trim(chars=" \t").is_empty() {
      if header && lines.is_empty() {
        fail("Expected WEBVTT header at byte zero")
      }
      flush(end)
      lines.clear()
      start = next
    } else {
      lines.push(line)
      end = pos
    }
    pos = next
  }
  flush(pos)
  guard !cues.is_empty() else { fail("Transcript has no cues") }
  cues
}

///|
fn presentation(s : String) -> (String, Array[String]) {
  let labels = Map([])
  let plain = StringBuilder()
  let mut rest = s[:]
  while rest.split_once("<") is Some((before, after)) {
    guard after.split_once(">") is Some((tag, suffix)) else { break }
    plain.write_string(before.to_owned())
    rest = suffix
    if tag.find_by(c => c == ' ' || c == '\t') is Some(i) &&
      (tag[:i] == "v" || tag[:i].has_prefix("v.")) {
      labels[unescape(tag[i:].trim().to_owned())] = true
    }
  }
  plain.write_string(rest.to_owned())
  let voices = labels.keys().to_array()
  voices.sort_by(String::lexical_compare)
  (unescape(plain.to_string()), voices)
}

///|
fn search_cues(
  opts : Options,
  hash : String,
  cues : Array[Cue],
  vtt : Bool,
) -> Json raise {
  let query = opts.flags.get("--text").unwrap_or("")
  let voice = opts.flags.get("--voice")
  let start = opts.number("--start-ms")
  let end = opts.number("--end-ms")
  let context = opts.number("--context").unwrap_or(0)
  guard query.iter().count() <= 1000 && context >= 0 && context <= 5 else {
    fail("Use up to 1000 characters and 0–5 context cues")
  }
  if voice is Some(label) {
    guard vtt && !label.is_empty() && label.iter().count() <= 1000 else {
      fail("Expected declared VTT voice label")
    }
  }
  guard query != "" || voice != None || start != None || end != None else {
    fail("Supply text, voice or a time bound")
  }
  guard start.unwrap_or(0) >= 0 &&
    end.unwrap_or(0) >= 0 &&
    !(start is Some(a) && end is Some(b) && a >= b) else {
    fail("Invalid time window")
  }
  let needle = fold(query)
  let matched = []
  let visible = Array::make(cues.length(), false)
  let rows = []
  for i, cue in cues {
    let (plain, labels) = if vtt {
      presentation(cue.body)
    } else {
      (cue.body, [])
    }
    let hit = fold(plain).contains(needle) &&
      (voice == None || labels.contains(voice.unwrap())) &&
      (start == None || cue.end > start.unwrap().to_int64()) &&
      (end == None || cue.start < end.unwrap().to_int64())
    if hit {
      matched.push(i + 1)
      for j = (i - context).max(0)
          j < (i + context + 1).min(cues.length())
          j = j + 1 {
        visible[j] = true
      }
    }
    let row = if vtt { copy_json(cue.row) } else { cue.row }
    if vtt {
      obj(row)["voice_labels"] = @json.to_json(labels)
      obj(row)["matched"] = Json::boolean(hit)
    }
    rows.push(row)
  }
  let shown = []
  for i, show in visible {
    if show {
      shown.push(rows[i])
    }
  }
  let report : Json = {
    "format": if vtt {
      "moonchat.vtt-search.v1"
    } else {
      "moonchat.srt-search.v1"
    },
    "source_digest": hash,
    "query": query,
  }
  let data = obj(report)
  if vtt {
    data["voice"] = optional(voice)
  }
  data["start_ms"] = optional(start)
  data["end_ms"] = optional(end)
  data["context"] = @json.to_json(context)
  data[if vtt { "matched_cues" } else { "matched_ordinals" }] = @json.to_json(
    matched,
  )
  data["match_count"] = @json.to_json(matched.length())
  data["cues"] = Json::array(shown)
  data["meaning"] = Json::string(
    if vtt {
      "Literal decoded text and exact declared voice labels; labels are unverified. Only matched_cues are matches; neighbors require explicit selection."
    } else {
      "Casefolded literal text AND half-open time overlap. Neighbor cues are context only; explicitly select ordinals for review."
    },
  )
  report
}

///|
fn select_cues(
  hash : String,
  cues : Array[Cue],
  agenda : Json,
  plan : Json,
  vtt : Bool,
) -> Json raise {
  let next = if vtt {
    let out = Json::empty_object()
    for key in [..metadata, "participants"] {
      obj(out)[key] = field(plan, key)
    }
    obj(out)["items"] = []
    out
  } else {
    exact(plan, ["format", "source_digest", "items"])
    guard value(plan, "format") == "moonchat.srt-review.v1" else {
      fail("Expected moonchat.srt-review.v1")
    }
    candidate(agenda, plan, hash)
  }
  let items = list(plan, "items")
  let maximum = if vtt { 256 } else { 100 }
  guard items.length() > 0 && items.length() <= maximum else {
    fail("Invalid item count")
  }
  let mut total = 0
  for item in items {
    let key = if vtt { "body" } else { "note" }
    exact(item, ["cues", "key", "kind", "author", key, "decisions"])
    let note = required(item, key)
    let ids = []
    for choice in list(item, "cues") {
      let i = integer(choice)
      guard i >= 1 &&
        i <= cues.length() &&
        !ids.contains(i) &&
        ids.length() < maximum else {
        fail("Expected distinct existing cue numbers")
      }
      ids.push(i)
    }
    guard !ids.is_empty() else { fail("Select at least one cue") }
    ids.sort()
    let body = if vtt {
      let excerpts = []
      for i in ids {
        let cue = cues[i - 1]
        excerpts.push(
          "Cue \{i} [" +
          value(cue.row, "start") +
          " --> " +
          value(cue.row, "end") +
          "]\n" +
          cue.body,
        )
      }
      note +
      "\n\nSelected transcript evidence (recorded text; no speaker identity verification):\n" +
      excerpts.join("\n\n")
    } else {
      let evidence : Json = {
        "source_ref": field(next, "source_artifact_ref"),
        "source_digest": hash,
        "media_type": "application/x-subrip",
        "cues": ids.map(i => cues[i - 1].row),
      }
      note +
      "\n\nSelected original SRT evidence (quoted text; no speaker identity or approval verification):\n" +
      text(evidence)
    }
    total += @utf8.encode(body).length()
    guard total <= 8388608 else { fail("Selected evidence exceeds 8 MiB") }
    if vtt {
      list(next, "items").push({
        "key": field(item, "key"),
        "kind": field(item, "kind"),
        "author": field(item, "author"),
        "decisions": copy_json(field(item, "decisions")),
        "body": body,
        "evidence_refs": [field(next, "source_artifact_ref")],
      })
    } else {
      add_item(next, item, body)
    }
  }
  check_shape(next)
  next
}

///|
fn catalog_cues(raw : Bytes, cues : Array[Cue], vtt : Bool) -> Json {
  if vtt {
    return Json::array(cues.map(c => c.row))
  }
  {
    "format": "moonchat.srt-catalog.v1",
    "source_digest": digest(raw),
    "media_type": "application/x-subrip",
    "byte_count": raw.length(),
    "cue_count": cues.length(),
    "cues": cues.map(c => c.row),
    "interpretation": "Original UTF-8 SubRip snapshot; ordinal locators disambiguate supplied identifiers. Text and markup are quoted evidence, not verified speaker identity or approval.",
  }
}

///|
async fn subtitle(args : ArrayView[String], vtt : Bool) -> String {
  guard args.length() >= 2 else {
    fail("Expected cues/catalog, search, agenda, preview or bundle")
  }
  let mode = args[0]
  let flags = match mode {
    "search" => ["--text", "--voice", "--start-ms", "--end-ms", "--context"]
    "agenda" | "preview" | "bundle" => ["--composer"]
    _ => []
  }
  let opts = options(args[1:], flags~)
  let paths = opts.args
  let edit = ["agenda", "preview", "bundle"].contains(mode)
  guard paths.length() == (if edit { if vtt { 2 } else { 3 } } else { 1 }) ||
    (vtt && mode == "cues" && paths.length() == 2) else {
    fail("Expected transcript and selection files")
  }
  let raw = read_file(paths[if edit && !vtt { 1 } else { 0 }], mb=2)
  let cues = transcript(raw, vtt)
  if (mode == "cues" && vtt) || (mode == "catalog" && !vtt) {
    return text(catalog_cues(raw, cues, vtt))
  }
  if mode == "search" {
    return text(search_cues(opts, digest(raw), cues, vtt))
  }
  guard edit else { fail("Unsupported transcript operation") }
  let agenda = if vtt { Json::null() } else { load(read_file(paths[0], mb=2)) }
  let plan = load(read_file(paths[paths.length() - 1], mb=2))
  let next = select_cues(digest(raw), cues, agenda, plan, vtt)
  if mode == "agenda" && vtt {
    return text(next)
  }
  compile(next, raw, opts.flags.get("--composer").unwrap_or(""), mode)
}

///|
pub async fn srt() -> Unit {
  output("review-srt", args => subtitle(args, false))
}

///|
pub async fn vtt() -> Unit {
  output("review-vtt", args => subtitle(args, true))
}
