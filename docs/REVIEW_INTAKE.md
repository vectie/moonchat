# Native review intake checks

The native commands in `cmd/review_*` use `tools/intake`. The browser
controllers and DOM tests live in the separate JS-target MoonBit module
`tools/review_web`. The native commands embed its checked-in output from
`tools/pages`. Run the following from the repository root with MoonBit and
Node 22.13 or later. The JS build uses Rabbita. The native binaries run
without Node.

```sh
BUILD_ROOT=/absolute/external/moonchat-build
WEB_ROOT=/absolute/external/moonchat-web-build
moon -C tools/review_web build --release --target js --target-dir "$WEB_ROOT"
moon run scripts/build-review-web.mbtx -- --target-dir "$WEB_ROOT" --check
moon build --debug --target native --target-dir "$BUILD_ROOT" cmd/review_compose cmd/review_decide cmd/review_decision_editor cmd/review_srt cmd/review_vtt cmd/review_eml cmd/review_mbox cmd/review_mbox_workbench cmd/review_docx cmd/review_junit
moon test --target native --strip --target-dir "$BUILD_ROOT" tools/intake
moon run scripts/verify-intake.mbtx -- local "$BUILD_ROOT" "$WEB_ROOT" /absolute/new-evidence-folder
```

After editing a controller, omit `--check` once to regenerate the artifacts.
Rebuild the native commands to embed the new bytes. The tests replay original
synthetic inputs, mandatory rejections and SHA-256 digests of whole accepted
responses under `tools/intake/fixtures`. The text tables store Unicode 16.0
full case-fold mappings and HTML5 named entities. Mail never runs HTML,
opens attachment filenames or resolves network references.

The local journey compares Word and JUnit examples byte for byte, checks
exclusive creation, and uses the composer to consume a recipe downloaded by
the authoring test. It also exercises mail and subtitle profiles, source changes, fresh
workbench sessions, and the decision form's hash-bound script. The loopback
test uses generated session URLs, a private temporary native lock and only
synthetic inputs. Visual browser and authenticated-host qualification remain
separate.

## Input bounds

The Word and JUnit readers share a local XML parser. It accepts 256 levels,
250,000 elements, 1,024 attributes per element, namespace URIs up to 1,024
UTF-16 code units, and 8 Mi units of expanded attribute names. JUnit imposes
a further 32-level suite limit and bounds expanded case data to 16 MiB.
Word limits aggregate full catalog quotes to 32 MiB. Its reading packet
uses bounded excerpts. External relationships, DTDs and entity declarations
cannot retrieve resources.

## Retained composer

Set `MOONCHAT_REVIEW_COMPOSER` to the absolute retained executable and
`MOONCHAT_COMPOSER_INPUTS` to its SHA-256 receipt, with two spaces between
each hash and the repository-relative path. Run the final command using
`retained` in place of `local` and a fresh evidence directory. This mode
requires the exact composer identity and source pins before and after the
run. HTML and attachment evidence are kept in separate subfolders. Missing
or mismatched pins fail the journey.
