import FCStrongBSD

/-!
# Tests of the definition `WeierstrassCurve.Projective.tamagawaNumber`

`R` is a discrete valuation ring with fraction field `K`, and `W` is a Weierstrass equation over `R`.
These theorems check that the definition in `FCStrongBSD.lean` is the textbook index `[E(K) : E₀(K)]`.
They say nothing about the Birch and Swinnerton-Dyer conjecture itself.
-/

open WeierstrassCurve WeierstrassCurve.Projective IsLocalRing

namespace TamagawaTests

/-! ## Algebra over a field -/

section Field

variable {k : Type*} [Field k]

/-- The zero vector is never a nonsingular representative. -/
lemma not_nonsingular_of_eq_zero (V : Projective k) {p : Fin 3 → k} (hp : p = 0) :
    ¬ V.Nonsingular p := by
  subst hp
  rw [Projective.nonsingular_iff]
  simp

/-- Every point at infinity is nonsingular. -/
lemma nonsingular_of_Z_zero (V : Projective k) {p : Fin 3 → k} (hE : V.Equation p) (hz : p 2 = 0)
    (hp : p ≠ 0) : V.Nonsingular p := by
  have hx : p 0 = 0 := X_eq_zero_of_Z_eq_zero hE hz
  have hy : p 1 ≠ 0 := by
    intro hy
    apply hp
    funext i
    fin_cases i
    · exact hx
    · exact hy
    · exact hz
  refine (Projective.nonsingular_of_Z_eq_zero hz).mpr ⟨hE, Or.inr ?_⟩
  simp [hx, hy]

/-- The chord through a singular point `(x₂, y₂)` and another point meets the cubic again in
`(x₂, y₂)`: this is the affine computation. -/
lemma add_singular_affine {a₁ a₂ a₃ a₄ a₆ x₁ y₁ x₂ y₂ l : k}
    (h₁ : y₁ ^ 2 + a₁ * x₁ * y₁ + a₃ * y₁ = x₁ ^ 3 + a₂ * x₁ ^ 2 + a₄ * x₁ + a₆)
    (h₂ : y₂ ^ 2 + a₁ * x₂ * y₂ + a₃ * y₂ = x₂ ^ 3 + a₂ * x₂ ^ 2 + a₄ * x₂ + a₆)
    (hX : a₁ * y₂ - (3 * x₂ ^ 2 + 2 * a₂ * x₂ + a₄) = 0) (hY : 2 * y₂ + a₁ * x₂ + a₃ = 0)
    (hx : x₁ ≠ x₂) (hl : l * (x₁ - x₂) = y₁ - y₂) :
    l ^ 2 + a₁ * l - a₂ - x₁ - x₂ = x₂ := by
  obtain ⟨t, rfl⟩ : ∃ t, x₁ = x₂ + t := ⟨x₁ - x₂, by ring⟩
  have ht : t ≠ 0 := fun h => hx (by rw [h, add_zero])
  obtain rfl : y₁ = y₂ + l * t := by linear_combination -hl
  have : t ^ 2 * (l ^ 2 + a₁ * l - a₂ - (x₂ + t) - x₂ - x₂) = 0 := by
    linear_combination h₁ - h₂ - t * l * hY - t * hX
  have := (mul_eq_zero.mp this).resolve_left (pow_ne_zero 2 ht)
  linear_combination this

