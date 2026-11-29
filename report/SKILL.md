---
name: report
description: Write a short product report of a pull request, branch or finished piece of work, in Brazilian Portuguese, top-down - a one-line TL;DR, a handful of big points about what changed for the user, and what is still pending. Use this whenever the user asks for a "report", "relatório", "resumo do PR", "report desse PR", "report pro produto", a summary of a PR or branch to share with the team, or invokes report by name. Not a changelog or code review - for a per-file table use git-changes, for a day/week/sprint use daily-review, week-review or sprint-review.
allowed-tools: Bash(git:*), Bash(gh:*)
---

# report

A report is read by someone deciding or following the product, not by someone
reviewing the code. It answers three things, in this order: what changed in one
line, the few changes that matter, and what is still open. Everything else is
noise for that reader.

## 1. Find the work

- A PR number or link: `gh pr view <n> --json title,body,files,commits` and
  `gh pr diff <n>`.
- A branch, or "this branch": `git log main..HEAD` and `git diff main...HEAD`
  (base from `gh repo view --json defaultBranchRef` if unsure).
- Work done in this conversation: what was built and verified here.

Read the PR description and the real diff. The description says what was
intended; the diff says what actually shipped.

## 2. Turn changes into outcomes

Group the changes by what the user of the product can now do or notice, not by
file, component or commit. Ten UI tweaks to one screen are one point. A backend
route that exists to power a button belongs to that button's point, not its own.

Keep 4 to 6 points. If there are more, merge or drop the smaller ones; the reader
needs the shape of the change, not the inventory.

## 3. Write it

```markdown
## Report: PR #<n>, <título curto do que muda>

**TL;DR:** <uma frase factual com o resultado principal>.

**Big points**
- **<Rótulo curto>:** <uma frase factual do que mudou para quem usa>.
- ...

**Pendências**
- <o que ainda bloqueia ou limita, uma frase>.
```

Pendências holds only what a reader must know before merging or shipping: checks
that did not run, known limits, risks. One to three bullets. Omit the section if
there is nothing.

## Rules

Each of these came from a rejected version. Follow them even when the request
seems to ask otherwise.

- **Structured, never a paragraph.** Even "em 1 parágrafo" means TL;DR plus
  bullets.
- **No context section.** No link, branch, issue number or author block; the
  reader already knows which PR they asked about.
- **No counts.** Not tests, commits, files, lines or iterations. "Os testes
  passam" is fine only if it matters; "128 testes" never is.
- **Big points, not details.** No button lists, setting names, option values,
  component or library names, API routes, CSS. Say "controles reunidos numa barra
  lateral", not the nine icons in it.
- **Factual, not storytelling.** Plain statements of what changed. No marketing
  or narrative phrasing: "o PC é o protagonista", "virou o centro do produto",
  "mais imersivo", "com a cara dele".
- **Short.** The whole report fits on one screen.
- Brazilian Portuguese unless the user writes in another language. No em dashes,
  no emojis.

## Calibration

Approved example (rated 8.5 by the user):

```markdown
## Report: PR #49, nova experiência 3D

**TL;DR:** a visualização 3D ocupa a tela inteira, tem controles mais simples e permite personalizar o gabinete.

**Big points**
- **Tela cheia:** a cena 3D usa toda a largura do navegador, com menos elementos de interface em volta.
- **Controles reunidos:** as ações da cena ficam numa única barra lateral.
- **Montagem automática:** no modo Agente, a build já é criada com as peças escolhidas.
- **Personalização:** dá para colar imagens no gabinete e mudar a iluminação e a cor dos fios.
- **Exportação:** a montagem pode ser salva como imagem.

**Pendências**
- Os testes automatizados de navegador ainda precisam rodar antes do merge.
- As personalizações não ficam salvas entre sessões.
```

Rejected along the way, and why:

- One prose paragraph covering everything: not structured, not top-down.
- Sections per area listing each button, effect and route, with a "Contexto"
  block and "6 commits, 128 testes": detail and bookkeeping a product reader
  does not need.
- "o 3D deixou de ser uma visualização e virou o centro do produto... o PC é o
  protagonista": right size, but storytelling instead of facts.

## Before sending

Check the draft against the rules: no number that counts things, no name of a
component or setting, no sentence that would read as marketing, every big point
says what changed for the user. Read-only: don't commit, push or edit the PR.
