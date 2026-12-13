///|
fn word_evidence(source : String, catalog : Json, item : Json) -> String raise {
  let evidence : Json = { "document_ref": source }
  for
    k in groups(
      "document_digest document_part comments_part document_xml_digest comments_xml_digest",
    ) {
    obj(evidence)[k] = field(catalog, k)
  }
  for k, v in obj(item) {
    obj(evidence)[k] = v
  }
  "\n\nWord comment evidence (quoted metadata, not reviewer authority):\n" +
  evidence.stringify(indent=2, escape_slash=false)
}

///|
fn import_comments(
  agenda : Json,
  plan : Json,
  catalog : Json,
  document~ : Document? = None,
) -> Json raise {
  exact(plan, ["format", "document_digest", "comments"])
  guard value(plan, "format") == "moonchat.docx-review.v1" &&
    value(plan, "document_digest") == value(catalog, "document_digest") else {
    fail("Selection needs the exact document digest")
  }
  let choices = list(plan, "comments")
  guard choices.length() >= 1 && choices.length() <= 100 else {
    fail("Select 1–100 comments")
  }
  let next = copy_json(agenda)
  let source = required(next, "source_artifact_ref")
  let index = Map([])
  for item in list(catalog, "comments") {
    index[value(item, "comment_id")] = item
  }
  let seen = Map([])
  let keys = Map([])
  for item in list(agenda, "items") {
    keys[value(item, "key")] = true
  }
  let roster = Map([])
  for person in list(agenda, "participants") {
    roster[value(person, "participant_id")] = value(person, "participant_kind")
  }
  let mut size = 0
  for choice in choices {
    exact(choice, groups("comment_id key kind author note decisions"))
    let id = required(choice, "comment_id")
    let key = required(choice, "key")
    let kind = required(choice, "kind")
    let decisions = list(choice, "decisions")
    guard index.get(id) is Some(item) &&
      !seen.contains(id) &&
      !keys.contains(key) else {
      fail("Unknown or repeated comment or item key")
    }
    guard roster.contains(required(choice, "author")) &&
      ["proposal", "question", "objection"].contains(kind) &&
      (kind != "objection" || !decisions.is_empty()) else {
      fail(
        "Comment needs an existing author, discussion kind and explicit reviewer for objections",
      )
    }
    for d in decisions {
      exact(d, ["reviewer", "prompt"])
      guard roster.get(required(d, "reviewer")) == Some("human") else {
        fail("Expected a human reviewer")
      }
      ignore(required(d, "prompt"))
    }
    keys[key] = true
    seen[id] = true
    let row = copy_json(item)
    if document is Some(doc) {
      obj(row)["quote"] = Json::string(doc.passage(item))
    }
    let body = required(choice, "note") + word_evidence(source, catalog, row)
    size += @utf8.encode(body).length()
    guard size <= 16777216 else { fail("Selected evidence exceeds 16 MiB") }
    add_item(next, choice, body)
  }
  next
}

///|
priv struct WordComparison {
  report : Json
  before : Document
  after : Document
}

///|
fn compare_docx(left : Bytes, right : Bytes) -> WordComparison raise {
  let before = word_document(left, comparison=true)
  let after = word_document(right, comparison=true)
  let old = before.comments
  let fresh = after.comments
  let order = old.keys().to_array()
  let common = order.filter(k => fresh.contains(k))
  let next = fresh.keys().filter(k => old.contains(k)).to_array()
  for k in fresh.keys() {
    if !old.contains(k) {
      order.push(k)
    }
  }
  let counts : Map[String, Int32] = {
    "added": 0,
    "removed": 0,
    "changed": 0,
    "unchanged": 0,
  }
  let changes : Array[Json] = []
  for id in order {
    let fields = []
    let status = if !old.contains(id) {
      "added"
    } else if !fresh.contains(id) {
      "removed"
    } else {
      for
        key in groups(
          "author initials date text anchor_kind start_offset end_offset quote_digest",
        ) {
        if field(old[id], key) != field(fresh[id], key) {
          fields.push(key)
        }
      }
      if fields.is_empty() {
        "unchanged"
      } else {
        "changed"
      }
    }
    counts[status] += 1
    changes.push({
      "comment_id": id,
      "status": status,
      "changed_fields": fields,
    })
  }
  let report : Json = {
    "format": "moonchat.docx-comparison.v1",
    "before": before.catalog,
    "after": after.catalog,
    "archive_changed": left != right,
    "logical_text_changed": before.source != after.source,
    "common_comment_order_changed": common != next,
    "counts": counts,
    "changes": changes,
  }
  { report, before, after, }
}

