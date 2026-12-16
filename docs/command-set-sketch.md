# Command set: sketch

**Status: content agreed with the author on 2026-12-16; names open until
external feedback.** Based on `spec/symbols.csv` and the goal in
`docs/symbol-scope.md`: a few commands that make DEB papers easier to
write, not one per symbol.

## Decisions

- The set covers the symbols below. All others are written in plain
  LaTeX, combined with these commands where useful, for example
  `[\pdot{S}]`.
- No single-letter command names.
- `\kJ` becomes `\kdot{J}`. `\kJ` is also the `siunitx` name for
  kilojoule, and `\dot{k}` is used with other subscripts too.
- Brackets are plain `[ ]` and `\{ \}`, not `\left[ \right]`. The author
  left this choice to the agent. `\left` and `\right` add unwanted space
  next to the symbol and can change the bracket size; plain brackets
  match the notation document.
- Matrices and vectors are bold italic (`\boldsymbol`), as in the
  notation document. The thesis uses upright `\mathbf` for `\nM` and
  `\nO`.
- This set replaces the `shortnames` option of the kickoff plan.

## The set: 31 commands

"Thesis" gives the name in `sources/phd_thesis_deb_macros.tex`.

### Fixed symbols (11)

| Command | Output | Thesis |
| --- | --- | --- |
| `\pAm` | `\{\dot{p}_{Am}\}` | same |
| `\pXm` | `\{\dot{p}_{Xm}\}` | same |
| `\pM` | `[\dot{p}_M]` | same |
| `\pT` | `\{\dot{p}_T\}` | |
| `\EG` | `[E_G]` | same |
| `\Em` | `[E_m]` | |
| `\Fm` | `\{\dot{F}_m\}` | |
| `\vc` (provisional) | `\dot{v}` | |
| `\ha` | `\ddot{h}_a` | same |
| `\rB` | `\dot{r}_B` | same |
| `\Linf` | `L_\infty` | same |

`\{\dot{p}_{Xm}\}` is not in the notation document's symbol list. It
follows from its rules: process `X`, index `m` for maximum, braces for
"per surface area" (`spec/thesis-macros.md`).

### Families with an index (12)

| Command | Output | Example | Thesis |
| --- | --- | --- | --- |
| `\pdot{#1}` | `\dot{p}_{#1}` | `\pdot{A}` | `\p` |
| `\Jdot{#1}` | `\dot{J}_{#1}` | `\Jdot{EA}` | |
| `\kdot{#1}` | `\dot{k}_{#1}` | `\kdot{J}`, `\kdot{M}` | `\kJ` |
| `\mubar{#1}` | `\overline{\mu}_{#1}` | `\mubar{E}` | `\mub`, `\muX` |
| `\kap{#1}` | `\kappa_{#1}` | `\kap{X}`, `\kap{R}` | same |
| `\matlevel{#1}` | `E_H^{#1}` | `\matlevel{b}` | same |
| `\vmatlevel{#1}` | `v_H^{#1}` | `\vmatlevel{b}` | `\vhb` |
| `\umatlevel{#1}` | `u_H^{#1}` | `\umatlevel{b}` | |
| `\Umatlevel{#1}` | `U_H^{#1}` | `\Umatlevel{b}` | |
| `\Vmatlevel{#1}` (provisional) | `V_H^{#1}` | `\Vmatlevel{b}` | |
| `\matratio{#1}` | `s_H^{#1}` | `\matratio{bp}` | |
| `\repbufdens{#1}` | `[E_R^{#1}]` | `\repbufdens{j}` | |

- `v_H`, `u_H` and `U_H` are the symbols the notation document calls
  "scaled maturity" (p. 11). `V_H` is a fourth one, from the AmP code. The author
  is unsure it is needed, because the book uses `V_H` for other
  quantities; it is kept for now.
  `e_H^b` and `e_H^p`, scaled maturity *density* (p. 8), are not included.
- `\matratio` is the maturity ratio (p. 10). `s_H` without an index is the
  rejuvenation stress coefficient, written in plain LaTeX.
- `\repbufdens` is the reproduction buffer density at a life-history event.
- `\kdot{E}` also covers the AmP parameter `k_E` of model `ssj`.

`docs/symbol-scope.md` gives the sources for `V_H` and `[E_R^j]`.

### Matrices and vectors (8)

| Minerals | Output | Organic compounds | Output | Thesis |
| --- | --- | --- | --- | --- |
| `\nM` | `\boldsymbol{n}_{\mathcal{M}}` | `\nO` | `\boldsymbol{n}_{\mathcal{O}}` | same |
| `\etaM` | `\boldsymbol{\eta}_{\mathcal{M}}` | `\etaO` | `\boldsymbol{\eta}_{\mathcal{O}}` | same |
| `\JM` | `\dot{\boldsymbol{J}}_{\mathcal{M}}` | `\JO` | `\dot{\boldsymbol{J}}_{\mathcal{O}}` | |
| `\muM` | `\overline{\boldsymbol{\mu}}_{\mathcal{M}}` | `\muO` | `\overline{\boldsymbol{\mu}}_{\mathcal{O}}` | |

With these, the mass balance on p. 13 is
`\boldsymbol{0} = \nM\JM + \nO\JO`.

## Names to decide with external feedback

The author wants outside opinions before fixing the names. The main
question is whether to shorten `dot` to `d`, `bar` to `b`, and `level` to
`lvl` or `l`:

| Current | Shorter |
| --- | --- |
| `\pdot`, `\Jdot`, `\kdot` | `\pd`, `\Jd`, `\kd` |
| `\mubar` | `\mub` (the thesis name) |
| `\matlevel` | `\matlvl` or `\matl` |
| `\vmatlevel`, `\umatlevel`, `\Umatlevel`, `\Vmatlevel` | `\vmatlvl`, … or `\vmatl`, … |
| `\repbufdens` | `\repdens` |

Also to decide: whether `\Vmatlevel` is needed, and the names of
`\matratio` and `\vc`. `\vdot` is not available, because the
`physics` package defines it.

## Checks

Run on 2026-12-16 with TeX Live 2026:

- A demo with all 31 commands compiles with LaTeX (DVI), pdfLaTeX,
  XeLaTeX and LuaLaTeX.
- No name, current or shorter, is taken with `elsarticle`, `amsmath`,
  `amssymb`, `mathtools`, `bm`, `siunitx`, `physics`, `mhchem` and
  `hyperref` loaded.
- `de-macro` expands all 31. The expanded demo compiles and its PDF has
  the same text as the original.
- Compared with AmP (`spec/amp-names.csv`): every core parameter of the
  standard model that has a dot, brackets or braces can be written with
  the set: `\Fm`, `\vc`, `\pM`, `\pT`, `\kdot{J}`, `\EG` and `\ha`. The
  other fixed symbols are AmP compound parameters or statistics: `\pAm`,
  `\pXm`, `\Em`, `\rB` and `\Linf`. The extra core parameters of the
  typified models can also be written with the set or in plain LaTeX.

Not tested: TeX Live 2022 (Editorial Manager).
