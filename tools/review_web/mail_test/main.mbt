///|
/// Exercise the compiled review controller with minimal DOM doubles.
fn main {
  let loader = @bridge.loader(
    @bridge.text(
      @bridge.get(@bridge.get(@bridge.global("process"), "argv"), "1"),
    ),
  )
  let x_element : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_elements : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_make_document : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_walk : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_button : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_field : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_input : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_fill : Ref[@bridge.V] = Ref(@bridge.missing)
  x_make_document.val = @bridge.value((x_nodes : @bridge.V) => {
    return @bridge.object([
      (
        "getElementById",
        @bridge.value((x_id : @bridge.V) => {
          @bridge.get(x_nodes, @bridge.text(x_id))
        }),
      ),
      (
        "createElement",
        @bridge.value((x_tag : @bridge.V) => {
          @bridge.construct(x_element.val, [x_tag])
        }),
      ),
    ])
  })
  x_input.val = @bridge.value((x_node : @bridge.V, x_value : @bridge.V) => {
    @bridge.promise(() => {
      @bridge.put(x_node, "value", x_value) |> ignore
      @bridge.wait(() => @bridge.call(x_node, "fire", [@bridge.value("input")]))
      |> ignore
      @bridge.missing
    })
  })
  x_fill.val = @bridge.value((x_initial : @bridge.V, x_key : @bridge.V) => {
    @bridge.promise(() => {
      let mut x_card : @bridge.V = x_initial
      @bridge.wait(() => {
        @bridge.invoke(x_input.val, [
          @bridge.invoke(x_field.val, [x_card, @bridge.value("Item key")]),
          x_key,
        ])
      })
      |> ignore
      @bridge.wait(() => {
        @bridge.invoke(x_input.val, [
          @bridge.invoke(x_field.val, [x_card, @bridge.value("Review kind")]),
          @bridge.value("objection"),
        ])
      })
      |> ignore
      @bridge.wait(() => {
        @bridge.invoke(x_input.val, [
          @bridge.invoke(x_field.val, [x_card, @bridge.value("Curator note")]),
          @bridge.add(@bridge.value("Explicit curator note for "), x_key),
        ])
      })
      |> ignore
      @bridge.wait(() => {
        @bridge.call(
          @bridge.invoke(x_button.val, [
            x_card,
            @bridge.value("Add pending decision request"),
          ]),
          "fire",
          [@bridge.value("click")],
        )
      })
      |> ignore
      ({
        x_card = @bridge.call(
          @bridge.get(@bridge.get(x_elements.val, "selections"), "children"),
          "find",
          [
            @bridge.value((x_c : @bridge.V) => {
              @bridge.value(
                @bridge.equal(
                  @bridge.get(
                    @bridge.invoke(x_field.val, [x_c, @bridge.value("Item key")]),
                    "value",
                  ),
                  x_key,
                ),
              )
            }),
          ],
        )
        x_card
      })
      |> ignore
      @bridge.wait(() => {
        @bridge.invoke(x_input.val, [
          @bridge.invoke(x_field.val, [
            x_card,
            @bridge.value("Named human reviewer"),
          ]),
          @bridge.value("ops"),
        ])
      })
      |> ignore
      @bridge.wait(() => {
        @bridge.invoke(x_input.val, [
          @bridge.invoke(x_field.val, [
            x_card,
            @bridge.value("Pending decision prompt"),
          ]),
          @bridge.value("Is this evidence sufficient?"),
        ])
      })
      |> ignore
      @bridge.missing
    })
  })
  let x_assert : @bridge.V = @bridge.invoke(loader, [
    @bridge.value("node:assert/strict"),
  ])
  x_element.val = @bridge.factory(arguments => {
    let instance_205 = @bridge.call(@bridge.global("Object"), "create", [
      @bridge.get(@bridge.global("Object"), "prototype"),
    ])
    @bridge.put(
      instance_205,
      "append",
      @bridge.variadic(
        @bridge.value((x_children : @bridge.V) => {
          @bridge.call(
            @bridge.get(instance_205, "children"),
            "push",
            @bridge.spread([
              @bridge.call(@bridge.global("Array"), "from", [x_children]),
            ]),
          )
          |> ignore
          @bridge.missing
        }),
      ),
    )
    |> ignore
    @bridge.put(
      instance_205,
      "replaceChildren",
      @bridge.variadic(
        @bridge.value((x_children : @bridge.V) => {
          @bridge.put(instance_205, "children", x_children) |> ignore
          @bridge.put(instance_205, "textContent", @bridge.value("")) |> ignore
          @bridge.missing
        }),
      ),
    )
    |> ignore
    @bridge.put(
      instance_205,
      "removeAttribute",
      @bridge.value((x_name : @bridge.V) => {
        @bridge.call(@bridge.global("Reflect"), "deleteProperty", [
          instance_205,
          @bridge.value(@bridge.text(x_name)),
        ])
        |> ignore
        @bridge.missing
      }),
    )
    |> ignore
    @bridge.put(
      instance_205,
      "addEventListener",
      @bridge.value((x_name : @bridge.V, x_fn : @bridge.V) => {
        @bridge.put(
          @bridge.get(instance_205, "listeners"),
          @bridge.text(x_name),
          x_fn,
        )
        |> ignore
        @bridge.missing
      }),
    )
    |> ignore
    @bridge.put(
      instance_205,
      "fire",
      @bridge.value((x_name : @bridge.V) => {
        @bridge.promise(() => {
          if @bridge.truth(
              @bridge.and_then(
                @bridge.value(
                  !@bridge.truth(@bridge.get(instance_205, "disabled")),
                ),
                () => {
                  @bridge.get(
                    @bridge.get(instance_205, "listeners"),
                    @bridge.text(x_name),
                  )
                },
              ),
            ) {
            @bridge.wait(() => {
              @bridge.call(
                @bridge.get(instance_205, "listeners"),
                @bridge.text(x_name),
                [@bridge.object([("target", instance_205)])],
              )
            })
            |> ignore
          }
          @bridge.missing
        })
      }),
    )
    |> ignore
    @bridge.call(@bridge.global("Object"), "defineProperty", [
      instance_205,
      @bridge.value("innerHTML"),
      @bridge.object([
        (
          "set",
          @bridge.value((_ : @bridge.V) => {
            return @bridge.throw_error(
              @bridge.construct(@bridge.global("Error"), [
                @bridge.value("Untrusted HTML assignment"),
              ]),
            )
          }),
        ),
      ]),
    ])
    |> ignore
    @bridge.invoke(
      @bridge.value((x_tag : @bridge.V) => {
        @bridge.put(instance_205, "tagName", x_tag) |> ignore
        @bridge.put(instance_205, "children", @bridge.list([])) |> ignore
        @bridge.put(instance_205, "listeners", @bridge.object([])) |> ignore
        @bridge.put(instance_205, "value", @bridge.value("")) |> ignore
        @bridge.put(instance_205, "textContent", @bridge.value("")) |> ignore
        @bridge.put(instance_205, "hidden", @bridge.value(false)) |> ignore
        @bridge.put(instance_205, "disabled", @bridge.value(false)) |> ignore
        @bridge.missing
      }),
      arguments,
    )
    |> ignore
    instance_205
  })
  let x_ids : @bridge.V = @bridge.list([
    @bridge.value("snapshot"),
    @bridge.value("participants"),
    @bridge.value("agenda"),
    @bridge.value("catalog"),
    @bridge.value("selections"),
    @bridge.value("attachments"),
    @bridge.value("preview"),
    @bridge.value("status"),
    @bridge.value("download"),
    @bridge.value("result"),
    @bridge.value("save-draft"),
    @bridge.value("draft-download"),
    @bridge.value("draft-file"),
    @bridge.value("open-draft"),
  ])
  x_elements.val = @bridge.call(@bridge.global("Object"), "fromEntries", [
    @bridge.call(x_ids, "map", [
      @bridge.value((x_x : @bridge.V) => {
        @bridge.list([x_x, @bridge.construct(x_element.val, [x_x])])
      }),
    ]),
  ])
  let mut x_document : @bridge.V = @bridge.invoke(x_make_document.val, [
    x_elements.val,
  ])
  x_walk.val = @bridge.value((x_node : @bridge.V) => {
    @bridge.list(
      @bridge.spread([
        @bridge.list([x_node]),
        @bridge.call(@bridge.global("Array"), "from", [
          @bridge.call(@bridge.get(x_node, "children"), "flatMap", [x_walk.val]),
        ]),
      ]),
    )
  })
  x_button.val = @bridge.value((x_parent : @bridge.V, x_text : @bridge.V) => {
    let x_found : @bridge.V = @bridge.call(
      @bridge.invoke(x_walk.val, [x_parent]),
      "find",
      [
        @bridge.value((x_n : @bridge.V) => {
          @bridge.and_then(
            @bridge.value(
              @bridge.equal(
                @bridge.get(x_n, "tagName"),
                @bridge.value("button"),
              ),
            ),
            () => {
              @bridge.value(
                @bridge.equal(@bridge.get(x_n, "textContent"), x_text),
              )
            },
          )
        }),
      ],
    )
    @bridge.call(x_assert, "ok", [
      x_found,
      @bridge.add(@bridge.value("button "), x_text),
    ])
    |> ignore
    return x_found
  })
  x_field.val = @bridge.value((x_parent : @bridge.V, x_text : @bridge.V) => {
    let x_label : @bridge.V = @bridge.call(
      @bridge.invoke(x_walk.val, [x_parent]),
      "find",
      [
        @bridge.value((x_n : @bridge.V) => {
          @bridge.and_then(
            @bridge.value(
              @bridge.equal(@bridge.get(x_n, "tagName"), @bridge.value("label")),
            ),
            () => {
              @bridge.value(
                @bridge.equal(@bridge.get(x_n, "textContent"), x_text),
              )
            },
          )
        }),
      ],
    )
    @bridge.call(x_assert, "ok", [
      x_label,
      @bridge.add(@bridge.value("field "), x_text),
    ])
    |> ignore
    return @bridge.get(
      @bridge.get(x_label, "children"),
      @bridge.text(@bridge.value(0)),
    )
  })
  @bridge.call(
    @bridge.invoke(
      @bridge.value(() => {
        @bridge.promise(() => {
          let x_fetch_j_s_o_n : Ref[@bridge.V] = Ref(@bridge.missing)
          x_fetch_j_s_o_n.val = @bridge.value((x_url : @bridge.V) => {
            @bridge.promise(() => {
              let x_response : @bridge.V = @bridge.wait(() => {
                @bridge.invoke(@bridge.global("fetch"), [x_url])
              })
              return @bridge.wait(() => @bridge.call(x_response, "json", []))
            })
          })
          let x_base : @bridge.V = @bridge.get(
            @bridge.get(@bridge.global("process"), "argv"),
            @bridge.text(@bridge.value(2)),
          )
          let mut x_delay : @bridge.V = @bridge.value(false)
          let mut x_release : @bridge.V = @bridge.missing
          let x_fetcher : @bridge.V = @bridge.value((
            x_path : @bridge.V,
            x_options : @bridge.V,
          ) => {
            @bridge.promise(() => {
              let x_response : @bridge.V = @bridge.wait(() => {
                @bridge.invoke(@bridge.global("fetch"), [
                  @bridge.construct(@bridge.global("URL"), [x_path, x_base]),
                  x_options,
                ])
              })
              if @bridge.truth(
                  @bridge.and_then(
                    @bridge.value(
                      @bridge.equal(x_path, @bridge.value("preview")),
                    ),
                    () => x_delay,
                  ),
                ) {
                @bridge.wait(() => {
                  @bridge.construct(@bridge.global("Promise"), [
                    @bridge.value((x_resolve : @bridge.V) => {
                      ({
                        x_release = x_resolve
                        x_release
                      })
                      |> ignore
                      @bridge.missing
                    }),
                  ])
                })
                |> ignore
              }
              return x_response
            })
          })
          @bridge.wait(() => {
            @bridge.get(
              @bridge.invoke(@bridge.value(@mailbox.mount), [
                x_document, x_fetcher,
              ]),
              "ready",
            )
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(
              @bridge.get(
                @bridge.get(x_elements.val, "participants"),
                "children",
              ),
              "length",
            ),
            @bridge.value(3),
          ])
          |> ignore
          @bridge.call(x_assert, "ok", [
            @bridge.value(
              !@bridge.truth(
                @bridge.call(
                  @bridge.invoke(x_walk.val, [
                    @bridge.get(x_elements.val, "catalog"),
                  ]),
                  "some",
                  [
                    @bridge.value((x_n : @bridge.V) => {
                      @bridge.call(
                        @bridge.get(x_n, "textContent"),
                        "startsWith",
                        [@bridge.value("Add attachment")],
                      )
                    }),
                  ],
                ),
              ),
            ),
          ])
          |> ignore
          @bridge.wait(() => {
            @bridge.call(
              @bridge.invoke(x_button.val, [
                @bridge.get(x_elements.val, "catalog"),
                @bridge.value("Add message body 1/1.1"),
              ]),
              "fire",
              [@bridge.value("click")],
            )
          })
          |> ignore
          @bridge.wait(() => {
            @bridge.invoke(x_fill.val, [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_elements.val, "selections"),
                  "children",
                ),
                @bridge.text(@bridge.value(0)),
              ),
              @bridge.value("body"),
            ])
          })
          |> ignore
          @bridge.wait(() => {
            @bridge.call(@bridge.get(x_elements.val, "attachments"), "fire", [
              @bridge.value("click"),
            ])
          })
          |> ignore
          @bridge.call(x_assert, "ok", [
            @bridge.call(
              @bridge.invoke(x_walk.val, [
                @bridge.get(x_elements.val, "catalog"),
              ]),
              "some",
              [
                @bridge.value((x_n : @bridge.V) => {
                  @bridge.and_then(
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(x_n, "tagName"),
                        @bridge.value("pre"),
                      ),
                    ),
                    () => {
                      @bridge.call(
                        @bridge.get(x_n, "textContent"),
                        "includes",
                        [@bridge.value("<script>never()</script>")],
                      )
                    },
                  )
                }),
              ],
            ),
          ])
          |> ignore
          @bridge.wait(() => {
            @bridge.call(
              @bridge.invoke(x_button.val, [
                @bridge.get(x_elements.val, "catalog"),
                @bridge.value("Add attachment 1/1.2"),
              ]),
              "fire",
              [@bridge.value("click")],
            )
          })
          |> ignore
          @bridge.wait(() => {
            @bridge.invoke(x_fill.val, [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_elements.val, "selections"),
                  "children",
                ),
                @bridge.text(@bridge.value(1)),
              ),
              @bridge.value("attachment"),
            ])
          })
          |> ignore
          @bridge.wait(() => {
            @bridge.call(
              @bridge.invoke(x_button.val, [
                @bridge.get(
                  @bridge.get(
                    @bridge.get(x_elements.val, "selections"),
                    "children",
                  ),
                  @bridge.text(@bridge.value(1)),
                ),
                @bridge.value("Up"),
              ]),
              "fire",
              [@bridge.value("click")],
            )
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(
              @bridge.invoke(x_field.val, [
                @bridge.get(
                  @bridge.get(
                    @bridge.get(x_elements.val, "selections"),
                    "children",
                  ),
                  @bridge.text(@bridge.value(0)),
                ),
                @bridge.value("Item key"),
              ]),
              "value",
            ),
            @bridge.value("attachment"),
          ])
          |> ignore
          @bridge.wait(() => {
            @bridge.call(
              @bridge.invoke(x_button.val, [
                @bridge.get(x_elements.val, "catalog"),
                @bridge.value("Add attachment 1/1.2"),
              ]),
              "fire",
              [@bridge.value("click")],
            )
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(
              @bridge.get(@bridge.get(x_elements.val, "selections"), "children"),
              "length",
            ),
            @bridge.value(2),
          ])
          |> ignore
          if @bridge.truth(
              @bridge.get(
                @bridge.get(@bridge.global("process"), "argv"),
                @bridge.text(@bridge.value(3)),
              ),
            ) {
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Item key"),
                ]),
                @bridge.value(""),
              ])
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Pending decision prompt"),
                ]),
                @bridge.value(""),
              ])
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(1)),
                  ),
                  @bridge.value("Review kind"),
                ]),
                @bridge.value("question"),
              ])
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(1)),
                  ),
                  @bridge.value("Curator note"),
                ]),
                @bridge.value(""),
              ])
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.call(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("save-draft")),
                ),
                "fire",
                [@bridge.value("click")],
              )
            })
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("draft-download")),
                ),
                "hidden",
              ),
              @bridge.value(false),
            ])
            |> ignore
            let x_saved : @bridge.V = @bridge.resolve(
              @bridge.call(
                @bridge.wait(() => {
                  @bridge.invoke(@bridge.global("fetch"), [
                    @bridge.construct(@bridge.global("URL"), [
                      @bridge.get(
                        @bridge.get(
                          x_elements.val,
                          @bridge.text(@bridge.value("draft-download")),
                        ),
                        "href",
                      ),
                      x_base,
                    ]),
                  ])
                }),
                "text",
                [],
              ),
            )
            let x_snapshot : @bridge.V = @bridge.call(
              @bridge.global("JSON"),
              "parse",
              [x_saved],
            )
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_snapshot, "selections"),
                  @bridge.text(@bridge.value(0)),
                ),
                "key",
              ),
              @bridge.value(""),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_snapshot, "selections"),
                      @bridge.text(@bridge.value(0)),
                    ),
                    "decisions",
                  ),
                  @bridge.text(@bridge.value(0)),
                ),
                "prompt",
              ),
              @bridge.value(""),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_snapshot, "selections"),
                  @bridge.text(@bridge.value(1)),
                ),
                "kind",
              ),
              @bridge.value("question"),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_snapshot, "selections"),
                  @bridge.text(@bridge.value(1)),
                ),
                "note",
              ),
              @bridge.value(""),
            ])
            |> ignore
            let x_fresh_base : @bridge.V = @bridge.get(
              @bridge.get(@bridge.global("process"), "argv"),
              @bridge.text(@bridge.value(3)),
            )
            let mut x_hold : @bridge.V = @bridge.value(false)
            let mut x_release_open : @bridge.V = @bridge.missing
            let mut x_hold_save : @bridge.V = @bridge.value(false)
            let mut x_release_save : @bridge.V = @bridge.missing
            let x_fresh_fetch : @bridge.V = @bridge.value((
              x_path : @bridge.V,
              x_options : @bridge.V,
            ) => {
              @bridge.promise(() => {
                let x_response : @bridge.V = @bridge.wait(() => {
                  @bridge.invoke(@bridge.global("fetch"), [
                    @bridge.construct(@bridge.global("URL"), [
                      x_path, x_fresh_base,
                    ]),
                    x_options,
                  ])
                })
                if @bridge.truth(
                    @bridge.and_then(
                      @bridge.value(
                        @bridge.equal(x_path, @bridge.value("draft/open")),
                      ),
                      () => x_hold,
                    ),
                  ) {
                  @bridge.wait(() => {
                    @bridge.construct(@bridge.global("Promise"), [
                      @bridge.value((x_resolve : @bridge.V) => {
                        ({
                          x_release_open = x_resolve
                          x_release_open
                        })
                        |> ignore
                        @bridge.missing
                      }),
                    ])
                  })
                  |> ignore
                }
                if @bridge.truth(
                    @bridge.and_then(
                      @bridge.value(
                        @bridge.equal(x_path, @bridge.value("draft/save")),
                      ),
                      () => x_hold_save,
                    ),
                  ) {
                  @bridge.wait(() => {
                    @bridge.construct(@bridge.global("Promise"), [
                      @bridge.value((x_resolve : @bridge.V) => {
                        ({
                          x_release_save = x_resolve
                          x_release_save
                        })
                        |> ignore
                        @bridge.missing
                      }),
                    ])
                  })
                  |> ignore
                }
                return x_response
              })
            })
            ({
              x_elements.val = @bridge.call(
                @bridge.global("Object"),
                "fromEntries",
                [
                  @bridge.call(x_ids, "map", [
                    @bridge.value((x_x : @bridge.V) => {
                      @bridge.list([
                        x_x,
                        @bridge.construct(x_element.val, [x_x]),
                      ])
                    }),
                  ]),
                ],
              )
              x_elements.val
            })
            |> ignore
            ({
              x_document = @bridge.invoke(x_make_document.val, [x_elements.val])
              x_document
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.get(
                @bridge.invoke(@bridge.value(@mailbox.mount), [
                  x_document, x_fresh_fetch,
                ]),
                "ready",
              )
            })
            |> ignore
            let x_file : @bridge.V = @bridge.value((
              x_text : @bridge.V,
              arg_1 : @bridge.V,
            ) => {
              let x_size : @bridge.V = @bridge.defaulted(arg_1, () => {
                @bridge.call(@bridge.global("Buffer"), "byteLength", [x_text])
              })
              @bridge.put(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("draft-file")),
                ),
                "files",
                @bridge.list([
                  @bridge.object([
                    ("size", x_size),
                    (
                      "text",
                      @bridge.value(() => {
                        @bridge.promise(() => { return x_text })
                      }),
                    ),
                  ]),
                ]),
              )
              |> ignore
              @bridge.missing
            })
            @bridge.invoke(x_file, [x_saved]) |> ignore
            @bridge.wait(() => {
              @bridge.call(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("open-draft")),
                ),
                "fire",
                [@bridge.value("click")],
              )
            })
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_elements.val, "selections"),
                  "children",
                ),
                "length",
              ),
              @bridge.value(2),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Item key"),
                ]),
                "value",
              ),
              @bridge.value(""),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Pending decision prompt"),
                ]),
                "value",
              ),
              @bridge.value(""),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Named human reviewer"),
                ]),
                "value",
              ),
              @bridge.value("ops"),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(1)),
                  ),
                  @bridge.value("Review kind"),
                ]),
                "value",
              ),
              @bridge.value("question"),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(1)),
                  ),
                  @bridge.value("Curator note"),
                ]),
                "value",
              ),
              @bridge.value(""),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(x_elements.val, "attachments"),
                "disabled",
              ),
              @bridge.value(false),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
              @bridge.value(true),
            ])
            |> ignore
            @bridge.call(x_assert, "ok", [
              @bridge.value(
                !@bridge.truth(
                  @bridge.call(
                    @bridge.invoke(x_walk.val, [
                      @bridge.get(x_elements.val, "catalog"),
                    ]),
                    "some",
                    [
                      @bridge.value((x_n : @bridge.V) => {
                        @bridge.call(
                          @bridge.get(x_n, "textContent"),
                          "includes",
                          [@bridge.value("Rollback")],
                        )
                      }),
                    ],
                  ),
                ),
              ),
            ])
            |> ignore
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Item key"),
                ]),
                @bridge.value("attachment"),
              ])
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Pending decision prompt"),
                ]),
                @bridge.value("Confirm rollback?"),
              ])
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(1)),
                  ),
                  @bridge.value("Curator note"),
                ]),
                @bridge.value("Finished after reopening"),
              ])
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.call(@bridge.get(x_elements.val, "preview"), "fire", [
                @bridge.value("click"),
              ])
            })
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
              @bridge.value(true),
            ])
            |> ignore
            @bridge.call(x_assert, "match", [
              @bridge.get(@bridge.get(x_elements.val, "status"), "textContent"),
              @bridge.construct(@bridge.global("RegExp"), [
                @bridge.value("inspect text attachments explicitly"),
                @bridge.value(""),
              ]),
            ])
            |> ignore
            @bridge.wait(() => {
              @bridge.call(@bridge.get(x_elements.val, "attachments"), "fire", [
                @bridge.value("click"),
              ])
            })
            |> ignore
            @bridge.wait(() => {
              @bridge.call(@bridge.get(x_elements.val, "preview"), "fire", [
                @bridge.value("click"),
              ])
            })
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
              @bridge.value(false),
            ])
            |> ignore
            let x_old_href : @bridge.V = @bridge.get(
              @bridge.get(x_elements.val, "download"),
              "href",
            )
            let x_bundle : @bridge.V = @bridge.wait(() => {
              @bridge.invoke(x_fetch_j_s_o_n.val, [
                @bridge.construct(@bridge.global("URL"), [
                  x_old_href, x_fresh_base,
                ]),
              ])
            })
            @bridge.call(x_assert, "equal", [
              @bridge.get(@bridge.get(x_bundle, "decision_receipts"), "length"),
              @bridge.value(0),
            ])
            |> ignore
            @bridge.call(x_assert, "match", [
              @bridge.get(
                @bridge.call(@bridge.get(x_bundle, "entries"), "at", [
                  @bridge.value(-@bridge.number(@bridge.value(2))),
                ]),
                "body",
              ),
              @bridge.construct(@bridge.global("RegExp"), [
                @bridge.value("Rollback"),
                @bridge.value(""),
              ]),
            ])
            |> ignore
            @bridge.call(x_assert, "match", [
              @bridge.get(
                @bridge.call(@bridge.get(x_bundle, "entries"), "at", [
                  @bridge.value(-@bridge.number(@bridge.value(1))),
                ]),
                "body",
              ),
              @bridge.construct(@bridge.global("RegExp"), [
                @bridge.value("UNSELECTED BODY"),
                @bridge.value(""),
              ]),
            ])
            |> ignore
            for
              item_6605 in @bridge.entries(
                @bridge.list([
                  @bridge.value("{"),
                  @bridge.call(@bridge.global("JSON"), "stringify", [
                    {
                      let object_6643 = @bridge.object([])
                      @bridge.call(@bridge.global("Object"), "assign", [
                        object_6643, x_snapshot,
                      ])
                      |> ignore
                      @bridge.put(
                        object_6643,
                        "agenda_digest",
                        @bridge.value("sha256:other"),
                      )
                      |> ignore
                      object_6643
                    },
                  ]),
                  @bridge.value("{}"),
                ]),
              ) {
              let x_bad : @bridge.V = item_6605
              @bridge.invoke(x_file, [x_bad]) |> ignore
              @bridge.wait(() => {
                @bridge.call(
                  @bridge.get(
                    x_elements.val,
                    @bridge.text(@bridge.value("open-draft")),
                  ),
                  "fire",
                  [@bridge.value("click")],
                )
              })
              |> ignore
              @bridge.call(x_assert, "equal", [
                @bridge.get(
                  @bridge.invoke(x_field.val, [
                    @bridge.get(
                      @bridge.get(
                        @bridge.get(x_elements.val, "selections"),
                        "children",
                      ),
                      @bridge.text(@bridge.value(0)),
                    ),
                    @bridge.value("Item key"),
                  ]),
                  "value",
                ),
                @bridge.value("attachment"),
              ])
              |> ignore
              @bridge.call(x_assert, "match", [
                @bridge.get(
                  @bridge.get(x_elements.val, "status"),
                  "textContent",
                ),
                @bridge.construct(@bridge.global("RegExp"), [
                  @bridge.value("current edits kept"),
                  @bridge.value(""),
                ]),
              ])
              |> ignore
              @bridge.call(x_assert, "equal", [
                @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
                @bridge.value(true),
              ])
              |> ignore
            }
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.wait(() => {
                  @bridge.invoke(@bridge.global("fetch"), [
                    @bridge.construct(@bridge.global("URL"), [
                      x_old_href, x_fresh_base,
                    ]),
                  ])
                }),
                "status",
              ),
              @bridge.value(404),
            ])
            |> ignore
            @bridge.invoke(x_file, [
              x_saved,
              @bridge.add(
                @bridge.value(
                  @bridge.number(@bridge.value(1024)) *
                  @bridge.number(@bridge.value(1024)),
                ),
                @bridge.value(1),
              ),
            ])
            |> ignore
            @bridge.wait(() => {
              @bridge.call(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("open-draft")),
                ),
                "fire",
                [@bridge.value("click")],
              )
            })
            |> ignore
            @bridge.call(x_assert, "match", [
              @bridge.get(@bridge.get(x_elements.val, "status"), "textContent"),
              @bridge.construct(@bridge.global("RegExp"), [
                @bridge.value("1 MiB"),
                @bridge.value(""),
              ]),
            ])
            |> ignore
            ({
              x_hold = @bridge.value(true)
              x_hold
            })
            |> ignore
            @bridge.invoke(x_file, [x_saved]) |> ignore
            let x_opening : @bridge.V = @bridge.call(
              @bridge.get(
                x_elements.val,
                @bridge.text(@bridge.value("open-draft")),
              ),
              "fire",
              [@bridge.value("click")],
            )
            while @bridge.truth(@bridge.value(!@bridge.truth(x_release_open))) {
              @bridge.wait(() => {
                @bridge.construct(@bridge.global("Promise"), [
                  @bridge.value((x_r : @bridge.V) => {
                    @bridge.invoke(@bridge.global("setTimeout"), [
                      x_r,
                      @bridge.value(5),
                    ])
                  }),
                ])
              })
              |> ignore
            }
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Curator note"),
                ]),
                @bridge.value("Newer edit must survive"),
              ])
            })
            |> ignore
            @bridge.invoke(x_release_open, []) |> ignore
            @bridge.wait(() => x_opening) |> ignore
            ({
              x_hold = @bridge.value(false)
              x_hold
            })
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Curator note"),
                ]),
                "value",
              ),
              @bridge.value("Newer edit must survive"),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Item key"),
                ]),
                "value",
              ),
              @bridge.value("attachment"),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
              @bridge.value(true),
            ])
            |> ignore
            @bridge.wait(() => {
              @bridge.call(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("save-draft")),
                ),
                "fire",
                [@bridge.value("click")],
              )
            })
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("draft-download")),
                ),
                "hidden",
              ),
              @bridge.value(false),
            ])
            |> ignore
            let x_second : @bridge.V = @bridge.wait(() => {
              @bridge.invoke(x_fetch_j_s_o_n.val, [
                @bridge.construct(@bridge.global("URL"), [
                  @bridge.get(
                    @bridge.get(
                      x_elements.val,
                      @bridge.text(@bridge.value("draft-download")),
                    ),
                    "href",
                  ),
                  x_fresh_base,
                ]),
              ])
            })
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_second, "selections"),
                  @bridge.text(@bridge.value(0)),
                ),
                "note",
              ),
              @bridge.value("Newer edit must survive"),
            ])
            |> ignore
            ({
              x_hold_save = @bridge.value(true)
              x_hold_save
            })
            |> ignore
            let x_saving : @bridge.V = @bridge.call(
              @bridge.get(
                x_elements.val,
                @bridge.text(@bridge.value("save-draft")),
              ),
              "fire",
              [@bridge.value("click")],
            )
            while @bridge.truth(@bridge.value(!@bridge.truth(x_release_save))) {
              @bridge.wait(() => {
                @bridge.construct(@bridge.global("Promise"), [
                  @bridge.value((x_r : @bridge.V) => {
                    @bridge.invoke(@bridge.global("setTimeout"), [
                      x_r,
                      @bridge.value(5),
                    ])
                  }),
                ])
              })
              |> ignore
            }
            @bridge.wait(() => {
              @bridge.invoke(x_input.val, [
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Curator note"),
                ]),
                @bridge.value("Changed while saving"),
              ])
            })
            |> ignore
            @bridge.invoke(x_release_save, []) |> ignore
            @bridge.wait(() => x_saving) |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("draft-download")),
                ),
                "hidden",
              ),
              @bridge.value(true),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Curator note"),
                ]),
                "value",
              ),
              @bridge.value("Changed while saving"),
            ])
            |> ignore
            ({
              x_hold_save = @bridge.value(false)
              x_hold_save
            })
            |> ignore
            @bridge.invoke(x_file, [x_saved]) |> ignore
            @bridge.wait(() => {
              @bridge.call(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("open-draft")),
                ),
                "fire",
                [@bridge.value("click")],
              )
            })
            |> ignore
            @bridge.invoke(x_file, [x_saved]) |> ignore
            @bridge.wait(() => {
              @bridge.call(
                @bridge.get(
                  x_elements.val,
                  @bridge.text(@bridge.value("open-draft")),
                ),
                "fire",
                [@bridge.value("click")],
              )
            })
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_elements.val, "selections"),
                  "children",
                ),
                "length",
              ),
              @bridge.value(2),
            ])
            |> ignore
            @bridge.call(x_assert, "equal", [
              @bridge.get(
                @bridge.invoke(x_field.val, [
                  @bridge.get(
                    @bridge.get(
                      @bridge.get(x_elements.val, "selections"),
                      "children",
                    ),
                    @bridge.text(@bridge.value(0)),
                  ),
                  @bridge.value("Item key"),
                ]),
                "value",
              ),
              @bridge.value(""),
            ])
            |> ignore
            @bridge.call(@bridge.global("console"), "log", [
              @bridge.value(
                "PASS production DOM fresh controller draft save/download/reopen, blank edits, identity failures, fresh consent, native pending bundle, failed and racing opens",
              ),
            ])
            |> ignore
            return @bridge.missing
          }
          @bridge.wait(() => {
            @bridge.call(@bridge.get(x_elements.val, "preview"), "fire", [
              @bridge.value("click"),
            ])
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
            @bridge.value(false),
          ])
          |> ignore
          @bridge.call(x_assert, "match", [
            @bridge.get(@bridge.get(x_elements.val, "status"), "textContent"),
            @bridge.construct(@bridge.global("RegExp"), [
              @bridge.value("pending"),
              @bridge.value(""),
            ]),
          ])
          |> ignore
          let mut x_downloaded : @bridge.V = @bridge.wait(() => {
            @bridge.invoke(x_fetch_j_s_o_n.val, [
              @bridge.construct(@bridge.global("URL"), [
                @bridge.get(@bridge.get(x_elements.val, "download"), "href"),
                x_base,
              ]),
            ])
          })
          @bridge.call(x_assert, "equal", [
            @bridge.get(
              @bridge.get(x_downloaded, "decision_receipts"),
              "length",
            ),
            @bridge.value(0),
          ])
          |> ignore
          @bridge.call(x_assert, "match", [
            @bridge.get(
              @bridge.call(@bridge.get(x_downloaded, "entries"), "at", [
                @bridge.value(-@bridge.number(@bridge.value(2))),
              ]),
              "body",
            ),
            @bridge.construct(@bridge.global("RegExp"), [
              @bridge.value("Rollback"),
              @bridge.value(""),
            ]),
          ])
          |> ignore
          @bridge.call(x_assert, "match", [
            @bridge.get(
              @bridge.call(@bridge.get(x_downloaded, "entries"), "at", [
                @bridge.value(-@bridge.number(@bridge.value(1))),
              ]),
              "body",
            ),
            @bridge.construct(@bridge.global("RegExp"), [
              @bridge.value("UNSELECTED BODY"),
              @bridge.value(""),
            ]),
          ])
          |> ignore
          @bridge.wait(() => {
            @bridge.invoke(x_input.val, [
              @bridge.invoke(x_field.val, [
                @bridge.get(
                  @bridge.get(
                    @bridge.get(x_elements.val, "selections"),
                    "children",
                  ),
                  @bridge.text(@bridge.value(0)),
                ),
                @bridge.value("Curator note"),
              ]),
              @bridge.value("Changed note"),
            ])
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
            @bridge.value(true),
          ])
          |> ignore
          @bridge.wait(() => {
            @bridge.call(
              @bridge.invoke(x_button.val, [
                @bridge.get(
                  @bridge.get(
                    @bridge.get(x_elements.val, "selections"),
                    "children",
                  ),
                  @bridge.text(@bridge.value(0)),
                ),
                @bridge.value("Remove decision request"),
              ]),
              "fire",
              [@bridge.value("click")],
            )
          })
          |> ignore
          @bridge.wait(() => {
            @bridge.call(@bridge.get(x_elements.val, "preview"), "fire", [
              @bridge.value("click"),
            ])
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
            @bridge.value(true),
          ])
          |> ignore
          @bridge.call(x_assert, "match", [
            @bridge.get(@bridge.get(x_elements.val, "status"), "textContent"),
            @bridge.construct(@bridge.global("RegExp"), [
              @bridge.value("objection requires"),
              @bridge.value(""),
            ]),
          ])
          |> ignore
          @bridge.wait(() => {
            @bridge.invoke(x_fill.val, [
              @bridge.get(
                @bridge.get(
                  @bridge.get(x_elements.val, "selections"),
                  "children",
                ),
                @bridge.text(@bridge.value(0)),
              ),
              @bridge.value("attachment"),
            ])
          })
          |> ignore
          ({
            x_delay = @bridge.value(true)
            x_delay
          })
          |> ignore
          let x_pending : @bridge.V = @bridge.call(
            @bridge.get(x_elements.val, "preview"),
            "fire",
            [@bridge.value("click")],
          )
          while @bridge.truth(@bridge.value(!@bridge.truth(x_release))) {
            @bridge.wait(() => {
              @bridge.construct(@bridge.global("Promise"), [
                @bridge.value((x_r : @bridge.V) => {
                  @bridge.invoke(@bridge.global("setTimeout"), [
                    x_r,
                    @bridge.value(5),
                  ])
                }),
              ])
            })
            |> ignore
          }
          @bridge.wait(() => {
            @bridge.invoke(x_input.val, [
              @bridge.invoke(x_field.val, [
                @bridge.get(
                  @bridge.get(
                    @bridge.get(x_elements.val, "selections"),
                    "children",
                  ),
                  @bridge.text(@bridge.value(0)),
                ),
                @bridge.value("Curator note"),
              ]),
              @bridge.value("Changed while composing"),
            ])
          })
          |> ignore
          @bridge.invoke(x_release, []) |> ignore
          @bridge.wait(() => x_pending) |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
            @bridge.value(true),
          ])
          |> ignore
          ({
            x_delay = @bridge.value(false)
            x_delay
          })
          |> ignore
          @bridge.wait(() => {
            @bridge.call(
              @bridge.invoke(x_button.val, [
                @bridge.get(
                  @bridge.get(
                    @bridge.get(x_elements.val, "selections"),
                    "children",
                  ),
                  @bridge.text(@bridge.value(0)),
                ),
                @bridge.value("Remove item"),
              ]),
              "fire",
              [@bridge.value("click")],
            )
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(
              @bridge.get(@bridge.get(x_elements.val, "selections"), "children"),
              "length",
            ),
            @bridge.value(1),
          ])
          |> ignore
          @bridge.wait(() => {
            @bridge.call(@bridge.get(x_elements.val, "preview"), "fire", [
              @bridge.value("click"),
            ])
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(@bridge.get(x_elements.val, "download"), "hidden"),
            @bridge.value(false),
          ])
          |> ignore
          ({
            x_downloaded = @bridge.wait(() => {
              @bridge.invoke(x_fetch_j_s_o_n.val, [
                @bridge.construct(@bridge.global("URL"), [
                  @bridge.get(@bridge.get(x_elements.val, "download"), "href"),
                  x_base,
                ]),
              ])
            })
            x_downloaded
          })
          |> ignore
          @bridge.call(x_assert, "equal", [
            @bridge.get(@bridge.get(x_downloaded, "entries"), "length"),
            @bridge.value(2),
          ])
          |> ignore
          @bridge.call(@bridge.global("console"), "log", [
            @bridge.value(
              "PASS production DOM add/edit/reorder/remove, named requests, mixed selection, exact native download, errors and stale-response invalidation",
            ),
          ])
          |> ignore
          @bridge.missing
        })
      }),
      [],
    ),
    "catch",
    [
      @bridge.value((x_error : @bridge.V) => {
        @bridge.call(@bridge.global("console"), "error", [x_error]) |> ignore
        @bridge.put(@bridge.global("process"), "exitCode", @bridge.value(1))
        |> ignore
        @bridge.missing
      }),
    ],
  )
  |> ignore
}
