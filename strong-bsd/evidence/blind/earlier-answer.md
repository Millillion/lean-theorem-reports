# Reader report on `P` in Statement.lean

Sources: Statement.lean and the Mathlib source folder given to me. Lean was not run, so I have not
checked that the file compiles. No web access was used. While checking on my own Python job, a process
listing (`pgrep`) showed me part of a command that another process was running in the sibling folder
`r2`. I did not use it or open that folder.

## 1. The definitions

R is a discrete valuation ring with fraction field K and residue field k, q = #k, v the normalised
valuation. Mathlib's `valuation` is multiplicative: value exp(-v(x)), so `= 1` means v = 0 and
`< 1` means v > 0.

| Name | Meaning |
|---|---|
| A1 | v(Delta) = 0. Used on a minimal model: good reduction. |
| A2 | v(Delta) > 0 and v(c4) = 0: multiplicative reduction. |
| A3 | A2, and c4 T^2 + a1 c4 T - (54 b6 - 3 b2 b4 + a2 c4) splits over k. The node has x0 = (18 b6 - b2 b4)/c4, so this is c4 (T^2 + a1 T - (a2 + 3 x0)), the tangent-slope polynomial: split multiplicative. Valid in residue characteristic 2 and 3 too. |
| B | Local polynomial of a minimal model: 1 - aX + qX^2 with a = q + 1 - #E(k) (good; point at infinity counted), 1 - X (split), 1 + X (nonsplit), 1 (additive). |
| D | Coefficients a_n of prod_p 1/B_p(p^-s) as a formal Dirichlet series. The infinite product converges coefficientwise; D(0) = 0, D(1) = 1. |
| F | sum a_n/n^s. The n = 0 term is 0. Absolutely convergent for Re s > 3/2. This is L(E,s) with Euler factors at all primes. |
| G1, G2 | G1 = v(Delta of a local minimal model), a natural number. G2 = prod v^G1 = the minimal discriminant ideal. |
| H1 | 2 * integral over R of f(x)^(-1/2), f = 4x^3 + b2 x^2 + 2 b4 x + b6 = (2y + a1 x + a3)^2. Lean's sqrt of a negative number is 0 and 0^-1 = 0, so only f > 0 counts. The 2 is for the two values of y. So H1 = integral over ALL of E(R) of abs(dx/(2y + a1 x + a3)), both components included. |
| H2 | 4 * integral over C of 1/abs(f) = integral of abs(omega wedge conj omega) (2 for the double cover, 2 for abs(dz wedge dzbar) = 2 dA). Never used over Q. |
| H3 | (abs(N Delta)/N(minimal discriminant))^(1/12) * product of H1/H2. Replacing the model by one scaled by u multiplies Delta by u^-12 and omega by u, so this factor converts to the minimal differential. Over Q: H3 = Omega_E, the full real period of the Neron differential, for any model. |
| J1 | lim h(2^n P)/4^n, h(P) = log max(abs(num x), den x), h(O) = 0. The limit exists. This is the x-height version, TWICE Silverman's canonical height. |
| J2 | (J1(P+Q) - J1(P) - J1(Q))/2. Hence J2(P,P) = J1(P) = 2 h_Silverman(P), and J2(P,Q) = h_S(P+Q) - h_S(P) - h_S(Q): exactly the Neron-Tate pairing used in BSD. |
| J3 | abs(det J2(P_i,P_j)) over lifts of a Z-basis of E(Q)/torsion: the regulator. Independent of basis and lifts. Rank 0: determinant of the 0x0 matrix = 1. |
| M1 | Points with a representative q over R whose reduction is a nonsingular point of the reduced curve ((0,0,0) is never nonsingular): E_0(K_v). |
| M2 | Number of distinct translates P + E_0 = [E(K_v) : E_0(K_v)] = c_v. |
| M3 | Product of c_v over finite places, each on a minimal integral model; 1 at good places, so a finite product. |
| S1 | Intersection of the kernels of H^n(G_K, A) -> H^n(G_{K_v}, A), A restricted along G_{K_v} -> G_K. |
| S2 | E(Kbar), discrete topology, usual Galois action. |
| S3 | S1 for n = 1 over all infinite and all finite places: the Tate-Shafarevich group (see below). |
| N | H3 * J3 * #S3 * M3 / (sqrt(abs(disc Q)) * #torsion^2), and disc Q = 1. |

