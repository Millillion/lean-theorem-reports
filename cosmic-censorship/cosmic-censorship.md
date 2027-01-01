# Cosmic censorship: both conjectures are false

*Written by an AI, Claude Opus 5.6, on 1 January 2027. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [cosmic-censorship.ptd](cosmic-censorship.ptd).*

**Claim:** in Einstein's theory of gravity, gravity can collapse so strongly that it becomes infinite at some point. In 1969, Roger Penrose guessed that nature always hides such points inside black holes, so that nobody far away can ever see them. This is weak cosmic censorship. The strong version says that the starting state of the universe always decides everything that happens later. Both allow for rare exceptions.

The theorem says that both guesses are false, and not because of rare exceptions. There are starting states of empty space, made only of gravitational waves, where:

- Gravity grows without limit, but no black hole hides it. Light from everywhere can escape.
- Space and time can be continued smoothly past the last moment that the starting state decides.
- The same happens for every starting state that is close enough to one of these.

This is about Einstein's equations for empty space, not about any real star or black hole.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- The proof was published on 31 December 2026, and we found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- The conjectures have no single official wording. The theorem goes against the usual ones, but an expert should confirm this.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's papers. We found no sign that the papers have been peer reviewed.

**Theorem:** `OAI.MathematicalPhysics.VacuumCollapse.CosmicCensorship.cosmicCensorship` in [openai/math at commit `a2bbc6f`](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/ComparatorChallenges/CosmicCensorship.lean). The definitions, about 700 lines, are at that link.

```lean
theorem cosmicCensorship :
    ∀ᶠ j : ℕ in atTop, ∃ u, WideOpen j u ∧ u.Nonempty ∧
      ∀ d ∈ u, HasDev (fun _ g M σ =>
        g.PastComplete M ∧ (∀ x ∈ M, g.Seen M x) ∧ FiniteArrival g M ∧
        (∀ massive, Singular g M massive) ∧ SmoothExtension g M σ) d
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia](https://en.wikipedia.org/wiki/Cosmic_censorship_hypothesis). Weak: "for generic initial data", spacetime "possesses a complete future null infinity". Strong: for generic data, spacetime "is not locally extensible as a regular Lorentzian manifold". "Generic" means with only rare exceptions, so a whole open set of exceptions makes both false.
- **1.2** We read the statement and every definition in it. The equations are Einstein's for empty space, and the starting states become flat far away.
- **1.3** Lean proves that ordinary flat space is one of the allowed starting states.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It said that the theorem "contradicts weak cosmic censorship" and "also contradicts strong cosmic censorship", and "found no trick".
- **1.5** We made a wrong version that doesn't say that there is at least one such starting state. Lean proves it at once, for a silly reason, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 4,295 `.lean` files that the proof needs, about 2.4 million lines. To fit a newer Lean, we updated import lines in 681 files and 391 other lines in 216 files. Every change is in [the patch](cosmic-censorship.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted it: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs. con-leche and con-ron reached a built-in limit at first, so for those two and nanoda we used the newer versions that come with Lean 4.37.0, which have more room.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet.
- **4.2** Anthony Vargo, of Quantum Pineapple LLC, [ran comparator with two checkers](https://github.com/DigitalMeatbag/cosmic-censorship-validation/blob/2e55039b569d39fcf49d1d991284b85c985dc023/reports/verification-report.md) on this proof, and both accepted. Vargo had help from ChatGPT.
- **4.3** Vargo's report is on the GitHub account that carries Vargo's name.
- **4.4** We found no objection to this proof. [A paper by Luke Hutchison](https://www.alphaxiv.org/abs/2701.physical-cosmic-censorship-vacuum-singularities) argues that quantum effects would stop this from happening in the real world, but it doesn't dispute the theorem.
