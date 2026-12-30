import Mathlib

-- An honest, simple theorem about the same points: adding the point at infinity changes nothing.
theorem honest {F : Type*} [Field F] [DecidableEq F] {W : WeierstrassCurve.Affine F} (P : W.Point) : P + 0 = P := add_zero P
