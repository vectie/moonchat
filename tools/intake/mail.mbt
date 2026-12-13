///|
/// A body is one explicitly selected representation. An attachment is
/// separate evidence and never promotes its bytes to an inline body.
fn select_part(message : Json, choice : Json, attachment : Bool) -> Json raise {
  exact(choice, ["part", "mode"])
  let mode = value(choice, "mode")
  let locator = value(choice, "part")
  let copy = copy_json(message)
  let mut found = false
  for part in list(copy, "parts") {
    let p = obj(part)
    if value(part, "part") == locator {
      guard !found else { fail("Ambiguous MIME part") }
      found = true
      if attachment {
        guard mode == "plain-text-attachment" &&
          p.get("attachment_available") == Some(true) &&
          p.get("disposition") == Some("attachment") &&
          p.get("content_type") == Some("text/plain") &&
          p.get("interpretation") == Some("moonchat.plain-text-attachment.v1") else {
          fail("Unsupported attachment")
        }
      } else {
        guard p.get("body_available") == Some(true) &&
          (
            (
              mode == "plain-text" &&
              p.get("content_type") == Some("text/plain")
            ) ||
            (
              mode == "html-text" &&
              p.get("content_type") == Some("text/html") &&
              p.get("interpretation") == Some("moonchat.static-html-text.v1")
            )
          ) else {
          fail("Unsupported body or mismatched mode")
        }
      }
    } else if attachment || p.get("body_available") == Some(true) {
      p.remove("text")
      p["body_available"] = false
      if attachment {
        p["attachment_available"] = false
        p["omission"] = "not selected; attachment evidence is distinct from message bodies and other attachments"
      } else {
        p["omission"] = "not selected; an alternative MIME body is not concatenated"
      }
    }
  }
  guard found else { fail("Missing MIME part") }
  if attachment {
    obj(copy)["body_available"] = false
    obj(copy)["attachment_choice"] = choice
  } else {
    obj(copy)["body_choice"] = choice
  }
  copy
}

///|
fn select_mail(
  agenda : Json,
  plan : Json,
  catalog : Json,
  eml : Bool,
) -> Json raise {
  let prefix = if eml { "moonchat.eml-" } else { "moonchat.mbox-" }
  let version = value(plan, "format")
    .strip_prefix(prefix + "review.v")
    .unwrap_or(""[:])
  guard version == "1" || version == "2" || version == "3" || version == "4" else {
    fail("Unsupported selection format")
  }
  let multi = version == "4"
  let attach = version == "3" || multi
  let explicit = version != "1"
  let key = if eml { "source_digest" } else { "mailbox_digest" }
  let choices = if eml {
    if multi {
      "selections"
    } else {
      "selection"
    }
  } else {
    "messages"
  }
  exact(plan, ["format", key, choices])
  let hash = value(catalog, key)
  guard value(plan, key) == hash else {
    fail("Mail digest differs. Catalog exact current bytes again.")
  }
  let shape = value(catalog, "format")
  guard (attach || shape != prefix + "catalog.v3") &&
    (explicit || shape == prefix + "catalog.v1") else {
    fail("Catalog requires explicit matching MIME choices")
  }
  check_shape(agenda)
  let constraint = obj(agenda).get("source_digest_constraint")
  guard constraint == None ||
    (
      (eml || explicit) &&
      (constraint == Some("") || constraint == Some(Json::string(hash)))
    ) else {
    fail("Agenda source digest constraint differs")
  }
  let next = copy_json(agenda)
  let selections = if eml && !multi {
    [field(plan, choices)]
  } else {
    list(plan, choices)
  }
  guard !selections.is_empty() && selections.length() <= 100 else {
    fail("Select 1–100 explicit items")
  }
  let seen = Map([])
  let mut total = 0
  for item in selections {
    let fields = ["key", "kind", "author", "note", "decisions"]
    if !eml {
      fields.push("ordinal")
    }
    let which = if attach { "attachment" } else { "body" }
    if explicit {
      fields.push(which)
    }
    exact(item, fields)
    let ordinal = if eml { 1 } else { integer(field(item, "ordinal")) }
    let original = if eml {
      field(catalog, "message")
    } else {
      guard ordinal > 0 &&
        list(catalog, "messages").get(ordinal - 1) is Some(entry) else {
        fail("Unknown message ordinal")
      }
      entry
    }
    let message = if explicit {
      select_part(original, field(item, which), attach)
    } else {
      original
    }
    let identity = ordinal.to_string() +
      "/" +
      (if multi { value(field(item, which), "part") } else { "" })
    guard !seen.contains(identity) else {
      fail("Duplicate message or attachment selection")
    }
    seen[identity] = true
    guard attach || field(message, "body_available") == true else {
      fail("Message has no supported inline text/plain body")
    }
    let reference = field(agenda, "source_artifact_ref")
    let evidence : Json = if eml {
      { "source_ref": reference }
    } else {
      { "mailbox_ref": reference, "mailbox_digest": hash }
    }
    for k, v in obj(if eml { catalog } else { message }) {
      obj(evidence)[k] = v
    }
    if eml {
      obj(evidence)["message"] = message
    }
    let heading = if eml {
      "Standalone email evidence (quoted content; no sender identity or approval verification):"
    } else {
      "Mailbox message evidence (quoted content and supplied metadata; no sender identity or approval verification):"
    }
    let body = required(item, "note") + "\n\n" + heading + "\n" + text(evidence)
    total += @utf8.encode(body).length()
    guard total <= 8388608 else { fail("Selected evidence exceeds 8 MiB") }
    add_item(next, item, body)
  }
  if eml || explicit {
    obj(next)["source_digest_constraint"] = Json::string(hash)
  }
  check_shape(next)
  next
}

