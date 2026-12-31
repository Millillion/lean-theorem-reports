# Dixmier's problem on unitarizable groups

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [unitarizable-groups.ptd](unitarizable-groups.ptd).*

**Claim:** a group is a collection of moves that can be combined and undone. Let each move act on a space, stretching it by at most a fixed amount. Can you always choose a new way to measure length so that no move stretches anything? In 1950 Jacques Dixmier showed that you can when the group is amenable, which means that it has a fair way to take averages. Dixmier asked whether only those groups allow it. The answer is yes.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.Dixmier.current_main_theorem` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/DixmierAllDiscrete.lean):

```lean
def CurrentMainTheorem : Prop :=
  ∀ (G : Type u) [Group G] [TopologicalSpace G] [DiscreteTopology G],
    (Amenable G ↔ Unitarizable.{u, max u v} G) ∧
    ∀ (ε : ℝ), 0 < ε → ¬ Amenable G →
      ∃ (H : Type (max u v)) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
        (_ : CompleteSpace H) (π : G →* (H →L[ℂ] H)),
        (Countable G → TopologicalSpace.SeparableSpace H) ∧
        (∀ g, ‖π g‖ ≤ 1 + ε) ∧ ¬ SimilarToUnitary π

theorem current_main_theorem : CurrentMainTheorem.{u,v}
```

The first part answers Dixmier: a group is amenable exactly when a new way to measure length can always be found. The second part says more: if a group is not amenable, this fails even for actions that stretch by almost nothing.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on uniformly bounded representations](https://en.wikipedia.org/wiki/Uniformly_bounded_representation), section "Dixmier problem".
- **1.2** We read the statement and its five definitions. The rest is Mathlib's own.
- **1.3** Lean proves that finite groups are amenable, that the group with one move passes both sides of the test, and that the claim follows from the theorem.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It called this "a faithful formalization of the Dixmier unitarizability problem", and found "no trick".
- **1.5** We made a wrong version whose second part forgets "not amenable". Lean proves that it is false for the group with one move, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 39 `.lean` files that the proof needs, about 4,100 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. One expert, [Vadim Alekseev](https://arxiv.org/abs/2612.48798), wrote "a more geometric account of OpenAI's solution", but it doesn't discuss the Lean statement.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38019899278/DixmierAllDiscrete.json) on this proof, and both accepted.
- **4.3** The paper is on arXiv under its author's name. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. But the [Kourovka Notebook](https://arxiv.org/abs/1401.0300), the standard list of open problems about groups, calls it an "unverified AI solution" in its December edition (20.62). That means no mathematician had confirmed it to the editors yet.
