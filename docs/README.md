# MoonChat documentation

- [Curate local Slack daily messages](REVIEW_SLACK_IMPORT.md): catalog supported
  snapshots and archival warnings, then select quoted evidence for named review.

- [Compare review revisions and source text](REVIEW_COMPARISONS.md): inspect
  numbered source edits with context alongside discussion and decision changes.
- [Import GitHub review threads](REVIEW_GITHUB_IMPORT.md): bring selected local
  REST comment exports into editable agendas with original code and reply context.

- [Offline source-inclusive review packets](REVIEW_HTML_PACKETS.md): export a
  self-contained HTML reading and print view with source, discussion and receipts.
- [Revise received host reviews](REVIEW_REVISIONS.md): reopen a portable bundle
  without its original agenda and preserve host identities in a pending revision.
- [Spreadsheet review editing](REVIEW_SHEETS.md): export, edit and import
  structured comments, evidence references and named decision requests as CSV.
- [Selected source excerpts](REVIEW_EXCERPTS.md): turn explicit transcript line
  selections into cited, editable agenda items without inferring decisions.
- [Editable review agendas](REVIEW_AGENDA.md): prepare, preview and revise a
  pending review against local artifact bytes.
- [Product contract](PRODUCT_CONTRACT.md): ownership, authority, canonical
  IDs, consumers and promotion boundary.
- [Architecture](ARCHITECTURE.md): module structure, data flow, authority
  boundaries and canonical interfaces.
- [Engineering handoff](project/HANDOFF.md): entry points, verification
  commands and operational invariants.
- [Portable review workflow](../workflows/portable-conversation-review.md):
  import, decision and projection lifecycle.
- [Review authority policy](../policies/conversation-review-authority.md):
  agent-versus-human decision boundary.
- [MoonFlow adapter port](../providers/moonflow-review-adapter.port.md):
  execute, reconcile and short-lived health contract.
- [Root README](../README.mbt.md): implementation map and focused checks.
- [UI-to-UI use cases](qualification/UI_TO_UI_USE_CASES.md): qualification
  through MoonFind and MoonBook's existing Rabbita surfaces, with no duplicate
  MoonChat application.

MoonChat intentionally has no standalone application. MoonFind and MoonBook
consume its portable artifacts through their own product workflows.

- [Refresh imported GitHub discussion](REVIEW_GITHUB_REFRESH.md): carry later
  replies into an edited agenda with explicit three-way conflict reports.

- [Import local SARIF analyzer findings into a review agenda](REVIEW_SARIF_IMPORT.md)

- [Import Word comments with anchored passages](REVIEW_DOCX_COMMENTS.md)

- [Review saved Jupyter notebook cells](REVIEW_NOTEBOOK_IMPORT.md): select decoded
  code, explanations and saved outputs while binding the original notebook.

- [Read Word comments beside their source](REVIEW_DOCX_PACKETS.md): generate a
  source-linked offline HTML packet before selecting DOCX comments for import.

- [Compare Word comment revisions](REVIEW_DOCX_COMPARISONS.md): inspect retained
  dissent, changed passages and exact old/new DOCX identities before re-review.

- [Plan Word review decisions beside their source](REVIEW_DOCX_PLANNING.md): inspect
  curator notes, proposed named-human requests and exact passages before import.

- [Carry selected Word review requests onto a new revision](REVIEW_DOCX_REPLANNING.md):
  explicitly keep, remap or drop previous selections and reuse their curated requests.

- [JUnit test evidence intake](REVIEW_JUNIT_IMPORT.md)

- [Review changes between retained JUnit reports](REVIEW_JUNIT_COMPARISONS.md):
  compare complete case evidence and select differences into named review requests.

- [Reuse a review checklist](REVIEW_CHECKLISTS.md): discover role and text slots,
  then prepare fresh source-bound agendas for different artifacts and reviewers.
# Structured source changes

- [Curate a standalone email](REVIEW_EML_IMPORT.md): catalog original RFC822 EML
  bytes and explicitly select quoted content into digest-bound pending review.

Use [review-linked JSON edits](REVIEW_JSON_EDITS.md) to change selected typed
values, preview the full candidate and reopen its linked pending review.

- [Review original SubRip cues](REVIEW_SRT_IMPORT.md): source-bound explicit cue selection, native preview and pending bundle.
