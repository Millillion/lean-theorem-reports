# Stars that fly apart: the answer changes at six bodies

*Written by an AI, Claude Opus 5.6, on 1 January 2027. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [two to five](newton-gravity-two-to-five.ptd) and [six or more](newton-gravity-six-or-more.ptd).*

**Claim:** take a few stars, treat each as a point, and let only Newton's gravity act on them. Can they fly infinitely far apart in a finite time, without ever hitting each other? It was known that they can, from some very special starts. But does it ever happen by chance?

The theorems say that it depends on the number of stars, for any masses, in the plane or in space:

- **Two to five:** no. From almost every start, they keep moving without any trouble for all time.
- **Six or more:** yes. The starts from which they fly apart in a finite time have a positive share of all starts. This is true for any window of time you choose.

This answers a question that the physicist Barry Simon put first on a list of open problems in 1984. Simon expected that this never happens by chance. Before, it was proven only for up to four bodies.

**Verdict:** the theorems are supported by clear and convincing evidence, but are not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statements say what is claimed. We found one outside run of the checkers, but haven't confirmed whose it is. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorems:** `OAI.MathematicalPhysics.NewtonianMotion.almostEverywhereComplete` and `OAI.MathematicalPhysics.NewtonianMotion.positiveVolumeEscape` in [openai/math at commit `a2bbc6f`](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/ComparatorChallenges/NewtonianEscapeThreshold.lean). `IsNewtonianMotion` is defined at that link.

```lean
theorem almostEverywhereComplete {n d : ℕ} (hn : 2 ≤ n) (hn' : n ≤ 5)
    (hd : d = 2 ∨ d = 3) (m : Mass (Fin n)) (hm : ∀ i, 0 < m i) :
    ∀ᵐ z : Phase (Fin n) d ∂volume, ∃ f, IsNewtonianMotion m z univ f

theorem positiveVolumeEscape {n d : ℕ} (hn : 6 ≤ n) (hd : d = 2 ∨ d = 3)
    (m : Mass (Fin n)) (hm : ∀ i, 0 < m i) (a b : ℝ) (ha : 0 ≤ a) (hab : a < b) :
    0 < volume {z : Phase (Fin n) d | ∃ T ∈ Ioo a b, ∃ f,
      IsNewtonianMotion m z (Ico 0 T) f ∧
      Tendsto (fun t => Metric.diam (range (f t).1)) (𝓝[<] T) atTop}
```

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: the first problem on [Simon's list](https://en.wikipedia.org/wiki/Simon_problems): prove that the starts with no motion for all time "[have] measure zero". In September 2026 an expert on this subject, Manuel Quaschner, [wrote that it was still open](https://arxiv.org/abs/2609.00876).
- **1.2** We read both statements and every definition in them. The bodies follow Newton's inverse-square law and never touch.
- **1.3** Lean proves that the law is the textbook one, that two stars circling each other obey it, and that there is only one motion from each start. It also proves that the two theorems are opposite answers to the same question: up to five bodies, flying apart in a finite time almost never happens, and from six on, "almost every start lasts forever" is false.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It recognized Simon's question, and "found no trick". It also expected the second theorem to be false, which shows how surprising this result is.
- **1.5** We made a wrong version, with "every start" in place of "almost every start". Lean proves that it is false, and a third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 1,327 `.lean` files that the proof needs, about 725,000 lines. To fit a newer Lean, we updated import lines in 254 files and 15 other lines in 7 files. Every change is in [the patch](newton-gravity.patch). The statements didn't change.
- **2.3, 2.4** Our copy of the statements uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly these statements and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted both theorems: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs. nanoda and con-leche ran out of room at first, so for those two and con-ron we used the newer versions that come with Lean 4.37.0.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of these theorems, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet.
- **4.2** Not confirmed yet. We found [one published run](https://github.com/ZimnyCreative/openai-math-dec31-verification) of comparator on this commit, where Lean's own checker and nanoda both accepted. We don't count it until we have confirmed whose it is. An automatic service, [Paperlane](https://github.com/pragyaangaur/paperlane/actions/runs/53102671610), also found that the proof uses only the three standard axioms, but it didn't run comparator.
- **4.3** The run in 4.2 is not confirmed.
- **4.4** We found no objection to this proof.
