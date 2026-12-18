# CLAUDE.md

@AGENTS.md

## Claude Code specifics

- Subagents live in `.claude/agents/`. Use them by name: "use the planner agent on specs/<feature>".
- `worker` runs with `isolation: worktree`, so every worker gets its own checkout and branch automatically.
- To run several workers in parallel, ask for them in one message, one per task id from `tasks.md`, only for tasks whose `Depends on` are merged and whose `Files` do not overlap.
- Before saying anything is done, run `./scripts/check.sh` and show the last lines of its output.
- Use plan mode for anything touching more than one task or the spec itself.
- Keep this file and AGENTS.md under ~200 lines. Move detail into `docs/`.
