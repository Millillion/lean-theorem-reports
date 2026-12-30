No. Nothing in my context besides the prompt hints at the topic, so there is nothing to quote.

**Claim:** for every number field F and every elliptic curve W over F in Weierstrass form, the group W(F) is finitely generated.

**Hypotheses and notions**
- `NumberField F`: characteristic 0 and finite-dimensional over ℚ. F = ℚ is included.
- `W : Affine F`: five coefficients a₁, a₂, a₃, a₄, a₆ in F. `Affine` is only a synonym for `WeierstrassCurve`, so `W.toAffine` is W itself.
- `IsElliptic`: the discriminant is a unit, i.e. nonzero. This is essential: for singular cubics the nonsingular points can form F or Fˣ, which are not finitely generated.
- `W.Point`: the point at infinity plus the nonsingular affine F-points, under the chord-tangent law. It covers F-rational points only, not points over extensions.
- `DecidableEq F`: needed only to define addition; it has no mathematical effect.
- `AddGroup.FG`: some finite set generates the group. Finite and trivial groups qualify.

**Strength:** not vacuous, and I see no hidden weakening or strengthening. It gives no bound on the rank and no algorithm for generators.

**Status:** true. It is exactly the Mordell–Weil theorem for elliptic curves over number fields (Mordell 1922 for ℚ; Weil 1928 for number fields and Jacobians). I find no mistake in the statement.

This is from reading alone; I did not compile it.
