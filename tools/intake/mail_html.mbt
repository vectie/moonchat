///|
/// Static mail interpretation. No browser, stylesheet, resource or URL access.
priv struct Html {
  mut input : StringView
  mut events : Int32
  mut size : Int32
  chunks : Array[String]
  stack : Array[(String, Bool, String?)]
  omitted : Map[String, Int32]
}

///|
fn Html::event(h : Html) -> Unit raise {
  h.events += 1
  guard h.events <= 20000 else { fail("HTML exceeds 20000 parser events") }
}

///|
fn Html::hidden(h : Html) -> Bool {
  h.stack.last() is Some((_, true, _))
}

///|
fn Html::omit(h : Html, tag : String, reason : String) -> Unit {
  let key = tag + "|" + reason
  h.omitted[key] = h.omitted.get(key).unwrap_or(0) + 1
}

///|
fn Html::emit(h : Html, s : String) -> Unit raise {
  h.size += @utf8.encode(s).length()
  guard h.size <= 1048576 else { fail("HTML extracted text exceeds 1 MiB") }
  h.chunks.push(s)
}

///|
fn Html::inline(h : Html) -> Bool {
  h.chunks.last() is Some(chunk) && !chunk.has_suffix("\n")
}

///|
fn ascii_space(ch : Char) -> Bool {
  ch == ' ' || ch == '\t' || ch == '\n' || ch == '\r' || ch == '\u{c}'
}

///|
fn groups(s : String) -> Array[String] {
  s.split(" ").map(k => k.to_owned()).to_array()
}

///|
let void_tags : Array[String] = groups(
  "area base br col embed hr img input link meta param source track wbr",
)

///|
let blocks : Array[String] = groups(
  "address article aside blockquote caption dd details div dl dt figcaption figure footer h1 h2 h3 h4 h5 h6 header main nav ol p pre section summary table tbody tfoot thead tr ul li",
)

///|
let spans : Array[String] = groups(
  "a abbr b bdi bdo cite code del em i ins kbd mark q rp rt ruby s samp small span strong sub sup time u var html body td th",
)

///|
let suppressed : Array[String] = groups(
  "head script style template iframe object svg math canvas audio video form textarea select button noscript",
)

///|
fn Html::take(h : Html, s : String) -> Bool {
  if !h.input.has_prefix(s) {
    return false
  }
  h.input = h.input[s.length():]
  true
}

///|
fn Html::word(h : Html) -> String raise {
  let n = h.input
    .find_by(c => {
      ascii_space(c) ||
      c == '/' ||
      c == '>' ||
      c == '=' ||
      c == '<' ||
      c == '\'' ||
      c == '"'
    })
    .unwrap_or(h.input.length())
  guard n > 0 else { fail("Expected HTML name") }
  let s = h.input[:n].to_owned().to_lower()
  h.input = h.input[n:]
  s
}

///|
fn Html::through(h : Html, close : String) -> String raise {
  guard h.input.split_once(close) is Some((s, rest)) else {
    fail("Incomplete HTML")
  }
  h.input = rest
  s.to_owned()
}

///|
fn Html::element(h : Html) -> Unit raise {
  h.event()
  if h.take("!--") {
    ignore(h.through("-->"))
    h.omit("comment", "comment excluded")
    return
  }
  if h.take("!") {
    guard h
      .through(">")
      .to_lower()
      .replace_all(old="\t", new=" ")
      .replace_all(old="\n", new=" ")
      .split(" ")
      .filter(s => !s.is_empty())
      .to_array()
      is ["doctype", "html"] else {
      fail("Unsupported declaration")
    }
    h.omit("doctype", "declaration ignored")
    return
  }
  if h.take("/") {
    let name = h.through(">").trim().to_owned().to_lower()
    guard h.stack.pop() is Some((tag, hidden, href)) && tag == name else {
      fail("Unbalanced HTML")
    }
    if !hidden {
      if href is Some(link) {
        h.emit(
          " [link target: " +
          Json::string(link).stringify(escape_slash=false) +
          "]",
        )
      }
      if blocks.contains(tag) && h.inline() {
        h.emit("\n")
      }
    }
    return
  }
  let tag = h.word()
  let empty = void_tags.contains(tag)
  guard h.hidden() ||
    suppressed.contains(tag) ||
    spans.contains(tag) ||
    blocks.contains(tag) ||
    empty else {
    fail("Unsupported HTML element " + tag)
  }
  let seen = Map([])
  let mut href = None
  let hidden = h.hidden() || suppressed.contains(tag)
  while true {
    h.input = h.input.trim_start()
    if h.take(">") {
      break
    }
    if h.take("/>") {
      guard empty else { fail("Self-closing non-void HTML element") }
      break
    }
    let key = h.word()
    guard !seen.contains(key) else { fail("Duplicate HTML attribute") }
    seen[key] = true
    h.input = h.input.trim_start()
    if h.take("=") {
      h.input = h.input.trim_start()
      let raw = if h.take("\"") {
        h.through("\"")
      } else if h.take("'") {
        h.through("'")
      } else {
        let n = h.input.find_by(c => ascii_space(c) || c == '>').unwrap_or(0)
        guard n > 0 else { fail("Missing HTML attribute value") }
        let s = h.input[:n].to_owned()
        h.input = h.input[n:]
        s
      }
      if !hidden && tag == "a" && key == "href" {
        let link = unescape(raw)
        guard link.iter().count() <= 2048 && link.iter().all(c => c >= ' ') else {
          fail("Unsupported link")
        }
        href = Some(link)
      }
    }
  }
  if hidden && !h.hidden() {
    h.omit(tag, "element and its content excluded")
  }
  if !hidden {
    if !seen.is_empty() {
      h.omit(tag, "attributes ignored except quoted anchor href")
    }
    if blocks.contains(tag) && h.inline() {
      h.emit("\n")
    }
    if tag == "li" {
      h.emit("- ")
    }
    if (tag == "br" || tag == "hr") && h.inline() {
      h.emit("\n")
    }
    if (tag == "td" || tag == "th") && h.inline() {
      h.emit(" | ")
    }
    if empty && !["br", "hr", "wbr"].contains(tag) {
      h.omit(tag, "resource or void element omitted; nothing loaded")
    }
  }
  if !empty {
    h.stack.push((tag, hidden, href))
    guard h.stack.length() <= 64 else { fail("HTML nesting exceeds 64") }
  }
}

