///|
/// Wire the controller to either the browser or a DOM test double.
pub fn mount(doc : @bridge.V, fetch : @bridge.V) -> @bridge.V {
  @bridge.invoke(
    @bridge.value((x_document : @bridge.V, x_fetcher : @bridge.V) => {
      let x_by_id : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_state : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_selections : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_revision : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_el : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_clear : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_status : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_invalidate : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_api : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_button : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_field : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_render_selections : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_add_choice : Ref[@bridge.V] = Ref(@bridge.missing)
      let x_render_catalog : Ref[@bridge.V] = Ref(@bridge.missing)
      x_el.val = @bridge.value((x_tag : @bridge.V, x_text : @bridge.V) => {
        let x_node : @bridge.V = @bridge.call(x_document, "createElement", [
          x_tag,
        ])
        if @bridge.truth(@bridge.value(!@bridge.equal(x_text, @bridge.missing))) {
          @bridge.put(x_node, "textContent", x_text) |> ignore
        }
        return x_node
      })
      x_clear.val = @bridge.value((x_node : @bridge.V) => {
        @bridge.call(x_node, "replaceChildren", []) |> ignore
        @bridge.missing
      })
      x_status.val = @bridge.value((x_text : @bridge.V) => {
        @bridge.put(
          @bridge.invoke(x_by_id.val, [@bridge.value("status")]),
          "textContent",
          x_text,
        )
        |> ignore
        @bridge.missing
      })
      x_invalidate.val = @bridge.value(() => {
        ({
          let prior = x_revision.val
          ({
            x_revision.val = @bridge.add(x_revision.val, @bridge.value(1))
            x_revision.val
          })
          |> ignore
          prior
        })
        |> ignore
        for
          item_553 in @bridge.entries(
            @bridge.list([
              @bridge.value("download"),
              @bridge.value("draft-download"),
            ]),
          ) {
          let x_id : @bridge.V = item_553
          @bridge.put(
            @bridge.invoke(x_by_id.val, [x_id]),
            "hidden",
            @bridge.value(true),
          )
          |> ignore
          @bridge.call(@bridge.invoke(x_by_id.val, [x_id]), "removeAttribute", [
            @bridge.value("href"),
          ])
          |> ignore
        }
        @bridge.put(
          @bridge.invoke(x_by_id.val, [@bridge.value("result")]),
          "textContent",
          @bridge.value(""),
        )
        |> ignore
        @bridge.invoke(x_status.val, [
          @bridge.value("Changes need a new preview."),
        ])
        |> ignore
        @bridge.missing
      })
      x_api.val = @bridge.value((x_path : @bridge.V, x_value : @bridge.V) => {
        @bridge.promise(() => {
          let x_response : @bridge.V = @bridge.wait(() => {
            @bridge.invoke(x_fetcher, [
              x_path,
              if @bridge.truth(
                  @bridge.value(@bridge.equal(x_value, @bridge.missing)),
                ) {
                @bridge.object([("cache", @bridge.value("no-store"))])
              } else {
                @bridge.object([
                  ("method", @bridge.value("POST")),
                  (
                    "headers",
                    @bridge.object([
                      ("Content-Type", @bridge.value("application/json")),
                    ]),
                  ),
                  (
                    "body",
                    @bridge.call(@bridge.global("JSON"), "stringify", [x_value]),
                  ),
                ])
              },
            ])
          })
          let x_result : @bridge.V = @bridge.wait(() => {
            @bridge.call(x_response, "json", [])
          })
          if @bridge.truth(
              @bridge.value(!@bridge.truth(@bridge.get(x_response, "ok"))),
            ) {
            return @bridge.call(@bridge.global("Promise"), "reject", [
              @bridge.construct(@bridge.global("Error"), [
                @bridge.alternative(@bridge.get(x_result, "error"), () => {
                  @bridge.value("Request failed")
                }),
              ]),
            ])
          }
          return x_result
        })
      })
      x_button.val = @bridge.value((x_text : @bridge.V, x_fn : @bridge.V) => {
        let x_node : @bridge.V = @bridge.invoke(x_el.val, [
          @bridge.value("button"),
          x_text,
        ])
        @bridge.put(x_node, "type", @bridge.value("button")) |> ignore
        @bridge.call(x_node, "addEventListener", [@bridge.value("click"), x_fn])
        |> ignore
        return x_node
      })
      x_field.val = @bridge.value((
        x_parent : @bridge.V,
        x_title : @bridge.V,
        x_value : @bridge.V,
        x_changed : @bridge.V,
        x_options : @bridge.V,
      ) => {
        let x_label : @bridge.V = @bridge.invoke(x_el.val, [
          @bridge.value("label"),
          x_title,
        ])
        let x_input : @bridge.V = @bridge.invoke(x_el.val, [
          if @bridge.truth(x_options) {
            @bridge.value("select")
          } else if @bridge.truth(
              @bridge.alternative(
                @bridge.call(x_title, "includes", [@bridge.value("note")]),
                () => {
                  @bridge.call(x_title, "includes", [@bridge.value("prompt")])
                },
              ),
            ) {
            @bridge.value("textarea")
          } else {
            @bridge.value("input")
          },
        ])
        if @bridge.truth(x_options) {
          for item_1457 in @bridge.entries(x_options) {
            let group_1468 : @bridge.V = item_1457
            let x_id : @bridge.V = @bridge.get(group_1468, "0")
            let x_name : @bridge.V = @bridge.get(group_1468, "1")
            let x_option : @bridge.V = @bridge.invoke(x_el.val, [
              @bridge.value("option"),
              x_name,
            ])
            @bridge.put(x_option, "value", x_id) |> ignore
            @bridge.call(x_input, "append", [x_option]) |> ignore
          }
        }
        @bridge.put(x_input, "value", x_value) |> ignore
        @bridge.call(x_input, "addEventListener", [
          @bridge.value("input"),
          @bridge.value(() => {
            @bridge.invoke(x_changed, [@bridge.get(x_input, "value")]) |> ignore
            @bridge.invoke(x_invalidate.val, []) |> ignore
            @bridge.missing
          }),
        ])
        |> ignore
        @bridge.call(x_label, "append", [x_input]) |> ignore
        @bridge.call(x_parent, "append", [x_label]) |> ignore
        return x_input
      })
      x_render_selections.val = @bridge.value(() => {
        @bridge.invoke(x_clear.val, [
          @bridge.invoke(x_by_id.val, [@bridge.value("selections")]),
        ])
        |> ignore
        @bridge.call(x_selections.val, "forEach", [
          @bridge.value((x_choice : @bridge.V, x_index : @bridge.V) => {
            let x_card : @bridge.V = @bridge.invoke(x_el.val, [
              @bridge.value("section"),
            ])
            let x_locator : @bridge.V = @bridge.alternative(
              @bridge.get(x_choice, "attachment"),
              () => @bridge.get(x_choice, "body"),
            )
            @bridge.call(x_card, "append", [
              @bridge.invoke(x_el.val, [
                @bridge.value("h3"),
                @bridge.add(
                  @bridge.add(
                    @bridge.add(
                      @bridge.add(
                        @bridge.add(
                          @bridge.add(
                            @bridge.add(
                              @bridge.add(x_index, @bridge.value(1)),
                              @bridge.value(". Message "),
                            ),
                            @bridge.get(x_choice, "ordinal"),
                          ),
                          @bridge.value(", MIME "),
                        ),
                        @bridge.get(x_locator, "part"),
                      ),
                      @bridge.value(" ("),
                    ),
                    @bridge.get(x_locator, "mode"),
                  ),
                  @bridge.value(")"),
                ),
              ]),
            ])
            |> ignore
            @bridge.invoke(x_field.val, [
              x_card,
              @bridge.value("Item key"),
              @bridge.get(x_choice, "key"),
              @bridge.value((x_value : @bridge.V) => {
                @bridge.put(x_choice, "key", x_value) |> ignore
                @bridge.missing
              }),
            ])
            |> ignore
            @bridge.invoke(x_field.val, [
              x_card,
              @bridge.value("Review kind"),
              @bridge.get(x_choice, "kind"),
              @bridge.value((x_value : @bridge.V) => {
                @bridge.put(x_choice, "kind", x_value) |> ignore
                @bridge.missing
              }),
              @bridge.call(
                @bridge.list([
                  @bridge.value("question"),
                  @bridge.value("objection"),
                  @bridge.value("proposal"),
                ]),
                "map",
                [@bridge.value((x_x : @bridge.V) => @bridge.list([x_x, x_x]))],
              ),
            ])
            |> ignore
            @bridge.invoke(x_field.val, [
              x_card,
              @bridge.value("Curator author"),
              @bridge.get(x_choice, "author"),
              @bridge.value((x_value : @bridge.V) => {
                @bridge.put(x_choice, "author", x_value) |> ignore
                @bridge.missing
              }),
              @bridge.list(
                @bridge.spread([
                  @bridge.list([
                    @bridge.list([
                      @bridge.value(""),
                      @bridge.value("Choose a curator"),
                    ]),
                  ]),
                  @bridge.call(@bridge.global("Array"), "from", [
                    @bridge.call(
                      @bridge.get(
                        @bridge.get(x_state.val, "agenda"),
                        "participants",
                      ),
                      "map",
                      [
                        @bridge.value((x_p : @bridge.V) => {
                          @bridge.list([
                            @bridge.get(x_p, "participant_id"),
                            @bridge.add(
                              @bridge.add(
                                @bridge.add(
                                  @bridge.add(
                                    @bridge.add(
                                      @bridge.get(x_p, "display_name"),
                                      @bridge.value(" ("),
                                    ),
                                    @bridge.get(x_p, "participant_id"),
                                  ),
                                  @bridge.value(", "),
                                ),
                                @bridge.get(x_p, "participant_kind"),
                              ),
                              @bridge.value(")"),
                            ),
                          ])
                        }),
                      ],
                    ),
                  ]),
                ]),
              ),
            ])
            |> ignore
            @bridge.invoke(x_field.val, [
              x_card,
              @bridge.value("Curator note"),
              @bridge.get(x_choice, "note"),
              @bridge.value((x_value : @bridge.V) => {
                @bridge.put(x_choice, "note", x_value) |> ignore
                @bridge.missing
              }),
            ])
            |> ignore
            let x_humans : @bridge.V = @bridge.call(
              @bridge.call(
                @bridge.get(@bridge.get(x_state.val, "agenda"), "participants"),
                "filter",
                [
                  @bridge.value((x_p : @bridge.V) => {
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(x_p, "participant_kind"),
                        @bridge.value("human"),
                      ),
                    )
                  }),
                ],
              ),
              "map",
              [
                @bridge.value((x_p : @bridge.V) => {
                  @bridge.list([
                    @bridge.get(x_p, "participant_id"),
                    @bridge.add(
                      @bridge.add(
                        @bridge.add(
                          @bridge.get(x_p, "display_name"),
                          @bridge.value(" ("),
                        ),
                        @bridge.get(x_p, "participant_id"),
                      ),
                      @bridge.value(")"),
                    ),
                  ])
                }),
              ],
            )
            @bridge.call(@bridge.get(x_choice, "decisions"), "forEach", [
              @bridge.value((x_decision : @bridge.V, x_d : @bridge.V) => {
                let x_row : @bridge.V = @bridge.invoke(x_el.val, [
                  @bridge.value("article"),
                ])
                @bridge.invoke(x_field.val, [
                  x_row,
                  @bridge.value("Named human reviewer"),
                  @bridge.get(x_decision, "reviewer"),
                  @bridge.value((x_value : @bridge.V) => {
                    @bridge.put(x_decision, "reviewer", x_value) |> ignore
                    @bridge.missing
                  }),
                  @bridge.list(
                    @bridge.spread([
                      @bridge.list([
                        @bridge.list([
                          @bridge.value(""),
                          @bridge.value("Choose a human reviewer"),
                        ]),
                      ]),
                      @bridge.call(@bridge.global("Array"), "from", [x_humans]),
                    ]),
                  ),
                ])
                |> ignore
                @bridge.invoke(x_field.val, [
                  x_row,
                  @bridge.value("Pending decision prompt"),
                  @bridge.get(x_decision, "prompt"),
                  @bridge.value((x_value : @bridge.V) => {
                    @bridge.put(x_decision, "prompt", x_value) |> ignore
                    @bridge.missing
                  }),
                ])
                |> ignore
                @bridge.call(x_row, "append", [
                  @bridge.invoke(x_button.val, [
                    @bridge.value("Remove decision request"),
                    @bridge.value(() => {
                      @bridge.call(
                        @bridge.get(x_choice, "decisions"),
                        "splice",
                        [x_d, @bridge.value(1)],
                      )
                      |> ignore
                      @bridge.invoke(x_invalidate.val, []) |> ignore
                      @bridge.invoke(x_render_selections.val, []) |> ignore
                      @bridge.missing
                    }),
                  ]),
                ])
                |> ignore
                @bridge.call(x_card, "append", [x_row]) |> ignore
                @bridge.missing
              }),
            ])
            |> ignore
            let x_add : @bridge.V = @bridge.invoke(x_button.val, [
              @bridge.value("Add pending decision request"),
              @bridge.value(() => {
                @bridge.call(@bridge.get(x_choice, "decisions"), "push", [
                  @bridge.object([
                    (
                      "reviewer",
                      @bridge.get(
                        @bridge.get(x_humans, @bridge.text(@bridge.value(0))),
                        @bridge.text(@bridge.value(0)),
                      ),
                    ),
                    ("prompt", @bridge.value("")),
                  ]),
                ])
                |> ignore
                @bridge.invoke(x_invalidate.val, []) |> ignore
                @bridge.invoke(x_render_selections.val, []) |> ignore
                @bridge.missing
              }),
            ])
            @bridge.put(
              x_add,
              "disabled",
              @bridge.value(!@bridge.truth(@bridge.get(x_humans, "length"))),
            )
            |> ignore
            @bridge.call(x_card, "append", [x_add]) |> ignore
            for
              item_3510 in @bridge.entries(
                @bridge.list([
                  @bridge.list([
                    @bridge.value("Up"),
                    @bridge.value(-@bridge.number(@bridge.value(1))),
                  ]),
                  @bridge.list([@bridge.value("Down"), @bridge.value(1)]),
                ]),
              ) {
              let group_3521 : @bridge.V = item_3510
              let x_title : @bridge.V = @bridge.get(group_3521, "0")
              let x_delta : @bridge.V = @bridge.get(group_3521, "1")
              let x_move : @bridge.V = @bridge.invoke(x_button.val, [
                x_title,
                @bridge.value(() => {
                  let x_other : @bridge.V = @bridge.add(x_index, x_delta)
                  ({
                    let targets_3632 = @bridge.list([
                      @bridge.get(x_selections.val, @bridge.text(x_other)),
                      @bridge.get(x_selections.val, @bridge.text(x_index)),
                    ])
                    @bridge.put(
                      x_selections.val,
                      @bridge.text(x_index),
                      @bridge.get(targets_3632, "0"),
                    )
                    |> ignore
                    @bridge.put(
                      x_selections.val,
                      @bridge.text(x_other),
                      @bridge.get(targets_3632, "1"),
                    )
                    |> ignore
                    targets_3632
                  })
                  |> ignore
                  @bridge.invoke(x_invalidate.val, []) |> ignore
                  @bridge.invoke(x_render_selections.val, []) |> ignore
                  @bridge.missing
                }),
              ])
              @bridge.put(
                x_move,
                "disabled",
                @bridge.alternative(
                  @bridge.value(
                    @bridge.number(@bridge.add(x_index, x_delta)) <
                    @bridge.number(@bridge.value(0)),
                  ),
                  () => {
                    @bridge.value(
                      @bridge.number(@bridge.add(x_index, x_delta)) >=
                      @bridge.number(@bridge.get(x_selections.val, "length")),
                    )
                  },
                ),
              )
              |> ignore
              @bridge.call(x_card, "append", [x_move]) |> ignore
            }
            @bridge.call(x_card, "append", [
              @bridge.invoke(x_button.val, [
                @bridge.value("Remove item"),
                @bridge.value(() => {
                  @bridge.call(x_selections.val, "splice", [
                    x_index,
                    @bridge.value(1),
                  ])
                  |> ignore
                  @bridge.invoke(x_invalidate.val, []) |> ignore
                  @bridge.invoke(x_render_selections.val, []) |> ignore
                  @bridge.missing
                }),
              ]),
            ])
            |> ignore
            @bridge.call(
              @bridge.invoke(x_by_id.val, [@bridge.value("selections")]),
              "append",
              [x_card],
            )
            |> ignore
            @bridge.missing
          }),
        ])
        |> ignore
        @bridge.missing
      })
      x_add_choice.val = @bridge.value((
        x_message : @bridge.V,
        x_part : @bridge.V,
        x_attachment : @bridge.V,
      ) => {
        let x_name : @bridge.V = if @bridge.truth(x_attachment) {
          @bridge.value("attachment")
        } else {
          @bridge.value("body")
        }
        if @bridge.truth(
            @bridge.call(x_selections.val, "some", [
              @bridge.value((x_s : @bridge.V) => {
                @bridge.and_then(
                  @bridge.and_then(
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(x_s, "ordinal"),
                        @bridge.get(x_message, "ordinal"),
                      ),
                    ),
                    () => @bridge.get(x_s, @bridge.text(x_name)),
                  ),
                  () => {
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(
                          @bridge.get(x_s, @bridge.text(x_name)),
                          "part",
                        ),
                        @bridge.get(x_part, "part"),
                      ),
                    )
                  },
                )
              }),
            ]),
          ) {
          @bridge.invoke(x_status.val, [
            @bridge.value("That exact message/part is already selected."),
          ])
          |> ignore
          return @bridge.missing
        }
        @bridge.call(x_selections.val, "push", [
          @bridge.object([
            ("ordinal", @bridge.get(x_message, "ordinal")),
            ("key", @bridge.value("")),
            ("kind", @bridge.value("question")),
            (
              "author",
              @bridge.get(
                @bridge.get(
                  @bridge.get(
                    @bridge.get(x_state.val, "agenda"),
                    "participants",
                  ),
                  @bridge.text(@bridge.value(0)),
                ),
                "participant_id",
              ),
            ),
            ("note", @bridge.value("")),
            ("decisions", @bridge.list([])),
            (
              @bridge.text(x_name),
              @bridge.object([
                ("part", @bridge.get(x_part, "part")),
                (
                  "mode",
                  if @bridge.truth(x_attachment) {
                    @bridge.value("plain-text-attachment")
                  } else {
                    @bridge.value("plain-text")
                  },
                ),
              ]),
            ),
          ]),
        ])
        |> ignore
        @bridge.invoke(x_invalidate.val, []) |> ignore
        @bridge.invoke(x_render_selections.val, []) |> ignore
        @bridge.missing
      })
      x_render_catalog.val = @bridge.value(() => {
        @bridge.invoke(x_clear.val, [
          @bridge.invoke(x_by_id.val, [@bridge.value("catalog")]),
        ])
        |> ignore
        for
          item_4624 in @bridge.entries(
            @bridge.get(@bridge.get(x_state.val, "catalog"), "messages"),
          ) {
          let x_message : @bridge.V = item_4624
          let x_card : @bridge.V = @bridge.invoke(x_el.val, [
            @bridge.value("article"),
          ])
          @bridge.call(x_card, "append", [
            @bridge.invoke(x_el.val, [
              @bridge.value("h3"),
              @bridge.add(
                @bridge.value("Message "),
                @bridge.get(x_message, "ordinal"),
              ),
            ]),
            @bridge.invoke(x_el.val, [
              @bridge.value("p"),
              @bridge.add(
                @bridge.add(
                  @bridge.add(
                    @bridge.add(
                      @bridge.get(x_message, "message_digest"),
                      @bridge.value(" • bytes "),
                    ),
                    @bridge.get(x_message, "source_start_byte"),
                  ),
                  @bridge.value("–"),
                ),
                @bridge.get(x_message, "source_end_byte"),
              ),
            ]),
          ])
          |> ignore
          @bridge.call(x_card, "append", [
            @bridge.invoke(x_el.val, [
              @bridge.value("pre"),
              @bridge.call(
                @bridge.call(@bridge.get(x_message, "headers"), "map", [
                  @bridge.value((x_h : @bridge.V) => {
                    @bridge.add(
                      @bridge.add(@bridge.get(x_h, "name"), @bridge.value(": ")),
                      @bridge.get(x_h, "decoded_value"),
                    )
                  }),
                ]),
                "join",
                [@bridge.value("\n")],
              ),
            ]),
          ])
          |> ignore
          for item_4974 in @bridge.entries(@bridge.get(x_message, "parts")) {
            let x_part : @bridge.V = item_4974
            let x_detail : @bridge.V = @bridge.invoke(x_el.val, [
              @bridge.value("details"),
            ])
            @bridge.call(x_detail, "append", [
              @bridge.invoke(x_el.val, [
                @bridge.value("summary"),
                @bridge.add(
                  @bridge.add(
                    @bridge.add(
                      @bridge.add(
                        @bridge.value("MIME "),
                        @bridge.get(x_part, "part"),
                      ),
                      @bridge.value(" • "),
                    ),
                    @bridge.get(x_part, "content_type"),
                  ),
                  if @bridge.truth(@bridge.get(x_part, "filename")) {
                    @bridge.add(
                      @bridge.value(" • "),
                      @bridge.get(x_part, "filename"),
                    )
                  } else {
                    @bridge.value("")
                  },
                ),
              ]),
            ])
            |> ignore
            @bridge.call(x_detail, "append", [
              @bridge.invoke(x_el.val, [
                @bridge.value("pre"),
                if @bridge.truth(
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(x_part, "text"),
                        @bridge.missing,
                      ),
                    ),
                  ) {
                  @bridge.alternative(@bridge.get(x_part, "omission"), () => {
                    @bridge.value("Opaque part")
                  })
                } else {
                  @bridge.get(x_part, "text")
                },
              ]),
            ])
            |> ignore
            if @bridge.truth(
                @bridge.and_then(@bridge.get(x_part, "body_available"), () => {
                  @bridge.value(
                    @bridge.equal(
                      @bridge.get(x_part, "content_type"),
                      @bridge.value("text/plain"),
                    ),
                  )
                }),
              ) {
              @bridge.call(x_detail, "append", [
                @bridge.invoke(x_button.val, [
                  @bridge.add(
                    @bridge.add(
                      @bridge.add(
                        @bridge.value("Add message body "),
                        @bridge.get(x_message, "ordinal"),
                      ),
                      @bridge.value("/"),
                    ),
                    @bridge.get(x_part, "part"),
                  ),
                  @bridge.value(() => {
                    @bridge.invoke(x_add_choice.val, [
                      x_message,
                      x_part,
                      @bridge.value(false),
                    ])
                  }),
                ]),
              ])
              |> ignore
            }
            if @bridge.truth(@bridge.get(x_part, "attachment_available")) {
              @bridge.call(x_detail, "append", [
                @bridge.invoke(x_button.val, [
                  @bridge.add(
                    @bridge.add(
                      @bridge.add(
                        @bridge.value("Add attachment "),
                        @bridge.get(x_message, "ordinal"),
                      ),
                      @bridge.value("/"),
                    ),
                    @bridge.get(x_part, "part"),
                  ),
                  @bridge.value(() => {
                    @bridge.invoke(x_add_choice.val, [
                      x_message,
                      x_part,
                      @bridge.value(true),
                    ])
                  }),
                ]),
              ])
              |> ignore
            }
            @bridge.call(x_card, "append", [x_detail]) |> ignore
          }
          @bridge.call(
            @bridge.invoke(x_by_id.val, [@bridge.value("catalog")]),
            "append",
            [x_card],
          )
          |> ignore
        }
        @bridge.missing
      })
      x_by_id.val = @bridge.value((x_id : @bridge.V) => {
        @bridge.call(x_document, "getElementById", [x_id])
      })
      x_state.val = @bridge.missing
      x_selections.val = @bridge.list([])
      x_revision.val = @bridge.value(0)
      let mut x_busy : @bridge.V = @bridge.value(false)
      @bridge.call(
        @bridge.invoke(x_by_id.val, [@bridge.value("attachments")]),
        "addEventListener",
        [
          @bridge.value("click"),
          @bridge.value(() => {
            @bridge.promise(() => {
              match
                @bridge.attempt_async(() => {
                  ({
                    x_state.val = @bridge.wait(() => {
                      @bridge.invoke(x_api.val, [
                        @bridge.value("attachments"),
                        @bridge.object([("inspect", @bridge.value(true))]),
                      ])
                    })
                    x_state.val
                  })
                  |> ignore
                  @bridge.invoke(x_render_catalog.val, []) |> ignore
                  @bridge.put(
                    @bridge.invoke(x_by_id.val, [@bridge.value("attachments")]),
                    "disabled",
                    @bridge.value(true),
                  )
                  |> ignore
                  @bridge.invoke(x_status.val, [
                    @bridge.value(
                      "Supported text attachments inspected. Nothing has been selected automatically.",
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
            })
          }),
        ],
      )
      |> ignore
      @bridge.call(
        @bridge.invoke(x_by_id.val, [@bridge.value("preview")]),
        "addEventListener",
        [
          @bridge.value("click"),
          @bridge.value(() => {
            @bridge.promise(() => {
              if @bridge.truth(
                  @bridge.alternative(x_busy, () => {
                    @bridge.value(!@bridge.truth(x_state.val))
                  }),
                ) {
                return @bridge.missing
              }
              ({
                x_busy = @bridge.value(true)
                x_busy
              })
              |> ignore
              @bridge.invoke(x_invalidate.val, []) |> ignore
              let x_requested : @bridge.V = x_revision.val
              @bridge.put(
                @bridge.invoke(x_by_id.val, [@bridge.value("preview")]),
                "disabled",
                @bridge.value(true),
              )
              |> ignore
              @bridge.invoke(x_status.val, [
                @bridge.value("Validating with the existing native composer…"),
              ])
              |> ignore
              {
                defer {
                  ({
                    x_busy = @bridge.value(false)
                    x_busy
                  })
                  |> ignore
                  @bridge.put(
                    @bridge.invoke(x_by_id.val, [@bridge.value("preview")]),
                    "disabled",
                    @bridge.value(false),
                  )
                  |> ignore
                }
                match
                  @bridge.attempt_async(() => {
                    let x_result : @bridge.V = @bridge.wait(() => {
                      @bridge.invoke(x_api.val, [
                        @bridge.value("preview"),
                        @bridge.object([
                          (
                            "mailbox_digest",
                            @bridge.get(
                              @bridge.get(x_state.val, "catalog"),
                              "mailbox_digest",
                            ),
                          ),
                          ("selections", x_selections.val),
                        ]),
                      ])
                    })
                    if @bridge.truth(
                        @bridge.value(
                          @bridge.equal(x_revision.val, x_requested),
                        ),
                      ) {
                      @bridge.put(
                        @bridge.invoke(x_by_id.val, [@bridge.value("result")]),
                        "textContent",
                        @bridge.get(x_result, "preview"),
                      )
                      |> ignore
                      @bridge.put(
                        @bridge.invoke(x_by_id.val, [@bridge.value("download")]),
                        "href",
                        @bridge.add(
                          @bridge.value("bundle/"),
                          @bridge.get(x_result, "bundle_digest"),
                        ),
                      )
                      |> ignore
                      @bridge.put(
                        @bridge.invoke(x_by_id.val, [@bridge.value("download")]),
                        "hidden",
                        @bridge.value(false),
                      )
                      |> ignore
                      @bridge.invoke(x_status.val, [
                        @bridge.get(x_result, "status"),
                      ])
                      |> ignore
                    }
                    None
                  }) {
                  Ok(Some(result)) => return result
                  Ok(None) => ()
                  Err(failure) => {
                    let x_error : @bridge.V = failure
                    if @bridge.truth(
                        @bridge.value(
                          @bridge.equal(x_revision.val, x_requested),
                        ),
                      ) {
                      @bridge.invoke(x_status.val, [
                        @bridge.get(x_error, "message"),
                      ])
                      |> ignore
                    }
                  }
                }
              }
              @bridge.missing
            })
          }),
        ],
      )
      |> ignore
      @bridge.call(
        @bridge.invoke(x_by_id.val, [@bridge.value("save-draft")]),
        "addEventListener",
        [
          @bridge.value("click"),
          @bridge.value(() => {
            @bridge.promise(() => {
              if @bridge.truth(
                  @bridge.alternative(x_busy, () => {
                    @bridge.value(!@bridge.truth(x_state.val))
                  }),
                ) {
                return @bridge.missing
              }
              ({
                x_busy = @bridge.value(true)
                x_busy
              })
              |> ignore
              @bridge.invoke(x_invalidate.val, []) |> ignore
              let x_requested : @bridge.V = x_revision.val
              {
                defer ({
                    x_busy = @bridge.value(false)
                    x_busy
                  })
                  |> ignore
                match
                  @bridge.attempt_async(() => {
                    let x_result : @bridge.V = @bridge.wait(() => {
                      @bridge.invoke(x_api.val, [
                        @bridge.value("draft/save"),
                        @bridge.object([
                          (
                            "format",
                            @bridge.value("moonchat.mailbox-review-draft.v1"),
                          ),
                          (
                            "agenda_digest",
                            @bridge.get(x_state.val, "agenda_digest"),
                          ),
                          (
                            "mailbox_digest",
                            @bridge.get(
                              @bridge.get(x_state.val, "catalog"),
                              "mailbox_digest",
                            ),
                          ),
                          ("selections", x_selections.val),
                        ]),
                      ])
                    })
                    if @bridge.truth(
                        @bridge.value(
                          @bridge.equal(x_revision.val, x_requested),
                        ),
                      ) {
                      @bridge.put(
                        @bridge.invoke(x_by_id.val, [
                          @bridge.value("draft-download"),
                        ]),
                        "href",
                        @bridge.add(
                          @bridge.value("draft/"),
                          @bridge.get(x_result, "draft_digest"),
                        ),
                      )
                      |> ignore
                      @bridge.put(
                        @bridge.invoke(x_by_id.val, [
                          @bridge.value("draft-download"),
                        ]),
                        "hidden",
                        @bridge.value(false),
                      )
                      |> ignore
                      @bridge.invoke(x_status.val, [
                        @bridge.get(x_result, "status"),
                      ])
                      |> ignore
                    }
                    None
                  }) {
                  Ok(Some(result)) => return result
                  Ok(None) => ()
                  Err(failure) => {
                    let x_error : @bridge.V = failure
                    if @bridge.truth(
                        @bridge.value(
                          @bridge.equal(x_revision.val, x_requested),
                        ),
                      ) {
                      @bridge.invoke(x_status.val, [
                        @bridge.get(x_error, "message"),
                      ])
                      |> ignore
                    }
                  }
                }
              }
              @bridge.missing
            })
          }),
        ],
      )
      |> ignore
      @bridge.call(
        @bridge.invoke(x_by_id.val, [@bridge.value("open-draft")]),
        "addEventListener",
        [
          @bridge.value("click"),
          @bridge.value(() => {
            @bridge.promise(() => {
              if @bridge.truth(
                  @bridge.alternative(x_busy, () => {
                    @bridge.value(!@bridge.truth(x_state.val))
                  }),
                ) {
                return @bridge.missing
              }
              let x_file : @bridge.V = @bridge.and_then(
                @bridge.get(
                  @bridge.invoke(x_by_id.val, [@bridge.value("draft-file")]),
                  "files",
                ),
                () => {
                  @bridge.get(
                    @bridge.get(
                      @bridge.invoke(x_by_id.val, [@bridge.value("draft-file")]),
                      "files",
                    ),
                    @bridge.text(@bridge.value(0)),
                  )
                },
              )
              if @bridge.truth(@bridge.value(!@bridge.truth(x_file))) {
                @bridge.invoke(x_status.val, [
                  @bridge.value("Choose a saved draft file first."),
                ])
                |> ignore
                return @bridge.missing
              }
              ({
                x_busy = @bridge.value(true)
                x_busy
              })
              |> ignore
              @bridge.invoke(x_invalidate.val, []) |> ignore
              let x_requested : @bridge.V = x_revision.val
              {
                defer {
                  ({
                    x_busy = @bridge.value(false)
                    x_busy
                  })
                  |> ignore
                  @bridge.put(
                    @bridge.invoke(x_by_id.val, [@bridge.value("draft-file")]),
                    "value",
                    @bridge.value(""),
                  )
                  |> ignore
                }
                match
                  @bridge.attempt_async(() => {
                    @bridge.wait(() => {
                      @bridge.invoke(x_api.val, [
                        @bridge.value("invalidate"),
                        @bridge.object([]),
                      ])
                    })
                    |> ignore
                    if @bridge.truth(
                        @bridge.value(
                          @bridge.number(@bridge.get(x_file, "size")) >
                          @bridge.number(
                            @bridge.value(
                              @bridge.number(@bridge.value(1024)) *
                              @bridge.number(@bridge.value(1024)),
                            ),
                          ),
                        ),
                      ) {
                      return Some(
                        @bridge.invalid(
                          @bridge.construct(@bridge.global("Error"), [
                            @bridge.value("Draft exceeds 1 MiB."),
                          ]),
                        ),
                      )
                    }
                    let x_text : @bridge.V = @bridge.wait(() => {
                      @bridge.call(x_file, "text", [])
                    })
                    let x_response : @bridge.V = @bridge.wait(() => {
                      @bridge.invoke(x_fetcher, [
                        @bridge.value("draft/open"),
                        @bridge.object([
                          ("method", @bridge.value("POST")),
                          (
                            "headers",
                            @bridge.object([
                              (
                                "Content-Type",
                                @bridge.value("application/json"),
                              ),
                            ]),
                          ),
                          ("body", x_text),
                        ]),
                      ])
                    })
                    let x_result : @bridge.V = @bridge.wait(() => {
                      @bridge.call(x_response, "json", [])
                    })
                    if @bridge.truth(
                        @bridge.value(
                          !@bridge.truth(@bridge.get(x_response, "ok")),
                        ),
                      ) {
                      return Some(
                        @bridge.invalid(
                          @bridge.construct(@bridge.global("Error"), [
                            @bridge.alternative(
                              @bridge.get(x_result, "error"),
                              () => {
                                @bridge.value("Draft could not be reopened.")
                              },
                            ),
                          ]),
                        ),
                      )
                    }
                    if @bridge.truth(
                        @bridge.value(
                          @bridge.equal(x_revision.val, x_requested),
                        ),
                      ) {
                      ({
                        x_selections.val = @bridge.get(x_result, "selections")
                        x_selections.val
                      })
                      |> ignore
                      @bridge.invoke(x_render_selections.val, []) |> ignore
                      @bridge.invoke(x_status.val, [
                        @bridge.get(x_result, "status"),
                      ])
                      |> ignore
                    }
                    None
                  }) {
                  Ok(Some(result)) => return result
                  Ok(None) => ()
                  Err(failure) => {
                    let x_error : @bridge.V = failure
                    if @bridge.truth(
                        @bridge.value(
                          @bridge.equal(x_revision.val, x_requested),
                        ),
                      ) {
                      @bridge.invoke(x_status.val, [
                        @bridge.add(
                          @bridge.value(
                            "Draft not opened; current edits kept. ",
                          ),
                          @bridge.get(x_error, "message"),
                        ),
                      ])
                      |> ignore
                    }
                  }
                }
              }
              @bridge.missing
            })
          }),
        ],
      )
      |> ignore
      let x_ready : @bridge.V = @bridge.call(
        @bridge.call(
          @bridge.invoke(x_api.val, [@bridge.value("catalog")]),
          "then",
          [
            @bridge.value((x_value : @bridge.V) => {
              ({
                x_state.val = x_value
                x_state.val
              })
              |> ignore
              @bridge.put(
                @bridge.invoke(x_by_id.val, [@bridge.value("snapshot")]),
                "textContent",
                @bridge.add(
                  @bridge.add(
                    @bridge.add(
                      @bridge.add(
                        @bridge.add(
                          @bridge.add(
                            @bridge.value("Mailbox "),
                            @bridge.get(
                              @bridge.get(x_state.val, "catalog"),
                              "mailbox_digest",
                            ),
                          ),
                          @bridge.value(" • Agenda "),
                        ),
                        @bridge.get(x_state.val, "agenda_digest"),
                      ),
                      @bridge.value(" • "),
                    ),
                    @bridge.get(
                      @bridge.get(x_state.val, "catalog"),
                      "message_count",
                    ),
                  ),
                  @bridge.value(" messages • frozen at launch"),
                ),
              )
              |> ignore
              for
                item_8898 in @bridge.entries(
                  @bridge.get(
                    @bridge.get(x_state.val, "agenda"),
                    "participants",
                  ),
                ) {
                let x_p : @bridge.V = item_8898
                @bridge.call(
                  @bridge.invoke(x_by_id.val, [@bridge.value("participants")]),
                  "append",
                  [
                    @bridge.invoke(x_el.val, [
                      @bridge.value("li"),
                      @bridge.add(
                        @bridge.add(
                          @bridge.add(
                            @bridge.add(
                              @bridge.add(
                                @bridge.get(x_p, "display_name"),
                                @bridge.value(" ("),
                              ),
                              @bridge.get(x_p, "participant_id"),
                            ),
                            @bridge.value(", "),
                          ),
                          @bridge.get(x_p, "participant_kind"),
                        ),
                        @bridge.value(")"),
                      ),
                    ]),
                  ],
                )
                |> ignore
              }
              @bridge.put(
                @bridge.invoke(x_by_id.val, [@bridge.value("agenda")]),
                "textContent",
                @bridge.call(@bridge.global("JSON"), "stringify", [
                  @bridge.get(@bridge.get(x_state.val, "agenda"), "items"),
                  @bridge.null_value,
                  @bridge.value(2),
                ]),
              )
              |> ignore
              @bridge.invoke(x_render_catalog.val, []) |> ignore
              @bridge.invoke(x_status.val, [
                @bridge.value("Choose exact evidence to begin."),
              ])
              |> ignore
              @bridge.missing
            }),
          ],
        ),
        "catch",
        [
          @bridge.value((x_error : @bridge.V) => {
            @bridge.invoke(x_status.val, [@bridge.get(x_error, "message")])
            |> ignore
            @bridge.missing
          }),
        ],
      )
      return @bridge.object([("ready", x_ready)])
    }),
    [doc, fetch],
  )
}
