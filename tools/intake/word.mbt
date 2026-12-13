///|
let word_ns = "http://schemas.openxmlformats.org/wordprocessingml/2006/main"

///|
let rel_ns = "http://schemas.openxmlformats.org/package/2006/relationships"

///|
let office_ns = "http://schemas.openxmlformats.org/officeDocument/2006/relationships/"

///|
let types_ns = "http://schemas.openxmlformats.org/package/2006/content-types"

///|
fn part(archive : @zip.Archive, path : String) -> BytesView raise {
  guard archive.get(path) is Some(data) && data.length() <= 4194304 else {
    fail("Missing DOCX part or part exceeds 4 MiB: " + path)
  }
  data
}

///|
fn resolve_part(source : String, target : String) -> String raise {
  guard !target.is_empty() && !target.contains_any(chars="\\%?#:\u{0}") else {
    fail("Unsupported relationship target")
  }
  let path = []
  if !target.has_prefix("/") && !source.is_empty() {
    for item in source.split("/") {
      path.push(item.to_owned())
    }
    ignore(path.pop())
  }
  for item in target.split("/") {
    match item {
      "" | "." => ()
      ".." => {
        guard path.pop() is Some(_) else {
          fail("Relationship target escapes package")
        }
      }
      _ => path.push(item.to_owned())
    }
  }
  guard !path.is_empty() else { fail("Empty part path") }
  path.join("/")
}

///|
fn relationship(
  archive : @zip.Archive,
  source : String,
  kind : String,
) -> String raise {
  let path = if source.is_empty() {
    "_rels/.rels"
  } else if source.rev_find("/") is Some(pos) {
    source[:pos + 1].to_owned() +
    "_rels/" +
    source[pos + 1:].to_owned() +
    ".rels"
  } else {
    "_rels/" + source + ".rels"
  }
  let root = read_xml(part(archive, path), word=true)
  guard root.is_tag(rel_ns, "Relationships") else {
    fail("Unsupported relationships namespace")
  }
  let found = []
  let seen = Map([])
  for item in root.children {
    let id = item.attr("Id")
    guard item.is_tag(rel_ns, "Relationship") && id != "" && !seen.contains(id) else {
      fail("Invalid or duplicate relationship identity")
    }
    seen[id] = true
    let label = item.attr("Type")
    if label == office_ns + kind {
      guard item.attrs.get("TargetMode").unwrap_or("Internal") == "Internal" else {
        fail("External relationship unsupported")
      }
      found.push(resolve_part(source, item.attr("Target")))
    } else if kind == "comments" &&
      label.split("/").to_array().last().unwrap().has_prefix("comments") {
      fail("Extended and threaded comments are unsupported")
    }
  }
  guard found is [name] else {
    fail("Exactly one " + kind + " relationship is required")
  }
  name
}

///|
fn check_parts(
  archive : @zip.Archive,
  main : String,
  comments : String,
) -> Unit raise {
  let root = read_xml(part(archive, "[Content_Types].xml"), word=true)
  guard root.is_tag(types_ns, "Types") else {
    fail("Unsupported content type namespace")
  }
  let types = Map([])
  for part in root.children {
    if part.is_tag(types_ns, "Override") {
      let key = part.attr("PartName")
      guard !types.contains(key) else {
        fail("Duplicate content type override")
      }
      types[key] = part.attr("ContentType")
    }
  }
  let prefix = "application/vnd.openxmlformats-officedocument.wordprocessingml."
  guard types.get("/" + main) == Some(prefix + "document.main+xml") &&
    types.get("/" + comments) == Some(prefix + "comments+xml") else {
    fail("Only non-macro DOCX documents with classic comments are supported")
  }
}

///|
fn Element::word_attr(self : Element, key : String) -> String {
  self.attr("{" + word_ns + "}" + key)
}

///|
fn Element::comment_id(self : Element) -> String raise {
  let id = self.word_attr("id")
  guard !id.is_empty() &&
    id.length() <= 10 &&
    (id == "0" || !id.has_prefix("0")) &&
    id.iter().all(c => c.is_ascii_digit()) else {
    fail("Expected a canonical comment ID")
  }
  id
}

///|
let unsupported_tags : Array[String] = groups(
  "ins del moveFrom moveTo altChunk txbxContent instrText fldSimple fldChar sym delText drawing pict object footnoteReference endnoteReference",
)

///|
fn word_text(
  root : Element,
  marker : (String, String, Int32) -> Unit raise,
  body~ : Bool = false,
) -> String raise {
  let out = StringBuilder()
  let mut position = 0
  fn emit(s : String) -> Unit raise {
    position += s.char_length()
    guard !body || position <= 1048576 else {
      fail("Document exceeds 1,048,576 Unicode characters")
    }
    out.write_string(s)
  }
  fn visit(node : Element) -> Unit raise {
    guard node.ns !=
      "http://schemas.openxmlformats.org/officeDocument/2006/math" &&
      !node.is_tag(
        "http://schemas.openxmlformats.org/markup-compatibility/2006", "AlternateContent",
      ) else {
      fail("Unsupported equation or alternate content")
    }
    if node.ns == word_ns {
      guard !unsupported_tags.contains(node.tag) else {
        fail("Unsupported Word markup: " + node.tag)
      }
      match node.tag {
        "t" => emit(node.segments[0])
        "tab" => emit("\t")
        "br" | "cr" => emit("\n")
        "noBreakHyphen" => emit("\u{2011}")
        "softHyphen" => emit("\u{ad}")
        "commentRangeStart" | "commentRangeEnd" | "commentReference" =>
          marker(node.tag, node.comment_id(), position)
        _ => ()
      }
    }
    for child in node.children {
      visit(child)
    }
    if node.is_tag(word_ns, "p") {
      emit("\n")
    }
  }
  visit(root)
  out.to_string()
}

