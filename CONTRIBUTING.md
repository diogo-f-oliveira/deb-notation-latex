# Contributing

## How the package is made

The package files and the manual's symbol table are generated from one
table, [`spec/commands.csv`](spec/commands.csv). Edit that table, never
`debtheory.sty`, `debtheory-macros.tex` or `doc/debtheory-table.tex`. The
columns are explained in [`spec/README.md`](spec/README.md#commandscsv).

Past decisions are in [`docs/`](docs). Every symbol needs a source.

## Change, add or rename a command

1. Edit its row in `spec/commands.csv`.
2. Run `l3build save package copy-in siunitx`, which records the new definitions
   as the expected test results. Check the change in `tests/*.tlg`.
3. Run `l3build check`.

The README and the manual's quick start use `\pAm`, `\pM`, `\pdot`, `\kap`,
`\nM`, `\nO`, `\JM` and `\JO` as examples, and their sections on units use
`\pMunit` and list the commands that have a unit. If one of these is renamed,
change the examples too.

## Build and test

With TeX Live installed, run in the main folder:

| Command | What it does |
| --- | --- |
| `l3build check` | Writes the package files and runs the tests |
| `l3build doc` | Builds the manual, `doc/debtheory-doc.pdf` |
| `l3build ctan` | Does both and makes `debtheory-ctan.zip` |
| `texlua tests/standalone.lua` | Checks each file on its own, and `de-macro` (needs Python) |
