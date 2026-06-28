# Deployment Manifest

A record, committed to the repo, that makes every deployment reproducible and verifiable.

## Required fields (per deployed contract)
- **Network / chainId** (e.g. Ethereum mainnet, 1).
- **Contract name & address.**
- **Exact compiler version** (e.g. `0.8.34`) and **optimizer settings** (enabled, `runs`, `via-IR`?).
- **Library addresses** linked at deploy time.
- **Constructor args** (decoded + ABI-encoded).
- **Source commit** (git SHA) the bytecode was built from.
- **Proxy info** (if upgradeable): proxy address, implementation address, admin, pattern.

## Verification
- Verify source on the explorer (Etherscan/Blockscout) with **matching** compiler version and
  optimizer settings — a mismatch fails verification.
- Foundry: `forge verify-contract`; Hardhat: the Etherscan plugin. Automate as a CI release step
  (see eth-testing-ci).

## Reproducibility
- Pin pragma + dependency versions; commit lockfiles. A reviewer should be able to rebuild identical
  bytecode from the recorded commit + settings.

## Example (YAML)
```yaml
- contract: Vault
  network: mainnet           # chainId 1
  address: "0x…"
  compiler: "0.8.34"
  optimizer: { enabled: true, runs: 200, viaIR: false }
  libraries: {}
  constructorArgs: ["0xAsset…", "Vault Token", "vTKN"]
  commit: "abc1234"
  proxy: { type: UUPS, proxy: "0x…", implementation: "0x…", admin: "0xSafe…" }
```
