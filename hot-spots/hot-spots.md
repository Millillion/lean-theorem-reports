# The hot spots conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [hot-spots.ptd](hot-spots.ptd).*

**Claim:** take a flat metal plate with a smooth edge and no holes. Heat it unevenly, and let no heat escape. After a long time, the hottest and the coldest points are almost always on the edge of the plate, not inside.

Jeffrey Rauch raised this in 1974. More exactly, it is about the slowest wave of the plate, the first eigenfunction with free edges: its largest and smallest values are only on the edge.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.StrictHotSpots.main_theorem` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/HotSpots.lean):

```lean
theorem main_theorem (Ω : Set Plane) (hΩ : AdmissibleDomain Ω)
    (u : Plane → ℝ) (hu : InFirstNeumannEigenspace Ω u)
    (hne : ∃ x ∈ Ω, u x ≠ 0) : MainConclusion Ω u
```

It covers bounded plates with a smooth edge and no holes. Plates with corners are not covered. It also says more than the claim: inside the plate the wave is nowhere flat.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [MathWorld's page on the conjecture](https://mathworld.wolfram.com/HotSpotsConjecture.html).
- **1.2** We read the statement and its seven definitions, such as smooth edge and slowest wave. The rest is Mathlib's own.
- **1.3** Lean proves that a round disc is an allowed plate, that the slowest wave is defined in the usual way, and that the claim follows from the theorem.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized Rauch's hot spots conjecture for smooth plates without holes, in a stronger form.
- **1.5** We made two wrong versions. One forgets that the wave must not be 0 everywhere, and Lean proves that it is false. The other allows holes, and a third AI, also with no hint, saw that it is almost certainly false.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 31 `.lean` files that the proof needs, about 29,300 lines. In nine files, we changed 18 lines so that they work with the newer Mathlib. Every change is in [the patch](hot-spots.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Two experts, [Rodrigo Bañuelos](https://arxiv.org/abs/2611.41035) and [Krzysztof Burdzy](https://arxiv.org/abs/2610.12622), have used the result in papers. But Burdzy's paper says nothing about the Lean statement, and Bañuelos [says](https://arxiv.org/abs/2610.32920) "Neither the proof nor the Lean development is assessed here."
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38019899278/HotSpots.json) on this proof, and both accepted.
- **4.3** The papers are on arXiv under their authors' names. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
