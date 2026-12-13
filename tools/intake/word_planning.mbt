///|
priv struct Packet {
  out : StringBuilder
  mut bytes : Int32
  limit : Int32
}

///|
fn Packet::add(page : Packet, s : String) -> Unit raise {
  page.bytes += @utf8.encode(s).length()
  guard page.bytes <= page.limit else { fail("Word packet exceeds 32 MiB") }
  page.out.write_string(s)
}

///|
fn html_text(s : String) -> String {
  escape(s).replace_all(old="\r", new="&#13;")
}

///|
fn display(row : Json, key : String, missing~ : String = "") -> String raise {
  let s = match field(row, key) {
    String(v) => v
    n => n.stringify()
  }
  if s == "" {
    missing
  } else {
    html_text(s)
  }
}

///|
fn Packet::property(page : Packet, label : String, v : String) -> Unit raise {
  page.add("<dt>" + label + "</dt><dd><code>" + html_text(v) + "</code></dd>")
}

///|
fn planning(
  agenda : Json,
  choices : Array[Json],
  agenda_hash : String,
  plan_hash : String,
  links : Map[String, String],
) -> String raise {
  let page : Packet = { out: StringBuilder(), bytes: 0, limit: 33554432, }
  let items = list(agenda, "items")
  let people = list(agenda, "participants")
  let roster = Map([])
  for person in people {
    let id = value(person, "participant_id")
    roster[id] = display(person, "display_name") +
      " (" +
      html_text(id) +
      ", " +
      value(person, "participant_kind") +
      ")"
  }
  page.add(
    "<section id=\"planning\" aria-labelledby=\"planning-heading\"><h2 id=\"planning-heading\">Draft review plan</h2><p class=\"notice\"><strong>Preparation only; not a validated review.</strong> These are proposed discussion items and decision requests. No decisions have been collected or inferred. Native review_compose validation, human identity verification and receipt capture remain separate. A named human here is the planner’s assignment, not an authenticated reviewer.</p><dl>",
  )
  for
    (k, label) in [
      ("review_id", "Review ID"),
      ("conversation_id", "Conversation ID"),
      ("source_artifact_ref", "Portable source reference"),
      ("source_revision_id", "Planned source revision"),
      ("recorded_at", "Planner-provided recorded time"),
    ] {
    page.property(label, value(agenda, k))
  }
  page.property("Exact input agenda SHA-256", agenda_hash)
  page.property("Exact selection plan SHA-256", plan_hash)
  let selected = Map([])
  for choice in choices {
    selected[value(choice, "key")] = choice
  }
  let requests : Map[String, Array[(Int32, Json)]] = Map([])
  let mut count = 0
  for i, item in items {
    for decision in list(item, "decisions") {
      let id = value(decision, "reviewer")
      if !requests.contains(id) {
        requests[id] = []
      }
      requests[id].push((i, decision))
      count += 1
    }
  }
  page.add(
    "</dl><p>" +
    items.length().to_string() +
    " planned items · " +
    count.to_string() +
    " proposed decision requests · " +
    choices.length().to_string() +
    " selected Word comments. All original comments are retained below.</p>",
  )
  page.add("<h3>People named in this plan</h3><ul>")
  for person in roster.values() {
    page.add("<li><bdi>" + person + "</bdi></li>")
  }
  page.add(
    "</ul><nav aria-label=\"Proposed decisions by reviewer\"><h3>What is each reviewer being asked?</h3>",
  )
  fn anchor(i : Int32) -> String {
    "plan-item-" + (i + 1).to_string()
  }
  for id, person in roster {
    guard requests.get(id) is Some(rows) else { continue }
    page.add(
      "<h4><bdi>" +
      person +
      "</bdi> · " +
      rows.length().to_string() +
      " request(s)</h4><ul>",
    )
    for (i, decision) in rows {
      page.add(
        "<li><a href=\"#" +
        anchor(i) +
        "\">" +
        display(items[i], "key") +
        "</a>: " +
        "<span class=\"prompt-summary\">" +
        display(decision, "prompt") +
        "</span></li>",
      )
    }
    page.add("</ul>")
  }
  if requests.is_empty() {
    page.add(
      "<p>No decision requests are proposed. This is not evidence of completed review.</p>",
    )
  }
  page.add("</nav><h3>Planned discussion, in import order</h3>")
  for i, item in items {
    let key = value(item, "key")
    page.add(
      "<article id=\"" +
      anchor(i) +
      "\"><h4>" +
      html_text(key) +
      " · " +
      value(item, "kind") +
      "</h4><p>Proposed author: <bdi>" +
      roster[value(item, "author")] +
      "</bdi></p>",
    )
    let (title, body) = if selected.get(key) is Some(choice) {
      let id = value(choice, "comment_id")
      links[id] = anchor(i)
      page.add(
        "<p>Selected Word comment " +
        id +
        ": <a href=\"#source-" +
        id +
        "\">Read anchored passage</a> · <a href=\"#comment-" +
        id +
        "\">Read original comment and metadata</a>.</p>",
      )
      ("Curator note", display(choice, "note"))
    } else {
      page.add(
        "<p>Existing agenda item. No Word anchor has been asserted for this item.</p>",
      )
      ("Existing item body", display(item, "body"))
    }
    page.add(
      "<h5>" +
      title +
      "</h5><pre class=\"plan-note\"><span></span>" +
      body +
      "</pre>",
    )
    page.add("<h5>Proposed decision requests</h5>")
    let decisions = list(item, "decisions")
    if decisions.is_empty() {
      page.add(
        "<p>No decision requested for this item. It is discussion only.</p>",
      )
    } else {
      page.add("<ul>")
      for d in decisions {
        page.add(
          "<li><bdi>" +
          roster[value(d, "reviewer")] +
          "</bdi><pre class=\"decision-prompt\"><span></span>" +
          display(d, "prompt") +
          "</pre></li>",
        )
      }
      page.add("</ul>")
    }
    page.add("<h5>Evidence references (not fetched)</h5><ul>")
    for entry in list(item, "evidence_refs") {
      guard entry is String(path) else { fail("Invalid evidence reference") }
      page.add("<li><code>" + html_text(path) + "</code></li>")
    }
    page.add(
      "</ul><p><a href=\"#planning\">Back to review plan</a></p></article>",
    )
  }
  page.add(
    "<p>Continue with the same agenda, DOCX and selection plan using the importer’s agenda, preview or bundle command and a trusted native composer. This page is not importable evidence and does not authorize sending it to anyone. Keep the original input files.</p></section>",
  )
  page.out.to_string()
}

