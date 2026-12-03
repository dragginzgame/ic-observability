# Delivery history

These records describe specific deliveries and qualification attempts. For
current commands and recovery steps, use the
[independent release guide](independent-releases.md). Package version history
lives in the [Metrics ledger](../../releases/metrics/CHANGELOG.md) and
[Logging ledger](../../releases/logging/CHANGELOG.md).

- [Tooling 0.46.5 delivery — 2026-11-26](#tooling-0465-delivery--2026-11-26)
- [Tooling 0.46.4 delivery — 2026-11-25](#tooling-0464-delivery--2026-11-25)
- [Tooling 0.46.0 delivery — 2026-11-20](#tooling-0460-delivery--2026-11-20)
- [Tooling 0.45.23 delivery — 2026-11-20](#tooling-04523-delivery--2026-11-20)
- [Tooling 0.45.22 delivery — 2026-11-20](#tooling-04522-delivery--2026-11-20)
- [Tooling 0.45.21 delivery — 2026-11-19](#tooling-04521-delivery--2026-11-19)
- [Tooling 0.45.18 delivery — 2026-11-19](#tooling-04518-delivery--2026-11-19)
- [Tooling 0.45.16 delivery — 2026-11-19](#tooling-04516-delivery--2026-11-19)
- [Tooling 0.45.15 delivery — 2026-11-19](#tooling-04515-delivery--2026-11-19)
- [Tooling 0.45.8 delivery — 2026-11-18](#tooling-0458-delivery--2026-11-18)
- [Tooling 0.45.3 delivery — 2026-11-18](#tooling-0453-delivery--2026-11-18)
- [Setup command profile — 2026-11-18](#setup-command-profile--2026-11-18)
- [Historical attempts and qualification](#historical-attempts-and-qualification)
- [Reconstruction qualification — 2026-11-17](#reconstruction-qualification--2026-11-17)
- [Live delivery — 2026-11-17](#live-delivery--2026-11-17)
- [Tooling 0.45.0 delivery — 2026-11-18](#tooling-0450-delivery--2026-11-18)
- [Protected release receipts](../evidence/releases/README.md)
- [Earlier stage timings](#earlier-stage-timings)

## Tooling 0.46.5 delivery — 2026-11-26

Logging's minor batch `batch-QCRaus2d` captured
`d304e2c3133061912fb62373485963fb80e9bb7d`. It delivered
[#141 — Support a single retained-byte budget and constant-time usage for Log](https://github.com/dragginzgame/ic-observability/issues/141)
with the authenticated 0.46.5 snapshot. Metrics' patch batch
`batch-U8ydQ_oX` captured the released Logging commit and delivered the shared
tooling update. The [rules and hygiene report](../reports/audits/2026/11/26/hygiene-adoption/01/report.md)
records the inventory probe and local qualification.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-logging` | 0.26.0 | `d295cef690a9046c050f09ad085d4a2d458ef692` | `8e308210a87930cd0e7952b29ba1e65936b744a69b021d4563f603ec6f4c836f` |
| `ic-metrics` | 0.30.23 | `9154e8b018636891efddc10e168b37115dd3b11b` | `4a660931e647630fa56265b19ca9a83383f9c1c2353226449540d6d4b8ffb490` |

Both groups passed fresh source admission, strict native and Wasm Clippy,
selected product checks and final archive verification. Registry readback
matched 16 maintained Logging files and 34 Metrics files to their tagged
source. Independent verification confirmed annotated tags, non-yanked index
entries, archive checksums and canonical licence bytes. The normal checkout
fast-forwarded after each batch. Post-push review found no actionable issue.

The Logging batch took **82.4 seconds** and the Metrics batch **87.0 seconds**.
Each batch observed one upload and reused zero admissions. Delivery logs,
timings and verification are under `target/deploy/toko-20261126/`. The captured
candidates and their journals remain under `target/release-frozen/` and
`.git/release-state/frozen/`.

## Tooling 0.46.4 delivery — 2026-11-25

Batch `batch-BtpbTSKF` captured `914ce740db423ddbfba2d6e77f49012dc9e1713f`.
It delivered the authenticated 0.46.4 snapshot and the associated
[rules and hygiene changes](../reports/audits/2026/11/25/hygiene-adoption/01/report.md).
Both groups completed GitHub and crates.io delivery, and the normal checkout
fast-forwarded.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.22 | `7a6d0e2d4cf6e298eca910dc166bc0fbbdf86545` | `4a2030cb94b787738a7a6905fed339a69713e10c3a439aaceab4ab99bac9e14c` |
| `ic-logging` | 0.25.21 | `f0bbf14cec17eb18eea58c1938c85a66ebdf7826` | `a4878cc180abd68f4b364f76ea61006c015eeffc865e88ab9ad3efc87209a6b7` |

Fresh source admission, strict native and Wasm Clippy, selected product checks
and final-version archive verification passed for both groups. Registry
readback matched 34 maintained Metrics files and 16 Logging files to their
tagged source. Independent verification confirmed the annotated tags, non-yanked
index entries, archive checksums and canonical licence bytes in both archives.
Post-push review of the adoption, release increments and affected callers
found no actionable issue.

The batch took **167.4 seconds**. Outer phases totaled 119.7 seconds for
release, 29.5 for setup and 17.7 for publication. Cargo observed two uploads
and the batch reused zero admissions. Logs, timings and tag verification are
under `target/deploy/toko0464-20261125/`. The completed candidate and journal
remain under `target/release-frozen/batch-BtpbTSKF/` and
`.git/release-state/frozen/batch-BtpbTSKF/`.

## Tooling 0.46.0 delivery — 2026-11-20

Batch `batch-0swpY8gC` captured `805d77fa309506764f56d22a4a7c9027e217bf55`.
It delivered the authenticated 0.46.0 snapshot, the Rust type and spacing rules,
and host-owned metrics guidance. The
[rules and hygiene report](../reports/audits/2026/11/20/hygiene-adoption/03/report.md)
records the full local CI and focused fixture checks. Both groups completed
GitHub and crates.io delivery. The normal checkout fast-forwarded, and separate
downstream roster edits were restored locally.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.21 | `0d57fff0b6052b369114fd8d8b395d92c92f0a35` | `c00ef25ff7952d6b6e667ba64f5840fdf3c933cabe2e03a34a42ce4e92cad488` |
| `ic-logging` | 0.25.20 | `6b3572dc0a3dfe4cf89a2fad9bcf98916454c725` | `7d953bdc17bc0642e0c09de2dbf6f5dca41730571499588ee904c564166a2e6e` |

Fresh source admission, strict native and Wasm Clippy, selected product checks
and final-version archive verification passed. Metrics passed the allocator-free
Wasm link. Registry readback matched 34 maintained Metrics files and 16 Logging
files to their tagged source. Independent checks confirmed the annotated tags,
non-yanked index entries and archive checksums. Review of the delivered adoption
and version increments found no actionable issue. Hosted CI runs asynchronously.

The batch took **183.3 seconds**. Outer phases totaled 133.0 seconds for release,
31.2 for setup and 18.0 for publication. Cargo observed two uploads and the batch
reused zero admissions. Logs, phase timings and reconciliation are under
`target/deploy/toko0460-20261120/`. The completed candidate and recovery journal
remain under `target/release-frozen/batch-0swpY8gC/` and
`.git/release-state/frozen/batch-0swpY8gC/`.

## Tooling 0.45.23 delivery — 2026-11-20

Batch `batch-CkJiiVNm` captured `9cc428e859fc767f9ba3b04b3833dcb09ea417a4`.
It delivered the authenticated 0.45.23 snapshot and the
[#140 Cargo network policy fix](https://github.com/dragginzgame/ic-observability/issues/140).
The [rules and hygiene report](../reports/audits/2026/11/20/hygiene-adoption/02/report.md)
records workspace lint and fixture verification. Both groups completed GitHub
and crates.io delivery. The normal checkout fast-forwarded cleanly.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.20 | `5fd3d9c73f7ce966eccc7a80d0c9f63a2320ec3c` | `b81df66fe4067fdc703b2a70ba076f8cb2c560a2f5e6333200048c1dcda3a0ad` |
| `ic-logging` | 0.25.19 | `7913b0e584b765703bde3ea524ec9f86f5644870` | `0c00d1b09ef3d794150b9b14053666d3963a7d6cfacc82e2bd6ef46e9af4e1da` |

Fresh source admission, strict native and Wasm Clippy, selected product checks
and final-version archive verification passed. Metrics passed the allocator-free
Wasm link. Registry readback matched 34 maintained Metrics files and 16 Logging
files to their tagged source. The annotated tags and non-yanked index entries
were confirmed independently, and their archive checksums matched. The focused
post-push review corrected the release guide's stale tooling pin and retired
qualification description. Hosted CI runs asynchronously.

The batch took **180.3 seconds**. Outer phases totaled 131.5 seconds for release,
31.1 for setup and 17.1 for publication. Cargo observed two uploads and the batch
reused zero admissions. Cache warmth is unrecorded. Logs, phase timings and
reconciliation are under `target/deploy/toko04523-20261120/`. The completed
candidate and journal remain under `target/release-frozen/batch-CkJiiVNm/` and
`.git/release-state/frozen/batch-CkJiiVNm/`.

## Tooling 0.45.22 delivery — 2026-11-20

Batch `batch-oDhWitQt` captured `096d351d72804a4c5f259f0f16e8821175cdf037`.
It delivered the authenticated 0.45.22 selection and the shared lint setting.
The [rules and hygiene report](../reports/audits/2026/11/20/hygiene-adoption/01/report.md)
records the on-demand audit of the three Cargo manifests. Both groups completed
GitHub and crates.io delivery. The normal checkout fast-forwarded cleanly.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.19 | `c54d82056d13e6208a1d757a9040607a5db5de0b` | `3e382f8d7e879d695ff8565919a7c534fd234b40149a1c12de8b7f02955a58ce` |
| `ic-logging` | 0.25.18 | `cb2bfea9e34f6b0ee3c7a6728f25b30dd890f60e` | `43e22596d429261fd8fe837a77f0aa48cfb519cfadd90ef35b6853f46b511463` |

Fresh source admission, strict native and Wasm Clippy, selected product checks
and final-version archive verification passed. Metrics passed the allocator-free
Wasm link. Registry readback matched 34 maintained Metrics files and 16 Logging
files to their tagged commits. A follow-up check confirmed the annotated tags,
non-yanked registry entries and archive checksums. Review of the delivered
adoption and version increments found no actionable issue. Hosted CI is asynchronous.

The batch took **168.4 seconds**, compared with 189.3 seconds for
`batch-CTcAw4Gy`. Outer phases totaled 119.1 seconds for release, 31.5 for setup
and 17.2 for publication. Cargo observed two uploads and no admissions were
reused. Cache warmth is unrecorded. Logs, timings and reconciliation are under
`target/deploy/toko04522-20261120/`. The completed candidate and recovery journal
remain under `target/release-frozen/batch-oDhWitQt` and
`.git/release-state/frozen/batch-oDhWitQt/`.

## Tooling 0.45.21 delivery — 2026-11-19

Batch `batch-CTcAw4Gy` captured `83b3b6491532b4f320f820c588b5be038465bb12`.
It delivered the 0.45.21 baseline, workspace Clippy policy, Rust return formatting,
and removal of the retired Wire qualification directory. The
[legacy audit](../reports/audits/2026/11/19/legacy-cleanup/01/report.md) records
the archived references and focused native source verification. Both groups
completed GitHub and crates.io delivery, and the normal checkout fast-forwarded.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.18 | `7eb06919a11b532fcc18493d3618284398a368a0` | `2b5df552f826d1fe9a30fa2d39d981d5e6931f6373007581672b68b19392c0bd` |
| `ic-logging` | 0.25.17 | `d4565e1781d655f395c9192f41a479cc077e93b9` | `51abc8de3f55dc3f1bb4a3b62f395ea268b1c6a480944448e8fddb90a65402cf` |

Fresh source admission, strict native and Wasm Clippy, selected product checks
and final-version archive verification passed. Metrics passed the allocator-free
Wasm link. Registry readback matched 34 maintained Metrics files and 16 Logging
files to their tagged commits. The follow-up check confirmed the annotated tags,
non-yanked registry entries and archive checksums. Review of the delivered adoption
and version increments found no actionable issue. Hosted CI is asynchronous.

The batch took **189.3 seconds**, compared with 192.4 seconds for
`batch-ZvQZRkx2`. Outer phases totaled 135.1 seconds for release, 35.4 for setup
and 18.3 for publication. Cargo observed two uploads and no admissions were
reused. Cache warmth is unrecorded. Logs, timings and reconciliation are under
`target/deploy/toko04521-20261119/`. The completed candidate and recovery journal
remain under `target/release-frozen/batch-CTcAw4Gy` and
`.git/release-state/frozen/batch-CTcAw4Gy/`.

## Tooling 0.45.18 delivery — 2026-11-19

Batch `batch-ZvQZRkx2` captured `48ec97d72faab6db210df4b0ec5adf6feb1ab5f6`.
It delivered the authenticated 0.45.18 baseline and removed the historical
measurement mode from the release-batch fixture. The ordinary fixture passed
uncertain-upload recovery with exactly one simulated upload per group before
delivery. Both groups completed direct GitHub delivery and verified crates.io
publication. The normal checkout fast-forwarded cleanly.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.17 | `333c81d3a93585ca042dbda896776007cf5da108` | `228324edcf86d04e7a73136d2e1a668345f8a621b8dce2f59983431704ceacba` |
| `ic-logging` | 0.25.16 | `8a8b969f1da1d03226821e8356dfc8dfe76c0d1a` | `87fbe6dee4618dfb16d643a66554c8cbf900daba125d4af131e765dc3d4298b8` |

Fresh source admission, strict native and Wasm Clippy, selected product checks
and final-version archive verification passed. Wasm rustdoc and production graph
checks passed for both groups, and Metrics passed the allocator-free Wasm link.
Registry readback matched 34 maintained Metrics files and 16 Logging files to
the tagged commits. The follow-up check confirmed the annotated tags,
non-yanked index entries and archive checksums. Review of the pushed adoption
and both increments found no actionable issue. Hosted CI is asynchronous.

The batch took **192.4 seconds**, compared with 177.0 seconds for
`batch-OrDta2hg`. Outer phases totaled 137.2 seconds for release, 32.1 for setup
and 19.6 for publication. Cargo observed two uploads and no admissions were
reused. Cache warmth is unrecorded. Logs, timings and reconciliation are under
`target/deploy/toko04518-20261119/`. The completed candidate and recovery journal
remain under `target/release-frozen/batch-ZvQZRkx2` and
`.git/release-state/frozen/batch-ZvQZRkx2/`.

## Tooling 0.45.16 delivery — 2026-11-19

Batch `batch-OrDta2hg` captured `e7c014cf1bc8202aec05c2eb564fd58cb5b42325`.
It delivered the authenticated 0.45.16 baseline and the allocator-free Metrics
fixture's consolidated Wasm attributes. Both groups completed direct GitHub
delivery and verified crates.io publication. The normal checkout fast-forwarded
cleanly to the final release commit.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.16 | `08d69020da57cd18fefc0017e3688ae4339b995c` | `0627367d4f264e4aed074ce071ae40e62408e4eaaa38eb150adc564afd855aa8` |
| `ic-logging` | 0.25.15 | `2524625b3257000203c1dd22e7e1fe57fc46ead4` | `cff0a2a668e38603ba2317f4ca235dca2afd9cdd723037e4726e30e78ab49ad3` |

Fresh source admission, strict native and Wasm Clippy, selected product checks
and final-version archive verification passed. Metrics' allocator-free Wasm
link passed in the release gate. Registry readback matched 34 maintained Metrics
files and 16 Logging files to the tagged commits. A follow-up check confirmed
the annotated tags, peeled commits, non-yanked index entries and checksums.
Review of the pushed adoption and both increments found no actionable issue.
Hosted CI is asynchronous.

The batch took **177.0 seconds**, compared with 173.1 seconds for
`batch-R73F5ykH`. Outer phases totaled 127.9 seconds for release, 30.0 for
setup and 18.6 for publication. Cargo observed two uploads and no admissions
were reused. Cache warmth is unrecorded. Logs, phase timings and reconciliation
are under `target/deploy/toko04516-20261119/`. The completed candidate and
recovery state remain under `target/release-frozen/batch-OrDta2hg` and
`.git/release-state/frozen/batch-OrDta2hg/`.

## Tooling 0.45.15 delivery — 2026-11-19

Batch `batch-R73F5ykH` captured `1903bc0ceb4129d25af747faa4b83b5cedd95ffa`,
which includes the authenticated tooling adoption, Rust module layout cleanup,
CI redaction coverage and documentation corrections. Both selected groups
completed direct GitHub delivery and verified crates.io publication. The
normal checkout fast-forwarded cleanly to the final release commit.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.15 | `f35515ce30f4dd14116abeb8fadec09a1a32f4bf` | `bf6dd03dec76e3e3f4fd9b415020c6588961f4968d57c333e5fae20bff1586f5` |
| `ic-logging` | 0.25.14 | `6c394593502cdd67011bc0d9e784914ade474c98` | `9dfb8e84abba7483562f11bf9101fecf00cffe5b61c1ce103b162fb46a40e17b` |

For both groups, fresh source admission, strict native and Wasm Clippy, selected
product checks and final-version archive verification passed. Registry readback
matched 34 maintained Metrics files and 16 Logging files to the tagged commits.
The follow-up check confirmed both annotated tag objects, peeled commits,
non-yanked index entries and archive checksums. Review of the delivered adoption
and both group increments found no actionable issue. Hosted CI is asynchronous.

The batch took **173.1 seconds**, compared with 204.8 seconds for
`batch-UmMkf0J8`. Outer phases totaled 124.8 seconds for release, 30.3 for setup
and 17.5 for publication. Cargo observed two uploads and no admissions were
reused. Cache warmth is unrecorded, so the difference is an observation.
Logs, phase timings and reconciliation are under
`target/deploy/toko04515-20261119/`. The completed candidate and recovery data
remain under `target/release-frozen/batch-R73F5ykH` and
`.git/release-state/frozen/batch-R73F5ykH/`.

## Tooling 0.45.8 delivery — 2026-11-18

Batch `batch-UmMkf0J8` captured `27e7516880de9669faf67479c22e4b443ac1ee06`,
published both selected groups, independently verified their registry archives,
and reconciled the normal checkout. Source includes the 0.45.8 adoption, Rust
layout/lint cleanup and fixes for
[Observability #138](https://github.com/dragginzgame/ic-observability/issues/138) and
[Observability #139](https://github.com/dragginzgame/ic-observability/issues/139).
The prior local handoff commit is also delivered. Product APIs remain unchanged.

| Package | Version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.14 | `e5314eb5fd035fea0339b1c0e04670236d6e831d` | `9e8a3b60fb25c50dc3d46021af953901d36c56d7d09aa5f14ca3e57d6ba69087` |
| `ic-logging` | 0.25.13 | `864c209308eb6e61dcb80c7a5089e47691668510` | `b92c305f3ce1286d458358675f321097d45c764d4be127f9f2923d3ef2eecf0a` |

Fresh admission, strict lint, selected-package product checks, final-version
archives and registry content verification passed (34 Metrics / 16 Logging
maintained files). Both annotated tags and commits reached GitHub. The earlier
21 package-inventory and 72 diagnostic regression assertions retain their exact
repair scope. Review of the pushed adoption, affected callers and both metadata
increments found no actionable issue. Hosted CI remains asynchronous; no new
completed hosted pass or downstream acceptance is claimed.

The batch took **204.8 seconds**, versus 170.1 seconds previously. Outer phases
totalled release 142.0s, setup 35.0s and publication 22.0s. Two uploaded packages
were observed and no admissions were reused. Cache warmth is unrecorded, so the
34.7-second difference does not identify a causal regression. No gate was widened.
Logs, reconciliation and phase JSON are in `target/deploy/toko0458-20261118/`.
The candidate and recovery journal remain under
`target/release-frozen/batch-UmMkf0J8/` and
`.git/release-state/frozen/batch-UmMkf0J8/`; older recovery custody is unchanged.

## Tooling 0.45.3 delivery — 2026-11-18

Batch `batch-WcMBa4Gv` captured `88ac178bb534f95a889eeeac6ae19dbbb6152789`,
delivered both groups with verified publication, and reconciled the normal
checkout cleanly. The source includes the authenticated 0.45.3 adoption,
Observability #137 cleanup and the setup profile below. Product Rust/APIs and
unrelated dependency selections remain unchanged; supplier dispositions are in
each group's ledger. No optional stage sealer or validation reuse was enabled.

| Package | Published version | Source commit | Registry archive SHA-256 |
| --- | --- | --- | --- |
| `ic-metrics` | 0.30.13 | `2407be9864a7c1af70ac32c9a745cab101509456` | `d6a7392a38636946c8d717f715062b5f8c1797eb37a548b56357e23e8930d7dc` |
| `ic-logging` | 0.25.12 | `b7a7f54610cd18ee76a6fb80f09d6930b8140886` | `f52e344254c89fd37209131929cbd36c7627daacb1a3c34ec05656882286ee78` |

Both annotated group tags and release commits reached GitHub. Fresh three-stage
group validation, final-version archive compilation and independent registry
readback passed, matching 34 Metrics and 16 Logging maintained files. Focused
review of the pushed adoption, affected callers and each metadata increment found
no actionable issue. The changed publication caller's selection, lint-failure and
upload/readback ordering fixture passed with substituted effects; the new summary
correctly read the prior retained batch. Hosted CI remains asynchronous.

The successful batch took **170.1 seconds**, compared with 188.1 seconds for
`batch-C6LML5zV`. Outer phases totalled release 121.0s, setup 29.9s and publication
18.6s. Two uploaded packages were observed; no admissions were reused. Cache
warmth was unrecorded, so this is an observation rather than a causal speedup claim.
Logs and phase JSON are under `target/deploy/toko0453-20261118/`; the candidate
and durable journal remain under `target/release-frozen/batch-WcMBa4Gv/` and
`.git/release-state/frozen/batch-WcMBa4Gv/`.

The preceding failed batch `batch-ahGwBRzT`, source
`f27a5bcd3ba382b67c430f25d2670fe72eb75a41`, stopped at ledger preflight before
validation, metadata or delivery. Generic Unreleased headings were corrected to
numbered pending entries and checked before the fresh batch. Its original
candidate and logs remain; the 170.1-second successful timing excludes that
attempt and maintenance work. No older recovery state was retired or reinterpreted.
Retired local npm artifacts were preserved under
`target/deploy/toko0453-20261118/preserved-typescript-node_modules/`.

## Setup command profile — 2026-11-18

Local maintenance adopted Toko Tooling 0.45.2 through the authenticated exporter.
The existing 111 selected files are byte-identical to 0.45.0; optional stage
sealing is not selected. Product versions, gates and other dependency selections
remain unchanged. This is not a release or a replay of the 188.1-second batch.

Two sequential warm passes timed the candidate setup's underlying commands on
Linux x86_64 with Rust 1.100.0, after explicit tool installation. Each command ran
under `/usr/bin/time`, recording elapsed seconds and exit status independently.
Make targets used `make --no-print-directory`; the fetch used `cargo fetch
--locked`. Both passes used the same normal checkout without metadata increments.
They omit the candidate wrapper's group selection, pin-guard overhead and frozen
capture context; they identify component costs, not exact release-span timings.

| Command | Pass 1 (s) | Pass 2 (s) |
| --- | ---: | ---: |
| `toko-tooling-check` | 0.77 | 0.71 |
| `install-host-tools` | 0.19 | 0.20 |
| `compiler-check` | 0.08 | 0.08 |
| `cargo fetch --locked` | 0.03 | 0.03 |
| `install-rust-tools` | 4.49 | 4.49 |
| `rust-tools-check` | 4.52 | 4.64 |
| `install-release-editor` | 2.44 | 2.41 |
| `release-editor-check` | 2.33 | 2.44 |
| Total | 14.85 | 15.00 |

All commands passed. Before/after SHA-256 checks matched for root Cargo manifest,
lockfile, compiler selection, host/Rust catalog, release-editor catalog and
candidate setup script. Installer logs report selection reuse, not compilation.
Raw timings, logs, input hashes and the measurement script are retained under
`target/qualification/toko0452-setup-20261118/`.

Common Rust tooling plus editor preparation/admission accounts for about 93% of
both passes. Fresh locked fetch is negligible here. Keep the current gates:
matching repository files alone does not bind all mutable tool-store selections,
receipts, executable bytes and native build inputs admitted by the installer.
Any future reuse should first qualify that complete boundary with Toko Tooling,
including changed-tool rejection; a generic stage seal alone is insufficient.
These measurements establish no cold-cache, other-host or IC product cost.

## Historical attempts and qualification

[#136 — Reconstruct CI and release tooling](https://github.com/dragginzgame/ic-observability/issues/136)
replaced the historical 20-stage roster and annotated-tag change classifier.

Interrupted batch `batch-sSjwd230` retains its original source and tools.
Metrics 0.30.10 was delivered at
`b9d488dec7eaf40c79f665880051b2d45c68ae1a`; Logging 0.25.10 was stopped
before delivery. Never resume this old batch with the replacement pipeline.
Its candidate and durable journals remain unchanged. Normal main was fast-forwarded
to the delivered Metrics prefix before starting this reconstruction.

The previous stage-reuse probe remains historical under
`target/qualification/issue136/`. This design does not use that runner or require
[Toko Tooling #389](https://github.com/dragginzgame/toko-tooling/issues/389).
The unused stage runner and retention probe were retired through the authenticated
0.44.11 exporter (55 entrypoints / 111 files); no managed bytes were hand-edited.
Historical 20-stage and Observability #135 scoped receipts retain their original
semantics; the new `group-validation:3` identity cannot admit their receipts.

Current reconstruction qualification is recorded under
`target/qualification/issue136-rebuild/`. Timings must distinguish simulated
registry/local Git effects, actual compiler/archive work and warm tool/build caches.
No live publication is required to qualify this change.

### Reconstruction qualification — 2026-11-17

The same delivery/recovery harness ran against the prior pipeline at
`b9d488dec7eaf40c79f665880051b2d45c68ae1a` and the local replacement, on
Linux x86_64 with Rust 1.100.0 and Toko Tooling 0.44.11. Both used prepared
managed tools/download caches and fresh disposable candidate target directories;
compiler outputs were reused normally within each candidate. No validation-stage
result was reused. Each run injected failed push, missing prepared tools and an
uncertain upload, then completed both groups with exactly one upload each.

| Measured interval, seconds | Prior pipeline | Replacement |
| --- | ---: | ---: |
| End-to-end fixture through completed delivery/reconciliation and report capture | 281 | 167 |
| Candidate preparation and recovery tool checks | 38.7 | 39.9 |
| Preflight | 18.1 | 17.9 |
| Validation, both groups | 164.6 | 53.0 |
| Metadata preparation and final-version archives | 28.2 | 28.4 |
| Git staging/commit/tag/push, including failed push | 9.5 | 9.4 |
| Simulated registry delivery | 5.9 | 6.4 |

These are single-run fixture observations, not live-release estimates. Git used
local bare remotes; registry upload and HTTP responses were simulated, while
source admission, setup, strict lint, product tests, docs, feature graphs,
allocator-free linking, archive compilation and archive-content readback were real.
`--measure` replaced the five old tooling-regression target bodies with no-ops on
both revisions. Those targets are absent from the new production path, so the
comparison excludes their former execution cost rather than estimating it.
The retained historical delivery above separately measured that expensive work.
Phase rows do not sum exactly to total: they exclude harness orchestration,
explicit readbacks and report capture; parent/child phase timings must not be added.

The old pipeline validated both products and compiled pre-version workspace
archives in each group plan. The replacement validates each product once and
compiles its final-version archive after preparation. Both runs recorded exactly
two successful `release-validate` phases: push/upload recovery did not repeat
validation. New stages measured Metrics 12/4/7 seconds and Logging 13/3/5 seconds
for source admission/lint/product checks. Product tests passed (146 passed,
one pre-existing ignored test). Setup, fresh source/tool admission and final-version
archives now dominate the retained work; they bind each independently prepared
source and publication identity and are intentionally not cached as evidence.

Evidence is under `target/qualification/issue136-rebuild/`: `comparison.json`,
`before-delivery.log`, `after-delivery-final.log`, `measurement-harness.sh` and
`measurement-harness.sha256` identify the same measured harness. The comparison
JSON locates each retained phase journal and validation logs. The final harness
also honors explicit `TMPDIR` for native-CI diagnostic custody; the measured runs
used its default path. Early failed fixture attempts remain retained, including
a sandbox tool-store-lock refusal and a harness edit interrupted between phases;
neither is counted as successful qualification.

Focused plan/input/evidence failures, both-group pre-effect refusals, real Make
package/profile/publication routing, CI selection/manual-tooling wiring and native
diagnostic wiring passed. Exporter admission, Perl/Bash syntax, ShellCheck, local
links and diff checks passed. Changed-wiring qualification replaces the removed
nested matrix; generic producer regression remains upstream. No hosted matrix,
live publication, product source change or sibling mutation is claimed.

### Live delivery — 2026-11-17

The separately authorized delivery completed in batch `batch-dZNTL4CS`, source
`3974fd375485c133b5284255c4d09477167b8c32`. Both packages reached GitHub and
crates.io and passed fresh independent archive/source readback:

| Package | Release commit | Annotated tag object | Registry SHA-256 |
| --- | --- | --- | --- |
| ic-metrics 0.30.11 | `68b43e14d3144511b845b6c81e42398e97c74d3c` | `0cc2e22a4cc85f0d3222c7e1ebd55caa40950bf3` (`metrics-v0.30.11`) | `668d99823f32f894f87b98c6ece3de57653f5f416d479ad4cd7faca223eb6dc3` |
| ic-logging 0.25.10 | `35833473a3620c0b50bce94bfa7b1e8d3e38ea66` | `2ad8e67b5796b6704169d77f9f1547ee5c07f81a` (`logging-v0.25.10`) | `73eb1025ecd62fc521536e2efd9995414d97cfd28b1bae6ba2402ebb70796791` |

The real batch interval was **166.8 seconds**, including prepared-tool admission,
validation, metadata/archive preparation, Git delivery and registry publication.
It used warm managed tool/download caches and a fresh captured candidate; product
compiler outputs were reused within that candidate, never as validation evidence.
No gates or registry effects were substituted. Metrics stages measured 12/5/7
seconds and Logging 12/3/4 seconds for admission/lint/product checks. Shared's
complete validation phases, including observation/sealing overhead, measured
27.8 and 23.9 seconds; metadata plus final archives took 14.5 and 13.9 seconds;
publication/readback took 8.5 and 9.5 seconds. These are one delivery's timings,
not a guarantee for cold setup or later registry conditions.

Readback matched all 34 maintained Metrics files and 16 Logging files. Evidence
is retained in the candidate's `target/publication/verification.EJ8iTk` and
`target/publication/verification.6PQ4tk`. Delivery logs, supplier review, phase
journal and focused post-push review are under `target/deploy/issue136-20261117/`.
The normal branch was reconciled to the delivered Logging commit. Both metadata
increments touched only their own manifest version, lock entry and ledger date;
no actionable post-push finding was identified. Hosted CI is asynchronous and
separate from these completed local/registry checks.

The completed candidate and durable Git journal remain intact. Historical
`batch-sSjwd230` still has its original stopped state; it is not resumed or
converted. No sibling delivery, protected cleanup or duplicate upload occurred.

### Tooling 0.45.0 delivery — 2026-11-18

Authorized batch `batch-C6LML5zV` delivered source
`e9c42adc332eda196ceab27011199ac6eb527e79` to GitHub and crates.io:

| Package | Release commit | Annotated tag object | Registry SHA-256 |
| --- | --- | --- | --- |
| ic-metrics 0.30.12 | `2647e2858ca171616d737f1627741e4b202548f3` | `86300f784e81432416e9ad44b99a11fff75fa9c6` (`metrics-v0.30.12`) | `26acd88e610363878e0c63add0cdeee183ebb506e14ac7321663c201c0c5f7ae` |
| ic-logging 0.25.11 | `f8052d992f9371062a5c81a679214c20a8f72c93` | `03cf5cbf098b3611d0a53d2e1af1e890c055643e` (`logging-v0.25.11`) | `c46acb13f261eb5ecfea855013f76d61fe05917613a3cd651c9c5a49bf22b664` |

The real capture-through-publication interval was **188.1 seconds**, with warm
managed tool/download caches and a fresh candidate. Metrics admission/lint/product
stages took 11/5/7 seconds; Logging took 12/4/5 seconds. Final-version archives,
fresh publication admission and independent registry/source readback passed.
No effects were simulated or validation results reused. Cargo briefly waited on
the shared package cache; this single observation is not a performance guarantee.

Readback matched all 34 maintained Metrics and 16 Logging files, retained under
the candidate's `target/publication/verification.wITGmE` and
`target/publication/verification.r5s1r6`. Supplier review, delivery and reconciliation
logs and phase timings remain under `target/deploy/toko0450-20261118/`.
Optional IC Build 0.87.4 and cargo-sort-derives 0.15.0 upgrades are deferred to the
next requested tooling maintenance pass, as recorded in both ledgers.

The normal branch reconciled to the delivered Logging commit. Focused post-push
review found no actionable issue in the adoption and affected callers; each
release increment changed only its own manifest version, lock entry and ledger
date. Ledger dates use UTC (2026-11-17); this record uses the maintainer's local
date. Hosted CI remains asynchronous. Original candidates, journals and stashes
remain intact; no sibling changes, retirement or duplicate uploads occurred.

## Earlier stage timings

The earlier Metrics 0.30.9 / Logging 0.25.9 batch measured 517 seconds for Metrics' stages and 500 for
Logging's stages. `release-tools-check` dominated at 364 and 355 seconds; native
evidence checks took 51 seconds each. These are retained stage timings,
not total deployment time or a forecast; see the
[delivery receipt](../evidence/releases/toko04411-delivery-20261117.md).
