No. Nothing outside the prompt hints at it, so there is nothing to quote.

**Claim:** for every real algebraic α (rationals included) and every real κ ≥ 2, only finitely many rationals ξ satisfy |ξ − α| ≤ H(ξ)^(−κ).

**Notions** (from memory, not compiled):
- For ξ = p/q in lowest terms with q > 0, `mulHeight₁ ξ` is H(ξ) = max(|p|, q). So H ≥ 1, H(0) = 1, and the real power is harmless.
- ξ = α is allowed, adding at most one element.
- Using H instead of q shrinks the set, but near α the two are comparable, so for κ > 2 this is equivalent to the usual form.
- The hypotheses are satisfiable, so nothing is vacuous.

**Verdict: false as stated, only because κ = 2 is allowed.** Take α = √2 − 1, κ = 2. Dirichlet gives infinitely many p/q with |α − p/q| < 1/q². They tend to α ∈ (0,1), so all but finitely many have 0 < p < q, hence H = q, and the set is infinite. The same works for every algebraic irrational with |α| < 1.

At κ = 2 it does hold for rational α, and for some irrationals, e.g. the golden ratio.

**Known result:** with `2 < κ` it is exactly Roth's theorem (1955; Thue–Siegel–Roth) over ℚ, in height form, which is proved. The stated version is not a known theorem. Fix: replace `2 ≤ κ` with `2 < κ`.
