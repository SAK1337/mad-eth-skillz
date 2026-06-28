---
name: eth-testing-ci
description: >-
  Designs and reviews smart contract test suites and CI pipelines. Use this
  skill when the user asks about test coverage, writing fuzz or invariant tests,
  mainnet-fork testing, Foundry vs Hardhat test setup, coverage thresholds, CI
  quality gates, GitHub Actions for contracts, or automated Etherscan
  verification.
---

# eth-testing-ci — test strategy & CI gates

Design and review test suites and CI. Detail in `references/testing-levels.md` and
`references/ci-pipeline.md`; reference workflow in `assets/ci-workflow.yml`.

## Test levels
- **Unit** (every public function) + **integration** (multi-contract) + **property/fuzz** +
  **invariant** + **mainnet-fork** (for live-protocol integrations like stablecoins/DEXs).
- **Fuzzing/invariants:** Foundry `forge test` fuzzing and invariant testing; Echidna/Medusa for
  property campaigns. Foundry v1.3+ supports coverage-guided fuzzing for invariants via `corpus_dir`
  (see `../references/versions.md`).

## Coverage & analysis
- Target high coverage (seed sets 95%+); enforce a threshold gate via `scripts/coverage-gate.sh`.
  Coverage is **necessary but not sufficient** — pair with fuzzing.
- **Static + symbolic in CI:** Slither (static) plus a symbolic/SMT pass on every PR. Prefer Mythril
  or the built-in **SMTChecker**; **Manticore is effectively unmaintained — do not depend on it.**
- **Formal verification (high-value contracts):** recommend **Halmos** (Foundry-native), **Certora
  Prover**, or **Kontrol/KEVM** to prove critical invariants beyond fuzzing.

## CI quality gates
- Fail the build on critical findings, failing tests, or sub-threshold coverage; run
  formatters/linters for consistency.
- **Secrets & supply chain:** no private keys or RPC/API secrets in the repo or CI logs (masked
  secrets / OIDC); pin and review dependencies (commit lockfiles; audit OZ/library versions); fail CI
  on leaked-secret detection.
- **Verification:** auto-verify source on Etherscan as a CI step (`forge verify-contract` / Hardhat
  Etherscan plugin) with matching compiler settings.
- Run mainnet-fork suites against a configured RPC via `scripts/fork-test.sh`.

## Bundled resources
- `references/testing-levels.md` — unit/integration/fuzz/invariant/fork detail.
- `references/ci-pipeline.md` — GitHub Actions, coverage gates, verification.
- `assets/ci-workflow.yml` — reference GitHub Actions workflow.
- `scripts/coverage-gate.sh`, `scripts/fork-test.sh` — run via bash.
- `../references/versions.md` — tool/version anchors.
