No. Nothing in my context besides the prompt hints at the topic, so there is nothing to quote.

**Claim.** Let α be a real algebraic number and κ > 2 real. Then only finitely many rationals ξ satisfy |ξ − α| ≤ H(ξ)^(−κ).

**Notions.**
- `IsAlgebraic ℚ α`: α is a root of a nonzero rational polynomial. Rational α is allowed.
- `mulHeight₁ ξ`: the multiplicative height. For ξ = p/q in lowest terms (q > 0) it is max(|p|, q) ≥ 1, so H(0) = 1.
- The power is a real power with positive base, so there are no junk values.

**Edge cases.** If α is rational, ξ = α is in the set, but it is one element. Any other ξ has |ξ − α| ≥ 1/(bH), where b is α's denominator, which bounds H. The non-strict ≤ is harmless.

**Strength.** It is not vacuous. Since H ≥ q, it is formally weaker than the version with q^(−κ) for each fixed κ. Over all κ > 2 the two are equivalent, because H ≤ (|α|+1)q when |ξ − α| ≤ 1. Finiteness is ineffective: no height bound is given.

**Status.** True, and I see no mistake (from memory, not compiled). It is Roth's theorem (Thue–Siegel–Roth, 1955) in height form: the K = ℚ, archimedean-place case of the Roth–Lang number-field version. κ = 2 fails for irrational algebraic |α| < 1, by Dirichlet.
