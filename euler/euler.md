# Euler equations, with no outside force

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The results alone: [breakdown](euler-breakdown.ptd) and [singularity](euler-singularity.ptd).*

**Claim:** the Euler equations, which describe a fluid with no friction, can break down by themselves in three dimensions. A smooth flow that starts inside a bounded region, with nothing pushing on it, reaches a point in finite time where its spin and steepness become infinite. Mathematicians had asked for a very long time whether this can happen.

**This is not the Navier–Stokes problem.** Those equations include friction. [We checked that separately](../navier-stokes/navier-stokes.md), and that result needs an outside force. This one doesn't.

**Verdict:** both theorems are proven beyond a reasonable doubt.

**What doubt remains:**

- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- The outside comparator run used two checkers, not six. A separate public test ran many more (check 4).
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorems:** `Euler.euler_breakdown_R3` and `Euler.exists_compact_smooth_euler_singularity` in [openai/NavierStokesAndEuler at commit `f9e8bc5`](https://github.com/openai/NavierStokesAndEuler/blob/f9e8bc5b38b6e212696e8a30e3e91517af887bbd/ComparatorChallenges/Euler.lean), with Lean 4.34.0-rc2 and [Mathlib `85e3a25`](https://github.com/leanprover-community/mathlib4/tree/85e3a25e006c35636f0e53b0e9296caca2685bc0). The definitions are at that link. The first says that some smooth starting flow has no smooth solution for all time. The second says much more, and includes the first:

```lean
theorem euler_breakdown_R3 :
    ∃ u₀ : ℝ³ → ℝ³, InitialVelocityConditionDecay u₀ ∧
      ¬ (∃ v p, EulerExistenceAndSmoothnessR3 u₀ v p)

theorem exists_compact_smooth_euler_singularity :
    ∃ (u₀ : ℝ³ → ℝ³) (Tstar : ℝ) (v : ℝ³ → ℝ → ℝ³) (p : ℝ³ → ℝ → ℝ),
      InitialVelocityConditionDecay u₀ ∧ HasCompactSupport u₀ ∧ u₀ ≠ 0 ∧
      0 < Tstar ∧ Tstar ≤ 1 ∧
      EulerSobolevExistenceAndSmoothnessR3On (Ico 0 Tstar) u₀ v p ∧
      (∃ E : ℝ, ∀ t ∈ Ico (0 : ℝ) Tstar, (∫ x : ℝ³, ‖v x t‖ ^ 2) < E) ∧
      (∀ T : ℝ, 0 < T →
        ((∃ w q, EulerSobolevExistenceAndSmoothnessR3On (Icc 0 T) u₀ w q) ↔ T < Tstar)) ∧
      (∀ T ∈ Ioo 0 Tstar,
        (⨆ t ∈ Icc (0 : ℝ) T, velocityC1Norm (v · t)) < ⊤ ∧
        (∫⁻ t in Ico (0 : ℝ) T, vorticityNorm (v · t)) < ⊤) ∧
      Filter.limsup (fun t : ℝ => velocityC1Norm (v · t)) (𝓝[<] Tstar) = ⊤ ∧
      (∫⁻ t in Ico (0 : ℝ) Tstar, vorticityNorm (v · t)) = ⊤ ∧
      ¬ (∃ w q, EulerExistenceAndSmoothnessR3 u₀ w q)
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [OpenAI's paper](https://cdn.openai.com/pdf/315b36cd-ec98-4023-8342-93345194ece1/euler.pdf), Theorem 1.1.
- **1.2** We read both statements down to basic definitions, and they match, with two small differences. Lean measures the flow's speed and steepness together, where the paper measures steepness alone. And Lean adds something that the paper doesn't state: this starting flow has no smooth, finite-energy solution for all time.
- **1.3** Lean proves that the equations and the spin are the textbook ones, that a spinning flow known from textbooks solves the equations, that a fluid at rest doesn't break down, and that the second theorem includes the first.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized breakdown of the Euler equations with no outside force. It found no trick.
- **1.5** We made a wrong version that allows a starting flow that no such fluid can have. Lean proves that it is trivially true, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** The one export we found, on [emissary-archangel](https://github.com/competemath/emissary-archangel), was of no use: it has placeholders instead of proofs. So we made our own from [compiled files that cgarryZA published](https://github.com/cgarryZA/NavierStokesAndEuler/releases/tag/build-cache) for this commit. They match the fingerprint there: `1edc2eb8…`. We only read them, in a sandbox with no network, and ran none of the project's code.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statements uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statements with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly these statements and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted both theorems: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of these theorems, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: PASS

- **4.1** The authors of [BlowupZoo](https://github.com/lean-dojo/BlowupZoo), a library of such results, [explain this statement line by line](https://github.com/lean-dojo/BlowupZoo/blob/main/Euler/README.md) and say how it differs from the paper. They are Robert Joseph George, Changhe Yang, Peicong Song, Thomas Hou and Anima Anandkumar. Hou, at Caltech, is a leading expert on breakdown of the Euler equations.
- **4.2** Matthew Ray [ran comparator](https://github.com/rayman813/navierstokes-lean-independent-rebuild) on this commit, and Lean's own checker and nanoda both accepted. Joachim Breitner of the Lean FRO added this proof to [a public test of Lean checkers](https://arena.lean-lang.org/test/navier-stokes-euler/), where 29 accept it.
- **4.3** [A paper](https://arxiv.org/abs/2612.04720) by the same five authors names BlowupZoo as theirs. Ray's run is on Ray's own GitHub account. Breitner's test is on Lean's official GitHub.
- **4.4** We found no objection to these theorems. Some critics of OpenAI's Navier–Stokes proof say that [a Lean proof doesn't show that the paper is right](https://arxiv.org/abs/2610.08144). True, and this report is about the Lean theorems only. Separately, the mathematician Fan Zheng [wrote out the construction by hand](https://arxiv.org/abs/2610.02509).
