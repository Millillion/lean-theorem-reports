# Artin's and Dedekind's conjectures

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The results alone: [Artin](artin-conjecture.ptd) and [Dedekind](dedekind-conjecture.ptd).*

**Claim:** two old conjectures about the relatives of the Riemann zeta function are true.

- **Artin's conjecture:** the symmetries of a number field give functions called Artin *L*-functions. Apart from the simplest one, none of the basic ones ever becomes infinite.
- **Dedekind's conjecture:** every number field has its own zeta function. When one field contains another, the bigger field's function divided by the smaller one's never becomes infinite.

Both were known only in special cases.

**Verdict:** both theorems are supported by clear and convincing evidence, but are not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert who has explained, in their own words, that the Lean statements say what is claimed. The one page by an expert was made with Claude's help. Everything else passed.
- AI is on every side. The proofs are by Levent Alpöge, an anonymous author and Claude. Luke Sernau shortened them, also with Claude, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof. We found no sign that a paper has been peer reviewed.

**Theorems:** `Statements.artin_holomorphy.proof` and `Statements.dedekind_conjecture.proof` in [lsernau/abc-lean at commit `6b1a33c`](https://github.com/lsernau/abc-lean/blob/6b1a33c1a32933e35fb9584b09ac00f74f4eea16/Statements.lean), with Lean 4.36.0 and [Mathlib `fc4f59e`](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842):

```lean
noncomputable def inertiaInvariants (ρ : Representation ℂ Gal(L/K) V) (Q : Ideal (𝓞 L)) :
    Submodule ℂ V :=
  invariants (ρ.comp (Q.inertia Gal(L/K)).subtype)

def IsArtinEulerFactor [NumberField K] [NumberField L] [IsGalois K L]
    (ρ : Representation ℂ Gal(L/K) V) (v : HeightOneSpectrum (𝓞 K)) (P : ℂ → ℂ) : Prop :=
  ∃ (Q : Ideal (𝓞 L)) (σ : Gal(L/K)) (F : Module.End ℂ (ρ.inertiaInvariants Q)),
    Q.IsPrime ∧ Q.LiesOver v.asIdeal ∧ IsArithFrobAt (𝓞 K) σ Q ∧
      (∀ x, (F x : V) = ρ σ x) ∧ ∀ z, P z = LinearMap.det (1 - z • F)

def artin_holomorphy : Prop :=
  ∀ {K L V : Type} [Field K] [NumberField K] [Field L] [NumberField L]
    [Algebra K L] [IsGalois K L] [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ Gal(L/K) V) [ρ.IsIrreducible] (nontrivial : ρ ≠ 1)
    {P : HeightOneSpectrum (𝓞 K) → ℂ → ℂ} (euler : ∀ v, ρ.IsArtinEulerFactor v (P v)),
    ∃ f : ℂ → ℂ, Differentiable ℂ f ∧ ∀ s : ℂ, 1 < s.re →
      HasProd (fun v ↦ (P v ((Ideal.absNorm v.asIdeal : ℂ) ^ (-s)))⁻¹) (f s)

def dedekind_conjecture : Prop :=
  ∀ (k K : Type) [Field k] [NumberField k] [Field K] [NumberField K]
    [Algebra k K],
    ∃ g : ℂ → ℂ, Differentiable ℂ g ∧
      ∀ s : ℂ, 1 < s.re → g s = dedekindZeta K s / dedekindZeta k s
```

This isn't Artin's other famous conjecture, about primitive roots. OpenAI has released its own proof of this one, which we didn't check.

## Check 1, the statement says what is claimed: PASS

- **1.1** Sources: Wikipedia on [Artin's conjecture](https://en.wikipedia.org/wiki/Artin_L-function#The_Artin_conjecture) and on [Dedekind's](https://en.wikipedia.org/wiki/Dedekind_zeta_function#Dedekind_conjecture), in its more general version.
- **1.2** We read both statements down to Mathlib's definitions, and they match. Everything is Mathlib's own except the two short definitions above, which are the usual ones for Artin's *L*-functions.
- **1.3** Lean proves that the simplest Artin *L*-function is built from the same pieces as the zeta function, and that Dedekind's conjecture includes its older form, that the Riemann zeta function divides every number field's.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint, and recognized both conjectures at full strength. It found nothing missing.
- **1.5** We made two wrong versions. One lets Artin's conjecture include the simplest function, and the other doesn't divide in Dedekind's. Lean proves that both are false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** The export is [Andrew Sutherland's](https://math.mit.edu/~drew/abc-lean/), made from this commit. It matches the fingerprint there: `fb00ea29…`. It holds 287 theorems, and we checked them all together.
- **2.2** Not needed: there is an export.
- **2.3, 2.4** Our copy of the statements uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed.
- **2.5** Not needed: the proof is for Lean 4.36.
- **2.6** Lean's comparator tool found that the proof proves exactly these statements and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted both theorems: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: no checker rejected the export.
- **3.3, 3.4** All six rejected a fake proof of these theorems, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The closest is Michael Rubinstein, a number theorist at the University of Waterloo who studies *L*-functions. [Rubinstein's page](https://mrubinst.github.io/sernau-erh-lean-check/) explains both statements in words. But Claude Code ran the check on that page and may have written the words, and the page says that "whether the definition is the right one is for the reader".
- **4.2** Rubinstein ran comparator with all six checkers on both theorems, and so did [Andrew Sutherland](https://math.mit.edu/~drew/abc-lean/), a number theorist at MIT, on all 287. All accepted.
- **4.3** Rubinstein's site is linked from [a page at Waterloo](https://www.math.uwaterloo.ca/~mrubinst/openai_erh/), and Sutherland's is on MIT's own.
- **4.4** We found no objection to these theorems. When they were first announced, on 7 December, [only the statements were public](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/New.20results.20by.20Alp.C3.B6ge.20and.20anonymous.20author/near/647947555), and people waited for the proofs. Those are out now, and they are what we checked.
