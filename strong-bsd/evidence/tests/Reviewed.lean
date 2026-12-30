import FCStrongBSD

/-! The statement reviewed in Formal Conjectures (commit cf32a611, 22 October 2026), copied by script:
every definition gets the ending `_fc`, comments and unrelated theorems are dropped, and Mordell–Weil is
a hypothesis instead of an unproved instance. Below it: proof that OpenAI's `StrongBSD` is the same. -/

noncomputable section

section
namespace WeierstrassCurve

open NumberField IsDedekindDomain

variable {K : Type*} [Field K] [NumberField K]

noncomputable def minimalDiscriminantExponent_fc (W : WeierstrassCurve K)
    (v : HeightOneSpectrum (𝓞 K)) : ℕ :=
  (-WithZero.log ((IsDiscreteValuationRing.maximalIdeal (v.adicCompletionIntegers K)).valuation
    (v.adicCompletion K) ((W⁄(v.adicCompletion K)).minimal (v.adicCompletionIntegers K)).Δ)).toNat

noncomputable def minimalDiscriminant_fc (W : WeierstrassCurve K) : Ideal (𝓞 K) :=
  ∏ᶠ v : HeightOneSpectrum (𝓞 K), v.asIdeal ^ W.minimalDiscriminantExponent_fc v

end WeierstrassCurve
end

section

namespace WeierstrassCurve

section Real

variable (W : WeierstrassCurve ℝ)

def realPeriodIntegrand_fc (x : ℝ) : ℝ := (√(W.Ψ₂Sq.eval x))⁻¹

def realPeriod_fc : ℝ := 2 * ∫ x, W.realPeriodIntegrand_fc x

end Real

section Complex

variable (W : WeierstrassCurve ℂ)

def complexPeriodIntegrand_fc (x : ℂ) : ℝ := ‖W.Ψ₂Sq.eval x‖⁻¹

def complexPeriod_fc : ℝ := 4 * ∫ x : ℂ, W.complexPeriodIntegrand_fc x

end Complex

section NumberField

open scoped Classical in

def period_fc {K : Type*} [Field K] [NumberField K] (E : WeierstrassCurve K) : ℝ :=
  (|(Algebra.norm ℚ E.Δ : ℝ)| / E.minimalDiscriminant_fc.absNorm) ^ (1 / 12 : ℝ) *
    ∏ v : NumberField.InfinitePlace K,
      if hv : v.IsReal then (E.map <| NumberField.InfinitePlace.embedding_of_isReal hv).realPeriod_fc
        else (E.map v.embedding).complexPeriod_fc

end NumberField

end WeierstrassCurve
end

section
namespace HasseWeil

section NumberField

variable {K : Type*} [Field K] [NumberField K] {E : WeierstrassCurve K}

def HasMeromorphicContinuation_fc (E : WeierstrassCurve K) (L : ℂ → ℂ) : Prop :=
  Meromorphic L ∧ ∀ s : ℂ, 3 / 2 < s.re → L s = E.LSeries s

def HasAnalyticContinuation (E : WeierstrassCurve K) (L : ℂ → ℂ) : Prop :=
  (∀ z, AnalyticAt ℂ L z) ∧ ∀ s : ℂ, 3 / 2 < s.re → L s = E.LSeries s

end NumberField

end HasseWeil
end

section

namespace WeierstrassCurve.Affine.Point

variable {K : Type*} [DecidableEq K] [Field K] [Height.AdmissibleAbsValues K] {W : Affine K}
  (P Q : W.Point)

def naiveHeight_fc : W.Point → ℝ
  | .zero => 0
  | .some x .. => Height.logHeight₁ x

def canonicalHeight_fc : ℝ := Filter.atTop.limUnder fun n : ℕ ↦ (2 ^ n • P).naiveHeight_fc / 4 ^ n

def neronTatePairing_fc : ℝ := ((P + Q).canonicalHeight_fc - P.canonicalHeight_fc - Q.canonicalHeight_fc) / 2

