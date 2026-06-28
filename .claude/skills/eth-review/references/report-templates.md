# Report Templates — how to use them

Three fill-in templates live in `assets/`. Choose by scope:

- **`code-review-report.md`** — the default per-contract/PR output. Findings grouped by category
  (Security, Gas, Coding Quality, Traceability, Testing) and severity, each with a concrete
  recommendation, followed by a prioritized action list.
- **`architecture-review.md`** — system-level: components and interactions, ERC compliance, proxy
  correctness, oracle/external-integration abstraction, and a role narrative (owner vs users vs
  oracles).
- **`release-readiness.md`** — the pre-deployment checklist: tests pass, source verified, audit /
  critical findings resolved, monitoring configured, a fail-safe in place.

## Writing good findings
- One finding = one issue. Lead with severity and category, name the exact location (`file.sol:NN`),
  state the impact, then give the fix.
- Example entries:
  - **Security (Critical):** Reentrancy in `withdraw()` — apply CEI or `nonReentrant`.
  - **Gas (Medium):** `uint256` fields packable into a single slot via `uint64`.
  - **Traceability (High):** `transfer()` missing NatSpec — add `@notice` and `@param`.
