## Context

`spec.md` v1.1 fully specifies the package; this design records the structural decisions that govern
how the spec deltas are realized so implementation stays consistent. The seed content is too large for
a single `SKILL.md`, and the skills must auto-trigger reliably while keeping the context window lean.

## Goals / Non-Goals

- **Goals:** lean, reliably-triggering skills; one source of truth for version-sensitive facts;
  deterministic analysis via scripts; additive, project-scoped distribution.
- **Non-Goals:** not implementing the skills in this change (apply stage does that); not a human-audit
  replacement; not key management/deployment; no exhaustive L2/alt-EVM coverage.

## Decisions

- **D1 — Multi-skill, not monolithic.** One `eth-review` router + six specialists. Rationale: the
  seed content exceeds the < 500-line / ~1,500–2,000-word body guidance; splitting improves trigger
  precision. (spec §3 D1)
- **D2 — Capability = skill.** Each skill maps to one OpenSpec capability; a `skill-package`
  capability owns cross-cutting conventions (structure, frontmatter, disclosure, versioning).
- **D3 — Detail in `references/`/`assets/`; procedures in `SKILL.md`.** Honors three-tier
  progressive disclosure: Level 2 stays small, Level 3 loads on demand. (spec §3 D3)
- **D4 — Determinism via `scripts/`.** Slither / `forge test` / coverage / Solhint / storage-layout
  wrapped as bash, run without consuming context. (spec §3 D4)
- **D5 — Centralized versions.** One `references/versions.md` with `last-verified` dates; never
  hard-code versions in prose elsewhere. (spec §3 D5, §10)

## Risks / Trade-offs

- **Version drift** (solc patch, Claude Code skill-listing cap) → centralize + re-verify at build
  time; keep every `description` well under 1024 chars so listing-cap changes can't truncate triggers.
- **Trigger collisions** between `eth-security` and `eth-defi` → distinct trigger phrases; `eth-review`
  routes value-handling contracts to `eth-defi` explicitly.
- **Body bloat** regressing past 500 lines → enforce as a build checklist item; push depth to refs.

## Migration Plan

None — purely additive. No existing skills, specs, or code are modified.

## Open Questions

- Optional Claude Code Plugin packaging for org-wide distribution is out of scope for this change
  (noted as a later step in `spec.md` §12).
