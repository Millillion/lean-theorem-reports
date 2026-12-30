import Mathlib

theorem T {α : ℝ} (hα : IsAlgebraic ℚ α) {κ : ℝ} (hκ : 2 ≤ κ) :
    {ξ : ℚ | |(ξ : ℝ) - α| ≤ Height.mulHeight₁ ξ ^ (-κ)}.Finite := by
  sorry
