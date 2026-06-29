## ADDED Requirements

### Requirement: Security-Focused Contract Review

The `eth-security` skill SHALL drive a security checklist covering reentrancy (including cross-function
and read-only), business-logic/invariant flaws, arithmetic and `unchecked` usage, unchecked external
calls, `tx.origin` auth, `delegatecall` and `selfdestruct` (EIP-6780) risk, ERC-20 approval races,
signature replay (EIP-712/permit), DoS/gas griefing, randomness misuse, and proxy-initialization risk,
mapping each finding to a severity.

#### Scenario: Reentrancy check requested
- **WHEN** the user asks to "check for reentrancy" or run a "security review"
- **THEN** `eth-security` triggers and enforces Checks-Effects-Interactions and `ReentrancyGuard` guidance, flagging violations with severity

#### Scenario: Defer economic risk to eth-defi
- **WHEN** the review surfaces oracle, flash-loan, or MEV concerns
- **THEN** `eth-security` defers that depth to `eth-defi`

### Requirement: Independent Audit Recommendation

The `eth-security` skill SHALL recommend independent audit or bug bounty for high-value contracts,
stating that automated tooling is necessary but not sufficient.

#### Scenario: High-value contract reviewed
- **WHEN** a contract handling significant value is reviewed
- **THEN** the output recommends independent human audit in addition to the automated findings
