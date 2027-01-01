# Five colors are not enough for the plane

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [plane-coloring.ptd](plane-coloring.ptd).*

**Claim:** give every point of a flat plane a color, so that two points exactly 1 apart always have different colors. How many colors do you need? This has been asked since 1950. Seven colors are enough, and since 2018 it was known that four are not. This theorem says that five are not enough either. So the answer is six or seven.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.EuclideanFiveColor.no_proper_five_coloring` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/EuclideanFiveColor.lean):

```lean
def ProperColoring (colorCount : ℕ) (coloring : ℂ → Fin colorCount) : Prop :=
  ∀ point otherPoint : ℂ, ‖point - otherPoint‖ = 1 → coloring point ≠ coloring otherPoint

theorem no_proper_five_coloring : ¬ ∃ coloring : ℂ → Fin 5, ProperColoring 5 coloring
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the Hadwiger–Nelson problem](https://en.wikipedia.org/wiki/Hadwiger%E2%80%93Nelson_problem), which also names OpenAI's result.
- **1.2** We read the statement and its one definition. The rest is Mathlib's own.
- **1.3** Lean proves that ℂ with this distance is the usual plane, and that fewer than six colors never work if the theorem holds.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized the Hadwiger–Nelson problem, and said that at least 6 colors are needed.
- **1.5** We made a wrong version with "at most 1 apart" in place of "exactly 1 apart". Lean proves it easily, for any number of colors, and a third AI, also with no hint, saw that it says nothing about the real problem.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 70 `.lean` files that the proof needs, about 30,300 lines. In 12 files, we changed 19 lines so that they work with the newer Mathlib, mostly because of one renamed definition. Every change is in [the patch](plane-coloring.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. [Mikhail Koshelev, Andrey Kupavskii and Vsevolod Voronov](https://arxiv.org/abs/2610.18907) and [Shisheng Li and Yong Su](https://arxiv.org/abs/2610.15424) discuss the result in papers, and Li and Su mention its "machine-checked Lean proof". But they don't discuss what the Lean statement says.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/90927231f659de6f31293cc3b63906ba1fc2aad0/corpus/openai-math/kernel-runs-7ef5c0cc/40520726442/EuclideanFiveColor.json) on this proof, and both accepted.
- **4.3** The papers are on arXiv under their authors' names. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found one objection. *OpenAI's settings for comparator [left out a definition](https://leanprover.zulipchat.com/#narrow/channel/583339-AI-authored-projects/topic/OpenAI.20releases.20solutions.20to.20hundreds.20of.20problems/near/630328676), so a fake proof could have passed.* OpenAI fixed that on 26 October. Toledo's run is from after the fix, and our own check compares every definition.
