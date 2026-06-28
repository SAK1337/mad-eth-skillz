## ADDED Requirements

### Requirement: Traceability, Documentation, And Monitoring Review

The `eth-traceability` skill SHALL review NatSpec coverage on public interfaces, events on every
meaningful state change and admin action, a deployment manifest (network, exact compiler version,
optimizer runs, library addresses, constructor args), source verification on the explorer, version
pinning, and post-deployment monitoring with an incident runbook.

#### Scenario: Traceability review requested
- **WHEN** the user asks about "NatSpec", "deployment manifest", or "monitoring"
- **THEN** `eth-traceability` triggers and checks NatSpec, state-change events, the deployment manifest, and explorer verification

#### Scenario: Missing event on state change
- **WHEN** a function mutates state without emitting an event
- **THEN** `eth-traceability` flags the missing event with a recommendation
