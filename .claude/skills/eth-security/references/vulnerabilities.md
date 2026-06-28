# Vulnerability Catalog (SWC-mapped)

Each entry: what to look for → why it matters → remediation. Severity per
`../eth-review/references/severity-model.md`.

## Reentrancy (SWC-107) — Critical
- **Look for:** external call (`.call`, token transfer, callback) before state updates; cross-function
  paths sharing state; view functions read mid-transaction (read-only reentrancy).
- **Fix:** Checks-Effects-Interactions — update state *before* external calls; add `nonReentrant`
  where calls are unavoidable; for read-only reentrancy, guard or recompute derived values.

## Unchecked external call / return value (SWC-104) — High
- **Look for:** low-level `call`/`send`/`delegatecall` whose return is ignored; ERC-20 `transfer`/
  `transferFrom`/`approve` without checking the boolean.
- **Fix:** use OZ `SafeERC20`; `require(success)` on low-level calls; handle non-standard tokens
  (missing return, fee-on-transfer, rebasing) by measuring balance deltas.

## `tx.origin` authentication (SWC-115) — Critical
- **Look for:** `require(tx.origin == owner)` or similar.
- **Fix:** authenticate with `msg.sender` + role checks; never `tx.origin` (phishing via intermediary
  contract).

## Arithmetic / precision — High
- **Look for:** `unchecked` blocks; division before multiplication; rounding that favors the user;
  casting that truncates.
- **Fix:** justify every `unchecked`; multiply before divide; round in the protocol's favor; use full-
  width intermediate types.

## delegatecall to untrusted target (SWC-112) — Critical
- **Look for:** `delegatecall` to an address derived from user input; storage layout mismatch between
  caller and callee.
- **Fix:** only `delegatecall` trusted, layout-aligned implementations; never user-controlled targets.

## selfdestruct assumptions (EIP-6780) — Medium/High
- **Look for:** logic that relies on `SELFDESTRUCT` clearing code/storage or "resetting" a contract.
- **Fix:** post-Cancun it only forwards ETH unless same-tx as creation; remove teardown/reset
  assumptions (see `../references/versions.md`).

## ERC-20 approval race (SWC-114 family) — High
- **Look for:** raw `approve(spender, newValue)` on a non-zero allowance.
- **Fix:** `increaseAllowance`/`decreaseAllowance`, or set to 0 then to the new value.

## DoS / gas griefing (SWC-113, SWC-128) — High
- **Look for:** unbounded loops over user-growable arrays; push payments in a loop; external calls in
  a loop that can revert; reliance on a single recipient accepting ETH.
- **Fix:** pull-over-push withdrawals; bound iteration; isolate failure of one recipient.

## Weak randomness (SWC-120) — High
- **Look for:** `block.timestamp`/`blockhash`/`block.prevrandao` used as randomness.
- **Fix:** Chainlink VRF or commit-reveal; use `block.timestamp` only for loose time bounds.

## Uninitialized / unprotected proxy (SWC-118 family) — Critical
- **Look for:** implementation contract left initializable; missing `_disableInitializers()`.
- **Fix:** protect initializers; defer to **eth-upgradeable**.
