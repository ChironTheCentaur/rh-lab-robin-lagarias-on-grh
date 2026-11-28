/-
Part of kimihiro64/Robin1984 (https://github.com/kimihiro64/Robin1984) at commit
acab1a31f31e0499518a4416b63281e0b4838f9c, file Robin1984/Finite/RobinFiniteStartupComplete.lean. Copyright the Robin1984 authors.
Released under the Apache License, Version 2.0 (LICENSE.Robin1984); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/Robin1984/Finite/RobinFiniteStartupComplete.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
import Robin1984.Finite.RobinFiniteStartupCATangent7560
import Robin1984.Finite.RobinFiniteStartupFactorCertificateLengths
/-!
## Provenance

- Classification: **Primarily project-original**.
- Mathematical source: Robin (1984) supplies the exceptional cutoff and finite proof obligation.
- Formalization note: The rational certificate formats, interval partition, tangent argument, and exact startup verification are primarily project-authored.
- PROVENANCE-END
-/

/-!
# Complete finite Robin startup

The exact factor certificates cover `5041 <= n < 7560`.  The common CA
tangent covers `7560 <= n < 720720`.  Together they prove Robin's inequality
throughout the finite startup interval.
-/

namespace Robin1984

theorem sigmaOneNat_startup_5041_to_7560_le_127_div_35
    {n : Nat} (hLower : 5041 <= n) (hUpper : n < 7560) :
    35 * Robin1984.Core.sigmaOneNat n <= 127 * n := by
  by_cases hFirst : n < 5077
  . apply sigmaOneNat_le_127_div_35_of_startupFactorRowsValid
      startupFactorRows5041To5077_valid hLower
    rw [startupFactorRows5041To5077_length]
    omega
  by_cases hSecond : n < 6101
  . apply sigmaOneNat_le_127_div_35_of_startupFactorRowsValid
      startupFactorRows5077To6101_valid (by omega)
    rw [startupFactorRows5077To6101_length]
    omega
  by_cases hThird : n < 7125
  . apply sigmaOneNat_le_127_div_35_of_startupFactorRowsValid
      startupFactorRows6101To7125_valid (by omega)
    rw [startupFactorRows6101To7125_length]
    omega
  . apply sigmaOneNat_le_127_div_35_of_startupFactorRowsValid
      startupFactorRows7125To7560_valid (by omega)
    rw [startupFactorRows7125To7560_length]
    omega

/-- Every integer in the finite startup interval satisfies Robin's
inequality. -/
theorem nativeRobinInequality_finite_startup
    {n : Nat} (hLower : 5040 < n) (hUpper : n < 720720) :
    Robin1984.Core.NativeRobinInequality n := by
  by_cases hSplit : n < 7560
  . apply nativeRobinInequality_of_sigmaOneNat_le_127_div_35 (by omega)
    exact sigmaOneNat_startup_5041_to_7560_le_127_div_35
      (by omega) hSplit
  . exact nativeRobinInequality_startup_from_7560 (by omega) hUpper

end Robin1984
