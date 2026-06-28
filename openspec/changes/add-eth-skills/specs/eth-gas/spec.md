## ADDED Requirements

### Requirement: Gas And Performance Review

The `eth-gas` skill SHALL flag clear gas inefficiencies — storage packing, `constant`/`immutable`
usage, `calldata` for external read-only params, `view`/`pure` marking, and SLOAD caching — without
sacrificing safety or clarity for micro-optimizations.

#### Scenario: Gas optimization requested
- **WHEN** the user asks to "optimize gas" or "pack storage"
- **THEN** `eth-gas` triggers and reports packing and caching opportunities as suggestions, not blockers, unless a change alters behavior

#### Scenario: Safety outranks micro-gain
- **WHEN** a proposed gas optimization would reduce clarity or safety for a negligible saving
- **THEN** `eth-gas` does not recommend it
