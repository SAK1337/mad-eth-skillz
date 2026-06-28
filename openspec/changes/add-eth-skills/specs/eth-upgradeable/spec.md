## ADDED Requirements

### Requirement: Proxy And Upgradeability Safety Review

The `eth-upgradeable` skill SHALL review proxy/upgradeable contracts for initializer protection
(`_disableInitializers()` in the implementation constructor), append-only storage safety with
ERC-7201 namespaced storage, UUPS-vs-Transparent trade-offs, and correct chained parent-initializer
calls.

#### Scenario: Proxy safety requested
- **WHEN** the user asks "is this proxy safe", about "UUPS", or "storage layout"
- **THEN** `eth-upgradeable` triggers and checks initializer protection and append-only storage, flagging violations

#### Scenario: Major-version migration flagged
- **WHEN** an OpenZeppelin upgradeable contract is upgraded across a major version (e.g. v4 to v5)
- **THEN** `eth-upgradeable` flags that the change is not storage-safe by default and requires explicit migration review
