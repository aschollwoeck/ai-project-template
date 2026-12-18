#!/usr/bin/env bash
# Definition-of-done gate. Exit 0 = done. Agents must not edit this file unless their task says so.
# ASSUMPTION: fill in the real commands for your stack; examples are commented out.
set -euo pipefail
cd "$(dirname "$0")/.."

step() { printf '\n== %s ==\n' "$1"; }

step "format check"
# npm run format:check        | ruff format --check .      | dotnet format --verify-no-changes

step "lint"
# npm run lint                | ruff check .               | cargo clippy -- -D warnings

step "typecheck"
# npx tsc --noEmit            | mypy .                     |

step "unit + integration tests"
# npm test -- --ci            | pytest -q                  | cargo test | dotnet test

step "spec hygiene"
# every approved spec must have no open questions left
fail=0
for f in specs/*/spec.md; do
  [ -e "$f" ] || continue
  if grep -q '^- Status: approved' "$f" && awk '/^## 12. Open questions/{s=1;next} /^## /{s=0} s && /^[0-9]+\./' "$f" | grep -q .; then
    echo "Open questions left in approved spec: $f"; fail=1
  fi
done

step "vision and roadmap"
for d in docs/VISION.md docs/ROADMAP.md; do [ -f "$d" ] || { echo "$d is missing"; fail=1; }; done
for f in specs/*/spec.md; do
  [ -e "$f" ] || continue
  dir=$(dirname "$f")
  [ "$dir" = "specs/_templates" ] && continue
  # every spec folder is on the roadmap
  grep -qF "$dir/spec.md" docs/ROADMAP.md 2>/dev/null || { echo "$f is not listed in docs/ROADMAP.md"; fail=1; }
  # specs in review or approved trace to existing, active vision goals
  grep -qE '^- Status: (review|approved)' "$f" || continue
  goals=$(grep -m1 -E '^- Vision goals:' "$f" | grep -v '<' | grep -oE 'G-[0-9]+' || true)
  if [ -z "$goals" ]; then echo "$f: no vision goal (G-xx) in the 'Vision goals:' line"; fail=1; continue; fi
  for g in $goals; do
    row=$(grep -E "^\| *$g *\|" docs/VISION.md 2>/dev/null || true)
    if [ -z "$row" ]; then echo "$f: vision goal $g not found in docs/VISION.md"; fail=1
    elif printf '%s' "$row" | grep -qi '(retired)'; then echo "$f: vision goal $g is retired"; fail=1; fi
  done
done
# every spec named on the roadmap exists
for ref in $(grep -oE 'specs/[A-Za-z0-9._-]+/spec\.md' docs/ROADMAP.md 2>/dev/null | sort -u); do
  [ -e "$ref" ] || { echo "docs/ROADMAP.md names $ref, which does not exist"; fail=1; }
done

step "no test weakening markers added (vs main)"
if git rev-parse --verify -q main >/dev/null; then
  if git diff main...HEAD -U0 -- . ':!scripts/check.sh' | grep -E '^\+.*(\.skip\(|@pytest\.mark\.skip|xfail|@ts-ignore|eslint-disable|# noqa|\[Ignore\]|#\[ignore\])' ; then
    echo "Test-weakening markers added. Justify in the task or remove."; fail=1
  fi
fi

