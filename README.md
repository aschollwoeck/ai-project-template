# AI project template (spec-driven, agent fleets)

Starter repository for new software projects built with AI coding agents. Humans own the spec, the checks and the steering; agents write the code.
Template version 0.5 (2026-12-18): explicit repo layout (`src/`, `tests/`, enforced by `check.sh`). v0.4 added vision, roadmap and `doc-writer`; v0.3 added `docs/ARCHITECTURE.md`. Built for Claude Code; `AGENTS.md` also works with Codex, Cursor, Gemini CLI and others.

> After setup, replace this README with your project's own README.

## Start a new project (~30 minutes)
1. **Create the repo:** click **Use this template** on GitHub (or `gh repo create my-project --private --template aschollwoeck/ai-project-template`), then clone it.
2. **Write the why:** your initial idea, users, goals (`G-01`…) and non-goals in [docs/VISION.md](docs/VISION.md), and the first features in [docs/ROADMAP.md](docs/ROADMAP.md).
3. **Fill in the facts:** section 2 of [AGENTS.md](AGENTS.md) (stack, build/test commands), the commented commands in [scripts/check.sh](scripts/check.sh) (incl. the API reference step), the *Repo layout* in `docs/ARCHITECTURE.md` if your stack doesn't use `src/` + `tests/`, the choice in [docs/api/README.md](docs/api/README.md), and as much of [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) as you already know (external systems, tool stack); the planner completes the rest with the first plan. Run `./scripts/check.sh` once; it must print `GATE: PASS`.
4. **Create the holdout store:** move [setup/holdout-scenarios/](setup/holdout-scenarios/README.md) OUT of this repo, to a separate private repo or a sibling folder named `<project>-scenarios`. Set `HOLDOUT_DIR` for the scenario-judge. Builders must never see scenarios.
5. **Project instructions:** paste [setup/PROJECT_INSTRUCTIONS.md](setup/PROJECT_INSTRUCTIONS.md) into the claude.ai project's instructions and fill in the `<...>` placeholders.
6. **Clean up:** delete the `setup/` folder and replace this README. Commit.
7. **First feature:** `./scripts/new-feature.sh <slug>`, then "use the spec-writer agent on specs/<slug>". Answer its questions, then approve the spec yourself.

## What's inside
```
AGENTS.md                ← canonical rules for every agent
CLAUDE.md                ← imports AGENTS.md + Claude Code specifics
.claude/settings.json    ← guard rails (no edits to the gate, no reading holdout/.env, no push)
.claude/agents/          ← spec-writer, planner, worker, doc-writer, verifier, scenario-judge, spec-doctor
specs/_templates/        ← spec.md (what/why), plan.md (how), tasks.md (checkable tasks)
scripts/check.sh         ← definition-of-done gate (fill in your commands)
scripts/new-feature.sh   ← creates specs/<feature>/ from templates
scripts/roadmap.sh       ← roadmap with live status from specs and tasks
scripts/worktree.sh      ← worktree per task for tools without built-in isolation
src/                     ← product code (default; binding list in docs/ARCHITECTURE.md "Repo layout")
tests/                   ← unit / integration / e2e tests, tests/fakes/ for test doubles
CHANGELOG.md             ← user-facing changes (Keep a Changelog)
docs/VISION.md           ← product why: problem, users, goals G-xx, non-goals, initial idea
docs/ROADMAP.md          ← Now / Next / Later, milestones; live status via scripts/roadmap.sh
docs/ARCHITECTURE.md     ← whole system on one page: context, components, tool stack, contracts
docs/                    ← PROGRESS, DECISIONS, user/ guide, api/ reference
setup/                   ← one-time setup material; remove after step 6
```

## The loop, as prompts
| Step | Say to Claude Code |
|---|---|
| Frame | Update `docs/VISION.md` / `docs/ROADMAP.md`; `./scripts/roadmap.sh` shows where things stand |
| Spec | "spec-writer: draft specs/<slug>/spec.md for the roadmap item …" |
| Approve | Read it, set `Status: approved` |
| Plan | "planner: plan specs/<slug>" → review, approve |
| Build | "Run worker agents in parallel for T02, T03, T04 of specs/<slug>" |
| Docs | "doc-writer: do the docs task of specs/<slug>"; anytime: "doc-writer: review docs/" |
| Verify | "verifier: check task/<slug>-T02" (repeat per task) |
| Merge | Merge passing branches one at a time, gate green after each |
| Validate | "scenario-judge: run holdout scenarios on main" (from a session started in the scenarios folder) |
| Learn | "spec-doctor: here is the failure …" → approve spec change → re-plan → rebuild |

## Design choices
- **Three layers** (spec/plan/tasks), from GitHub Spec Kit: keeps "what" stable while "how" changes.
- **Executable definition of done:** `scripts/check.sh` decides acceptance, not the agent's opinion.
- **Holdout scenarios** (StrongDM's approach): tests the builders see can be gamed; scenarios they can't see measure real satisfaction.
- **Planner / worker / verifier hierarchy:** workers do one task each in their own worktree; parallel tasks never share files.
- **Docs ship with the code:** `check.sh` fails when code changes without a CHANGELOG entry, a user page points to no spec, or a relative link is broken.
- **Vision → roadmap → spec:** the initial idea and goals live in `docs/VISION.md`, the order in `docs/ROADMAP.md`. `check.sh` fails when a spec in review/approved names no existing, active goal, or a spec folder is missing from the roadmap. The roadmap has no status column; `scripts/roadmap.sh` derives it, so it can't drift.
- **Docs have an owner:** `doc-writer` writes user docs from the spec and the observed behaviour in a per-feature docs task, and reviews docs on request.
- **One architecture map:** `docs/ARCHITECTURE.md` shows the whole system and tool stack. Every plan declares its *Architecture impact*; `check.sh` fails when an approved plan with changes is missing from the overview, or when a dependency manifest changes without an overview update.
- **Fix the spec, not the code:** otherwise spec and code drift and the spec stops being useful for regeneration.

## Open assumptions
- Claude Code is the main agent tool, GitHub the host. Models: opus for spec/plan/verify/judge, sonnet for workers and doc-writer (change `model:` in the agent files).
- The human approves specs and plans and merges to `main`. Workers never push.
- Default layout: product code in `src/`, tests in `tests/`. Change it in `docs/ARCHITECTURE.md` (*Repo layout*); `check.sh` reads it from there. The API reference is generated, not hand-written.
- No CI workflow is included yet; `check.sh` is stack-agnostic with placeholders.

## Maintaining the template
When a real project teaches you something (a better agent prompt, a new check), copy it back here and bump the version line above.
