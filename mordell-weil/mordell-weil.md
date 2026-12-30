# Mordell–Weil theorem for elliptic curves

*Written by an AI, Claude Opus 5.6, on 30 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [mordell-weil.ptd](mordell-weil.ptd).*

**Claim:** on an elliptic curve over a number field, all the points can be built from a finite set of them. The full theorem covers more than elliptic curves; this one doesn't.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:** only check 4. We found no outside expert who has publicly explained that the statement is right, and no outside human who has published a run of several checkers on this proof.

**Theorem:** `WeierstrassCurve.Affine.fg_point_of_numberField` in [Tau Ceti v4.37.0](https://github.com/TauCetiProject/TauCeti/blob/8da081f38942c3b2b4930ac863f772106d6ef9d8/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.lean), with Lean 4.37.0 and [Mathlib `b19a33d`](https://github.com/leanprover-community/mathlib4/tree/b19a33db3379b26e9dd8e640ee93c4f0548fca0a):

```lean
theorem WeierstrassCurve.Affine.fg_point_of_numberField {F : Type*} [Field F] [NumberField F] [DecidableEq F]
    {W : WeierstrassCurve.Affine F} [W.toAffine.IsElliptic] : AddGroup.FG W.Point
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: J. S. Milne, [*Elliptic Curves*](https://www.jmilne.org/math/Books/ectext6.pdf), the Mordell–Weil theorem.
- **1.2** Everything in the statement is Mathlib's own, and it says the same as the source.
- **1.3** Lean confirms that a real curve meets the conditions, that the usual consequences follow, and that multiples of a known point come out right.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized the theorem.
- **1.5** A wrong version, for any field of characteristic zero, was caught by Lean and by a third AI, also with no hint.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1, 2.2** We found no published export, so we copied the 182 Tau Ceti files that the proof needs, unchanged. None replaces a Mathlib file.
- **2.3, 2.4** They went into a new project with official Lean and Mathlib, which allows only Lean's three standard axioms.
- **2.5** Not needed: that is only for older versions of Lean.
- **2.6** Comparator found that the proof proves exactly this statement and uses no other axiom. The first run stopped because an automatic label in our copy of the statement was `u_1` instead of `u_2`. We renamed it.

## Check 3, the proof is valid: PASS, accepted by 6 of 6 checkers

- **3.1** All six accepted it, with exit code 0: Lean's own, Lean's stricter one, lean4lean, con-leche, con-ron and nanoda. They are three independent designs.
- **3.2** Not needed: there was no export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof. The honest one was run once for all three Tau Ceti reports.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found. Closest: number theorist Barinder Banwait [recognized the same statement](https://github.com/google-deepmind/formal-conjectures/pull/5542#discussion_r4206159526), in another library, as the Mordell–Weil theorem, but in one line, without explaining it.
- **4.2** Not found. Closest: Michael Stoll had all six checkers accept [a proof](https://github.com/MichaelStollBayreuth/EllipticCurves/commit/f8fc1fe88f4f3227e7057232654a5474a61ceafb) that Tau Ceti's is adapted from. But Stoll wrote that proof.
- **4.3** Not needed: neither source counts.
- **4.4** We found no objections on GitHub, the Lean forum, the Palomar registry or Tau Ceti's review site.
