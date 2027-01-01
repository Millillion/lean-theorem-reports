# The Gaussian moat problem

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [gaussian-moat.ptd](gaussian-moat.ptd).*

**Claim:** imagine that the prime numbers are stones in a river, at 2, 3, 5, 7, 11 and so on. Can you walk forever, if your steps can't be longer than some fixed length? No, because the gaps between primes get as long as you like.

Now try it in two directions. The Gaussian integers are numbers with two parts, laid out like the corners on squared paper, and some of them are prime too. Can you walk forever on those, never standing on the same one twice? Basil Gordon asked this in 1962. The theorem says no: however long your steps are, you will come to a moat that you can't cross.

It also says more. For each length of step, there is one limit on how many primes you can reach, wherever you start.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.GaussianMoat.fullMain` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/GaussianMoat.lean):

```lean
def MainEndpoint : Prop :=
  ∀ (D : ℝ) (z : ℕ → GaussianInt),
    (∀ t, Irreducible (z t)) → Function.Injective z →
    (∀ t, dist (z (t + 1) : ℂ) (z t : ℂ) ≤ D) → False

def UniformEndpoint : Prop :=
  ∀ D : ℝ, ∃ B : ℕ,
    (∀ p : PrimeVertex, (component D p).Finite ∧ (component D p).ncard ≤ B) ∧
    (∀ (n : ℕ) (z : Fin n → GaussianInt),
      (∀ i, Irreducible (z i)) → Function.Injective z →
      (∀ i j : Fin n, j.val = i.val + 1 → dist (z j : ℂ) (z i : ℂ) ≤ D) →
      n ≤ B)

theorem fullMain : MainEndpoint ∧ UniformEndpoint
```

`MainEndpoint` is the moat problem. `D` is the longest step, and `z` is the walk. `UniformEndpoint` is the stronger part.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the problem](https://en.wikipedia.org/wiki/Gaussian_moat).
- **1.2** We read the statement and its five short definitions. The rest is Mathlib's own.
- **1.3** Lean proves that the distances are the usual ones, that `Irreducible` means prime here, and that the first part says exactly that no such walk exists.
- **1.4** A second AI (Claude Fable 5.2) saw only the Lean, with no hint. It said that the first part "is the Gaussian moat problem" and that the whole theorem "is strictly stronger". It found the definitions sound. It wasn't sure that the stronger part is true, but couldn't find a reason against it.
- **1.5** We made a wrong version that lets you stand on the same prime twice. Lean proves that it is false, because you could just stand still. A third AI (Claude Fable 5.2), also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 41 `.lean` files that the proof needs, about 12,700 lines. In two files, we changed four lines so that they work with the newer Mathlib, which changed its definition of a fair coin. We added one file with the old definition, copied from the older Mathlib. Every change is in [the patch](gaussian-moat.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. [MathWorld](https://mathworld.wolfram.com/GaussianMoatProblem.html) describes both parts of OpenAI's result in the same way as we do, but it doesn't discuss the Lean statement.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38019899278/GaussianMoat.json) on this proof, and both accepted.
- **4.3** Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. The [Erdős Problems site](https://www.erdosproblems.com/952) says that OpenAI's paper claims the opposite answer, but that seems to be a slip: the paper it links to says that no such walk exists.
