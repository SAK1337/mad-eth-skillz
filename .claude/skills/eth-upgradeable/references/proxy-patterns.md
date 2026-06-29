# Proxy Patterns

## Initializer protection (critical)
- A proxy delegates to a logic (implementation) contract; the logic's own storage is never used in
  production, but if the **implementation** is left initializable, an attacker can initialize it and
  (for UUPS) call `upgradeTo`/`selfdestruct`-equivalent paths — the Parity multisig class of bug.
- **Always** call `_disableInitializers()` in the implementation's `constructor`.
- Use OZ `initializer` (once) and `reinitializer(n)` (versioned re-init) modifiers; never a plain
  `initialize()` without the guard.

## UUPS vs Transparent
| | UUPS | Transparent |
|---|---|---|
| Upgrade logic lives in | the implementation (`_authorizeUpgrade`) | the proxy admin (ProxyAdmin) |
| Proxy size / cost | smaller, cheaper calls | larger proxy |
| Main risk | forgetting/mis-protecting the upgrade function bricks upgrades or opens takeover | admin-vs-user function clash handled by the proxy |
| `_authorizeUpgrade` | MUST be access-controlled | n/a |

- For **UUPS**, verify `_authorizeUpgrade` is present and access-controlled (e.g. `onlyOwner` /
  role). A missing or public one is Critical.

## Inheritance & initialization order
- Each upgradeable parent exposes a `__Parent_init` (and `__Parent_init_unchained`); the top-level
  `initialize` must call them in the correct order. A skipped parent initializer (e.g. `__Ownable_init`)
  leaves state unset — review the full chain.

## ERC-7201 namespaced storage (OZ v5)
- v5 stores each contract's state under a unique namespace slot computed per ERC-7201, eliminating
  the fragile `__gap` accounting. New code should follow the namespaced layout; see
  `storage-layout.md` for migration from v4.
