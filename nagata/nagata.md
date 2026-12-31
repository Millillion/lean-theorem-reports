# Nagata's conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [nagata.ptd](nagata.ptd).*

**Claim:** mark 10 or more points in a plane, without any special pattern. For each point, choose how many times a curve must pass through it. The more you ask for, the more complicated the curve must be. Its degree says how complicated it is: a line has degree 1, a circle has degree 2, and so on.

In 1959, Masayoshi Nagata conjectured how large the degree must be: larger than all your numbers added up, divided by the square root of the number of points. Nagata proved it for 16, 25, 36 points and so on, and used that to answer one of Hilbert's famous problems. The theorem says that it's true for every number of points from 10 up.

**Verdict:** proven beyond a reasonable doubt.

**What doubt remains:**

- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed. But Thomas Eckl, a human expert, has written out the proof in full (see 4.1).

**Theorem:** `OAI.Nagata.nagata_conjecture` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/Nagata.lean):

```lean
theorem nagata_conjecture :
    ∀ count : ℕ, 10 ≤ count →
      ∃ exceptional : ℕ → Set (OrderedDistinctPoints count),
        (∀ index, IsConfigurationZariskiClosed (exceptional index) ∧
          exceptional index ≠ Set.univ) ∧
        (∃ points : OrderedDistinctPoints count, ∀ index, points ∉ exceptional index) ∧
        ∀ points : OrderedDistinctPoints count, (∀ index, points ∉ exceptional index) →
          ∀ curve : Workers.W10.EffectivePlaneCurve, ∀ multiplicities : Fin count → ℕ,
            (∀ index, multiplicities index ≤ W15.curveOrdinaryMultiplicity curve (points.val index)) →
            (∑ index, (multiplicities index : ℝ)) <
              (Workers.W10.curveDegree curve : ℝ) * Real.sqrt (count : ℝ)
```

The sets called `exceptional` hold the special patterns, for which it can fail. They are thin, like curves in a plane, and most choices of points are in none of them. The same file has two more theorems, a helper and the same result in coordinates. We checked them in the same run.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the conjecture](https://en.wikipedia.org/wiki/Nagata%27s_conjecture_on_curves).
- **1.2** We read the statement and everything it uses. The definition of a curve is unusual: it's a list of pieces, each with a count of how often it is repeated. The rest is standard.
- **1.3** Lean proves that every equation of a curve gives one of the file's curves, with the right degree and the right points, and that passing through a point at least once means what it should.
- **1.4** A second AI (Claude Fable 5.2) saw only the Lean, with no hint. It said that this is "Nagata's conjecture (1959), in its standard strict, very-general-points form", and "neither weaker nor stronger".
- **1.5** We made a wrong version that starts at 9 points. Lean proves that it is false: some curve of degree 3 passes through any 9 points. A third AI (Claude Fable 5.2), also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 117 `.lean` files that the proof needs, about 37,000 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: PASS

- **4.1** [Thomas Eckl](https://arxiv.org/abs/2612.02169), a mathematician at the University of Liverpool who works on this kind of geometry, checked by hand what this Lean statement says, piece by piece (section 2.1). The result: it "actually corresponds to Nagata's Conjecture". Eckl also wrote out the proof for humans, and says that no AI was used, except for a few web searches and the figures.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38051470892/Nagata.json) on this proof, and both accepted.
- **4.3** The article is on arXiv under Eckl's name. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. Eckl calls the Lean code "a paradigm of AI slop", because it is so hard to read. That is about style: the checkers followed every step.
