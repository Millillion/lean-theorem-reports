import FCStrongBSD

open Polynomial IsDedekindDomain NumberField IsLocalRing WeierstrassCurve
open scoped WeierstrassCurve.Affine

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

section

variable {K : Type*} [Field K] [NumberField K]

def G1 (W : WeierstrassCurve K) (v : HeightOneSpectrum (𝓞 K)) : ℕ :=
  (-WithZero.log ((IsDiscreteValuationRing.maximalIdeal (v.adicCompletionIntegers K)).valuation
    (v.adicCompletion K) ((W.baseChange (v.adicCompletion K)).minimal
      (v.adicCompletionIntegers K)).Δ)).toNat

def G2 (W : WeierstrassCurve K) : Ideal (𝓞 K) :=
  ∏ᶠ v : HeightOneSpectrum (𝓞 K), v.asIdeal ^ G1 W v

def H1 (W : WeierstrassCurve ℝ) : ℝ := 2 * ∫ x, (√(W.Ψ₂Sq.eval x))⁻¹

def H2 (W : WeierstrassCurve ℂ) : ℝ := 4 * ∫ x : ℂ, ‖W.Ψ₂Sq.eval x‖⁻¹

open scoped Classical in
def H3 (W : WeierstrassCurve K) : ℝ :=
  (|(Algebra.norm ℚ W.Δ : ℝ)| / Ideal.absNorm (G2 W)) ^ (1 / 12 : ℝ) *
    ∏ v : InfinitePlace K,
      if hv : v.IsReal then H1 (W.map <| InfinitePlace.embedding_of_isReal hv)
        else H2 (W.map v.embedding)

end

section

variable {K : Type*} [DecidableEq K] [Field K] [Height.AdmissibleAbsValues K]
  {W : WeierstrassCurve.Affine K}

def J1 (P : W.Point) : ℝ := Filter.atTop.limUnder fun n : ℕ ↦ (2 ^ n • P).naiveHeight / 4 ^ n

def J2 (P Q : W.Point) : ℝ := (J1 (P + Q) - J1 P - J1 Q) / 2

variable (W) in
def J3 [Module.Finite ℤ (W.Point ⧸ Submodule.torsion ℤ W.Point)] : ℝ :=
  |(@Matrix.gram _ _ ℝ ⟨J2⟩
    (Quotient.out ∘ Module.finBasis ℤ (W.Point ⧸ Submodule.torsion ℤ W.Point))).det|

end

section

def M1 {R : Type*} [CommRing R] [IsLocalRing R] (K : Type*) [CommRing K]
    [Algebra R K] (W : WeierstrassCurve.Projective R) :
    Set (WeierstrassCurve.baseChange W K).toProjective.Point :=
  {P | ∃ q : Fin 3 → R, P.point = ⟦(algebraMap R K <| q ·)⟧ ∧
    (W.map <| residue R).toProjective.Nonsingular (residue R <| q ·)}

def M2 {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] (K : Type*)
    [Field K] [Algebra R K] [IsFractionRing R K] (W : WeierstrassCurve.Projective R) : ℕ :=
  Nat.card <| Set.range fun P : (WeierstrassCurve.baseChange W K).toProjective.Point ↦
    (P + ·) '' M1 K W

def M3 {K : Type*} [Field K] [NumberField K] (W : WeierstrassCurve.Projective K) : ℕ :=
  ∏ᶠ v : HeightOneSpectrum (𝓞 K), M2 (v.adicCompletion K)
    (((WeierstrassCurve.baseChange W (v.adicCompletion K)).minimal
      (v.adicCompletionIntegers K)).integralModel (v.adicCompletionIntegers K))

end

section

open CategoryTheory

universe u v

def S1 {K : Type u} {V : Type v} [Field K]
    (f : V → Type u) [∀ v, Field (f v)] [∀ v, Algebra K (f v)]
    (A : TopRep ℤ (Field.absoluteGaloisGroup K)) (n : ℕ) :
    AddSubgroup (continuousCohomology n A) :=
  ⨅ v, (ContinuousCohomology.map (Field.absoluteGaloisGroup.map (algebraMap K (f v)))
    (𝟙 _) n).hom.toAddMonoidHom.ker

variable {K : Type u} [Field K] (W : WeierstrassCurve.Affine K)

local instance t1 : TopologicalSpace
    (W⁄(AlgebraicClosure K)).Point := ⊥
local instance t2 : DiscreteTopology
    (W⁄(AlgebraicClosure K)).Point := ⟨rfl⟩

open scoped Classical in
def S2 : TopRep ℤ <| Field.absoluteGaloisGroup K := .of <|
  .ofMonoidHom {
    toFun σ := { __ := (WeierstrassCurve.Affine.Point.map (W' := W) σ.toAlgHom).toIntLinearMap }
    map_one' := by ext P; cases P <;> rfl
    map_mul' σ τ := by ext P; cases P <;> rfl }

def S3 [NumberField K] : AddSubgroup <| continuousCohomology 1 (S2.{u} W) :=
  S1 (fun v : InfinitePlace K ↦ v.Completion) (S2.{u} W) 1 ⊓
    S1 (fun v : HeightOneSpectrum <| 𝓞 K ↦ v.adicCompletion K) (S2.{u} W) 1

end

def N (W : WeierstrassCurve.Affine ℚ) [Module.Finite ℤ W.Point] : ℝ :=
  H3 W * J3 W * Nat.card (S3 W) * M3 W.toProjective /
    (√|(discr ℚ : ℝ)| * (Nat.card <| AddCommGroup.torsion W.Point) ^ 2)

def P : Prop :=
  ∀ (W : WeierstrassCurve.Affine ℚ) [Module.Finite ℤ W.Point], W.Δ ≠ 0 →
    ∃ G : ℂ → ℂ, (Meromorphic G ∧ ∀ s : ℂ, 3 / 2 < s.re → G s = F W s) ∧
      meromorphicOrderAt G 1 = Module.finrank ℤ W.Point ∧
      Finite (S3 W) ∧ meromorphicTrailingCoeffAt G 1 = N W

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


/-- For every elliptic curve, the renamed text says exactly what OpenAI's statement says. -/
theorem P_iff : P ↔ ∀ (E : WeierstrassCurve.Affine ℚ) [WeierstrassCurve.IsElliptic E]
    [Module.Finite ℤ E.Point], WeierstrassCurve.Affine.NumberField.StrongBSD E := by
  have hN (W : WeierstrassCurve.Affine ℚ) [WeierstrassCurve.IsElliptic W] [Module.Finite ℤ W.Point] :
      N W = WeierstrassCurve.Affine.NumberField.bsdQuotient W := rfl
  constructor
  · intro h E hE _
    obtain ⟨G, hG, ho, hs, hc⟩ := h E ((WeierstrassCurve.isElliptic_iff _).1 hE).ne_zero
    exact ⟨G, ⟨hG.1, fun s hs' => (hG.2 s hs').trans (congrFun (F_eq E) s)⟩, ho, hs, hc.trans (congrArg _ (hN E))⟩
  · intro h W _ hW
    have : WeierstrassCurve.IsElliptic W := (WeierstrassCurve.isElliptic_iff _).2 hW.isUnit
    obtain ⟨G, hG, ho, hs, hc⟩ := h W
    exact ⟨G, ⟨hG.1, fun s hs' => (hG.2 s hs').trans (congrFun (F_eq W) s).symm⟩, ho, hs, hc.trans (congrArg _ (hN W).symm)⟩

#print axioms P_iff
