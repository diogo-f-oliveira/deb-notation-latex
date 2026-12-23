# Format decision (milestone 0)

Pages read on 2026-12-13.

**Format chosen by the author (2026-12-13): both.** A `.sty` package and a
copy-in `.tex` file, generated from one source by a script (decided
2026-12-17); see [Generating both from one source](#generating-both-from-one-source).

The journals read split into three groups. Elsevier, Wiley and arXiv
accept an uploaded `.sty`. PLOS asks for one `.tex` file after acceptance.
Nature Communications asks authors to remove personal macros and avoid
nonstandard packages. Each group is served by a different output, which
is the case for offering more than the `.sty`.

## Summary by journal

"Silent" means the page read says nothing on the point.

| Journal | LaTeX at first submission | Uploaded `.sty` | Several `.tex` files / `\input` | Personal macros |
| --- | --- | --- | --- | --- |
| Ecological Modelling, Journal of Sea Research, Journal of Theoretical Biology (Elsevier) | Source + PDF | Accepted if not in TeX Live 2022 | Accepted, same folder | Silent |
| Nature Communications | Single file or PDF | "avoid non-standard ... packages" | Single file at revision | "remove all personal macros" |
| PLOS ONE, PLOS Computational Biology | PDF only | Silent | One `.tex` after acceptance | Silent |
| Methods in Ecology and Evolution, Functional Ecology (Wiley, BES) | PDF only | Wiley asks for "any associated packages" | Silent | Wiley: avoid macros |
| Ecology Letters (Wiley) | Source + PDF | "non-standard LaTeX style files" requested | Silent | Wiley: avoid macros |
| Conservation Physiology (OUP) | Any format | Silent | Silent | Silent |
| Frontiers in Ecology and Evolution | `.tex`, PDF, `.bib` | Silent | Silent | Silent |
| PeerJ | Template offered | Silent | Silent | Silent |
| arXiv | Source | Accepted | Accepted, paths from root | Silent |

Not read: Proceedings of the Royal Society B and The American Naturalist
(both sites showed a bot check), and Marine Ecology Progress Series (site
not reachable from this session).

## Journals

### Elsevier: Ecological Modelling, Journal of Sea Research, Journal of Theoretical Biology

The three guides have the same LaTeX text:
[Ecological Modelling](https://www.sciencedirect.com/journal/ecological-modelling/publish/guide-for-authors),
[Journal of Sea Research](https://www.sciencedirect.com/journal/journal-of-sea-research/publish/guide-for-authors),
[Journal of Theoretical Biology](https://www.sciencedirect.com/journal/journal-of-theoretical-biology/publish/guide-for-authors).

- "All relevant editable source files need to be provided at submission",
  with a PDF.
- They link [LaTeX submission instructions](https://www.elsevier.com/latex).
- Custom `.sty` files and `\input`: silent in the journal guides.

[LaTeX instructions](https://www.elsevier.com/researcher/author/policies-and-guidelines/latex-instructions):

- Bundle "all LaTeX classes and packages that are not included in TeX
  Live".
- FAQ: "LaTeX submissions containing subfolders cannot be processed by
  EM". All files "must be stored at the same folder level".
- FAQ: Overleaf may be used "using TeX Live 2022".

[How to submit a LaTeX file in Editorial Manager](https://www.elsevier.support/publishing/answer/how-to-submit-a-latex-file-in-editorial-manager):

- "EM requires a .sty file to properly compile your submission."
- The example folder lists `Other_LaTeX-files.tex (if used)` and
  `Sample.sty (if not available on our EM TeX installation)` at the top
  level, beside the main file.
- The example log header reads `TeX Live 2022/W32TeX`.
- Engines: "EM includes" LaTeX, pdfLaTeX, pdfTeX, TeX and XeLaTeX. LuaLaTeX
  is not listed.
- "EM cannot process a submission containing two or more files with the
  same name, even if their extensions are different."

### Nature Communications

[How to submit](https://www.nature.com/ncomms/submit/how-to-submit):

- First submissions may be "a single file (Microsoft Word, TeX/LaTeX or
  PDF)". The detailed rules "must be followed when submitting files for
  revisions".
- "All textual material should be provided as a single file".
- "Please avoid non-standard fonts and packages and remove all personal
  macros before submitting."
- "BibTeX bibliography files cannot be accepted"; references go inside
  the `.tex` file.

### PLOS ONE and PLOS Computational Biology

[PLOS ONE LaTeX](https://journals.plos.org/plosone/s/latex) and
[PLOS Computational Biology LaTeX](https://journals.plos.org/ploscompbiol/s/latex)
have the same text:

- "For your initial submission, upload the PDF as your manuscript file".
- "If your submission is accepted, you will be asked to upload your LaTeX
  source files."
- "If your manuscript .tex is separated into several .tex files, combine
  these into a single, cohesive .tex file before submission."
- `.sty` files and macros: silent. The PLOS template zip may say more; it
  was not downloaded.

### Wiley: Methods in Ecology and Evolution, Functional Ecology, Ecology Letters

[Methods in Ecology and Evolution](https://besjournals.onlinelibrary.wiley.com/hub/journal/2041210x/author-guidelines):
a PDF at submission; "If your paper is accepted, you will need to upload
your LaTeX and EPS source files" as one `.tar` or `.zip`.

[Functional Ecology](https://besjournals.onlinelibrary.wiley.com/hub/journal/13652435/author-guidelines):
a PDF for review; source files at provisional acceptance or minor
revision. It also says "Please do not use pdfTeX to create your PDF" for
ScholarOne, and to upload a PS file if pdfTeX was used.

[Ecology Letters](https://onlinelibrary.wiley.com/page/journal/14610248/homepage/forauthors.html):
on final acceptance, authors send source files "and also any
non-standard LaTeX style files used".

[Wiley LaTeX authoring](https://authors.wiley.com/author-resources/Journal-Authors/Prepare/latex-template.html),
linked from Methods in Ecology and Evolution:

- "Please avoid using custom fonts, customized layouts, complex
  constructions and macros".
- Post-acceptance files include source "preferably in a single file" and
  "any associated packages/files".
- Software: "at least MiKTeX 2.9 (21.2) or TeXLive 2021".

### Conservation Physiology (OUP)

[General instructions](https://academic.oup.com/conphys/pages/General_Instructions):
"we accept LaTeX files for the Journal", though "this is not the preferred
format". `.sty`, `\input` and macros: silent.

### Frontiers in Ecology and Evolution

[Author guidelines](https://www.frontiersin.org/guidelines/author-guidelines):
"The manuscript should be written using either Word or LaTeX." LaTeX
uploads include the `.tex` file, a PDF and a `.bib` file. `.sty`, `\input`
and macros: silent in the part of the page read verbatim.

### PeerJ

[Author instructions](https://peerj.com/journals/peerj/author-instructions/):
offers a LaTeX template through Overleaf. `.sty`, `\input` and macros:
silent.

## arXiv

[Submit TeX/LaTeX](https://info.arxiv.org/help/submit_tex.html):

- "You can submit a collection of TeX input/include files" and "custom
  macros" in a `.tar` or `.zip` file.
- "compilation is always done from the root of your submission
  directory", which matters for `\include` and `\input`.
- "We don't provide any further packages besides what is provided by the
  TeX Live system."
- arXiv offers "TeX Live 2023 and 2025 (the default)".

[TeX Live at arXiv](https://info.arxiv.org/help/faq/texlive.html):

- For packages not in TeX Live, "you will need to include their style
  files with your submission".
- Processors: `tex`, `pdftex`, `latex` (DVI), `pdflatex` and `xelatex`.
  LuaLaTeX is not listed.

## What the findings mean

My reading of the pages above, not quotes.

1. **Elsevier, Wiley and arXiv:** the `.sty` is uploaded with the source.
   At Elsevier this holds even after a CTAN release, because Editorial
   Manager runs TeX Live 2022.
2. **Folders:** Editorial Manager rejects subfolders. A `.sty` or a
   separate `.tex` file both work as long as they sit in the same folder
   as the main `.tex`. A path such as
   `\input{config/macros/deb}` would fail there.
3. **PLOS:** one `.tex` file after acceptance. The copy-in file pasted
   into the preamble meets this; `\input{debtheory-macros}` would not.
   Whether PLOS also takes a separate `.sty` is not stated.
4. **Nature Communications:** no personal macros and no nonstandard
   packages at revision. Neither the `.sty` nor the copy-in file meets
   this as written; authors would have to replace each command by its
   expansion (see [Expanding the macros](#expanding-the-macros-for-journals-that-forbid-them)).
5. **Old TeX Live:** the macros must compile on TeX Live 2022 (Elsevier)
   and 2023 (arXiv's older option). For its own template, Wiley asks for
   at least TeX Live 2021.
6. **Engines:** Editorial Manager and arXiv list LaTeX (DVI), pdfLaTeX and
   XeLaTeX. The tests cover these and LuaLaTeX (updated in `AGENTS.md`).
   Functional Ecology's note against pdfTeX applies to the review PDF the
   author uploads, not to the macros.
7. **File names:** Editorial Manager refuses two files with the same base
   name, so the outputs need different names, for example
   `debtheory.sty` and `debtheory-macros.tex`.

## Generating both from one source

**Decided by the author (2026-12-17): a generator script.** The commands
live in one table, `spec/commands.csv`, with one row per command. A texlua
script, `generate.lua`, reads it and writes:

- `debtheory.sty`: package header and all commands.
- `debtheory-macros.tex`: the same commands, ready to paste into a
  preamble or place beside the main file.
- the symbol table of the manual. Meanings and dimensions are looked up in
  `spec/symbols.csv` where the command has a row there.

`build.lua` runs the script, so l3build always tests freshly written
files. texlua ships with TeX Live, so nothing else needs installing.

Three methods were tried on 2026-12-17 with TeX Live 2026 on Windows,
using three commands (`\pAm`, `\pdot`, `\nM`):

| | docstrip (`.dtx` + `.ins`) | `.sty` loads the `.tex` | Script |
| --- | --- | --- | --- |
| l3build test, four engines | Pass | Pass | Pass |
| `.sty` works as a single file | Yes | No: "File not found" | Yes |
| Definition and manual entry | Two places in one file | Two places | One row |
| Meaning and dimension | Retyped | Retyped | Looked up in `symbols.csv` |
| `l3build ctan` | Works | Works | Works |
| To learn or maintain | The `.dtx` format | Almost nothing | A script of about 40 lines |

Why the script:

- Command names are open until external feedback. Renaming a command is
  one edit, and the manual follows.
- This document first recommended docstrip, before `shortnames` was
  dropped and the set shrank to 31 commands. docstrip is good at
  switching blocks of code per option; with one fixed set there is little
  to switch, and it cannot build the manual's table from the definitions.

Cost: the script is our own tool, not a LaTeX standard. The files it
writes are ordinary LaTeX, so they stay usable without it.

## Expanding the macros for journals that forbid them

For Nature Communications and any journal with the same rule, authors
replace every DEB command with its definition before submitting.

**Decided by the author (2026-12-17): use `de-macro`, explained in the
README. No extra file is generated.**

TeX Live ships [`de-macro`](https://ctan.org/pkg/de-macro), a Python
script that writes a copy of the manuscript, `<file>-clean.tex`, with the
commands replaced by plain LaTeX. Two facts from its README
(`texmf-dist/doc/support/de-macro`) matter here:

- It expands only macros read from a file named `<name>-private.sty`. The
  name is how the author tells it which macros to remove; all other
  packages, such as `amsmath`, are left alone.
- It understands only `\newcommand`, `\renewcommand`, `\newenvironment`
  and `\renewenvironment`.

Steps for the README:

1. Copy `debtheory.sty` and name the copy `debtheory-private.sty`.
2. In the manuscript, load `debtheory-private` instead of `debtheory`,
   and load `amsmath` in the manuscript itself. `de-macro` removes the
   `debtheory-private` line, and `\boldsymbol` needs `amsmath`.
3. Run `de-macro` on the manuscript and submit the `-clean.tex` file.

Consequence: **user-facing commands are plain `\newcommand` with mandatory
arguments only**, not `\NewDocumentCommand` as the kickoff plan said. An
own expander is needed only if a command must break this rule.

Tested with TeX Live 2026 on Windows:

- 2026-12-13: plain and nested macros expand correctly: `\pAm = \pM +
  \kap{R}`, with `\pM` defined through `\debrate`, became
  `\{\dot{p}_{Am}\} = [\dot{p}_M] + \kappa_{R}`. A command with an
  optional argument (`\newcommand{\kap}[1][]{...}`) stopped the run with
  "Command body missing: kap". It prints Python syntax warnings but works.
- 2026-12-17: the renamed copy of a trial `debtheory.sty` expands
  correctly, and the cleaned file compiles to the same text. Without step
  1 (the package under its normal name, or the commands pasted into the
  preamble), nothing is expanded. Without `amsmath` in the manuscript, the
  cleaned file does not compile.

## The `siunitx` option

**Decided by the author (2026-12-22), for version 0.2.0.** Before this, the
package had no options and no unit commands.

- Without the option, units are plain math, such as
  `\mathrm{J\,d^{-1}\,cm^{-3}}`. They work with or without `siunitx`,
  also inside `\qty` and `\unit`.
- With `\usepackage[siunitx]{debtheory}`, the package loads `siunitx` and
  defines the units with its macros, so that settings such as `per-mode`
  apply. They then work only inside `\qty` and `\unit`.
- The copy-in file has the plain units, and the `siunitx` versions as
  comments.
- `de-macro` skips a package loaded with an option, so authors remove the
  option first and get the plain units. It ignores `\if` and uses the last
  definition it reads, so `debtheory.sty` must define the plain units last.

## Questions from the kickoff plan

| Question | Answer |
| --- | --- |
| Which journals, and what do their guides say about custom packages and `\input`? | See the summary table. Elsevier, Wiley and arXiv accept an uploaded `.sty`; PLOS wants one `.tex`; Nature Communications wants no personal macros. Three journals not read. |
| Do arXiv and the main submission systems accept a local `.sty`? | arXiv and Elsevier: yes. Wiley: it asks for associated packages after acceptance. PLOS, OUP, Frontiers, PeerJ: silent. Nature Communications: asks to avoid nonstandard packages. |
| Do users need options (short names, chemistry, units)? | Only `siunitx`, for the unit commands (decided 2026-12-22). No chemistry commands, and `shortnames` is dropped. |
| Should users be able to take only the symbols they use (a picker)? | No source read addresses it. It would be another generated output. Your call. |

## Decisions (2026-12-17)

1. **Generation method:** a generator script reading `spec/commands.csv`.
2. **Copy-in variants:** one fixed `debtheory-macros.tex`.
3. **Macro expansion:** `de-macro` with a renamed copy of the `.sty`,
   explained in the README; commands take mandatory arguments only.
4. **Options:** only `siunitx`, since 2026-12-22; see
   [The `siunitx` option](#the-siunitx-option). `chem` and typography
   switches from the kickoff plan can be added later. `shortnames` is dropped (decided
   2026-12-16): the small command set in `docs/command-set-sketch.md`
   replaces it.

## Decision (2026-12-22)

**Oldest supported TeX Live: 2022**, to match Editorial Manager. Version
0.1.0 passes all tests there, on all four engines. GitHub Actions runs the
tests on TeX Live 2022 and on the current one.

## Open choices for the author

1. Picker for a trimmed file: now, later, or not at all.
2. Journals not yet read: Proceedings of the Royal Society B, The
   American Naturalist, Marine Ecology Progress Series. They need a manual
   check in a normal browser, as do the PLOS and Wiley template zips.
