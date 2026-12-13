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

1. Load the macros from `debtheory-private.sty` instead of the usual
   package: `\usepackage{debtheory-private}`.
2. Run `de-macro paper` (needs Python).
3. Submit `paper-clean.tex`. It has every DEB command expanded, and the
   `\usepackage{debtheory-private}` line removed.

`de-macro` reads only `\newcommand`-style definitions without optional
arguments, which is why `debtheory-private.sty` is a separate file.

## License

Released under the LaTeX Project Public License, version 1.3c or later.
See [`LICENSE`](LICENSE).
