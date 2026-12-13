#!/usr/bin/env bash
# Gives each parallel task its own checkout, without committing to the user's branch.
# Run from the main checkout.
#
#   task-worktree.sh start <name>    print the path of a new worktree holding the current
#                                    files, uncommitted and untracked ones included
#   task-worktree.sh collect <path>  apply the worktree's changes to the main checkout;
#                                    exits 1 and changes nothing if they don't apply
#   task-worktree.sh remove <path>   delete the worktree
set -euo pipefail

usage() { sed -n '5,10p' "$0" | cut -c3- >&2; exit 2; }
[ $# -eq 2 ] || usage

root=$(git rev-parse --show-toplevel)
cd "$root"

# The base commit is kept in the worktree's private git dir. Its presence also proves
# that this script made the worktree.
base_file() {
  local dir
  dir=$(git -C "$1" rev-parse --absolute-git-dir) || exit 2
  [ "$dir" != "$(git rev-parse --absolute-git-dir)" ] || { echo "not a task worktree: $1" >&2; exit 2; }
  echo "$dir/task-base"
}

require_task() {
  [ -f "$(base_file "$1")" ] || { echo "not a task worktree: $1" >&2; exit 2; }
}

case $1 in
start)
  tmp=$(mktemp -d "${TMPDIR:-/tmp}/task-XXXXXX")
  # A throwaway index, so the user's staged changes stay as they are.
  export GIT_INDEX_FILE="$tmp/index"
  git read-tree HEAD
  git add -A
  tree=$(git write-tree)
  unset GIT_INDEX_FILE
  rm -f "$tmp/index"
  base=$(GIT_AUTHOR_NAME=task GIT_AUTHOR_EMAIL=task@localhost \
    GIT_COMMITTER_NAME=task GIT_COMMITTER_EMAIL=task@localhost \
    git commit-tree "$tree" -p HEAD -m "task base")
  path="$tmp/$2"
  git worktree add --quiet --detach "$path" "$base" >&2
  echo "$base" > "$(base_file "$path")"
  # .context/ is kept out of git, so a new worktree doesn't have it.
  if [ -d .context ] && [ ! -e "$path/.context" ]; then ln -s "$root/.context" "$path/.context"; fi
  echo "$path"
  ;;
collect)
  require_task "$2"
  base=$(cat "$(base_file "$2")")
  patch=$(mktemp "${TMPDIR:-/tmp}/task-patch-XXXXXX")
  trap 'rm -f "$patch"' EXIT
  git -C "$2" add -A
  if [ -L "$2/.context" ]; then git -C "$2" rm --quiet --cached --ignore-unmatch .context; fi
  git -C "$2" diff --cached --binary "$base" > "$patch"
  if [ ! -s "$patch" ]; then echo "no changes in $2"; exit 0; fi
  git apply --check "$patch" || { echo "doesn't apply: $2" >&2; exit 1; }
  git apply "$patch"
  git apply --numstat "$patch" | cut -f3
  ;;
remove)
  require_task "$2"
  git worktree remove --force "$2"
  rmdir "$(dirname "$2")" 2>/dev/null || true
  ;;
*) usage ;;
esac
