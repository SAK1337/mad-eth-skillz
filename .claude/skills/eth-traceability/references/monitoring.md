# Monitoring & Incident Response

Deployment is the start of operations, not the end. Observability + a runbook turn an incident into a
controlled response.

## What to monitor
- **Admin/security events:** `OwnershipTransferred`, role grants/revokes, `Paused`/`Unpaused`,
  `Upgraded`, parameter changes.
- **Value flows:** large transfers/withdrawals, unusual mint/burn, TVL swings.
- **Health invariants:** solvency (assets ≥ liabilities), oracle staleness, pause state.

## Tooling
- **OpenZeppelin Defender / Monitor** — on-chain monitors + automated responses (e.g. auto-pause).
- **Tenderly** — alerts, simulation, real-time transaction tracing.
- **Etherscan API watchers** — lightweight event/address polling for alerts.

## Admin controls & keys
- Admin keys behind **multisig + timelock**; no single EOA controls upgrades or the treasury.
- A **fail-safe** (pause / circuit-breaker) that is itself access-controlled and tested.

## Incident runbook (maintain in-repo)
- How to **pause** the system and who can.
- How to **revoke** a compromised role / rotate keys.
- How to **emergency-withdraw** or migrate funds, if supported.
- Contacts (security, multisig signers) and escalation order.
- Post-deployment **smoke tests** to run on the live network after deploy/upgrade.

## Review checklist
- [ ] Critical events are emitted and watched.
- [ ] Alerts configured (Defender/Tenderly/Etherscan) before mainnet.
- [ ] Pause/circuit-breaker exists and is tested.
- [ ] Runbook exists and names responsible parties.
