# Current handoff

## Current state

Read the [installed snapshot](../../.toko-tooling.snapshot) for the tooling
selection and the [compiler policy](../../rust-toolchain.toml) for the pinned
compiler and targets. The [CI workflow](../../.github/workflows/ci.yml) owns the
native host matrix.

On 2026-12-03, batch `batch-JhNYc6aF` published Metrics 0.30.28 and Logging
0.26.5 with registry archive and tagged-source verification. Use the
[group ledgers](../../CHANGELOG.md) for package versions and the
[receipt index](../evidence/releases/README.md) for historical delivery evidence.

## Ownership and qualification limits

The [API inventory](../architecture/metrics-api.md),
[extraction contract](../architecture/extraction.md) and
[Logging boundary](../architecture/logging.md) own product and consumer contracts.
Production graphs are dependency-free. Consumer acceptance belongs to each
consumer. Review the current Storage contract before planning a governed adapter.

The [release editor catalog](../../ci/release-tools.env) and
[common tool catalog](../../vendor/toko-tooling/ci/tool-versions.env) own tool
pins. Use the [release plan](../releases/independent-releases.md#release-stage-ownership-and-triggers)
for required checks and the [host guide](../development/hosts.md) for focused work.

## Deferred work and recovery custody

Keep the original source, journals and partial proofs of stopped attempts.
`batch-ahGwBRzT` stopped before validation on generic pending ledger headings.
`batch-sSjwd230` delivered Metrics 0.30.10 before its Logging attempt stopped.
`batch-dZNTL4CS` separately delivered Logging 0.25.10. Do not resume either
stopped candidate as repaired. The [prior handoff](https://github.com/dragginzgame/ic-observability/blob/dced96619bf812bf6bb29e6f7c10e9e18e4e8ad7/docs/status/current.md) records the remaining stopped
batches, including `batch-ex9xCVty`, `batch-wmST1LGL`, `batch-9uizEjhh` and
`batch-C8a10ddy`.

Preserve stash `dca635bcc63ff73ec8553fdc43fcdfc442a0ad4f` and ref
`preserved/ci-prerequisites-toko04411-20261117`. Preserve the syn 3.0.10 stash
`0a33a698131d86db2e68898949aff87045a38a97` and ref
`preserved/syn-3.0.10-toko0442-20261115`.
Never replay a whole prior lock across version changes.

Preserve completed candidates under `target/release-frozen/`, their durable
journals under `.git/release-state/frozen/`, and preceding stashes and
preservation refs. The [retention index](../evidence/README.md) and
[distribution record](../evidence/archive-distribution-072.md) own earlier
evidence and private-original custody.
