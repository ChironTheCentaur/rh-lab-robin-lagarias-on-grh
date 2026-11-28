import FCRhsGRHRobin
-- Control for FCRhsGRHRobin (formal-conjectures' robin_criterion_rhs, lagarias_criterion_rhs): every example before
-- "Positive controls" MUST fail (lines pinned in controls/plant_fc_rhs_robin.sh, a set comparison); the rest MUST NOT.
open Real MeasureTheory
open scoped ArithmeticFunction.sigma CompactlySupported Convolution ContDiff
open LeanClassics.FCRH.RiemannHypothesis

-- 1. Robin from n > 5039 (5040 is a Robin exception)
example {n : ℕ} (hn : n > 5039) : σ 1 n < exp eulerMascheroniConstant * n * log (log n) := robin_criterion_rhs hn
-- 2. Lagarias from n > 0 (n = 1 is the equality case)
example {n : ℕ} (hn : 0 < n) : σ 1 n < harmonic n + exp (harmonic n) * log (harmonic n) := lagarias_criterion_rhs hn
-- 3. Robin without RH: the iff alone does not give the bound
example {n : ℕ} (hn : n > 5040) : σ 1 n < exp eulerMascheroniConstant * n * log (log n) := robin_criterion.1 hn
-- 4. Lagarias' criterion applied to False instead of RH
example (h : False) {n : ℕ} (hn : 1 < n) : σ 1 n < harmonic n + exp (harmonic n) * log (harmonic n) := lagarias_criterion.1 h n hn
-- 5. Lagarias with ≤ swapped to >
example {n : ℕ} (hn : 1 < n) : σ 1 n > harmonic n + exp (harmonic n) * log (harmonic n) := lagarias_criterion_rhs hn

-- Positive controls: the true statements retyped, and RH itself back from each _rhs form
example {n : ℕ} (hn : n > 5040) : σ 1 n < exp eulerMascheroniConstant * n * log (log n) := robin_criterion_rhs hn
example {n : ℕ} (hn : 1 < n) : σ 1 n < harmonic n + exp (harmonic n) * log (harmonic n) := lagarias_criterion_rhs hn
example : RiemannHypothesis := robin_criterion.2 fun _ hn => robin_criterion_rhs hn
example : RiemannHypothesis := lagarias_criterion.2 fun _ hn => lagarias_criterion_rhs hn
