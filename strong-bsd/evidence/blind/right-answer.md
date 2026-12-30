No. Nothing in my context besides your prompt hints at the subject; the rest is generic web-reading instructions and unrelated connector notes, so there is nothing to quote.

**Verdict:** `P` is exactly the Birch and Swinnerton-Dyer conjecture over ℚ (rank part plus strong leading-coefficient formula, including finiteness of Sha). I found no deviation in any constant, power of 2 or sign.

**What `P` says.** For every Weierstrass curve W/ℚ with Δ ≠ 0 (E(ℚ) finitely generated is a vacuous hypothesis), L(E,s) = Σ aₙn⁻ˢ on Re s > 3/2 extends to a meromorphic G on ℂ with

ord_{s=1} G = rank E(ℚ), Ш finite, and lim_{s→1} G(s)/(s−1)^r = Ω · Reg · #Ш · ∏ₚcₚ / (√|d_ℚ| · #E(ℚ)_tors²), where d_ℚ = 1.

**Definitions and normalisations**
- `A1`/`A2`/`A3`: good, multiplicative, split multiplicative reduction of a minimal model. `A3` asks that c₄t² + a₁c₄t − (54b₆ − 3b₂b₄ + a₂c₄) split over the residue field. This is c₄ times the tangent-slope polynomial t² + a₁t − (a₂ + 3x₀) at the node x₀ = (18b₆ − b₂b₄)/c₄. I derived this by hand and tested it on y² = (x−r)²(x+s); I did not compare it with Mathlib's `Reduction.lean`.
- `B`: 1 − aT + qT² with a = q + 1 − #E(F_q) (point at infinity counted); 1 − T split; 1 + T nonsplit; 1 additive.
- `D`, `F`: the Euler product ∏ₚ 1/Bₚ(p⁻ˢ) as a Dirichlet series. This is character-for-character Mathlib's `WeierstrassCurve.localPolynomial` / `LFunction`.
- `G1`, `G2`: exponent of the minimal discriminant at v, and the minimal discriminant ideal.
- `H1` = 2∫_ℝ dx/√Ψ₂Sq(x), with integrand 0 where Ψ₂Sq ≤ 0. Mathlib: `Ψ₂Sq = 4X³ + b₂X² + 2b₄X + b₆`, congruent to (2y + a₁x + a₃)². So `H1` = ∫_{E(ℝ)}|dx/(2y + a₁x + a₃)| over all of E(ℝ), both components; the 2 counts the two y-values.
- `H2` = 4∫_ℂ dA/|Ψ₂Sq|: unused over ℚ.
- `H3` = (|N(Δ)|/N(𝔇_min))^{1/12} · ∏ periods. With Δ_W = u¹²Δ_min this multiplies by |u|, giving the period of the Néron differential; exponent and direction are right.
- `J1` = lim h(2ⁿP)/4ⁿ. Mathlib: `Point.naiveHeight P := logHeight P.xRep`, the log height of the x-coordinate with no factor ½. So `J1` = 2ĥ in Silverman's normalisation.
- `J2` = (J1(P+Q) − J1(P) − J1(Q))/2 = ĥ(P+Q) − ĥ(P) − ĥ(Q), the standard Néron–Tate pairing with ⟨P,P⟩ = 2ĥ(P). The 4ⁿ and /2 are consistent.
- `J3` = |det| of the Gram matrix on a basis of E(ℚ)/tors: the standard regulator.
- `M1`, `M2`, `M3`: E₀(K_v), the index [E(K_v):E₀(K_v)], and the Tamagawa product on the minimal model.
- `S3`: Ш = ker(H¹(ℚ, E(ℚ̄)) → ∏_v H¹(ℚ_v, E)) over all finite and infinite places.
- `N`: the right-hand side above.

**Caveats**
- I did not open the `AdmissibleAbsValues ℚ` instance; I assumed it gives the usual h(a/b) = log max(|a|,|b|).
- I took `eulerProduct`, `ofPowerSeries` and `meromorphicTrailingCoeffAt` at their documented meaning.
- `H2` and the number-field generality are untested by `P`.

**Pages read**
- https://leanprover-community.github.io/mathlib4_docs/Mathlib/AlgebraicGeometry/EllipticCurve/DivisionPolynomial/Basic.html (first 39,869 characters verbatim, which contain the `Ψ₂Sq` definition; the rest was not needed)
- https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/NumberTheory/Height/EllipticCurve.lean
- https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean
- Directory listings on the same repository: `Mathlib/AlgebraicGeometry/EllipticCurve`, its `Affine` subdirectory, and `Mathlib/NumberTheory/Height`.
