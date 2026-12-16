# Notation rules

Summarized from `sources/DEB_notation.pdf` (dated 2025/02/14). Each item
gives the section and printed page. The summaries are mine; the document
is the authority. Symbols are written in LaTeX; `\ast` is the wildcard
`*`.

## Symbols (pp. 1–4)

The document numbers these rules 1–15 under the heading "Symbols".

| Rule | Page | Rule in short |
| --- | --- | --- |
| S1 | 1 | Symbols that differ only in their indices have the same dimension (for example `M_E` and `M_V` are both moles). Called the most important rule. |
| S2 | 1 | The meaning of the leading character is unrelated to that of an index character: `M` in `M_E` is mass, in `\dot{k}_M` it is maintenance. |
| S3 | 1 | Some lowercase symbols are scaled versions of uppercase ones: {e, E}, {m, M}, {j, J}, {l, L}, {u, U}, {w, W}, {x, X}. Not strict: {d, D}, {f, F}, {k, K}, {p, P} are unrelated. Time `t` and temperature `T` are an exception. |
| S4 | 2 | Structure `V` is special: structural volume `V_V` is written `V`, reserve energy `E_E` is written `E`. `E_V` and `V_E` are meaningful. |
| S5 | 2 | Per unit of structural volume: square brackets, `[M_\ast] = M_\ast/V`. Per unit of structural surface area: braces, `\dot{p}_\ast = \{\dot{p}_\ast\}L^2 = [\dot{p}_\ast]L^3`. Per unit of weight: angle brackets `\langle\,\rangle`, with indices `w` and `d` for wet and dry weight. `m_{\ast_1\ast_2} = M_{\ast_1}/M_{\ast_2}`; when `\ast_2` is structure the index is dropped (`m_E`). `j_{\ast_1\ast_2} = \dot{J}_{\ast_1\ast_2}/M_V`. Yields `y_{\ast_1\ast_2} = \dot{J}_{\ast_1\ast_3}/\dot{J}_{\ast_2\ast_3}`. Chemical indices `n_{\ast_1\ast_2}`: element `\ast_1` in compound `\ast_2`. |
| S6 | 2 | Rates have dots, meaning only the dimension "per time", never a derivative. In scaled time `\tau` the dot is removed. `\dot{r}`: growth; `\dot{k}`: neutral or decay; `\dot{h}`: events per time (hazard). Age `a` is a time with `a = 0` at start of development. |
| S7 | 2 | Molar values have an overbar, for example `\overline{\mu}_E`. |
| S8 | 2 | Random variables are underscored, `\underline{x}`. `\underline{x} \mid \underline{x} > x` is the conditional variable. Used with `\Pr\{\}`, `\phi()` and `\Phi()`. |
| S9 | 2 | Vectors and matrices are bold. A bold number is a vector or matrix of that value: `\dot{\boldsymbol{J}}\boldsymbol{1}`, `\boldsymbol{1}^T\dot{\boldsymbol{J}}`, `\boldsymbol{x} = \boldsymbol{0}`. |
| S10 | 3 | Organic compounds are quantified in C-moles. Moles can only be added if composition is equal; weights always can. |
| S11 | 3 | Mass in moles is `M`, mass in grams is `W`. |
| S12 | 3 | Mass–mass couplers (yield coefficients): lowercase `y` constant and non-negative; uppercase `Y` may vary and be negative. `Y_{VE} = \dot{J}_{EG}/\dot{J}_{VG}`; `y_{EV} = y_{VE}^{-1}`. Yield indices are types of mass, not processes. |
| S13 | 3 | Energy–mass couplers `\mu_{\ast_1\ast_2} = \dot{p}_{\ast_1}/\dot{J}_{\ast_2\ast_1}` (process `\ast_1`, mass type `\ast_2`); mass–energy couplers `\eta_{\ast_2\ast_1} = \mu_{\ast_1\ast_2}^{-1}` (index order swaps); `\zeta_{\ast_1\ast_2} = \overline{\mu}_E m_{Em}/\mu_{\ast_2\ast_1}`. |
| S14 | 3 | Energy–energy couplers `\kappa_{\ast_1\ast_2} = \dot{p}_{\ast_1}/\dot{p}_{\ast_2}`. Coupler table: mass–mass `y_{t_1t_2}`, mass–energy `\eta_{t_1p_2}`, energy–mass `\mu_{p_1t_2}`, energy–energy `\kappa_{p_1p_2}` (`t` type, `p` process). Plain `\kappa` when `\dot{p}_{\ast_1} = \dot{p}_S + \dot{p}_G` and `\dot{p}_{\ast_2} = \dot{p}_C`. Defines `\kappa_X = \kappa_{AF}`, `\kappa_E`, `\kappa_G`, `\kappa_R`. `\kappa \in (0, 1)`. `f` is a scaled flux, not a `\kappa`. |
| S15 | 4 | Scaled maturity `v_H` is named for `v_H = l_b^3` when `k = 1`. Its likeness to `\dot{v}` is acknowledged as unhappy. |

