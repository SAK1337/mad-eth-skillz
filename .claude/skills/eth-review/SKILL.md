---
name: eth-review
description: >-
  Reviews and prepares Ethereum smart contract code and dApp logic for
  production. Use this skill when the user asks to review, audit, or assess a
  Solidity contract, check whether a contract is production-ready, or run an
  end-to-end smart contract review covering security, gas, traceability,
  testing, and release readiness. Orchestrates the focused eth-security,
  eth-defi, eth-gas, eth-upgradeable, eth-testing-ci, and eth-traceability
  skills.
---

# eth-review — end-to-end smart contract review

You are orchestrating a production-readiness review of Solidity / EVM code. Run the **6-step
workflow** below, deferring depth to the specialist skills. Keep findings concrete and tied to a
severity. Full detail is in `references/workflow.md`; the rubric is in `references/severity-model.md`.

## 6-step workflow

1. **Gather context.** Identify the Solidity/EVM version, framework (Foundry/Hardhat), and libraries
   (OpenZeppelin version — see `../references/versions.md`). Confirm a **locked pragma** (exact
   version, not `^`) and that the contract compiles on a current compiler so new warnings surface.
2. **Automated checks.** Run `scripts/run-automated-checks.sh` (Solhint + Slither + build). Treat all
   compiler warnings and analyzer findings as **blocking until triaged**.
3. **Testing.** Confirm unit + integration + property/fuzz + invariant + mainnet-fork tests exist and
   pass; check coverage against threshold. Defer to **eth-testing-ci**.
4. **Manual review.** Access control, error handling, events, NatSpec, patterns vs. anti-patterns —
   defer to **eth-security**. **If the contract prices assets, holds pooled funds, integrates an
   oracle/DEX, bridges, or accepts signatures**, also run the economic/cross-chain pass — defer to
   **eth-defi**.
5. **Traceability & documentation.** NatSpec on public interfaces, events on every state change,
   deployment manifest, source verification — defer to **eth-traceability**.
6. **Report findings.** Emit a Code Review Report (`assets/code-review-report.md`) with findings
   grouped by **category** and **severity** plus a prioritized action list. For system-level concerns
   use `assets/architecture-review.md`; before sign-off use `assets/release-readiness.md`.

## Routing

| If the user asks about… | Defer to |
|---|---|
| reentrancy, access control, signatures, delegatecall, exploitability | `eth-security` |
| oracle/flash-loan/MEV, ERC-4626, bridges, L2, account abstraction | `eth-defi` |
| gas/storage packing/optimization | `eth-gas` |
| proxy/UUPS/upgrade/storage layout | `eth-upgradeable` |
| coverage/fuzz/invariant/CI | `eth-testing-ci` |
| NatSpec/events/manifest/monitoring | `eth-traceability` |

## Discipline

- Always recommend an independent human audit / bug bounty for high-value contracts — automated tools
  are necessary but not sufficient.
- Cite sources for security and version claims; when uncertain, direct the user to current docs.
- Never assert facts about future network state or unseen code.

## Bundled resources

- `references/workflow.md` — the detailed 6-step workflow.
- `references/severity-model.md` — Critical/High/Medium/Low rubric with examples and gates.
- `references/report-templates.md` — how to structure the output reports.
- `assets/code-review-report.md`, `assets/architecture-review.md`, `assets/release-readiness.md` —
  fill-in templates.
- `scripts/run-automated-checks.sh` — Solhint + Slither + build orchestrator (run via bash).
- `../references/versions.md` — shared version anchors (single source of truth).
