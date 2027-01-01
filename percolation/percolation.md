# No percolation at the critical point

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [percolation.ptd](percolation.ptd).*

**Claim:** picture an endless grid of pipes, in two or more dimensions. Each pipe is open or blocked by chance, all with the same chance p of being open. If p is small, water poured in at one point always stops somewhere. If p is large, it can flow on forever. In between there is an exact tipping point. The claim is that at the tipping point itself, the water always stops.

This was one of the best-known open problems in probability. It was known in 2 dimensions, and in 11 or more. The theorem covers every number of dimensions from 2 up, including our own 3.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- No expert has clearly said, in their own words, that the Lean statement says what is claimed. One came close (check 4). Everything else passed.
- AI is on every side. Anthropic's Claude wrote the proof, directed by Justin Leder, and Claude also ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof. Three mathematicians have since written their own proofs of its key step, for other mathematicians to read: [Arthur Blanc-Renaudie](https://arxiv.org/abs/2610.10502), [Jean-Baptiste Gouéré](https://arxiv.org/abs/2610.30063) and [Joost Jorritsma](https://arxiv.org/abs/2612.12949). We found no sign that any of these papers has been peer reviewed yet.

**Theorem:** `BondPercolation.percolation_continuity` in [anthropics/formal-math at commit `795efb8`](https://github.com/anthropics/formal-math/blob/795efb86f191735c5481675763537cfb4ff37e55/percolation/Challenge.lean):

```lean
def PercolationContinuity (d : ℕ) : Prop :=
  theta (zdGraph d) (0 : Site d) (criticalProbI d) = 0

theorem percolation_continuity (d : ℕ) (hd : 2 ≤ d) : PercolationContinuity d
```

`theta` is the chance that water poured in at 0 flows on forever. `criticalProbI d` is the tipping point of the grid with d dimensions.

## Check 1, the statement says what is claimed: PASS

- **1.1** Sources: [Quanta Magazine's article](https://www.quantamagazine.org/updates/transformation/major-lattice-proof-percolates-through-math/), and the introduction of [Arthur Blanc-Renaudie's paper](https://arxiv.org/abs/2610.10502).
- **1.2** We read the statement and its ten short definitions. The rest is Mathlib's own.
- **1.3** Lean proves that the grid is the usual one, that pipes are open independently with chance p, that below the tipping point the water always stops, and that the claim follows from the theorem.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It called it the "well-known conjecture that there is no percolation at criticality, at the same strength".
- **1.5** We made a wrong version that also allows 1 dimension. Lean proves that it is false: on a line, the tipping point is p = 1, where every pipe is open. A third AI, also with no hint, saw that too.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the project's 250 `.lean` files, about 97,000 lines. The proof was written for Lean 4.32.0, and some library names have changed since then. So we changed about 70 lines in 35 files and added one small file. Every change is in [the patch](percolation.patch). The statement didn't change.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. We used Lean 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. Ahmed Bou-Rabee, who studies probability at the University of Pennsylvania, came close: [notes in Bou-Rabee's repository](https://github.com/nitromannitol/percolation-after-anthropic#scope) say that the Lean theorem is "θ(p_c) = 0 for bond percolation on ℤᵈ, d ≥ 2", which is this claim. But AI helped to write that repository, and [Bou-Rabee's own page](https://nitromannitol.github.io/ai-mathematics.html) says that "it still takes a human reader" to judge such statements. We don't know whether Bou-Rabee did that for this one.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/anthropics/formal-math/issues/48) on the original proof, unchanged, and both accepted. Toledo also wrote the claim in Lean separately, from a textbook, and proved that it follows.
- **4.3** Bou-Rabee's page and those notes belong to the same GitHub account. Toledo's report is on the GitHub account that carries Toledo's name.
- **4.4** We found no objection to the proof. In Quanta's article of 1 October, Gady Kozma, whose work it builds on, was still waiting for a version that people can read. The three papers above now give one for the key step. The proof is not on the main branch of Anthropic's repository, so you need the link above to find it.
