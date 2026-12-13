///|
/// Work in original byte views. MIME boundaries and mbox framing are ASCII,
/// whereas individual body charsets may differ from one another.
priv struct MailReader {
  all_headers : Bool
  html : Bool
  attachments : Bool
  mut nodes : Int32
  mut size : Int32
}

///|
fn transfer(raw : BytesView, encoding : String) -> Bytes raise {
  guard encoding == "8bit" || raw.iter().all(b => b < 128) else {
    fail("Non-ASCII bytes require an explicit transfer encoding")
  }
  match encoding {
    "7bit" | "8bit" => raw.to_owned()
    "base64" => {
      let compact = String::from_iter(
        raw.iter().map(b => b.to_char()).filter(c => !ascii_space(c)),
      )
      let bare = compact.trim_end(chars="=")
      guard compact.length() % 4 == 0 &&
        bare.length() >= compact.length() - 2 &&
        !bare.contains("=") else {
        fail("Invalid base64")
      }
      @base64.decode(compact)
    }
    "quoted-printable" => {
      let out = []
      let mut pos = 0
      while pos < raw.length() {
        if raw[pos] != 61 {
          out.push(raw[pos])
          pos += 1
          continue
        }
        let rest = raw[pos + 1:]
        if rest.has_prefix(b"\r\n") {
          pos += 3
          continue
        }
        if rest.has_prefix(b"\n") {
          pos += 2
          continue
        }
        guard rest.length() >= 2 &&
          rest[:2].iter().all(b => b.to_char().is_ascii_hexdigit()) else {
          fail("Invalid quoted-printable")
        }
        out.push(@string.parse_int(@utf8.decode(rest[:2]), radix=16).to_byte())
        pos += 3
      }
      Bytes::from_array(out)
    }
    _ => fail("Unsupported transfer encoding " + encoding)
  }
}

///|
fn charset(raw : Bytes, encoding : String) -> String raise {
  let s = match encoding.to_lower() {
    "utf-8" | "utf8" => @utf8.decode(raw)
    "us-ascii" | "ascii" => {
      guard raw.iter().all(b => b < 128) else { fail("Non-ASCII payload") }
      @utf8.decode(raw)
    }
    "iso-8859-1" | "latin-1" =>
      String::from_iter(raw.iter().map(b => b.to_char()))
    "windows-1252" | "cp1252" => {
      let extended = "€�‚ƒ„…†‡ˆ‰Š‹Œ�Ž��‘’“”•–—˜™š›œ�žŸ"
      let out = StringBuilder()
      for b in raw {
        let c = if b >= 128 && b < 160 {
          extended.get_char(b.to_int() - 128).unwrap()
        } else {
          b.to_char()
        }
        guard c != '�' else { fail("Undefined Windows-1252 byte") }
        out.write_char(c)
      }
      out.to_string()
    }
    _ => fail("Unsupported charset " + encoding)
  }
  guard !s.contains("\u{0}") else { fail("Decoded NUL is unsupported") }
  s
}

///|
fn decoded_header(s : String) -> String raise {
  let mut rest = s[:]
  let out = StringBuilder()
  let mut previous = false
  while rest.split_once("=?") is Some((prefix, after)) {
    guard after.split_once("?") is Some((cs, rest1)) &&
      rest1.split_once("?") is Some((kind, rest2)) &&
      rest2.split_once("?=") is Some((content, tail)) else {
      break
    }
    if !previous || !prefix.trim().is_empty() {
      out.write_string(prefix.to_owned())
    }
    let data = match kind {
      "q" | "Q" =>
        transfer(
          @utf8.encode(content.to_owned().replace_all(old="_", new=" ")),
          "quoted-printable",
        )
      "b" | "B" => transfer(@utf8.encode(content), "base64")
      _ => fail("Unsupported encoded header")
    }
    out.write_string(charset(data, cs.to_owned()))
    previous = true
    rest = tail
  }
  out.write_string(rest.to_owned())
  out.to_string()
}

