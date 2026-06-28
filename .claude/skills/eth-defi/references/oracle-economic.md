# Oracle & Economic Security

## Price-oracle manipulation (OWASP SC03) — Critical
- **Root cause:** pricing from a single DEX spot pool (`UniswapV2 getReserves`, `UniswapV3 slot0`) is
  manipulable within one transaction (especially with a flash loan).
- **Require:** manipulation-resistant sources — Chainlink price feeds, TWAP (time-weighted), or a
  multi-source median. Validate:
  - **Staleness:** check `updatedAt` against a max-age; reject stale rounds.
  - **Decimals:** normalize feed decimals; do not assume 18.
  - **Bounds:** sanity-check against min/max and round completeness (`answeredInRound >= roundId`).

## Flash-loan-facilitated attacks (OWASP SC04) — Critical
- Assume an attacker can borrow unlimited single-tx liquidity. Any invariant that depends on a
  spot balance, spot price, or governance weight measured *within* a transaction is exploitable.
- **Defenses:** use manipulation-resistant prices (above); snapshot governance balances at a prior
  block; avoid `balanceOf(this)`-derived pricing; design invariants that hold under transient
  inflation.

## MEV / front-running / sandwich — High
- **Slippage & deadline:** every swap/mint/redeem that touches a market must accept a user
  `minOut`/`maxIn` and a `deadline`; revert otherwise. Never default slippage to 0/unbounded.
- **Ordering leakage:** avoid revealing profitable actions in the public mempool; consider
  commit-reveal or private submission for liquidations/auctions.

## ERC-4626 vault inflation / first-depositor — Critical
- **Attack:** first depositor mints 1 wei share, donates assets directly to the vault, inflating the
  share price so later depositors' deposits round to 0 shares (stolen).
- **Defenses:** virtual shares/offset (OZ v5 ERC4626 default), a minimum initial deposit, or
  dead-shares burned to a non-recoverable address. Verify **rounding favors the vault** on both
  deposit (shares round down) and withdraw (assets round down).

## Review checklist
- [ ] No price derived from a single spot pool or `balanceOf`.
- [ ] Oracle staleness, decimals, and round completeness validated.
- [ ] Invariants hold under flash-loaned, transiently-inflated balances.
- [ ] Slippage + deadline enforced on every market-touching entrypoint.
- [ ] ERC-4626 inflation guarded; rounding favors the vault.
