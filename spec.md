# Application Specification — `mad-eth-skillz`

**An Ethereum / Solidity smart-contract engineering & review skill package for the Claude Code CLI**

| | |
|---|---|
| **Spec version** | 1.1 |
| **Date** | 2026-06-28 |
| **Target platform** | Claude Code CLI (Agent Skills / Custom Skills) — **not** OpenAI Codex |
| **Status** | Draft for implementation |
| **Research backing** | Deep-research workflow, 5 angles, 25 sources fetched, 25 claims adversarially verified (3-vote). See [§11 References](#11-references--sources). |
| **Completeness review** | 2026-06-28 deep-research pass (5 angles, 26 sources, 23/25 claims confirmed 3-0): all version/platform anchors verified accurate; added DeFi/economic, signature, cross-chain/L2, and emerging-standard coverage that v1.0 omitted. See [§13 Changelog](#13-changelog). |

---

## 1. Overview & Goals

### 1.1 Purpose

`mad-eth-skillz` is a package of Claude Code **Agent Skills** that equips Claude Code to assist with — and rigorously review — Ethereum smart-contract and dApp code at production quality. It formalizes the seed `ethereum-smart-contract-review` draft into a buildable, multi-skill package that follows Claude Code's authoring conventions and current (2025–2026) Solidity tooling reality.

### 1.2 Goals

1. **Production-grade review.** Give Claude a repeatable workflow to review Solidity for security, gas efficiency, correctness, traceability, testing, and release readiness.
2. **Native Claude Code conventions.** Build to the SKILL.md format (YAML frontmatter, progressive disclosure, bundled `scripts/` `references/` `assets/`) so skills auto-trigger reliably and load lean. Explicitly *not* the Codex AGENTS.md model.
3. **Version-grounded.** Encode current tool/compiler versions (solc 0.8.3x, Foundry v1.x, OpenZeppelin Contracts 5.x, ERC-7201) with a built-in mechanism to re-verify version-sensitive claims against official sources.
4. **Composable, not monolithic.** Split the broad seed content into focused skills that each stay under Anthropic's recommended SKILL.md size, with depth pushed into reference files.
5. **Deterministic where possible.** Wrap repetitive analysis steps (Slither, `forge test`, coverage gates) in scripts so Claude runs them rather than re-deriving them in prose.

### 1.3 Non-goals

- Not a replacement for a professional human audit or bug bounty — the package explicitly directs users toward independent review for high-value contracts.
- Not a deployment/key-management tool; it advises on monitoring and admin controls but does not hold keys or sign transactions.
- Not chain-specific beyond EVM/Solidity; L2 and alt-EVM nuances are noted but not exhaustively covered.

### 1.4 Intended users

Solidity developers, protocol engineers, and security reviewers using Claude Code who want consistent, checklist-driven assistance when writing, reviewing, or preparing contracts for release.

---

## 2. Target Platform — Claude Code Agent Skills

> **Verified (high confidence, primary Anthropic sources).** The facts in this section were unanimously confirmed (3-0) across multiple first-party sources during research. See [§11](#11-references--sources).

### 2.1 What a Claude Code Skill is

A Claude Code Skill is a **directory** whose required entrypoint is a `SKILL.md` file. `SKILL.md` has two parts:

1. **YAML frontmatter** between `---` markers (metadata).
2. A **Markdown instruction body** (the procedure Claude follows when the skill is active).

The directory name becomes the slash-command/skill identifier, and the `description` field is what Claude uses to decide *when to auto-load the skill*. Nested directories produce namespaced commands (e.g. `/parent:child`); skills shipped inside a plugin are namespaced by the plugin.

### 2.2 Frontmatter fields

| Field | Required? | Constraints |
|---|---|---|
| `name` | Recommended (defaults to directory name) | ≤ 64 chars; lowercase letters, numbers, hyphens only; no XML tags; must **not** contain reserved words `anthropic` or `claude`. |
| `description` | **Yes (always author it)** | Non-empty; ≤ 1024 chars; no XML tags. Must state **what** the skill does **and when** to use it, in **third person**. This is the primary triggering mechanism. |
| `disable-model-invocation` | Optional | Prevents automatic model triggering (manual-only). |
| `allowed-tools` | Optional | Restricts the tools the skill may use. |

> **Authoring rule for this package:** always provide both `name` and `description`. Although `code.claude.com` frames all fields as technically optional, the agent-skills spec treats `name`+`description` as required; authoring both is the safe choice.

> **Two different length limits — do not conflate.** The `description` field has a **1024-char validation maximum**. Separately, Claude Code truncates the combined description+when-to-use text at **1,536 chars** in the skill *listing* (raised from 250 in Claude Code v2.1.105). These are distinct limits. Keep descriptions well under 1024 chars.

### 2.3 Progressive disclosure (three-tier loading model)

Skills load in three tiers so the context window stays lean:

| Level | Loaded | Budget | Content |
|---|---|---|---|
| **1 — Metadata** | Always, at startup | ~100 tokens/skill | `name` + `description` only |
| **2 — Instructions** | When the skill triggers | < 5k tokens / **< 500 lines** | The `SKILL.md` body |
| **3 — Resources** | On demand, as referenced | Effectively unlimited | Bundled files; scripts can be executed via bash **without** loading their contents into context |

**Design consequence:** keep each `SKILL.md` body to **~1,500–2,000 words** (hard ceiling ~3,000 words / < 500 lines). Push checklists, severity tables, and templates into `references/`. The seed draft is far too large for a single `SKILL.md` and **must** be split (see [§4](#4-skill-package-structure)).

### 2.4 Bundled resource directories

A skill directory may bundle three optional subdirectories alongside `SKILL.md`:

- **`scripts/`** — executable, deterministic code for repetitive tasks (run via bash; contents not loaded into context).
- **`references/`** — documentation loaded into context *only when referenced* (checklists, severity model, deep patterns).
- **`assets/`** — files used in produced output (report templates, diagrams, icons, fonts).

**Rule:** every bundled file must be referenced from `SKILL.md` so Claude knows what it contains and when to load it. An unreferenced file is effectively invisible.

### 2.5 Placement & distribution

Claude Code supports **filesystem-based Custom Skills** (no API upload):

- **Project scope:** `.claude/skills/` (committed to the repo, shared with the team).
- **Personal scope:** `~/.claude/skills/`.
- **Plugin distribution:** bundle and share via a Claude Code Plugin.

**This package's default:** ship as a **project-scoped** `.claude/skills/` set, optionally packaged as a Claude Code Plugin for org-wide distribution. (Agent Skills are also supported across Claude.ai, the Claude Agent SDK, and the Claude Developer Platform, but this spec targets Claude Code specifically.)

### 2.6 Why not Codex / AGENTS.md

OpenAI Codex's customization mechanism is `AGENTS.md`: **plain Markdown, no YAML frontmatter**, organized by section headings (`## Working agreements`, `## Repository expectations`), read before any work. That model lacks the structured `name`/`description` triggering and three-tier progressive disclosure this package depends on.

> **Currency caveat:** Codex has *since* added its own Agent Skills (SKILL.md) support, so AGENTS.md-vs-SKILL.md is really a "custom-instructions vs skills" distinction rather than a hard platform wall. Regardless, **this package is authored to Claude Code's conventions**: `name`/`description` YAML frontmatter, three-tier progressive disclosure, `.claude/skills/` placement — not AGENTS.md.

---

## 3. Architecture Decisions

| Decision | Choice | Rationale |
|---|---|---|
| **D1. Monolithic vs. multi-skill** | **Multi-skill** package with a lightweight router | The seed content (6-step workflow + severity model + 5 checklists + anti-patterns + testing/CI + 3 templates) exceeds the < 500-line / 1,500–2,000-word SKILL.md guidance. Splitting keeps each body lean and improves trigger precision. |
| **D2. Distribution scope** | **Project-scoped `.claude/skills/`**, plugin-packageable | Smart-contract review is repo-specific; project scope commits the workflow with the code and enables team sharing. |
| **D3. Where detail lives** | Checklists/severity/templates in `references/` & `assets/`; procedures in SKILL.md bodies | Honors progressive disclosure — Level 2 stays small, Level 3 loads on demand. |
| **D4. Determinism** | Wrap Slither / `forge test` / coverage / Solhint in `scripts/` | Level-3 scripts run via bash without consuming context; reduces prose drift and produces reproducible output. |
| **D5. Version handling** | Centralized `references/versions.md` + a `version-sensitivity` discipline baked into every skill | Solidity/EVM tooling drifts fast; pin quoted versions in one place and re-verify against official docs at build/review time. |

---

## 4. Skill Package Structure

### 4.1 Directory layout

```
.claude/skills/
├── eth-review/                      # Router + end-to-end review orchestration
│   ├── SKILL.md
│   ├── references/
│   │   ├── workflow.md              # 6-step review workflow (detailed)
│   │   ├── severity-model.md        # Critical/High/Medium/Low rubric + examples
│   │   └── report-templates.md      # Code Review Report structure
│   ├── assets/
│   │   ├── code-review-report.md    # Fill-in template
│   │   ├── architecture-review.md   # Fill-in template
│   │   └── release-readiness.md     # Checklist template
│   └── scripts/
│       └── run-automated-checks.sh  # Solhint + Slither + forge build orchestrator
├── eth-security/                    # Security-focused deep review
│   ├── SKILL.md
│   ├── references/
│   │   ├── vulnerabilities.md       # reentrancy, tx.origin, oracle, delegatecall, selfdestruct, DoS (SWC-mapped)
│   │   ├── anti-patterns.md         # red flags & remediations
│   │   ├── access-control.md        # Ownable/AccessControl, multisig, timelock
│   │   └── signatures.md            # EIP-712, permit (EIP-2612), replay/nonce/chainId, ECDSA malleability
│   └── scripts/
│       └── slither-scan.sh
├── eth-defi/                        # DeFi economic, cross-chain & emerging-standard risks
│   ├── SKILL.md
│   └── references/
│       ├── oracle-economic.md       # price-oracle manipulation, flash loans, MEV/front-running/sandwich, slippage/deadline
│       └── cross-chain-aa.md        # bridge trust, L2 nuances (sequencer, L1↔L2 msg), ERC-4337/EIP-7702 account abstraction
├── eth-gas/                         # Gas & performance review
│   ├── SKILL.md
│   └── references/
│       └── gas-patterns.md          # packing, immutable/constant, calldata, SLOAD caching
├── eth-upgradeable/                 # Proxy / upgradeability safety
│   ├── SKILL.md
│   ├── references/
│   │   ├── proxy-patterns.md        # UUPS vs Transparent, _disableInitializers, ERC-7201
│   │   └── storage-layout.md        # namespaced storage, __gap migration, append-only rules
│   └── scripts/
│       └── storage-layout-check.sh
├── eth-testing-ci/                  # Test strategy + CI quality gates
│   ├── SKILL.md
│   ├── references/
│   │   ├── testing-levels.md        # unit/integration/fuzz/invariant/fork
│   │   └── ci-pipeline.md           # GitHub Actions, coverage gates, verification
│   ├── assets/
│   │   └── ci-workflow.yml          # reference GitHub Actions workflow
│   └── scripts/
│       ├── coverage-gate.sh
│       └── fork-test.sh
├── eth-traceability/                # NatSpec, events, deployment manifest, monitoring
│   ├── SKILL.md
│   └── references/
│       ├── natspec.md
│       ├── deployment-manifest.md
│       └── monitoring.md            # Defender/Tenderly/Etherscan watchers, runbook
└── references/
    └── versions.md                  # SHARED: pinned tool/compiler versions + last-verified dates
```

> `references/versions.md` at the package root is the single source of truth for version-sensitive facts. Each skill links to it rather than restating versions inline.

### 4.2 Skill catalog

| Skill | `name` | Triggers on | Primary references |
|---|---|---|---|
| **Router / full review** | `eth-review` | "review this contract", "audit my Solidity", "is this contract production-ready" | workflow, severity-model, templates |
| **Security** | `eth-security` | "check for reentrancy", "security review", "is this exploitable", "access control", "signature/permit replay", "delegatecall safety" | vulnerabilities, anti-patterns, access-control, signatures |
| **DeFi & cross-chain** | `eth-defi` | "oracle manipulation", "flash loan attack", "MEV/front-running", "slippage", "bridge safety", "L2 nuances", "account abstraction", "ERC-4337", "EIP-7702" | oracle-economic, cross-chain-aa |
| **Gas** | `eth-gas` | "optimize gas", "reduce gas cost", "storage packing" | gas-patterns |
| **Upgradeable** | `eth-upgradeable` | "is this proxy safe", "UUPS", "upgrade safety", "storage layout" | proxy-patterns, storage-layout |
| **Testing & CI** | `eth-testing-ci` | "test coverage", "write fuzz tests", "invariant testing", "CI for contracts" | testing-levels, ci-pipeline |
| **Traceability** | `eth-traceability` | "NatSpec", "deployment manifest", "monitoring", "verify on Etherscan" | natspec, deployment-manifest, monitoring |

The `eth-review` skill acts as the orchestrator: it runs the 6-step workflow and *defers* to the specialist skills (or their reference files) for depth, keeping its own body lean.

---

## 5. Per-Skill Specifications

Each skill's `SKILL.md` body must follow the lean-body rule (§2.3). Frontmatter `description` strings below are written third-person with explicit trigger phrases, per verified best practice.

### 5.1 `eth-review` (router & end-to-end review)

```yaml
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
```

**Body (procedure summary).** Runs the **6-step review workflow** (full detail in `references/workflow.md`):

1. **Gather context** — Identify Solidity/EVM versions, framework (Foundry/Hardhat), and libraries (OpenZeppelin version). Confirm a **locked pragma** (exact version, not `^`) and that the contract compiles on a current compiler so new warnings surface.
2. **Automated checks** — Run `scripts/run-automated-checks.sh` (Solhint + Slither + `forge build`/`hardhat compile`). Treat all compiler warnings and analyzer findings as blocking until triaged.
3. **Testing** — Confirm unit + integration + property/fuzz + invariant + mainnet-fork tests exist and pass; check coverage against the threshold (see `eth-testing-ci`).
4. **Manual review** — Access control, error handling, events, NatSpec, patterns vs. anti-patterns (defer to `eth-security`). **If the contract prices assets, holds pooled funds, integrates an oracle/DEX, bridges, or accepts signatures**, run the economic/cross-chain pass too (defer to `eth-defi`).
5. **Traceability & documentation** — NatSpec on public interfaces, events on every state change, deployment manifest, source verification (defer to `eth-traceability`).
6. **Report findings** — Emit a Code Review Report (`assets/code-review-report.md`) with findings grouped by **category** and **severity** plus a prioritized action list.

**Severity model** lives in `references/severity-model.md` and is summarized in [§6](#6-severity-model).

### 5.2 `eth-security`

```yaml
---
name: eth-security
description: >-
  Performs security-focused review of Solidity smart contracts. Use this skill
  when the user asks to check for vulnerabilities, hunt for reentrancy, review
  access control, assess whether a contract is exploitable, validate the
  Checks-Effects-Interactions pattern, review signature/permit handling, or run
  a security audit pass. Covers reentrancy, business-logic flaws, tx.origin
  auth, unchecked external calls, delegatecall and selfdestruct (EIP-6780)
  risks, ERC-20 approval races, signature replay (EIP-712), DoS/gas griefing,
  randomness misuse, and proxy-initialization risks, mapped to severity. For
  oracle/flash-loan/MEV and cross-chain risks, defer to eth-defi.
---
```

**Body** drives a checklist (full detail in `references/vulnerabilities.md`, `anti-patterns.md`, `access-control.md`):

- **Reentrancy:** enforce Checks-Effects-Interactions; require `ReentrancyGuard` where external calls are unavoidable. Consider cross-function and read-only (view) reentrancy, not just single-function.
- **Business logic:** validate protocol invariants and economic assumptions, not just code-level bugs — the highest-frequency real-world loss category (OWASP SC02). Pair with invariant tests in `eth-testing-ci`.
- **Arithmetic:** rely on Solidity ≥ 0.8 built-in overflow checks; flag every `unchecked` block and require justification. Watch rounding/precision-loss and division-before-multiplication.
- **External calls:** every return value handled — `SafeERC20` or explicit `require` on ERC-20 `transfer`/`approve`. Account for fee-on-transfer, rebasing, and non-standard (missing-return) tokens.
- **Auth:** `msg.sender` + role checks (Ownable/AccessControl), never `tx.origin`. Critical operations behind multisig + timelock.
- **Signatures:** EIP-712 typed data with a nonce, `chainId`, and `deadline`; reject malleable ECDSA (use OZ `ECDSA`); validate `permit` (EIP-2612) flows; prevent signature replay across chains/contracts (detail in `references/signatures.md`).
- **ERC-20 approval race:** prefer `increaseAllowance`/`decreaseAllowance` or zero-then-set; flag raw `approve` updates on live allowances.
- **delegatecall:** target and storage layout must be trusted and aligned; never `delegatecall` to user-controlled addresses (storage-collision / arbitrary-execution risk).
- **selfdestruct (EIP-6780):** post-Cancun, `SELFDESTRUCT` only forwards ETH and no longer clears code/storage unless called in the same tx as creation — do not rely on it for teardown or for "reset" assumptions; flag any logic that does.
- **DoS / gas griefing:** avoid unbounded loops over user-growable arrays; prefer pull-over-push payments; bound externally-influenced gas; guard against revert-on-receive griefing.
- **Randomness/time:** no `block.timestamp`/`blockhash`/`block.prevrandao` for randomness — use Chainlink VRF; `block.timestamp` only for loose time bounds.
- **Proxy init:** initializers protected; `_disableInitializers()` in the implementation constructor (defer to `eth-upgradeable`).
- **Invariants:** `assert` critical invariants in tests (not production logic); recommend Slither/Echidna/Medusa to find violations.
- **Human review:** always recommend independent audit / bug bounty for high-value contracts — automated tools are necessary but not sufficient.

### 5.3 `eth-gas`

```yaml
---
name: eth-gas
description: >-
  Reviews Solidity contracts for gas efficiency and performance. Use this skill
  when the user asks to optimize gas, reduce transaction cost, pack storage,
  cache storage reads, or choose between constant/immutable/storage. Flags clear
  inefficiencies without sacrificing safety or clarity for micro-optimizations.
---
```

**Body** (detail in `references/gas-patterns.md`):

- Compile with a current solc and the optimizer enabled; prefer `via-IR` where appropriate (note the via-IR storage-clearing bug history — see §10).
- **Storage packing:** group `uint64`/`uint128`/`bool` to share 256-bit slots.
- **Constants/immutables:** `constant` for compile-time values, `immutable` for constructor-set values — avoids SLOAD.
- **Calldata:** `calldata` (not `memory`) for external read-only array/string params.
- **View/pure:** mark read-only functions `view`/`pure` to enable `STATICCALL`.
- **Cache SLOADs:** read storage into a local once when used repeatedly in a function.
- **Upgradeable note:** legacy `__gap` reservation is a v4-era pattern (see `eth-upgradeable`).
- **Discipline:** correctness and clarity outrank micro-gains; gas tips are suggestions, not blockers, unless they change behavior.

### 5.4 `eth-upgradeable`

```yaml
---
name: eth-upgradeable
description: >-
  Reviews upgradeable/proxy Solidity contracts for safety. Use this skill when
  the user asks about proxy patterns, UUPS vs Transparent proxies, upgrade
  safety, storage layout collisions, initializer protection, _disableInitializers,
  ERC-7201 namespaced storage, or migrating OpenZeppelin upgradeable contracts.
---
```

**Body** (detail in `references/proxy-patterns.md`, `storage-layout.md`):

- **Initializers:** logic contracts must call `_disableInitializers()` in their constructor; never leave an implementation uninitialized (Parity-wallet class of bug). Use OpenZeppelin's `initializer`/`reinitializer` modifiers.
- **Storage safety:** upgrades must be **append-only** in storage. OpenZeppelin Contracts **v5** adopts **ERC-7201 namespaced storage**, replacing the v4 `uint256[__N__] __gap` buffer approach. Enforce a storage-layout diff check in CI (`scripts/storage-layout-check.sh`).
- **Pattern choice:** document UUPS vs Transparent trade-offs; UUPS puts the upgrade logic in the implementation (smaller proxy, must not be forgotten), Transparent puts it in the proxy admin.
- **Inheritance:** call parent initializers via the chained `__X_init` functions; review inheritance order so no parent initializer is silently skipped.
- **Migration warning:** upgrading OZ upgradeable contracts across major versions (v4→v5) is **not storage-safe by default** due to the layout model change — require explicit migration review.

### 5.5 `eth-testing-ci`

```yaml
---
name: eth-testing-ci
description: >-
  Designs and reviews smart contract test suites and CI pipelines. Use this
  skill when the user asks about test coverage, writing fuzz or invariant tests,
  mainnet-fork testing, Foundry vs Hardhat test setup, coverage thresholds, CI
  quality gates, GitHub Actions for contracts, or automated Etherscan
  verification.
---
```

**Body** (detail in `references/testing-levels.md`, `ci-pipeline.md`; reference workflow in `assets/ci-workflow.yml`):

- **Test levels:** unit (every public function) + integration (multi-contract) + property/fuzz + **invariant** + **mainnet-fork** (for live-protocol integrations like stablecoins/DEXs).
- **Fuzzing/invariants:** Foundry `forge test` fuzzing and invariant testing; Echidna/Medusa for property campaigns. Foundry v1.3+ supports **coverage-guided fuzzing** for invariants via a `corpus_dir`.
- **Coverage:** target high coverage (the seed sets 95%+); enforce a threshold gate (`scripts/coverage-gate.sh`). Note coverage is necessary but not sufficient — pair with fuzzing.
- **Static/symbolic in CI:** Slither (static) plus a symbolic/deeper tool on every PR. Prefer Mythril or the built-in **SMTChecker**; **Manticore is effectively unmaintained** — do not depend on it.
- **Formal verification (high-value contracts):** for protocols handling significant value, recommend a formal/property-proving pass — **Halmos** (symbolic, Foundry-native), **Certora Prover**, or **Kontrol/KEVM** — to prove critical invariants beyond fuzzing.
- **Secrets & supply chain:** no private keys or RPC/API secrets in the repo or CI logs (use masked secrets/OIDC); pin and review dependencies (commit lockfiles; audit OZ/library versions); fail CI on leaked-secret detection.
- **Quality gates:** fail the build on critical findings, failing tests, or sub-threshold coverage; run formatters/linters for consistency.
- **Verification:** auto-verify source on Etherscan as a CI step (Foundry `forge verify-contract` / Hardhat Etherscan plugin) with matching compiler settings.

### 5.6 `eth-traceability`

```yaml
---
name: eth-traceability
description: >-
  Reviews smart contract traceability, documentation, and post-deployment
  monitoring. Use this skill when the user asks about NatSpec comments, event
  logging for state changes, deployment manifests, source verification on
  explorers, version pinning, runtime monitoring, or incident runbooks.
---
```

**Body** (detail in `references/natspec.md`, `deployment-manifest.md`, `monitoring.md`):

- **NatSpec:** annotate all public contracts, functions, params, returns, and events (`@title`, `@notice`, `@dev`, `@param`, `@return`, `@custom:*`).
- **Events:** emit on **every** meaningful state change and admin action; clear names (`OwnershipTransferred(old, new)`).
- **Deployment manifest:** record network, exact compiler version, optimizer runs, library addresses, constructor args; verify source on the explorer with matching settings.
- **Version pinning:** pin pragma, OZ version, framework version; commit lockfiles (`package-lock.json`, `foundry.toml`) for reproducible builds.
- **Monitoring:** on-chain monitors + off-chain alerts (OpenZeppelin Defender/Monitor, Tenderly, Etherscan API watchers) for events like `OwnershipTransferred`, `Paused`, and large transfers.
- **Admin & incident response:** multisig + timelock for keys; maintain a runbook (how to pause, revoke, emergency-withdraw); run post-deployment smoke tests on the live network.

### 5.7 `eth-defi`

```yaml
---
name: eth-defi
description: >-
  Reviews DeFi economic security and cross-chain/L2 risks in Solidity
  contracts. Use this skill when the user asks about price-oracle manipulation,
  flash-loan attacks, MEV, front-running or sandwich attacks, slippage and
  deadline protection, ERC-4626 vault inflation/first-depositor attacks, bridge
  or cross-chain message safety, L2 nuances (sequencer downtime, L1/L2
  messaging, block.number/timestamp semantics), or account abstraction
  (ERC-4337, EIP-7702). Complements eth-security for value-handling protocols.
---
```

**Body** (detail in `references/oracle-economic.md`, `cross-chain-aa.md`). Maps to OWASP Smart Contract Top 10 (2026) **SC03 Price Oracle Manipulation** and **SC04 Flash-Loan-Facilitated Attacks** — the spec's highest-priority coverage additions:

- **Price oracles:** never price collateral or swaps from a single DEX spot pool (`getReserves`/`slot0`) — the root cause of most oracle-manipulation exploits. Require manipulation-resistant feeds (Chainlink price feeds, TWAP, multi-source) and validate freshness/staleness and decimals.
- **Flash loans:** assume any single-tx liquidity is available to an attacker; protocol invariants must hold even when balances are transiently inflated. Avoid spot-balance-based pricing/voting within a tx.
- **MEV / front-running / sandwich:** enforce user-supplied slippage bounds and `deadline`; consider commit-reveal or private-mempool submission for sensitive actions; avoid leaking profitable ordering.
- **ERC-4626 vaults:** guard the first-depositor/donation **inflation attack** (virtual shares/offset, minimum initial deposit, or dead-shares); verify share↔asset rounding favors the vault.
- **Cross-chain / bridges:** validate source chain, message uniqueness (replay protection), and trust assumptions; never trust unauthenticated cross-chain payloads.
- **L2 nuances:** account for sequencer downtime (Chainlink L2 sequencer-uptime feed), L1↔L2 messaging latency/finality, and that `block.number`/`block.timestamp` semantics differ across L2s.
- **Account abstraction:** treat `validateUserOp` as the security boundary; review paymaster/bundler trust, replay/griefing, and **EIP-7702** delegation risks (an EOA temporarily executing contract code) for live post-Pectra flows.

---

## 6. Severity Model

Stored in `references/severity-model.md`; applied by `eth-review` and `eth-security`.

| Severity | Definition | Examples | Gate |
|---|---|---|---|
| **Critical** | Loss of funds or complete protocol failure | Reentrancy, `tx.origin` auth, missing/unprotected proxy initializer, single-source oracle/flash-loan price manipulation, ERC-4626 inflation attack, signature replay | **Must fix before any deployment** |
| **High** | Exploitable or significant misbehavior | Broken access control, business-logic/invariant violation, faulty over/underflow logic, unchecked ERC-20 calls, missing slippage/deadline, DoS via unbounded loop | **Block merge until resolved** |
| **Medium** | Subtle bugs, perf, or UX confusion | Missing NatSpec, inefficient loops, sub-optimal storage layout | **Address before release** |
| **Low** | Style, readability, minor gas | Naming, micro gas tweaks | **Flag; not mandatory** |

---

## 7. Output Templates

Shipped as fill-in `assets/` files referenced from `eth-review`.

### 7.1 Code Review Report (`assets/code-review-report.md`)

Findings grouped by **category** (Security, Gas, Coding Quality, Traceability, Testing) and **severity**, each with a concrete recommendation. Example entries:

> **Security (Critical):** Reentrancy in `withdraw()` — apply CEI or `nonReentrant`.
> **Gas (Medium):** `uint256` fields packable into a single slot via `uint64`.
> **Traceability (High):** `transfer()` missing NatSpec — add `@notice` and `@param`.

### 7.2 Architecture Review (`assets/architecture-review.md`)

System components and interactions; ERC compliance of token contracts; proxy correctness (UUPS/Transparent); oracle/external-integration abstraction; a narrative or diagram of contract roles (owner vs. users vs. oracles).

### 7.3 Release Readiness Checklist (`assets/release-readiness.md`)

Confirms: all tests pass; source verified on the explorer; audit/critical findings resolved; monitoring configured; a fail-safe (pause/circuit-breaker) in place. Example item: *"Contract X verified on Etherscan; ≥95% coverage; all critical findings fixed; Defender alerts created."*

---

## 8. Bundled Scripts (deterministic helpers)

| Script | Skill | Purpose |
|---|---|---|
| `run-automated-checks.sh` | `eth-review` | Orchestrate Solhint + Slither + compile; aggregate findings |
| `slither-scan.sh` | `eth-security` | Run Slither with the project config; emit machine-readable findings |
| `storage-layout-check.sh` | `eth-upgradeable` | Diff storage layout between versions; fail on non-append-only changes |
| `coverage-gate.sh` | `eth-testing-ci` | Run coverage; fail under threshold |
| `fork-test.sh` | `eth-testing-ci` | Run mainnet-fork test suite against a configured RPC |

Scripts execute via bash at Level 3 — their contents do not consume context. Each must be referenced from its skill's `SKILL.md`.

---

## 9. Current Version Anchors (as of mid-2026)

> **Confidence note.** These Solidity-specific facts originally came from primary-source search extraction without the 3-vote treatment given to the platform facts. The **2026-06-28 completeness review re-ran them through 3-vote adversarial verification** against primary sources (soliditylang.org, OpenZeppelin docs, Foundry releases) — all anchors below confirmed 3-0, none outdated. They remain version-sensitive and must still be re-verified at build/review time per §10. Source URLs are in [§11](#11-references--sources).

Stored canonically in `references/versions.md`:

| Tool / standard | Anchor (mid-2026) | Notes / source |
|---|---|---|
| **Solidity compiler** | 0.8.x line current; **0.8.35** latest; **0.8.34** released 2026-02-18 | 0.8.34 was a bugfix for a high-severity via-IR storage/transient-storage clearing bug affecting 0.8.28–0.8.33. soliditylang.org |
| **Foundry** | **v1.0** stable (2025-02-13); **v1.3.0** (2025-07-31) | v1.0 = stable API + release branches; v1.3 adds coverage-guided fuzzing for invariants via `corpus_dir`, `forge lint`, table tests. paradigm.xyz / foundry-rs releases |
| **OpenZeppelin Contracts** | **5.x** current | Min solc 0.8.20; custom errors per ERC-6093; **v5 adopts ERC-7201 namespaced storage** (replaces v4 `__gap`). docs.openzeppelin.com / OZ blog |
| **ERC-7201** | Namespaced storage layout standard (adopted 2023-06-20) | Basis for OZ v5 upgradeable storage. |
| **Slither** | Trail of Bits static analyzer, 92+ detectors | Recommended in CI. |
| **Echidna / Medusa** | Echidna (property fuzzer); **Medusa** = parallelized fuzzer inspired by Echidna (Go) | Use for invariant/property campaigns. |
| **Mythril / SMTChecker** | Symbolic execution / built-in SMT solver for deeper CI passes | Pair with Slither. **Manticore is effectively unmaintained — avoid relying on it.** |
| **Formal verification** | **Halmos** (Foundry-native symbolic), **Certora Prover**, **Kontrol/KEVM** | Prove critical invariants on high-value contracts (beyond fuzzing). |
| **EIP-6780 (selfdestruct)** | Post-Cancun: `SELFDESTRUCT` only forwards ETH; no longer clears code/storage unless same-tx as creation | Affects teardown/reset assumptions and `delegatecall`/proxy patterns. |
| **Monitoring** | OpenZeppelin Defender/Monitor, Tenderly, Etherscan API | Runtime alerting on critical events. |

---

## 10. Version Sensitivity & Claims Discipline

Solidity and EVM tooling evolve fast, and Agent Skills docs themselves are actively changing (e.g. Claude Code raised the skill-listing truncation from 250→1,536 chars in v2.1.105). Every skill must therefore:

1. **Centralize versions** in `references/versions.md` with a `last-verified` date; never hard-code a version in prose elsewhere.
2. **Verify version-dependent design choices** against official sources (Solidity docs, EIP repo, OpenZeppelin docs, Foundry docs) before asserting them.
3. **Avoid brittle assumptions** — e.g. "`transfer` always works" broke after EIP-1884 repriced `SLOAD`; do not assume fixed gas costs in `call`.
4. **Cite sources** for security and version claims, and recommend the user check current docs when uncertain.
5. **Never assert** facts about future network state or proprietary/unseen code; stick to documented behavior.
6. **Watch the highest-drift facts.** The Claude Code skill-listing truncation cap (1,536 / `maxSkillDescriptionChars`) has continued to change after v2.1.105 (a later regression appears around v2.1.129), and the latest solc patch version moves frequently. Treat these as the first things to re-verify; keeping every `description` well under 1024 chars makes the package robust to listing-cap changes regardless.

---

## 11. References & Sources

### Platform / SKILL.md format — *verified (3-0, primary)*

- Claude Code Skills docs — https://code.claude.com/docs/en/skills
- Agent Skills overview — https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview
- Skill authoring best practices — https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
- `skill-creator` (anthropics/skills) — https://github.com/anthropics/skills/blob/main/skills/skill-creator/SKILL.md
- `skill-development` (anthropics/claude-code plugin-dev) — https://github.com/anthropics/claude-code/blob/main/plugins/plugin-dev/skills/skill-development/SKILL.md
- "Equipping agents for the real world with Agent Skills" — https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills
- Codex AGENTS.md (contrast) — https://developers.openai.com/codex/guides/agents-md
- Codex Skills (currency caveat) — https://developers.openai.com/codex/skills

### Solidity / tooling — *primary-source extraction, re-verify per §10*

- Solidity 0.8.34 release — https://www.soliditylang.org/blog/2026/02/18/solidity-0.8.34-release-announcement/
- OpenZeppelin Contracts releases — https://github.com/OpenZeppelin/openzeppelin-contracts/releases
- OpenZeppelin Contracts 5.0 announcement — https://blog.openzeppelin.com/introducing-openzeppelin-contracts-5.0
- OpenZeppelin Upgradeable (5.x) — https://docs.openzeppelin.com/contracts/5.x/upgradeable
- OpenZeppelin Upgrades — writing upgradeable — https://docs.openzeppelin.com/upgrades-plugins/writing-upgradeable
- OZ v4→v5 upgrade safety (caution) — https://medium.com/51nodes/why-upgrading-openzeppelin-smart-contracts-from-version-4-to-version-5-is-unsafe-e08be30efd8a
- Foundry v1.0 announcement — https://www.paradigm.xyz/2025/02/announcing-foundry-v1-0
- Foundry v1.3.0 release — https://github.com/foundry-rs/foundry/releases/tag/v1.3.0
- Foundry invariant testing — https://getfoundry.sh/forge/advanced-testing/invariant-testing/
- Foundry test best practices — https://getfoundry.sh/guides/best-practices/writing-tests/
- Medusa fuzzer — https://github.com/crytic/medusa
- Smart contract security tools (survey) — https://www.quillaudits.com/blog/smart-contract/smart-contract-security-tools-guide
- Smart contract security guide — https://hacken.io/discover/smart-contract-security-guide/
- Upgrade patterns & security — https://www.zealynx.io/research/smart-contracts/upgrade-patterns-security

### Completeness review (2026-06-28) — DeFi / EVM / standards

- OWASP Smart Contract Top 10 (2026) — https://scs.owasp.org/sctop10/
- OWASP SC Top 10 project repo — https://github.com/OWASP/www-project-smart-contract-top-10
- Oracle-manipulation attacks (overview) — https://smartcontractshacking.com/attacks/oracle-manipulation-attacks
- ERC-4626 vaults & inflation attacks — https://speedrunethereum.com/guides/erc-4626-vaults
- Smart-contract security checklist — https://rareskills.io/post/smart-contract-security
- EIP-6780 selfdestruct semantics — https://rya-sge.github.io/access-denied/2024/03/13/EIP-6780-selfdestruct/
- EIP-4758 / EIP-6780 removal of selfdestruct — https://dedaub.com/blog/eip-4758-eip-6780-removal-of-selfdestruct/
- DoS via unbounded loops — https://www.vibraniumaudits.com/post/smart-contract-dos-denial-of-service-attacks-due-to-unbounded-loops-in-solidity
- ERC-20 approve race condition — https://zokyo-auditing-tutorials.gitbook.io/zokyo-tutorials/tutorials/tutorial-3-approvals-and-safe-approvals/vulnerability-examples/erc20-approve-race-condition-vulnerability
- Account abstraction (SEAL frameworks) — https://frameworks.securityalliance.org/wallet-security/account-abstraction/
- EIP-7702 overview — https://www.openfort.io/blog/eip-7702
- Certora Prover vs Halmos (formal verification) — https://chainscorelabs.com/comparisons/development-solidity-vs-rust-vs-move/security-and-audit-tooling/certora-prover-vs-halmos-formal-verification-tools
- Cross-chain security in 2026 — https://sherlock.xyz/post/cross-chain-security-in-2026
- Claude Code skill-listing cap regression — https://github.com/anthropics/claude-code/issues/56448

### Research provenance

Produced via the `deep-research` workflow: 5 search angles, 25 sources fetched, 116 claims extracted, top 25 adversarially verified (3-vote; 25 confirmed, 0 killed), synthesized to 8 high-confidence findings. **Coverage note:** verification concentrated on the platform/format layer (research question 1); the Solidity-specific technical content (questions 2–4) is grounded in primary-source extraction but should be re-verified at build time per §10.

---

## 12. Build Checklist (for implementers)

- [ ] Create `.claude/skills/` tree per §4.1.
- [ ] Author each `SKILL.md` with §5 frontmatter; keep bodies < 500 lines / ~1,500–2,000 words.
- [ ] Move all checklists, severity model, and templates into `references/` and `assets/`; reference every file from its `SKILL.md`.
- [ ] Author the `eth-defi` skill (§5.7) with `references/oracle-economic.md` and `cross-chain-aa.md`; map findings to OWASP SC03/SC04.
- [ ] Add `eth-security/references/signatures.md` (EIP-712/permit/replay) and extend `vulnerabilities.md`/`anti-patterns.md` with delegatecall, selfdestruct (EIP-6780), ERC-20 approval race, and DoS/gas-griefing entries.
- [ ] Implement the five `scripts/` helpers (§8); make them runnable via bash with no context load.
- [ ] Populate `references/versions.md` (§9) with `last-verified` dates.
- [ ] Validate frontmatter: `name` ≤ 64 chars (lowercase/hyphen, no reserved words); `description` ≤ 1024 chars, third-person, with trigger phrases.
- [ ] Test auto-triggering with representative prompts (e.g. "review this contract for reentrancy").
- [ ] (Optional) Package as a Claude Code Plugin for org-wide distribution.
- [ ] Re-verify §9 version anchors against official docs before release.
- [ ] Confirm `eth-defi` and signature/DoS/delegatecall coverage auto-triggers (e.g. "is this oracle manipulable", "flash loan safe", "check permit replay").

---

## 13. Changelog

### v1.1 — 2026-06-28 (completeness review)

A `deep-research` pass (5 angles, 26 sources, 25 claims adversarially verified 3-vote → 23 confirmed, 2 killed) reviewed v1.0 for accuracy and completeness.

**Accuracy:** all version-sensitive and platform claims confirmed against primary sources — **no claim was outdated or wrong.** Verified 3-0: SKILL.md frontmatter/limits, three-tier disclosure, `.claude/skills` placement, the 1024-vs-1536 limit distinction, solc 0.8.35-latest / 0.8.34 via-IR fix, Foundry v1.3.0 `corpus_dir`, and OZ 5.x ERC-7201. Two refuted claims *confirmed* the spec (the 1536 limit is documented; an uncited "$1.2B oracle-loss" stat the spec rightly never used was unverifiable).

**Completeness additions (the gaps v1.0 omitted):**
- **New `eth-defi` skill (§5.7)** — price-oracle manipulation, flash loans, MEV/front-running/sandwich, ERC-4626 inflation, cross-chain/bridge, L2 nuances, account abstraction (ERC-4337/EIP-7702). Maps to OWASP SC03/SC04.
- **`eth-security` (§5.2)** — added business-logic invariants (OWASP SC02), EIP-712/permit signature replay, `delegatecall` risk, `selfdestruct`/EIP-6780 semantics, ERC-20 approval race, DoS/gas griefing, and a `signatures.md` reference.
- **`eth-testing-ci` (§5.5)** — flagged Manticore as unmaintained; added formal verification (Halmos/Certora/Kontrol) and a secrets/supply-chain gate.
- **§6 severity** — added the new attack classes to the rubric examples.
- **§9 / §10** — re-verified Solidity anchors 3-0; added EIP-6780 and formal-verification rows; flagged the skill-listing cap as the highest-drift platform fact.
