# The Unique Games Conjecture

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [unique-games.ptd](unique-games.ptd).*

**Claim:** here is a puzzle. Give each dot on a page one of a fixed set of labels. Each line between two dots has a rule, which says which label at one end goes with which label at the other. Obey as many rules as you can.

In 2002, Subhash Khot conjectured that this can be extremely hard. Suppose that you only have to tell two kinds of puzzle apart: those where almost all the rules can be obeyed at once, and those where almost none can. The conjecture says that even this is as hard as the hardest problems in NP, a large class of problems whose answers are easy to check.

It matters because of what follows from it. If P isn't NP, then for many practical problems, the best fast methods that we already have can't be improved.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.UniqueGamesTheorem.theorem11` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/UniqueGamesTheorem.lean):

```lean
structure BinaryGapReduction (ε δ : ℝ) where
  alphabet : Nat
  construct : List Bool → Instance alphabet
  computation : Turing.TM2ComputableInPolyTime (id : List Bool → List Bool)
    Complexity.gameBits construct
  completeness : ∀ input, BinaryLanguage.language input →
    ∃ labeling, 1 - ε ≤
      (countSatisfied labeling (construct input).constraints : ℝ) /
        (construct input).constraints.length
  soundness : ∀ input, ¬BinaryLanguage.language input →
    ∀ labeling, (countSatisfied labeling (construct input).constraints : ℝ) /
      (construct input).constraints.length ≤ δ
  -- and seven more parts, which make the theorem stronger

theorem theorem11 (ε δ : ℝ)
    (hε : 0 < ε) (hεhalf : ε < 1 / 2)
    (hδ : 0 < δ) (hδhalf : δ < 1 / 2) :
    Nonempty (Explicit.MachineOutputContract.BinaryGapReduction ε δ)
```

It says that a fast program, `construct`, turns every 3SAT problem into such a puzzle. 3SAT is a standard hardest problem in NP. If the answer to the 3SAT problem is yes, then all but a share `ε` of the rules can be obeyed. If it is no, then at most a share `δ` can. Both shares can be as small as you like.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [Wikipedia's page on the conjecture](https://en.wikipedia.org/wiki/Unique_games_conjecture).
- **1.2** We read the statement and everything it uses, about 220 lines. Fast programs are defined by Mathlib.
- **1.3** Lean proves that every 3SAT problem can be given to `construct`, that `countSatisfied` counts the rules that are obeyed, that each rule matches the labels one to one, and that the theorem says what is explained above, for all `ε` and `δ` above 0.
- **1.4** A second AI (Claude Fable 5.2) saw only the Lean, with no hint. It said "It is the Unique Games Conjecture (Khot 2002)", and that the theorem is "formally at least as strong as the conjecture".
- **1.5** We made a wrong version that allows a `δ` below 0. Lean proves that it is false, because a share can't be below 0. A third AI (Claude Fable 5.2), also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 478 `.lean` files that the proof needs, about 186,800 lines. In three files, we changed 80 lines, only to rename a variable called `given`, because newer versions of Lean reserve that word. In a fourth file, we removed two lines that the newer Mathlib no longer needs. Every change is in [the patch](unique-games.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs. nanoda ran out of room at first, which is [a known problem](https://github.com/ammkrn/nanoda_lib/issues/61) with this proof. So we ran it again with the newer version that comes with Lean 4.37.0, which has more room.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The closest is [a note](https://github.com/fortnow/AI-Papers/blob/main/unique-games-theorem-expository.pdf) published by Lance Fortnow, a well-known expert on the theory of computing. It explains what this Lean statement says. But it was "prepared with Claude", so we can't tell whether Fortnow checked that part.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs/42542204488/UniqueGamesTheorem.json) on this proof, and both accepted.
- **4.3** Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. In November, four experts, [Joshua Brakensiek, Neng Huang, Aaron Potechin and Uri Zwick](https://arxiv.org/abs/2611.38240), wrote: "To the best of our knowledge it has not been independently verified yet."
