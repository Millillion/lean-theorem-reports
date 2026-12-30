import FCStrongBSD

/-! Only finitely many primes contribute to the two infinite products in the formula, so Lean's rule
"an infinite product with infinitely many factors is 1" never applies. -/

open WeierstrassCurve IsDedekindDomain IsDiscreteValuationRing NumberField
open IsDedekindDomain.HeightOneSpectrum

namespace FiniteTests

/-- If the equation is integral with unit discriminant at a prime, the minimal equation has unit
discriminant there. -/
theorem minimal_Δ {R K : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] [Field K]
    [Algebra R K] [IsFractionRing R K] (W : WeierstrassCurve K) [hW : WeierstrassCurve.IsIntegral R W]
    (h : (maximalIdeal R).valuation K W.Δ = 1) :
    (maximalIdeal R).valuation K (W.minimal R).Δ = 1 := by
  have hm : IsMinimal R (W.minimal R) := inferInstance
  have hC : (W.exists_isMinimal R).choose⁻¹ • W.minimal R = W := inv_smul_smul _ _
  have h1 := hm.val_Δ_maximal.2 (j := (W.exists_isMinimal R).choose⁻¹) (by show WeierstrassCurve.IsIntegral R (_ • W.minimal R); rw [hC]; exact hW)
  simp only [one_smul, hC] at h1
  have h2 : (valuation_Δ_aux R W : WithZero (Multiplicative ℤ)) = 1 := by
    rw [valuation_Δ_aux_eq_of_isIntegral, h]
  have h3 : valuation_Δ_aux R (W.minimal R) ≤ valuation_Δ_aux R W := by
    rw [← Subtype.coe_le_coe, h2]; exact (valuation_Δ_aux R (W.minimal R)).2
  have h4 := le_antisymm h3 (h1 h3)
  rw [← valuation_Δ_aux_eq_of_isIntegral, h4, h2]

variable {K : Type*} [Field K] [NumberField K]

/-- Outside a finite set of primes, the minimal equation at `v` has unit discriminant. -/
theorem good_almost_everywhere (E : WeierstrassCurve K) (hE : E.Δ ≠ 0) :
    {v : HeightOneSpectrum (𝓞 K) | (maximalIdeal (v.adicCompletionIntegers K)).valuation
      (v.adicCompletion K) ((E⁄(v.adicCompletion K)).minimal (v.adicCompletionIntegers K)).Δ ≠ 1}.Finite := by
  refine (((Support.finite (𝓞 K) E.a₁).union (Support.finite (𝓞 K) E.a₂)).union
    (((Support.finite (𝓞 K) E.a₃).union (Support.finite (𝓞 K) E.a₄)).union
    ((Support.finite (𝓞 K) E.a₆).union (Support.finite (𝓞 K) E.Δ⁻¹)))).subset ?_
  intro v hv
  by_contra hn
  simp only [Set.mem_union, not_or, Support, Set.mem_ofPred_eq, not_lt] at hn
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, h6, hd⟩ := hn
  have lift (x : K) (hx : v.valuation K x ≤ 1) :
      ∃ r, algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) r =
        algebraMap K (v.adicCompletion K) x :=
    ⟨⟨algebraMap K (v.adicCompletion K) x, by
      rw [mem_adicCompletionIntegers]; exact (valuedAdicCompletion_eq_valuation' v x).trans_le hx⟩, rfl⟩
  have hi : WeierstrassCurve.IsIntegral (v.adicCompletionIntegers K) (E⁄(v.adicCompletion K)) :=
    isIntegral_of_exists_lift _ (lift _ h1) (lift _ h2) (lift _ h3) (lift _ h4) (lift _ h6)
  refine hv (minimal_Δ _ (le_antisymm ?_ ?_))
  · obtain ⟨r, hr⟩ := Δ_integral_of_isIntegral (v.adicCompletionIntegers K) (E⁄(v.adicCompletion K))
    rw [← hr]; exact valuation_le_one _ r
  · obtain ⟨r, hr⟩ := lift _ hd
    have h5 : (maximalIdeal (v.adicCompletionIntegers K)).valuation (v.adicCompletion K)
        (algebraMap (v.adicCompletionIntegers K) (v.adicCompletion K) r) ≤ 1 := valuation_le_one _ r
    rw [hr, map_inv₀, map_inv₀] at h5
    have h0 : (maximalIdeal (v.adicCompletionIntegers K)).valuation (v.adicCompletion K)
        (algebraMap K (v.adicCompletion K) E.Δ) ≠ 0 := by simpa using hE
    rw [show (E⁄(v.adicCompletion K)).Δ = algebraMap K (v.adicCompletion K) E.Δ from E.map_Δ _]
    exact (inv_le_one₀ (zero_lt_iff.2 h0)).1 h5

theorem minimalDiscriminant_finite (E : WeierstrassCurve K) (hE : E.Δ ≠ 0) :
    {v : HeightOneSpectrum (𝓞 K) | E.minimalDiscriminantExponent v ≠ 0}.Finite := by
  refine (good_almost_everywhere E hE).subset fun v hv h => hv ?_
  rw [minimalDiscriminantExponent, h]; simp

theorem hasGoodReduction_finite (E : WeierstrassCurve K) (hE : E.Δ ≠ 0) :
    {v : HeightOneSpectrum (𝓞 K) | ¬ ((E⁄(v.adicCompletion K)).minimal
      (v.adicCompletionIntegers K)).HasGoodReduction (v.adicCompletionIntegers K)}.Finite := by
  refine (good_almost_everywhere E hE).subset fun v hv h => hv ?_
  exact { (inferInstance : IsMinimal (v.adicCompletionIntegers K) _) with goodReduction := h }

end FiniteTests

#print axioms FiniteTests.minimalDiscriminant_finite
#print axioms FiniteTests.hasGoodReduction_finite
