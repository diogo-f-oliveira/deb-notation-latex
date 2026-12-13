# Format decision (milestone 0)

Status: **open**, for the author to decide. Pages read on 2026-12-13.

Both target journals and arXiv accept a local `.sty` uploaded with the
LaTeX source, and both accept extra `.tex` files. Submission rules
therefore do not force a choice between a `.sty` package and a copy-in
`.tex` file. They do set constraints that any format must meet: a flat
folder, an old TeX Live at Elsevier, and a short list of engines.

## Journals

Both journals use the same Elsevier guide text and link to the same
Elsevier LaTeX pages. Neither journal guide mentions `.sty` files or
`\input` directly. The details are on the two Elsevier pages it links.

### Ecological Modelling

[Guide for authors](https://www.sciencedirect.com/journal/ecological-modelling/publish/guide-for-authors),
section "Writing and formatting":

- LaTeX files are submitted as `.tex`. The guide says "All relevant
  editable source files need to be provided at submission".
- It encourages the Elsevier LaTeX template and links
  [LaTeX submission instructions and templates](https://www.elsevier.com/latex).
- Custom `.sty` files: nothing on this point in the journal guide.
- `\input` files: nothing on this point in the journal guide.
- Math: the guide asks for equations as editable text and variables in
  italics. Nothing on macros.

### Journal of Sea Research

[Guide for authors](https://www.sciencedirect.com/journal/journal-of-sea-research/publish/guide-for-authors),
section "Writing and formatting": the LaTeX text is the same as Ecological
Modelling's, with the same links.

- Custom `.sty` files: nothing on this point in the journal guide.
- `\input` files: nothing on this point in the journal guide.

### Elsevier pages linked from both guides

[LaTeX instructions](https://www.elsevier.com/researcher/author/policies-and-guidelines/latex-instructions)
(the target of `elsevier.com/latex`):

- Source files to bundle include "all LaTeX classes and packages that are
  not included in TeX Live".
- `.sty` files go under the Manuscript item type, not as supplementary
  material.
- FAQ: "LaTeX submissions containing subfolders cannot be processed by
  EM." All files, including style files, "must be stored at the same
  folder level".
- FAQ: Overleaf may be used "using TeX Live 2022".
- `\input` files: nothing on this point.

[How to submit a LaTeX file in Editorial Manager](https://www.elsevier.support/publishing/answer/how-to-submit-a-latex-file-in-editorial-manager)
(Elsevier support, last updated 2025-05-04):

- "Do I need to include a style (.sty) file? Yes. EM requires a .sty file
  to properly compile your submission."
- The example folder lists `Other_LaTeX-files.tex (if used)` and
  `Sample.sty (if not available on our EM TeX installation)`, both at the
  top level.
- The example error log header reads `TeX Live 2022/W32TeX`.
- Engines: "EM includes" LaTeX, pdfLaTeX, pdfTeX, TeX and XeLaTeX. "EM
  attempts to build the PDF using LaTeX first", then pdfLaTeX. LuaLaTeX is
  not listed.
- "EM cannot process a submission containing two or more files with the
  same name, even if their extensions are different."
- File names should "contain only one period to mark the extension".
- `\input` of macro files: nothing on this point. The only `\input`
  example on the page is for a `.bbl` file.

## arXiv

[Submit TeX/LaTeX](https://info.arxiv.org/help/submit_tex.html):

- "You can submit a collection of TeX input/include files" and "custom
  macros" in a `.tar` or `.zip` file.
- "compilation is always done from the root of your submission
  directory", which the page says matters for `\include` and `\input`.
- Under "We do not have your style files or macros": "We don't provide
  any further packages besides what is provided by the TeX Live system."
- arXiv offers "TeX Live 2023 and 2025 (the default)".
- Hidden files or directories (names starting with a period) are deleted
  at announcement.

[TeX Live at arXiv](https://info.arxiv.org/help/faq/texlive.html):

- For packages not in TeX Live, "you will need to include their style
  files with your submission", and "In most cases you will want to add
  customized packages to your submission."
- Supported processors: `tex`, `pdftex`, `latex` (DVI), `pdflatex` and
  `xelatex`. LuaLaTeX is not listed.

So arXiv accepts a local `.sty` uploaded with the source, and `\input`
files with paths relative to the submission root.

## What the findings mean for any format

These follow from the pages above; they are my reading, not quotes.

1. **The file is uploaded either way.** Elsevier's Editorial Manager runs
   TeX Live 2022 (per the log example and the Overleaf FAQ). A package
   added to TeX Live in 2027 or later will not be on that system, so
   authors will upload the `.sty` with every Elsevier submission, even
   after a CTAN release.
2. **It must work on old TeX Live.** The macros must compile on TeX Live
   2022 (Elsevier) and 2023 (arXiv's older option). Dependencies and
   LaTeX kernel features must exist in TeX Live 2022.
3. **One flat file.** Editorial Manager rejects subfolders. The thesis
   loads its macros with `\input{config/macros/deb}`; that path would
   fail there. The distributed file must sit next to the main `.tex`.
4. **Engines.** Both systems list LaTeX (DVI), pdfLaTeX and XeLaTeX, and
   neither lists LuaLaTeX. The plan tests pdfLaTeX and LuaLaTeX only.
5. **File names.** Editorial Manager refuses two files with the same base
   name. If both a `.sty` and a `.tex` are shipped, they need different
   names, for example `debtheory.sty` and `debtheory-macros.tex`.

## Questions from the plan

| Question | Answer |
| --- | --- |
| Which journals, and what do their guides say about custom packages and `\input`? | Ecological Modelling and Journal of Sea Research (author's list). Their guides are silent; the linked Elsevier pages accept an uploaded `.sty` and extra `.tex` files in one flat folder. |
| Do arXiv and the main submission systems accept a local `.sty`? | Yes for arXiv and for Elsevier's Editorial Manager, per the pages above. |
| Do users need options (short names, chemistry, units)? | No external source answers this. The thesis macros (`sources/phd_thesis_deb_macros.tex`) need `mhchem` and `xspace` for the chemical shorthands, `siunitx` for `\Cmol`, and `bm` for bold Greek, and use short names such as `\p` and `\EG` that the plan expects to collide. Options keep those loads and names off for users who want symbols only. Your call. |
| Should users be able to take only the symbols they use (a picker)? | No source read addresses it. A trimmed file is a third output to keep in step with the registry, and it cannot carry options. Your call. |

## The three options against these findings

| | `.sty` package | Copy-in `.tex` file | Both from one source |
| --- | --- | --- | --- |
| Elsevier upload | Accepted; uploaded with every submission (point 1) | Accepted as another top-level `.tex` | Either file works; names must differ (point 5) |
| arXiv upload | Accepted | Accepted | Either file works |
| Old TeX Live (point 2) | Must avoid newer dependencies | Same constraint | Same constraint for both outputs |
| Flat folder (point 3) | One file, top level | One file, top level | One file of either kind, top level |
| Options (short names, chem, units) | Yes, `\usepackage[...]` | No; users edit by hand | In the `.sty` only, or one `.tex` per option set |
| Version and updates | `\ProvidesPackage` date and version | Copies drift (plan) | `.sty` versioned; `.tex` copies drift |
| Users who only paste into a preamble | Not served | Served | Served |
| Build work | Least | Least | A generator and a test that the outputs match |

None of the pages read requires a copy-in `.tex` or rejects a `.sty`. The
`.tex` file's advantage is for users who cannot or will not add a file,
and no venue read here imposes that.

## Recommendation

A single `.sty` for v1, written so a plain `.tex` can be generated later
from the same registry. This differs from the plan's suggested starting
point (both from one source), because the two journals and arXiv accept a
`.sty` and nothing read here needs the second output. The three-layer
design is unchanged.

Constraints to adopt with it, from the findings:

- Compile on TeX Live 2022 and later, and add that to CI.
- Keep `debtheory.sty` a single file with no companion files, so it can be
  dropped next to a manuscript.
- Test the engines the submission systems run: LaTeX (DVI), pdfLaTeX and
  XeLaTeX, plus LuaLaTeX from the plan.
- Document in the README that Elsevier submissions upload the `.sty`
  even after the CTAN release.

What would change it:

- A target journal or submission system that rejects uploaded `.sty`
  files or allows only one source file: add the generated `.tex` (both).
- DEB users, for example AmP or DEBtool documentation authors, who ask
  for paste-in macros: add the generated `.tex`.
- Evidence that most users want one fixed symbol set with no options:
  a plain `.tex` alone becomes simpler.

## Open choices for the author

1. Format: `.sty` only for v1 (recommended), both from one source (the
   plan's starting point), or a copy-in `.tex` only.
2. Options: keep `shortnames`, `chem`, `units` and typography switches as
   in the plan, or ship one fixed set.
3. Picker for a trimmed file: now, later, or not at all.
4. Engines: add LaTeX (DVI) and XeLaTeX to the plan's pdfLaTeX and
   LuaLaTeX, given what Editorial Manager and arXiv run.
5. Minimum TeX Live: 2022, to match Editorial Manager.
6. More journals to check before deciding, if DEB papers go elsewhere
   (only Ecological Modelling and Journal of Sea Research were read).