/-- Adding a nonsingular point to a singular point, by Mathlib's formulas, gives the singular
point back (up to a nonzero scalar). -/
lemma add_singular (V : Projective k) {p s : Fin 3 → k} (hp : V.Nonsingular p) (hs : V.Equation s)
    (hs' : ¬ V.Nonsingular s) (hsz : s 2 ≠ 0) : ∃ c : k, c ≠ 0 ∧ V.add p s = c • s := by
  classical
  by_cases hpz : p 2 = 0
  · exact ⟨p 1 ^ 2 * s 2, mul_ne_zero (pow_ne_zero 2 (Y_ne_zero_of_Z_eq_zero hp hpz)) hsz,
      add_of_Z_eq_zero_left hp.left hpz hsz⟩
  have e₁ := (Affine.equation_iff _ _).mp ((equation_of_Z_ne_zero hpz).mp hp.left)
  have e₂ := (Affine.equation_iff _ _).mp ((equation_of_Z_ne_zero hsz).mp hs)
  have hsing := (nonsingular_of_Z_ne_zero hsz).not.mp hs'
  rw [Affine.nonsingular_iff', not_and] at hsing
  have hsing := hsing ((equation_of_Z_ne_zero hsz).mp hs)
  push Not at hsing
  obtain ⟨hX, hY⟩ := hsing
  have hx : p 0 / p 2 ≠ s 0 / s 2 := by
    intro hx
    have hy : (p 1 / p 2 - s 1 / s 2) ^ 2 = 0 := by
      rw [hx] at e₁
      linear_combination e₁ - e₂ - (p 1 / p 2 - s 1 / s 2) * hY
    have hy : p 1 / p 2 = s 1 / s 2 := sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp hy)
    exact hs' <| (nonsingular_of_equiv <| equiv_of_X_eq_of_Y_eq hpz hsz
      ((X_eq_iff hpz hsz).mpr hx) ((Y_eq_iff hpz hsz).mpr hy)).mp hp
  have hx' : p 0 * s 2 ≠ s 0 * p 2 := (X_eq_iff hpz hsz).not.mpr hx
  refine ⟨V.addZ p s * (s 2)⁻¹,
    mul_ne_zero (isUnit_addZ_of_X_ne hp.left hs hx').ne_zero (inv_ne_zero hsz), ?_⟩
  rw [add_of_X_ne hp.left hs hpz hsz hx', mul_smul]
  congr 1
  have hl : (p 1 / p 2 - s 1 / s 2) / (p 0 / p 2 - s 0 / s 2) * (p 0 / p 2 - s 0 / s 2) =
      p 1 / p 2 - s 1 / s 2 := div_mul_cancel₀ _ (sub_ne_zero.mpr hx)
  have hadd := add_singular_affine e₁ e₂ hX hY hx hl
  have h0 : V.toAffine.addX (p 0 / p 2) (s 0 / s 2)
      (V.toAffine.slope (p 0 / p 2) (s 0 / s 2) (p 1 / p 2) (s 1 / s 2)) = s 0 / s 2 := by
    rw [Affine.slope_of_X_ne hx, Affine.addX]
    exact hadd
  have h1 : V.toAffine.addY (p 0 / p 2) (s 0 / s 2) (p 1 / p 2)
      (V.toAffine.slope (p 0 / p 2) (s 0 / s 2) (p 1 / p 2) (s 1 / s 2)) = s 1 / s 2 := by
    rw [Affine.addY, Affine.negAddY, h0, Affine.slope_of_X_ne hx, Affine.negY]
    linear_combination hl - hY
  rw [h0, h1, smul_fin3]
  congr 1
  · rw [div_eq_inv_mul]
  · congr 1
    · rw [div_eq_inv_mul]
    · rw [inv_mul_cancel₀ hsz]

end Field

variable {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
  {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]

/-! ## Primitive integral representatives -/

omit [IsDiscreteValuationRing R] in
/-- Over a valuation ring, every nonzero vector is a multiple of an integral vector with a
coordinate equal to one. -/
lemma exists_primitive [ValuationRing R] (p : Fin 3 → K) (hp : p ≠ 0) :
    ∃ (q : Fin 3 → R) (i : Fin 3) (c : K), c ≠ 0 ∧ q i = 1 ∧ p = c • (algebraMap R K ∘ q) := by
  obtain ⟨i, hi⟩ := Finite.exists_max fun j => ValuationRing.valuation R K (p j)
  have hpi : p i ≠ 0 := by
    intro h
    apply hp
    funext j
    have := hi j
    simp only [h, map_zero] at this
    simpa using this
  have hq : ∀ j, ∃ a : R, algebraMap R K a = p j / p i := by
    intro j
    rw [← ValuationRing.mem_integer_iff, Valuation.mem_integer_iff, map_div₀]
    exact div_le_one_of_le₀ (hi j) zero_le
  choose q hq using hq
  refine ⟨q, i, p i, hpi, ?_, ?_⟩
  · apply IsFractionRing.injective R K
    rw [hq, div_self hpi, map_one]
  · funext j
    simp only [Pi.smul_apply, Function.comp_apply, smul_eq_mul, hq]
    rw [mul_div_cancel₀ _ hpi]

/-- Every `K`-point has a primitive integral representative, which satisfies the equation. -/
lemma exists_rep (W : Projective R) (P : (W⁄K).Point) : ∃ q : Fin 3 → R,
    (∃ i, IsUnit (q i)) ∧ P.point = ⟦(algebraMap R K <| q ·)⟧ ∧ W.Equation q := by
  rcases P with @⟨⟨p⟩, hp⟩
  have hp : (W⁄K).Nonsingular p := hp
  obtain ⟨q, i, c, hc, hqi, rfl⟩ := exists_primitive (R := R) p
    fun h => not_nonsingular_of_eq_zero _ h hp
  refine ⟨q, ⟨i, hqi ▸ isUnit_one⟩, smul_eq _ (IsUnit.mk0 c hc), ?_⟩
  exact (W.map_equation (IsFractionRing.injective R K) q).mp
    ((equation_smul _ (IsUnit.mk0 c hc)).mp hp.left)

/-! ## Item 4: membership does not depend on the representative -/

/-- **Item 4, projective form.** If `q` is *any* primitive integral representative of `P`, then `P`
is in `nonsingularReduction` if and only if the reduction of `q` is nonsingular. -/
theorem mem_iff_of_primitive (W : Projective R) (P : (W⁄K).Point) (q : Fin 3 → R)
    (hq : ∃ i, IsUnit (q i)) (hP : P.point = ⟦(algebraMap R K <| q ·)⟧) :
    P ∈ W.nonsingularReduction K ↔
      (W.map <| residue R).Nonsingular (residue R <| q ·) := by
  refine ⟨fun ⟨q', h', hn⟩ => ?_, fun h => ⟨q, hP, h⟩⟩
  obtain ⟨u, hu⟩ := Quotient.exact (h'.symm.trans hP)
  have hu : ∀ j, (u : K) * algebraMap R K (q j) = algebraMap R K (q' j) := fun j => congrFun hu j
  obtain ⟨i, hi⟩ := hq
  obtain ⟨v, hv⟩ := hi
  have hinj := IsFractionRing.injective R K
  have hc : algebraMap R K (q' i * (↑v⁻¹ : R)) = u := by
    rw [map_mul, ← hu i, mul_assoc, ← map_mul, ← hv, Units.mul_inv, map_one, mul_one]
  have hq' : ∀ j, q' j = q' i * (↑v⁻¹ : R) * q j := fun j => hinj <| by
    rw [map_mul, hc, hu]
  have hred : (residue R <| q' ·) = residue R (q' i * (↑v⁻¹ : R)) • (residue R <| q ·) := by
    funext j
    rw [Pi.smul_apply, smul_eq_mul, ← map_mul, ← hq' j]
  have h0 : residue R (q' i * (↑v⁻¹ : R)) ≠ 0 := by
    intro h0
    rw [h0, zero_smul] at hred
    exact not_nonsingular_of_eq_zero _ hred hn
  rw [hred] at hn
  exact (Projective.nonsingular_smul _ (IsUnit.mk0 _ h0)).mp hn

omit [IsFractionRing R K] in
/-- **Item 4, point at infinity.** -/
theorem zero_mem (W : Projective R) : (0 : (W⁄K).Point) ∈ W.nonsingularReduction K := by
  refine ⟨![0, 1, 0], ?_, ?_⟩
  · have : (algebraMap R K <| (![0, 1, 0] : Fin 3 → R) ·) = ![0, 1, 0] := by
      funext i; fin_cases i <;> simp
    rw [this]
    rfl
  · have : (residue R <| (![0, 1, 0] : Fin 3 → R) ·) = ![0, 1, 0] := by
      funext i; fin_cases i <;> simp
    rw [this]
    exact Projective.nonsingular_zero

/-- **Item 4, affine form.** A point `(a, b)` with integral coordinates is in
`nonsingularReduction` if and only if `(ā, b̄)` is a nonsingular point of the reduced curve. -/
theorem mem_affine_iff (W : Projective R) (a b : R)
    (h : (W⁄K).toAffine.Nonsingular (algebraMap R K a) (algebraMap R K b)) :
    Point.fromAffine (W' := W⁄K) (.some _ _ h) ∈ W.nonsingularReduction K ↔
      (W.map <| residue R).toAffine.Nonsingular (residue R a) (residue R b) := by
  rw [mem_iff_of_primitive W _ ![a, b, 1] ⟨2, isUnit_one⟩, ← Projective.nonsingular_some]
  · have : (residue R <| (![a, b, 1] : Fin 3 → R) ·) = ![residue R a, residue R b, 1] := by
      funext i; fin_cases i <;> simp
    rw [this]
  · have : (algebraMap R K <| (![a, b, 1] : Fin 3 → R) ·) =
        ![algebraMap R K a, algebraMap R K b, 1] := by
      funext i; fin_cases i <;> simp
    rw [this]
    rfl

/-- **Item 4, complement.** The points *outside* `nonsingularReduction` are exactly the affine points
with integral coordinates which reduce to a singular point. In particular every point whose
coordinates are not both integral is in `nonsingularReduction`. -/
theorem notMem_iff (W : Projective R) (P : (W⁄K).Point) :
    P ∉ W.nonsingularReduction K ↔ ∃ (a b : R)
      (h : (W⁄K).toAffine.Nonsingular (algebraMap R K a) (algebraMap R K b)),
      P = Point.fromAffine (W' := W⁄K) (.some _ _ h) ∧
        ¬ (W.map <| residue R).toAffine.Nonsingular (residue R a) (residue R b) := by
  constructor
  · intro hP
    obtain ⟨s, ⟨i, hi⟩, hs, hE⟩ := exists_rep W P
    have hsing := (mem_iff_of_primitive W P s ⟨i, hi⟩ hs).not.mp hP
    have hz : residue R (s 2) ≠ 0 := fun hz => hsing <|
      nonsingular_of_Z_zero _ (hE.map (residue R)) hz
        fun h => (residue_ne_zero_iff_isUnit _).mpr hi (congrFun h i)
    obtain ⟨v, hv⟩ := (residue_ne_zero_iff_isUnit _).mp hz
    have hrep : (algebraMap R K <| s ·) = algebraMap R K (s 2) •
        ![algebraMap R K (s 0 * (↑v⁻¹ : R)), algebraMap R K (s 1 * (↑v⁻¹ : R)), 1] := by
      funext j
      have hj : ∀ j, s j = s 2 * (s j * (↑v⁻¹ : R)) := fun j => by
        rw [← hv, mul_left_comm, Units.mul_inv, mul_one]
      fin_cases j
      · exact (congrArg _ (hj 0)).trans (map_mul _ _ _)
      · exact (congrArg _ (hj 1)).trans (map_mul _ _ _)
      · exact (mul_one _).symm
    have hP' : P.point =
        ⟦![algebraMap R K (s 0 * (↑v⁻¹ : R)), algebraMap R K (s 1 * (↑v⁻¹ : R)), 1]⟧ := by
      rw [hs, hrep]
      exact smul_eq _ (hv ▸ v.isUnit.map (algebraMap R K))
    have h : (W⁄K).toAffine.Nonsingular (algebraMap R K (s 0 * (↑v⁻¹ : R)))
        (algebraMap R K (s 1 * (↑v⁻¹ : R))) := by
      rw [← nonsingularLift_some, ← hP']
      exact P.nonsingular
    have hPe : P = Point.fromAffine (W' := W⁄K) (.some _ _ h) := Point.ext hP'
    exact ⟨_, _, h, hPe, fun hn => hP <| hPe ▸ (mem_affine_iff W _ _ h).mpr hn⟩
  · rintro ⟨a, b, h, rfl, hn⟩
    exact (mem_affine_iff W a b h).not.mpr hn

/-! ## `nonsingularReduction` is a subgroup, and item 1 -/

/-- A point of `E₀(K)` plus a point outside `E₀(K)` is outside `E₀(K)`. -/
lemma add_notMem (W : Projective R) {P S : (W⁄K).Point} (hP : P ∈ W.nonsingularReduction K)
    (hS : S ∉ W.nonsingularReduction K) : P + S ∉ W.nonsingularReduction K := by
  obtain ⟨p, hp, hpn⟩ := hP
  obtain ⟨s, ⟨i, hi⟩, hs, hE⟩ := exists_rep W S
  have hsing := (mem_iff_of_primitive W S s ⟨i, hi⟩ hs).not.mp hS
  have hE' : (W.map <| residue R).Equation (residue R <| s ·) := hE.map (residue R)
  have hz : residue R (s 2) ≠ 0 := fun hz => hsing <| nonsingular_of_Z_zero _ hE' hz
    fun h => (residue_ne_zero_iff_isUnit _).mpr hi (congrFun h i)
  have hne : ¬ (algebraMap R K ∘ p) ≈ (algebraMap R K ∘ s) := fun h =>
    hS ⟨p, hs.trans (Quotient.sound h).symm, hpn⟩
  have hne' : ¬ (residue R ∘ p) ≈ (residue R ∘ s) := fun h =>
    hsing ((nonsingular_of_equiv h).mp hpn)
  obtain ⟨c, hc, hadd⟩ := add_singular (W.map <| residue R) hpn hE' hsing hz
  have hadd' : (residue R <| W.addXYZ p s ·) = c • (residue R <| s ·) := by
    rw [← hadd]
    exact ((add_of_not_equiv hne').trans (map_addXYZ (W' := W) (residue R) p s)).symm
  have hpt : (P + S).point = ⟦(algebraMap R K <| W.addXYZ p s ·)⟧ := by
    rw [Point.add_point, hp, hs]
    exact congrArg _ ((add_of_not_equiv hne).trans (map_addXYZ (W' := W) (algebraMap R K) p s))
  have hunit : IsUnit (W.addXYZ p s 2) := by
    rw [← residue_ne_zero_iff_isUnit]
    have := congrFun hadd' 2
    simp only [Pi.smul_apply, smul_eq_mul] at this
    rw [this]
    exact mul_ne_zero hc hz
  rw [mem_iff_of_primitive W _ _ ⟨2, hunit⟩ hpt, hadd',
    Projective.nonsingular_smul _ (IsUnit.mk0 c hc)]
  exact hsing

omit [IsFractionRing R K] in
lemma neg_mem (W : Projective R) {P : (W⁄K).Point} (hP : P ∈ W.nonsingularReduction K) :
    -P ∈ W.nonsingularReduction K := by
  obtain ⟨p, hp, hpn⟩ := hP
  refine ⟨W.neg p, ?_, ?_⟩
  · rw [Point.neg_point, hp]
    exact congrArg _ (Projective.map_neg (W' := W) (algebraMap R K) p)
  · have := nonsingular_neg hpn
    rwa [show (residue R <| W.neg p ·) = (W.map <| residue R).neg (residue R <| p ·) from
      (Projective.map_neg (W' := W) (residue R) p).symm]

lemma add_mem (W : Projective R) {P Q : (W⁄K).Point} (hP : P ∈ W.nonsingularReduction K)
    (hQ : Q ∈ W.nonsingularReduction K) : P + Q ∈ W.nonsingularReduction K := by
  by_contra h
  have := add_notMem W (neg_mem W hP) h
  rw [neg_add_cancel_left] at this
  exact this hQ

/-- `E₀(K)`, the subgroup of points with nonsingular reduction. -/
def E₀ (K : Type*) [Field K] [Algebra R K] [IsFractionRing R K] (W : Projective R) :
    AddSubgroup (W⁄K).Point where
  carrier := W.nonsingularReduction K
  zero_mem' := zero_mem W
  add_mem' := add_mem W
  neg_mem' := neg_mem W

/-- **Item 1.** If `nonsingularReduction` is the underlying set of a subgroup `H`, then the Tamagawa
number is the index of `H`. -/
theorem tamagawaNumber_eq_index (W : Projective R) (H : AddSubgroup (W⁄K).Point)
    (hH : (H : Set (W⁄K).Point) = W.nonsingularReduction K) : tamagawaNumber K W = H.index := by
  have hcoset : ∀ P : (W⁄K).Point, (P + ·) '' W.nonsingularReduction K =
      (QuotientAddGroup.mk ⁻¹' {(P : (W⁄K).Point ⧸ H)} : Set (W⁄K).Point) := by
    intro P
    ext Q
    rw [← hH, Set.mem_preimage, Set.mem_singleton_iff, eq_comm, QuotientAddGroup.eq]
    constructor
    · rintro ⟨S, hS, rfl⟩
      simpa using hS
    · intro h
      exact ⟨-P + Q, h, add_neg_cancel_left P Q⟩
  have hinj : Function.Injective fun c : (W⁄K).Point ⧸ H =>
      (QuotientAddGroup.mk ⁻¹' {c} : Set (W⁄K).Point) := by
    intro c d hcd
    exact Set.singleton_injective
      ((Set.preimage_injective.mpr QuotientAddGroup.mk_surjective) hcd)
  have hrange : (Set.range fun P : (W⁄K).Point => (P + ·) '' W.nonsingularReduction K) =
      Set.range fun c : (W⁄K).Point ⧸ H => (QuotientAddGroup.mk ⁻¹' {c} : Set (W⁄K).Point) := by
    ext T
    constructor
    · rintro ⟨P, rfl⟩
      exact ⟨P, (hcoset P).symm⟩
    · rintro ⟨c, rfl⟩
      obtain ⟨P, rfl⟩ := QuotientAddGroup.mk_surjective c
      exact ⟨P, hcoset P⟩
  rw [tamagawaNumber, hrange, Nat.card_range_of_injective hinj]
  rfl

/-- **Item 1, without the hypothesis.** `nonsingularReduction` always is a subgroup, so the
Tamagawa number always is the index `[E(K) : E₀(K)]` (which Lean sets to `0` if it is infinite). -/
theorem tamagawaNumber_eq_index_E₀ (W : Projective R) :
    ((E₀ K W : AddSubgroup (W⁄K).Point) : Set (W⁄K).Point) = W.nonsingularReduction K ∧
      tamagawaNumber K W = (E₀ K W).index :=
  ⟨rfl, tamagawaNumber_eq_index W _ rfl⟩

/-! ## Item 2: good reduction -/

/-- If the discriminant is a unit, then every `K`-point has nonsingular reduction. -/
theorem nonsingularReduction_eq_univ (W : Projective R) (hΔ : IsUnit W.Δ) :
    W.nonsingularReduction K = Set.univ := by
  rw [Set.eq_univ_iff_forall]
  intro P
  by_contra hP
  obtain ⟨a, b, h, -, hn⟩ := (notMem_iff W P).mp hP
  have hE : W.toAffine.Equation a b :=
    (Affine.map_equation W.toAffine (IsFractionRing.injective R K) a b).mp h.left
  have hE' : (W.map <| residue R).toAffine.Equation (residue R a) (residue R b) := hE.map (residue R)
  refine hn ((Affine.equation_iff_nonsingular_of_Δ_ne_zero ?_).mp hE')
  have : (W.map <| residue R).Δ = residue R W.Δ := WeierstrassCurve.map_Δ W (residue R)
  exact this ▸ (residue_ne_zero_iff_isUnit _).mpr hΔ

/-- **Item 2.** Good reduction gives Tamagawa number one. -/
theorem tamagawaNumber_of_good_reduction (W : Projective R) (hΔ : IsUnit W.Δ) :
    tamagawaNumber K W = 1 := by
  rw [tamagawaNumber_eq_index W ⊤ (by rw [nonsingularReduction_eq_univ W hΔ, AddSubgroup.coe_top]),
    AddSubgroup.index_top]

/-- **Item 2, as used in `tamagawaProduct`.** If `W` over `K` has good reduction in the sense of
Mathlib, then the Tamagawa number of its integral model is one. -/
theorem tamagawaNumber_of_hasGoodReduction (W : WeierstrassCurve K) [hW : W.HasGoodReduction R] :
    tamagawaNumber K (W.integralModel R) = 1 := by
  refine tamagawaNumber_of_good_reduction _ ((residue_ne_zero_iff_isUnit _).mp ?_)
  have := ((hasGoodReduction_iff_isElliptic_reduction R).mp hW).isUnit
  rw [WeierstrassCurve.reduction, WeierstrassCurve.map_Δ] at this
  exact this.ne_zero

/-! ## Item 3: bad reduction -/

/-- The curve `y² = x³ + π x`. -/
def typeIII (π : R) : Projective R := ⟨0, 0, 0, π, 0⟩

omit [IsDomain R] [IsDiscreteValuationRing R] [IsFractionRing R K] in
lemma typeIII_equation_iff (π : R) (x y : K) : ((typeIII π)⁄K).toAffine.Equation x y ↔
    y ^ 2 = x ^ 3 + algebraMap R K π * x := by
  rw [Affine.equation_iff]
  simp [typeIII]

/-- `(0, 0)` is a nonsingular point of `y² = x³ + π x` over `K`. -/
lemma typeIII_nonsingular_zero {π : R} (hπ : Irreducible π) :
    ((typeIII π)⁄K).toAffine.Nonsingular (algebraMap R K 0) (algebraMap R K 0) := by
  rw [map_zero, Affine.nonsingular_zero]
  have : algebraMap R K π ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective R K)).mpr hπ.ne_zero
  simpa [typeIII, WeierstrassCurve.map] using this

/-- The point `(0, 0)` in `E(K)` for `E : y² = x³ + π x`. -/
noncomputable def T (K : Type*) [Field K] [Algebra R K] [IsFractionRing R K] {π : R}
    (hπ : Irreducible π) : ((typeIII π)⁄K).Point :=
  Point.fromAffine (W' := (typeIII π)⁄K) (.some _ _ (typeIII_nonsingular_zero hπ))

/-- A point of the reduced curve `y² = x³` is singular only at the origin. -/
lemma typeIII_singular {π : R} (hπ : Irreducible π) (a b : R) :
    (¬ ((typeIII π).map <| residue R).toAffine.Nonsingular (residue R a) (residue R b)) →
      ((typeIII π).map <| residue R).toAffine.Equation (residue R a) (residue R b) →
        residue R a = 0 := by
  intro hn hE
  have hπ0 : residue R π = 0 := (residue_eq_zero_iff π).mpr
    ((mem_maximalIdeal π).mpr hπ.not_isUnit)
  rw [Affine.nonsingular_iff', not_and] at hn
  have hn := hn hE
  push Not at hn
  rw [Affine.equation_iff] at hE
  simp only [typeIII, WeierstrassCurve.map, map_zero, hπ0] at hn hE
  have h2 : residue R a ^ 3 = 0 := by
    linear_combination -residue R a * hn.1 - residue R b * hn.2 + 2 * hE
  exact pow_eq_zero_iff three_ne_zero |>.mp h2

/-- The points outside `E₀(K)` are the integral points `(a, b)` with `a` in the maximal ideal. -/
lemma typeIII_notMem {π : R} (hπ : Irreducible π) {P : ((typeIII π)⁄K).Point}
    (hP : P ∉ (typeIII π).nonsingularReduction K) : ∃ (a b : R)
      (h : ((typeIII π)⁄K).toAffine.Nonsingular (algebraMap R K a) (algebraMap R K b)),
      P = Point.fromAffine (W' := (typeIII π)⁄K) (.some _ _ h) ∧ ¬ IsUnit a := by
  obtain ⟨a, b, h, hPe, hn⟩ := (notMem_iff _ P).mp hP
  have hE : (typeIII π).toAffine.Equation a b :=
    (Affine.map_equation (typeIII π).toAffine (IsFractionRing.injective R K) a b).mp h.left
  have ha := typeIII_singular hπ a b hn (hE.map (residue R))
  exact ⟨a, b, h, hPe, fun hu => (residue_ne_zero_iff_isUnit a).mpr hu ha⟩

/-- **Item 3, first part.** `(0, 0)` does not have nonsingular reduction. -/
theorem T_notMem {π : R} (hπ : Irreducible π) :
    T K hπ ∉ (typeIII π).nonsingularReduction K := by
  rw [T, mem_affine_iff, map_zero, Affine.nonsingular_zero]
  have hπ0 : residue R π = 0 := (residue_eq_zero_iff π).mpr
    ((mem_maximalIdeal π).mpr hπ.not_isUnit)
  simp [typeIII, WeierstrassCurve.map, hπ0]

/-- Translation by `(0, 0)` moves every point outside `E₀(K)` into `E₀(K)`. -/
lemma add_T_mem {π : R} (hπ : Irreducible π) {P : ((typeIII π)⁄K).Point}
    (hP : P ∉ (typeIII π).nonsingularReduction K) :
    P + T K hπ ∈ (typeIII π).nonsingularReduction K := by
  classical
  by_contra hPT
  obtain ⟨a, b, h, rfl, ha⟩ := typeIII_notMem hπ hP
  obtain ⟨a', b', h', hPe', ha'⟩ := typeIII_notMem hπ hPT
  have hinj := IsFractionRing.injective R K
  have hadd : (Affine.Point.some _ _ h + Affine.Point.some _ _ (typeIII_nonsingular_zero hπ) :
      ((typeIII π)⁄K).toAffine.Point) = .some _ _ h' := by
    apply (Point.toAffineAddEquiv ((typeIII π)⁄K)).symm.injective
    rw [map_add]
    exact hPe'
  have hE := (typeIII_equation_iff π _ _).mp h.left
  by_cases ha0 : a = 0
  · subst ha0
    have hb0 : algebraMap R K b = 0 := by
      rw [map_zero] at hE
      exact pow_eq_zero_iff two_ne_zero |>.mp (by linear_combination hE)
    rw [Affine.Point.add_of_Y_eq rfl (by simp [hb0, Affine.negY, typeIII])]
      at hadd
    exact Affine.Point.some_ne_zero _ hadd.symm
  · have ha0' : algebraMap R K a ≠ 0 := (map_ne_zero_iff _ hinj).mpr ha0
    have hx : algebraMap R K a ≠ algebraMap R K 0 := by rwa [map_zero]
    rw [Affine.Point.add_of_X_ne hx, Affine.Point.some.injEq] at hadd
    have hX := hadd.1
    rw [Affine.slope_of_X_ne hx, Affine.addX] at hX
    have h₁ : ((typeIII π)⁄K).toAffine.a₁ = 0 := by simp [typeIII]
    have h₂ : ((typeIII π)⁄K).toAffine.a₂ = 0 := by simp [typeIII]
    simp only [h₁, h₂, map_zero, sub_zero, zero_mul, add_zero] at hX
    have hprod : a * a' = π := by
      apply hinj
      rw [map_mul, ← hX]
      field_simp
      linear_combination hE
    exact (hπ.isUnit_or_isUnit hprod.symm).elim ha ha'

/-- **Item 3.** For a uniformiser `π`, the curve `y² = x³ + π x` has Tamagawa number exactly `2`, in
every residue characteristic. -/
theorem tamagawaNumber_typeIII {π : R} (hπ : Irreducible π) :
    tamagawaNumber K (typeIII π) = 2 := by
  rw [(tamagawaNumber_eq_index_E₀ (typeIII π)).2,
    AddSubgroup.index_eq_two_iff_exists_notMem_and]
  refine ⟨T K hπ, T_notMem hπ, fun P => ?_⟩
  by_cases hP : P ∈ (typeIII π).nonsingularReduction K
  · exact Or.inr hP
  · exact Or.inl (add_T_mem hπ hP)

/-- **Item 3, weak form.** -/
theorem tamagawaNumber_typeIII_ne_one {π : R} (hπ : Irreducible π) :
    tamagawaNumber K (typeIII π) ≠ 1 := by
  rw [tamagawaNumber_typeIII hπ]
  decide

/-- A concrete case: `y² = x³ + p x` over `ℚ_p`, for every prime `p` (also `p = 2`). -/
theorem tamagawaNumber_padic (p : ℕ) [Fact p.Prime] :
    tamagawaNumber ℚ_[p] (typeIII (p : ℤ_[p])) = 2 :=
  tamagawaNumber_typeIII PadicInt.irreducible_p

/-! ## Item 5: a wrong definition is caught -/

/-- A careless version of `nonsingularReduction`, with `Equation` in place of `Nonsingular`. -/
def wrongReduction (K : Type*) [CommRing K] [Algebra R K] (W : Projective R) : Set (W⁄K).Point :=
  {P : (W⁄K).Point | ∃ q : Fin 3 → R, P.point = ⟦(algebraMap R K <| q ·)⟧ ∧
    (W.map <| residue R).Equation (residue R <| q ·)}

/-- The careless version of `tamagawaNumber`. -/
noncomputable def wrongTamagawaNumber (K : Type*) [Field K] [Algebra R K] [IsFractionRing R K]
    (W : Projective R) : ℕ :=
  Nat.card <| Set.range fun P : (W⁄K).Point ↦ (P + ·) '' wrongReduction K W

/-- **Item 5.** The careless version is `1` for *every* curve. -/
theorem wrongTamagawaNumber_eq_one (W : Projective R) : wrongTamagawaNumber K W = 1 := by
  have huniv : wrongReduction K W = Set.univ := by
    rw [Set.eq_univ_iff_forall]
    intro P
    obtain ⟨q, -, hq, hE⟩ := exists_rep W P
    exact ⟨q, hq, hE.map (residue R)⟩
  have himg : ∀ P : (W⁄K).Point, (P + ·) '' wrongReduction K W = Set.univ := by
    intro P
    rw [huniv, Set.image_univ]
    exact (Equiv.addLeft P).surjective.range_eq
  simp only [wrongTamagawaNumber, himg, Set.range_const, Nat.card_unique]

/-- **Item 5, conclusion.** On `y² = x³ + π x` the careless version gives `1` and the audited
definition gives `2`, so the test separates them. -/
theorem wrongTamagawaNumber_typeIII_ne {π : R} (hπ : Irreducible π) :
    wrongTamagawaNumber K (typeIII π) = 1 ∧ tamagawaNumber K (typeIII π) = 2 :=
  ⟨wrongTamagawaNumber_eq_one _, tamagawaNumber_typeIII hπ⟩

end TamagawaTests

#print axioms TamagawaTests.mem_iff_of_primitive
#print axioms TamagawaTests.zero_mem
#print axioms TamagawaTests.mem_affine_iff
#print axioms TamagawaTests.notMem_iff
#print axioms TamagawaTests.tamagawaNumber_eq_index
#print axioms TamagawaTests.tamagawaNumber_eq_index_E₀
#print axioms TamagawaTests.nonsingularReduction_eq_univ
#print axioms TamagawaTests.tamagawaNumber_of_good_reduction
#print axioms TamagawaTests.tamagawaNumber_of_hasGoodReduction
#print axioms TamagawaTests.T_notMem
#print axioms TamagawaTests.tamagawaNumber_typeIII
#print axioms TamagawaTests.tamagawaNumber_typeIII_ne_one
#print axioms TamagawaTests.tamagawaNumber_padic
#print axioms TamagawaTests.wrongTamagawaNumber_eq_one
#print axioms TamagawaTests.wrongTamagawaNumber_typeIII_ne
