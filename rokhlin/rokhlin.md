# Rokhlin's multiple mixing problem

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [rokhlin.ptd](rokhlin.ptd).*

**Claim:** stir a drop of milk into coffee in the same way again and again. If the stirring is mixing, then after a long time, where a bit of coffee is now tells you nothing about where it was at the start. Then the same is true for three moments, or four, or any number: if they are far enough apart, knowing where the bit was at all the others tells you nothing about the last.

Vladimir Rokhlin asked this in 1949.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.Rokhlin.mixing_all_finite_orders` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/Rokhlin.lean):

```lean
theorem mixing_all_finite_orders (μ : Measure Ω) [IsProbabilityMeasure μ]
    (T : Ω ≃ᵐ Ω) (h_pres : MeasurePreserving T μ μ) (h_mix : IsMixing μ T) :
    ∀ k : ℕ, 3 ≤ k → MixingOfOrder μ T k
```

It is about one kind of stirring, repeated, that can also be undone.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [MathWorld's page on the problem](https://mathworld.wolfram.com/RokhlinsMultiple-MixingProblem.html).
- **1.2** We read the statement and its four short definitions: repeating the stirring, mixing, the moments, and mixing for k moments. The rest is Mathlib's own.
- **1.3** Lean proves that these definitions mean what they should, and that for three moments the theorem says what Rokhlin asked.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized Rokhlin's problem, "neither weaker nor stronger".
- **1.5** We made a wrong version that forgets the condition that the stirring is mixing. Lean proves that it is false: a stirring that moves nothing would do. A third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 13 `.lean` files that the proof needs, about 27,900 lines. In four files, we changed nine lines so that they work with the newer Mathlib. Every change is in [the patch](rokhlin.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Two experts, [Amadeus Maldonado and Thomas O'Hare](https://arxiv.org/abs/2612.36292), write that the problem was "very recently answered affirmatively by OpenAI", but they don't discuss the Lean statement.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/90927231f659de6f31293cc3b63906ba1fc2aad0/corpus/openai-math/kernel-runs-7ef5c0cc/40520726442/Rokhlin.json) on this proof, and both accepted.
- **4.3** The paper is on arXiv under its authors' names. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found one objection. *OpenAI's settings for comparator [left out some definitions](https://leanprover.zulipchat.com/#narrow/channel/583339-AI-authored-projects/topic/OpenAI.20releases.20solutions.20to.20hundreds.20of.20problems/near/630328676), so a fake proof could have passed.* OpenAI fixed that on 26 October. Toledo's run is from after the fix, and our own check compares every definition.