def neronTateMatrix_fc {ι : Type*} (P : ι → W.Point) : Matrix ι ι ℝ :=
  @Matrix.gram _ _ ℝ ⟨neronTatePairing_fc⟩ P

variable (W) in

def regulator_fc [Module.Finite ℤ (W.Point ⧸ Submodule.torsion ℤ W.Point)] : ℝ :=
  |(neronTateMatrix_fc (Quotient.out ∘ Module.finBasis ℤ (W.Point ⧸ Submodule.torsion ℤ W.Point))).det|

end WeierstrassCurve.Affine.Point
end

section

namespace WeierstrassCurve.Projective

open IsDedekindDomain NumberField

def nonsingularReduction_fc {R : Type*} [CommRing R] [IsLocalRing R] (K : Type*) [CommRing K]
    [Algebra R K] (W : Projective R) : Set (W⁄K).Point :=
  {P : (W⁄K).Point | ∃ q : Fin 3 → R, P.point = ⟦(algebraMap R K <| q ·)⟧ ∧
    (W.map <| IsLocalRing.residue R).Nonsingular (IsLocalRing.residue R <| q ·)}

def tamagawaNumber_fc {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] (K : Type*)
    [Field K] [Algebra R K] [IsFractionRing R K] (W : Projective R) : ℕ :=
  Nat.card <| Set.range fun P : (W⁄K).Point ↦ (P + ·) '' W.nonsingularReduction_fc K

def tamagawaProduct_fc {K : Type*} [Field K] [NumberField K] (W : Projective K) : ℕ :=
  ∏ᶠ v : HeightOneSpectrum <| RingOfIntegers K, tamagawaNumber_fc (v.adicCompletion K)
    (W⁄(v.adicCompletion K) |>.minimal (v.adicCompletionIntegers K) |>.integralModel <|
      v.adicCompletionIntegers K)

end WeierstrassCurve.Projective
end

section
universe u v

variable {K : Type u} {V : Type v} [Field K] (f : V → Type u) [∀ v, Field (f v)]
  [∀ v, Algebra K (f v)] (A : TopRep ℤ (Field.absoluteGaloisGroup K)) (n : ℕ)

open CategoryTheory

namespace ContinuousCohomology

@[simps!]
noncomputable def tateShafarevich_fc : AddSubgroup (continuousCohomology n A) :=
  ⨅ v, (map (Field.absoluteGaloisGroup.map (algebraMap K (f v))) (𝟙 _) n).hom.toAddMonoidHom.ker

lemma tateShafarevich_eq_iInf : tateShafarevich_fc f A n =
    ⨅ v : V, (ContinuousCohomology.map
      (Field.absoluteGaloisGroup.map (algebraMap K (f v))) (𝟙 _) n).hom.toAddMonoidHom.ker := rfl

lemma tateShafarevich_eq_ker_pi : tateShafarevich_fc f A n =
    (AddMonoidHom.pi fun v : V ↦ (ContinuousCohomology.map
      (Field.absoluteGaloisGroup.map (algebraMap K (f v))) (𝟙 _) n).hom.toAddMonoidHom).ker := by
  ext; simp [tateShafarevich_eq_iInf, funext_iff]

@[simp]
lemma mem_tateShafarevich (x : continuousCohomology n A) : x ∈ tateShafarevich_fc f A n ↔
    ∀ v : V, (ContinuousCohomology.map
      (Field.absoluteGaloisGroup.map (algebraMap K (f v))) (𝟙 _) n).hom x = 0 := by
  simp [tateShafarevich_eq_iInf]

end ContinuousCohomology
end

section
@[simp]
lemma Field.absoluteGaloisGroup.one_toAlgHom {K : Type*} [Field K] :
    (1 : Field.absoluteGaloisGroup K).toAlgHom = AlgHom.id K (AlgebraicClosure K) := rfl

