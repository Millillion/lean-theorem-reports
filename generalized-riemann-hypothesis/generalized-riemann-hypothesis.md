# Generalized and extended Riemann hypotheses

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The results alone: [generalized](generalized-riemann-hypothesis.ptd) and [extended](extended-riemann-hypothesis.ptd).*

**Claim:** the Riemann hypothesis says that every zero of the zeta function, apart from the trivial ones, has real part 1/2. Two well-known, stronger versions are also true:

- **Generalized:** the same holds for the *L*-function of every primitive Dirichlet character. The zeta function is the simplest of these.
- **Extended:** the same holds for the zeta function of every number field, for its zeros with real part between 0 and 1. The ordinary zeta function belongs to the simplest field, the rational numbers.

**Verdict:** the generalized hypothesis is proven beyond a reasonable doubt. The extended one is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- For the extended hypothesis, we found no expert who has said, in their own words, that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not whether people can follow it. We found no sign that OpenAI's paper has been peer reviewed.
- The extended theorem speaks of any function that extends the field's zeta series. It doesn't say that one exists, but Erich Hecke proved that long ago.

**Theorems:** `generalized_riemann_hypothesis` and `extended_riemann_hypothesis` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/ExtendedRiemannHypothesis.lean), with Lean 4.34.1 and [Mathlib `d13f23b`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612). The same file proves the ordinary Riemann hypothesis, by a different proof from [the one we checked before](../riemann-hypothesis/riemann-hypothesis.md).

```lean
def trivialZeros {q : ℕ} (χ : DirichletCharacter ℂ q) : Set ℤ :=
  if q = 1 then {-2 * (n + 1) | (n : ℕ) } else
    if χ.Odd then { -2 * n - 1 | (n : ℕ) } else
      { - 2 * n | (n : ℕ) }

theorem generalized_riemann_hypothesis (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q)
    (hχ : χ.IsPrimitive) (s : ℂ) (hs : χ.LFunction s = 0)
    (hs_nontrivial : s ∉ Int.cast '' trivialZeros χ) :
    s.re = 1 / 2

def IsDedekindZeta (K : Type*) [Field K] [NumberField K] (Z : ℂ → ℂ) : Prop :=
  DifferentiableOn ℂ Z {1}ᶜ ∧ ∀ s : ℂ, 1 < s.re → Z s = NumberField.dedekindZeta K s

def ExtendedRiemannHypothesis (K : Type*) [Field K] [NumberField K] : Prop :=
  ∀ Z : ℂ → ℂ, IsDedekindZeta K Z → ∀ s : ℂ, 0 < s.re → s.re < 1 → Z s = 0 → s.re = 1 / 2

theorem extended_riemann_hypothesis (K : Type*) [Field K] [NumberField K] :
    ExtendedRiemannHypothesis K
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Sources: Wikipedia on [the generalized and extended hypotheses](https://en.wikipedia.org/wiki/Generalized_Riemann_hypothesis), and [OpenAI's paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf), Theorem 1.1.
- **1.2** We read both statements down to Mathlib's definitions, and they match. Lean's own zeta function for a number field is only the series, which means nothing where the zeros are. So the statement speaks of its extension instead, which is the usual meaning.
- **1.3** Lean proves that each statement includes the ordinary Riemann hypothesis, that the points called trivial zeros really are zeros and none lies between 0 and 1, that a number field has only one such extension, and that for the rational numbers it is the ordinary zeta function.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized both hypotheses. It found nothing missing.
- **1.5** We left out "primitive" from one statement and "0 <" from the other. Lean proves that both wrong versions are false, and a third AI, also with no hint, found both changes.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** The export is [from Andrew Sutherland](https://math.mit.edu/~drew/erh/), made from this commit. It matches the fingerprint there: `496f3f5c…`.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statements uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** The proof is for an older Lean, so we exported our statements with that Lean and used lean4lean's release for it.
- **2.6** Lean's comparator tool found that the proof proves exactly these statements and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted both theorems: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of these theorems, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: PASS for generalized, INCONCLUSIVE for extended

- **4.1** For the generalized one: David Loeffler, a number theorist who studies *L*-functions, [wrote on the Lean forum](https://leanprover.zulipchat.com/#narrow/channel/658556-Riemann-Hypothesis/topic/Discussion.3A.20Alp.C3.B6ge.20Proves.20the.20Riemann.20Hypothesis/near/642506926) that a public library has "a precise statement" of it. OpenAI's has the same text. For the extended one: not found yet. The closest is Michael Rubinstein, a number theorist at the University of Waterloo. [Rubinstein's check page](https://mrubinst.github.io/openai-erh-lean-check/) explains the statement in words. But Claude Code ran the check on that page and may have written the words, and [Rubinstein's own page](https://www.math.uwaterloo.ca/~mrubinst/openai_erh/) says that confirming the statement is "a separate matter".
- **4.2** Andrew Sutherland, a number theorist at MIT, [ran comparator](https://math.mit.edu/~drew/erh/) with five checkers on this commit, and all accepted. Rubinstein ran it too, using Claude Code.
- **4.3** Loeffler's message is from Loeffler's account on the Lean community's forum. Rubinstein's check page is linked from Rubinstein's own page at Waterloo, and Sutherland's is on MIT's site.
- **4.4** The objection we found: *[the extended statement in the public library is false](https://github.com/google-deepmind/formal-conjectures/issues/3931).* That was an older version, which used the series where it means nothing. This version uses the extension, and 1.3 shows that it is the right function.
