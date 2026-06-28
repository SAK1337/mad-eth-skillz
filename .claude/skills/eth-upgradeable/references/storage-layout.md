# Storage Layout Safety

## The append-only rule
When upgrading, the storage layout of the new implementation must be **compatible** with the old:
- **Never** remove, reorder, or change the type/size of existing state variables.
- **Only append** new variables after the existing ones (or in a new namespace under ERC-7201).
- Changing a variable's type, packing, or order silently corrupts data because slots are positional.

## v4 `__gap` (legacy)
- v4 upgradeable contracts reserved trailing slots: `uint256[50] private __gap;`. Adding a new
  variable consumed one gap slot (`__gap` shrinks to `[49]`). Mis-sizing the gap across an inheritance
  chain caused collisions.

## v5 ERC-7201 namespaced storage
- v5 places each contract's state in a struct stored at a deterministic namespace slot, so unrelated
  contracts in the inheritance tree can't collide and `__gap` bookkeeping is unnecessary.

## v4 → v5 migration (NOT storage-safe by default)
- The layout model **changes** between v4 (`__gap`) and v5 (namespaced). A naive upgrade can remap
  existing data. Treat any v4→v5 upgrade as an **explicit migration review**: compare the old and new
  layouts variable-by-variable and confirm each prior slot still holds the same data.

## CI enforcement
- Run `scripts/storage-layout-check.sh` to diff the compiled storage layout between the previous and
  current implementation and **fail** on any non-append-only change (removed/reordered/retyped slot).

## Review checklist
- [ ] No existing variable removed, reordered, or retyped.
- [ ] New state appended only (or added in a fresh ERC-7201 namespace).
- [ ] v4→v5 migrations reviewed slot-by-slot.
- [ ] Storage-layout diff runs in CI and blocks unsafe changes.
