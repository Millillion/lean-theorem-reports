# Beal's conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [beal.ptd](beal.ptd).*

**Claim:** if Aˣ + Bʸ = Cᶻ, where all six are positive whole numbers and the powers x, y and z are 3 or more, then some prime number divides A, B and C.

For example, 3³ + 6³ = 3⁵, and 3 divides 3, 6 and 3. The conjecture says that every solution is like this. [Fermat's Last Theorem](../fermat/fermat.md) follows from it. Andrew Beal, a banker, offers a million dollars for a proof.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- Only one step is missing, 4.1. We found no number theorist who has explained that the Lean statement says the same as Beal's conjecture. It is one line long, and Lean proves that it matches Beal's own wording (step 1.3).
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. OpenAI says that the two use different arguments.
- The prize hasn't been awarded. It [asks for a peer-reviewed paper](https://en.wikipedia.org/wiki/Beal_conjecture#Prize), and there isn't one yet.

**Theorem:** `BealConjecture.beal_conjecture` in [openai/math at commit `d8a83e9`](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/Beal.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612):

```lean
def bealConjecture : Prop := ∀ {A B C x y z : ℕ},
    A ≠ 0 → B ≠ 0 → C ≠ 0 → 2 < x → 2 < y → 2 < z →
    A^x + B^y = C^z → 1 < Finset.gcd {A, B, C} id

theorem beal_conjecture : bealConjecture
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Andrew Beal's own page](https://www.bealconjecture.com/) and [OpenAI's description of the theorem](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/385.md).
- **1.2** We read the whole statement. Everything in it is Mathlib's own. It is older than the proof: it is word for word the one in [a public library of open problems](https://github.com/google-deepmind/formal-conjectures/blob/dafc97c41c5b3807281840878d096534769e7876/FormalConjectures/Wikipedia/BealConjecture.lean).
- **1.3** Lean proves that the statement is the same as Beal's own wording, with a common prime factor. It also proves the example 3³ + 6³ = 3⁵, and that Fermat's Last Theorem follows.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized exactly Beal's conjecture.
- **1.5** We made a wrong version that allows powers of 2. Lean proves that it is false. A third AI, also with no hint, caught it.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** The export is [Andrew Sutherland's](https://math.mit.edu/~drew/beal/), made from this commit. It matches the fingerprint there: `5f1e6f05…`. It holds the proofs of both Beal's conjecture and Fermat's Last Theorem.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS, accepted by 6 of 6 checkers

- **3.1** All six accepted it: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs. con-leche and con-ron first ran out of memory on our laptop, so we ran those two again with fewer threads.
- **3.2** Not needed: no checker found a mistake in the export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not finished. Andrew Sutherland, a number theorist at MIT, [calls the statement](https://math.mit.edu/~drew/beal/) "Beal's conjecture in gcd form", but says that whether it matches OpenAI's claims is a separate question. Bo Cowgill, an economist, [compared the statement](https://github.com/google-deepmind/formal-conjectures/pull/10589) with the public library's and found that they match.
- **4.2** Sutherland also [ran comparator with five checkers](https://math.mit.edu/~drew/beal/) on this proof, and all accepted.
- **4.3** Sutherland's results are on MIT's own website.
- **4.4** The objections we found, and the answers:
  - *The Lean proof differs from OpenAI's paper.* That is true, but it doesn't make the Lean proof wrong. The paper could still have mistakes.
  - *"Even with a Lean certificate, the job is only half done", [says Bjorn Poonen](https://www.scientificamerican.com/article/ai-solves-the-beal-conjecture-a-difficult-generalization-of-fermats-last-theorem/), a number theorist at MIT.* That is about people understanding the proof, not about whether it is right.
