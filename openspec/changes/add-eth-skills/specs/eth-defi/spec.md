## ADDED Requirements

### Requirement: DeFi Economic And Cross-Chain Review

The `eth-defi` skill SHALL review economic and cross-chain/L2 risks — price-oracle manipulation,
flash-loan-facilitated attacks, MEV/front-running/sandwich, slippage/deadline protection, ERC-4626
vault inflation, bridge/cross-chain message safety, L2 nuances, and account abstraction
(ERC-4337/EIP-7702) — mapping findings to OWASP Smart Contract Top 10 SC03 and SC04.

#### Scenario: Oracle manipulation check requested
- **WHEN** the user asks "is this oracle manipulable" or about "flash loan" safety
- **THEN** `eth-defi` triggers and flags single-source/spot-pool pricing, requiring manipulation-resistant feeds with staleness and decimals validation

#### Scenario: Vault inflation check
- **WHEN** the contract is an ERC-4626 vault
- **THEN** `eth-defi` checks the first-depositor/donation inflation attack and share/asset rounding direction
