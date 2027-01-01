# Billiards in a triangle

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [triangle-billiards.ptd](triangle-billiards.ptd).*

**Claim:** a ball rolls without friction on a table that is a triangle, and bounces off the sides like light off a mirror. Does it visit every part of the table fairly, and in every direction? If the answer is yes for almost every start, mathematicians call the table ergodic.

Measure the angles in degrees. If every angle is a whole number or a fraction, the answer is no: the ball only ever moves in a few directions. The theorem says that in every other triangle, the answer is yes.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.TriangularBilliards.irrational_triangle_billiard` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/IrrationalTriangleBilliard.lean):

```lean
def Triangle.HasIrrationalAngle (Q : Triangle) : Prop :=
  ∃ i : Fin 3, Irrational (Q.angle i / Real.pi)

def MainConclusion (Q : Triangle) : Prop :=
  phaseMeasure Q univ = 1 ∧
  (∀ᵐ z ∂phaseMeasure Q, Nonempty (FlightChain Q z)) ∧
  (∀ (z : Phase) (c d : FlightChain Q z), c = d) ∧
  (∀ t : ℝ, MeasurePreserving (billiardFlow Q t) (phaseMeasure Q) (phaseMeasure Q)) ∧
  (∀ s t : ℝ, billiardFlow Q (s + t) =ᵐ[phaseMeasure Q]
    (billiardFlow Q s ∘ billiardFlow Q t)) ∧
  (∀ A : Set Phase, MeasurableSet A →
    (∀ t : ℝ, phaseMeasure Q (((billiardFlow Q t) ⁻¹' A) ∆ A) = 0) →
      phaseMeasure Q A = 0 ∨ phaseMeasure Q A = 1)

theorem irrational_triangle_billiard (Q : Triangle) (hQ : Q.HasIrrationalAngle) :
    MainConclusion Q
```

The last part of `MainConclusion` is the one that matters: a group of starts that the ball never enters or leaves is either almost nothing or almost everything. The other parts say that the path of the ball makes sense.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: a [2026 paper by Katerina Zahradova, Julia Slipantschuk, Oscar Bandtlow and Wolfram Just](https://iopscience.iop.org/article/10.1088/1742-5468/aec120), who study billiards in triangles. They describe OpenAI's result in the same way.
- **1.2** We read the statement and all of its definitions. The rest is Mathlib's own.
- **1.3** Lean proves that each bounce is a mirror bounce, that the ball starts where it should, and that at every moment it is where its path says.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It said that the ball's motion "is ergodic" for every such triangle, and "I found no vacuous hypothesis or trivializing trick".
- **1.5** We made a wrong version for every triangle. Lean proves that it is false for the triangle with three equal sides, and a third AI, also with no hint, gave the same example.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 39 `.lean` files that the proof needs, about 12,400 lines. In six files, we changed 17 lines so that they work with the newer Mathlib. Every change is in [the patch](triangle-billiards.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The paper in 1.1 is by experts and says what OpenAI claims, but it doesn't mention the Lean statement.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38051470892/IrrationalTriangleBilliard.json) on this proof, and both accepted.
- **4.3** The paper is published by IOP under its authors' names. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. The paper in 1.1 says that OpenAI's results "have not been confirmed so far by a standard peer review process". Toledo's run and this one confirm the Lean proof, but they aren't peer review.
