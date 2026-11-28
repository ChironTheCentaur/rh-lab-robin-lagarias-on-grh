/-
Part of PrimeNumberTheoremAnd (https://github.com/AlexKontorovich/PrimeNumberTheoremAnd) at commit
127b50e33f6033e2147921167a117af96d9ba4ea, file PrimeNumberTheoremAnd/Mathlib/NumberTheory/LSeries/RiemannZetaStripBound.lean.
Copyright the PrimeNumberTheoremAnd contributors. Released under the Apache License, Version 2.0
(LICENSE.PrimeNumberTheoremAnd); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/pnt/PrimeNumberTheoremAnd/Mathlib/NumberTheory/LSeries/RiemannZetaStripBound.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
/-
Copyright (c) 2026 Matteo Cipollina. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Matteo Cipollina
-/
module

public import PrimeNumberTheoremAnd.Mathlib.NumberTheory.LSeries.RiemannZetaConvexity

/-!
# Strip bounds for the Riemann zeta function

Summary of strip bounds on `riemannZeta` used in `ZetaFiniteOrder` (finite order of
`completedRiemannZeta₀`). Proofs are in `RiemannZetaConvexity` and
`RiemannZetaAbelContinuation`.

## Main results

* `norm_riemannZeta_le`, `norm_zetaAbelContinuationFormula_le` :
  strip bounds on `zetaAbelContinuationDomain`
* `zetaAbelContinuationDomain`, `riemannZeta_eq_zetaAbelContinuationFormula` : Abel continuation API
* `norm_riemannZeta_shift_le` : linear bound for `ζ (s + 3/2 + it)` with `‖s‖ ≤ 1`
* `norm_riemannZeta_ratio_le_on_verticalLine`, `norm_riemannZeta_ratio_le_on_vertical_line` :
  vertical-line lower bounds via Euler products (see also `RiemannZeta`)
-/
