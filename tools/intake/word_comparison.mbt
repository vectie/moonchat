///|
fn comparison_packet(pair : WordComparison) -> String raise {
  let page : Packet = { out: StringBuilder(), bytes: 0, limit: 33554432, }
  let sides = [
    ("before", "Before", pair.before),
    ("after", "After", pair.after),
  ]
  let report = pair.report
  page.add(
    "<!doctype html>\n<html lang=\"en\"><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1\"><meta http-equiv=\"Content-Security-Policy\" content=\"default-src 'none'; style-src 'unsafe-inline'; base-uri 'none'; form-action 'none'\"><title>MoonChat · Word revision comparison</title><style>" +
    @pages.word_style() +
    "</style></head><body><header id=\"top\"><h1>Word revision comparison</h1><p class=\"notice\">Evidence only. Matching Word IDs are a comparison convenience, not proof of thread continuity. Removed comments are not resolved objections. No decisions, approval, participants or receipts are transferred.</p><p>You selected these two snapshots. Their relationship and author metadata are unverified. Full logical source text is retained below; Word formatting is not rendered.</p>",
  )
  page.add("<dl>")
  for (_, title, doc) in sides {
    for
      k in groups(
        "document_digest document_part document_xml_digest comments_part comments_xml_digest logical_text_digest",
      ) {
      page.add(
        "<dt>" +
        title +
        " " +
        k.replace_all(old="_", new=" ") +
        "</dt><dd><code>" +
        display(doc.catalog, k) +
        "</code></dd>",
      )
    }
  }
  let counts = []
  for k, n in obj(field(report, "counts")) {
    counts.push(n.stringify() + " " + k)
  }
  page.add("</dl><p>" + counts.join(" · ") + "</p>")
  for
    (key, label) in [
      ("archive_changed", "Archive changed"),
      ("logical_text_changed", "Logical text changed"),
      ("common_comment_order_changed", "Common comment order changed"),
    ] {
    let answer = if field(report, key) == true { "yes" } else { "no" }
    page.add("<p>" + label + ": " + answer + "</p>")
  }
  page.add(
    "</header><nav aria-label=\"Comparison navigation\"><a href=\"#source-before\">Before source</a> · <a href=\"#source-after\">After source</a><ul>",
  )
  let changes = list(report, "changes")
  for row in changes {
    let id = value(row, "comment_id")
    page.add(
      "<li><a href=\"#change-" +
      id +
      "\">Comment " +
      id +
      ": " +
      value(row, "status") +
      "</a></li>",
    )
  }
  page.add("</ul></nav><main><h2>Comment changes</h2>")
  for row in changes {
    let id = value(row, "comment_id")
    let status = value(row, "status")
    page.add(
      "<article id=\"change-" +
      id +
      "\"><h3>Comment " +
      id +
      " · " +
      status +
      "</h3>",
    )
    let fields : Array[String] = @json.from_json(field(row, "changed_fields"))
    if !fields.is_empty() {
      page.add(
        "<p>Changed: " +
        fields
        .join(", ")
        .replace_all(old="quote_digest", new="anchored passage") +
        "</p>",
      )
    }
    if status == "removed" {
      page.add(
        "<p class=\"notice\">Absent from the later snapshot. Original dissent remains below; absence is not resolution.</p>",
      )
    }
    page.add("<div class=\"layout\">")
    for (side, title, doc) in sides {
      page.add("<section><h4>" + title + "</h4>")
      guard doc.comments.get(id) is Some(item) else {
        page.add("<p>Not present in this snapshot.</p></section>")
        continue
      }
      page.add("<dl>")
      for
        k in groups(
          "author initials date anchor_kind start_offset end_offset quote_digest",
        ) {
        page.add(
          "<dt>" +
          k.replace_all(old="_", new=" ") +
          "</dt><dd>" +
          display(item, k, missing="Not recorded") +
          "</dd>",
        )
      }
      page.add(
        "</dl><h5>Comment text</h5><pre><span></span>" +
        display(item, "text") +
        "</pre><h5>Anchored passage</h5><pre><span></span>" +
        display(item, "quote") +
        "</pre>",
      )
      let omitted = integer(field(item, "quote_omitted_characters"))
      if omitted > 0 {
        page.add(
          "<p>Excerpt omits " +
          omitted.to_string() +
          " characters. Comparison uses the complete passage digest.</p>",
        )
      }
      if integer(field(item, "quote_characters")) == 0 {
        page.add("<p>No text selected. No neighboring words are inferred.</p>")
      }
      page.add(
        "<p><a href=\"#source-" +
        side +
        "\">Full " +
        side +
        " source</a>: Unicode code-point offsets [" +
        display(item, "start_offset") +
        ", " +
        display(item, "end_offset") +
        ").</p></section>",
      )
    }
    page.add("</div><p><a href=\"#top\">Back to summary</a></p></article>")
  }
  for (side, title, doc) in sides {
    page.add(
      "<section id=\"source-" +
      side +
      "\"><h2>" +
      title +
      " complete logical source</h2><pre><span></span>" +
      html_text(doc.source) +
      "</pre></section>",
    )
  }
  page.add(
    "</main><footer><p>Keep both original DOCX files. Use catalog on the later file and create a new explicit selection plan for the existing agenda importer. New bytes need new source binding; earlier decisions do not carry forward. This report neither edits an agenda nor establishes a hosted review journey.</p></footer></body></html>\n",
  )
  page.out.to_string()
}
