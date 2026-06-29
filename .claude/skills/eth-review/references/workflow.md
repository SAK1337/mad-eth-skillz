# 6-Step Review Workflow (detailed)

## Step 1 — Gather context
- **Compiler/pragma:** record the exact Solidity version. Require a **locked pragma** (`pragma
  solidity 0.8.xx;`), not a caret range. Mismatched or floating pragmas are a finding.
- **Framework:** Foundry (`foundry.toml`) or Hardhat (`hardhat.config.*`); note the test runner.
- **Libraries:** OpenZeppelin Contracts version and any others; compare against
  `../references/versions.md`. Flag pinned-but-outdated or unpinned dependencies.
- **Compile clean:** build on a current compiler so deprecation and new warnings surface.

## Step 2 — Automated checks
- Run `scripts/run-automated-checks.sh`. It orchestrates Solhint (lint), Slither (static analysis),
  and the project build.
- Treat **every** compiler warning and analyzer finding as blocking until explicitly triaged (kept,
  fixed, or justified false-positive with a comment).

## Step 3 — Testing
- Confirm the five levels exist and pass: unit, integration, property/fuzz, invariant, mainnet-fork.
- Check coverage against the threshold (seed default 95%). Coverage is necessary but not sufficient —
  pair with fuzzing. Defer detail to **eth-testing-ci**.

## Step 4 — Manual review
- Access control, error handling, events, NatSpec, and patterns vs. anti-patterns — defer to
  **eth-security** (`vulnerabilities.md`, `anti-patterns.md`, `access-control.md`, `signatures.md`).
- **Economic/cross-chain trigger:** if the contract prices assets, holds pooled funds, integrates an
  oracle/DEX, bridges, or accepts signatures, run the **eth-defi** pass (OWASP SC03/SC04).

## Step 5 — Traceability & documentation
- NatSpec on public interfaces; events on every meaningful state change; a deployment manifest;
  source verification on the explorer with matching compiler settings. Defer to **eth-traceability**.

## Step 6 — Report findings
- Group findings by **category** (Security, Gas, Coding Quality, Traceability, Testing) and
  **severity** (see `severity-model.md`), each with a concrete recommendation.
- Produce a prioritized action list (Critical → Low). Use `assets/code-review-report.md`. For
  system-level structure use `assets/architecture-review.md`; gate release with
  `assets/release-readiness.md`.
