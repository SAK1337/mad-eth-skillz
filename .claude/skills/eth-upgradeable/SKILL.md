---
name: eth-upgradeable
description: >-
  Reviews upgradeable/proxy Solidity contracts for safety. Use this skill when
  the user asks about proxy patterns, UUPS vs Transparent proxies, upgrade
  safety, storage layout collisions, initializer protection, _disableInitializers,
  ERC-7201 namespaced storage, or migrating OpenZeppelin upgradeable contracts.
---

# eth-upgradeable — proxy & upgrade safety

Review upgradeable contracts for initializer protection, storage safety, and pattern correctness.
Detail in `references/proxy-patterns.md` and `references/storage-layout.md`. Enforce a storage-layout
diff in CI via `scripts/storage-layout-check.sh`.

## Checklist

- **Initializers:** logic contracts must call `_disableInitializers()` in their constructor; never
  leave an implementation uninitialized (Parity-wallet class of bug). Use OZ
  `initializer`/`reinitializer` modifiers.
- **Storage safety:** upgrades must be **append-only**. OpenZeppelin Contracts **v5** adopts
  **ERC-7201 namespaced storage**, replacing the v4 `uint256[__N__] __gap` buffer. Enforce a
  storage-layout diff check in CI.
- **Pattern choice:** document UUPS vs Transparent trade-offs. UUPS puts upgrade logic in the
  implementation (smaller proxy, but the upgrade function must not be forgotten or left unprotected);
  Transparent puts it in the proxy admin.
- **Inheritance:** call parent initializers via the chained `__X_init` functions; review inheritance
  order so no parent initializer is silently skipped.
- **Migration warning:** upgrading OZ upgradeable contracts across major versions (v4→v5) is **not
  storage-safe by default** due to the layout model change — require explicit migration review.

## Bundled resources
- `references/proxy-patterns.md` — UUPS vs Transparent, `_disableInitializers`, ERC-7201.
- `references/storage-layout.md` — namespaced storage, `__gap` migration, append-only rules.
- `scripts/storage-layout-check.sh` — diff storage layout between versions (via bash).
- `../references/versions.md` — OZ 5.x / ERC-7201 / EIP-6780 anchors.
