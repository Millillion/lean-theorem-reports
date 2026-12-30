import Mathlib
/-! Tests of the statement of Roth's theorem (step 1.3 and 1.5). None of this uses Tau Ceti's proof. -/
open Height

def Roth : Prop := ∀ {α : ℝ}, IsAlgebraic ℚ α → ∀ {κ : ℝ}, 2 < κ → {ξ : ℚ | |(ξ : ℝ) - α| ≤ mulHeight₁ ξ ^ (-κ)}.Finite

/-- What the height of a fraction is: the larger of numerator and denominator. -/
theorem height_eq (q : ℚ) : mulHeight₁ q = max (q.num.natAbs : ℝ) q.den := by
  rw [Rat.mulHeight₁_eq_max]; push_cast; rfl

/-- Known values. -/
example : mulHeight₁ (3/7 : ℚ) = 7 := by rw [height_eq]; norm_num
example : mulHeight₁ (0 : ℚ) = 1 := by rw [height_eq]; norm_num
example : mulHeight₁ (-22/7 : ℚ) = 22 := by rw [height_eq]; norm_num

/-- The hypotheses are possible: √2 is algebraic and irrational. -/
theorem sqrt2_ok : IsAlgebraic ℚ (√2 : ℝ) ∧ Irrational (√2 : ℝ) :=
  ⟨⟨Polynomial.X ^ 2 - Polynomial.C 2, Polynomial.X_pow_sub_C_ne_zero (by norm_num) _, by simp⟩, irrational_sqrt_two⟩

