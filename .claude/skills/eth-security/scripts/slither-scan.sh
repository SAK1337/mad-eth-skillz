#!/usr/bin/env bash
# slither-scan.sh — run Slither static analysis with the project config and emit machine-readable
# findings alongside human output. Skips gracefully if Slither is not installed.
set -uo pipefail

ROOT="${1:-.}"
OUT="${2:-slither-report.json}"
cd "$ROOT" || { echo "cannot cd to $ROOT"; exit 2; }

if ! command -v slither >/dev/null 2>&1; then
  echo "WARN: slither not found — install with 'pip install slither-analyzer'"
  exit 2
fi

echo "Running Slither on $ROOT (json -> $OUT)…"
# --json writes machine-readable output; Slither exits non-zero when it finds issues.
slither . --json "$OUT"
rc=$?

if [ "$rc" -ne 0 ]; then
  echo "Slither reported findings — review $OUT and triage by severity before proceeding."
else
  echo "Slither found no issues."
fi
exit "$rc"
