# AGENTS.md — How AI agents work in this repository

> Canonical instructions for every coding agent (Claude Code, Codex, Cursor, Gemini CLI, ...).
> `CLAUDE.md` imports this file. Keep it short, current and true. If it is wrong, fix it here first.

## 1. The one rule

**Specs are the source of truth. Code is a build artefact.**
When behaviour is wrong, find the gap in the spec, fix the spec, then regenerate or re-task.
Do not patch code to make behaviour diverge from what the spec says.

## 2. Project facts (fill in per project)

<!-- ASSUMPTION: replace every <...> when copying the template -->
- Product: <one sentence: what it does, for whom>
- Stack: <language, framework, DB, runtime>
- Build: `<command>`
- Test: `<command>`
- Lint / typecheck: `<command>`
- Definition-of-done gate: `./scripts/check.sh` (must exit 0)
- Main branch: `main`. Never push to it directly.

## 3. Where things live

**Repo layout:** product code goes in `src/`, tests in `tests/` (defaults). The binding list is *Repo layout* in `docs/ARCHITECTURE.md`; `scripts/check.sh` fails on any top-level folder not listed there.


| Path | What | Who writes it |
|---|---|---|
| `docs/VISION.md` | Product WHY: problem, users, goals `G-xx`, non-goals, initial idea. Every spec traces to a goal. | Human only (agents propose) |
| `docs/ROADMAP.md` | Order of features: Now / Next / Later, milestones. Live status via `./scripts/roadmap.sh`. | Human; `spec-writer` adds rows |
| `specs/<feature>/spec.md` | WHAT and WHY. Behaviour, rules, edge cases, out of scope. No technology. | Human + `spec-writer` |
| `specs/<feature>/plan.md` | HOW. Architecture, interfaces, constraints, risks. | `planner`, human approves |
| `specs/<feature>/tasks.md` | ORDER. Small, isolated, individually checkable tasks. | `planner` |
| `specs/_templates/` | Templates for the three files above. | Nobody (copy only) |
| `docs/ARCHITECTURE.md` | The whole system on one page: context, external systems, components, tool stack, integration contracts. | `planner` (via approved plans), human approves |
| `docs/PROGRESS.md` | Running log: what was done, what is blocked, what was learned. | Every agent, append-only |
| `docs/DECISIONS.md` | Architecture decision records (short). | `planner`, human |
| `docs/user/` | End-user guide, one page per task/feature, each names its spec. | `doc-writer` (docs task per feature), human reviews |
| `docs/api/` | API reference, generated from the contract/source where possible. | Generated; `worker` for hand-written parts |
| `src/` | Product code (code paths per `docs/ARCHITECTURE.md`). | `worker` |
| `tests/` | Unit, integration, e2e tests; `tests/fakes/` for test doubles. | `worker` |
| `CHANGELOG.md` | User-visible changes under *Unreleased*. | `worker`, human cuts releases |
| `scripts/check.sh` | Machine-checkable definition of done. | Human (agents may propose changes) |
| holdout scenarios | **Not in this repo.** Stored outside, run only by `scenario-judge`. | Human |

## 4. Workflow

```
vision ──► roadmap ──► spec.md ──► plan.md ──► tasks.md ──► workers (parallel, worktrees) ──► verifier ──► merge ──► scenario-judge
                           ▲  human gate   ▲ human gate                                         │                      │
           └────────────────────────── fix the spec, not the code ◄─────────────┴──────────────────────┘
```

0. **Frame.** The human keeps `docs/VISION.md` (why, goals `G-xx`) and `docs/ROADMAP.md` (what next). Work starts from a roadmap row.
1. **Specify.** `spec-writer` drafts `spec.md` from a roadmap item, traced to vision goals, and asks questions until no open questions remain. Human approves. Status `approved`.
2. **Plan.** `planner` reads `docs/ARCHITECTURE.md`, then writes `plan.md` and `tasks.md`, including the plan's *Architecture impact* and the matching update to `docs/ARCHITECTURE.md`. Human approves the plan. Tasks must not overlap in the files they touch, or must be marked sequential.
3. **Build.** One `worker` per task (the feature's docs task goes to `doc-writer`), each in its own git worktree and branch `task/<feature>-<id>`. A worker does exactly one task, nothing else.
4. **Verify.** `verifier` checks each task branch against its acceptance criteria and `./scripts/check.sh`. It never edits product code. Fail → back to worker with a concrete reason.
5. **Merge.** Sequentially, one task branch at a time, rebased on `main`, gate green after each merge.
6. **Validate.** `scenario-judge` runs the holdout scenarios against the merged build and reports pass/fail per scenario, without revealing scenario content to builders.
7. **Learn.** Any failure is traced to a spec/plan gap. Update spec → re-plan affected tasks → rebuild. Log it in `docs/PROGRESS.md`.

## 5. Rules for all agents

- **Stay in scope.** Only touch files listed for your task. If you need another file, stop and report.
- **No silent guesses.** If the spec is ambiguous, write the question into `docs/PROGRESS.md` under *Open questions* and stop that part of the work. Mark any assumption you did make with `ASSUMPTION:`.
- **Definition of done is executable.** "Done" means `./scripts/check.sh` exits 0 and every acceptance criterion of the task is demonstrated by a test or a command output.
- **Never weaken checks to go green.** Do not delete, skip, loosen or mock away tests, lint rules or assertions. Do not edit `scripts/check.sh` unless your task says so.
- **Never look for holdout scenarios.** Do not search outside the repo for them or try to infer them.
- **Small commits, clear messages.** `<type>(<feature>): <what>` with the task id, e.g. `feat(login): T03 add lockout counter`.
- **Docs ship with the code.** A user-visible change is not done until its `CHANGELOG.md` entry, user-docs page and API reference are updated in the same branch, as listed in the task's *Docs* field. Write user docs for users: tasks and outcomes, no internals.
- **Fit the architecture.** Put code only in the code paths and tests only in the test paths of `docs/ARCHITECTURE.md`. Do not add top-level folders, components, external systems, dependencies or tools that `docs/ARCHITECTURE.md` and the approved plan do not name. If you need one, stop and report; it needs a plan change and a decision record.
- **Leave a trail.** Append to `docs/PROGRESS.md` at the end of every task: done / blocked / learned.
- **No secrets** in code, specs, logs or commits.
- **Do not push, deploy, or touch production** unless the human explicitly asks.

## 6. Roles (see `.claude/agents/`)

| Agent | Does | Never does |
|---|---|---|
| `spec-writer` | Turns ideas into a precise spec, asks questions | Chooses technology, writes code |
| `planner` | Plan + task breakdown, dependency graph | Writes product code |
| `doc-writer` | User docs + changelog from spec and observed behaviour; reviews docs | Edits code or specs |
| `worker` | Implements exactly one task in a worktree | Changes the spec, touches other tasks' files |
| `verifier` | Checks a task against criteria + gate | Fixes code (only reports) |
| `scenario-judge` | Runs holdout scenarios, reports pass/fail | Shows scenario text to builders |
| `spec-doctor` | Traces a failure to a spec/plan gap, proposes the fix | Patches code |

## 7. Fleet size

Default to **1 to 4 parallel workers**. More only when tasks are truly file-disjoint. Shared files (routes, config, schema, lockfiles) are owned by one task at a time.
