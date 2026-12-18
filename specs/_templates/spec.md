# Spec: <Feature name>

- Feature slug: `<feature-slug>`
- Status: draft | review | approved | superseded
- Version: v1
- Vision goals: <G-01, ...>   <!-- ids from docs/VISION.md; scripts/check.sh checks them -->
- Owner (human): <name>
- Related: <tickets, other specs>

> WHAT and WHY only. No technology choices (those go in plan.md) unless they are hard external constraints.
> Every rule must have one interpretation and a concrete example.

## 1. Purpose
<2–4 sentences: the problem, who has it, what changes for them when this exists.>

## 2. Users and context
| Actor | Goal | Notes |
|---|---|---|
| <role> | <what they want> | <permissions, frequency> |

## 3. Glossary
| Term | Meaning (use these words everywhere, in code too) |
|---|---|
| <Term> | <definition> |

## 4. Data
### <EntityName>
| Field | Type | Required | Constraints / example |
|---|---|---|---|
| id | string | yes | unique, e.g. `ORD-000123` |

## 5. Behaviour rules
> Format: ID, MUST/MUST NOT/SHOULD statement, examples. One rule = one testable statement.

**R-01** The system MUST <statement>.
- Example: given <input/state>, when <action>, then <exact expected result>.
- Edge case: given <...>, then <...>.

**R-02** The system MUST NOT <statement>.
- Example: ...

## 6. States and transitions (if any)
| From | Event | Guard | To | Side effects |
|---|---|---|---|---|
| draft | submit | all required fields set | submitted | notify <actor> |

## 7. External interfaces
### <System name> (e.g. SAP, CRM, payment API)
- Direction: inbound | outbound
- Operation: <name>
- Fields: <exact names, types, formats>
- Errors: <codes and required handling>
- Limits: <rate, size, timeout>
- Test double: <behavioural clone / fake to use in tests and scenarios>

## 8. Non-functional requirements (numbers only)
- Performance: <e.g. p95 < 300 ms for 1k records>
- Security / privacy: <rules>
- Compatibility: <versions, platforms>

## 9. Out of scope
- <explicitly not part of this feature>

## 10. Must not change
- <existing behaviour, APIs, data that must stay as is>

## 10a. Documentation impact
- User docs: <pages in docs/user/ to add or change, or "none – internal only">
- API reference: <endpoints/types added or changed, or "none">
- Changelog: <one user-facing sentence for CHANGELOG.md, or "none – not user-visible">

## 11. Acceptance criteria (definition of done for the feature)
- [ ] AC-01 <machine-checkable statement> (covers R-01, R-02)
- [ ] AC-02 ...
- [ ] User docs, API reference and CHANGELOG updated as listed in 10a
- [ ] `./scripts/check.sh` exits 0 on main after merge
- [ ] Holdout scenarios for this feature: >= <N>% pass (scenario-judge)

## 12. Open questions
1. <question> — proposed default: <answer>

## 13. Assumptions
- ASSUMPTION: <what was assumed and why>

## Changelog
- v1 – <date> – initial
