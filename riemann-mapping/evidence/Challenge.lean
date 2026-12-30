import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Complex.Basic

/-! The Riemann mapping theorem, using only Mathlib's definitions.
It imports three Mathlib files instead of all of Mathlib only so that Lean finds the usual topology of ℂ
by the same route as in Tau Ceti's file; `tests/Tests.lean` proves that both routes give the same statement. -/

theorem TauCeti.riemannMapping {Ω : Set ℂ} (hΩo : IsOpen Ω) (hΩc : IsSimplyConnected Ω) (hΩ : Ω ≠ Set.univ) :
    ∃ f : ℂ → ℂ, Set.BijOn f Ω (Metric.ball 0 1) ∧ DifferentiableOn ℂ f Ω ∧ ∀ z ∈ Ω, deriv f z ≠ 0 := by
  sorry
