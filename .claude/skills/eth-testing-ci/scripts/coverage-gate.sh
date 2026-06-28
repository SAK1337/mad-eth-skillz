#!/usr/bin/env bash
# coverage-gate.sh — run forge coverage and fail if total line coverage is below a threshold.
# Usage: coverage-gate.sh [threshold_percent]   (default 95)
set -uo pipefail

THRESHOLD="${1:-95}"

command -v forge >/dev/null 2>&1 || { echo "ERROR: forge not found"; exit 2; }

echo "Running forge coverage (threshold ${THRESHOLD}%)…"
# `forge coverage --report summary` prints a table; parse the Total row's line-coverage percentage.
SUMMARY="$(forge coverage --report summary 2>/dev/null)" || { echo "ERROR: coverage run failed"; exit 2; }
echo "$SUMMARY"

# Extract the first percentage on the Total line (e.g. "| Total | 96.30% (...) |").
PCT="$(printf '%s\n' "$SUMMARY" | grep -i 'Total' | grep -oE '[0-9]+\.[0-9]+%' | head -n1 | tr -d '%')"

if [ -z "$PCT" ]; then
  echo "ERROR: could not parse coverage percentage from summary"
  exit 2
fi

# Compare with awk (handles decimals without bc).
if awk -v p="$PCT" -v t="$THRESHOLD" 'BEGIN { exit !(p+0 >= t+0) }'; then
  echo "PASS: coverage ${PCT}% >= ${THRESHOLD}%"
  exit 0
else
  echo "FAIL: coverage ${PCT}% < ${THRESHOLD}%"
  exit 1
fi
