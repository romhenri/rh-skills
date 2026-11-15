#!/usr/bin/env bash
# Dump one day's git work for the repo at <path>, or every repo below it.
# Usage: daily-review.sh [path] [YYYY-MM-DD]   (defaults: . and today)
set -uo pipefail

root="${1:-.}"
day="${2:-$(date +%F)}"
since="$day 00:00"
until="$day 23:59:59"

if git -C "$root" rev-parse --show-toplevel >/dev/null 2>&1; then
  repos=$(git -C "$root" rev-parse --show-toplevel)
else
  repos=$(find "$root" -maxdepth 4 -name node_modules -prune -o -type d -name .git -print -prune 2>/dev/null | sed 's|/\.git$||' | sort)
fi
[[ -z "$repos" ]] && { echo "no git repos under $root" >&2; exit 1; }

echo "DAY $day"
while IFS= read -r repo; do
  me=$(git -C "$repo" config user.email)
  # All branches, only my commits, oldest first so the story reads in order.
  log=$(git -C "$repo" log --all --reverse --author="$me" --since="$since" --until="$until" \
        --date=format:%H:%M --format='--- %h %ad %s%n%b' --stat=100 2>/dev/null)
  dirty=""
  # Uncommitted work only counts for today, and only files actually touched today.
  if [[ "$day" == "$(date +%F)" ]]; then
    dirty=$(git -C "$repo" status --short --untracked-files=all 2>/dev/null | while IFS= read -r line; do
      f="$repo/${line:3}"
      [[ "$f" != *.DS_Store && -e "$f" && -n "$(find "$f" -maxdepth 0 -newermt "$since" 2>/dev/null)" ]] && echo "$line"
    done)
  fi
  [[ -z "$log" && -z "$dirty" ]] && continue
  echo
  echo "=== ${repo/#$HOME/~} ($(git -C "$repo" symbolic-ref --short -q HEAD || echo detached))"
  [[ -n "$log" ]] && echo "$log"
  [[ -n "$dirty" ]] && { echo "--- uncommitted"; echo "$dirty"; }
done <<< "$repos"
