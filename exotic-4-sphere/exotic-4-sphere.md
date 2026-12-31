# The smooth Poincaré conjecture in four dimensions is false

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [exotic-4-sphere.ptd](exotic-4-sphere.ptd).*

**Claim:** there is an exotic four-dimensional sphere. It is a smooth four-dimensional space that can be stretched and squashed into the ordinary sphere, but no smooth map with a smooth inverse turns one into the other.

The smooth Poincaré conjecture says that no such space exists, so in four dimensions it is false. This was the last open case of the Poincaré conjecture in geometry. It isn't the famous three-dimensional one, a Millennium Prize problem, which Grigori Perelman proved in 2003.

**Verdict:** the theorem is proven beyond a reasonable doubt.

**What doubt remains:**

- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- The Lean proof shows only that at least one exotic sphere exists. OpenAI's papers claim more, such as infinitely many, and use different arguments. We didn't check them.

**Theorem:** `OAI.Geometry.SmoothPoincare.smooth_dimension_four_false` in [openai/math at commit `231fff3`](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/ComparatorChallenges/SmoothPoincare.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612):

```lean
def SmoothConjectureFor (n : ℕ) : Prop :=
  ∀ (M : Type u) [TopologicalSpace M] [T2Space M] [ChartedSpace (ℝ^n) M]
    [IsManifold (𝓡 n) ∞ M], M ≃ₕ 𝕊ⁿ → Nonempty (M ≃ₘ⟮𝓡 n, 𝓡 n⟯ 𝕊ⁿ)

theorem smooth_dimension_four_false : ¬ SmoothConjectureFor.{u} 4
```

Here `𝕊ⁿ` is the ordinary n-dimensional sphere, `≃ₕ` means that one space can be stretched and squashed into the other, and `≃ₘ` means a smooth map with a smooth inverse.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [OpenAI's description of the theorem](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/docs/381.md): "The smooth four-dimensional Poincaré conjecture is false."
- **1.2** We read the whole statement. Everything in it is Mathlib's own. OpenAI adapted it from [a public library of open problems](https://github.com/google-deepmind/formal-conjectures/blob/dafc97c41c5b3807281840878d096534769e7876/FormalConjectures/Millennium/Poincare.lean).
- **1.3** Lean proves that the theorem says exactly this: some smooth four-dimensional space can be stretched and squashed into the sphere but isn't smoothly the same. It also proves that `𝕊⁴` is the set of points at distance 1 from the center in five-dimensional space, that the ordinary sphere meets the conditions, and that it is no counterexample to itself.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized the exact opposite of the smooth Poincaré conjecture in four dimensions, "neither weaker nor stronger".
- **1.5** We made two wrong versions with a weaker condition on the space. Lean proves that ordinary flat space is a counterexample to both, so they would be worthless. A third AI, also with no hint, caught the one we showed it.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** The export is [Andrew Sutherland's](https://math.mit.edu/~drew/exotic4sphere/), made from this commit. It matches the fingerprint there: `f4094fdd…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS, accepted by 6 of 6 checkers

- **3.1** All six accepted it: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: PASS

- **4.1** Qiuyu Ren, a [Clay Research Fellow](https://web.stanford.edu/~qren18/) at Stanford who works on four-dimensional spaces, [explains the conjecture and writes](https://web.stanford.edu/~qren18/blog/s4pc/2026-12-05-initial-thoughts.html) that the Lean statement of it "appears all right to me", and is convinced that a disproof exists.
- **4.2** Andrew Sutherland, a mathematician at MIT, [ran comparator with five checkers](https://math.mit.edu/~drew/exotic4sphere/) on this proof, and all accepted.
- **4.3** Both sources are on the authors' own pages at their universities.
- **4.4** The objections we found, and the answers:
  - *The statement doesn't say that the space is finite in extent (compact).* It doesn't need to. Sutherland proved in Lean that this follows from the other conditions.
  - *The public library's version once [let in badly behaved spaces](https://github.com/google-deepmind/formal-conjectures/pull/5462) that made it false for a silly reason.* That was fixed in September, and OpenAI's version has the fix, `T2Space`.
  - *Nobody has verified the argument in OpenAI's main paper.* That is true, but this Lean proof uses a different one.

There is also a [second Lean proof](https://github.com/manolesc/ExoticFourSphere), by Levent Alpöge at Anthropic, that shares no code with this one. Sutherland proved in Lean that the two statements are equivalent, and the same checkers accepted it. We didn't check it.
