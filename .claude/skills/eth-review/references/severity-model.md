# Severity Model

Applied by `eth-review` and `eth-security`. Assign every finding exactly one severity.

| Severity | Definition | Examples | Gate |
|---|---|---|---|
| **Critical** | Loss of funds or complete protocol failure | Reentrancy, `tx.origin` auth, missing/unprotected proxy initializer, single-source oracle / flash-loan price manipulation, ERC-4626 inflation attack, signature replay | **Must fix before any deployment** |
| **High** | Exploitable or significant misbehavior | Broken access control, business-logic/invariant violation, faulty over/underflow logic, unchecked ERC-20 calls, missing slippage/deadline, DoS via unbounded loop | **Block merge until resolved** |
| **Medium** | Subtle bugs, performance, or UX confusion | Missing NatSpec, inefficient loops, sub-optimal storage layout | **Address before release** |
| **Low** | Style, readability, minor gas | Naming, micro gas tweaks | **Flag; not mandatory** |

## Application notes
- When a finding could fit two severities, pick the higher one and explain the conditions.
- Business-logic / invariant violations are the highest-frequency real-world loss category (OWASP
  SC02) — rate them on impact, not on how "code-level" they look.
- Gas suggestions are **Low/Medium** and never block unless they change behavior.
