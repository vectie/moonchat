///|
fn label(
  commands : Array[@loppia.Draw],
  r : @loppia.Rect,
  s : String,
  sz : Double,
  col : UInt32,
  bold : Bool,
  align~ : @loppia.TextAlign = Start,
  lines~ : Int32 = 1,
) -> Unit {
  commands.push(
    TextBlock(r, s, {
      text: { size: sz, color: col, bold, },
      line_height: sz + 7,
      max_lines: lines,
      align,
    }),
  )
}

///|
fn box(x : Double, y : Double, width : Double, height : Double) -> @loppia.Rect {
  { x, y, width, height, }
}

///|
let ink : UInt32 = 0xFF191E35U

///|
let muted : UInt32 = 0xFF606780U

///|
let iris : UInt32 = 0xFF443698U

///|
let paper : UInt32 = 0xFFF5F6FAU

///|
let white : UInt32 = 0xFFFFFFFFU

///|
fn room(key : String) -> String {
  match key {
    "town" => "小镇"
    "market" => "主板观察"
    "lab" => "研究室"
    _ => "全部"
  }
}

///|
fn Model::visible(self : Model) -> Array[Post] {
  if self.selected != "" {
    return self.rows.filter(p => p.thread == self.selected)
  }
  let entries : Array[Post] = []
  let seen = Set([])
  for i = self.rows.length() - 1; i >= 0; i = i - 1 {
    let p = self.rows[i]
    if (self.channel == "all" || self.channel == p.room) &&
      !seen.contains(p.thread) {
      entries.push(p)
      seen.insert(p.thread)
    }
  }
  entries
}

