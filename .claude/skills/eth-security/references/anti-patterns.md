# Anti-Patterns — red flags & remediations

Scan for these proactively; each is a likely finding.

| Red flag | Why it's dangerous | Remediation |
|---|---|---|
| External call before state update | Reentrancy | Checks-Effects-Interactions; `nonReentrant` |
| `require(tx.origin == ...)` | Phishing-bypassable auth | Use `msg.sender` + roles |
| Ignored return of `transfer`/`call` | Silent failure / fund loss | `SafeERC20`; `require(success)` |
| Raw `approve` on live allowance | Front-run double-spend | `increase/decreaseAllowance` or zero-first |
| `delegatecall` to dynamic target | Arbitrary code / storage collision | Trusted, layout-aligned only |
| Unbounded loop over growable array | DoS / unexecutable function | Pull payments; bound iteration |
| `block.timestamp` as randomness | Miner/validator manipulable | Chainlink VRF / commit-reveal |
| Floating pragma (`^0.8.0`) | Unintended compiler/behavior drift | Lock exact version |
| Magic numbers / silent assumptions | Hidden invariants break on change | Named constants; document invariants |
| Missing event on state change | No off-chain traceability | Emit events (see eth-traceability) |
| Unprotected `initialize()` | Hostile takeover of proxy | `initializer` + `_disableInitializers()` |
| Spot-price from a single DEX pool | Oracle manipulation / flash loan | Manipulation-resistant feed (eth-defi) |
| Catch-all `catch {}` swallowing errors | Hidden failures | Handle/propagate; log reason |

## Process anti-patterns
- Treating Slither/compiler warnings as noise — every one must be triaged.
- Relying on coverage alone without fuzzing/invariants.
- Shipping a high-value contract without independent audit.
