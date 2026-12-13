///|
/// Split once at each boundary to represent crossing and nested ranges.
fn Packet::annotate(page : Packet, doc : Document) -> Unit raise {
  let starts : Map[Int32, Array[String]] = Map([])
  let ends : Map[Int32, Int32] = Map([])
  let edges = Map([])
  edges[0] = true
  edges[doc.chars.length()] = true
  for id, item in doc.comments {
    let a = integer(field(item, "start_offset"))
    let b = integer(field(item, "end_offset"))
    if !starts.contains(a) {
      starts[a] = []
    }
    starts[a].push(id)
    edges[a] = true
    edges[b] = true
    if b > a {
      ends[b] = ends.get(b).unwrap_or(0) + 1
    }
  }
  let order = edges.keys().to_array()
  order.sort()
  let mut active = 0
  for i, pos in order {
    active -= ends.get(pos).unwrap_or(0)
    for id in starts.get(pos).unwrap_or([]) {
      let item = doc.comments[id]
      let kind = if integer(field(item, "end_offset")) > pos {
        active += 1
        "range"
      } else if value(item, "anchor_kind") == "point" {
        "point"
      } else {
        "empty range"
      }
      page.add(
        "<a class=\"marker\" id=\"source-" +
        id +
        "\" href=\"#comment-" +
        id +
        "\" aria-label=\"Comment " +
        id +
        ", " +
        kind +
        " at offset " +
        pos.to_string() +
        "\">[" +
        id +
        "]</a>",
      )
    }
    if i + 1 == order.length() {
      break
    }
    let content = html_text(String::from_array(doc.chars[pos:order[i + 1]]))
    if active == 0 {
      page.add(content)
    } else {
      let css = if active > 1 { " class=\"overlap\"" } else { "" }
      page.add(
        "<mark" +
        css +
        " title=\"Annotated passage: " +
        active.to_string() +
        " active comment range(s)\">" +
        content +
        "</mark>",
      )
    }
  }
}

