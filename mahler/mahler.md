# Mahler's conjecture for symmetric shapes

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [mahler.ptd](mahler.ptd).*

**Claim:** take any solid shape without dents that looks the same from opposite sides, like a ball or a cube. It has a partner shape, called its polar: the larger the shape, the smaller the partner. Multiply the two volumes. No shape gives a smaller answer than the cube.

Kurt Mahler asked this in 1939. It holds in every number of dimensions, not only in three.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.SymmetricMahler.symmetric_mahler` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/MahlerConjecture.lean):

```lean
def coordinatePolar (K : Set (I → ℝ)) : Set (I → ℝ) :=
  {p | ∀ v ∈ K, (∑ i, p i*v i) ≤ 1}

theorem symmetric_mahler {n : ℕ} (hn : 1 ≤ n)
    {K : Set (Fin n → ℝ)} (hK : IsCompact K) (hconv : Convex ℝ K)
    (hsym : ∀ x ∈ K, -x ∈ K) (hint : (interior K).Nonempty) :
    (4:ℝ)^n/(Nat.factorial n:ℝ) ≤
      (volume K).toReal*(volume (coordinatePolar K)).toReal
```

Here 4ⁿ/n! is the answer for the cube. [The conjecture for shapes that aren't symmetric](../general-mahler/general-mahler.md) is a different theorem. We checked it separately.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the Mahler volume](https://en.wikipedia.org/wiki/Mahler_volume).
- **1.2** We read the statement and its one definition, the polar. The rest is Mathlib's own.
- **1.3** Lean proves that the polar is the usual one, that both volumes are ordinary finite numbers, and that the cube gives exactly 4ⁿ/n!. So the theorem says that the cube is best.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It called the statement "exactly the symmetric Mahler conjecture, neither weaker nor stronger".
- **1.5** We made a wrong version that forgets the symmetry. Lean proves that it is false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 229 `.lean` files that the proof needs, about 21,400 lines. In four files, we changed six lines so that they work with the newer Mathlib. Every change is in [the patch](mahler.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Experts have built on the result in papers, such as [Matthieu Fradelizi and Cheng Lin](https://arxiv.org/abs/2612.35348) and [Martin Winter](https://arxiv.org/abs/2610.09990), but they don't discuss what the Lean statement says.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38019899278/MahlerConjecture.json) on this proof, and both accepted.
- **4.3** The papers are on arXiv under their authors' names. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
