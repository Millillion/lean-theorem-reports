# Riemann mapping theorem

*Written by an AI, Claude Opus 5.6, on 30 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [riemann-mapping.ptd](riemann-mapping.ptd).*

**Claim:** any region of the plane without holes, except the whole plane, can be mapped one to one and smoothly onto a round disc. This says that such a map exists, not that it is unique.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:** only check 4. We found no outside expert who has publicly explained that the statement is right, and no outside human who has published a run of several checkers on this proof.

**Theorem:** `TauCeti.riemannMapping` in [Tau Ceti v4.37.0](https://github.com/TauCetiProject/TauCeti/blob/8da081f38942c3b2b4930ac863f772106d6ef9d8/TauCeti/Analysis/Complex/Conformal/RiemannMapping/Existence.lean), with Lean 4.37.0 and [Mathlib `b19a33d`](https://github.com/leanprover-community/mathlib4/tree/b19a33db3379b26e9dd8e640ee93c4f0548fca0a):

```lean
theorem TauCeti.riemannMapping {Ω : Set ℂ} (hΩo : IsOpen Ω) (hΩc : IsSimplyConnected Ω) (hΩ : Ω ≠ Set.univ) :
    ∃ f : ℂ → ℂ, Set.BijOn f Ω (Metric.ball 0 1) ∧ DifferentiableOn ℂ f Ω ∧ ∀ z ∈ Ω, deriv f z ≠ 0
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: Ko Honda, UCLA, [lecture notes](https://www.math.ucla.edu/~honda/math520/notes.pdf), Theorem 29.1.
- **1.2** Everything in the statement is Mathlib's own. It doesn't mention that the inverse map is smooth too, but that follows because the derivative is never zero.
- **1.3** Lean confirms that the upper half-plane and the disc meet the conditions, that the empty set doesn't, and that any two such regions can be matched one to one.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized the existence part of the theorem.
- **1.5** A wrong version, with the whole plane allowed, was caught by Lean and by a third AI, also with no hint.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1, 2.2** We found no published export, so we copied the 530 Tau Ceti files that the proof needs, unchanged. None replaces a Mathlib file.
- **2.3, 2.4** They went into a new project with official Lean and Mathlib, which allows only Lean's three standard axioms.
- **2.5** Not needed: that is only for older versions of Lean.
- **2.6** Comparator found that the proof proves exactly this statement and uses no other axiom. The first run stopped because our copy of the statement spelled one part differently. We respelled it, and Lean confirms that both spellings mean the same.

## Check 3, the proof is valid: PASS, accepted by 6 of 6 checkers

- **3.1** All six accepted it, with exit code 0: Lean's own, Lean's stricter one, lean4lean, con-leche, con-ron and nanoda. They are three independent designs.
- **3.2** Not needed: there was no export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof. The honest one was run once for all three Tau Ceti reports.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found. Closest: Yury Kudryashov wrote [nearly the same statement](https://github.com/leanprover-community/mathlib4/pull/33505) for Mathlib, but never commented on this one.
- **4.2** Not found. Closest: two outside checkers accepted [a result by Lasse Rempe](https://palomar-registry.org/entry?id=PALOMAR-2026-09-25-000001&version=4) that includes an older copy of this file, but they checked Rempe's theorems, not this one.
- **4.3** Not needed: neither source counts.
- **4.4** We found no objections on GitHub, the Lean forum, the Palomar registry or Tau Ceti's review site.