///|
fn mime_field(raw : String) -> (String, Map[String, String], String) raise {
  let (first, more) = raw.split_once(";").unwrap_or((raw[:], ""[:]))
  let token = first.trim().to_owned()
  let fields = Map([])
  let printed = StringBuilder()
  printed.write_string(token)
  let mut rest = more.trim()
  while !rest.is_empty() {
    guard rest.split_once("=") is Some((name, rhs)) else {
      fail("Malformed MIME parameter")
    }
    let key = name.trim().to_owned().to_lower()
    guard !key.is_empty() &&
      !fields.contains(key) &&
      key
      .iter()
      .all(c => {
        c.is_ascii_alphabetic() || c.is_ascii_digit() || c == '-' || c == '_'
      }) else {
      fail("Duplicate or unsupported MIME parameter")
    }
    rest = rhs.trim_start()
    let data = if rest.strip_prefix("\"") is Some(q) {
      let out = StringBuilder()
      let mut pos = 0
      let mut escape = false
      let mut closed = false
      for c in q {
        pos += c.to_string().length()
        if escape {
          out.write_char(c)
          escape = false
        } else if c == '\\' {
          escape = true
        } else if c == '"' {
          closed = true
          break
        } else {
          out.write_char(c)
        }
      }
      guard closed else { fail("Unclosed MIME parameter") }
      rest = q[pos:].trim_start()
      out.to_string()
    } else {
      let n = rest.find(";").unwrap_or(rest.length())
      let v = rest[:n].trim().to_owned()
      guard !v.is_empty() &&
        v.iter().all(c => c > ' ' && c < '\u{7f}' && c != '"') else {
        fail("Malformed MIME parameter")
      }
      rest = rest[n:]
      v
    }
    fields[key] = data
    printed.write_string(
      "; " + key + "=" + Json::string(data).stringify(escape_slash=false),
    )
    if !rest.is_empty() {
      guard rest.strip_prefix(";") is Some(after) else {
        fail("Unexpected MIME parameter suffix")
      }
      rest = after.trim_start()
    }
  }
  (token.to_lower(), fields, printed.to_string())
}

///|
fn next_line(bytes : BytesView, pos : Int32) -> (BytesView, Int32) {
  let tail = bytes[pos:]
  let end = tail.find(b"\n").unwrap_or(tail.length())
  let line = tail[:end]
  (
    if line.has_suffix(b"\r") {
      line[:line.length() - 1]
    } else {
      line
    },
    pos + (end + 1).min(tail.length()),
  )
}

///|
fn read_headers(raw : BytesView) -> (Array[(String, String)], BytesView) raise {
  let mut pos = 0
  let headers = []
  let mut name = ""
  let mut body = StringBuilder()
  while pos < raw.length() {
    let (bytes, next) = next_line(raw, pos)
    let line = @utf8.decode(bytes)
    if line.has_prefix(" ") || line.has_prefix("\t") {
      guard name != "" else { fail("Header continuation without header") }
      body.write_string(
        if raw[:pos].has_suffix(b"\r\n") {
          "\r\n"
        } else {
          "\n"
        },
      )
      body.write_string(line)
    } else {
      if name != "" {
        headers.push((name, body.to_string()))
      }
      if line.is_empty() {
        return (headers, raw[next:])
      }
      guard line.split_once(":") is Some((key, data)) &&
        !key.is_empty() &&
        key.iter().all(c => c > ' ' && c < '\u{7f}') else {
        fail("Malformed mail header")
      }
      name = key.to_owned()
      body = StringBuilder()
      body.write_string(data.trim_start(chars=" \t").to_owned())
    }
    pos = next
  }
  fail("Missing header/body separator")
}

///|
fn children(payload : BytesView, boundary : String) -> Array[BytesView] raise {
  guard !boundary.is_empty() &&
    boundary.length() <= 70 &&
    boundary.iter().all(c => c >= ' ' && c < '\u{7f}') else {
    fail("Invalid MIME boundary")
  }
  let marker = @utf8.encode("--" + boundary)
  let finish = @utf8.encode("--" + boundary + "--")
  let parts = []
  let mut pos = 0
  let mut start = None
  while pos < payload.length() {
    let (line, next) = next_line(payload, pos)
    if line.has_prefix(marker) {
      let tail = line[marker.length():]
      let end = line.has_prefix(finish)
      let suffix = if end { tail[2:] } else { tail }
      if suffix.iter().all(b => b == 32 || b == 9) {
        if start is Some(s) {
          let piece = payload[s:pos]
          let cut = if piece.has_suffix(b"\r\n") {
            2
          } else if piece.has_suffix(b"\n") {
            1
          } else {
            0
          }
          parts.push(piece[:piece.length() - cut])
          guard parts.length() <= 2000 else { fail("Too many parts") }
        }
        if end {
          guard !parts.is_empty() else { fail("Empty multipart") }
          return parts
        }
        start = Some(next)
      }
    }
    pos = next
  }
  fail("Missing MIME boundary")
}

