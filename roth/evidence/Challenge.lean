import Mathlib

/-! Roth's theorem, using only Mathlib's definitions. -/

theorem IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg {α : ℝ}
    (hα : IsAlgebraic ℚ α) {κ : ℝ} (hκ : 2 < κ) :
    {ξ : ℚ | |(ξ : ℝ) - α| ≤ Height.mulHeight₁ ξ ^ (-κ)}.Finite := by
  sorry
