/-
Part of kimihiro64/Robin1984 (https://github.com/kimihiro64/Robin1984) at commit
acab1a31f31e0499518a4416b63281e0b4838f9c, file Robin1984/Helpers/LCMPrimeSupport.lean. Copyright the Robin1984 authors.
Released under the Apache License, Version 2.0 (LICENSE.Robin1984); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/Robin1984/Helpers/LCMPrimeSupport.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
import Robin1984.Helpers.Lyapunov
import Robin1984.Mathlib.NumberTheory.Chebyshev.LcmSupport

/-!
## Provenance

- Classification: **Standard mathematical formalization**.
- Mathematical source: A conventional algebraic, analytic, order-theoretic, or finite-sum fact with no single author claimed.
- Formalization note: The fact is standard; its exact statement, chosen constants, and Lean proof are formalization work.
- PROVENANCE-END
-/

/-!
# Exact initial prime-tower support

The transition residence theorem starts after the terminal base packet.  This
module keeps the lower-layer events already active at that base explicit.
Their complete gain, together with the actual factorization tower tail, is
exactly the tower reserve of `lcmUpto P`.  Splitting the active gain into the
full lower-layer contribution and the exact prime-power correction is also an
equality, so no prime in `(sqrt P, P]` is assigned exponent one by an auxiliary
approximation.
-/

namespace Robin1984

noncomputable section

theorem factorization_lcmUpto_support_eq_primesUpToSet (P : Nat) :
    (Nat.lcmUpto P).factorization.support = Robin1984.primesUpToSet P := by
  rw [Nat.support_factorization_lcmUpto]
  ext p
  simp [Robin1984.primesUpToSet, Nat.mem_primesLE]


end

end Robin1984
