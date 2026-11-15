---
name: week-review
description: Review what was done over the last 7 days (or since a named date) in the current repo, or in every git repo under the current folder, and report it top-down, TL;DR first, then the week's main threads per project. Reads the user's commits on all branches plus uncommitted edits made during the week. Ends by offering to turn the review into an artifact slide deck, without making it. Use this whenever the user asks for a week review, weekly report, "what did I do this week", "o que eu fiz essa semana", "resumo da semana", a weekly standup or retro summary, "what got done since Monday", or invokes week-review by name. For a single day, that is daily-review; for a 15-day sprint with slides, sprint-review.
allowed-tools: Bash(git:*), Bash(find:*)
---

# week-review

## Run

```sh
~/.claude/skills/week-review/scripts/week-review.sh                     # cwd, last 7 days
~/.claude/skills/week-review/scripts/week-review.sh <path> <YYYY-MM-DD> # since that date
```

If the cwd is inside a repo, that repo is reviewed; otherwise every repo up to 4
levels below it. Pass a start date when the user names one ("since Monday",
"desde dia 3"). The window always ends today.
Output, per repo with activity: the user's own commits in the window on all
branches, oldest first, with weekday, time, message, body and `--stat`; then
uncommitted files touched during the window. Read-only.

No output means no activity: say so in one line and stop.

## Report

Top-down: the reader should get the week from the first line and only read on for
detail. A week is about threads, not commits, so zoom out further than a daily.

1. **TL;DR**: two or three sentences, what the week amounted to. Lead with outcomes
   ("shipped X, started Y, Z is half done"), not activity counts.
2. **Per project**, most effort first: a bold project name with the days it saw
   work (e.g. *Tue to Wed*), then 2 to 5 bullets, each a thread of the week
   (a feature landed, a refactor, a new project started). Fold chores into one
   bullet or drop them.
3. **In progress**: uncommitted work, one line per project, saying what it looks
   like it's for. Flag secrets showing up untracked (`.env`, keys) in one line.
4. **Rhythm**, one line: which days were active and where most of the work went.

Keep it short: bullets under ~15 words, no file lists unless a file is the point.
Write in the user's language.

## End

Close with a single line offering to turn this into an artifact slide deck.
Only offer; build it if the user says yes.
