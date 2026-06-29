# Access Control

## Principles
- Authenticate with `msg.sender`; **never** `tx.origin`.
- Least privilege: each role grants only what it needs; avoid a single all-powerful owner where roles
  fit better.
- Critical operations (upgrades, parameter changes, treasury moves, pausing) behind **multisig +
  timelock**.

## Patterns
- **Ownable / Ownable2Step (OZ):** single owner. Prefer `Ownable2Step` so ownership transfer requires
  the new owner to accept (prevents transferring to a wrong/dead address).
- **AccessControl (OZ):** role-based (`DEFAULT_ADMIN_ROLE`, custom roles). Review who can grant/revoke
  each role and whether the admin role is itself protected.
- **Timelock:** delay between scheduling and executing privileged actions so users can react.
- **Multisig (e.g. Safe):** require M-of-N for admin keys; never an EOA for high-value admin.

## Review checklist
- [ ] Every privileged function has an explicit modifier/role check.
- [ ] No function silently lacks protection (especially `initialize`, `upgradeTo`, setters).
- [ ] Ownership transfer is two-step or otherwise guarded.
- [ ] Admin role cannot be renounced into a locked/unusable state unintentionally.
- [ ] Role grant/revoke events are emitted (traceability).
- [ ] Emergency controls (pause/unpause) are themselves access-controlled and tested.
