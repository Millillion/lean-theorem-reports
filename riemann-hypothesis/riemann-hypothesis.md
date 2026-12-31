# Riemann hypothesis

*Written by an AI, Claude Opus 5.6, on 30 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [riemann-hypothesis.ptd](riemann-hypothesis.ptd).*

**Claim:** the Riemann hypothesis, a Millennium Prize problem, is true. Every zero of the zeta function, apart from the trivial ones at −2, −4, −6 and so on, has real part 1/2.

**Verdict:** the theorem is proven beyond a reasonable doubt.

**What doubt remains:**

- Claude is on every side. The proof was made with Claude and published by people at Anthropic, the company that makes Claude. Claude also ran this check, and the outside checks in check 4 used Claude Code. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not whether people can follow it. We found no sign that it has been peer reviewed or that the Clay Institute has accepted it.

**Theorem:** `riemannHypothesis` in [grh-lean at commit `72fead1`](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Main.lean), compact edition, with Lean 4.35.0 and [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). This is the short proof, not the original one of 17 million lines. Mathlib defines the statement as:

```lean
def RiemannHypothesis : Prop :=
  ∀ (s : ℂ) (_ : riemannZeta s = 0) (_ : ¬∃ n : ℕ, s = -2 * (n + 1)) (_ : s ≠ 1), s.re = 1 / 2
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: the Clay Institute's [official problem](https://www.claymath.org/wp-content/uploads/2022/05/riemann.pdf), by Enrico Bombieri.
- **1.2** We read the statement down to the integral that defines zeta, and it matches. `s ≠ 1` only leaves out the point where zeta has no value.
- **1.3** Lean proves that the statement is equivalent to the usual textbook form and to one in Clay's text, that `riemannZeta` is the standard zeta function, and that a nontrivial zero exists, so the statement isn't empty.
- **1.4** A second AI (Claude Fable 5.2) saw only the Lean, with no hint, and said that it is the Riemann hypothesis.
- **1.5** Lean caught three wrong versions. A third AI, also with no hint, got a version with one symbol changed, found the change and showed that it makes the statement false.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1, 2.2** An export [has been published](https://math.mit.edu/~drew/shortgrh/), but we didn't need it: we checked the project's own 794 files, unchanged, as comparator built them in its sandbox. None replaces a Mathlib file.
- **2.3, 2.4** They went into a new project with official Lean and Mathlib, which allows only Lean's three standard axioms.
- **2.5** Not needed: that is only for older versions of Lean.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS, accepted by 6 of 6 checkers

- **3.1** All six accepted it: Lean's own, Lean's stricter one, lean4lean, con-leche, con-ron and nanoda. They are three independent designs.
- **3.2** Not needed: we didn't use an export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: PASS

- **4.1** Andrew Sutherland, a number theorist at MIT, checked a Lean proof that the statement is equivalent to a much simpler one about whole numbers. Sutherland [wrote on the Lean forum](https://leanprover.zulipchat.com/#narrow/channel/658556-Riemann-Hypothesis/topic/Discussion.3A.20Alp.C3.B6ge.20Proves.20the.20Riemann.20Hypothesis/near/642453321) that, in their view, this "effectively rules out any potential holes in the definitions". The organizations behind Lean and Mathlib [certify](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) that the statement is correct, and say that it was "carefully vetted by experts in Lean and number theory". Michael Rubinstein, a number theorist at the University of Waterloo, [explains it in words](https://mrubinst.github.io/grh-lean-verification/), on a page made with Claude's help.
- **4.2** Sutherland also [ran the same check](https://math.mit.edu/~drew/shortgrh/) on the same commit on two machines, and every checker accepted the proof both times.
- **4.3** Rubinstein's page is linked from [a page at Waterloo](https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/), and Sutherland's is on MIT's site. Sutherland's forum posts link to it.
- **4.4** J. L. Nielsen argues that [the proof is circular](https://github.com/lsernau/grh-lean/issues/4), meaning that it assumes what it proves, and that some definitions inside the original proof [are trivially true](https://arxiv.org/abs/2611.37492). Neither affects the result: the theorem takes no assumption, check 2 would have found a hidden one, and the statement uses none of the proof's own definitions. The other objections we found are about how the proof was made or how much it explains, not about an error in it.