///|
fn reference_char(s : StringView) -> String raise {
  if s.strip_prefix("#") is Some(code) {
    let n = if code.has_prefix("x") || code.has_prefix("X") {
      guard code.length() > 1 && code[1:].iter().all(c => c.is_ascii_hexdigit()) else {
        fail("Invalid numeric reference")
      }
      @string.parse_int(code[1:], radix=16)
    } else {
      decimal(code)
    }
    guard n.to_char() is Some(c) &&
      (c >= ' ' || c == '\n' || c == '\t' || c == '\r') else {
      fail("Invalid numeric reference")
    }
    return c.to_string()
  }
  guard mappings.entities.get(s.to_owned() + ";") is Some(value) else {
    fail("Unknown named character reference")
  }
  value
}

///|
fn Html::data(h : Html) -> Unit raise {
  h.event()
  if h.take("&") {
    let len = h.input
      .find_by(c => !c.is_ascii_alphabetic() && !c.is_ascii_digit() && c != '#')
      .unwrap_or(h.input.length())
    if len > 0 && h.input.get_char(len) == Some(';') {
      let replacement = reference_char(h.input[:len])
      if !h.hidden() {
        h.emit(replacement)
      }
      h.input = h.input[len + 1:]
    } else if !h.hidden() {
      h.emit("&")
    }
    return
  }
  let len = h.input
    .find_by(c => c == '<' || c == '&')
    .unwrap_or(h.input.length())
  guard len > 0 else { fail("Invalid HTML text") }
  let chunk = h.input[:len]
  h.input = h.input[len:]
  if h.hidden() {
    return
  }
  let pre = h.stack.any(x => x.0 == "pre")
  let out = StringBuilder()
  let mut space = false
  for ch in chunk {
    guard ch >= ' ' || ch == '\n' || ch == '\t' || ch == '\r' else {
      fail("Unsupported HTML control")
    }
    if pre || !ascii_space(ch) {
      out.write_char(ch)
      space = false
    } else if !space {
      out.write_char(' ')
      space = true
    }
  }
  h.emit(out.to_string())
}

///|
fn html_mail(input : String) -> Json raise {
  guard input.iter().count() <= 1048576 else {
    fail("HTML input exceeds one million characters")
  }
  let h : Html = {
    input: input[:],
    events: 0,
    size: 0,
    chunks: [],
    stack: [],
    omitted: Map([]),
  }
  while !h.input.is_empty() {
    if h.take("<") {
      h.element()
    } else {
      h.data()
    }
  }
  guard h.stack.is_empty() else { fail("Unclosed HTML tags") }
  let keys = h.omitted.keys().to_array()
  keys.sort_by(String::lexical_compare)
  let omissions : Array[Json] = []
  for key in keys {
    let (tag, reason) = key.split_once("|").unwrap()
    omissions.push({
      "element": tag.to_owned(),
      "reason": reason.to_owned(),
      "count": h.omitted[key],
    })
  }
  {
    "text": h.chunks.join("").trim().to_owned(),
    "interpretation": "moonchat.static-html-text.v1",
    "omissions": omissions,
    "limitations": [
      "Static extracted text, not rendered appearance or verified sender identity.",
      "CSS, attributes, hidden and aria-hidden visibility, layout and reading order are not evaluated; hidden text can be included.",
      "Block/list/table separators are approximations; link targets are quoted strings, never opened.",
      "Scripts, styles, templates, embedded content and resources are omitted; no network or execution occurs.",
    ],
    "parser_events": h.events,
  }
}
