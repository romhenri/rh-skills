#!/usr/bin/env bash
# Symlink every skill in this repo into ~/.claude/skills/, and into ~/.agents/skills/ when Codex is installed.
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dests=("${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}")
command -v codex >/dev/null && dests+=("${CODEX_SKILLS_DIR:-$HOME/.agents/skills}")

for dest in "${dests[@]}"; do
  echo "== $dest"
  mkdir -p "$dest"
  for skill in "$repo"/*/SKILL.md; do
    name="$(basename "$(dirname "$skill")")"
    target="$dest/$name"
    if [[ -e "$target" && ! -L "$target" ]]; then
      echo "skip $name (real directory already at $target)" >&2
      continue
    fi
    ln -sfn "$repo/$name" "$target"
    echo "linked $name"
  done
done
