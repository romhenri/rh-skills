---
name: commit
description: Commit the current changes in one go, with a message in the repo's own style. The quick, no-ceremony version of atomic-commits, for small or obviously related changes. Use this whenever the user says "commit", "/commit", "commita", "faz o commit", "commit this", "save this to git", or just wants the work committed without splitting it up. If the diff clearly mixes unrelated work, mention atomic-commits instead of bundling it.
allowed-tools: Bash(git:*)
---

# Commit

One commit, no plan to approve, no splitting.

## Steps

```bash
git status
git diff HEAD           # staged and unstaged together
git log --oneline -15   # the house style
```

1. If something is already staged, commit only that. Otherwise stage the
   changed and new files by explicit path, never `git add -A` or `git add .`.
   Leave out anything that looks like a secret (`.env`, credentials) or build
   junk, and say so.
2. Write one subject line in the style the log uses (prefixes, mood, case).
   No log or a mixed one: conventional commits, `<type>(<scope>): <description>`,
   imperative, lowercase, no trailing period. No body unless the why is not
   obvious from the diff.
3. Commit and show the result:

```bash
git commit -m "<subject>"
git log --oneline -1
```

Do not push unless asked.

## When to stop

If the diff holds clearly unrelated changes (a fix plus an unrelated feature),
say so in one line and suggest atomic-commits, then commit as one if the user
still wants it. Nothing to commit: say so and stop.
