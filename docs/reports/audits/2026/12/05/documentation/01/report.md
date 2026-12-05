# Observability documentation audit, 2026-12-05

**Pass with findings.** Two maintained reader paths still lead to retired Wire
qualification or Metrics transition guidance. Both have a repository owner and
concrete corrections in [Observability #149](https://github.com/dragginzgame/ic-observability/issues/149).

## Scope and evidence

This maintainer-requested review started at `2f598846806d2cb4920dd944ab251e69c95ed907`.
The checkout included the local 0.48.3 tooling adoption and the five migration-guide
retirements for [Observability #148](https://github.com/dragginzgame/ic-observability/issues/148).
The overlay SHA-256 was `b63bfe06527ab15a48b7577414233573058b5d9d0b2f95e0162e49fdca90eabc`.
The review applied the public-documentation and example checks from the
[pinned hygiene method](https://github.com/dragginzgame/toko-tooling/blob/5e6f202cfda5dc47ced73499db1c96b83d835000/audits/code-hygiene.md).

The inventory started with 143 tracked Markdown files. Inspection covered root
and package entry points, embedded Metrics guides, architecture, development,
release instructions, handoff, ledgers and evidence indexes. Local links were
checked across the full documentation tree, including protected receipts and
previous audits. Historical claims were evaluated in their original release
context. Searches for versioned guidance and retired command, feature and
fixture names were followed to the manifests, source, Make help, CI policy,
Git tree, registry index or owning issue as appropriate.

## Findings

| Reader path | Impact and disposition |
| --- | --- |
| Documentation index and architecture → 0.18–0.23 migration guides | Resolved locally under Observability #148. The package Logging guide covers append admission, topic matching and cursor continuation. The architecture guide retains the host decision for existing checkpoint formats. Each historical link resolves to the matching original Git blob. |
| Host guide → Wire fixture directories | Low. The guide says the directories contain historical guides. Neither directory exists in the current Git tree. Correct the host guide when addressing Observability #149. |
| Metrics package README → 0.29 migration | Medium. A new integrator reaches the old Rust 1.99.1 floor and a statement that the instrumentation issue remains open. Both manifests inherit Rust 1.100.0. The producer issue closed on 2026-11-04. Route current readers to the API inventory and reserve the version-specific guidance for release history. [Observability #130](https://github.com/dragginzgame/ic-observability/issues/130) |
| Make help and host guide → line counter | Resolved during adoption. Both now name the installed `tcloc` launcher. The historical delivery receipt retains the command shipped at its recorded version. |
| Current handoff → December 3 release pair | Updated the handoff against the December 4 release tags and the crates.io indexes for Metrics 0.30.29 and Logging 0.26.6. Recovery references retain their original identities. |

## Verification

Repository and package documentation link checks, the CI selection fixture,
snapshot admission, dependency pins and diff whitespace checks passed locally.
The installed launcher reported the Metrics recording module and ranked repository
Markdown. GitHub returned the same five archived guide blob IDs as the starting
Git tree. The checks cover local links and the historical targets changed by this
batch. They do not establish availability of every external URL or repeat
historical product, hosted CI or deployment qualification.
