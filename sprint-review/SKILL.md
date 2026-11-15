---
name: sprint-review
description: Review the last 15 days of work (or since a named date) in the current repo, or in every git repo under the current folder, report it top-down, TL;DR first, then build an artifact slide deck sized for a 20-minute sprint review meeting, automatically. Reads the user's commits on all branches plus uncommitted edits made during the sprint. Use this whenever the user asks for a sprint review, sprint report, sprint demo deck, "what did we ship this sprint", "resumo da sprint", "slides pra sprint review", a two-week or fortnight review, or invokes sprint-review by name. For a single day that is daily-review, for 7 days week-review.
allowed-tools: Bash(git:*), Bash(find:*), Bash(date:*)
---

# sprint-review

## Run

Same collector as week-review, with a 15-day window (14 days ago through today):

```sh
~/.claude/skills/week-review/scripts/week-review.sh . "$(date -v-14d +%F)"
~/.claude/skills/week-review/scripts/week-review.sh <path> <YYYY-MM-DD>   # custom sprint start
```

Ignore that the header says WEEK. If the cwd is inside a repo, that repo is
reviewed; otherwise every repo up to 4 levels below it. Pass a start date when the
user names the sprint start. Output, per repo: the user's commits in the window on
all branches, oldest first, with weekday, time, message, body and `--stat`; then
uncommitted files touched during the window. Read-only.

No output means no activity: say so in one line and stop, no deck.

## Report

Top-down, in chat, short, so the user can check it before the deck exists:

1. **TL;DR**: two or three sentences on what the sprint delivered. Outcomes first.
2. **Per project**, most effort first: bold name, active date range, 2 to 5
   bullets, each a thread (feature landed, refactor, new project). Fold chores.
3. **Carry-over**: uncommitted work and threads that look unfinished. Flag
   secrets showing up untracked (`.env`, keys) in one line.

Bullets under ~15 words. Write in the user's language.

## Deck

Build it right after the report, without asking: the deck is the point of this
skill. Use the Artifact tool: `action: "quickstart"` with `intent: "slides"`, then
follow what it returns (Slides type and design system). If no slide type is
offered, build a single-file HTML deck with arrow-key navigation via the
artifact-design skill. Only fall back to a .pptx (pptx skill) if the user asks for
a file.

A 20-minute review holds about 9 to 11 slides, roughly 2 minutes each, with time
left for questions. Outline:

1. **Title**: sprint dates, project(s), presenter.
2. **TL;DR**: the sprint in three outcomes.
3. **By the numbers**: commits, projects touched, active days. One glance, no
   chart unless it adds something.
4. **Highlights**, one slide per main project, up to 4: what shipped and why it
   matters to the audience, not to the codebase.
5. **Demo**: what to show live and in which order, one line each.
6. **Carry-over**: in progress, not done, and why.
7. **Risks and blockers**: only real ones seen in the work; skip the slide if none.
8. **Next sprint**: proposed focus, inferred from carry-over and open threads;
   mark it as a proposal.
9. **Questions**.

Each slide: a headline that states the point, 3 to 5 short bullets max. Put the
talk track and a time cue (e.g. "~2 min") in speaker notes when the type supports
notes. Use only facts from the git output; never invent metrics, users or
impact. Where the audience-facing "why it matters" isn't knowable from commits,
phrase it as what the change enables, or leave it for the presenter to fill.

## End

Give the deck link and one line with the slide count and estimated run time.
