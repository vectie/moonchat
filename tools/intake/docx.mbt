///|
pub async fn docx() -> Unit {
  output("review_docx", failure=1, args => {
    guard args is [mode, ..] else { fail("Expected a command") }
    let opts = options(
      args,
      flags=if ["agenda", "preview", "bundle"].contains(mode) {
        ["--composer"]
      } else {
        []
      },
      switches=if mode == "plan-packet" { ["--authoring"] } else { [] },
    )
    match opts.args {
      ["catalog", f] =>
        text(word_document(read_file(f, mb=16), full=true).catalog)
      ["packet", f] => word_packet(word_document(read_file(f, mb=16)))
      ["compare" | "compare-packet", b, a] => {
        let pair = compare_docx(read_file(b, mb=16), read_file(a, mb=16))
        if mode == "compare" {
          sized(text(pair.report), 32)
        } else {
          comparison_packet(pair)
        }
      }
      ["plan-packet", g, f, .. tail] if tail.length() <= 1 => {
        let seed = if tail.is_empty() { None } else { Some(read_file(tail[0])) }
        word_packet(
          word_document(read_file(f, mb=16)),
          agenda_raw=Some(read_file(g)),
          seed~,
          author=opts.flags.contains("--authoring"),
        )
      }
      ["replan-draft" | "replan", g, b, a, p, .. tail] => {
        guard tail.length() == (if mode == "replan" { 1 } else { 0 }) else {
          fail("Expected a recipe only for replan")
        }
        let raw = if tail.is_empty() { None } else { Some(read_file(tail[0])) }
        sized(
          text(
            replan(
              read_file(g),
              read_file(b, mb=16),
              read_file(a, mb=16),
              read_file(p),
              raw,
            ),
          ),
          4,
        )
      }
      ["agenda" | "preview" | "bundle", g, f, p] => {
        guard opts.flags.get("--composer") is Some(composer) else {
          fail("Expected --composer PATH")
        }
        let raw = read_file(f, mb=16)
        let doc = word_document(raw)
        let next = import_comments(
          load(read_file(g)),
          load(read_file(p)),
          doc.catalog,
          document=Some(doc),
        )
        compile(next, raw, composer, mode)
      }
      _ => fail("Invalid DOCX mode or arguments")
    }
  })
}
