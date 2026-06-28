## ADDED Requirements

### Requirement: End-To-End Review Orchestration

The `eth-review` skill SHALL run a 6-step review workflow — gather context, automated checks, testing,
manual review, traceability/documentation, report findings — and defer depth to the specialist skills
(`eth-security`, `eth-defi`, `eth-gas`, `eth-upgradeable`, `eth-testing-ci`, `eth-traceability`).

#### Scenario: Full review requested
- **WHEN** the user asks to "review this contract" or "is this contract production-ready"
- **THEN** `eth-review` triggers and runs the 6-step workflow, deferring to specialist references for depth

#### Scenario: Value-handling contract routed to DeFi pass
- **WHEN** the contract prices assets, holds pooled funds, integrates an oracle/DEX, bridges, or accepts signatures
- **THEN** the workflow additionally invokes the economic/cross-chain pass via `eth-defi`

### Requirement: Code Review Report Output

The `eth-review` skill SHALL emit a Code Review Report grouping findings by category (Security, Gas,
Coding Quality, Traceability, Testing) and severity (Critical/High/Medium/Low) with a concrete
recommendation per finding and a prioritized action list.

#### Scenario: Report produced from template
- **WHEN** the review completes
- **THEN** findings are rendered into the `assets/code-review-report.md` template, grouped by category and severity
