# Strong BSD: OpenAI's proof of 25 December 2026

*Written by an AI, Claude Opus 5.6, using [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem). The result as a Plain Text Declaration: [as published](strong-bsd-published.ptd) and [with two patches](strong-bsd-patched.ptd).*

**Verdict: supported by clear and convincing evidence, but not yet proven beyond a reasonable doubt**, for the proof exactly as OpenAI published it. Checks 1 and 2 pass, three checkers accept the whole proof, and nothing has rejected it. Two things are missing, for the same reason: Lean's own checker runs out of memory on it, both here (check 3) and for the outside humans who tried (check 4).

With two small patches from the authors, the same theorem has passed everything except one run: Lean's stricter checker hasn't finished on this computer yet. So it has the same verdict for now. Fifteen tries stopped because other jobs needed the memory. Another was running when this report was published, and the report will be updated with its result.

- **Claim:** the strong Birch and Swinnerton-Dyer conjecture for every elliptic curve over ℚ: the rank, plus the exact formula for the leading coefficient.
- **Theorem:** `WeierstrassCurve.Affine.Rat.strongBSD`, in `lean/ComparatorChallenges/FCStrongBSD.lean` of https://github.com/openai/math at commit `0364b3e06d1c3b91010358658966a9ae79491f15` (Lean 4.34.1).
- **Skill:** https://github.com/Millillion/verify-lean-theorem at commit `31ec161`. The checks were run under `2caacf7`. Later commits added the verdict used here, the count of checkers, and two rules these runs already met: the proof must prove exactly the statement (step 2.6), and only checkers that rejected the fake proof count (step 3.3). They also say plainly that check 4 is done by humans, and that the checkers in their run must have accepted the proof (step 4.2).
- **Checked:** 29 and 30 December 2026, by Claude Opus 5.6.

**Two versions of the proof.** The *published* one is the commit above. The *patched* one is that commit plus two small patches the authors sent to Andrew Sutherland (MIT), who published them. They are for memory issues. They change 6 proof files (31 lines added, 12 removed) and no statement: it proves the same theorem. As of 30 December OpenAI hasn't put them in its repository.

| Check | Published | Patched |
|---|---|---|
| 1. The statement says what is claimed | PASS | PASS |
| 2. The proof proves that statement with no extra assumption | PASS | PASS |
| 3. The proof is valid | INCONCLUSIVE, accepted by 3 of 6 checkers | INCONCLUSIVE so far, accepted by 5 of 6 checkers |
| 4. Independent humans confirm the statement and the proof | INCONCLUSIVE | PASS |

## Check 1: the statement says what is claimed: PASS