///|
/// Prefix costs use Unicode code point offsets, matching Word anchors.
/// Count escaped JSON bytes once, even for many overlapping ranges.
fn author_controller(
  doc : Document,
  agenda : Json,
  plan : Json,
) -> String raise {
  let prefix = [0]
  let mut cost = 0
  for ch in doc.chars {
    cost += match ch {
      '"' | '\\' | '\n' | '\r' | '\t' | '\b' | '\u{c}' => 2
      c if c < ' ' => 6
      c if c.to_int() < 128 => 1
      c if c.to_int() < 2048 => 2
      c if c.to_int() < 65536 => 3
      _ => 4
    }
    prefix.push(cost)
  }
  let comments : Array[Json] = []
  for id, item in doc.comments {
    let a = integer(field(item, "start_offset"))
    let b = integer(field(item, "end_offset"))
    let row = copy_json(item)
    obj(row)["quote"] = ""
    let suffix = word_evidence(
      value(agenda, "source_artifact_ref"),
      doc.catalog,
      row,
    )
    comments.push({
      "comment_id": id,
      "anchor_kind": field(item, "anchor_kind"),
      "start_offset": a,
      "end_offset": b,
      "evidence_bytes": @utf8.encode(suffix).length() + prefix[b] - prefix[a],
    })
  }
  controller(@pages.author(), {
    "agenda": agenda,
    "plan": plan,
    "comments": comments,
  })
}
