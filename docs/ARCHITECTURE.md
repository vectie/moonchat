# MoonChat Architecture

MoonChat is a portable conversation-review contract pack built in MoonBit (`vectie/moonchat`). It consumes MoonLib's shared `moonsuite-conversation.v2` identity contract and adds a deterministic review overlay for questions, objections, proposals, required human decisions, and append-only event evidence.

The [private channel](PRIVATE_CHANNEL.md) is a sibling of the review library. The MoonBit relay accepts a paired device, and the Loppia application renders the owner's threads. Neither code path can promote a message to a review receipt. Ownership boundaries and promotion rules live in the [Product Contract](PRODUCT_CONTRACT.md) and [Responsibility and Testability](RESPONSIBILITY_AND_TESTABILITY.md).

## Package and Directory Structure

| Path | Responsibility |
| --- | --- |
| `moonchat.mbt`, `moonsuite_layout.mbt` | Product identity (`moonchat`) and thin adapters over `@moonsuite` for MoonSuite state, service, cache, temp, and book-scoped accepted-output paths. |
| `review/` | Core pure library: review bundle and record DTOs (`types.mbt`), validation (`validation.mbt`), deterministic event/record projection (`projection.mbt`), operator guidance (`operator_guidance.mbt`), host authoring (`authoring.mbt`), agendas, CSV sheets, diffs, exports, and structured importers (GitHub, Slack, SARIF, notebooks, patches, JSON, text excerpts, checklists). |
| `flow_adapter/` | Native MoonFlow v2 adapter implementation (`contracts.mbt`, `execution.mbt`, `review_evidence.mbt`, `health.mbt`, `io.mbt`) for content-addressed, create-new review materialization and idempotent reconciliation. |
| `tools/intake/` | Native MoonBit intake parsers and packet generators for DOCX comments and planning, JUnit XML reports, RFC822 EML/MBOX mail threads and HTML/MIME text, subtitles (SRT/VTT), and local review workbenches. |
| `tools/review_web/` and `tools/pages/` | Separate MoonBit JS-target sub-module (`tools/review_web/moon.mod`) compiled into self-contained HTML/JS assets under `tools/pages/` for offline reading packets, local decision forms, and mailbox workbenches. |
| `cmd/` | Native CLI entry points: `cmd/main` (minimal entrypoint), `cmd/moonflow_adapter` (MoonFlow v2 binary), and focused review utilities (`cmd/review_compose`, `cmd/review_export`, `cmd/review_decide`, `cmd/review_sheet`, `cmd/review_docx`, `cmd/review_mbox`, and sibling importers/editors). |
| `pack.json`, `schemas/`, `policies/`, `workflows/`, `providers/` | Declarative pack manifest, JSON Schemas for bundle input and record output, authority policy, workflow lifecycle, and MoonFlow adapter port specification. |
| `scripts/` | Verification scripts in `.mbtx` and shell (`fresh-suite-product-home-smoke.sh`, `build-review-web.mbtx`, and targeted intake/editing verifiers). |

## Data and Control Flow

1. **Intake and Agenda Preparation**: Producers either construct a review bundle directly via the pure `review` host-authoring API (see [review/README.mbt.md](../review/README.mbt.md)) or curate local evidence (transcripts, CSV sheets, DOCX comments, patches, JUnit, Slack, GitHub, email, subtitles) through `review/` and `tools/intake/` CLIs. All intake and authoring paths emit pending reviews and never fabricate human receipts.
2. **Validation and Projection**: `review/validation.mbt` verifies `moonsuite-conversation.v2` bindings, source artifact digests, participant roles, objection coverage, and human decision receipts. `review/projection.mbt` deterministically projects immutable events and a `conversation-review-record@1.0.0` outcome (`pending_review`, `rejected`, or `accepted-knowledge`), paired with plain-language recovery guidance from `review/operator_guidance.mbt`.
3. **Durable Materialization (`flow_adapter/`)**: `cmd/moonflow_adapter` exposes `capability`, `execute`, `reconcile`, and `health` over `moonflow.adapter.v2`. Execution writes create-new event files under `.moonsuite/products/moonchat/reviews` and an idempotency receipt under `.moonsuite/products/moonchat/idempotency`. Earlier event files are never overwritten. Later revisions link the prior bundle artifact and digest into a new content-addressed version directory.
4. **Consumer Projection**: Host applications render the decision prompt and final `review_projected` guidance according to the [Consumer UX Contract](CONSUMER_UX.md).

## Boundaries and Authority

- **MoonLib** owns `moonsuite-conversation.v2` and shared `@moonsuite` layout resolution. MoonChat imports `vectie/moonlib` without forking its base DTOs or concatenating product paths manually.
- **Authority separation**: Per [conversation-review-authority.md](../policies/conversation-review-authority.md), `moonchat/conversation.review.record@0.1.0` requires only `workspace-mutation` authority. Agent participants may ask questions, object, and propose, while only named human participants can sign decision receipts. Unanimous human approvals are required before the adapter emits `accepted-knowledge`.
- **External product boundaries**: MoonClaw executes agents and models, MoonDesk renders desktop projections, MoonTown coordinates host collaboration, MoonFind drives stakeholder review workflows, and MoonBook owns durable accepted book truth and closure checks. The review module has no UI framework dependency, no model-provider dependency, and no `/apps/moonchat` surface.

## Canonical Interfaces

- **Operation**: `moonchat/conversation.review.record@0.1.0`
- **Input schema**: `moonchat/conversation-review-bundle@1.0.0` ([schemas/conversation-review-bundle.schema.json](../schemas/conversation-review-bundle.schema.json))
- **Output schema**: `moonchat/conversation-review-record@1.0.0` ([schemas/conversation-review-record.schema.json](../schemas/conversation-review-record.schema.json))
- **Adapter port**: `moonchat-review-v1` over `moonflow.adapter.v2` ([providers/moonflow-review-adapter.port.md](../providers/moonflow-review-adapter.port.md))
- **Workflow contract**: `moonchat.portable-conversation-review.v1` ([workflows/portable-conversation-review.md](../workflows/portable-conversation-review.md))
