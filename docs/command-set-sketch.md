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
- `\dot{k}_J` is written `\kdot{J}`, not `\kJ`. `\kJ` is the `siunitx`
  name for kilojoule, and `\dot{k}` is used with other subscripts too.
- Brackets are plain `[ ]` and `\{ \}`, not `\left[ \right]`. The author
  left this choice to the agent. `\left` and `\right` add unwanted space
  next to the symbol and can change the bracket size; plain brackets
  match the notation document.
- Matrices and vectors are bold italic (`\boldsymbol`), as in the
  notation document.
- This set replaces the `shortnames` option of the kickoff plan.

- Unit commands (decided 2026-12-22, for version 0.2.0): each fixed symbol
  except `\Fm` has a second command for its usual unit; see
  [Units](#units-10).

## The set: 31 symbol commands and 10 unit commands

### Fixed symbols (11)

| Command | Output |
| --- | --- |
| `\pAm` | `\{\dot{p}_{Am}\}` |
| `\pXm` | `\{\dot{p}_{Xm}\}` |
| `\pM` | `[\dot{p}_M]` |
| `\pT` | `\{\dot{p}_T\}` |
| `\EG` | `[E_G]` |
| `\Em` | `[E_m]` |
| `\Fm` | `\{\dot{F}_m\}` |
| `\vc` (provisional) | `\dot{v}` |
| `\ha` | `\ddot{h}_a` |
| `\rB` | `\dot{r}_B` |
| `\Linf` | `L_\infty` |

`\{\dot{p}_{Xm}\}` is not in the notation document's symbol list. It
follows from its rules: process `X`, index `m` for maximum, braces for
"per surface area" (pp. 2, 4). The list has the molar form
`\{\dot{J}_{XAm}\}`.

### Families with an index (12)

| Command | Output | Example |
| --- | --- | --- |
| `\pdot{#1}` | `\dot{p}_{#1}` | `\pdot{A}` |
| `\Jdot{#1}` | `\dot{J}_{#1}` | `\Jdot{EA}` |
| `\kdot{#1}` | `\dot{k}_{#1}` | `\kdot{J}`, `\kdot{M}` |
| `\mubar{#1}` | `\overline{\mu}_{#1}` | `\mubar{E}` |
| `\kap{#1}` | `\kappa_{#1}` | `\kap{X}`, `\kap{R}` |
| `\matlvl{#1}` | `E_H^{#1}` | `\matlvl{b}` |
| `\vmatlvl{#1}` | `v_H^{#1}` | `\vmatlvl{b}` |
| `\umatlvl{#1}` | `u_H^{#1}` | `\umatlvl{b}` |
| `\Umatlvl{#1}` | `U_H^{#1}` | `\Umatlvl{b}` |
| `\Vmatlvl{#1}` (provisional) | `V_H^{#1}` | `\Vmatlvl{b}` |
| `\matratio{#1}` | `s_H^{#1}` | `\matratio{bp}` |
| `\repbufdens{#1}` | `[E_R^{#1}]` | `\repbufdens{j}` |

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

| Minerals | Output | Organic compounds | Output |
| --- | --- | --- | --- |
| `\nM` | `\boldsymbol{n}_{\mathcal{M}}` | `\nO` | `\boldsymbol{n}_{\mathcal{O}}` |
| `\etaM` | `\boldsymbol{\eta}_{\mathcal{M}}` | `\etaO` | `\boldsymbol{\eta}_{\mathcal{O}}` |
| `\JM` | `\dot{\boldsymbol{J}}_{\mathcal{M}}` | `\JO` | `\dot{\boldsymbol{J}}_{\mathcal{O}}` |
| `\muM` | `\overline{\boldsymbol{\mu}}_{\mathcal{M}}` | `\muO` | `\overline{\boldsymbol{\mu}}_{\mathcal{O}}` |

`\etaM` and `\etaO` are not in the symbol list. They follow from its
matrix `\boldsymbol{\eta}` (p. 12) and the indices for minerals and organic
compounds (p. 4).

With these, the mass balance on p. 13 is
`\boldsymbol{0} = \nM\JM + \nO\JO`.

### Units (10)

The name is the symbol command plus `unit`, so there is no unit to
remember.

| Command | Output |
| --- | --- |
| `\pAmunit`, `\pXmunit`, `\pTunit` | J d⁻¹ cm⁻² |
| `\pMunit` | J d⁻¹ cm⁻³ |
| `\EGunit`, `\Emunit` | J cm⁻³ |
| `\vcunit` | cm d⁻¹ |
| `\haunit` | d⁻² |
| `\rBunit` | d⁻¹ |
| `\Linfunit` | cm |

- The units are those of the AmP code (`spec/amp-names.csv`), with the
  unit symbols of the notation document (p. 14).
- `\Fm` has no unit command for now (decided 2026-12-22). Its dimension is
  `l^{2 or 3}L^{-2}t^{-1}` (p. 8), so the unit depends on the environment:
  the AmP unit, l d⁻¹ cm⁻², fits only a volume.
- The families have no unit commands: their units are short to type, for
  example `d^{-1}` for `\kdot{J}` and `J` for `\matlvl{b}`.
- One command with an argument, `\DEBunit{pM}`, was tried and rejected.
  It needs `\csname`, which `de-macro` does not expand, so the cleaned
  file does not compile.

## Names to decide with external feedback

The author wants outside opinions before fixing the names. The main
question is whether to shorten `dot` to `d` and `bar` to `b`. `level` is
already shortened to `lvl` (decided by the author, 2026-12-18).

| Current | Shorter |
| --- | --- |
| `\pdot`, `\Jdot`, `\kdot` | `\pd`, `\Jd`, `\kd` |
| `\mubar` | `\mub` |
| `\repbufdens` | `\repdens` |

Also to decide: the ending `unit` of the unit commands, whether `\Vmatlvl` is needed, and the names of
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

Tested on TeX Live 2022 (Editorial Manager) on 2026-12-22: all 31 commands
work on the four engines, and `de-macro` expands them.
