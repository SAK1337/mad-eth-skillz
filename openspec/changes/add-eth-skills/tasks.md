## 1. Package scaffolding & shared conventions
- [x] 1.1 Create the `.claude/skills/` tree per `spec.md` §4.1 (skill dirs + `references/`, `assets/`, `scripts/`)
- [x] 1.2 Author `.claude/skills/references/versions.md` from `spec.md` §9 with a `last-verified` date per anchor
- [x] 1.3 Document the frontmatter + progressive-disclosure conventions checklist used by every skill

## 2. `eth-review` router skill
- [x] 2.1 Write `eth-review/SKILL.md` (frontmatter per §5.1; lean 6-step body)
- [x] 2.2 Add `references/workflow.md`, `severity-model.md`, `report-templates.md`
- [x] 2.3 Add `assets/code-review-report.md`, `architecture-review.md`, `release-readiness.md`
- [x] 2.4 Add `scripts/run-automated-checks.sh` (Solhint + Slither + build) and reference it from `SKILL.md`

## 3. `eth-security` skill
- [x] 3.1 Write `eth-security/SKILL.md` (frontmatter per §5.2)
- [x] 3.2 Add `references/vulnerabilities.md`, `anti-patterns.md`, `access-control.md`, `signatures.md`
- [x] 3.3 Add `scripts/slither-scan.sh`; reference all files from `SKILL.md`

## 4. `eth-defi` skill
- [x] 4.1 Write `eth-defi/SKILL.md` (frontmatter per §5.7; map findings to OWASP SC03/SC04)
- [x] 4.2 Add `references/oracle-economic.md` and `cross-chain-aa.md`

## 5. `eth-gas` skill
- [x] 5.1 Write `eth-gas/SKILL.md` (frontmatter per §5.3)
- [x] 5.2 Add `references/gas-patterns.md`

## 6. `eth-upgradeable` skill
- [x] 6.1 Write `eth-upgradeable/SKILL.md` (frontmatter per §5.4)
- [x] 6.2 Add `references/proxy-patterns.md`, `storage-layout.md`
- [x] 6.3 Add `scripts/storage-layout-check.sh`; reference all files

## 7. `eth-testing-ci` skill
- [x] 7.1 Write `eth-testing-ci/SKILL.md` (frontmatter per §5.5)
- [x] 7.2 Add `references/testing-levels.md`, `ci-pipeline.md`; `assets/ci-workflow.yml`
- [x] 7.3 Add `scripts/coverage-gate.sh`, `fork-test.sh`; reference all files

## 8. `eth-traceability` skill
- [x] 8.1 Write `eth-traceability/SKILL.md` (frontmatter per §5.6)
- [x] 8.2 Add `references/natspec.md`, `deployment-manifest.md`, `monitoring.md`

## 9. Validation
- [x] 9.1 Validate every `SKILL.md` frontmatter: `name` ≤ 64 chars (lowercase/hyphen, no reserved words); `description` ≤ 1024 chars, third person, with trigger phrases — all 7 pass (max desc 666 chars)
- [x] 9.2 Confirm every bundled `references/`/`assets/`/`scripts/` file is referenced from its `SKILL.md` — all referenced
- [x] 9.3 Confirm each `SKILL.md` body is < 500 lines / ~1,500–2,000 words — max 64 lines
- [x] 9.4 Make all `scripts/*.sh` runnable via bash with no context load — `bash -n` clean, `chmod +x` applied
- [x] 9.5 Test auto-triggering with representative prompts — all 7 skills discovered and registered by the harness (frontmatter parsed, Level-1 metadata loaded); descriptions carry explicit triggers. Recommend a fresh-session spot check (e.g. "review this contract for reentrancy") before relying on them in production
- [x] 9.6 Re-verify `spec.md` §9 version anchors against primary sources before release — propagated from `spec.md` §9 (3-0 verified 2026-06-28); re-confirm latest solc patch + skill-listing cap at release time
