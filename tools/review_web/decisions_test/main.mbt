///|
/// Exercise the compiled review controller with minimal DOM doubles.
fn main {
  let loader = @bridge.loader(
    @bridge.text(
      @bridge.get(@bridge.get(@bridge.global("process"), "argv"), "1"),
    ),
  )
  let x_vm : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_html : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_checks : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_decode : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_harness : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_check : Ref[@bridge.V] = Ref(@bridge.missing)
  x_decode.val = @bridge.value((x_value : @bridge.V) => {
    return @bridge.call(x_value, "replace", [
      @bridge.construct(@bridge.global("RegExp"), [
        @bridge.value("&(#x[0-9a-f]+|#\\d+|amp|lt|gt|quot|apos);"),
        @bridge.value("gi"),
      ]),
      @bridge.value((_ : @bridge.V, x_entity : @bridge.V) => {
        if @bridge.truth(
            @bridge.value(
              @bridge.equal(
                @bridge.get(x_entity, @bridge.text(@bridge.value(0))),
                @bridge.value("#"),
              ),
            ),
          ) {
          @bridge.call(@bridge.global("String"), "fromCodePoint", [
            if @bridge.truth(
                @bridge.value(
                  @bridge.equal(
                    @bridge.call(
                      @bridge.get(x_entity, @bridge.text(@bridge.value(1))),
                      "toLowerCase",
                      [],
                    ),
                    @bridge.value("x"),
                  ),
                ),
              ) {
              @bridge.invoke(@bridge.global("parseInt"), [
                @bridge.call(x_entity, "slice", [@bridge.value(2)]),
                @bridge.value(16),
              ])
            } else {
              @bridge.value(
                @bridge.number(
                  @bridge.call(x_entity, "slice", [@bridge.value(1)]),
                ),
              )
            },
          ])
        } else {
          @bridge.get(
            @bridge.object([
              ("amp", @bridge.value("&")),
              ("lt", @bridge.value("<")),
              ("gt", @bridge.value(">")),
              ("quot", @bridge.value("\"")),
              ("apos", @bridge.value("'")),
            ]),
            @bridge.text(x_entity),
          )
        }
      }),
    ])
  })
  x_harness.val = @bridge.value((arg_0 : @bridge.V) => {
    let x_markup : @bridge.V = @bridge.defaulted(arg_0, () => x_html.val)
    let x_requested : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_element : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_document : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_d : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_click : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_set : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_fill : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_save : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_load : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_deferred : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_resolve_choice : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_preview : Ref[@bridge.V] = Ref(@bridge.missing)
    x_fill.val = @bridge.value((arg_0 : @bridge.V, arg_1 : @bridge.V) => {
      let x_i : @bridge.V = @bridge.defaulted(arg_0, () => @bridge.value(0))
      let x_outcome : @bridge.V = @bridge.defaulted(arg_1, () => {
        @bridge.value("defer")
      })
      @bridge.promise(() => {
        @bridge.wait(() => {
          @bridge.invoke(x_set.val, [x_i, @bridge.value("outcome"), x_outcome])
        })
        |> ignore
        @bridge.wait(() => {
          @bridge.invoke(x_set.val, [
            x_i,
            @bridge.value("rationale"),
            @bridge.value("  Retain rollback objection.\nCafé ✓  "),
          ])
        })
        |> ignore
        @bridge.wait(() => {
          @bridge.invoke(x_set.val, [
            x_i,
            @bridge.value("receipt_id"),
            @bridge.add(@bridge.value("draft-"), x_i),
          ])
        })
        |> ignore
        @bridge.wait(() => {
          @bridge.invoke(x_set.val, [
            x_i,
            @bridge.value("decided_at"),
            @bridge.value("2026-10-12T17:00:00Z"),
          ])
        })
        |> ignore
        @bridge.wait(() => {
          @bridge.invoke(x_set.val, [
            x_i,
            @bridge.value("evidence_refs"),
            @bridge.value("release/checks.txt\nnotes/café.md"),
          ])
        })
        |> ignore
        @bridge.missing
      })
    })
    x_save.val = @bridge.value(() => {
      @bridge.invoke(x_click.val, [@bridge.value("save")]) |> ignore
      return @bridge.get(
        @bridge.call(x_requested.val, "at", [
          @bridge.value(-@bridge.number(@bridge.value(1))),
        ]),
        "text",
      )
    })
    x_load.val = @bridge.value((x_text : @bridge.V, arg_1 : @bridge.V) => {
      let x_control : @bridge.V = @bridge.defaulted(arg_1, () => {
        @bridge.value("reopen")
      })
      @bridge.promise(() => {
        @bridge.put(
          @bridge.invoke(x_d.val, [x_control]),
          "files",
          @bridge.list([
            @bridge.construct(@bridge.global("File"), [
              @bridge.list([x_text]),
              @bridge.value("draft.json"),
              @bridge.object([("type", @bridge.value("application/json"))]),
            ]),
          ]),
        )
        |> ignore
        @bridge.wait(() => {
          @bridge.call(@bridge.invoke(x_d.val, [x_control]), "fire", [
            @bridge.value("change"),
          ])
        })
        |> ignore
        @bridge.missing
      })
    })
    x_deferred.val = @bridge.value((arg_0 : @bridge.V) => {
      let x_control : @bridge.V = @bridge.defaulted(arg_0, () => {
        @bridge.value("reopen")
      })
      let mut x_resolve : @bridge.V = @bridge.missing
      let mut x_reject : @bridge.V = @bridge.missing
      let x_promise : @bridge.V = @bridge.construct(@bridge.global("Promise"), [
        @bridge.value((x_r : @bridge.V, x_j : @bridge.V) => {
          ({
            x_resolve = x_r
            x_resolve
          })
          |> ignore
          ({
            x_reject = x_j
            x_reject
          })
          |> ignore
          @bridge.missing
        }),
      ])
      @bridge.put(
        @bridge.invoke(x_d.val, [x_control]),
        "files",
        @bridge.list([
          @bridge.object([
            ("size", @bridge.value(10)),
            (
              "arrayBuffer",
              @bridge.value(() => {
                @bridge.promise(() => {
                  @bridge.call(@bridge.global("Buffer"), "from", [
                    @bridge.wait(() => x_promise),
                  ])
                })
              }),
            ),
          ]),
        ]),
      )
      |> ignore
      let x_finished : @bridge.V = @bridge.call(
        @bridge.invoke(x_d.val, [x_control]),
        "fire",
        [@bridge.value("change")],
      )
      return @bridge.object([
        ("resolve", x_resolve),
        ("reject", x_reject),
        ("finished", x_finished),
      ])
    })
    x_resolve_choice.val = @bridge.value((x_i : @bridge.V, x_value : @bridge.V) => {
      @bridge.promise(() => {
        let x_n : @bridge.V = @bridge.invoke(x_d.val, [
          @bridge.add(@bridge.value("resolve-"), x_i),
        ])
        @bridge.put(x_n, "value", x_value) |> ignore
        @bridge.wait(() => @bridge.call(x_n, "fire", [@bridge.value("change")]))
        |> ignore
        @bridge.missing
      })
    })
    x_preview.val = @bridge.value(() => {
      @bridge.invoke(x_click.val, [@bridge.value("preview")]) |> ignore
      if @bridge.truth(
          @bridge.get(
            @bridge.invoke(x_d.val, [@bridge.value("export")]),
            "disabled",
          ),
        ) {
        return @bridge.null_value
      }
      return @bridge.call(@bridge.global("JSON"), "parse", [
        @bridge.call(
          @bridge.call(
            @bridge.call(
              @bridge.get(
                @bridge.invoke(x_d.val, [@bridge.value("preview-text")]),
                "textContent",
              ),
              "split",
              [@bridge.value("\n")],
            ),
            "slice",
            [@bridge.value(1)],
          ),
          "join",
          [@bridge.value("\n")],
        ),
      ])
    })
    let x_all : @bridge.V = @bridge.list([])
    let x_events : @bridge.V = @bridge.construct(@bridge.global("Map"), [])
    let x_urls : @bridge.V = @bridge.construct(@bridge.global("Map"), [])
    x_requested.val = @bridge.list([])
    let x_timers : @bridge.V = @bridge.list([])
    let mut x_failure : @bridge.V = @bridge.value("")
    x_element.val = @bridge.factory(arguments => {
      let instance_900 = @bridge.call(@bridge.global("Object"), "create", [
        @bridge.get(@bridge.global("Object"), "prototype"),
      ])
      @bridge.call(@bridge.global("Object"), "defineProperty", [
        instance_900,
        @bridge.value("value"),
        @bridge.object([
          (
            "get",
            @bridge.value(() => { return @bridge.get(instance_900, "_value") }),
          ),
          (
            "set",
            @bridge.value((x_value : @bridge.V) => {
              @bridge.put(
                instance_900,
                "_value",
                @bridge.invoke(@bridge.global("String"), [x_value]),
              )
              |> ignore
              if @bridge.truth(
                  @bridge.and_then(
                    @bridge.value(
                      @bridge.equal(
                        @bridge.get(instance_900, "type"),
                        @bridge.value("file"),
                      ),
                    ),
                    () => {
                      @bridge.value(@bridge.equal(x_value, @bridge.value("")))
                    },
                  ),
                ) {
                @bridge.put(instance_900, "files", @bridge.list([])) |> ignore
              }
              @bridge.missing
            }),
          ),
        ]),
      ])
      |> ignore
      @bridge.call(@bridge.global("Object"), "defineProperty", [
        instance_900,
        @bridge.value("textContent"),
        @bridge.object([
          (
            "get",
            @bridge.value(() => {
              return @bridge.add(
                @bridge.get(instance_900, "_text"),
                @bridge.call(
                  @bridge.call(@bridge.get(instance_900, "children"), "map", [
                    @bridge.value((x_c : @bridge.V) => {
                      @bridge.get(x_c, "textContent")
                    }),
                  ]),
                  "join",
                  [@bridge.value("")],
                ),
              )
            }),
          ),
          (
            "set",
            @bridge.value((x_value : @bridge.V) => {
              @bridge.put(
                instance_900,
                "_text",
                @bridge.invoke(@bridge.global("String"), [x_value]),
              )
              |> ignore
              @bridge.call(@bridge.get(instance_900, "children"), "forEach", [
                @bridge.value((x_c : @bridge.V) => {
                  @bridge.put(x_c, "parentNode", @bridge.null_value)
                }),
              ])
              |> ignore
              @bridge.put(instance_900, "children", @bridge.list([])) |> ignore
              @bridge.missing
            }),
          ),
        ]),
      ])
      |> ignore
      @bridge.put(
        instance_900,
        "append",
        @bridge.variadic(
          @bridge.value((x_nodes : @bridge.V) => {
            for item_1572 in @bridge.entries(x_nodes) {
              let x_node : @bridge.V = item_1572
              @bridge.call(x_node, "remove", []) |> ignore
              @bridge.put(x_node, "parentNode", instance_900) |> ignore
              @bridge.call(@bridge.get(instance_900, "children"), "push", [
                x_node,
              ])
              |> ignore
            }
            @bridge.missing
          }),
        ),
      )
      |> ignore
      @bridge.put(
        instance_900,
        "replaceChildren",
        @bridge.variadic(
          @bridge.value((x_nodes : @bridge.V) => {
            @bridge.put(instance_900, "textContent", @bridge.value(""))
            |> ignore
            @bridge.call(
              instance_900,
              "append",
              @bridge.spread([
                @bridge.call(@bridge.global("Array"), "from", [x_nodes]),
              ]),
            )
            |> ignore
            @bridge.missing
          }),
        ),
      )
      |> ignore
      @bridge.put(
        instance_900,
        "remove",
        @bridge.value(() => {
          if @bridge.truth(@bridge.get(instance_900, "parentNode")) {
            @bridge.call(
              @bridge.get(@bridge.get(instance_900, "parentNode"), "children"),
              "splice",
              [
                @bridge.call(
                  @bridge.get(
                    @bridge.get(instance_900, "parentNode"),
                    "children",
                  ),
                  "indexOf",
                  [instance_900],
                ),
                @bridge.value(1),
              ],
            )
            |> ignore
            @bridge.put(instance_900, "parentNode", @bridge.null_value)
            |> ignore
          }
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_900,
        "addEventListener",
        @bridge.value((x_type : @bridge.V, x_fn : @bridge.V) => {
          @bridge.call(
            @bridge.put(
              @bridge.get(instance_900, "listeners"),
              @bridge.text(x_type),
              @bridge.alternative(
                @bridge.get(
                  @bridge.get(instance_900, "listeners"),
                  @bridge.text(x_type),
                ),
                () => @bridge.list([]),
              ),
            ),
            "push",
            [x_fn],
          )
          |> ignore
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_900,
        "fire",
        @bridge.value((x_type : @bridge.V) => {
          @bridge.promise(() => {
            for
              item_1989 in @bridge.entries(
                @bridge.alternative(
                  @bridge.get(
                    @bridge.get(instance_900, "listeners"),
                    @bridge.text(x_type),
                  ),
                  () => @bridge.list([]),
                ),
              ) {
              let x_fn : @bridge.V = item_1989
              @bridge.wait(() => {
                @bridge.invoke(x_fn, [
                  @bridge.object([
                    ("target", instance_900),
                    ("preventDefault", @bridge.value(() => @bridge.missing)),
                  ]),
                ])
              })
              |> ignore
            }
            @bridge.missing
          })
        }),
      )
      |> ignore
      @bridge.put(
        instance_900,
        "click",
        @bridge.value(() => {
          if @bridge.truth(@bridge.get(instance_900, "disabled")) {
            return @bridge.missing
          }
          if @bridge.truth(
              @bridge.and_then(
                @bridge.value(
                  @bridge.equal(
                    @bridge.get(instance_900, "tagName"),
                    @bridge.value("A"),
                  ),
                ),
                () => @bridge.get(instance_900, "download"),
              ),
            ) {
            if @bridge.truth(
                @bridge.value(@bridge.equal(x_failure, @bridge.value("click"))),
              ) {
              return @bridge.throw_error(
                @bridge.invoke(@bridge.global("Error"), [
                  @bridge.value("download interrupted"),
                ]),
              )
            }
            @bridge.call(x_requested.val, "push", [
              @bridge.object([
                ("name", @bridge.get(instance_900, "download")),
                (
                  "text",
                  @bridge.call(x_urls, "get", [
                    @bridge.get(instance_900, "href"),
                  ]),
                ),
              ]),
            ])
            |> ignore
          } else {
            for
              item_2302 in @bridge.entries(
                @bridge.alternative(
                  @bridge.get(@bridge.get(instance_900, "listeners"), "click"),
                  () => @bridge.list([]),
                ),
              ) {
              let x_fn : @bridge.V = item_2302
              @bridge.invoke(x_fn, [@bridge.object([("target", instance_900)])])
              |> ignore
            }
          }
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_900,
        "focus",
        @bridge.value(() => {
          @bridge.put(x_document.val, "activeElement", instance_900) |> ignore
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_900,
        "setAttribute",
        @bridge.value((x_key : @bridge.V, x_value : @bridge.V) => {
          @bridge.put(
            @bridge.get(instance_900, "attributes"),
            @bridge.text(x_key),
            x_value,
          )
          |> ignore
          if @bridge.truth(
              @bridge.call(
                @bridge.list([
                  @bridge.value("id"),
                  @bridge.value("href"),
                  @bridge.value("type"),
                  @bridge.value("value"),
                ]),
                "includes",
                [x_key],
              ),
            ) {
            @bridge.put(instance_900, @bridge.text(x_key), x_value) |> ignore
          }
          if @bridge.truth(
              @bridge.value(@bridge.equal(x_key, @bridge.value("hidden"))),
            ) {
            @bridge.put(instance_900, "hidden", @bridge.value(true)) |> ignore
          }
          if @bridge.truth(
              @bridge.value(@bridge.equal(x_key, @bridge.value("disabled"))),
            ) {
            @bridge.put(instance_900, "disabled", @bridge.value(true)) |> ignore
          }
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_900,
        "connected",
        @bridge.value(() => {
          return @bridge.alternative(
            @bridge.value(
              @bridge.equal(instance_900, @bridge.get(x_document.val, "body")),
            ),
            () => {
              @bridge.value(
                !@bridge.truth(
                  @bridge.value(
                    !@bridge.truth(
                      @bridge.and_then(
                        @bridge.get(instance_900, "parentNode"),
                        () => {
                          @bridge.call(
                            @bridge.get(instance_900, "parentNode"),
                            "connected",
                            [],
                          )
                        },
                      ),
                    ),
                  ),
                ),
              )
            },
          )
        }),
      )
      |> ignore
      @bridge.invoke(
        @bridge.value((x_tag : @bridge.V) => {
          @bridge.put(
            instance_900,
            "tagName",
            @bridge.call(x_tag, "toUpperCase", []),
          )
          |> ignore
          @bridge.put(instance_900, "children", @bridge.list([])) |> ignore
          @bridge.put(instance_900, "parentNode", @bridge.null_value) |> ignore
          @bridge.put(instance_900, "attributes", @bridge.object([])) |> ignore
          @bridge.put(instance_900, "listeners", @bridge.object([])) |> ignore
          @bridge.put(instance_900, "_value", @bridge.value("")) |> ignore
          @bridge.put(instance_900, "files", @bridge.list([])) |> ignore
          @bridge.put(instance_900, "disabled", @bridge.value(false)) |> ignore
          @bridge.put(instance_900, "hidden", @bridge.value(false)) |> ignore
          @bridge.put(instance_900, "_text", @bridge.value("")) |> ignore
          @bridge.call(x_all, "push", [instance_900]) |> ignore
          @bridge.missing
        }),
        arguments,
      )
      |> ignore
      instance_900
    })
    x_document.val = @bridge.object([
      (
        "createElement",
        @bridge.value((x_tag : @bridge.V) => {
          @bridge.construct(x_element.val, [x_tag])
        }),
      ),
      (
        "getElementById",
        @bridge.value((x_id : @bridge.V) => {
          @bridge.call(x_all, "find", [
            @bridge.value((x_n : @bridge.V) => {
              @bridge.and_then(
                @bridge.value(@bridge.equal(@bridge.get(x_n, "id"), x_id)),
                () => @bridge.call(x_n, "connected", []),
              )
            }),
          ])
        }),
      ),
      ("activeElement", @bridge.null_value),
    ])
    let x_script : @bridge.V = @bridge.get(
      @bridge.call(x_markup, "match", [
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("<script>([\\s\\S]*)<\\/script>"),
          @bridge.value(""),
        ]),
      ]),
      @bridge.text(@bridge.value(1)),
    )
    let x_shell : @bridge.V = @bridge.call(x_markup, "replace", [
      @bridge.construct(@bridge.global("RegExp"), [
        @bridge.value("<script>[\\s\\S]*<\\/script>"),
        @bridge.value(""),
      ]),
      @bridge.value(""),
    ])
    let x_stack : @bridge.V = @bridge.list([])
    for
      item_3035 in @bridge.entries(
        @bridge.call(x_shell, "match", [
          @bridge.construct(@bridge.global("RegExp"), [
            @bridge.value("<![^>]*>|<[^>]+>|[^<]+"),
            @bridge.value("g"),
          ]),
        ]),
      ) {
      let x_token : @bridge.V = item_3035
      if @bridge.truth(
          @bridge.call(x_token, "startsWith", [@bridge.value("<!")]),
        ) {
        continue
      }
      if @bridge.truth(
          @bridge.call(x_token, "startsWith", [@bridge.value("</")]),
        ) {
        @bridge.call(x_stack, "pop", []) |> ignore
        continue
      }
      if @bridge.truth(
          @bridge.call(x_token, "startsWith", [@bridge.value("<")]),
        ) {
        let x_tag : @bridge.V = @bridge.get(
          @bridge.call(x_token, "match", [
            @bridge.construct(@bridge.global("RegExp"), [
              @bridge.value("^<([\\w-]+)"),
              @bridge.value(""),
            ]),
          ]),
          @bridge.text(@bridge.value(1)),
        )
        let x_node : @bridge.V = @bridge.construct(x_element.val, [x_tag])
        for
          item_3310 in @bridge.entries(
            @bridge.call(
              @bridge.call(x_token, "slice", [
                @bridge.add(@bridge.get(x_tag, "length"), @bridge.value(1)),
                @bridge.value(-@bridge.number(@bridge.value(1))),
              ]),
              "matchAll",
              [
                @bridge.construct(@bridge.global("RegExp"), [
                  @bridge.value("([\\w-]+)(?:=\"([^\"]*)\")?"),
                  @bridge.value("g"),
                ]),
              ],
            ),
          ) {
          let group_3321 : @bridge.V = item_3310
          let x_name : @bridge.V = @bridge.get(group_3321, "1")
          let x_value : @bridge.V = @bridge.get(group_3321, "2")
          @bridge.call(x_node, "setAttribute", [
            x_name,
            @bridge.invoke(x_decode.val, [
              @bridge.alternative(x_value, () => @bridge.value("")),
            ]),
          ])
          |> ignore
        }
        if @bridge.truth(@bridge.get(x_stack, "length")) {
          @bridge.call(
            @bridge.call(x_stack, "at", [
              @bridge.value(-@bridge.number(@bridge.value(1))),
            ]),
            "append",
            [x_node],
          )
          |> ignore
        }
        if @bridge.truth(
            @bridge.value(@bridge.equal(x_tag, @bridge.value("body"))),
          ) {
          @bridge.put(x_document.val, "body", x_node) |> ignore
        }
        if @bridge.truth(
            @bridge.value(
              !@bridge.truth(
                @bridge.call(
                  @bridge.list([
                    @bridge.value("meta"),
                    @bridge.value("input"),
                    @bridge.value("br"),
                    @bridge.value("hr"),
                  ]),
                  "includes",
                  [x_tag],
                ),
              ),
            ),
          ) {
          @bridge.call(x_stack, "push", [x_node]) |> ignore
        }
      } else if @bridge.truth(@bridge.get(x_stack, "length")) {
        @bridge.put(
          @bridge.call(x_stack, "at", [
            @bridge.value(-@bridge.number(@bridge.value(1))),
          ]),
          "_text",
          @bridge.add(
            @bridge.get(
              @bridge.call(x_stack, "at", [
                @bridge.value(-@bridge.number(@bridge.value(1))),
              ]),
              "_text",
            ),
            @bridge.invoke(x_decode.val, [x_token]),
          ),
        )
        |> ignore
      }
    }
    let x_context : @bridge.V = @bridge.call(x_vm.val, "createContext", [
      @bridge.object([
        ("AbortSignal", @bridge.global("AbortSignal")),
        ("queueMicrotask", @bridge.global("queueMicrotask")),
        ("document", x_document.val),
        (
          "window",
          @bridge.object([
            (
              "addEventListener",
              @bridge.value((x_type : @bridge.V, x_fn : @bridge.V) => {
                @bridge.call(x_events, "set", [x_type, x_fn])
              }),
            ),
          ]),
        ),
        ("TextEncoder", @bridge.global("TextEncoder")),
        ("TextDecoder", @bridge.global("TextDecoder")),
        (
          "setTimeout",
          @bridge.value((x_fn : @bridge.V) => {
            @bridge.call(x_timers, "push", [x_fn])
          }),
        ),
        (
          "Blob",
          @bridge.factory(arguments => {
            let instance_3894 = @bridge.call(
              @bridge.global("Object"),
              "create",
              [@bridge.get(@bridge.global("Object"), "prototype")],
            )
            @bridge.invoke(
              @bridge.value((x_parts : @bridge.V) => {
                if @bridge.truth(
                    @bridge.value(
                      @bridge.equal(x_failure, @bridge.value("blob")),
                    ),
                  ) {
                  return @bridge.throw_error(
                    @bridge.invoke(@bridge.global("Error"), [
                      @bridge.value("Blob unavailable"),
                    ]),
                  )
                }
                @bridge.put(
                  instance_3894,
                  "text",
                  @bridge.call(x_parts, "join", [@bridge.value("")]),
                )
                |> ignore
                @bridge.missing
              }),
              arguments,
            )
            |> ignore
            instance_3894
          }),
        ),
        (
          "URL",
          @bridge.object([
            (
              "createObjectURL",
              @bridge.value((x_blob : @bridge.V) => {
                if @bridge.truth(
                    @bridge.value(
                      @bridge.equal(x_failure, @bridge.value("url")),
                    ),
                  ) {
                  return @bridge.throw_error(
                    @bridge.invoke(@bridge.global("Error"), [
                      @bridge.value("URL unavailable"),
                    ]),
                  )
                }
                let x_id : @bridge.V = @bridge.add(
                  @bridge.value("blob:"),
                  @bridge.get(x_urls, "size"),
                )
                @bridge.call(x_urls, "set", [x_id, @bridge.get(x_blob, "text")])
                |> ignore
                return x_id
              }),
            ),
            (
              "revokeObjectURL",
              @bridge.value((x_id : @bridge.V) => {
                @bridge.call(x_urls, "delete", [x_id])
              }),
            ),
          ]),
        ),
      ]),
    ])
    @bridge.call(x_vm.val, "runInContext", [
      x_script,
      x_context,
      @bridge.object([("timeout", @bridge.value(1000))]),
    ])
    |> ignore
    x_d.val = @bridge.get(x_document.val, "getElementById")
    x_click.val = @bridge.value((x_id : @bridge.V) => {
      @bridge.call(@bridge.invoke(x_d.val, [x_id]), "click", [])
    })
    x_set.val = @bridge.value((
      x_i : @bridge.V,
      x_key : @bridge.V,
      x_value : @bridge.V,
    ) => {
      @bridge.promise(() => {
        let x_n : @bridge.V = @bridge.invoke(x_d.val, [
          @bridge.add(
            @bridge.add(
              @bridge.add(@bridge.value("choice-"), x_i),
              @bridge.value("-"),
            ),
            x_key,
          ),
        ])
        @bridge.put(x_n, "value", x_value) |> ignore
        @bridge.wait(() => {
          @bridge.call(x_n, "fire", [
            if @bridge.truth(
                @bridge.value(@bridge.equal(x_key, @bridge.value("outcome"))),
              ) {
              @bridge.value("change")
            } else {
              @bridge.value("input")
            },
          ])
        })
        |> ignore
        @bridge.missing
      })
    })
    return @bridge.object([
      ("$", x_d.val),
      ("click", x_click.val),
      ("set", x_set.val),
      ("fill", x_fill.val),
      ("save", x_save.val),
      ("load", x_load.val),
      ("deferred", x_deferred.val),
      ("resolveChoice", x_resolve_choice.val),
      ("preview", x_preview.val),
      ("requested", x_requested.val),
      ("urls", x_urls),
      ("timers", x_timers),
      ("document", x_document.val),
      (
        "failure",
        @bridge.value((x_value : @bridge.V) => {
          x_failure = x_value
          x_failure
        }),
      ),
      (
        "unload",
        @bridge.value(() => {
          let mut x_prevented : @bridge.V = @bridge.value(false)
          @bridge.invoke(
            @bridge.call(x_events, "get", [@bridge.value("beforeunload")]),
            [
              @bridge.object([
                (
                  "preventDefault",
                  @bridge.value(() => {
                    ({
                      x_prevented = @bridge.value(true)
                      x_prevented
                    })
                    |> ignore
                    @bridge.missing
                  }),
                ),
              ]),
            ],
          )
          |> ignore
          return x_prevented
        }),
      ),
    ])
  })
  x_check.val = @bridge.value((x_name : @bridge.V, x_fn : @bridge.V) => {
    @bridge.promise(() => {
      @bridge.wait(() => @bridge.invoke(x_fn, [])) |> ignore
      ({
        let prior = x_checks.val
        ({
          x_checks.val = @bridge.add(x_checks.val, @bridge.value(1))
          x_checks.val
        })
        |> ignore
        prior
      })
      |> ignore
      @bridge.call(@bridge.global("console"), "log", [
        @bridge.add(@bridge.value("PASS "), x_name),
      ])
      |> ignore
      @bridge.missing
    })
  })
  let x_assert : @bridge.V = @bridge.invoke(loader, [
    @bridge.value("node:assert/strict"),
  ])
  let x_fs : @bridge.V = @bridge.invoke(loader, [@bridge.value("node:fs")])
  x_vm.val = @bridge.invoke(loader, [@bridge.value("node:vm")])
  let x_cp : @bridge.V = @bridge.invoke(loader, [
    @bridge.value("node:child_process"),
  ])
  let x_path : @bridge.V = @bridge.invoke(loader, [@bridge.value("node:path")])
  let group_339 : @bridge.V = @bridge.call(
    @bridge.get(@bridge.global("process"), "argv"),
    "slice",
    [@bridge.value(2)],
  )
  let x_html_path : @bridge.V = @bridge.get(group_339, "0")
  let x_decider : @bridge.V = @bridge.get(group_339, "1")
  let x_bundle : @bridge.V = @bridge.get(group_339, "2")
  let x_source : @bridge.V = @bridge.get(group_339, "3")
  let x_out : @bridge.V = @bridge.get(group_339, "4")
  x_html.val = @bridge.call(x_fs, "readFileSync", [
    x_html_path,
    @bridge.value("utf8"),
  ])
  x_checks.val = @bridge.value(0)
  @bridge.call(
    @bridge.invoke(
      @bridge.value(() => {
        @bridge.promise(() => {
          let x_left_draft : Ref[@bridge.V] = Ref(@bridge.missing)
          let x_first_draft : Ref[@bridge.V] = Ref(@bridge.missing)
          x_first_draft.val = @bridge.value(() => {
            @bridge.promise(() => {
              let x_host : @bridge.V = @bridge.invoke(x_harness.val, [])
              @bridge.wait(() => {
                @bridge.call(x_host, "load", [x_left_draft.val])
              })
              |> ignore
              @bridge.call(x_host, "click", [@bridge.value("replace")])
              |> ignore
              return x_host
            })
          })
          let x_h : @bridge.V = @bridge.invoke(x_harness.val, [])
          let mut x_saved : @bridge.V = @bridge.missing
          let mut x_form : @bridge.V = @bridge.missing
          @bridge.wait(() => {
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "blank choices, protected context, native request links and no default approval",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.get(
                        @bridge.call(x_h, "$", [@bridge.value("choice-list")]),
                        "children",
                      ),
                      "length",
                    ),
                    @bridge.value(2),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("choice-0-outcome")]),
                      "value",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("export")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_h, "unload", []),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_h, "preview", []),
                    @bridge.null_value,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("No explicit choices"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "ok", [
                    @bridge.call(x_h, "$", [@bridge.value("entry-1")]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "ok", [
                    @bridge.call(x_h, "$", [@bridge.value("source")]),
                  ])
                  |> ignore
                  let x_link : @bridge.V = @bridge.get(
                    @bridge.get(
                      @bridge.get(
                        @bridge.get(
                          @bridge.call(x_h, "$", [@bridge.value("choice-list")]),
                          "children",
                        ),
                        @bridge.text(@bridge.value(0)),
                      ),
                      "children",
                    ),
                    @bridge.text(@bridge.value(1)),
                  )
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(x_link, "href"),
                    @bridge.value("#entry-0"),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("discussion")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("rollback owner"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ])
          })
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "unfinished choices save losslessly and cannot preview or export",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  @bridge.wait(() => {
                    @bridge.call(x_h, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("  unfinished\nCafé  "),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_h, "unload", []),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_h, "preview", []),
                    @bridge.null_value,
                  ])
                  |> ignore
                  ({
                    x_saved = @bridge.call(x_h, "save", [])
                    x_saved
                  })
                  |> ignore
                  let x_draft : @bridge.V = @bridge.call(
                    @bridge.global("JSON"),
                    "parse",
                    [x_saved],
                  )
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(x_draft, "format"),
                    @bridge.value("moonchat.unverified-decision-draft.v1"),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.get(
                        @bridge.get(@bridge.get(x_draft, "form"), "choices"),
                        @bridge.text(@bridge.value(0)),
                      ),
                      "rationale",
                    ),
                    @bridge.value("  unfinished\nCafé  "),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.get(
                        @bridge.get(@bridge.get(x_draft, "form"), "choices"),
                        @bridge.text(@bridge.value(0)),
                      ),
                      "outcome",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("Download requested"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_h, "unload", []),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "reopen requires explicit replacement, cancel preserves current fields, incomplete text returns",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  @bridge.wait(() => {
                    @bridge.call(x_h, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("newer"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => @bridge.call(x_h, "load", [x_saved]))
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.value("newer"),
                  ])
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("cancel")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.value("newer"),
                  ])
                  |> ignore
                  @bridge.wait(() => @bridge.call(x_h, "load", [x_saved]))
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("replace")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.value("  unfinished\nCafé  "),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("export")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_h, "unload", []),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "approve reject and defer use explicit inputs with unchanged native form schema",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  for
                    item_7795 in @bridge.entries(
                      @bridge.list([
                        @bridge.value("approve"),
                        @bridge.value("reject"),
                        @bridge.value("defer"),
                      ]),
                    ) {
                    let x_outcome : @bridge.V = item_7795
                    @bridge.wait(() => {
                      @bridge.call(x_h, "fill", [@bridge.value(0), x_outcome])
                    })
                    |> ignore
                    ({
                      x_form = @bridge.call(x_h, "preview", [])
                      x_form
                    })
                    |> ignore
                    @bridge.call(x_assert, "ok", [x_form]) |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.get(
                          @bridge.get(x_form, "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "outcome",
                      ),
                      x_outcome,
                    ])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.get(
                          @bridge.get(x_form, "choices"),
                          @bridge.text(@bridge.value(1)),
                        ),
                        "outcome",
                      ),
                      @bridge.value(""),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.get(
                          @bridge.get(x_form, "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "rationale",
                      ),
                      @bridge.value("  Retain rollback objection.\nCafé ✓  "),
                    ])
                    |> ignore
                    @bridge.call(x_h, "click", [@bridge.value("export")])
                    |> ignore
                    let x_target : @bridge.V = @bridge.call(x_path, "join", [
                      x_out,
                      @bridge.add(x_outcome, @bridge.value("-form.json")),
                    ])
                    @bridge.call(x_fs, "writeFileSync", [
                      x_target,
                      @bridge.get(
                        @bridge.call(@bridge.get(x_h, "requested"), "at", [
                          @bridge.value(-@bridge.number(@bridge.value(1))),
                        ]),
                        "text",
                      ),
                    ])
                    |> ignore
                    let x_result : @bridge.V = @bridge.call(x_cp, "spawnSync", [
                      x_decider,
                      @bridge.list([
                        @bridge.value("preview"),
                        x_target,
                        x_bundle,
                        x_source,
                      ]),
                      @bridge.object([("encoding", @bridge.value("utf8"))]),
                    ])
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(x_result, "status"),
                      @bridge.value(0),
                      @bridge.get(x_result, "stderr"),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "match", [
                      @bridge.get(x_result, "stdout"),
                      @bridge.construct(@bridge.global("RegExp"), [
                        @bridge.value("UNVERIFIED DECISION SUBMISSION"),
                        @bridge.value(""),
                      ]),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "match", [
                      @bridge.get(x_result, "stdout"),
                      @bridge.construct(@bridge.global("RegExp"), [
                        @bridge.value("not a review receipt"),
                        @bridge.value(""),
                      ]),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "match", [
                      @bridge.get(x_result, "stdout"),
                      @bridge.construct(@bridge.global("RegExp"), [
                        @bridge.value("rollback owner"),
                        @bridge.value(""),
                      ]),
                    ])
                    |> ignore
                    @bridge.call(x_fs, "writeFileSync", [
                      @bridge.call(x_path, "join", [
                        x_out,
                        @bridge.add(
                          x_outcome,
                          @bridge.value("-native-preview.txt"),
                        ),
                      ]),
                      @bridge.get(x_result, "stdout"),
                    ])
                    |> ignore
                  }
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "any field edit invalidates previously previewed export; repeat preview/export is stable",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_old : @bridge.V = @bridge.get(
                    @bridge.get(x_h, "requested"),
                    "length",
                  )
                  @bridge.wait(() => {
                    @bridge.call(x_h, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("Changed reason"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("export")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(@bridge.get(x_h, "requested"), "length"),
                    x_old,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("preview-text")]),
                      "textContent",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.call(x_h, "preview", []) |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("export")])
                  |> ignore
                  let x_once : @bridge.V = @bridge.get(
                    @bridge.call(@bridge.get(x_h, "requested"), "at", [
                      @bridge.value(-@bridge.number(@bridge.value(1))),
                    ]),
                    "text",
                  )
                  @bridge.call(x_h, "preview", []) |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("export")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(@bridge.get(x_h, "requested"), "at", [
                        @bridge.value(-@bridge.number(@bridge.value(1))),
                      ]),
                      "text",
                    ),
                    x_once,
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "validation blocks missing text, unsafe IDs, impossible dates, invalid outcomes and evidence paths",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_cases : @bridge.V = @bridge.list([
                    @bridge.list([
                      @bridge.value("rationale"),
                      @bridge.value("   "),
                    ]),
                    @bridge.list([
                      @bridge.value("receipt_id"),
                      @bridge.value("../evil"),
                    ]),
                    @bridge.list([
                      @bridge.value("decided_at"),
                      @bridge.value("2026-02-30T12:00:00Z"),
                    ]),
                    @bridge.list([
                      @bridge.value("decided_at"),
                      @bridge.value("2026-10-12T17:00:00+00:00"),
                    ]),
                    @bridge.list([
                      @bridge.value("outcome"),
                      @bridge.value("accepted"),
                    ]),
                    @bridge.list([
                      @bridge.value("evidence_refs"),
                      @bridge.value("../secret"),
                    ]),
                    @bridge.list([
                      @bridge.value("evidence_refs"),
                      @bridge.value("https://host/a"),
                    ]),
                    @bridge.list([
                      @bridge.value("evidence_refs"),
                      @bridge.value("a\n"),
                    ]),
                    @bridge.list([
                      @bridge.value("evidence_refs"),
                      @bridge.value("C:\\secret"),
                    ]),
                  ])
                  for item_9489 in @bridge.entries(x_cases) {
                    let group_9500 : @bridge.V = item_9489
                    let x_key : @bridge.V = @bridge.get(group_9500, "0")
                    let x_value : @bridge.V = @bridge.get(group_9500, "1")
                    @bridge.wait(() => @bridge.call(x_h, "fill", [])) |> ignore
                    @bridge.wait(() => {
                      @bridge.call(x_h, "set", [
                        @bridge.value(0),
                        x_key,
                        x_value,
                      ])
                    })
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.call(x_h, "preview", []),
                      @bridge.null_value,
                      @bridge.add(
                        @bridge.add(x_key, @bridge.value(" ")),
                        x_value,
                      ),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [@bridge.value("export")]),
                        "disabled",
                      ),
                      @bridge.value(true),
                    ])
                    |> ignore
                  }
                  @bridge.wait(() => @bridge.call(x_h, "fill", [])) |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_h, "fill", [
                      @bridge.value(1),
                      @bridge.value("reject"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_h, "set", [
                      @bridge.value(1),
                      @bridge.value("receipt_id"),
                      @bridge.value("draft-0"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_h, "preview", []),
                    @bridge.null_value,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("already exists"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("clear-1")])
                  |> ignore
                  @bridge.call(x_assert, "ok", [
                    @bridge.call(x_h, "preview", []),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("choice-1-outcome")]),
                      "value",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "saved draft roundtrip keeps all protected context and requires fresh preview",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  ({
                    x_saved = @bridge.call(x_h, "save", [])
                    x_saved
                  })
                  |> ignore
                  let x_fresh : @bridge.V = @bridge.invoke(x_harness.val, [])
                  @bridge.wait(() => @bridge.call(x_fresh, "load", [x_saved]))
                  |> ignore
                  @bridge.call(x_fresh, "click", [@bridge.value("replace")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_fresh, "$", [@bridge.value("export")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.call(x_fresh, "preview", []),
                    @bridge.get(
                      @bridge.call(@bridge.global("JSON"), "parse", [x_saved]),
                      "form",
                    ),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_fresh, "unload", []),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_fresh, "click", [@bridge.value("clear-0")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_fresh, "$", [
                        @bridge.value("choice-0-outcome"),
                      ]),
                      "value",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_fresh, "preview", []),
                    @bridge.null_value,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.get(x_fresh, "document"),
                      "activeElement",
                    ),
                    @bridge.call(x_fresh, "$", [
                      @bridge.value("choice-0-outcome"),
                    ]),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "scope ownership discussion order receipt-envelope and extra field tampering rejected atomically",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_mutations : @bridge.V = @bridge.list([
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.call(
                        @bridge.get(@bridge.get(x_d, "form"), "entries"),
                        "splice",
                        [@bridge.value(1), @bridge.value(1)],
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "reviewer_name",
                        @bridge.value("Impersonator"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "reviewer_participant_id",
                        @bridge.value("editor"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "base_bundle_digest",
                        @bridge.add(
                          @bridge.value("sha256:"),
                          @bridge.call(@bridge.value("0"), "repeat", [
                            @bridge.value(64),
                          ]),
                        ),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.call(
                        @bridge.get(@bridge.get(x_d, "form"), "choices"),
                        "reverse",
                        [],
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(
                          @bridge.get(@bridge.get(x_d, "form"), "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "prompt",
                        @bridge.value("changed"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(
                          @bridge.get(@bridge.get(x_d, "form"), "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "decision_id",
                        @bridge.value("other"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.call(
                        @bridge.get(@bridge.get(x_d, "form"), "choices"),
                        "pop",
                        [],
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "authenticated",
                        @bridge.value(true),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        x_d,
                        "format",
                        @bridge.value("moonchat.receipt.v1"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(
                          @bridge.get(@bridge.get(x_d, "form"), "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "evidence_refs",
                        @bridge.value("bad"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(
                          @bridge.get(@bridge.get(x_d, "form"), "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "rationale",
                        @bridge.call(@bridge.global("String"), "fromCharCode", [
                          @bridge.value(55296),
                        ]),
                      )
                    }),
                  ])
                  for item_11058 in @bridge.entries(x_mutations) {
                    let x_mutate : @bridge.V = item_11058
                    let x_bad : @bridge.V = @bridge.call(
                      @bridge.global("JSON"),
                      "parse",
                      [x_saved],
                    )
                    @bridge.invoke(x_mutate, [x_bad]) |> ignore
                    @bridge.wait(() => {
                      @bridge.call(x_h, "load", [
                        @bridge.call(@bridge.global("JSON"), "stringify", [
                          x_bad,
                        ]),
                      ])
                    })
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [@bridge.value("pending")]),
                        "hidden",
                      ),
                      @bridge.value(true),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [
                          @bridge.value("choice-0-outcome"),
                        ]),
                        "value",
                      ),
                      @bridge.value("defer"),
                    ])
                    |> ignore
                  }
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "duplicate keys, malformed trailing/deep/oversized input and failed reads are rejected",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  for
                    item_11387 in @bridge.entries(
                      @bridge.list([
                        @bridge.value("{\"format\":\"x\",\"format\":\"x\"}"),
                        @bridge.add(x_saved, @bridge.value("{}")),
                        @bridge.value("{\"x\":NaN}"),
                        @bridge.add(
                          @bridge.add(
                            @bridge.call(@bridge.value("["), "repeat", [
                              @bridge.value(42),
                            ]),
                            @bridge.value("0"),
                          ),
                          @bridge.call(@bridge.value("]"), "repeat", [
                            @bridge.value(42),
                          ]),
                        ),
                        @bridge.add(
                          @bridge.add(
                            @bridge.value("{\"x\":\""),
                            @bridge.call(@bridge.value("a"), "repeat", [
                              @bridge.value(
                                @bridge.number(
                                  @bridge.value(
                                    @bridge.number(@bridge.value(2)) *
                                    @bridge.number(@bridge.value(1024)),
                                  ),
                                ) *
                                @bridge.number(@bridge.value(1024)),
                              ),
                            ]),
                          ),
                          @bridge.value("\"}"),
                        ),
                      ]),
                    ) {
                    let x_bad : @bridge.V = item_11387
                    @bridge.wait(() => @bridge.call(x_h, "load", [x_bad]))
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [@bridge.value("pending")]),
                        "hidden",
                      ),
                      @bridge.value(true),
                    ])
                    |> ignore
                  }
                  @bridge.put(
                    @bridge.call(x_h, "$", [@bridge.value("reopen")]),
                    "files",
                    @bridge.list([
                      @bridge.object([
                        ("size", @bridge.value(10)),
                        (
                          "arrayBuffer",
                          @bridge.value(() => {
                            @bridge.promise(() => {
                              return @bridge.throw_error(
                                @bridge.invoke(@bridge.global("Error"), [
                                  @bridge.value("read interrupted"),
                                ]),
                              )
                            })
                          }),
                        ),
                      ]),
                    ]),
                  )
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(
                      @bridge.call(x_h, "$", [@bridge.value("reopen")]),
                      "fire",
                      [@bridge.value("change")],
                    )
                  })
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("read interrupted"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "actual File/Blob invalid UTF-8 cannot silently repair rationale or stage replacement",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  @bridge.wait(() => @bridge.call(x_h, "fill", [])) |> ignore
                  let x_text : @bridge.V = @bridge.call(x_h, "save", [])
                  for
                    item_11949 in @bridge.entries(
                      @bridge.list([
                        @bridge.call(@bridge.global("Buffer"), "from", [
                          @bridge.list([@bridge.value(255)]),
                        ]),
                        @bridge.call(@bridge.global("Buffer"), "from", [
                          @bridge.list([@bridge.value(192), @bridge.value(175)]),
                        ]),
                        @bridge.call(@bridge.global("Buffer"), "from", [
                          @bridge.list([
                            @bridge.value(237),
                            @bridge.value(160),
                            @bridge.value(128),
                          ]),
                        ]),
                        @bridge.call(@bridge.global("Buffer"), "from", [
                          @bridge.list([@bridge.value(240), @bridge.value(159)]),
                        ]),
                      ]),
                    ) {
                    let x_bytes : @bridge.V = item_11949
                    let x_raw : @bridge.V = @bridge.call(
                      @bridge.global("Buffer"),
                      "from",
                      [x_text],
                    )
                    let x_at : @bridge.V = @bridge.call(x_raw, "indexOf", [
                      @bridge.call(@bridge.global("Buffer"), "from", [
                        @bridge.value("Retain rollback"),
                      ]),
                    ])
                    let x_invalid : @bridge.V = @bridge.call(
                      @bridge.global("Buffer"),
                      "concat",
                      [
                        @bridge.list([
                          @bridge.call(x_raw, "subarray", [
                            @bridge.value(0),
                            x_at,
                          ]),
                          x_bytes,
                          @bridge.call(x_raw, "subarray", [
                            @bridge.add(x_at, @bridge.value(1)),
                          ]),
                        ]),
                      ],
                    )
                    @bridge.put(
                      @bridge.call(x_h, "$", [@bridge.value("reopen")]),
                      "files",
                      @bridge.list([
                        @bridge.construct(@bridge.global("File"), [
                          @bridge.list([
                            @bridge.construct(@bridge.global("Blob"), [
                              @bridge.list([x_invalid]),
                            ]),
                          ]),
                          @bridge.value("broken.json"),
                          @bridge.object([
                            ("type", @bridge.value("application/json")),
                          ]),
                        ]),
                      ]),
                    )
                    |> ignore
                    @bridge.wait(() => {
                      @bridge.call(
                        @bridge.call(x_h, "$", [@bridge.value("reopen")]),
                        "fire",
                        [@bridge.value("change")],
                      )
                    })
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [@bridge.value("pending")]),
                        "hidden",
                      ),
                      @bridge.value(true),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [@bridge.value("replace")]),
                        "disabled",
                      ),
                      @bridge.value(true),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "match", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [@bridge.value("status")]),
                        "textContent",
                      ),
                      @bridge.construct(@bridge.global("RegExp"), [
                        @bridge.value("valid UTF-8"),
                        @bridge.value(""),
                      ]),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [
                          @bridge.value("choice-0-rationale"),
                        ]),
                        "value",
                      ),
                      @bridge.value("  Retain rollback objection.\nCafé ✓  "),
                    ])
                    |> ignore
                  }
                  @bridge.wait(() => @bridge.call(x_h, "load", [x_text]))
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("cancel")])
                  |> ignore
                  @bridge.put(
                    @bridge.call(x_h, "$", [@bridge.value("reopen")]),
                    "files",
                    @bridge.list([
                      @bridge.object([
                        ("size", @bridge.value(1)),
                        (
                          "arrayBuffer",
                          @bridge.value(() => {
                            @bridge.promise(() => {
                              @bridge.get(
                                @bridge.construct(
                                  @bridge.global("Uint8Array"),
                                  [
                                    @bridge.add(
                                      @bridge.value(
                                        @bridge.number(
                                          @bridge.value(
                                            @bridge.number(@bridge.value(2)) *
                                            @bridge.number(@bridge.value(1024)),
                                          ),
                                        ) *
                                        @bridge.number(@bridge.value(1024)),
                                      ),
                                      @bridge.value(1),
                                    ),
                                  ],
                                ),
                                "buffer",
                              )
                            })
                          }),
                        ),
                      ]),
                    ]),
                  )
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(
                      @bridge.call(x_h, "$", [@bridge.value("reopen")]),
                      "fire",
                      [@bridge.value("change")],
                    )
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("2 MiB"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "cancel and local edits invalidate asynchronous late file reads",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let mut x_slow : @bridge.V = @bridge.call(x_h, "deferred", [])
                  @bridge.call(x_h, "click", [@bridge.value("cancel")])
                  |> ignore
                  @bridge.call(x_slow, "resolve", [x_saved]) |> ignore
                  @bridge.wait(() => @bridge.get(x_slow, "finished")) |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  ({
                    x_slow = @bridge.call(x_h, "deferred", [])
                    x_slow
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_h, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("newest local edit"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_slow, "resolve", [x_saved]) |> ignore
                  @bridge.wait(() => @bridge.get(x_slow, "finished")) |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.value("newest local edit"),
                  ])
                  |> ignore
                  ({
                    x_slow = @bridge.call(x_h, "deferred", [])
                    x_slow
                  })
                  |> ignore
                  @bridge.wait(() => @bridge.call(x_h, "load", [x_saved]))
                  |> ignore
                  let x_ready : @bridge.V = @bridge.get(
                    @bridge.call(x_h, "$", [@bridge.value("pending-text")]),
                    "textContent",
                  )
                  @bridge.call(x_slow, "resolve", [@bridge.value("invalid")])
                  |> ignore
                  @bridge.wait(() => @bridge.get(x_slow, "finished")) |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [@bridge.value("pending-text")]),
                      "textContent",
                    ),
                    x_ready,
                  ])
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("cancel")])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "edits invalidate a staged reopen and replacement clicks cannot repeat it",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  @bridge.wait(() => @bridge.call(x_h, "load", [x_saved]))
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_h, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("keep local"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("replace")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.value("keep local"),
                  ])
                  |> ignore
                  @bridge.wait(() => @bridge.call(x_h, "load", [x_saved]))
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("replace")])
                  |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("replace")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_h, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.get(
                      @bridge.get(
                        @bridge.get(
                          @bridge.get(
                            @bridge.call(@bridge.global("JSON"), "parse", [
                              x_saved,
                            ]),
                            "form",
                          ),
                          "choices",
                        ),
                        @bridge.text(@bridge.value(0)),
                      ),
                      "rationale",
                    ),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "download errors preserve current choices and successful URLs are revoked",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  @bridge.wait(() => @bridge.call(x_h, "fill", [])) |> ignore
                  for
                    item_14283 in @bridge.entries(
                      @bridge.list([
                        @bridge.value("blob"),
                        @bridge.value("url"),
                        @bridge.value("click"),
                      ]),
                    ) {
                    let x_kind : @bridge.V = item_14283
                    @bridge.call(x_h, "failure", [x_kind]) |> ignore
                    let x_before : @bridge.V = @bridge.get(
                      @bridge.get(x_h, "requested"),
                      "length",
                    )
                    @bridge.call(x_h, "click", [@bridge.value("save")])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(@bridge.get(x_h, "requested"), "length"),
                      x_before,
                    ])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_h, "$", [
                          @bridge.value("choice-0-outcome"),
                        ]),
                        "value",
                      ),
                      @bridge.value("defer"),
                    ])
                    |> ignore
                  }
                  @bridge.call(x_h, "failure", [@bridge.value("")]) |> ignore
                  @bridge.call(x_h, "click", [@bridge.value("save")]) |> ignore
                  for item_14525 in @bridge.entries(@bridge.get(x_h, "timers")) {
                    let x_fn : @bridge.V = item_14525
                    @bridge.invoke(x_fn, []) |> ignore
                  }
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(@bridge.get(x_h, "urls"), "size"),
                    @bridge.value(0),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_h, "unload", []),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "prior receipt IDs cannot be reused and prior decisions never become initial outcomes",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_prior : @bridge.V = @bridge.invoke(x_harness.val, [
                    @bridge.call(x_html.val, "replace", [
                      @bridge.call(
                        @bridge.call(@bridge.global("JSON"), "stringify", [
                          @bridge.value("\"prior_receipt_ids\": []"),
                        ]),
                        "slice",
                        [
                          @bridge.value(1),
                          @bridge.value(-@bridge.number(@bridge.value(1))),
                        ],
                      ),
                      @bridge.call(
                        @bridge.call(@bridge.global("JSON"), "stringify", [
                          @bridge.value("\"prior_receipt_ids\": [\"draft-0\"]"),
                        ]),
                        "slice",
                        [
                          @bridge.value(1),
                          @bridge.value(-@bridge.number(@bridge.value(1))),
                        ],
                      ),
                    ]),
                  ])
                  @bridge.wait(() => @bridge.call(x_prior, "fill", []))
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_prior, "preview", []),
                    @bridge.null_value,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_prior, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("already exists"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          let x_left : @bridge.V = @bridge.invoke(x_harness.val, [])
          let x_right : @bridge.V = @bridge.invoke(x_harness.val, [])
          @bridge.wait(() => {
            @bridge.call(x_left, "fill", [
              @bridge.value(0),
              @bridge.value("defer"),
            ])
          })
          |> ignore
          @bridge.wait(() => {
            @bridge.call(x_right, "fill", [
              @bridge.value(1),
              @bridge.value("reject"),
            ])
          })
          |> ignore
          x_left_draft.val = @bridge.call(x_left, "save", [])
          let x_right_draft : @bridge.V = @bridge.call(x_right, "save", [])
          let x_left_form : @bridge.V = @bridge.get(
            @bridge.call(@bridge.global("JSON"), "parse", [x_left_draft.val]),
            "form",
          )
          let x_right_form : @bridge.V = @bridge.get(
            @bridge.call(@bridge.global("JSON"), "parse", [x_right_draft]),
            "form",
          )
          let x_current_form : @bridge.V = @bridge.value((x_host : @bridge.V) => {
            @bridge.get(
              @bridge.call(@bridge.global("JSON"), "parse", [
                @bridge.call(x_host, "save", []),
              ]),
              "form",
            )
          })
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "two saved partial drafts merge disjoint choices only after explicit confirmation, preserving native form and dissent",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  @bridge.call(x_assert, "ok", [
                    @bridge.call(x_host, "preview", []),
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      x_right_draft,
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("replace")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("merge")]),
                      "disabled",
                    ),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.get(
                        @bridge.call(x_host, "$", [@bridge.value("conflicts")]),
                        "children",
                      ),
                      "length",
                    ),
                    @bridge.value(0),
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("replace")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("export")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("preview-text")]),
                      "textContent",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_host, "unload", []),
                    @bridge.value(true),
                  ])
                  |> ignore
                  let x_merged : @bridge.V = @bridge.call(x_host, "preview", [])
                  @bridge.call(x_assert, "ok", [x_merged]) |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    x_merged,
                    {
                      let object_16234 = @bridge.object([])
                      @bridge.call(@bridge.global("Object"), "assign", [
                        object_16234, x_left_form,
                      ])
                      |> ignore
                      @bridge.put(
                        object_16234,
                        "choices",
                        @bridge.list([
                          @bridge.get(
                            @bridge.get(x_left_form, "choices"),
                            @bridge.text(@bridge.value(0)),
                          ),
                          @bridge.get(
                            @bridge.get(x_right_form, "choices"),
                            @bridge.text(@bridge.value(1)),
                          ),
                        ]),
                      )
                      |> ignore
                      object_16234
                    },
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("export")])
                  |> ignore
                  let x_bytes : @bridge.V = @bridge.get(
                    @bridge.call(@bridge.get(x_host, "requested"), "at", [
                      @bridge.value(-@bridge.number(@bridge.value(1))),
                    ]),
                    "text",
                  )
                  let x_target : @bridge.V = @bridge.call(x_path, "join", [
                    x_out,
                    @bridge.value("merged-native-form.json"),
                  ])
                  @bridge.call(x_fs, "writeFileSync", [x_target, x_bytes])
                  |> ignore
                  let x_result : @bridge.V = @bridge.call(x_cp, "spawnSync", [
                    x_decider,
                    @bridge.list([
                      @bridge.value("preview"),
                      x_target,
                      x_bundle,
                      x_source,
                    ]),
                    @bridge.object([("encoding", @bridge.value("utf8"))]),
                  ])
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(x_result, "status"),
                    @bridge.value(0),
                    @bridge.get(x_result, "stderr"),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(x_result, "stdout"),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("UNVERIFIED DECISION SUBMISSION"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(x_result, "stdout"),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("not a review receipt"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(x_result, "stdout"),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("rollback owner"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(x_result, "stdout"),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("defer"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(x_result, "stdout"),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("reject"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "doesNotMatch", [
                    @bridge.get(x_result, "stdout"),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("accepted-knowledge"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_fs, "writeFileSync", [
                    @bridge.call(x_path, "join", [
                      x_out,
                      @bridge.value("merged-native-preview.txt"),
                    ]),
                    @bridge.get(x_result, "stdout"),
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_merged,
                  ])
                  |> ignore
                  let x_fresh : @bridge.V = @bridge.invoke(x_harness.val, [])
                  @bridge.wait(() => {
                    @bridge.call(x_fresh, "load", [
                      @bridge.call(x_host, "save", []),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_fresh, "click", [@bridge.value("replace")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.call(x_fresh, "preview", []),
                    x_merged,
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("export")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(@bridge.get(x_host, "requested"), "at", [
                        @bridge.value(-@bridge.number(@bridge.value(1))),
                      ]),
                      "text",
                    ),
                    x_bytes,
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "blank and identical incoming choices are nonconflicting and never erase current work",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  let x_blank : @bridge.V = @bridge.call(
                    @bridge.invoke(x_harness.val, []),
                    "save",
                    [],
                  )
                  for
                    item_17422 in @bridge.entries(
                      @bridge.list([x_blank, x_left_draft.val]),
                    ) {
                    let x_incoming : @bridge.V = item_17422
                    @bridge.wait(() => {
                      @bridge.call(x_host, "load", [
                        x_incoming,
                        @bridge.value("merge-file"),
                      ])
                    })
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.get(
                          @bridge.call(x_host, "$", [@bridge.value("conflicts")]),
                          "children",
                        ),
                        "length",
                      ),
                      @bridge.value(0),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "deepEqual", [
                      @bridge.invoke(x_current_form, [x_host]),
                      x_left_form,
                    ])
                    |> ignore
                    @bridge.call(x_host, "click", [@bridge.value("merge")])
                    |> ignore
                    @bridge.call(x_assert, "deepEqual", [
                      @bridge.invoke(x_current_form, [x_host]),
                      x_left_form,
                    ])
                    |> ignore
                  }
                  let x_fresh : @bridge.V = @bridge.invoke(x_harness.val, [])
                  @bridge.wait(() => {
                    @bridge.call(x_fresh, "load", [
                      x_left_draft.val,
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_fresh, "$", [
                        @bridge.value("choice-0-outcome"),
                      ]),
                      "value",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.call(x_fresh, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_fresh]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "conflicting same-outcome rationale and receipt IDs require whole-object selection with no default",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  let x_incoming : @bridge.V = @bridge.call(
                    @bridge.global("JSON"),
                    "parse",
                    [x_left_draft.val],
                  )
                  @bridge.call(@bridge.global("Object"), "assign", [
                    @bridge.get(
                      @bridge.get(@bridge.get(x_incoming, "form"), "choices"),
                      @bridge.text(@bridge.value(0)),
                    ),
                    @bridge.object([
                      (
                        "rationale",
                        @bridge.value(
                          "Different reason <img src=x onerror=alert(1)>",
                        ),
                      ),
                      ("receipt_id", @bridge.value("incoming-0")),
                      ("decided_at", @bridge.value("2026-10-12T18:00:00Z")),
                      (
                        "evidence_refs",
                        @bridge.list([@bridge.value("different/proof.txt")]),
                      ),
                    ]),
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      @bridge.call(@bridge.global("JSON"), "stringify", [
                        x_incoming,
                      ]),
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("merge")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("resolve-0")]),
                      "value",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("pending-text")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("unresolved_conflict"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("conflicts")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("Different reason <img"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "resolveChoice", [
                      @bridge.value(0),
                      @bridge.value("incoming"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("merge")]),
                      "disabled",
                    ),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "resolveChoice", [
                      @bridge.value(0),
                      @bridge.value(""),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("merge")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "resolveChoice", [
                      @bridge.value(0),
                      @bridge.value("local"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      @bridge.call(@bridge.global("JSON"), "stringify", [
                        x_incoming,
                      ]),
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "resolveChoice", [
                      @bridge.value(0),
                      @bridge.value("incoming"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    @bridge.get(x_incoming, "form"),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "ok", [
                    @bridge.call(x_host, "preview", []),
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("export")])
                  |> ignore
                  let x_target : @bridge.V = @bridge.call(x_path, "join", [
                    x_out,
                    @bridge.value("resolved-native-form.json"),
                  ])
                  @bridge.call(x_fs, "writeFileSync", [
                    x_target,
                    @bridge.get(
                      @bridge.call(@bridge.get(x_host, "requested"), "at", [
                        @bridge.value(-@bridge.number(@bridge.value(1))),
                      ]),
                      "text",
                    ),
                  ])
                  |> ignore
                  let x_result : @bridge.V = @bridge.call(x_cp, "spawnSync", [
                    x_decider,
                    @bridge.list([
                      @bridge.value("preview"),
                      x_target,
                      x_bundle,
                      x_source,
                    ]),
                    @bridge.object([("encoding", @bridge.value("utf8"))]),
                  ])
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(x_result, "status"),
                    @bridge.value(0),
                    @bridge.get(x_result, "stderr"),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(x_result, "stdout"),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("UNVERIFIED DECISION SUBMISSION"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(x_result, "stdout"),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("Different reason"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_fs, "writeFileSync", [
                    @bridge.call(x_path, "join", [
                      x_out,
                      @bridge.value("resolved-native-preview.txt"),
                    ]),
                    @bridge.get(x_result, "stdout"),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "each outcome rationale receipt timestamp and evidence difference independently conflicts atomically",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  for
                    item_19833 in @bridge.entries(
                      @bridge.list([
                        @bridge.list([
                          @bridge.value("outcome"),
                          @bridge.value("approve"),
                        ]),
                        @bridge.list([
                          @bridge.value("rationale"),
                          @bridge.value("alternate"),
                        ]),
                        @bridge.list([
                          @bridge.value("receipt_id"),
                          @bridge.value("alternate-0"),
                        ]),
                        @bridge.list([
                          @bridge.value("decided_at"),
                          @bridge.value("2026-10-12T18:00:00Z"),
                        ]),
                        @bridge.list([
                          @bridge.value("evidence_refs"),
                          @bridge.list([@bridge.value("other.txt")]),
                        ]),
                      ]),
                    ) {
                    let group_19844 : @bridge.V = item_19833
                    let x_field : @bridge.V = @bridge.get(group_19844, "0")
                    let x_value : @bridge.V = @bridge.get(group_19844, "1")
                    let x_host : @bridge.V = @bridge.wait(() => {
                      @bridge.invoke(x_first_draft.val, [])
                    })
                    let x_incoming : @bridge.V = @bridge.call(
                      @bridge.global("JSON"),
                      "parse",
                      [x_left_draft.val],
                    )
                    @bridge.put(
                      @bridge.get(
                        @bridge.get(@bridge.get(x_incoming, "form"), "choices"),
                        @bridge.text(@bridge.value(0)),
                      ),
                      @bridge.text(x_field),
                      x_value,
                    )
                    |> ignore
                    @bridge.wait(() => {
                      @bridge.call(x_host, "load", [
                        @bridge.call(@bridge.global("JSON"), "stringify", [
                          x_incoming,
                        ]),
                        @bridge.value("merge-file"),
                      ])
                    })
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_host, "$", [@bridge.value("merge")]),
                        "disabled",
                      ),
                      @bridge.value(true),
                      x_field,
                    ])
                    |> ignore
                    @bridge.wait(() => {
                      @bridge.call(x_host, "resolveChoice", [
                        @bridge.value(0),
                        @bridge.value("incoming"),
                      ])
                    })
                    |> ignore
                    @bridge.call(x_host, "click", [@bridge.value("merge")])
                    |> ignore
                    @bridge.call(x_assert, "deepEqual", [
                      @bridge.invoke(x_current_form, [x_host]),
                      @bridge.get(x_incoming, "form"),
                      x_field,
                    ])
                    |> ignore
                  }
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "multiple conflicts must all resolve and conflicting choices can choose different sides",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.invoke(x_harness.val, [])
                  let x_remote : @bridge.V = @bridge.invoke(x_harness.val, [])
                  @bridge.wait(() => {
                    @bridge.call(x_host, "fill", [
                      @bridge.value(0),
                      @bridge.value("approve"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "fill", [
                      @bridge.value(1),
                      @bridge.value("reject"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_remote, "fill", [
                      @bridge.value(0),
                      @bridge.value("reject"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_remote, "fill", [
                      @bridge.value(1),
                      @bridge.value("defer"),
                    ])
                  })
                  |> ignore
                  let x_local : @bridge.V = @bridge.invoke(x_current_form, [
                    x_host,
                  ])
                  let x_incoming : @bridge.V = @bridge.invoke(x_current_form, [
                    x_remote,
                  ])
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      @bridge.call(x_remote, "save", []),
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "resolveChoice", [
                      @bridge.value(0),
                      @bridge.value("incoming"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("merge")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_local,
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "resolveChoice", [
                      @bridge.value(1),
                      @bridge.value("local"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    {
                      let object_21012 = @bridge.object([])
                      @bridge.call(@bridge.global("Object"), "assign", [
                        object_21012, x_local,
                      ])
                      |> ignore
                      @bridge.put(
                        object_21012,
                        "choices",
                        @bridge.list([
                          @bridge.get(
                            @bridge.get(x_incoming, "choices"),
                            @bridge.text(@bridge.value(0)),
                          ),
                          @bridge.get(
                            @bridge.get(x_local, "choices"),
                            @bridge.text(@bridge.value(1)),
                          ),
                        ]),
                      )
                      |> ignore
                      object_21012
                    },
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "unfinished text is merged as one object, never completed by splicing fields from two drafts",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.invoke(x_harness.val, [])
                  let x_remote : @bridge.V = @bridge.invoke(x_harness.val, [])
                  @bridge.wait(() => {
                    @bridge.call(x_host, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("unfinished current"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_remote, "set", [
                      @bridge.value(0),
                      @bridge.value("receipt_id"),
                      @bridge.value("partial-remote"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_remote, "set", [
                      @bridge.value(1),
                      @bridge.value("rationale"),
                      @bridge.value("second unfinished"),
                    ])
                  })
                  |> ignore
                  let x_before : @bridge.V = @bridge.invoke(x_current_form, [
                    x_host,
                  ])
                  let x_incoming : @bridge.V = @bridge.invoke(x_current_form, [
                    x_remote,
                  ])
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      @bridge.call(x_remote, "save", []),
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("merge")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "resolveChoice", [
                      @bridge.value(0),
                      @bridge.value("incoming"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  let x_merged : @bridge.V = @bridge.invoke(x_current_form, [
                    x_host,
                  ])
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.get(
                        @bridge.get(x_merged, "choices"),
                        @bridge.text(@bridge.value(0)),
                      ),
                      "rationale",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.get(
                      @bridge.get(x_merged, "choices"),
                      @bridge.text(@bridge.value(0)),
                    ),
                    @bridge.get(
                      @bridge.get(x_incoming, "choices"),
                      @bridge.text(@bridge.value(0)),
                    ),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.get(
                      @bridge.get(x_merged, "choices"),
                      @bridge.text(@bridge.value(1)),
                    ),
                    @bridge.get(
                      @bridge.get(x_incoming, "choices"),
                      @bridge.text(@bridge.value(1)),
                    ),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_host, "preview", []),
                    @bridge.null_value,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("Incomplete choice"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "notDeepEqual", [x_merged, x_before])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "duplicate proposed receipt IDs across disjoint drafts block the whole merge without mutation",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  let x_incoming : @bridge.V = @bridge.call(
                    @bridge.global("JSON"),
                    "parse",
                    [x_right_draft],
                  )
                  @bridge.put(
                    @bridge.get(
                      @bridge.get(@bridge.get(x_incoming, "form"), "choices"),
                      @bridge.text(@bridge.value(1)),
                    ),
                    "receipt_id",
                    @bridge.value("draft-0"),
                  )
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      @bridge.call(@bridge.global("JSON"), "stringify", [
                        x_incoming,
                      ]),
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("Merge blocked"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  let x_prior : @bridge.V = @bridge.invoke(x_harness.val, [
                    @bridge.call(x_html.val, "replace", [
                      @bridge.call(
                        @bridge.call(@bridge.global("JSON"), "stringify", [
                          @bridge.value("\"prior_receipt_ids\": []"),
                        ]),
                        "slice",
                        [
                          @bridge.value(1),
                          @bridge.value(-@bridge.number(@bridge.value(1))),
                        ],
                      ),
                      @bridge.call(
                        @bridge.call(@bridge.global("JSON"), "stringify", [
                          @bridge.value("\"prior_receipt_ids\": [\"draft-1\"]"),
                        ]),
                        "slice",
                        [
                          @bridge.value(1),
                          @bridge.value(-@bridge.number(@bridge.value(1))),
                        ],
                      ),
                    ]),
                  ])
                  @bridge.wait(() => {
                    @bridge.call(x_prior, "load", [
                      x_right_draft,
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_prior, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_prior, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("already exists"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_prior, "$", [
                        @bridge.value("choice-1-outcome"),
                      ]),
                      "value",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "wrong reviewer exact source revision base discussion ownership order and draft envelope cannot merge",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  let x_mutations : @bridge.V = @bridge.list([
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "reviewer_participant_id",
                        @bridge.value("editor"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "reviewer_name",
                        @bridge.value("Other"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "source_revision_id",
                        @bridge.value("other"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "source_digest",
                        @bridge.add(
                          @bridge.value("sha256:"),
                          @bridge.call(@bridge.value("0"), "repeat", [
                            @bridge.value(64),
                          ]),
                        ),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "base_bundle_digest",
                        @bridge.add(
                          @bridge.value("sha256:"),
                          @bridge.call(@bridge.value("0"), "repeat", [
                            @bridge.value(64),
                          ]),
                        ),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.call(
                        @bridge.get(@bridge.get(x_d, "form"), "entries"),
                        "pop",
                        [],
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.call(
                        @bridge.get(@bridge.get(x_d, "form"), "choices"),
                        "reverse",
                        [],
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.call(
                        @bridge.get(@bridge.get(x_d, "form"), "choices"),
                        "pop",
                        [],
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(
                          @bridge.get(@bridge.get(x_d, "form"), "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "prompt",
                        @bridge.value("different"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(
                          @bridge.get(@bridge.get(x_d, "form"), "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "reviewer_participant_id",
                        @bridge.value("other"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(
                          @bridge.get(@bridge.get(x_d, "form"), "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "subject_entry_id",
                        @bridge.value("other"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(
                          @bridge.get(@bridge.get(x_d, "form"), "choices"),
                          @bridge.text(@bridge.value(0)),
                        ),
                        "extra",
                        @bridge.value("x"),
                      )
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(x_d, "format", @bridge.value("receipt"))
                    }),
                    @bridge.value((x_d : @bridge.V) => {
                      @bridge.put(
                        @bridge.get(x_d, "form"),
                        "extra",
                        @bridge.value(true),
                      )
                    }),
                  ])
                  for item_23483 in @bridge.entries(x_mutations) {
                    let x_mutate : @bridge.V = item_23483
                    let x_bad : @bridge.V = @bridge.call(
                      @bridge.global("JSON"),
                      "parse",
                      [x_right_draft],
                    )
                    @bridge.invoke(x_mutate, [x_bad]) |> ignore
                    @bridge.wait(() => {
                      @bridge.call(x_host, "load", [
                        @bridge.call(@bridge.global("JSON"), "stringify", [
                          x_bad,
                        ]),
                        @bridge.value("merge-file"),
                      ])
                    })
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_host, "$", [@bridge.value("pending")]),
                        "hidden",
                      ),
                      @bridge.value(true),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_host, "$", [@bridge.value("merge")]),
                        "disabled",
                      ),
                      @bridge.value(true),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "deepEqual", [
                      @bridge.invoke(x_current_form, [x_host]),
                      x_left_form,
                    ])
                    |> ignore
                  }
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "two individually bounded drafts whose merged envelope exceeds 2 MiB are refused atomically",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.invoke(x_harness.val, [])
                  let x_local : @bridge.V = @bridge.call(
                    @bridge.global("JSON"),
                    "parse",
                    [x_left_draft.val],
                  )
                  let x_incoming : @bridge.V = @bridge.call(
                    @bridge.global("JSON"),
                    "parse",
                    [x_right_draft],
                  )
                  @bridge.put(
                    @bridge.get(
                      @bridge.get(@bridge.get(x_local, "form"), "choices"),
                      @bridge.text(@bridge.value(0)),
                    ),
                    "rationale",
                    @bridge.call(@bridge.value("l"), "repeat", [
                      @bridge.value(1100000),
                    ]),
                  )
                  |> ignore
                  @bridge.put(
                    @bridge.get(
                      @bridge.get(@bridge.get(x_incoming, "form"), "choices"),
                      @bridge.text(@bridge.value(1)),
                    ),
                    "rationale",
                    @bridge.call(@bridge.value("r"), "repeat", [
                      @bridge.value(1100000),
                    ]),
                  )
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      @bridge.call(@bridge.global("JSON"), "stringify", [
                        x_local,
                      ]),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("replace")])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      @bridge.call(@bridge.global("JSON"), "stringify", [
                        x_incoming,
                      ]),
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("merge")]),
                      "disabled",
                    ),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("Draft exceeds 2 MiB"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    @bridge.get(x_local, "form"),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [
                        @bridge.value("choice-1-outcome"),
                      ]),
                      "value",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "merge rejects malformed duplicate-key oversized invalid UTF-8 and interrupted reads without mutation",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  for
                    item_24630 in @bridge.entries(
                      @bridge.list([
                        @bridge.value("{\"format\":\"a\",\"format\":\"b\"}"),
                        @bridge.add(x_right_draft, @bridge.value("{}")),
                        @bridge.value("{\"x\":NaN}"),
                        @bridge.add(
                          @bridge.add(
                            @bridge.call(@bridge.value("["), "repeat", [
                              @bridge.value(42),
                            ]),
                            @bridge.value("0"),
                          ),
                          @bridge.call(@bridge.value("]"), "repeat", [
                            @bridge.value(42),
                          ]),
                        ),
                        @bridge.call(@bridge.value("x"), "repeat", [
                          @bridge.add(
                            @bridge.value(
                              @bridge.number(
                                @bridge.value(
                                  @bridge.number(@bridge.value(2)) *
                                  @bridge.number(@bridge.value(1024)),
                                ),
                              ) *
                              @bridge.number(@bridge.value(1024)),
                            ),
                            @bridge.value(1),
                          ),
                        ]),
                        @bridge.value(""),
                      ]),
                    ) {
                    let x_bad : @bridge.V = item_24630
                    @bridge.wait(() => {
                      @bridge.call(x_host, "load", [
                        x_bad,
                        @bridge.value("merge-file"),
                      ])
                    })
                    |> ignore
                    @bridge.call(x_assert, "equal", [
                      @bridge.get(
                        @bridge.call(x_host, "$", [@bridge.value("pending")]),
                        "hidden",
                      ),
                      @bridge.value(true),
                    ])
                    |> ignore
                    @bridge.call(x_assert, "deepEqual", [
                      @bridge.invoke(x_current_form, [x_host]),
                      x_left_form,
                    ])
                    |> ignore
                  }
                  @bridge.put(
                    @bridge.call(x_host, "$", [@bridge.value("merge-file")]),
                    "files",
                    @bridge.list([
                      @bridge.construct(@bridge.global("File"), [
                        @bridge.list([
                          @bridge.call(@bridge.global("Buffer"), "from", [
                            @bridge.list([@bridge.value(255)]),
                          ]),
                        ]),
                        @bridge.value("invalid.json"),
                      ]),
                    ]),
                  )
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(
                      @bridge.call(x_host, "$", [@bridge.value("merge-file")]),
                      "fire",
                      [@bridge.value("change")],
                    )
                  })
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("valid UTF-8"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.put(
                    @bridge.call(x_host, "$", [@bridge.value("merge-file")]),
                    "files",
                    @bridge.list([
                      @bridge.object([
                        ("size", @bridge.value(1)),
                        (
                          "arrayBuffer",
                          @bridge.value(() => {
                            @bridge.promise(() => {
                              @bridge.get(
                                @bridge.construct(
                                  @bridge.global("Uint8Array"),
                                  [
                                    @bridge.add(
                                      @bridge.value(
                                        @bridge.number(
                                          @bridge.value(
                                            @bridge.number(@bridge.value(2)) *
                                            @bridge.number(@bridge.value(1024)),
                                          ),
                                        ) *
                                        @bridge.number(@bridge.value(1024)),
                                      ),
                                      @bridge.value(1),
                                    ),
                                  ],
                                ),
                                "buffer",
                              )
                            })
                          }),
                        ),
                      ]),
                    ]),
                  )
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(
                      @bridge.call(x_host, "$", [@bridge.value("merge-file")]),
                      "fire",
                      [@bridge.value("change")],
                    )
                  })
                  |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("2 MiB"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  let x_slow : @bridge.V = @bridge.call(x_host, "deferred", [
                    @bridge.value("merge-file"),
                  ])
                  @bridge.call(x_slow, "reject", [
                    @bridge.invoke(@bridge.global("Error"), [
                      @bridge.value("merge read interrupted"),
                    ]),
                  ])
                  |> ignore
                  @bridge.wait(() => @bridge.get(x_slow, "finished")) |> ignore
                  @bridge.call(x_assert, "match", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("status")]),
                      "textContent",
                    ),
                    @bridge.construct(@bridge.global("RegExp"), [
                      @bridge.value("merge read interrupted"),
                      @bridge.value(""),
                    ]),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "merge cancel before and after conflict selection preserves existing preview edits and unsaved state",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_preview : Ref[@bridge.V] = Ref(@bridge.missing)
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  @bridge.wait(() => {
                    @bridge.call(x_host, "fill", [
                      @bridge.value(0),
                      @bridge.value("approve"),
                    ])
                  })
                  |> ignore
                  let x_before : @bridge.V = @bridge.invoke(x_current_form, [
                    x_host,
                  ])
                  @bridge.call(x_assert, "ok", [
                    @bridge.call(x_host, "preview", []),
                  ])
                  |> ignore
                  x_preview.val = @bridge.get(
                    @bridge.call(x_host, "$", [@bridge.value("preview-text")]),
                    "textContent",
                  )
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      x_left_draft.val,
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "resolveChoice", [
                      @bridge.value(0),
                      @bridge.value("incoming"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("cancel")])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_before,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("preview-text")]),
                      "textContent",
                    ),
                    x_preview.val,
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("export")]),
                      "disabled",
                    ),
                    @bridge.value(false),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.call(x_host, "unload", []),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.get(x_host, "document"),
                      "activeElement",
                    ),
                    @bridge.call(x_host, "$", [@bridge.value("merge-file")]),
                  ])
                  |> ignore
                  let x_slow : @bridge.V = @bridge.call(x_host, "deferred", [
                    @bridge.value("merge-file"),
                  ])
                  @bridge.call(x_host, "click", [@bridge.value("cancel")])
                  |> ignore
                  @bridge.call(x_slow, "resolve", [x_right_draft]) |> ignore
                  @bridge.wait(() => @bridge.get(x_slow, "finished")) |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_before,
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "local edits clear staged merge resolutions and late reads cannot overwrite newer work",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      x_right_draft,
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("new local"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.value("new local"),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [
                        @bridge.value("choice-1-outcome"),
                      ]),
                      "value",
                    ),
                    @bridge.value(""),
                  ])
                  |> ignore
                  let x_slow : @bridge.V = @bridge.call(x_host, "deferred", [
                    @bridge.value("merge-file"),
                  ])
                  @bridge.wait(() => {
                    @bridge.call(x_host, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("newest"),
                    ])
                  })
                  |> ignore
                  @bridge.call(x_slow, "resolve", [x_right_draft]) |> ignore
                  @bridge.wait(() => @bridge.get(x_slow, "finished")) |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.value("newest"),
                  ])
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_host, "load", [
                      x_left_draft.val,
                      @bridge.value("merge-file"),
                    ])
                  })
                  |> ignore
                  let x_detached : @bridge.V = @bridge.call(x_host, "$", [
                    @bridge.value("resolve-0"),
                  ])
                  @bridge.wait(() => {
                    @bridge.call(x_host, "set", [
                      @bridge.value(0),
                      @bridge.value("rationale"),
                      @bridge.value("after stage"),
                    ])
                  })
                  |> ignore
                  @bridge.put(x_detached, "value", @bridge.value("incoming"))
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(x_detached, "fire", [@bridge.value("change")])
                  })
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("merge")]),
                      "disabled",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.get(
                        @bridge.call(x_host, "$", [@bridge.value("conflicts")]),
                        "children",
                      ),
                      "length",
                    ),
                    @bridge.value(0),
                  ])
                  |> ignore
                  @bridge.call(x_host, "click", [@bridge.value("merge")])
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [
                        @bridge.value("choice-0-rationale"),
                      ]),
                      "value",
                    ),
                    @bridge.value("after stage"),
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.resolve(
            @bridge.invoke(x_check.val, [
              @bridge.value(
                "new file selection across merge and replacement invalidates all earlier successes and failures",
              ),
              @bridge.value(() => {
                @bridge.promise(() => {
                  let x_slow : Ref[@bridge.V] = Ref(@bridge.missing)
                  let x_host : @bridge.V = @bridge.wait(() => {
                    @bridge.invoke(x_first_draft.val, [])
                  })
                  for
                    item_27722 in @bridge.entries(
                      @bridge.list([
                        @bridge.list([
                          @bridge.value("merge-file"),
                          @bridge.value("merge-file"),
                        ]),
                        @bridge.list([
                          @bridge.value("merge-file"),
                          @bridge.value("reopen"),
                        ]),
                        @bridge.list([
                          @bridge.value("reopen"),
                          @bridge.value("merge-file"),
                        ]),
                      ]),
                    ) {
                    let group_27733 : @bridge.V = item_27722
                    let x_old_mode : @bridge.V = @bridge.get(group_27733, "0")
                    let x_new_mode : @bridge.V = @bridge.get(group_27733, "1")
                    for
                      item_27841 in @bridge.entries(
                        @bridge.list([@bridge.value(false), @bridge.value(true)]),
                      ) {
                      let x_fail : @bridge.V = item_27841
                      let x_slow : @bridge.V = @bridge.call(
                        x_host,
                        "deferred",
                        [x_old_mode],
                      )
                      @bridge.wait(() => {
                        @bridge.call(x_host, "load", [x_right_draft, x_new_mode])
                      })
                      |> ignore
                      let x_ready : @bridge.V = @bridge.get(
                        @bridge.call(x_host, "$", [
                          @bridge.value("pending-text"),
                        ]),
                        "textContent",
                      )
                      if @bridge.truth(x_fail) {
                        @bridge.call(x_slow, "reject", [
                          @bridge.invoke(@bridge.global("Error"), [
                            @bridge.value("stale failure"),
                          ]),
                        ])
                        |> ignore
                      } else {
                        @bridge.call(x_slow, "resolve", [x_left_draft.val])
                        |> ignore
                      }
                      @bridge.wait(() => @bridge.get(x_slow, "finished"))
                      |> ignore
                      @bridge.call(x_assert, "equal", [
                        @bridge.get(
                          @bridge.call(x_host, "$", [
                            @bridge.value("pending-text"),
                          ]),
                          "textContent",
                        ),
                        x_ready,
                      ])
                      |> ignore
                      @bridge.call(x_assert, "equal", [
                        @bridge.get(
                          @bridge.call(x_host, "$", [
                            if @bridge.truth(
                                @bridge.value(
                                  @bridge.equal(
                                    x_new_mode,
                                    @bridge.value("reopen"),
                                  ),
                                ),
                              ) {
                              @bridge.value("replace")
                            } else {
                              @bridge.value("merge")
                            },
                          ]),
                          "disabled",
                        ),
                        @bridge.value(false),
                      ])
                      |> ignore
                      @bridge.call(x_assert, "deepEqual", [
                        @bridge.invoke(x_current_form, [x_host]),
                        x_left_form,
                      ])
                      |> ignore
                      @bridge.call(x_host, "click", [@bridge.value("cancel")])
                      |> ignore
                    }
                  }
                  x_slow.val = @bridge.call(x_host, "deferred", [
                    @bridge.value("merge-file"),
                  ])
                  @bridge.put(
                    @bridge.call(x_host, "$", [@bridge.value("merge-file")]),
                    "files",
                    @bridge.list([]),
                  )
                  |> ignore
                  @bridge.wait(() => {
                    @bridge.call(
                      @bridge.call(x_host, "$", [@bridge.value("merge-file")]),
                      "fire",
                      [@bridge.value("change")],
                    )
                  })
                  |> ignore
                  @bridge.call(x_slow.val, "resolve", [x_right_draft]) |> ignore
                  @bridge.wait(() => @bridge.get(x_slow.val, "finished"))
                  |> ignore
                  @bridge.call(x_assert, "equal", [
                    @bridge.get(
                      @bridge.call(x_host, "$", [@bridge.value("pending")]),
                      "hidden",
                    ),
                    @bridge.value(true),
                  ])
                  |> ignore
                  @bridge.call(x_assert, "deepEqual", [
                    @bridge.invoke(x_current_form, [x_host]),
                    x_left_form,
                  ])
                  |> ignore
                  @bridge.missing
                })
              }),
            ]),
          )
          |> ignore
          @bridge.call(x_fs, "writeFileSync", [
            @bridge.call(x_path, "join", [
              x_out,
              @bridge.value("saved-unverified-draft.json"),
            ]),
            x_saved,
          ])
          |> ignore
          @bridge.call(@bridge.global("console"), "log", [
            @bridge.add(
              @bridge.add(@bridge.value("PASS "), x_checks.val),
              @bridge.value(
                " emitted-controller scenarios; native approve/reject/defer and merged previews consumed exact exports. Browser/CSP/layout/accessibility not run.",
              ),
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
