///|
/// Local namespace-aware reader for WordprocessingML and JUnit.
/// All names are expanded before matching. No entity resolver, schema fetch,
/// XInclude, or external resource access is provided.
priv struct Element {
  ns : String
  tag : String
  attrs : Map[String, String]
  children : Array[Element]
  // Text preceding each child, followed by the trailing text.
  segments : Array[String]
}

///|
fn Element::is_tag(self : Element, ns : String, tag : String) -> Bool {
  self.ns == ns && self.tag == tag
}

///|
fn Element::attr(self : Element, key : String) -> String {
  self.attrs.get(key).unwrap_or("")
}

///|
fn Element::contents(self : Element) -> String {
  let out = StringBuilder()
  fn append(node : Element) {
    for i, c in node.children {
      out.write_string(node.segments[i])
      append(c)
    }
    out.write_string(node.segments[node.children.length()])
  }
  append(self)
  out.to_string()
}

///|
fn xml_char(c : Char) -> Bool {
  c == '\n' ||
  c == '\r' ||
  c == '\t' ||
  (c >= ' ' && c != '\u{fffe}' && c != '\u{ffff}')
}

///|
fn xml_decode(data : StringView) -> String raise {
  let out = StringBuilder()
  let mut rest = data
  while rest.split_once("&") is Some((s, t)) {
    out.write_string(s.to_owned())
    guard t.split_once(";") is Some((key, tail)) else {
      fail("Incomplete XML escape")
    }
    let c = match key {
      "amp" => '&'
      "lt" => '<'
      "gt" => '>'
      "apos" => '\''
      "quot" => '"'
      _ => {
        guard key.strip_prefix("#") is Some(raw) else {
          fail("Unsupported XML entity")
        }
        let hex = raw.has_prefix("x")
        let digits = if hex { raw[1:] } else { raw }
        guard !digits.is_empty() &&
          digits
          .iter()
          .all(c => if hex { c.is_ascii_hexdigit() } else { c.is_ascii_digit() }) &&
          @string.parse_int(digits, radix=if hex { 16 } else { 10 }).to_char()
          is Some(ch) &&
          xml_char(ch) else {
          fail("Invalid XML code point")
        }
        ch
      }
    }
    out.write_char(c)
    rest = tail
  }
  out.write_string(rest.to_owned())
  out.to_string()
}

///|
priv struct XmlCursor {
  mut rest : StringView
  mut remaining : Int32
  mut attribute_budget : Int32
}

///|
fn XmlCursor::take(self : XmlCursor, s : String) -> Bool {
  if self.rest.strip_prefix(s) is Some(t) {
    self.rest = t
    true
  } else {
    false
  }
}

///|
fn XmlCursor::space(self : XmlCursor) -> Bool {
  let t = self.rest.trim_start(chars=" \t\r\n")
  let changed = t.length() != self.rest.length()
  self.rest = t
  changed
}

///|
fn XmlCursor::through(self : XmlCursor, marker : String) -> StringView raise {
  guard self.rest.split_once(marker) is Some((left, right)) else {
    fail("Unclosed XML token")
  }
  self.rest = right
  left
}

///|
fn xml_initial(c : Char) -> Bool {
  let n = c.to_int()
  c == '_' ||
  c.is_ascii_alphabetic() ||
  (n >= 192 && n <= 214) ||
  (n >= 216 && n <= 246) ||
  (n >= 248 && n <= 767) ||
  (n >= 880 && n <= 893) ||
  (n >= 895 && n <= 8191) ||
  (n >= 8204 && n <= 8205) ||
  (n >= 8304 && n <= 8591) ||
  (n >= 11264 && n <= 12271) ||
  (n >= 12289 && n <= 55295) ||
  (n >= 63744 && n <= 64975) ||
  (n >= 65008 && n <= 65533) ||
  (n >= 65536 && n <= 983039)
}

