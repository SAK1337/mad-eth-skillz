# Release Readiness Checklist — <CONTRACT NAME>

- **Target network:** <mainnet / L2 / testnet>
- **Date:** <YYYY-MM-DD>

## Gates (all must be checked before deployment)
- [ ] All tests pass (unit + integration + fuzz + invariant + mainnet-fork).
- [ ] Coverage ≥ threshold (<e.g. 95%>).
- [ ] All **Critical** and **High** findings resolved.
- [ ] Source verified on the explorer with matching compiler settings.
- [ ] Locked pragma; dependencies pinned; lockfiles committed.
- [ ] Deployment manifest recorded (network, compiler version, optimizer runs, library addresses,
      constructor args).
- [ ] Monitoring & alerting configured (Defender/Tenderly/Etherscan) for critical events.
- [ ] Fail-safe in place (pause / circuit-breaker) and tested.
- [ ] Admin keys behind multisig + timelock; incident runbook exists.
- [ ] Independent audit / bug bounty completed or scheduled (for high-value contracts).

## Sign-off
- Engineering: <name / date>
- Security: <name / date>

> Example: *"Contract X verified on Etherscan; ≥95% coverage; all critical findings fixed; Defender
> alerts created."*
