# Project Context

## Purpose

`mad-eth-skillz` is a package of Claude Code **Agent Skills** that equip Claude Code to assist with —
and rigorously review — Ethereum smart-contract and dApp code at production quality. It formalizes a
seed `ethereum-smart-contract-review` draft into a buildable, composable, multi-skill package that
follows Claude Code's authoring conventions and current (2025–2026) Solidity tooling.

**Goals:** production-grade, checklist-driven review (security, gas, correctness, traceability,
testing, release readiness); native Claude Code conventions for reliable auto-triggering and lean
context; version-grounded claims with a built-in re-verification discipline; composable focused skills
over a monolith; determinism via bundled scripts.

**Non-goals:** not a replacement for a professional human audit/bug bounty; not a deployment or
key-management tool (no keys, no signing); not chain-specific beyond EVM/Solidity (L2/alt-EVM noted,
not exhaustive).

**Intended users:** Solidity developers, protocol engineers, and security reviewers using Claude Code.

The authoritative design is [`spec.md`](../spec.md) (v1.1). It wins over this file on conflict.

## Tech Stack

- **Deliverables:** Claude Code Agent Skills — `SKILL.md` files (YAML frontmatter + Markdown body)
  plus `references/`, `assets/`, and `scripts/` directories. Distributed project-scoped under
  `.claude/skills/`, optionally packaged as a Claude Code Plugin.
- **Helper scripts:** Bash (`scripts/*.sh`) wrapping Solhint, Slither, `forge build`/`forge test`,
  coverage, and storage-layout checks. Run via bash at Level 3 (contents not loaded into context).
- **Subject-matter tooling the skills target** (version anchors live in
  `.claude/skills/references/versions.md`, mid-2026): solc 0.8.3x (0.8.35 latest; 0.8.34 fixed a
  via-IR storage-clearing bug), Foundry v1.x (v1.3 adds coverage-guided fuzzing via `corpus_dir`),
  OpenZeppelin Contracts 5.x (ERC-7201 namespaced storage), Slither, Echidna/Medusa, Mythril/
  SMTChecker, Halmos/Certora/Kontrol for formal verification.
- **Spec workflow:** OpenSpec (`openspec/`) for change proposals and capability specs.

## Project Conventions

### Code Style

- **Skill bodies stay lean:** ~1,500–2,000 words target, hard ceiling < 500 lines / ~3,000 words.
  Depth (checklists, severity tables, templates) lives in `references/` and `assets/`, loaded on
  demand. This honors the three-tier progressive-disclosure model.
- **Frontmatter is mandatory and validated:** always author both `name` and `description`.
  - `name`: ≤ 64 chars; lowercase letters, numbers, hyphens only; no XML tags; must not contain the
    reserved words `anthropic` or `claude`.
  - `description`: third person; states **what** the skill does **and when** to use it, with explicit
    trigger phrases; ≤ 1024 chars (keep it well under to survive the moving skill-listing cap).
- **Reference every bundled file** from its `SKILL.md` — unreferenced files are invisible to Claude.
- **Centralize versions** in `references/versions.md` with `last-verified` dates; never hard-code a
  tool/compiler version in prose elsewhere.
- Markdown: GitHub-flavored; tables for catalogs/severity; `file.ext:line` for code references.

### Architecture Patterns

- **Multi-skill, not monolithic** (spec §3, D1). A lightweight `eth-review` router runs the 6-step
  workflow and defers to focused specialist skills (`eth-security`, `eth-defi`, `eth-gas`,
  `eth-upgradeable`, `eth-testing-ci`, `eth-traceability`) for depth.
- **Project-scoped distribution** (D2): committed under `.claude/skills/`, plugin-packageable.
- **Detail lives in `references/`/`assets/`; procedures in `SKILL.md` bodies** (D3) — keeps Level 2
  small, Level 3 on demand.
