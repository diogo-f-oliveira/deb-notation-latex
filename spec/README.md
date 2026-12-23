# Symbol spec (milestone 1)

A reviewed list of the notation rules and symbols, written before any
package code. Status: **approved by the author on 2026-12-17.**

Source: `sources/DEB_notation.pdf`, "Notation of Dynamic Energy Budget
theory for metabolic organisation" (Kooijman), dated 2025/02/14 on its
title page ([online](https://www.bio.vu.nl/thb/deb/deblab/bib/Kooy2010_n.pdf);
the online file may be newer). Page numbers below are the printed page numbers in that
document (the title page is unnumbered, so printed page *n* is PDF page
*n* + 1).

## Files

| File | Content |
| --- | --- |
| `rules.md` | The notation rules, indices, expressions, signs and dimension symbols, each with its section and page |
| `commands.csv` | The package commands, one row each; `generate.lua` writes the package from it |
| `symbols.csv` | The rows of the "List of frequently used symbols" (pp. 7–13) in scope: standard model and typified models |
| `symbols-deferred.csv` | Rows left out: deferred (toxicology, isotopes, population), rarely used (`rare`) or not DEB-specific (`general`); same columns plus `scope`; see `docs/symbol-scope.md` |
| `amp-names.csv` | Names used in the AmP and DEBtool code, each mapped to a symbol where one exists |

A row is a symbol the package must be able to produce, not a command:
the package aims for a small command set (`docs/symbol-scope.md`).

Some rows are still specific or rarely used. The author accepts this:
most are short to type or covered by a family command, and the filtering
happens in the command set (`docs/command-set-sketch.md`), not here.

## `symbols.csv` columns

| Column | Meaning |
| --- | --- |
| `id` | Unique key for this row. Only a key: **not** a proposed macro name |
| `symbol` | The symbol as printed, in LaTeX math (no `$`). `\ast` stands for the wildcard `*` |
| `dim` | Dimension as printed, using the dimension symbols of p. 7 (see `rules.md`) |
| `class` | `c` constant, `v` variable, `f` function, as printed |
| `meaning` | The interpretation column, as printed |
| `definition` | The formula after the colon in the interpretation column, if any, in LaTeX. As printed, unless `notes` says it was corrected |
| `page` | Printed page of the notation document |
| `amp_name` | Name(s) in the AmP/DEBtool code, separated by `;`. In wildcard rows, `*` stands for an index. Empty: no name for this symbol in the files read for `amp-names.csv` |
| `notes` | Transcription notes and possible inconsistencies, for review |

The list was transcribed from rendered page images, because text
extraction from the PDF loses dots, bars and Greek letters. Rows are in
the order of the document. Nothing was added that the list does not
print; symbols that are only built from the rules (for example
`\{\dot{p}_{Xm}\}`) are not rows here and are discussed in
`docs/command-set-sketch.md`.

## `commands.csv`

One row per command, in the order of the manual's symbol table.

| Column | Meaning |
| --- | --- |
| `command` | Name, without the backslash |
| `args` | Number of arguments, all mandatory |
| `output` | What the command prints, in LaTeX; `#1` is the first argument |
| `example` | Arguments for the manual and the tests, in braces, for example `{A}`. Empty for a command without arguments |
| `group` | Heading in the symbol table |
| `symbol_id` | `id` in `symbols.csv`. Empty if no row there fits |
| `meaning` | Empty: looked up in `symbols.csv`, and the output must then be that row's symbol. Otherwise LaTeX text, in which `*` stands for the index |
| `dim` | Empty: looked up in `symbols.csv` |
| `source` | Needed when `meaning` is given. Empty: the page in `symbols.csv` |
| `unit` | Usual unit, for example `J d^{-1} cm^{-3}`. Makes a second command, named after this one plus `unit`. Only for commands without arguments. Empty: no unit command |
| `unit_source` | Needed when `unit` is given |

`generate.lua` knows the units `J`, `d` and `cm`. For another one, add
its `siunitx` name to the list there. The units are those of the AmP code
(`units` in `amp-names.csv`), written with the unit symbols of the notation
document (p. 14).

To rename, add or change a command, see [`CONTRIBUTING.md`](../CONTRIBUTING.md).

## `amp-names.csv`

Read on 2026-12-16 from `add-my-pet/DEBtool_M`, commit `3f71022`: the
core parameters of the typified models, the chemical parameters, the
compound parameters and the statistics. Names of data sets in
`mydata` files were not read. DEBtool_M is under the Free Public License
1.0.0.

| Column | Meaning |
| --- | --- |
| `amp_name` | Name in the code |
| `kind` | `primary`, `other parameter`, `chemical`, `compound` or `statistic` |
| `models` | Typified models with this core parameter (`all`: every typified model). Only for `primary` |
| `units`, `label` | As in the code; alternatives separated by a vertical bar. Empty if the code gives none |
| `match` | `row`: the symbol has its own row. `family`: built from the row in `symbol_id` with other indices. `none`: not in `symbols.csv` |
| `symbol_id` | `id` in `symbols.csv` |
| `source`, `notes` | File read, and differences from the notation document |

Names were matched by definition, not spelling. The same name can mean
different things:

| AmP name | Means | Not |
| --- | --- | --- |
| `t_E` | `t_{Em}`, maximum reserve residence time | `t_E`, the mean |
| `s_H` | `s_H^{bp}`, maturity ratio | `s_H`, rejuvenation stress coefficient |
| `k_E` (model `ssj`) | shrinking rate of structure | `\dot{k}_E`, specific-energy conductance |
| `h_a` | `\ddot{h}_a`, Weibull ageing acceleration | `\dot{h}_a`, for unicellulars |
| `E_m`, `F_m` | `[E_m]`, `\{\dot{F}_m\}` | `E_m`, `\dot{F}_m` |

Core parameters of typified models without their own row in the list:

- `E_Rj` (`hep`, `hax`) is `[E_R^j]`, the reproduction buffer density at
  a life-history event.
- `k_E` (`ssj`) is a rate (`1/d`), written `\dot{k}_E`.
- `s_j` (`hex`) is written as it is.

## Decisions and open points

1. **Scope (decided, `docs/symbol-scope.md`).** Standard and typified
   models now; toxicology, isotopes and population deferred; rarely
   used symbols, general maths and statistics symbols and diffusivity
   out. Rows moved to `symbols-deferred.csv`:
   - toxicology: `\dot{b}_\dagger`, `\dot{B}_\dagger^{\ast_1\ast_2}`,
     `B_\ast^{\ast_1\ast_2}`, the `c_*` concentrations, `i_Q`,
     `\dot{k}_e`, `[M_Q^0]`, the partition coefficients `P_*`, `q(c,t)`,
     and the stress values `s`, `s_0`;
   - isotopes: `n^0`, `n^{0k}`, `\alpha^{\ast_3}_{\ast_1\ast_2}`,
     `\beta`, `\gamma^0`;
   - population: `N`, `\dot{r}_N`, `\dot{r}_N^m`, and the chemostat rows
     `\dot{h}_m` and `X_r`;
   - general, not DEB-specific (out of scope): `B_x(a,b)`, `\Gamma(x)`,
     `\theta`, `\phi`, `\Phi`, `\dot{D}` (diffusivity);
   - rarely used: `\dot{h}_N` (hazard rate for clutches); `\rho`,
     `\rho_h`, `t_h`, `\tau_h` (substrate binding and handling); the
     unicellular/division rows (`\dot{h}_a`, `\dot{k}_E`, `l_d`, `L_d`,
     `V_d`, `t_d`, `t_D`); and the volume-specific maxima
     `[\dot{J}_{XAm}]` and `[\dot{p}_{Am}]`, defined with `L_d`.
2. **Rows flagged in `notes`.** Places where the list seems to disagree
   with the rules or with itself. Per `AGENTS.md`, these are settled with
   Kooijman (2010), not by guessing. Settled: the `E_p` printed in the
   definition of `U_H^p` is a typo for `E_H^p` (book p. 66), corrected in
   `symbols.csv`. `j_\ast` without an added dot is settled: the
   letter's own dot is the rate dot (`docs/symbol-scope.md`).
3. **Duplicated symbols.** `x` (two meanings) and `\overline{\mu}_\ast`
   (chemical potential and molar Gibbs energy) appear twice in the list.
