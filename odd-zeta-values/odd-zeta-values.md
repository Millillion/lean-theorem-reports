# π and the odd zeta values are algebraically independent

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [odd-zeta-values.ptd](odd-zeta-values.ptd).*

**Claim:** add up 1 + 1/2³ + 1/3³ + 1/4³ + … forever, and you get a number called ζ(3). Use the power 5 instead of 3 and you get ζ(5), and so on for every odd power. These numbers and π have nothing to do with each other through ordinary arithmetic. No formula that adds and multiplies some of them with fractions gives exactly zero, unless it gives zero for all numbers.

So none of them is a fraction. In 1978, Roger Apéry proved that for ζ(3), and the rest stayed open for decades.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.NumberTheory.Transcendence.MixedTate.Hoffman.algebraicIndependent_pi_oddZeta` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/HoffmanBasis.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612):

```lean
theorem algebraicIndependent_pi_oddZeta :
    AlgebraicIndependent (algebraicClosure ℚ ℂ) (fun
      | (none : Option ℕ) => (Real.pi : ℂ)
      | some n => riemannZeta (2 * n + 3))
```

It says a little more than the claim: besides fractions, the formula may also use numbers like √2.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the values of the zeta function](https://en.wikipedia.org/wiki/Particular_values_of_the_Riemann_zeta_function).
- **1.2** We read the statement and everything it uses. All of it is Mathlib's own.
- **1.3** Lean proves that the numbers in the statement are π and the sums in the claim, that the theorem means what the claim says, and that then none of these numbers is a fraction, nor a solution of any equation with whole-number coefficients.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized the claim. It found no trick.
- **1.5** We made a wrong version with the even powers. Lean proves that it is false, because ζ(2) is π²/6, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We downloaded [Andrew Sutherland's export](https://math.mit.edu/~drew/leopoldt/), and it matches the fingerprint there: `236a8e51…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Two papers, by [Adrien Fradin and Abderrahim Bendahi](https://arxiv.org/abs/2612.20550) and by [Li Xiang](https://arxiv.org/abs/2612.21001), already build on this Lean theorem and describe it the same way. But we could not confirm that the authors are known experts in this subject.
- **4.2** Andrew Sutherland, a number theorist at MIT, [ran comparator with five checkers](https://math.mit.edu/~drew/leopoldt/) on this proof, and all accepted. The page says that it doesn't judge whether the statements say what is claimed.
- **4.3** The page is on Sutherland's own site at MIT.
- **4.4** We found no objection to the proof.
