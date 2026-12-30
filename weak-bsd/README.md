# Weak BSD: OpenAI's proof of 19 December 2026

*Written by an AI, Claude Opus 5.6, using [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem). The result as a Plain Text Declaration: [weak-bsd.ptd](weak-bsd.ptd).*

**Verdict: proven beyond a reasonable doubt** (29 December 2026; blind readings repeated 30 December)

All four checks passed. This is not Clay's acceptance or a peer review, which are separate and haven't happened.

- **Claim:** the Birch and Swinnerton-Dyer conjecture, as set by the Clay Institute as a Millennium Prize problem, is true: for every elliptic curve over ℚ, the order of vanishing of its L-function at s = 1 is the rank of its group of rational points.
- **Theorem:** `WeierstrassCurve.Affine.Rat.weakBSD`, in https://github.com/openai/math at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`, published 19 December 2026 (Lean 4.34.1, Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`).
- **Skill:** https://github.com/Millillion/verify-lean-theorem, started at commit `6dd388f`. The way to check older Lean versions used below was added to the skill on 29 December (`ee1e900`), partly because of this check.
- This is Weak BSD, the Millennium Prize problem. Strong BSD (`strongBSD`), the exact formula OpenAI released at Christmas, has [its own report](../strong-bsd).

| Check | Result |
|---|---|
| 1. The statement says what is claimed | PASS |
| 2. The proof proves that statement with no extra assumption | PASS |
| 3. The proof is valid | PASS, accepted by 6 of 6 checkers |
| 4. Independent humans confirm the statement and the proof | PASS |

## Check 1: the statement says what is claimed: PASS

Source: the Clay Institute's official problem description, by Andrew Wiles (https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf): "The Taylor expansion of L(C, s) at s = 1 has the form L(C, s) = c(s − 1)^r + higher order terms with c ≠ 0 and r = rank(C(Q))."

The Lean statement, with its two short definitions unfolded:

```lean
∀ (E : WeierstrassCurve.Affine ℚ) [E.IsElliptic],
  ∃ L : ℂ → ℂ, (Meromorphic L ∧ ∀ s : ℂ, 3 / 2 < s.re → L s = E.LSeries s) ∧
    meromorphicOrderAt L 1 = Module.finrank ℤ E.Point
```

1. **Read it.** Every part was unfolded down to basic definitions:

   | Lean | Clay |
   |---|---|
   | `E` with `IsElliptic`: any Weierstrass equation over ℚ with nonzero discriminant | "an elliptic curve over Q" |
   | `E.LSeries`: the product over all primes of 1/(1 − aₚp⁻ˢ + p¹⁻²ˢ), with aₚ = p + 1 − (number of points mod p, infinity included) and the standard factors at bad primes | the same product with aₚ = p − (number of points mod p, infinity left out), which is the same number; it leaves out the finitely many primes dividing 2Δ |
   | `L` is meromorphic on ℂ and equals the series for Re s > 3/2 | the continuation of L(C, s) to the whole plane |
   | `meromorphicOrderAt L 1 = finrank` | "c(s − 1)^r + higher order terms with c ≠ 0" |
   | `Module.finrank ℤ E.Point` | the r in C(Q) ≃ ℤʳ ⊕ (finite group) |

   The one real difference is that Clay leaves out the factors at primes dividing 2Δ. None of those factors is zero at s = 1, so the order there is the same.
2. **Test it.** Proved in Lean, in `evidence/tests/Tests.lean` and `evidence/tests/Values.lean`, without using anything of OpenAI's:
   - a real curve, y² + y = x³ − x, meets the hypothesis
   - every continuation has the same order at 1, so "there exists" is not a loophole
   - the statement is equivalent to Clay's sentence, and it implies Clay's "L(C, 1) = 0 ⇔ C(Q) is infinite"
   - `finrank` is the r in ℤʳ ⊕ (finite group)
   - every Euler factor, good or bad, is nonzero at s = 1
   - `LFunction` gives the known values on the curves 37a1 and 11a1 at 2, 3, 5 and 7, and the right value at one bad prime of each kind (37 for 37a1, 11 for 11a1, and 3 for y² + y = x³)
   - three deliberately wrong versions were caught: one that forgets to tie L to the curve (provable in a few lines), one that says "rank + 1" (it would make L(E, 1) = 0 for every curve), and one that forgets the "+ 1" in aₚ (it gives −3 instead of −2 for 37a1 at 2)