theorem height_le {α : ℝ} {ξ : ℚ} (h : |(ξ : ℝ) - α| ≤ 1) : mulHeight₁ ξ ≤ (|α| + 1) * ξ.den := by
  have hd : (0:ℝ) < ξ.den := by exact_mod_cast ξ.pos
  have hd1 : (1:ℝ) ≤ ξ.den := by exact_mod_cast ξ.pos
  rw [height_eq]
  refine max_le ?_ (by nlinarith [abs_nonneg α])
  have h1 : |(ξ:ℝ)| ≤ |α| + 1 := by
    calc |(ξ:ℝ)| = |((ξ:ℝ) - α) + α| := by ring_nf
      _ ≤ |(ξ:ℝ) - α| + |α| := abs_add_le _ _
      _ ≤ _ := by linarith
  have h2 : (ξ.num.natAbs : ℝ) = |(ξ:ℝ)| * ξ.den := by
    have : (ξ:ℝ) = ξ.num / ξ.den := by exact_mod_cast (Rat.num_div_den ξ).symm
    rw [this, abs_div, abs_of_pos hd, div_mul_cancel₀ _ hd.ne', Nat.cast_natAbs, Int.cast_abs]
  rw [h2]; exact mul_le_mul_of_nonneg_right h1 hd.le

/-- The consequence that matters: the textbook form of Roth's theorem follows.
Only finitely many fractions satisfy |ξ - α| < 1 / (denominator)^κ. -/
theorem textbook (H : Roth) {α : ℝ} (hα : IsAlgebraic ℚ α) {κ : ℝ} (hκ : 2 < κ) :
    {ξ : ℚ | |(ξ : ℝ) - α| < 1 / (ξ.den : ℝ) ^ κ}.Finite := by
  obtain ⟨μ, hμ, hμκ⟩ := exists_between hκ
  set C : ℝ := |α| + 1 with hC
  have hC1 : 1 ≤ C := by simp [hC]
  -- if the height is large enough, the constant is absorbed by lowering the exponent
  set B : ℝ := (C ^ κ) ^ (κ - μ)⁻¹ with hB
  have hfin : {ξ : ℚ | mulHeight₁ ξ ≤ B}.Finite := Northcott.finite_le B
  refine ((H hα hμ).union hfin).subset fun ξ hξ => ?_
  have hd1 : (1:ℝ) ≤ ξ.den := by exact_mod_cast ξ.pos
  have hlt : |(ξ : ℝ) - α| < 1 / (ξ.den : ℝ) ^ κ := hξ
  have hle1 : |(ξ : ℝ) - α| ≤ 1 := hlt.le.trans (by
    rw [div_le_one (by positivity)]; exact Real.one_le_rpow hd1 (by linarith))
  have hh := height_le hle1
  have hh1 : (1:ℝ) ≤ mulHeight₁ ξ := by rw [height_eq]; exact le_max_of_le_right hd1
  by_cases hb : mulHeight₁ ξ ≤ B
  · exact Or.inr hb
  · left
    push_neg at hb
    have hpos : (0:ℝ) < mulHeight₁ ξ := by linarith
    have h3 : C ^ κ ≤ mulHeight₁ ξ ^ (κ - μ) := by
      have : B ^ (κ - μ) ≤ mulHeight₁ ξ ^ (κ - μ) := Real.rpow_le_rpow (by positivity) hb.le (by linarith)
      rwa [hB, ← Real.rpow_mul (by positivity), inv_mul_cancel₀ (by linarith), Real.rpow_one] at this
    have h4 : mulHeight₁ ξ ^ κ ≤ C ^ κ * (ξ.den : ℝ) ^ κ := by
      rw [← Real.mul_rpow (by positivity) (by positivity)]
      exact Real.rpow_le_rpow hpos.le hh (by linarith)
    show |(ξ : ℝ) - α| ≤ mulHeight₁ ξ ^ (-μ)
    refine hlt.le.trans ?_
    rw [Real.rpow_neg hpos.le, ← one_div]
    apply one_div_le_one_div_of_le (by positivity)
    have h5 : mulHeight₁ ξ ^ κ = mulHeight₁ ξ ^ (κ - μ) * mulHeight₁ ξ ^ μ := by
      rw [← Real.rpow_add hpos]; ring_nf
    have h6 : C ^ κ * mulHeight₁ ξ ^ μ ≤ C ^ κ * (ξ.den : ℝ) ^ κ :=
      (mul_le_mul_of_nonneg_right h3 (by positivity)).trans (h5 ▸ h4)
    exact le_of_mul_le_mul_left h6 (by positivity)

/-- Step 1.5: the wrong version, with κ = 2 allowed, is false: √2 - 1 has infinitely many such approximations. -/
theorem wrong_is_false : ¬ ∀ {α : ℝ}, IsAlgebraic ℚ α → ∀ {κ : ℝ}, 2 ≤ κ → {ξ : ℚ | |(ξ : ℝ) - α| ≤ mulHeight₁ ξ ^ (-κ)}.Finite := by
  intro H
  have hirr : Irrational (√2 - 1 : ℝ) := by simpa using irrational_sqrt_two.sub_natCast 1
  have halg : IsAlgebraic ℚ (√2 - 1 : ℝ) := sqrt2_ok.1.sub isAlgebraic_one
  refine (Real.infinite_rat_abs_sub_lt_one_div_den_sq_of_irrational hirr) (((H halg le_rfl).union
    (Northcott.finite_le (h := mulHeight₁ (K := ℚ)) (3:ℝ))).subset fun ξ hξ => ?_)
  have hlt : |(√2 - 1) - (ξ:ℝ)| < 1 / (ξ.den:ℝ) ^ 2 := hξ
  have hd1 : (1:ℝ) ≤ ξ.den := by exact_mod_cast ξ.pos
  have hs1 : √2 < 1.42 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hs0 : 1.41 < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  by_cases hd : ξ.den ≤ 1
  · right
    have hden : ξ.den = 1 := le_antisymm hd ξ.pos
    have h1 : |(ξ:ℝ) - (√2 - 1)| ≤ 1 := by
      rw [abs_sub_comm]; refine hlt.le.trans ?_; rw [hden]; norm_num
    have := height_le h1
    rw [abs_of_pos (by linarith), hden] at this
    show mulHeight₁ ξ ≤ 3
    norm_num at this; linarith
  · left
    push_neg at hd
    have hd2 : (2:ℝ) ≤ ξ.den := by exact_mod_cast hd
    have hq : 1 / (ξ.den:ℝ) ^ 2 ≤ 1/4 := by
      apply one_div_le_one_div_of_le (by norm_num); nlinarith
    have habs := abs_lt.1 (hlt.trans_le hq)
    have hx0 : 0 < (ξ:ℝ) := by linarith [habs.2]
    have hx1 : (ξ:ℝ) < 1 := by linarith [habs.1]
    have hh : mulHeight₁ ξ = ξ.den := by
      rw [height_eq]; apply max_eq_right
      have hr : (ξ:ℝ) = ξ.num / ξ.den := by exact_mod_cast (Rat.num_div_den ξ).symm
      have hn0 : 0 < ξ.num := Rat.num_pos.2 (by exact_mod_cast hx0)
      have hn1 : (ξ.num:ℝ) < ξ.den := by rw [hr, div_lt_one (by linarith)] at hx1; exact hx1
      rw [Nat.cast_natAbs, abs_of_pos hn0]; exact hn1.le
    show |(ξ:ℝ) - (√2 - 1)| ≤ mulHeight₁ ξ ^ (-(2:ℝ))
    rw [hh, abs_sub_comm, Real.rpow_neg (by linarith), ← one_div]
    exact_mod_cast hlt.le

#print axioms height_eq
#print axioms sqrt2_ok
#print axioms textbook
#print axioms wrong_is_false
