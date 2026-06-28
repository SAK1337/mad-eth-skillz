# mad-eth-skillz

An **Ethereum / Solidity smart-contract engineering & review skill package for the Claude Code CLI.**
This repository builds a set of Claude Code **Agent Skills** (`.claude/skills/`) that equip Claude
Code to write — and rigorously review — Solidity smart contracts and dApp code at production quality.

The authoritative design document is [`spec.md`](spec.md) (spec v1.1). When in doubt, `spec.md`
wins over this file. For conventions, constraints, and tech stack, read
[`openspec/project.md`](openspec/project.md).

## What this repo produces

A multi-skill package (not a monolith), each skill a directory with a `SKILL.md` plus optional
`references/`, `assets/`, and `scripts/`. Planned skills:

| Skill | Focus |
|---|---|
| `eth-review` | Router + end-to-end 6-step review orchestration |
| `eth-security` | Reentrancy, access control, signatures, delegatecall, DoS |
| `eth-defi` | Oracle/flash-loan/MEV, ERC-4626, cross-chain/L2, account abstraction |
| `eth-gas` | Gas & performance review |
| `eth-upgradeable` | Proxy/UUPS safety, storage layout, ERC-7201 |
| `eth-testing-ci` | Test strategy (fuzz/invariant/fork) + CI gates |
| `eth-traceability` | NatSpec, events, deployment manifest, monitoring |

See `spec.md` §4 for the full directory layout and §5 for per-skill specifications.

## Non-negotiable authoring rules

These come straight from `spec.md` §2 and are the most common ways a skill silently fails:

1. **Author both `name` and `description`** in every `SKILL.md` frontmatter.
   - `name`: ≤ 64 chars, lowercase/numbers/hyphens only, no `anthropic`/`claude` reserved words.
   - `description`: third person, states **what** the skill does **and when** to use it (with trigger
     phrases), and stays **well under 1024 chars** (the validation max). Robust to the changing
     skill-listing truncation cap.
2. **Keep each `SKILL.md` body lean** — target ~1,500–2,000 words, hard ceiling < 500 lines / ~3,000
     words. Push checklists, severity tables, and templates into `references/` and `assets/`.
3. **Reference every bundled file** from its `SKILL.md`. An unreferenced `references/`, `assets/`, or
     `scripts/` file is invisible to Claude.
4. **Centralize versions** in `references/versions.md` with `last-verified` dates. Never hard-code a
     solc / Foundry / OpenZeppelin version in prose anywhere else (see `spec.md` §9–§10).
5. **Build to Claude Code conventions, not Codex** — YAML frontmatter + three-tier progressive
     disclosure + `.claude/skills/` placement. This is explicitly *not* the AGENTS.md model.

## Working in this repo

- **This is a spec-and-skills repo, not an application.** There is no app to run; the deliverables
  are Markdown skill files and shell helper scripts.
- **Follow OpenSpec for any non-trivial change.** New skills, structural changes, or spec edits go
  through a change proposal (see the managed block below and `openspec/AGENTS.md`). Read
  `openspec/project.md` before starting.
- **Re-verify version-sensitive claims** against primary sources (soliditylang.org, OpenZeppelin
  docs, Foundry releases, the EIP repo) before asserting them — the highest-drift facts are the
  latest solc patch and the Claude Code skill-listing cap.
- **Helper scripts** (`scripts/*.sh`) must be runnable via bash without loading their contents into
  context. Test that auto-triggering works with representative prompts before considering a skill done.

<!-- OPENSPEC:START -->
# OpenSpec Instructions

These instructions are for AI assistants working in this project.

Always open `@/openspec/AGENTS.md` when the request:
- Mentions planning or proposals (words like proposal, spec, change, plan)
- Introduces new capabilities, breaking changes, architecture shifts, or big performance/security work
- Sounds ambiguous and you need the authoritative spec before coding

Use `@/openspec/AGENTS.md` to learn:
- How to create and apply change proposals
- Spec format and conventions
- Project structure and guidelines

Keep this managed block so 'openspec update' can refresh the instructions.

<!-- OPENSPEC:END -->
