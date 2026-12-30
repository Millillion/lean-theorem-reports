import FCStrongBSD

/-!
Tests of `canonicalHeight`, `neronTatePairing`, `neronTateMatrix` and `regulator` from
`FCStrongBSD.lean`. Everything is proved for an elliptic curve over any field with a theory of
heights (for item 4 also with the Northcott property); `ℚ` and all number fields are instances.
-/

open Filter Topology WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

namespace HeightTests

variable {F : Type*} [Field F] [DecidableEq F] [Height.AdmissibleAbsValues F]
  {E : WeierstrassCurve.Affine F}

/-! ### 0. The naive height -/

omit [DecidableEq F] in
theorem naiveHeight_zero : (0 : E.Point).naiveHeight = 0 := by
  simp [naiveHeight_eq_logHeight₁]

omit [DecidableEq F] in
theorem naiveHeight_nonneg (P : E.Point) : 0 ≤ P.naiveHeight := by
  rw [naiveHeight_eq_logHeight₁]
  exact Height.zero_le_logHeight₁ _

/-- Over `ℚ` the naive height of `(x, y)` is `log max(|num x|, den x)`. -/
theorem naiveHeight_rat {W : WeierstrassCurve.Affine ℚ} (x y : ℚ) (h : W.Nonsingular x y) :
    (Point.some x y h).naiveHeight = Real.log (max x.num.natAbs x.den : ℕ) := by
  rw [naiveHeight_eq_logHeight₁, xRep_some]
  exact Rat.logHeight₁_eq_log_max x

/-! ### 1. The limit exists -/

section
variable [E.IsElliptic]

variable (E) in
theorem exists_naiveHeight_two_nsmul_bound :
    ∃ C : ℝ, ∀ P : E.Point, |(2 • P).naiveHeight - 4 * P.naiveHeight| ≤ C := by
  obtain ⟨C, hC⟩ := approx_parallelogram_law E
  refine ⟨C, fun P ↦ ?_⟩
  have h := hC P P
  rw [sub_self, naiveHeight_zero, ← two_nsmul] at h
  convert h using 2
  ring

