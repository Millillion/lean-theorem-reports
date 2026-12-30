import Mathlib
/-! Step 4.1: the statement Banwait commented on and Tau Ceti's say the same. Neither proof is used. -/
universe u
def TauCetiSays : Prop := ∀ {F : Type u} [Field F] [NumberField F] [DecidableEq F] {W : WeierstrassCurve.Affine F}
  [W.toAffine.IsElliptic], AddGroup.FG W.Point
def BanwaitCommentedOn : Prop := ∀ {K : Type u} [Field K] [NumberField K] [DecidableEq K] (E : WeierstrassCurve.Affine K)
  [E.IsElliptic], AddGroup.FG E.Point
theorem same : TauCetiSays.{u} ↔ BanwaitCommentedOn.{u} :=
  ⟨fun h _ _ _ _ E _ => h (W := E), fun h _ _ _ _ W _ => h W⟩
#print axioms same