**1.1 The claim.**
- The Clay Institute's official description, by Andrew Wiles, Remark 1 (https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf). It gives the leading coefficient as |Ш| · R∞ · w∞ · ∏ wₚ / |C(ℚ)ₜₒᵣₛ|² and leaves the exact meaning of each factor to Tate's papers.
- For those meanings: T. and V. Dokchitser, Annals of Mathematics 172 (2010), Conjecture 2.1 (https://arxiv.org/abs/math/0610290).

**1.2 Read it.** For every elliptic curve E over ℚ, with r the rank of E(ℚ), the Lean says: the L-series of E continues to all of ℂ, vanishes to order exactly r at s = 1, Ш(E) is finite, and

> L⁽ʳ⁾(E,1) / r! = Ω · Reg · #Ш · ∏ cₚ / (#E(ℚ)ₜₒᵣₛ)²

| Factor | In Lean | Same as the source? |
|---|---|---|
| L(E,s) | Euler product over all primes, bad ones included | yes |
| Leading coefficient | first nonzero coefficient at s = 1, which is L⁽ʳ⁾(1)/r! | yes |
| Ω | integral of \|ω\| over all of E(ℝ), corrected by (\|Δ\|/\|Δmin\|)^(1/12) so that any equation of the curve gives the value for the minimal one | yes |
| Reg | determinant of the Néron–Tate pairing on a basis of E(ℚ) modulo torsion | yes |
| Ш | classes in H¹ that vanish at every prime and at the real place | yes |
| cₚ | number of classes of E(ℚₚ) modulo the points with nonsingular reduction | yes |

One difference: it assumes that E(ℚ) is finitely generated. That is Mordell's theorem of 1922, true for every curve.

**1.3 Test it.** Proved in Lean, in `evidence/tests`, from the statement and Mathlib only, never from OpenAI's proof. Every file ran with exit code 0 and only the three standard axioms.
- `Tests.lean`: a real curve (37a1) meets the condition of being elliptic; the statement is equivalent to Clay's wording L(s) ~ c·(s − 1)ʳ with c ≠ 0; every continuation gives the same order and coefficient; the statement implies Weak BSD; Ω doesn't depend on the equation chosen; if any factor came out as 0 by accident, the statement would be false.
- `Heights.lean`: the limit that defines the height exists; the height is zero exactly at torsion points; the pairing is symmetric and additive; Reg doesn't depend on the basis; Reg = 1 at rank 0.
- `Tamagawa.lean`: cₚ is the textbook index, is 1 at good primes, and is 2 for y² = x³ + px over ℚₚ, as in the textbooks.
- `Finite.lean`: only finitely many primes contribute, so the infinite products are real products.
- `PeriodSha.lean`: Ω agrees with the separately written definition in OpenAI's other wording.

**1.4 Read blind.** An AI (Claude Fable 5.2) that saw only the Lean, with every telling name replaced, said that it "is exactly the Birch and Swinnerton-Dyer conjecture over ℚ (rank part plus strong leading-coefficient formula, including finiteness of Sha)" (`evidence/blind/right-answer.md`). `evidence/tests/SameStatement.lean` proves that the renamed text is equivalent to OpenAI's statement.

An earlier reader said the same, but it could also see the theorem's name, so its reading doesn't count. Its calculations are still useful: it computed both sides of the formula for 15 curves of rank 0 to 3, and the #Ш the formula needs came out right each time, 1 for thirteen of them, 4 for 571a1 and 9 for 681b1 (`evidence/blind/earlier-answer.md`).

**1.5 Wrong versions, all caught.**
- In Lean: L not tied to the curve, a missing r!, a wrong exponent for the discriminant, a pairing twice too big, and cₚ counted without "nonsingular".
- Blind: another AI (Claude Fable 5.2) got a text with one "/ 2" missing in the pairing. It found the missing "/ 2" and its effect: the regulator comes out 2ʳ times too large, so the statement is false (`evidence/blind/wrong-answer.md`).
- The records of what these two readers were given contain no hint. Earlier readings where the AI could see a hint gave the same answers, but don't count.

## Check 2: the proof proves that statement with no extra assumption: PASS (both versions)

**2.1 The export.** Both come from Sutherland (https://math.mit.edu/~drew/full-bsd/) and match the fingerprints published there. They were the same after the last run as before the first.
- Published: sha256 `d7788bf96f90b6e404f528e00f650aad2fc1e490f7dfdf6b7f913dd8a28a22ed`. Michael Rubinstein's own build has the same fingerprint.
- Patched: sha256 `867c0ef9d30a770eb51ce4d3e336dc8b542b0b49249b70b2f5a85bf3f3076ab8`.

**2.2** Not needed: there is an export.

**2.3 The project.** `evidence/Challenge.lean`, in our own Lake project, has the statement from check 1 and every definition written out, on official Lean and Mathlib.

**2.4 The axioms.** `evidence/comparator.json` permits only `propext`, `Classical.choice` and `Quot.sound`.

**2.5 Lean before 4.35.** The proof is for Lean 4.34.1, so `Challenge.lean` was exported with that Lean, and lean4lean is its official release for 4.34 (`arena-v4.34.0`).

**2.6 Comparator** (Lean 4.37.1) compares the statement, then looks for other axioms, and only then starts the checkers.
- Patched: the proof proves exactly our statement and uses no other axiom.
- Published: it got through both steps: the proof proves exactly our statement and uses no other axiom (`evidence/logs/published-statement-and-axioms.json`). We then stopped it as Lean's own checker started, because that can't finish on this version. nanoda, set to stop at any other axiom, accepted it too.

## Check 3: the proof is valid: INCONCLUSIVE (both versions, for different reasons)

**3.1 The checkers.** This computer hasn't enough memory for comparator and the stricter checker at once, so comparator ran with four of the checkers and the other two ran on the same file, in the same sandbox.

| Checker | Published | Patched |
|---|---|---|
| con-leche (itself proven sound) | accepted, 9 min | accepted |
| con-ron | accepted, 7 min | accepted |
| nanoda | accepted, 23 min | accepted |
| Lean's own | can't finish | accepted |
| Lean's stricter one | can't finish | not finished |
| lean4lean | not run | accepted, 2 h 43 min |

- Patched: comparator ended with "Your solution is okay!" and exit code 0 after 4 h 11 min (`evidence/logs/patched-comparator.log`).
- Published: not tried with Lean's own two checkers here, because Sutherland already showed that they run out of memory even with 1.5 TB; this computer has 31 GB. That is why this check can't pass for the published version.
- Lean's stricter checker on the patched proof: fifteen tries, none finished; another was running when this was published. Linux stopped the first nine for lack of memory, the longest after 3 h 8 min; since then our own script stops it before memory runs out (`evidence/logs/all-runs.txt`, `evidence/logs/patched-lean-stricter-tries.txt`). It needs about 15.5 GB, and other jobs on this computer needed the rest. That says nothing about the proof, and Sutherland's run of this same checker on this same file passed.

**3.2** Not needed: no export was rejected.

**3.3 A fake proof** of this same theorem, added with `debug.skipKernelTC`: rejected by all six checkers, exit code 1 (`evidence/logs/fake.log`).

**3.4 A simple honest proof:** accepted by all six, exit code 0 (`evidence/logs/honest.log`).

## Check 4: independent humans confirm the statement and the proof: INCONCLUSIVE (published), PASS (patched)

Only step 4.2 is unfinished for the published version: no outside human's comparator run has finished on it, because it includes Lean's own checker. Every other checker they finished accepts it.

**4.1 The expert: Barinder S. Banwait**, a number theorist who has published on Ш and on the strong BSD conjecture (https://arxiv.org/abs/2601.16044).
- Banwait reviewed and approved the Formal Conjectures statement in public on 8 October 2026, before the proof (https://github.com/google-deepmind/formal-conjectures/pull/5542). Banwait discussed the continuation and Ω there, the regulator in https://github.com/google-deepmind/formal-conjectures/pull/5576, and called the definition of Ш "the classical Tate--Shafarevich group" in https://github.com/google-deepmind/formal-conjectures/pull/5578.
- In December the library reworded that statement, making finite generation an explicit condition (https://github.com/google-deepmind/formal-conjectures/pull/10342). OpenAI proved the reworded one.
- `whole_same` in `evidence/tests/Reviewed.lean` proves in Lean that the two are equivalent for every elliptic curve over ℚ, given Mordell's theorem, without using OpenAI's proof. With the "/ 2" removed from the pairing, the file fails at that line.
- Banwait wrote neither the statement (David Kurniadi Angdinata did) nor the proof.

**4.2 The same result from someone else: Andrew Sutherland, MIT** (https://math.mit.edu/~drew/full-bsd/). The result is the same as ours. Patched: all 8 checks passed, comparator and Lean's stricter checker included. Published: every check passed except the two by Lean's own checkers, which ran out of memory. Sutherland says the checks were run with Claude Code. Michael Rubinstein (Waterloo) built the published version separately, and con-ron and con-leche accept it (https://mrubinst.github.io/openai-bsd-lean-check/).

**4.3 The sources are theirs.** Sutherland's page is on MIT's site. Rubinstein's is linked from a page at Waterloo. Banwait's website (https://barindersbanwait.com) links to the GitHub account, and the account links back.

**4.4 Objections** (Benjamin Frohman, https://github.com/BenFrohman/openai-bsd-adversarial-audit).
- *"L may take a wrong value at a single point."* True but harmless: `evidence/tests/Tests.lean` proves that this can't change the order or the coefficient at 1.
- *"It assumes E(ℚ) is finitely generated."* True but harmless: that is Mordell's theorem.

No other specific objection was found on the web, GitHub or Lean's Zulip.

## What doubt remains

- **The published version:** Lean's own checker has never finished on it, on any computer we know of. Sutherland stopped it at about 1,460 GB of memory after five and a half hours. Three checkers accept it, but only two were written independently: con-ron is a close port of con-leche (the one proven sound), and nanoda is separate.
- **Banwait's explanation** is a code review: comments on the parts and an approval of the whole, not an essay.
- **Ш** is defined with points over the algebraic closure of ℚ, where textbooks use the closure of ℚₚ. The two are equal by a standard argument, which both blind readers gave by themselves. It hasn't been proved in Lean.
- **Claude** ran this check, and the blind readers were Claude models. The Lean results don't rest on Claude's word: anyone can run them again.
- This is not a peer review, and Clay hasn't accepted it.