omit [E.IsElliptic] in
theorem dist_step {C : ℝ} (hC : ∀ P : E.Point, |(2 • P).naiveHeight - 4 * P.naiveHeight| ≤ C)
    (P : E.Point) (n : ℕ) :
    dist ((2 ^ n • P).naiveHeight / 4 ^ n) ((2 ^ (n + 1) • P).naiveHeight / 4 ^ (n + 1)) ≤
      C / 4 * (1 / 4) ^ n := by
  have h := hC (2 ^ n • P)
  have h4 : (0 : ℝ) < 4 ^ (n + 1) := by positivity
  have e : (2 ^ n • P).naiveHeight / 4 ^ n - (2 ^ (n + 1) • P).naiveHeight / 4 ^ (n + 1) =
      -(((2 • 2 ^ n • P).naiveHeight - 4 * (2 ^ n • P).naiveHeight) / 4 ^ (n + 1)) := by
    rw [pow_succ' 2 n, mul_smul]
    field_simp
    ring
  rw [Real.dist_eq, e, abs_neg, abs_div, abs_of_pos h4, div_le_iff₀ h4]
  refine h.trans (le_of_eq ?_)
  rw [one_div, inv_pow]
  field_simp
  ring

/-- **1.** The limit in the definition of `canonicalHeight` really exists. -/
theorem tendsto_canonicalHeight (P : E.Point) :
    Tendsto (fun n : ℕ ↦ (2 ^ n • P).naiveHeight / 4 ^ n) atTop (𝓝 P.canonicalHeight) := by
  obtain ⟨C, hC⟩ := exists_naiveHeight_two_nsmul_bound E
  exact (cauchySeq_of_le_geometric (1 / 4) (C / 4) (by norm_num)
    (dist_step hC P)).tendsto_limUnder

variable (E) in
/-- The canonical height differs from the naive height by a bounded amount. -/
theorem exists_abs_naiveHeight_sub_canonicalHeight_le :
    ∃ C : ℝ, ∀ P : E.Point, |P.naiveHeight - P.canonicalHeight| ≤ C := by
  obtain ⟨C, hC⟩ := exists_naiveHeight_two_nsmul_bound E
  refine ⟨C / 4 / (1 - 1 / 4), fun P ↦ ?_⟩
  have h := dist_le_of_le_geometric_of_tendsto₀ (1 / 4) (C / 4) (by norm_num)
    (dist_step hC P) (tendsto_canonicalHeight P)
  simpa [Real.dist_eq] using h

theorem canonicalHeight_nonneg (P : E.Point) : 0 ≤ P.canonicalHeight :=
  ge_of_tendsto' (tendsto_canonicalHeight P) fun _ ↦
    div_nonneg (naiveHeight_nonneg _) (by positivity)

/-! ### 2. The exact parallelogram law and quadraticity -/

/-- **2a.** The exact parallelogram law. -/
theorem canonicalHeight_parallelogram (P Q : E.Point) :
    (P + Q).canonicalHeight + (P - Q).canonicalHeight =
      2 * (P.canonicalHeight + Q.canonicalHeight) := by
  obtain ⟨C, hC⟩ := approx_parallelogram_law E
  have hlim := ((tendsto_canonicalHeight (P + Q)).add (tendsto_canonicalHeight (P - Q))).sub
    (((tendsto_canonicalHeight P).add (tendsto_canonicalHeight Q)).const_mul 2)
  have hzero : Tendsto (fun n : ℕ ↦ C * (1 / 4 : ℝ) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 4 : ℝ))
      (by norm_num) (by norm_num)).const_mul C
  refine sub_eq_zero.mp (tendsto_nhds_unique hlim (squeeze_zero_norm (fun n ↦ ?_) hzero))
  have h := hC (2 ^ n • P) (2 ^ n • Q)
  have h4 : (0 : ℝ) < 4 ^ n := by positivity
  rw [← nsmul_add, ← nsmul_sub] at h
  have e : (2 ^ n • (P + Q)).naiveHeight / 4 ^ n + (2 ^ n • (P - Q)).naiveHeight / 4 ^ n -
      2 * ((2 ^ n • P).naiveHeight / 4 ^ n + (2 ^ n • Q).naiveHeight / 4 ^ n) =
      ((2 ^ n • (P + Q)).naiveHeight + (2 ^ n • (P - Q)).naiveHeight -
        2 * ((2 ^ n • P).naiveHeight + (2 ^ n • Q).naiveHeight)) / 4 ^ n := by
    ring
  rw [e, Real.norm_eq_abs, abs_div, abs_of_pos h4, div_le_iff₀ h4]
  refine h.trans (le_of_eq ?_)
  rw [one_div, inv_pow]
  field_simp

theorem canonicalHeight_zero : (0 : E.Point).canonicalHeight = 0 := by
  have h := canonicalHeight_parallelogram (0 : E.Point) 0
  rw [add_zero, sub_zero] at h
  linarith

/-- **2b.** Doubling multiplies the canonical height by exactly 4. -/
theorem canonicalHeight_two_nsmul (P : E.Point) :
    (2 • P).canonicalHeight = 4 * P.canonicalHeight := by
  have h := canonicalHeight_parallelogram P P
  rw [sub_self, canonicalHeight_zero, ← two_nsmul] at h
  linarith

theorem canonicalHeight_neg (P : E.Point) : (-P).canonicalHeight = P.canonicalHeight := by
  have h := canonicalHeight_parallelogram 0 P
  rw [zero_add, zero_sub, canonicalHeight_zero] at h
  linarith

