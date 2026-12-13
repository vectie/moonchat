///|
/// A workbench owns two immutable snapshots and revocable, in-memory
/// downloads. No capability, selection, or decoded message is persisted.
priv struct Workbench {
  agenda : Json
  agenda_hash : String
  raw : Bytes
  catalog : Json
  composer : String
  lockfile : String
  mut attachments : Json?
  mut draft : String?
  mut bundle : String?
}

///|
fn canonical(v : Json) -> Json {
  match v {
    Object(o) => {
      let keys = o.keys().to_array()
      keys.sort_by(String::lexical_compare)
      let out = Map([])
      for k in keys {
        out[k] = canonical(o[k])
      }
      Json::object(out)
    }
    Array(a) => Json::array(a.map(canonical))
    _ => v
  }
}

///|
fn workbench(
  agenda : Json,
  raw : Bytes,
  composer : String,
  lockfile : String,
) -> Workbench raise {
  check_shape(agenda)
  guard composer.has_prefix("/") && lockfile.has_prefix("/") else {
    fail("Composer and native lock require absolute paths")
  }
  let agenda_hash = digest(
    @utf8.encode(canonical(agenda).stringify(escape_slash=false)),
  )
  {
    agenda,
    agenda_hash,
    raw,
    catalog: mail_catalog(raw, false),
    composer,
    lockfile,
    attachments: None,
    draft: None,
    bundle: None,
  }
}

///|
fn Workbench::state(w : Workbench, attachments : Bool) -> Json raise {
  if attachments && w.attachments is None {
    w.attachments = Some(mail_catalog(w.raw, false, attachments=true))
  }
  {
    "agenda": w.agenda,
    "catalog": if attachments {
      w.attachments.unwrap()
    } else {
      w.catalog
    },
    "attachment_opt_in": attachments,
    "agenda_digest": w.agenda_hash,
  }
}

///|
fn Workbench::revoke(w : Workbench) -> Unit {
  w.bundle = None
  w.draft = None
}

///|
fn Workbench::choices(
  w : Workbench,
  document : Json,
  draft : Bool,
) -> Array[Json] raise {
  if draft {
    exact(document, ["format", "agenda_digest", "mailbox_digest", "selections"])
    guard value(document, "format") == "moonchat.mailbox-review-draft.v1" else {
      fail("Unsupported draft format")
    }
    guard value(document, "agenda_digest") == w.agenda_hash else {
      fail("draft agenda digest differs")
    }
  } else {
    exact(document, ["mailbox_digest", "selections"])
  }
  guard value(document, "mailbox_digest") == value(w.catalog, "mailbox_digest") else {
    fail("mailbox digest differs")
  }
  let choices = list(document, "selections")
  guard choices.length() <= 100 && (draft || !choices.is_empty()) else {
    fail("Invalid number of selections")
  }
  let people = Map([])
  for p in list(w.agenda, "participants") {
    people[value(p, "participant_id")] = value(p, "participant_kind")
  }
  let seen = Map([])
  for c in choices {
    let attachment = obj(c).contains("attachment")
    let name = if attachment { "attachment" } else { "body" }
    exact(c, ["ordinal", "key", "kind", "author", "note", "decisions", name])
    let ordinal = integer(field(c, "ordinal"))
    guard ordinal > 0 &&
      list(w.catalog, "messages").get(ordinal - 1) is Some(message) else {
      fail("Unknown message")
    }
    let locator = field(c, name)
    exact(locator, ["part", "mode"])
    let part = required(locator, "part")
    guard value(locator, "mode") ==
      (if attachment { "plain-text-attachment" } else { "plain-text" }) else {
      fail("Unsupported draft selection mode")
    }
    let identity = "\{ordinal}/" + name + "/" + part
    guard !seen.contains(identity) else {
      fail("Duplicate message/part selection")
    }
    seen[identity] = true
    let parts = list(message, "parts")
    guard parts.any(row => {
      row is Object(o) &&
      o.get("part") == Some(Json::string(part)) &&
      o.get("content_type") == Some("text/plain") &&
      (if attachment {
        o.get("disposition") == Some("attachment")
      } else {
        o.get("body_available") == Some(true)
      })
    }) else {
      fail("Unavailable MIME part")
    }
    if !draft {
      continue
    }
    ignore(value(c, "key"))
    ignore(value(c, "note"))
    guard ["question", "objection", "proposal"].contains(value(c, "kind")) else {
      fail("Unsupported review kind")
    }
    let author = value(c, "author")
    guard author == "" || people.contains(author) else {
      fail("Unknown author")
    }
    let decisions = list(c, "decisions")
    guard decisions.length() <= 100 else { fail("Too many requests") }
    for d in decisions {
      exact(d, ["reviewer", "prompt"])
      ignore(value(d, "prompt"))
      let id = value(d, "reviewer")
      guard id == "" || people.get(id) == Some("human") else {
        fail("Draft reviewer must be human")
      }
    }
  }
  if draft && @utf8.encode(text(document)).length() > 1048576 {
    fail("Draft exceeds 1 MiB")
  }
  choices
}

