import Mathlib

theorem T {Ω : Set ℂ} (h₁ : IsOpen Ω) (h₂ : IsSimplyConnected Ω) (h₃ : Ω ≠ Set.univ) :
    ∃ f : ℂ → ℂ, Set.BijOn f Ω (Metric.ball 0 1) ∧ DifferentiableOn ℂ f Ω ∧ ∀ z ∈ Ω, deriv f z ≠ 0 := by
  sorry