///|
fn XmlCursor::name(self : XmlCursor) -> String raise {
  let n = self.rest
    .find_by(c => {
      !xml_initial(c) &&
      !c.is_ascii_digit() &&
      c != '-' &&
      c != '.' &&
      c != ':' &&
      c != '\u{b7}' &&
      !(c >= '\u{300}' && c <= '\u{36f}') &&
      c != '\u{203f}' &&
      c != '\u{2040}'
    })
    .unwrap_or(self.rest.length())
  let key = self.rest[:n].to_owned()
  self.rest = self.rest[n:]
  let parts = key.split(":").to_array()
  guard parts.length() <= 2 &&
    parts.all(part => part.get_char(0) is Some(c) && xml_initial(c)) else {
    fail("Invalid XML name")
  }
  key
}

///|
fn XmlCursor::misc(self : XmlCursor) -> Bool raise {
  if self.take("<!--") {
    let body = self.through("-->")
    guard !body.contains("--") && !body.has_suffix("-") else {
      fail("Malformed XML comment")
    }
    true
  } else if self.take("<?") {
    guard self.name().to_lower() != "xml" else {
      fail("Unexpected XML declaration")
    }
    ignore(self.through("?>"))
    true
  } else {
    false
  }
}

///|
fn xml_parts(
  names : Map[String, String],
  raw : String,
  attribute~ : Bool = false,
) -> (String, String) raise {
  if raw.split_once(":") is Some((prefix, name)) {
    guard names.get(prefix.to_owned()) is Some(ns) else {
      fail("Unbound XML namespace")
    }
    return (ns, name.to_owned())
  }
  (if attribute { "" } else { names.get("").unwrap_or("") }, raw)
}

///|
let xml_space = "http://www.w3.org/XML/1998/namespace"

///|
fn XmlCursor::node(
  self : XmlCursor,
  parent : Map[String, String],
  depth : Int32,
) -> Element raise {
  guard depth <= 256 && self.remaining > 0 && self.take("<") else {
    fail("Invalid or oversized XML tree")
  }
  self.remaining -= 1
  let raw = self.name()
  let mut names = parent
  let attrs = Map([])
  let mut empty = false
  while true {
    let sep = self.space()
    if self.take(">") {
      break
    }
    if self.take("/>") {
      empty = true
      break
    }
    guard sep && attrs.length() < 1024 else { fail("Invalid XML attributes") }
    let key = self.name()
    ignore(self.space())
    guard self.take("=") && !attrs.contains(key) else {
      fail("Missing value or repeated XML attribute")
    }
    ignore(self.space())
    let quote = if self.take("\"") {
      "\""
    } else if self.take("'") {
      "'"
    } else {
      fail("Unquoted XML attribute")
    }
    let token = self.through(quote)
    guard !token.contains("<") else { fail("Invalid XML attribute") }
    let v = xml_decode(
      token
      .to_owned()
      .replace_all(old="\n", new=" ")
      .replace_all(old="\t", new=" "),
    )
    attrs[key] = v
    if key == "xmlns" || key.has_prefix("xmlns:") {
      let p = if key == "xmlns" { "" } else { key[6:].to_owned() }
      guard (p == "" || v != "") &&
        p != "xmlns" &&
        (p == "xml") == (v == xml_space) &&
        v != "http://www.w3.org/2000/xmlns/" &&
        v.length() <= 1024 else {
        fail("Invalid namespace declaration")
      }
      if physical_equal(names, parent) {
        names = parent.copy()
      }
      guard names.length() < 1024 else { fail("Too many namespace bindings") }
      names[p] = v
    }
  }
  let (ns, tag) = xml_parts(names, raw)
  let fields = Map([])
  for k, v in attrs {
    if k == "xmlns" || k.has_prefix("xmlns:") {
      continue
    }
    let (uri, local_name) = xml_parts(names, k, attribute=true)
    self.attribute_budget -= uri.length() + local_name.length()
    guard self.attribute_budget >= 0 else {
      fail("Expanded XML names exceed budget")
    }
    let key = if uri == "" { local_name } else { "{" + uri + "}" + local_name }
    guard !fields.contains(key) else { fail("Duplicate XML attribute") }
    fields[key] = v
  }
  let children = []
  let segments = []
  let mut text = StringBuilder()
  while !empty {
    if self.take("</") {
      guard self.name() == raw else { fail("Mismatched XML closing tag") }
      ignore(self.space())
      guard self.take(">") else { fail("Invalid XML closing tag") }
      break
    }
    if self.misc() {
      continue
    }
    if self.take("<![CDATA[") {
      text.write_string(self.through("]]>").to_owned())
    } else if self.rest.has_prefix("<") {
      segments.push(text.to_string())
      text = StringBuilder()
      children.push(self.node(names, depth + 1))
    } else {
      guard self.rest.find("<") is Some(i) && !self.rest[:i].contains("]]>") else {
        fail("Invalid XML text")
      }
      text.write_string(xml_decode(self.rest[:i]))
      self.rest = self.rest[i:]
    }
  }
  segments.push(text.to_string())
  { ns, tag, attrs: fields, children, segments, }
}