///|
let selected_headers : Array[String] = groups(
  "from to cc subject date message-id in-reply-to references",
)

///|
fn MailReader::part(
  self : MailReader,
  raw : BytesView,
  path : String,
  depth : Int32,
  visible : Bool,
  parts : Array[Json],
) -> Array[Json] raise {
  self.nodes += 1
  guard self.nodes <= 2000 && depth <= 16 else {
    fail("MIME tree exceeds 2000 parts or depth 16")
  }
  let (pairs, payload) = read_headers(raw)
  guard depth > 0 || !pairs.is_empty() else {
    fail("Message needs at least one header")
  }
  let headers : Array[Json] = []
  let controls = Map([])
  let mut media = "text/plain"
  let mut disposition = None
  let mut filename = None
  let mut params = Map([])
  for (key, raw_value) in pairs {
    let k = key.to_lower()
    let plain = raw_value
      .replace_all(old="\r", new="")
      .replace_all(old="\n", new="")
    let mut decoded = plain
    if k == "content-length" {
      fail("Content-Length mbox variants are unsupported")
    }
    if ["content-type", "content-disposition", "content-transfer-encoding"].contains(
        k,
      ) {
      guard !controls.contains(k) else {
        fail("Duplicate MIME control header " + key)
      }
      controls[k] = plain.trim().to_owned().to_lower()
      if k != "content-transfer-encoding" {
        let (token, values, shown) = mime_field(plain)
        decoded = shown
        if k == "content-type" {
          guard token.split("/").to_array() is [a, b] &&
            identifier(a.to_owned().replace_all(old="+", new="-")) &&
            identifier(b.to_owned().replace_all(old="+", new="-")) else {
            fail("Invalid MIME content-type")
          }
          media = token
          params = values
        } else {
          guard identifier(token) else { fail("Invalid disposition") }
          disposition = Some(token)
          filename = values.get("filename")
        }
      }
    } else if depth == 0 {
      decoded = decoded_header(plain)
    }
    if depth == 0 && (self.all_headers || selected_headers.contains(k)) {
      headers.push({
        "name": key,
        "raw_value": raw_value,
        "decoded_value": decoded,
      })
    }
  }
  if filename is None {
    filename = params.get("name")
  }
  let attach = self.attachments &&
    disposition == Some("attachment") &&
    media == "text/plain"
  let active = visible &&
    (disposition == None || disposition == Some("inline") || attach)
  let multipart = media.has_prefix("multipart/")
  if multipart {
    guard !active ||
      ["multipart/mixed", "multipart/alternative", "multipart/related"].contains(
        media,
      ) else {
      fail("Unsupported multipart MIME type")
    }
    guard params.get("boundary") is Some(boundary) else {
      fail("Missing MIME boundary")
    }
    for i, child in children(payload, boundary) {
      ignore(
        self.part(
          child,
          path + "." + (i + 1).to_string(),
          depth + 1,
          active,
          parts,
        ),
      )
    }
    if active {
      return headers
    }
  } else if media == "message/rfc822" {
    ignore(self.part(payload, path + ".1", depth + 1, false, parts))
  }
  if !visible {
    return headers
  }
  let row : Json = {
    "part": path,
    "content_type": media,
    "disposition": optional(disposition),
    "filename": optional(filename),
  }
  let fields = obj(row)
  fields["body_available"] = false
  if !active {
    fields["omission"] = "attachment or non-inline content"
  } else if media != "text/plain" && !(media == "text/html" && self.html) {
    fields["omission"] = "only inline text/plain is decoded"
  } else {
    let encoding = controls.get("content-transfer-encoding").unwrap_or("7bit")
    let cs = params.get("charset").unwrap_or("us-ascii").to_lower()
    let bytes = transfer(payload, encoding)
    let body = charset(bytes, cs)
    self.size += @utf8.encode(body).length()
    guard self.size <= 8388608 else { fail("Decoded body exceeds 8 MiB") }
    fields["body_available"] = Json::boolean(!attach)
    fields["charset"] = Json::string(cs)
    fields["transfer_encoding"] = Json::string(encoding)
    if media == "text/html" {
      for k, v in obj(html_mail(body)) {
        fields[k] = v
      }
    } else {
      fields["text"] = Json::string(body)
    }
    if attach {
      fields["attachment_available"] = true
      fields["interpretation"] = "moonchat.plain-text-attachment.v1"
    }
    if attach || media == "text/html" {
      fields["decoded_content_digest"] = Json::string(digest(bytes))
      fields["decoded_content_bytes"] = @json.to_json(bytes.length())
    }
  }
  parts.push(row)
  headers
}

