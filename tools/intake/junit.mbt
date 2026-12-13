///|
fn editable(agenda : Json) -> Unit raise {
  guard !obj(agenda).contains("source_digest_constraint") else {
    fail("Expected original editable agenda")
  }
  check_shape(agenda)
}

///|
fn sized(s : String, mb : Int32) -> String raise {
  guard @utf8.encode(s).length() <= mb * 1048576 else {
    fail("Output exceeds \{mb} MiB")
  }
  s
}

///|
fn junit_catalog(raw : Bytes) -> Json raise {
  guard raw.length() <= 2097152 else { fail("JUnit report exceeds 2 MiB") }
  let root = read_xml(raw)
  guard root.is_tag("", "testsuites") || root.is_tag("", "testsuite") else {
    fail("Expected an unnamespaced JUnit report")
  }
  let cases = []
  let mut size = 0
  fn visit(e : Element, path : Array[String]) -> Unit raise {
    if e.tag == "testsuite" {
      path.push(e.attr("name"))
    }
    for child in e.children {
      if child.ns != "" {
        continue
      }
      if child.tag == "testsuite" || child.tag == "testsuites" {
        visit(child, path)
      } else if child.tag == "testcase" {
        guard cases.length() < 5000 else {
          fail("JUnit report exceeds 5000 cases")
        }
        let signals : Array[Json] = []
        let outs = []
        let errs = []
        let mut rank = 0
        let kinds = ["no-failure-reported", "skipped", "failure", "error"]
        for n in child.children {
          if n.ns != "" {
            continue
          }
          match n.tag {
            "failure" | "error" | "skipped" => {
              rank = Int32::max(
                rank,
                if n.tag == "error" {
                  3
                } else if n.tag == "failure" {
                  2
                } else {
                  1
                },
              )
              signals.push({
                "kind": n.tag,
                "type": n.attr("type"),
                "message": n.attr("message"),
                "text": n.contents(),
              })
            }
            "system-out" => outs.push(n.contents())
            "system-err" => errs.push(n.contents())
            _ => ()
          }
        }
        let row : Json = {
          "index": cases.length(),
          "suites": path,
          "name": child.attr("name"),
          "classname": child.attr("classname"),
          "file": child.attr("file"),
          "line": child.attr("line"),
          "time_reported": child.attr("time"),
          "status": kinds[rank],
          "signals": signals,
          "system_out": outs,
          "system_err": errs,
        }
        size += @utf8.encode(text(row)).length()
        guard size <= 16777216 else {
          fail("Expanded suite paths exceed 16 MiB")
        }
        cases.push(row)
      }
    }
    if e.tag == "testsuite" {
      ignore(path.pop())
    }
  }
  fn depth(e : Element, n : Int32) -> Unit raise {
    guard n <= 32 else { fail("JUnit nesting exceeds 32") }
    for child in e.children {
      if child.is_tag("", "testsuites") || child.is_tag("", "testsuite") {
        depth(child, n + 1)
      }
    }
  }
  depth(root, 0)
  visit(root, [])
  {
    "contract_id": "moonchat.junit-catalog.v1",
    "report_digest": digest(raw),
    "cases": cases,
  }
}

///|
fn junit_outcome(a : String, b : String) -> String {
  let old = a == "error" || a == "failure"
  let new_failure = b == "error" || b == "failure"
  if a == b {
    "same-reported-status"
  } else if old == new_failure {
    "reported-status-changed"
  } else if old {
    "failure-or-error-no-longer-reported"
  } else {
    "new-failure-or-error-reported"
  }
}

///|
fn compare_reports(before : Bytes, after : Bytes) -> Json raise {
  let left = list(junit_catalog(before), "cases")
  let right = list(junit_catalog(after), "cases")
  let ids : Map[String, Json] = Map([])
  fn group(cases : Array[Json]) -> Map[String, Array[Json]] raise {
    let m = Map([])
    for row in cases {
      let identity : Json = {
        "suites": field(row, "suites"),
        "classname": field(row, "classname"),
        "name": field(row, "name"),
      }
      let key = identity.stringify()
      ids[key] = identity
      if !m.contains(key) {
        m[key] = []
      }
      m[key].push(row)
    }
    m
  }
  let old = group(left)
  let fresh = group(right)
  let rows : Array[Json] = []
  let counts : Map[String, Int32] = {
    "added": 0,
    "absent": 0,
    "changed": 0,
    "unchanged": 0,
    "ambiguous": 0,
  }
  let mut size = 0
  for k, identity in ids {
    let a = old.get(k).unwrap_or([])
    let b = fresh.get(k).unwrap_or([])
    let presence = if a.is_empty() {
      "after-only"
    } else if b.is_empty() {
      "before-only"
    } else {
      "both"
    }
    let fields = []
    let mut outcome = "not-comparable"
    let change = if a.length() > 1 ||
      b.length() > 1 ||
      value(identity, "name").is_blank() {
      "ambiguous"
    } else if a.is_empty() {
      "added"
    } else if b.is_empty() {
      "absent"
    } else {
      for f, v in obj(a[0]) {
        if f != "index" && v != field(b[0], f) {
          fields.push(f)
        }
      }
      outcome = junit_outcome(value(a[0], "status"), value(b[0], "status"))
      if fields.is_empty() {
        "unchanged"
      } else {
        "changed"
      }
    }
    counts[change] += 1
    let row : Json = {
      "index": rows.length(),
      "identity": identity,
      "presence": presence,
      "change": change,
      "outcome_change": outcome,
      "changed_fields": fields,
      "before_cases": a,
      "after_cases": b,
    }
    size += @utf8.encode(text(row)).length()
    guard size <= 16777216 else { fail("Comparison exceeds 16 MiB") }
    rows.push(row)
  }
  let result : Json = {
    "contract_id": "moonchat.junit-comparison.v1",
    "before_report_digest": digest(before),
    "after_report_digest": digest(after),
    "matching_rule": "exact suite path, classname and nonblank name; unique on each present side",
    "qualification": "Unverified report claims. Before/after are caller labels, not verified execution order. Names suggest correspondence, not test identity. Absence is not resolution; no-failure-reported is not a proven pass. No decisions or receipts are created.",
    "before_case_count": left.length(),
    "after_case_count": right.length(),
    "row_count": rows.length(),
    "counts": counts,
    "rows": rows,
  }
  ignore(sized(text(result), 16))
  result
}

