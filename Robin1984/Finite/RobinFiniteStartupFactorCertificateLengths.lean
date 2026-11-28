/-
Part of kimihiro64/Robin1984 (https://github.com/kimihiro64/Robin1984) at commit
acab1a31f31e0499518a4416b63281e0b4838f9c, file Robin1984/Finite/RobinFiniteStartupFactorCertificateLengths.lean. Copyright the Robin1984 authors.
Released under the Apache License, Version 2.0 (LICENSE.Robin1984); not relicensed.
Ported to Lean v4.35.0 / Mathlib 56a005855ea1 in ChironTheCentaur/rh-lab (problems/robin1984_v435/Robin1984/Finite/RobinFiniteStartupFactorCertificateLengths.lean at commit 2be20d2076a8609cd63d727b6a2e575dca16e6f1);
changes for the port, if any, are inside proofs or import lines. Any original header follows.
-/
import Robin1984.Finite.RobinFiniteStartupFactorCertificate7125To7560
/-!
## Provenance

- Classification: **Primarily project-original**.
- Mathematical source: Robin (1984) supplies the exceptional cutoff and finite proof obligation.
- Formalization note: The rational certificate formats, interval partition, tangent argument, and exact startup verification are primarily project-authored.
- PROVENANCE-END
-/

/-!
# Coverage lengths for the startup factor tables

These definitional equalities record the exact number of rows in each startup
factor table: 36, 1024, 1024, and 435. Together with their starting values,
the lengths show that the four tables meet without gaps and cover precisely
the integer interval `[5041, 7560)`.
-/

namespace Robin1984

set_option maxRecDepth 300000 in
theorem startupFactorRows5041To5077_length :
    startupFactorRows5041To5077.length = 36 := by
  rfl

set_option maxRecDepth 300000 in
theorem startupFactorRows5077To6101_length :
    startupFactorRows5077To6101.length = 1024 := by
  rfl

set_option maxRecDepth 300000 in
theorem startupFactorRows6101To7125_length :
    startupFactorRows6101To7125.length = 1024 := by
  rfl

set_option maxRecDepth 300000 in
theorem startupFactorRows7125To7560_length :
    startupFactorRows7125To7560.length = 435 := by
  rfl

end Robin1984
