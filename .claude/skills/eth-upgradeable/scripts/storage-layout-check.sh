#!/usr/bin/env bash
# storage-layout-check.sh — diff the storage layout of a contract between a baseline and the current
# build, failing on any non-append-only change (removed/reordered/retyped slot).
# Uses Foundry's `forge inspect <Contract> storage-layout`. Requires `jq`.
#
# Usage: storage-layout-check.sh <ContractName> [baseline.json]
#   - With a baseline file: diffs current layout against it.
#   - Without: writes the current layout to <ContractName>.storage.json for use as a future baseline.
set -uo pipefail

CONTRACT="${1:?usage: storage-layout-check.sh <ContractName> [baseline.json]}"
BASELINE="${2:-}"

for tool in forge jq; do
  command -v "$tool" >/dev/null 2>&1 || { echo "ERROR: $tool not found"; exit 2; }
done

CURRENT="$(forge inspect "$CONTRACT" storage-layout 2>/dev/null)"
if [ -z "$CURRENT" ]; then echo "ERROR: could not inspect $CONTRACT"; exit 2; fi

if [ -z "$BASELINE" ]; then
  echo "$CURRENT" | jq '.' > "${CONTRACT}.storage.json"
  echo "Wrote baseline ${CONTRACT}.storage.json (no diff performed)."
  exit 0
fi

[ -f "$BASELINE" ] || { echo "ERROR: baseline $BASELINE not found"; exit 2; }

# Compare the ordered (slot,label,type) tuples of existing variables. The new layout must contain the
# baseline tuples as a prefix (append-only). Any change to an existing slot is a violation.
norm() { jq -S '[.storage[] | {slot, label, type, offset}]'; }

OLD="$(cat "$BASELINE" | norm)"
NEW="$(echo "$CURRENT" | norm)"

OLD_LEN="$(echo "$OLD" | jq 'length')"
PREFIX="$(echo "$NEW" | jq --argjson n "$OLD_LEN" '.[0:$n]')"

if [ "$OLD" == "$PREFIX" ]; then
  echo "OK: storage layout for $CONTRACT is append-only relative to baseline."
  exit 0
else
  echo "FAIL: storage layout for $CONTRACT changed an existing slot (non-append-only)."
  echo "--- baseline (existing vars) ---"; echo "$OLD"
  echo "--- current  (same range)    ---"; echo "$PREFIX"
  exit 1
fi
