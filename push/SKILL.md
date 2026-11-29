---
name: push
description: Commit the current changes in one go and push them right away. Invoking this is the authorization to push, so do not ask again. Same as the commit skill plus the push. Use this whenever the user says "push", "/push", "commit and push", "commita e dá push", "manda pro remoto", "sobe isso", or wants the work committed and pushed in one step.
allowed-tools: Bash(git:*)
---

# Push

Commit exactly as the `commit` skill does (`commit/SKILL.md`: one commit,
explicit paths, message in the repo's style), then push without asking.
If there is nothing to commit but the branch is ahead of its remote, just push.

```bash
git push                      # branch already tracks a remote
git push -u origin HEAD       # no upstream yet
git log --oneline -1 && git status -sb
```

## Rules

- Never `--force` or `--force-with-lease`. If the push is rejected because the
  remote moved, run `git pull --rebase` and push again. If the rebase
  conflicts, stop and tell the user.
- No remote configured: commit, say there is nothing to push to, stop.
- The diff mixes clearly unrelated work: same as commit, say so in one line
  and suggest atomic-commits before pushing anything.
