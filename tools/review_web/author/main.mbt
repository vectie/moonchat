///|
/// Check code units directly so large notes do not allocate a DOM array
/// of individual characters. Lone surrogates would be replaced during UTF-8
/// encoding and change the previewed recipe.
fn valid_unicode(s : String) -> Bool {
  let mut i = 0
  while i < s.length() {
    let first = s[i].to_int()
    i += 1
    if first >= 0xd800 && first <= 0xdfff {
      if first >= 0xdc00 || i >= s.length() {
        return false
      }
      let second = s[i].to_int()
      if second < 0xdc00 || second > 0xdfff {
        return false
      }
      i += 1
    }
  }
  true
}

///|
/// Load data inserted as a JSON string by the native, hash-bound page producer.
fn main {
  let data = @bridge.call(@bridge.global("JSON"), "parse", [
    @bridge.value("__MOONCHAT_REVIEW_DATA__"),
  ])
  let x_d : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_clone : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_bytes : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_roster : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_humans : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_comments : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_original_keys : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_choices : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_editing : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_preview : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_dirty : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_status : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_invalidate : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_changed : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_text : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_validate : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_recipe : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_element : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_button : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_select_people : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_no_edit : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_render_list : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_move : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_add_decision : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_begin : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_read_edit : Ref[@bridge.V] = Ref(@bridge.missing)
  x_invalidate.val = @bridge.value(() => {
    ({
      x_preview.val = @bridge.null_value
      x_preview.val
    })
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-preview-text")]),
      "textContent",
      @bridge.value(""),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-download")]),
      "disabled",
      @bridge.value(true),
    )
    |> ignore
    @bridge.missing
  })
  x_changed.val = @bridge.value(() => {
    ({
      x_dirty.val = @bridge.value(true)
      x_dirty.val
    })
    |> ignore
    @bridge.invoke(x_invalidate.val, []) |> ignore
    @bridge.missing
  })
  x_text.val = @bridge.value((x_value : @bridge.V, x_field : @bridge.V) => {
    if @bridge.truth(
        @bridge.alternative(
          @bridge.value(
            !@bridge.equal(
              @bridge.value(@bridge.kind(x_value)),
              @bridge.value("string"),
            ),
          ),
          () => @bridge.value(!@bridge.truth(@bridge.call(x_value, "trim", []))),
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.add(x_field, @bridge.value(" is required.")),
        ]),
      )
    }
    if !valid_unicode(@bridge.text(x_value)) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.add(x_field, @bridge.value(" requires valid Unicode text.")),
        ]),
      )
    }
    @bridge.missing
  })
  x_validate.val = @bridge.value((x_choice : @bridge.V, x_others : @bridge.V) => {
    if @bridge.truth(
        @bridge.value(
          !@bridge.truth(
            @bridge.call(x_comments.val, "has", [
              @bridge.get(x_choice, "comment_id"),
            ]),
          ),
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value("Unknown Word comment."),
        ]),
      )
    }
    @bridge.invoke(x_text.val, [
      @bridge.get(x_choice, "key"),
      @bridge.value("Item key"),
    ])
    |> ignore
    if @bridge.truth(
        @bridge.value(
          !@bridge.truth(
            @bridge.call(
              @bridge.construct(@bridge.global("RegExp"), [
                @bridge.value("^[A-Za-z0-9_.-]+$"),
                @bridge.value(""),
              ]),
              "test",
              [@bridge.get(x_choice, "key")],
            ),
          ),
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value(
            "Use letters, numbers, underscores, dots or hyphens in the item key.",
          ),
        ]),
      )
    }
    if @bridge.truth(
        @bridge.alternative(
          @bridge.call(x_original_keys.val, "has", [
            @bridge.get(x_choice, "key"),
          ]),
          () => {
            @bridge.call(x_others, "some", [
              @bridge.value((x_item : @bridge.V) => {
                @bridge.value(
                  @bridge.equal(
                    @bridge.get(x_item, "key"),
                    @bridge.get(x_choice, "key"),
                  ),
                )
              }),
            ])
          },
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value("Item key already exists; choose a unique key."),
        ]),
      )
    }
    if @bridge.truth(
        @bridge.call(x_others, "some", [
          @bridge.value((x_item : @bridge.V) => {
            @bridge.value(
              @bridge.equal(
                @bridge.get(x_item, "comment_id"),
                @bridge.get(x_choice, "comment_id"),
              ),
            )
          }),
        ]),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value("Word comment is already selected."),
        ]),
      )
    }
    if @bridge.truth(
        @bridge.value(
          !@bridge.truth(
            @bridge.call(
              @bridge.list([
                @bridge.value("question"),
                @bridge.value("objection"),
                @bridge.value("proposal"),
              ]),
              "includes",
              [@bridge.get(x_choice, "kind")],
            ),
          ),
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value("Choose a discussion kind."),
        ]),
      )
    }
    if @bridge.truth(
        @bridge.value(
          !@bridge.truth(
            @bridge.call(x_roster.val, "has", [@bridge.get(x_choice, "author")]),
          ),
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value("Choose an existing agenda author."),
        ]),
      )
    }
    @bridge.invoke(x_text.val, [
      @bridge.get(x_choice, "note"),
      @bridge.value("Curator note"),
    ])
    |> ignore
    if @bridge.truth(
        @bridge.and_then(
          @bridge.value(
            @bridge.equal(
              @bridge.get(x_choice, "kind"),
              @bridge.value("objection"),
            ),
          ),
          () => {
            @bridge.value(
              !@bridge.truth(
                @bridge.get(@bridge.get(x_choice, "decisions"), "length"),
              ),
            )
          },
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value(
            "An objection needs an explicit human decision request.",
          ),
        ]),
      )
    }
    let x_assigned : @bridge.V = @bridge.construct(@bridge.global("Set"), [])
    for item_2179 in @bridge.entries(@bridge.get(x_choice, "decisions")) {
      let x_decision : @bridge.V = item_2179
      if @bridge.truth(
          @bridge.alternative(
            @bridge.value(
              !@bridge.truth(
                @bridge.call(x_roster.val, "has", [
                  @bridge.get(x_decision, "reviewer"),
                ]),
              ),
            ),
            () => {
              @bridge.value(
                !@bridge.equal(
                  @bridge.get(
                    @bridge.call(x_roster.val, "get", [
                      @bridge.get(x_decision, "reviewer"),
                    ]),
                    "participant_kind",
                  ),
                  @bridge.value("human"),
                ),
              )
            },
          ),
        ) {
        return @bridge.throw_error(
          @bridge.invoke(@bridge.global("Error"), [
            @bridge.value("Choose an existing human reviewer."),
          ]),
        )
      }
      if @bridge.truth(
          @bridge.call(x_assigned, "has", [@bridge.get(x_decision, "reviewer")]),
        ) {
        return @bridge.throw_error(
          @bridge.invoke(@bridge.global("Error"), [
            @bridge.value("Each reviewer can have one request per item."),
          ]),
        )
      }
      @bridge.call(x_assigned, "add", [@bridge.get(x_decision, "reviewer")])
      |> ignore
      @bridge.invoke(x_text.val, [
        @bridge.get(x_decision, "prompt"),
        @bridge.value("Decision prompt"),
      ])
      |> ignore
    }
    @bridge.missing
  })
  x_recipe.val = @bridge.value((x_rows : @bridge.V) => {
    if @bridge.truth(
        @bridge.alternative(
          @bridge.value(
            @bridge.number(@bridge.get(x_rows, "length")) <
            @bridge.number(@bridge.value(1)),
          ),
          () => {
            @bridge.value(
              @bridge.number(@bridge.get(x_rows, "length")) >
              @bridge.number(@bridge.value(100)),
            )
          },
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value("Select 1–100 comments."),
        ]),
      )
    }
    let mut x_cost : @bridge.V = @bridge.value(0)
    @bridge.call(x_rows, "forEach", [
      @bridge.value((x_choice : @bridge.V, x_index : @bridge.V) => {
        @bridge.invoke(x_validate.val, [
          x_choice,
          @bridge.call(x_rows, "filter", [
            @bridge.value((_ : @bridge.V, x_other : @bridge.V) => {
              @bridge.value(!@bridge.equal(x_other, x_index))
            }),
          ]),
        ])
        |> ignore
        ({
          x_cost = @bridge.add(
            x_cost,
            @bridge.add(
              @bridge.invoke(x_bytes.val, [@bridge.get(x_choice, "note")]),
              @bridge.get(
                @bridge.call(x_comments.val, "get", [
                  @bridge.get(x_choice, "comment_id"),
                ]),
                "evidence_bytes",
              ),
            ),
          )
          x_cost
        })
        |> ignore
        @bridge.missing
      }),
    ])
    |> ignore
    if @bridge.truth(
        @bridge.value(
          @bridge.number(x_cost) >
          @bridge.number(
            @bridge.value(
              @bridge.number(
                @bridge.value(
                  @bridge.number(@bridge.value(16)) *
                  @bridge.number(@bridge.value(1024)),
                ),
              ) *
              @bridge.number(@bridge.value(1024)),
            ),
          ),
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value(
            "Selected comment evidence exceeds 16 MiB; select fewer ranges.",
          ),
        ]),
      )
    }
    let x_result : @bridge.V = @bridge.add(
      @bridge.call(@bridge.global("JSON"), "stringify", [
        @bridge.object([
          ("format", @bridge.value("moonchat.docx-review.v1")),
          (
            "document_digest",
            @bridge.get(@bridge.get(data, "plan"), "document_digest"),
          ),
          ("comments", x_rows),
        ]),
        @bridge.null_value,
        @bridge.value(2),
      ]),
      @bridge.value("\n"),
    )
    if @bridge.truth(
        @bridge.value(
          @bridge.number(@bridge.invoke(x_bytes.val, [x_result])) >
          @bridge.number(
            @bridge.value(
              @bridge.number(
                @bridge.value(
                  @bridge.number(@bridge.value(4)) *
                  @bridge.number(@bridge.value(1024)),
                ),
              ) *
              @bridge.number(@bridge.value(1024)),
            ),
          ),
        ),
      ) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value(
            "Selection recipe exceeds 4 MiB. Shorten notes or prompts.",
          ),
        ]),
      )
    }
    return x_result
  })
  x_element.val = @bridge.value((x_tag : @bridge.V, x_value : @bridge.V) => {
    let x_node : @bridge.V = @bridge.call(
      @bridge.global("document"),
      "createElement",
      [x_tag],
    )
    if @bridge.truth(@bridge.value(!@bridge.equal(x_value, @bridge.missing))) {
      @bridge.put(x_node, "textContent", x_value) |> ignore
    }
    return x_node
  })
  x_button.val = @bridge.value((x_label : @bridge.V, x_action : @bridge.V) => {
    let x_node : @bridge.V = @bridge.invoke(x_element.val, [
      @bridge.value("button"),
      x_label,
    ])
    @bridge.put(x_node, "type", @bridge.value("button")) |> ignore
    @bridge.call(x_node, "addEventListener", [@bridge.value("click"), x_action])
    |> ignore
    return x_node
  })
  x_select_people.val = @bridge.value((
    x_select : @bridge.V,
    x_people : @bridge.V,
    x_value : @bridge.V,
  ) => {
    @bridge.call(x_select, "replaceChildren", []) |> ignore
    let x_empty : @bridge.V = @bridge.invoke(x_element.val, [
      @bridge.value("option"),
      @bridge.value("Choose a person"),
    ])
    @bridge.put(x_empty, "value", @bridge.value("")) |> ignore
    @bridge.call(x_select, "append", [x_empty]) |> ignore
    for item_3736 in @bridge.entries(x_people) {
      let x_person : @bridge.V = item_3736
      let x_option : @bridge.V = @bridge.invoke(x_element.val, [
        @bridge.value("option"),
        @bridge.add(
          @bridge.add(
            @bridge.add(
              @bridge.add(
                @bridge.add(
                  @bridge.get(x_person, "display_name"),
                  @bridge.value(" ("),
                ),
                @bridge.get(x_person, "participant_id"),
              ),
              @bridge.value(", "),
            ),
            @bridge.get(x_person, "participant_kind"),
          ),
          @bridge.value(")"),
        ),
      ])
      @bridge.put(x_option, "value", @bridge.get(x_person, "participant_id"))
      |> ignore
      @bridge.call(x_select, "append", [x_option]) |> ignore
    }
    @bridge.put(x_select, "value", x_value) |> ignore
    @bridge.missing
  })
  x_no_edit.val = @bridge.value(() => {
    if @bridge.truth(x_editing.val) {
      @bridge.invoke(x_status.val, [
        @bridge.value(
          "Apply or cancel the open item edit first. Your text is retained.",
        ),
      ])
      |> ignore
      return @bridge.value(false)
    }
    return @bridge.value(true)
  })
  x_render_list.val = @bridge.value(() => {
    let x_list : @bridge.V = @bridge.invoke(x_d.val, [
      @bridge.value("author-items"),
    ])
    @bridge.call(x_list, "replaceChildren", []) |> ignore
    @bridge.call(x_choices.val, "forEach", [
      @bridge.value((x_choice : @bridge.V, x_index : @bridge.V) => {
        let x_row : @bridge.V = @bridge.invoke(x_element.val, [
          @bridge.value("li"),
        ])
        @bridge.call(x_row, "append", [
          @bridge.invoke(x_element.val, [
            @bridge.value("span"),
            @bridge.add(
              @bridge.add(
                @bridge.add(
                  @bridge.add(
                    @bridge.get(x_choice, "key"),
                    @bridge.value(" · "),
                  ),
                  @bridge.get(x_choice, "kind"),
                ),
                @bridge.value(" · Word comment "),
              ),
              @bridge.get(x_choice, "comment_id"),
            ),
          ]),
        ])
        |> ignore
        @bridge.call(x_row, "append", [
          @bridge.invoke(x_button.val, [
            @bridge.add(@bridge.value("Edit "), @bridge.get(x_choice, "key")),
            @bridge.value(() => {
              @bridge.invoke(x_begin.val, [@bridge.get(x_choice, "comment_id")])
            }),
          ]),
        ])
        |> ignore
        let x_up : @bridge.V = @bridge.invoke(x_button.val, [
          @bridge.add(
            @bridge.add(@bridge.value("Move "), @bridge.get(x_choice, "key")),
            @bridge.value(" up"),
          ),
          @bridge.value(() => {
            @bridge.invoke(x_move.val, [
              x_index,
              @bridge.value(-@bridge.number(@bridge.value(1))),
            ])
          }),
        ])
        let x_down : @bridge.V = @bridge.invoke(x_button.val, [
          @bridge.add(
            @bridge.add(@bridge.value("Move "), @bridge.get(x_choice, "key")),
            @bridge.value(" down"),
          ),
          @bridge.value(() => {
            @bridge.invoke(x_move.val, [x_index, @bridge.value(1)])
          }),
        ])
        @bridge.put(
          x_up,
          "disabled",
          @bridge.value(@bridge.equal(x_index, @bridge.value(0))),
        )
        |> ignore
        @bridge.put(
          x_down,
          "disabled",
          @bridge.value(
            @bridge.equal(
              x_index,
              @bridge.value(
                @bridge.number(@bridge.get(x_choices.val, "length")) -
                @bridge.number(@bridge.value(1)),
              ),
            ),
          ),
        )
        |> ignore
        @bridge.call(x_row, "append", [
          x_up,
          x_down,
          @bridge.invoke(x_button.val, [
            @bridge.add(@bridge.value("Remove "), @bridge.get(x_choice, "key")),
            @bridge.value(() => {
              if @bridge.truth(
                  @bridge.value(
                    !@bridge.truth(@bridge.invoke(x_no_edit.val, [])),
                  ),
                ) {
                return @bridge.missing
              }
              @bridge.call(x_choices.val, "splice", [x_index, @bridge.value(1)])
              |> ignore
              @bridge.invoke(x_changed.val, []) |> ignore
              @bridge.invoke(x_render_list.val, []) |> ignore
              @bridge.invoke(x_status.val, [
                @bridge.value(
                  "Selection removed. Original comment and source are still retained.",
                ),
              ])
              |> ignore
              @bridge.missing
            }),
          ]),
        ])
        |> ignore
        @bridge.call(x_list, "append", [x_row]) |> ignore
        @bridge.missing
      }),
    ])
    |> ignore
    for item_4980 in @bridge.entries(@bridge.call(x_comments.val, "keys", [])) {
      let x_id : @bridge.V = item_4980
      @bridge.put(
        @bridge.invoke(x_d.val, [
          @bridge.add(@bridge.value("author-select-"), x_id),
        ]),
        "textContent",
        if @bridge.truth(
            @bridge.call(x_choices.val, "some", [
              @bridge.value((x_choice : @bridge.V) => {
                @bridge.value(
                  @bridge.equal(@bridge.get(x_choice, "comment_id"), x_id),
                )
              }),
            ]),
          ) {
          @bridge.value("Edit selected item")
        } else {
          @bridge.value("Select for review")
        },
      )
      |> ignore
    }
    @bridge.missing
  })
  x_move.val = @bridge.value((x_index : @bridge.V, x_delta : @bridge.V) => {
    if @bridge.truth(
        @bridge.alternative(
          @bridge.alternative(
            @bridge.value(!@bridge.truth(@bridge.invoke(x_no_edit.val, []))),
            () => {
              @bridge.value(
                @bridge.number(@bridge.add(x_index, x_delta)) <
                @bridge.number(@bridge.value(0)),
              )
            },
          ),
          () => {
            @bridge.value(
              @bridge.number(@bridge.add(x_index, x_delta)) >=
              @bridge.number(@bridge.get(x_choices.val, "length")),
            )
          },
        ),
      ) {
      return @bridge.missing
    }
    ({
      let targets_5263 = @bridge.list([
        @bridge.get(x_choices.val, @bridge.text(@bridge.add(x_index, x_delta))),
        @bridge.get(x_choices.val, @bridge.text(x_index)),
      ])
      @bridge.put(
        x_choices.val,
        @bridge.text(x_index),
        @bridge.get(targets_5263, "0"),
      )
      |> ignore
      @bridge.put(
        x_choices.val,
        @bridge.text(@bridge.add(x_index, x_delta)),
        @bridge.get(targets_5263, "1"),
      )
      |> ignore
      targets_5263
    })
    |> ignore
    @bridge.invoke(x_changed.val, []) |> ignore
    @bridge.invoke(x_render_list.val, []) |> ignore
    @bridge.invoke(x_status.val, [
      @bridge.value(
        "Selection order changed. Preview again before downloading.",
      ),
    ])
    |> ignore
    @bridge.missing
  })
  x_add_decision.val = @bridge.value((arg_0 : @bridge.V) => {
    let x_decision : @bridge.V = @bridge.defaulted(arg_0, () => {
      @bridge.object([
        ("reviewer", @bridge.value("")),
        ("prompt", @bridge.value("")),
      ])
    })
    let x_row : @bridge.V = @bridge.invoke(x_element.val, [
      @bridge.value("fieldset"),
    ])
    let x_legend : @bridge.V = @bridge.invoke(x_element.val, [
      @bridge.value("legend"),
      @bridge.value("Proposed human request"),
    ])
    let x_label : @bridge.V = @bridge.invoke(x_element.val, [
      @bridge.value("label"),
      @bridge.value("Reviewer "),
    ])
    let x_select : @bridge.V = @bridge.invoke(x_element.val, [
      @bridge.value("select"),
    ])
    @bridge.invoke(x_select_people.val, [
      x_select,
      x_humans.val,
      @bridge.get(x_decision, "reviewer"),
    ])
    |> ignore
    @bridge.call(x_label, "append", [x_select]) |> ignore
    let x_prompt_label : @bridge.V = @bridge.invoke(x_element.val, [
      @bridge.value("label"),
      @bridge.value("Decision prompt"),
    ])
    let x_prompt : @bridge.V = @bridge.invoke(x_element.val, [
      @bridge.value("textarea"),
    ])
    @bridge.put(x_prompt, "rows", @bridge.value(3)) |> ignore
    @bridge.put(x_prompt, "value", @bridge.get(x_decision, "prompt")) |> ignore
    @bridge.call(x_prompt_label, "append", [x_prompt]) |> ignore
    @bridge.call(x_select, "addEventListener", [
      @bridge.value("change"),
      x_changed.val,
    ])
    |> ignore
    @bridge.call(x_prompt, "addEventListener", [
      @bridge.value("input"),
      x_changed.val,
    ])
    |> ignore
    @bridge.call(x_row, "append", [
      x_legend,
      x_label,
      x_prompt_label,
      @bridge.invoke(x_button.val, [
        @bridge.value("Remove request"),
        @bridge.value(() => {
          @bridge.call(x_row, "remove", []) |> ignore
          @bridge.invoke(x_changed.val, []) |> ignore
          @bridge.missing
        }),
      ]),
    ])
    |> ignore
    @bridge.call(
      @bridge.invoke(x_d.val, [@bridge.value("author-decisions")]),
      "append",
      [x_row],
    )
    |> ignore
    @bridge.missing
  })
  x_begin.val = @bridge.value((x_id : @bridge.V) => {
    if @bridge.truth(x_editing.val) {
      if @bridge.truth(
          @bridge.value(
            !@bridge.equal(@bridge.get(x_editing.val, "comment_id"), x_id),
          ),
        ) {
        @bridge.invoke(x_status.val, [
          @bridge.value(
            "Apply or cancel the open item edit before selecting another comment. Your text is retained.",
          ),
        ])
        |> ignore
      }
      @bridge.call(
        @bridge.invoke(x_d.val, [@bridge.value("author-key")]),
        "focus",
        [],
      )
      |> ignore
      return @bridge.missing
    }
    let x_saved : @bridge.V = @bridge.call(x_choices.val, "find", [
      @bridge.value((x_choice : @bridge.V) => {
        @bridge.value(@bridge.equal(@bridge.get(x_choice, "comment_id"), x_id))
      }),
    ])
    if @bridge.truth(
        @bridge.and_then(@bridge.value(!@bridge.truth(x_saved)), () => {
          @bridge.value(
            @bridge.equal(
              @bridge.get(x_choices.val, "length"),
              @bridge.value(100),
            ),
          )
        }),
      ) {
      @bridge.invoke(x_status.val, [
        @bridge.value("Select at most 100 comments."),
      ])
      |> ignore
      return @bridge.missing
    }
    if @bridge.truth(
        @bridge.value(
          !@bridge.truth(@bridge.call(x_comments.val, "has", [x_id])),
        ),
      ) {
      @bridge.invoke(x_status.val, [@bridge.value("Unknown comment.")])
      |> ignore
      return @bridge.missing
    }
    let mut x_key : @bridge.V = @bridge.add(
      @bridge.value("word-comment-"),
      x_id,
    )
    while @bridge.truth(
            @bridge.alternative(
              @bridge.call(x_original_keys.val, "has", [x_key]),
              () => {
                @bridge.call(x_choices.val, "some", [
                  @bridge.value((x_choice : @bridge.V) => {
                    @bridge.value(
                      @bridge.equal(@bridge.get(x_choice, "key"), x_key),
                    )
                  }),
                ])
              },
            ),
          ) {
      ({
        x_key = @bridge.add(x_key, @bridge.value("-new"))
        x_key
      })
      |> ignore
    }
    ({
      x_editing.val = if @bridge.truth(x_saved) {
        @bridge.invoke(x_clone.val, [x_saved])
      } else {
        @bridge.object([
          ("comment_id", x_id),
          ("key", x_key),
          ("kind", @bridge.value("question")),
          ("author", @bridge.value("")),
          ("note", @bridge.value("")),
          ("decisions", @bridge.list([])),
        ])
      }
      x_editing.val
    })
    |> ignore
    @bridge.invoke(x_invalidate.val, []) |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-editor")]),
      "hidden",
      @bridge.value(false),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-heading")]),
      "textContent",
      @bridge.add(@bridge.value("Author Word comment "), x_id),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-source")]),
      "href",
      @bridge.add(@bridge.value("#source-"), x_id),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-comment")]),
      "href",
      @bridge.add(@bridge.value("#comment-"), x_id),
    )
    |> ignore
    let x_source : @bridge.V = @bridge.call(x_comments.val, "get", [x_id])
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-original")]),
      "textContent",
      @bridge.get(
        @bridge.invoke(x_d.val, [
          @bridge.add(@bridge.value("author-original-text-"), x_id),
        ]),
        "textContent",
      ),
    )
    |> ignore
    let x_quote : @bridge.V = @bridge.invoke(x_d.val, [
      @bridge.add(@bridge.value("author-quote-text-"), x_id),
    ])
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-quote")]),
      "textContent",
      if @bridge.truth(x_quote) {
        @bridge.get(x_quote, "textContent")
      } else {
        @bridge.value("No text selected; nearby words are context only.")
      },
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-anchor")]),
      "textContent",
      @bridge.add(
        @bridge.add(
          @bridge.add(
            @bridge.add(
              @bridge.add(
                @bridge.add(
                  @bridge.get(x_source, "anchor_kind"),
                  @bridge.value(" · ["),
                ),
                @bridge.get(x_source, "start_offset"),
              ),
              @bridge.value(", "),
            ),
            @bridge.get(x_source, "end_offset"),
          ),
          @bridge.value(") Unicode code points. "),
        ),
        if @bridge.truth(
            @bridge.value(
              @bridge.number(
                @bridge.value(
                  @bridge.number(@bridge.get(x_source, "end_offset")) -
                  @bridge.number(@bridge.get(x_source, "start_offset")),
                ),
              ) >
              @bridge.number(@bridge.value(2000)),
            ),
          ) {
          @bridge.value(
            "Excerpt limited to 2,000 characters; use the full source link above.",
          )
        } else {
          @bridge.value("Exact anchored passage.")
        },
      ),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-key")]),
      "value",
      @bridge.get(x_editing.val, "key"),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-kind")]),
      "value",
      @bridge.get(x_editing.val, "kind"),
    )
    |> ignore
    @bridge.invoke(x_select_people.val, [
      @bridge.invoke(x_d.val, [@bridge.value("author-person")]),
      @bridge.get(@bridge.get(data, "agenda"), "participants"),
      @bridge.get(x_editing.val, "author"),
    ])
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-note")]),
      "value",
      @bridge.get(x_editing.val, "note"),
    )
    |> ignore
    @bridge.call(
      @bridge.invoke(x_d.val, [@bridge.value("author-decisions")]),
      "replaceChildren",
      [],
    )
    |> ignore
    @bridge.call(@bridge.get(x_editing.val, "decisions"), "forEach", [
      x_add_decision.val,
    ])
    |> ignore
    @bridge.invoke(x_status.val, [
      @bridge.value(
        "Edit the discussion and requests, then apply or cancel. Source and comments remain unchanged.",
      ),
    ])
    |> ignore
    @bridge.call(
      @bridge.invoke(x_d.val, [@bridge.value("author-key")]),
      "focus",
      [],
    )
    |> ignore
    @bridge.missing
  })
  x_read_edit.val = @bridge.value(() => {
    return @bridge.object([
      ("comment_id", @bridge.get(x_editing.val, "comment_id")),
      (
        "key",
        @bridge.get(
          @bridge.invoke(x_d.val, [@bridge.value("author-key")]),
          "value",
        ),
      ),
      (
        "kind",
        @bridge.get(
          @bridge.invoke(x_d.val, [@bridge.value("author-kind")]),
          "value",
        ),
      ),
      (
        "author",
        @bridge.get(
          @bridge.invoke(x_d.val, [@bridge.value("author-person")]),
          "value",
        ),
      ),
      (
        "note",
        @bridge.get(
          @bridge.invoke(x_d.val, [@bridge.value("author-note")]),
          "value",
        ),
      ),
      (
        "decisions",
        @bridge.call(@bridge.global("Array"), "from", [
          @bridge.get(
            @bridge.invoke(x_d.val, [@bridge.value("author-decisions")]),
            "children",
          ),
          @bridge.value((x_row : @bridge.V) => {
            @bridge.object([
              (
                "reviewer",
                @bridge.get(
                  @bridge.call(x_row, "querySelector", [@bridge.value("select")]),
                  "value",
                ),
              ),
              (
                "prompt",
                @bridge.get(
                  @bridge.call(x_row, "querySelector", [
                    @bridge.value("textarea"),
                  ]),
                  "value",
                ),
              ),
            ])
          }),
        ]),
      ),
    ])
  })
  x_d.val = @bridge.value((x_id : @bridge.V) => {
    @bridge.call(@bridge.global("document"), "getElementById", [x_id])
  })
  x_clone.val = @bridge.value((x_value : @bridge.V) => {
    @bridge.call(@bridge.global("JSON"), "parse", [
      @bridge.call(@bridge.global("JSON"), "stringify", [x_value]),
    ])
  })
  x_bytes.val = @bridge.value((x_value : @bridge.V) => {
    @bridge.get(
      @bridge.call(
        @bridge.construct(@bridge.global("TextEncoder"), []),
        "encode",
        [x_value],
      ),
      "length",
    )
  })
  x_roster.val = @bridge.construct(@bridge.global("Map"), [
    @bridge.call(
      @bridge.get(@bridge.get(data, "agenda"), "participants"),
      "map",
      [
        @bridge.value((x_person : @bridge.V) => {
          @bridge.list([@bridge.get(x_person, "participant_id"), x_person])
        }),
      ],
    ),
  ])
  x_humans.val = @bridge.call(
    @bridge.get(@bridge.get(data, "agenda"), "participants"),
    "filter",
    [
      @bridge.value((x_person : @bridge.V) => {
        @bridge.value(
          @bridge.equal(
            @bridge.get(x_person, "participant_kind"),
            @bridge.value("human"),
          ),
        )
      }),
    ],
  )
  x_comments.val = @bridge.construct(@bridge.global("Map"), [
    @bridge.call(@bridge.get(data, "comments"), "map", [
      @bridge.value((x_comment : @bridge.V) => {
        @bridge.list([@bridge.get(x_comment, "comment_id"), x_comment])
      }),
    ]),
  ])
  x_original_keys.val = @bridge.construct(@bridge.global("Set"), [
    @bridge.call(@bridge.get(@bridge.get(data, "agenda"), "items"), "map", [
      @bridge.value((x_item : @bridge.V) => @bridge.get(x_item, "key")),
    ]),
  ])
  x_choices.val = @bridge.invoke(x_clone.val, [
    @bridge.get(@bridge.get(data, "plan"), "comments"),
  ])
  x_editing.val = @bridge.null_value
  x_preview.val = @bridge.null_value
  x_dirty.val = @bridge.value(false)
  x_status.val = @bridge.value((x_message : @bridge.V) => {
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("author-status")]),
      "textContent",
      x_message,
    )
    |> ignore
    @bridge.missing
  })
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("author-apply")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        if @bridge.truth(@bridge.value(!@bridge.truth(x_editing.val))) {
          return @bridge.missing
        }
        match
          @bridge.attempt(() => {
            let x_choice : @bridge.V = @bridge.invoke(x_read_edit.val, [])
            let x_next : @bridge.V = @bridge.call(x_choices.val, "filter", [
              @bridge.value((x_item : @bridge.V) => {
                @bridge.value(
                  !@bridge.equal(
                    @bridge.get(x_item, "comment_id"),
                    @bridge.get(x_choice, "comment_id"),
                  ),
                )
              }),
            ])
            @bridge.invoke(x_validate.val, [x_choice, x_next]) |> ignore
            let x_index : @bridge.V = @bridge.call(x_choices.val, "findIndex", [
              @bridge.value((x_item : @bridge.V) => {
                @bridge.value(
                  @bridge.equal(
                    @bridge.get(x_item, "comment_id"),
                    @bridge.get(x_choice, "comment_id"),
                  ),
                )
              }),
            ])
            if @bridge.truth(
                @bridge.value(
                  @bridge.number(x_index) < @bridge.number(@bridge.value(0)),
                ),
              ) {
              @bridge.call(x_next, "push", [x_choice]) |> ignore
            } else {
              @bridge.call(x_next, "splice", [
                x_index,
                @bridge.value(0),
                x_choice,
              ])
              |> ignore
            }
            @bridge.invoke(x_recipe.val, [x_next]) |> ignore
            ({
              x_choices.val = x_next
              x_choices.val
            })
            |> ignore
            ({
              x_editing.val = @bridge.null_value
              x_editing.val
            })
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("author-editor")]),
              "hidden",
              @bridge.value(true),
            )
            |> ignore
            @bridge.invoke(x_changed.val, []) |> ignore
            @bridge.invoke(x_render_list.val, []) |> ignore
            @bridge.invoke(x_status.val, [
              @bridge.value(
                "Selection applied locally. Preview the complete recipe next.",
              ),
            ])
            |> ignore
            None
          }) {
          Ok(Some(result)) => return result
          Ok(None) => ()
          Err(failure) => {
            let x_error : @bridge.V = failure
            @bridge.invoke(x_status.val, [@bridge.get(x_error, "message")])
            |> ignore
          }
        }
        @bridge.missing
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("author-cancel")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        if @bridge.truth(@bridge.value(!@bridge.truth(x_editing.val))) {
          return @bridge.missing
        }
        ({
          x_editing.val = @bridge.null_value
          x_editing.val
        })
        |> ignore
        @bridge.put(
          @bridge.invoke(x_d.val, [@bridge.value("author-editor")]),
          "hidden",
          @bridge.value(true),
        )
        |> ignore
        @bridge.invoke(x_invalidate.val, []) |> ignore
        @bridge.invoke(x_status.val, [
          @bridge.value(
            "Item edit cancelled. Previously applied selections are unchanged.",
          ),
        ])
        |> ignore
        @bridge.missing
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("author-add-decision")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        if @bridge.truth(@bridge.value(!@bridge.truth(x_editing.val))) {
          return @bridge.missing
        }
        if @bridge.truth(
            @bridge.value(
              @bridge.number(
                @bridge.get(
                  @bridge.get(
                    @bridge.invoke(x_d.val, [@bridge.value("author-decisions")]),
                    "children",
                  ),
                  "length",
                ),
              ) >=
              @bridge.number(@bridge.get(x_humans.val, "length")),
            ),
          ) {
          @bridge.invoke(x_status.val, [
            @bridge.value(
              "There can be one request per existing human reviewer on an item.",
            ),
          ])
          |> ignore
          return @bridge.missing
        }
        @bridge.invoke(x_add_decision.val, []) |> ignore
        @bridge.invoke(x_changed.val, []) |> ignore
        @bridge.missing
      }),
    ],
  )
  |> ignore
  for
    item_9564 in @bridge.entries(
      @bridge.list([@bridge.value("author-key"), @bridge.value("author-note")]),
    ) {
    let x_id : @bridge.V = item_9564
    @bridge.call(@bridge.invoke(x_d.val, [x_id]), "addEventListener", [
      @bridge.value("input"),
      x_changed.val,
    ])
    |> ignore
  }
  for
    item_9654 in @bridge.entries(
      @bridge.list([
        @bridge.value("author-kind"),
        @bridge.value("author-person"),
      ]),
    ) {
    let x_id : @bridge.V = item_9654
    @bridge.call(@bridge.invoke(x_d.val, [x_id]), "addEventListener", [
      @bridge.value("change"),
      x_changed.val,
    ])
    |> ignore
  }
  for item_9748 in @bridge.entries(@bridge.call(x_comments.val, "keys", [])) {
    let x_id : @bridge.V = item_9748
    @bridge.call(
      @bridge.invoke(x_d.val, [
        @bridge.add(@bridge.value("author-select-"), x_id),
      ]),
      "addEventListener",
      [
        @bridge.value("click"),
        @bridge.value(() => @bridge.invoke(x_begin.val, [x_id])),
      ],
    )
    |> ignore
  }
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("author-preview")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        if @bridge.truth(
            @bridge.value(!@bridge.truth(@bridge.invoke(x_no_edit.val, []))),
          ) {
          return @bridge.missing
        }
        @bridge.invoke(x_invalidate.val, []) |> ignore
        match
          @bridge.attempt(() => {
            ({
              x_preview.val = @bridge.invoke(x_recipe.val, [x_choices.val])
              x_preview.val
            })
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("author-preview-text")]),
              "textContent",
              x_preview.val,
            )
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("author-download")]),
              "disabled",
              @bridge.value(false),
            )
            |> ignore
            @bridge.invoke(x_status.val, [
              @bridge.value(
                "Exact recipe preview ready. This is preparation; the native composer still validates the agenda and exact DOCX.",
              ),
            ])
            |> ignore
            None
          }) {
          Ok(Some(result)) => return result
          Ok(None) => ()
          Err(failure) => {
            let x_error : @bridge.V = failure
            @bridge.invoke(x_status.val, [@bridge.get(x_error, "message")])
            |> ignore
          }
        }
        @bridge.missing
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("author-download")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        if @bridge.truth(
            @bridge.alternative(
              @bridge.value(!@bridge.truth(@bridge.invoke(x_no_edit.val, []))),
              () => {
                @bridge.value(@bridge.equal(x_preview.val, @bridge.null_value))
              },
            ),
          ) {
          @bridge.invoke(x_status.val, [
            @bridge.value("Preview the current selections before downloading."),
          ])
          |> ignore
          return @bridge.missing
        }
        let mut x_url : @bridge.V = @bridge.missing
        let mut x_anchor : @bridge.V = @bridge.missing
        {
          defer {
            if @bridge.truth(x_anchor) {
              @bridge.call(x_anchor, "remove", []) |> ignore
            }
            if @bridge.truth(x_url) {
              @bridge.invoke(@bridge.global("setTimeout"), [
                @bridge.value(() => {
                  @bridge.call(@bridge.global("URL"), "revokeObjectURL", [x_url])
                }),
                @bridge.value(1000),
              ])
              |> ignore
            }
          }
          match
            @bridge.attempt(() => {
              if @bridge.truth(
                  @bridge.value(
                    !@bridge.equal(
                      x_preview.val,
                      @bridge.invoke(x_recipe.val, [x_choices.val]),
                    ),
                  ),
                ) {
                @bridge.invoke(x_invalidate.val, []) |> ignore
                return Some(
                  @bridge.throw_error(
                    @bridge.invoke(@bridge.global("Error"), [
                      @bridge.value("Selections changed. Preview again."),
                    ]),
                  ),
                )
              }
              ({
                x_url = @bridge.call(@bridge.global("URL"), "createObjectURL", [
                  @bridge.construct(@bridge.global("Blob"), [
                    @bridge.list([x_preview.val]),
                    @bridge.object([
                      ("type", @bridge.value("application/json;charset=utf-8")),
                    ]),
                  ]),
                ])
                x_url
              })
              |> ignore
              ({
                x_anchor = @bridge.invoke(x_element.val, [@bridge.value("a")])
                x_anchor
              })
              |> ignore
              @bridge.put(x_anchor, "href", x_url) |> ignore
              @bridge.put(
                x_anchor,
                "download",
                @bridge.value("selections.json"),
              )
              |> ignore
              @bridge.call(
                @bridge.get(@bridge.global("document"), "body"),
                "append",
                [x_anchor],
              )
              |> ignore
              @bridge.call(x_anchor, "click", []) |> ignore
              @bridge.invoke(x_status.val, [
                @bridge.value(
                  "Download requested. Confirm selections.json was saved, and keep the original agenda and exact DOCX. No save acknowledgement is available here.",
                ),
              ])
              |> ignore
              None
            }) {
            Ok(Some(result)) => return result
            Ok(None) => ()
            Err(failure) => {
              let x_error : @bridge.V = failure
              @bridge.invoke(x_status.val, [
                @bridge.add(
                  @bridge.value(
                    "Could not request download. Your selections and preview remain available. ",
                  ),
                  @bridge.get(x_error, "message"),
                ),
              ])
              |> ignore
            }
          }
        }
        @bridge.missing
      }),
    ],
  )
  |> ignore
  @bridge.call(@bridge.global("window"), "addEventListener", [
    @bridge.value("beforeunload"),
    @bridge.value((x_event : @bridge.V) => {
      if @bridge.truth(@bridge.alternative(x_dirty.val, () => x_editing.val)) {
        @bridge.call(x_event, "preventDefault", []) |> ignore
        @bridge.put(x_event, "returnValue", @bridge.value("")) |> ignore
      }
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_render_list.val, []) |> ignore
  @bridge.invoke(x_status.val, [
    if @bridge.truth(@bridge.get(x_choices.val, "length")) {
      @bridge.value(
        "Initial recipe loaded. Select an item to edit or preview the current selections.",
      )
    } else {
      @bridge.value(
        "Select an original comment below to author its review item.",
      )
    },
  ])
  |> ignore
}
