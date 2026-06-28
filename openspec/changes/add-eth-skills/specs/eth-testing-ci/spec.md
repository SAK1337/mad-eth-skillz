## ADDED Requirements

### Requirement: Test Strategy And CI Quality Gates

The `eth-testing-ci` skill SHALL design and review test suites spanning unit, integration,
property/fuzz, invariant, and mainnet-fork levels, and CI quality gates that fail on critical
findings, failing tests, or sub-threshold coverage, including static (Slither) plus a symbolic/SMT
pass and a secrets/supply-chain check.

#### Scenario: Coverage gate requested
- **WHEN** the user asks about "test coverage" or "CI for contracts"
- **THEN** `eth-testing-ci` triggers and recommends the test levels plus a coverage threshold gate, noting coverage is necessary but not sufficient

#### Scenario: Unmaintained tool avoided
- **WHEN** recommending symbolic/deeper analysis tools
- **THEN** `eth-testing-ci` does not depend on Manticore and prefers Mythril/SMTChecker, with formal verification (Halmos/Certora/Kontrol) for high-value contracts
