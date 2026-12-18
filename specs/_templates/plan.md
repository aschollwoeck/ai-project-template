# Plan: <Feature name>

- Spec: `spec.md` (version v<n>)
- Status: draft | review | approved
- Author: planner agent, approved by <human>

> HOW. Everything a worker needs so that it never has to invent an interface.

## 1. Approach
<Short description of the solution and why this approach. Alternatives considered (1 line each).>

## 2. Architecture
<Components touched/added and how they interact. A small diagram is welcome.>

```
<component> --(call/contract)--> <component>
```

## 2a. Architecture impact
- Impact: none | changes   <!-- scripts/check.sh reads this line -->
- <if changes: what changes in `docs/ARCHITECTURE.md` (component, external system, contract, tool/dependency, cross-cutting concern) and why; decision id D-xxx>

## 3. Interfaces and contracts
> Exact. Signatures, endpoints, payloads, schemas, error types.

### <Interface name>
```
<signature / OpenAPI excerpt / schema>
```
- Errors: <...>
- Invariants: <...>

## 4. Data model changes
- <tables/collections/fields, migrations, backwards compatibility>

## 5. Constraints from the existing system
- <conventions, libraries to use / not use, patterns to follow, performance budget>

## 6. Verification strategy
| Spec rule | How it is verified (unit / integration / e2e / scenario) | Where |
|---|---|---|
| R-01 | unit + integration | `tests/<...>` |

- Test doubles for external systems: <list and location>
- Changes needed to `scripts/check.sh`: <none / list>

## 6a. Documentation plan
| Doc | Change | Task |
|---|---|---|
| `docs/user/<page>.md` | new / update | T0x |
| API reference (`docs/api/…`) | regenerate / update contract | T0x |
| `CHANGELOG.md` Unreleased | entry per user-visible change | each owning task |
| `docs/ARCHITECTURE.md` | already updated with this plan / none | – |

## 7. Risks and mitigations
| Risk | Likelihood | Mitigation |
|---|---|---|

## 8. Spec issues found
- <gaps found while planning; must be resolved by spec-writer/human before approval>

## 9. Decisions
- See `docs/DECISIONS.md` entries: <ids>
