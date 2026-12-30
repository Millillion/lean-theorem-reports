No. Nothing in my context besides the prompt hints at what the statement is about, so there is nothing to quote.

**Claim:** for every open, simply connected Ω ⊆ ℂ, there is a function f, holomorphic on Ω with nowhere-zero derivative there, mapping Ω bijectively onto the open unit disc.

**Notions** (Mathlib definitions from memory, not compiled)
- `IsSimplyConnected Ω`: Ω as a subspace is path-connected with trivial fundamental group. This includes nonemptiness, so Ω = ∅ is excluded.
- `BijOn`: f maps Ω into the disc, injectively and onto. Values of f outside Ω are irrelevant.
- `DifferentiableOn ℂ`: holomorphic, since Ω is open. `deriv` is therefore the true derivative on Ω, not the junk value 0.
- `deriv f z ≠ 0` is redundant: injective holomorphic maps already satisfy it. Holomorphy of the inverse is also automatic.

**Verdict: false as stated.** The hypothesis Ω ≠ ℂ is missing. Ω = `Set.univ` is open and simply connected, but a holomorphic f : ℂ → disc is bounded and entire, hence constant by Liouville, so not injective. This is the only counterexample. The hypotheses are not vacuous.

**Known result:** it is not exactly one. Adding `Ω ≠ Set.univ` gives the existence part of the Riemann mapping theorem, which is true and proved. That version omits the usual normalisation (f(z₀) = 0, f′(z₀) > 0) and uniqueness.
