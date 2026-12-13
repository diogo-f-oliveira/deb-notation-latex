# Agent rules

Shared rules for AI agents working in this repository.

The plan is a Claude doc: <https://claude.ai/artifact/CQU8jhmyBVfzZwBqMzPP1i>.
It records the author's decisions. Read it before starting work, and read it
again when a task depends on a decision. Do not edit the plan unless the
author asks.

## Rules

- Write in American English: code comments, documentation and commit
  messages.
- Never invent symbols or meanings. Each symbol cites a section of the
  notation document in `sources/`.
- Ask before changing a decision recorded in the plan.
- Commit only when the author asks.

## Format and layout

- The package starts as a plain `.sty`. Move to `.dtx`/`.ins` only before a
  CTAN upload.
- This layout assumes the format decision (`docs/format-decision.md`)
  includes a `.sty`. Adjust it if the decision says otherwise.

```text
debtheory/
  AGENTS.md            shared rules for AI agents
  README.md            install, quick start, license
  debtheory.sty        the package
  doc/debtheory-doc.tex   manual, symbol table from the registry
  tests/               small .tex files, one per feature or option
  sources/             notation PDF, AmP lists (git-ignored if needed)
  build.lua            l3build config (tests + CTAN zip)
  .github/workflows/   CI: compile tests and manual on TeX Live
```

## Build and tests

- Use `l3build` with regression tests, run in GitHub Actions on a current
  TeX Live.
- pdfLaTeX and LuaLaTeX must both work.

## Sources

- `sources/`: the DEB notation document and the thesis macros
  (`phd_thesis_deb_macros.tex`). Git-ignored.
- The author's PhD thesis repository is read-only. Read and copy from it
  only; never edit, build or commit there.
- Kooijman (2010) book: Zotero item `YUXEYII6`. Use it only to settle gaps or
  conflicts in the notation document.
- AmP and DEBtool code: <https://github.com/add-my-pet>.
