# Roth's theorem

*Written by an AI, Claude Opus 5.6, on 30 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [roth.ptd](roth.ptd).*

**Claim:** only finitely many fractions are closer to a given algebraic number than 1/sᵏ, where s is the size of the fraction's larger number, top or bottom, and k is any fixed number above 2. This is Roth's 1955 theorem on approximation, not the one on arithmetic progressions.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:** only check 4. We found no outside expert who has publicly explained that the statement is right, and no outside human who has published a run of several checkers on this proof.

**Theorem:** `IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg` in [Tau Ceti v4.37.0](https://github.com/TauCetiProject/TauCeti/blob/8da081f38942c3b2b4930ac863f772106d6ef9d8/TauCeti/NumberTheory/DiophantineApproximation/Roth/Theorem.lean), with Lean 4.37.0 and [Mathlib `b19a33d`](https://github.com/leanprover-community/mathlib4/tree/b19a33db3379b26e9dd8e640ee93c4f0548fca0a):

```lean
theorem IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg {α : ℝ}
    (hα : IsAlgebraic ℚ α) {κ : ℝ} (hκ : 2 < κ) :
    {ξ : ℚ | |(ξ : ℝ) - α| ≤ Height.mulHeight₁ ξ ^ (-κ)}.Finite
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Encyclopedia of Mathematics](https://encyclopediaofmath.org/wiki/Thue-Siegel-Roth_theorem).
- **1.2** Everything in the statement is Mathlib's own. It differs from the source in two harmless ways: it measures a fraction by the larger of its top and bottom, not just its bottom, and it also allows rational α, the easy case.
- **1.3** Lean proves that this version gives the textbook one, and that √2 meets the conditions.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized the theorem at full strength.
- **1.5** A wrong version, with κ = 2 allowed, was caught by Lean and by a third AI, also with no hint.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1, 2.2** We found no published export, so we copied the 332 Tau Ceti files that the proof needs, unchanged. None replaces a Mathlib file.
- **2.3, 2.4** They went into a new project with official Lean and Mathlib, which allows only Lean's three standard axioms.
- **2.5** Not needed: that is only for older versions of Lean.
- **2.6** Comparator found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS, accepted by 6 of 6 checkers

- **3.1** All six accepted it, with exit code 0: Lean's own, Lean's stricter one, lean4lean, con-leche, con-ron and nanoda. They are three independent designs.
- **3.2** Not needed: there was no export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof. The honest one was run once for all three Tau Ceti reports.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found. Every public review we found was written by an AI.
- **4.2, 4.3** Not found, so there is no source to confirm.
- **4.4** We found no objections on GitHub, the Lean forum, the Palomar registry or Tau Ceti's review site.
