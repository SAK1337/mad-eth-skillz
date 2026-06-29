# Change: Add the mad-eth-skillz Agent Skills package

## Why

`spec.md` (v1.1) specifies a multi-skill Claude Code package for production-grade Solidity review, but
no skills exist yet — the repo currently holds only the spec and context docs. This change scaffolds
the buildable, version-grounded package so Claude Code can auto-trigger focused review skills.

## What Changes

- Add the **`eth-review`** router skill that runs the 6-step review workflow and defers to specialists.
- Add six specialist skills: **`eth-security`**, **`eth-defi`**, **`eth-gas`**, **`eth-upgradeable`**,
  **`eth-testing-ci`**, **`eth-traceability`**.
- Establish shared **package conventions**: project-scoped `.claude/skills/` placement; required
  `SKILL.md` frontmatter (`name` + `description`) with validated constraints; three-tier progressive
  disclosure with lean bodies; a single `references/versions.md` source of truth for version anchors;
  bundled `references/`, `assets/`, and `scripts/` that are each referenced from their `SKILL.md`.
- Add deterministic helper scripts (Solhint/Slither/build orchestration, slither scan, storage-layout
  check, coverage gate, fork test) and fill-in report templates (code review, architecture, release
  readiness).

## Impact

- **Affected specs (new capabilities):** `skill-package`, `eth-review`, `eth-security`, `eth-defi`,
  `eth-gas`, `eth-upgradeable`, `eth-testing-ci`, `eth-traceability`.
- **Affected code (new):** the `.claude/skills/` tree — `SKILL.md` files, `references/*.md`,
  `assets/*`, and `scripts/*.sh`; plus the shared `.claude/skills/references/versions.md`.
- **No existing behavior changes** — this is purely additive.
- **Authoritative source:** `spec.md` §2–§10. This proposal scaffolds it; it does not restate every
  detail.
