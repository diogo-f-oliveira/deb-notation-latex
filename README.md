# debtheory: LaTeX commands for Dynamic Energy Budget notation

Short commands for the symbols of Dynamic Energy Budget (DEB) theory, following
[Kooijman's notation rules](https://www.bio.vu.nl/thb/deb/deblab/bib/Kooy2010_n.pdf)
(version of 2025/02/14).

**Status:** [version 0.1.0](https://github.com/diogo-f-oliveira/deb-notation-latex/releases/tag/v0.1.0),
the first release, published for feedback. Command
names may still change before version 1.0.

## Install

1. Download [`debtheory.sty`](debtheory.sty).
2. Put it in the same folder as the main `.tex` file of your paper. On
   Overleaf, upload it to the project.

Nothing else is needed. It works with LaTeX (DVI), pdfLaTeX, XeLaTeX and
LuaLaTeX.

If a journal wants a single `.tex` file, use
[`debtheory-macros.tex`](debtheory-macros.tex) instead: paste its content
into the preamble, after your other `\usepackage` lines. It has the same
commands. Use one or the other, not both.

## Quick start

```latex
\documentclass{article}
\usepackage{debtheory}

\begin{document}
Assimilation is at most $\pAm$ per unit of structural surface area. A
fraction $\kap{X}$ of the ingested energy $\pdot{X}$ is assimilated.

The maximum structural length is
\[ L_m = \frac{\kappa\pAm}{\pM}. \]
The mass balance is
\[ \boldsymbol{0} = \nM\JM + \nO\JO. \]
\end{document}
```

Some commands take an index in braces, such as `\kap{X}`. All commands
work only in math. For symbols without a command, write plain LaTeX.

### Units

Each of the commands `\pAm`, `\pXm`, `\pM`, `\pT`, `\EG`, `\Em`, `\vc`,
`\ha`, `\rB` and `\Linf` has a second command for its usual unit,
with `unit` added to the name:

```latex
$\pM = 18\,\pMunit$   % 18 J d^-1 cm^-3
```

To let [`siunitx`](https://ctan.org/pkg/siunitx) format the units, load the
package with the `siunitx` option. The unit commands then work only inside
`\qty` and `\unit`:

```latex
\usepackage[siunitx]{debtheory}
...
\qty{18}{\pMunit}
```

The manual, [`doc/debtheory-doc.tex`](https://github.com/diogo-f-oliveira/deb-notation-latex/blob/main/doc/debtheory-doc.tex), lists every
command with its result, meaning, dimension and source.

## Submitting to journals that do not accept custom macros

Some journals ask authors to remove personal macros before submitting
(for example, Nature Communications at revision). TeX Live ships
[`de-macro`](https://ctan.org/pkg/de-macro), which replaces macros with
their definitions. It needs Python installed.

1. Copy `debtheory.sty` and name the copy `debtheory-private.sty`.
2. In your manuscript, change `\usepackage{debtheory}` to
   `\usepackage{debtheory-private}`, and add `\usepackage{amsmath}` if it
   is not there yet. If you use the `siunitx` option, remove it, because
   `de-macro` skips packages loaded with options, and add
   `\usepackage{siunitx}`. The units are then replaced by their plain form,
   so `siunitx` settings such as `per-mode` no longer change them.
3. Run `de-macro paper`.
4. Submit `paper-clean.tex`. Every DEB command is replaced by plain LaTeX,
   and the `\usepackage{debtheory-private}` line is gone.

The name matters: `de-macro` replaces only commands from files ending in
`-private.sty` and leaves all other packages alone.

## Contributing

See [`CONTRIBUTING.md`](https://github.com/diogo-f-oliveira/deb-notation-latex/blob/main/CONTRIBUTING.md) for how to change a command
and run the tests.

## Author and citation

Written by Diogo F. Oliveira. If you use the package, please cite it:

> Oliveira, D. F. (2026). *debtheory: LaTeX commands for Dynamic Energy
> Budget notation*. Zenodo. <https://doi.org/10.5281/zenodo.25391157>

```bibtex
@misc{debtheory,
  author    = {Oliveira, Diogo F.},
  title     = {debtheory: {LaTeX} commands for {Dynamic Energy Budget} notation},
  year      = {2026},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.25391157}
}
```

This DOI covers all versions and opens the newest one. To cite one version,
use its own DOI, listed on the Zenodo page; for 0.1.0 it is
[10.5281/zenodo.25391158](https://doi.org/10.5281/zenodo.25391158).

## License

Released under the LaTeX Project Public License, version 1.3c or later.
See [`LICENSE`](LICENSE).
