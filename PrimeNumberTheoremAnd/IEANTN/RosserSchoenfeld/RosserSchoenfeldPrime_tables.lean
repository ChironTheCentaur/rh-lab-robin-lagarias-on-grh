/-
Part of PrimeNumberTheoremAnd (https://github.com/AlexKontorovich/PrimeNumberTheoremAnd) at commit
127b50e33f6033e2147921167a117af96d9ba4ea, file PrimeNumberTheoremAnd/IEANTN/RosserSchoenfeld/RosserSchoenfeldPrime_tables.lean.
Copyright the PrimeNumberTheoremAnd contributors. Released under the Apache License, Version 2.0
(LICENSE.PrimeNumberTheoremAnd); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/pnt/PrimeNumberTheoremAnd/IEANTN/RosserSchoenfeld/RosserSchoenfeldPrime_tables.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
import Mathlib.Tactic

/-
This file stores the numerical data for `RosserSchoenfeldPrime.lean`, as well as any purely numerical computations about that data.  This file should not import any other files from the PNT+ project, other than further numerical data files.  This is to avoid these computation-intensive files from having to be repeatedly compiled.

In general, data should be moved here once we require significant numerical calculations to be performed using that data.
-/


namespace RS_prime

/- This is the optimal constant in the inequality $\psi(x) \leq c_0 x$. -/

def c₀ : ℝ := 1.03883

end RS_prime
