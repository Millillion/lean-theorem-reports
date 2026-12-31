# e and π are algebraically independent

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [e-and-pi.ptd](e-and-pi.ptd).*

**Claim:** the two most famous numbers in mathematics, e = 2.718… and π = 3.141…, have nothing to do with each other through ordinary arithmetic. No formula that adds and multiplies e, π and fractions gives exactly zero, unless it gives zero for all numbers.

So e + π and e × π are not fractions. Until this proof, nobody could show even that.

**Verdict:** proven beyond a reasonable doubt.

**What doubt remains:**

- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.
- We found only one named person who has run comparator on this proof, and the same person is our expert on the statement (check 4).

**Theorem:** `OAI.NumberTheory.Transcendence.Exponential.algebraicIndependent_e_pi` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/AlgebraicIndependenceEPi.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612):

```lean
theorem algebraicIndependent_e_pi :
    AlgebraicIndependent ℚ ![e, π]
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on irrational numbers](https://en.wikipedia.org/wiki/Irrational_number#Open_questions), which lists this as an open question.
- **1.2** We read the statement and everything it uses. All of it is Mathlib's own, and `e` is short for Mathlib's `Real.exp 1`.
- **1.3** Lean proves that e and π here are the usual numbers, that the theorem means what the claim says, and that e + π and e × π are then not fractions, nor solutions of any equation with whole-number coefficients.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized the claim. It found no trick.
- **1.5** We made a wrong version that allows any real numbers in the formula, not only fractions. Lean proves that it is false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We downloaded [Andrew Sutherland's export](https://math.mit.edu/~drew/schanuel/), and it matches the fingerprint there: `7be9bb22…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: PASS

- **4.1** Andrew Sutherland, a number theorist at MIT, [says that with this proof](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/New.20openAI.20results/near/649623160) "e and π are algebraically independent". [Sutherland also shows in Lean](https://math.mit.edu/~drew/bridges/) that this statement makes e + π and e × π irrational.
- **4.2** Sutherland [ran comparator with five checkers](https://math.mit.edu/~drew/schanuel/) on this proof, and all accepted.
- **4.3** Both pages are on Sutherland's own site at MIT, and the message is from Sutherland's account on the Lean community's forum.
- **4.4** We found one objection: that π and e can be treated as exact fractions if one gives up Lean's three standard axioms. That is about other numbers that are close to them, not about e and π.