///|
fn subset(row : Json, keys : Array[String]) -> Json raise {
  let result = Map([])
  for k in keys {
    result[k] = field(row, k)
  }
  Json::object(result)
}

///|
fn mail_search(raw : Bytes, query : String, opts : Options) -> Json raise {
  let kind = opts.flags.get("--field").unwrap_or("subject")
  let header = opts.flags.get("--header")
  let mode = opts.flags.get("--body-mode").unwrap_or("plain-text")
  let html = mode == "html-text"
  let attachments = kind == "attachment"
  let offset = opts.number("--offset").unwrap_or(0)
  let limit = opts.number("--limit").unwrap_or(20)
  guard !query.is_empty() &&
    query.iter().count() <= 256 &&
    !query.contains("\u{0}") &&
    ["subject", "header", "body", "attachment"].contains(kind) &&
    offset >= 0 &&
    limit >= 1 &&
    limit <= 100 &&
    (mode == "plain-text" || (html && kind == "body")) else {
    fail("Unsupported search parameters")
  }
  guard (kind == "header") == (header != None) else {
    fail("--header required only for header search")
  }
  let wanted = header.unwrap_or("subject").to_lower()
  guard !wanted.is_empty() &&
    wanted.length() <= 78 &&
    wanted
    .iter()
    .all(c => c.is_ascii_alphabetic() || c.is_ascii_digit() || c == '-') else {
    fail("Invalid header name")
  }
  let catalog = mail_catalog(raw, false, all_headers=true, html~, attachments~)
  let hash = value(catalog, "mailbox_digest")
  guard opts.flags.get("--mailbox-digest").unwrap_or(hash) == hash else {
    fail("Mailbox digest differs")
  }
  let mut count = 0
  let hits = []
  for msg in list(catalog, "messages") {
    fn visit(content : String, locator : Json) -> Unit raise {
      guard content.find(query) is Some(p) else { return }
      if count >= offset && hits.length() < limit {
        let position = content[:p].iter().count()
        let start = (position - 40).max(0)
        let row = subset(msg, [
          "ordinal", "message_digest", "source_start_byte", "source_end_byte",
        ])
        let o = obj(row)
        o["mailbox_digest"] = Json::string(hash)
        o["field"] = Json::string(kind)
        for k, v in obj(locator) {
          o[k] = v
        }
        o["match_character"] = @json.to_json(position)
        o["excerpt_start_character"] = @json.to_json(start)
        o["excerpt"] = Json::string(
          String::from_iter(content.iter().drop(start).take(336)),
        )
        hits.push(row)
      }
      count += 1
    }
    if kind == "body" || attachments {
      for part in list(msg, "parts") {
        let id = field(part, "part")
        if attachments && obj(part).get("attachment_available") == Some(true) {
          let locator : Json = {
            "mime_locator": id,
            "attachment": { "part": id, "mode": "plain-text-attachment" },
          }
          for
            k in [
              "filename", "content_type", "charset", "transfer_encoding", "decoded_content_digest",
              "decoded_content_bytes", "interpretation",
            ] {
            obj(locator)[k] = field(part, k)
          }
          visit(value(part, "text"), locator)
        } else if !attachments &&
          field(part, "body_available") == true &&
          value(part, "content_type") ==
          (if html { "text/html" } else { "text/plain" }) {
          visit(value(part, "text"), { "mime_locator": id })
        }
      }
    } else {
      for i, h in list(msg, "headers") {
        if value(h, "name").to_lower() == wanted {
          visit(value(h, "decoded_value"), {
            "mime_locator": "1",
            "header_name": field(h, "name"),
            "header_index": i + 1,
          })
        }
      }
    }
  }
  let interpretation = if attachments {
    "Case-sensitive literal decoded attachment-text discovery; one hit per matching explicitly disposed text/plain attachment. Unsupported attachments remain opaque. Filenames are untrusted metadata, never identities or paths. Message byte spans include the original Unix envelope. Explicitly copy chosen ordinal and attachment locator into a digest-bound v4 review plan; no selection, decision, sender authority or receiver acceptance is inferred."
  } else if html {
    "Case-sensitive literal static HTML-text discovery; one hit per matching inline text/html MIME part. Not rendered appearance; omissions and hidden text limitations are recorded by catalog --html-text. Message byte spans include the original Unix envelope. No identity, threading, selection or approval inferred."
  } else {
    "Case-sensitive literal decoded-text discovery; one hit per matching header or inline text/plain MIME part. Message byte spans include the original Unix envelope. No identity, threading, selection or approval inferred."
  }
  let version = if attachments { "3" } else if html { "2" } else { "1" }
  {
    "format": "moonchat.mbox-search.v" + version,
    "mailbox_digest": hash,
    "query": query,
    "field": kind,
    "header": optional(header),
    "offset": offset,
    "limit": limit,
    "total_hits": count,
    "next_offset": if offset + hits.length() < count {
      @json.to_json(offset + hits.length())
    } else {
      Json::null()
    },
    "results": hits,
    "interpretation": interpretation,
  }
}

