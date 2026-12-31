# Thompson's group F is not amenable

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [thompson-group.ptd](thompson-group.ptd).*

**Claim:** picture a ruler from 0 to 1 made of rubber. Cut it at halves, quarters, eighths and so on, and stretch or shrink each piece by a power of 2, so that it still goes from 0 to 1. All the ways to do this form Thompson's group F.

Some groups allow a perfectly fair average: one that gives the same answer however the group shifts things around. The claim is that F allows none. This had been a famous open question since the 1970s. A paper from 2009 that claimed the opposite turned out to have an error.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. But two mathematicians have written out its idea as a short proof of their own (check 4).

**Theorem:** `OAI.ThompsonNonamenability.thompson_F_nonamenable_composition` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/ThompsonNonamenability.lean):

```lean
theorem thompson_F_nonamenable_composition :
    ∃ group : Group F, letI := group;
      (∀ (h g : F) (x : UnitInterval),
        (h * g).val.toHomeomorph x = h.val.toHomeomorph (g.val.toHomeomorph x)) ∧
      ¬ Nonempty (InvariantMean F)
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Sources: [OpenAI's paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Thompsons-group-F-is-nonamenable-September-23-2026/paper.pdf) and [Kim and Lodha's note](https://arxiv.org/abs/2610.18360). Both define F and "amenable" as Lean does.
- **1.2** We read the statement and its definitions of F and of a fair average. The rest is Mathlib's own.
- **1.3** Lean proves that F here isn't empty, that combining two maps can only mean doing one after the other, and that every finite group does have a fair average, as it should.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized the question about F, and called the statement "neither weaker nor stronger" than the usual one.
- **1.5** We made a wrong version that forgets one rule: that the average of 1, 1, 1, … is 1. Lean proves that every group then has such an "average", so the claim would be false. A third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 68 `.lean` files that the proof needs, about 9,500 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Two experts on F, Sang-hyun Kim and Yash Lodha, [wrote a short proof of their own](https://arxiv.org/abs/2610.18360) based on OpenAI's idea, "human written" and with no part "produced by AI". The [Kourovka Notebook](https://arxiv.org/abs/1401.0300), the standard list of open problems about groups, now marks the question as solved (12.20), confirmed by Kim, Lodha and Mikael de la Salle. But none of them discusses the Lean statement. Bo Cowgill [compared the Lean statement with the paper](https://github.com/google-deepmind/formal-conjectures/pull/7748) and found that they agree, but we found no sign that Cowgill works on this subject.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38040214623/ThompsonNonamenability.json) on this proof, and both accepted.
- **4.3** The note is on arXiv under Kim's and Lodha's names. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. Wikipedia still [calls the question open](https://en.wikipedia.org/wiki/Thompson_groups#Amenability), but mentions this proof and Kim and Lodha's note.
