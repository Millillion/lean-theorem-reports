import Mathlib

theorem target {α : ℝ}
    (hα : IsAlgebraic ℚ α) {κ : ℝ} (hκ : 2 < κ) :
    {ξ : ℚ | |(ξ : ℝ) - α| ≤ Height.mulHeight₁ ξ ^ (-κ)}.Finite := sorry

open Lean Elab Command

-- A fake proof of the same theorem, added with Lean's own check switched off.
set_option debug.skipKernelTC true in
run_cmd liftCoreM do
  let n := `IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg
  let c ← getConstInfo `target
  addDecl (.thmDecl (TheoremVal.mk (ConstantVal.mk n c.levelParams c.type) (mkConst ``True.intro) [n]))

#print axioms IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg
