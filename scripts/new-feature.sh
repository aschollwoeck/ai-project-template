#!/usr/bin/env bash
# Usage: scripts/new-feature.sh <feature-slug>
set -euo pipefail
slug="${1:?usage: $0 <feature-slug>}"
dir="specs/$slug"
[ -e "$dir" ] && { echo "$dir exists"; exit 1; }
mkdir -p "$dir"
for f in spec plan tasks; do sed "s/<feature-slug>/$slug/g" "specs/_templates/$f.md" > "$dir/$f.md"; done
echo "Created $dir. Next: ask the spec-writer agent to fill in $dir/spec.md"
