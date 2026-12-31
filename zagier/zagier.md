# Zagier's conjecture on multiple zeta values

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [zagier.ptd](zagier.ptd).*

**Claim:** ζ(3) is the sum 1 + 1/2³ + 1/3³ + … forever. Multiple zeta values are sums of the same kind with several whole numbers at once. For example, ζ(3,2) adds up 1/(n³m²) for all whole numbers n > m > 0. The powers added together, here 3 + 2 = 5, are called the weight.

Many of these sums are made from each other. For example, ζ(2,1) = ζ(3). So how many truly different ones are there of each weight, if you may add them and multiply them by fractions? In 1994, Don Zagier conjectured the answer: 1, 0, 1, 1, 1, 2, 2, 3, 4, 5, 7, … for weights 0, 1, 2, and so on. Each number is the sum of the ones two and three places before it. This theorem says that this is right for every weight.

It was known that there are never more than that. Whether there could be fewer was open, even for weight 5.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.NumberTheory.Transcendence.MixedTate.ZagierMZV.zagier_conjecture` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/ZagierMZV.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612):

```lean
theorem zagier_conjecture :
    ∀ n : ℕ, Module.finrank ℚ (mzvSpanOfWeight n) = zagierDim n
```

`mzvSpanOfWeight n` is everything you can make from the sums of weight `n`. `finrank ℚ` counts how many truly different ones are needed. `zagierDim` is the list of numbers above.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on multiple zeta values](https://en.wikipedia.org/wiki/Multiple_zeta_function).
- **1.2** We read the statement and its six short definitions. The rest is Mathlib's own.
- **1.3** Lean proves that the sums are the ones in the claim, that every one of them has a finite value, that each weight has only finitely many of them, and that the list starts with the numbers above.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized Zagier's conjecture, said "It is the standard form", and found no trick.
- **1.5** We made a wrong version with 1 in place of 0 for weight one. Lean proves that it is false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We downloaded [Andrew Sutherland's export](https://math.mit.edu/~drew/leopoldt/), and it matches the fingerprint there: `f72a1a9a…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. OpenAI took the statement from Google DeepMind's public library of conjectures, where Jean-Guillaume Durand wrote it. Before this proof, Moritz Firsching of Google DeepMind [reviewed it there](https://github.com/google-deepmind/formal-conjectures/pull/3815) and wrote that it "looks mathematically correct to me". But Firsching didn't explain it, and we could not confirm that this is Firsching's subject.
- **4.2** Andrew Sutherland, a number theorist at MIT, [ran comparator with five checkers](https://math.mit.edu/~drew/leopoldt/) on this proof, and all accepted. The page says that it doesn't judge whether the statements say what is claimed.
- **4.3** The page is on Sutherland's own site at MIT.
- **4.4** We found no objection to the proof.
