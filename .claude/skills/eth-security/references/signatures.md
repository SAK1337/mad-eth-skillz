# Signatures — EIP-712, permit, replay protection

## EIP-712 typed data
- Use a typed-data domain separator binding `name`, `version`, `chainId`, and `verifyingContract`.
- The signed struct MUST include a **nonce** and a **deadline**. Validate `block.timestamp <=
  deadline` and that the nonce is unused, then increment it.

## Replay protection — the four bindings
1. **Nonce** — per-signer, monotonic; prevents reuse of the same signature.
2. **chainId** — in the domain separator; prevents cross-chain replay. Recompute the separator if
   `block.chainid` changes (fork) rather than caching it across chains.
3. **verifyingContract** — prevents replay against a different contract.
4. **deadline** — bounds the validity window.

## ECDSA malleability
- A valid `(r, s, v)` has a malleable counterpart with the same signer. Use OpenZeppelin `ECDSA`,
  which rejects high-`s` values and the zero address, instead of raw `ecrecover`.
- Never use the recovered signature as a unique identifier (it's malleable) — use the nonce/digest.

## permit (EIP-2612)
- Validate the `permit` flow: correct domain, deadline checked, nonce incremented, `owner != 0`.
- Beware front-running of `permit` itself (a griefer can submit the permit, causing a later
  `permit`+action to revert) — handle the already-permitted case gracefully.
- Note tokens with non-standard or missing `permit`; do not assume every ERC-20 supports it.

## Review checklist
- [ ] Domain separator binds chainId + verifyingContract; recomputed on chain change.
- [ ] Signed payload includes nonce + deadline; both enforced.
- [ ] `ECDSA` (not raw `ecrecover`); high-`s` and zero-address rejected.
- [ ] Signatures cannot be replayed across chains, contracts, or transactions.
