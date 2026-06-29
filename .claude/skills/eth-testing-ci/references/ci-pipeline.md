# CI Pipeline

A reference pipeline for Solidity repos. The runnable workflow is in `../assets/ci-workflow.yml`.

## Stages (fail-fast, in order)
1. **Format/lint:** `forge fmt --check`, Solhint. Fail on violations.
2. **Build:** `forge build` (or `hardhat compile`) with warnings treated as errors where possible.
3. **Test:** `forge test` (unit + integration + fuzz + invariant). Pin fuzz runs for reproducibility.
4. **Coverage gate:** `scripts/coverage-gate.sh` — fail under threshold (e.g. 95%).
5. **Static analysis:** Slither on every PR; fail on high/critical detectors.
6. **Symbolic/SMT:** Mythril or SMTChecker pass. (Do **not** use Manticore — unmaintained.)
7. **Fork tests:** `scripts/fork-test.sh` against a masked RPC secret (scheduled or on PR).
8. **Secret scan:** fail on leaked-secret detection; never echo secrets to logs.
9. **Verify (on release):** `forge verify-contract` / Hardhat Etherscan plugin with matching compiler
   settings.

## Secrets & supply chain
- Store RPC URLs / API keys / deployer keys as **masked CI secrets** or via OIDC; never commit them.
- Commit lockfiles (`foundry.toml` + `soldeer`/submodule pins, `package-lock.json`); review dependency
  bumps, especially OpenZeppelin major versions (see `../references/versions.md`).

## Quality-gate philosophy
- A red gate blocks merge: failing tests, sub-threshold coverage, or unresolved critical findings.
- Gas reports and style nits are informational, not blocking, unless behavior changes.
