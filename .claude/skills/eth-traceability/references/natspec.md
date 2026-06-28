# NatSpec

Ethereum Natural Specification documents intent for users, tools, and explorers.

## Tags
| Tag | Use on | Purpose |
|---|---|---|
| `@title` | contract/interface | Human-readable title |
| `@author` | contract | Authorship |
| `@notice` | contract, function, event, public var | End-user explanation (shown in wallets) |
| `@dev` | any | Developer detail / caveats |
| `@param` | function, event | One per parameter, named |
| `@return` | function | One per return value |
| `@inheritdoc` | overriding member | Pull docs from the base |
| `@custom:x` | any | Project-specific (e.g. `@custom:security-contact`) |

## Coverage rules
- Every **public/external** function: `@notice` + `@param` for each arg + `@return` for each return.
- Every **event**: `@notice` + `@param` per field.
- Contract: `@title` + `@notice`; add `@custom:security-contact` so researchers can reach you.
- Use `@inheritdoc` on overrides rather than copying text (stays in sync).

## Review checklist
- [ ] No public/external function missing `@notice`.
- [ ] Every `@param`/`@return` present and named correctly (compiler warns on mismatch).
- [ ] Events documented.
- [ ] Security contact provided.
