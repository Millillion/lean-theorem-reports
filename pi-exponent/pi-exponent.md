# The irrationality exponent of π is 2

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [pi-exponent.ptd](pi-exponent.ptd).*

**Claim:** 22/7 is close to π, and 355/113 is much closer. How close can a fraction get, compared with the size of its bottom number q? For every number that isn't a fraction, there are infinitely many fractions that are closer than 1/q². Some strange numbers do much better than that. Does π?

The theorem says no. For any power above 2, such as q²·⁰¹, only finitely many fractions are closer to π than 1 divided by that power. In the words of mathematicians, the irrationality exponent of π is exactly 2. Before, the best proven limit was about 7.1.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.PiExponent.main` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/PiExponent.lean):

```lean
theorem main :
  (∀ ν : ℝ, 2 < ν → ∃ Q : ℤ, 2 ≤ Q ∧
    ∀ p q : ℤ, Q ≤ q →
      (q : ℝ) ^ (-ν) ≤ |Real.pi - (p : ℝ) / (q : ℝ)|) ∧
  sSup {ν : ℝ | 0 < ν ∧
    Set.Infinite {r : ℚ | 2 ≤ r.den ∧
      0 < |Real.pi - (r : ℝ)| ∧
      |Real.pi - (r : ℝ)| < (r.den : ℝ) ^ (-ν)}} = 2
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [MathWorld's page on the irrationality measure](https://mathworld.wolfram.com/IrrationalityMeasure.html), another name for this exponent. It also names OpenAI's result.
- **1.2** We read the statement. It has no definitions of its own: everything in it is Mathlib's own.
- **1.3** Lean proves that the first half means that no exponent above 2 works for π, in the words of Mathlib's own definition (`LiouvilleWith`). It also proves that the theorem includes the old fact that π isn't a fraction.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It said that this is "the irrationality measure of π is exactly 2", and "I see no trick making it trivially true or false".
- **1.5** We made a wrong version for every exponent from 1 up. Lean proves that it is false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 869 `.lean` files that the proof needs, about 94,900 lines. In 15 files, we changed 37 lines so that they work with the newer Mathlib. Every change is in [the patch](pi-exponent.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The mathematician Bogdan Grechuk [explained the theorem](https://functor.network/user/3333/entry/2034), and says that it comes with a formal proof in Lean. But Grechuk doesn't explain the Lean statement itself.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38015544207/PiExponent.json) on this proof, and both accepted.
- **4.3** The explanation is on Grechuk's own page. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof.
