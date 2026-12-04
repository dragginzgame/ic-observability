# Independent Metrics and Logging releases

Deploy delivers the current prepared version to GitHub first, then publishes
that same version of each selected crates.io-eligible package. Private packages
finish at GitHub. Start the next version when the next batch of work begins. The
numbered pending changelog entry selects the version before deployment; the
release command must produce exactly that number. For a Git-delivered tag with
publication outstanding, resume its publication at the existing version.

Use this guide for maintainer Git delivery, crates.io publication and recovery.
This repository uses `RELEASE_DELIVERY=direct`. Select `RELEASE_GROUP=metrics`
for `ic-metrics` or `RELEASE_GROUP=logging` for `ic-logging`. Each group
advances its own version and ledger. Group increments capture committed
source automatically. Registry publication requires an explicit command or
batch publication target.

## Release stage ownership and triggers

Each group runs `source-check`, `clippy` and `product-check` in that order under
the [validation policy](../../ci/release-validation.json). Toko Tooling owns
execution, source observations and sealed evidence.

| Guarantee | Owner and trigger |
| --- | --- |
| Compiler, snapshot, prepared tools, pins, formatting, source/package links and dependency/encoding boundaries | `source-check`, in full CI and releases |
| Warning-free all-feature code, native all targets and Wasm libraries | `clippy`, before product checks in full CI and releases |
| Arithmetic, bounds, overflow, restoration, retention, paging and sequence/time continuity | Package-local tests through `product-check`, in full CI and releases |
| Native/Wasm documentation and dependency-free feature closures; fixed Metrics allocator-free link | `product-check`, selected package in releases, both packages in full CI |
| Final-version archive compilation | `release-prepare-version`, after metadata preparation; CI checks both current-version archives once |
| Explicit group, source/index custody, independent metadata, exact commits/tags, interrupted push | Shared capture/standard release with consumer metadata hooks, every release effect |
| Registry identity, provenance and complete source readback; uncertain-upload reconciliation | Consumer publication adapter over Shared publication, every upload/readback |
| Tooling wiring, evidence failures and recovery | Focused fixtures when wiring changes; explicit `make tooling-check` or manual CI tooling input |

Ordinary development runs the affected named package tests. `make ci` runs the
three stages with workspace scope, then `package-check`. Hosted full product CI
runs on Linux x86_64 and Apple Silicon. The [host guide](../development/hosts.md)
describes the exact prose-only shortcut, security job and optional tooling checks.

Single-group delivery runs admission, lint and product checks for that group,
then prepares and compiles its final-version archive. A two-group batch repeats
that sequence for each independent group: neither product is compiled/tested
as the other group's gate. Current source/tool admission remains fresh after the
first commit. Compiler/download caches are performance aids, never proof reuse.
Publication still performs fresh source and lint admission and archive readback.

## Maintainer commands

Run from the repository root. Use `make deps-list` to inspect group membership.
Prepare local tools with `make install-tools` when needed. Use clean committed
source for a fresh release. Choose `release-patch`, `release-minor` or
`release-major` for the intended increment.

```sh
make release-version RELEASE_GROUP=metrics    # Metrics current version
make release-version RELEASE_GROUP=logging    # Logging current version
make release-files RELEASE_GROUP=logging      # NUL-delimited exact file plan
make release-patch RELEASE_GROUP=metrics      # Metrics Git delivery
make release-patch RELEASE_GROUP=logging      # Logging Git delivery
```

Every release, batch resume, publication and group metadata command requires an explicit
RELEASE_GROUP on the command line or in the environment. Missing, empty and
unknown selections refuse before setup, Cargo, validation or mutation. PACKAGE
never supplies an implicit group. Workspace-wide read-only checks need no group.

