# MoonChat product contract

Class: personal messaging and review library
Maturity: private Android pilot and native review v1
Last reviewed: 2026-12-15

## Outcome

MoonChat turns a versioned conversation review bundle into replayable,
append-only review evidence without creating another conversation or agent
runtime.

## Ownership

MoonLib continues to own the base `moonsuite-conversation.v2` contract.
MoonChat owns the private channel and the overlay required to review a source artifact:
participant and turn bindings, questions, objections, proposals, decision
requirements, named-human receipts, immutable event evidence and the projected
review status.

MoonClaw owns live agent conversations and execution. MoonDesk owns their
desktop projection. MoonBook owns accepted durable book knowledge. MoonChat
does not call any of them and does not need its own Rabbita application.

## Capability status

| Capability | Status |
| --- | --- |
| Product identity and suite-layout helpers | available |
| MoonLib conversation identity consumption | available |
| Portable review bundle/record v1 | available |
| Pure source-bound host authoring and exact predecessor supersession | available |
| Append-only, content-addressed review journal | available |
| MoonFlow v2 execute/reconcile/health adapter | available |
| MoonFind stakeholder-review consumption | intended integration |
| MoonBook closure/import consumption | intended integration |
| Single-owner private channel, HTTPS relay and Loppia Android inbox | [available for local testing](PRIVATE_CHANNEL.md) |
| Agent or model runtime | excluded |

Conformance: **L1 structured** as a portable callable review capability.
The handset has a separate acceptance path. Opening or replying to a message
never supplies a named reviewer's approval.

## Canonical identities

- Operation: `moonchat/conversation.review.record@0.1.0`
- Input: `moonchat/conversation-review-bundle@1.0.0`
- Output: `moonchat/conversation-review-record@1.0.0`
- Adapter: `moonchat-review-v1`
- Protocol: `moonflow.adapter.v2`

The adapter claim ceiling is `accepted-knowledge`, but that is a ceiling rather
than a default. Missing/deferred decisions remain `pending_review`. A rejection
remains research evidence. Only complete approvals from the named human
reviewers produce an accepted record.

## Import, export and versioning

The JSON input and output schemas are the portable import/export boundary.
Every version binds the source artifact, source digest and source revision.
Later versions may bind a previous bundle artifact and digest. The adapter
writes create-new event files under a content-addressed version directory and
never updates an earlier event.

Consumer-specific projection remains outside MoonChat:

- MoonFind may construct the bundle and bind its review work item to this
  operation.
- MoonBook may use an accepted record as closure evidence, but separately
  decides whether and how to import material into a book.
- MoonTown may author source-bound collaboration reviews using the pure
  `review` package. Authoring exports remain pending and cannot create human
  receipts. The host verifies constituent snapshots, retains prior versions,
  and presents the review within its existing controls.

The [authoring guide](../review/README.mbt.md) contains an executable example,
source/authority boundaries and the delivered local-workspace build workflow.
The authoring API leaves every existing wire contract and schema version intact.
The static schema's base-conversation constant follows the pinned MoonLib
runtime (`moonsuite-conversation.v2`). This corrects the obsolete v1 constant.
It does not change MoonChat's bundle, record, operation or schema version.
The structural decoder remains unchanged. A legacy v1 binding can still be
decoded as data, but validation and authoritative projection require the current
MoonLib binding, as they already did before the authoring API was added.

## Verification

```sh
moon test review
moon test flow_adapter --target native
moon check
moon info
moon fmt
scripts/fresh-suite-product-home-smoke.sh
```

## Product decision

MoonChat is now a callable contract pack, not a standalone application.
Promotion to a user-facing application is still unjustified. A future UI would
require a distinct user journey that cannot be cleanly projected by an
existing host. Repository existence alone is not a reason to create one.

## Explicit decision completion

The [decision-form workflow](REVIEW_DECISIONS.md) prepares source-bound blank
choices with retained objections and validates local unverified submissions.
The host-only application API requires an independently verified reviewer
identity and preserves other decisions. The CLI cannot create qualifying
receipts. Authentication, storage and receipt return remain host responsibilities.

## Local transcript evidence intake

The [WebVTT workflow](REVIEW_VTT_IMPORT.md) binds selected timestamped meeting
cues to exact original transcript bytes through the existing agenda composer.
Selections create pending review requirements, never authenticated speaker
claims or reviewer receipts. The consuming host still owns identity and acceptance.

## Candidate source editing

The [review-linked text editing workflow](REVIEW_TEXT_EDITS.md) turns explicit
exact-quote replacements into candidate UTF-8 content and a pending linked
revision. It retains all discussion and named requests without declaring any
objection resolved. The original review and receipts remain historical evidence.
The producer still owns storage, authenticated decisions and receipt delivery.

## Local patch review intake

The [unified-diff workflow](REVIEW_PATCH_IMPORT.md) catalogs a saved textual patch
and turns explicitly selected file hunks into editable pending review items.
Exact patch bytes, literal file headers, additions/deletions and hunk coordinates
remain bound as evidence. No patch is applied and no checkout or approval is
inferred. Existing composition and decision-form consumers accept the result.
