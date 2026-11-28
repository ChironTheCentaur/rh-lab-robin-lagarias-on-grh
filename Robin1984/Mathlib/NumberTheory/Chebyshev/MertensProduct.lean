/-
Part of kimihiro64/Robin1984 (https://github.com/kimihiro64/Robin1984) at commit
acab1a31f31e0499518a4416b63281e0b4838f9c, file Robin1984/Mathlib/NumberTheory/Chebyshev/MertensProduct.lean. Copyright the Robin1984 authors.
Released under the Apache License, Version 2.0 (LICENSE.Robin1984); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/Robin1984/Mathlib/NumberTheory/Chebyshev/MertensProduct.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
/-
Copyright (c) 2026 Jonas Whidden. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jonas Whidden
-/
module

public import Mathlib.NumberTheory.Chebyshev

/-!
# Finite Mertens products

This file defines the finite product of `1 - 1 / p` over primes up to a real
frontier and records its invariance under replacing that frontier by its
natural floor.
-/

@[expose] public section

namespace Chebyshev

noncomputable section

/-- The finite Mertens product over primes not exceeding the real frontier
`x`. -/
def mertensProduct (x : Real) : Real := by
  classical
  exact Finset.prod (Nat.primesLE (Nat.floor x))
    (fun p => 1 - 1 / (p : Real))

/-- The finite Mertens product is unchanged when a real frontier is replaced
by its natural floor. -/
theorem mertensProduct_natFloor (x : Real) :
    mertensProduct (Nat.floor x : Real) = mertensProduct x := by
  unfold mertensProduct
  simp only [Nat.floor_natCast]

end

end Chebyshev
