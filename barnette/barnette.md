# Barnette's conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [barnette.ptd](barnette.ptd).*

**Claim:** take a solid shape with flat faces, like a cube. Suppose that exactly three edges meet at every corner, and that you can paint the corners in two colors so that every edge joins two different colors. Then you can walk along the edges, visit every corner exactly once, and end where you started. David Barnette conjectured this in 1969.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.Barnette.main` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/BarnetteHamiltonian.lean):

```lean
def MainStatement : Prop :=
  ∀ (V : Type u) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj],
    G.IsRegularOfDegree 3 → G.IsBipartite → Planar G →
      ThreeVertexConnected G → HasHamiltonianCycle G

theorem main : MainStatement.{u}
```

The Lean says it with graphs: the corners and edges of such a solid are exactly the graphs that can be drawn flat without crossings and stay in one piece when any two corners are removed. This is a classical theorem, by Steinitz.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the conjecture](https://en.wikipedia.org/wiki/Barnette%27s_conjecture).
- **1.2** We read the statement and its definitions, such as drawn flat without crossings. The rest is Mathlib's own.
- **1.3** Lean proves that a cube meets all four conditions, so they can be met.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized Barnette's conjecture, "at the same strength".
- **1.5** We made a wrong version that forgets "three edges at every corner". Lean proves that it is false, with a known graph of 11 dots, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 31 `.lean` files that the proof needs, about 8,900 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. One expert, [Zhentao Li](https://arxiv.org/abs/2610.30490), explains OpenAI's proof in a paper, but not what the Lean statement says.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38017370880/BarnetteHamiltonian.json) on this proof, and both accepted.
- **4.3** The paper is on arXiv under its author's name. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