step "repo layout"
# Folders come from the "Repo layout" section of docs/ARCHITECTURE.md (defaults: src/ for code, tests/ for tests).
layout_paths() { grep -m1 -E "^- $1:" docs/ARCHITECTURE.md 2>/dev/null | grep -oE '`[^`]+/`' | tr -d '`' | sed 's#/$##' || true; }
CODE_PATHS=($(layout_paths 'Code paths'))
TEST_PATHS=($(layout_paths 'Test paths'))
OTHER_PATHS=($(layout_paths 'Other paths'))
[ ${#CODE_PATHS[@]} -gt 0 ] || { echo "docs/ARCHITECTURE.md: no '- Code paths:' line in Repo layout"; fail=1; CODE_PATHS=(src); }
allowed_top=$(printf '%s\n' "${CODE_PATHS[@]}" "${TEST_PATHS[@]}" "${OTHER_PATHS[@]}" | cut -d/ -f1 | sort -u)
for p in "${CODE_PATHS[@]}" "${TEST_PATHS[@]}"; do [ -d "$p" ] || { echo "Layout path $p/ does not exist"; fail=1; }; done
for top in $(git ls-files --cached --others --exclude-standard 2>/dev/null | grep / | cut -d/ -f1 | sort -u); do
  printf '%s\n' "$allowed_top" | grep -qx "$top" || { echo "Top-level folder $top/ is not in the Repo layout of docs/ARCHITECTURE.md (code belongs in: ${CODE_PATHS[*]})"; fail=1; }
done

step "docs in step with code"
SRC_PATHS=("${CODE_PATHS[@]}")
if git rev-parse --verify -q main >/dev/null && [ "$(git rev-parse HEAD)" != "$(git rev-parse main)" ]; then
  changed=$(git diff --name-only main...HEAD)
  src_changed=$(printf '%s\n' "$changed" | grep -E "^($(IFS='|'; echo "${SRC_PATHS[*]}"))/" || true)
  if [ -n "$src_changed" ] && ! printf '%s\n' "$changed" | grep -qx 'CHANGELOG.md' \
     && ! git log main..HEAD --format=%B | grep -qi 'changelog: none'; then
    echo "Product code changed but CHANGELOG.md not updated. Add an Unreleased entry, or put 'changelog: none' in a commit message for internal-only changes."; fail=1
  fi
fi
# every user-docs page must point to an existing spec
for f in docs/user/*.md; do
  [ -e "$f" ] || continue
  case "$f" in */README.md|*/_template.md) continue;; esac
  ref=$(grep -oE 'specs/[A-Za-z0-9._-]+/spec\.md' "$f" | head -1 || true)
  if [ -z "$ref" ] || [ ! -e "$ref" ]; then echo "$f: missing or broken 'Documents: specs/<feature>/spec.md' line"; fail=1; fi
done
# relative links in markdown docs must resolve
while IFS= read -r md; do
  dir=$(dirname "$md")
  grep -oE '\]\([^)#: ]+(#[^)]*)?\)' "$md" | sed -E 's/^\]\(([^)#]+).*/\1/' | grep -v '[<>]' | while IFS= read -r link; do
    [ -e "$dir/$link" ] || echo "BROKEN_LINK $md -> $link"
  done
done < <(find docs specs -name '*.md' -not -path '*/_templates/*' 2>/dev/null; ls *.md 2>/dev/null) > /tmp/check_links.$$ || true
if grep -q BROKEN_LINK /tmp/check_links.$$; then sed 's/^BROKEN_LINK /Broken link: /' /tmp/check_links.$$; fail=1; fi
rm -f /tmp/check_links.$$

step "architecture overview in step"
if [ ! -f docs/ARCHITECTURE.md ]; then echo "docs/ARCHITECTURE.md is missing"; fail=1; fi
# every approved plan declares its architecture impact; plans with changes must be listed in the overview
for p in specs/*/plan.md; do
  [ -e "$p" ] || continue
  grep -q '^- Status: approved' "$p" || continue
  feature=$(basename "$(dirname "$p")")
  impact=$(grep -m1 -E '^- Impact:' "$p" | sed -E 's/^- Impact:[[:space:]]*//; s/[[:space:]]*<!--.*//; s/[[:space:]]+$//' || true)
  case "$impact" in
    none) ;;
    changes) grep -q "specs/$feature" docs/ARCHITECTURE.md 2>/dev/null \
               || { echo "$p: architecture impact 'changes' but specs/$feature is not in docs/ARCHITECTURE.md change history"; fail=1; } ;;
    *) echo "$p: '- Impact:' line must be exactly 'none' or 'changes' (found: '${impact}')"; fail=1 ;;
  esac
done
# ASSUMPTION: these files signal a tool-stack change. Adjust per project.
MANIFESTS='(^|/)(package\.json|pyproject\.toml|requirements[^/]*\.txt|go\.mod|Cargo\.toml|pom\.xml|build\.gradle(\.kts)?|[^/]+\.csproj|Gemfile|composer\.json|Dockerfile|docker-compose[^/]*\.ya?ml)$'
if git rev-parse --verify -q main >/dev/null && [ "$(git rev-parse HEAD)" != "$(git rev-parse main)" ]; then
  changed=$(git diff --name-only main...HEAD)
  if printf '%s\n' "$changed" | grep -qE "$MANIFESTS" && ! printf '%s\n' "$changed" | grep -qx 'docs/ARCHITECTURE.md' \
     && ! git log main..HEAD --format=%B | grep -qi 'architecture: none'; then
    echo "Dependency/build manifest changed but docs/ARCHITECTURE.md not updated. Update the tool stack, or put 'architecture: none' in a commit message (e.g. a patch version bump)."; fail=1
  fi
fi

step "api reference up to date"
# Regenerate and fail if anything changed, e.g.:
# npm run docs:api && git diff --exit-code -- docs/api/
# python -m pdoc -o docs/api mypkg && git diff --exit-code -- docs/api/

[ "$fail" -eq 0 ] && echo -e "\nGATE: PASS" || { echo -e "\nGATE: FAIL"; exit 1; }
