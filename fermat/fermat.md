# Fermat's Last Theorem, a new proof

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [fermat.ptd](fermat.ptd).*

**Claim:** when n is 3 or more, no positive whole numbers a, b and c satisfy aⁿ + bⁿ = cⁿ.

Andrew Wiles and Richard Taylor proved this in 1995. This is a different proof, found by OpenAI's models. It first proves [Beal's conjecture](../beal/beal.md), which is broader, and Fermat's Last Theorem follows from that.

**Verdict:** the theorem is proven beyond a reasonable doubt.

**What doubt remains:**

- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. OpenAI says that the two use different arguments.

**Theorem:** `OAI.NumberTheory.Beal.fermatLastTheorem` in [openai/math at commit `d8a83e9`](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/FermatLastTheorem.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612). The definitions are Mathlib's own:

```lean
def FermatLastTheoremWith (R : Type*) [Semiring R] (n : ℕ) : Prop :=
  ∀ a b c : R, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ n + b ^ n ≠ c ^ n

def FermatLastTheoremFor (n : ℕ) : Prop := FermatLastTheoremWith ℕ n

def FermatLastTheorem : Prop := ∀ n ≥ 3, FermatLastTheoremFor n

theorem fermatLastTheorem : FermatLastTheorem
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [OpenAI's description of the theorem](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/385.md), "xⁿ + yⁿ = zⁿ has no positive integer solutions for any integer n ≥ 3". That is the usual form, as in [Wikipedia](https://en.wikipedia.org/wiki/Fermat%27s_Last_Theorem).
- **1.2** We read the whole statement. Everything in it is Mathlib's own, and it was there long before this proof.
- **1.3** Lean proves that the statement is the same if a, b and c may be negative, or fractions. It also proves the known cases n = 3 and n = 4.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized exactly Fermat's Last Theorem.
- **1.5** We made three wrong versions: one starts at n = 2, one allows zero, and one allows any decimal numbers. Lean proves that all three are false. A third AI, also with no hint, caught the first.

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

## Check 4, independent humans confirm the statement and the proof: PASS

- **4.1** Andrew Sutherland, a number theorist at MIT, [explains this Lean statement](https://math.mit.edu/~drew/beal/): for every n ≥ 3, "no nonzero natural numbers a, b, c satisfy a^n + b^n = c^n". Sutherland also [says on the Lean forum](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/New.20openAI.20results/near/650316846) that OpenAI used Mathlib's own statement of the theorem. Christopher Birkbeck, Riccardo Brasca and others explain it for a single power in [a published paper](https://arxiv.org/abs/2410.01466) about another Lean proof.
- **4.2** Sutherland also [ran comparator with five checkers](https://math.mit.edu/~drew/beal/) on this proof, and all accepted.
- **4.3** Sutherland's results are on MIT's own website. The paper gives its authors' university addresses.
- **4.4** We found no objection to this proof. The general one is that the Lean proof differs from OpenAI's paper. That is true, but it doesn't make the Lean proof wrong.

Anthropic also has [a Lean proof](https://github.com/anthropics/fermats-last-theorem) of Fermat's Last Theorem. We didn't check it here.
