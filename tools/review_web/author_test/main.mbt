///|
/// Exercise the compiled review controller with minimal DOM doubles.
fn main {
  let loader = @bridge.loader(
    @bridge.text(
      @bridge.get(@bridge.get(@bridge.global("process"), "argv"), "1"),
    ),
  )
  let x_assert : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_vm : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_cp : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_cli : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_agenda : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_docx : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_checks : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_check : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_generate : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_decode : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_harness : Ref[@bridge.V] = Ref(@bridge.missing)
  let x_html : Ref[@bridge.V] = Ref(@bridge.missing)
  x_check.val = @bridge.value((x_name : @bridge.V, x_fn : @bridge.V) => {
    @bridge.invoke(x_fn, []) |> ignore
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
  x_generate.val = @bridge.value((arg_0 : @bridge.V) => {
    let x_extra : @bridge.V = @bridge.defaulted(arg_0, () => @bridge.list([]))
    let x_result : @bridge.V = @bridge.call(x_cp.val, "spawnSync", [
      x_cli.val,
      @bridge.list(
        @bridge.spread([
          @bridge.list([@bridge.value("plan-packet")]),
          @bridge.list([x_agenda.val]),
          @bridge.list([x_docx.val]),
          @bridge.call(@bridge.global("Array"), "from", [x_extra]),
          @bridge.list([@bridge.value("--authoring")]),
        ]),
      ),
      @bridge.object([("encoding", @bridge.value("utf8"))]),
    ])
    @bridge.call(x_assert.val, "equal", [
      @bridge.get(x_result, "status"),
      @bridge.value(0),
      @bridge.get(x_result, "stderr"),
    ])
    |> ignore
    return @bridge.get(x_result, "stdout")
  })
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
  x_harness.val = @bridge.value((x_html : @bridge.V) => {
    let x_element : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_document : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_d : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_click : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_set : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_fill : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_decision : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_list_button : Ref[@bridge.V] = Ref(@bridge.missing)
    let x_preview : Ref[@bridge.V] = Ref(@bridge.missing)
    x_click.val = @bridge.value((x_id : @bridge.V) => {
      @bridge.call(@bridge.invoke(x_d.val, [x_id]), "click", []) |> ignore
      @bridge.missing
    })
    x_set.val = @bridge.value((
      x_id : @bridge.V,
      x_value : @bridge.V,
      arg_2 : @bridge.V,
    ) => {
      let x_event : @bridge.V = @bridge.defaulted(arg_2, () => {
        @bridge.value("input")
      })
      @bridge.put(@bridge.invoke(x_d.val, [x_id]), "value", x_value) |> ignore
      @bridge.call(@bridge.invoke(x_d.val, [x_id]), "fire", [x_event]) |> ignore
      @bridge.missing
    })
    x_fill.val = @bridge.value((
      x_note : @bridge.V,
      arg_1 : @bridge.V,
      arg_2 : @bridge.V,
      x_key : @bridge.V,
    ) => {
      let x_kind : @bridge.V = @bridge.defaulted(arg_1, () => {
        @bridge.value("question")
      })
      let x_author : @bridge.V = @bridge.defaulted(arg_2, () => {
        @bridge.value("curator")
      })
      @bridge.invoke(x_set.val, [@bridge.value("author-note"), x_note])
      |> ignore
      @bridge.invoke(x_set.val, [
        @bridge.value("author-kind"),
        x_kind,
        @bridge.value("change"),
      ])
      |> ignore
      @bridge.invoke(x_set.val, [
        @bridge.value("author-person"),
        x_author,
        @bridge.value("change"),
      ])
      |> ignore
      if @bridge.truth(x_key) {
        @bridge.invoke(x_set.val, [@bridge.value("author-key"), x_key])
        |> ignore
      }
      @bridge.missing
    })
    x_decision.val = @bridge.value((
      x_reviewer : @bridge.V,
      x_prompt : @bridge.V,
    ) => {
      @bridge.invoke(x_click.val, [@bridge.value("author-add-decision")])
      |> ignore
      let x_row : @bridge.V = @bridge.call(
        @bridge.get(
          @bridge.invoke(x_d.val, [@bridge.value("author-decisions")]),
          "children",
        ),
        "at",
        [@bridge.value(-@bridge.number(@bridge.value(1)))],
      )
      @bridge.put(
        @bridge.call(x_row, "querySelector", [@bridge.value("select")]),
        "value",
        x_reviewer,
      )
      |> ignore
      @bridge.call(
        @bridge.call(x_row, "querySelector", [@bridge.value("select")]),
        "fire",
        [@bridge.value("change")],
      )
      |> ignore
      @bridge.put(
        @bridge.call(x_row, "querySelector", [@bridge.value("textarea")]),
        "value",
        x_prompt,
      )
      |> ignore
      @bridge.call(
        @bridge.call(x_row, "querySelector", [@bridge.value("textarea")]),
        "fire",
        [@bridge.value("input")],
      )
      |> ignore
      return x_row
    })
    x_list_button.val = @bridge.value((x_index : @bridge.V, x_text : @bridge.V) => {
      let x_node : @bridge.V = @bridge.call(
        @bridge.get(
          @bridge.get(
            @bridge.get(
              @bridge.invoke(x_d.val, [@bridge.value("author-items")]),
              "children",
            ),
            @bridge.text(x_index),
          ),
          "children",
        ),
        "find",
        [
          @bridge.value((x_child : @bridge.V) => {
            @bridge.and_then(
              @bridge.value(
                @bridge.equal(
                  @bridge.get(x_child, "tagName"),
                  @bridge.value("BUTTON"),
                ),
              ),
              () => {
                @bridge.call(
                  @bridge.get(x_child, "textContent"),
                  "startsWith",
                  [x_text],
                )
              },
            )
          }),
        ],
      )
      @bridge.call(x_assert.val, "ok", [x_node, x_text]) |> ignore
      @bridge.call(x_node, "click", []) |> ignore
      @bridge.missing
    })
    x_preview.val = @bridge.value(() => {
      @bridge.invoke(x_click.val, [@bridge.value("author-preview")]) |> ignore
      return @bridge.call(@bridge.global("JSON"), "parse", [
        @bridge.get(
          @bridge.invoke(x_d.val, [@bridge.value("author-preview-text")]),
          "textContent",
        ),
      ])
    })
    let x_all : @bridge.V = @bridge.list([])
    let x_events : @bridge.V = @bridge.construct(@bridge.global("Map"), [])
    let x_urls : @bridge.V = @bridge.construct(@bridge.global("Map"), [])
    let x_requested : @bridge.V = @bridge.list([])
    let x_timers : @bridge.V = @bridge.list([])
    let mut x_fail_blob : @bridge.V = @bridge.value(false)
    let mut x_fail_u_r_l : @bridge.V = @bridge.value(false)
    let mut x_fail_click : @bridge.V = @bridge.value(false)
    x_element.val = @bridge.factory(arguments => {
      let instance_1394 = @bridge.call(@bridge.global("Object"), "create", [
        @bridge.get(@bridge.global("Object"), "prototype"),
      ])
      @bridge.call(@bridge.global("Object"), "defineProperty", [
        instance_1394,
        @bridge.value("textContent"),
        @bridge.object([
          (
            "get",
            @bridge.value(() => {
              return @bridge.add(
                @bridge.get(instance_1394, "_text"),
                @bridge.call(
                  @bridge.call(@bridge.get(instance_1394, "children"), "map", [
                    @bridge.value((x_child : @bridge.V) => {
                      @bridge.get(x_child, "textContent")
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
                instance_1394,
                "_text",
                @bridge.invoke(@bridge.global("String"), [x_value]),
              )
              |> ignore
              @bridge.call(@bridge.get(instance_1394, "children"), "forEach", [
                @bridge.value((x_child : @bridge.V) => {
                  @bridge.put(x_child, "parentNode", @bridge.null_value)
                  |> ignore
                  @bridge.missing
                }),
              ])
              |> ignore
              @bridge.put(instance_1394, "children", @bridge.list([])) |> ignore
              @bridge.missing
            }),
          ),
        ]),
      ])
      |> ignore
      @bridge.put(
        instance_1394,
        "append",
        @bridge.variadic(
          @bridge.value((x_nodes : @bridge.V) => {
            for item_1916 in @bridge.entries(x_nodes) {
              let x_node : @bridge.V = item_1916
              @bridge.call(x_node, "remove", []) |> ignore
              @bridge.put(x_node, "parentNode", instance_1394) |> ignore
              @bridge.call(@bridge.get(instance_1394, "children"), "push", [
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
        instance_1394,
        "replaceChildren",
        @bridge.variadic(
          @bridge.value((x_nodes : @bridge.V) => {
            @bridge.put(instance_1394, "textContent", @bridge.value(""))
            |> ignore
            @bridge.call(
              instance_1394,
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
        instance_1394,
        "remove",
        @bridge.value(() => {
          if @bridge.truth(@bridge.get(instance_1394, "parentNode")) {
            @bridge.call(
              @bridge.get(@bridge.get(instance_1394, "parentNode"), "children"),
              "splice",
              [
                @bridge.call(
                  @bridge.get(
                    @bridge.get(instance_1394, "parentNode"),
                    "children",
                  ),
                  "indexOf",
                  [instance_1394],
                ),
                @bridge.value(1),
              ],
            )
            |> ignore
            @bridge.put(instance_1394, "parentNode", @bridge.null_value)
            |> ignore
          }
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_1394,
        "addEventListener",
        @bridge.value((x_type : @bridge.V, x_listener : @bridge.V) => {
          @bridge.call(
            @bridge.put(
              @bridge.get(instance_1394, "listeners"),
              @bridge.text(x_type),
              @bridge.alternative(
                @bridge.get(
                  @bridge.get(instance_1394, "listeners"),
                  @bridge.text(x_type),
                ),
                () => @bridge.list([]),
              ),
            ),
            "push",
            [x_listener],
          )
          |> ignore
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_1394,
        "fire",
        @bridge.value((x_type : @bridge.V) => {
          for
            item_2339 in @bridge.entries(
              @bridge.alternative(
                @bridge.get(
                  @bridge.get(instance_1394, "listeners"),
                  @bridge.text(x_type),
                ),
                () => @bridge.list([]),
              ),
            ) {
            let x_listener : @bridge.V = item_2339
            @bridge.invoke(x_listener, [
              @bridge.object([
                ("target", instance_1394),
                ("preventDefault", @bridge.value(() => @bridge.missing)),
              ]),
            ])
            |> ignore
          }
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_1394,
        "click",
        @bridge.value(() => {
          if @bridge.truth(@bridge.get(instance_1394, "disabled")) {
            return @bridge.missing
          }
          if @bridge.truth(
              @bridge.and_then(
                @bridge.value(
                  @bridge.equal(
                    @bridge.get(instance_1394, "tagName"),
                    @bridge.value("A"),
                  ),
                ),
                () => @bridge.get(instance_1394, "download"),
              ),
            ) {
            if @bridge.truth(x_fail_click) {
              return @bridge.throw_error(
                @bridge.invoke(@bridge.global("Error"), [
                  @bridge.value("download interrupted"),
                ]),
              )
            }
            @bridge.call(x_requested, "push", [
              @bridge.object([
                ("href", @bridge.get(instance_1394, "href")),
                ("download", @bridge.get(instance_1394, "download")),
                (
                  "data",
                  @bridge.call(x_urls, "get", [
                    @bridge.get(instance_1394, "href"),
                  ]),
                ),
              ]),
            ])
            |> ignore
          } else {
            @bridge.call(instance_1394, "fire", [@bridge.value("click")])
            |> ignore
          }
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_1394,
        "focus",
        @bridge.value(() => {
          @bridge.put(x_document.val, "activeElement", instance_1394) |> ignore
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.put(
        instance_1394,
        "querySelector",
        @bridge.value((x_tag : @bridge.V) => {
          return @bridge.alternative(
            @bridge.alternative(
              @bridge.call(@bridge.get(instance_1394, "children"), "find", [
                @bridge.value((x_child : @bridge.V) => {
                  @bridge.value(
                    @bridge.equal(
                      @bridge.call(
                        @bridge.get(x_child, "tagName"),
                        "toLowerCase",
                        [],
                      ),
                      x_tag,
                    ),
                  )
                }),
              ]),
              () => {
                @bridge.call(
                  @bridge.call(@bridge.get(instance_1394, "children"), "map", [
                    @bridge.value((x_child : @bridge.V) => {
                      @bridge.call(x_child, "querySelector", [x_tag])
                    }),
                  ]),
                  "find",
                  [@bridge.global("Boolean")],
                )
              },
            ),
            () => @bridge.null_value,
          )
        }),
      )
      |> ignore
      @bridge.put(
        instance_1394,
        "setAttribute",
        @bridge.value((x_key : @bridge.V, x_value : @bridge.V) => {
          @bridge.put(
            @bridge.get(instance_1394, "attributes"),
            @bridge.text(x_key),
            x_value,
          )
          |> ignore
          if @bridge.truth(
              @bridge.value(@bridge.equal(x_key, @bridge.value("id"))),
            ) {
            @bridge.put(instance_1394, "id", x_value) |> ignore
          }
          if @bridge.truth(
              @bridge.call(
                @bridge.list([
                  @bridge.value("href"),
                  @bridge.value("type"),
                  @bridge.value("value"),
                ]),
                "includes",
                [x_key],
              ),
            ) {
            @bridge.put(instance_1394, @bridge.text(x_key), x_value) |> ignore
          }
          if @bridge.truth(
              @bridge.value(@bridge.equal(x_key, @bridge.value("hidden"))),
            ) {
            @bridge.put(instance_1394, "hidden", @bridge.value(true)) |> ignore
          }
          if @bridge.truth(
              @bridge.value(@bridge.equal(x_key, @bridge.value("disabled"))),
            ) {
            @bridge.put(instance_1394, "disabled", @bridge.value(true))
            |> ignore
          }
          @bridge.missing
        }),
      )
      |> ignore
      @bridge.invoke(
        @bridge.value((x_tag : @bridge.V) => {
          @bridge.put(
            instance_1394,
            "tagName",
            @bridge.call(x_tag, "toUpperCase", []),
          )
          |> ignore
          @bridge.put(instance_1394, "children", @bridge.list([])) |> ignore
          @bridge.put(instance_1394, "parentNode", @bridge.null_value) |> ignore
          @bridge.put(instance_1394, "attributes", @bridge.object([])) |> ignore
          @bridge.put(instance_1394, "listeners", @bridge.object([])) |> ignore
          @bridge.put(instance_1394, "value", @bridge.value("")) |> ignore
          @bridge.put(instance_1394, "disabled", @bridge.value(false)) |> ignore
          @bridge.put(instance_1394, "hidden", @bridge.value(false)) |> ignore
          @bridge.put(instance_1394, "_text", @bridge.value("")) |> ignore
          @bridge.call(x_all, "push", [instance_1394]) |> ignore
          @bridge.missing
        }),
        arguments,
      )
      |> ignore
      instance_1394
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
            @bridge.value((x_node : @bridge.V) => {
              @bridge.value(@bridge.equal(@bridge.get(x_node, "id"), x_id))
            }),
          ])
        }),
      ),
      ("activeElement", @bridge.null_value),
    ])
    let x_script : @bridge.V = @bridge.get(
      @bridge.call(x_html, "match", [
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("<script>([\\s\\S]*)<\\/script>"),
          @bridge.value(""),
        ]),
      ]),
      @bridge.text(@bridge.value(1)),
    )
    let x_shell : @bridge.V = @bridge.call(x_html, "replace", [
      @bridge.construct(@bridge.global("RegExp"), [
        @bridge.value("<script>[\\s\\S]*<\\/script>"),
        @bridge.value(""),
      ]),
      @bridge.value(""),
    ])
    let x_stack : @bridge.V = @bridge.list([])
    for
      item_3458 in @bridge.entries(
        @bridge.call(x_shell, "match", [
          @bridge.construct(@bridge.global("RegExp"), [
            @bridge.value("<![^>]*>|<[^>]+>|[^<]+"),
            @bridge.value("g"),
          ]),
        ]),
      ) {
      let x_token : @bridge.V = item_3458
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
          item_3733 in @bridge.entries(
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
          let group_3744 : @bridge.V = item_3733
          let x_name : @bridge.V = @bridge.get(group_3744, "1")
          let x_value : @bridge.V = @bridge.get(group_3744, "2")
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
    let x_window : @bridge.V = @bridge.object([
      (
        "addEventListener",
        @bridge.value((x_type : @bridge.V, x_fn : @bridge.V) => {
          @bridge.call(x_events, "set", [x_type, x_fn]) |> ignore
          @bridge.missing
        }),
      ),
    ])
    let x_context : @bridge.V = @bridge.call(x_vm.val, "createContext", [
      @bridge.object([
        ("AbortSignal", @bridge.global("AbortSignal")),
        ("queueMicrotask", @bridge.global("queueMicrotask")),
        ("document", x_document.val),
        ("window", x_window),
        ("TextEncoder", @bridge.global("TextEncoder")),
        (
          "setTimeout",
          @bridge.value((x_fn : @bridge.V) => {
            @bridge.call(x_timers, "push", [x_fn])
          }),
        ),
        (
          "Blob",
          @bridge.factory(arguments => {
            let instance_4334 = @bridge.call(
              @bridge.global("Object"),
              "create",
              [@bridge.get(@bridge.global("Object"), "prototype")],
            )
            @bridge.invoke(
              @bridge.value((x_parts : @bridge.V) => {
                if @bridge.truth(x_fail_blob) {
                  return @bridge.throw_error(
                    @bridge.invoke(@bridge.global("Error"), [
                      @bridge.value("Blob unavailable"),
                    ]),
                  )
                }
                @bridge.put(
                  instance_4334,
                  "text",
                  @bridge.call(x_parts, "join", [@bridge.value("")]),
                )
                |> ignore
                @bridge.missing
              }),
              arguments,
            )
            |> ignore
            instance_4334
          }),
        ),
        (
          "URL",
          @bridge.object([
            (
              "createObjectURL",
              @bridge.value((x_blob : @bridge.V) => {
                if @bridge.truth(x_fail_u_r_l) {
                  return @bridge.throw_error(
                    @bridge.invoke(@bridge.global("Error"), [
                      @bridge.value("URL unavailable"),
                    ]),
                  )
                }
                let x_id : @bridge.V = @bridge.add(
                  @bridge.value("blob:local-"),
                  @bridge.add(@bridge.get(x_urls, "size"), @bridge.value(1)),
                )
                @bridge.call(x_urls, "set", [x_id, @bridge.get(x_blob, "text")])
                |> ignore
                return x_id
              }),
            ),
            (
              "revokeObjectURL",
              @bridge.value((x_id : @bridge.V) => {
                @bridge.call(x_urls, "delete", [x_id]) |> ignore
                @bridge.missing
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
    return @bridge.object([
      ("$", x_d.val),
      ("click", x_click.val),
      ("set", x_set.val),
      ("fill", x_fill.val),
      ("decision", x_decision.val),
      ("listButton", x_list_button.val),
      ("preview", x_preview.val),
      ("document", x_document.val),
      ("requested", x_requested),
      ("timers", x_timers),
      ("urls", x_urls),
      (
        "unload",
        @bridge.value(() => {
          let mut x_prevented : @bridge.V = @bridge.value(false)
          let x_event : @bridge.V = @bridge.object([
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
          ])
          @bridge.invoke(
            @bridge.call(x_events, "get", [@bridge.value("beforeunload")]),
            [x_event],
          )
          |> ignore
          return x_prevented
        }),
      ),
      (
        "failures",
        @bridge.value((
          x_blob : @bridge.V,
          x_url : @bridge.V,
          x_link : @bridge.V,
        ) => {
          ({
            x_fail_blob = x_blob
            x_fail_blob
          })
          |> ignore
          ({
            x_fail_u_r_l = x_url
            x_fail_u_r_l
          })
          |> ignore
          ({
            x_fail_click = x_link
            x_fail_click
          })
          |> ignore
          @bridge.missing
        }),
      ),
    ])
  })
  x_assert.val = @bridge.invoke(loader, [@bridge.value("node:assert/strict")])
  let x_fs : @bridge.V = @bridge.invoke(loader, [@bridge.value("node:fs")])
  let x_path : @bridge.V = @bridge.invoke(loader, [@bridge.value("node:path")])
  x_vm.val = @bridge.invoke(loader, [@bridge.value("node:vm")])
  x_cp.val = @bridge.invoke(loader, [@bridge.value("node:child_process")])
  let x_root : @bridge.V = @bridge.call(@bridge.global("process"), "cwd", [])
  x_cli.val = @bridge.get(
    @bridge.get(@bridge.global("process"), "argv"),
    @bridge.text(@bridge.value(3)),
  )
  x_agenda.val = @bridge.call(x_path, "join", [
    x_root,
    @bridge.value("examples/review-docx-plan/agenda.json"),
  ])
  x_docx.val = @bridge.call(x_path, "join", [
    x_root,
    @bridge.value("examples/review-docx/launch.docx"),
  ])
  let x_seed : @bridge.V = @bridge.call(x_path, "join", [
    x_root,
    @bridge.value("examples/review-docx-plan/selections.json"),
  ])
  x_checks.val = @bridge.value(0)
  x_html.val = @bridge.invoke(x_generate.val, [])
  let x_h : @bridge.V = @bridge.invoke(x_harness.val, [x_html.val])
  let mut x_final_recipe : @bridge.V = @bridge.missing
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "actual empty page, source anchors and no hidden implicit choice",
    ),
    @bridge.value(() => {
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.call(x_h, "$", [@bridge.value("author-items")]),
            "children",
          ),
          "length",
        ),
        @bridge.value(0),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-download")]),
          "disabled",
        ),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-editor")]),
          "hidden",
        ),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.call(x_h, "unload", []),
        @bridge.value(false),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-preview")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("1–100"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-select-7")]) |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-source")]),
          "href",
        ),
        @bridge.value("#source-7"),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-comment")]),
          "href",
        ),
        @bridge.value("#comment-7"),
      ])
      |> ignore
      @bridge.call(x_assert.val, "ok", [
        @bridge.call(x_h, "$", [@bridge.value("source-7")]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "ok", [
        @bridge.call(x_h, "$", [@bridge.value("comment-7")]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-original")]),
          "textContent",
        ),
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-original-text-7")]),
          "textContent",
        ),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-quote")]),
          "textContent",
        ),
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-quote-text-7")]),
          "textContent",
        ),
      ])
      |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-anchor")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("Unicode code points"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "unfinished text survives repeated selection, navigation and blocked preview",
    ),
    @bridge.value(() => {
      @bridge.call(x_h, "fill", [
        @bridge.value("Retain rollback dissent."),
        @bridge.value("objection"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-select-7")]) |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-select-2")]) |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-note")]),
          "value",
        ),
        @bridge.value("Retain rollback dissent."),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-heading")]),
          "textContent",
        ),
        @bridge.value("Author Word comment 7"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-preview")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("Apply or cancel"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-download")]),
          "disabled",
        ),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.call(x_h, "unload", []),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("objection needs"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "named humans only, complete prompt editing and atomic invalid-reviewer rejection",
    ),
    @bridge.value(() => {
      let x_row : @bridge.V = @bridge.call(x_h, "decision", [
        @bridge.value("notes"),
        @bridge.value("Not allowed"),
      ])
      @bridge.call(x_assert.val, "equal", [
        @bridge.call(
          @bridge.get(
            @bridge.call(x_row, "querySelector", [@bridge.value("select")]),
            "children",
          ),
          "some",
          [
            @bridge.value((x_option : @bridge.V) => {
              @bridge.value(
                @bridge.equal(
                  @bridge.get(x_option, "value"),
                  @bridge.value("notes"),
                ),
              )
            }),
          ],
        ),
        @bridge.value(false),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("existing human reviewer"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.call(x_h, "$", [@bridge.value("author-items")]),
            "children",
          ),
          "length",
        ),
        @bridge.value(0),
      ])
      |> ignore
      @bridge.put(
        @bridge.call(x_row, "querySelector", [@bridge.value("select")]),
        "value",
        @bridge.value("ops"),
      )
      |> ignore
      @bridge.call(
        @bridge.call(x_row, "querySelector", [@bridge.value("select")]),
        "fire",
        [@bridge.value("change")],
      )
      |> ignore
      @bridge.put(
        @bridge.call(x_row, "querySelector", [@bridge.value("textarea")]),
        "value",
        @bridge.value(""),
      )
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("Decision prompt is required"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.put(
        @bridge.call(x_row, "querySelector", [@bridge.value("textarea")]),
        "value",
        @bridge.value("Can rollback be rehearsed before rollout?"),
      )
      |> ignore
      @bridge.call(x_h, "decision", [
        @bridge.value("support"),
        @bridge.value("Can support witness the rollback?"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-editor")]),
          "hidden",
        ),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.call(x_h, "$", [@bridge.value("author-items")]),
            "children",
          ),
          "length",
        ),
        @bridge.value(1),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.call(x_h, "$", [@bridge.value("author-items")]),
            "children",
          ),
          "length",
        ),
        @bridge.value(1),
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "all kinds, existing-author validation, unique safe keys and exact whitespace",
    ),
    @bridge.value(() => {
      @bridge.call(x_h, "click", [@bridge.value("author-select-2")]) |> ignore
      @bridge.call(x_h, "fill", [
        @bridge.value("  Confirm support coverage.\nSecond line.  "),
        @bridge.value("question"),
        @bridge.value("missing"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("existing agenda author"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_h, "set", [
        @bridge.value("author-person"),
        @bridge.value("curator"),
        @bridge.value("change"),
      ])
      |> ignore
      @bridge.call(x_h, "set", [
        @bridge.value("author-key"),
        @bridge.value("rollout"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("already exists"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_h, "set", [
        @bridge.value("author-key"),
        @bridge.value("bad key"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("Use letters"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_h, "set", [
        @bridge.value("author-key"),
        @bridge.value("word-comment-7"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("already exists"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_h, "set", [
        @bridge.value("author-key"),
        @bridge.value("support-new"),
      ])
      |> ignore
      @bridge.call(x_h, "decision", [
        @bridge.value("support"),
        @bridge.value("Who covers support?"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-select-11")]) |> ignore
      @bridge.call(x_h, "fill", [
        @bridge.value(
          "A proposal to retain the automated note as unverified metadata.",
        ),
        @bridge.value("proposal"),
        @bridge.value("notes"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      let x_p : @bridge.V = @bridge.call(x_h, "preview", [])
      @bridge.call(x_assert.val, "deepEqual", [
        @bridge.call(@bridge.get(x_p, "comments"), "map", [
          @bridge.value((x_c : @bridge.V) => @bridge.get(x_c, "kind")),
        ]),
        @bridge.list([
          @bridge.value("objection"),
          @bridge.value("question"),
          @bridge.value("proposal"),
        ]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.get(x_p, "comments"),
            @bridge.text(@bridge.value(1)),
          ),
          "note",
        ),
        @bridge.value("  Confirm support coverage.\nSecond line.  "),
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "editing, cancelling, duplicate reviewer and preview invalidation",
    ),
    @bridge.value(() => {
      let x_before : @bridge.V = @bridge.call(x_h, "preview", [])
      @bridge.call(x_h, "click", [@bridge.value("author-select-7")]) |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-download")]),
          "disabled",
        ),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-preview-text")]),
          "textContent",
        ),
        @bridge.value(""),
      ])
      |> ignore
      @bridge.call(x_h, "fill", [
        @bridge.value("Uncommitted changed note."),
        @bridge.value("objection"),
      ])
      |> ignore
      @bridge.call(x_h, "decision", [
        @bridge.value("ops"),
        @bridge.value("Duplicate human"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("one request per item"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-cancel")]) |> ignore
      @bridge.call(x_assert.val, "deepEqual", [
        @bridge.call(x_h, "preview", []),
        x_before,
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-select-7")]) |> ignore
      @bridge.call(x_h, "set", [
        @bridge.value("author-note"),
        @bridge.value("   "),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("Curator note is required"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-cancel")]) |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "reordering/removing applied rows changes only selection recipe and cancels dirty moves",
    ),
    @bridge.value(() => {
      let x_source : @bridge.V = @bridge.get(
        @bridge.call(x_h, "$", [@bridge.value("document-text")]),
        "textContent",
      )
      let x_original : @bridge.V = @bridge.get(
        @bridge.call(x_h, "$", [@bridge.value("comment-7")]),
        "textContent",
      )
      @bridge.call(x_h, "listButton", [@bridge.value(1), @bridge.value("Move")])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-download")]),
          "disabled",
        ),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.get(@bridge.call(x_h, "preview", []), "comments"),
            @bridge.text(@bridge.value(0)),
          ),
          "comment_id",
        ),
        @bridge.value("2"),
      ])
      |> ignore
      @bridge.call(x_h, "listButton", [@bridge.value(1), @bridge.value("Move")])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.get(@bridge.call(x_h, "preview", []), "comments"),
            @bridge.text(@bridge.value(0)),
          ),
          "comment_id",
        ),
        @bridge.value("7"),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-select-2")]) |> ignore
      @bridge.call(x_h, "set", [
        @bridge.value("author-note"),
        @bridge.value("Keep this unfinished edit."),
      ])
      |> ignore
      @bridge.call(x_h, "listButton", [
        @bridge.value(0),
        @bridge.value("Remove"),
      ])
      |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("Apply or cancel"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-cancel")]) |> ignore
      @bridge.call(x_h, "listButton", [
        @bridge.value(2),
        @bridge.value("Remove"),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(@bridge.call(x_h, "preview", []), "comments"),
          "length",
        ),
        @bridge.value(2),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("document-text")]),
          "textContent",
        ),
        x_source,
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("comment-7")]),
          "textContent",
        ),
        x_original,
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "failed download retains exact preview, repeated downloads and URL cleanup",
    ),
    @bridge.value(() => {
      let x_expected : @bridge.V = @bridge.get(
        @bridge.call(x_h, "$", [@bridge.value("author-preview-text")]),
        "textContent",
      )
      for
        item_11423 in @bridge.entries(
          @bridge.list([
            @bridge.list([
              @bridge.value(true),
              @bridge.value(false),
              @bridge.value(false),
            ]),
            @bridge.list([
              @bridge.value(false),
              @bridge.value(true),
              @bridge.value(false),
            ]),
            @bridge.list([
              @bridge.value(false),
              @bridge.value(false),
              @bridge.value(true),
            ]),
          ]),
        ) {
        let x_failure : @bridge.V = item_11423
        @bridge.call(
          x_h,
          "failures",
          @bridge.spread([
            @bridge.call(@bridge.global("Array"), "from", [x_failure]),
          ]),
        )
        |> ignore
        @bridge.call(x_h, "click", [@bridge.value("author-download")]) |> ignore
        @bridge.call(x_assert.val, "match", [
          @bridge.get(
            @bridge.call(x_h, "$", [@bridge.value("author-status")]),
            "textContent",
          ),
          @bridge.construct(@bridge.global("RegExp"), [
            @bridge.value("Could not request download"),
            @bridge.value(""),
          ]),
        ])
        |> ignore
        @bridge.call(x_assert.val, "equal", [
          @bridge.get(
            @bridge.call(x_h, "$", [@bridge.value("author-preview-text")]),
            "textContent",
          ),
          x_expected,
        ])
        |> ignore
      }
      @bridge.call(x_h, "failures", [
        @bridge.value(false),
        @bridge.value(false),
        @bridge.value(false),
      ])
      |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-download")]) |> ignore
      @bridge.call(x_h, "click", [@bridge.value("author-download")]) |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(@bridge.get(x_h, "requested"), "length"),
        @bridge.value(2),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.get(x_h, "requested"),
            @bridge.text(@bridge.value(0)),
          ),
          "data",
        ),
        x_expected,
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.get(x_h, "requested"),
            @bridge.text(@bridge.value(1)),
          ),
          "data",
        ),
        x_expected,
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.get(x_h, "requested"),
            @bridge.text(@bridge.value(0)),
          ),
          "download",
        ),
        @bridge.value("selections.json"),
      ])
      |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_h, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("Confirm selections.json was saved"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(@bridge.get(x_h, "timers"), "forEach", [
        @bridge.value((x_fn : @bridge.V) => @bridge.invoke(x_fn, [])),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(@bridge.get(x_h, "urls"), "size"),
        @bridge.value(0),
      ])
      |> ignore
      ({
        x_final_recipe = x_expected
        x_final_recipe
      })
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "seeded recipe restores exact choices without hand editing and allows new cancel",
    ),
    @bridge.value(() => {
      let x_seeded : @bridge.V = @bridge.invoke(x_harness.val, [
        @bridge.invoke(x_generate.val, [@bridge.list([x_seed])]),
      ])
      @bridge.call(x_assert.val, "deepEqual", [
        @bridge.call(x_seeded, "preview", []),
        @bridge.call(@bridge.global("JSON"), "parse", [
          @bridge.call(x_fs, "readFileSync", [x_seed]),
        ]),
      ])
      |> ignore
      @bridge.call(x_seeded, "click", [@bridge.value("author-select-11")])
      |> ignore
      @bridge.call(x_seeded, "fill", [@bridge.value("Discard this new item.")])
      |> ignore
      @bridge.call(x_seeded, "click", [@bridge.value("author-cancel")])
      |> ignore
      @bridge.call(x_assert.val, "deepEqual", [
        @bridge.call(x_seeded, "preview", []),
        @bridge.call(@bridge.global("JSON"), "parse", [
          @bridge.call(x_fs, "readFileSync", [x_seed]),
        ]),
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "malicious authored text stays literal in preview, author names and option labels",
    ),
    @bridge.value(() => {
      let x_attack : @bridge.V = @bridge.value(
        "</script><img src=\"https://example.invalid\" onerror=\"throw 1\">&\u{2028}",
      )
      let x_malicious : @bridge.V = @bridge.invoke(x_harness.val, [
        @bridge.call(x_html.val, "replace", [
          @bridge.value("\\\"display_name\\\": \\\"Jules\\\""),
          @bridge.value("\\\"display_name\\\": \\\"\\u003c/script\\u003e\\\""),
        ]),
      ])
      @bridge.call(x_malicious, "click", [@bridge.value("author-select-7")])
      |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.get(
            @bridge.get(
              @bridge.call(x_malicious, "$", [@bridge.value("author-person")]),
              "children",
            ),
            @bridge.text(@bridge.value(1)),
          ),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("<\\/script>"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_malicious, "fill", [x_attack, @bridge.value("proposal")])
      |> ignore
      @bridge.call(x_malicious, "decision", [@bridge.value("ops"), x_attack])
      |> ignore
      @bridge.call(x_malicious, "click", [@bridge.value("author-apply")])
      |> ignore
      let x_value : @bridge.V = @bridge.call(x_malicious, "preview", [])
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.get(x_value, "comments"),
            @bridge.text(@bridge.value(0)),
          ),
          "note",
        ),
        x_attack,
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.get(
              @bridge.get(
                @bridge.get(x_value, "comments"),
                @bridge.text(@bridge.value(0)),
              ),
              "decisions",
            ),
            @bridge.text(@bridge.value(0)),
          ),
          "prompt",
        ),
        x_attack,
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.call(
          @bridge.get(@bridge.get(x_malicious, "document"), "body"),
          "querySelector",
          [@bridge.value("img")],
        ),
        @bridge.null_value,
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "16 MiB imported evidence and 4 MiB UTF-8 recipe limits are atomic",
    ),
    @bridge.value(() => {
      let x_limit : @bridge.V = @bridge.invoke(x_harness.val, [x_html.val])
      @bridge.call(x_limit, "click", [@bridge.value("author-select-7")])
      |> ignore
      @bridge.call(x_limit, "fill", [
        @bridge.call(@bridge.global("String"), "fromCharCode", [
          @bridge.value(55296),
        ]),
      ])
      |> ignore
      @bridge.call(x_limit, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_limit, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("valid Unicode text"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.call(x_limit, "$", [@bridge.value("author-items")]),
            "children",
          ),
          "length",
        ),
        @bridge.value(0),
      ])
      |> ignore
      @bridge.call(x_limit, "fill", [
        @bridge.call(@bridge.value("界"), "repeat", [@bridge.value(1500000)]),
      ])
      |> ignore
      @bridge.call(x_limit, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_limit, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("recipe exceeds 4 MiB"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.call(x_limit, "$", [@bridge.value("author-items")]),
            "children",
          ),
          "length",
        ),
        @bridge.value(0),
      ])
      |> ignore
      @bridge.call(x_limit, "fill", [
        @bridge.call(@bridge.value("x"), "repeat", [
          @bridge.value(
            @bridge.number(
              @bridge.value(
                @bridge.number(@bridge.value(16)) *
                @bridge.number(@bridge.value(1024)),
              ),
            ) *
            @bridge.number(@bridge.value(1024)),
          ),
        ]),
      ])
      |> ignore
      @bridge.call(x_limit, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_limit, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("evidence exceeds 16 MiB"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(
            @bridge.call(x_limit, "$", [@bridge.value("author-items")]),
            "children",
          ),
          "length",
        ),
        @bridge.value(0),
      ])
      |> ignore
      @bridge.call(x_limit, "click", [@bridge.value("author-cancel")]) |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_limit, "$", [@bridge.value("author-editor")]),
          "hidden",
        ),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  @bridge.invoke(x_check.val, [
    @bridge.value(
      "101 source comments enforce the 100-selection boundary without dropping draft text",
    ),
    @bridge.value(() => {
      let x_generated : @bridge.V = @bridge.call(x_cp.val, "spawnSync", [
        x_cli.val,
        @bridge.list([
          @bridge.value("plan-packet"),
          x_agenda.val,
          @bridge.call(x_path, "join", [
            x_root,
            @bridge.value("tools/intake/fixtures/101-comments.docx"),
          ]),
          @bridge.value("--authoring"),
        ]),
        @bridge.object([("encoding", @bridge.value("utf8"))]),
      ])
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(x_generated, "status"),
        @bridge.value(0),
        @bridge.get(x_generated, "stderr"),
      ])
      |> ignore
      let x_large : @bridge.V = @bridge.invoke(x_harness.val, [
        @bridge.get(x_generated, "stdout"),
      ])
      for x_i = @bridge.value(0)
          @bridge.truth(
           @bridge.value(
             @bridge.number(x_i) < @bridge.number(@bridge.value(100)),
           ),
         )
          x_i = @bridge.add(x_i, @bridge.value(1)) {
        @bridge.call(x_large, "click", [
          @bridge.add(@bridge.value("author-select-"), x_i),
        ])
        |> ignore
        @bridge.call(x_large, "fill", [
          @bridge.add(@bridge.value("Question "), x_i),
        ])
        |> ignore
        @bridge.call(x_large, "click", [@bridge.value("author-apply")])
        |> ignore
      }
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(@bridge.call(x_large, "preview", []), "comments"),
          "length",
        ),
        @bridge.value(100),
      ])
      |> ignore
      @bridge.call(x_large, "click", [@bridge.value("author-select-100")])
      |> ignore
      @bridge.call(x_assert.val, "match", [
        @bridge.get(
          @bridge.call(x_large, "$", [@bridge.value("author-status")]),
          "textContent",
        ),
        @bridge.construct(@bridge.global("RegExp"), [
          @bridge.value("at most 100"),
          @bridge.value(""),
        ]),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(x_large, "$", [@bridge.value("author-editor")]),
          "hidden",
        ),
        @bridge.value(true),
      ])
      |> ignore
      @bridge.call(x_large, "listButton", [
        @bridge.value(0),
        @bridge.value("Remove"),
      ])
      |> ignore
      @bridge.call(x_large, "click", [@bridge.value("author-select-100")])
      |> ignore
      @bridge.call(x_large, "fill", [@bridge.value("Replacement")]) |> ignore
      @bridge.call(x_large, "click", [@bridge.value("author-apply")]) |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.get(@bridge.call(x_large, "preview", []), "comments"),
          "length",
        ),
        @bridge.value(100),
      ])
      |> ignore
      @bridge.call(x_assert.val, "equal", [
        @bridge.get(
          @bridge.call(
            @bridge.get(@bridge.call(x_large, "preview", []), "comments"),
            "at",
            [@bridge.value(-@bridge.number(@bridge.value(1)))],
          ),
          "comment_id",
        ),
        @bridge.value("100"),
      ])
      |> ignore
      @bridge.missing
    }),
  ])
  |> ignore
  if @bridge.truth(
      @bridge.get(
        @bridge.get(@bridge.global("process"), "argv"),
        @bridge.text(@bridge.value(2)),
      ),
    ) {
    @bridge.call(x_fs, "writeFileSync", [
      @bridge.call(x_path, "resolve", [
        @bridge.get(
          @bridge.get(@bridge.global("process"), "argv"),
          @bridge.text(@bridge.value(2)),
        ),
      ]),
      x_final_recipe,
    ])
    |> ignore
  }
  @bridge.call(@bridge.global("console"), "log", [
    @bridge.call(@bridge.global("JSON"), "stringify", [
      @bridge.object([
        ("passed", x_checks.val),
        ("failed", @bridge.value(0)),
        ("inline_script", @bridge.value(true)),
        ("actual_cli", @bridge.value(true)),
        ("browser", @bridge.value(false)),
      ]),
    ]),
  ])
  |> ignore
}