@[simp]
lemma Field.absoluteGaloisGroup.mul_toAlgHom {K : Type*} [Field K]
    (σ τ : Field.absoluteGaloisGroup K) :
    (σ * τ).toAlgHom = σ.toAlgHom.comp τ.toAlgHom := rfl

@[simp]
lemma WeierstrassCurve.Affine.Point.map_id' {R S F : Type*} [CommRing R] [CommRing S]
    [Field F] {W' : WeierstrassCurve.Affine R} [DecidableEq F] [Algebra R S] [Algebra R F]
    [Algebra S F] [IsScalarTower R S F] (P : (W'.baseChange F).Point) :
    WeierstrassCurve.Affine.Point.map (AlgHom.id S F) P = P := by
  cases P <;> rfl

lemma ContinuousLinearMap.mk_apply {R S M M₂ : Type*} [Semiring R] [Semiring S]
    {σ : R →+* S} [TopologicalSpace M] [AddCommMonoid M] [TopologicalSpace M₂]
    [AddCommMonoid M₂] [Module R M] [Module S M₂] (toLinearMap : M →ₛₗ[σ] M₂)
    (cont : Continuous toLinearMap.toFun) (m : M) :
    ContinuousLinearMap.mk toLinearMap cont m = toLinearMap m := rfl

namespace WeierstrassCurve.Affine

open ContinuousCohomology IsDedekindDomain _root_.NumberField

variable {K : Type*} [Field K] (W : Affine K)

local instance : TopologicalSpace (W⁄(AlgebraicClosure K)).Point := ⊥

local instance : DiscreteTopology (W⁄(AlgebraicClosure K)).Point := ⟨rfl⟩

open scoped Classical in

noncomputable def galoisRepresentation_fc : TopRep ℤ <| Field.absoluteGaloisGroup K := .of <|
  .ofMonoidHom {
    toFun σ := { __ := (Affine.Point.map (W' := W) σ.toAlgHom).toIntLinearMap }
    map_one' := by ext; simp
    map_mul' σ τ := by ext; simp [ContinuousLinearMap.mk_apply _, Point.map_map] }

noncomputable def tateShafarevich_fc [NumberField K] :
    AddSubgroup <| continuousCohomology 1 W.galoisRepresentation_fc :=
  ContinuousCohomology.tateShafarevich_fc
      (fun v : InfinitePlace K ↦ v.Completion) W.galoisRepresentation_fc 1 ⊓
    ContinuousCohomology.tateShafarevich_fc
      (fun v : HeightOneSpectrum <| 𝓞 K ↦ v.adicCompletion K) W.galoisRepresentation_fc 1

end WeierstrassCurve.Affine
end

section
namespace WeierstrassCurve.Affine

open Projective HasseWeil _root_.NumberField


namespace NumberField

variable {K : Type*} [Field K] [NumberField K] [DecidableEq K] (E : Affine K)

def WeakBSD : Prop :=
  ∃ L : ℂ → ℂ, HasMeromorphicContinuation_fc E L ∧ meromorphicOrderAt L 1 = Module.finrank ℤ E.Point

noncomputable def bsdQuotient_fc [E.IsElliptic] [Module.Finite ℤ E.Point] : ℝ :=
  E.period_fc * Point.regulator_fc E * Nat.card E.tateShafarevich_fc * E.toProjective.tamagawaProduct_fc /
      (|(discr K : ℝ)|.sqrt * (Nat.card <| AddCommGroup.torsion E.Point) ^ 2 : ℝ)

def StrongBSD_fc [E.IsElliptic] [Module.Finite ℤ E.Point] : Prop := ∃ L : ℂ → ℂ,
  HasMeromorphicContinuation_fc E L ∧ meromorphicOrderAt L 1 = Module.finrank ℤ E.Point ∧
    Finite E.tateShafarevich_fc ∧ meromorphicTrailingCoeffAt L 1 = bsdQuotient_fc E

end NumberField

namespace Rat

variable (E : Affine ℚ) [E.IsElliptic]

end Rat

end WeierstrassCurve.Affine
end

/-! ### The link: OpenAI's definitions are the reviewed ones -/

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.NumberField

theorem naiveHeight_same {K : Type*} [DecidableEq K] [Field K] [Height.AdmissibleAbsValues K]
    {W : Affine K} (P : W.Point) : P.naiveHeight_fc = P.naiveHeight := by
  cases P with
  | zero =>
    have h : (Affine.Point.zero : W.Point).naiveHeight = 0 := by
      rw [Affine.Point.naiveHeight_eq_logHeight₁]
      change Height.logHeight₁ ((0 : W.Point).xRep 0) = 0
      simp
    exact h.symm
  | some x y h => simp [Affine.Point.naiveHeight_fc, Affine.Point.naiveHeight_eq_logHeight₁]

theorem canonicalHeight_same {K : Type*} [DecidableEq K] [Field K] [Height.AdmissibleAbsValues K]
    {W : Affine K} (P : W.Point) : P.canonicalHeight_fc = P.canonicalHeight := by
  simp only [Affine.Point.canonicalHeight_fc, Affine.Point.canonicalHeight, naiveHeight_same]

theorem regulator_same {K : Type*} [DecidableEq K] [Field K] [Height.AdmissibleAbsValues K]
    (W : Affine K) [Module.Finite ℤ (W.Point ⧸ Submodule.torsion ℤ W.Point)] :
    Affine.Point.regulator_fc W = Affine.Point.regulator W := by
  have : (Affine.Point.neronTatePairing_fc : W.Point → W.Point → ℝ) = Affine.Point.neronTatePairing := by
    funext P Q
    simp only [Affine.Point.neronTatePairing_fc, Affine.Point.neronTatePairing, canonicalHeight_same]
  unfold Affine.Point.regulator_fc Affine.Point.regulator Affine.Point.neronTateMatrix_fc
    Affine.Point.neronTateMatrix
  rw [this]

theorem sha_same {K : Type*} [Field K] [NumberField K] (W : Affine K) :
    W.tateShafarevich_fc = W.tateShafarevich := rfl

/-- The statement the reviewers approved and the statement OpenAI proved are the same. -/
theorem StrongBSD_same {K : Type*} [Field K] [NumberField K] [DecidableEq K] (E : Affine K)
    [E.IsElliptic] [Module.Finite ℤ E.Point] : StrongBSD_fc E ↔ StrongBSD E := by
  have h : bsdQuotient_fc E = bsdQuotient E := by
    unfold bsdQuotient_fc bsdQuotient
    rw [regulator_same]
    rfl
  unfold StrongBSD_fc StrongBSD
  rw [h]
  rfl

end

#print axioms StrongBSD_same

noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.NumberField

/-- The two whole theorems, for every elliptic curve over ℚ. Left: the version the expert approved, where finite
generation comes from the Mordell–Weil theorem (`MW`). Right: the version OpenAI proved, where it is a condition.
Only the definitions are used here, never OpenAI's proof. -/
theorem whole_same (MW : ∀ (E : Affine ℚ) [E.IsElliptic], Module.Finite ℤ E.Point) :
    (∀ (E : Affine ℚ) [E.IsElliptic], haveI := MW E; StrongBSD_fc E) ↔
      ∀ (E : Affine ℚ) [E.IsElliptic] [Module.Finite ℤ E.Point], StrongBSD E := by
  constructor
  · intro h E _ _
    exact (StrongBSD_same E).1 (h E)
  · intro h E _
    haveI := MW E
    exact (StrongBSD_same E).2 (h E)

/-- OpenAI's theorem really has the right-hand side as its statement. -/
example : (∀ (E : Affine ℚ) [E.IsElliptic] [Module.Finite ℤ E.Point], StrongBSD E) =
    type_of% @WeierstrassCurve.Affine.Rat.strongBSD := rfl

end

#print axioms whole_same

