#!/usr/bin/env bash
# Shared companions: scripts/ci/setup-evidence.pl scripts/ci/package-native-recovery-evidence.sh vendor/toko-tooling/scripts/ci/collect-tool-evidence.sh vendor/toko-tooling/scripts/ci/formatting-evidence.sh vendor/toko-tooling/scripts/ci/archive-evidence.sh vendor/toko-tooling/ci/tool-versions.env vendor/toko-tooling/ci/ic-tools.tsv
set -euo pipefail
[[ $# == 0 ]] || { echo 'usage: collect-native-evidence.sh (workflow outcomes in environment)' >&2; exit 2; }
root="${BASH_SOURCE[0]}"
[[ "$root" == /* ]] || root="$PWD/$root"
root="$(cd -P "${root%/*}/../.." && printf '%s/.' "$PWD")"
root="${root%/.}"
cd "$root"
mkdir -p target/evidence/native-ci
# Setup publishes only bounded, sanitized logs and status records. Full recovery
# custody starts after setup, when the native gate actually runs.
case "$NATIVE_OUTCOME" in
    success|failure) ;;
    *) exec perl scripts/ci/setup-evidence.pl --collect target/evidence/native-ci \
        target/evidence/native-diagnostics.tar.gz ;;
esac
git rev-parse HEAD > target/evidence/native-ci/source-commit.txt
printf 'native=%s\ninputs=%s\ntools=%s\nhost=%s\ncompiler=%s\ntoolchain=%s\nprerequisites=%s\nhost_tools=%s\ntool_inputs=%s\napplication_sources=%s\nsetup_smoke=%s\n' \
    "$NATIVE_OUTCOME" "$INPUT_OUTCOME" "$TOOLS_OUTCOME" \
    "$HOST_OUTCOME" "$COMPILER_OUTCOME" "$TOOLCHAIN_OUTCOME" \
    "$PREREQUISITES_OUTCOME" "$HOST_TOOLS_OUTCOME" "$TOOL_INPUT_OUTCOME" "$APPLICATION_OUTCOME" \
    "$SETUP_OUTCOME" \
    > target/evidence/native-ci/outcome.txt
# Publish readable diagnostics before collecting recovery-only inputs.
collect_recovery_inputs() {
    local evidence="$PWD/target/evidence/native-ci" diagnostics status=0
    if [[ "$TOOLS_OUTCOME" == failure || "$HOST_TOOLS_OUTCOME" == failure ]]; then
        diagnostics="$(mktemp -d "$evidence/tool-evidence.XXXXXX")" || return 2
        bash vendor/toko-tooling/scripts/ci/collect-tool-evidence.sh "$evidence/tool-candidates.tar.gz" \
            "$PWD" "$diagnostics" full "$PWD/vendor/toko-tooling/ci/tool-versions.env" \
            "$PWD/vendor/toko-tooling/ci/ic-tools.tsv" > /dev/null || status=$?
        [[ "$status" != 2 ]] || return 2
    fi
    # shellcheck source=vendor/toko-tooling/scripts/ci/formatting-evidence.sh
    source vendor/toko-tooling/scripts/ci/formatting-evidence.sh
    select_formatting_evidence "${RUNNER_TEMP:-${TMPDIR:-/tmp}}" || return 2
    if [[ ${#formatting_evidence[@]} != 0 ]]; then
        bash vendor/toko-tooling/scripts/ci/archive-evidence.sh "$evidence/formatting-logs.tar.gz" \
            "${formatting_evidence[@]}" || return 2
    fi
    return "$status"
}
collection_status=0
if perl scripts/ci/setup-evidence.pl --collect-native target/evidence/native-ci \
    target/evidence/native-diagnostics.tar.gz; then
    collect_recovery_inputs || collection_status=$?
else
    collection_status=2
fi
# Attempt recovery packaging even after collection fails, preserving the first error.
archive_status=0
bash scripts/ci/package-native-recovery-evidence.sh \
    target/evidence/native-ci target/evidence/native-ci.tar.gz || archive_status=$?
if [[ "$archive_status" != 0 ]]; then
    printf 'Native recovery archive failed (exit %s)\n' "$archive_status" >&2
fi
if [[ "$collection_status" != 0 ]]; then exit "$collection_status"; fi
exit "$archive_status"