///|
fn check_plan(agenda : Json, plan : Json, doc : Document) -> Unit raise {
  editable(import_comments(agenda, plan, doc.catalog, document=Some(doc)))
}

///|
fn frozen_fields(
  input : Json,
  expected : Json,
  editable : Array[String],
) -> Unit raise {
  exact(input, obj(expected).keys().to_array())
  for key, v in obj(expected) {
    if !editable.contains(key) && field(input, key) != v {
      fail("Stale recipe or changed immutable field: " + key)
    }
  }
}

///|
fn replan(
  agenda_raw : Bytes,
  before : Bytes,
  after : Bytes,
  plan_raw : Bytes,
  recipe_raw : Bytes?,
) -> Json raise {
  let agenda = load(agenda_raw)
  let plan = load(plan_raw)
  editable(agenda)
  let pair = compare_docx(before, after)
  check_plan(agenda, plan, pair.before)
  let changes = Map([])
  let added = []
  for row in list(pair.report, "changes") {
    let id = value(row, "comment_id")
    changes[id] = row
    if value(row, "status") == "added" {
      added.push(id)
    }
  }
  let rows : Array[Json] = []
  let expected = Map([])
  let previous = Map([])
  for choice in list(plan, "comments") {
    let key = value(choice, "key")
    let id = value(choice, "comment_id")
    let change = changes[id]
    let status = value(change, "status")
    let row : Json = {
      "key": key,
      "previous_comment_id": id,
      "status": status,
      "changed_fields": field(change, "changed_fields"),
      "action": "review",
      "comment_id": if status == "removed" {
        Json::null()
      } else {
        Json::string(id)
      },
      "reason": "",
    }
    expected[key] = row
    previous[key] = choice
    rows.push(row)
  }
  let draft : Json = {
    "format": "moonchat.docx-replan.v1",
    "agenda_digest": digest(agenda_raw),
    "previous_document_digest": digest(before),
    "document_digest": digest(after),
    "previous_plan_digest": digest(plan_raw),
    "new_comment_ids": added,
    "selections": rows,
    "additions": [],
  }
  guard recipe_raw is Some(raw) else { return draft }
  let recipe = load(raw)
  frozen_fields(recipe, draft, ["selections", "additions"])
  let selections = list(recipe, "selections")
  guard selections.length() == rows.length() else {
    fail("Review each previous selection explicitly")
  }
  let choices = []
  let used = Map([])
  for row in selections {
    let key = required(row, "key")
    guard expected.get(key) is Some(original) && !used.contains(key) else {
      fail("Unknown or repeated selection")
    }
    used[key] = true
    frozen_fields(row, original, ["action", "comment_id", "reason"])
    ignore(required(row, "reason"))
    let action = value(row, "action")
    if action == "drop" {
      guard field(row, "comment_id") == Json::null() else {
        fail("Dropped selections require a null comment ID")
      }
      continue
    }
    let id = required(row, "comment_id")
    let same = id == value(row, "previous_comment_id")
    guard (same && action == "keep") || (!same && action == "remap") else {
      fail("Explicitly keep, remap or drop each selected comment")
    }
    let choice = copy_json(previous[key])
    obj(choice)["comment_id"] = Json::string(id)
    choices.push(choice)
  }
  for addition in list(recipe, "additions") {
    guard !previous.contains(required(addition, "key")) else {
      fail("Previous keys remain reserved")
    }
    choices.push(addition)
  }
  let result : Json = {
    "format": "moonchat.docx-review.v1",
    "document_digest": digest(after),
    "comments": choices,
  }
  check_plan(agenda, result, pair.after)
  result
}
