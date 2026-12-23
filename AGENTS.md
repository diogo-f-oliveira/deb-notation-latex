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
  `de-macro` can expand them. The only package option is `siunitx`, for
  the unit commands.
- Each output must work as a single file placed next to the main `.tex`,
  with no subfolders.

```text
debtheory/
  AGENTS.md            shared rules for AI agents
  README.md            install, quick start, license
  CONTRIBUTING.md      how to change a command and run the tests
  CITATION.cff         citation data, read by GitHub and Zenodo
  debtheory.sty        the package (generated)
  debtheory-macros.tex copy-in macros (generated)
  generate.lua         writes the generated files
  spec/                symbol spec; commands.csv is the command table
  docs/                decisions
  doc/debtheory-doc.tex   manual, symbol table generated from spec/
  doc/debtheory-table.tex   rows of the symbol table (generated)
  doc/latexmkrc        lets editors compile the manual inside doc/
  tests/               l3build tests (.lvt, expected results .tlg) and
                       standalone.lua
  sources/             notation PDF, thesis macros (git-ignored)
  build.lua            l3build config (tests + CTAN zip)
  .github/workflows/   CI: compile tests and manual on TeX Live
```

## Build and tests

- `l3build check` runs the tests, `l3build doc` builds the manual and
  `l3build ctan` makes the CTAN zip. `texlua tests/standalone.lua` checks
  each output as a single file, and `de-macro`.
- After changing a command, run `l3build save package copy-in siunitx` and
  review the change in `tests/*.tlg` (`CONTRIBUTING.md`).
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
