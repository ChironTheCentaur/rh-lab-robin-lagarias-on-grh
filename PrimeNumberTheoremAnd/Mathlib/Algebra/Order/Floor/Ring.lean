/-
Part of PrimeNumberTheoremAnd (https://github.com/AlexKontorovich/PrimeNumberTheoremAnd) at commit
127b50e33f6033e2147921167a117af96d9ba4ea, file PrimeNumberTheoremAnd/Mathlib/Algebra/Order/Floor/Ring.lean.
Copyright the PrimeNumberTheoremAnd contributors. Released under the Apache License, Version 2.0
(LICENSE.PrimeNumberTheoremAnd); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/pnt/PrimeNumberTheoremAnd/Mathlib/Algebra/Order/Floor/Ring.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
module

public import Mathlib.Algebra.Order.Floor.Ring

/-!
# Floor and fractional-part estimates

Small floor-ring lemmas used by summation and Abel-continuation arguments.
-/

@[expose] public section

namespace Int

variable {R : Type*} [Ring R] [LinearOrder R] [IsOrderedRing R] [FloorRing R]

theorem fract_abs_le_one (a : R) : |fract a| ≤ 1 := by
  rw [abs_fract]
  exact (fract_lt_one a).le

end Int
