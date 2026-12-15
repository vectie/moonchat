# MoonChat Engineering Handoff

## 2026-12-15 · Private channel

The [phone build](../PRIVATE_CHANNEL.md) consumes the adjacent Loppia checkout through its own MoonBit workspace. Keep the signing key, pinned TLS identity and package stable across upgrades. Read old millisecond strings as well as numbers. Use a separate store for emulator tests so the test client cannot consume the owner's ticket. Wait for launchd to finish unloading the old relay before bootstrapping its replacement.

This document records the active entry points, verification commands, and operational constraints for working in `vectie/moonchat`.

## Entry Points

- **Root module**: `moon.mod` (`vectie/moonchat`, dependencies: `moonbitlang/async`, `moonbitlang/x`, `vectie/moonlib`).
- **Core review library**: `review/` (public surface tracked in `review/pkg.generated.mbti` and documented with runnable examples in [review/README.mbt.md](../review/README.mbt.md)).
- **MoonFlow v2 adapter**: `flow_adapter/` and `cmd/moonflow_adapter/`.
- **Native intake and CLI tools**: `tools/intake/` and `cmd/review_*` (`cmd/review_compose`, `cmd/review_export`, `cmd/review_decide`, `cmd/review_docx`, `cmd/review_mbox`, `cmd/review_sheet`, `cmd/review_patch`, `cmd/review_slack`, and sibling commands).
- **Web packet assets**: `tools/review_web/` (separate MoonBit JS-target module) compiled into `tools/pages/*.generated.js` via `scripts/build-review-web.mbtx`.
- **Contract and boundary references**: [Product Contract](../PRODUCT_CONTRACT.md), [Architecture](../ARCHITECTURE.md), [Consumer UX](../CONSUMER_UX.md), and [Responsibility and Testability](../RESPONSIBILITY_AND_TESTABILITY.md).

## Build and Verification Commands

Run focused checks before and after editing review contracts or adapter behavior:

```sh
moon check
moon test review
moon test flow_adapter --target native
moon test tools/intake --target native
moon info
moon fmt
```

Run layout smoke verification whenever product-home or `@moonsuite` path resolution changes:

```sh
scripts/fresh-suite-product-home-smoke.sh
```

Rebuild and verify web controller bundles after modifying `tools/review_web/`:

```sh
moon run scripts/build-review-web.mbtx
```

Targeted workflow verifiers live under `scripts/`:

- `scripts/verify-intake.mbtx`
- `scripts/verify-decision-form.mbtx` and `scripts/verify-decision-form.sh`
- `scripts/verify-checklists.mbtx`
- `scripts/verify-json-edits.mbtx`
- `scripts/verify-text-edits.mbtx`
- `scripts/verify-patch-import.mbtx`
- `scripts/verify-slack-import.mbtx`

## Operational and Development Notes

- **Interface stability**: Inspect `pkg.generated.mbti` and `review/pkg.generated.mbti` after running `moon info`. Downstream MoonSuite products consume public types and functions directly, so every public API change must be deliberate.
- **Path resolution invariant**: Resolve all product state, service, cache, temp, and accepted-output paths through `@moonsuite` in `moonsuite_layout.mbt`. Never concatenate `.moonsuite` paths manually. When a `books/<book-id>` root is selected, product state resolves through the owning suite root while accepted outputs stay book-scoped.
- **Append-only evidence invariant**: Never mutate previously written event files under `.moonsuite/products/moonchat/reviews`. Revisions must create a new content-addressed version directory linked to the predecessor artifact and digest.
- **Authority invariant**: CLI tools, importers, editors, and host authoring exports always produce pending reviews. They must never fabricate or transfer human decision receipts across content edits.
- **Schema alignment**: `flow_adapter/schema_alignment_wbtest.mbt` checks alignment between runtime DTOs, `schemas/*.schema.json`, and the pinned MoonLib `moonsuite-conversation.v2` contract. Keep both JSON Schemas and whitebox tests in sync when evolving contract fields.
- **No standalone app**: Do not add a Rabbita desktop UI or `/apps/moonchat` entrypoint. Ordinary user journeys belong to producing and receiving host products (MoonFind, MoonBook, MoonTown) and are qualified under [UI-to-UI Use Cases](../qualification/UI_TO_UI_USE_CASES.md).
- **Uninstall preservation**: Changes to workspace storage layout must preserve user review evidence as required by [UNINSTALL.md](../../UNINSTALL.md).

## 2026-12-15 · Android public channel

- A saved 0.3 LAN address must not override a signed public build. Do not try the handset loopback first. Public builds use the exact HTTPS host in the APK and port 443. Keep the device token and app signature across upgrades.
- The public edge is a durable per-owner replica. Use Nginx for TLS and the loopback-only `--edge` mode. Private async TLS is test-only. The restricted SSH command accepts channel envelopes only. The device API cannot upload inventories. After changing the MoonFish virtual host, check the MoonChat include and both authentication boundaries.
- The Mac launch job now watches messages and pulls owner replies periodically. A clean idle exit is expected. Check the last exit code and compare IDs before troubleshooting the phone. See `docs/PRIVATE_CHANNEL.md`.

## 2026-12-15 · Mobile subscription

- Upgrade the edge and the Nginx include before the 0.5.0 APK. Forward X-MoonChat-Count and keep the timeout above the 50-second watch window. The count assumes the complete append-only timeline. A filtered or paginated inbox needs a separate cursor.
- An idle 204 is expected. On STEPX Neo a 499 appeared about five seconds after Home and screen sleep with the process still present. Test network delivery while locked and after process removal before claiming system push. An immediate fetch on resume can conceal the interruption. See the timestamped tests and vendor contact in `docs/PRIVATE_CHANNEL.md`.
- Use the optional `--edge --trial` inbox for a second test handset. Never replace the existing device digest to run a comparison. The Redmi K60 showed as an authorized ADB device but HyperOS could still reject the separate USB installation prompt. Check the package path and installed hash before attributing a missing notification to the transport.
