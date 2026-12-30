# Roth's theorem: Tau Ceti's proof

*Written by an AI, Claude Opus 5.6, using [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem). The result as a Plain Text Declaration: [roth.ptd](roth.ptd).*

**Verdict: supported by clear and convincing evidence, but not yet proven beyond a reasonable doubt** (30 December 2026)

- **What it says:** fractions can't approximate an algebraic number too well. Beyond a certain quality, only finitely many do. (This is Roth's 1955 theorem on approximation, not the one on arithmetic progressions.)
- **Theorem:** `IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg`, in https://github.com/TauCetiProject/TauCeti, release `v4.37.0`, commit `8da081f38942c3b2b4930ac863f772106d6ef9d8` (Lean 4.37.0, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`).
- **Skill:** https://github.com/Millillion/verify-lean-theorem at commit `31ec161`.

| Check | Result |
|---|---|
| 1. The statement says what is claimed | PASS |
| 2. The proof proves that statement with no extra assumption | PASS |
| 3. The proof is valid | PASS, accepted by 6 of 6 checkers |
| 4. Independent humans confirm the statement and the proof | INCONCLUSIVE |

**What doubt remains:** we found no independent human who has published a run of several checkers on this proof, and no independent expert who has clearly explained in public that the Lean statement is right. That is all of check 4.

## Check 1: the statement says what is claimed: PASS

```lean
theorem IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg {α : ℝ}
    (hα : IsAlgebraic ℚ α) {κ : ℝ} (hκ : 2 < κ) :
    {ξ : ℚ | |(ξ : ℝ) - α| ≤ Height.mulHeight₁ ξ ^ (-κ)}.Finite
```

- **1.1** Encyclopedia of Mathematics (https://encyclopediaofmath.org/wiki/Thue-Siegel-Roth_theorem): if α is an irrational algebraic number and δ > 0, "there are only finitely many integer solutions p and q > 0" (coprime) of |α − p/q| < 1/q^(2+δ).
- **1.2** Every word is Mathlib's. There are two differences from the textbook, and neither matters. It measures a fraction by the larger of its top and bottom instead of its bottom, and it allows rational α too, which is the easy case.
- **1.3** `evidence/tests/Tests.lean` compiles. Lean proves that this version gives the textbook version. √2 meets the hypotheses, and the size of p/q is max(|p|, q), with values checked for 3/7, 0 and −22/7.
- **1.4** An AI (Claude Opus 5.6) that saw only the Lean recognized Roth's theorem at full strength, not one of the weaker theorems before it.
- **1.5** The wrong version (κ = 2 allowed) was caught both ways: a second AI called it false because of √2 − 1, and Lean proves that same counterexample.

The texts and answers for 1.4 and 1.5 are in `evidence/blind`. The records of what each AI was given contain no hint. Earlier readings where the AI could see the theorem's name gave the same results, but don't count.

## Check 2: the proof proves that statement with no extra assumption: PASS

- **2.1** No published export was found.
- **2.2** So the project's own files were copied: 332 of them. Each is identical to Tau Ceti's, and none replaces a Mathlib file.
- **2.3** They went into a new project with Lean 4.37.0 and Mathlib from its official cache.
- **2.4** Only `propext`, `Classical.choice` and `Quot.sound` were allowed (`evidence/comparator.json`).
- **2.6** Comparator found that the proof proves exactly the statement in `evidence/Challenge.lean` and uses no other axiom.

## Check 3: the proof is valid: PASS

- **3.1** All six checkers accepted it: Lean's own, Lean's stricter mode, lean4lean, con-leche, con-ron and nanoda. The exit code was 0, and the whole run took 21 min, build included (`evidence/logs/comparator.log`).
- **3.2** Not needed: there was no export.
- **3.3** A fake proof of this theorem, hidden from Lean's own check with `debug.skipKernelTC`, was rejected by all six (`evidence/Fake.lean`, `evidence/logs/fake.log`).
- **3.4** A simple honest proof (P + 0 = P) was accepted by all six ([`mordell-weil/evidence/logs/honest.log`](../mordell-weil/evidence/logs/honest.log)). It was run once for the three Tau Ceti theorems, which use the same Lean, Mathlib and checkers.

The six checkers are three independent designs: Lean's own, its stricter mode and lean4lean; con-leche and its close port con-ron; and nanoda.

## Check 4: independent humans confirm the statement and the proof: INCONCLUSIVE

We searched GitHub, the public Lean Zulip, the Palomar registry and Tau Ceti's review site.

- **4.1** Not found. All public reviews of it were written by AIs.
- **4.2** Not found.
- **4.4** No objection to the statement or the proof was found.
