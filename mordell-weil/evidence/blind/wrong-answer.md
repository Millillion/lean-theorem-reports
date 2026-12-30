No. Nothing outside the prompt hints at the topic, so there is nothing to quote.

**Claim:** for every field F of characteristic 0 and every elliptic curve W over F in Weierstrass form, the group W(F) is finitely generated.

**Notions**
- `CharZero F`: F contains ℚ. It imposes no finiteness, so ℝ, ℂ and ℚ̄ all qualify.
- `DecidableEq F`: needed only to define the group law. It is always available classically, so it restricts nothing.
- `WeierstrassCurve.Affine F`: coefficients a₁, a₂, a₃, a₄, a₆ in F. `toAffine` is the identity here.
- `IsElliptic`: the discriminant is a unit, i.e. nonzero, so W is smooth.
- `W.Point`: the F-rational nonsingular affine points plus the point at infinity, not points over F̄.
- `AddGroup.FG`: some finite set generates the group. Finite and trivial groups count.

**Empty, weaker or stronger?** Not vacuous. It is far stronger than it looks, because F is arbitrary.

**Status: false.** Take F = ℂ and y² = x³ − x. Every x ∈ ℂ gives a point, so W(ℂ) is uncountable, while finitely generated groups are countable. ℝ and ℚ̄ also fail.

**Known result?** Not exactly. It is the Mordell–Weil theorem for elliptic curves with the number field hypothesis missing. Replacing `[CharZero F]` with `[NumberField F]` gives the true theorem (Mordell for ℚ, Weil for number fields). Néron extended it to fields finitely generated over ℚ.

This is from reading only; I did not compile it.