**S3 and the coefficient module.** Locally the file uses H^1(K_v, E(Kbar)), textbooks use
H^1(K_v, E(Kbar_v)). The kernels are equal. G_{K_v} acts through the decomposition group, whose fixed
field k' = Kbar ∩ K_v is the henselisation (finite v) or a real closed field (v real). A class dying in
H^1(K_v, E(Kbar_v)) is an E-torsor over k' with a K_v-point. Points algebraic over K are dense in the
K_v-points of a smooth curve, so it has a k'-point and is already trivial in H^1(k', E(Kbar)). So S3 is
Sha(E/K). The choice of embedding Kbar -> Kbar_v does not affect the kernel. Mathlib's continuous
cohomology is the homogeneous cochain complex C(G,C(G,..)), which is the usual one for profinite G.

**Degenerate cases.**
- Delta = 0 is excluded by hypothesis.
- `[Module.Finite Z E(Q)]` is the Mordell-Weil theorem, so it always holds and excludes no curve.
- If Sha were infinite, Nat.card would be 0, but P separately asserts that Sha is finite.
- `Meromorphic G` allows wrong values of G at isolated points; order and trailing coefficient ignore them.
- G is unique up to such points, so "there exists G" cannot be abused.
- meromorphicOrderAt = infinity (G identically 0 near 1) cannot equal a natural number.

## 2. P as one sentence

For every elliptic curve E over Q, given by any Weierstrass equation with rational coefficients and
Delta != 0 (not necessarily integral or minimal), L(E,s) = sum a_n n^-s (Re s > 3/2) has a meromorphic
continuation to C such that, with r = rank E(Q),

    ord_{s=1} L(E,s) = r,   Sha(E/Q) is finite,   and

    lim_{s->1} L(E,s)/(s-1)^r  =  L^(r)(E,1)/r!
        =  Omega_E * Reg(E/Q) * #Sha(E/Q) * prod_p c_p / (#E(Q)_tors)^2

where Omega_E = integral over E(R) of abs(omega_min) and Reg = det( h(P_i+P_j) - h(P_i) - h(P_j) ), h the
Neron-Tate height in Silverman's normalisation (h = (1/2) lim h_x(2^n P)/4^n).

## 3. Comparison with the known statement

This is the full (strong, refined) Birch and Swinnerton-Dyer conjecture over Q: rank part, finiteness of
Sha, and leading coefficient formula. I know it as a conjecture, proved only in special cases. The file
only states it; I make no claim about any proof.

| Item | Standard | File | Same? |
|---|---|---|---|
| Euler factors, including bad primes, 2 and 3 | 1 - a_p X + pX^2, 1 -/+ X, 1 | same | yes |
| Leading coefficient | L^(r)(1)/r! (with the r!) | trailing coefficient | yes |
| Period | full E(R), minimal differential | H3 | yes |
| Regulator | pairing with <P,P> = 2 h_Silverman | J2 | yes |
| Tamagawa numbers | [E(Q_p):E_0(Q_p)], minimal model | M3 | yes |
| Torsion | squared | squared | yes |
| Discriminant factor | sqrt(abs(d_K)), = 1 for Q | present | yes |
| Sha | kernel to all places, including the real one | S3 | yes |

I found no discrepancy. Two differences of wording only, with no effect on content:
(a) "meromorphic" where "entire" is known by modularity; (b) Mordell-Weil appears as a hypothesis.

## 4. Numerical test

