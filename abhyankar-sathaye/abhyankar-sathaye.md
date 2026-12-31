# The Abhyankar–Sathaye conjecture is false

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [abhyankar-sathaye.ptd](abhyankar-sathaye.ptd).*

**Claim:** a flat floor in a room has a simple formula: height = 0. If you bend the whole room smoothly, using only polynomials that can be undone, the floor becomes a curved sheet. It is still a copy of a flat plane, and undoing the bend makes it flat again. Now suppose that you only know that a sheet is a perfect copy of a flat space. Can some such bend of the whole room always make it flat? Shreeram Abhyankar and Avinash Sathaye asked this in the 1970s.

The answer is no in every room with 4 or more dimensions, with complex numbers as coordinates. With 2 dimensions it is yes. With 3 dimensions it is still open.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.AbhyankarSathaye.exists_noncoordinate_polynomial` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/AbhyankarSathaye.lean):

```lean
theorem exists_noncoordinate_polynomial (n : ℕ) (hn : 4 ≤ n) :
    ∃ F : MvPolynomial (Fin n) ℂ,
      Nonempty ((MvPolynomial (Fin n) ℂ ⧸ Ideal.span {F}) ≃ₐ[ℂ]
        MvPolynomial (Fin (n - 1)) ℂ) ∧
      ¬ ∃ (equiv : MvPolynomial (Fin n) ℂ ≃ₐ[ℂ] MvPolynomial (Fin n) ℂ)
        (index : Fin n), equiv (MvPolynomial.X index) = F
```

`F` is the formula of the sheet. The first part says that the sheet is a copy of flat space with one dimension less. The second part says that no bend of the whole space turns one of the coordinates into `F`.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [MathWorld's page on the conjecture](https://mathworld.wolfram.com/Abhyankar-SathayeConjecture.html), which also names OpenAI's result.
- **1.2** We read the statement. It has no definitions of its own: everything in it is Mathlib's own.
- **1.3** Lean proves that the theorem contradicts the conjecture in every dimension from 4 up, that it doesn't matter which coordinate is used, and that a constant can't be the formula `F` of the second part.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It said that this "contradicts the Abhyankar–Sathaye embedding conjecture" "in every dimension n ≥ 4".
- **1.5** We made a wrong version that forgets that the sheet is a copy of flat space. Lean proves it easily, with `F` = 0, and a third AI, also with no hint, saw that it says nothing about the conjecture.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 15 `.lean` files that the proof needs, about 1,400 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The closest are Jérémy Blanc and Parnashree Ghosh, two experts on this problem. [They write](https://arxiv.org/abs/2612.41177) that the answer is no in 4 dimensions with complex numbers, and cite another OpenAI paper for it. But they don't mention the Lean statement. [MathWorld's page](https://mathworld.wolfram.com/Abhyankar-SathayeConjecture.html), credited to Eric Weisstein, describes the formal result: polynomials that are not coordinates, "in all ambient dimensions at least four". But it doesn't explain the Lean statement either.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38017370880/AbhyankarSathaye.json) on this proof, and both accepted.
- **4.3** The paper is on arXiv under its authors' names. The page is on MathWorld's own website, which names Weisstein as its creator. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
