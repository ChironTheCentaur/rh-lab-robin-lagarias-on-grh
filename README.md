# The `_rhs` forms of the Robin and Lagarias criteria in Lean 4, resting on an external proof of RH

Author: Sky ([@ChironTheCentaur](https://github.com/ChironTheCentaur)). Standalone package, 2026-11-27.

> **AI disclosure.** The Lean proofs and this package were written with AI assistance (Claude, by Anthropic), under
> the author's direction.

> **RESTS ON GRH. Nothing here is unconditional, and this package does not claim that the Riemann hypothesis is
> proved.** Each theorem below is one of our no-hypothesis proofs `RiemannHypothesis ↔ X` (published separately in
> [rh-lab-robin-lagarias](https://github.com/ChironTheCentaur/rh-lab-robin-lagarias)) applied to
> `riemannHypothesis : RiemannHypothesis` from [lsernau/grh-lean](https://github.com/lsernau/grh-lean) at
> `72fead102f663d5c7a407964a13dc0cf9d977207` (`grh-compact`, module `Main`), a Lean formalization of an RH proof that is
> fetched at build time and is not part of this package. Every theorem here is true if and only if what grh-lean's
> kernel-checked proof shows is right; no one in this project has reviewed that proof. The axiom audit below covers
> grh-lean's proof as well as ours.

## The theorems

google-deepmind/formal-conjectures `FormalConjectures/Paper/RiemannHypothesisEquivalents.lean` (commit `9097e2f9`)
states each RH criterion twice: as `RiemannHypothesis ↔ X`, and as `X` alone (`*_criterion_rhs`), which is
equivalent to RH. Two of the `_rhs` statements are stated here in that file's text, token for token:

| formal-conjectures name | statement | Lean name here |
|---|---|---|
| `robin_criterion_rhs` | for n > 5040, σ(n) < e^γ n log log n | `LeanClassics.FCRH.RiemannHypothesis.robin_criterion_rhs` |
| `lagarias_criterion_rhs` | for n > 1, σ(n) < H(n) + exp(H(n)) log H(n) (strict) | `LeanClassics.FCRH.RiemannHypothesis.lagarias_criterion_rhs` |

The Li, Beurling–Nyman and Weil `_rhs` forms are in the sister package
[rh-lab-rh-criteria-on-grh](https://github.com/ChironTheCentaur/rh-lab-rh-criteria-on-grh); the two cannot share one
build because their libraries declare some of the same names. Most of the underlying Robin and Lagarias equivalence
proofs are kimihiro64/Robin1984's (see rh-lab-robin-lagarias).

## Other Lean work (GitHub code search, 2026-11-27)

| statement | other Lean work | here |
|---|---|---|
| `robin_criterion_rhs` | senamakel/conjectures-lean `robin-rh` `robin_unconditional`: Robin for n > 5040 in its own wording, via Alpöge's RH formalization | formal-conjectures' text; same mathematics |
| `lagarias_criterion_rhs` | senamakel `robin-rh` `lagarias_unconditional`: the non-strict form (≤, n ≥ 1), via Alpöge's RH formalization | formal-conjectures' strict form, n > 1 |

These searches have the limits of GitHub code search (default branches only). None of these settles anything open by
itself: each rests on an external proof of RH.

## What is in the package

The import closure, 266 modules (88306 lines of Lean) under their original module names. Every file
starts with a header naming its source. `Robin1984/` is a subset of kimihiro64/Robin1984 and `PrimeNumberTheoremAnd/` of PrimeNumberTheoremAnd
(both Apache-2.0), ported to Lean v4.35.0; some PrimeNumberTheoremAnd modules contain `sorry` in declarations these
results do not use, and the axiom audit is what shows the results do not depend on them. Mathlib, LeanCert, LeanArchitect (pinned at `56a005855ea17e0b0958f73ec801ae140b0a1679`) and grh-lean are fetched at build time.

Source commit: `2be20d2076a8609cd63d727b6a2e575dca16e6f1` in the author's research repository: the commit whose checks passed, merged
unchanged into that repository's main branch.

## Verify it

```
python3 check.py
```

It runs `lake exe cache get` and `lake build` (every module), then:

* `AxiomAudit.lean`: 3 `#print axioms` lines (`riemannHypothesis` and the two statements). PASS needs
  every one to report only `propext`, `Classical.choice` and `Quot.sound`, and the set of reported names to equal the
  set listed.
* `PlantedSorry.lean`: a planted `sorry` that the audit must report as `sorryAx`, so the audit is shown able to fail.
* `controls/FCRhsRobinPlant.lean`: 5 near misses (Robin from n > 5039, Lagarias from n > 0, Robin from the
  equivalence without RH, Lagarias' equivalence applied to `False`, Lagarias with `>`) that must fail at exactly the expected lines,
  beside true restatements, which must be accepted.
* `MANIFEST.sha256`: every checked file hashes to the shipped bytes.

It writes `CHECK_RESULT.json` and exits 0 only on PASS.

Statement fidelity:

```
python3 -I controls/fc_criteria_fidelity.py              # against the pinned copy (its sha256 is checked)
python3 -I controls/fc_criteria_fidelity.py --selftest   # every planted mutation must be caught
```
