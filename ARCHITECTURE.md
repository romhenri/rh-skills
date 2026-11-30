# Architecture

A repo of Claude Code skills, symlinked live into `~/.claude/skills/`. Script framing —
each box below is a file that does the linking/verifying; the skills themselves are
listed underneath rather than boxed, since all six relate to the link target the same
way and boxing them would just be the README table redrawn.

```
┌────────────┐    ┌─────────────────┐    ┌───────────┐
│ install.sh │    │ soft-install.sh │    │ verify.sh │
└────────────┘    └─────────────────┘    └───────────┘
       │                   │                   │
       └───────────────────┼───────────────────┘
                           ▼
                 ┌──────────────────┐
                 │ ~/.claude/skills │
                 └──────────────────┘
```

## The boxes

**`install.sh`** — non-interactive. Symlinks every `*/SKILL.md` directory in this repo
into `~/.claude/skills/`, skipping any name that's already a real (non-symlink)
directory there.

**`soft-install.sh`** — interactive picker (arrows/j/k, space, enter) over the same
skill list. Preselects whatever is currently linked, then links newly-checked skills
and removes the symlink (only if it's this repo's own symlink) for unchecked ones.

**`verify.sh`** — read-only audit. For each skill, reports `ACTIVE`, `MISSING`,
`BROKEN` (dangling symlink), `FOREIGN` (symlinked to a different repo), or `SHADOWED`
(a real directory occupies the slot), and exits non-zero if anything isn't `ACTIVE`.

**`~/.claude/skills/`** — not part of this repo; the directory Claude Code actually
reads skills from. Everything above exists to manage symlinks into it.

**The skills** — six directories, each `<name>/SKILL.md` plus optional `scripts/` or
`assets/`: `ascii-architect`, `decision-tree`, `github-desc`, `md-track`, `readme-md`,
`run-md`. `github-desc` is SKILL.md-only; the rest ship a `scripts/` helper
(`render_arch.py`, `render_tree.py`, `md-track`) or, for `readme-md`, a template asset.

## Note

`ascii-architect.md` at the repo root is a stray file, not a skill directory — it's an
earlier, differently-worded draft of the `ascii-architect` skill, superseded by
`ascii-architect/SKILL.md`. `install.sh`/`soft-install.sh`/`verify.sh` all glob
`*/SKILL.md`, so this file is invisible to the whole pipeline; it's dead weight worth
deleting.
