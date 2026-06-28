# Version Anchors — single source of truth

> **Last verified: 2026-06-28.** These facts are version-sensitive and drift fast. Re-verify against
> the primary sources below before asserting them in a review. Never hard-code these versions in any
> skill body or other reference file — link here instead.

## Tooling & standards (mid-2026)

| Tool / standard | Anchor | Notes | Last verified |
|---|---|---|---|
| **Solidity compiler** | 0.8.x line current; **0.8.35** latest; **0.8.34** released 2026-02-18 | 0.8.34 fixed a high-severity via-IR storage / transient-storage clearing bug affecting 0.8.28–0.8.33. Use a locked, exact pragma. | 2026-06-28 |
| **Foundry** | **v1.0** stable (2025-02-13); **v1.3.0** (2025-07-31) | v1.3 adds coverage-guided fuzzing for invariants via `corpus_dir`, `forge lint`, table tests. | 2026-06-28 |
| **OpenZeppelin Contracts** | **5.x** current | Min solc 0.8.20; custom errors per ERC-6093; v5 adopts **ERC-7201 namespaced storage** (replaces v4 `__gap`). | 2026-06-28 |
| **ERC-7201** | Namespaced storage layout standard (adopted 2023-06-20) | Basis for OZ v5 upgradeable storage. | 2026-06-28 |
| **Slither** | Trail of Bits static analyzer, 92+ detectors | Recommended in CI. | 2026-06-28 |
| **Echidna / Medusa** | Echidna (property fuzzer); Medusa = parallelized Go fuzzer inspired by Echidna | Property/invariant campaigns. | 2026-06-28 |
| **Mythril / SMTChecker** | Symbolic execution / built-in SMT solver | Pair with Slither. **Manticore is effectively unmaintained — do not rely on it.** | 2026-06-28 |
| **Formal verification** | **Halmos** (Foundry-native symbolic), **Certora Prover**, **Kontrol/KEVM** | Prove critical invariants on high-value contracts beyond fuzzing. | 2026-06-28 |
| **EIP-6780 (selfdestruct)** | Post-Cancun: `SELFDESTRUCT` only forwards ETH; no longer clears code/storage unless same-tx as creation | Affects teardown/reset assumptions and proxy/`delegatecall` patterns. | 2026-06-28 |
| **Monitoring** | OpenZeppelin Defender/Monitor, Tenderly, Etherscan API | Runtime alerting on critical events. | 2026-06-28 |

## Highest-drift facts (re-verify first)

- **Latest solc patch version** moves frequently — confirm at soliditylang.org.
- **Claude Code skill-listing truncation cap** (`maxSkillDescriptionChars`) changed from 250 → 1,536 in
  v2.1.105, with a later regression around v2.1.129. Keep every `description` well under the 1024-char
  validation max so listing-cap changes can't truncate triggers.

## Primary sources

- Solidity: https://www.soliditylang.org/blog/ — release announcements
- OpenZeppelin Contracts: https://github.com/OpenZeppelin/openzeppelin-contracts/releases ; https://docs.openzeppelin.com/contracts/5.x/
- OpenZeppelin Upgrades: https://docs.openzeppelin.com/upgrades-plugins/writing-upgradeable
- Foundry: https://github.com/foundry-rs/foundry/releases ; https://getfoundry.sh/
- EIPs: https://eips.ethereum.org/
- OWASP Smart Contract Top 10 (2026): https://scs.owasp.org/sctop10/
