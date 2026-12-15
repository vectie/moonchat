# MoonChat

[English](README.md)

> **私人消息频道与可移植审阅记录。**
> [Loppia 手机版、配对和本地服务](docs/PRIVATE_CHANNEL.md)
> 权责边界与权威归属见 [产品契约](docs/PRODUCT_CONTRACT.md)。

MoonChat 将可审阅的对话沉淀为可移植、仅追加的证据记录。它复用 MoonLib 维护的 `moonsuite-conversation.v2` 基础标识契约，只叠加审阅所需的语义层：提问、异议、提案、必需决议与实名人工回执。

核心能力标识如下：

```text
moonchat/conversation.review.record@0.1.0
```

这一能力可以产出待审或驳回状态的研究记录。只有当每一项必需决议都拿到指定人工审阅者的有效批准回执时，系统才会签发 `accepted-knowledge`。

## 职责与边界

MoonChat 负责以下内容：

- `moonchat` 的产品标识
- 共享的 MoonSuite 状态、服务、缓存、临时与已采纳输出目录映射
- 带版本号的对话审阅包与记录契约
- 仅追加的审阅事件日志与内容寻址的版本谱系
- 代理建议与人工决议之间的权限校验
- 包内自包含的 MoonFlow v2 执行、对账与短生命周期健康检查适配器

MoonChat 不承担代理执行、模型路由、桌面界面、持久化书籍真值或协作调度任务。执行归 MoonClaw，桌面投影归 MoonDesk，已采纳的持久化内容归 MoonBook，多方协作调度归 MoonTown。

## 目录与实现结构

- `moonchat.mbt`：产品标识定义。
- `moonsuite_layout.mbt`：基于 `@moonsuite` 的薄封装，负责解析 MoonChat 产品路径。
- `review/`：可移植审阅契约、纯源码绑定的编排逻辑、校验规则与确定性投影。宿主集成示例见可执行的 [编排指南](review/README.mbt.md)。
- `flow_adapter/` 与 `cmd/moonflow_adapter/`：持久化的 MoonFlow v2 适配器。
- `pack.json`、`schemas/`、`policies/`、`workflows/`、`providers/`：能力声明与运行边界定义。
- `cmd/main/`：最小命令行入口。
- `moonchat_test.mbt`、`review/*_test.mbt` 与 `flow_adapter/*_wbtest.mbt`：聚焦契约校验与重启恢复的测试集。
- `scripts/fresh-suite-product-home-smoke.sh`：全新套件主目录行为的 Shell 冒烟脚本。

## 核心工作流

### 可编辑审阅议程与修订

处理配置或结构化数据时，[审阅联动 JSON 编辑](docs/REVIEW_JSON_EDITS.md) 会按规范指针替换显式类型值，生成候选产物并开启新一轮待审流程。原有异议与指定提问保持可见，历史批准绝不沿用。

当需要针对某条异议修改原文，[审阅联动文本编辑](docs/REVIEW_TEXT_EDITS.md) 会按精确引用片段替换留存文本，导出候选产物及关联的待审包。所有讨论条目与实名请求都会完整保留，旧回执不会转移至新版本。

手里只有宿主生成的审阅包而缺少原始议程时，[已接收审阅修订流程](docs/REVIEW_REVISIONS.md) 支持重新打开讨论并保留宿主标识，产出指向原包的新待审版本，旧回执仍作为历史记录留存。

在小型 JSON 议程中整理审阅议题并指定决议负责人后，可以直接对照本地源文件预览或编译审阅包：

```sh
moon run cmd/review_compose --target native -- preview examples/review-agenda/agenda.json examples/review-agenda/source.md
moon run cmd/review_compose --target native -- bundle examples/review-agenda/agenda.json examples/review-agenda/source.md > review.json
```

详细用法见 [议程指南](docs/REVIEW_AGENDA.md)，涵盖稳定条目键、多审阅者协作与关联修订。生成的审阅包始终处于待审状态，绝不会凭空制造人工回执。

### 表格编辑与并行合并

团队可将议程导出为 CSV，在电子表格中修改批注与决议提示，再对照留存源文件导入或预览。多条引用与多位审阅者均可直接映射，无需在单元格里手写 JSON。列格式与端到端示例见 [表格指南](docs/REVIEW_SHEETS.md)：

```sh
moon run cmd/review_sheet --target native -- export examples/review-sheet/agenda.json examples/review-sheet/source.md > initial.csv
moon run cmd/review_sheet --target native -- preview examples/review-sheet/agenda.json examples/review-sheet/source.md examples/review-sheet/edited.csv
```

两人各自修改同一份审阅表格的副本后，可按条目键与实名审阅者合并独立变更。合并预览会直接标出冲突值，便于修改后重试。新增、删除与排序规则见 [并行编辑指南](docs/REVIEW_SHEET_MERGE.md)。

### 多源证据导入

MoonChat 支持从多种离线证据中显式勾选内容进入审阅议程，且所有导入流程均不会伪造决议回执：

