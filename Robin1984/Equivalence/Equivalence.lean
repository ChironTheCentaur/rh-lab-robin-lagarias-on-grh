/-
Part of kimihiro64/Robin1984 (https://github.com/kimihiro64/Robin1984) at commit
acab1a31f31e0499518a4416b63281e0b4838f9c, file Robin1984/Equivalence/Equivalence.lean. Copyright the Robin1984 authors.
Released under the Apache License, Version 2.0 (LICENSE.Robin1984); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/Robin1984/Equivalence/Equivalence.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
import Robin1984.Equivalence.LargeHeightRobin
import Robin1984.Finite.FiniteComplete
import Robin1984.NicolasLandau.NicolasLandauRobinBridge
/-!
## Provenance

- Classification: **Direct source formalization**.
- Mathematical source: Guy Robin, Grandes valeurs de la fonction somme des diviseurs et hypothese de Riemann (1984).
- Formalization note: The retained statement or source-level argument is Robin's; the Lean encoding, exact constants, and proof decomposition are the formalization authors' work.
- PROVENANCE-END
-/

/-!
# Robin's 1984 equivalence

The finite range is unconditional. RH -> Robin uses RH only for the analytic tail.
Robin -> RH is the proved Nicolas-Landau oscillation argument.
-/

namespace Robin1984

theorem nativeRobinInequalityAll_of_riemannHypothesis (hRH : RiemannHypothesis) :
    Robin1984.Core.NativeRobinInequalityAll := by
  intro n hn
  by_cases hLarge : 74500 <= Real.log (n : Real)
  . exact nativeRobinInequality_of_RH_large_log hRH hLarge
  . exact nativeRobinInequality_finite_log hn (lt_of_not_ge hLarge)


theorem riemannHypothesis_iff_nativeRobinInequalityAll :
    RiemannHypothesis <-> Robin1984.Core.NativeRobinInequalityAll :=
  Iff.intro nativeRobinInequalityAll_of_riemannHypothesis
    riemannHypothesis_of_nativeRobinInequalityAll

end Robin1984
