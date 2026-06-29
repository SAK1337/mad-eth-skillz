---
name: eth-security
description: >-
  Performs security-focused review of Solidity smart contracts. Use this skill
  when the user asks to check for vulnerabilities, hunt for reentrancy, review
  access control, assess whether a contract is exploitable, validate the
  Checks-Effects-Interactions pattern, review signature/permit handling, or run
  a security audit pass. Covers reentrancy, business-logic flaws, tx.origin
  auth, unchecked external calls, delegatecall and selfdestruct (EIP-6780)
  risks, ERC-20 approval races, signature replay (EIP-712), DoS/gas griefing,
  randomness misuse, and proxy-initialization risks, mapped to severity. For
  oracle/flash-loan/MEV and cross-chain risks, defer to eth-defi.
---

# eth-security — security-focused review

Drive the checklist below and assign every finding a severity (see
`../eth-review/references/severity-model.md`). Depth lives in the reference files. For oracle,
flash-loan, MEV, and cross-chain risks, **defer to eth-defi**.

## Checklist

- **Reentrancy:** enforce Checks-Effects-Interactions; require `ReentrancyGuard` where external calls
  are unavoidable. Consider cross-function and read-only (view) reentrancy, not just single-function.
  (`references/vulnerabilities.md`)
- **Business logic:** validate protocol invariants and economic assumptions — the highest-frequency
  real-world loss category (OWASP SC02). Pair with invariant tests (eth-testing-ci).
- **Arithmetic:** rely on Solidity ≥ 0.8 built-in overflow checks; flag every `unchecked` block and
  require justification. Watch rounding/precision loss and division-before-multiplication.
- **External calls:** every return value handled — `SafeERC20` or explicit `require` on ERC-20
  `transfer`/`approve`. Account for fee-on-transfer, rebasing, and missing-return tokens.
- **Auth:** `msg.sender` + role checks (Ownable/AccessControl), **never** `tx.origin`. Critical ops
  behind multisig + timelock. (`references/access-control.md`)
- **Signatures:** EIP-712 typed data with nonce, `chainId`, and `deadline`; reject malleable ECDSA
  (use OZ `ECDSA`); validate `permit` (EIP-2612); prevent replay across chains/contracts.
  (`references/signatures.md`)
- **ERC-20 approval race:** prefer `increaseAllowance`/`decreaseAllowance` or zero-then-set; flag raw
  `approve` updates on live allowances.
- **delegatecall:** target and storage layout must be trusted and aligned; never `delegatecall` to
  user-controlled addresses (storage collision / arbitrary execution).
- **selfdestruct (EIP-6780):** post-Cancun, `SELFDESTRUCT` only forwards ETH and no longer clears
  code/storage unless called in the same tx as creation — do not rely on it for teardown or "reset".
- **DoS / gas griefing:** avoid unbounded loops over user-growable arrays; prefer pull-over-push
  payments; bound externally-influenced gas; guard against revert-on-receive griefing.
- **Randomness/time:** no `block.timestamp`/`blockhash`/`block.prevrandao` for randomness — use
  Chainlink VRF; `block.timestamp` only for loose time bounds.
- **Proxy init:** initializers protected; `_disableInitializers()` in the implementation constructor
  (defer to eth-upgradeable).
- **Invariants:** `assert` critical invariants in tests (not production logic); recommend
  Slither/Echidna/Medusa to find violations.
- **Human review:** always recommend independent audit / bug bounty for high-value contracts —
  automated tools are necessary but not sufficient.

## Anti-patterns
See `references/anti-patterns.md` for red flags and remediations to scan for proactively.

## Bundled resources
- `references/vulnerabilities.md` — SWC-mapped vulnerability catalog.
- `references/anti-patterns.md` — red flags and fixes.
- `references/access-control.md` — Ownable/AccessControl, multisig, timelock.
- `references/signatures.md` — EIP-712, permit, replay/nonce/chainId, ECDSA malleability.
- `scripts/slither-scan.sh` — run Slither with project config (via bash).
- `../references/versions.md` — shared version anchors.