///|
fn report_reference(plan : Json, key : String) -> String raise {
  let s = required(plan, key)
  guard !s.contains("\\") &&
    !s.contains(":") &&
    s.split("/").all(k => k != "" && k != "." && k != "..") else {
    fail("Expected workspace-relative retained report reference")
  }
  s
}

///|
fn junit_draft(
  agenda : Bytes,
  source : Bytes,
  report : Bytes,
  raw : Bytes,
  before~ : Bytes? = None,
) -> Json raise {
  guard agenda.length() <= 2097152 &&
    raw.length() <= 2097152 &&
    source.length() <= 8388608 else {
    fail("Oversized JUnit draft inputs")
  }
  let next = load(agenda)
  editable(next)
  let plan = load(raw)
  let compared = before is Some(_)
  let key = if compared { "rows" } else { "cases" }
  let contract = if compared {
    "moonchat.junit-comparison-selection.v1"
  } else {
    "moonchat.junit-selection.v1"
  }
  if compared {
    exact(plan, [
      "contract_id", "source_digest", "before_report_digest", "after_report_digest",
      "before_report_ref", "after_report_ref", "rows",
    ])
  }
  let hash = digest(source)
  guard value(plan, "contract_id") == contract &&
    value(plan, "source_digest") == hash else {
    fail("Plan contract or source digest differs")
  }
  let data = match before {
    Some(a) => compare_reports(a, report)
    None => junit_catalog(report)
  }
  let refs = []
  for side in (if compared { ["before_", "after_"] } else { [""] }) {
    let report_path = report_reference(plan, side + "report_ref")
    guard !refs.contains(report_path) &&
      field(plan, side + "report_digest") == field(data, side + "report_digest") else {
      fail("Report digest changed or duplicate reference")
    }
    refs.push(report_path)
  }
  let choices = list(plan, key)
  guard choices.length() >= 1 && choices.length() <= 100 else {
    fail("Select 1–100 rows")
  }
  let rows = list(data, key)
  let seen = Map([])
  let mut size = 0
  for item in choices {
    exact(item, ["index", "key", "kind", "author", "note", "decisions"])
    let i = integer(field(item, "index"))
    guard i < rows.length() && !seen.contains(i) else {
      fail("Selection index missing or repeated")
    }
    seen[i] = true
    let evidence : Json = if compared {
      {
        "comparison_contract_id": field(data, "contract_id"),
        "source_artifact_ref": field(next, "source_artifact_ref"),
        "source_revision_id": field(next, "source_revision_id"),
        "source_digest": hash,
        "before_report_ref": refs[0],
        "before_report_digest": field(data, "before_report_digest"),
        "after_report_ref": refs[1],
        "after_report_digest": field(data, "after_report_digest"),
        "matching_rule": field(data, "matching_rule"),
        "qualification": field(data, "qualification"),
        "row": rows[i],
      }
    } else {
      {
        "source_artifact_ref": field(next, "source_artifact_ref"),
        "source_revision_id": field(next, "source_revision_id"),
        "source_digest": hash,
        "report_ref": refs[0],
        "report_digest": field(data, "report_digest"),
        "case": rows[i],
      }
    }
    let label = if compared {
      "JUnit comparison evidence (report claims, not human decisions):"
    } else {
      "JUnit report evidence (unverified test-run claims, not a human decision):"
    }
    let body = required(item, "note") +
      "\n\n" +
      label +
      "\n" +
      evidence.stringify(indent=2, escape_slash=false)
    size += @utf8.encode(body).length()
    guard size <= 8388608 else { fail("Draft exceeds 8 MiB") }
    list(next, "items").push({
      "key": field(item, "key"),
      "kind": field(item, "kind"),
      "author": field(item, "author"),
      "body": body,
      "evidence_refs": refs,
      "decisions": field(item, "decisions"),
    })
  }
  editable(next)
  ignore(sized(text(next), 8))
  next
}

///|
pub async fn junit() -> Unit {
  output("review_junit", args => {
    let opts = options(args, flags=["--output"])
    guard opts.flags.get("--output") is Some(path) else {
      fail("Specify --output FILE")
    }
    let result = match opts.args {
      ["catalog", f] => junit_catalog(read_file(f, mb=2))
      ["compare", b, a] =>
        compare_reports(read_file(b, mb=2), read_file(a, mb=2))
      ["draft", g, s, r, p] =>
        junit_draft(
          read_file(g, mb=2),
          read_file(s, mb=8),
          read_file(r, mb=2),
          read_file(p, mb=2),
        )
      ["comparison-draft", g, s, b, a, p] =>
        junit_draft(
          read_file(g, mb=2),
          read_file(s, mb=8),
          read_file(a, mb=2),
          read_file(p, mb=2),
          before=Some(read_file(b, mb=2)),
        )
      _ =>
        fail(
          "Expected catalog, compare, draft or comparison-draft and input paths",
        )
    }
    let data = text(result)
    @fs.write_file(path, data, create_mode=CreateNew)
    text({
      "output_sha256": digest(@utf8.encode(data)),
      "kind": opts.args[0],
      "receipts_created": 0,
    })
  })
}
