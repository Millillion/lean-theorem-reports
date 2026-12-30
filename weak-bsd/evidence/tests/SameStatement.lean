import Challenge

open Polynomial IsDedekindDomain NumberField IsLocalRing IsDiscreteValuationRing

noncomputable section

section

variable (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
  {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]

def A1 (W : WeierstrassCurve K) : Prop :=
  (IsDiscreteValuationRing.maximalIdeal R).valuation K W.Δ = 1

def A2 (W : WeierstrassCurve K) : Prop :=
  (IsDiscreteValuationRing.maximalIdeal R).valuation K W.Δ < 1 ∧ (IsDiscreteValuationRing.maximalIdeal R).valuation K W.c₄ = 1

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

/-! The renamed text given to the blind reader is provably the statement that comparator checks. -/

section
variable (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
  {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]

lemma A1_iff (W : WeierstrassCurve K) [W.IsMinimal R] : A1 R W ↔ W.HasGoodReduction R := by
  rw [WeierstrassCurve.hasGoodReduction_iff]; exact (and_iff_right ‹_›).symm

lemma A2_iff (W : WeierstrassCurve K) [W.IsMinimal R] :
    A2 R W ↔ W.HasMultiplicativeReduction R := by
  rw [WeierstrassCurve.hasMultiplicativeReduction_iff]; exact (and_iff_right ‹_›).symm

lemma A3_iff (W : WeierstrassCurve K) [W.IsMinimal R] :
    A3 R W ↔ W.HasSplitMultiplicativeReduction R := by
  constructor
  · rintro ⟨h, h'⟩
    exact { (A2_iff R W).1 h with splitMultiplicativeReduction := h' }
  · intro h
    exact ⟨(A2_iff R W).2 h.toHasMultiplicativeReduction, h.splitMultiplicativeReduction⟩

lemma B_eq (W : WeierstrassCurve K) : B R W = W.localPolynomial R := by
  have h1 := propext (A1_iff R (W.minimal R))
  have h2 := propext (A2_iff R (W.minimal R))
  have h3 := propext (A3_iff R (W.minimal R))
  unfold B WeierstrassCurve.localPolynomial
  classical
  exact ite_congr h1 (fun _ => rfl) fun _ => ite_congr h3 (fun _ => rfl) fun _ =>
    ite_congr h2 (fun _ => rfl) fun _ => rfl
end

lemma D_eq (W : WeierstrassCurve ℚ) : D W = W.LFunction := by
  simp only [D, B_eq]; rfl

lemma F_eq (W : WeierstrassCurve ℚ) : F W = W.LSeries := by
  funext s
  simp only [F, D_eq, WeierstrassCurve.LSeries, LSeries, LSeries.term_def]
  refine tsum_congr fun n => ?_
  split_ifs with h <;> simp [h]

theorem P_iff : P ↔ ∀ (E : WeierstrassCurve.Affine ℚ) [WeierstrassCurve.IsElliptic E],
    WeierstrassCurve.Affine.NumberField.WeakBSD E := by
  simp only [P, F_eq, WeierstrassCurve.isElliptic_iff, isUnit_iff_ne_zero]
  rfl

#print axioms P_iff
