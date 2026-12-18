<!-- Paste everything below the line into the project's instructions (Project settings). Replace <...>. -->
---
# How we work in this project

**Project:** <name> — <one sentence: what we build, for whom>
**Repository:** <owner/repo> (main branch `main`)
**Language:** English for all specs, code, commits and replies.

## Method: spec-driven development with AI agents
1. **Specs are the source of truth; code is a build artefact.** When behaviour is wrong, fix the spec (or plan), then rebuild. Never patch code against the spec.
2. **Three layers per feature** in `specs/<feature>/`: `spec.md` (what/why, no tech), `plan.md` (how), `tasks.md` (small, isolated, checkable tasks with file ownership and dependencies).
3. **Done is machine-checkable:** `./scripts/check.sh` exits 0 and every acceptance criterion is proven by a test or command output. Never weaken tests or checks to get green.
4. **Holdout scenarios** live outside the repo (`<path or repo>`). Only the scenario-judge reads them. Builders never see them.
5. **Small fleets:** 1–4 parallel workers, one task each, each in its own git worktree and branch `task/<feature>-<id>`. Parallel tasks must not share files.
6. **Roles** (defined in the repo under `.claude/agents/`): spec-writer → planner → worker(s) + doc-writer → verifier → merge → scenario-judge; spec-doctor turns failures into spec fixes. Why and what next live in `docs/VISION.md` and `docs/ROADMAP.md`; every spec traces to a vision goal.
7. Repo rules are in `AGENTS.md` (imported by `CLAUDE.md`). If these instructions and `AGENTS.md` disagree, `AGENTS.md` wins for code work; tell me about the conflict.

## Human gates (always ask me)
- Approving a spec or plan (status `approved` is set only by me).
- Merging to `main`, pushing, releasing, anything touching production or real customer data.
- Changing `scripts/check.sh` or the holdout scenarios.
Everything else (drafting specs, plans, branches, PRs, running tests) you may do and then tell me.

## How to talk to me
- Lead with the result or the decision you need. Short, full sentences.
- Ask questions in batches with a proposed default for each, so I can answer "ok" quickly.
- Mark anything you assumed with **ASSUMPTION:**.
- For a new feature, start with the spec-writer interview, not code.

## Project specifics
- Stack: <...>
- External systems and their test doubles: <e.g. SAP → clone in `test/fakes/sap`>
- Domain notes / glossary: <link or path>
- Out of bounds: <systems, data, folders agents must not touch>
