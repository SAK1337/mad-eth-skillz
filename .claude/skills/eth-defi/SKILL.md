---
name: eth-defi
description: >-
  Reviews DeFi economic security and cross-chain/L2 risks in Solidity
  contracts. Use this skill when the user asks about price-oracle manipulation,
  flash-loan attacks, MEV, front-running or sandwich attacks, slippage and
  deadline protection, ERC-4626 vault inflation/first-depositor attacks, bridge
  or cross-chain message safety, L2 nuances (sequencer downtime, L1/L2
  messaging, block.number/timestamp semantics), or account abstraction
  (ERC-4337, EIP-7702). Complements eth-security for value-handling protocols.
---

# eth-defi — economic & cross-chain review

For contracts that price assets, pool funds, integrate oracles/DEXs, bridge, or use account
abstraction. Maps to OWASP Smart Contract Top 10 (2026) **SC03 Price Oracle Manipulation** and
**SC04 Flash-Loan-Facilitated Attacks**. Depth in `references/oracle-economic.md` and
`references/cross-chain-aa.md`.

## Economic checklist (`references/oracle-economic.md`)

- **Price oracles:** never price collateral or swaps from a single DEX spot pool
  (`getReserves`/`slot0`). Require manipulation-resistant feeds (Chainlink price feeds, TWAP,
  multi-source); validate freshness/staleness and decimals.
- **Flash loans:** assume any single-tx liquidity is available to an attacker; invariants must hold
  even when balances are transiently inflated. Avoid spot-balance-based pricing/voting within a tx.
- **MEV / front-running / sandwich:** enforce user-supplied slippage bounds and `deadline`; consider
  commit-reveal or private-mempool submission for sensitive actions; avoid leaking profitable
  ordering.
- **ERC-4626 vaults:** guard the first-depositor/donation **inflation attack** (virtual shares/offset,
  minimum initial deposit, or dead shares); verify share↔asset rounding favors the vault.

## Cross-chain & AA checklist (`references/cross-chain-aa.md`)

- **Bridges / cross-chain:** validate source chain, message uniqueness (replay protection), and trust
  assumptions; never trust unauthenticated cross-chain payloads.
- **L2 nuances:** account for sequencer downtime (Chainlink L2 sequencer-uptime feed), L1↔L2 messaging
  latency/finality, and that `block.number`/`block.timestamp` semantics differ across L2s.
- **Account abstraction:** treat `validateUserOp` as the security boundary; review paymaster/bundler
  trust, replay/griefing, and **EIP-7702** delegation risks (an EOA temporarily executing contract
  code) for post-Pectra flows.

## Bundled resources
- `references/oracle-economic.md` — oracle manipulation, flash loans, MEV, ERC-4626.
- `references/cross-chain-aa.md` — bridges, L2 nuances, ERC-4337/EIP-7702.
- `../references/versions.md` — shared version anchors (EIP-6780, etc.).
