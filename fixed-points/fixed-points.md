# Fixed points in reflexive spaces

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [fixed-points.ptd](fixed-points.ptd).*

**Claim:** take a shape that is closed, not infinitely large, and has no dents. Move every point of it to some place inside the same shape, so that no two points end up farther apart than they were. Must some point stay where it was?

In ordinary space the answer is yes. In spaces with infinitely many dimensions it can be no. For the large family of spaces called reflexive, the question was open for about 60 years. The theorem says yes for all of them.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.ReflexiveFixedPoints.exists_fixedPoint_of_canonicallyReflexive` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/ReflexiveFixedPoints.lean):

```lean
def CanonicallyReflexive : Prop :=
  Function.Surjective (NormedSpace.inclusionInDoubleDual ℝ X)

theorem exists_fixedPoint_of_canonicallyReflexive
    {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    (hX : CanonicallyReflexive X) (C : Set X)
    (hne : C.Nonempty) (hclosed : IsClosed C)
    (hbounded : Bornology.IsBounded C) (hconvex : Convex ℝ C)
    (F : C → C)
    (hF : ∀ a b : C, ‖(F a : X) - (F b : X)‖ ≤ ‖(a : X) - (b : X)‖) :
    ∃ a : C, F a = a
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: a [2026 paper by María Japón and Javier Laguna-Ricart](https://arxiv.org/abs/2610.14868), who study this subject. They call it a "longstanding problem", and describe OpenAI's result in the same way.
- **1.2** We read the statement and its one definition. The rest is Mathlib's own.
- **1.3** Lean proves that ordinary space with any finite number of dimensions is reflexive, and that so is every Hilbert space, which can have infinitely many. So the theorem covers them.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It called this "the affirmative form of a famous question in metric fixed point theory", and saw no tricks.
- **1.5** We made a wrong version for every complete space, reflexive or not. Lean proves that it is false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 86 `.lean` files that the proof needs, about 11,500 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The closest is Ryotaro Tanaka, who works on such spaces at Tokyo University of Science. Tanaka's site has [a detailed explanation of OpenAI's proof](https://exactmathematics.org/topics/fixed-points-reflexive-banach-spaces/), written with ChatGPT, and Tanaka's [Lean library](https://github.com/r-tanaka-math/mathlib-annex) contains OpenAI's own Lean proof, adapted. But we found no explanation of OpenAI's Lean statement in Tanaka's own words.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38019899278/ReflexiveFixedPoints.json) on this proof, and both accepted.
- **4.3** The site and the library are Tanaka's own. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
