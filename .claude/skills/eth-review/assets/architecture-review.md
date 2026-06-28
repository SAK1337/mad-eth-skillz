# Architecture Review — <SYSTEM NAME>

- **Date:** <YYYY-MM-DD>
- **Scope:** <contracts / modules in scope>

## Components & interactions
<List each contract and its responsibility; describe call flows between them. A diagram or narrative
of roles — owner vs. users vs. oracles vs. keepers — is encouraged.>

## ERC compliance
- Token standards implemented: <ERC-20 / 721 / 1155 / 4626 …>
- Deviations from the standard and their rationale: <…>

## Proxy / upgradeability
- Pattern: <UUPS / Transparent / none>
- Initializer protection, storage model (ERC-7201?), upgrade authority: <…> (see eth-upgradeable)

## External integrations
- Oracles / DEXs / bridges and how they are abstracted: <…>
- Trust assumptions and failure modes: <…> (see eth-defi)

## Roles & permissions
| Role | Holder | Powers | Controls (multisig/timelock) |
|---|---|---|---|
| Owner / Admin | <addr> | <…> | <…> |

## Architectural risks
- <risk> → <mitigation>
