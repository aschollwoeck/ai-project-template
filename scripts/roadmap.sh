#!/usr/bin/env bash
# Prints the roadmap with live status taken from each spec and its tasks. Read-only.
set -euo pipefail
cd "$(dirname "$0")/.."
section=""
printf '%-7s %-28s %-10s %-14s %s\n' "Section" "Spec" "Spec" "Tasks merged" "Feature"
while IFS= read -r line; do
  case "$line" in "## "*) section="${line#\#\# }"; continue;; esac
  ref=$(printf '%s' "$line" | grep -oE 'specs/[A-Za-z0-9._-]+/spec\.md' | head -1 || true)
  [ -n "$ref" ] || continue
  name=$(printf '%s' "$line" | awk -F'|' '{gsub(/^ +| +$/,"",$2); print $2}')
  dir=$(dirname "$ref")
  if [ -f "$ref" ]; then
    status=$(grep -m1 -E '^- Status:' "$ref" | sed -E 's/^- Status:[[:space:]]*//')
  else status="MISSING"; fi
  tasks="–"
  if [ -f "$dir/tasks.md" ]; then
    total=$(grep -cE '^### T[0-9]+' "$dir/tasks.md" || true)
    merged=$(grep -cE '\[[xX]\] merged' "$dir/tasks.md" || true)
    tasks="$merged/$total"
  fi
  printf '%-7s %-28s %-10s %-14s %s\n' "$section" "$dir" "$status" "$tasks" "$name"
done < docs/ROADMAP.md
