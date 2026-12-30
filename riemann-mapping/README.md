# Riemann mapping theorem: Tau Ceti's proof

*Written by an AI, Claude Opus 5.6, using [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem). The result as a Plain Text Declaration: [riemann-mapping.ptd](riemann-mapping.ptd).*

**Verdict: supported by clear and convincing evidence, but not yet proven beyond a reasonable doubt** (30 December 2026)

- **What it says:** any region of the plane without holes, except the whole plane, can be mapped one to one and smoothly onto a round disc. This says such a map exists; it doesn't cover the textbook extra that it is unique once normalized.
- **Theorem:** `TauCeti.riemannMapping`, in https://github.com/TauCetiProject/TauCeti, release `v4.37.0`, commit `8da081f38942c3b2b4930ac863f772106d6ef9d8` (Lean 4.37.0, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`).
- **Skill:** https://github.com/Millillion/verify-lean-theorem at commit `31ec161`.

| Check | Result |
|---|---|
| 1. The statement says what is claimed | PASS |
| 2. The proof proves that statement with no extra assumption | PASS |
| 3. The proof is valid | PASS, accepted by 6 of 6 checkers |
| 4. Independent humans confirm the statement and the proof | INCONCLUSIVE |

**What doubt remains:** we found no independent human who has published a run of several checkers on this proof, and no independent expert who has clearly explained in public that the Lean statement is right. That is all of check 4.

## Check 1: the statement says what is claimed: PASS

```lean
theorem TauCeti.riemannMapping {Ω : Set ℂ} (hΩo : IsOpen Ω) (hΩc : IsSimplyConnected Ω) (hΩ : Ω ≠ Set.univ) :
    ∃ f : ℂ → ℂ, Set.BijOn f Ω (Metric.ball 0 1) ∧ DifferentiableOn ℂ f Ω ∧ ∀ z ∈ Ω, deriv f z ≠ 0
```

- **1.1** Ko Honda, UCLA (https://www.math.ucla.edu/~honda/math520/notes.pdf), Theorem 29.1: "A simply connected, connected, open Ω ⊊ ℂ is biholomorphic to the open unit disk".
- **1.2** Every word is Mathlib's. `IsSimplyConnected` already includes nonempty and connected. The inverse map is not mentioned, but it is automatically holomorphic because the derivative is never zero.
- **1.3** `evidence/tests/Tests.lean` compiles. The upper half-plane and the disc meet the hypotheses, the empty set doesn't, the identity works for the disc, and any two such regions can be matched one to one.
- **1.4** An AI (Claude Opus 5.6) that saw only the Lean recognized the existence part of the Riemann mapping theorem.
- **1.5** The wrong version (whole plane allowed) was caught both ways: a second AI called it false by Liouville's theorem, and Lean proves that.

The texts and answers for 1.4 and 1.5 are in `evidence/blind`. The records of what each AI was given contain no hint. Earlier readings where the AI could see the theorem's name gave the same results, but don't count.

## Check 2: the proof proves that statement with no extra assumption: PASS

- **2.1** No published export was found.
- **2.2** So the project's own files were copied: 530 of them. Each is identical to Tau Ceti's, and none replaces a Mathlib file.
- **2.3** They went into a new project with Lean 4.37.0 and Mathlib from its official cache.
- **2.4** Only `propext`, `Classical.choice` and `Quot.sound` were allowed (`evidence/comparator.json`).
- **2.6** Comparator found that the proof proves exactly the statement in `evidence/Challenge.lean` and uses no other axiom.

The first run stopped at "theorem statement do not match". That wasn't a problem with Tau Ceti: comparator compares statements symbol by symbol, and ours reached the usual topology of ℂ by a different route, which means nothing. We changed our spelling, and Lean confirms that the two are the same by definition (`same_statement` in `evidence/tests/Tests.lean`).

## Check 3: the proof is valid: PASS

- **3.1** All six checkers accepted it: Lean's own, Lean's stricter mode, lean4lean, con-leche, con-ron and nanoda. The exit code was 0, and the whole run took 14 min, build included (`evidence/logs/comparator.log`).
- **3.2** Not needed: there was no export.
- **3.3** A fake proof of this theorem, hidden from Lean's own check with `debug.skipKernelTC`, was rejected by all six (`evidence/Fake.lean`, `evidence/logs/fake.log`).
- **3.4** A simple honest proof (P + 0 = P) was accepted by all six ([`mordell-weil/evidence/logs/honest.log`](../mordell-weil/evidence/logs/honest.log)). It was run once for the three Tau Ceti theorems, which use the same Lean, Mathlib and checkers.

The six checkers are three independent designs: Lean's own, its stricter mode and lean4lean; con-leche and its close port con-ron; and nanoda.

## Check 4: independent humans confirm the statement and the proof: INCONCLUSIVE

We searched GitHub, the public Lean Zulip, the Palomar registry and Tau Ceti's review site.

- **4.1** Closest: Yury Kudryashov wrote nearly the same statement for Mathlib (https://github.com/leanprover-community/mathlib4/pull/33505), but never commented on this one.
- **4.2** Closest: a result by Lasse Rempe that includes an older copy of this file passed two outside checkers in Palomar (https://palomar-registry.org/entry?id=PALOMAR-2026-09-25-000001&version=4). That checked Rempe's theorems, not this one.
- **4.4** No objection to the statement or the proof was found.
