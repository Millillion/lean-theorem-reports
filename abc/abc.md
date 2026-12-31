# The abc conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [abc.ptd](abc.ptd).*

**Claim:** take whole numbers with a + b = c that share no prime factor. Multiply together the different primes that divide a, b and c, and call the result r. Then c is almost never much bigger than r: for every ε > 0, only finitely many such triples have c > r¹⁺ᵋ.

For example, 1 + 8 = 9 gives r = 2 × 3 = 6, so c is bigger than r. The conjecture says that such triples are rare.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- Only one step is missing, 4.1. We found no number theorist who has explained, in their own words, that the statement is right.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's 82-page paper.

**Theorem:** `OAI.NumberTheory.ABC.abc` in [openai/math at commit `d8a83e9`](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/ClassicalABC.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612):

```lean
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

theorem abc (ε : ℝ) (hε : 0 < ε) :
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite
```

This is not Shinichi Mochizuki's proof from 2012, or the separate one that Levent Alpöge announced in December.

## Check 1, the statement says what is claimed: PASS

- **1.1** Sources: [OpenAI's paper](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-abc-conjecture-December-11-2026/paper.pdf) and [Wikipedia](https://en.wikipedia.org/wiki/Abc_conjecture).
- **1.2** We read the whole statement. Everything but `radical` is Mathlib's own. The statement is older than the proof: it is word for word the one in [a public library of open problems](https://github.com/google-deepmind/formal-conjectures/blob/dafc97c41c5b3807281840878d096534769e7876/FormalConjectures/Wikipedia/ABC.lean).
- **1.3** Lean proves that `radical` is the same as Mathlib's own version, that the condition on shared primes is the usual one, and that 1 + 8 = 9 is one of the rare triples for ε = 1/10. It also proves a known consequence: Fermat's Last Theorem for all large enough powers, when the numbers share no prime.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized the abc conjecture, "neither weaker nor stronger".
- **1.5** We made two wrong versions. One counts repeated primes, and Lean proves that it is trivially true. The other lets the numbers share primes, and Lean proves that it is false. A third AI, also with no hint, caught the first.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** The export is [Andrew Sutherland's](https://math.mit.edu/~drew/abc/), made from this commit. It matches the fingerprint there: `cc285f15…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS, accepted by 6 of 6 checkers

- **3.1** All six accepted it: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not finished. We found no number theorist who has explained this Lean statement in their own words. The closest is [a paper by Tokuhiro Eto](https://hexagonmath.org/2612.01760v1), a mathematician at Lyon, which explains it in section 7.1. But its page says that the text is mostly AI-generated, and that a human has checked and understood only some parts.
- **4.2** Andrew Sutherland, a number theorist at MIT, [ran comparator with five checkers](https://math.mit.edu/~drew/abc/) on this proof, and all accepted. Sutherland says that whether the statement is right is a separate question.
- **4.3** Sutherland's results are on MIT's own website.
- **4.4** The objections we found, and the answers:
  - *The condition on shared primes [skips numbers that are equal](https://github.com/google-deepmind/formal-conjectures/issues/8298).* It makes no difference. Lean proves that the condition is the usual one.
  - *Comparator rejected OpenAI's first release.* That was a different theorem in the same batch, and OpenAI has fixed it.
  - *The proof was scrambled to make it hard to read.* That is Alpöge's proof, not this one.
