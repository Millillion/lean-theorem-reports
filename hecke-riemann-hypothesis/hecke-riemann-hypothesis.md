# The Riemann hypothesis for Hecke *L*-functions

*Written by an AI, Claude Opus 5.6, on 1 January 2027. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [hecke-riemann-hypothesis.ptd](hecke-riemann-hypothesis.ptd).*

**Claim:** the Riemann hypothesis says where the Riemann zeta function is zero. That function has a large family of relatives, called Hecke *L*-functions. Every number field, such as the numbers *a* + *b*√2 with fractions *a* and *b*, has many of its own. The theorem says that the same is true for all of them: every zero in the strip between 0 and 1 lies exactly on the middle line.

This covers several famous versions at once: the original Riemann hypothesis, the generalized one for Dirichlet *L*-functions, and the extended one for number fields. It's the first step of the grand Riemann hypothesis, which is about an even larger family. We didn't check that one here.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no outside human expert who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's papers. We found no sign that they have been peer reviewed.

**Theorem:** `OAI.NumberTheory.Langlands.HeckeLFunctions.HeckeFront.heckeRiemannHypothesis` in [openai/math at commit `a2bbc6f`](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/ComparatorChallenges/HeckeRiemannHypothesis.lean):

```lean
theorem heckeRiemannHypothesis :
  ∀ (K : Type) [Field K] [NumberField K] (χ : (A K)ˣ →ₜ* ℂˣ),
    (∀ z, ‖(χ z : ℂ)‖ = 1) →
    (∀ z : Kˣ, χ (Units.map (algebraMap K (A K)) z) = 1) →
    ∃ (j : ∀ v : P K, (Kv K v)ˣ → (A K)ˣ) (L : ℂ → ℂ),
      (∀ v x, (j v x).val.1 = 1 ∧ (j v x).val.2 v = x ∧ ∀ w, w ≠ v → (j v x).val.2 w = 1) ∧
      (∀ v : P K, ∃ x : (Kv K v)ˣ, ‖x.val‖ = (q v : ℝ)⁻¹) ∧
      (∀ s : ℂ, 1 < s.re → AnalyticAt ℂ L s ∧ L s ≠ 0 ∧
        ∀ (π : ∀ v : P K, (Kv K v)ˣ), (∀ v, ‖(π v).val‖ = (q v : ℝ)⁻¹) →
          HasProd (fun v =>
            if ∀ x, ‖Units.val x‖ = 1 → χ (j v x) = 1 then
              (1 - (χ (j v (π v)) : ℂ) * (q v : ℂ) ^ (-s))⁻¹
            else 1) (L s)) ∧
      Meromorphic L ∧
      (∀ s : ℂ, 0 < s.re → s.re < 1 → AnalyticAt ℂ L s ∧ (L s = 0 → s.re = 1 / 2))
```

`A K` is the adeles of the number field `K`, `P K` its primes, `Kv K v` its completion at the prime `v`, and `q v` the size of that prime. `χ` is a Hecke character, and `L` is its *L*-function. The last line is the Riemann hypothesis.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [OpenAI's summary](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/389.md): "Over every number field, the zeros of a unitary Hecke *L*-function in the open critical strip lie on the line ℜ(*s*) = 1/2."
- **1.2** We read the statement and everything it uses. All of it is Mathlib's own. The theorem also says that `L` is given by the usual product over primes, and that it extends to the whole plane, so `L` can't be some other function.
- **1.3** Lean proves that this theorem includes the original Riemann hypothesis, exactly as Mathlib states it.
- **1.4** A second AI (Claude Fable 5.2) saw only the Lean, with no hint. It recognized the Riemann hypothesis for Hecke *L*-functions, called it "the full form, not a weakened or overstated one", and found no mistake.
- **1.5** We made a wrong version, in which the strip includes its right edge. Lean proves that it is false, because the zeta function becomes infinite there. A third AI (Claude Fable 5.2), also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 13,814 `.lean` files that the proof needs, about 1.7 million lines. To fit a newer Lean, we updated import lines in 1,366 files and 38 other lines in 23 files. Every change is in [the patch](hecke-riemann-hypothesis.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted it: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs. For the last three, we used the newer versions that come with Lean 4.37.0, because they have more room for a proof this big.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet.
- **4.2** Andrew Sutherland, a number theorist at MIT, [ran eight checks](https://math.mit.edu/~drew/arithmetic-tensor-curve/) on this commit, comparator and Lean's stricter checker included, and all passed.
- **4.3** Sutherland's page is on MIT's site, and Sutherland linked to it on the Lean community's forum.
- **4.4** We found no objection to this proof.
