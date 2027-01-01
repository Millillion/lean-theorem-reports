# Navier–Stokes, with no outside force

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [not (A)](navier-stokes-not-a.ptd) and [not (B)](navier-stokes-not-b.ptd).*

**Claim:** the Navier–Stokes equations, which describe how fluids move, can break down in three dimensions even when nothing pushes on the fluid. There is a smooth starting flow from which no smooth solution lasts for all time.

The Clay Institute's Millennium Prize problem has four statements. (A) and (B) say that a fluid with no outside force always stays smooth. This is a proof that both are false:

- **Not (A):** the fluid fills all of space, with finite energy.
- **Not (B):** the flow repeats itself in every direction, like a tiled pattern.

This is stronger than [the version with an outside force](../navier-stokes/navier-stokes.md), Clay's (C) and (D), which we checked before. Those two follow from this proof too, with the force set to zero.

**Verdict:** both theorems are supported by clear and convincing evidence, but are not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We still need a named person outside OpenAI who has run several checkers on this proof. We found one such run, but haven't confirmed whose it is. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's five papers. We found no sign that they have been peer reviewed.

**Theorems:** `OAI.MathematicalPhysics.NavierStokes.Millennium.not_navier_stokes_existence_and_smoothness_R3` (not A) and `OAI.MathematicalPhysics.NavierStokes.Millennium.not_navier_stokes_existence_and_smoothness_periodic` (not B) in [openai/math at commit `a2bbc6f`](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/ComparatorChallenges/NavierStokes.lean). The definitions are at that link. This is not (A), and not (B) is the same with periodic conditions:

```lean
theorem not_navier_stokes_existence_and_smoothness_R3 (nu : ℝ) (hnu : nu > 0) :
    ¬ (∀ u₀ : ℝ³ → ℝ³, InitialVelocityConditionDecay u₀ →
      ∃ v p, NavierStokesExistenceAndSmoothnessRn nu u₀ (f := 0) v p)
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: the Clay Institute's [official problem](https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf), by Charles Fefferman, statements (A) and (B).
- **1.2** We read both statements down to basic definitions, and every condition matches Clay's. In (B) the pressure must repeat too, which Clay's own correction adds. The definitions are the same as in [Google DeepMind's public library](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Millennium/NavierStokes.lean), which had them before this proof.
- **1.3** Lean proves that the equations are the textbook ones, that a textbook flow solves them, and that the limits on the starting flow are the same as Clay's. It also proves that the theorems make Clay's (A) and (B) false, that the starting flow isn't a fluid at rest, and that (C) and (D) follow.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized both statements as the opposites of Clay's (A) and (B). It "found no trick".
- **1.5** We made one wrong version of each statement. Lean caught both, and so did two more AIs, also with no hint.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 3,742 `.lean` files that the proof needs, about 1.6 million lines. To fit a newer Lean, we updated import lines in 200 files and 26 other lines in 12 files. Every change is in [the patch](navier-stokes-unforced.patch). The statements didn't change.
- **2.3, 2.4** Our copy of the statements uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly these statements and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted both theorems: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs. nanoda ran out of room at first, so we ran it again with the newer version that comes with Lean 4.37.0, which has more room.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of these theorems, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Tomáš Bárta, who [studies equations of fluids](https://www.karlin.mff.cuni.cz/~barta/research.html) at Charles University, reviewed Clay's statements in Lean in January 2026, long before this proof, and said that the formulation ["seems correct to me"](https://github.com/google-deepmind/formal-conjectures/pull/1457#issuecomment-3729948737). Mirek Olšák, also a mathematician, [reviewed them too](https://github.com/google-deepmind/formal-conjectures/pull/1457#issuecomment-3725213104), and posted Bárta's words. That was a review, not a full explanation. The wording has changed a little since. We proved in Lean, without using this proof, that OpenAI's (A) and (B) are equivalent to the reviewed ones.

  Tristan Buckmaster of New York University, who has a separate proof with Levent Alpöge, [explains in words](https://github.com/tristanbuckmaster/navier-stokes/blob/main/lean/README.md) what their own Lean statements say. We proved in Lean that, in all of space, "a smooth solution that lasts for all time" means the same in theirs as in OpenAI's.
- **4.2** Not confirmed yet. We found [one published run](https://github.com/ZimnyCreative/openai-math-dec31-verification) of comparator on this commit, where Lean's own checker and nanoda both accepted. We don't count it until we have confirmed whose it is.
- **4.3** Olšák's review is on Google DeepMind's GitHub, and Olšák's account also holds [a comparison of these statements](https://github.com/mirefek/navier-stokes-challenge-progression). Bárta's words are only there, as Olšák posted them. [Buckmaster's university page](https://cims.nyu.edu/~tristanb/) links to the repository. The run in 4.2 is not confirmed.
- **4.4** We found no objection to this proof. Two objections to OpenAI's earlier proof, the one with an outside force, could be raised here too:
  - *[The Lean proof differs from OpenAI's papers](https://arxiv.org/abs/2610.08144).* That may be true here as well, because we didn't check the papers. It doesn't affect the Lean theorem.
  - *An outside force makes the problem easier.* There is none here.