/-- **2c.** `ĥ(nP) = n² ĥ(P)` for natural numbers `n`. -/
theorem canonicalHeight_nsmul (n : ℕ) (P : E.Point) :
    (n • P).canonicalHeight = (n : ℝ) ^ 2 * P.canonicalHeight := by
  induction n using Nat.twoStepInduction with
  | zero => simp [canonicalHeight_zero]
  | one => simp
  | more n h₀ h₁ =>
    have h := canonicalHeight_parallelogram ((n + 1) • P) P
    rw [← succ_nsmul, succ_nsmul P n, add_sub_cancel_right, ← succ_nsmul P n, h₀, h₁] at h
    push_cast at h ⊢
    linarith

/-- **2d.** `ĥ(nP) = n² ĥ(P)` for integers `n`. -/
theorem canonicalHeight_zsmul (n : ℤ) (P : E.Point) :
    (n • P).canonicalHeight = (n : ℝ) ^ 2 * P.canonicalHeight := by
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
  · simpa using canonicalHeight_nsmul m P
  · simpa [canonicalHeight_neg] using canonicalHeight_nsmul m P

/-! ### 3. The pairing -/

/-- **3a.** The pairing of a point with itself is its canonical height. -/
theorem neronTatePairing_self (P : E.Point) : neronTatePairing P P = P.canonicalHeight := by
  rw [neronTatePairing, ← two_nsmul, canonicalHeight_two_nsmul]
  ring

omit [E.IsElliptic] in
/-- **3b.** The pairing is symmetric. -/
theorem neronTatePairing_comm (P Q : E.Point) : neronTatePairing P Q = neronTatePairing Q P := by
  rw [neronTatePairing, neronTatePairing, add_comm P Q]
  ring

/-- **3c.** The pairing is additive in the first variable. -/
theorem neronTatePairing_add_left (P Q R : E.Point) :
    neronTatePairing (P + Q) R = neronTatePairing P R + neronTatePairing Q R := by
  have a := canonicalHeight_parallelogram (P + R) Q
  have b := canonicalHeight_parallelogram P (R - Q)
  have c := canonicalHeight_parallelogram (P + Q) R
  have d := canonicalHeight_parallelogram R Q
  rw [show P + R + Q = P + Q + R by abel] at a
  rw [show P + (R - Q) = P + R - Q by abel, show P - (R - Q) = P + Q - R by abel] at b
  rw [add_comm R Q] at d
  simp only [neronTatePairing]
  linarith

/-- **3d.** The pairing is additive in the second variable. -/
theorem neronTatePairing_add_right (P Q R : E.Point) :
    neronTatePairing P (Q + R) = neronTatePairing P Q + neronTatePairing P R := by
  rw [neronTatePairing_comm, neronTatePairing_add_left, neronTatePairing_comm Q,
    neronTatePairing_comm R]

