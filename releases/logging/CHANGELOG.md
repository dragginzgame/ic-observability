# Logging changelog

This is the canonical ledger for the independent `logging` release group.
Shared Metrics/Logging release history through 0.23.0 remains once in the
[shared historical ledger](../history.md#0230---2026-10-31).
Logging's independent release series begins at 0.23.1. Future Logging notes
belong here.

## [0.26.7] - 2026-12-05

### 📚 Documentation

- Retire the 0.18–0.23 integration guides and direct readers to the current
  recorder and checkpoint contracts. [Observability #148 — Retire historical 0.18–0.23 migration guides from current integration docs](https://github.com/dragginzgame/ic-observability/issues/148)
- Preserve the 0.24 compiler migration guide with its historical release notes. [Observability #149 — Separate retired Wire fixtures and Metrics release-line instructions from current guidance](https://github.com/dragginzgame/ic-observability/issues/149)

### 🛠️ Tooling

- Adopt Toko Tooling 0.48.3 and update the line-count command to `tcloc`.
- Retain IC Build 0.83.0 until release-editor qualification of 0.87.8. Defer
  cargo-sort 2.1.5 and cargo-sort-derives 0.16.0 to formatting-tool qualification.

## [0.26.6] - 2026-12-04

### 📚 Documentation

- Use the Logging 0.26 dependency line in the quick start so the retained-byte
  example is available. Consolidate contributor validation and release guidance.
- Adopt Toko Tooling 0.47.7 and point maintainers to its snapshot adoption guide.

### 🛠️ Tooling

- Require the prepared Logging changelog version at release preflight.
- Keep IC Build 0.83.0 pending release-editor qualification for 0.87.8. Defer
  cargo-sort 2.1.5 and cargo-sort-derives 0.16.0 to formatting-tool qualification.

## [0.26.5] - 2026-12-03

### 🛠️ Tooling

- Adopt Toko Tooling 0.47.5 and its Markdown line-count reporting.
- Keep IC Build 0.83.0 until the 0.87.8 release editor is qualified. Defer
  cargo-sort 2.1.5 and cargo-sort-derives 0.15.0 to native formatting-tool
  qualification.

### 📚 Documentation

- Put current Logging release and publication commands in the maintainer
  guide and link completed deliveries from a history index.
  [#146 — Separate the Metrics and Logging release guide from delivery history](https://github.com/dragginzgame/ic-observability/issues/146)
- Link the current handoff to the installed tooling snapshot and date the
  recorded Linux qualification.
  [#147 — Remove the stale tooling version from the current handoff](https://github.com/dragginzgame/ic-observability/issues/147)

## [0.26.4] - 2026-12-02

### 🛠️ Tooling

- Adopt Toko Tooling 0.47.3 and its publication hook context.
- Remove the retired qualification root from the native-source fixture.
  [#145 — Remove the retired qualification-root specimen from native source tests](https://github.com/dragginzgame/ic-observability/issues/145)
- Keep the qualified IC Build 0.83.0 editor. Defer 0.87.8 to release-editor qualification.

## [0.26.3] - 2026-12-01

### 🛠️ Tooling

- Leave retired release variable checks to Toko Tooling and keep the consumer's
  group selection, runner argument, roster, and publication probes.
  [#144 — Remove the consumer smoke-test loop for retired release variable names](https://github.com/dragginzgame/ic-observability/issues/144)
- Keep Toko Tooling 0.47.0 and IC Build 0.83.0 for this release. Defer Toko
  Tooling 0.47.1 to the next snapshot adoption and IC Build 0.87.8 to
  release-editor qualification.

## [0.26.2] - 2026-11-30

### 🛠️ Tooling

- Remove the feature-name ban and keep the Wire dependency declaration checks.
  [#143 — Remove the native-wire spelling ban and its synthetic regression fixture](https://github.com/dragginzgame/ic-observability/issues/143)
- Keep the qualified IC Build 0.83.0 editor. Defer 0.87.8 to release-editor qualification.

## [0.26.1] - 2026-11-29

### 🛠️ Tooling

- Adopt Toko Tooling 0.47.0 and run native CI on Linux x86-64 and Apple Silicon.
- Archive canonical setup logs once per native evidence archive while preserving
  failure status and recovery collection.
  [#142 — Remove duplicate setup logs after migrating native evidence readers](https://github.com/dragginzgame/ic-observability/issues/142)
- Keep the qualified IC Build 0.83.0 editor. Defer 0.87.8 to release-editor qualification.

## [0.26.0] - 2026-11-26

### ⚠️ Breaking

- Exhaustive matches on `AppendError` and `RestoreError` must handle the new
  `RetainedByteBudgetExceeded` variant. Existing count-and-text limits and
  checkpoints keep their behavior.

### ➕ Added

- Add one retained-byte budget for `Log`, with a fixed per-row metadata charge,
  constant-time usage and validated checkpoint restoration.
  [#141 — Support a single retained-byte budget and constant-time usage for Log](https://github.com/dragginzgame/ic-observability/issues/141)

### 🛠️ Tooling

- Adopt Toko Tooling 0.46.5. Package inventory now selects the root workspace by default.
- Keep the qualified IC Build 0.83.0 editor. Defer 0.87.8 to release-editor qualification.

## [0.25.21] - 2026-11-25

### 🛠️ Tooling

- Adopt Toko Tooling 0.46.4, including its Cargo workspace admission and
  publication evidence path fixes.
- Retain the qualified IC Build 0.83.0 release editor. Defer 0.87.7 to the
  next release-editor qualification.

### 🗑️ Removed

- Remove the `make msrv` alias. Use `make compiler-check` to admit the pinned compiler.

## [0.25.20] - 2026-11-20

### 🛠️ Tooling

- Adopt Toko Tooling 0.46.0 and its consolidated release version helper.
- Apply the shared Rust type headers and function spacing to Logging.
- Retain qualified IC Build 0.83.0, cargo-sort 2.1.4 and cargo-sort-derives
  0.14.1. Defer 0.87.6 to editor qualification and 2.1.5 / 0.15.0 to
  formatter qualification.

## [0.25.19] - 2026-11-20

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.23 and its caller-owned Cargo network policy.
- Preserve the caller's Cargo network settings in dependency and release
  fixtures while retaining lockfile, refusal, and recovery checks.
  [Observability #140 — Stop forcing Cargo offline in repository-owned checks](https://github.com/dragginzgame/ic-observability/issues/140).
- Retain the qualified IC Build 0.83.0 release editor and cargo-sort 2.1.4 /
  cargo-sort-derives 0.14.1 formatters. Defer 0.87.6 to release-editor
  qualification and 2.1.5 / 0.15.0 to formatter qualification.

## [0.25.18] - 2026-11-20

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.22. Audit workspace lint inheritance and keep the
  shared function-length policy.
- Retain qualified cargo-sort 2.1.4, cargo-sort-derives 0.14.1 and IC Build
  0.83.0. Defer their optional updates to dedicated tool qualification.

## [0.25.17] - 2026-11-19

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.21, including its workspace Clippy policy and return
  spacing in Logging code, tests and examples.
- Retire the historical Wire qualification directory from native source
  selection. Release history links to the archived references.
- Retain qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1. Defer newer
  versions to dedicated editor and formatter qualification.

## [0.25.16] - 2026-11-19

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.18 and verify the existing Wasm checks.
- Remove the historical release-batch measurement mode. The ordinary fixture
  still exercises uncertain-upload recovery.
- Retain qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1. Defer newer
  versions to dedicated editor and formatter qualification.

## [0.25.15] - 2026-11-19

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.16 for the shared workspace. Logging's unit-test
  guards retain their existing scope.
- Retain qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1. Defer newer
  versions to dedicated editor and formatter qualification.

## [0.25.14] - 2026-11-19

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.15. CI setup diagnostics omit bare Bearer values and
  labeled payloads from console output and retained logs. Place Rust module
  declarations before imports.
- Retain the qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1. Defer
  0.87.5 and 0.15.0 to their next dedicated editor and formatter qualification.

## [0.25.13] - 2026-11-18

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.8 and its shared diagnostic sanitizer. Keep locked
  dependencies while preserving caller-selected Cargo network settings.
- Reject incomplete package-document inventories and redact URL fragments/queries
  from setup output and artifacts. Fixes
  [Observability #138](https://github.com/dragginzgame/ic-observability/issues/138) and
  [Observability #139](https://github.com/dragginzgame/ic-observability/issues/139).
- Align test-module layout and remove an unused broad lint allowance;
  product APIs and behavior remain unchanged.
- Supplier review retains current num-bigint 0.5.1, Serde 1.0.229 and cargo-sort
  2.1.4. Defer optional IC Build 0.87.4 and cargo-sort-derives 0.15.0 to the next
  requested tooling-maintenance pass; qualified 0.83.0 and 0.14.1 remain selected.

## [0.25.12] - 2026-11-18

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.3 with frozen-batch timing summaries and publication
  package-count observations; keep the three fresh selected-package gates.
- Remove orphaned npm configuration while preserving dependency-exclusion coverage.
  [Observability #137](https://github.com/dragginzgame/ic-observability/issues/137).
- Review published suppliers: num-bigint 0.5.1, Serde 1.0.229 and cargo-sort 2.1.4
  remain current. Retain qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1;
  defer optional 0.87.4 and 0.15.0 upgrades to the next requested tooling-maintenance
  pass. No production dependencies or product APIs change.

## [0.25.11] - 2026-11-17

### 🛠️ Tooling

- Adopt published toko-tooling 0.45.0 through the authenticated exporter. Keep
  selected-package release checks and independent metadata ownership; receive
  the shared group metadata helper's byte-checked TOML parse reuse.
- Pre-release supplier review retains qualified IC Build 0.83.0 and
  cargo-sort-derives 0.14.1. Available 0.87.4 and 0.15.0 are optional upgrades
  deferred to the next requested tooling maintenance pass; current product
  and test dependency selections remain unchanged.

## [0.25.10] - 2026-11-17

### 🧹 Cleanup

- Reconstruct CI and delivery around fresh admission, strict lint and selected
  product checks. Move tooling qualification out of deployment; retain final-version
  archives, source custody and interrupted/uncertain-publication recovery.
  [Observability #136 — Reconstruct CI and release tooling](https://github.com/dragginzgame/ic-observability/issues/136).

- Keep the qualified supplier selections for this release. Registry review confirms
  toko-tooling 0.44.11, num-bigint 0.5.1, Serde 1.0.229 and cargo-sort 2.1.4.
  Defer optional IC Build 0.87.3 and cargo-sort-derives 0.15.0 to the next
  requested tooling-maintenance boundary; retain
  the qualified metadata editor 0.83.0 and formatter 0.14.1.

## [0.25.9] - 2026-11-17

### 🛠️ Tooling

- Adopt published toko-tooling 0.44.11 through the authenticated exporter. Plain
  `toko-cloc` and `-d 0` show compact totals; repository/workspace `-d 1` adds
  crates and `-d 2` adds modules. Named crate/module selections expand immediate
  children at `-d 1`; JSON counts remain unchanged.
- Retain bounded, sanitized CI setup diagnostics with original failure status,
  explicit hidden log selection and upload reporting. Keep full recovery archives
  for failures after setup; check the early failure paths locally.
  [Toko Tooling #387](https://github.com/dragginzgame/toko-tooling/issues/387).
- Admit the canonical exact tooling pin without a consumer pin exception; keep
  local release plans and asynchronous hosted CI separate.
- Keep the secret scan unconditional while admitting its failure-only diagnostic
  steps in the consumer CI-selection fixture.
- Pre-release registry review confirms stable toko-tooling 0.44.11, num-bigint
  0.5.1, Serde 1.0.229 and cargo-sort 2.1.4. Defer optional cargo-sort-derives
  0.15.0 to the next reviewed shared catalog adoption, retaining 0.14.1.
  Defer IC Build 0.87.3 to the next native-editor maintenance batch; retain
  qualified 0.83.0 for this delivery.

## [0.25.8] - 2026-11-15

### 🛠️ Tooling

- Adopt published toko-tooling 0.44.2 through the authenticated exporter. Plain
  `toko-cloc` now includes crate rows, matching `-d 0`; explicit `-d 1` expands
  source modules. Retained release timing reports reject malformed records.
  Keep product APIs, production dependencies and complete release gates unchanged.
- Include a focused review of delivered changes and directly affected callers
  after each successful push, using existing delivery and follow-up records.
- Pre-release registry review confirms stable toko-tooling 0.44.2, num-bigint
  0.5.1, Serde 1.0.229 and cargo-sort 2.1.4. Defer optional cargo-sort-derives
  0.15.0 to the next reviewed shared catalog adoption, retaining 0.14.1.
  Defer IC Build 0.86.0 to the next native-editor maintenance batch; retain
  the qualified 0.83.0 selection for this delivery.

## [0.25.7] - 2026-11-14

### 🛠️ Tooling

- Adopt published toko-tooling 0.43.2. Future frozen batches retain phase timings
  across failures/resumes; inspect them without rerunning delivery using
  `make release-batch-timings BATCH=...`
  ([Toko Tooling #382](https://github.com/dragginzgame/toko-tooling/issues/382)).
  Keep complete validation, source/archive admission and recovery requirements.
- Keep simulated release/publication fixtures out of the live deployment timing
  journal; nested batch fixtures retain their own observations.
- Pre-release registry review confirms stable toko-tooling 0.43.2, num-bigint
  0.5.1, Serde 1.0.229 and cargo-sort 2.1.4. Defer optional cargo-sort-derives
  0.15.0 to the next reviewed shared catalog adoption, retaining 0.14.1.
  Defer IC Build 0.86.0 to the next native-editor maintenance batch; retain
  qualified 0.83.0 and its packaged IC Host 0.76.4 lock rather than forcing
  current IC Host 0.79.0 into that supplier's graph. Revisit these dispositions
  at the next applicable release review.

## [0.25.6] - 2026-11-14

### 🛠️ Tooling

- Adopt published toko-tooling 0.43.0 through the authenticated exporter. Use
  CDPATH-independent pre-commit and hook-installation paths while preserving
  staged-only formatting, unrelated working edits and existing hook selections.
  Retain the vendor entrypoints, product dependencies and release-stage roster.
- Replace the retired Make LOC interface with the `toko-cloc` PATH launcher;
  use `-d N` for detail and select this checkout's installed reporter/tools.
- Pre-release registry review confirms stable toko-tooling 0.43.0, num-bigint
  0.5.1, Serde 1.0.229 and cargo-sort 2.1.4. Defer optional cargo-sort-derives
  0.15.0 to the next reviewed shared catalog adoption, retaining 0.14.1.
  Defer IC Build 0.84.1 to the next native-editor maintenance batch; retain
  qualified 0.83.0 and its packaged IC Host 0.76.4 lock rather than forcing
  current IC Host 0.77.2 into that supplier's graph. Revisit these dispositions
  at the next applicable release review.

## [0.25.5] - 2026-11-13

### 🛠️ Tooling

- Adopt published toko-tooling 0.42.5 and use its repaired vendor-aware fixture
  exit helper ([Toko Tooling #381](https://github.com/dragginzgame/toko-tooling/issues/381)).
  Remove the consumer workaround while retaining all 18 cleanup/retention checks,
  the existing vendor selection and the full release-stage roster.
- Pre-release registry review confirms stable toko-tooling 0.42.5, num-bigint
  0.5.1, Serde 1.0.229 and cargo-sort 2.1.4. Defer optional cargo-sort-derives
  0.15.0 to the next reviewed shared catalog adoption, retaining 0.14.1.
  Defer IC Build 0.84.1 to the next native-editor maintenance batch; retain
  qualified 0.83.0 and its packaged IC Host 0.76.4 lock rather than forcing
  current IC Host 0.77.1 into that supplier's graph. Revisit these dispositions
  at the next applicable release review.

## [0.25.4] - 2026-11-13

### 🛠️ Tooling

- Adopt published toko-tooling 0.42.4 with the existing vendor entrypoints and
  consumer-owned adapters. Use its updated Rust-tool setup and post-activation
  maintenance recovery; preserve product dependencies and the release-stage roster.

- Pre-release registry review confirms stable toko-tooling 0.42.4, num-bigint
  0.5.1, Serde 1.0.229 and cargo-sort 2.1.4. Defer optional cargo-sort-derives
  0.15.0 to the next reviewed shared catalog adoption, retaining 0.14.1.
  Defer IC Build 0.84.1 to the next native-editor maintenance batch; retain
  qualified 0.83.0 and its packaged IC Host 0.76.4 lock rather than forcing
  current IC Host 0.77.1 into that supplier's graph. Revisit these dispositions
  at the next applicable release review.

## [0.25.3] - 2026-11-13

### 🛠️ Tooling

- Adopt published toko-tooling 0.42.1 under `vendor/toko-tooling/` through the
  authenticated exporter. Update Make, CI actions, native evidence, hooks and
  release/publication callers together; retain consumer-owned scripts/policies,
  explicit group selection and tooling-drift admission before effects.
- Use the package-first dependency inventory and keep generic producer release
  checks upstream, retaining direct consumer dispatch and recovery qualification.

- Bind fixture exit probes to the consumer root under the vendor layout, retaining
  failure/premature-exit evidence and successful-cleanup assertions. A focused
  exit-boundary selection avoids repeating nested release transactions.
- Pre-release registry review confirms stable toko-tooling 0.42.1, num-bigint
  0.5.1, Serde 1.0.229 and cargo-sort 2.1.4. Defer optional cargo-sort-derives
  0.15.0 to the next reviewed shared catalog adoption, retaining 0.14.1.
  Defer IC Build 0.84.1 to the next native-editor maintenance batch; retain
  qualified 0.83.0 and its packaged IC Host 0.76.4 lock rather than forcing
  current IC Host 0.77.1 into that supplier's graph. Revisit these dispositions
  at the next applicable release review.

## [0.25.2] - 2026-11-13

### 🔧 Changed

- Format byte-budgeted export rows directly into the result after checking their
  exact encoded length, removing the per-row temporary string while preserving
  UTF-8 budgets, typed oversized-row errors and cursor continuation.

### 🛠️ Tooling

- Adopt published toko-tooling 0.41.0, its inherited Cargo/Rustdoc lint minimum
  and offline `make deps-list`. Keep display-only aliases and their allowances
  removed; preserve package identities, production graphs and existing gates.
  Publication uses admitted member manifests; group increments preserve root bytes.
- Enforce Clippy warnings through Cargo after qualifying fresh/reused native and
  Wasm artifact refusal. Keep explicit Rustdoc denial and selected-group admission.
  Generated public consumers retain only their supplier's inherited dependencies
  and integration targets, removing unused declarations and empty-library warnings.
- Keep optional test-supplier upgrades separate from the qualified frozen release
  graph. Native tool installation still admits exact versions, archive checksums
  and packaged locks; Cargo 1.100 supplies its default install lock.
- Pre-release registry review confirms current stable toko-tooling 0.41.0,
  num-bigint 0.5.1, Serde 1.0.229 and cargo-sort 2.1.4. Defer optional
  cargo-sort-derives 0.15.0 to the next reviewed shared catalog adoption, retaining
  0.14.1. Defer IC Build 0.84.0 to the next native-editor maintenance batch;
  this release retains qualified 0.83.0 and its packaged IC Host 0.76.4 lock.
  Current IC Host 0.77.0 is not forced into that supplier's selected graph.
  Revisit these dispositions at the next applicable release review.

## [0.25.1] - 2026-11-13

### 🩹 Fixed

- Refuse unsafe Make modes before group/scope selection on GNU Make 3.81,
  preserving release and publication admission on both macOS architectures.
  The existing consumer fixtures cover the failure from
  [native CI](https://github.com/dragginzgame/ic-observability/actions/runs/43398940199).

### 🛠️ Tooling

- Adopt authenticated toko-tooling 0.40.1 deployment and CI guidance. Use retained
  stage timings and focused wiring evidence when planning deployment; diagnose
  failed phases before retrying, preserving required fresh artifact/registry
  admission and existing release gates. Stage reuse and collector recovery remain
  unavailable until their input and custody contracts are qualified here.
- Registry review confirms current stable toko-tooling 0.40.1, num-bigint 0.5.1,
  serde 1.0.229, cargo-sort 2.1.4 and IC Build 0.83.0. Defer optional
  cargo-sort-derives 0.15.0 to the next reviewed shared catalog adoption; retain
  its selected 0.14.1. Keep the editor's packaged IC Host 0.76.4 lock, deferring
  optional artifacts/fs/process 0.76.5 to the next published editor adoption.
  Revisit both dispositions at the next applicable release review.

## [0.25.0] - 2026-11-13

### ⚠️ Breaking

- Require Rust 1.100.0 for native and Wasm consumers, matching the explicitly
  prepared development/release compiler. Upgrade the consumer compiler before
  adopting this release.
  [#134 — Adopt Rust 1.100.0 and the common lint policy](https://github.com/dragginzgame/ic-observability/issues/134).

### 🛠️ Tooling

- Adopt authenticated toko-tooling 0.40.0 and its common inherited lint policy.
  Preserve safe-only prohibitions and strict Clippy/Rustdoc gates, select
  individual checks instead of blanket nursery, and lint generated consumers.
  Retain the full validation roster, fresh artifact admission and recovery
  boundaries; stage reuse remains disabled.
- Registry review confirms current stable toko-tooling 0.40.0, num-bigint 0.5.1,
  serde 1.0.229, cargo-sort 2.1.4 and the selected IC Build 0.83.0 release editor.
  Defer optional cargo-sort-derives 0.15.0 to the next reviewed shared tool-catalog
  adoption; the current catalog selects 0.14.1. Keep the editor's packaged IC Host
  0.76.4 lock, deferring optional artifacts/fs/process 0.76.5 to the next published
  editor adoption. Revisit both dispositions at the next applicable release review.

## [0.24.17] - 2026-11-12

### 🛠️ Tooling

- Adopt authenticated toko-tooling 0.39.17 and its updated Cargo boundary checks
  and shared hash catalog.
  Retain both libraries' dependency-free production graphs and existing
  tooling placement; no simulator or crypto dependency is added.
  Bound LOC report labels by default and support full names with `cloc.sh --wide`,
  preserving numeric counts and full JSON labels.
  Apply explicit supplier freshness reviews before release capture, including
  the selected native release editor.
  Add explicit `make deps-update` with package/precise selectors, preserving
  normal Cargo output and default Make routing without changing release gates.
  Use directory test modules with preserved module paths and test coverage,
  removing sibling `tests.rs`/`tests/` pairs.
  Update the published release metadata editor to IC Build 0.83.0.
  Registry review found current toko-tooling 0.39.17, num-bigint 0.5.1,
  serde 1.0.229 and cargo-sort 2.1.4. Defer optional cargo-sort-derives 0.15.0
  to the next reviewed Toko tool-catalog adoption; preserve the shared 0.14.1 pin.
  IC Build 0.83.0 keeps its published IC Host 0.76.4 lock. Defer optional
  ic-host-artifacts/fs/process 0.76.5 to the next published IC Build editor
  adoption, retaining authenticated locked builds and revisiting at release review.

## [0.24.16] - 2026-11-10

### 🛠️ Tooling

- Adopt toko-tooling 0.39.7, explicitly enable the shared release interface and
  retire shared reference copies through the exporter in favour of pinned upstream links.
  Clarify product navigation, current release-line guidance and adapter ownership.
  Organise native guides by topic, repair caller links and compact the tooling summary.
  Use pinned online release-setting diagnostics in the trimmed snapshot.
  Qualify publication readback with complete distribution inputs and altered/missing-input refusals.
  [Tooling #373](https://github.com/dragginzgame/toko-tooling/issues/373).

## [0.24.15] - 2026-11-09

### 🛠️ Tooling

- Adopt authenticated toko-tooling 0.38.2 and its product/qualification placement
  rules. Retain both libraries and their package-local tests in the product
  workspace, with qualification explicitly excluded.
  [Tooling #369](https://github.com/dragginzgame/toko-tooling/issues/369).

## [0.24.14] - 2026-11-09

### 🛠️ Tooling

- Adopt authenticated toko-tooling 0.37.5, including accurate test-only LOC
  classification and refusal of obsolete LOC metadata. Migrate the baseline,
  receipt, tooling commands, variables and metadata to Toko names. Preserve
  inherited development selection and complete product release requirements.
  Explicitly protect consumer validation and metadata recipes under the new
  recipe-scoped Make admission guard.
  [Tooling #367](https://github.com/dragginzgame/toko-tooling/issues/367).

## [0.24.13] - 2026-11-09

### ➕ Added

- Retain structured diagnostic rows in a typed bounded heap history with
  count/payload-byte limits, oldest-row eviction receipts and intact refused
  inputs. Consumers retain sanitization, timestamp semantics and schema ownership;
  existing text logs and checkpoints are unchanged.
  [#131](https://github.com/dragginzgame/ic-observability/issues/131).

## [0.24.12] - 2026-11-08

### 🛠️ Tooling

- Select published toko-tooling 0.36.0 with an inherited dev-dependency and
  cargo-machete exemption, using the exact root pin and Cargo.lock. Remove the
  metadata/lock selector while preserving Logging's production graph and release gates.
- Reject missing or unknown release groups before Cargo-based tooling admission.
- Adopt committed Shared Tooling 0.31.12: retain the Bash 3.2 checksum repair,
  restrict formatting to owned workspace members, isolate release command checks,
  and admit the shared hashing inventory. LOC detail now uses `CLOC_DEPTH=0`
  for packages and larger depths for source modules.
- Cache authenticated CI tool downloads before setup and run one full-history,
  redacted Gitleaks scan per repository CI run, including documentation changes.
  Support selecting a crate or source module in the LOC report.
- Colour LOC names in terminals and show sibling scan progress on one updating
  line, preserving plain redirected output and existing counts.

### 🧪 Testing

- Isolate release fixtures from inherited batch configuration, including CI's
  empty group roster, so standard command and group recovery checks use their
  own explicit selection.

## [0.24.11] - 2026-11-06

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.31.0 with automatic captured delivery for
  explicit release groups, candidate tool setup and offline recovery. Use the
  new release-batch settings and schema-2 journals with recorded publication
  identity; retired settings refuse. Keep publication and reconciliation explicit.
- Adopt hardened snapshot/checksum admission, including rejection of NUL-containing
  checksum output. [Shared #360](https://github.com/dragginzgame/shared-tooling/issues/360).

## [0.24.10] - 2026-11-06

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.30.7 and its release-efficiency guidance.
  Preserve normal direct delivery and reject unqualified frozen-batch selection
  before release effects; keep stage reuse disabled.

## [0.24.9] - 2026-11-06

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.30.6 and enforce its shared Cargo and Rust CBOR
  boundaries, including independently generated retained-consumer workspaces.
  Keep the existing Candid checks and empty allowance policy.
- Keep publication scope overrides compatible with macOS's system Make, and
  check their exported values before tool installation or publication effects.

## [0.24.8] - 2026-11-05

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.30.4: keep formatter and LOC scratch under
  the owning target directory, preserve explicit overrides and failed diagnostics,
  and refresh LOC reporting, documentation companions and release-draft handling.
  Final-candidate stage reuse remains disabled; package/dependency versions stay
  unchanged until normal release preparation.
- Enforce the shared Candid source boundary through the existing dependency gate,
  with no allowances and group scope carried to actual crate/fixture sources.

### 🧹 Cleanup

- Compact superseded experimental evidence into topic summaries, preserving exact
  release receipts and source-distribution custody while repairing references.
  Retire raw bundles and their now-obsolete archive-checksum Make/CI stage;
  deployed formats, product checks and tool-download verification stay unchanged.

## [0.24.7] - 2026-11-05

### 🛠️ Tooling

- Select committed Shared Tooling 0.30.0 and its classified source report.
  Lint only the explicitly selected publication group on native and Wasm targets,
  preserving source admission, lint-failure stopping and upload/readback ordering.
- Declare retained-consumer fixtures as private test packages and preserve their
  complete source inputs when qualifying the independent package contracts.

## [0.24.6] - 2026-11-04

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.29.4 rules and release/evidence fixes, including
  retained-state admission around release steps. Move
  byte-budgeted export tests into their own module, retaining the example's
  Cargo target and command while separating tests from its source report.
- Prepare CI selection, compiler-policy and publication fixtures through the shared
  companion resolver, preserving helper dependencies and existing refusal checks.
- Keep retained-consumer contracts in regular Rust test files covered by formatting,
  with a focused execution entrypoint and complete default release qualification.
- Keep standalone local fixture scratch under the workspace's `target/`, retaining
  explicit temporary-root overrides and failed-input evidence.
- Allow native-evidence checks to select one recovery scenario while retaining the
  complete default run. Simplify synthetic dependency inputs without reducing
  declaration and metadata refusal coverage.
- Reject missing maintained package inputs and bound captured check commands by
  output size and lifetime. Keep default CI/release validation scratch under
  `target/`, and distinguish workspace gates from focused checks in command help.

## [0.24.5] - 2026-11-03

### 🛠️ Tooling

- Adopt Shared Tooling 0.28.2 and its common validation evidence and baseline helpers.
  Share the full CI roster with release selection and keep matched mapping
  qualification separate from routine caller checks, with sealed recovery intact.
  [#129 — Consolidate shared validation mechanics](https://github.com/dragginzgame/ic-observability/issues/129).

## [0.24.4] - 2026-11-03

### 🛠️ Tooling

- Adopt Shared Tooling 0.28.0 and independent release-validation plans. Confined
  Logging changes retain its native/Wasm package and dependency checks; shared or
  uncertain changes run the workspace gate. Preserve complete repository CI and
  require retained plan evidence for release recovery.

## [0.24.3] - 2026-11-02

### 🧹 Cleanup

- Simplify the byte-budgeted export example's stop/error state while preserving
  lossless UTF-8 continuation and typed oversized-row errors. Check Logging's
  dependency-free native/Wasm graphs separately from Metrics' feature matrix;
  retain real supplier identities in parsed release-consumer fixtures.
- Simplify shared publication and native-evidence fixtures while preserving
  archive-content rejection, diagnostic custody and dependency isolation checks.

## [0.24.2] - 2026-11-02

### 🧹 Cleanup

- Share retained-text component accounting across append, eviction and checkpoint
  admission, preserving byte ceilings and independent validation. Simplify setup
  qualification and native evidence test flows without changing the Logging API.

## [0.24.1] - 2026-11-02

### 🔧 Changed

- Adopt the committed Shared Tooling 0.27.26 snapshot: canonical Rust 1.99.1
  policy, narrower native Cargo-tool fingerprints and managed tool-build scratch.
  Preserve package dependencies, release-group isolation and retained evidence.
- Derive visitor continuation from the consumed cursor instead of storing a
  second scan watermark. Preserve paging, early-stop and retention semantics.
  Keep release/publication and evidence qualification in focused fixture flows.

## [0.24.0] - 2026-11-02

### ⚠️ Breaking

- Require Rust 1.99.1 on native and Wasm, matching the pinned development and
  release compiler. Consolidate duplicate compiler jobs while retaining native,
  Wasm, doctest, package and consumer qualification. See the
  [migration notes](https://github.com/dragginzgame/ic-observability/blob/2f598846806d2cb4920dd944ab251e69c95ed907/releases/logging/0.24.md) and
  [#124 — Adopt Rust 1.99.1 and consolidate compiler qualification](https://github.com/dragginzgame/ic-observability/issues/124).

## [0.23.7] - 2026-11-01

### 🧪 Testing

- Extend the independent operation-history model to visitor early stops and
  absent versus present-empty topic filters across append refusals, retention,
  restoration and cursor continuation. Retain the engine's existing semantics.

## [0.23.6] - 2026-11-01

### 📚 Documentation

- Add a compiled byte-budgeted text export recipe with typed oversized-row
  errors and continuation from the last emitted row. Explain that the stopping
  candidate counts as scanned, while transport/envelope limits remain host-owned.
- Demonstrate application-owned Metrics counters for log admission, truncation,
  eviction and refusal, with independent metrics-window and log lifetimes.

### 🧪 Testing

- Run the export example's UTF-8, first-row error, empty-filter and bounded-scan
  tests in ordinary Cargo tests. The heap engine, cursor API, dependency-free
  library and retained-data contract are unchanged.

## [0.23.5] - 2026-11-01

### 🔧 Changed

- Verify maintained package contents against the retrieved release source during
  publication readback. Admit consumer Make routing and declared Node/npm setup
  before release validation; run Make checks early on the native CI hosts.

### 🩹 Fixed

- Preserve failed npm/Node observations before admission or dependent setup,
  even when they print expected values. Record the Make smoke step's explicit
  outcome in native diagnostic and recovery evidence.

### 🧪 Testing

- Exercise independently corrupted UTF-8 checkpoints and add opt-in long seeded
  operation histories over the existing independent event model. The heap engine,
  public API, retained-data format and dependency-free contract are unchanged.

## [0.23.4] - 2026-11-01

### 🔧 Changed

- Retain Logging's native check names while routing reviewed prose changes to
  documentation checks ([#107 — Adopt conservative documentation-only CI selection](https://github.com/dragginzgame/ic-observability/issues/107)); full release gates remain unchanged.
- Require a clean, remotely tagged Logging release before upload. Add verified
  publication and readback-only commands that check registry state, archive
  checksum and source provenance without retrying uploads.
- Document published installation and check packaged links without relying on
  repository-only files. The heap engine and dependency-free contract are unchanged.
- Keep the publication Make entrypoint compatible with the older GNU Make
  supplied by supported macOS hosts.

## [0.23.3] - 2026-10-31

### 🔧 Changed

- Adopt Shared Tooling's complete member-catalog admission and 0.27.22 catalog
  layout. Logging release preparation updates its root requirement while
  preserving Metrics' version, requirement and release notes.
- Clarify [delivery policy](https://github.com/dragginzgame/toko-tooling/blob/12459b6029115b830b8477879d3bea2f030b6e63/rules/contributions.md#delegated-delivery) and
  explicit Cargo cleanup scope. Logging's dependency-free engine, compiler floor
  and public contracts are unchanged.

## [0.23.2] - 2026-10-31

### 🔧 Changed

- Require explicit `RELEASE_GROUP=logging` for release, resume and publication.
  Logging's canonical notes now live in this group ledger under releases/logging;
  the former crate-local path links here. Runtime contracts and the current
  package version are unchanged. See [group commands](../../docs/releases/independent-releases.md).

## [0.23.1] - 2026-10-31

### 🔧 Changed

- Give Logging its independent release and publication selection through
  `RELEASE_GROUP=logging`, preserving its current 0.23.0 identity and runtime
  contract. Metrics versions and pending notes remain untouched by Logging
  releases. See [group commands](../../docs/releases/independent-releases.md) and
  [#104 — Version Metrics and Logging independently](https://github.com/dragginzgame/ic-observability/issues/104).
