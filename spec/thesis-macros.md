# Thesis macros mapped to the spec

Each command in `sources/phd_thesis_deb_macros.tex` against
`symbols.csv` (by `id`) and `rules.md`. "Built from rules" means the
symbol has no row in the list but follows from the rules cited.

## DEB symbols

| Thesis macro | Output | Match | Notes |
| --- | --- | --- | --- |
| `\pAm` | `\{\dot{p}_{Am}\}` | `surf_p_Am` | |
| `\pXm` | `\{\dot{p}_{Xm}\}` | Built from rules: `p_star` with process `X` (feeding, p. 4), `m` maximum (p. 4), braces per surface area (S5) | Not in the list. The list has the molar form `\{\dot{J}_{XAm}\}` (`surf_J_XAm`), with index order `XAm` rather than `Xm`. |
| `\Linf` | `L_\infty` | `L_inf` | |
| `\Winf` | `W_\infty` | None | Not in the list. The list has `W_w` (wet weight) and uses `W_w^\infty` in `omega_R` (p. 13); by S11 a weight in grams needs its `w` or `d` index. |
| `\rB` | `\dot{r}_B` | `r_B` | |
| `\pM` | `[\dot{p}_M]` | `vol_p_M` | Thesis uses `\left[ \right]`, which changes bracket size. |
| `\EG` | `[E_G]` | `vol_E_G` | Same `\left[ \right]` note. |
| `\etaO` | `\boldsymbol{\eta}_{\mathcal{O}}` (via `\bm`) | Built from rules: `eta_matrix` (p. 12), bold (S9), index `\mathcal{O}` organic compounds (p. 4) | Not a row; the parallel `\boldsymbol{n}_{\mathcal{O}}` appears on p. 13. |
| `\etaM` | `\boldsymbol{\eta}_{\mathcal{M}}` | As `\etaO`, index `\mathcal{M}` minerals | |
| `\nO` | `\mathbf{n}_{\mathcal{O}}` | `n_matrix`; the partitioned form is printed on pp. 6 and 13 | The document's bold is bold math italic (`\boldsymbol`); `\mathbf` gives upright bold. |
| `\nM` | `\mathbf{n}_{\mathcal{M}}` | As `\nO` | Same `\mathbf` note. |
| `\p{#1}` | `\dot{p}_{#1}` | `p_star` | |
| `\kap{#1}` | `\kappa_{#1}` | `kappa` and the `kappa_*` rows; rule S14 | |
| `\mub{#1}` | `\Bar{\mu}_{#1}` | `mubar_star` | The document uses a full overbar (`\overline`); `\Bar` is an accent of fixed width. Visual difference to decide. |
| `\muX` | `\Bar{\mu}_X` | `mubar_star` with `X` (food, p. 4) | |
| `\matlevel{#1}` | `E_H^{#1}` | `E_Hb`, `E_Hj`, `E_Hp` | |
| `\ha` | `\ddot{h}_a` | `hdd_a` | |
| `\kJ` | `\dot{k}_J` | `k_J` | |
| `\vhb` | `v_H^b` | `v_Hb` | |
| `\Einit` | `[E]_{\mathrm{entry}}` | None | Thesis-specific. No `entry` index in the document; an index on the outside of the brackets is not used there either (compare `[E_b]`). |
| `\xicmin` | `\xi_C^{\min}` | None | The list has only `\xi_E^W` (`xi_EW`). |
| `\fLit` | `f_{\mathrm{lit}}` | None | `f` exists (`f`); the `lit` index is thesis-specific. |

## Chemistry shorthands

These print chemical formulas with `mhchem`, not DEB symbols. The
compound indices `C`, `H`, `O`, `N` (p. 4) name the same compounds, but
the document defines no command or symbol for the formulas themselves.

| Thesis macro | Output | Notes |
| --- | --- | --- |
| `\carbondioxide` | `\ce{CO_2}` | Compound index `C` |
| `\water` | `\ce{H_2O}` | Compound index `H` |
| `\oxygen` | `\ce{O_2}` | Compound index `O` |
| `\hydrogen` | `\ce{H_2}` | No compound index; `H` is water as a compound and hydrogen as an element (p. 5) |
| `\nwaste` | `\ce{\textsc{N-Waste}}` | Compound index `N`, nitrogen-waste |

## Units

| Thesis macro | Output | Notes |
| --- | --- | --- |
| `\Cmol` (`siunitx` unit) | C-mol | C-mole is used in rule S10 (p. 3) and Units (pp. 14–15). |

## Without a match

`\Winf`, `\Einit`, `\xicmin`, `\fLit`. `\pXm`, `\etaO` and `\etaM` have
no row but follow from the rules.
