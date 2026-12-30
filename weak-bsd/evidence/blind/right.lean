import Mathlib

open Polynomial IsDedekindDomain NumberField IsLocalRing IsDiscreteValuationRing

noncomputable section

section

variable (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
  {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]

def A1 (W : WeierstrassCurve K) : Prop :=
  (maximalIdeal R).valuation K W.Δ = 1

def A2 (W : WeierstrassCurve K) : Prop :=
  (maximalIdeal R).valuation K W.Δ < 1 ∧ (maximalIdeal R).valuation K W.c₄ = 1

def A3 (W : WeierstrassCurve K) [W.IsMinimal R] : Prop :=
  A2 R W ∧
    letI V := W.integralModel R
    Splits <| .map (algebraMap R (ResidueField R)) <|
      C V.c₄ * X ^ 2 + C (V.a₁ * V.c₄) * X - C (54 * V.b₆ - 3 * V.b₂ * V.b₄ + V.a₂ * V.c₄)

open Classical in
def B (W : WeierstrassCurve K) : ℤ[X] :=
  letI V := W.minimal R
  letI q : ℤ := Nat.card (ResidueField R)
  letI a : ℤ := q + 1 - Nat.card (V.reduction R).toAffine.Point
  if A1 R V then 1 - C a * X + C q * X ^ 2
  else if A3 R V then 1 - X
  else if A2 R V then 1 + X
  else 1

end

def D (W : WeierstrassCurve ℚ) : ArithmeticFunction ℤ :=
  ArithmeticFunction.eulerProduct fun p : HeightOneSpectrum (𝓞 ℚ) ↦
    ArithmeticFunction.ofPowerSeries (Nat.card (ResidueField (p.adicCompletionIntegers ℚ)))
      (PowerSeries.invOfUnit
        (B (p.adicCompletionIntegers ℚ) (W.baseChange (p.adicCompletion ℚ)) : PowerSeries ℤ) 1)

def F (W : WeierstrassCurve ℚ) (s : ℂ) : ℂ :=
  ∑' n : ℕ, (D W n : ℂ) / (n : ℂ) ^ s

def P : Prop :=
  ∀ W : WeierstrassCurve ℚ, W.Δ ≠ 0 →
    ∃ G : ℂ → ℂ, (Meromorphic G ∧ ∀ s : ℂ, 3 / 2 < s.re → G s = F W s) ∧
      meromorphicOrderAt G 1 = Module.finrank ℤ W.toAffine.Point

end
