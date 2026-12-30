import Mathlib

theorem T {F : Type*} [Field F] [NumberField F] [DecidableEq F]
    {W : WeierstrassCurve.Affine F} [W.toAffine.IsElliptic] :
    AddGroup.FG W.Point := by
  sorry
