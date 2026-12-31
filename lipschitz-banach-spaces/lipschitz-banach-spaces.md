# Matching spaces that don't match linearly

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [lipschitz-banach-spaces.ptd](lipschitz-banach-spaces.ptd).*

**Claim:** a Banach space is a complete space where every point has a size, often with infinitely many dimensions. Suppose that you can pair up all the points of two such spaces, so that every distance changes by at most a fixed factor, up or down. Must there also be a way to do this that keeps straight lines straight?

For very large spaces, the answer was known to be no since 1978. For separable spaces, the ones that come up most, the question stayed open. The theorem says that the answer is no there too.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.LipschitzCounterexample.main` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/LipschitzEquivalence.lean):

```lean
structure SeparableRealBanach where
  Carrier : Type
  [normedAddCommGroup : NormedAddCommGroup Carrier]
  [normedSpace : NormedSpace ℝ Carrier]
  [completeSpace : CompleteSpace Carrier]
  [separableSpace : TopologicalSpace.SeparableSpace Carrier]

def MainClaim : Prop :=
  ∃ X Y : SeparableRealBanach,
    ∃ Ψ : X.Carrier ≃ Y.Carrier,
      (∀ s t : X.Carrier,
        (4 / 21 : ℝ) * ‖s - t‖ ≤ ‖Ψ s - Ψ t‖ ∧
        ‖Ψ s - Ψ t‖ ≤ (76 / 25 : ℝ) * ‖s - t‖) ∧
      IsEmpty (X.Carrier ≃L[ℝ] Y.Carrier) ∧
      Nonempty (C0L2 →ₗᵢ[ℝ] X.Carrier) ∧
      ¬ ContainsLinearCopy C0L2 Y.Carrier

theorem main : MainClaim
```

Here `Ψ` pairs up the points, and `IsEmpty` says that no linear match exists. The last two parts say why: one space contains a copy of a certain space `C0L2`, and the other doesn't.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: a [2026 paper by Ryotaro Tanaka](https://arxiv.org/abs/2611.06493), who says that the question "remained open in the separable case for many years", and describes OpenAI's result in the same way.
- **1.2** We read the statement and all of its definitions. The rest is Mathlib's own.
- **1.3** Lean proves the plain form: no distance grows by more than 4 times or shrinks by more than 6 times, and no linear match exists.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It said that this is "the Lipschitz isomorphism problem", that the statement "asserts a counterexample", and that it found no tricks.
- **1.5** We made a wrong version in which distances don't change at all. Lean proves that it is false, by a theorem of Mazur and Ulam from 1932. A third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 60 `.lean` files that the proof needs, about 10,800 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Tanaka's paper builds on OpenAI's result, and says that its own Lean proof reuses some of OpenAI's Lean code. But it doesn't explain OpenAI's Lean statement.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38019899278/LipschitzEquivalence.json) on this proof, and both accepted.
- **4.3** The paper is on arXiv under Tanaka's name. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
