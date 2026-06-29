# Cross-Chain, L2 & Account Abstraction

## Bridges & cross-chain messaging — Critical
- **Validate the source:** authenticate the source chain and sender; reject messages from unexpected
  origins. Never act on an unauthenticated cross-chain payload.
- **Replay protection:** each message must be unique (nonce / message hash tracked as consumed);
  prevent the same payload from being delivered twice.
- **Trust assumptions:** document who can relay/finalize messages and the failure mode if the bridge
  is compromised or censors. Prefer canonical/native bridges where possible.

## L2 nuances — High
- **Sequencer downtime:** on L2s, a down sequencer can freeze price updates. Use the Chainlink **L2
  sequencer-uptime feed** and reject price-dependent actions during downtime + a grace period.
- **L1↔L2 messaging:** account for latency and finality; messages are not instantaneous and can be
  reordered or delayed. Do not assume synchronous cross-layer state.
- **block.number / block.timestamp:** semantics differ per L2 (e.g. `block.number` may track L1 or L2
  depending on the chain). Do not use them for precise timing or as a cross-chain clock.

## Account abstraction (ERC-4337 / EIP-7702) — High
- **ERC-4337:** `validateUserOp` is the security boundary — validate signature, nonce, and gas
  payment there; keep it side-effect-light to satisfy bundler simulation rules. Review **paymaster**
  trust (who sponsors, can it be griefed/drained) and **bundler** assumptions.
- **EIP-7702:** an EOA can temporarily delegate to contract code (post-Pectra). Treat a 7702 EOA as
  potentially code-bearing: re-check assumptions like "`tx.origin` is an EOA with no code", reentrancy
  from EOAs, and delegation revocation/replay risks.

## Review checklist
- [ ] Cross-chain messages authenticate source + are replay-protected.
- [ ] Bridge trust assumptions documented; no unauthenticated payload trusted.
- [ ] L2 sequencer-uptime checked for price-dependent flows.
- [ ] No reliance on exact `block.number`/`block.timestamp` semantics across chains.
- [ ] AA: `validateUserOp` boundary, paymaster/bundler trust, EIP-7702 delegation reviewed.
