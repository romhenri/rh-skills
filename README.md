# skills

My authored [Claude Code](https://docs.claude.com/en/docs/claude-code) skills. This repo is the source of truth; `~/.claude/skills/<name>` are symlinks into it, so edits here are live immediately.

## Skills

**ASCII**

- [ascii-architect](ascii-architect/SKILL.md): draws a system's architecture as a boxed ASCII diagram, the current repo or a proposed one.
- [decision-tree](decision-tree/SKILL.md): turns a decision or set of options into a boxed ASCII flowchart saved as Markdown.
- [flight-deck-ascii](flight-deck-ascii/SKILL.md): renders used/planned/limit data as a "Flight Deck" ASCII panel with three-tone gauges, capped at 72 columns.

**Markdown gen**

- [readme-md](readme-md/SKILL.md): writes a repo's README.md from my own template, filled in from what the project contains.
- [run-md](run-md/SKILL.md): writes RUN.md, a ≤20-line copy-pasteable setup/run cheat sheet.
- [md-track](md-track/SKILL.md): finds Markdown docs that have fallen behind the code, then repairs them against the diff.

**Review**

- [assignment-checker](assignment-checker/SKILL.md): checks a finished document/code against the brief that assigned it, item by item.
- [apply-pr-feedback](apply-pr-feedback/SKILL.md): fetches a PR's review comments (work account), recommends per finding, fixes the accepted ones one commit each, pushes on confirmation.

**Testing**

- [seed-test-scenario](seed-test-scenario/SKILL.md): creates minimal tagged test data in the local or staging DB, returns credentials, a short test script, and a cleanup offer.

**Git Ops**

- [atomic-commits](atomic-commits/SKILL.md): splits a pile of uncommitted changes into clean, atomic commits in a sensible order.
- [atomic-prs](atomic-prs/SKILL.md): splits a branch that mixes features into one PR per feature, each holding exactly that feature's commits.
- [gitignore](gitignore/SKILL.md): writes a .gitignore from what the repo actually contains, and untracks what slipped in.
- [git-changes](git-changes/SKILL.md): builds a table of changed files with a pt-BR explanation of what was changed in each.
- [git-status](git-status/SKILL.md): shows every file changed since the last commit with +/- lines, and marks which ones Claude edited.
- [git-track](git-track/SKILL.md): scans every repo under ~/Dev, ~/CDev, ~/DDev, ~/GameDev, ~/ADev and ~/ODev for uncommitted changes and unpushed commits.
- [github-graph](github-graph/SKILL.md): draws the last semester of the GitHub contribution graph in ASCII in the terminal, with total, streak and best day.
- [github-desc](github-desc/SKILL.md): generates 5 GitHub "About" descriptions from the repo, applies the pick with `gh repo edit`.

**Writing**

- [enrich](enrich/SKILL.md): enriches an existing text by filling gaps, sharpening vague passages and explaining terms, while keeping its structure and voice.
- [fill](fill/SKILL.md): fills the [...] requests and placeholders in a text, asking the user when it lacks the facts, and never leaves brackets behind.
- [english](english/SKILL.md): translates a text into natural English and returns only the translation.
- [soft-improve](soft-improve/SKILL.md): light copyedit that fixes grammar, spelling and punctuation, with no rewriting or restructuring.

# How to use

`install.sh` symlinks all skills into `~/.claude/skills/`. You can also symlink individual skills into that directory, or copy them there.

`softlink.sh` symlinks all skills into `~/.claude/skills/` but does not overwrite existing ones, so you can keep your own edits in place.

`verify.sh` checks that all skills are symlinked into `~/.claude/skills/` and that they are up to date with this repo.