///|
priv struct Document {
  catalog : Json
  source : String
  chars : Array[Char]
  comments : Map[String, Json]
}

///|
fn Document::passage(
  self : Document,
  row : Json,
  max~ : Int32 = 1048576,
) -> String raise {
  let a = integer(field(row, "start_offset"))
  let b = integer(field(row, "end_offset"))
  guard a <= b && b <= self.chars.length() else {
    fail("Invalid anchor positions")
  }
  String::from_array(self.chars[a:Int32::min(a + max, b)])
}

///|
/// Never extract archive members. A range may overlap many other comments.
/// Materialize bounded previews by default and hydrate full selections on demand.
fn word_document(
  raw : Bytes,
  full~ : Bool = false,
  comparison~ : Bool = false,
) -> Document raise {
  let archive = @zip.read_all(
    raw,
    limits=@zip.ReadLimits(
      max_package_bytes=16777216,
      max_entries=2048,
      max_entry_uncompressed_bytes=33554432,
      max_total_uncompressed_bytes=33554432,
    ),
  )
  let seen = Map([])
  for entry in archive.entries() {
    let path = entry.name()
    guard !path.has_prefix("/") &&
      !path.contains("\\") &&
      !path.split("/").any(p => p == "..") &&
      !seen.contains(path) else {
      fail("Invalid or duplicate DOCX path")
    }
    seen[path] = true
  }
  let main = relationship(archive, "", "officeDocument")
  let annotations = relationship(archive, main, "comments")
  check_parts(archive, main, annotations)
  let main_data = part(archive, main)
  let comment_data = part(archive, annotations)
  let doc = read_xml(main_data, word=true)
  let root = read_xml(comment_data, word=true)
  guard doc.is_tag(word_ns, "document") &&
    root.is_tag(word_ns, "comments") &&
    doc.children.filter(e => e.is_tag(word_ns, "body")) is [body] else {
    fail("Expected one WordprocessingML body and a classic comments part")
  }
  let items : Map[String, Json] = Map([])
  guard root.children.length() >= 1 && root.children.length() <= 1000 else {
    fail("Expected 1–1000 comments")
  }
  for item in root.children {
    let id = item.comment_id()
    guard item.is_tag(word_ns, "comment") && !items.contains(id) else {
      fail("Invalid or duplicate comment")
    }
    let message = word_text(item, (_, _, _) => {
      fail("Nested anchors are unsupported")
    })
    let body = message.strip_suffix("\n").unwrap_or(message[:]).to_owned()
    guard !body.is_blank() else { fail("Empty comment") }
    items[id] = {
      "comment_id": id,
      "author": item.word_attr("author"),
      "initials": item.word_attr("initials"),
      "date": item.word_attr("date"),
      "text": body,
    }
  }
  let starts = Map([])
  let ends = Map([])
  let refs = Map([])
  let source = word_text(
    body,
    (tag, id, p) => {
      guard items.contains(id) else { fail("Unknown comment anchor") }
      let positions = match tag {
        "commentRangeStart" => starts
        "commentRangeEnd" => {
          guard starts.contains(id) else { fail("Range ends before start") }
          ends
        }
        _ => refs
      }
      guard !positions.contains(id) else { fail("Duplicate " + tag) }
      positions[id] = p
    },
    body=true,
  )
  guard starts.length() == ends.length() && refs.length() == items.length() else {
    fail("Every comment needs a reference and complete or absent range markers")
  }
  let rows = []
  let catalog : Json = {
    "format": "moonchat.docx-catalog.v1",
    "document_digest": digest(raw),
    "document_part": main,
    "comments_part": annotations,
    "document_xml_digest": digest(main_data),
    "comments_xml_digest": digest(comment_data),
    "offset_unit": "Unicode code points in logical document text; end exclusive",
    "comments": Json::array(rows),
  }
  let result : Document = {
    catalog,
    source,
    chars: source.iter().to_array(),
    comments: Map([]),
  }
  let mut budget = 33554432
  let digests : Map[(Int32, Int32), String] = Map([])
  for id, p in refs {
    let row = items[id]
    let fields = obj(row)
    let a = starts.get(id).unwrap_or(p)
    let b = ends.get(id).unwrap_or(p)
    guard b <= p else { fail("Comment reference precedes its range end") }
    fields["anchor_kind"] = if starts.contains(id) { "range" } else { "point" }
    fields["start_offset"] = @json.to_json(a)
    fields["end_offset"] = @json.to_json(b)
    let quote = result.passage(row, max=if full { 1048576 } else { 2000 })
    budget -= @utf8.encode(quote).length()
    guard budget >= 0 else { fail("Quoted ranges exceed 32 MiB") }
    fields["quote"] = Json::string(quote)
    if comparison {
      if !digests.contains((a, b)) {
        digests[(a, b)] = digest(@utf8.encode(result.passage(row)))
      }
      fields["quote_digest"] = Json::string(digests[(a, b)])
      fields["quote_characters"] = @json.to_json(b - a)
      fields["quote_omitted_characters"] = @json.to_json(
        b - a - quote.char_length(),
      )
    }
    rows.push(row)
    result.comments[id] = row
  }
  if comparison {
    obj(catalog)["logical_text"] = Json::string(source)
    obj(catalog)["logical_text_digest"] = Json::string(
      digest(@utf8.encode(source)),
    )
  }
  result
}