3. **Have it read blind.** Two AIs (Claude Fable 5.2) each saw only the Lean, with every telling name replaced. One got the right statement and said it "is exactly the rank part of the Birch–Swinnerton-Dyer conjecture". The other got a version without the "+ 1" and found the error. The texts and answers are in `evidence/blind`, and the records of what each was given contain no hint. (Two earlier readers gave the same answers, but they could also see the theorem's name, so they don't count.) `evidence/tests/SameStatement.lean` proves that the renamed text is equivalent to the statement checked below.

Also, the statement was not shaped to fit the proof. It is word for word the one in Formal Conjectures, a public library of formal statements, where David Kurniadi Angdinata, an author of Mathlib's elliptic curve files, added it on 22 October 2026, two months before the proof (https://github.com/google-deepmind/formal-conjectures/commit/cf32a611a253c959b1e3c1a284fd47deba37b35c).

## Checks 2 and 3: the proof proves that statement with no extra assumption, and is valid: PASS

The proof uses only Lean's three standard axioms, and all six checkers accept it.

The proof is written for Lean 4.34.1, which has no `lake comparator`. We first tried to compile it in our own clean project on Lean 4.35.0, the first version that has it. About 4 of the first 98 files failed to compile. That is a version difference, not a flaw in the proof, but it would have meant rewriting hundreds of files.

So we used comparator's other route. The proof, compiled with its own Lean version, was exported to a file with Lean's official export tool, and comparator (Lean 4.37.1) judged that file. An export is untrusted: the checkers recheck every step in it, Mathlib included, so it doesn't matter who compiled the proof or how.

**Why not `--paranoid`:** it can't be used here. It includes the lean4lean built into comparator, which cannot read exports from Lean 4.34 and rejects even a trivial honest theorem. Instead we named the same checkers one by one, and used lean4lean's own official release for Lean 4.34 (`arena-v4.34.0`).

Comparator finished with **exit code 0** after 1 hour 13 minutes: "Your solution is okay!" (`evidence/logs/comparator.log`). The proof proves exactly our statement and uses only Lean's three standard axioms. Four checkers accepted it, together with everything it depends on, Mathlib included: con-leche, con-ron, nanoda and Lean's default kernel. con-leche and con-ron each report 457,755 accepted declarations.

The other two, Lean's paranoid kernel and lean4lean, ran on the same file outside comparator, in the same sandbox (`evidence/logs/direct.sh`). This computer doesn't have enough memory for comparator and the paranoid kernel at once: four attempts were stopped by Linux for lack of memory, which says nothing about the proof.

Both accepted it:
- **Lean's paranoid kernel:** exit code 0 after 1 hour 3 minutes (`evidence/logs/lean-stricter.log`).
- **lean4lean:** exit code 0 after 1 hour 54 minutes, "checked 457752 declarations" (`evidence/logs/lean4lean.log`). Its first run was cut off after about half an hour when an app on this computer restarted, so it was started again from the beginning.

The export's fingerprint was the same after the last run as before the first.

The same setup was tried on two controls:

| Control | Result |
|---|---|
| Fake proof of this same theorem, which Lean's own `#print axioms` reports as clean (`evidence/Fake.lean`) | Exit code 1, rejected by all six |
| Honest theorem about points on elliptic curves (`evidence/Honest.lean`) | Exit code 0, accepted by all six |

