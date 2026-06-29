# Gas Patterns

Ordered roughly by impact. Always measure with `forge test --gas-report` / `forge snapshot` rather
than guessing.

## Storage (the big wins)
- **Pack structs/slots:** adjacent `uint64`/`uint128`/`bool`/`address` (160-bit) fields can share a
  256-bit slot. Order fields by size. Saves SSTORE/SLOAD.
- **Cache SLOADs:** `uint256 x = s.value;` once, then use `x`, instead of repeated `s.value` reads. A
  warm SLOAD is ~100 gas but cold is ~2100; locals are ~3.
- **`constant` vs `immutable`:** `constant` for compile-time literals (inlined, no storage);
  `immutable` for values set once in the constructor (stored in code, not a storage slot).
- **Minimize storage writes:** batch updates; avoid writing unchanged values; clear-to-zero refunds
  are limited post-EIP-3529.

## Calldata & memory
- **`calldata`** for external function read-only array/string/struct params avoids a memory copy.
- Avoid copying large structs/arrays to `memory` when a `calldata`/storage pointer suffices.

## Function & visibility
- Mark read-only functions **`view`/`pure`** to enable `STATICCALL` and signal intent.
- `external` vs `public`: `external` can be marginally cheaper for functions never called internally.

## Loops & computation
- Cache `array.length` in a local before the loop.
- Avoid redundant recomputation; hoist invariants out of loops.
- Prefer mappings to arrays when you don't need enumeration.

## Compiler
- Enable the optimizer; tune `runs` to the deployment/usage ratio.
- Consider `via-IR` for better optimization — but verify against the via-IR storage-clearing bug
  history in `../references/versions.md` and test thoroughly.

## Discipline reminder
Micro-optimizations that obscure intent (e.g. assembly for a few gas, unchecked math without a clear
bound) are usually **not** worth it. Prioritize safety and readability; quote measured savings.
