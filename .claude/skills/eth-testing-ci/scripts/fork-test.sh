#!/usr/bin/env bash
# fork-test.sh — run the mainnet-fork test suite against a configured RPC endpoint.
# Reads the RPC URL from MAINNET_RPC_URL (a masked CI secret) — never hard-code or echo it.
# Usage: fork-test.sh [match_path]   (default: tests tagged Fork)
set -uo pipefail

command -v forge >/dev/null 2>&1 || { echo "ERROR: forge not found"; exit 2; }

: "${MAINNET_RPC_URL:?set MAINNET_RPC_URL (masked secret) to a fork RPC endpoint}"

MATCH="${1:-Fork}"
BLOCK="${FORK_BLOCK:-}"   # optional pinned block for reproducibility

echo "Running fork tests (match: *${MATCH}*) against configured RPC…"
args=(test --fork-url "$MAINNET_RPC_URL" --match-path "*${MATCH}*" -vvv)
if [ -n "$BLOCK" ]; then
  args+=(--fork-block-number "$BLOCK")
fi

forge "${args[@]}"
rc=$?
if [ "$rc" -ne 0 ]; then
  echo "Fork tests failed."
else
  echo "Fork tests passed."
fi
exit "$rc"
