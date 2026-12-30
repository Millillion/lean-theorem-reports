No. Nothing in my context besides this prompt hints at the statement's subject, so there is nothing to quote.

**Claim:** every open, simply connected, proper subset Ω of ℂ admits a holomorphic bijection onto the open unit disc, with nonvanishing derivative on Ω.

**Notions**
- `IsSimplyConnected Ω`: Ω as a subspace is a simply connected space. In Mathlib this includes path-connected and nonempty. That matters: for Ω = ∅ the conclusion would fail.
- `Ω ≠ univ`: necessary, by Liouville. Unbounded Ω is allowed.
- `BijOn`: f maps Ω into the disc, injectively and onto.
- `f : ℂ → ℂ` is total, but its values outside Ω are unconstrained.
- `DifferentiableOn` on an open set means holomorphic, so `deriv` is the true derivative there, not the junk value 0.

**Strength:** not vacuous (e.g. the disc, a half-plane). The derivative clause is redundant, since injective holomorphic maps have nonzero derivative. Holomorphy of the inverse is unstated but follows. No normalisation (f(z₀) = 0, f′(z₀) > 0) or uniqueness is claimed; the normalisation can be arranged by composing with a disc automorphism.

**Status:** true and known. It is exactly the existence part of the Riemann mapping theorem. I find no mistake.

From memory; I did not compile it or check Mathlib's current definitions.
