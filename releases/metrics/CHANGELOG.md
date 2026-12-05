# Metrics changelog

This is the canonical ledger for the independent `metrics` release group.
Shared Metrics/Logging release history through 0.23.0 remains once in the
[shared historical ledger](../history.md#0230---2026-10-31).
Metrics and Logging each own their package version and release notes.

## [0.30.30] - 2026-12-05

### 📚 Documentation

- Retire the 0.18–0.23 integration guides and direct readers to the current
  recorder and checkpoint contracts. [Observability #148 — Retire historical 0.18–0.23 migration guides from current integration docs](https://github.com/dragginzgame/ic-observability/issues/148)
- Direct integrations to the Metrics API inventory and describe the current
  retained-client checks. Archive the 0.24–0.29 transition guides. [Observability #149 — Separate retired Wire fixtures and Metrics release-line instructions from current guidance](https://github.com/dragginzgame/ic-observability/issues/149)

### 🛠️ Tooling

- Adopt Toko Tooling 0.48.3 and update the line-count command to `tcloc`.
- Retain IC Build 0.83.0 until release-editor qualification of 0.87.8. Defer
  cargo-sort 2.1.5 and cargo-sort-derives 0.16.0 to formatting-tool qualification.

## [0.30.29] - 2026-12-04

### 📚 Documentation

- Separate current Metrics API and compiler guidance from historical adoption
  evidence, and consolidate contributor validation and release instructions.
- Adopt Toko Tooling 0.47.7 and point maintainers to its snapshot adoption guide.

### 🛠️ Tooling

- Require the prepared Metrics changelog version at release preflight.
- Keep IC Build 0.83.0 pending release-editor qualification for 0.87.8. Defer
  cargo-sort 2.1.5 and cargo-sort-derives 0.16.0 to formatting-tool qualification.

## [0.30.28] - 2026-12-03

### 🛠️ Tooling

- Adopt Toko Tooling 0.47.5 and its Markdown line-count reporting.
- Keep IC Build 0.83.0 until the 0.87.8 release editor is qualified. Defer
  cargo-sort 2.1.5 and cargo-sort-derives 0.15.0 to native formatting-tool
  qualification.

### 📚 Documentation

- Put current Metrics release and publication commands in the maintainer
  guide and link completed deliveries from a history index.
  [#146 — Separate the Metrics and Logging release guide from delivery history](https://github.com/dragginzgame/ic-observability/issues/146)
- Link the current handoff to the installed tooling snapshot and date the
  recorded Linux qualification.
  [#147 — Remove the stale tooling version from the current handoff](https://github.com/dragginzgame/ic-observability/issues/147)

## [0.30.27] - 2026-12-02

### 🛠️ Tooling

- Adopt Toko Tooling 0.47.3 and its publication hook context.
- Remove the retired qualification root from the native-source fixture.
  [#145 — Remove the retired qualification-root specimen from native source tests](https://github.com/dragginzgame/ic-observability/issues/145)
- Keep the qualified IC Build 0.83.0 editor. Defer 0.87.8 to release-editor qualification.

## [0.30.26] - 2026-12-01

### 🛠️ Tooling

- Leave retired release variable checks to Toko Tooling and keep the consumer's
  group selection, runner argument, roster, and publication probes.
  [#144 — Remove the consumer smoke-test loop for retired release variable names](https://github.com/dragginzgame/ic-observability/issues/144)
- Keep Toko Tooling 0.47.0 and IC Build 0.83.0 for this release. Defer Toko
  Tooling 0.47.1 to the next snapshot adoption and IC Build 0.87.8 to
  release-editor qualification.

## [0.30.25] - 2026-11-30

### 🛠️ Tooling

- Remove the feature-name ban and keep the Wire dependency declaration checks.
  [#143 — Remove the native-wire spelling ban and its synthetic regression fixture](https://github.com/dragginzgame/ic-observability/issues/143)
- Keep the qualified IC Build 0.83.0 editor. Defer 0.87.8 to release-editor qualification.

## [0.30.24] - 2026-11-29

### 🛠️ Tooling

- Adopt Toko Tooling 0.47.0 and run native CI on Linux x86-64 and Apple Silicon.
- Archive canonical setup logs once per native evidence archive while preserving
  failure status and recovery collection.
  [#142 — Remove duplicate setup logs after migrating native evidence readers](https://github.com/dragginzgame/ic-observability/issues/142)
- Keep the qualified IC Build 0.83.0 editor. Defer 0.87.8 to release-editor qualification.

## [0.30.23] - 2026-11-26

### 🛠️ Tooling

- Adopt Toko Tooling 0.46.5. Package inventory now selects the root workspace by default.
- Keep the qualified IC Build 0.83.0 editor. Defer 0.87.8 to release-editor qualification.

## [0.30.22] - 2026-11-25

### 🛠️ Tooling

- Adopt Toko Tooling 0.46.4, including its Cargo workspace admission and
  publication evidence path fixes.
- Retain the qualified IC Build 0.83.0 release editor. Defer 0.87.7 to the
  next release-editor qualification.

### 🗑️ Removed

- Remove the `make msrv` alias. Use `make compiler-check` to admit the pinned compiler.

## [0.30.21] - 2026-11-20

### 🛠️ Tooling

- Adopt Toko Tooling 0.46.0 and its consolidated release version helper.
- Apply the shared Rust type headers and function spacing to Metrics.
- Document host-owned metrics storage and Canic's current instruction sampling boundary.
- Retain qualified IC Build 0.83.0, cargo-sort 2.1.4 and cargo-sort-derives
  0.14.1. Defer 0.87.6 to editor qualification and 2.1.5 / 0.15.0 to
  formatter qualification.

## [0.30.20] - 2026-11-20

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.23 and its caller-owned Cargo network policy.
- Preserve the caller's Cargo network settings in dependency and release
  fixtures while retaining lockfile, refusal, and recovery checks. Use the
  same default in the Metrics README validation commands.
  [Observability #140 — Stop forcing Cargo offline in repository-owned checks](https://github.com/dragginzgame/ic-observability/issues/140).
- Retain the qualified IC Build 0.83.0 release editor and cargo-sort 2.1.4 /
  cargo-sort-derives 0.14.1 formatters. Defer 0.87.6 to release-editor
  qualification and 2.1.5 / 0.15.0 to formatter qualification.

## [0.30.19] - 2026-11-20

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.22. Audit workspace lint inheritance and keep the
  shared function-length policy.
- Retain qualified cargo-sort 2.1.4, cargo-sort-derives 0.14.1 and IC Build
  0.83.0. Defer their optional updates to dedicated tool qualification.

## [0.30.18] - 2026-11-19

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.21, including its workspace Clippy policy and return
  spacing in Metrics code, tests and the allocator-free fixture.
- Retire the historical Wire qualification directory from native source
  selection. Release history links to the archived references.
- Retain qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1. Defer newer
  versions to dedicated editor and formatter qualification.

## [0.30.17] - 2026-11-19

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.18 and verify the existing Wasm checks, including the
  allocator-free link with default features disabled.
- Remove the historical release-batch measurement mode. The ordinary fixture
  still exercises uncertain-upload recovery.
- Retain qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1. Defer newer
  versions to dedicated editor and formatter qualification.

## [0.30.16] - 2026-11-19

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.16 and consolidate the Wasm attributes on the
  allocator-free link fixture. Verify the native executable, Wasm link and
  failure cases for the retained guards.
- Retain qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1. Defer newer
  versions to dedicated editor and formatter qualification.

## [0.30.15] - 2026-11-19

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.15. CI setup diagnostics omit bare Bearer values and
  labeled payloads from console output and retained logs. Place Rust module
  declarations before imports.
- Retain the qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1. Defer
  0.87.5 and 0.15.0 to their next dedicated editor and formatter qualification.

## [0.30.14] - 2026-11-18

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.8 and its shared diagnostic sanitizer. Keep locked
  dependencies while preserving caller-selected Cargo network settings.
- Reject incomplete package-document inventories and redact URL fragments/queries
  from setup output and artifacts. Fixes
  [Observability #138](https://github.com/dragginzgame/ic-observability/issues/138) and
  [Observability #139](https://github.com/dragginzgame/ic-observability/issues/139).
- Align test-module/import layout and remove an unused broad lint allowance;
  product APIs and behavior remain unchanged.
- Supplier review retains current num-bigint 0.5.1, Serde 1.0.229 and cargo-sort
  2.1.4. Defer optional IC Build 0.87.4 and cargo-sort-derives 0.15.0 to the next
  requested tooling-maintenance pass; qualified 0.83.0 and 0.14.1 remain selected.

## [0.30.13] - 2026-11-18

### 🛠️ Tooling

- Adopt Toko Tooling 0.45.3 with frozen-batch timing summaries and publication
  package-count observations; keep the three fresh selected-package gates.
- Remove orphaned npm configuration while preserving dependency-exclusion coverage.
  [Observability #137](https://github.com/dragginzgame/ic-observability/issues/137).
- Review published suppliers: num-bigint 0.5.1, Serde 1.0.229 and cargo-sort 2.1.4
  remain current. Retain qualified IC Build 0.83.0 and cargo-sort-derives 0.14.1;
  defer optional 0.87.4 and 0.15.0 upgrades to the next requested tooling-maintenance
  pass. No production dependencies or product APIs change.

## [0.30.12] - 2026-11-17

### 🛠️ Tooling

- Adopt published toko-tooling 0.45.0 through the authenticated exporter. Keep
  selected-package release checks and independent metadata ownership; receive
  the shared group metadata helper's byte-checked TOML parse reuse.
- Pre-release supplier review retains qualified IC Build 0.83.0 and
  cargo-sort-derives 0.14.1. Available 0.87.4 and 0.15.0 are optional upgrades
  deferred to the next requested tooling maintenance pass; current product
  and test dependency selections remain unchanged.

## [0.30.11] - 2026-11-17

### 🧹 Cleanup

- Reconstruct CI and delivery around fresh admission, strict lint and selected
  product checks. Move tooling qualification out of deployment; retain final-version
  archives, source custody and interrupted/uncertain-publication recovery.
  [Observability #136 — Reconstruct CI and release tooling](https://github.com/dragginzgame/ic-observability/issues/136).

- Keep the qualified supplier selections: toko-tooling 0.44.11, num-bigint 0.5.1,
  Serde 1.0.229 and cargo-sort 2.1.4. Defer optional IC Build 0.87.3 and
  cargo-sort-derives 0.15.0 to the next requested tooling-maintenance boundary;
  retain the qualified editor 0.83.0 and formatter 0.14.1.

## [0.30.10] - 2026-11-17

### 🧹 Cleanup

- Package-only releases keep product checks and fresh publication admission while
  omitting unchanged tooling regression matrices. Shared/uncertain changes and
  full CI retain the complete roster; focused commands qualify group dispatch
  and refusal before release effects.
  [Observability #135 — Simplify release gates](https://github.com/dragginzgame/ic-observability/issues/135).

- Prepare the published exact-input validation-stage runner through the snapshot
  exporter. Release reuse remains disabled pending the shared non-Cargo receipt
  interface and consumer qualification in
  [Observability #136 — Qualify scoped validation reuse](https://github.com/dragginzgame/ic-observability/issues/136).

- Keep the qualified supplier selections for this release. Registry review confirms
  toko-tooling 0.44.11, num-bigint 0.5.1, Serde 1.0.229 and cargo-sort 2.1.4.
  Defer optional IC Build 0.87.3 and cargo-sort-derives 0.15.0 adoption; retain
  the qualified metadata editor 0.83.0 and formatter 0.14.1.

## [0.30.9] - 2026-11-17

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

## [0.30.8] - 2026-11-15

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

## [0.30.7] - 2026-11-14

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

## [0.30.6] - 2026-11-14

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

## [0.30.5] - 2026-11-13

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

## [0.30.4] - 2026-11-13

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

## [0.30.3] - 2026-11-13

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

## [0.30.2] - 2026-11-13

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

## [0.30.1] - 2026-11-13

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

## [0.30.0] - 2026-11-13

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

## [0.29.12] - 2026-11-12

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

## [0.29.11] - 2026-11-10

### 🛠️ Tooling

- Adopt toko-tooling 0.39.7, explicitly enable the shared release interface and
  retire shared reference copies through the exporter in favour of pinned upstream links.
  Clarify product navigation, current release-line guidance and adapter ownership.
  Organise native guides by topic, repair caller links and compact the tooling summary.
  Use pinned online release-setting diagnostics in the trimmed snapshot.
  Qualify publication readback with complete distribution inputs and altered/missing-input refusals.
  [Tooling #373](https://github.com/dragginzgame/toko-tooling/issues/373).

## [0.29.10] - 2026-11-09

### 🛠️ Tooling

- Adopt authenticated toko-tooling 0.38.2 and its product/qualification placement
  rules. Retain both libraries and their package-local tests in the product
  workspace, with qualification explicitly excluded.
  [Tooling #369](https://github.com/dragginzgame/toko-tooling/issues/369).

## [0.29.9] - 2026-11-09

### ➕ Added

- Account omitted typed diagnostics without constructing rejected identities.
  New scalar and measurement methods preserve canonical zero/overflow quality
  and retained state while avoiding key comparison or allocation.
  [#133](https://github.com/dragginzgame/ic-observability/issues/133).

### 🛠️ Tooling

- Adopt authenticated toko-tooling 0.37.5, including accurate test-only LOC
  classification and refusal of obsolete LOC metadata. Migrate the baseline,
  receipt, tooling commands, variables and metadata to Toko names. Preserve
  inherited development selection and complete product release requirements.
  Explicitly protect consumer validation and metadata recipes under the new
  recipe-scoped Make admission guard.
  [Tooling #367](https://github.com/dragginzgame/toko-tooling/issues/367).

## [0.29.8] - 2026-11-09

### ➕ Added

- Record typed first-admitted scalar identities and typed lexical-prefix
  measurements with borrowed updates and complete eviction/omission accounting.
  Lexical limits require a checked worst-case key budget to preserve deterministic
  identity selection. Existing string-table, fixed-recorder and report boundaries
  are unchanged. [#132](https://github.com/dragginzgame/ic-observability/issues/132).

## [0.29.7] - 2026-11-08

### 🛠️ Tooling

- Select published toko-tooling 0.36.0 through one exact root dependency and
  inherited dev-dependencies with cargo-machete exemptions. Remove the metadata
  selector and separate tooling lock; preserve production dependency boundaries,
  recorded entrypoints and complete product release requirements.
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

## [0.29.6] - 2026-11-06

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.31.0 with automatic captured delivery for
  explicit release groups, candidate tool setup and offline recovery. Use the
  new release-batch settings and schema-2 journals with recorded publication
  identity; retired settings refuse. Keep publication and reconciliation explicit.
- Adopt hardened snapshot/checksum admission, including rejection of NUL-containing
  checksum output. [Shared #360](https://github.com/dragginzgame/shared-tooling/issues/360).

## [0.29.5] - 2026-11-06

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.30.7 and its release-efficiency guidance.
  Preserve normal direct delivery and reject unqualified frozen-batch selection
  before release effects; keep stage reuse disabled.

## [0.29.4] - 2026-11-06

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.30.6 and enforce its shared Cargo and Rust CBOR
  boundaries, including independently generated retained-consumer workspaces.
  Keep the existing Candid checks and empty allowance policy.
- Keep publication scope overrides compatible with macOS's system Make, and
  check their exported values before tool installation or publication effects.

## [0.29.3] - 2026-11-05

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.30.4: keep formatter and LOC scratch under
  the owning target directory, preserve explicit overrides and failed diagnostics,
  and use the updated LOC scanner and complete documentation companions.
- Refresh canonical release-draft handling without enabling final-candidate
  stage reuse or changing package/dependency versions.
- Enforce the shared Candid source boundary through the existing dependency gate,
  with no allowances and group scope carried to actual crate/fixture sources.

### 🧹 Cleanup

- Replace superseded evidence bundles, source snapshots and per-run diaries with
  compact topic summaries. Preserve release receipts and distribution custody,
  repair historical links and explicitly retire unavailable raw qualification.
- Remove the obsolete experimental archive-checksum command and CI stage after
  retiring its inputs; retain product/recovery and tool-download integrity checks.

## [0.29.2] - 2026-11-05

### 🛠️ Tooling

- Select committed Shared Tooling 0.30.0 and its classified source report.
  Keep allocator-link qualification under test source with an explicit role,
  preserving its existing Cargo command and retained Wasm artifact identity.
- Lint only the explicitly selected publication group on native and Wasm targets.
  Keep fresh source admission, lint-failure stopping and independent upload/readback.
- Declare retained-consumer fixtures as private test packages and preserve their
  complete source inputs when qualifying the independent package contracts.

## [0.29.1] - 2026-11-04

### 🛠️ Tooling

- Adopt committed Shared Tooling 0.29.4 rules and release/evidence fixes, including
  retained-state admission around release steps. Move
  reset-window tests into their own module so file-based source reports can
  separate test bodies while preserving private access and test behavior.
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

## [0.29.0] - 2026-11-03

### ⚠️ Breaking

- Restrict Metrics to application instrumentation. Remove general ratio/rounding,
  averaging and report-query APIs, and recorder Serde traits. Canic's metrics
  adapter owns report DTOs and the shared endpoint; governed storage uses the
  explicit persistence restoration contract. Preserve recording/overflow/reset
  semantics and storage-owned retained formats. See the [migration guide](https://github.com/dragginzgame/ic-observability/blob/2f598846806d2cb4920dd944ab251e69c95ed907/releases/metrics/0.29.md).
  [#130 — Restrict Metrics to instrumentation](https://github.com/dragginzgame/ic-observability/issues/130).

## [0.28.2] - 2026-11-03

### 🛠️ Tooling

- Adopt Shared Tooling 0.28.2 and its common validation-evidence, baseline and roster
  interfaces. Keep one CI stage declaration, preserve sealed release recovery
  after version preparation, and renew matched mapping qualification explicitly.
  [#129 — Consolidate shared validation mechanics](https://github.com/dragginzgame/ic-observability/issues/129).

## [0.28.1] - 2026-11-03

### 🛠️ Tooling

- Adopt Shared Tooling 0.28.0 and independent release-validation plans. Confined
  Metrics changes retain its complete package checks; shared or uncertain changes
  run the workspace gate. Bind scope decisions and successful checks to retained
  recovery evidence while preserving full repository CI.

## [0.28.0] - 2026-11-03

### ⚠️ Breaking

- Remove `native-wire` and Metrics-owned Wire metadata. Services own report DTOs,
  schemas and generated clients; Metrics retains validated Serde and arithmetic
  without a Wire/Platform dependency. Remove feature forwarding and migrate
  enclosing report schemas through the [0.28 guide](https://github.com/dragginzgame/ic-observability/blob/2f598846806d2cb4920dd944ab251e69c95ed907/releases/metrics/0.28.md).
  [#128 — Remove Metrics' Wire metadata dependency](https://github.com/dragginzgame/ic-observability/issues/128).

### 🧹 Cleanup

- Retire Metrics-owned browser/pairing qualification and Node/npm setup. Keep
  Serde representation/refusal tests, native/Wasm graph checks and independent
  release-consumer qualification. Historical receipts retain their original scope.

## [0.27.2] - 2026-11-02

### 🧹 Cleanup

- Render retained release-consumer manifests from parsed fields, preserving real
  supplier versions and independent release assertions across TOML layouts.
  Share fixture serialization while keeping source and registry policy separate.
- Narrow archive-content fixtures while retaining integrated tamper rejection;
  flatten native-evidence assertions and remove a duplicate dependency-fixture
  baseline.

## [0.27.1] - 2026-11-02

### 🧹 Cleanup

- Separate TypeScript tool admission from setup regression fixtures while keeping
  them in release validation and TypeScript CI. Simplify registry/source fixture
  selection, native evidence collection and browser-test diagnostics without
  changing report schemas, bytes or dependency selections.

## [0.27.0] - 2026-11-02

### ⚠️ Breaking

- Select Wire 0.15 for native report metadata. Schema consumers must align
  Metrics and Wire together; Principal/Account reports use canonical Types 0.17
  or Platform 0.18 re-exports. Arithmetic, schemas, encoded bytes and the Rust
  1.99.1 floor are unchanged. See the [migration guide](https://github.com/dragginzgame/ic-observability/blob/2f598846806d2cb4920dd944ab251e69c95ed907/releases/metrics/0.27.md).

## [0.26.1] - 2026-11-02

### 🔧 Changed

- Adopt the committed Shared Tooling 0.27.26 snapshot: canonical Rust 1.99.1
  policy, narrower native Cargo-tool fingerprints and managed tool-build scratch.
  Preserve package dependencies, release-group isolation and retained evidence.
- Simplify native metadata and qualification: group optional Wire implementations,
  render fixture manifests from parsed fields, use Shared graph checks and retain
  curated reports. Separate release/publication fixture flows and remove duplicate
  compiler observations without changing schemas, encoded bytes or arithmetic.

## [0.26.0] - 2026-11-02

### ⚠️ Breaking

- Require Rust 1.99.1 on native and Wasm, matching the pinned development and
  release compiler. Consolidate duplicate compiler jobs while retaining native,
  Wasm, doctest, package and consumer qualification. See the
  [migration notes](https://github.com/dragginzgame/ic-observability/blob/2f598846806d2cb4920dd944ab251e69c95ed907/releases/metrics/0.26.md) and
  [#124 — Adopt Rust 1.99.1 and consolidate compiler qualification](https://github.com/dragginzgame/ic-observability/issues/124).

### 🧪 Testing

- Reject missing, malformed or stale published-consumer version intent before
  compiler observations; valid intent still requires exact compiler admission.

## [0.25.1] - 2026-11-01

### 🧪 Testing

- Qualify published Wire/Derive 0.14.2 for native metadata and both independent
  identity consumers. Preserve the Wire 0.14.0 minimum, canonical Types 0.16.0 /
  Platform 0.17.0 pairing, schemas, encoded bytes and arithmetic-only isolation.
  See [patch qualification](../../docs/evidence/wire-history.md).

## [0.25.0] - 2026-11-01

### ⚠️ Breaking

- Adopt Wire 0.14 for native measurement metadata. Schema consumers must align
  their Wire trait identity; numeric shapes, encoded bytes, Serde admission and
  arithmetic APIs remain unchanged. See the [migration notes](https://github.com/dragginzgame/ic-observability/blob/2f598846806d2cb4920dd944ab251e69c95ed907/releases/metrics/0.25.md).
  Fix native schema composition for
  [#120 — Align native Metrics schemas with published Wire 0.14](https://github.com/dragginzgame/ic-observability/issues/120).

### 🧪 Testing

- Qualify source composition with canonical Types 0.16/Platform 0.17, keeping
  the existing Metrics 0.24.6 registry consumer on its independent Wire 0.13
  catalog until a new publication is explicitly selected.

## [0.24.6] - 2026-11-01

### 🧪 Testing

- Extend the independent histogram restoration oracle to every subset of its
  small observation domain, with zero through four finite bounds.
- Qualify Wire/Derive 0.13.5 in both isolated identity consumers alongside the
  root lock selection, retaining the 0.13.2 minimum and existing canonical
  identity pairing. Preserve generated client schemas and encoded vectors.
  Retain published-consumer inputs and metadata in CI failure artifacts.

## [0.24.5] - 2026-11-01

### 🧪 Testing

- Extend bounded recording qualification with an independent event-journal
  model across UTF-8/key/count/byte pressure, repeated keys, omissions, clear
  operations and host window resets. Add a compiled application example that
  composes published Metrics and Logging without a dependency between libraries.
  Exercise that consumer in CI and on the Rust floor.
- Qualify published Wire/Derive 0.13.3 in the root and both independently locked
  identity consumers. Preserve the declared Wire 0.13.2 minimum, canonical Types
  0.15.1/facade 0.15.2 pairing, schemas, bytes and arithmetic-only isolation.
  Compare generated TypeScript and vectors against an executed 0.13.2 baseline;
  leave the new fixed-byte-array representation opt-in and unselected.
  See [qualification evidence](../../docs/evidence/wire-history.md).

## [0.24.4] - 2026-11-01

### 🔧 Changed

- Verify every maintained package file against the retrieved release source
  during publication readback, including source roster and original manifest.
  Reject altered, missing, extra, duplicate and symlinked archive members.
- Check consumer Make publication-mode routing and declared Node/npm versions
  during release preflight; run Make admission before native tool setup.

### 🩹 Fixed

- Preserve failed npm/Node observations before admission or dependent setup,
  even when they print expected values. Record the Make smoke step's explicit
  outcome in native diagnostic and recovery evidence.

- Require an explicit expected Metrics version for registry-only identity
  acceptance; reject stale catalogs before Cargo effects and verify the resolved
  registry version against the requested intent.

### 🧪 Testing

- Add an independently locked registry-only Principal/Account consumer for
  published Metrics 0.24.3, reusing the source probe assertions without a local
  Metrics copy. Keep Platform and endpoint integrations outside the core graph.
  Package APIs, schemas, encoded bytes and production dependencies are unchanged.

## [0.24.3] - 2026-11-01

### 🩹 Fixed

- Keep publication-mode assignment compatible with macOS's older GNU Make.
  Prepare the declared npm version before installing the locked TypeScript tools
  in CI. Library APIs, dependency selections and encoded representations are unchanged.

## [0.24.2] - 2026-11-01

### 🔧 Changed

- Adopt published Wire/Derive 0.13.2 for optional native metadata, keeping the
  canonical Types 0.15 pairing, Rust 1.91 floor, schemas, bytes and arithmetic-only
  feature isolation unchanged. Existing Wire 0.13 consumers remain compatible;
  no endpoint integration is added. See [the pairing guide](https://github.com/dragginzgame/ic-observability/blob/2f598846806d2cb4920dd944ab251e69c95ed907/releases/metrics/0.24.md).
- Use conservative documentation-only CI while retaining stable check names and
  complete release gates ([#107 — Adopt conservative documentation-only CI selection](https://github.com/dragginzgame/ic-observability/issues/107)).
  The required Shared helpers are adopted from committed 0.27.23.
- Require uploads from the clean, remotely tagged group release. Add verified
  publication and readback-only commands using Shared's registry/provenance
  helpers; failed verification never repeats an upload.
- Clarify published installation options and make packaged documentation links
  independent of the repository layout.

### 🧪 Testing

- Maintain an independently locked Principal/Account schema and byte-compatibility
  consumer with native/Wasm floor checks, outside the arithmetic graph. Type-check
  generated Metrics clients alongside the existing runtime byte conformance.

## [0.24.1] - 2026-10-31

### 🔧 Changed

- Adopt Shared Tooling's complete root member catalog and group-owned version
  requirements, with the 0.27.22 single-block catalog layout.
  Release preparation advances only the selected group's root requirement and
  rejects stale catalog entries, including unused aliases in other groups.
- Clarify delegated delivery and explicit Cargo cleanup scope. Metrics' API,
  compiler floor, feature isolation and Wire 0.13 pairing are unchanged.

## [0.24.0] - 2026-10-31

### ⚠️ Breaking

- Adopt Wire/Derive 0.13.0 for native metadata and align composed Principal/Account
  schemas with canonical Platform Types 0.15. Native schema consumers must select
  matching Metrics/Wire identities. Arithmetic, typed errors, schema shapes and
  encoded bytes are unchanged; minimal arithmetic and Wasm stay independent of
  Wire, Platform and endpoints. See [migration](https://github.com/dragginzgame/ic-observability/blob/2f598846806d2cb4920dd944ab251e69c95ed907/releases/metrics/0.24.md).

## [0.23.2] - 2026-10-31

### 🔧 Changed

- Adopt the shared peer-group release layout: Metrics owns its literal version
  and this ledger; the workspace root holds common metadata and navigation.
  Release, resume and publication require explicit `RELEASE_GROUP=metrics`.
  Coordinated history is preserved separately. Package versions and runtime
  contracts are unchanged. See [group commands](../../docs/releases/independent-releases.md).

## [0.23.1] - 2026-10-31

### 🔧 Changed

- Release Metrics and Logging independently in one workspace. Select
  `RELEASE_GROUP=metrics` (default) or `logging` for release, resume and
  publication. Existing numeric versions remain 0.23.0; arithmetic, log behavior
  and dependency boundaries are unchanged. See [group ownership and commands](../../docs/releases/independent-releases.md)
  and [#104 — Version Metrics and Logging independently](https://github.com/dragginzgame/ic-observability/issues/104).
- Adopt the committed Shared Tooling group machinery and published IC Build
  0.73.0 metadata editor through managed setup; prepare the new editor before
  using the group commands.
