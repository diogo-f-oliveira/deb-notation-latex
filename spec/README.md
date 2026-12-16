# Symbol spec (milestone 1)

A reviewed list of the notation rules and symbols, written before any
package code. Status: **draft, not yet reviewed by the author.**

Source: `sources/DEB_notation.pdf`, "Notation of Dynamic Energy Budget
theory for metabolic organisation" (Kooijman), dated 2025/02/14 on its
title page. Page numbers below are the printed page numbers in that
document (the title page is unnumbered, so printed page *n* is PDF page
*n* + 1).

## Files

| File | Content |
| --- | --- |
| `rules.md` | The notation rules, indices, expressions, signs and dimension symbols, each with its section and page |
| `symbols.csv` | The rows of the "List of frequently used symbols" (pp. 7–13) in scope: standard model and typified models |
| `symbols-deferred.csv` | Rows left out: deferred (toxicology, isotopes, population) or not DEB-specific (`general`); same columns plus `scope`; see `docs/symbol-scope.md` |
| `thesis-macros.md` | Each macro in `sources/phd_thesis_deb_macros.tex` mapped to a symbol, and those without a match |

A row is a symbol the package must be able to produce, not a command:
the package aims for a small command set (`docs/symbol-scope.md`).

Still to do (see the Notion task): `amp-names.csv`, from the AmP and
DEBtool code, and the `amp_name` column of `symbols.csv`.

## `symbols.csv` columns

| Column | Meaning |
| --- | --- |
| `id` | Unique key for this row. Only a key: **not** a proposed macro name |
| `symbol` | The symbol as printed, in LaTeX math (no `$`). `\ast` stands for the wildcard `*` |
| `dim` | Dimension as printed, using the dimension symbols of p. 7 (see `rules.md`) |
| `class` | `c` constant, `v` variable, `f` function, as printed |
| `meaning` | The interpretation column, as printed |
| `definition` | The formula after the colon in the interpretation column, if any, in LaTeX |
| `page` | Printed page of the notation document |
| `amp_name` | Name used in AmP/DEBtool code. Empty until `amp-names.csv` exists |
| `notes` | Transcription notes and possible inconsistencies, for review |

The list was transcribed from rendered page images, because text
extraction from the PDF loses dots, bars and Greek letters. Rows are in
the order of the document. Nothing was added that the list does not
print; symbols that are only built from the rules (for example
`\{\dot{p}_{Xm}\}`) are not rows here and are discussed in
`thesis-macros.md`.

## Points for review

1. **Scope (decided, `docs/symbol-scope.md`).** Standard and typified
   models now; toxicology, isotopes and population deferred; general
   maths and statistics symbols and diffusivity out. Rows moved
   to `symbols-deferred.csv`:
   - toxicology: `\dot{b}_\dagger`, `\dot{B}_\dagger^{\ast_1\ast_2}`,
     `B_\ast^{\ast_1\ast_2}`, the `c_*` concentrations, `i_Q`,
     `\dot{k}_e`, `[M_Q^0]`, the partition coefficients `P_*`, `q(c,t)`,
     and the stress values `s`, `s_0`;
   - isotopes: `n^0`, `n^{0k}`, `\alpha^{\ast_3}_{\ast_1\ast_2}`,
     `\beta`, `\gamma^0`;
   - population: `N`, `\dot{r}_N`, `\dot{r}_N^m`, and the chemostat rows
     `\dot{h}_m` and `X_r`;
   - general, not DEB-specific (out of scope): `B_x(a,b)`, `\Gamma(x)`,
     `\theta`, `\phi`, `\Phi`, `\dot{D}` (diffusivity).

   Kept but borderline, for review: `\dot{h}_N` (hazard rate for
   clutches); `\rho`, `\rho_h` (substrate binding and handling); and the
   unicellular/division rows (`\dot{h}_a`, `\dot{k}_E`, `l_d`, `L_d`,
   `V_d`, `t_d`, `t_D`).
2. **Rows flagged in `notes`.** Places where the list seems to disagree
   with the rules or with itself (for example `E_p` where `E_H^p` is
   expected). Per `AGENTS.md`, these are settled with Kooijman (2010),
   not by guessing. `j_\ast` without an added dot is settled: the
   letter's own dot is the rate dot (`docs/symbol-scope.md`).
3. **Duplicated symbols.** `x` (two meanings) and `\overline{\mu}_\ast`
   (chemical potential and molar Gibbs energy) appear twice in the list.
