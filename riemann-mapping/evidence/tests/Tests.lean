import Mathlib
import Narrow
/-! Tests of the statement of the Riemann mapping theorem (step 1.3 and 1.5). None of this uses Tau Ceti's proof. -/
open Set Metric

def RMT : Prop := ∀ {Ω : Set ℂ}, IsOpen Ω → IsSimplyConnected Ω → Ω ≠ univ →
    ∃ f : ℂ → ℂ, BijOn f Ω (ball 0 1) ∧ DifferentiableOn ℂ f Ω ∧ ∀ z ∈ Ω, deriv f z ≠ 0

/-- Convex nonempty sets are simply connected in Mathlib's sense. -/
theorem convex_sc {s : Set ℂ} (h : Convex ℝ s) (hn : s.Nonempty) : IsSimplyConnected s := by
  have := h.contractibleSpace hn
  show SimplyConnectedSpace s
  infer_instance

/-- The hypotheses are possible: the upper half-plane satisfies them, and so does the disc. -/
theorem halfplane_ok : IsOpen {z : ℂ | 0 < z.im} ∧ IsSimplyConnected {z : ℂ | 0 < z.im} ∧ {z : ℂ | 0 < z.im} ≠ univ := by
  refine ⟨isOpen_lt continuous_const Complex.continuous_im, convex_sc (convex_halfSpace_im_gt 0) ⟨Complex.I, by simp⟩, ?_⟩
  intro h
  have : (0 : ℂ) ∈ {z : ℂ | 0 < z.im} := h ▸ mem_univ _
  simp at this

theorem disc_ok : IsOpen (ball (0:ℂ) 1) ∧ IsSimplyConnected (ball (0:ℂ) 1) ∧ ball (0:ℂ) 1 ≠ univ := by
  refine ⟨isOpen_ball, convex_sc (convex_ball 0 1) ⟨0, by simp⟩, ?_⟩
  intro h
  have : (2 : ℂ) ∈ ball (0:ℂ) 1 := h ▸ mem_univ _
  norm_num [mem_ball_zero_iff] at this

/-- Known value: for the disc, the identity works. -/
theorem disc_id : ∃ f : ℂ → ℂ, BijOn f (ball 0 1) (ball 0 1) ∧ DifferentiableOn ℂ f (ball 0 1) ∧ ∀ z ∈ ball (0:ℂ) 1, deriv f z ≠ 0 :=
  ⟨id, bijOn_id _, differentiableOn_id, fun z _ => by simp⟩

/-- The empty set is not simply connected, so it needs no hypothesis of its own. -/
theorem empty_not : ¬ IsSimplyConnected (∅ : Set ℂ) := fun h => by simpa using h.nonempty

/-- Consequence: any two such regions can be mapped onto each other by a holomorphic bijection's composite with an inverse. -/
theorem two_regions (H : RMT) {U V : Set ℂ} (hU : IsOpen U) (hU' : IsSimplyConnected U) (hU'' : U ≠ univ)
    (hV : IsOpen V) (hV' : IsSimplyConnected V) (hV'' : V ≠ univ) : ∃ g : ℂ → ℂ, BijOn g U V := by
  obtain ⟨f, hf, -, -⟩ := H hU hU' hU''
  obtain ⟨k, hk, -, -⟩ := H hV hV' hV''
  exact ⟨Function.invFunOn k V ∘ f, (hk.symm hk.invOn_invFunOn.symm).comp hf⟩

/-- The whole plane has no such map (Liouville), so the condition `Ω ≠ univ` is needed. -/
theorem plane_has_none : ¬ ∃ f : ℂ → ℂ, BijOn f univ (ball 0 1) ∧ DifferentiableOn ℂ f univ := by
  rintro ⟨f, hb, hd⟩
  have hd' : Differentiable ℂ f := differentiableOn_univ.1 hd
  have hbd : Bornology.IsBounded (range f) :=
    isBounded_ball.subset (by rintro _ ⟨z, rfl⟩; exact hb.mapsTo (mem_univ z))
  have h01 := hd'.apply_eq_apply_of_bounded hbd 0 1
  exact zero_ne_one (hb.injOn (mem_univ _) (mem_univ _) h01)

/-- Step 1.5: the wrong version, without `Ω ≠ univ`, is false. -/
theorem wrong_is_false : ¬ ∀ {Ω : Set ℂ}, IsOpen Ω → IsSimplyConnected Ω →
    ∃ f : ℂ → ℂ, BijOn f Ω (ball 0 1) ∧ DifferentiableOn ℂ f Ω ∧ ∀ z ∈ Ω, deriv f z ≠ 0 := by
  intro H
  obtain ⟨f, hb, hd, -⟩ := H isOpen_univ (convex_sc convex_univ ⟨0, mem_univ _⟩)
  exact plane_has_none ⟨f, hb, hd⟩

#print axioms halfplane_ok
#print axioms disc_ok
#print axioms disc_id
#print axioms empty_not
#print axioms two_regions
#print axioms wrong_is_false

/-- The statement compared by comparator is the one tested here, by definition. -/
theorem same_statement : Narrow ↔ RMT := Iff.rfl
#print axioms same_statement