- **GitHub 审阅串**：从本地 GitHub REST 拉取请求评论导出中选取讨论串，保留代码上下文与提交记录，并将作者映射到现有参与者。详见 [GitHub 导入指南](docs/REVIEW_GITHUB_IMPORT.md)。
- **原文摘录**：查看带行号的转录文本，选定精确行范围并注明作者与审阅含义，直接追加为带引用的议程条目。详见 [摘录导入指南](docs/REVIEW_EXCERPTS.md)：

```sh
moon run cmd/review_extract --target native -- catalog examples/review-excerpts/transcript.txt
```

- **结构化 JSON**：通过 JSON Pointer 编目并选取嵌套产物字段，生成源码绑定的审阅包。详见 [JSON 导入指南](docs/REVIEW_JSON_IMPORT.md)。
- **Word 批注与规划**：在挑选传统 DOCX 批注前，可先生成自包含的 [Word 批注阅读包](docs/REVIEW_DOCX_PACKETS.md)，在完整逻辑文档与批注卡片之间跳转，同时保留原压缩包摘要。此本地 Python 步骤无需原生编排器，也不会产生审阅决议：

```sh
python -B tools/review_docx/review_docx.py packet examples/review-docx/launch.docx > launch-comments.html
```

  进一步结合 [DOCX 规划包](docs/REVIEW_DOCX_PLANNING.md)，可将待议条目、审阅者问题与原文段落并排检视，用于前期草案准备。
- **JUnit 测试报告对比**：对比两份留存的 JUnit 报告，针对新增失败、缺失用例或重名歧义条目发起实名审阅，保留双份报告摘要与既有关注点。详见 [测试报告对比](docs/REVIEW_JUNIT_COMPARISONS.md)。
- **本地补丁审阅**：编目保存的统一差异文件，显式挑选文件块进入待审议程或准备空白实名决议表单。详见 [统一差异指南](docs/REVIEW_PATCH_IMPORT.md) 与 [已测 API 示例](review/PATCH_IMPORT.mbt.md)。
- **本地 Slack 讨论**：编目保存的 Slack 每日 JSON 数组，显式勾选记录消息作为引用证据，原始消息 ID 与线程时间戳均保持原样，归档的编辑与删除记录可见且不可误选为当前消息。详见 [Slack 导入指南](docs/REVIEW_SLACK_IMPORT.md) 与 [已测 API 示例](review/SLACK_IMPORT.mbt.md)。

### 导出、检索与源码定位

将便携审阅包与留存源文件导出为易读的 Markdown 交接文档，涵盖条目、决议、回执、谱系与投影事件：

```sh
moon run cmd/review_export --target native -- examples/review-export/pending.json examples/review-export/source.md > review.md
```

完整说明见 [导出指南](docs/REVIEW_MARKDOWN_EXPORT.md)。这种本地只读视图既不签发回执，也不替代原始审阅包 JSON 与源字节。

日常检视留存审阅时，还可配合以下工具：

- **本地检索**：使用 `cmd/review_explore` 按字面文本、类型、审阅者与结果筛选异议或待办项，每条命中记录都保留完整决议与回执，报告同时区分筛选视图与全量状态。详见 [本地检索指南](docs/REVIEW_EXPLORATION.md)。
- **源码定位阅读包**：通过 [源码联动离线包](docs/REVIEW_SOURCE_LOCATIONS.md) 将审阅条目映射到精确引用行区间，支持从原文直达异议与回执，独立的位置映射文件保证原始审阅包不被改动。
- **跨版本重定位**：原文修订后，[跨版本引用重定位](docs/REVIEW_SOURCE_RELOCATION.md) 会将未改动的段落映射到新版行区间，并在离线报告中列出未能唯一匹配的片段，供人工核对补全后再导出新包。

## 验证与测试

修改审阅契约前，运行以下聚焦检查：

```sh
moon check
moon test review
moon test flow_adapter --target native
moon info
moon fmt
```

涉及目录布局调整时，补充运行冒烟测试：

```sh
scripts/fresh-suite-product-home-smoke.sh
```

运行 `moon info` 后请核对 `pkg.generated.mbti`。其他 MoonSuite 产品可能直接依赖公开类型与函数，任何新增导出都应经过审慎评估。

## 关键约束

- 所有产品路径必须经过 MoonLib 的 `@moonsuite` 解析，禁止本地拼接路径字符串。
- 选中 `books/<book-id>` 根目录时，产品状态通过所属套件根目录解析，已采纳输出则继续限定在书籍范围内。
- MoonLib 掌控基础对话 DTO 契约，MoonChat 不得分叉或私自修改。
- 代理起草的提案与异议永远不能充当人工决议回执。
- 保持包体独立，不引入界面框架与模型供应商代码。

## 下游消费方

- **MoonTown**：协作编排器通过配套本地工作区创建源码绑定的待审包，核验快照组成并保留历史源版本，编排环节从不签发决议回执。
- **MoonFind**：导出利益相关方审阅包，并在编译后的 MoonFlow 图中消费产出的待审或已采纳记录。
- **MoonBook**：可引入已采纳记录作为 Bookkeeper 结项证据，同时保留自身的结项与采纳校验逻辑。

这些集成方均是本契约的消费者，而非新的 MoonChat 运行时或独立应用。更多专题文档见 [文档索引](docs/README.md) 与 [显式决议表单](docs/REVIEW_DECISIONS.md)。
