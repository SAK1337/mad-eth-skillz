#!/usr/bin/env bash
# run-automated-checks.sh — orchestrate Solhint + Slither + build for an eth-review pass.
# Runs each available tool, aggregates exit status, and reports a triage summary.
# Tools that are not installed are skipped with a warning (not a failure) so the script
# is usable in partial environments. Real findings (non-zero from a tool that ran) fail the run.
set -uo pipefail

ROOT="${1:-.}"
cd "$ROOT" || { echo "cannot cd to $ROOT"; exit 2; }

status=0
ran_any=0

have() { command -v "$1" >/dev/null 2>&1; }
section() { printf '\n=== %s ===\n' "$1"; }

# --- Solhint (lint) ---
if have solhint; then
  ran_any=1; section "Solhint"
  if ! solhint 'contracts/**/*.sol' 'src/**/*.sol' 2>/dev/null; then status=1; fi
else
  echo "WARN: solhint not found — skipping lint"
fi

# --- Build (Foundry preferred, else Hardhat) ---
if have forge; then
  ran_any=1; section "forge build"
  if ! forge build; then status=1; fi
elif have npx && [ -f hardhat.config.js -o -f hardhat.config.ts ]; then
  ran_any=1; section "hardhat compile"
  if ! npx hardhat compile; then status=1; fi
else
  echo "WARN: no forge or hardhat build found — skipping compile"
fi

# --- Slither (static analysis) ---
if have slither; then
  ran_any=1; section "Slither"
  # Slither exits non-zero when it finds issues; surface but keep going.
  if ! slither . ; then status=1; fi
else
  echo "WARN: slither not found — skipping static analysis"
fi

section "Summary"
if [ "$ran_any" -eq 0 ]; then
  echo "No tools were available to run. Install solhint, foundry, and slither."
  exit 2
fi
if [ "$status" -ne 0 ]; then
  echo "Automated checks reported findings or build failures — triage before proceeding."
else
  echo "Automated checks passed (no findings from available tools)."
fi
exit "$status"
