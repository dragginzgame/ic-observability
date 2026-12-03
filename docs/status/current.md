# Current handoff

## State and next action

The [installed snapshot](../../.toko-tooling.snapshot) records the current
Toko Tooling version and revision. The [CI workflow](../../.github/workflows/ci.yml)
defines the Linux x86_64 and Apple Silicon matrix. Native diagnostics use
canonical `.setup/` logs for both early and late failures.

The [2026-11-29 adoption](https://github.com/dragginzgame/ic-observability/commit/333359e32b50a450c901eef338447ace4b84505d)
records local Linux qualification for Toko Tooling 0.47.0, the snapshot with
57 entrypoints and 111 files.

## Recorded deliveries

On 2026-11-26, Metrics 0.30.23 and Logging 0.26.0 were published and
independently verified.
Batches `batch-QCRaus2d` and `batch-U8ydQ_oX` delivered Toko Tooling **0.46.5**
and [#141 — Support a single retained-byte budget and constant-time usage for Log](https://github.com/dragginzgame/ic-observability/issues/141).
The normal checkout reconciled. The
[delivery record](../releases/delivery-history.md#tooling-0465-delivery--2026-11-26)
owns the exact release identities and evidence. The
[rules and hygiene report](../reports/audits/2026/11/26/hygiene-adoption/01/report.md)
records the 0.46.5 snapshot and its local qualification. Hosted CI runs
asynchronously.

The [0.46.4 delivery record](../releases/delivery-history.md#tooling-0464-delivery--2026-11-25)
retains the Metrics 0.30.22 and Logging 0.25.21 identities. The
[0.46.0 delivery record](../releases/delivery-history.md#tooling-0460-delivery--2026-11-20)
retains the Metrics 0.30.21 and Logging 0.25.20 identities. The
[0.45.23 delivery record](../releases/delivery-history.md#tooling-04523-delivery--2026-11-20)
retains the Metrics 0.30.20 and Logging 0.25.19 identities.
[Observability #140](https://github.com/dragginzgame/ic-observability/issues/140)
is closed. The
[0.45.22 delivery record](../releases/delivery-history.md#tooling-04522-delivery--2026-11-20)
retains the Metrics 0.30.19 and Logging 0.25.18 identities.

The [0.45.21 delivery record](../releases/delivery-history.md#tooling-04521-delivery--2026-11-19)
retains the Metrics 0.30.18 and Logging 0.25.17 identities. The
[legacy audit](../reports/audits/2026/11/19/legacy-cleanup/01/report.md)
records the retired qualification references and source checks.
The [0.45.18 delivery record](../releases/delivery-history.md#tooling-04518-delivery--2026-11-19)
retains the Metrics 0.30.17 and Logging 0.25.16 identities.
The [0.45.16 delivery record](../releases/delivery-history.md#tooling-04516-delivery--2026-11-19)
retains the Metrics 0.30.16 and Logging 0.25.15 identities. The guard-removal
probes remain under `target/qualification/toko04516-cfg/`.
The [0.45.15 delivery record](../releases/delivery-history.md#tooling-04515-delivery--2026-11-19)
retains the Metrics 0.30.15 and Logging 0.25.14 identities.
The [0.45.8 delivery record](../releases/delivery-history.md#tooling-0458-delivery--2026-11-18)
retains the Metrics 0.30.14 and Logging 0.25.13 identities.
[Observability #138](https://github.com/dragginzgame/ic-observability/issues/138)
and [Observability #139](https://github.com/dragginzgame/ic-observability/issues/139)
are closed. Their pre-repair findings remain in the
[0.45.8 audit](../reports/audits/2026/11/18/hygiene-adoption/01/report.md) and
repair verification is under `target/qualification/issues138-139-20261118/`.

The [receipt chain](../evidence/releases/README.md) and the
[prior handoff at dced966](https://github.com/dragginzgame/ic-observability/blob/dced96619bf812bf6bb29e6f7c10e9e18e4e8ad7/docs/status/current.md)
retain completed delivery history and evidence locations. The
[setup profile](../releases/delivery-history.md#setup-command-profile--2026-11-18)
owns the setup timing evidence and limits.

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
stopped candidate as repaired. The prior handoff records the remaining stopped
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