///|
fn word_packet(
  doc : Document,
  agenda_raw~ : Bytes? = None,
  seed~ : Bytes? = None,
  author~ : Bool = false,
  limit~ : Int32 = 33554432,
) -> String raise {
  let page : Packet = {
    out: StringBuilder(),
    bytes: 0,
    limit: Int32::min(limit, 33554432),
  }
  let plan_view = agenda_raw is Some(_) && !author
  let links = Map([])
  let mut markup = ""
  let mut policy = ""
  let mut script_tag = ""
  if agenda_raw is Some(raw) {
    let agenda = load(raw)
    editable(agenda)
    let plan : Json = match seed {
      Some(bytes) => load(bytes)
      None => {
        guard author else {
          fail("Provide a selection plan or explicitly enable --authoring")
        }
        {
          "format": "moonchat.docx-review.v1",
          "document_digest": field(doc.catalog, "document_digest"),
          "comments": [],
        }
      }
    }
    let hash = match seed {
      Some(bytes) => digest(bytes)
      None => "No initial selection recipe"
    }
    let next = if seed is Some(_) {
      let result = import_comments(
        agenda,
        plan,
        doc.catalog,
        document=Some(doc),
      )
      editable(result)
      result
    } else {
      agenda
    }
    if author {
      let script = author_controller(doc, agenda, plan)
      policy = "script-src 'sha256-" + csp_hash(script) + "'; "
      script_tag = "<script>" + script + "</script>"
      markup = render(@pages.author_form(), {
        "agenda": planning(agenda, [], digest(raw), hash, links),
      })
    } else {
      markup = planning(next, list(plan, "comments"), digest(raw), hash, links)
    }
  }
  let title = if author {
    "Word review authoring"
  } else if plan_view {
    "Word review planning packet"
  } else {
    "Word comment reading packet"
  }
  let heading = if !author && !plan_view {
    "Word comments in context"
  } else {
    title
  }
  let notice = if author {
    "Only the local authoring controls execute; nothing is fetched."
  } else {
    "Nothing is fetched or executed."
  }
  let css = if author { @pages.author_style() } else { "" }
  page.add(
    "<!doctype html>\n<html lang=\"en\"><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1\"><meta http-equiv=\"Content-Security-Policy\" content=\"default-src 'none'; style-src 'unsafe-inline'; " +
    policy +
    "base-uri 'none'; form-action 'none'\"><title>MoonChat · " +
    title +
    "</title><style>" +
    @pages.word_style() +
    css +
    "</style></head><body>",
  )
  page.add(
    "<header id=\"top\"><h1>" +
    heading +
    "</h1><p>A local MoonChat reading packet of classic Word comments and logical document text.</p><p class=\"notice\"><strong>Evidence only.</strong> Displayed authors and dates are unverified document metadata. Comments, including words such as “approved,” are not human decision receipts. This packet neither validates a review bundle nor changes review status.</p><p>This is logical text, not Word layout: formatting, numbering and hidden-text visibility are not rendered. All main-body text is included. " +
    notice +
    "</p><dl>",
  )
  for
    (k, label) in [
      ("document_digest", "Exact DOCX SHA-256"),
      ("document_part", "Document part"),
      ("document_xml_digest", "Document XML SHA-256"),
      ("comments_part", "Comments part"),
      ("comments_xml_digest", "Comments XML SHA-256"),
      ("offset_unit", "Offsets"),
    ] {
    page.property(label, value(doc.catalog, k))
  }
  page.add(
    "</dl><p>" +
    doc.comments.length().to_string() +
    " comments · " +
    doc.chars.length().to_string() +
    " logical text characters. Every comment is included; none is filtered or resolved here.</p></header>",
  )
  if plan_view {
    page.add(
      "<p class=\"notice\">Draft planning view. Proposed notes and decision prompts are linked to the exact source below. <a href=\"#planning\">Read draft review plan</a>. No native review validation has run.</p>",
    )
  }
  page.add(
    "<nav aria-label=\"Packet navigation\"><a href=\"#document\">Read document</a> · <a href=\"#comments\">Read comments</a><ul>",
  )
  for id, item in doc.comments {
    page.add(
      "<li><a href=\"#comment-" +
      id +
      "\">Comment " +
      id +
      "</a> · <bdi>" +
      display(item, "author", missing="Author not recorded") +
      "</bdi> · <a href=\"#source-" +
      id +
      "\">Source</a></li>",
    )
  }
  page.add("</ul></nav>")
  page.add(markup)
  page.add(
    "<main class=\"layout\"><section id=\"document\" aria-labelledby=\"document-heading\"><h2 id=\"document-heading\">Document text</h2><p class=\"muted\">Blue numbered links locate comment starts or point anchors. Gold text is annotated; darker gold indicates overlapping ranges. A point or empty range selects no text. Follow a number to its comment.</p><pre id=\"document-text\"><span></span>",
  )
  page.annotate(doc)
  page.add(
    "</pre></section><section id=\"comments\" aria-labelledby=\"comments-heading\"><h2 id=\"comments-heading\">Comments</h2><p class=\"muted\">Listed in main-document comment-reference order, as in the existing catalog. IDs identify Word comments, not verified people or decisions.</p>",
  )
  for id, item in doc.comments {
    let a = integer(field(item, "start_offset"))
    let b = integer(field(item, "end_offset"))
    page.add(
      "<article id=\"comment-" +
      id +
      "\" aria-labelledby=\"heading-" +
      id +
      "\"><h3 id=\"heading-" +
      id +
      "\">Comment " +
      id +
      "</h3>",
    )
    if author {
      page.add(
        "<p><button type=\"button\" id=\"author-select-" +
        id +
        "\">Select for review</button> · <a href=\"#authoring\">Authoring controls</a></p>",
      )
    }
    if plan_view {
      if links.get(id) is Some(target) {
        page.add(
          "<p><a href=\"#" +
          target +
          "\">Read proposed review item and decisions</a></p>",
        )
      } else {
        page.add(
          "<p>Not selected in this plan. This original comment is retained; omission is not resolution.</p>",
        )
      }
    }
    page.add("<dl>")
    for
      (k, label) in [
        ("author", "Author metadata"),
        ("initials", "Initials metadata"),
        ("date", "Date metadata"),
      ] {
      page.add(
        "<dt>" +
        label +
        "</dt><dd><bdi>" +
        display(item, k, missing="Not recorded") +
        "</bdi></dd>",
      )
    }
    let original = if author {
      " id=\"author-original-text-" + id + "\""
    } else {
      ""
    }
    page.add(
      "<dt>Anchor</dt><dd>" +
      value(item, "anchor_kind") +
      " · [" +
      a.to_string() +
      ", " +
      b.to_string() +
      ") · <a href=\"#source-" +
      id +
      "\">Go to source</a></dd></dl><h4>Comment text</h4><pre class=\"comment-text\"" +
      original +
      "><span></span>" +
      display(item, "text") +
      "</pre>",
    )
    if b > a {
      let quote_id = if author {
        " id=\"author-quote-text-" + id + "\""
      } else {
        ""
      }
      page.add(
        "<h4>Anchored passage</h4><pre class=\"quote\"" +
        quote_id +
        "><span></span>" +
        display(item, "quote") +
        "</pre>",
      )
      let missing = b - a - value(item, "quote").char_length()
      if missing > 0 {
        page.add(
          "<p class=\"muted\">Excerpt stops after " +
          "2000" +
          " characters; " +
          missing.to_string() +
          " more remain in the full <a href=\"#source-" +
          id +
          "\">source range [" +
          a.to_string() +
          ", " +
          b.to_string() +
          ")</a>.</p>",
        )
      }
    } else {
      let kind = if value(item, "anchor_kind") == "point" {
        "point anchor"
      } else {
        "empty range"
      }
      page.add(
        "<p class=\"muted\">No text selected: " +
        kind +
        ". Nearby words are context, not a quoted selection.</p>",
      )
    }
    page.add("<p><a href=\"#top\">Back to packet header</a></p></article>")
  }
  if plan_view {
    page.add(
      "<p>Use the <a href=\"#planning\">draft review plan</a> above to inspect curator notes and proposed decisions.</p>",
    )
  }
  let verb = if plan_view { "not verify" } else { "not supply" }
  page.add(
    "</section></main><footer><p>Keep this reading packet with the exact original DOCX. A later Word save changes its digest and requires a new packet. Use the existing catalog and explicit selection plan to import comments into a pending agenda; this packet does " +
    verb +
    " participants, decision owners or receipts.</p></footer>" +
    script_tag +
    "</body></html>\n",
  )
  page.out.to_string()
}