To release both groups in one batch, pass an explicit ordered roster. This
example selects verified publication. Omit `RELEASE_PUBLISH_TARGET` for Git-only
delivery. See the [shared batch guide](https://github.com/dragginzgame/toko-tooling/blob/12459b6029115b830b8477879d3bea2f030b6e63/docs/releases/release-batches.md).

```sh
make release-patch RELEASE_GROUP=metrics RELEASE_GROUPS=metrics,logging \
  RELEASE_PUBLISH_TARGET=publish-verified
```

The captured checkout under `target/release-frozen/BATCH` uses its own tools and the saved
source, group, remote and branch. Candidate setup prepares host parsers, admits
the compiler, then delegates locked fetch and Rust/editor preparation to Shared.
Subsequent preflight and resumed setup only check prepared tools. External
tool-catalog overrides refuse; Shared also rejects unsupported Git/Cargo contexts.
This qualifies the captured catalogs and default context, not arbitrary host inputs.

The normal branch remains at its starting commit while the batch delivers. Later
source or lock edits remain deferred there and cannot alter the captured candidate.

## Registry publication

For a standalone publication, use the selected group in each command. The
Logging examples also apply to Metrics with `RELEASE_GROUP=metrics`.

```sh
make publish-check RELEASE_GROUP=logging       # Dry run
make publish-verified RELEASE_GROUP=logging    # Upload, then read back
make verify-publication RELEASE_GROUP=logging  # Readback only
```

Release and publication retain separate commands and evidence. A scoped
[ship/deploy request](https://github.com/dragginzgame/toko-tooling/blob/12459b6029115b830b8477879d3bea2f030b6e63/rules/contributions.md#delegated-delivery) can authorize
both; ordinary implementation does not. Publication selects
the chosen group's public package. A PACKAGE override must belong to that
group; cross-group selections refuse before lint or Cargo publication.
Both the dry run and upload run fresh native/Wasm Clippy for the selected group.
Upload and verification evidence stays under `target/publication`. No group
change republishes an existing package version. Select a new numbered candidate
through the maintainer release flow when publishing changed package metadata.

Upload from the clean checkout of the selected group's annotated release tag,
after its exact tag has reached the declared repository. The explicitly selected
batch publication target runs immediately after each group's release in the
captured checkout. For standalone publication, explicitly check out the selected
tag; the unreconciled normal branch does not contain the delivered release.
The shared publisher retains the upload command and status; `publish-verified`
then checks the non-yanked registry entry, archive checksum and clean source
identity through Shared's observation/provenance helpers. If readback fails, use
`verify-publication` to reconcile without repeating the upload. No automatic
retry, release or version change is part of either verification command.
Consumers can use the version once it is available in the registry.

## Selected product checks

The [group-plan contract](https://github.com/dragginzgame/toko-tooling/blob/12459b6029115b830b8477879d3bea2f030b6e63/docs/releases/release-group-validation.md)
projects the same ordered policy into CI and the selected release group.
Fresh source admission covers shared manifests, the lockfile and tool selection
for each group. Unknown membership requires a qualified mapping. Downstream
acceptance remains with the consuming services and Storage adapters.

The local mapping retains these product obligations for
[Observability #129](https://github.com/dragginzgame/ic-observability/issues/129):

| Boundary | Required obligations and owner |
| --- | --- |
| Metrics | All-feature native/Wasm lint/docs, all-feature tests and archive; public API/persistence client tests, dependency-free feature graphs and allocator-free Wasm linking. `recording` remains an explicitly selected feature. |
| Logging | All-target native and Wasm-library lint, native/Wasm docs, engine/example/doctests and archive; dependency-free graphs on both targets. |
| Reverse consumers | Metrics attribution/recording/reset contracts remain with the application tree under the [downstream contract checks](../architecture/extraction.md#downstream-contract-checks). Canic's adapter owns reporting; Storage owns governed persistence. The [0.29 API inventory](../architecture/metrics-api.md) tracks concrete consumer repairs. No owning acceptance is inferred from a core gate. |
| Hosts and installed artifacts | Linux x86_64 and macOS arm64 retain their [native CI obligations](../development/hosts.md). These libraries install no CLI or endpoint. Cargo archive verification and selected-package registry/source readback remain separate release/publication requirements. |
| Shared and unknown inputs | Fresh common admission plus the selected product during release; both products in CI. Unknown package membership refuses. External contract changes still require review by their owners. |

## Version and ledger ownership

The two libraries remain in one development workspace and share the catalog,
lockfile, compiler policy and repository-wide CI. They have no dependency
on one another. [The declared policy](../../ci/cargo-release-groups.json) owns membership;
`make deps-list` displays the root workspace's package versions and release groups:

| Group | Members | Version owner | Canonical ledger |
| --- | --- | --- | --- |
| metrics | ic-metrics | crates/ic-metrics/Cargo.toml package.version | [Metrics changelog](../../releases/metrics/CHANGELOG.md) |
| logging | ic-logging | crates/ic-logging/Cargo.toml package.version | [Logging changelog](../../releases/logging/CHANGELOG.md) |

The virtual root supplies shared dependencies and validation policy. Historical
coordinated releases through 0.23.0 are in the
[shared ledger](../../releases/history.md). Toko Tooling is a development
dependency of both packages. Shared executables live in `vendor/toko-tooling/`
and consumer release policy lives in `ci/`.

## Release preparation and evidence

After a successful push, include the baseline's
[focused post-push review](../../TOKO-TOOLING.md#post-push-review) in the delivery
handoff before starting the next increment. Review delivered commits and directly
affected callers; use existing issues or design notes for deferred findings.
This is an agent review, with no additional runner hook or validation target.

Before freezing a candidate, perform the baseline's
[supplier freshness review](../../TOKO-TOOLING.md#current-dependencies-and-upstream-independence).
Include the selected native `ic-build` release editor alongside the release's
actual Cargo suppliers; record newer-supplier dispositions in the existing group
notes. Prepared-tool and pin admission do not supply that review.
The [editor catalog](../../ci/release-tools.env) pins the managed IC Build
executable. Cargo fetch and build operations preserve the caller's network
settings and use the locked dependency selection.

The [shared deployment sequence](https://github.com/dragginzgame/toko-tooling/blob/dcc51b5cab3d9993f0668bc0902252364d7dc316/docs/releases/releases.md#plan-once-recover-the-failed-phase)
owns planning and failed-phase recovery. Use the selected attempt's timings to
explain the scope of any expensive rerun.

New batches retain phase observations through failures and resumes. Read them
from the normal checkout with `make release-batch-timings BATCH=batch-XXXXXXXX`.
This read-only command prints JSON without setup, validation or network effects;
it takes the existing queue lock. Use a batch retained in your checkout. Older
batches without timing journals return `[]`. Parent durations include
their children, and Cargo publication includes packaging/upload/registry wait.
Timing observations grant no proof reuse or retry authority. The reviewed
[phase-timing contract](https://github.com/dragginzgame/toko-tooling/blob/38a3b259453c56d9fb66e780e53957641f1e73b2/docs/releases/release-batches.md#phase-timings)
owns recording and interpretation. Existing historical receipt measurements keep
their original method and scope.
Consumer release/publication fixtures clear the invoking timing context, so
simulated effects do not enter a live deployment's journal. Nested frozen fixtures
record their own observations separately.

## Plans, transactions and recovery

Use the saved batch ID for inspection and recovery. Select the interrupted
group when resuming. Reconcile a completed batch to fast-forward the clean
normal branch. Preserve deferred work on a durable branch before reconciliation.

```sh
make release-batch-status BATCH=batch-XXXXXXXX
make release-batch-summary BATCH=batch-XXXXXXXX
make release-batch-resume RELEASE_GROUP=metrics BATCH=batch-XXXXXXXX
make release-batch-reconcile BATCH=batch-XXXXXXXX
```

Status and summary are read-only. Explicitly running
`make release-batch-retire BATCH=batch-XXXXXXXX` deletes the selected completed
candidate and its recovery state. Follow the shared batch guide for retention
and uncertain-publication acknowledgement. Older attempts use their original
source, journal and tooling.

The frozen runner owns capture and orchestration; the existing standard runner
and group-capable editor inside that checkout own metadata rendering,
selected-package lock updates, staging, commits, tags, push and resume. The local
adapter supplies group policy, existing tool preparation, planned validation and
source/receipt admission. There is no second release implementation.

Plans always include Cargo.toml and Cargo.lock. Each group additionally selects
its own literal-version manifest and ledger. There are no product dependency
aliases to update, so the current root manifest remains byte-identical during a
group version change. Other groups' versions, manifests and pending notes, plus
external dependency selections, remain preserved. Future shared consumer metadata needs an explicit shared_metadata_files
declaration plus selective rendering/qualification; none is needed for this split.

New tags are metrics-vX.Y.Z and logging-vX.Y.Z; subjects are Release metrics X.Y.Z
and Release logging X.Y.Z. The shared runner journals GROUP-X.Y.Z.plan under Git's
release-state directory, with selected files alongside it. The adapter keeps its
validated/prepared receipts in GROUP-X.Y.Z/ and binds source, destination, group,
policy blob and prepared bytes. Each attempt retains its canonical plan,
host/compiler/build configuration, complete source-input checkpoint, stage
decisions, raw logs and timings beneath `target/release-validation/`. A versioned
Shared proof requires every selected stage to pass with before/after input
observations. The [shared verifier](https://github.com/dragginzgame/toko-tooling/blob/12459b6029115b830b8477879d3bea2f030b6e63/docs/releases/group-validation-adoption.md) owns event,
timing, checkpoint and log admission while source is still pristine. The consumer's
`group-validation:3` validated receipt binds that proof's bytes and release intent.
After allowed version metadata changes, late admission regenerates the original
selection/configuration and checks byte custody of the sealed plan/context,
policy, group projection and all Shared-admitted records/logs. The caller context
binds the physical checkout root, so copying a proof to another checkout refuses.
Existing metadata,
source and index checks admit the prepared commit. It does not rerun the generic
verifier against changed metadata, project versions or relocate proof.
Missing, altered, interrupted or failed evidence refuses.
No check-result reuse or package-version projection is enabled. A failed seal or
collector has no qualified post-processing recovery in this adapter; successful
logs alone cannot replace its missing sealed proof. Diagnose the failed phase
and changed inputs against the
[shared recovery contract](https://github.com/dragginzgame/toko-tooling/blob/dcc51b5cab3d9993f0668bc0902252364d7dc316/docs/releases/release-validation-reuse.md#failure-specific-recovery)
before retrying. Metadata uses its owning transaction; uncertain uploads use
read-only `verify-publication` and the saved batch acknowledgement, never blind
re-upload. If proof cannot be admitted, explain that concrete limitation and the
resulting rerun scope before starting another full plan. Retain the attempt
directory; deleting `target/` also removes that evidence.
One repository-wide lock protects the shared lock.
Renderer failure restores original selected files; wrong-group or altered
receipts cannot resume. Older receipts remain archived rather than overwritten.

Existing tags and journals keep their original meaning, including the 0.23.1
group attempts made before this ledger migration. They are not converted to the
new file plan. Exact old-attempt recovery belongs to its recorded source, policy
and adapter. The completed 0.28.1/0.24.4 deliveries retain their version-1 consumer
receipts and recorded adapter; the new format does not reinterpret them. Both
recorded 0.23.1 attempts were complete before the group-ledger change.
New batch recovery uses `release-batch-resume`; it delegates exact-version
`release-resume` to the captured standard journal when needed. Earlier standalone
attempts retain their recorded source and adapter; do not reinterpret them as batches.

## Tooling qualification

Use focused fixtures when release or CI wiring changes.

- `make release-validation-check`: both groups and shared inputs, full-CI routing,
  strict lint ordering, missing/changed inputs, failed stages and sealed-log custody.
- `bash scripts/release/test-standard-release.sh`: actual Make dispatch and failure
  propagation; `--selection-only` selects just package/Cargo argument routing.
- `bash scripts/release/test-release-admission.sh --refusals-only`: explicit selection,
  dirty source, preparation/gate failures and input drift before effects.
- `bash scripts/release/test-release-batch.sh`: actual two-group capture, setup,
  editor, source/index admission, archives and content verification against local
  Git/registry fixtures with push failure, uncertain upload, resume with prepared
  tools and deferred lock custody. It preserves one-upload-per-package assertions.
- `bash scripts/release/test-publication-policy.sh`: actual source/tag/content policy
  with simulated HTTP; `make ci-evidence-check` qualifies diagnostic collectors.

The broader standalone admission fixture and its generated consumer tests remain
available for metadata or compatibility changes; they are not deployment gates.