///|
fn mail_catalog(
  raw : Bytes,
  eml : Bool,
  all_headers~ : Bool = false,
  html~ : Bool = false,
  attachments~ : Bool = false,
) -> Json raise {
  guard !raw.is_empty() &&
    raw.length() <= 4194304 &&
    raw.find(b"\x00") == None &&
    !(html && attachments) else {
    fail("Expected 1–4194304 bytes of framed mail with one interpretation")
  }
  let spans = []
  if eml {
    guard !raw.has_prefix(b"From ") && !raw.has_prefix(b"\xef\xbb\xbf") else {
      fail("Standalone EML does not use Unix envelope or BOM")
    }
    spans.push((0, 0, ""))
  }
  let mut pos = 0
  let mut marks = 0
  while pos < raw.length() {
    let (line, next) = next_line(raw, pos)
    guard line.find(b"\r") == None &&
      !(next == raw.length() && raw.has_suffix(b"\r")) else {
      fail("Bare CR unsupported")
    }
    if line.has_prefix(b"--") {
      marks += 1
      guard marks <= 4000 else { fail("Excess MIME delimiters") }
    }
    if !eml && line.has_prefix(b"From ") {
      let name = @utf8.decode(line)
      guard raw[next - 1] == 10 &&
        name[5:].split_once(" ") is Some((address, rest)) &&
        !address.is_empty() &&
        !rest.is_empty() &&
        name.iter().all(c => c >= ' ' && c < '\u{7f}') else {
        fail("Malformed Unix envelope")
      }
      spans.push((pos, next, name))
      guard spans.length() <= 500 else { fail("Mailbox exceeds 500 messages") }
    }
    pos = next
  }
  guard !spans.is_empty() && spans[0].0 == 0 else {
    fail("Missing Unix envelope at byte zero")
  }
  let reader : MailReader = {
    all_headers: eml || all_headers,
    html,
    attachments,
    nodes: 0,
    size: 0,
  }
  let messages : Array[Json] = []
  for i, (start, body, envelope) in spans {
    let end = if i + 1 < spans.length() { spans[i + 1].0 } else { raw.length() }
    let parts = []
    let headers = reader.part(raw[body:end], "1", 0, true, parts)
    let message : Json = {
      "ordinal": i + 1,
      "source_start_byte": start,
      "source_end_byte": end,
      "message_digest": digest(raw[start:end]),
    }
    let o = obj(message)
    if !eml {
      o["envelope"] = Json::string(envelope)
    }
    o["headers"] = Json::array(headers)
    o["parts"] = Json::array(parts)
    o["body_available"] = Json::boolean(
      parts.any(part => {
        part is Object(fields) && fields.get("body_available") == Some(true)
      }),
    )
    messages.push(message)
  }
  let suffix = if html {
    "; HTML is static extracted text with omissions, not rendered appearance; v2 plans must select one MIME body"
  } else if attachments {
    "; text/plain attachments explicitly decoded as attachment evidence, never inline bodies; v3/v4 plans explicitly name each attachment choice"
  } else {
    ""
  }
  let version = if attachments { "3" } else if html { "2" } else { "1" }
  if eml {
    {
      "format": "moonchat.eml-catalog.v" + version,
      "source_digest": digest(raw),
      "byte_count": raw.length(),
      "message": messages[0],
      "interpretation": "Original standalone RFC822 bytes; one message; supplied metadata and body are quoted evidence, never verified identity or approval" +
      suffix,
    }
  } else {
    {
      "format": "moonchat.mbox-catalog.v" + version,
      "mailbox_digest": digest(raw),
      "byte_count": raw.length(),
      "message_count": messages.length(),
      "messages": messages,
      "interpretation": "Unix From-envelope boundaries; stored >From body quoting retained; supplied headers are not identity or authority" +
      suffix,
    }
  }
}
