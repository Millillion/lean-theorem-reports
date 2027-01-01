# VP ≠ VNP

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [vp-vnp.ptd](vp-vnp.ptd).*

**Claim:** this is the algebra version of P ≠ NP. A polynomial is a formula like *xy* + 3*z*. Some large polynomials can be worked out in few steps, where each step adds or multiplies two earlier results. VP is the class of those. VNP is a larger class: the ones that you get from VP by adding up the values for every way to set some letters to 0 or 1, even when there are far too many ways to go through.

In 1979, Leslie Valiant conjectured that the two classes are different: some polynomials in VNP have no short cut. The theorem says so, for every kind of number that has the usual four operations. It doesn't settle P ≠ NP itself. OpenAI published its own Lean proof within hours of this one. We didn't check that one.

**Verdict:** proven beyond a reasonable doubt.

**What doubt remains:**

- AI is on every side, and here it's even the same company: a Claude model from Anthropic found and wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not Anthropic's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `Solution.separation` in [Kim Morrison's copy](https://github.com/kim-em/vp-vnp/blob/a71de8404b1f212991a10c6365677dd611ca79ed/Challenge.lean) of [Anthropic's proof](https://github.com/anthropics/formal-math/tree/918c8e2778aee18b0283dc5a33ed39ab3cd63a96/vp-vnp):

```lean
def Computes {R : Type u} {V : Type} [CommSemiring R] (f : MvPolynomial V R) (s : ℕ) : Prop :=
  ∃ l : ℕ → MvPolynomial V R,
    (∀ k < s, (∃ v : V, l k = X v) ∨ (∃ a : R, l k = C a) ∨
      (∃ i < k, ∃ j < k, l k = l i + l j) ∨ (∃ i < k, ∃ j < k, l k = l i * l j)) ∧
    ∃ k < s, l k = f

def VP (F : Type u) [CommSemiring F] : Set (Family F) :=
  {f | ∃ a : ℕ, ∀ n, Fintype.card (f.vars n) ≤ n ^ a + a ∧ (f.poly n).totalDegree ≤ n ^ a + a ∧
    Computes (f.poly n) (n ^ a + a)}

def VNP (F : Type u) [CommSemiring F] : Set (Family F) :=
  {f | ∃ (r : ℕ → ℕ) (g : ∀ n, MvPolynomial (f.vars n ⊕ Fin (r n)) F),
    ({ vars := fun n => f.vars n ⊕ Fin (r n), poly := g } : Family F) ∈ VP F ∧
      ∀ n, f.poly n = ∑ e : Fin (r n) → Bool, aeval (Sum.elim X fun i => if e i then 1 else 0) (g n)}

def Separation : Prop := ∀ (F : Type u) [Field F], VP F ⊂ VNP F

theorem separation : Separation
```

`⊂` says that VP is a part of VNP, but not all of it. The same file has four more theorems, which say how many steps are needed. We checked them in the same run.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the problem](https://en.wikipedia.org/wiki/VP_vs._VNP_problem).
- **1.2** We read the statement and everything it uses. All of it is above, except `Family`, which is a list of polynomials, one for each number *n*. The rest is Mathlib's own.
- **1.3** Lean proves that every polynomial can be worked out in some number of steps, that one step gives only a letter or a constant, and that the theorem means both things: VP lies inside VNP, and something in VNP isn't in VP.
- **1.4** A second AI (Claude Fable 5.2) saw only the Lean, with no hint. It said that this is VP ≠ VNP "in its strongest usual form", and found no flaw.
- **1.5** We made a wrong version of VNP that forgets that the polynomials must come from VP. Lean proves that the theorem then becomes true for a trivial reason, and a third AI (Claude Fable 5.2), also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** [One export was published](https://proofsandreasons.io/vp-vnp-oleans.html), but its server didn't answer.
- **2.2** We copied the 323 `.lean` files of Kim Morrison's copy, which works with a newer Lean than Anthropic's. In 13 of them, we changed 37 lines, and we added five short lemmas, so that they work with the final Mathlib of that version. Every change is in [the patch](vp-vnp.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. We used Lean 4.37.0 with [Mathlib `b19a33d`](https://github.com/leanprover-community/mathlib4/tree/b19a33db3379b26e9dd8e640ee93c4f0548fca0a).
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: PASS

- **4.1** Sébastien Tavenas, who [does research on exactly this subject](https://tavenas.pages.math.cnrs.fr/home.html) at France's national research center, [wrote on Lean's forum](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/VNP.20.21.3D.20VP.20in.20Lean/near/643186920) that "the statements are exactly the same as the standard definitions" and "look completely fine to me".
- **4.2** Kim Morrison, who works on Lean and Mathlib, [ran comparator on this proof](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/VNP.20.21.3D.20VP.20in.20Lean/near/643096698) and reported that con-leche, con-ron and lean4lean accepted it. Morrison also [published a run](https://github.com/kim-em/vp-vnp/actions/runs/45307912211) in which con-leche, con-ron and nanoda accepted. Both runs were on Morrison's copy, without our small changes.
- **4.3** The forum account under Tavenas's name uses the university email address on Tavenas's home page. Morrison's run is on the GitHub account that carries Morrison's name.
- **4.4** We found no objection to the proof.
