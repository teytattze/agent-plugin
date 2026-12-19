#!/usr/bin/env bash
# Print where work stands in this repo: git, PRs, `.context/`, and the other
# worktrees. Read-only: changes no files, refs, or PRs, and doesn't fetch.
#
#   status.sh   run from anywhere in the checkout

set -uo pipefail

root=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not a git repository: $PWD"; exit 0; }
cd "$root" || exit 1

base=$(git symbolic-ref -q --short refs/remotes/origin/HEAD)
if [ -z "$base" ]; then
  for b in origin/main origin/master main master; do
    git rev-parse -q --verify "$b^{commit}" >/dev/null && { base=$b; break; }
  done
fi

# The first line after a heading that isn't blank.
under() { awk -v h="$2" '$0 == h {on=1; next} on && /^## / {exit} on && NF {print; exit}' "$1"; }

checkout() { # <path>
  local branch dirty ahead=
  branch=$(git -C "$1" branch --show-current)
  dirty=$(git -C "$1" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  [ -n "$base" ] && ahead=", $(git -C "$1" rev-list --count "$base..HEAD" 2>/dev/null || echo '?') commits not in $base"
  echo "branch: ${branch:-(detached)}$ahead, $dirty uncommitted files, last commit $(git -C "$1" log -1 --format='%cs %s' 2>/dev/null || echo none)"
}

context() { # <path>
  local c=$1/.context f d s
  [ -d "$c" ] || return 0
  for f in "$c"/sessions/*.md; do
    [ -f "$f" ] || continue
    echo "session: $f"
    grep -E -m2 '^(updated|branch):' "$f" | sed 's/^/  /'
    echo "  next step: $(under "$f" '## Next step')"
  done
  for d in "$c"/plans/*/; do
    [ -d "$d" ] || continue
    echo "plan: ${d%/}"
    for f in "$d"technical-*.md; do
      [ -f "$f" ] || continue
      if grep -q '^remote:' "$f"; then s="published, status on its page: $(sed -n 's/^remote: *//p' "$f" | head -1)"
      else s=$(sed -n 's/.*status: *\([a-z]*\).*/\1/p' "$f" | head -1); fi
      echo "  $(basename "$f" .md): ${s:-no status}"
    done
  done
}

echo "## This checkout"
echo "path: $root"
checkout "$root"
for op in rebase-merge rebase-apply MERGE_HEAD CHERRY_PICK_HEAD REVERT_HEAD BISECT_LOG; do
  [ -e "$(git rev-parse --git-path "$op")" ] && echo "unfinished git operation: $op"
done
git status --short | head -20
upstream=$(git rev-parse -q --abbrev-ref '@{upstream}' 2>/dev/null) &&
  echo "upstream $upstream: $(git rev-list --count '@{upstream}..HEAD') to push, $(git rev-list --count 'HEAD..@{upstream}') to pull"
[ -n "$base" ] && git log --format='  %h %s' -10 "$base..HEAD"

echo
echo "## PRs"
prs= # one line each: #<number> <state> <head> -> <base>: <title>
pr_detail() { # <number>
  gh pr view "$1" --json url,state,isDraft,reviewDecision,mergeable,baseRefName,statusCheckRollup --jq '
    "\(.url) \(.state)\(if .isDraft then " draft" else "" end) into \(.baseRefName), review: \(.reviewDecision | if . == "" or . == null then "none required" else . end), \(.mergeable), checks: \([.statusCheckRollup[] | (.conclusion // "") as $c | if $c != "" then $c else (.state // .status) end] | group_by(.) | map("\(length) \(.[0])") | join(", ") | if . == "" then "none" else . end)"' 2>/dev/null || echo "#$1, details unknown"
}
if [ -z "$(git remote)" ]; then echo "none: no git remote"
elif ! command -v gh >/dev/null; then echo "unknown: gh isn't installed"
elif ! out=$(gh pr list --state all --limit 100 --json number,title,state,headRefName,baseRefName \
    --jq '.[] | "#\(.number) \(.state) \(.headRefName) -> \(.baseRefName): \(.title)"' 2>&1); then
  echo "unknown: $(echo "$out" | head -1)"
else
  prs=$out
  branch=$(git branch --show-current)
  mine=$(echo "$prs" | awk -v b="$branch" 'b != "" && $3 == b {print; exit}')
  if [ -n "$mine" ]; then
    n=${mine%% *}
    echo "this branch: $(pr_detail "${n#\#}")"
    parent=$(echo "$prs" | awk -v b="$(echo "$mine" | awk '{sub(/:$/, "", $5); print $5}')" '$2 == "OPEN" && $3 == b {print substr($1, 2); exit}')
    [ -n "$parent" ] && echo "stacked on: $(pr_detail "$parent")"
  else echo "this branch: none"; fi
  echo "open:"
  echo "$prs" | awk '$2 == "OPEN" {print "  " $0; n++} END {if (!n) print "  none"}'
  echo "recently merged or closed:"
  echo "$prs" | awk 'NF && $2 != "OPEN" && n < 15 {print "  " $0; n++} END {if (!n) print "  none"}'
fi

echo
echo "## Context"
if [ -f .context/index.md ]; then
  at=$(sed -n 's/^commit: *//p' .context/index.md | head -1)
  if changed=$(git diff --name-only "$at" -- 2>/dev/null); then
    echo "map: $(printf '%s' "$changed" | grep -c '') files changed since it was made"
  else echo "map: made at a commit git doesn't know"; fi
else echo "map: none"; fi
context "$root"

echo
echo "## Other worktrees"
others=$(git worktree list --porcelain | sed -n 's/^worktree //p' | grep -vxF "$root")
[ -n "$others" ] || echo none
echo "$others" | while IFS= read -r w; do
  [ -n "$w" ] && [ -d "$w" ] || continue
  echo "- $w"
  {
    checkout "$w"
    git -C "$w" status --short | head -5
    b=$(git -C "$w" branch --show-current)
    echo "$prs" | awk -v b="$b" 'b != "" && $3 == b {print "PR: " $1 " " $2; exit}'
    context "$w"
  } | sed 's/^/  /'
done
