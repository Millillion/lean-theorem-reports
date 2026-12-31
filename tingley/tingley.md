# Tingley's problem

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [tingley.ptd](tingley.ptd).*

**Claim:** in a space where every point has a size, the unit sphere is all the points of size 1. For the usual size it is a round sphere, but for other sizes it can look like a cube or something stranger.

Suppose that two such spaces have unit spheres that match: you can pair up their points so that all distances agree. In 1987, Daryl Tingley asked if the whole spaces must then match too, in the same way. The theorem says yes, for every pair of complete spaces, even with infinitely many dimensions.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.Tingley.tingley_sphere_isometry_full` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/TingleySphereIsometry.lean):

```lean
abbrev UnitSphere (X : Type u) [NormedAddCommGroup X] := {x : X // ‖x‖ = 1}

def normalize (x : X) (hx : x ≠ 0) : UnitSphere X :=
  ⟨‖x‖⁻¹ • x, norm_smul_inv_norm hx⟩

theorem tingley_sphere_isometry_full
    {X : Type u} {Y : Type v}
    [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]
    [Nontrivial X] [Nontrivial Y]
    (f : UnitSphere X → UnitSphere Y) (hf : Isometry f) (hs : Function.Surjective f) :
    ∃ T : X ≃ₗᵢ[ℝ] Y,
      (∀ u : UnitSphere X, T (u : X) = (f u : Y)) ∧
      T 0 = 0 ∧
      (∀ x : X, ∀ hx : x ≠ 0, T x = ‖x‖ • (f (normalize x hx) : Y)) ∧
      Function.Surjective T ∧
      (∀ L : X →ₗ[ℝ] Y, (∀ u : UnitSphere X, L (u : X) = (f u : Y)) →
        L = T.toLinearEquiv.toLinearMap)
```

Here `f` pairs up the spheres, and `T` pairs up the whole spaces and agrees with `f`. The last three parts say how to find `T` from `f`, and that there is only one such `T`.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Antonio Peralta's survey of the problem](https://arxiv.org/abs/1801.02473).
- **1.2** We read the statement and its two definitions. The rest is Mathlib's own.
- **1.3** Lean proves that the condition on `f` means that all distances agree, that the theorem makes two spaces with matching spheres match, and that every match of the spaces does give a match of the spheres.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It said "This is Tingley's problem (1987), in its affirmative form", and found no tricks.
- **1.5** We made a wrong version in which the first sphere may match only a part of the second. Lean proves that it is false, and a third AI, also with no hint, gave the same example.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 67 `.lean` files that the proof needs, about 9,300 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The closest is Ryotaro Tanaka, who has published research on this problem. Tanaka [explains what OpenAI's theorem says](https://exactmathematics.org/research/sphere-rigidity/) and mentions its Lean proof, but doesn't discuss the Lean statement.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38019899278/TingleySphereIsometry.json) on this proof, and both accepted.
- **4.3** The explanation is on Tanaka's own site. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
