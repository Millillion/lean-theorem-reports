import Mathlib

/-- `L` is meromorphic on all of `ℂ` and equals the Hasse–Weil L-series of `E` for `Re s > 3/2`. -/
def HasseWeil.HasMeromorphicContinuation {K : Type*} [Field K] [NumberField K]
    (E : WeierstrassCurve K) (L : ℂ → ℂ) : Prop :=
  Meromorphic L ∧ ∀ s : ℂ, 3 / 2 < s.re → L s = E.LSeries s

/-- The L-series continues to `ℂ`, and its order at `s = 1` is the rank of the group of points. -/
def WeierstrassCurve.Affine.NumberField.WeakBSD {K : Type*} [Field K] [NumberField K] [DecidableEq K]
    (E : WeierstrassCurve.Affine K) : Prop :=
  ∃ L : ℂ → ℂ, HasseWeil.HasMeromorphicContinuation E L ∧
    meromorphicOrderAt L 1 = Module.finrank ℤ E.Point

theorem WeierstrassCurve.Affine.Rat.weakBSD (E : WeierstrassCurve.Affine ℚ) [E.IsElliptic] :
    WeierstrassCurve.Affine.NumberField.WeakBSD E := sorry