- **Determinism via scripts** (D4): wrap Slither / `forge test` / coverage / Solhint in `scripts/`.
- **Centralized version handling** (D5): one `references/versions.md` source of truth.
- Build to **Claude Code conventions, explicitly not Codex/AGENTS.md** (spec §2.6).

### Testing Strategy

- **Skill validation:** confirm frontmatter constraints (name/description limits, no reserved words);
  confirm every bundled file is referenced; verify auto-triggering with representative prompts
  (e.g. "review this contract for reentrancy", "is this oracle manipulable", "check permit replay").
- **Scripts:** must be runnable via bash with no context load.
- **Subject-matter testing guidance the skills promote** (`eth-testing-ci`): unit + integration +
  fuzz + invariant + mainnet-fork; high coverage as a gate (necessary but not sufficient — pair with
  fuzzing); Slither + a symbolic/SMT pass in CI; formal verification for high-value contracts; a
  secrets/supply-chain gate (no keys/secrets in repo or CI logs; pinned, reviewed dependencies).

### Git Workflow

- Default/main branch: `main`. Branch before committing work; commit or push only when asked.
- Use OpenSpec change proposals (`openspec/changes/<change-id>/`) for new capabilities, structural
  changes, or spec edits; skip proposals for typos, formatting, and non-behavioral fixes.
- Keep `specs/` (what IS built) and `changes/` (what SHOULD change) in sync; archive after deployment.

## Domain Context

Ethereum/Solidity smart-contract security and review. Key concepts the skills encode: the
Checks-Effects-Interactions pattern and reentrancy (incl. cross-function and read-only); access
control (Ownable/AccessControl, multisig, timelock); EIP-712/permit signatures and replay; proxy/
upgrade safety (UUPS vs Transparent, `_disableInitializers`, ERC-7201, append-only storage); DeFi
economic risks (price-oracle manipulation, flash loans, MEV, ERC-4626 inflation) mapped to the OWASP
Smart Contract Top 10 (2026, esp. SC02/SC03/SC04); cross-chain/L2 and account abstraction (ERC-4337,
EIP-7702); gas patterns; NatSpec/events/traceability and post-deployment monitoring. A four-tier
severity model (Critical/High/Medium/Low) gates findings (spec §6).

## Important Constraints

- **Version sensitivity:** Solidity/EVM tooling and Agent Skills docs drift fast. Re-verify
  version-dependent claims against primary sources before asserting; the highest-drift facts are the
  latest solc patch and the Claude Code skill-listing truncation cap (`maxSkillDescriptionChars`).
- **Two distinct length limits — do not conflate:** `description` validation max is **1024 chars**;
  the combined description+when-to-use text is truncated at **1,536 chars** in the skill *listing*
  (raised from 250 in Claude Code v2.1.105; later regressions observed). Keeping descriptions well
  under 1024 makes the package robust regardless.
- **Claims discipline (spec §10):** cite sources for security/version claims; avoid brittle
  assumptions (e.g. fixed gas costs in `call`); never assert facts about future network state or
  unseen/proprietary code; always recommend independent audit/bug bounty for high-value contracts —
  automated tools are necessary but not sufficient.

## External Dependencies

- **Platform:** Claude Code CLI (Agent Skills / Custom Skills), `.claude/skills/` filesystem
  placement (no API upload). Optional Claude Code Plugin packaging for org-wide distribution.
- **Solidity toolchain (referenced, not bundled):** solc, Foundry (`forge`), Hardhat, OpenZeppelin
  Contracts/Upgrades, Solhint, Slither, Echidna/Medusa, Mythril/SMTChecker, Halmos/Certora/Kontrol.
- **Monitoring services the skills recommend:** OpenZeppelin Defender/Monitor, Tenderly, Etherscan
  API (source verification + event watchers).
- **Primary-source references** for re-verification: soliditylang.org, docs.openzeppelin.com,
  Foundry releases, the EIP repository, OWASP Smart Contract Top 10. Full source list in `spec.md`
  §11.
