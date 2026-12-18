#!/usr/bin/env bash
# For agents/tools without built-in worktree isolation (Claude Code workers use isolation: worktree).
# Usage: scripts/worktree.sh <feature-slug> <task-id>    e.g. scripts/worktree.sh login T03
#        scripts/worktree.sh --clean <feature-slug> <task-id>
set -euo pipefail
if [ "${1:-}" = "--clean" ]; then shift; git worktree remove "../wt-$1-$2"; exit 0; fi
feature="${1:?feature}"; task="${2:?task id}"
branch="task/$feature-$task"; path="../wt-$feature-$task"
git fetch -q origin main 2>/dev/null || true
git worktree add -b "$branch" "$path" main
echo "Worktree: $path  Branch: $branch"
echo "Start the agent there with: 'Implement $task from specs/$feature/tasks.md following AGENTS.md'"
