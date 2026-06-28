---
name: eth-gas
description: >-
  Reviews Solidity contracts for gas efficiency and performance. Use this skill
  when the user asks to optimize gas, reduce transaction cost, pack storage,
  cache storage reads, or choose between constant/immutable/storage. Flags clear
  inefficiencies without sacrificing safety or clarity for micro-optimizations.
---

# eth-gas — gas & performance review

Flag clear inefficiencies. **Correctness and clarity outrank micro-gains** — gas tips are suggestions,
not blockers, unless they change behavior. Detail in `references/gas-patterns.md`.

## Checklist

- **Compiler:** build with a current solc and the optimizer enabled; prefer `via-IR` where appropriate
  (note the via-IR storage-clearing bug history — see `../references/versions.md`).
- **Storage packing:** group `uint64`/`uint128`/`bool` to share 256-bit slots.
- **Constants/immutables:** `constant` for compile-time values, `immutable` for constructor-set values
  — avoids SLOAD.
- **Calldata:** use `calldata` (not `memory`) for external read-only array/string params.
- **View/pure:** mark read-only functions `view`/`pure` to enable `STATICCALL`.
- **Cache SLOADs:** read storage into a local once when used repeatedly in a function.
- **Upgradeable note:** legacy `__gap` reservation is a v4-era pattern (see eth-upgradeable).

## Discipline
- Never recommend a change that reduces clarity or safety for a negligible saving.
- Rank gas findings **Low/Medium**; they do not block merge unless behavior changes.

## Bundled resources
- `references/gas-patterns.md` — detailed patterns with examples.
- `../references/versions.md` — shared version anchors.
