# The circulant Hadamard conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [circulant-hadamard.ptd](circulant-hadamard.ptd).*

**Claim:** fill a square grid with +1 and −1, so that any two different rows agree in exactly half of the places. This is called a Hadamard matrix, and there are many. Now also ask that each row is the row above it, moved one step to the right, with the last number wrapping around to the front. Here is one of size 4: its first row is −1, 1, 1, 1. Herbert Ryser conjectured in 1963 that there is none that is larger. This theorem says so: the only sizes are 1 and 4.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.CirculantHadamard.exists_iff_order_one_or_four` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/CirculantHadamard.lean):

```lean
def IsSign {R : Type u} [One R] [Neg R] (x : R) : Prop :=
  x = 1 ∨ x = -1

abbrev RealMatrix (n : ℕ) := Matrix (Fin n) (Fin n) ℝ

def IsCirculant {n : ℕ} (H : RealMatrix n) : Prop :=
  ∃ h : Fin n → ℝ, ∀ i j, H i j = h (j - i)

def IsSignHadamard {n : ℕ} (H : RealMatrix n) : Prop :=
  (∀ i j, IsSign (H i j)) ∧
    H * H.transpose = (n : ℝ) • (1 : RealMatrix n)

def ExistsRealCirculantHadamard (n : ℕ) : Prop :=
  ∃ H : RealMatrix n, IsCirculant H ∧ IsSignHadamard H

theorem exists_iff_order_one_or_four (n : ℕ) (hn : 0 < n) :
    ExistsRealCirculantHadamard n ↔ n = 1 ∨ n = 4
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the conjecture](https://en.wikipedia.org/wiki/Ryser%27s_conjecture_on_circulant_Hadamard_matrices), which also names OpenAI's result.
- **1.2** We read the statement and its five definitions. The rest is Mathlib's own.
- **1.3** Lean proves that "circulant" means that each row is the row above it moved one step, that "Hadamard" means what it should, that size 4 works, and that size 2 doesn't.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It said "this is the circulant Hadamard conjecture (Ryser, 1963)", and "I see no trick".
- **1.5** We made a wrong version that forgets "circulant". Lean proves that it is false because of size 2, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 68 `.lean` files that the proof needs, about 9,500 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/38017370880/CirculantHadamard.json) on this proof, and both accepted.
- **4.3** Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. [Wikipedia's page](https://en.wikipedia.org/wiki/Ryser%27s_conjecture_on_circulant_Hadamard_matrices) says that in November it had not been independently verified. Toledo's run and this one do that for the Lean proof.
