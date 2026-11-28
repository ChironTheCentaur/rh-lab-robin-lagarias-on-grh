/-
Added by the PrimeNumberTheoremAnd fork https://github.com/kimihiro64/PrimeNumberTheoremAnd at commit
f8f58c749d6cde8a641348fcd5e4702993651cd6 (the fork Robin1984 requires), file PrimeNumberTheoremAnd/IEANTN/RobinXiZeroSummability.lean.
Copyright the PrimeNumberTheoremAnd contributors. Released under the Apache License, Version 2.0
(LICENSE.PrimeNumberTheoremAnd); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/pnt/PrimeNumberTheoremAnd/IEANTN/RobinXiZeroSummability.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
import PrimeNumberTheoremAnd.Mathlib.NumberTheory.LSeries.RiemannXiDivisorZeros

/-!
# Absolute fractional moments of the multiplicity-counted xi divisor

These moments justify integration of the Hadamard series against the
continuous cutoff Mellin test.  They are not substituted for the sharper
inverse-square moment in Robin's final estimate.
-/

noncomputable section

open Complex

theorem summable_riemannXiDivisorZero_norm_inv_rpow
    {a : Real} (ha : 1 < a) :
    Summable (fun p : RiemannXiDivisorZeroIndex =>
      (Inv.inv (norm (riemannXiDivisorZeroValue p))) ^ a) := by
  have hMid : (1 : Real) < (1 + a) / 2 := by linarith
  have hMidNonneg : (0 : Real) <= (1 + a) / 2 := by linarith
  have hMidLt : (1 + a) / 2 < a := by linarith
  exact Complex.Hadamard.summable_norm_inv_rpow_divisorZeroIndex₀_of_growth
    hMidNonneg hMidLt differentiable_riemannXi riemannXi_nontrivial
    (riemannXi_entireOfOrderAtMost_one.exists_log_growth hMid hMidNonneg)
