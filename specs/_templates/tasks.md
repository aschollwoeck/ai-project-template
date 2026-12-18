# Tasks: <Feature name>

- Plan: `plan.md` (approved <date>)
- Rule: tasks in the same wave MUST NOT share any file in "Owns". Shared files belong to foundation tasks.
- Architecture: tasks may not add dependencies, external systems or components beyond the plan's *Architecture impact* (see `docs/ARCHITECTURE.md`).
- Exception: `CHANGELOG.md` may be appended by every task (add lines under Unreleased only; conflicts are trivial).

## Waves
| Wave | Tasks (parallel) | Starts when |
|---|---|---|
| 0 | T01 | plan approved |
| 1 | T02, T03, T04 | T01 merged |
| 2 | T05 | T02–T04 merged |

## Coverage
| Spec rule | Tasks |
|---|---|
| R-01 | T02 |

---

### T01 – <short title> (foundation)
- Status: [ ] todo  [ ] in progress  [ ] done  [ ] verified  [ ] merged
- Implements: R-xx
- Depends on: –
- Owns (create/modify): `<path>`, `<path>`
- Reads (no edits): `<path>`
- Description: <2–5 sentences, refer to plan sections>
- Acceptance criteria:
  - [ ] `<test command or test name>` passes and proves <criterion>
  - [ ] `./scripts/check.sh` exits 0
- Docs: <docs/user/… page, API contract, CHANGELOG entry – or "none">
- Notes / assumptions: –

### T02 – <short title>
- Status: [ ] todo  [ ] in progress  [ ] done  [ ] verified  [ ] merged
- Implements: R-xx
- Depends on: T01
- Owns: `<path>`
- Reads: `<path>`
- Docs: <...>
- Description: ...
- Acceptance criteria:
  - [ ] ...
