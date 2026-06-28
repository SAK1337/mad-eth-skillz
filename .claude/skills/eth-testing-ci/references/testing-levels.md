# Testing Levels

A production suite covers all five. Each catches what the others miss.

## 1. Unit
- Every public/external function, happy path + revert paths. Assert events and state transitions.
- Foundry: `test_`, `testFail_`/`vm.expectRevert`. Hardhat: Mocha/Chai + `expect`.

## 2. Integration
- Multiple contracts interacting (proxy + impl, token + vault, router + pool). Catches interface and
  sequencing bugs unit tests miss.

## 3. Property / fuzz
- Assert properties over random inputs: `function testFuzz_deposit(uint256 amt)`. Foundry shrinks
  counterexamples. Bound inputs with `vm.assume`/`bound` to stay in valid ranges.

## 4. Invariant
- State properties that must **always** hold across arbitrary call sequences (e.g. "total shares ==
  sum of balances", "vault solvency"). Foundry invariant testing drives handler contracts; Echidna /
  Medusa run property campaigns. Foundry v1.3+ supports coverage-guided fuzzing via `corpus_dir`.

## 5. Mainnet-fork
- Fork mainnet (or an L2) and test against **live** protocols (stablecoins, DEXs, oracles) at a
  pinned block for reproducibility. Essential for integrations whose real behavior can't be mocked
  faithfully. Run via `scripts/fork-test.sh`.

## What good looks like
- High coverage (95%+ target) **and** a meaningful fuzz/invariant suite — coverage alone proves lines
  ran, not that properties hold.
- Critical invariants `assert`ed in tests, never enforced only in production logic.
- Deterministic, pinned forks; no live secrets in test config.