///|
fn XmlCursor::declaration(self : XmlCursor) -> Unit raise {
  guard self.take("<?xml") else { fail("Invalid XML declaration") }
  let mut state = 0
  while true {
    let ws = self.space()
    if self.take("?>") {
      break
    }
    guard ws else { fail("Missing whitespace in XML declaration") }
    let key = self.name()
    ignore(self.space())
    guard self.take("=") else { fail("Malformed XML declaration") }
    ignore(self.space())
    let quote = if self.take("\"") {
      "\""
    } else if self.take("'") {
      "'"
    } else {
      fail("Unquoted declaration attribute")
    }
    let data = self.through(quote)
    match key {
      "version" if state == 0 && (data == "1.0" || data == "1.1") => state = 1
      "encoding" if state == 1 => {
        guard data.get_char(0) is Some(first) &&
          first.is_ascii_alphabetic() &&
          data
          .iter()
          .all(c => {
            c.is_ascii_alphabetic() ||
            c.is_ascii_digit() ||
            "._-".contains_char(c)
          }) else {
          fail("Invalid XML encoding name")
        }
        state = 2
      }
      "standalone" if (state == 1 || state == 2) &&
        (data == "yes" || data == "no") => state = 3
      _ => fail("Malformed XML declaration")
    }
  }
  guard state > 0 else { fail("XML declaration requires a version") }
}

///|
fn read_xml(input : BytesView, word~ : Bool = false) -> Element raise {
  guard input.length() <= 4194304 else { fail("Part exceeds 4 MiB") }
  let s = if word &&
    (input.has_prefix(b"\xff\xfe") || input.has_prefix(b"<\x00")) {
    @utf16.decode(input, endianness=Little)
  } else if word &&
    (input.has_prefix(b"\xfe\xff") || input.has_prefix(b"\x00<")) {
    @utf16.decode(input, endianness=Big)
  } else {
    @utf8.decode(input)
  }
  guard s.iter().all(xml_char) &&
    !s.contains("<!DOCTYPE") &&
    !s.contains("<!ENTITY") else {
    fail("Invalid XML or unsupported DTD/entity declaration")
  }
  let raw = s.replace_all(old="\r\n", new="\n").replace_all(old="\r", new="\n")
  let x : XmlCursor = {
    rest: raw.strip_prefix("\u{feff}").unwrap_or(raw[:]),
    remaining: 250000,
    attribute_budget: 8388608,
  }
  if x.rest.has_prefix("<?xml") &&
    x.rest.get_char(5) is Some(c) &&
    " \t\n".contains_char(c) {
    x.declaration()
  }
  while x.space() || x.misc() {

  }
  let node = x.node({ "xml": xml_space }, 0)
  while x.space() || x.misc() {

  }
  guard x.rest.is_empty() else { fail("Unexpected trailing XML") }
  node
}
