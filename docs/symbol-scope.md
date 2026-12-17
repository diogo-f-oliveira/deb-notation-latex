# Symbol scope (milestone 1)

Decisions by the author, 2026-12-13.

## Goal: few commands, not one per symbol

The package exists to make DEB papers easier to write by making DEB
symbols simpler to type. It is **not** meant to give every symbol its
own command: hundreds of commands are bloat, and hard to learn and
maintain.

What this means for the spec:

- `spec/symbols.csv` is the reference for what the notation looks like
  and what the package must be able to produce. A row is not a command.
- The command set is kept small. It is listed in
  `docs/command-set-sketch.md`.

## Which symbols the package covers

**For now: the standard DEB model and its typified models.** Symbols
for toxicology, isotopes and populations are left out of this version
and may come in a later one. General maths and statistics symbols and
diffusivity are left out because they are not DEB-specific. Fourteen
rarely used symbols are left out too (decided 2026-12-17).

- `spec/symbols.csv` holds the symbols in scope.
- `spec/symbols-deferred.csv` keeps the rows left out, with a `scope`
  column, so they need not be transcribed again:
  - `toxicology`, `isotopes`, `population`: deferred, may come back in a
    later version;
  - `rare`: rarely used; hazard rate for clutches, substrate binding and
    handling, the symbols for unicellulars and cell division, and the
    volume-specific maxima `[\dot{J}_{XAm}]` and `[\dot{p}_{Am}]`;
  - `general`: not DEB-specific (`B_x(a,b)`, `\Gamma(x)`, `\theta`,
    `\phi_{\underline{x}}`, `\Phi_{\underline{x}}`, `\dot{D}`); out of
    scope.

The package covers symbols for parameters and variables. Commands for
AmP data sets (for example `ab` or `Lp` in `mydata` files) may come in a
later version (decided 2026-12-16).

Two symbols are in scope although the notation list has no row for them
(decided 2026-12-16):

- `[E_R^j]`, the reproduction buffer density at a life-history event
  (AmP: `E_Rj`). It follows from `E_R` (p. 8), the bracket rule S5 and
  the event indices (p. 4). Kooijman (2010, p. 73) uses `[E_R]`.
- `V_H = U_H/(1-\kappa)`, a scaled maturity (dimension `tL^2`). Its source
  is the AmP code (`parscomp_st.m`). Kooijman (2010) uses `V_H` for other
  quantities: the volume of water (p. 83) and of an organ (p. 202).

## The dot on `j`

`j_\ast` (structure-specific flux, dimension `\#\#^{-1}t^{-1}`) is a rate
but is printed without an added dot in the notation document (pp. 2, 6,
8). The author's reading: the dot of the letter `j` itself serves as the
rate dot (rule S6), so `j` is written plain. The spec keeps `j_\ast` as
printed.
