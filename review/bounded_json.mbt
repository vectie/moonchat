///|
// Retain the review input's original 64-container limit. MoonBit 1.0's JSON
// parser no longer supplies that default bound.
fn review_parse_bounded_json(text : String) -> Json raise {
  let mut depth = 0
  let mut quoted = false
  let mut escaped = false
  for char in text {
    if quoted {
      if escaped {
        escaped = false
      } else if char == '\\' {
        escaped = true
      } else if char == '"' {
        quoted = false
      }
    } else if char == '"' {
      quoted = true
    } else if char == '[' || char == '{' {
      depth += 1
      if depth > 64 {
        fail("review JSON exceeds 64 nesting levels")
      }
    } else if char == ']' || char == '}' {
      depth -= 1
    }
  }
  @json.parse(text)
}
