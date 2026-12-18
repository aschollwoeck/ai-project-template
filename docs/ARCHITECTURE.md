# Architecture overview

- Status: draft | approved
- Last reviewed: <date> by <human>

> The whole system on one page: what talks to what, with which tools. Feature plans (`specs/<feature>/plan.md`) zoom into one part; this file is the map they must fit into.
> The `planner` reads this before every plan and updates it when a plan changes the structure. The human approves changes, like any plan.
> Keep it short (aim for under ~150 lines). Detail belongs in plans and `docs/DECISIONS.md`.

## 1. System context
<One paragraph: what the system does and where it sits between users and other systems.>

```
<user / actor> ──► <our system> ──► <external system>
                        │
                        └──► <external system>
```
<!-- e.g.  Sales user ──► CRM ──► our add-in ──► ERP -->

| Actor / external system | Role | Interface (protocol, direction) | Owner / contact | Test double |
|---|---|---|---|---|
| <e.g. CRM> | <source of customer orders> | <REST, inbound + outbound> | <team> | `<path to fake/clone>` |

## 2. Building blocks
| Component | Responsibility | Lives in | Talks to |
|---|---|---|---|
| <name> | <one sentence> | `<path>` | <components / external systems> |

## 2a. Repo layout
> `scripts/check.sh` reads the three lines below. Paths are relative to the repo root, space-separated, each ending in `/`.
> Every top-level folder in the repo must appear here. A new top-level folder needs an approved plan that changes this section.

- Code paths: `src/`
- Test paths: `tests/`
- Other paths: `docs/` `specs/` `scripts/` `.claude/` `.github/` `setup/`

| Path | Contents | Convention |
|---|---|---|
| `src/` | product code | <e.g. `src/<package>/` per component from section 2> |
| `tests/` | unit / integration / e2e tests, `tests/fakes/` for test doubles | <e.g. mirrors `src/`> |
| `docs/`, `specs/`, `scripts/` | documentation, specs, gate and helper scripts | fixed by the template |

## 3. Tool stack
| Area | Choice | Version | Why (or decision id) |
|---|---|---|---|
| Language / runtime | <...> | <...> | <D-xxx> |
| Framework | <...> | | |
| Data store | <...> | | |
| Build / package manager | <...> | | |
| Tests (unit / integration / e2e) | <...> | | |
| Lint / format / typecheck | <...> | | |
| API contract / docs generation | <...> | | |
| CI / hosting / deployment | <...> | | |
| AI agents | Claude Code (see `AGENTS.md`) | | |

## 4. Integration contracts
| Contract | Between | Defined in | Versioning |
|---|---|---|---|
| <e.g. order sync API> | <add-in ↔ ERP> | `<path to OpenAPI / schema / plan section>` | <how breaking changes are handled> |

## 5. Cross-cutting concerns
- Authentication and authorisation: <...>
- Configuration and secrets: <where they come from; never in the repo>
- Errors, retries and idempotency: <...>
- Logging, monitoring, audit trail: <...>
- Data protection: <personal data, retention>

## 6. Environments and deployment
| Environment | Purpose | How deployed | External systems used |
|---|---|---|---|
| local | development + `scripts/check.sh` | <...> | test doubles only |

## 7. Quality goals and constraints
- <e.g. a sync completes within N seconds; no data loss on ERP downtime; runs inside the CRM's add-in sandbox>

## 8. Change history
> One line per approved plan that changed this file. `scripts/check.sh` verifies that every approved plan with an architecture impact is listed here.

| Date | Feature | Change |
|---|---|---|
| <date> | `specs/<feature>` | <what changed in this overview> |
