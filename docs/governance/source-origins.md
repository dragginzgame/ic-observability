# Maintained source origins

This inventory covers maintained product source, tests, examples, consumer
scripts, fixture templates and the installed tooling snapshot.

| Component | Current location | Source record |
| --- | --- | --- |
| Metrics | `crates/ic-metrics` | Repository scaffold introduced at `975dabc`; implementations and tests developed in this repository's subsequent history. |
| Logging | `crates/ic-logging` | Heap engine introduced at `537f6d7`; subsequent engine, checkpoint and typed-history changes are recorded here. |
| Shared tooling | `vendor/toko-tooling/` and canonical root files | The [snapshot receipt](../../.toko-tooling.snapshot) records the authenticated crates.io archive version, SHA-256 and installed file digests. |
| Local release and CI adapters | Consumer-owned files under `scripts/`, `ci/` and `Makefile` | Repository history; shared implementations are distinguished by the snapshot receipt. |

The local Git author inventory contains the `borovan` identity with two email
addresses. No submodules or maintained binary assets were found. The vendor
tree contains the authenticated shared-tooling payload. Product Rust source contains no third-party attribution
headers or imported-implementation notices. These are source-inventory findings;
the exact introduction and modification records remain in Git.

Both production libraries have no normal or build dependencies. The root catalog
selects `num-bigint` for external test oracles, `serde` for public trait-refusal
tests, and `toko-tooling` for development tooling. Their external dependencies
resolve through the tracked Cargo.lock and remain separate registry packages,
not copied implementations inside the product tree. Downloaded executables and
their source caches are likewise external inputs, not authored product code.

Use `make toko-tooling-check` to verify the installed tooling. The
[publication guide](../releases/independent-releases.md#registry-publication)
covers tagged-source and crate archive verification.