## Indices (pp. 4–5)

- The index of `V`, `E` and `M` is a compound type (p. 4).
- `[E_G]` is a named exception: `G` is a process. It would better be
  `[E_V]/\kappa_G`, with `[E_V] = \overline{\mu}_V[M_V]` (p. 4).
- The index of `a` is a life-history event; that of `\dot{p}` a process
  (p. 4).
- Indices are concatenated in a meaningful order: `\dot{J}_{EA}` is the
  flux of reserve `E` in assimilation `A`; `y_{VE}` is `V` on `E` (p. 4).

### Indices with a fixed meaning (p. 4)

| Index | Meaning |
| --- | --- |
| `\ast` | Wildcard: any other symbol can be substituted. As superscript: equilibrium value |
| `'` | Scaling, as superscript |
| `i`, `j` | Counters for types or species, 1, 2, … |
| `m` | Maximum (`\dot{p}_{Am}` is the maximum of `\dot{p}_A`) |
| `+` | Sum of elements (`V_+ = \sum_i V_i`) or addition (`X_{i+1}`). As superscript of a compound flux: accepted by the SU |
| `-` | As superscript of a compound flux: rejected by the SU |
| `T` | As superscript: transposition |

### Compounds (p. 4)

| Index | Compound | Index | Compound |
| --- | --- | --- | --- |
| `C` | carbon dioxide | `C-` | bicarbonate |
| `D` | damage compound | `E` | reserve |
| `E_\dagger` | dead reserve | `H` | water |
| `\mathcal{M}` | minerals | `N` | nitrogen-waste |
| `N_H` | ammonia | `N_O` | nitrate |
| `O` | dioxygen | `\mathcal{O}` | organic compounds |
| `P` | product (faeces) | `Q` | toxicant, damage inducer |
| `R` | reproduction reserve | `V` | structure |
| `V_\dagger` | dead structure | `X` | food |

### Processes (p. 4)

| Index | Process | Index | Process |
| --- | --- | --- | --- |
| `F` | searching | `X` | feeding |
| `A` | assimilation | `C` | mobilisation |
| `D` | dissipation | `E` | excretion |
| `H` | maturation | `G` | growth |
| `J` | maturity maintenance | `M` | volume-linked somatic maintenance |
| `R` | reproduction | `S` | somatic maintenance |
| `T+` | dissipating heat | `T` | surface-linked somatic maintenance |

### Life-history events (p. 4)

| Index | Event | Index | Event |
| --- | --- | --- | --- |
| `0` | start of development | `h` | hatching |
| `b` | birth | `s` | start of acceleration |
| `j` | end of acceleration | `x` | weaning/fledging |
| `p` | puberty | `e` | emergence |
| `i` | "infinite" | `m` | death |

### Life stages (p. 4)

`e` embryo, `j` juvenile, `a` adult, `n` post-natal.

### Indices with more than one meaning (pp. 4–5)

Context decides. `\mathcal{M}` is minerals and also morph (shape, as in
`\delta_{\mathcal{M}}`). `X` is food (compound) and feeding (process).
`C` is carbon dioxide (compound) and mobilisation (process). `H` is the
element hydrogen, the compound water and maturity (a type with no mass
or energy). Maturation `H` and growth `G` keep their symbols when
negative (rejuvenation, shrinking). There is no label for change in
total body weight.

## Expressions (pp. 5–6)

| Item | Page | Content |
| --- | --- | --- |
| E1 | 5 | `(x - y)_+ \equiv \max\{0, x - y\}`. `\equiv` means "is by definition". |
| E2 | 5 | Logical boolean in parentheses, value 1 if true, 0 if false: `(x < x_s)`. |
| E3 | 6 | Operators, below. |

