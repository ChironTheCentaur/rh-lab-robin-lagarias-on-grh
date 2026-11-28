/-
Part of kimihiro64/Robin1984 (https://github.com/kimihiro64/Robin1984) at commit
acab1a31f31e0499518a4416b63281e0b4838f9c, file Robin1984/NicolasLandau/LandauMellinPrinciple.lean. Copyright the Robin1984 authors.
Released under the Apache License, Version 2.0 (LICENSE.Robin1984); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/Robin1984/NicolasLandau/LandauMellinPrinciple.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
import Robin1984.Mathlib.Probability.Moments.MGFAnalyticContinuation

/-!
## Provenance

- Classification: **Direct source formalization**.
- Mathematical source: Jean-Louis Nicolas (1983), Landau's oscillation principle, and Guy Robin's use of that argument (1984).
- Formalization note: The retained mathematical step reconstructs the cited Nicolas--Landau argument; module boundaries and Lean proof engineering are original to this formalization.
- PROVENANCE-END
-/

/-!
# Landau's positive-transform principle

Compatibility declarations for the project-independent Landau transform
lemmas maintained in the Mathlib candidate layer.
-/

namespace Robin1984

/-- Compatibility alias for the upstream-ready moment-series criterion. -/
alias mem_integrableExpSet_add_of_summable_moments :=
  ProbabilityTheory.mem_integrableExpSet_add_of_summable_moments

/-- Compatibility alias for analytic continuation on a ball. -/
alias mem_integrableExpSet_add_of_analyticContinuationOnBall :=
  ProbabilityTheory.mem_integrableExpSet_add_of_analyticContinuationOnBall

/-- Compatibility alias for strict crossing of the convergence frontier. -/
alias integrableExpSet_strict_crossing_of_analyticContinuationOnBall :=
  ProbabilityTheory.integrableExpSet_strict_crossing_of_analyticContinuationOnBall

/-- Compatibility alias for Landau's strict local frontier conclusion. -/
alias exists_integrableExpSet_gt_of_analyticContinuationAt :=
  ProbabilityTheory.exists_integrableExpSet_gt_of_analyticContinuationAt

end Robin1984