/-- The pairing commutes with integer multiples in the second variable. -/
theorem neronTatePairing_zsmul_right (n : ℤ) (P Q : E.Point) :
    neronTatePairing P (n • Q) = n * neronTatePairing P Q := by
  have h := map_zsmul (AddMonoidHom.mk' (neronTatePairing P) (neronTatePairing_add_right P)) n Q
  rw [zsmul_eq_mul] at h
  exact h

/-- The pairing commutes with integer multiples in the first variable. -/
theorem neronTatePairing_zsmul_left (n : ℤ) (P Q : E.Point) :
    neronTatePairing (n • P) Q = n * neronTatePairing P Q := by
  rw [neronTatePairing_comm, neronTatePairing_zsmul_right, neronTatePairing_comm]

variable (E) in
/-- The Néron--Tate pairing as a `ℤ`-bilinear map. -/
noncomputable def pairingHom : E.Point →ₗ[ℤ] E.Point →ₗ[ℤ] ℝ :=
  LinearMap.mk₂ ℤ neronTatePairing neronTatePairing_add_left
    (fun n P Q ↦ by rw [neronTatePairing_zsmul_left, zsmul_eq_mul]) neronTatePairing_add_right
    (fun n P Q ↦ by rw [neronTatePairing_zsmul_right, zsmul_eq_mul])

theorem pairingHom_apply (P Q : E.Point) : pairingHom E P Q = neronTatePairing P Q := rfl

/-- **3e.** The pairing vanishes when the first point is torsion. -/
theorem neronTatePairing_eq_zero_of_torsion_left {P : E.Point} (hP : IsOfFinAddOrder P)
    (Q : E.Point) : neronTatePairing P Q = 0 := by
  obtain ⟨n, hn, h⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp hP
  have key := neronTatePairing_zsmul_left n P Q
  rw [natCast_zsmul, h] at key
  have h0 := neronTatePairing_zsmul_left 0 P Q
  rw [zero_smul, Int.cast_zero, zero_mul] at h0
  rw [h0, Int.cast_natCast] at key
  exact (mul_eq_zero.mp key.symm).resolve_left (Nat.cast_ne_zero.mpr hn.ne')

/-- **3f.** The pairing vanishes when the second point is torsion. -/
theorem neronTatePairing_eq_zero_of_torsion_right (P : E.Point) {Q : E.Point}
    (hQ : IsOfFinAddOrder Q) : neronTatePairing P Q = 0 := by
  rw [neronTatePairing_comm, neronTatePairing_eq_zero_of_torsion_left hQ]

/-! ### 4. Height zero means torsion -/

/-- **4.** The canonical height vanishes exactly on the torsion points. -/
theorem canonicalHeight_eq_zero_iff [Northcott (Height.logHeight₁ (K := F))] (P : E.Point) :
    P.canonicalHeight = 0 ↔ IsOfFinAddOrder P := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · by_contra hP
    obtain ⟨C, hC⟩ := exists_abs_naiveHeight_sub_canonicalHeight_le E
    refine Set.infinite_range_of_injective (injective_nsmul_iff_not_isOfFinAddOrder.mpr hP)
      ((finite_naiveHeight_le E C).subset ?_)
    rintro _ ⟨n, rfl⟩
    have := hC (n • P)
    rw [canonicalHeight_nsmul, h, mul_zero, sub_zero] at this
    exact (le_abs_self _).trans this
  · rw [← neronTatePairing_self, neronTatePairing_eq_zero_of_torsion_left h]

/-- **4'.** The same over `ℚ`, with the instances that the audited statement uses. -/
theorem canonicalHeight_eq_zero_iff_rat {W : WeierstrassCurve.Affine ℚ} [W.IsElliptic]
    (P : W.Point) : P.canonicalHeight = 0 ↔ IsOfFinAddOrder P :=
  canonicalHeight_eq_zero_iff P

/-- **4''.** The same over any number field. -/
theorem canonicalHeight_eq_zero_iff_numberField {K : Type*} [Field K] [NumberField K]
    [DecidableEq K] {W : WeierstrassCurve.Affine K} [W.IsElliptic] (P : W.Point) :
    P.canonicalHeight = 0 ↔ IsOfFinAddOrder P :=
  canonicalHeight_eq_zero_iff P

end

/-! ### 5. The regulator does not depend on the basis or on the lifts -/

section LinearAlgebra

theorem mem_torsion_iff {M : Type*} [AddCommGroup M] (x : M) :
    x ∈ Submodule.torsion ℤ M ↔ IsOfFinAddOrder x := by
  rw [← Submodule.mem_toAddSubgroup, Submodule.torsion_int]
  rfl

variable {M : Type*} [AddCommGroup M] (B : M →ₗ[ℤ] M →ₗ[ℤ] ℝ)
  (hl : ∀ x ∈ Submodule.torsion ℤ M, ∀ y, B x y = 0)
  (hr : ∀ x, ∀ y ∈ Submodule.torsion ℤ M, B x y = 0)

include hl hr

theorem abs_det_gram_eq_same_index {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b c : Module.Basis ι ℤ (M ⧸ Submodule.torsion ℤ M)) (P Q : ι → M)
    (hP : ∀ i, (Submodule.Quotient.mk (P i) : M ⧸ Submodule.torsion ℤ M) = b i)
    (hQ : ∀ i, (Submodule.Quotient.mk (Q i) : M ⧸ Submodule.torsion ℤ M) = c i) :
    |(Matrix.of fun i j ↦ B (P i) (P j)).det| = |(Matrix.of fun i j ↦ B (Q i) (Q j)).det| := by
  set A : Matrix ι ι ℤ := c.toMatrix b with hA
  have hmem (i : ι) : P i - ∑ k, A k i • Q k ∈ Submodule.torsion ℤ M := by
    rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_sub, hP,
      ← Submodule.mkQ_apply, map_sum]
    simp only [map_zsmul, Submodule.mkQ_apply, hQ]
    rw [hA, c.sum_toMatrix_smul_self, sub_self]
  have hentry (i j : ι) : B (P i) (P j) = ∑ k, ∑ l, (A k i : ℝ) * B (Q k) (Q l) * (A l j : ℝ) := by
    have h₁ : B (P i) (P j) = B (∑ k, A k i • Q k) (P j) := by
      have := hl _ (hmem i) (P j)
      rwa [map_sub, LinearMap.sub_apply, sub_eq_zero] at this
    have h₂ (x : M) : B x (P j) = B x (∑ l, A l j • Q l) := by
      have := hr x _ (hmem j)
      rwa [map_sub, sub_eq_zero] at this
    rw [h₁, h₂, map_sum B, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun k _ ↦ ?_
    rw [map_zsmul, LinearMap.smul_apply, map_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun l _ ↦ ?_
    rw [map_zsmul, zsmul_eq_mul, zsmul_eq_mul]
    ring
  have hmat : (Matrix.of fun i j ↦ B (P i) (P j)) =
      (A.map (Int.castRingHom ℝ)).transpose * (Matrix.of fun i j ↦ B (Q i) (Q j)) *
        A.map (Int.castRingHom ℝ) := by
    ext i j
    simp only [Matrix.mul_apply, Matrix.of_apply, Matrix.transpose_apply, Matrix.map_apply,
      Int.coe_castRingHom, hentry i j, Finset.sum_mul]
    exact Finset.sum_comm
  have hunit : |A.det| = 1 := by
    rw [← Int.isUnit_iff_abs_eq, ← Matrix.isUnit_iff_isUnit_det]
    exact IsUnit.of_mul_eq_one _ (c.toMatrix_mul_toMatrix_flip b)
  have hdet : |(A.map (Int.castRingHom ℝ)).det| = 1 := by
    rw [← RingHom.mapMatrix_apply, ← RingHom.map_det, Int.coe_castRingHom, ← Int.cast_abs, hunit,
      Int.cast_one]
  rw [hmat, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, abs_mul, abs_mul, hdet,
    one_mul, mul_one]

theorem abs_det_gram_eq {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (b : Module.Basis ι ℤ (M ⧸ Submodule.torsion ℤ M))
    (c : Module.Basis κ ℤ (M ⧸ Submodule.torsion ℤ M)) (P : ι → M) (Q : κ → M)
    (hP : ∀ i, (Submodule.Quotient.mk (P i) : M ⧸ Submodule.torsion ℤ M) = b i)
    (hQ : ∀ i, (Submodule.Quotient.mk (Q i) : M ⧸ Submodule.torsion ℤ M) = c i) :
    |(Matrix.of fun i j ↦ B (P i) (P j)).det| = |(Matrix.of fun i j ↦ B (Q i) (Q j)).det| := by
  let e : ι ≃ κ := b.indexEquiv c
  rw [abs_det_gram_eq_same_index B hl hr b (c.reindex e.symm) P (Q ∘ e) hP
    (fun i ↦ by simp [hQ])]
  congr 1
  exact Matrix.det_submatrix_equiv_self e (Matrix.of fun i j ↦ B (Q i) (Q j))

end LinearAlgebra

section
variable [E.IsElliptic]

/-- **5.** For ANY family of points whose classes form a `ℤ`-basis of `E(F)` modulo torsion, the
regulator is the absolute value of the determinant of the matrix of pairings. -/
theorem regulator_eq_of_basis [Module.Finite ℤ (E.Point ⧸ Submodule.torsion ℤ E.Point)]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (P : ι → E.Point)
    (hli : LinearIndependent ℤ
      fun i ↦ (Submodule.Quotient.mk (P i) : E.Point ⧸ Submodule.torsion ℤ E.Point))
    (hspan : Submodule.span ℤ (Set.range
      fun i ↦ (Submodule.Quotient.mk (P i) : E.Point ⧸ Submodule.torsion ℤ E.Point)) = ⊤) :
    regulator E = |(Matrix.of fun i j ↦ neronTatePairing (P i) (P j)).det| :=
  abs_det_gram_eq (pairingHom E)
    (fun _ hx y ↦ neronTatePairing_eq_zero_of_torsion_left ((mem_torsion_iff _).mp hx) y)
    (fun x _ hy ↦ neronTatePairing_eq_zero_of_torsion_right x ((mem_torsion_iff _).mp hy))
    (Module.finBasis ℤ (E.Point ⧸ Submodule.torsion ℤ E.Point)) (Module.Basis.mk hli hspan.ge)
    (Quotient.out ∘ Module.finBasis ℤ (E.Point ⧸ Submodule.torsion ℤ E.Point)) P
    (fun _ ↦ Quotient.out_eq _) (fun i ↦ (Module.Basis.mk_apply hli hspan.ge i).symm)

/-- **5'.** The rank one case: the regulator is the canonical height of a generator. -/
theorem regulator_eq_canonicalHeight [Module.Finite ℤ (E.Point ⧸ Submodule.torsion ℤ E.Point)]
    (P : E.Point)
    (hli : LinearIndependent ℤ
      fun _ : Unit ↦ (Submodule.Quotient.mk P : E.Point ⧸ Submodule.torsion ℤ E.Point))
    (hspan : Submodule.span ℤ (Set.range
      fun _ : Unit ↦ (Submodule.Quotient.mk P : E.Point ⧸ Submodule.torsion ℤ E.Point)) = ⊤) :
    regulator E = P.canonicalHeight := by
  rw [regulator_eq_of_basis (fun _ : Unit ↦ P) hli hspan, Matrix.det_unique, Matrix.of_apply,
    neronTatePairing_self, abs_of_nonneg (canonicalHeight_nonneg P)]

/-! ### 6. Rank zero -/

omit [E.IsElliptic] in
/-- **6.** In rank zero the regulator is 1. -/
theorem regulator_eq_one_of_finrank_eq_zero
    [Module.Finite ℤ (E.Point ⧸ Submodule.torsion ℤ E.Point)]
    (h : Module.finrank ℤ E.Point = 0) : regulator E = 1 := by
  have h' : Module.finrank ℤ (E.Point ⧸ Submodule.torsion ℤ E.Point) = 0 :=
    (finrank_quotient_eq_of_le_torsion le_rfl).trans h
  have : IsEmpty (Fin (Module.finrank ℤ (E.Point ⧸ Submodule.torsion ℤ E.Point))) := by
    rw [h']
    infer_instance
  rw [regulator, Matrix.det_isEmpty, abs_one]

/-! ### 7. A wrong version is caught -/

/-- The pairing with the `/ 2` left out: a deliberately wrong definition. -/
noncomputable def pairingNoHalf (P Q : E.Point) : ℝ :=
  (P + Q).canonicalHeight - P.canonicalHeight - Q.canonicalHeight

/-- **7a.** The wrong pairing of a point with itself is twice its canonical height. -/
theorem pairingNoHalf_self (P : E.Point) : pairingNoHalf P P = 2 * P.canonicalHeight := by
  rw [pairingNoHalf, ← two_nsmul, canonicalHeight_two_nsmul]
  ring

/-- **7b.** So the wrong pairing fails test 3a at every non-torsion point. -/
theorem pairingNoHalf_self_ne [Northcott (Height.logHeight₁ (K := F))] {P : E.Point}
    (hP : ¬ IsOfFinAddOrder P) : pairingNoHalf P P ≠ P.canonicalHeight := by
  have h := mt (canonicalHeight_eq_zero_iff P).mp hP
  rw [pairingNoHalf_self]
  intro h'
  exact h (by linarith)

end

/-! ### The instances of the audited statement -/

/-- Test 5 applies to the regulator exactly as `StrongBSD` over `ℚ` uses it. -/
example {W : WeierstrassCurve.Affine ℚ} [W.IsElliptic] [Module.Finite ℤ W.Point]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (P : ι → W.Point)
    (hli : LinearIndependent ℤ
      fun i ↦ (Submodule.Quotient.mk (P i) : W.Point ⧸ Submodule.torsion ℤ W.Point))
    (hspan : Submodule.span ℤ (Set.range
      fun i ↦ (Submodule.Quotient.mk (P i) : W.Point ⧸ Submodule.torsion ℤ W.Point)) = ⊤) :
    regulator W = |(Matrix.of fun i j ↦ neronTatePairing (P i) (P j)).det| :=
  regulator_eq_of_basis P hli hspan

/-- Test 6 applies to the regulator exactly as `StrongBSD` over `ℚ` uses it. -/
example {W : WeierstrassCurve.Affine ℚ} [Module.Finite ℤ W.Point]
    (h : Module.finrank ℤ W.Point = 0) : regulator W = 1 :=
  regulator_eq_one_of_finrank_eq_zero h

end HeightTests

#print axioms HeightTests.naiveHeight_zero
#print axioms HeightTests.naiveHeight_nonneg
#print axioms HeightTests.naiveHeight_rat
#print axioms HeightTests.exists_naiveHeight_two_nsmul_bound
#print axioms HeightTests.dist_step
#print axioms HeightTests.tendsto_canonicalHeight
#print axioms HeightTests.exists_abs_naiveHeight_sub_canonicalHeight_le
#print axioms HeightTests.canonicalHeight_nonneg
#print axioms HeightTests.canonicalHeight_parallelogram
#print axioms HeightTests.canonicalHeight_zero
#print axioms HeightTests.canonicalHeight_two_nsmul
#print axioms HeightTests.canonicalHeight_neg
#print axioms HeightTests.canonicalHeight_nsmul
#print axioms HeightTests.canonicalHeight_zsmul
#print axioms HeightTests.neronTatePairing_self
#print axioms HeightTests.neronTatePairing_comm
#print axioms HeightTests.neronTatePairing_add_left
#print axioms HeightTests.neronTatePairing_add_right
#print axioms HeightTests.neronTatePairing_zsmul_right
#print axioms HeightTests.neronTatePairing_zsmul_left
#print axioms HeightTests.pairingHom_apply
#print axioms HeightTests.neronTatePairing_eq_zero_of_torsion_left
#print axioms HeightTests.neronTatePairing_eq_zero_of_torsion_right
#print axioms HeightTests.canonicalHeight_eq_zero_iff
#print axioms HeightTests.canonicalHeight_eq_zero_iff_rat
#print axioms HeightTests.canonicalHeight_eq_zero_iff_numberField
#print axioms HeightTests.mem_torsion_iff
#print axioms HeightTests.abs_det_gram_eq_same_index
#print axioms HeightTests.abs_det_gram_eq
#print axioms HeightTests.regulator_eq_of_basis
#print axioms HeightTests.regulator_eq_canonicalHeight
#print axioms HeightTests.regulator_eq_one_of_finrank_eq_zero
#print axioms HeightTests.pairingNoHalf_self
#print axioms HeightTests.pairingNoHalf_self_ne