///|
pub fn Model::view(
  self : Model,
  measure : (String, Double, Double, Int32) -> Int32,
) -> @loppia.View[Msg] {
  @loppia.View::surface(background=paper, fn(w, h) {
    let actions : Array[(@loppia.Rect, Msg)] = []
    let commands : Array[@loppia.Draw] = []
    fn rounded(r : @loppia.Rect, fill : UInt32, rad : Double) {
      commands.push(Rounded(r, rad, fill))
    }
    fn control(r : @loppia.Rect, s : String, msg : Msg, on : Bool) {
      if on {
        rounded(r, iris, 15)
      }
      label(
        commands,
        r,
        s,
        15,
        if on {
          white
        } else {
          muted
        },
        true,
        align=Center,
      )
      actions.push((r, msg))
    }
    fn logo(x : Double, y : Double, n : Double) {
      rounded(box(x, y, n, n), iris, n * 0.26)
      rounded(
        box(x + n * 0.17, y + n * 0.19, n * 0.59, n * 0.59),
        white,
        n * 0.3,
      )
      rounded(
        box(x + n * 0.32, y + n * 0.10, n * 0.54, n * 0.54),
        iris,
        n * 0.28,
      )
      rounded(
        box(x + n * 0.62, y + n * 0.24, n * 0.14, n * 0.14),
        0xFF8EE8CEU,
        n * 0.07,
      )
    }
    let left = 16.0.max((w - 590) / 2)
    let wide = w - 2 * left
    let right = w - left
    let home = self.selected.is_empty()
    let top = 38.0
    if self.setup {
      let x = left + 10
      let width = wide - 20
      let y = top + 22
      logo(x, y, 48)
      label(commands, box(x + 60, y, width - 60, 48), "MoonChat", 26, ink, true)
      if self.pair {
        control(box(right - 70, y, 62, 46), "返回", Back, false)
      }
      label(
        commands,
        box(x, y + 85, width, 42),
        "连接我的小镇",
        22,
        ink,
        true,
      )
      label(
        commands,
        box(x, y + 129, width, 52),
        if self.host == public_host {
          public_host
        } else {
          "输入 Mac 上的一次性配对码。"
        },
        14,
        muted,
        false,
        lines=2,
      )
      let start = if self.host == public_host { 1 } else { 0 }
      for i in start..<2 {
        let yy = y + 195 + (i - start).to_double() * 91
        label(
          commands,
          box(x, yy, width, 22),
          if i == 0 {
            "Mac 地址"
          } else {
            "配对码"
          },
          13,
          muted,
          true,
        )
        let field = box(x, yy + 29, width, 49)
        rounded(field, 0xFFE9EBF4U, 13)
        let value = if i == 0 {
          self.host
        } else if self.code == "" {
          "12 位配对码"
        } else {
          "••••••••••••"
        }
        label(
          commands,
          box(x + 14, yy + 29, width - 28, 49),
          value,
          16,
          ink,
          false,
        )
        actions.push((field, Edit(i)))
      }
      control(
        box(x, y + 385 - start.to_double() * 91, width, 48),
        if self.busy {
          "连接中…"
        } else {
          "连接"
        },
        Connect,
        true,
      )
      label(
        commands,
        box(x, y + 442 - start.to_double() * 91, width, 52),
        self.warning,
        14,
        0xFFB04327U,
        false,
        lines=2,
      )
    } else {
      let y = top + 54
      let feed = y +
        (if home { 54.0 } else { 4.0 }) +
        (if self.warning == "" { 0.0 } else { 34.0 })
      let bottom = h - (if home { 26.0 } else { 92.0 })
      let posts = self.visible()
      let contentWidth = wide - 36
      let size = if home { 14.0 } else { 16.0 }
      let heights : Array[(Int32, Double)] = []
      let mut total = 8.0
      for p in posts {
        let count = measure(
          p.body,
          size,
          contentWidth,
          if home {
            3
          } else {
            256
          },
        ).max(1)
        let height = 65.0 +
          (if home || p.thread == p.id { 36.0 } else { 0.0 }) +
          count.to_double() * (size + 7) +
          (if !home && p.thread == p.id {
            if self.source {
              112.0
            } else {
              42.0
            }
          } else {
            0.0
          })
        heights.push((count, height))
        total += height + 12
      }
      self.limit = (total + 36 - bottom + feed).max(0)
      self.offset = self.offset.min(self.limit)
      let mut yy = feed + 8 - self.offset
      for i, p in posts {
        let (count, height) = heights[i]
        let start = yy
        yy += height + 12
        if start >= bottom || start + height < feed {
          continue
        }
        let mine = p.author == "owner"
        let edge = left + 18
        let tone = match p.room {
          "market" => 0xFF06796DU
          "lab" => 0xFF98531EU
          _ => iris
        }
        let tile = box(left, start, wide, height)
        rounded(tile, if mine && !home { 0xFFECEAFEU } else { white }, 18)
        let who = if home {
          room(p.room)
        } else if mine {
          "我"
        } else {
          p.author
        }
        let chip = if who.length() >= 6 {
          99.0
        } else {
          who.length().to_double() * 14 + 18
        }
        let tint = match p.room {
          "market" => 0xFFDEF4EDU
          "lab" => 0xFFFFEEDCU
          _ => 0xFFEDEAFFU
        }
        rounded(box(edge, start + 15, chip, 24), tint, 8)
        label(
          commands,
          box(edge, start + 15, chip, 24),
          who,
          13,
          tone,
          true,
          align=Center,
        )
        if home && !mine && self.options.get("read." + p.thread) != Some(p.id) {
          rounded(box(edge + chip + 8, start + 24, 7, 7), iris, 4)
        }
        label(
          commands,
          box(right - 145, start + 15, 127, 24),
          clock(p.stamp),
          12,
          muted,
          false,
          align=End,
        )
        let mut body = start + 49
        if home || p.thread == p.id {
          label(
            commands,
            box(edge, body, contentWidth, 29),
            p.title,
            if home {
              18
            } else {
              20
            },
            ink,
            true,
          )
          body += 36
        }
        label(
          commands,
          box(edge, body, contentWidth, (size + 7) * count.to_double()),
          p.body,
          size,
          if home {
            muted
          } else {
            ink
          },
          false,
          lines=count,
        )
        if home {
          let a = start.max(feed)
          actions.push(
            (
              box(left, a, wide, (start + height).min(bottom) - a),
              Select(p.thread),
            ),
          )
        } else if p.thread == p.id {
          let proof = start + height - (if self.source { 116.0 } else { 47.0 })
          if proof + 32 >= feed && proof < bottom {
            let zone = box(edge, proof, contentWidth, 34)
            label(
              commands,
              zone,
              if self.source {
                "收起证据"
              } else {
                "证据记录  ›"
              },
              14,
              iris,
              true,
            )
            actions.push(
              (
                box(
                  edge,
                  proof.max(feed),
                  contentWidth,
                  (proof + 34).min(bottom) - proof.max(feed),
                ),
                Evidence,
              ),
            )
          }
          if self.source {
            label(
              commands,
              box(edge, proof + 34, contentWidth, 72),
              p.source,
              11,
              muted,
              false,
              lines=4,
            )
          }
        }
      }
      if posts.is_empty() {
        label(
          commands,
          box(left, feed + 74, wide, 42),
          if self.busy {
            "正在同步…"
          } else {
            "暂无消息"
          },
          16,
          muted,
          false,
          align=Center,
        )
      }
      if home && self.last != "" {
        label(
          commands,
          box(left, yy, wide, 32),
          "同步于 " + self.last,
          12,
          muted,
          false,
          align=Center,
        )
      }
      commands.push(Fill(box(0, 0, w, feed), paper))
      commands.push(
        Fill(box(0, bottom, w, h - bottom), if home { paper } else { white }),
      )
      if home {
        logo(left, top + 7, 33)
        label(
          commands,
          box(left + 43, top, wide - 136, 46),
          "MoonChat",
          23,
          ink,
          true,
        )
        actions.push((box(right - 40, top, 44, 46), Settings))
        for n in 0..<3 {
          rounded(box(right - 29 + n.to_double() * 9, top + 21, 4, 4), iris, 2)
        }
        let keys = ["all", "market", "lab", "town"]
        let span = wide / 4
        for n, k in keys {
          control(
            box(left + n.to_double() * span, y, span, 40),
            room(k),
            Tab(k),
            self.channel == k,
          )
        }
        if self.channel != "all" {
          let mute = self.options.contains("mute." + self.channel)
          let r = box(right - 131, top, 46, 46)
          commands.push(
            StrokePath(
              box(r.x + 12, top + 12, 22, 22),
              "M5 10a7 7 0 0 1 14 0v5l2 3H3l2-3z M10 21h4",
              1.8,
              iris,
            ),
          )
          if mute {
            commands.push(
              StrokePath(
                box(r.x + 12, top + 12, 22, 22),
                "M3 3L21 21",
                2.5,
                iris,
              ),
            )
          }
          actions.push((r, Mute))
        }
      } else {
        actions.push((box(left, top, 45, 46), Back))
        commands.push(
          StrokePath(
            box(left + 4, top + 11, 24, 24),
            "M15 5L8 12L15 19",
            2,
            iris,
          ),
        )
        label(
          commands,
          box(left + 44, top, wide - 92, 46),
          "讨论",
          19,
          ink,
          true,
        )
        let field = box(left, bottom + 10, wide - 80, 48)
        rounded(field, 0xFFECEEF6U, 13)
        let draft = self.options.get("draft." + self.selected).unwrap_or("")
        label(
          commands,
          box(left + 13, bottom + 10, wide - 106, 48),
          if draft == "" {
            "追问或提出异议"
          } else {
            draft
          },
          15,
          if draft == "" {
            muted
          } else {
            ink
          },
          false,
        )
        actions.push((field, Edit(2)))
        control(box(right - 70, bottom + 10, 70, 48), "发送", Send, true)
      }
      if self.warning != "" {
        label(
          commands,
          box(left, feed - 34, wide, 28),
          self.warning,
          13,
          0xFFA33E2AU,
          false,
        )
      }
      let refresh = right - (if home { 84.0 } else { 44.0 })
      actions.push((box(refresh, top, 44, 46), Refresh))
      commands.push(
        StrokePath(
          box(refresh + 11, top + 12, 22, 22),
          "M20 11a8 8 0 1 0 -2 6 M20 4v7h-7",
          2,
          if self.busy {
            muted
          } else {
            iris
          },
        ),
      )
    }
    @loppia.Frame::new(commands~, actions~)
  })
}
