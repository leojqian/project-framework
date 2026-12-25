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
    exit 1
  fi
}

# Replace these with the project's own steps.
step "1 environment"        bash -c 'python3 -m venv .venv && .venv/bin/pip install -q -r requirements-lock.txt'
step "2 tests"              .venv/bin/python -m pytest -q
step "3 frozen-file hashes" bash -c 'if command -v sha256sum >/dev/null; then sha256sum -c data/SHA256SUMS; else shasum -a 256 -c data/SHA256SUMS; fi'
step "4 regenerate results" bash -c '.venv/bin/python analysis/report.py --out /tmp/repro && cmp -s /tmp/repro/summary.csv results/summary.csv'

printf '\n'; printf '%s\n' "${results[@]}"
printf '\nREPRODUCED\n'
