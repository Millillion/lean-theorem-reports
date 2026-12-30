import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Complex.Basic
/-- Word for word the statement in `final/Challenge.lean`. -/
def Narrow : Prop := ∀ {Ω : Set ℂ} (_ : IsOpen Ω) (_ : IsSimplyConnected Ω) (_ : Ω ≠ Set.univ),
    ∃ f : ℂ → ℂ, Set.BijOn f Ω (Metric.ball 0 1) ∧ DifferentiableOn ℂ f Ω ∧ ∀ z ∈ Ω, deriv f z ≠ 0
