///|
/// Literal, case-sensitive Message-ID graph. Keep ambiguous header mentions
/// separate from resolved edges, even when the subject or date also matches.
fn mail_id(s : StringView) -> Bool {
  guard s.strip_prefix("<") is Some(left) &&
    left.strip_suffix(">") is Some(inner) &&
    inner.split_once("@") is Some((name, host)) &&
    !name.is_empty() &&
    !host.is_empty() else {
    return false
  }
  name
  .iter()
  .all(c => {
    c.is_ascii_digit() ||
    c.is_ascii_alphabetic() ||
    ".!#$%&'*+/=?^_\u{60}{|}~-".contains(c.to_string())
  }) &&
  host
  .iter()
  .all(c => {
    c.is_ascii_digit() || c.is_ascii_alphabetic() || c == '.' || c == '-'
  })
}

///|
fn thread_mail(raw : Bytes, opts : Options) -> Json raise {
  let catalog = mail_catalog(raw, false)
  let hash = value(catalog, "mailbox_digest")
  guard opts.flags.get("--mailbox-digest").unwrap_or(hash) == hash else {
    fail("Mailbox digest differs")
  }
  let id = opts.flags.get("--message-id")
  let ordinal = opts.number("--ordinal")
  guard (id == None) != (ordinal == None) else {
    fail("Select one ordinal or Message-ID")
  }
  let nodes : Array[Json] = []
  let by_id : Map[String, Array[Int32]] = Map([])
  let mut total = 0
  fn ids(headers : Array[Json], name : String) -> Json raise {
    let values = []
    let mentions = Map([])
    let tokens = []
    let mut valid = true
    for i, h in headers {
      if value(h, "name").to_lower() != name {
        continue
      }
      let row : Json = { "header_index": i + 1 }
      for k, v in obj(h) {
        obj(row)[k] = v
      }
      values.push(row)
      let content = value(h, "raw_value")
      if content.is_blank() {
        valid = false
      }
      let normalized = String::from_iter(
        content.iter().map(c => if ascii_space(c) { ' ' } else { c }),
      )
      for part in normalized.split(" ") {
        if part.is_empty() {
          continue
        }
        total += 1
        guard total <= 10000 else { fail("Thread headers exceed 10000 tokens") }
        tokens.push(part.to_owned())
        valid = valid && mail_id(part)
      }
      for section in content.split("<").drop(1) {
        if section.split_once(">") is Some((inside, _)) {
          let candidate = "<" + inside.to_owned() + ">"
          if mail_id(candidate) {
            mentions[candidate] = true
          }
        }
      }
    }
    {
      "headers": values,
      "ids": if valid {
        tokens
      } else {
        []
      },
      "supported": valid,
      "literal_mentions": mentions.keys().to_array(),
    }
  }
  for i, message in list(catalog, "messages") {
    let headers = list(message, "headers")
    let identity = ids(headers, "message-id")
    let entries = list(identity, "headers")
    let names = list(identity, "ids")
    let usable = entries.length() == 1 && names.length() == 1
    let row = subset(message, [
      "ordinal", "message_digest", "source_start_byte", "source_end_byte", "body_available",
    ])
    let o = obj(row)
    o["message_id"] = if usable { names[0] } else { Json::null() }
    o["message_id_headers"] = Json::array(entries)
    o["candidate_message_ids"] = field(identity, "literal_mentions")
    o["message_id_status"] = if usable {
      "usable"
    } else if entries.is_empty() {
      "absent"
    } else {
      "ambiguous-or-unsupported"
    }
    let topics = []
    for h in headers {
      if value(h, "name").to_lower() == "subject" {
        topics.push(field(h, "decoded_value"))
      }
    }
    o["subjects"] = Json::array(topics)
    o["in_reply_to"] = ids(headers, "in-reply-to")
    o["references"] = ids(headers, "references")
    for entry in list(identity, "literal_mentions") {
      let key : String = @json.from_json(entry)
      if !by_id.contains(key) {
        by_id[key] = []
      }
      by_id[key].push(i + 1)
    }
    nodes.push(row)
  }
  fn resolves(key : String, matches : Array[Int32]) -> Bool raise {
    matches.length() == 1 &&
    field(nodes[matches[0] - 1], "message_id") == Json::string(key)
  }
  let selected = if id is Some(key) {
    let found = by_id.get(key).unwrap_or([])
    guard mail_id(key) && resolves(key, found) else {
      fail(
        "Message-ID must identify exactly one usable message. Select an ordinal.",
      )
    }
    found[0]
  } else {
    ordinal.unwrap()
  }
  guard selected >= 1 && selected <= nodes.length() else {
    fail("Selected ordinal does not exist")
  }
  let adjacency : Array[Array[Int32]] = Array::makei(nodes.length() + 1, _ => [])
  let parents = Array::make(nodes.length() + 1, 0)
  let possible : Array[Array[Int32]] = Array::makei(nodes.length() + 1, _ => [])
  let mut expanded = 0
  for i, node in nodes {
    let index = i + 1
    if field(node, "message_id") is String(key) && by_id[key].length() > 1 {
      obj(node)["message_id_status"] = "duplicate"
    }
    let direct = field(node, "in_reply_to")
    let refs = field(node, "references")
    let primary = !list(direct, "headers").is_empty()
    let link = if primary { direct } else { refs }
    let head = list(link, "headers")
    let tokens = list(link, "ids")
    let parent : Json = {
      "via": if head.is_empty() {
        Json::null()
      } else if primary {
        Json::string("In-Reply-To")
      } else {
        Json::string("References-last")
      },
      "message_id": Json::null(),
      "candidate_ordinals": [],
      "ordinal": Json::null(),
    }
    let p = obj(parent)
    let status = if head.is_empty() {
      "no-reply-link"
    } else if field(link, "supported") != true {
      "unsupported-header-syntax"
    } else if head.length() != 1 || (primary && tokens.length() != 1) {
      "ambiguous-header"
    } else {
      let key : String = @json.from_json(tokens.last().unwrap())
      let matches = by_id.get(key).unwrap_or([])
      possible[index] = matches
      p["message_id"] = Json::string(key)
      p["candidate_ordinals"] = @json.to_json(matches)
      if resolves(key, matches) {
        let target = matches[0]
        parents[index] = target
        p["ordinal"] = @json.to_json(target)
        adjacency[index].push(target)
        adjacency[target].push(index)
        "resolved"
      } else if matches.is_empty() {
        "missing-parent"
      } else {
        "ambiguous-parent"
      }
    }
    p["status"] = Json::string(status)
    obj(node)["parent"] = parent
    let links : Array[Json] = []
    for entry in list(refs, "ids") {
      let name : String = @json.from_json(entry)
      let candidates = by_id.get(name).unwrap_or([])
      expanded += candidates.length()
      guard expanded <= 1048576 else { fail("Excessive thread expansion") }
      let state = if resolves(name, candidates) {
        "resolved"
      } else if candidates.is_empty() {
        "missing"
      } else {
        "ambiguous"
      }
      links.push({
        "message_id": name,
        "candidate_ordinals": candidates,
        "status": state,
      })
    }
    obj(node)["reference_links"] = Json::array(links)
  }
  let included = Array::make(nodes.length() + 1, false)
  let pending = [selected]
  while pending.pop() is Some(i) {
    if included[i] {
      continue
    }
    included[i] = true
    pending.append(adjacency[i])
  }
  let cycles : Array[Array[Int32]] = []
  let members = []
  let incoming = []
  for i, node in nodes {
    let index = i + 1
    if !included[index] {
      if possible[index].any(n => included[n]) {
        incoming.push(node)
      }
      continue
    }
    members.push(node)
    let mut next = parents[index]
    let chain = [index]
    while next > index && chain.length() <= nodes.length() {
      chain.push(next)
      next = parents[next]
    }
    if next == index {
      cycles.push(chain)
    }
  }
  let result : Json = {
    "format": "moonchat.mbox-thread.v1",
    "mailbox_digest": hash,
    "byte_count": raw.length(),
    "selected_ordinal": selected,
    "messages": members,
    "ambiguous_incoming": incoming,
    "cycles": cycles,
    "interpretation": "Literal case-sensitive supplied header links only. Component follows unique parent links in both directions; References-last is an explicit fallback, not verified ancestry. Ambiguous incoming candidates are outside the component. No subject/date grouping, identity, selection, approval or authenticated thread is inferred. Select exact ordinals with this mailbox digest using the existing review plan.",
  }
  guard @utf8.encode(text(result)).length() <= 8388608 else {
    fail("Thread context exceeds 8 MiB")
  }
  result
}
