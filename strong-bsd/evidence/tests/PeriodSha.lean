import Mathlib
import StrongBSD
import FCStrongBSD
/-! Machine-checked probes of OpenAI's `strong_bsd` STATEMENT. The proof is not used. -/
open OAI.NumberTheory.EllipticCurve OAI.AlgebraicGeometry OAI.NumberTheory.EllipticCurve.TateShafarevich
open Filter Topology

namespace StrongProbes

/-- 1. The naive height over ℚ is `log max(|num x|, den x)`: the height for the divisor 2[O]. -/
theorem naiveHeight_eq (E : WeierstrassCurve ℚ) (x y : ℚ) (h : E.toAffine.Nonsingular x y) :
    (WeierstrassCurve.Affine.Point.some x y h).naiveHeight = Real.log (max x.num.natAbs x.den) := by
  rw [WeierstrassCurve.Affine.Point.naiveHeight_eq_logHeight₁]
  simp [Height.logHeight₁, Rat.mulHeight₁_eq_max]

open scoped Classical in
/-- 2. The relation used to define Sha is an equivalence relation, so `Quot` adds nothing extra. -/
theorem sha_rel_equivalence {k : Type} [Field k] [NumberField k] (E : WeierstrassCurve k) :
    Equivalence (fun z w : {z // IsLocallyTrivialCocycle E z} =>
      ∃ P : (E.toAffine.baseChange (AlgebraicClosure k)).Point,
        ∀ σ, z.val σ - w.val σ = WeierstrassCurve.Affine.Point.map σ.toAlgHom P - P) where
  refl z := ⟨0, fun σ => by simp⟩
  symm := by
    rintro z w ⟨P, h⟩
    refine ⟨-P, fun σ => ?_⟩
    rw [← neg_sub, h σ, map_neg]; abel
  trans := by
    rintro z w v ⟨P, h⟩ ⟨Q, g⟩
    refine ⟨P + Q, fun σ => ?_⟩
    rw [← sub_add_sub_cancel _ (w.val σ), h σ, g σ, map_add]; abel

/-- 3. The Gram determinant (regulator) is the same for every ℤ-basis, even with its sign. -/
theorem regulator_indep {M : Type*} [AddCommGroup M] {n : ℕ} (b : M →ₗ[ℤ] M →ₗ[ℤ] ℝ)
    (e f : Module.Basis (Fin n) ℤ M) :
    (Matrix.of fun i j => b (e i) (e j)).det = (Matrix.of fun i j => b (f i) (f j)).det := by
  classical
  set P : Matrix (Fin n) (Fin n) ℤ := e.toMatrix f
  have hP : IsUnit P.det := by
    have := congrArg Matrix.det (e.toMatrix_mul_toMatrix_flip f)
    rw [Matrix.det_mul, Matrix.det_one] at this
    exact IsUnit.of_mul_eq_one _ this
  have key : (Matrix.of fun i j => b (f i) (f j)) =
      (P.map (Int.cast : ℤ → ℝ)).transpose * (Matrix.of fun i j => b (e i) (e j)) *
        P.map (Int.cast : ℤ → ℝ) := by
    ext i j
    conv_lhs => rw [Matrix.of_apply, ← e.sum_toMatrix_smul_self f i, ← e.sum_toMatrix_smul_self f j]
    simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, Matrix.mul_apply,
      Matrix.transpose_apply, Matrix.map_apply, Matrix.of_apply, zsmul_eq_mul, Finset.sum_mul,
      Finset.mul_sum, P]
    refine Finset.sum_congr rfl fun a _ => ?_
    first
      | rfl
      | exact Finset.sum_congr rfl fun c _ => by ring
  have hdet : ((P.map (Int.cast : ℤ → ℝ)).det) ^ 2 = 1 := by
    have h1 : (P.map (Int.cast : ℤ → ℝ)).det = ((P.det : ℤ) : ℝ) := by
      simpa using (Int.cast_det P).symm
    rw [h1]
    rcases Int.isUnit_iff.mp hP with h | h <;> simp [h]
  rw [key, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
  linear_combination (-(Matrix.of fun i j => b (e i) (e j)).det) * hdet

/-- 4. `omegaDenom` squared is the 2-division cubic `4x³ + b₂x² + 2b₄x + b₆` on the curve. -/
theorem omegaDenom_sq (W : WeierstrassCurve ℝ) (x y : ℝ) (h : W.toAffine.Equation x y) :
    WeierstrassCurve.omegaDenom W x y ^ 2 = 4 * x ^ 3 + W.b₂ * x ^ 2 + 2 * W.b₄ * x + W.b₆ := by
  rw [WeierstrassCurve.Affine.equation_iff] at h
  simp only [WeierstrassCurve.omegaDenom, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆]
  linear_combination 4 * h

/-- 5. The two period definitions agree for every real curve. `strong_bsd` integrates |ω| fibre by
fibre over the real points; the Formal Conjectures version integrates `2/√f` where `f > 0`. -/
theorem density_eq (W : WeierstrassCurve ℝ) (x : ℝ) :
    WeierstrassCurve.omegaDensity W x = 2 * W.realPeriodIntegrand x := by
  set f : ℝ := 4 * x ^ 3 + W.b₂ * x ^ 2 + 2 * W.b₄ * x + W.b₆ with hf
  have hev : W.Ψ₂Sq.eval x = f := by simp [WeierstrassCurve.Ψ₂Sq, hf]
  have hiff (y : ℝ) : W.toAffine.Equation x y ↔ (2 * y + W.a₁ * x + W.a₃) ^ 2 = f := by
    rw [WeierstrassCurve.Affine.equation_iff, hf, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
      WeierstrassCurve.b₆]
    constructor <;> intro h
    · linear_combination 4 * h
    · linear_combination h / 4
  unfold WeierstrassCurve.omegaDensity WeierstrassCurve.realPeriodIntegrand
  rw [hev]
  rcases lt_trichotomy f 0 with h | h | h
  · have : IsEmpty (WeierstrassCurve.RealFiber W x) :=
      ⟨fun y => by have := (hiff y.1).mp y.2; nlinarith [sq_nonneg (2 * y.1 + W.a₁ * x + W.a₃)]⟩
    simp [Real.sqrt_eq_zero_of_nonpos h.le]
  · have hz (y : WeierstrassCurve.RealFiber W x) : WeierstrassCurve.omegaDenom W x y.1 = 0 := by
      have := (hiff y.1).mp y.2
      rw [h] at this
      exact pow_eq_zero_iff two_ne_zero |>.mp this
    simp [hz, h]
  · have hs : 0 < √f := Real.sqrt_pos.mpr h
    have hsq : √f ^ 2 = f := Real.sq_sqrt h.le
    set p : ℝ := (√f - W.a₁ * x - W.a₃) / 2 with hp
    set m : ℝ := (-√f - W.a₁ * x - W.a₃) / 2 with hm
    have hne : p ≠ m := by intro e; rw [hp, hm] at e; linarith
    have hset : {y : ℝ | W.toAffine.Equation x y} = ↑({p, m} : Finset ℝ) := by
      ext y
      simp only [Set.mem_setOf_eq, hiff, Finset.coe_insert, Finset.coe_singleton,
        Set.mem_insert_iff, Set.mem_singleton_iff]
      rw [← hsq, sq_eq_sq_iff_eq_or_eq_neg]
      constructor
      · rintro (e | e)
        · left; rw [hp]; linarith
        · right; rw [hm]; linarith
      · rintro (e | e)
        · left; rw [e, hp]; ring
        · right; rw [e, hm]; ring
    have h1 : (∑' y : {y : ℝ | W.toAffine.Equation x y}, |WeierstrassCurve.omegaDenom W x y.1|⁻¹)
        = |WeierstrassCurve.omegaDenom W x p|⁻¹ + |WeierstrassCurve.omegaDenom W x m|⁻¹ := by
      rw [tsum_congr_set_coe (fun y => |WeierstrassCurve.omegaDenom W x y|⁻¹) hset]
      rw [Finset.tsum_subtype' _ (fun y => |WeierstrassCurve.omegaDenom W x y|⁻¹)]
      exact Finset.sum_pair hne
    have hP : WeierstrassCurve.omegaDenom W x p = √f := by
      simp only [WeierstrassCurve.omegaDenom, hp]; ring
    have hM : WeierstrassCurve.omegaDenom W x m = -√f := by
      simp only [WeierstrassCurve.omegaDenom, hm]; ring
    refine h1.trans ?_
    rw [hP, hM, abs_neg, abs_of_pos hs]; ring

theorem period_eq (W : WeierstrassCurve ℝ) :
    WeierstrassCurve.omegaIntegral W = W.realPeriod := by
  unfold WeierstrassCurve.omegaIntegral WeierstrassCurve.realPeriod
  simp_rw [density_eq]
  exact MeasureTheory.integral_const_mul _ _

#print axioms naiveHeight_eq
#print axioms period_eq
#print axioms sha_rel_equivalence
#print axioms regulator_indep
#print axioms omegaDenom_sq
end StrongProbes
