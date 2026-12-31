# Leopoldt's conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [leopoldt.ptd](leopoldt.ptd).*

**Claim:** take the ordinary fractions together with some extra numbers such as √2. This is called a number field. Its units are its "whole numbers" that divide 1, such as 1 + √2. Every unit can be made by multiplying a few basic units. The logarithms of the basic units are independent: none of them can be made from the others.

For each prime number p there is also a second kind of logarithm, called p-adic. In 1962, Heinrich-Wolfgang Leopoldt conjectured that the p-adic logarithms of the basic units are independent too. This theorem says so for every number field and every prime.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert who has publicly explained that this Lean statement says what is claimed, though we came close (see 4.1). Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.NumberTheory.Transcendence.PadicLogarithms.leopoldt` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/PadicLogarithms.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612):

```lean
theorem leopoldt :
  ∀ (F : Type) [Field F] [NumberField F] (p : ℕ) [Fact p.Prime]
    (ι : Type) [Fintype ι] (ε : ι → (𝓞 F)ˣ)
    (B : Module.Basis ι ℤ (Additive ((𝓞 F)ˣ ⧸ Units.torsion F))),
    (∀ i, Additive.ofMul (QuotientGroup.mk (ε i)) = B i) →
    (Matrix.of fun (σ : F →ₐ[ℚ] ℂ_[p]) i => log (σ (ε i))).rank = Units.rank F
```

`ε` are the basic units, and the table of their p-adic logarithms has the largest rank it can have.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the conjecture](https://en.wikipedia.org/wiki/Leopoldt%27s_conjecture).
- **1.2** We read the statement and its two short definitions, which describe the p-adic logarithm. The rest is Mathlib's own.
- **1.3** Lean proves that this logarithm exists and has only one possible value at every unit, that basic units always exist, and that the statement means exactly that their logarithms are independent.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized Leopoldt's conjecture, "neither stronger nor weaker than the standard full conjecture".
- **1.5** We made a wrong version with a larger rank. Lean proves that it is false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We downloaded [Andrew Sutherland's export](https://math.mit.edu/~drew/leopoldt/), and it matches the fingerprint there: `09f9c689…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statement with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not finished. Before this proof, William Coram, who is doing a PhD in number theory at the University of East Anglia, [wrote the conjecture in Lean and explained it](https://github.com/google-deepmind/formal-conjectures/pull/5497). We proved in Lean that Coram's statement and OpenAI's are equivalent. But Coram used an AI's help, and that version isn't in the public library yet.
- **4.2** Andrew Sutherland, a number theorist at MIT, [ran comparator with five checkers](https://math.mit.edu/~drew/leopoldt/) on this proof, and all accepted. The page says that it doesn't judge whether the statements say what is claimed.
- **4.3** Sutherland's page is on MIT's site. The GitHub account carries Coram's name.
- **4.4** We found no objection to this proof.