///|
fn checksum(s : String) -> String {
  @crypto.bytes_to_hex_string(@crypto.sha256(@utf8.encode(s)))
}

///|
async fn Workbench::preview(w : Workbench, request : Json) -> Json {
  w.bundle = None
  let choices = w.choices(request, false)
  let mut next = w.agenda
  for item in choices {
    let attachment = obj(item).contains("attachment")
    guard !attachment || w.attachments is Some(_) else {
      fail("inspect text attachments explicitly first")
    }
    let plan : Json = {
      "format": if attachment {
        "moonchat.mbox-review.v4"
      } else {
        "moonchat.mbox-review.v2"
      },
      "mailbox_digest": field(request, "mailbox_digest"),
      "messages": [item],
    }
    next = select_mail(
      next,
      plan,
      if attachment {
        w.attachments.unwrap()
      } else {
        w.catalog
      },
      false,
    )
    guard @utf8.encode(text(next)).length() <= 8388608 else {
      fail("Candidate exceeds 8 MiB")
    }
  }
  let lock = @fs.open(w.lockfile, mode=ReadWrite, create_mode=OpenOrCreate)
  defer lock.close()
  lock.lock(Exclusive)
  defer lock.unlock()
  let preview = compile(next, w.raw, w.composer, "preview")
  let bundle = compile(next, w.raw, w.composer, "bundle")
  let bytes = @utf8.encode(bundle)
  guard bytes.length() <= 4194304 &&
    list(load(bytes), "decision_receipts").is_empty() else {
    fail("Expected pending bundle without receipts")
  }
  w.bundle = Some(bundle)
  {
    "preview": preview,
    "bundle_digest": checksum(bundle),
    "selected_count": choices.length(),
    "status": "pending; no human decisions recorded",
  }
}

///|
async fn Workbench::post(w : Workbench, path : String, request : Json) -> Json {
  match path {
    "attachments" => {
      guard request == { "inspect": true } else {
        fail("Explicit attachment inspection required")
      }
      w.state(true)
    }
    "preview" => w.preview(request)
    "draft/save" | "draft/open" => {
      w.revoke()
      let selections = w.choices(request, true)
      if path == "draft/open" {
        {
          "selections": selections,
          "status": "Draft reopened. Review your edits and preview again. Inspect attachments explicitly before including them.",
        }
      } else {
        let document = text(request)
        w.draft = Some(document)
        {
          "draft_digest": checksum(document),
          "status": "Draft prepared. Download the file to keep your unfinished edits.",
        }
      }
    }
    "invalidate" => {
      guard request == Json::empty_object() else {
        fail("Invalid invalidation request")
      }
      w.revoke()
      { "status": "preview and draft downloads revoked" }
    }
    _ => fail("Unknown action")
  }
}

///|
priv struct Reply {
  code : Int32
  body : String
  mime : String
  download : String
}

///|
fn reply(
  body : String,
  code~ : Int32 = 200,
  mime~ : String = "application/json",
  download~ : String = "",
) -> Reply {
  { code, body, mime, download, }
}

///|
fn Workbench::get(w : Workbench, path : String) -> Reply raise {
  match path {
    "" => reply(@pages.index(), mime="text/html")
    "app.js" => reply(@pages.app(), mime="text/javascript")
    "style.css" => reply(@pages.style(), mime="text/css")
    "catalog" => reply(text(w.state(false)))
    _ if w.bundle is Some(doc) && path == "bundle/" + checksum(doc) =>
      reply(doc, download="pending-review.json")
    _ if w.draft is Some(doc) && path == "draft/" + checksum(doc) =>
      reply(doc, download="unfinished-mailbox-review.json")
    _ => reply(text({ "error": "not found or preview unavailable" }), code=404)
  }
}

