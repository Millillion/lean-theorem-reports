import Challenge

/-! Tests of the statement of `weakBSD` (the statement only; nothing here uses OpenAI's proof). -/

open HasseWeil WeierstrassCurve WeierstrassCurve.Affine.NumberField Filter Topology

namespace Method2

/-! ## 1. The hypothesis can be met -/

/-- The curve `y² + y = x³ - x`, called 37a1. -/
def E37 : WeierstrassCurve ℚ := ⟨0, 0, 1, -1, 0⟩

theorem E37_Δ : E37.Δ = 37 := by
  simp [E37, WeierstrassCurve.Δ, b₂, b₄, b₆, b₈]; norm_num

instance : E37.IsElliptic := ⟨by rw [E37_Δ]; norm_num⟩

/-! ## 2. "There exists a continuation" is not a loophole: they all have the same order at 1 -/

theorem order_unique {E : WeierstrassCurve ℚ} {L₁ L₂ : ℂ → ℂ}
    (h₁ : HasMeromorphicContinuation E L₁) (h₂ : HasMeromorphicContinuation E L₂) :
    meromorphicOrderAt L₁ 1 = meromorphicOrderAt L₂ 1 := by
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
  apply meromorphicOrderAt_congr
  filter_upwards [h1] with s hs
  simpa [sub_eq_zero] using hs

/-! ## 3. It is Clay's sentence: `L(E,s) = c(s-1)^r + higher order terms`, `c ≠ 0`, `r` the rank -/

/-- `L` has the shape `(s-1)^r · g(s)` near 1, with `g` analytic at 1 and `g(1) ≠ 0`. -/
def ClayForm (L : ℂ → ℂ) (r : ℕ) : Prop :=
  ∃ g : ℂ → ℂ, AnalyticAt ℂ g 1 ∧ g 1 ≠ 0 ∧ ∀ᶠ s in 𝓝[≠] (1 : ℂ), L s = (s - 1) ^ r * g s

theorem clayForm_iff {L : ℂ → ℂ} (hL : Meromorphic L) (r : ℕ) :
    ClayForm L r ↔ meromorphicOrderAt L 1 = r := by
  have := meromorphicOrderAt_eq_int_iff (n := (r : ℤ)) (hL 1)
  rw [show ((r : ℕ) : WithTop ℤ) = ((r : ℤ) : WithTop ℤ) from rfl, this]
  simp [ClayForm]

theorem weakBSD_iff_clay (E : Affine ℚ) :
    WeakBSD E ↔ (∃ L, HasMeromorphicContinuation E L) ∧
      ∀ L, HasMeromorphicContinuation E L → ClayForm L (Module.finrank ℤ E.Point) := by
  constructor
  · rintro ⟨L, hL, ho⟩
    exact ⟨⟨L, hL⟩, fun M hM => (clayForm_iff hM.1 _).2 ((order_unique hM hL).trans ho)⟩
  · rintro ⟨⟨L, hL⟩, h⟩
    exact ⟨L, hL, (clayForm_iff hL.1 _).1 (h L hL)⟩

/-! ## 4. `finrank ℤ E(ℚ)` is Clay's rank: the `r` in `E(ℚ) ≅ ℤ^r ⊕ (finite group)` -/

theorem rank_is_clay_rank (E : Affine ℚ) (r : ℕ) (T : Type) [AddCommGroup T] [Finite T]
    (e : E.Point ≃+ (Fin r → ℤ) × T) : Module.finrank ℤ E.Point = r := by
  rw [e.toIntLinearEquiv.finrank_eq]
  have hN : LinearMap.ker (LinearMap.fst ℤ (Fin r → ℤ) T) ≤ Submodule.torsion ℤ _ := by
    rintro ⟨x, t⟩ hx
    obtain rfl : x = 0 := by simpa using hx
    refine ⟨⟨addOrderOf t, mem_nonZeroDivisors_of_ne_zero (by
      exact_mod_cast (addOrderOf_pos t).ne')⟩, ?_⟩
    ext <;> simp [Submonoid.smul_def, addOrderOf_nsmul_eq_zero]
  have h1 := rank_quotient_eq_of_le_torsion hN
  have h2 := (LinearMap.quotKerEquivOfSurjective (LinearMap.fst ℤ (Fin r → ℤ) T)
    Prod.fst_surjective).finrank_eq
  rw [Module.finrank, ← h1, ← Module.finrank, h2]
  simp

/-- A finitely generated abelian group is finite exactly when its rank is 0. -/
theorem finrank_eq_zero_iff_finite (A : Type*) [AddCommGroup A] [Module.Finite ℤ A] :
    Module.finrank ℤ A = 0 ↔ Finite A := by
  rw [Module.finrank_eq_zero_iff_isTorsion]
  constructor
  · exact fun h => Module.finite_of_fg_torsion A h
  · intro _ x
    refine ⟨⟨addOrderOf x, mem_nonZeroDivisors_of_ne_zero (by
      exact_mod_cast (addOrderOf_pos x).ne')⟩, ?_⟩
    simp [Submonoid.smul_def, addOrderOf_nsmul_eq_zero]

/-- Clay: "In particular this conjecture asserts that `L(E,1) = 0` exactly when `E(ℚ)` is infinite."
`Module.Finite` is Mordell's theorem of 1922. -/
theorem zero_iff_infinite (E : Affine ℚ) [Module.Finite ℤ E.Point] (h : WeakBSD E) (L : ℂ → ℂ)
    (hL : HasMeromorphicContinuation E L) (ha : AnalyticAt ℂ L 1) :
    L 1 = 0 ↔ Infinite E.Point := by
  obtain ⟨M, hM, ho⟩ := h
  have h1 : meromorphicOrderAt L 1 = Module.finrank ℤ E.Point := (order_unique hL hM).trans ho
  obtain ⟨g, hg, hg0, he⟩ := (clayForm_iff hL.1 _).2 h1
  have he' : ∀ᶠ s in 𝓝 (1 : ℂ), L s = (s - 1) ^ Module.finrank ℤ E.Point * g s :=
    (ha.frequently_eq_iff_eventually_eq (by fun_prop)).1 he.frequently
  have hz : L 1 = 0 ↔ Module.finrank ℤ E.Point ≠ 0 := by
    rw [he'.self_of_nhds]
    by_cases hr : Module.finrank ℤ E.Point = 0 <;> simp [hr, hg0]
  rw [hz, Ne, finrank_eq_zero_iff_finite, not_finite_iff_infinite]

/-! ## 5. Clay leaves out the Euler factors at 2 and the bad primes. That can't change the order:
every factor, good or bad, is nonzero at `s = 1`, where `T = 1/q`. -/

theorem finite_points {k : Type*} [Field k] [Finite k] (W : Affine k) : Finite W.Point := by
  let f : W.Point → Option (k × k)
    | .zero => none
    | .some x y _ => some (x, y)
  refine Finite.of_injective f ?_
  rintro (_ | ⟨x, y, h⟩) (_ | ⟨x', y', h'⟩) e <;> simp_all [f]

open Polynomial in
theorem local_factor_ne_zero (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    [Finite (IsLocalRing.ResidueField R)] {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (W : WeierstrassCurve K) :
    aeval ((Nat.card (IsLocalRing.ResidueField R) : ℂ)⁻¹) (W.localPolynomial R) ≠ 0 := by
  set q := Nat.card (IsLocalRing.ResidueField R) with hq
  have hq1 : 1 < q := Finite.one_lt_card
  have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast (by lia : q ≠ 0)
  have hqm : (q : ℂ) - 1 ≠ 0 := by
    rw [sub_ne_zero]; exact_mod_cast hq1.ne'
  have hqp : (q : ℂ) + 1 ≠ 0 := by exact_mod_cast (by lia : q + 1 ≠ 0)
  have := finite_points ((W.minimal R).reduction R).toAffine
  have hN : (Nat.card ((W.minimal R).reduction R).toAffine.Point : ℂ) ≠ 0 := by
    have : Nonempty ((W.minimal R).reduction R).toAffine.Point := ⟨.zero⟩
    exact_mod_cast Nat.card_pos.ne'
  simp only [WeierstrassCurve.localPolynomial, ← hq]
  split_ifs
  · -- good reduction: the factor at `s = 1` is `#E(𝔽_q) / q`
    have : aeval ((q : ℂ)⁻¹) (1 - C ((q : ℤ) + 1 -
        Nat.card ((W.minimal R).reduction R).toAffine.Point) * X + C (q : ℤ) * X ^ 2 : ℤ[X]) =
        Nat.card ((W.minimal R).reduction R).toAffine.Point / q := by
      simp only [map_add, map_sub, map_mul, map_one, map_pow, aeval_X, aeval_C,
        algebraMap_int_eq, Int.coe_castRingHom]
      push_cast
      field_simp
      ring
    rw [this]
    exact div_ne_zero hN hq0
  · -- split multiplicative: `1 - 1/q`
    have : aeval ((q : ℂ)⁻¹) (1 - X : ℤ[X]) = ((q : ℂ) - 1) / q := by
      simp only [map_sub, map_one, aeval_X]; field_simp
    rw [this]; exact div_ne_zero hqm hq0
  · -- nonsplit multiplicative: `1 + 1/q`
    have : aeval ((q : ℂ)⁻¹) (1 + X : ℤ[X]) = ((q : ℂ) + 1) / q := by
      simp only [map_add, map_one, aeval_X]; field_simp
    rw [this]; exact div_ne_zero hqp hq0
  · -- additive: `1`
    simp

/-- Multiplying `L` by any function that is analytic and nonzero at 1 keeps its order there. -/
theorem order_unchanged {L f : ℂ → ℂ} (hL : MeromorphicAt L 1) (hf : AnalyticAt ℂ f 1)
    (h : f 1 ≠ 0) : meromorphicOrderAt (f * L) 1 = meromorphicOrderAt L 1 := by
  rw [meromorphicOrderAt_mul hf.meromorphicAt hL, hf.meromorphicOrderAt_eq,
    hf.analyticOrderAt_eq_zero.2 h]
  simp

/-! ## 6. Wrong versions are caught -/

/-- Wrong version 1 forgets to say that `L` is the L-series of `E`. It is provable for every curve in
a few lines, so it says nothing. -/
theorem wrong1_is_trivial (E : Affine ℚ) :
    ∃ L : ℂ → ℂ, Meromorphic L ∧ meromorphicOrderAt L 1 = Module.finrank ℤ E.Point := by
  refine ⟨fun s => (s - 1) ^ Module.finrank ℤ E.Point, fun z => by fun_prop, ?_⟩
  refine (clayForm_iff (fun z => by fun_prop) _).1 ⟨1, analyticAt_const, one_ne_zero, ?_⟩
  simp

/-- Wrong version 2 says "rank + 1". It would make `L(E,1) = 0` for every elliptic curve, which is
false: `L(E,1) = 0.2538…` for the curve 11a1. -/
theorem wrong2_kills_every_L_value
    (h : ∀ (E : Affine ℚ) [E.IsElliptic], ∃ L, HasMeromorphicContinuation E L ∧
      meromorphicOrderAt L 1 = (Module.finrank ℤ E.Point + 1 : ℕ))
    (E : Affine ℚ) [E.IsElliptic] (L : ℂ → ℂ) (hL : HasMeromorphicContinuation E L)
    (ha : AnalyticAt ℂ L 1) : L 1 = 0 := by
  obtain ⟨M, hM, ho⟩ := h E
  have h1 := (order_unique hL hM).trans ho
  by_contra h0
  rw [ha.meromorphicOrderAt_eq, ha.analyticOrderAt_eq_zero.2 h0] at h1
  have h2 : ((0 : ℕ) : WithTop ℤ) = ((Module.finrank ℤ E.Point + 1 : ℕ) : WithTop ℤ) := by
    simpa using h1
  exact absurd (Nat.cast_injective h2) (by lia)

end Method2

#print axioms Method2.order_unique
#print axioms Method2.weakBSD_iff_clay
#print axioms Method2.rank_is_clay_rank
#print axioms Method2.zero_iff_infinite
#print axioms Method2.local_factor_ne_zero
#print axioms Method2.order_unchanged
#print axioms Method2.wrong1_is_trivial
#print axioms Method2.wrong2_kills_every_L_value
