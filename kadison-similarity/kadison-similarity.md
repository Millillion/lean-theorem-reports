# Kadison's similarity problem

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [kadison-similarity.ptd](kadison-similarity.ptd).*

**Claim:** in 1955, Richard Kadison asked about algebras of operators, which are like tables of numbers that can be infinite in size. They are the language of quantum physics. Each operator has a mirror image, called its adjoint.

Take any way to represent such an algebra by operators that respects adding and multiplying, and that doesn't blow up. It may not respect the mirror images. Can this always be fixed by one change of viewpoint? The theorem says yes, always.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.KadisonSimilarity.similarityTheorem` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/KadisonSimilarity.lean):

```lean
abbrev BoundedUnitalHom :=
  {π : A →ₐ[ℂ] (H →L[ℂ] H) // Continuous π}

def SimilarToStar (π : BoundedUnitalHom A H) : Prop :=
  ∃ S : (H →L[ℂ] H)ˣ, ∀ a : A,
    (S : H →L[ℂ] H) * π.1 (star a) * (↑S⁻¹ : H →L[ℂ] H) =
      star ((S : H →L[ℂ] H) * π.1 a * (↑S⁻¹ : H →L[ℂ] H))

def SimilarityTheorem : Prop :=
  ∀ (A : Type u) [CStarAlgebra A] (K : Type v) [NormedAddCommGroup K]
    [InnerProductSpace ℂ K] [CompleteSpace K] (π : BoundedUnitalHom A K),
    SimilarToStar A K π

theorem similarityTheorem : SimilarityTheorem.{u,v}
```

Here `star` is the mirror image, and `S` is the change of viewpoint. The same file has two more theorems, which we didn't check.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [MathWorld's page on the problem](https://mathworld.wolfram.com/KadisonsSimilarityProblem.html), which also names OpenAI's result.
- **1.2** We read the statement and its three definitions. The rest is Mathlib's own.
- **1.3** Lean proves the plain form: after the change of viewpoint, the representation is one that respects mirror images, in the words of Mathlib's own definition.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It said "This is Kadison's similarity problem (1955), in its affirmative form", and that it found no tricks.
- **1.5** We made a wrong version without the change of viewpoint. Lean proves that it is false, and a third AI, also with no hint, gave the same example.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 816 `.lean` files that the proof needs, about 127,700 lines. In 17 files, we changed 27 lines so that they work with the newer Mathlib. Every change is in [the patch](kadison-similarity.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The closest is George Eleftherakis, who works on this problem at the University of Patras. A [December 2026 paper](https://arxiv.org/abs/2612.23201) by Eleftherakis mentions the Lean proof, but doesn't explain its statement. It adds that "to the best of our knowledge, no independent expert verification of the full proof has been published to date."
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38051470892/KadisonSimilarity.json) on this proof, and both accepted.
- **4.3** Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