///|
async fn mail(args : ArrayView[String], eml : Bool) -> String {
  guard args.length() >= 2 else {
    fail("Expected catalog, search, thread, agenda, preview or bundle")
  }
  let mode = args[0]
  if mode == "catalog" {
    let opts = options(args[1:], flags=[], switches=[
      "--html-text", "--attachment-text",
    ])
    guard opts.args is [path] else { fail("Expected mail source") }
    return text(
      mail_catalog(
        read_file(path),
        eml,
        html=opts.flags.contains("--html-text"),
        attachments=opts.flags.contains("--attachment-text"),
      ),
    )
  }
  if mode == "thread" && !eml {
    let opts = options(args[1:], flags=[
      "--message-id", "--ordinal", "--mailbox-digest",
    ])
    guard opts.args is [path] else { fail("Expected mailbox") }
    return text(thread_mail(read_file(path), opts))
  }
  if mode == "search" && !eml {
    let opts = options(args[1:], flags=[
      "--field", "--header", "--offset", "--limit", "--body-mode", "--mailbox-digest",
    ])
    guard opts.args is [path, query] else { fail("Expected mailbox and query") }
    return text(mail_search(read_file(path), query, opts))
  }
  guard ["agenda", "preview", "bundle"].contains(mode) else {
    fail("Unsupported mail operation")
  }
  let opts = options(args[1:], flags=["--composer"])
  guard opts.args is [agenda, path, selection] else {
    fail("Expected agenda, mail snapshot and selection")
  }
  let raw = read_file(path)
  let plan = load(read_file(selection))
  let version = value(plan, "format")
  let catalog = mail_catalog(
    raw,
    eml,
    html=version.has_suffix(".v2"),
    attachments=version.has_suffix(".v3") || version.has_suffix(".v4"),
  )
  let prepared = select_mail(load(read_file(agenda)), plan, catalog, eml)
  compile(prepared, raw, opts.flags.get("--composer").unwrap_or(""), mode)
}

///|
pub async fn mbox() -> Unit {
  output("review-mbox", args => mail(args, false))
}

///|
pub async fn eml() -> Unit {
  output("review-eml", args => mail(args, true))
}
