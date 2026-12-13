///|
/// The static Unicode 16.0 full case-fold mapping and HTML5 named references
/// are data. Neither query evaluation nor HTML extraction executes source text.
#derive(FromJson)
priv struct Tables {
  casefold : Map[String, String]
  entities : Map[String, String]
}

///|
let mappings : Tables = @json.from_json(@json.parse(tables)) catch {
  _ => abort("Invalid text tables")
}

///|
fn fold(s : String) -> String {
  let out = StringBuilder()
  for ch in s {
    let key = ch.to_string()
    out.write_string(mappings.casefold.get(key).unwrap_or(key))
  }
  out.to_string()
}

///|
fn unescape(s : String) -> String {
  if !s.contains("&") {
    return s
  }
  let out = StringBuilder()
  let mut rest = s[:]
  while rest.split_once("&") is Some((left, right)) {
    out.write_string(left.to_owned())
    rest = right
    if right.strip_prefix("#") is Some(raw) {
      let hex = raw.has_prefix("x") || raw.has_prefix("X")
      let digits = if hex { raw[1:] } else { raw }
      let len = digits
        .find_by(c => {
          if hex {
            !c.is_ascii_hexdigit()
          } else {
            !c.is_ascii_digit()
          }
        })
        .unwrap_or(digits.length())
      if len > 0 {
        let n = @string.parse_int(digits[:len], radix=if hex { 16 } else { 10 }) catch {
          _ => 0
        }
        let ch = n.to_char().unwrap_or('\u{fffd}')
        out.write_char(if n == 0 { '\u{fffd}' } else { ch })
        rest = digits[len:]
        if rest.has_prefix(";") {
          rest = rest[1:]
        }
        continue
      }
    }
    let mut i = 0
    while i < 32 &&
          right.get_char(i) is Some(c) &&
          (c.is_ascii_alphabetic() || c.is_ascii_digit()) {
      i += 1
    }
    if right.get_char(i) == Some(';') {
      i += 1
    }
    while i > 0 {
      if mappings.entities.get(right[:i].to_owned()) is Some(replacement) {
        out.write_string(replacement)
        rest = right[i:]
        break
      }
      i -= 1
    }
    if i == 0 {
      out.write_char('&')
    }
  }
  out.write_string(rest.to_owned())
  out.to_string()
}