///|
async fn Workbench::handle(
  w : Workbench,
  conn : @http.ServerConnection,
  host : String,
  prefix : String,
) -> Unit {
  let mut revoke = false
  let result = try {
    let req = @async.with_timeout(10000, () => conn.read_request())
    let h = req.headers
    let origin = "http://" + host
    guard h.get("Host") == Some(host) &&
      h.get("Origin").unwrap_or(origin) == origin &&
      ["same-origin", "none"].contains(
        h.get("Sec-Fetch-Site").unwrap_or("none"),
      ) &&
      req.path.strip_prefix(prefix) is Some(rest) else {
      fail("Invalid local session or origin")
    }
    let path = rest.to_owned()
    match req.meth {
      Get => w.get(path)
      Post => {
        revoke = ["preview", "draft/open", "draft/save", "invalidate"].contains(
          path,
        )
        guard h.get("Content-Type") == Some("application/json") &&
          !h.contains("Transfer-Encoding") else {
          fail("Expected unchunked application/json")
        }
        let count = decimal(h.get("Content-Length").unwrap_or("0"))
        guard count > 0 && count <= 1048576 else {
          fail("Request exceeds 1 MiB or is empty")
        }
        let raw = @async.with_timeout(10000, () => conn.read_exactly(count))
        let doc = load(raw)
        if !revoke && path != "attachments" {
          reply(text({ "error": "unknown action" }), code=404)
        } else {
          reply(text(w.post(path, doc)))
        }
      }
      _ => reply(text({ "error": "unsupported method" }), code=405)
    }
  } catch {
    reason => {
      if revoke {
        w.revoke()
      }
      reply(text({ "error": reason.to_string() }), code=400)
    }
  }
  let bytes = @utf8.encode(result.body)
  let headers : @http.Headers = {
    "Content-Type": result.mime + "; charset=utf-8",
    "Content-Length": bytes.length().to_string(),
    "Cache-Control": "no-store",
    "X-Content-Type-Options": "nosniff",
    "Referrer-Policy": "no-referrer",
    "Content-Security-Policy": "default-src 'none'; script-src 'self'; style-src 'self'; connect-src 'self'; base-uri 'none'; frame-ancestors 'none'; form-action 'none'",
  }
  if result.download != "" {
    headers["Content-Disposition"] = "attachment; filename=\"" +
      result.download +
      "\""
  }
  conn.send_response(
    result.code,
    if result.code == 200 {
      "OK"
    } else {
      "Rejected"
    },
    extra_headers=headers,
  )
  conn.write(bytes)
  conn.end_response()
}

///|
pub async fn mbox_workbench() -> Unit {
  let opts = options(@env.args()[1:], flags=[
    "--composer", "--native-lock", "--port",
  ])
  guard opts.args is [agenda, source] &&
    opts.flags.get("--composer") is Some(composer) &&
    opts.flags.get("--native-lock") is Some(lockfile) &&
    @fs.can_execute(composer) else {
    fail(
      "Expected AGENDA MBOX --composer ABSOLUTE_EXECUTABLE --native-lock ABSOLUTE_LOCK [--port N]",
    )
  }
  let w = workbench(
    load(read_file(agenda)),
    read_file(source),
    composer,
    lockfile,
  )
  let port = opts.number("--port").unwrap_or(0)
  guard port >= 0 && port <= 65535 else { fail("Invalid port") }
  let rng = @fs.open("/dev/urandom", mode=ReadOnly)
  let prefix = "/" + @crypto.bytes_to_hex_string(rng.read_exactly(32)) + "/"
  rng.close()
  let server = @http.Server(
    @socket.Addr::parse("127.0.0.1:" + port.to_string()),
  )
  defer server.close()
  let host = "127.0.0.1:" + server.addr.port().to_string()
  @stdio.stdout.write(
    "Open your local browser: http://" +
    host +
    prefix +
    "\nFrozen local snapshots. Stop with Ctrl-C. Pending evidence only.\n",
  )
  while true {
    let (conn, _) = server.accept()
    defer conn.close()
    w.handle(conn, host, prefix) catch {
      _ => continue
    }
  }
}