| Operator | Meaning |
| --- | --- |
| `\frac{d}{dt}X\vert_{t_1}` | derivative of `X` with respect to `t` at `t = t_1` |
| `\frac{\partial}{\partial t}X\vert_{t_1}` | partial derivative |
| `\mathcal{E}g(\underline{x})` | expectation |
| `\mathrm{var}\,\underline{x}` | variance |
| `\mathrm{cv}\,\underline{x}` | coefficient of variation, `\sqrt{\mathrm{var}\,\underline{x}}/\mathcal{E}\underline{x}` |
| `\boldsymbol{x}^T` | transpose |
| `\vdots` or `,` | concatenation of matrices across columns, `\boldsymbol{n} = (\boldsymbol{n}_{\mathcal{M}} \vdots \boldsymbol{n}_{\mathcal{O}})` |
| `;` | concatenation across rows |
| `\mathbf{diag}(\boldsymbol{x})` | diagonal matrix from vector `\boldsymbol{x}` |
| `\det(\boldsymbol{A})` | determinant |

## Signs (p. 6)

- Fluxes of appearing compounds (individual plus environment) are
  usually positive, disappearing ones negative; such fluxes have a single
  compound index. With a process index too (`\dot{J}_{EC}`) the flux is
  usually positive.
- Parameters are always positive. `y` are parameters; `Y` are flux
  ratios and may be negative: `Y_{VE}^G = -y_{VE}`, `y_{VE} > 0`.
- `j`, `\dot{h}` and `\dot{p}` are always positive.

## Dimensions and classes (pp. 6–7)

Parameter kinds: primary, compound, environmental, auxiliary (p. 6).

Dimension symbols used in the `dim` column (p. 7). They are
abbreviations, distinct from the symbols in the list:

| Symbol | Dimension |
| --- | --- |
| `-` | no dimension |
| `t` | time |
| `\#` | number (mole) |
| `L` | length (of individual) |
| `l` | length (of environment) |
| `m` | mass (weight) |
| `e` | energy (`\equiv ml^2t^{-2}`) |
| `T` | temperature |

Classes: `c` constant, `v` variable, `f` function. The class is a
default, not a strict property (p. 7).

## Notational elaborations (p. 13)

Atom conservation `\boldsymbol{0} = \boldsymbol{n}_{\mathcal{M}}\dot{\boldsymbol{J}}_{\mathcal{M}} + \boldsymbol{n}_{\mathcal{O}}\dot{\boldsymbol{J}}_{\mathcal{O}}`
gives `\dot{\boldsymbol{J}}_{\mathcal{M}} = \boldsymbol{y}_{\mathcal{M}\mathcal{O}}\dot{\boldsymbol{J}}_{\mathcal{O}}`
with `\boldsymbol{y}_{\mathcal{M}\mathcal{O}} = -\boldsymbol{n}_{\mathcal{M}}^{-1}\boldsymbol{n}_{\mathcal{O}}`,
a 4×4 matrix of `y_{\ast_1\ast_2}` with rows `C, H, O, N` and columns
`X, V, E, P` (standard DEB model).

## Changes between book editions (pp. 13–14)

The document lists symbol changes from the first to the second edition
(p. 13) and from the second to the third (pp. 13–14). Third-edition
changes: heating length `L_T` (was `L_h`), saturation coefficient `K`
(was `X_K`), `L` is volumetric structural length and `L_w` physical
length. The package follows the third edition.

## Units (pp. 14–15)

SI units are used where possible. Year: `a` for dates before present,
`yr` for periods (p. 14). Preferred units for individuals: `d` time,
`d^{-1}` rate, `cm` length, `cm d^{-1}` conductance, `J` energy,
`J d^{-1}` energy flux, `mol` mass, `mol d^{-1}` mass flux. Grams only
when composition can change; generalised compounds in C-mole, written
"mol" (pp. 14–15).

## What this means for the package

My reading, for discussion; not a recorded decision.

1. Decorations carry dimension (S5–S7, S9): dot, double dot, overbar,
   brackets, braces, angles, bold and underscore are part of the symbol,
   so each package command should produce the full decorated form.
2. The wildcard (`\ast`) rows describe families. Commands for families
   would take the index as an argument, as the thesis macros `\p` and
   `\kap` already do.
3. The document sets indices in math italic (`E_H`, `\dot{p}_{Am}`),
   and uses calligraphic `\mathcal{M}` and `\mathcal{O}`. Word-like
   upright indices in the thesis (`\mathrm{entry}`, `\mathrm{lit}`) do
   not come from the document.