Pure Python following the file's formulas: a_n from B with the A3 polynomial; H1 by quadrature of the
integral; J1 as exact naive heights of 2^n P over 4^n (n = 7, or 9 in the first run); J3 from the J2
matrix; c_p as an index through p-adic volume, c_p = (p * lim N_k/p^k + 1)/#E_ns(F_p), N_k = number of
affine solutions mod p^k. Sha cannot be computed from its definition, so I solved N = L* for #Sha and
compared with the known value. Conductors, generators and known Sha values are standard table data from
memory (generators were checked to lie on the curves). L* comes from the exponentially convergent series
given by the functional equation; the sign of that equation was checked numerically for each curve.

| Curve | rank | L* | Omega | Reg | prod c_p | T | #Sha forced by P | known |
|---|---|---|---|---|---|---|---|---|
| 11a1 | 0 | 0.2538418609 | 1.2692093043 | 1 | 5 | 5 | 1.0 | 1 |
| 11a3 | 0 | 0.2538418609 | 6.3460465214 | 1 | 1 | 5 | 1.0 | 1 |
| 14a1 | 0 | 0.3302236593 | 1.9813419561 | 1 | 2*3 | 6 | 1.0 | 1 |
| 15a1 | 0 | 0.3501507606 | 2.8012060847 | 1 | 2*4 | 8 | 1.0 | 1 |
| 27a3 | 0 | 0.5888795834 | 5.2999162509 | 1 | 1 | 3 | 1.0 | 1 |
| 32a2 | 0 | 0.6555143886 | 5.2441151086 | 1 | 2 | 4 | 1.0 | 1 |
| 571a1 | 0 | 1.7293650251 | 0.4323412563 | 1 | 1 | 1 | 4.0 | 4 |
| 681b1 | 0 | 1.8448152061 | 0.8199178694 | 1 | 2*2 | 4 | 9.0 | 9 |
| 37a1 | 1 | 0.3059997738 | 5.9869172925 | 0.0511114 | 1 | 1 | 1.0 | 1 |
| 43a1 | 1 | 0.3435239746 | 5.4686895300 | 0.0628168 | 1 | 1 | 0.999996 | 1 |
| 57a1 | 1 | 0.4174916397 | 5.5555045214 | 0.0375732 | 2 | 1 | 1.00004 | 1 |
| 65a1 | 1 | 0.5053343423 | 5.3828534706 | 0.3755149 | 1 | 2 | 0.999998 | 1 |
| y^2=x^3-25x | 1 | 2.22737038 | 2.3452395729 | 1.8994853 | 2*4 | 4 | 0.999998 | 1 |
| 389a1 | 2 | 0.7593165003 | 4.9804251217 | 0.1524869 | 1 | 1 | 0.99982 | 1 |
| 5077a1 | 3 | 1.7318499 | 4.1516879831 | 0.4171567 | 1 | 1 | 0.99997 | 1 |

The small errors for rank > 0 are the truncation of the height limit, O(4^-n). A wrong factor of 2 in the
height would show as 2^r, i.e. 2, 4, 8 at ranks 1, 2, 3; a wrong period (one component only) would show as
2 on the curves with two real components (15a1, 32a2, 681b1, 37a1, 65a1, x^3-25x, 389a1, 5077a1).

My first run stopped the p-adic count too early for 11a1 and 681b1 and gave non-integral c_p there (the
script flagged it as not stable). At higher precision the counts settle at c_11 = 5, and c_3 = c_227 = 2.
c_227 was seen at its final value for one precision step only.

Other checks:
- A3's polynomial against #E_ns(F_p) = p -/+ 1, all 2620 multiplicative Weierstrass equations over F_2, F_3,
  F_5, F_7: no failure.
- Changing the model of 37a1 and 389a1 with u = 1/2, 3, -2/5 (non-minimal and non-integral): H3 is unchanged
  to 12 digits; J3 of 37a1 is unchanged to within height truncation (0.05107 to 0.05122).
- F(3) for 37a1: direct sum 0.683434286, continuation formula 0.68343429.

Scripts: check.py, check2.py, check3.py, check4.py in this folder.

## Verdict

**Yes.** P says exactly what the strong Birch and Swinnerton-Dyer conjecture over Q says, with every constant
in the standard normalisation. It is not vacuous, weaker, or stronger.

Not checked: that the file compiles; the order of Sha from its definition (only its value forced by P).
