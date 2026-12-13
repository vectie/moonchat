///|
/// Original synthetic examples and rejects. The final field is the SHA-256
/// of the full ordered pretty-printed response, or null for mandatory rejection.
async fn replay(file : String, run : (String, Json) -> Json raise) -> Unit {
  let input = @fs.read_file("tools/intake/fixtures/" + file + ".jsonl").text()
  let mut errors = 0
  for i, line in input.trim_end().split("\n").to_array() {
    guard @json.parse(line, preserve_number_repr=true)
      is Array([String(operation), args, expected]) else {
      fail("Invalid fixture")
    }
    let actual = try {
      let result = run(operation, args)
      Json::string(
        @crypto.bytes_to_hex_string(@crypto.sha256(@utf8.encode(text(result)))),
      )
    } catch {
      err => {
        if expected != Json::null() {
          println("\{i+1} \{operation}: " + err.to_string())
        }
        Json::null()
      }
    }
    if expected != actual {
      println(
        "\{i+1} \{operation}: \{actual.stringify()} expected \{expected.stringify()}",
      )
      errors += 1
    }
  }
  assert_eq(errors, 0)
}

///|
fn fixture_flags(args : Json) -> Options raise {
  let flags = Map([])
  for k, v in obj(args) {
    if ["raw", "catalog", "query"].contains(k) || v == Json::null() {
      continue
    }
    let name = "--" + k.replace_all(old="_", new="-")
    flags[name] = match v {
      String(s) => s
      Number(_, ..) => v.stringify()
      _ => fail("Invalid argument")
    }
  }
  { args: [], flags, }
}

///|
fn from_rows(rows : Array[Json]) -> Array[Cue] raise {
  rows.map(row => {
    let start = integer(field(row, "start_ms")).to_int64()
    let end = integer(field(row, "end_ms")).to_int64()
    { start, end, row, body: value(row, "text"), }
  })
}

///|
async test "original SRT and VTT intake, search and selection vectors" {
  replay("subtitle", (op, a) => {
    match op {
      "parse_vtt" | "parse_srt" => {
        let raw = @base64.decode(value(a, "raw"))
        let vtt = op == "parse_vtt"
        catalog_cues(raw, transcript(raw, vtt), vtt)
      }
      "make_agenda" =>
        select_cues(
          "",
          from_rows(list(a, "cues")),
          Json::null(),
          field(a, "selection"),
          true,
        )
      "import_cues" => {
        let catalog = field(a, "catalog")
        select_cues(
          value(catalog, "source_digest"),
          from_rows(list(catalog, "cues")),
          field(a, "agenda"),
          field(a, "plan"),
          false,
        )
      }
      "search_srt" | "search_vtt" => {
        let opts = fixture_flags(a)
        opts.flags["--text"] = value(a, "query")
        if op == "search_srt" {
          let catalog = field(a, "catalog")
          search_cues(
            opts,
            value(catalog, "source_digest"),
            from_rows(list(catalog, "cues")),
            false,
          )
        } else {
          let raw = @base64.decode(value(a, "raw"))
          search_cues(opts, digest(raw), transcript(raw, true), true)
        }
      }
      _ => abort("Invalid test operation")
    }
  })
}

///|
test "bounded transcript readers refuse cue and byte amplification" {
  for
    raw in [
      b"X".repeat(2097153),
      @utf8.encode("1\n00:00:01,000 --> 00:00:02,000\nA\n\n".repeat(10001)),
    ] {
    let accepted = Some(transcript(raw, false)) catch { _ => None }
    assert_true(accepted is None)
  }
}

///|
async test "mail compatibility and mandatory refusal vectors" {
  replay("mail", (op, a) => {
    match op {
      "parse_mailbox" | "parse_eml" =>
        mail_catalog(
          @base64.decode(value(a, "raw")),
          op == "parse_eml",
          all_headers=obj(a).get("all_headers") == Some(true),
          html=field(a, "html_text") == true,
          attachments=field(a, "attachment_text") == true,
        )
      "thread_mailbox" =>
        thread_mail(@base64.decode(value(a, "raw")), fixture_flags(a))
      "search_mailbox" =>
        mail_search(
          @base64.decode(value(a, "raw")),
          value(a, "query"),
          fixture_flags(a),
        )
      "import_email" | "import_messages" =>
        select_mail(
          field(a, "agenda"),
          field(a, "plan"),
          field(a, "catalog"),
          op == "import_email",
        )
      "extract_html_text" => html_mail(value(a, "text"))
      _ => abort("Unknown fixture")
    }
  })
}
