import Mathlib
open WeierstrassCurve WeierstrassCurve.Affine

/-- The statement being checked, as a proposition. -/
def Claim : Prop := ∀ (F : Type) [Field F] [NumberField F] [DecidableEq F] (W : Affine F) [W.toAffine.IsElliptic], AddGroup.FG W.Point
/-- The deliberately wrong version: any field of characteristic zero. -/
def Wrong : Prop := ∀ (F : Type) [Field F] [CharZero F] [DecidableEq F] (W : Affine F) [W.toAffine.IsElliptic], AddGroup.FG W.Point

/-! ### 1. The hypotheses are possible -/

/-- y² + y = x³ - x, Cremona's 37a1, the elliptic curve over ℚ of smallest conductor with rank 1. -/
abbrev E37 : Affine ℚ := ⟨0, 0, 1, -1, 0⟩
theorem E37_disc : E37.Δ = 37 := by
  norm_num [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈]
instance : E37.IsElliptic := ⟨by rw [E37_disc]; norm_num⟩
theorem hypotheses_possible (h : Claim) : AddGroup.FG E37.Point := h ℚ E37

/-! ### 2. Known consequences follow from the claim -/
section
variable (h : Claim) (F : Type) [Field F] [NumberField F] [DecidableEq F] (W : Affine F) [W.toAffine.IsElliptic]
include h

/-- The same as the statement in Formal Conjectures, `EllipticCurveRank.mordell_weil`. -/
theorem formal_conjectures_form : Module.Finite ℤ W.Point := Module.Finite.iff_addGroup_fg.mpr (h F W)

/-- Finitely many points give every point by adding and subtracting. -/
theorem generators : ∃ S : Set W.Point, S.Finite ∧ ∀ P, P ∈ AddSubgroup.closure S := by
  obtain ⟨S, hS, hf⟩ := (AddGroup.fg_iff (G := W.Point)).mp (h F W)
  exact ⟨S, hf, fun P => hS ▸ AddSubgroup.mem_top P⟩

/-- Finite torsion. -/
theorem torsion_finite : Finite (Submodule.torsion ℤ W.Point) := by
  have := formal_conjectures_form h F W
  exact Module.finite_of_fg_torsion _ Submodule.torsion_isTorsion

/-- E(K) ≅ ℤʳ × (a finite group), the usual way to state the theorem. -/
theorem structure_form : ∃ (r : ℕ) (T : Type) (_ : AddCommGroup T) (_ : Finite T), Nonempty (W.Point ≃+ (Fin r →₀ ℤ) × T) := by
  have := h F W
  obtain ⟨r, ι, _, p, hp, e, ⟨f⟩⟩ := AddCommGroup.equiv_free_prod_directSum_zmod W.Point
  classical
  have : ∀ i, NeZero (p i ^ e i) := fun i => ⟨pow_ne_zero _ (hp i).ne_zero⟩
  have : ∀ i, Finite (ZMod (p i ^ e i)) := fun i => inferInstance
  exact ⟨r, _, inferInstance, Finite.of_equiv _ (DirectSum.addEquivProd fun i => ZMod (p i ^ e i)).symm.toEquiv, ⟨f⟩⟩
end

/-! ### 3. The definitions give known values -/

theorem fg_int : AddGroup.FG ℤ := inferInstance
theorem countable_of_fg {G : Type*} [AddCommGroup G] (h : AddGroup.FG G) : Countable G := by
  have : Module.Finite ℤ G := Module.Finite.iff_addGroup_fg.mpr h
  obtain ⟨n, f, hf⟩ := Module.Finite.exists_fin' ℤ G
  exact hf.countable
theorem not_fg_real : ¬ AddGroup.FG ℝ := fun h => not_countable (α := ℝ) (countable_of_fg h)
theorem numberField_rat : NumberField ℚ := inferInstance
theorem not_numberField_real : ¬ NumberField ℝ := by
  intro h
  have : Module.Finite ℚ ℝ := h.to_finiteDimensional
  obtain ⟨n, f, hf⟩ := Module.Finite.exists_fin' ℚ ℝ
  exact not_countable (α := ℝ) hf.countable

/-- On 37a1 the multiples of P = (0,0) are the textbook ones: 2P = (1,0), 3P = (-1,-1), 4P = (2,-3). -/
theorem ns {x y : ℚ} (h : y ^ 2 + y = x ^ 3 - x) : E37.Nonsingular x y := by
  rw [← equation_iff_nonsingular, equation_iff]; norm_num; linarith
abbrev pt (x y : ℚ) (h : y ^ 2 + y = x ^ 3 - x) : E37.Point := .some x y (ns h)
theorem two_P : pt 0 0 (by norm_num) + pt 0 0 (by norm_num) = pt 1 0 (by norm_num) := by
  have hy : (0:ℚ) ≠ E37.negY 0 0 := by norm_num [negY]
  rw [Point.add_self_of_Y_ne hy]
  simp only [Point.some.injEq]
  rw [slope_of_Y_ne rfl hy]; norm_num [addX, addY, negAddY, negY]
theorem three_P : pt 1 0 (by norm_num) + pt 0 0 (by norm_num) = pt (-1) (-1) (by norm_num) := by
  rw [Point.add_of_X_ne (by norm_num)]
  simp only [Point.some.injEq]
  rw [slope_of_X_ne (by norm_num)]; norm_num [addX, addY, negAddY, negY]
theorem four_P : pt (-1) (-1) (by norm_num) + pt 0 0 (by norm_num) = pt 2 (-3) (by norm_num) := by
  rw [Point.add_of_X_ne (by norm_num)]
  simp only [Point.some.injEq]
  rw [slope_of_X_ne (by norm_num)]; norm_num [addX, addY, negAddY, negY]
/-- The point at infinity is there, and is the zero. -/
theorem zero_is_infinity : (0 : E37.Point) = Point.zero := rfl

/-! ### 4. The same test catches the wrong version: it is false over ℂ -/

open Classical in
theorem wrong_is_false : ¬ Wrong := by
  intro h
  let W : Affine ℂ := ⟨0, 0, 0, -1, 0⟩
  have hΔ : W.Δ = 64 := by
    norm_num [W, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈]
  have : W.toAffine.IsElliptic := ⟨by change IsUnit W.Δ; rw [hΔ]; norm_num⟩
  have := countable_of_fg (h ℂ W)
  have key : ∀ x : ℂ, ∃ y, W.Nonsingular x y := by
    intro x
    obtain ⟨y, hy⟩ := IsAlgClosed.exists_pow_nat_eq (x ^ 3 - x) (n := 2) (by norm_num)
    refine ⟨y, (equation_iff_nonsingular (W := W)).mp ?_⟩
    rw [equation_iff]; simp [W, hy]; ring
  choose y hy using key
  have inj : Function.Injective (fun x : ℂ => (Point.some x (y x) (hy x) : W.Point)) := by
    intro a b hab
    exact (Point.some.inj hab).1
  have := inj.countable
  have : Countable ℝ := Complex.ofReal_injective.countable
  exact not_countable (α := ℝ) inferInstance

#print axioms wrong_is_false
#print axioms four_P
#print axioms torsion_finite
#print axioms structure_form
#print axioms generators
#print axioms hypotheses_possible
#print axioms formal_conjectures_form
#print axioms not_numberField_real
#print axioms two_P
#print axioms three_P
