import Mathlib

/-!
# Mathlib's `WeierstrassCurve.LFunction` gives the textbook coefficients

A sanity test of a definition. It uses only official Lean 4.34.1 and Mathlib.

General theorems, for a curve `W` with integer coefficients and a prime `p`:

* `LFunction_prime_of_good`: if `p ∤ Δ(W)`, the `p`-th coefficient of Mathlib's `L`-function of `W`
  over `ℚ` is `p + 1 - #W(𝔽_p)`, where the count includes the point at infinity.
* `LFunction_prime`: if only `p¹² ∤ Δ(W)`, the `p`-th coefficient is `p + 1 - #W(𝔽_p)` at good
  primes, `1` at split multiplicative primes, `-1` at nonsplit multiplicative primes and `0` at
  additive primes.

Values on real curves:

* `LFunction_37a1`: for `y² + y = x³ - x`, `a₂ = -2`, `a₃ = -3`, `a₅ = -2`, `a₇ = -1`.
* `LFunction_11a1`: for `y² + y = x³ - x² - 10x - 20`, `a₂ = -2`, `a₃ = -1`, `a₅ = 1`, `a₇ = -2`.
* `LFunction_11a1_bad`: `a₁₁ = 1` for 11a1 (split multiplicative reduction).
* `LFunction_37a1_bad`: `a₃₇ = -1` for 37a1 (nonsplit multiplicative reduction).
* `LFunction_additive`: `a₃ = 0` for `y² + y = x³` (additive reduction).

Negative test:

* `wrongTrace_37a1`: a wrong local trace that forgets the `+ 1` gives `-3` on 37a1 at 2, not `-2`.
-/

open WeierstrassCurve IsLocalRing IsDedekindDomain

namespace BSDValues

/-! ### Step 1: the chosen minimal model is integrally equivalent to the given model -/

section Minimal

