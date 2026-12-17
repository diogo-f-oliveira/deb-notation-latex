# debtheory

LaTeX commands for Dynamic Energy Budget (DEB) notation, following
Kooijman's notation rules.

**Status:** planning. There is no package code yet. The loading format
(a `.sty` package, a copy-in `.tex` file, or both) is being decided in
[`docs/format-decision.md`](docs/format-decision.md).

## Install

To be written once the format is chosen.

## Quick start

To be written once the format is chosen.

## Submitting to journals that do not accept custom macros

*Planned; file names may change.*

Some journals ask authors to remove personal macros before submitting
(for example, Nature Communications at revision). TeX Live ships
[`de-macro`](https://ctan.org/pkg/de-macro), which replaces macros with
their definitions:

1. Copy `debtheory.sty` and name the copy `debtheory-private.sty`.
2. In your manuscript, change `\usepackage{debtheory}` to
   `\usepackage{debtheory-private}`, and add `\usepackage{amsmath}` if it
   is not there yet.
3. Run `de-macro paper` (needs Python).
4. Submit `paper-clean.tex`. Every DEB command is replaced by plain LaTeX,
   and the `\usepackage{debtheory-private}` line is gone.

The name matters: `de-macro` replaces only commands from files ending in
`-private.sty` and leaves all other packages alone.

## License

Released under the LaTeX Project Public License, version 1.3c or later.
See [`LICENSE`](LICENSE).
