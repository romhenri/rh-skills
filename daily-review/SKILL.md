---
name: daily-review
description: Review what was done today (or on a named day) in the current repo, or in every git repo under the current folder, and report it top-down, TL;DR first, then short bullets per project. Reads that day's commits on all branches plus today's uncommitted edits. Ends by offering to turn the review into an artifact slide deck, without making it. Use this whenever the user asks for a daily review, "what did I do today", "o que eu fiz hoje", "resumo do dia", a standup summary, an end-of-day report, "what got done yesterday", or invokes daily-review by name. For a whole week, that is week-review.
allowed-tools: Bash(git:*), Bash(find:*)
---

# daily-review

## Run

```sh
~/.claude/skills/daily-review/scripts/daily-review.sh                  # cwd, today
~/.claude/skills/daily-review/scripts/daily-review.sh <path> <YYYY-MM-DD>
```

If the cwd is inside a repo, that repo is reviewed; otherwise every repo up to 4
levels below it. Pass a date when the user names a day ("yesterday", "sexta").
Output, per repo with activity: the user's own commits that day on all branches,
oldest first, with time, message, body and `--stat`; for today only, uncommitted
files touched today. Read-only.

No output means no activity: say so in one line and stop.

## Report

Top-down: the reader should get the day from the first line and only read on for
detail.

1. **TL;DR**: one or two sentences, what the day amounted to. Lead with outcomes
   ("shipped X, started Y"), not activity ("made 7 commits").
2. **Per project**, busiest first: a bold project name, then 2 to 5 bullets. Each
   bullet is a result, grouped by theme, not one bullet per commit. Fold small
   chores (readme lines, typos) into one bullet or drop them.
3. **In progress**: uncommitted work, one line per project, saying what it looks
   like it's for. Flag secrets showing up untracked (`.env`, keys) in one line.

Keep it short: bullets under ~15 words, no file lists unless a file is the point.
Write in the user's language.

## End

Close with a single line offering to turn this into an artifact slide deck.
Only offer; build it if the user says yes.
