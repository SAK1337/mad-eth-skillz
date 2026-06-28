## ADDED Requirements

### Requirement: Project-Scoped Skill Package Structure

The package SHALL ship as project-scoped Claude Code Agent Skills under `.claude/skills/`, with one
directory per skill containing a required `SKILL.md` and optional `references/`, `assets/`, and
`scripts/` subdirectories.

#### Scenario: Skill directory is discoverable
- **WHEN** the package is installed in a repo at `.claude/skills/eth-review/SKILL.md`
- **THEN** Claude Code lists `eth-review` as an available skill from the project scope

#### Scenario: Every bundled file is referenced
- **WHEN** a skill bundles a `references/`, `assets/`, or `scripts/` file
- **THEN** that file is referenced from the skill's `SKILL.md` so Claude knows its purpose and when to load it

### Requirement: SKILL.md Frontmatter Conventions

Every `SKILL.md` SHALL declare both `name` and `description` in YAML frontmatter, where `name` is
≤ 64 chars using only lowercase letters, numbers, and hyphens and contains neither `anthropic` nor
`claude`, and `description` is ≤ 1024 chars, written in third person, and states what the skill does
and when to use it with explicit trigger phrases.

#### Scenario: Valid frontmatter passes review
- **WHEN** a skill declares `name: eth-security` and a third-person `description` with trigger phrases under 1024 chars
- **THEN** the frontmatter satisfies the package authoring rules

#### Scenario: Reserved word is rejected
- **WHEN** a proposed `name` contains the word `claude` or exceeds 64 chars
- **THEN** the name is rejected and corrected before the skill ships

### Requirement: Progressive Disclosure And Lean Bodies

Each `SKILL.md` body SHALL stay under 500 lines (~1,500–2,000 words target), with checklists,
severity tables, deep patterns, and templates pushed into `references/` and `assets/` that load only
when referenced.

#### Scenario: Body within budget
- **WHEN** a skill's procedural body would exceed ~2,000 words
- **THEN** the overflow detail is moved into a `references/` file and linked from the body

### Requirement: Centralized Version Anchors

A shared `.claude/skills/references/versions.md` SHALL be the single source of truth for
version-sensitive facts (compiler, framework, library, standard versions), each carrying a
`last-verified` date, and no other prose SHALL hard-code those versions.

#### Scenario: Version referenced, not duplicated
- **WHEN** a skill needs to cite the current OpenZeppelin Contracts major version
- **THEN** it links to `references/versions.md` rather than restating the version inline
