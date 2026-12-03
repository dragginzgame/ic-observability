# Current handoff

## State and next action

The [installed snapshot](../../.toko-tooling.snapshot) records the current
Toko Tooling version and revision. The [CI workflow](../../.github/workflows/ci.yml)
defines the Linux x86_64 and Apple Silicon matrix. Native diagnostics use
canonical `.setup/` logs for both early and late failures.

The [release receipt chain](../evidence/releases/README.md) records delivery evidence.

## Ownership and qualification limits

The [API inventory](../architecture/metrics-api.md),
[extraction contract](../architecture/extraction.md) and
[Logging boundary](../architecture/logging.md) own product and consumer contracts.
Production graphs are dependency-free. Consumer acceptance belongs to each
consumer. Review the current Storage contract before planning a governed adapter.

Rust **1.100.0** and the qualified tools remain selected. IC Build 0.83.0 and
cargo-sort-derives 0.14.1 remain the qualified selections.
The [0.45.13 review](../reports/audits/2026/11/19/hygiene-adoption/01/report.md)
records the optional supplier refresh disposition. Fresh admission, strict lint
and selected-package product checks
belong to the [release plan](../releases/independent-releases.md#release-stage-ownership-and-triggers).
Tooling qualification is separate. Stage and version-proof reuse remain disabled.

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
`preserved/syn-3.0.10-toko0442-20261115`. The current lock selects syn 3.0.10.
Never replay a whole prior lock across version changes.

Preserve completed candidates under `target/release-frozen/`, their durable
journals under `.git/release-state/frozen/`, and preceding stashes and
preservation refs. The [retention index](../evidence/README.md) and
[distribution record](../evidence/archive-distribution-072.md) own earlier
evidence and private-original custody.
