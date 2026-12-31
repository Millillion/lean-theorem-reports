# Schanuel's conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [schanuel.ptd](schanuel.ptd).*

**Claim:** raising the number *e* to a power creates no unexpected relations between numbers. More exactly, take n numbers, none of which can be made from the others by multiplying by fractions and adding. Among those n numbers and their n exponentials, at least n satisfy no polynomial equation with fraction coefficients, even together.

Stephen Schanuel proposed it in the 1960s. It would settle many old questions at once, for example whether *e* + π is a fraction (it isn't).

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper.

**Theorem:** `OAI.NumberTheory.Transcendence.schanuel` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/Schanuel.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612):

```lean
theorem schanuel (n : ℕ) (z : Fin n → ℂ) (h : LinearIndependent ℚ z) :
    n ≤ Algebra.trdeg ℚ (adjoin ℚ (Set.range z ∪ Set.range (cexp ∘ z)))
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Sources: [Wikipedia](https://en.wikipedia.org/wiki/Schanuel%27s_conjecture) and [OpenAI's paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf). Lean states the same thing.
- **1.2** We read the whole statement. Everything in it is Mathlib's own.
- **1.3** Lean proves that the conclusion means exactly this: n of the numbers in that field satisfy no polynomial equation together. It also proves that the theorem includes a famous old one, that *e* to any algebraic power except 0 is transcendental.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized Schanuel's conjecture in its standard form.
- **1.5** We made a wrong version that counts only the exponentials, not the numbers themselves. Lean proves that it is false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** The export is [Andrew Sutherland's](https://math.mit.edu/~drew/schanuel/), made from this commit. It matches the fingerprint there: `b79c97f7…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS, accepted by 6 of 6 checkers

- **3.1** All six accepted it: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs. lean4lean first ran out of memory on our laptop, so we ran it again.
- **3.2** Not needed: no checker found a mistake in the export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Jonathan Kirby, a leading expert on this conjecture, [explains it and calls the result astonishing](https://www.uea.ac.uk/about/news/article/ai-maths-breakthrough-most-surprising-yet), but says "if the AI proof is correct" and doesn't discuss the Lean statement.
- **4.2** Andrew Sutherland, a mathematician at MIT, [ran comparator with five checkers](https://math.mit.edu/~drew/schanuel/) on this proof, and all accepted.
- **4.3** Both sources are on the pages of the authors' own universities.
- **4.4** We found no objection to the statement. One extra test by Sutherland, a recheck of the whole project at once, ran out of memory after 24 hours without rejecting anything. The same recheck with lean4lean passed.
