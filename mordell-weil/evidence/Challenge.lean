import Mathlib

/-! The Mordell–Weil theorem for elliptic curves over number fields, using only Mathlib's definitions.
The universe is called `u_2` only because comparator wants the same label as Tau Ceti's theorem. -/

universe u_2

namespace WeierstrassCurve.Affine

theorem fg_point_of_numberField {F : Type u_2} [Field F] [NumberField F] [DecidableEq F]
    {W : Affine F} [W.toAffine.IsElliptic] : AddGroup.FG W.Point := by
  sorry

end WeierstrassCurve.Affine
