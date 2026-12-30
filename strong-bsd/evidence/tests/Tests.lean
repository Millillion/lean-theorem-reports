import FCStrongBSD

/-! Tests of the statement of `strongBSD` (the statement only; nothing here uses OpenAI's proof). -/

open HasseWeil WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.NumberField Filter Topology
open scoped Nat

namespace Method2

/-! ## 1. A real curve meets the hypothesis -/

/-- The curve `y² + y = x³ - x`, called 37a1. `Module.Finite` holds for every curve by Mordell's theorem. -/
def E37 : WeierstrassCurve ℚ := ⟨0, 0, 1, -1, 0⟩

theorem E37_Δ : E37.Δ = 37 := by
  simp [E37, WeierstrassCurve.Δ, b₂, b₄, b₆, b₈]; norm_num

instance : E37.IsElliptic := ⟨by rw [E37_Δ]; norm_num⟩

/-! ## 2. "There exists a continuation" is not a loophole: they all agree near 1 -/

theorem eventually_eq {E : WeierstrassCurve ℚ} {L₁ L₂ : ℂ → ℂ}
    (h₁ : HasMeromorphicContinuation E L₁) (h₂ : HasMeromorphicContinuation E L₂) :
    L₁ =ᶠ[𝓝[≠] 1] L₂ := by
  have hmer : MeromorphicOn (L₁ - L₂) Set.univ := fun z _ => (h₁.1 z).sub (h₂.1 z)
  have hopen : IsOpen {s : ℂ | 3 / 2 < s.re} := isOpen_lt continuous_const Complex.continuous_re
  have h2 : meromorphicOrderAt (L₁ - L₂) 2 = ⊤ := by
    rw [meromorphicOrderAt_eq_top_iff]
    have hmem : {s : ℂ | 3 / 2 < s.re} ∈ 𝓝[≠] (2 : ℂ) :=
      mem_nhdsWithin_of_mem_nhds (hopen.mem_nhds (by norm_num))
    filter_upwards [hmem] with s hs
    simp [h₁.2 s hs, h₂.2 s hs]
  have h1 : meromorphicOrderAt (L₁ - L₂) 1 = ⊤ :=
    hmer.meromorphicOrderAt_eq_top_of_isPreconnected isPreconnected_univ
      (Set.mem_univ 2) (Set.mem_univ 1) h2
  rw [meromorphicOrderAt_eq_top_iff] at h1
  filter_upwards [h1] with s hs
  simpa [sub_eq_zero] using hs

theorem order_unique {E : WeierstrassCurve ℚ} {L₁ L₂ : ℂ → ℂ}
    (h₁ : HasMeromorphicContinuation E L₁) (h₂ : HasMeromorphicContinuation E L₂) :
    meromorphicOrderAt L₁ 1 = meromorphicOrderAt L₂ 1 :=
  meromorphicOrderAt_congr (eventually_eq h₁ h₂)

theorem coeff_unique {E : WeierstrassCurve ℚ} {L₁ L₂ : ℂ → ℂ}
    (h₁ : HasMeromorphicContinuation E L₁) (h₂ : HasMeromorphicContinuation E L₂) :
    meromorphicTrailingCoeffAt L₁ 1 = meromorphicTrailingCoeffAt L₂ 1 :=
  meromorphicTrailingCoeffAt_congr_nhdsNE (eventually_eq h₁ h₂)

/-! ## 3. It is Clay's sentence: `L(E,s) ~ c (s-1)^r` with `c ≠ 0` -/

/-- `L(s) ~ c (s-1)^r` as `s → 1`, with `c ≠ 0`. -/
def ClayForm (L : ℂ → ℂ) (r : ℕ) (c : ℝ) : Prop :=
  c ≠ 0 ∧ Tendsto (fun s => ((s - 1) ^ r)⁻¹ * L s) (𝓝[≠] 1) (𝓝 (c : ℂ))

theorem clayForm_iff {L : ℂ → ℂ} (hL : MeromorphicAt L 1) (r : ℕ) (c : ℝ) :
    ClayForm L r c ↔ meromorphicOrderAt L 1 = r ∧ meromorphicTrailingCoeffAt L 1 = c := by
  have hp : MeromorphicAt (fun s : ℂ => ((s - 1) ^ r)⁻¹) 1 := by fun_prop
  have key : meromorphicOrderAt L 1 = r →
      Tendsto (fun s => ((s - 1) ^ r)⁻¹ * L s) (𝓝[≠] 1) (𝓝 (meromorphicTrailingCoeffAt L 1)) := by
    intro ho
    have := hL.tendsto_nhds_meromorphicTrailingCoeffAt
    rw [ho] at this
    rw [show ((r : ℕ) : WithTop ℤ) = ((r : ℤ) : WithTop ℤ) from rfl, WithTop.untop₀_coe] at this
    refine this.congr fun s => ?_
    rw [Pi.smul_apply', Pi.pow_apply, zpow_neg, zpow_natCast, smul_eq_mul]
  constructor
  · rintro ⟨hc, ht⟩
    have h0 : meromorphicOrderAt (fun s => ((s - 1) ^ r)⁻¹ * L s) 1 = 0 :=
      (tendsto_ne_zero_iff_meromorphicOrderAt_eq_zero (hp.mul hL)).1 ⟨c, by exact_mod_cast hc, ht⟩
    have h1 : meromorphicOrderAt (fun s : ℂ => (s - 1) ^ r) 1 = r := by
      have := (meromorphicOrderAt_eq_int_iff (f := fun s : ℂ => (s - 1) ^ r) (x := 1) (n := (r : ℤ))
        (by fun_prop)).2 ⟨1, analyticAt_const, one_ne_zero, by simp⟩
      simpa using this
    have hpq : MeromorphicAt (fun s : ℂ => (s - 1) ^ r) 1 := by fun_prop
    have ho : meromorphicOrderAt L 1 = r := by
      have h2 := meromorphicOrderAt_mul hpq (hp.mul hL)
      rw [h1, show meromorphicOrderAt ((fun s => ((s - 1) ^ r)⁻¹) * L) 1 = 0 from h0, add_zero] at h2
      rw [← h2]
      apply meromorphicOrderAt_congr
      filter_upwards [self_mem_nhdsWithin] with s hs
      have : (s - 1) ^ r ≠ 0 := pow_ne_zero _ (sub_ne_zero.2 hs)
      simp [this]
    exact ⟨ho, tendsto_nhds_unique (key ho) ht⟩
  · rintro ⟨ho, hc⟩
    refine ⟨?_, hc ▸ key ho⟩
    have := hL.meromorphicTrailingCoeffAt_ne_zero (by rw [ho]; exact WithTop.coe_ne_top)
    rw [hc] at this
    exact_mod_cast this

theorem strongBSD_iff_clay (E : Affine ℚ) [E.IsElliptic] [Module.Finite ℤ E.Point] :
    StrongBSD E ↔ (∃ L, HasMeromorphicContinuation E L) ∧ Finite E.tateShafarevich ∧
      ∀ L, HasMeromorphicContinuation E L →
        ClayForm L (Module.finrank ℤ E.Point) (bsdQuotient E) := by
  constructor
  · rintro ⟨L, hL, ho, hs, hc⟩
    exact ⟨⟨L, hL⟩, hs, fun M hM => (clayForm_iff (hM.1 1) _ _).2
      ⟨(order_unique hM hL).trans ho, (coeff_unique hM hL).trans hc⟩⟩
  · rintro ⟨⟨L, hL⟩, hs, h⟩
    obtain ⟨ho, hc⟩ := (clayForm_iff (hL.1 1) _ _).1 (h L hL)
    exact ⟨L, hL, ho, hs, hc⟩

/-- Strong BSD contains Weak BSD. -/
theorem strong_implies_weak (E : Affine ℚ) [E.IsElliptic] [Module.Finite ℤ E.Point]
    (h : StrongBSD E) : ∃ L, HasMeromorphicContinuation E L ∧
      meromorphicOrderAt L 1 = Module.finrank ℤ E.Point :=
  let ⟨L, hL, ho, _⟩ := h; ⟨L, hL, ho⟩

/-! ## 4. The leading coefficient is `L⁽ʳ⁾(1) / r!` -/

theorem coeff_eq_deriv {L : ℂ → ℂ} (ha : AnalyticAt ℂ L 1) {r : ℕ}
    (ho : meromorphicOrderAt L 1 = r) :
    meromorphicTrailingCoeffAt L 1 = iteratedDeriv r L 1 / r ! := by
  obtain ⟨g, hg, hg0, he⟩ := (meromorphicOrderAt_eq_int_iff (n := (r : ℤ)) ha.meromorphicAt).1
    (by simpa using ho)
  have he' : L =ᶠ[𝓝 1] fun s => (s - 1) ^ r * g s := by
    refine (ha.frequently_eq_iff_eventually_eq (by fun_prop)).1 ?_
    exact (he.mono fun s hs => by simpa using hs).frequently
  rw [hg.meromorphicTrailingCoeffAt_of_ne_zero_of_eq_nhdsNE hg0 he, he'.iteratedDeriv_eq]
  have hz (i : ℕ) : iteratedDeriv i (fun s : ℂ => (s - 1) ^ r) 1 = if i = r then (r ! : ℂ) else 0 := by
    have h := congrFun (iteratedDeriv_comp_sub_const (𝕜 := ℂ) (n := i) (f := fun s : ℂ => s ^ r) (s := 1)) 1
    simp only [sub_self] at h
    rw [h, iteratedDeriv_fun_pow_zero]; split_ifs <;> simp
  have hm := iteratedDeriv_mul (n := r) (x := (1 : ℂ)) (f := fun s : ℂ => (s - 1) ^ r) (g := g)
    (by fun_prop) hg.contDiffAt
  rw [show (fun s => (s - 1) ^ r * g s) = (fun s : ℂ => (s - 1) ^ r) * g from rfl, hm,
    Finset.sum_eq_single_of_mem r (by simp) (fun i _ hi => by simp [hz, hi]), hz]
  have hf : (r ! : ℂ) ≠ 0 := by exact_mod_cast r.factorial_ne_zero
  simp [hf]

/-! ## 5. Over ℚ the formula is `Ω · Reg · #Ш · ∏ cₚ / #E(ℚ)ₜₒᵣₛ²` -/

theorem period_over_Q (E : Affine ℚ) :
    WeierstrassCurve.period E = (|(E.Δ : ℝ)| / (minimalDiscriminant E).absNorm) ^ (1 / 12 : ℝ) *
      (E.map (algebraMap ℚ ℝ)).realPeriod := by
  unfold WeierstrassCurve.period
  rw [Fintype.prod_unique, dite_eq_left (by
    rw [Subsingleton.elim default Rat.infinitePlace]; exact Rat.isReal_infinitePlace)]
  congr 3
  · simp
  · exact Subsingleton.elim _ _

theorem bsdQuotient_over_Q (E : Affine ℚ) [E.IsElliptic] [Module.Finite ℤ E.Point] :
    bsdQuotient E = WeierstrassCurve.period E * Point.regulator E * Nat.card E.tateShafarevich *
      E.toProjective.tamagawaProduct / (Nat.card (AddCommGroup.torsion E.Point) : ℝ) ^ 2 := by
  simp [bsdQuotient]

/-- If any factor of the formula had come out as 0, for example because an integral or a limit doesn't
exist, Strong BSD would be false for that curve. So no factor can be empty unnoticed. -/
theorem no_factor_is_zero (E : Affine ℚ) [E.IsElliptic] [Module.Finite ℤ E.Point] (h : StrongBSD E) :
    WeierstrassCurve.period E ≠ 0 ∧ Point.regulator E ≠ 0 ∧ Nat.card E.tateShafarevich ≠ 0 ∧
      E.toProjective.tamagawaProduct ≠ 0 ∧ Nat.card (AddCommGroup.torsion E.Point) ≠ 0 := by
  obtain ⟨L, hL, ho, -, hc⟩ := h
  have h0 := (hL.1 1).meromorphicTrailingCoeffAt_ne_zero (by rw [ho]; exact WithTop.coe_ne_top)
  rw [hc, bsdQuotient_over_Q] at h0
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> · intro h1; simp [h1] at h0

/-! ## 6. The factor `|Δ|^(1/12)` makes the period independent of the chosen equation -/

theorem eval_Ψ (W : WeierstrassCurve ℝ) (x : ℝ) :
    W.Ψ₂Sq.eval x = 4 * x ^ 3 + W.b₂ * x ^ 2 + 2 * W.b₄ * x + W.b₆ := by
  simp [WeierstrassCurve.Ψ₂Sq]

theorem realPeriod_smul (C : VariableChange ℝ) (W : WeierstrassCurve ℝ) :
    (C • W).realPeriod = |(C.u : ℝ)| * W.realPeriod := by
  have hu : (C.u : ℝ) ≠ 0 := C.u.ne_zero
  have hu' : 0 < |(C.u : ℝ)| := abs_pos.2 hu
  have h (x : ℝ) : (C • W).realPeriodIntegrand x =
      |(C.u : ℝ)| ^ 3 * W.realPeriodIntegrand ((C.u : ℝ) ^ 2 * x + C.r) := by
    unfold realPeriodIntegrand
    have : W.Ψ₂Sq.eval ((C.u : ℝ) ^ 2 * x + C.r) =
        (|(C.u : ℝ)| ^ 3) ^ 2 * (C • W).Ψ₂Sq.eval x := by
      rw [← pow_mul, mul_comm 3 2, pow_mul, sq_abs, eval_Ψ, eval_Ψ, variableChange_b₂,
        variableChange_b₄, variableChange_b₆, Units.val_inv_eq_inv_val]
      field_simp
      ring
    rw [this, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
    field_simp
  unfold realPeriod
  simp_rw [h]
  rw [MeasureTheory.integral_const_mul]
  have h2 : ∫ x : ℝ, W.realPeriodIntegrand ((C.u : ℝ) ^ 2 * x + C.r) =
      ((C.u : ℝ) ^ 2)⁻¹ * ∫ x, W.realPeriodIntegrand x := by
    have h3 := MeasureTheory.Measure.integral_comp_mul_left
      (fun x => W.realPeriodIntegrand (x + C.r)) ((C.u : ℝ) ^ 2)
    rw [h3, MeasureTheory.integral_add_right_eq_self (fun x => W.realPeriodIntegrand x)]
    simp [abs_of_pos (show (0 : ℝ) < (C.u : ℝ) ^ 2 by positivity)]
  rw [h2, ← sq_abs (C.u : ℝ)]
  field_simp

theorem period_invariant (C : VariableChange ℝ) (W : WeierstrassCurve ℝ) :
    |(C • W).Δ| ^ (1 / 12 : ℝ) * (C • W).realPeriod = |W.Δ| ^ (1 / 12 : ℝ) * W.realPeriod := by
  have hu' : 0 < |(C.u : ℝ)| := abs_pos.2 C.u.ne_zero
  rw [realPeriod_smul, variableChange_Δ, Units.val_inv_eq_inv_val, abs_mul, abs_pow, abs_inv,
    Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
  norm_num
  field_simp

/-! ## 7. Wrong versions are caught -/

/-- Wrong version 1 forgets to say that `L` is the L-series of `E`. It holds for any nonzero number in
place of the BSD formula, so it says nothing. -/
theorem wrong1_is_trivial (r : ℕ) (c : ℝ) (hc : c ≠ 0) :
    ∃ L : ℂ → ℂ, Meromorphic L ∧ meromorphicOrderAt L 1 = r ∧ meromorphicTrailingCoeffAt L 1 = c := by
  refine ⟨fun s => (s - 1) ^ r * c, fun z => by fun_prop, ?_⟩
  refine (clayForm_iff (by fun_prop) _ _).1 ⟨hc, tendsto_nhds_of_eventually_eq ?_⟩
  filter_upwards [self_mem_nhdsWithin] with s hs
  have : (s - 1) ^ r ≠ 0 := pow_ne_zero _ (sub_ne_zero.2 hs)
  field_simp

/-- Wrong version 2 forgets the `r!`. It contradicts the real statement for every curve of rank at
least 2 (389a1, for example). -/
theorem wrong2_contradicts {L : ℂ → ℂ} (ha : AnalyticAt ℂ L 1) {r : ℕ} (hr : 2 ≤ r)
    (ho : meromorphicOrderAt L 1 = r) : meromorphicTrailingCoeffAt L 1 ≠ iteratedDeriv r L 1 := by
  have h0 := ha.meromorphicAt.meromorphicTrailingCoeffAt_ne_zero (by rw [ho]; exact WithTop.coe_ne_top)
  have h1 := coeff_eq_deriv ha ho
  intro h
  rw [← h] at h1
  have hf : (r ! : ℂ) ≠ 0 := by exact_mod_cast r.factorial_ne_zero
  rw [eq_div_iff hf] at h1
  have h2 : (r ! : ℂ) = 1 := mul_left_cancel₀ h0 (by rw [h1, mul_one])
  have h3 : r ! = 1 := by exact_mod_cast h2
  have := Nat.self_le_factorial r
  lia

/-- Wrong version 3 uses any exponent other than 1/12 for the discriminant. The period would then
change with the equation chosen for the same curve. -/
theorem wrong3_depends_on_equation (e : ℝ) (he : e ≠ 1 / 12) (W : WeierstrassCurve ℝ) (hΔ : W.Δ ≠ 0)
    (hW : W.realPeriod ≠ 0) : ∃ C : VariableChange ℝ,
      |(C • W).Δ| ^ e * (C • W).realPeriod ≠ |W.Δ| ^ e * W.realPeriod := by
  refine ⟨⟨Units.mk0 2 two_ne_zero, 0, 0, 0⟩, fun h => he ?_⟩
  rw [realPeriod_smul, variableChange_Δ, Units.val_inv_eq_inv_val, abs_mul, abs_pow, abs_inv,
    Real.mul_rpow (by positivity) (by positivity), Units.val_mk0, abs_two] at h
  have h1 : ((2 : ℝ)⁻¹ ^ 12) ^ e * 2 = 1 := by
    have : |W.Δ| ^ e * W.realPeriod ≠ 0 :=
      mul_ne_zero (Real.rpow_pos_of_pos (abs_pos.2 hΔ) _).ne' hW
    apply mul_right_cancel₀ this
    linear_combination h
  have h2 := congrArg (Real.logb 2) h1
  rw [Real.logb_mul (by positivity) two_ne_zero, Real.logb_rpow_eq_mul_logb_of_pos (by positivity),
    Real.logb_pow, Real.logb_inv, Real.logb_self_eq_one one_lt_two, Real.logb_one] at h2
  push_cast at h2
  linarith

end Method2

#print axioms Method2.coeff_unique
#print axioms Method2.strongBSD_iff_clay
#print axioms Method2.strong_implies_weak
#print axioms Method2.coeff_eq_deriv
#print axioms Method2.period_over_Q
#print axioms Method2.bsdQuotient_over_Q
#print axioms Method2.no_factor_is_zero
#print axioms Method2.period_invariant
#print axioms Method2.wrong1_is_trivial
#print axioms Method2.wrong2_contradicts
#print axioms Method2.wrong3_depends_on_equation
