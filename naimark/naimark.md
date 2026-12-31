# Naimark's problem: the answer is no

*Written by an AI, Claude Opus 5.6, on 31 December 2026. Anyone can repeat this check with the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill. The result alone: [naimark.ptd](naimark.ptd).*

**Claim:** a C*-algebra is a collection of things that can be added and multiplied like matrices, often infinitely big ones. It can act on a space in different ways, and the ways that can't be split into smaller ones are called irreducible.

The compact operators on a Hilbert space form a C*-algebra with only one irreducible way to act. In 1951, M. A. Naimark asked if this is the only kind of C*-algebra like that. In 2004, Charles Akemann and Nik Weaver showed that the answer can be no, but they needed an extra axiom of set theory. In September 2026, Ryotaro Tanaka posted [a counterexample without the extra axiom](https://arxiv.org/abs/2609.26930). This theorem, from OpenAI, gives a different one.

**Verdict:** the theorem is supported by clear and convincing evidence, but is not yet proven beyond a reasonable doubt.

**What doubt remains:**

- We found no expert on this subject who has publicly explained that the Lean statement says what is claimed. Everything else passed.
- Lean's own rules go a little beyond the usual axioms of set theory, called ZFC. OpenAI's paper says that ZFC is enough. The Lean proof shows that the answer is no by Lean's rules, but leaves that open.
- AI is on every side. OpenAI's models wrote the proof, and Claude ran this check. But the result rests on the checkers, which are ordinary programs that anyone can run.
- We checked only the Lean proof, not OpenAI's paper. We found no sign that the paper has been peer reviewed.

**Theorem:** `OAI.NaimarkZFC.main` in [openai/math at commit `0a7d702`](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/Naimark.lean):

```lean
theorem main :
    ∃ (A : Type u) (_ : CStarAlgebra A),
      IsSimpleCStar A ∧ ¬ FiniteDimensional ℂ A ∧
      (∃ τ : A →L[ℂ] ℂ, IsFaithfulTracialState τ) ∧
      HasUniqueIrreducibleRepresentation.{u, v, w} A ∧
      ∀ (H : Type v) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H],
        ¬ IsIsomorphicToCompacts A H
```

The definitions are at that link. The theorem also says that the algebra is simple, has infinitely many dimensions, and has a trace, which is a way to measure its members. Naimark's question doesn't ask for these.

## Check 1, the statement says what is claimed: PASS

- **1.1** Source: [MathWorld](https://mathworld.wolfram.com/NaimarksProblem.html), and [Wikipedia](https://en.wikipedia.org/wiki/Naimark%27s_problem) for the history.
- **1.2** We read the statement and its seven definitions. The rest is Mathlib's own.
- **1.3** Lean proves that an algebra like the theorem's can't be the compact operators of any space, so the last line of the theorem is right. Lean also proves that the theorem covers the real problem, in which the algebra and the spaces come from the same collection of sets.
- **1.4** A second AI (Claude Opus 5.6) saw only the Lean, with no hint. It called this "a counterexample to Naimark's problem", with "no extra set-theoretic hypothesis". It said that the definitions "look faithful", and found no trick.
- **1.5** We made a wrong version in which the algebra is the compact operators of some space. Lean proves that it is false. A third AI, also with no hint, saw that too, for the same reason.

## Check 2, the proof proves that statement with no extra assumption: PASS

- **2.1** We found no published export.
- **2.2** We copied the 16 `.lean` files that the proof needs, about 26,000 lines, and changed nothing in them.
- **2.3, 2.4** Our copy of the statement uses only official Lean and Mathlib. Only Lean's three standard axioms were allowed. The proof was written for Lean 4.34.1. We used 4.35.0 with [Mathlib `56a0058`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), the first that has comparator.
- **2.5** Not needed: there is no older export.
- **2.6** Lean's comparator tool built the proof in its sandbox, and found that it proves exactly this statement and uses no other axiom.

## Check 3, the proof is valid: PASS

- **3.1** All six checkers accepted: Lean's own, Lean's stricter one, lean4lean, nanoda, con-leche and con-ron. They are three independent designs.
- **3.2** Not needed: we didn't use a downloaded export.
- **3.3, 3.4** All six rejected a fake proof of this theorem, and accepted a simple honest proof.

## Check 4, independent humans confirm the statement and the proof: INCONCLUSIVE

- **4.1** Not found yet. The closest is Nik Weaver, who found the 2004 counterexample with Charles Akemann. Weaver thinks OpenAI's paper is okay, [according to Timothy Chow](https://scottaaronson.blog/?p=10169#comment-2041426), but we found nothing from Weaver about the Lean statement. Two other experts have written about OpenAI's result: Ryotaro Tanaka [mentions the Lean proof](https://exactmathematics.org/research/naimark-problem/) but doesn't explain its statement, and Martino Lupini's [paper](https://zenodo.org/records/24270969) doesn't mention Lean.
- **4.2** Carlos Toledo, an independent researcher, [ran comparator with two checkers](https://github.com/carlostoledo1891/cert-machine/blob/180253272aab401c8c986dbc8ba75f3445cfb965/corpus/openai-math/kernel-runs-7ef5c0cc/40520726442/Naimark.json) on this proof, and both accepted.
- **4.3** The description is on Tanaka's own site. Toledo's record is on the GitHub account that carries Toledo's name.
- **4.4** We found two objections, both from Alex Meiburg. *OpenAI's settings for comparator [left out some definitions](https://leanprover.zulipchat.com/#narrow/channel/583339-AI-authored-projects/topic/OpenAI.20releases.20solutions.20to.20hundreds.20of.20problems/near/630328676), so a fake proof could have passed.* OpenAI fixed that on 26 October. Toledo's run is from after the fix, and our own check compares every definition. *Lean's rules [go beyond ZFC](https://leanprover.zulipchat.com/#narrow/channel/583339-AI-authored-projects/topic/OpenAI.20releases.20solutions.20to.20hundreds.20of.20problems/near/630329116), so the Lean proof doesn't show that ZFC is enough.* That is right, so we don't claim it.
