# Mordell–Weil theorem for elliptic curves: Tau Ceti's proof

*Written by an AI, Claude Opus 5.6, using [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem). The result as a Plain Text Declaration: [mordell-weil.ptd](mordell-weil.ptd).*

**Verdict: supported by clear and convincing evidence, but not yet proven beyond a reasonable doubt** (30 December 2026)

- **What it says:** all the solutions of an elliptic curve over a number field can be built from a finite starting set. This covers elliptic curves only; the full theorem is broader.
- **Theorem:** `WeierstrassCurve.Affine.fg_point_of_numberField`, in https://github.com/TauCetiProject/TauCeti, release `v4.37.0`, commit `8da081f38942c3b2b4930ac863f772106d6ef9d8` (Lean 4.37.0, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`).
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
theorem WeierstrassCurve.Affine.fg_point_of_numberField {F : Type*} [Field F] [NumberField F] [DecidableEq F]
    {W : WeierstrassCurve.Affine F} [W.toAffine.IsElliptic] : AddGroup.FG W.Point
```

- **1.1** J. S. Milne, *Elliptic Curves* (https://www.jmilne.org/math/Books/ectext6.pdf), the Mordell–Weil theorem: for an elliptic curve E over a number field K, the group E(K) is finitely generated.
- **1.2** Every word is Mathlib's: a number field, a Weierstrass equation with nonzero discriminant, its points (the point at infinity plus the nonsingular solutions) with the usual addition, and "finitely generated".
- **1.3** `evidence/tests/Tests.lean` compiles. A real curve meets the hypotheses (37a1 over ℚ). The usual consequences follow: ℤʳ times a finite group, and a finite torsion part. Known values come out right: 2P = (1, 0), 3P = (−1, −1) and 4P = (2, −3) on 37a1, ℤ is finitely generated and ℝ isn't.
- **1.4** An AI (Claude Opus 5.6) that saw only the Lean recognized the Mordell–Weil theorem for elliptic curves over number fields.
- **1.5** The wrong version (any field of characteristic zero instead of a number field) was caught both ways: a second AI gave counterexamples, and Lean proves it false over ℂ.

The texts and answers for 1.4 and 1.5 are in `evidence/blind`. The records of what each AI was given contain no hint. Earlier readings where the AI could see the theorem's name gave the same results, but don't count.

## Check 2: the proof proves that statement with no extra assumption: PASS

- **2.1** No published export was found.
- **2.2** So the project's own files were copied: 182 of them. Each is identical to Tau Ceti's, and none replaces a Mathlib file.
- **2.3** They went into a new project with Lean 4.37.0 and Mathlib from its official cache.
- **2.4** Only `propext`, `Classical.choice` and `Quot.sound` were allowed (`evidence/comparator.json`).
- **2.6** Comparator found that the proof proves exactly the statement in `evidence/Challenge.lean` and uses no other axiom.

The first run stopped at "theorem statement do not match". That wasn't a problem with Tau Ceti: comparator compares statements symbol by symbol, and ours had a different automatic label (`u_1` instead of `u_2`), which means nothing. We changed our spelling and ran it again.

## Check 3: the proof is valid: PASS

- **3.1** All six checkers accepted it: Lean's own, Lean's stricter mode, lean4lean, con-leche, con-ron and nanoda. The exit code was 0, and the whole run took 28 min, build included (`evidence/logs/comparator.log`).
- **3.2** Not needed: there was no export.
- **3.3** A fake proof of this theorem, hidden from Lean's own check with `debug.skipKernelTC`, was rejected by all six (`evidence/Fake.lean`, `evidence/logs/fake.log`).
- **3.4** A simple honest proof (P + 0 = P) was accepted by all six (`evidence/logs/honest.log`). It was run once for the three Tau Ceti theorems, which use the same Lean, Mathlib and checkers.

The six checkers are three independent designs: Lean's own, its stricter mode and lean4lean; con-leche and its close port con-ron; and nanoda.

## Check 4: independent humans confirm the statement and the proof: INCONCLUSIVE

We searched GitHub, the public Lean Zulip, the Palomar registry and Tau Ceti's review site.

- **4.1** Closest: the number theorist Barinder Banwait. When someone added this same statement to Formal Conjectures as the Mordell–Weil theorem, Banwait replied that it "is already defined in main as `EllipticCurveRank.mordell_weil`" (https://github.com/google-deepmind/formal-conjectures/pull/5542#discussion_r4206159526). That recognizes the statement, but in one line and without explaining it. `evidence/tests/Equivalent.lean` proves it is the same statement as Tau Ceti's.
- **4.2** Not found. Michael Stoll had all six checkers accept the proof in Stoll's own repository (https://github.com/MichaelStollBayreuth/EllipticCurves/commit/f8fc1fe88f4f3227e7057232654a5474a61ceafb), but Stoll wrote that proof, and Tau Ceti's is adapted from it.
- **4.4** No objection to the statement or the proof was found.
