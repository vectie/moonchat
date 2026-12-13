///|
/// Load data inserted as a JSON string by the native, hash-bound page producer.
fn main {
  let data = @bridge.call(@bridge.global("JSON"), "parse", [
    @bridge.value("__MOONCHAT_REVIEW_DATA__"),
  ])
  let x_d : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_clone : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_base : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_fields : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_current : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_previewed : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_pending : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_version : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_read_token : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_dirty : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_m_a_x : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_require : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_canonical : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_scalar : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_keys : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_strict_parse : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_check_shape : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_complete : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_status : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_cancel_pending : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_changed : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_label : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_occupied : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_stage_merge : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_unique_merge_receipts : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_render : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_attempt : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_download : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_read_draft : Ref[@bridge.V] = Ref(@bridge.missing)
  x_require.val = @bridge.value((x_value : @bridge.V, x_message : @bridge.V) => {
    if @bridge.truth(@bridge.value(!@bridge.truth(x_value))) {
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [x_message]),
      )
    }
    @bridge.missing
  })
  x_canonical.val = @bridge.value((x_value : @bridge.V) => {
    if @bridge.truth(
        @bridge.call(@bridge.global("Array"), "isArray", [x_value]),
      ) {
      return @bridge.add(
        @bridge.add(
          @bridge.value("["),
          @bridge.call(
            @bridge.call(x_value, "map", [x_canonical.val]),
            "join",
            [@bridge.value(",")],
          ),
        ),
        @bridge.value("]"),
      )
    }
    if @bridge.truth(
        @bridge.and_then(x_value, () => {
          @bridge.value(
            @bridge.equal(
              @bridge.value(@bridge.kind(x_value)),
              @bridge.value("object"),
            ),
          )
        }),
      ) {
      return @bridge.add(
        @bridge.add(
          @bridge.value("{"),
          @bridge.call(
            @bridge.call(
              @bridge.call(
                @bridge.call(@bridge.global("Object"), "keys", [x_value]),
                "sort",
                [],
              ),
              "map",
              [
                @bridge.value((x_k : @bridge.V) => {
                  @bridge.add(
                    @bridge.add(
                      @bridge.call(@bridge.global("JSON"), "stringify", [x_k]),
                      @bridge.value(":"),
                    ),
                    @bridge.invoke(x_canonical.val, [
                      @bridge.get(x_value, @bridge.text(x_k)),
                    ]),
                  )
                }),
              ],
            ),
            "join",
            [@bridge.value(",")],
          ),
        ),
        @bridge.value("}"),
      )
    }
    return @bridge.call(@bridge.global("JSON"), "stringify", [x_value])
  })
  x_scalar.val = @bridge.value((x_text : @bridge.V) => {
    return @bridge.and_then(
      @bridge.value(
        @bridge.equal(
          @bridge.value(@bridge.kind(x_text)),
          @bridge.value("string"),
        ),
      ),
      () => {
        @bridge.value(
          !@bridge.truth(
            @bridge.call(
              @bridge.construct(@bridge.global("RegExp"), [
                @bridge.value(
                  "[\\uD800-\\uDBFF](?![\\uDC00-\\uDFFF])|(?<![\\uD800-\\uDBFF])[\\uDC00-\\uDFFF]",
                ),
                @bridge.value(""),
              ]),
              "test",
              [x_text],
            ),
          ),
        )
      },
    )
  })
  x_keys.val = @bridge.value((x_value : @bridge.V, x_expected : @bridge.V) => {
    return @bridge.and_then(
      @bridge.and_then(
        @bridge.and_then(x_value, () => {
          @bridge.value(
            !@bridge.truth(
              @bridge.call(@bridge.global("Array"), "isArray", [x_value]),
            ),
          )
        }),
        () => {
          @bridge.value(
            @bridge.equal(
              @bridge.value(@bridge.kind(x_value)),
              @bridge.value("object"),
            ),
          )
        },
      ),
      () => {
        @bridge.value(
          @bridge.equal(
            @bridge.invoke(x_canonical.val, [
              @bridge.call(
                @bridge.call(@bridge.global("Object"), "keys", [x_value]),
                "sort",
                [],
              ),
            ]),
            @bridge.invoke(x_canonical.val, [
              @bridge.call(@bridge.call(x_expected, "slice", []), "sort", []),
            ]),
          ),
        )
      },
    )
  })
  x_strict_parse.val = @bridge.value((x_text : @bridge.V) => {
    let x_p : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_ws : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_string : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_value : Ref[@bridge.V] = Ref(@bridge.missing)
    x_ws.val = @bridge.value(() => {
      while @bridge.truth(
              @bridge.and_then(
                @bridge.call(
                  @bridge.construct(@bridge.global("RegExp"), [
                    @bridge.value("\\s"),
                    @bridge.value(""),
                  ]),
                  "test",
                  [
                    @bridge.alternative(
                      @bridge.get(x_text, @bridge.text(x_p.val)),
                      () => @bridge.value(""),
                    ),
                  ],
                ),
                () => {
                  @bridge.value(
                    @bridge.number(x_p.val) <
                    @bridge.number(@bridge.get(x_text, "length")),
                  )
                },
              ),
            ) {
        ({
          let prior = x_p.val
          ({
            x_p.val = @bridge.add(x_p.val, @bridge.value(1))
            x_p.val
          })
          |> ignore
          prior
        })
        |> ignore
      }
      @bridge.missing
    })
    x_string.val = @bridge.value(() => {
      let x_start : @bridge.V = {
        let prior = x_p.val
        ({
          x_p.val = @bridge.add(x_p.val, @bridge.value(1))
          x_p.val
        })
        |> ignore
        prior
      }
      let mut x_escaped : @bridge.V = @bridge.value(false)
      while @bridge.truth(
              @bridge.value(
                @bridge.number(x_p.val) <
                @bridge.number(@bridge.get(x_text, "length")),
              ),
            ) {
        let x_c : @bridge.V = @bridge.get(
          x_text,
          @bridge.text(
            {
              let prior = x_p.val
              ({
                x_p.val = @bridge.add(x_p.val, @bridge.value(1))
                x_p.val
              })
              |> ignore
              prior
            },
          ),
        )
        if @bridge.truth(
            @bridge.and_then(
              @bridge.value(@bridge.equal(x_c, @bridge.value("\""))),
              () => @bridge.value(!@bridge.truth(x_escaped)),
            ),
          ) {
          return @bridge.call(@bridge.global("JSON"), "parse", [
            @bridge.call(x_text, "slice", [x_start, x_p.val]),
          ])
        }
        if @bridge.truth(
            @bridge.and_then(
              @bridge.value(@bridge.equal(x_c, @bridge.value("\\"))),
              () => @bridge.value(!@bridge.truth(x_escaped)),
            ),
          ) {
          ({
            x_escaped = @bridge.value(true)
            x_escaped
          })
          |> ignore
        } else {
          ({
            x_escaped = @bridge.value(false)
            x_escaped
          })
          |> ignore
        }
      }
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value("Unterminated JSON string."),
        ]),
      )
    })
    x_value.val = @bridge.value((x_depth : @bridge.V) => {
      @bridge.invoke(x_require.val, [
        @bridge.value(
          @bridge.number(x_depth) <= @bridge.number(@bridge.value(40)),
        ),
        @bridge.value("Draft nesting exceeds 40 levels."),
      ])
      |> ignore
      @bridge.invoke(x_ws.val, []) |> ignore
      if @bridge.truth(
          @bridge.value(
            @bridge.equal(
              @bridge.get(x_text, @bridge.text(x_p.val)),
              @bridge.value("\""),
            ),
          ),
        ) {
        @bridge.invoke(x_string.val, []) |> ignore
        return @bridge.missing
      }
      if @bridge.truth(
          @bridge.value(
            @bridge.equal(
              @bridge.get(x_text, @bridge.text(x_p.val)),
              @bridge.value("{"),
            ),
          ),
        ) {
        ({
          let prior = x_p.val
          ({
            x_p.val = @bridge.add(x_p.val, @bridge.value(1))
            x_p.val
          })
          |> ignore
          prior
        })
        |> ignore
        @bridge.invoke(x_ws.val, []) |> ignore
        let x_seen : @bridge.V = @bridge.construct(@bridge.global("Set"), [])
        if @bridge.truth(
            @bridge.value(
              @bridge.equal(
                @bridge.get(x_text, @bridge.text(x_p.val)),
                @bridge.value("}"),
              ),
            ),
          ) {
          ({
            let prior = x_p.val
            ({
              x_p.val = @bridge.add(x_p.val, @bridge.value(1))
              x_p.val
            })
            |> ignore
            prior
          })
          |> ignore
          return @bridge.missing
        }
        while @bridge.truth(
                @bridge.value(
                  @bridge.number(x_p.val) <
                  @bridge.number(@bridge.get(x_text, "length")),
                ),
              ) {
          @bridge.invoke(x_ws.val, []) |> ignore
          @bridge.invoke(x_require.val, [
            @bridge.value(
              @bridge.equal(
                @bridge.get(x_text, @bridge.text(x_p.val)),
                @bridge.value("\""),
              ),
            ),
            @bridge.value("Invalid JSON object."),
          ])
          |> ignore
          let x_key : @bridge.V = @bridge.invoke(x_string.val, [])
          @bridge.invoke(x_require.val, [
            @bridge.value(!@bridge.truth(@bridge.call(x_seen, "has", [x_key]))),
            @bridge.add(@bridge.value("Duplicate JSON key: "), x_key),
          ])
          |> ignore
          @bridge.call(x_seen, "add", [x_key]) |> ignore
          @bridge.invoke(x_ws.val, []) |> ignore
          @bridge.invoke(x_require.val, [
            @bridge.value(
              @bridge.equal(
                @bridge.get(
                  x_text,
                  @bridge.text(
                    {
                      let prior = x_p.val
                      ({
                        x_p.val = @bridge.add(x_p.val, @bridge.value(1))
                        x_p.val
                      })
                      |> ignore
                      prior
                    },
                  ),
                ),
                @bridge.value(":"),
              ),
            ),
            @bridge.value("Invalid JSON object separator."),
          ])
          |> ignore
          @bridge.invoke(x_value.val, [@bridge.add(x_depth, @bridge.value(1))])
          |> ignore
          @bridge.invoke(x_ws.val, []) |> ignore
          if @bridge.truth(
              @bridge.value(
                @bridge.equal(
                  @bridge.get(x_text, @bridge.text(x_p.val)),
                  @bridge.value("}"),
                ),
              ),
            ) {
            ({
              let prior = x_p.val
              ({
                x_p.val = @bridge.add(x_p.val, @bridge.value(1))
                x_p.val
              })
              |> ignore
              prior
            })
            |> ignore
            return @bridge.missing
          }
          @bridge.invoke(x_require.val, [
            @bridge.value(
              @bridge.equal(
                @bridge.get(
                  x_text,
                  @bridge.text(
                    {
                      let prior = x_p.val
                      ({
                        x_p.val = @bridge.add(x_p.val, @bridge.value(1))
                        x_p.val
                      })
                      |> ignore
                      prior
                    },
                  ),
                ),
                @bridge.value(","),
              ),
            ),
            @bridge.value("Invalid JSON object separator."),
          ])
          |> ignore
        }
      } else if @bridge.truth(
          @bridge.value(
            @bridge.equal(
              @bridge.get(x_text, @bridge.text(x_p.val)),
              @bridge.value("["),
            ),
          ),
        ) {
        ({
          let prior = x_p.val
          ({
            x_p.val = @bridge.add(x_p.val, @bridge.value(1))
            x_p.val
          })
          |> ignore
          prior
        })
        |> ignore
        @bridge.invoke(x_ws.val, []) |> ignore
        if @bridge.truth(
            @bridge.value(
              @bridge.equal(
                @bridge.get(x_text, @bridge.text(x_p.val)),
                @bridge.value("]"),
              ),
            ),
          ) {
          ({
            let prior = x_p.val
            ({
              x_p.val = @bridge.add(x_p.val, @bridge.value(1))
              x_p.val
            })
            |> ignore
            prior
          })
          |> ignore
          return @bridge.missing
        }
        while @bridge.truth(
                @bridge.value(
                  @bridge.number(x_p.val) <
                  @bridge.number(@bridge.get(x_text, "length")),
                ),
              ) {
          @bridge.invoke(x_value.val, [@bridge.add(x_depth, @bridge.value(1))])
          |> ignore
          @bridge.invoke(x_ws.val, []) |> ignore
          if @bridge.truth(
              @bridge.value(
                @bridge.equal(
                  @bridge.get(x_text, @bridge.text(x_p.val)),
                  @bridge.value("]"),
                ),
              ),
            ) {
            ({
              let prior = x_p.val
              ({
                x_p.val = @bridge.add(x_p.val, @bridge.value(1))
                x_p.val
              })
              |> ignore
              prior
            })
            |> ignore
            return @bridge.missing
          }
          @bridge.invoke(x_require.val, [
            @bridge.value(
              @bridge.equal(
                @bridge.get(
                  x_text,
                  @bridge.text(
                    {
                      let prior = x_p.val
                      ({
                        x_p.val = @bridge.add(x_p.val, @bridge.value(1))
                        x_p.val
                      })
                      |> ignore
                      prior
                    },
                  ),
                ),
                @bridge.value(","),
              ),
            ),
            @bridge.value("Invalid JSON array separator."),
          ])
          |> ignore
        }
      } else {
        let x_match : @bridge.V = @bridge.call(
          @bridge.call(x_text, "slice", [x_p.val]),
          "match",
          [
            @bridge.construct(@bridge.global("RegExp"), [
              @bridge.value(
                "^(?:true|false|null|-?(?:0|[1-9]\\d*)(?:\\.\\d+)?(?:[eE][+-]?\\d+)?)",
              ),
              @bridge.value(""),
            ]),
          ],
        )
        @bridge.invoke(x_require.val, [
          x_match,
          @bridge.value("Invalid JSON value."),
        ])
        |> ignore
        ({
          x_p.val = @bridge.add(
            x_p.val,
            @bridge.get(
              @bridge.get(x_match, @bridge.text(@bridge.value(0))),
              "length",
            ),
          )
          x_p.val
        })
        |> ignore
        return @bridge.missing
      }
      return @bridge.throw_error(
        @bridge.invoke(@bridge.global("Error"), [
          @bridge.value("Incomplete JSON."),
        ]),
      )
    })
    @bridge.invoke(x_require.val, [
      @bridge.value(
        @bridge.number(
          @bridge.get(
            @bridge.call(
              @bridge.construct(@bridge.global("TextEncoder"), []),
              "encode",
              [x_text],
            ),
            "length",
          ),
        ) <=
        @bridge.number(x_m_a_x.val),
      ),
      @bridge.value("Draft exceeds 2 MiB."),
    ])
    |> ignore
    x_p.val = @bridge.value(0)
    @bridge.invoke(x_value.val, [@bridge.value(0)]) |> ignore
    @bridge.invoke(x_ws.val, []) |> ignore
    @bridge.invoke(x_require.val, [
      @bridge.value(@bridge.equal(x_p.val, @bridge.get(x_text, "length"))),
      @bridge.value("Trailing JSON content."),
    ])
    |> ignore
    return @bridge.call(@bridge.global("JSON"), "parse", [x_text])
  })
  x_check_shape.val = @bridge.value((x_form : @bridge.V) => {
    @bridge.invoke(x_require.val, [
      @bridge.invoke(x_keys.val, [
        x_form,
        @bridge.call(@bridge.global("Object"), "keys", [x_base.val]),
      ]),
      @bridge.value("Draft form fields changed."),
    ])
    |> ignore
    for
      item_3143 in @bridge.entries(
        @bridge.call(
          @bridge.call(@bridge.global("Object"), "keys", [x_base.val]),
          "filter",
          [
            @bridge.value((x_k : @bridge.V) => {
              @bridge.value(!@bridge.equal(x_k, @bridge.value("choices")))
            }),
          ],
        ),
      ) {
      let x_key : @bridge.V = item_3143
      @bridge.invoke(x_require.val, [
        @bridge.value(
          @bridge.equal(
            @bridge.invoke(x_canonical.val, [
              @bridge.get(x_form, @bridge.text(x_key)),
            ]),
            @bridge.invoke(x_canonical.val, [
              @bridge.get(x_base.val, @bridge.text(x_key)),
            ]),
          ),
        ),
        @bridge.value(
          "Protected scope or discussion changed; reopen the exact current review.",
        ),
      ])
      |> ignore
    }
    @bridge.invoke(x_require.val, [
      @bridge.and_then(
        @bridge.call(@bridge.global("Array"), "isArray", [
          @bridge.get(x_form, "choices"),
        ]),
        () => {
          @bridge.value(
            @bridge.equal(
              @bridge.get(@bridge.get(x_form, "choices"), "length"),
              @bridge.get(@bridge.get(x_base.val, "choices"), "length"),
            ),
          )
        },
      ),
      @bridge.value("Outstanding decision list changed."),
    ])
    |> ignore
    @bridge.call(@bridge.get(x_form, "choices"), "forEach", [
      @bridge.value((x_choice : @bridge.V, x_i : @bridge.V) => {
        @bridge.invoke(x_require.val, [
          @bridge.invoke(x_keys.val, [
            x_choice,
            @bridge.call(@bridge.global("Object"), "keys", [
              @bridge.get(@bridge.get(x_base.val, "choices"), @bridge.text(x_i)),
            ]),
          ]),
          @bridge.value("Decision choice fields changed."),
        ])
        |> ignore
        for
          item_3605 in @bridge.entries(
            @bridge.call(
              @bridge.call(@bridge.global("Object"), "keys", [x_choice]),
              "filter",
              [
                @bridge.value((x_k : @bridge.V) => {
                  @bridge.value(
                    !@bridge.truth(
                      @bridge.call(x_fields.val, "includes", [x_k]),
                    ),
                  )
                }),
              ],
            ),
          ) {
          let x_key : @bridge.V = item_3605
          @bridge.invoke(x_require.val, [
            @bridge.value(
              @bridge.equal(
                @bridge.get(x_choice, @bridge.text(x_key)),
                @bridge.get(
                  @bridge.get(
                    @bridge.get(x_base.val, "choices"),
                    @bridge.text(x_i),
                  ),
                  @bridge.text(x_key),
                ),
              ),
            ),
            @bridge.value(
              "Decision ownership, order, subject or prompt changed.",
            ),
          ])
          |> ignore
        }
        for
          item_3791 in @bridge.entries(
            @bridge.call(x_fields.val, "filter", [
              @bridge.value((x_k : @bridge.V) => {
                @bridge.value(
                  !@bridge.equal(x_k, @bridge.value("evidence_refs")),
                )
              }),
            ]),
          ) {
          let x_key : @bridge.V = item_3791
          @bridge.invoke(x_require.val, [
            @bridge.invoke(x_scalar.val, [
              @bridge.get(x_choice, @bridge.text(x_key)),
            ]),
            @bridge.value("Choice text must contain valid Unicode."),
          ])
          |> ignore
        }
        @bridge.invoke(x_require.val, [
          @bridge.call(
            @bridge.list([
              @bridge.value(""),
              @bridge.value("approve"),
              @bridge.value("reject"),
              @bridge.value("defer"),
            ]),
            "includes",
            [@bridge.get(x_choice, "outcome")],
          ),
          @bridge.value("Select approve, reject or defer explicitly."),
        ])
        |> ignore
        @bridge.invoke(x_require.val, [
          @bridge.and_then(
            @bridge.call(@bridge.global("Array"), "isArray", [
              @bridge.get(x_choice, "evidence_refs"),
            ]),
            () => {
              @bridge.call(@bridge.get(x_choice, "evidence_refs"), "every", [
                x_scalar.val,
              ])
            },
          ),
          @bridge.value("Evidence references must be text."),
        ])
        |> ignore
        @bridge.missing
      }),
    ])
    |> ignore
    @bridge.invoke(x_require.val, [
      @bridge.value(
        @bridge.number(
          @bridge.get(
            @bridge.call(
              @bridge.construct(@bridge.global("TextEncoder"), []),
              "encode",
              [
                @bridge.add(
                  @bridge.call(@bridge.global("JSON"), "stringify", [
                    @bridge.object([
                      (
                        "format",
                        @bridge.value("moonchat.unverified-decision-draft.v1"),
                      ),
                      ("form", x_form),
                    ]),
                    @bridge.null_value,
                    @bridge.value(2),
                  ]),
                  @bridge.value("\n"),
                ),
              ],
            ),
            "length",
          ),
        ) <=
        @bridge.number(x_m_a_x.val),
      ),
      @bridge.value("Draft exceeds 2 MiB."),
    ])
    |> ignore
    return x_form
  })
  x_complete.val = @bridge.value((x_form : @bridge.V) => {
    @bridge.invoke(x_check_shape.val, [x_form]) |> ignore
    let mut x_selected : @bridge.V = @bridge.value(0)
    let x_receipts : @bridge.V = @bridge.construct(@bridge.global("Set"), [
      @bridge.get(data, "prior_receipt_ids"),
    ])
    for item_4475 in @bridge.entries(@bridge.get(x_form, "choices")) {
      let x_choice : @bridge.V = item_4475
      let x_name : @bridge.V = @bridge.add(
        @bridge.get(x_choice, "decision_id"),
        @bridge.value(": "),
      )
      if @bridge.truth(
          @bridge.value(!@bridge.truth(@bridge.get(x_choice, "outcome"))),
        ) {
        @bridge.invoke(x_require.val, [
          @bridge.and_then(
            @bridge.and_then(
              @bridge.and_then(
                @bridge.value(
                  !@bridge.truth(@bridge.get(x_choice, "rationale")),
                ),
                () => {
                  @bridge.value(
                    !@bridge.truth(@bridge.get(x_choice, "receipt_id")),
                  )
                },
              ),
              () => {
                @bridge.value(
                  !@bridge.truth(@bridge.get(x_choice, "decided_at")),
                )
              },
            ),
            () => {
              @bridge.value(
                !@bridge.truth(
                  @bridge.get(@bridge.get(x_choice, "evidence_refs"), "length"),
                ),
              )
            },
          ),
          @bridge.add(
            x_name,
            @bridge.value(
              "Incomplete choice. Select an outcome or clear all fields to leave it undecided.",
            ),
          ),
        ])
        |> ignore
        continue
      }
      ({
        let prior = x_selected
        ({
          x_selected = @bridge.add(x_selected, @bridge.value(1))
          x_selected
        })
        |> ignore
        prior
      })
      |> ignore
      @bridge.invoke(x_require.val, [
        @bridge.call(@bridge.get(x_choice, "rationale"), "trim", []),
        @bridge.add(x_name, @bridge.value("Rationale is required.")),
      ])
      |> ignore
      @bridge.invoke(x_require.val, [
        @bridge.and_then(
          @bridge.call(
            @bridge.construct(@bridge.global("RegExp"), [
              @bridge.value("^[A-Za-z0-9_.-]+$"),
              @bridge.value(""),
            ]),
            "test",
            [@bridge.get(x_choice, "receipt_id")],
          ),
          () => {
            @bridge.value(
              !@bridge.truth(
                @bridge.call(
                  @bridge.list([@bridge.value("."), @bridge.value("..")]),
                  "includes",
                  [@bridge.get(x_choice, "receipt_id")],
                ),
              ),
            )
          },
        ),
        @bridge.add(
          x_name,
          @bridge.value("Use a safe unique proposed receipt ID."),
        ),
      ])
      |> ignore
      @bridge.invoke(x_require.val, [
        @bridge.value(
          !@bridge.truth(
            @bridge.call(x_receipts, "has", [
              @bridge.get(x_choice, "receipt_id"),
            ]),
          ),
        ),
        @bridge.add(
          x_name,
          @bridge.value(
            "Receipt ID already exists or is repeated. Never copy a prior receipt as a new one.",
          ),
        ),
      ])
      |> ignore
      @bridge.call(x_receipts, "add", [@bridge.get(x_choice, "receipt_id")])
      |> ignore
      @bridge.invoke(x_require.val, [
        @bridge.and_then(
          @bridge.and_then(
            @bridge.call(
              @bridge.construct(@bridge.global("RegExp"), [
                @bridge.value("^\\d{4}-\\d\\d-\\d\\dT\\d\\d:\\d\\d:\\d\\dZ$"),
                @bridge.value(""),
              ]),
              "test",
              [@bridge.get(x_choice, "decided_at")],
            ),
            () => {
              @bridge.call(@bridge.global("Number"), "isFinite", [
                @bridge.call(@bridge.global("Date"), "parse", [
                  @bridge.get(x_choice, "decided_at"),
                ]),
              ])
            },
          ),
          () => {
            @bridge.value(
              @bridge.equal(
                @bridge.call(
                  @bridge.construct(@bridge.global("Date"), [
                    @bridge.get(x_choice, "decided_at"),
                  ]),
                  "toISOString",
                  [],
                ),
                @bridge.call(@bridge.get(x_choice, "decided_at"), "replace", [
                  @bridge.value("Z"),
                  @bridge.value(".000Z"),
                ]),
              ),
            )
          },
        ),
        @bridge.add(
          x_name,
          @bridge.value("Enter a real UTC timestamp: YYYY-MM-DDTHH:mm:ssZ."),
        ),
      ])
      |> ignore
      for item_5501 in @bridge.entries(@bridge.get(x_choice, "evidence_refs")) {
        let x_ref : @bridge.V = item_5501
        @bridge.invoke(x_require.val, [
          @bridge.and_then(
            @bridge.and_then(
              @bridge.and_then(
                @bridge.and_then(x_ref, () => {
                  @bridge.value(
                    @bridge.equal(x_ref, @bridge.call(x_ref, "trim", [])),
                  )
                }),
                () => {
                  @bridge.value(
                    !@bridge.truth(
                      @bridge.call(
                        @bridge.construct(@bridge.global("RegExp"), [
                          @bridge.value("[\\\\:\\x00-\\x1f\\x7f]"),
                          @bridge.value(""),
                        ]),
                        "test",
                        [x_ref],
                      ),
                    ),
                  )
                },
              ),
              () => {
                @bridge.value(
                  !@bridge.truth(
                    @bridge.call(x_ref, "startsWith", [@bridge.value("/")]),
                  ),
                )
              },
            ),
            () => {
              @bridge.call(
                @bridge.call(x_ref, "split", [@bridge.value("/")]),
                "every",
                [
                  @bridge.value((x_part : @bridge.V) => {
                    @bridge.and_then(
                      @bridge.and_then(x_part, () => {
                        @bridge.value(
                          !@bridge.equal(x_part, @bridge.value(".")),
                        )
                      }),
                      () => {
                        @bridge.value(
                          !@bridge.equal(x_part, @bridge.value("..")),
                        )
                      },
                    )
                  }),
                ],
              )
            },
          ),
          @bridge.add(
            x_name,
            @bridge.value(
              "Evidence must be a workspace-relative slash path, one nonblank path per line.",
            ),
          ),
        ])
        |> ignore
      }
    }
    @bridge.invoke(x_require.val, [
      x_selected,
      @bridge.value(
        "No explicit choices. Select approve, reject or defer before preview/export.",
      ),
    ])
    |> ignore
    @bridge.missing
  })
  x_status.val = @bridge.value((x_message : @bridge.V) => {
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("status")]),
      "textContent",
      x_message,
    )
    |> ignore
    @bridge.missing
  })
  x_cancel_pending.val = @bridge.value(() => {
    ({
      let prior = x_read_token.val
      ({
        x_read_token.val = @bridge.add(x_read_token.val, @bridge.value(1))
        x_read_token.val
      })
      |> ignore
      prior
    })
    |> ignore
    ({
      x_pending.val = @bridge.null_value
      x_pending.val
    })
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("pending")]),
      "hidden",
      @bridge.value(true),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("replace")]),
      "disabled",
      @bridge.value(true),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("merge")]),
      "disabled",
      @bridge.value(true),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("reopen")]),
      "value",
      @bridge.value(""),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("merge-file")]),
      "value",
      @bridge.value(""),
    )
    |> ignore
    @bridge.call(
      @bridge.invoke(x_d.val, [@bridge.value("conflicts")]),
      "replaceChildren",
      [],
    )
    |> ignore
    @bridge.missing
  })
  x_changed.val = @bridge.value(() => {
    ({
      let prior = x_version.val
      ({
        x_version.val = @bridge.add(x_version.val, @bridge.value(1))
        x_version.val
      })
      |> ignore
      prior
    })
    |> ignore
    ({
      x_dirty.val = @bridge.value(true)
      x_dirty.val
    })
    |> ignore
    ({
      x_previewed.val = @bridge.null_value
      x_previewed.val
    })
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("export")]),
      "disabled",
      @bridge.value(true),
    )
    |> ignore
    @bridge.put(
      @bridge.invoke(x_d.val, [@bridge.value("preview-text")]),
      "textContent",
      @bridge.value(""),
    )
    |> ignore
    @bridge.invoke(x_cancel_pending.val, []) |> ignore
    @bridge.invoke(x_status.val, [
      @bridge.value(
        "Unverified edits are unsaved. Preview again before exporting.",
      ),
    ])
    |> ignore
    @bridge.missing
  })
  x_label.val = @bridge.value((
    x_parent : @bridge.V,
    x_title : @bridge.V,
    x_control : @bridge.V,
  ) => {
    let x_node : @bridge.V = @bridge.call(
      @bridge.global("document"),
      "createElement",
      [@bridge.value("label")],
    )
    @bridge.put(x_node, "textContent", x_title) |> ignore
    @bridge.call(x_node, "append", [x_control]) |> ignore
    @bridge.call(x_parent, "append", [x_node]) |> ignore
    @bridge.missing
  })
  x_occupied.val = @bridge.value((x_choice : @bridge.V) => {
    return @bridge.call(x_fields.val, "some", [
      @bridge.value((x_key : @bridge.V) => {
        if @bridge.truth(
            @bridge.value(@bridge.equal(x_key, @bridge.value("evidence_refs"))),
          ) {
          @bridge.get(@bridge.get(x_choice, @bridge.text(x_key)), "length")
        } else {
          @bridge.value(
            !@bridge.equal(
              @bridge.get(x_choice, @bridge.text(x_key)),
              @bridge.value(""),
            ),
          )
        }
      }),
    ])
  })
  x_stage_merge.val = @bridge.value((
    x_form : @bridge.V,
    x_token : @bridge.V,
    x_at_version : @bridge.V,
  ) => {
    let x_staged : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_refresh : Ref[@bridge.V] = Ref(@bridge.missing)
    x_refresh.val = @bridge.value(() => {
      let x_display : @bridge.V = @bridge.invoke(x_clone.val, [
        @bridge.get(@bridge.get(x_staged.val, "form"), "choices"),
      ])
      for item_7274 in @bridge.entries(@bridge.get(x_staged.val, "conflicts")) {
        let x_conflict : @bridge.V = item_7274
        if @bridge.truth(
            @bridge.value(!@bridge.truth(@bridge.get(x_conflict, "selected"))),
          ) {
          @bridge.put(
            x_display,
            @bridge.text(@bridge.get(x_conflict, "index")),
            @bridge.object([
              (
                "decision_id",
                @bridge.get(@bridge.get(x_conflict, "local"), "decision_id"),
              ),
              ("unresolved_conflict", @bridge.value(true)),
            ]),
          )
          |> ignore
        }
      }
      @bridge.put(
        @bridge.invoke(x_d.val, [@bridge.value("pending-text")]),
        "textContent",
        @bridge.call(@bridge.global("JSON"), "stringify", [
          x_display,
          @bridge.null_value,
          @bridge.value(2),
        ]),
      )
      |> ignore
      @bridge.put(
        @bridge.invoke(x_d.val, [@bridge.value("merge")]),
        "disabled",
        @bridge.call(@bridge.get(x_staged.val, "conflicts"), "some", [
          @bridge.value((x_conflict : @bridge.V) => {
            @bridge.value(!@bridge.truth(@bridge.get(x_conflict, "selected")))
          }),
        ]),
      )
      |> ignore
      @bridge.missing
    })
    x_staged.val = @bridge.object([
      ("mode", @bridge.value("merge")),
      ("form", @bridge.invoke(x_clone.val, [x_current.val])),
      ("conflicts", @bridge.list([])),
      ("token", x_token),
      ("atVersion", x_at_version),
    ])
    @bridge.call(@bridge.get(x_form, "choices"), "forEach", [
      @bridge.value((x_incoming : @bridge.V, x_i : @bridge.V) => {
        let x_local : @bridge.V = @bridge.get(
          @bridge.get(x_current.val, "choices"),
          @bridge.text(x_i),
        )
        if @bridge.truth(
            @bridge.value(
              !@bridge.truth(@bridge.invoke(x_occupied.val, [x_local])),
            ),
          ) {
          @bridge.put(
            @bridge.get(@bridge.get(x_staged.val, "form"), "choices"),
            @bridge.text(x_i),
            @bridge.invoke(x_clone.val, [x_incoming]),
          )
          |> ignore
        } else if @bridge.truth(
            @bridge.and_then(@bridge.invoke(x_occupied.val, [x_incoming]), () => {
              @bridge.value(
                !@bridge.equal(
                  @bridge.invoke(x_canonical.val, [x_local]),
                  @bridge.invoke(x_canonical.val, [x_incoming]),
                ),
              )
            }),
          ) {
          @bridge.call(@bridge.get(x_staged.val, "conflicts"), "push", [
            @bridge.object([
              ("index", x_i),
              ("local", @bridge.invoke(x_clone.val, [x_local])),
              ("incoming", @bridge.invoke(x_clone.val, [x_incoming])),
              ("selected", @bridge.value("")),
            ]),
          ])
          |> ignore
        }
        @bridge.missing
      }),
    ])
    |> ignore
    ({
      x_pending.val = x_staged.val
      x_pending.val
    })
    |> ignore
    for item_7598 in @bridge.entries(@bridge.get(x_staged.val, "conflicts")) {
      let x_conflict : @bridge.V = item_7598
      let x_box : @bridge.V = @bridge.call(
        @bridge.global("document"),
        "createElement",
        [@bridge.value("fieldset")],
      )
      let x_legend : @bridge.V = @bridge.call(
        @bridge.global("document"),
        "createElement",
        [@bridge.value("legend")],
      )
      @bridge.put(
        x_legend,
        "textContent",
        @bridge.add(
          @bridge.value("Resolve whole choice: "),
          @bridge.get(@bridge.get(x_conflict, "local"), "decision_id"),
        ),
      )
      |> ignore
      @bridge.call(x_box, "append", [x_legend]) |> ignore
      for
        item_7840 in @bridge.entries(
          @bridge.list([
            @bridge.list([
              @bridge.value("Current choice"),
              @bridge.get(x_conflict, "local"),
            ]),
            @bridge.list([
              @bridge.value("Imported choice"),
              @bridge.get(x_conflict, "incoming"),
            ]),
          ]),
        ) {
        let group_7851 : @bridge.V = item_7840
        let x_title : @bridge.V = @bridge.get(group_7851, "0")
        let x_choice : @bridge.V = @bridge.get(group_7851, "1")
        let x_heading : @bridge.V = @bridge.call(
          @bridge.global("document"),
          "createElement",
          [@bridge.value("h4")],
        )
        let x_text : @bridge.V = @bridge.call(
          @bridge.global("document"),
          "createElement",
          [@bridge.value("pre")],
        )
        @bridge.put(x_heading, "textContent", x_title) |> ignore
        @bridge.put(
          x_text,
          "textContent",
          @bridge.call(@bridge.global("JSON"), "stringify", [
            x_choice,
            @bridge.null_value,
            @bridge.value(2),
          ]),
        )
        |> ignore
        @bridge.call(x_box, "append", [x_heading, x_text]) |> ignore
      }
      let x_control : @bridge.V = @bridge.call(
        @bridge.global("document"),
        "createElement",
        [@bridge.value("select")],
      )
      @bridge.put(
        x_control,
        "id",
        @bridge.add(@bridge.value("resolve-"), @bridge.get(x_conflict, "index")),
      )
      |> ignore
      for
        item_8260 in @bridge.entries(
          @bridge.list([
            @bridge.list([
              @bridge.value(""),
              @bridge.value("Choose explicitly; no default"),
            ]),
            @bridge.list([
              @bridge.value("local"),
              @bridge.value("Keep the whole current choice"),
            ]),
            @bridge.list([
              @bridge.value("incoming"),
              @bridge.value("Use the whole imported choice"),
            ]),
          ]),
        ) {
        let group_8271 : @bridge.V = item_8260
        let x_value : @bridge.V = @bridge.get(group_8271, "0")
        let x_title : @bridge.V = @bridge.get(group_8271, "1")
        let x_option : @bridge.V = @bridge.call(
          @bridge.global("document"),
          "createElement",
          [@bridge.value("option")],
        )
        @bridge.put(x_option, "value", x_value) |> ignore
        @bridge.put(x_option, "textContent", x_title) |> ignore
        @bridge.call(x_control, "append", [x_option]) |> ignore
      }
      @bridge.put(x_control, "value", @bridge.value("")) |> ignore
      @bridge.call(x_control, "addEventListener", [
        @bridge.value("change"),
        @bridge.value(() => {
          if @bridge.truth(
              @bridge.alternative(
                @bridge.alternative(
                  @bridge.value(!@bridge.equal(x_pending.val, x_staged.val)),
                  () => @bridge.value(!@bridge.equal(x_token, x_read_token.val)),
                ),
                () => @bridge.value(!@bridge.equal(x_at_version, x_version.val)),
              ),
            ) {
            return @bridge.missing
          }
          @bridge.put(
            x_conflict,
            "selected",
            if @bridge.truth(
                @bridge.call(
                  @bridge.list([
                    @bridge.value("local"),
                    @bridge.value("incoming"),
                  ]),
                  "includes",
                  [@bridge.get(x_control, "value")],
                ),
              ) {
              @bridge.get(x_control, "value")
            } else {
              @bridge.value("")
            },
          )
          |> ignore
          if @bridge.truth(@bridge.get(x_conflict, "selected")) {
            @bridge.put(
              @bridge.get(@bridge.get(x_staged.val, "form"), "choices"),
              @bridge.text(@bridge.get(x_conflict, "index")),
              @bridge.invoke(x_clone.val, [
                @bridge.get(
                  x_conflict,
                  @bridge.text(@bridge.get(x_conflict, "selected")),
                ),
              ]),
            )
            |> ignore
          }
          @bridge.invoke(x_refresh.val, []) |> ignore
          @bridge.missing
        }),
      ])
      |> ignore
      @bridge.invoke(x_label.val, [
        x_box,
        @bridge.value(
          "Resolve outcome, rationale, proposed receipt ID, timestamp and evidence together",
        ),
        x_control,
      ])
      |> ignore
      @bridge.call(
        @bridge.invoke(x_d.val, [@bridge.value("conflicts")]),
        "append",
        [x_box],
      )
      |> ignore
    }
    @bridge.invoke(x_refresh.val, []) |> ignore
    @bridge.invoke(x_status.val, [
      @bridge.add(
        @bridge.add(
          @bridge.value("Staged exact-scope merge with "),
          @bridge.get(@bridge.get(x_staged.val, "conflicts"), "length"),
        ),
        @bridge.value(
          " conflicting choice(s). Current choices are unchanged. Resolve every conflict, then merge or cancel.",
        ),
      ),
    ])
    |> ignore
    @bridge.missing
  })
  x_unique_merge_receipts.val = @bridge.value((x_form : @bridge.V) => {
    let x_receipts : @bridge.V = @bridge.construct(@bridge.global("Set"), [
      @bridge.get(data, "prior_receipt_ids"),
    ])
    for item_9364 in @bridge.entries(@bridge.get(x_form, "choices")) {
      let x_choice : @bridge.V = item_9364
      if @bridge.truth(@bridge.get(x_choice, "receipt_id")) {
        @bridge.invoke(x_require.val, [
          @bridge.value(
            !@bridge.truth(
              @bridge.call(x_receipts, "has", [
                @bridge.get(x_choice, "receipt_id"),
              ]),
            ),
          ),
          @bridge.add(
            @bridge.add(
              @bridge.value("Merge blocked: proposed receipt ID "),
              @bridge.get(x_choice, "receipt_id"),
            ),
            @bridge.value(
              " already exists or is repeated. Resolve differently or cancel and edit the draft. Current choices are unchanged.",
            ),
          ),
        ])
        |> ignore
        @bridge.call(x_receipts, "add", [@bridge.get(x_choice, "receipt_id")])
        |> ignore
      }
    }
    @bridge.missing
  })
  x_render.val = @bridge.value(() => {
    @bridge.call(
      @bridge.invoke(x_d.val, [@bridge.value("choice-list")]),
      "replaceChildren",
      [],
    )
    |> ignore
    @bridge.call(@bridge.get(x_current.val, "choices"), "forEach", [
      @bridge.value((x_choice : @bridge.V, x_i : @bridge.V) => {
        let x_box : @bridge.V = @bridge.call(
          @bridge.global("document"),
          "createElement",
          [@bridge.value("fieldset")],
        )
        let x_legend : @bridge.V = @bridge.call(
          @bridge.global("document"),
          "createElement",
          [@bridge.value("legend")],
        )
        @bridge.put(
          x_legend,
          "textContent",
          @bridge.add(
            @bridge.add(
              @bridge.get(x_choice, "decision_id"),
              @bridge.value(" · "),
            ),
            @bridge.get(x_choice, "prompt"),
          ),
        )
        |> ignore
        @bridge.call(x_box, "append", [x_legend]) |> ignore
        let x_subject : @bridge.V = @bridge.call(
          @bridge.global("document"),
          "createElement",
          [@bridge.value("a")],
        )
        @bridge.put(
          x_subject,
          "textContent",
          @bridge.add(
            @bridge.value("Read subject: "),
            @bridge.get(x_choice, "subject_entry_id"),
          ),
        )
        |> ignore
        @bridge.put(
          x_subject,
          "href",
          @bridge.add(
            @bridge.value("#entry-"),
            @bridge.call(@bridge.get(x_base.val, "entries"), "findIndex", [
              @bridge.value((x_e : @bridge.V) => {
                @bridge.value(
                  @bridge.equal(
                    @bridge.get(x_e, "entry_id"),
                    @bridge.get(x_choice, "subject_entry_id"),
                  ),
                )
              }),
            ]),
          ),
        )
        |> ignore
        @bridge.call(x_box, "append", [x_subject]) |> ignore
        for item_10215 in @bridge.entries(x_fields.val) {
          let x_key : @bridge.V = item_10215
          let x_control : @bridge.V = @bridge.call(
            @bridge.global("document"),
            "createElement",
            [
              if @bridge.truth(
                  @bridge.value(@bridge.equal(x_key, @bridge.value("outcome"))),
                ) {
                @bridge.value("select")
              } else if @bridge.truth(
                  @bridge.call(
                    @bridge.list([
                      @bridge.value("rationale"),
                      @bridge.value("evidence_refs"),
                    ]),
                    "includes",
                    [x_key],
                  ),
                ) {
                @bridge.value("textarea")
              } else {
                @bridge.value("input")
              },
            ],
          )
          @bridge.put(
            x_control,
            "id",
            @bridge.add(
              @bridge.add(
                @bridge.add(@bridge.value("choice-"), x_i),
                @bridge.value("-"),
              ),
              x_key,
            ),
          )
          |> ignore
          if @bridge.truth(
              @bridge.value(@bridge.equal(x_key, @bridge.value("outcome"))),
            ) {
            for
              item_10464 in @bridge.entries(
                @bridge.list([
                  @bridge.value(""),
                  @bridge.value("approve"),
                  @bridge.value("reject"),
                  @bridge.value("defer"),
                ]),
              ) {
              let x_value : @bridge.V = item_10464
              let x_option : @bridge.V = @bridge.call(
                @bridge.global("document"),
                "createElement",
                [@bridge.value("option")],
              )
              @bridge.put(x_option, "value", x_value) |> ignore
              @bridge.put(
                x_option,
                "textContent",
                @bridge.alternative(x_value, () => {
                  @bridge.value("Undecided (no default approval)")
                }),
              )
              |> ignore
              @bridge.call(x_control, "append", [x_option]) |> ignore
            }
          }
          if @bridge.truth(
              @bridge.value(@bridge.equal(x_key, @bridge.value("decided_at"))),
            ) {
            @bridge.put(
              x_control,
              "placeholder",
              @bridge.value("YYYY-MM-DDTHH:mm:ssZ"),
            )
            |> ignore
          }
          @bridge.put(
            x_control,
            "value",
            if @bridge.truth(
                @bridge.value(
                  @bridge.equal(x_key, @bridge.value("evidence_refs")),
                ),
              ) {
              @bridge.call(@bridge.get(x_choice, @bridge.text(x_key)), "join", [
                @bridge.value("\n"),
              ])
            } else {
              @bridge.get(x_choice, @bridge.text(x_key))
            },
          )
          |> ignore
          @bridge.call(x_control, "addEventListener", [
            if @bridge.truth(
                @bridge.value(@bridge.equal(x_key, @bridge.value("outcome"))),
              ) {
              @bridge.value("change")
            } else {
              @bridge.value("input")
            },
            @bridge.value(() => {
              @bridge.put(
                @bridge.get(
                  @bridge.get(x_current.val, "choices"),
                  @bridge.text(x_i),
                ),
                @bridge.text(x_key),
                if @bridge.truth(
                    @bridge.value(
                      @bridge.equal(x_key, @bridge.value("evidence_refs")),
                    ),
                  ) {
                  if @bridge.truth(
                      @bridge.value(
                        @bridge.equal(
                          @bridge.get(x_control, "value"),
                          @bridge.value(""),
                        ),
                      ),
                    ) {
                    @bridge.list([])
                  } else {
                    @bridge.call(@bridge.get(x_control, "value"), "split", [
                      @bridge.value("\n"),
                    ])
                  }
                } else {
                  @bridge.get(x_control, "value")
                },
              )
              |> ignore
              @bridge.invoke(x_changed.val, []) |> ignore
              @bridge.missing
            }),
          ])
          |> ignore
          @bridge.invoke(x_label.val, [
            x_box,
            @bridge.get(
              @bridge.object([
                ("outcome", @bridge.value("Explicit outcome")),
                ("rationale", @bridge.value("Rationale")),
                (
                  "receipt_id",
                  @bridge.value(
                    "Proposed receipt ID (not an authenticated receipt)",
                  ),
                ),
                ("decided_at", @bridge.value("Decision time (declared UTC)")),
                (
                  "evidence_refs",
                  @bridge.value(
                    "Evidence references (one workspace-relative path per line)",
                  ),
                ),
              ]),
              @bridge.text(x_key),
            ),
            x_control,
          ])
          |> ignore
        }
        let x_clear : @bridge.V = @bridge.call(
          @bridge.global("document"),
          "createElement",
          [@bridge.value("button")],
        )
        @bridge.put(x_clear, "type", @bridge.value("button")) |> ignore
        @bridge.put(x_clear, "id", @bridge.add(@bridge.value("clear-"), x_i))
        |> ignore
        @bridge.put(
          x_clear,
          "textContent",
          @bridge.value("Clear this choice to undecided"),
        )
        |> ignore
        @bridge.call(x_clear, "addEventListener", [
          @bridge.value("click"),
          @bridge.value(() => {
            @bridge.put(
              @bridge.get(x_current.val, "choices"),
              @bridge.text(x_i),
              @bridge.invoke(x_clone.val, [
                @bridge.get(
                  @bridge.get(x_base.val, "choices"),
                  @bridge.text(x_i),
                ),
              ]),
            )
            |> ignore
            @bridge.invoke(x_changed.val, []) |> ignore
            @bridge.invoke(x_render.val, []) |> ignore
            @bridge.call(
              @bridge.invoke(x_d.val, [
                @bridge.add(
                  @bridge.add(@bridge.value("choice-"), x_i),
                  @bridge.value("-outcome"),
                ),
              ]),
              "focus",
              [],
            )
            |> ignore
            @bridge.missing
          }),
        ])
        |> ignore
        @bridge.call(x_box, "append", [x_clear]) |> ignore
        @bridge.call(
          @bridge.invoke(x_d.val, [@bridge.value("choice-list")]),
          "append",
          [x_box],
        )
        |> ignore
        @bridge.missing
      }),
    ])
    |> ignore
    @bridge.missing
  })
  x_attempt.val = @bridge.value((x_fn : @bridge.V) => {
    match
      @bridge.attempt(() => {
        @bridge.invoke(x_fn, []) |> ignore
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
  x_download.val = @bridge.value((x_text : @bridge.V, x_name : @bridge.V) => {
    let mut x_url : @bridge.V = @bridge.null_value
    let mut x_link : @bridge.V = @bridge.null_value
    let download = @bridge.attempt(() => {
      ({
        x_url = @bridge.call(@bridge.global("URL"), "createObjectURL", [
          @bridge.construct(@bridge.global("Blob"), [
            @bridge.list([x_text]),
            @bridge.object([
              ("type", @bridge.value("application/json;charset=utf-8")),
            ]),
          ]),
        ])
        x_url
      })
      |> ignore
      ({
        x_link = @bridge.call(@bridge.global("document"), "createElement", [
          @bridge.value("a"),
        ])
        x_link
      })
      |> ignore
      @bridge.put(x_link, "href", x_url) |> ignore
      @bridge.put(x_link, "download", x_name) |> ignore
      @bridge.call(@bridge.get(@bridge.global("document"), "body"), "append", [
        x_link,
      ])
      |> ignore
      @bridge.call(x_link, "click", []) |> ignore
      None
    })
    if @bridge.truth(x_link) {
      @bridge.call(x_link, "remove", []) |> ignore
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
    if download is Err(failure) {
      return @bridge.throw_error(failure)
    }
    @bridge.invoke(x_status.val, [
      @bridge.add(
        @bridge.add(@bridge.value("Download requested: "), x_name),
        @bridge.value(
          ". Verify the saved file. This remains an unverified draft; nothing was applied.",
        ),
      ),
    ])
    |> ignore
    @bridge.missing
  })
  x_read_draft.val = @bridge.value((
    x_control_i_d : @bridge.V,
    x_mode : @bridge.V,
  ) => {
    @bridge.promise(() => {
      let x_file : @bridge.V = @bridge.and_then(
        @bridge.get(@bridge.invoke(x_d.val, [x_control_i_d]), "files"),
        () => {
          @bridge.get(
            @bridge.get(@bridge.invoke(x_d.val, [x_control_i_d]), "files"),
            @bridge.text(@bridge.value(0)),
          )
        },
      )
      @bridge.invoke(x_cancel_pending.val, []) |> ignore
      if @bridge.truth(@bridge.value(!@bridge.truth(x_file))) {
        return @bridge.missing
      }
      let x_token : @bridge.V = x_read_token.val
      let x_at_version : @bridge.V = x_version.val
      @bridge.put(
        @bridge.invoke(x_d.val, [@bridge.value("pending-title")]),
        "textContent",
        if @bridge.truth(
            @bridge.value(@bridge.equal(x_mode, @bridge.value("merge"))),
          ) {
          @bridge.value("Merge another partial draft?")
        } else {
          @bridge.value("Replace current draft?")
        },
      )
      |> ignore
      @bridge.put(
        @bridge.invoke(x_d.val, [@bridge.value("pending-details")]),
        "textContent",
        if @bridge.truth(
            @bridge.value(@bridge.equal(x_mode, @bridge.value("merge"))),
          ) {
          @bridge.value(
            "Only this exact native review form and named reviewer are accepted. Blank choices never erase work. Conflicts require one whole choice; individual fields are never spliced. Nothing changes until you click Merge resolved draft.",
          )
        } else {
          @bridge.value(
            "This will discard current page edits. Cancel to keep them. Imported names are still unverified.",
          )
        },
      )
      |> ignore
      @bridge.put(
        @bridge.invoke(x_d.val, [@bridge.value("replace")]),
        "hidden",
        @bridge.value(!@bridge.equal(x_mode, @bridge.value("replace"))),
      )
      |> ignore
      @bridge.put(
        @bridge.invoke(x_d.val, [@bridge.value("merge")]),
        "hidden",
        @bridge.value(!@bridge.equal(x_mode, @bridge.value("merge"))),
      )
      |> ignore
      @bridge.put(
        @bridge.invoke(x_d.val, [@bridge.value("pending")]),
        "hidden",
        @bridge.value(false),
      )
      |> ignore
      @bridge.put(
        @bridge.invoke(x_d.val, [@bridge.value("pending-text")]),
        "textContent",
        @bridge.value("Reading selected local draft…"),
      )
      |> ignore
      @bridge.invoke(x_status.val, [
        @bridge.value("Reading draft. Current choices are unchanged."),
      ])
      |> ignore
      match
        @bridge.attempt_async(() => {
          @bridge.checked_invoke(x_require.val, [
            @bridge.and_then(
              @bridge.value(
                @bridge.number(@bridge.get(x_file, "size")) >
                @bridge.number(@bridge.value(0)),
              ),
              () => {
                @bridge.value(
                  @bridge.number(@bridge.get(x_file, "size")) <=
                  @bridge.number(x_m_a_x.val),
                )
              },
            ),
            @bridge.value("Draft must contain 1 byte through 2 MiB."),
          ])
          |> ignore
          let x_raw : @bridge.V = @bridge.wait(() => {
            @bridge.call(x_file, "arrayBuffer", [])
          })
          if @bridge.truth(
              @bridge.alternative(
                @bridge.value(!@bridge.equal(x_token, x_read_token.val)),
                () => @bridge.value(!@bridge.equal(x_version.val, x_at_version)),
              ),
            ) {
            return Some(@bridge.missing)
          }
          @bridge.checked_invoke(x_require.val, [
            @bridge.and_then(
              @bridge.value(
                @bridge.number(@bridge.get(x_raw, "byteLength")) >
                @bridge.number(@bridge.value(0)),
              ),
              () => {
                @bridge.value(
                  @bridge.number(@bridge.get(x_raw, "byteLength")) <=
                  @bridge.number(x_m_a_x.val),
                )
              },
            ),
            @bridge.value("Draft must contain 1 byte through 2 MiB."),
          ])
          |> ignore
          let mut x_text : @bridge.V = @bridge.missing
          match
            @bridge.attempt(() => {
              ({
                x_text = @bridge.call(
                  @bridge.construct(@bridge.global("TextDecoder"), [
                    @bridge.value("utf-8"),
                    @bridge.object([("fatal", @bridge.value(true))]),
                  ]),
                  "decode",
                  [x_raw],
                )
                x_text
              })
              |> ignore
              None
            }) {
            Ok(Some(result)) => return Some(result)
            Ok(None) => ()
            Err(_) =>
              return Some(
                @bridge.invalid(
                  @bridge.invoke(@bridge.global("Error"), [
                    @bridge.value(
                      "Draft must contain valid UTF-8; invalid encoding was not repaired.",
                    ),
                  ]),
                ),
              )
          }
          let x_draft : @bridge.V = @bridge.checked_invoke(x_strict_parse.val, [
            x_text,
          ])
          @bridge.checked_invoke(x_require.val, [
            @bridge.and_then(
              @bridge.invoke(x_keys.val, [
                x_draft,
                @bridge.list([@bridge.value("format"), @bridge.value("form")]),
              ]),
              () => {
                @bridge.value(
                  @bridge.equal(
                    @bridge.get(x_draft, "format"),
                    @bridge.value("moonchat.unverified-decision-draft.v1"),
                  ),
                )
              },
            ),
            @bridge.value(
              "Select an unverified draft file, not a receipt or bundle.",
            ),
          ])
          |> ignore
          @bridge.checked_invoke(x_check_shape.val, [
            @bridge.get(x_draft, "form"),
          ])
          |> ignore
          if @bridge.truth(
              @bridge.value(@bridge.equal(x_mode, @bridge.value("merge"))),
            ) {
            @bridge.checked_invoke(x_stage_merge.val, [
              @bridge.get(x_draft, "form"),
              x_token,
              x_at_version,
            ])
            |> ignore
          } else {
            ({
              x_pending.val = @bridge.object([
                ("mode", x_mode),
                (
                  "form",
                  @bridge.invoke(x_clone.val, [@bridge.get(x_draft, "form")]),
                ),
                ("token", x_token),
                ("atVersion", x_at_version),
              ])
              x_pending.val
            })
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("pending-text")]),
              "textContent",
              @bridge.call(@bridge.global("JSON"), "stringify", [
                @bridge.get(@bridge.get(x_pending.val, "form"), "choices"),
                @bridge.null_value,
                @bridge.value(2),
              ]),
            )
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("replace")]),
              "disabled",
              @bridge.value(false),
            )
            |> ignore
            @bridge.invoke(x_status.val, [
              @bridge.value(
                "Loaded exact-scope unverified draft. Review its choices, then replace or cancel.",
              ),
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
              @bridge.and_then(
                @bridge.value(@bridge.equal(x_token, x_read_token.val)),
                () => @bridge.value(@bridge.equal(x_version.val, x_at_version)),
              ),
            ) {
            @bridge.invoke(x_cancel_pending.val, []) |> ignore
            @bridge.invoke(x_status.val, [@bridge.get(x_error, "message")])
            |> ignore
          }
        }
      }
      @bridge.missing
    })
  })
  x_d.val = @bridge.value((x_id : @bridge.V) => {
    @bridge.call(@bridge.global("document"), "getElementById", [x_id])
  })
  x_clone.val = @bridge.value((x_value : @bridge.V) => {
    @bridge.call(@bridge.global("JSON"), "parse", [
      @bridge.call(@bridge.global("JSON"), "stringify", [x_value]),
    ])
  })
  x_base.val = @bridge.invoke(x_clone.val, [@bridge.get(data, "form")])
  x_fields.val = @bridge.list([
    @bridge.value("outcome"),
    @bridge.value("rationale"),
    @bridge.value("receipt_id"),
    @bridge.value("decided_at"),
    @bridge.value("evidence_refs"),
  ])
  x_current.val = @bridge.invoke(x_clone.val, [x_base.val])
  x_previewed.val = @bridge.null_value
  x_pending.val = @bridge.null_value
  x_version.val = @bridge.value(0)
  x_read_token.val = @bridge.value(0)
  x_dirty.val = @bridge.value(false)
  x_m_a_x.val = @bridge.value(
    @bridge.number(
      @bridge.value(
        @bridge.number(@bridge.value(2)) * @bridge.number(@bridge.value(1024)),
      ),
    ) *
    @bridge.number(@bridge.value(1024)),
  )
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("preview")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        @bridge.invoke(x_attempt.val, [
          @bridge.value(() => {
            ({
              x_previewed.val = @bridge.null_value
              x_previewed.val
            })
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("export")]),
              "disabled",
              @bridge.value(true),
            )
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("preview-text")]),
              "textContent",
              @bridge.value(""),
            )
            |> ignore
            @bridge.invoke(x_complete.val, [x_current.val]) |> ignore
            ({
              x_previewed.val = @bridge.add(
                @bridge.call(@bridge.global("JSON"), "stringify", [
                  x_current.val,
                  @bridge.null_value,
                  @bridge.value(2),
                ]),
                @bridge.value("\n"),
              )
              x_previewed.val
            })
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("preview-text")]),
              "textContent",
              @bridge.add(
                @bridge.value(
                  "UNVERIFIED DECISION SUBMISSION — not a review receipt\n",
                ),
                x_previewed.val,
              ),
            )
            |> ignore
            @bridge.put(
              @bridge.invoke(x_d.val, [@bridge.value("export")]),
              "disabled",
              @bridge.value(false),
            )
            |> ignore
            @bridge.invoke(x_status.val, [
              @bridge.value(
                "Local checks passed. Inspect the exact form below. Export then run the unchanged native preview against the retained bundle and source.",
              ),
            ])
            |> ignore
            @bridge.missing
          }),
        ])
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("export")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        @bridge.invoke(x_attempt.val, [
          @bridge.value(() => {
            @bridge.invoke(x_require.val, [
              @bridge.and_then(x_previewed.val, () => {
                @bridge.value(
                  @bridge.equal(
                    x_previewed.val,
                    @bridge.add(
                      @bridge.call(@bridge.global("JSON"), "stringify", [
                        x_current.val,
                        @bridge.null_value,
                        @bridge.value(2),
                      ]),
                      @bridge.value("\n"),
                    ),
                  ),
                )
              }),
              @bridge.value("Preview the current choices first."),
            ])
            |> ignore
            @bridge.invoke(x_complete.val, [x_current.val]) |> ignore
            @bridge.invoke(x_download.val, [
              x_previewed.val,
              @bridge.value("form.json"),
            ])
            |> ignore
            @bridge.missing
          }),
        ])
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("save")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        @bridge.invoke(x_attempt.val, [
          @bridge.value(() => {
            @bridge.invoke(x_check_shape.val, [x_current.val]) |> ignore
            @bridge.invoke(x_download.val, [
              @bridge.add(
                @bridge.call(@bridge.global("JSON"), "stringify", [
                  @bridge.object([
                    (
                      "format",
                      @bridge.value("moonchat.unverified-decision-draft.v1"),
                    ),
                    ("form", x_current.val),
                  ]),
                  @bridge.null_value,
                  @bridge.value(2),
                ]),
                @bridge.value("\n"),
              ),
              @bridge.value("unverified-draft.json"),
            ])
            |> ignore
            @bridge.missing
          }),
        ])
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("reopen")]),
    "addEventListener",
    [
      @bridge.value("change"),
      @bridge.value(() => {
        @bridge.invoke(x_read_draft.val, [
          @bridge.value("reopen"),
          @bridge.value("replace"),
        ])
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("merge-file")]),
    "addEventListener",
    [
      @bridge.value("change"),
      @bridge.value(() => {
        @bridge.invoke(x_read_draft.val, [
          @bridge.value("merge-file"),
          @bridge.value("merge"),
        ])
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("replace")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        @bridge.invoke(x_attempt.val, [
          @bridge.value(() => {
            @bridge.invoke(x_require.val, [
              @bridge.and_then(
                @bridge.and_then(
                  @bridge.and_then(x_pending.val, () => {
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(x_pending.val, "mode"),
                        @bridge.value("replace"),
                      ),
                    )
                  }),
                  () => {
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(x_pending.val, "token"),
                        x_read_token.val,
                      ),
                    )
                  },
                ),
                () => {
                  @bridge.value(
                    @bridge.equal(
                      @bridge.get(x_pending.val, "atVersion"),
                      x_version.val,
                    ),
                  )
                },
              ),
              @bridge.value("No loaded draft is ready."),
            ])
            |> ignore
            ({
              x_current.val = @bridge.invoke(x_clone.val, [
                @bridge.get(x_pending.val, "form"),
              ])
              x_current.val
            })
            |> ignore
            @bridge.invoke(x_changed.val, []) |> ignore
            ({
              x_dirty.val = @bridge.value(false)
              x_dirty.val
            })
            |> ignore
            @bridge.invoke(x_render.val, []) |> ignore
            @bridge.invoke(x_status.val, [
              @bridge.value(
                "Saved draft reopened. Identity remains unverified. Preview again before exporting.",
              ),
            ])
            |> ignore
            @bridge.call(
              @bridge.invoke(x_d.val, [@bridge.value("preview")]),
              "focus",
              [],
            )
            |> ignore
            @bridge.missing
          }),
        ])
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("merge")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        @bridge.invoke(x_attempt.val, [
          @bridge.value(() => {
            @bridge.invoke(x_require.val, [
              @bridge.and_then(
                @bridge.and_then(
                  @bridge.and_then(x_pending.val, () => {
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(x_pending.val, "mode"),
                        @bridge.value("merge"),
                      ),
                    )
                  }),
                  () => {
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(x_pending.val, "token"),
                        x_read_token.val,
                      ),
                    )
                  },
                ),
                () => {
                  @bridge.value(
                    @bridge.equal(
                      @bridge.get(x_pending.val, "atVersion"),
                      x_version.val,
                    ),
                  )
                },
              ),
              @bridge.value("No staged merge is ready."),
            ])
            |> ignore
            @bridge.invoke(x_require.val, [
              @bridge.call(@bridge.get(x_pending.val, "conflicts"), "every", [
                @bridge.value((x_conflict : @bridge.V) => {
                  @bridge.get(x_conflict, "selected")
                }),
              ]),
              @bridge.value("Resolve every conflicting choice before merging."),
            ])
            |> ignore
            let x_merged : @bridge.V = @bridge.invoke(x_check_shape.val, [
              @bridge.invoke(x_clone.val, [@bridge.get(x_pending.val, "form")]),
            ])
            @bridge.invoke(x_unique_merge_receipts.val, [x_merged]) |> ignore
            ({
              x_current.val = x_merged
              x_current.val
            })
            |> ignore
            @bridge.invoke(x_changed.val, []) |> ignore
            @bridge.invoke(x_render.val, []) |> ignore
            @bridge.invoke(x_status.val, [
              @bridge.value(
                "Drafts merged locally. Choices remain unverified and unsaved. Preview again before exporting; native preview is still required.",
              ),
            ])
            |> ignore
            @bridge.call(
              @bridge.invoke(x_d.val, [@bridge.value("preview")]),
              "focus",
              [],
            )
            |> ignore
            @bridge.missing
          }),
        ])
      }),
    ],
  )
  |> ignore
  @bridge.call(
    @bridge.invoke(x_d.val, [@bridge.value("cancel")]),
    "addEventListener",
    [
      @bridge.value("click"),
      @bridge.value(() => {
        let x_control : @bridge.V = if @bridge.truth(
            @bridge.get(
              @bridge.invoke(x_d.val, [@bridge.value("merge")]),
              "hidden",
            ),
          ) {
          @bridge.value("reopen")
        } else {
          @bridge.value("merge-file")
        }
        @bridge.invoke(x_cancel_pending.val, []) |> ignore
        @bridge.invoke(x_status.val, [
          @bridge.value("Draft import canceled. Current choices are unchanged."),
        ])
        |> ignore
        @bridge.call(@bridge.invoke(x_d.val, [x_control]), "focus", [])
        |> ignore
        @bridge.missing
      }),
    ],
  )
  |> ignore
  @bridge.call(@bridge.global("window"), "addEventListener", [
    @bridge.value("beforeunload"),
    @bridge.value((x_event : @bridge.V) => {
      if @bridge.truth(x_dirty.val) {
        @bridge.call(x_event, "preventDefault", []) |> ignore
        @bridge.put(x_event, "returnValue", @bridge.value("")) |> ignore
      }
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_render.val, []) |> ignore
}