variable {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
  {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]



theorem minimal_u_isUnit (W₀ : WeierstrassCurve R) (h0 : W₀.Δ ≠ 0)
    (h12 : W₀.Δ ∉ maximalIdeal R ^ 12) (C : VariableChange K)
    (hC : IsMinimal R (C • W₀.map (algebraMap R K))) :
    ∃ u : Rˣ, algebraMap R K u = C.u := by
  set W := W₀.map (algebraMap R K) with hW
  have hWint : IsIntegral R W := ⟨W₀, rfl⟩
  have hMint : IsIntegral R (C • W) := inferInstance
  have hΔ : W.Δ = algebraMap R K W₀.Δ := by rw [hW, map_Δ]
  have hle : (IsDiscreteValuationRing.maximalIdeal R).valuation K W.Δ ≤ (IsDiscreteValuationRing.maximalIdeal R).valuation K (C • W).Δ := by
    have h2 := hC.val_Δ_maximal.2 (j := C⁻¹) (by simpa using hWint)
    simp only [one_smul, inv_smul_smul] at h2
    have h3 : valuation_Δ_aux R W ≤ valuation_Δ_aux R (C • W) := by
      rcases le_total (valuation_Δ_aux R (C • W)) (valuation_Δ_aux R W) with h | h
      · exact h2 h
      · exact h
    rw [← valuation_Δ_aux_eq_of_isIntegral, ← valuation_Δ_aux_eq_of_isIntegral]
    exact h3
  have hWne : W.Δ ≠ 0 := by
    rw [hΔ]; simpa using h0
  have hu0 : (C.u : K) ≠ 0 := C.u.ne_zero
  have hrel : (C • W).Δ * (C.u : K) ^ 12 = W.Δ := by
    rw [variableChange_Δ, mul_right_comm, ← mul_pow, Units.inv_mul, one_pow, one_mul]
  have hu : (IsDiscreteValuationRing.maximalIdeal R).valuation K (C.u : K) ≤ 1 := by
    by_contra hgt
    push Not at hgt
    have hpos : 0 < (IsDiscreteValuationRing.maximalIdeal R).valuation K (C • W).Δ :=
      lt_of_lt_of_le (zero_lt_iff.mpr ((Valuation.ne_zero_iff _).mpr hWne)) hle
    have h1 : 1 < (IsDiscreteValuationRing.maximalIdeal R).valuation K (C.u : K) ^ 12 := one_lt_pow₀ hgt (by norm_num)
    have : (IsDiscreteValuationRing.maximalIdeal R).valuation K (C • W).Δ < (IsDiscreteValuationRing.maximalIdeal R).valuation K W.Δ := by
      rw [← hrel, map_mul, map_pow]
      exact lt_mul_of_one_lt_right hpos h1
    exact absurd hle (not_le.mpr this)
  obtain ⟨a, ha⟩ := IsDiscreteValuationRing.exists_lift_of_le_one hu
  obtain ⟨d, hd⟩ := Δ_integral_of_isIntegral R (C • W)
  have hprod : d * a ^ 12 = W₀.Δ := by
    apply IsFractionRing.injective R K
    rw [map_mul, map_pow, ha, hd, hrel, hΔ]
  have haunit : IsUnit a := by
    by_contra hna
    exact h12 (hprod ▸ Ideal.mul_mem_left _ _ (Ideal.pow_mem_pow ((mem_maximalIdeal a).mpr hna) 12))
  exact ⟨haunit.unit, by simpa using ha⟩

/-- If `W₀` has coefficients in the discrete valuation ring `R` and `v(Δ) < 12`, then the integral
model of Mathlib's chosen minimal model is `C • W₀` for a variable change `C` *over `R`*. -/
theorem exists_integralModel_minimal_eq (W₀ : WeierstrassCurve R) (h0 : W₀.Δ ≠ 0)
    (h12 : W₀.Δ ∉ maximalIdeal R ^ 12) :
    ∃ C : VariableChange R,
      integralModel R ((W₀.map (algebraMap R K)).minimal R) = C • W₀ := by
  have hWint : IsIntegral R (W₀.map (algebraMap R K)) := ⟨W₀, rfl⟩
  let CK := ((W₀.map (algebraMap R K)).exists_isMinimal R).choose
  have hCK : CK • W₀.map (algebraMap R K) = (W₀.map (algebraMap R K)).minimal R := rfl
  have hmin : IsMinimal R (CK • W₀.map (algebraMap R K)) :=
    ((W₀.map (algebraMap R K)).exists_isMinimal R).choose_spec
  obtain ⟨u, hu⟩ := minimal_u_isUnit W₀ h0 h12 CK hmin
  obtain ⟨C, hC⟩ := variableChange_integral_of_u_integral hCK hu
  refine ⟨C, map_injective (IsFractionRing.injective R K) ?_⟩
  have h1 := baseChange_integralModel_eq R ((W₀.map (algebraMap R K)).minimal R)
  have h2 : C.map (algebraMap R K) = CK := hC
  change (integralModel R _).map (algebraMap R K) = (C • W₀).map (algebraMap R K)
  rw [← map_variableChange, h2, hCK]
  exact h1

end Minimal

/-! ### Step 2: point counts do not change under variable changes and field isomorphisms -/

section Points

variable {F : Type*} [Field F]

theorem nonsingular_variableChange (C : VariableChange F) (W : WeierstrassCurve F) (x y : F) :
    (C • W).toAffine.Nonsingular x y ↔
      W.toAffine.Nonsingular (C.u ^ 2 * x + C.r) (C.u ^ 3 * y + C.u ^ 2 * C.s * x + C.t) := by
  have hu : (C.u : F) ≠ 0 := C.u.ne_zero
  rw [Affine.nonsingular_iff', Affine.nonsingular_iff', Affine.equation_iff', Affine.equation_iff']
  simp only [variableChange_def, Units.val_inv_eq_inv_val]
  set u : F := (C.u : F)
  obtain ⟨_, r, s, t⟩ := C
  dsimp only
  have key : ∀ {a b c d e f : F}, a = u ^ 6 * d → (b = u ^ 4 * e - s * u ^ 3 * f) →
      (c = u ^ 3 * f) → ((d = 0 ∧ (e ≠ 0 ∨ f ≠ 0)) ↔ (a = 0 ∧ (b ≠ 0 ∨ c ≠ 0))) := by
    rintro a b c d e f rfl rfl rfl
    have h6 : u ^ 6 ≠ 0 := pow_ne_zero _ hu
    have h4 : u ^ 4 ≠ 0 := pow_ne_zero _ hu
    have h3 : u ^ 3 ≠ 0 := pow_ne_zero _ hu
    by_cases hf : f = 0
    · simp [hf, hu]
    · simp [hf, hu]
  apply key <;> field_simp <;> ring

/-- The points of `C • W` are in bijection with the points of `W`. -/
theorem card_point_variableChange (C : VariableChange F) (W : WeierstrassCurve F) :
    Nat.card (C • W).toAffine.Point = Nat.card W.toAffine.Point := by
  have hu : (C.u : F) ≠ 0 := C.u.ne_zero
  let f : (C • W).toAffine.Point → W.toAffine.Point := fun P => match P with
    | .zero => .zero
    | .some x y h => .some _ _ ((nonsingular_variableChange C W x y).mp h)
  refine Nat.card_congr (Equiv.ofBijective f ⟨?_, ?_⟩)
  · rintro (_ | ⟨x, y, h⟩) (_ | ⟨x', y', h'⟩) hf
    · rfl
    · simp [f] at hf
    · simp [f] at hf
    · simp only [f, Affine.Point.some.injEq] at hf
      obtain ⟨h1, h2⟩ := hf
      have hx : x = x' := by simpa [hu] using h1
      subst hx
      have hy : y = y' := by simpa [hu] using h2
      subst hy
      rfl
  · rintro (_ | ⟨x, y, h⟩)
    · exact ⟨.zero, rfl⟩
    · have hx : (C.u : F) ^ 2 * ((x - C.r) / C.u ^ 2) + C.r = x := by field_simp; ring
      have hy : (C.u : F) ^ 3 * ((y - C.s * (x - C.r) - C.t) / C.u ^ 3)
          + C.u ^ 2 * C.s * ((x - C.r) / C.u ^ 2) + C.t = y := by field_simp; ring
      refine ⟨.some ((x - C.r) / C.u ^ 2) ((y - C.s * (x - C.r) - C.t) / C.u ^ 3)
        ((nonsingular_variableChange C W _ _).mpr (by rwa [hx, hy])), ?_⟩
      simp only [f, Affine.Point.some.injEq]
      exact ⟨hx, hy⟩

/-- Point counts do not change under an isomorphism of fields. -/
theorem card_point_map {F' : Type*} [Field F'] (e : F ≃+* F') (W : WeierstrassCurve F) :
    Nat.card (W.map (e : F →+* F')).toAffine.Point = Nat.card W.toAffine.Point := by
  have hns : ∀ x y : F, (W.map (e : F →+* F')).toAffine.Nonsingular (e x) (e y) ↔
      W.toAffine.Nonsingular x y := fun x y =>
    Affine.map_nonsingular (W := W.toAffine) (f := (e : F →+* F')) e.injective x y
  let f : W.toAffine.Point → (W.map (e : F →+* F')).toAffine.Point := fun P => match P with
    | .zero => .zero
    | .some x y h => .some (e x) (e y) ((hns x y).mpr h)
  refine (Nat.card_congr (Equiv.ofBijective f ⟨?_, ?_⟩)).symm
  · rintro (_ | ⟨x, y, h⟩) (_ | ⟨x', y', h'⟩) hf
    · rfl
    · simp [f] at hf
    · simp [f] at hf
    · simpa [f] using hf
  · rintro (_ | ⟨x, y, h⟩)
    · exact ⟨.zero, rfl⟩
    · refine ⟨.some (e.symm x) (e.symm y) ((hns _ _).mp (by simpa using h)), ?_⟩
      simp [f]

end Points

/-! ### The tangent-slope polynomial at a node -/

section Slope

variable {F : Type*} [Field F]

/-- `T` is a root of the tangent-slope polynomial `c₄T² + a₁c₄T - (54b₆ - 3b₂b₄ + a₂c₄)`. -/
def SlopeRoot {A : Type*} [CommRing A] (W : WeierstrassCurve A) (T : A) : Prop :=
  W.c₄ * T ^ 2 + W.a₁ * W.c₄ * T - (54 * W.b₆ - 3 * W.b₂ * W.b₄ + W.a₂ * W.c₄) = 0

theorem slopeRoot_variableChange (C : VariableChange F) (W : WeierstrassCurve F) (T : F) :
    SlopeRoot (C • W) T ↔ SlopeRoot W (C.u * T + C.s) := by
  have hu : (C.u : F) ≠ 0 := C.u.ne_zero
  have h6 : (C.u : F) ^ 6 ≠ 0 := pow_ne_zero _ hu
  unfold SlopeRoot
  rw [← mul_eq_zero_iff_left (a := (C.u : F) ^ 6) h6]
  have : (C.u : F) ^ 6 * ((C • W).c₄ * T ^ 2 + (C • W).a₁ * (C • W).c₄ * T -
      (54 * (C • W).b₆ - 3 * (C • W).b₂ * (C • W).b₄ + (C • W).a₂ * (C • W).c₄)) =
      W.c₄ * (C.u * T + C.s) ^ 2 + W.a₁ * W.c₄ * (C.u * T + C.s) -
        (54 * W.b₆ - 3 * W.b₂ * W.b₄ + W.a₂ * W.c₄) := by
    rw [variableChange_c₄, variableChange_a₁, variableChange_b₆, variableChange_b₂,
      variableChange_b₄, variableChange_a₂, Units.val_inv_eq_inv_val]
    field_simp
    rw [show W.c₄ = W.b₂ ^ 2 - 24 * W.b₄ from rfl]
    ring
  rw [this]

theorem exists_slopeRoot_variableChange (C : VariableChange F) (W : WeierstrassCurve F) :
    (∃ T, SlopeRoot (C • W) T) ↔ ∃ T, SlopeRoot W T := by
  have hu : (C.u : F) ≠ 0 := C.u.ne_zero
  constructor
  · rintro ⟨T, hT⟩
    exact ⟨_, (slopeRoot_variableChange C W T).mp hT⟩
  · rintro ⟨T, hT⟩
    refine ⟨(T - C.s) / C.u, (slopeRoot_variableChange C W _).mpr ?_⟩
    rwa [mul_div_cancel₀ _ hu, sub_add_cancel]

theorem slopeRoot_map {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B)
    (hf : Function.Injective f) (W : WeierstrassCurve A) (T : A) :
    SlopeRoot (W.map f) (f T) ↔ SlopeRoot W T := by
  unfold SlopeRoot
  rw [← map_eq_zero_iff f hf]
  simp only [map_c₄, map_a₁, map_a₂, map_b₂, map_b₄, map_b₆, map_sub, map_add, map_mul, map_pow,
    map_ofNat]

open Polynomial in
theorem splits_slope_iff (W : WeierstrassCurve F) (h : W.c₄ ≠ 0) :
    Splits (C W.c₄ * X ^ 2 + C (W.a₁ * W.c₄) * X
      - C (54 * W.b₆ - 3 * W.b₂ * W.b₄ + W.a₂ * W.c₄)) ↔ ∃ T, SlopeRoot W T := by
  set P := C W.c₄ * X ^ 2 + C (W.a₁ * W.c₄) * X
      - C (54 * W.b₆ - 3 * W.b₂ * W.b₄ + W.a₂ * W.c₄) with hP
  have hP' : P = C W.c₄ * X ^ 2 + C (W.a₁ * W.c₄) * X
      + C (-(54 * W.b₆ - 3 * W.b₂ * W.b₄ + W.a₂ * W.c₄)) := by rw [hP, C_neg, sub_eq_add_neg]
  have hdeg : P.natDegree = 2 := by rw [hP']; exact natDegree_quadratic h
  have heval : ∀ T, P.eval T = 0 ↔ SlopeRoot W T := by
    intro T; simp [hP, SlopeRoot]
  constructor
  · intro hs
    obtain ⟨T, hT⟩ := hs.exists_eval_eq_zero (by
      rw [degree_eq_natDegree (by rintro h0; simp [h0] at hdeg), hdeg]; norm_num)
    exact ⟨T, (heval T).mp hT⟩
  · rintro ⟨T, hT⟩
    exact Splits.of_natDegree_eq_two hdeg ((heval T).mpr hT)

end Slope

/-! ### Step 3: the residue field of the completion of `𝓞 ℚ` at `p` is `ZMod p` -/

section Residue

variable {R : Type*} [CommRing R] [IsLocalRing R] {p : ℕ} [Fact p.Prime]

/-- A ring isomorphic to `ℤ_[p]` has residue field `ZMod p`. -/
noncomputable def residueEquiv (E : R ≃+* ℤ_[p]) : ResidueField R ≃+* ZMod p :=
  (ResidueField.mapEquiv E).trans PadicInt.residueField

theorem pow_dvd_of_intCast_mem (E : R ≃+* ℤ_[p]) (n : ℤ) (k : ℕ)
    (h : (n : R) ∈ maximalIdeal R ^ k) : (p : ℤ) ^ k ∣ n := by
  have h1 : (n : ℤ_[p]) ∈ maximalIdeal ℤ_[p] ^ k := by
    have h2 : E (n : R) ∈ (maximalIdeal R ^ k).map E := Ideal.mem_map_of_mem _ h
    rw [Ideal.map_pow, map_intCast] at h2
    refine Ideal.pow_right_mono ?_ k h2
    rw [Ideal.map_le_iff_le_comap]
    intro x hx
    rw [Ideal.mem_comap, mem_maximalIdeal, mem_nonunits_iff]
    rw [mem_maximalIdeal, mem_nonunits_iff] at hx
    exact fun hu => hx ((MulEquiv.isUnit_map E).mp hu)
  rw [PadicInt.maximalIdeal_eq_span_p, Ideal.span_singleton_pow, Ideal.mem_span_singleton] at h1
  exact_mod_cast (PadicInt.pow_p_dvd_int_iff k n).mp h1

theorem intCast_mem_iff (E : R ≃+* ℤ_[p]) (n : ℤ) :
    (n : R) ∈ maximalIdeal R ↔ (p : ℤ) ∣ n := by
  constructor
  · intro h
    simpa using pow_dvd_of_intCast_mem E n 1 (by simpa using h)
  · rintro ⟨m, rfl⟩
    rw [← residue_eq_zero_iff, ← map_eq_zero_iff (residueEquiv E) (residueEquiv E).injective]
    simp

theorem card_residueField (E : R ≃+* ℤ_[p]) : Nat.card (ResidueField R) = p := by
  rw [Nat.card_congr (residueEquiv E).toEquiv, Nat.card_zmod]

end Residue

/-! ### Step 4: the `p`-th coefficient of an Euler product -/

section Euler

open ArithmeticFunction Filter

theorem mul_apply_prime {R : Type*} [CommSemiring R] (f g : ArithmeticFunction R) {p : ℕ}
    (hp : p.Prime) : (f * g) p = f 1 * g p + f p * g 1 := by
  rw [ArithmeticFunction.mul_apply, Nat.sum_divisorsAntidiagonal (f := fun a b => f a * g b),
    hp.sum_divisors, Nat.div_self hp.pos, Nat.div_one, add_comm]

theorem prod_apply_prime {ι R : Type*} [DecidableEq ι] [CommSemiring R]
    (f : ι → ArithmeticFunction R) (h1 : ∀ i, f i 1 = 1) {p : ℕ} (hp : p.Prime) (s : Finset ι) :
    (∏ i ∈ s, f i) 1 = 1 ∧ (∏ i ∈ s, f i) p = ∑ i ∈ s, f i p := by
  induction s using Finset.induction_on with
  | empty => simp [hp.ne_one]
  | insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.sum_insert hi]
    refine ⟨by simp [ArithmeticFunction.mul_apply, h1, ih.1], ?_⟩
    rw [mul_apply_prime _ _ hp, h1, ih.1, ih.2, one_mul, mul_one, add_comm]

/-- If each prime number is the norm of exactly one index, the `p`-th coefficient of the Euler
product is the linear coefficient of the factor at `p`. -/
theorem eulerProduct_ofPowerSeries_prime {ι R : Type*} [CommSemiring R] (q : ι → ℕ)
    (hqp : ∀ i, (q i).Prime) (hq : Function.Injective q) (f : ι → PowerSeries R)
    (hf : ∀ i, (f i).constantCoeff = 1) (i₀ : ι) :
    eulerProduct (fun i ↦ ofPowerSeries (q i) (f i)) (q i₀) = (f i₀).coeff 1 := by
  classical
  have : Northcott q := ⟨fun b => (Set.finite_Iic b).preimage hq.injOn⟩
  obtain ⟨s, hs, hi⟩ := ((tendsTo_eulerProduct_ofPowerSeries q f hf (q i₀)).and
    (eventually_ge_atTop {i₀})).exists
  rw [← hs, (prod_apply_prime _ (fun i => by simp [hf]) (hqp i₀) s).2,
    Finset.sum_eq_single_of_mem i₀ (by simpa using hi)]
  · have h := ofPowerSeries_apply_pow (hqp i₀).one_lt (f i₀) 1
    rwa [pow_one] at h
  · intro j _ hj
    rw [ofPowerSeries_apply (hqp j).one_lt, Function.extend_apply', Pi.zero_apply]
    rintro ⟨k, hk⟩
    have hk : q j ^ k = q i₀ := hk
    have hk1 : k = 1 := (Nat.Prime.eq_one_of_pow (hk ▸ hqp i₀))
    exact hj (hq (by simpa [hk1] using hk))

end Euler

/-! ### The local polynomial of an integral equation whose discriminant is not divisible by `p¹²` -/

section Local

open Polynomial

variable {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
  {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K] {p : ℕ} [Fact p.Prime]

open scoped Classical in
/-- Mathlib's local polynomial at `p`, computed from *any* integral equation with `p¹² ∤ Δ`. -/
theorem localPolynomial_eq (E : R ≃+* ℤ_[p]) (W : WeierstrassCurve ℤ)
    (h12 : ¬ (p : ℤ) ^ 12 ∣ W.Δ) :
    (W.map (Int.castRingHom K)).localPolynomial R =
      if ¬ (p : ℤ) ∣ W.Δ then
        1 - C ((p : ℤ) + 1 - Nat.card (W.map (Int.castRingHom (ZMod p))).toAffine.Point) * X
          + C (p : ℤ) * X ^ 2
      else if (p : ℤ) ∣ W.c₄ then 1
      else if ∃ T : ZMod p, SlopeRoot (W.map (Int.castRingHom (ZMod p))) T then 1 - X
      else 1 + X := by
  set W₀ : WeierstrassCurve R := W.map (Int.castRingHom R) with hW₀
  have hWK : W.map (Int.castRingHom K) = W₀.map (algebraMap R K) := by
    rw [hW₀, WeierstrassCurve.map_map]
    congr 1
    exact RingHom.ext_int _ _
  have hΔ₀ : W₀.Δ = (W.Δ : R) := by rw [hW₀, map_Δ]; rfl
  have hc₀ : W₀.c₄ = (W.c₄ : R) := by rw [hW₀, map_c₄]; rfl
  have h12' : W₀.Δ ∉ maximalIdeal R ^ 12 := fun h =>
    h12 (pow_dvd_of_intCast_mem E _ 12 (hΔ₀ ▸ h))
  have h0' : W₀.Δ ≠ 0 := fun h => h12' (h ▸ zero_mem _)
  obtain ⟨V, hV⟩ := exists_integralModel_minimal_eq (K := K) W₀ h0' h12'
  rw [hWK]
  set M := (W₀.map (algebraMap R K)).minimal R with hM
  have hmin : IsMinimal R M := inferInstance
  -- discriminant and `c₄` of the minimal model
  have hΔM : (integralModel R M).Δ ∈ maximalIdeal R ↔ (p : ℤ) ∣ W.Δ := by
    rw [hV, variableChange_Δ, ← intCast_mem_iff E, ← hΔ₀]
    exact Ideal.unit_mul_mem_iff_mem _ (V.u⁻¹.isUnit.pow 12)
  have hcM : (integralModel R M).c₄ ∈ maximalIdeal R ↔ (p : ℤ) ∣ W.c₄ := by
    rw [hV, variableChange_c₄, ← intCast_mem_iff E, ← hc₀]
    exact Ideal.unit_mul_mem_iff_mem _ (V.u⁻¹.isUnit.pow 4)
  -- the reduction, transported to `ZMod p`
  have hredW : (W₀.map (residue R)).map (residueEquiv E : ResidueField R →+* ZMod p) =
      W.map (Int.castRingHom (ZMod p)) := by
    rw [hW₀, WeierstrassCurve.map_map, WeierstrassCurve.map_map]
    congr 1
    exact RingHom.ext_int _ _
  have hred : (integralModel R M).map (residue R) = V.map (residue R) • W₀.map (residue R) := by
    rw [hV, map_variableChange]
  have hgood : M.HasGoodReduction R ↔ ¬ (p : ℤ) ∣ W.Δ := by
    rw [hasGoodReduction_iff, ← hΔM, ← integralModel_Δ_eq R M,
      IsDedekindDomain.HeightOneSpectrum.valuation_eq_one_iff_notMem]
    exact and_iff_right hmin
  have hmult : M.HasMultiplicativeReduction R ↔ (p : ℤ) ∣ W.Δ ∧ ¬ (p : ℤ) ∣ W.c₄ := by
    rw [hasMultiplicativeReduction_iff, ← hΔM, ← hcM, ← integralModel_Δ_eq R M,
      ← integralModel_c₄_eq R M,
      IsDedekindDomain.HeightOneSpectrum.valuation_eq_one_iff_notMem,
      IsDedekindDomain.HeightOneSpectrum.valuation_lt_one_iff_mem]
    exact and_iff_right hmin
  have hsplit : M.HasSplitMultiplicativeReduction R ↔ ((p : ℤ) ∣ W.Δ ∧ ¬ (p : ℤ) ∣ W.c₄) ∧
      ∃ T : ZMod p, SlopeRoot (W.map (Int.castRingHom (ZMod p))) T := by
    have key : ¬ (p : ℤ) ∣ W.c₄ → ((Splits <| .map (algebraMap R (ResidueField R)) <|
        C (integralModel R M).c₄ * X ^ 2 + C ((integralModel R M).a₁ * (integralModel R M).c₄) * X
          - C (54 * (integralModel R M).b₆ - 3 * (integralModel R M).b₂ * (integralModel R M).b₄
            + (integralModel R M).a₂ * (integralModel R M).c₄)) ↔
        ∃ T : ZMod p, SlopeRoot (W.map (Int.castRingHom (ZMod p))) T) := by
      intro hc
      have hc' : ((integralModel R M).map (residue R)).c₄ ≠ 0 := by
        rw [map_c₄, Ne, residue_eq_zero_iff, hcM]; exact hc
      have hs := splits_slope_iff _ hc'
      rw [hred, exists_slopeRoot_variableChange, ← hred] at hs
      have h3 : (∃ T, SlopeRoot (W₀.map (residue R)) T) ↔
          ∃ T : ZMod p, SlopeRoot (W.map (Int.castRingHom (ZMod p))) T := by
        rw [← hredW, (residueEquiv E).surjective.exists]
        exact exists_congr fun T => (slopeRoot_map (residueEquiv E : ResidueField R →+* ZMod p)
          (residueEquiv E).injective _ T).symm
      rw [← h3, ← hs, ResidueField.algebraMap_eq]
      simp only [Polynomial.map_sub, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow,
        Polynomial.map_ofNat, map_C, map_X, map_c₄, map_a₁, map_a₂, map_b₂, map_b₄, map_b₆, map_sub, map_add, map_mul,
        map_ofNat]
    constructor
    · intro h
      have h1 := hmult.mp h.toHasMultiplicativeReduction
      exact ⟨h1, (key h1.2).mp h.splitMultiplicativeReduction⟩
    · rintro ⟨h1, h2⟩
      have := hmult.mpr h1
      exact { splitMultiplicativeReduction := (key h1.2).mpr h2 }
  have hcard : Nat.card (M.reduction R).toAffine.Point =
      Nat.card (W.map (Int.castRingHom (ZMod p))).toAffine.Point := by
    rw [← hredW, card_point_map, ← card_point_variableChange (V.map (residue R)) (W₀.map (residue R)),
      ← hred]
    rfl
  have hq : Nat.card (ResidueField R) = p := card_residueField E
  unfold localPolynomial
  simp only [← hM, hgood, hmult, hsplit, hcard, hq]
  by_cases h1 : (p : ℤ) ∣ W.Δ <;> by_cases h2 : (p : ℤ) ∣ W.c₄ <;> simp [h1, h2]

end Local

/-! ### The coefficients of Mathlib's `LFunction` at primes -/

section Global

open Polynomial NumberField

theorem coeff_one_localPowerSeries {R : Type*} [CommRing R] [IsDomain R]
    [IsDiscreteValuationRing R] {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (W : WeierstrassCurve K) :
    (W.localPowerSeries R).coeff 1 = - (W.localPolynomial R).coeff 1 := by
  rw [localPowerSeries, PowerSeries.coeff_invOfUnit]
  rw [show (Finset.HasAntidiagonal.antidiagonal 1 : Finset (ℕ × ℕ)) = {(0, 1), (1, 0)} by
    decide]
  simp [PowerSeries.constantCoeff_invOfUnit]

theorem constantCoeff_localPowerSeries {R : Type*} [CommRing R] [IsDomain R]
    [IsDiscreteValuationRing R] {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (W : WeierstrassCurve K) : (W.localPowerSeries R).constantCoeff = 1 := by
  rw [localPowerSeries, PowerSeries.constantCoeff_invOfUnit]; simp

/-- The `p`-th coefficient of the `L`-function of a curve over `ℚ` is minus the linear coefficient
of the local polynomial at `p`. No hypothesis on the curve. -/
theorem LFunction_prime_eq (W : WeierstrassCurve ℚ) (P : Nat.Primes) :
    W.LFunction P = - ((W.baseChange (((Rat.HeightOneSpectrum.primesEquiv
      (R := 𝓞 ℚ)).symm P).adicCompletion ℚ)).localPolynomial
        (((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm P).adicCompletionIntegers ℚ)).coeff 1
      := by
  have hq : ∀ v : HeightOneSpectrum (𝓞 ℚ),
      Nat.card (ResidueField (v.adicCompletionIntegers ℚ)) =
        (Rat.HeightOneSpectrum.primesEquiv v : ℕ) := fun v => by
    have : Fact (Rat.HeightOneSpectrum.primesEquiv v : ℕ).Prime :=
      ⟨(Rat.HeightOneSpectrum.primesEquiv v).2⟩
    exact card_residueField
      (Rat.HeightOneSpectrum.adicCompletionIntegers.padicIntEquiv v).toRingEquiv
  have h := eulerProduct_ofPowerSeries_prime
    (fun v : HeightOneSpectrum (𝓞 ℚ) => Nat.card (ResidueField (v.adicCompletionIntegers ℚ)))
    (fun v => by rw [hq]; exact (Rat.HeightOneSpectrum.primesEquiv v).2)
    (fun v w hvw => Rat.HeightOneSpectrum.primesEquiv.injective
      (Subtype.ext (by simpa only [hq] using hvw)))
    (fun v => (W.baseChange (v.adicCompletion ℚ)).localPowerSeries (v.adicCompletionIntegers ℚ))
    (fun v => constantCoeff_localPowerSeries _)
    ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm P)
  rw [coeff_one_localPowerSeries, hq, Equiv.apply_symm_apply] at h
  exact h

open scoped Classical in
/-- **All primes with `p¹² ∤ Δ`.** The `p`-th coefficient of Mathlib's `L`-function. -/
theorem LFunction_prime (W : WeierstrassCurve ℤ) (p : ℕ) [hp : Fact p.Prime]
    (h12 : ¬ (p : ℤ) ^ 12 ∣ W.Δ) :
    (W.map (Int.castRingHom ℚ)).LFunction p =
      if ¬ (p : ℤ) ∣ W.Δ then
        (p : ℤ) + 1 - Nat.card (W.map (Int.castRingHom (ZMod p))).toAffine.Point
      else if (p : ℤ) ∣ W.c₄ then 0
      else if ∃ T : ZMod p, SlopeRoot (W.map (Int.castRingHom (ZMod p))) T then 1
      else -1 := by
  have h := LFunction_prime_eq (W.map (Int.castRingHom ℚ)) ⟨p, hp.1⟩
  have hbc : (W.map (Int.castRingHom ℚ)).baseChange (((Rat.HeightOneSpectrum.primesEquiv
      (R := 𝓞 ℚ)).symm ⟨p, hp.1⟩).adicCompletion ℚ) = W.map (Int.castRingHom _) := by
    rw [WeierstrassCurve.baseChange, WeierstrassCurve.map_map]
    congr 1
    exact RingHom.ext_int _ _
  rw [hbc, localPolynomial_eq
    (PadicInt.adicCompletionIntegersEquiv (𝓞 ℚ) ⟨p, hp.1⟩).symm.toRingEquiv W h12] at h
  refine h.trans ?_
  split_ifs <;> simp [coeff_one, coeff_X]

/-- **Good primes.** If `p` does not divide the discriminant of an integral equation `W`, then the
`p`-th coefficient of Mathlib's `L`-function is the textbook `a_p = p + 1 - #W(𝔽_p)`, where the
count includes the point at infinity. -/
theorem LFunction_prime_of_good (W : WeierstrassCurve ℤ) (p : ℕ) [Fact p.Prime]
    (h : ¬ (p : ℤ) ∣ W.Δ) :
    (W.map (Int.castRingHom ℚ)).LFunction p =
      (p : ℤ) + 1 - Nat.card (W.map (Int.castRingHom (ZMod p))).toAffine.Point := by
  classical
  rw [LFunction_prime W p (fun h' => h (dvd_trans (dvd_pow_self _ (by norm_num)) h')),
    ite_eq_left h]

end Global

/-! ### Counting points by exhaustion -/

section Count

/-- The points on `W` over a finite field: the affine solutions, plus the point at infinity. -/
theorem card_point_eq {F : Type*} [Field F] [Fintype F] [DecidableEq F] (W : WeierstrassCurve F)
    (hΔ : W.Δ ≠ 0) :
    Nat.card W.toAffine.Point = (Finset.univ.filter fun xy : F × F =>
      xy.2 ^ 2 + W.a₁ * xy.1 * xy.2 + W.a₃ * xy.2 =
        xy.1 ^ 3 + W.a₂ * xy.1 ^ 2 + W.a₄ * xy.1 + W.a₆).card + 1 := by
  let S := {xy : F × F // xy.2 ^ 2 + W.a₁ * xy.1 * xy.2 + W.a₃ * xy.2 =
        xy.1 ^ 3 + W.a₂ * xy.1 ^ 2 + W.a₄ * xy.1 + W.a₆}
  have hns : ∀ x y : F, W.toAffine.Nonsingular x y ↔ y ^ 2 + W.a₁ * x * y + W.a₃ * y =
        x ^ 3 + W.a₂ * x ^ 2 + W.a₄ * x + W.a₆ := fun x y => by
    rw [← Affine.equation_iff_nonsingular_of_Δ_ne_zero hΔ, Affine.equation_iff]
  let e : W.toAffine.Point ≃ Option S :=
    { toFun := fun P => match P with
        | .zero => none
        | .some x y h => some ⟨(x, y), (hns x y).mp h⟩
      invFun := fun P => match P with
        | none => .zero
        | some ⟨(x, y), h⟩ => .some x y ((hns x y).mpr h)
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | ⟨⟨_, _⟩, _⟩) <;> rfl }
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_option, Fintype.card_subtype]

end Count

/-! ### Two real curves -/

/-- The curve 37a1: `y² + y = x³ - x`. -/
def E37a1 : WeierstrassCurve ℤ := ⟨0, 0, 1, -1, 0⟩

/-- The curve 11a1: `y² + y = x³ - x² - 10x - 20`. -/
def E11a1 : WeierstrassCurve ℤ := ⟨0, -1, 1, -10, -20⟩

/-- Over `ℚ` these are literally the curves with the stated coefficients. -/
theorem E37a1_rat : E37a1.map (Int.castRingHom ℚ) = ⟨0, 0, 1, -1, 0⟩ := by
  ext <;> simp [E37a1]
theorem E11a1_rat : E11a1.map (Int.castRingHom ℚ) = ⟨0, -1, 1, -10, -20⟩ := by
  ext <;> simp [E11a1]

theorem E37a1_Δ : E37a1.Δ = 37 := by decide +kernel
theorem E11a1_Δ : E11a1.Δ = -11 ^ 5 := by decide +kernel

instance : Fact (Nat.Prime 5) := ⟨by norm_num⟩
instance : Fact (Nat.Prime 7) := ⟨by norm_num⟩
instance : Fact (Nat.Prime 11) := ⟨by norm_num⟩
instance : Fact (Nat.Prime 37) := ⟨by norm_num⟩

theorem card_E37a1_2 : Nat.card (E37a1.map (Int.castRingHom (ZMod 2))).toAffine.Point = 5 := by
  rw [card_point_eq _ (by decide +kernel)]; decide +kernel
theorem card_E37a1_3 : Nat.card (E37a1.map (Int.castRingHom (ZMod 3))).toAffine.Point = 7 := by
  rw [card_point_eq _ (by decide +kernel)]; decide +kernel
theorem card_E37a1_5 : Nat.card (E37a1.map (Int.castRingHom (ZMod 5))).toAffine.Point = 8 := by
  rw [card_point_eq _ (by decide +kernel)]; decide +kernel
theorem card_E37a1_7 : Nat.card (E37a1.map (Int.castRingHom (ZMod 7))).toAffine.Point = 9 := by
  rw [card_point_eq _ (by decide +kernel)]; decide +kernel
theorem card_E11a1_2 : Nat.card (E11a1.map (Int.castRingHom (ZMod 2))).toAffine.Point = 5 := by
  rw [card_point_eq _ (by decide +kernel)]; decide +kernel
theorem card_E11a1_3 : Nat.card (E11a1.map (Int.castRingHom (ZMod 3))).toAffine.Point = 5 := by
  rw [card_point_eq _ (by decide +kernel)]; decide +kernel
theorem card_E11a1_5 : Nat.card (E11a1.map (Int.castRingHom (ZMod 5))).toAffine.Point = 5 := by
  rw [card_point_eq _ (by decide +kernel)]; decide +kernel
theorem card_E11a1_7 : Nat.card (E11a1.map (Int.castRingHom (ZMod 7))).toAffine.Point = 10 := by
  rw [card_point_eq _ (by decide +kernel)]; decide +kernel

/-- **37a1 at good primes**: `a₂ = -2, a₃ = -3, a₅ = -2, a₇ = -1`. -/
theorem LFunction_37a1 :
    (E37a1.map (Int.castRingHom ℚ)).LFunction 2 = -2 ∧
    (E37a1.map (Int.castRingHom ℚ)).LFunction 3 = -3 ∧
    (E37a1.map (Int.castRingHom ℚ)).LFunction 5 = -2 ∧
    (E37a1.map (Int.castRingHom ℚ)).LFunction 7 = -1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [LFunction_prime_of_good _ 2 (by rw [E37a1_Δ]; decide), card_E37a1_2]; norm_num
  · rw [LFunction_prime_of_good _ 3 (by rw [E37a1_Δ]; decide), card_E37a1_3]; norm_num
  · rw [LFunction_prime_of_good _ 5 (by rw [E37a1_Δ]; decide), card_E37a1_5]; norm_num
  · rw [LFunction_prime_of_good _ 7 (by rw [E37a1_Δ]; decide), card_E37a1_7]; norm_num

/-- **11a1 at good primes**: `a₂ = -2, a₃ = -1, a₅ = 1, a₇ = -2`. -/
theorem LFunction_11a1 :
    (E11a1.map (Int.castRingHom ℚ)).LFunction 2 = -2 ∧
    (E11a1.map (Int.castRingHom ℚ)).LFunction 3 = -1 ∧
    (E11a1.map (Int.castRingHom ℚ)).LFunction 5 = 1 ∧
    (E11a1.map (Int.castRingHom ℚ)).LFunction 7 = -2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [LFunction_prime_of_good _ 2 (by rw [E11a1_Δ]; decide), card_E11a1_2]; norm_num
  · rw [LFunction_prime_of_good _ 3 (by rw [E11a1_Δ]; decide), card_E11a1_3]; norm_num
  · rw [LFunction_prime_of_good _ 5 (by rw [E11a1_Δ]; decide), card_E11a1_5]; norm_num
  · rw [LFunction_prime_of_good _ 7 (by rw [E11a1_Δ]; decide), card_E11a1_7]; norm_num

instance decSlopeRoot {p : ℕ} (W : WeierstrassCurve (ZMod p)) (T : ZMod p) :
    Decidable (SlopeRoot W T) := by unfold SlopeRoot; infer_instance

/-- **11a1 at the bad prime 11** (split multiplicative): `a₁₁ = 1`. -/
theorem LFunction_11a1_bad : (E11a1.map (Int.castRingHom ℚ)).LFunction 11 = 1 := by
  classical
  have hs : ∃ T : ZMod 11, SlopeRoot (E11a1.map (Int.castRingHom (ZMod 11))) T := by
    decide +kernel
  have h := LFunction_prime E11a1 11 (by rw [E11a1_Δ]; decide +kernel)
  rw [h, ite_eq_right (not_not.mpr (by rw [E11a1_Δ]; decide +kernel)),
    ite_eq_right (by decide +kernel), ite_eq_left hs]

/-- **37a1 at the bad prime 37** (nonsplit multiplicative): `a₃₇ = -1`. -/
theorem LFunction_37a1_bad : (E37a1.map (Int.castRingHom ℚ)).LFunction 37 = -1 := by
  classical
  have hs : ¬ ∃ T : ZMod 37, SlopeRoot (E37a1.map (Int.castRingHom (ZMod 37))) T := by
    decide +kernel
  have h := LFunction_prime E37a1 37 (by rw [E37a1_Δ]; decide +kernel)
  rw [h, ite_eq_right (not_not.mpr (by rw [E37a1_Δ]; decide +kernel)),
    ite_eq_right (by decide +kernel), ite_eq_right hs]

/-- **The curve `y² + y = x³` at the bad prime 3** (additive): `a₃ = 0`. -/
theorem LFunction_additive :
    ((⟨0, 0, 1, 0, 0⟩ : WeierstrassCurve ℤ).map (Int.castRingHom ℚ)).LFunction 3 = 0 := by
  classical
  rw [LFunction_prime _ 3 (by decide +kernel), ite_eq_right (not_not.mpr (by decide +kernel)),
    ite_eq_left (by decide +kernel)]

/-! ### Negative test: a wrong definition is caught -/

/-- A **wrong** local trace that forgets the `+ 1`: `p - #W(𝔽_p)`, where the count includes the
point at infinity. -/
noncomputable def wrongTrace (W : WeierstrassCurve ℤ) (p : ℕ) : ℤ :=
  (p : ℤ) - Nat.card (W.map (Int.castRingHom (ZMod p))).toAffine.Point

/-- **Negative test**: on 37a1 at 2 the wrong trace gives `-3`, which is neither the known value `-2`
nor the coefficient of Mathlib's `L`-function. -/
theorem wrongTrace_37a1 : wrongTrace E37a1 2 = -3 ∧ wrongTrace E37a1 2 ≠ -2 ∧
    wrongTrace E37a1 2 ≠ (E37a1.map (Int.castRingHom ℚ)).LFunction 2 := by
  have h : wrongTrace E37a1 2 = -3 := by rw [wrongTrace, card_E37a1_2]; norm_num
  exact ⟨h, by rw [h]; norm_num, by rw [h, LFunction_37a1.1]; norm_num⟩

end BSDValues

#print axioms BSDValues.LFunction_prime_of_good
#print axioms BSDValues.LFunction_prime
#print axioms BSDValues.LFunction_37a1
#print axioms BSDValues.LFunction_11a1
#print axioms BSDValues.LFunction_11a1_bad
#print axioms BSDValues.LFunction_37a1_bad
#print axioms BSDValues.LFunction_additive
#print axioms BSDValues.wrongTrace_37a1
