# Navier–Stokes, with an outside force

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [(C)](navier-stokes-c.ptd) and [(D)](navier-stokes-d.ptd).*

**Claim:** the Navier–Stokes equations, which describe how fluids move, can break down in three dimensions. There is a smooth starting flow and a smooth outside force for which no smooth solution lasts for all time.

The Clay Institute's Millennium Prize problem asks for a proof of any one of four statements, (A) to (D). This is a proof of two of them:

- **(C):** the fluid fills all of space, with finite energy.
- **(D):** the flow repeats itself in every direction, like a tiled pattern.

**This is the version with an outside force.** We checked [a newer proof with no outside force](../navier-stokes-unforced/navier-stokes-unforced.md) separately.

**Verdict:** both theorems are proven beyond a reasonable doubt.

**What doubt remains:**

- The Clay Institute hasn't awarded the prize. In September it said that the problem [has apparently been settled](https://www.claymath.org/news/navier-stokes-announcement/), and that it won't rush its decision.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- The outside comparator run used two checkers, not six. A separate public test ran many more (check 4).
- We checked only the Lean proof, not OpenAI's paper. [Three mathematicians](https://arxiv.org/abs/2610.08144) found places where the two differ, so the paper could still have mistakes.

**Theorems:** `NavierStokes.Comparator.navier_stokes_breakdown_R3` (C) and `NavierStokes.Comparator.navier_stokes_breakdown_periodic` (D) in [openai/NavierStokesAndEuler at commit `f9e8bc5`](https://github.com/openai/NavierStokesAndEuler/blob/f9e8bc5b38b6e212696e8a30e3e91517af887bbd/ComparatorChallenges/NavierStokes.lean), with Lean 4.34.0-rc2 and [Mathlib `85e3a25`](https://github.com/leanprover-community/mathlib4/tree/85e3a25e006c35636f0e53b0e9296caca2685bc0). The definitions are at that link. This is (C), and (D) is the same with periodic conditions:

```lean
theorem navier_stokes_breakdown_R3 (nu : ℝ) (hnu : nu > 0) :
    ∃ (u₀ : ℝ³ → ℝ³) (f : ℝ³ → ℝ → ℝ³),
    InitialVelocityConditionDecay u₀ ∧ ForceConditionDecay f ∧
    ¬ (∃ v p, NavierStokesExistenceAndSmoothnessRn nu u₀ f v p)
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: the Clay Institute's [official problem](https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf), by Charles Fefferman, statements (C) and (D).
- **1.2** We read both statements down to basic definitions, and every condition matches Clay's. In (D) the pressure must repeat too, which Clay's own correction adds. The statements are older than the proof: Tomáš Skřivan [wrote them for a public library](https://github.com/google-deepmind/formal-conjectures/pull/1457), which accepted them in May. OpenAI changed no mathematics in them.
- **1.3** Lean proves that the equations are the textbook ones, that a textbook flow solves them, and that the limits on the starting flow and the force are the same as Clay's. It also proves that (C) can't be won by a fluid at rest with no force.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized both statements as Clay's (C) and (D).
- **1.5** We made one wrong version of each statement. Lean caught both, and so did two more AIs, also with no hint.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** The export is [from Octavia Sulea](https://github.com/mary-octavia/navier-stokes-proof/tree/3b01518b6e33ab99b36a582219aa5c605be5268a), made from this commit. It matches the fingerprint there: `588b9ac1…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statements uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statements with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly these statements and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted both theorems: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of each theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: PASS

- **4.1** Sébastien Gouëzel, a professor of mathematics at Rennes, [wrote on the Lean forum](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/Independent.20verification.20of.20OpenAI.20NavierStokesAndEuler/near/623566808) that the Lean statement is true to Clay's. That was one sentence. Mirek Olšák, also a mathematician, [explains it at length](https://www.abclinuxu.cz/blog/proc_dalsi_nazev/2026/9/vime-jestli-je-navier-stokes-spravne) (in Czech), including the outside force.
- **4.2** Amit Brahmbhatt of Quantum-Clarity [ran comparator](https://github.com/amitb-quantum/SpectraNS-3D/pull/16) on this commit, and Lean's own checker and nanoda both accepted. Joachim Breitner of the Lean FRO added this proof to [a public test of Lean checkers](https://arena.lean-lang.org/test/navier-stokes-euler/), where 29 accept it.
- **4.3** Gouëzel is [listed as a maintainer](https://leanprover-community.github.io/teams/maintainers.html) of Lean's mathematical library, and other members of the forum treat the account as Gouëzel's. Olšák linked to the blog post from the forum. Brahmbhatt's [published record](https://doi.org/10.5281/zenodo.23374123) names the same GitHub account. Breitner's test is on Lean's official GitHub.
- **4.4** The objections we found, and the answers:
  - *Clay limits every partial derivative of the force, but the Lean statement limits them all together.* We proved in Lean that this is the same.
  - *An outside force makes the problem easier.* Clay's (C) and (D) allow one.
  - *The Lean proof differs from OpenAI's paper.* True, but the critics don't say that the Lean theorem is wrong.
  - *[Parts of the proof](https://github.com/bp-purana52127/openai-navier-stokes-critique) rest on unproven assumptions.* The finished theorems have none: check 2 would have found them.
  - *All the checkers could share a mistake in big-number arithmetic.* con-ron's own arithmetic is itself proven correct, and it accepts.
  - *One checker in the public test, sentientwave-tlean, rejects this proof.* It is new and incomplete, and it also rejects Lean's standard mathematical library.
