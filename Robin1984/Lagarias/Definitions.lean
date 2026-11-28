/-
Part of kimihiro64/Robin1984 (https://github.com/kimihiro64/Robin1984) at commit
acab1a31f31e0499518a4416b63281e0b4838f9c, file Robin1984/Lagarias/Definitions.lean. Copyright the Robin1984 authors.
Released under the Apache License, Version 2.0 (LICENSE.Robin1984); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/Robin1984/Lagarias/Definitions.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.NumberTheory.Harmonic.Defs
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
## Provenance

- Classification: **Direct source formalization**.
- Mathematical source: Jeffrey C. Lagarias, An Elementary Problem Equivalent
  to the Riemann Hypothesis (2001).
- Formalization note: The criterion is stated with Mathlib's harmonic numbers,
  divisor sum, and Riemann-hypothesis predicate.
- PROVENANCE-END
-/

/-!
# Lagarias' elementary criterion

This is the project-local statement corresponding to Problem E in Lagarias
(2001).
-/

namespace Robin1984

open scoped ArithmeticFunction.sigma

/-- Lagarias' elementary divisor-sum criterion. -/
def LagariasElementaryCriterion : Prop :=
  forall n : Nat,
    0 < n ->
      ((ArithmeticFunction.sigma 1 n : Nat) : Real) <=
        (harmonic n : Real) +
          Real.exp (harmonic n : Real) * Real.log (harmonic n : Real)

end Robin1984
