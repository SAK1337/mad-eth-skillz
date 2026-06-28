---
name: eth-traceability
description: >-
  Reviews smart contract traceability, documentation, and post-deployment
  monitoring. Use this skill when the user asks about NatSpec comments, event
  logging for state changes, deployment manifests, source verification on
  explorers, version pinning, runtime monitoring, or incident runbooks.
---

# eth-traceability — documentation, events & monitoring

Review that the contract is documented, observable, and operable post-deployment. Detail in
`references/natspec.md`, `references/deployment-manifest.md`, and `references/monitoring.md`.

## Checklist

- **NatSpec:** annotate all public contracts, functions, params, returns, and events (`@title`,
  `@notice`, `@dev`, `@param`, `@return`, `@custom:*`). (`references/natspec.md`)
- **Events:** emit on **every** meaningful state change and admin action; use clear names
  (`OwnershipTransferred(old, new)`). Missing events on state changes are a finding.
- **Deployment manifest:** record network, exact compiler version, optimizer runs, library addresses,
  and constructor args; verify source on the explorer with matching settings.
  (`references/deployment-manifest.md`)
- **Version pinning:** pin pragma, OZ version, framework version; commit lockfiles for reproducible
  builds (see `../references/versions.md`).
- **Monitoring:** on-chain monitors + off-chain alerts (OpenZeppelin Defender/Monitor, Tenderly,
  Etherscan API watchers) for events like `OwnershipTransferred`, `Paused`, and large transfers.
  (`references/monitoring.md`)
- **Admin & incident response:** multisig + timelock for keys; maintain a runbook (how to pause,
  revoke, emergency-withdraw); run post-deployment smoke tests on the live network.

## Bundled resources
- `references/natspec.md` — NatSpec tags and coverage rules.
- `references/deployment-manifest.md` — manifest fields and verification.
- `references/monitoring.md` — alerting tools, watched events, runbook.
- `../references/versions.md` — shared version anchors.
