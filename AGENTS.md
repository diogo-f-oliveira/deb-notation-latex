# Agent rules

Shared rules for AI agents working in this repository.

The project started from a kickoff plan, a Claude doc:
<https://claude.ai/artifact/CQU8jhmyBVfzZwBqMzPP1i>. It is a record of the
starting point and is not kept up to date. Never edit it. Where it and this
repository disagree, the repository wins.

Current decisions live in `docs/`, starting with `docs/format-decision.md`.
Read them before starting work.

## Rules

- Write in American English: code comments, documentation and commit
  messages.
- Never invent symbols or meanings. Each symbol cites a section of the
  notation document in `sources/`.
- Ask before changing a decision recorded in `docs/`.
- Commit only when the author asks.

## Format and layout

- The package ships two outputs generated from one source: `debtheory.sty`
  and a copy-in `debtheory-macros.tex` (`docs/format-decision.md`). Never
  edit a generated file by hand.
- A texlua script, `generate.lua`, writes both outputs and the manual's
  symbol table from `spec/commands.csv`, one row per command. To add,
  rename or change a command, edit that file. `build.lua` runs the script.
- Define commands with plain `\newcommand` and mandatory arguments only, so
  `de-macro` can expand them. No package options for now.
- Each output must work as a single file placed next to the main `.tex`,
  with no subfolders.

```text
debtheory/
  AGENTS.md            shared rules for AI agents
  README.md            install, quick start, license
  debtheory.sty        the package (generated)
  debtheory-macros.tex copy-in macros (generated)
  generate.lua         writes the generated files
  spec/                symbol spec; commands.csv is the command table
  docs/                decisions
  doc/debtheory-doc.tex   manual, symbol table generated from spec/
  tests/               small .tex files, one per feature or option
  sources/             notation PDF, thesis macros (git-ignored)
  build.lua            l3build config (tests + CTAN zip)
  .github/workflows/   CI: compile tests and manual on TeX Live
```

## Build and tests

- Use `l3build` with regression tests, run in GitHub Actions on a current
  TeX Live.
- These engines must all work: LaTeX in DVI mode, pdfLaTeX, XeLaTeX and
  LuaLaTeX. Elsevier's Editorial Manager and arXiv compile with the first
  three; see `docs/format-decision.md`.

## Sources

- `sources/`: the DEB notation document and the thesis macros
  (`phd_thesis_deb_macros.tex`). Git-ignored: kept local, never committed.
- The author's PhD thesis repository is read-only. Read and copy from it
  only; never edit, build or commit there.
- Kooijman (2010) book: Zotero item `YUXEYII6`. Use it only to settle gaps or
  conflicts in the notation document.
- AmP and DEBtool code: <https://github.com/add-my-pet>.
