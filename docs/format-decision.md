# Format decision (milestone 0)

Pages read on 2026-12-13.

**Format chosen by the author (2026-12-13): both.** A `.sty` package and a
copy-in `.tex` file, generated from one source. How to generate them is
still open; see [Generating both from one source](#generating-both-from-one-source).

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
   as the main `.tex`. A path such as the thesis's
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

Yes, this is possible, and LaTeX has a standard tool for it.

**docstrip (recommended).** One `.dtx` source holds the code once. Lines
are tagged with guards, such as `%<sty>` and `%<tex>`, and a `.ins` file
tells docstrip which guards go into which output file. l3build runs the
`.ins` file before every test and builds the CTAN zip from the `.dtx`, so
both outputs are rebuilt and tested on every change. This is how most CTAN
packages, including the LaTeX kernel, are built.

- `debtheory.sty`: package header, option handling, all symbols.
- `debtheory-macros.tex`: the same symbol definitions with fixed choices
  and no option code, ready to paste into a preamble or place beside the
  main file.
- Option variants of the copy-in file, if wanted (for example with
  short names), are more docstrip outputs from the same source.

Cost: the kickoff plan said to use a plain `.sty` first and move to `.dtx`/`.ins`
only before a CTAN upload. Generating two outputs means starting with the
`.dtx` now.

**Other ways, for comparison:**

| Approach | How | Trade-off |
| --- | --- | --- |
| docstrip | `.dtx` + `.ins`, guards per output | Standard, supported by l3build; the `.dtx` format takes some learning |
| One from the other | `debtheory.sty` handles options and loads `debtheory-macros.tex` | Simplest; but `.sty` users must upload two files |
| Generator script | `spec/symbols.csv` → a Lua script (texlua ships with TeX Live) writes both files | Fully flexible; a custom tool to maintain |

## Expanding the macros for journals that forbid them

For Nature Communications and any journal with the same rule, authors
replace every DEB command with its definition before submitting. The
README will document this in a how-to section.

**`de-macro`.** TeX Live ships [`de-macro`](https://ctan.org/pkg/de-macro),
a Python script. Per its README (`texmf-dist/doc/support/de-macro`), it
reads macros from a file named `<name>-private.sty` loaded with
`\usepackage`, understands only `\newcommand`, `\renewcommand`,
`\newenvironment` and `\renewenvironment`, and writes
`<file>-clean.tex`.

Tested on 2026-12-13 with TeX Live 2026 on Windows:

- Plain and nested macros expand correctly: `\pAm = \pM + \kap{R}`, with
  `\pM` defined through `\debrate`, became
  `\{\dot{p}_{Am}\} = [\dot{p}_M] + \kappa_{R}`. The `\usepackage` line
  was removed.
- A command with an optional argument (`\newcommand{\kap}[1][]{...}`)
  stopped the run with "Command body missing: kap".
- It prints Python syntax warnings but works.

**A package-specific version.** Two ways to give users this:

| Approach | What it is | When it is enough |
| --- | --- | --- |
| Generated `debtheory-private.sty` + `de-macro` | One more generated output: every command as a plain `\newcommand` with mandatory arguments only | When no user-facing command needs an optional argument or `\NewDocumentCommand` features |
| Own expander, for example `debtheory-expand` in texlua | A script that reads the registry and rewrites a manuscript | When commands need optional arguments, starred forms or option-dependent output; needs no Python, since texlua ships with TeX Live |

My recommendation: start with the generated `debtheory-private.sty` and
`de-macro`, and design the user-facing commands with mandatory arguments
only, so `de-macro` can handle them. Build an own expander only if a
command needs what `de-macro` cannot read. This also bears on the kickoff
plan's rule to use `\NewDocumentCommand`, which `de-macro` does not
understand.

## Questions from the kickoff plan

| Question | Answer |
| --- | --- |
| Which journals, and what do their guides say about custom packages and `\input`? | See the summary table. Elsevier, Wiley and arXiv accept an uploaded `.sty`; PLOS wants one `.tex`; Nature Communications wants no personal macros. Three journals not read. |
| Do arXiv and the main submission systems accept a local `.sty`? | arXiv and Elsevier: yes. Wiley: it asks for associated packages after acceptance. PLOS, OUP, Frontiers, PeerJ: silent. Nature Communications: asks to avoid nonstandard packages. |
| Do users need options (short names, chemistry, units)? | No external source answers this. The thesis macros need `mhchem` and `xspace` for the chemical shorthands, `siunitx` for `\Cmol`, and `bm` for bold Greek, and use short names such as `\p` and `\EG` that the kickoff plan expected to collide. Options keep those off for users who want symbols only. Your call. |
| Should users be able to take only the symbols they use (a picker)? | No source read addresses it. It would be another generated output. Your call. |

## Open choices for the author

1. Generation method: docstrip from the start (recommended), the `.sty`
   loading the `.tex`, or a generator script.
2. Copy-in variants: one fixed `debtheory-macros.tex`, or one per option
   set (for example with and without short names).
3. Macro expansion: a generated `debtheory-private.sty` for `de-macro`
   (recommended), or a package-specific expander. This also decides
   whether user-facing commands avoid optional arguments and
   `\NewDocumentCommand`.
4. Options: keep `chem`, `units` and typography switches as in the
   kickoff plan, or ship one fixed set. `shortnames` is dropped (decided
   by the author, 2026-12-16): the small command set in
   `docs/command-set-sketch.md` replaces it.
5. Picker for a trimmed file: now, later, or not at all.
6. Minimum TeX Live: 2022, to match Editorial Manager.
7. Journals not yet read: Proceedings of the Royal Society B, The
   American Naturalist, Marine Ecology Progress Series. They need a manual
   check in a normal browser, as do the PLOS and Wiley template zips.
