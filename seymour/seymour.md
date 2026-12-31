# Seymour's second neighborhood conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [seymour.ptd](seymour.ptd).*

**Claim:** picture a social network where following only goes one way: if you follow me, I don't follow you. Then someone has at least as many friends of friends as friends. Here your friends are the people you follow, and your friends of friends are the people they follow whom you don't follow yourself.

Paul Seymour asked this in 1990.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no established expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. But four mathematicians have since published a shorter proof, which they say Claude found (check 4).

**Theorem:** `OAI.SeymourSecondNeighborhood.exists_goodVertex` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/SeymourSecondNeighborhood.lean):

```lean
variable [Nonempty V]

theorem exists_goodVertex (r : V → V → Prop) (hr : IsOriented r) :
    ∃ v, GoodVertex r v
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the problem](https://en.wikipedia.org/wiki/Second_neighborhood_problem).
- **1.2** We read the statement and its four short definitions: one-way arrows, friends, friends of friends, and a "good" person. The rest is Mathlib's own.
- **1.3** Lean proves that these definitions mean what the claim says.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized Seymour's conjecture "at the same strength".
- **1.5** We made a wrong version where two people can follow each other. Lean proves that it is false: two people who follow each other have one friend each and no friends of friends. A third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 43 `.lean` files that the proof needs, about 4,900 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Four graph theorists, among them Stéphan Thomassé, who had earlier given a short proof of a special case, [published a shorter proof](https://arxiv.org/abs/2611.32872) that uses part of OpenAI's. They say that Claude found it after a suggestion of theirs. They call the conjecture "recently proved by OpenAI", but they don't discuss the Lean statement. Qihuan Xie, a student at the University of British Columbia, [explains an independent Lean version of the same statement](https://github.com/QihuanXie/seymour-second-neighbourhood) and proves it in another way, with some help from Claude. But we found no earlier work by Xie on this subject.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38019899278/SeymourSecondNeighborhood.json) on this proof, and both accepted.
- **4.3** The shorter proof is on arXiv under its four authors' names. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. Wikipedia still calls the problem unsolved, but mentions both proofs.
