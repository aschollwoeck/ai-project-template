# Holdout scenarios (keep OUTSIDE the product repo)

These are end-to-end user stories that judge whether the software really satisfies users.
Builder agents (spec-writer, planner, worker, verifier) must never see them, otherwise they get optimised for, like a leaked exam.

## Where to keep them
- Recommended: a separate private repo or folder next to the project, e.g. `../<project>-scenarios/`.
- Point the scenario-judge at it with the env var `HOLDOUT_DIR`.
- ASSUMPTION: you run builders in worktrees of the product repo only, so they cannot reach this folder by accident. For extra safety the template's `.claude/settings.json` denies reads of `../*-scenarios/**` (adjust the pattern if you name it differently; the scenario-judge needs its own session or an allow rule).

## Layout
```
<project>-scenarios/
  README.md          (this file)
  S-001-<slug>.md    one scenario per file, from _templates/scenario.md
  fixtures/          test data, recorded responses, clone configs
  runs/              reports written by scenario-judge
```

## Writing good scenarios
- Written by a human (or a separate, isolated session that only sees the spec, never the code).
- Describe what a satisfied user would observe, not implementation details.
- Prefer real, anonymised cases (e.g. real orders with their known correct outcome).
- Cover the nasty cases: partial failures, retries, odd data, permissions, concurrency.
- Aim for a satisfaction rate, not 100% on day one. Track it per run.
