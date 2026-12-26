#!/usr/bin/env bash
# One-command rerun from a fresh clone. Prints PASS/FAIL per step, stops at the first failure,
# and prints REPRODUCED when every step passes. Needs no API keys.
# Usage: bash scripts/reproduce.sh
set -uo pipefail
cd "$(dirname "$0")/.."

results=()
step() {
  local name="$1"; shift
  printf '== %s\n' "$name"
  if "$@"; then
    results+=("PASS  $name")
  else
    results+=("FAIL  $name")
    printf '\n'; printf '%s\n' "${results[@]}"
    printf '\nFAILED at: %s\n' "$name"
    printf 'Regenerated outputs kept in: %s\n' "${OUT:-none}"
    exit 1
  fi
}

OUT="$(mktemp -d)"

# Replace these with the project's own steps.
# Pin the interpreter the results were produced with:
step "0 interpreter"        python3 -c 'import sys; assert sys.version_info[:2] == (3, 11), sys.version'
step "1 environment"        bash -c 'python3 -m venv .venv && .venv/bin/pip install -q -r requirements-lock.txt'
step "2 tests"              .venv/bin/python -m pytest -q
step "3 frozen-file hashes" bash -c 'if command -v sha256sum >/dev/null; then sha256sum -c data/SHA256SUMS; else shasum -a 256 -c data/SHA256SUMS; fi'
step "4 regenerate results" .venv/bin/python analysis/report.py --out "$OUT"
# Byte for byte where the pipeline is exactly deterministic on every platform:
step "5 results match"      cmp "$OUT/summary.csv" results/summary.csv
# Where floating point can differ across platforms, compare within a stated tolerance instead, for example:
# step "5 results match"    .venv/bin/python scripts/compare_csv.py "$OUT/summary.csv" results/summary.csv --rtol 1e-9

printf '\n'; printf '%s\n' "${results[@]}"
rm -rf "$OUT"
printf '\nREPRODUCED\n'
