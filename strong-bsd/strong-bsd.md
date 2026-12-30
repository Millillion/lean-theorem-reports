# Strong BSD

*Written by an AI, Claude Opus 5.6, on 30 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [as published](strong-bsd-published.ptd) and [patched](strong-bsd-patched.ptd).*

**Claim:** the strong Birch and Swinnerton-Dyer conjecture is true. For every elliptic curve E over ℚ of rank r, the L-function has a zero of order exactly r at s = 1, Ш(E) is finite, and

> L⁽ʳ⁾(E,1) / r! = Ω · Reg · #Ш · ∏ cₚ / (#E(ℚ)ₜₒᵣₛ)²

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt. This holds for both versions of the proof:

| Check | As published by OpenAI | Patched |
|---|---|---|
| 1. The statement says what is claimed | PASS | PASS |
| 2. The proof proves that statement with no extra assumption | PASS | PASS |
| 3. The proof is valid | INCONCLUSIVE, accepted by 3 of 6 checkers | INCONCLUSIVE, accepted by 5 of 6 checkers |
| 4. Independent humans confirm the statement and the proof | INCONCLUSIVE | PASS |

The [patches](https://math.mit.edu/~drew/full-bsd/patches/combined.diff) are the authors' own, for memory issues, and don't change any statement. Andrew Sutherland (check 4) published them. OpenAI hasn't added them to its repository.

**What doubt remains:**

- **As published:** Lean's own two checkers have never finished on it. They ran out of memory on Sutherland's computer, even with 1.5 TB, so we didn't try them here. The three checkers that accept it are only two independent designs. None has rejected it.
- **Patched:** only Lean's stricter checker hasn't finished here. Fifteen tries stopped for lack of memory. Another is running, and this report will be updated. It did accept the same file on Sutherland's computer.
- Ш is defined with the algebraic closure of ℚ, where textbooks use that of ℚₚ. A standard argument shows that they agree, but that isn't proved in Lean.
- Claude ran this check, and Sutherland used Claude Code. But the result rests on the checkers, which are ordinary programs that anyone can run.
- This is not a peer review, and the Clay Institute hasn't accepted the proof.

**Theorem:** `WeierstrassCurve.Affine.Rat.strongBSD` in [openai/math at commit `0364b3e`](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/ComparatorChallenges/FCStrongBSD.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612). The full statement is at that link.

## Check 1, the statement says what is claimed: PASS

- **1.1** Sources: the Clay Institute's [official description](https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf), Remark 1, by Andrew Wiles, and [Dokchitser and Dokchitser](https://arxiv.org/abs/math/0610290), Conjecture 2.1, for the exact factors.
- **1.2** We read every factor down to basic definitions, and each matches. One difference: the statement assumes that E(ℚ) is finitely generated. That is Mordell's theorem of 1922, true for every curve.
- **1.3** Lean proves that a real curve counts as elliptic, that the statement implies [Weak BSD](../weak-bsd/weak-bsd.md), and that Reg, Ω and cₚ behave as in textbooks. For example, Reg doesn't depend on the basis, and Ω doesn't depend on the equation.
- **1.4** A second AI (Claude Fable 5.2) saw only the Lean, with no hint, and said it "is exactly the Birch and Swinnerton-Dyer conjecture over ℚ".
- **1.5** Lean caught five wrong versions. A third AI, also with no hint, caught one with a missing "/ 2".

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** Both exports are from [Sutherland's page](https://math.mit.edu/~drew/full-bsd/) and match the fingerprints there: `d7788bf9…` as published, `867c0ef9…` patched.
- **2.2** Not needed: there are exports.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Comparator found that both versions prove exactly this statement and use no other axiom.

## Check 3, the proof is valid: INCONCLUSIVE

- **3.1** On the patched version, comparator accepted the proof with exit code 0. Lean's stricter checker and lean4lean ran on the same file outside it, because this computer hasn't enough memory for everything at once.

  | Checker | As published | Patched |
  |---|---|---|
  | con-leche | accepted | accepted |
  | con-ron, a close port of con-leche | accepted | accepted |
  | nanoda | accepted | accepted |
  | lean4lean | not run | accepted |
  | Lean's own | not run | accepted |
  | Lean's stricter one | not run | not finished |
- **3.2** Not needed: no checker rejected an export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE as published, PASS patched

- **4.1** Barinder Banwait, a number theorist who has [published on this conjecture](https://arxiv.org/abs/2601.16044), [reviewed and approved the statement](https://github.com/google-deepmind/formal-conjectures/pull/5542) in public, before the proof. That was a code review, not a full explanation. The statement was [reworded later](https://github.com/google-deepmind/formal-conjectures/pull/10342). Lean proves that both wordings are equivalent, given Mordell's theorem.
- **4.2** Patched: Andrew Sutherland, a number theorist at MIT, [ran eight checks](https://math.mit.edu/~drew/full-bsd/), comparator and Lean's stricter checker included, and all passed. As published: all passed except the two by Lean's own checkers, which ran out of memory, so no outside comparator run has finished on it. Michael Rubinstein [built that version separately](https://mrubinst.github.io/openai-bsd-lean-check/), and two checkers accepted it.
- **4.3** Sutherland's page is on MIT's site. Rubinstein's is linked from a page at Waterloo. Banwait's [website](https://barindersbanwait.com) and GitHub account link to each other.
- **4.4** We found [two objections](https://github.com/BenFrohman/openai-bsd-adversarial-audit), both true but harmless. The L-function may take a wrong value at a single point: Lean proves that this changes nothing. The statement assumes that E(ℚ) is finitely generated: see 1.2.
