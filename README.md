# IC Observability

Portable measurement and diagnostic logging in one Rust workspace, with separate
application-selected crates.

The [documentation index](docs/README.md) separates product contracts, development
commands, shared tooling references and historical evidence.

| Crate | Responsibility | Release group |
| --- | --- | --- |
| [ic-metrics](crates/ic-metrics/README.md) | Application instrumentation and optional bounded heap recording | `metrics` |
| [ic-logging](crates/ic-logging/README.md) | Bounded heap logs, UTF-8-safe truncation, explicit age retention and scan-bounded cursor pages | `logging` |

The workspace is the renamed IC Metrics repository. It shares one catalog,
lockfile and compiler policy, with independent `metrics` and `logging` release
groups. Neither library
depends on the other. Consumers can keep selecting `ic-metrics` by its existing
package name; logging is a separate opt-in dependency.

Both libraries are `no_std` and have no production dependencies. Fixed Metrics recording is allocation-free;
Metrics' optional `recording` feature and the Logging library use `alloc`.
Applications own attribution, labels, clocks, authorization, lifecycle and
endpoints. Canic's metrics adapter owns the shared reporting endpoint and DTOs.
Logging supplies no global recorder, timer or IC exports. The
[independent worker example](crates/ic-logging/examples/worker.rs) demonstrates
logging without Canic. The
[byte-budgeted export example](crates/ic-logging/examples/byte-budgeted-export/main.rs)
checks exact UTF-8 row lengths before writing accepted rows into a bounded response,
with typed oversized-row errors and cursor continuation.
Select the libraries in your Cargo manifest.

```toml
[dependencies]
ic-metrics = "0.30"
ic-logging = "0.26"
```

Enable `recording` for bounded Metrics retention. Metrics follows
the [0.29 instrumentation boundary](releases/metrics/0.29.md): no general numeric
helpers or recorder Serde traits. Governed storage uses explicit restoration;
Canic's adapter owns report DTOs, validation, Wire schemas and generated clients.
The [API inventory](docs/architecture/metrics-api.md) and [Logging contract](docs/architecture/logging.md)
describe current behavior. Earlier migration guides retain their recorded scope
and are grouped in the [documentation index](docs/README.md#earlier-contracts).

Governed persistence belongs at the Storage integration boundary. Logging's
passive checkpoints carry validated state, and the heap engine has no storage
dependency. See the [Logging boundary](docs/architecture/logging.md) and the
[current IC Storage contract](https://github.com/dragginzgame/ic-storage).

## Release and package publication

Use `RELEASE_GROUP=metrics` for `ic-metrics` and `RELEASE_GROUP=logging`
for `ic-logging`. Each group advances its own version and ledger. Git delivery
captures committed source and validates the selected package. Use an explicit
publication command or batch publication target to upload that group's package
to crates.io.

See the [independent release guide](docs/releases/independent-releases.md) for
commands, validation stages, publication prerequisites and recovery.

## Development

Use the pinned Rust 1.100.0 toolchain with rustfmt and Clippy. Starting with
Metrics 0.30.0 and Logging 0.25.0, both libraries require Rust 1.100.0 on native
and Wasm. [Local setup](https://github.com/dragginzgame/toko-tooling/blob/8eb734758129eef2d2190c4fd22e00b52525f41a/docs/adoption/local-setup.md) owns explicit
common-tool preparation through `make install-tools` and offline admission with
`make tools-check`. Installed shared executables and catalogs live under
`vendor/toko-tooling/`; local product scripts and release policies stay outside it. Checks do not install tools or change dependency selections.

Select the affected package during development:

```sh
cargo test --locked -p ic-logging --lib
cargo test --locked -p ic-logging --doc
cargo run --locked -p ic-logging --example worker
```

Use `-p ic-metrics` for Metrics checks and select `--features recording` for its
optional recorder. The [host guide](docs/development/hosts.md) owns focused
commands and evidence limits. Aggregate CI covers both members. Release checks
and registry publication use the explicitly selected release group.

[Ownership](docs/architecture/extraction.md) · [Logging boundary](docs/architecture/logging.md) ·
[Changelogs](CHANGELOG.md) · [Current handoff](docs/status/current.md) ·
[Contribution rules](TOKO-TOOLING.md#scope-and-authorization)

## Licence

[Toko Studios Network Licence 1.1](LICENSE.md).

The [source inventory](docs/governance/source-origins.md) records current component origins
and the distinction between maintained source and external build inputs.
