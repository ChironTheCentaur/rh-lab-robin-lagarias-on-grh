/-
Part of kimihiro64/Robin1984 (https://github.com/kimihiro64/Robin1984) at commit
acab1a31f31e0499518a4416b63281e0b4838f9c, file Robin1984/Mathlib/NumberTheory/Chebyshev/LcmSupport.lean. Copyright the Robin1984 authors.
Released under the Apache License, Version 2.0 (LICENSE.Robin1984); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/Robin1984/Mathlib/NumberTheory/Chebyshev/LcmSupport.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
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
# Factorization support of the least common multiple up to a bound

This file identifies the support of the prime factorization of `Nat.lcmUpto n`
with the primes at most `n`.
-/

@[expose] public section

namespace Nat

/-- The prime factorization of `lcmUpto n` is supported exactly on the primes
at most `n`. -/
theorem support_factorization_lcmUpto (n : ℕ) :
    (lcmUpto n).factorization.support = primesLE n := by
  rw [support_factorization, primeFactors_lcmUpto]

end Nat