The two direct runs were tried on both controls as well: each accepted the honest theorem and rejected the fake. lean4lean stops with a crash message while printing its rejection of the fake (`evidence/logs/fake-lean4lean.log`); it does the same inside comparator, which counts it as a rejection.

Two fingerprints match the ones Sutherland published, byte for byte:
- **The proof export** (9.3 GB, sha256 `f66afb76…`). So Sutherland and we checked exactly the same proof. Jack McCarthy also got this fingerprint from a separate build.
- **The export of OpenAI's challenge file** (sha256 `13da703c…`). Sutherland's came from a Mathlib compiled from source, so this also shows that the prebuilt Mathlib we used is clean where the statement depends on it.

The proof itself was first compiled here without a sandbox, days before this check. That can't have affected the judge: its copy of Lean was installed on 28 December and none of its files has changed since. The export was made in a sandbox.

The statement we checked against is our own file (`evidence/Challenge.lean`), which imports only Mathlib. The 14,694 proof files are identical to the published ones.

## Check 4: independent humans confirm the statement and the proof: PASS

- **Outside expert:** Andrew Sutherland, a number theorist at MIT, publishes the exact Lean statement of this commit and explains it piece by piece, concluding: "The statement is the rank part of BSD for every elliptic curve over ℚ given by a Weierstrass equation, together with the meromorphic continuation of its L-function." https://math.mit.edu/~drew/openai-bsd/
- **Replication:** on the same page, Sutherland's checks of the same commit on isolated machines: comparator, two more statement comparisons and four more checkers all accepted this theorem on 20 December, and again on fresh machines on 24 December. The page is on Sutherland's MIT site and linked from the homepage there.
- **A second replication:** Jack McCarthy compiled the proof on a separate machine with no errors, and con-leche accepted it against the challenge (https://jackmccarthy.org/bsd-check). That build's export has the same fingerprint as Sutherland's and ours, as McCarthy confirmed on the Lean forum on 19 December.
- **Objections:** none found that names an actual error in this proof, last searched on 29 December: the web, GitHub, Hacker News and the Lean forum, including its thread on this proof (https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/Birch.20and.20Swinnerton-Dyer.20conjecture). David Kurniadi Angdinata, who wrote the statement, noted there that the proof uses it, and raised no problem. What people do say:
  - *It has not been peer reviewed, and Clay has not accepted it.* True as far as we found. That is about the paper and the prize, not about whether the Lean proof is correct. Quanta Magazine (21 December) says experts have not yet had time to unpack the proof in detail: https://www.quantamagazine.org/updates/transformation/openai-claims-another-millennium-prize-problem/
  - *It does not cover the leading coefficient.* True. Clay's text puts that in a remark, as a "refined version", not in the problem.
  - *OpenAI published a correction.* It is in a different paper, on the finiteness of Tate–Shafarevich groups, and not in this proof.
  - Two public reviews, both made with AI help, agree that the statement is the right one, but neither rebuilt the proof: https://github.com/google-deepmind/formal-conjectures/issues/11108 and https://github.com/lefttosolve2/open-math-agents/issues/328516.

## What was not checked

- OpenAI's 893-page paper. This checks the Lean proof only, and says nothing about whether people can understand or explain it.
- The full formula for the leading coefficient.
- Prime-power and composite coefficients of the L-function were read but not tested in Lean.
- X was not searched directly, and one news article (Nacionale) with a section on whether anyone has found an error could not be opened.

## What doubt remains

- **AI is on every side.** The proof was made by OpenAI's model. This check was run by Claude, the blind readers were Claude models, and Sutherland's checks were run with Claude Code. The result doesn't rest on any model's word: anyone can run the same command, and the checkers are separate programs.
- **One expert fills both roles in check 4.** Sutherland is both the outside expert and the main replication. The skill allows that, and McCarthy's build is separate, but it did not include a full comparator run that we could find.
- A flaw shared by all the checkers can never be fully excluded. There is no evidence of one.
