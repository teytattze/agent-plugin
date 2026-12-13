#!/usr/bin/env bash
# Gives each parallel task its own checkout, without committing to the user's branch.
# Run from the checkout the tasks belong to. It can be a worktree itself.
#
#   task-worktree.sh start <name>    print the path of a new worktree holding the current
#                                    files, uncommitted and untracked ones included
#   task-worktree.sh collect <path>  apply the worktree's changes to this checkout;
#                                    exits 1 and changes nothing if they don't apply
#   task-worktree.sh remove <path>   delete the worktree
#   task-worktree.sh list            print this checkout's task worktrees, each with how many
#                                    files it changed, and any whose checkout is gone
#
# Worktrees go in .claude/worktrees/ of the main checkout, as <this checkout>-<name>.
set -euo pipefail

usage() { sed -n '5,12p' "$0" | cut -c3- >&2; exit 2; }
fail() { echo "$2" >&2; exit "$1"; }

root=$(git rev-parse --show-toplevel)

# Each task worktree's private git dir holds task-base (the commit it started from) and
# task-origin (the checkout it belongs to). They also prove that this script made it.
private_dir() { git -C "$1" rev-parse --absolute-git-dir; }

# Sets path, base, and origin.
open_task() {
  local dir
  path=$(cd "$1" 2>/dev/null && pwd -P) || fail 2 "no such worktree: $1"
  dir=$(private_dir "$path") || exit 2
  [ -f "$dir/task-base" ] && [ -f "$dir/task-origin" ] || fail 2 "not a task worktree: $1"
  base=$(cat "$dir/task-base")
  origin=$(cat "$dir/task-origin")
}

start() {
  local name=$1 main parent path exclude tmp tree base dir
  case $name in '' | .* | *[!A-Za-z0-9._-]*) fail 2 "use letters, digits, dots, dashes, and underscores: $name" ;; esac
  main=$(git worktree list --porcelain | sed -n '1s/^worktree //p')
  [ -e "$main/.git" ] || main=$root
  parent="$main/.claude/worktrees"
  path="$parent/$(basename "$root")-$name"
  [ ! -e "$path" ] || fail 1 "already exists, see list: $path"

  # Without this, git add -A in the main checkout would stage the worktrees.
  if ! git -C "$main" check-ignore -q .claude/worktrees/task; then
    exclude=$(git rev-parse --git-path info/exclude)
    mkdir -p "$(dirname "$exclude")"
    echo ".claude/worktrees/" >> "$exclude"
  fi

  # A throwaway index, so the user's staged changes stay as they are.
  tmp=$(mktemp -d "${TMPDIR:-/tmp}/task-index-XXXXXX")
  export GIT_INDEX_FILE="$tmp/index"
  git read-tree HEAD
  git add -A
  tree=$(git write-tree)
  unset GIT_INDEX_FILE
  rm -rf "$tmp"
  base=$(GIT_AUTHOR_NAME=task GIT_AUTHOR_EMAIL=task@localhost \
    GIT_COMMITTER_NAME=task GIT_COMMITTER_EMAIL=task@localhost \
    git commit-tree "$tree" -p HEAD -m "task base")

  mkdir -p "$parent"
  git worktree add --quiet --detach "$path" "$base" >&2
  dir=$(private_dir "$path")
  echo "$base" > "$dir/task-base"
  echo "$root" > "$dir/task-origin"
  # .context/ is kept out of git, so a new worktree doesn't have it.
  if [ -d .context ] && [ ! -e "$path/.context" ]; then ln -s "$root/.context" "$path/.context"; fi
  echo "$path"
}

collect() {
  open_task "$1"
  [ "$origin" = "$root" ] || fail 2 "belongs to $origin, not $root: $path"
  patch=$(mktemp "${TMPDIR:-/tmp}/task-patch-XXXXXX")
  trap 'rm -f "$patch"' EXIT
  git -C "$path" add -A
  if [ -L "$path/.context" ]; then git -C "$path" rm --quiet --cached --ignore-unmatch .context; fi
  git -C "$path" diff --cached --binary "$base" > "$patch"
  if [ ! -s "$patch" ]; then echo "no changes in $path"; return; fi
  git apply --check "$patch" || fail 1 "doesn't apply: $path"
  git apply "$patch"
  git apply --numstat "$patch" | cut -f3
}

remove() {
  open_task "$1"
  [ "$origin" = "$root" ] || [ ! -e "$origin" ] || fail 2 "belongs to $origin, not $root: $path"
  git worktree remove --force "$path"
}

list() {
  local worktree dir count note
  git worktree list --porcelain | sed -n 's/^worktree //p' | while IFS= read -r worktree; do
    [ -d "$worktree" ] || continue
    dir=$(private_dir "$worktree" 2>/dev/null) || continue
    [ -f "$dir/task-base" ] && [ -f "$dir/task-origin" ] || continue
    open_task "$worktree"
    note=""
    if [ "$origin" != "$root" ]; then
      [ ! -e "$origin" ] || continue
      note=", its checkout is gone: $origin"
    fi
    count=$({ git -C "$path" diff --name-only "$base"; git -C "$path" ls-files --others --exclude-standard; } |
      sed '/^\.context$/d' | sort -u | wc -l | tr -d ' ')
    echo "$path (files changed: $count$note)"
  done
}

case "${1:-}:$#" in
start:2) cd "$root"; start "$2" ;;
collect:2 | remove:2)
  target=$(cd "$2" 2>/dev/null && pwd -P) || fail 2 "no such worktree: $2"
  cd "$root"
  "$1" "$target"
  ;;
list:1) cd "$root"; list ;;
*) usage ;;
esac
