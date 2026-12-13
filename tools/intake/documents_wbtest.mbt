///|
fn raw_input(args : Json, name : String) -> Bytes raise {
  @base64.decode(value(args, name))
}

///|
async test "JUnit report identities, ambiguous comparisons, selections and rejects" {
  replay("junit", (op, a) => {
    fn raw(key : String) -> Bytes raise {
      raw_input(a, key + "_raw")
    }
    match op {
      "catalog" => junit_catalog(raw_input(a, "raw"))
      "compare_reports" => compare_reports(raw("before"), raw("after"))
      "draft" =>
        junit_draft(raw("agenda"), raw("source"), raw("report"), raw("plan"))
      "comparison_draft" =>
        junit_draft(
          raw("agenda"),
          raw("source"),
          raw("after"),
          raw("plan"),
          before=Some(raw("before")),
        )
      _ => abort("Unknown JUnit vector")
    }
  })
}

///|
test "strict XML declarations, Unicode, namespace and JUnit limits" {
  let xml = "<?xml version='1.0' encoding='UTF-16' standalone='yes'?><s:r xmlns:s='urn:test' s:id='7'><s:t>&#x1f680;</s:t>before<![CDATA[<after>]]></s:r>"
  for endian in [@utf16.Little, @utf16.Big] {
    let root = read_xml(
      @utf16.encode(xml, endianness=endian, bom=true),
      word=true,
    )
    assert_true(root.is_tag("urn:test", "r"))
    assert_eq(root.attr("{urn:test}id"), "7")
    assert_eq(root.contents(), "🚀before<after>")
  }
  for
    data in [
      "<?xml version?><testsuite/>",
      "<?xml version='1.0' nonsense='y'?><testsuite/>",
      "<testsuite>&#0;</testsuite>",
      "<testsuite a='1' a='2'/>",
      "<testsuite xmlns:s='x' xmlns:t='x' s:id='1' t:id='1'/>",
      "<testsuite xmlns='unknown'/>",
      "<testsuite>".repeat(34) + "</testsuite>".repeat(34),
      "<testsuite>" + "<testcase name='case'/>".repeat(5001) + "</testsuite>",
    ] {
    let accepted = Some(junit_catalog(@utf8.encode(data))) catch { _ => None }
    assert_true(accepted is None)
  }
  for
    path in [
      "../../x", "/../x", "//example.invalid???", "file:other", "evil%2e",
    ] {
    let accepted = Some(resolve_part("word/document.xml", path)) catch {
      _ => None
    }
    assert_true(accepted is None)
  }
}

///|
async test "Word package, comment selection, revision comparison and manual replan" {
  replay("docx", (op, a) => {
    fn raw(key : String) -> Bytes raise {
      raw_input(a, key)
    }
    let limit = integer(obj(a).get("packet_limit").unwrap_or(33554432))
    match op {
      "catalog_docx" => word_document(raw("data"), full=true).catalog
      "import_comments" =>
        import_comments(
          field(a, "agenda"),
          field(a, "plan"),
          field(a, "catalog"),
        )
      "compare_docx" => compare_docx(raw("before"), raw("after")).report
      "draft_replan" | "apply_replan" =>
        replan(
          raw("agenda_bytes"),
          raw("before"),
          raw("after"),
          raw("plan_bytes"),
          if op == "apply_replan" {
            Some(raw("recipe_bytes"))
          } else {
            None
          },
        )
      "packet_docx" => {
        let doc = word_document(raw("data"))
        let page = word_packet(doc, limit~)
        guard page.contains("id=\"document-text\"") && !page.contains("<script") else {
          fail("Invalid offline reading packet")
        }
        true
      }
      "planning_packet" | "authoring_packet" => {
        let author = op == "authoring_packet"
        let seed = if field(a, "plan_bytes") == Json::null() {
          None
        } else {
          Some(raw("plan_bytes"))
        }
        let page = word_packet(
          word_document(raw("document")),
          agenda_raw=Some(raw("agenda_bytes")),
          seed~,
          author~,
          limit~,
        )
        guard page.contains("id=\"planning\"") &&
          page.contains("<script>") == author else {
          fail("Invalid planning page")
        }
        if author {
          guard page.split_once("<script>") is Some((header, t)) &&
            t.split_once("</script>") is Some((body, tail)) &&
            !tail.contains("<script>") &&
            header.contains(
              "script-src 'sha256-" + csp_hash(body.to_owned()) + "'",
            ) else {
            fail("Invalid author controller or CSP hash")
          }
        }
        true
      }
      _ => abort("Unknown Word vector")
    }
  })
}
