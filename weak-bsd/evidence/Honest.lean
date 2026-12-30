import Mathlib

-- An honest, trivial theorem about points on elliptic curves over ℚ.
theorem honest (E : WeierstrassCurve.Affine ℚ) (P : E.Point) : P + 0 = P := add_zero P
