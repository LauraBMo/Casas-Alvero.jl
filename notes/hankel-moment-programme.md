# The moment/Hankel programme: four swarms consolidated

4 December 2026. Casas–Alvero remains open: no proof, no characteristic-zero counterexample.
This note records the accepted scoped results of four swarms (smx9anmh2, smx9d3icp, smx9ehont,
smx9fxw10, the last still running at the time of writing), each verified by the coordinator with
its own computations where marked. "Accepted" means the report passed adjudication, never that
it proves the conjecture.

## 1 Moment coordinates

For a monic f of degree d with m_j = a_(d-j)/binom(d,j), m_0 = 1, put
T_k(x) = sum_{j=0}^k binom(k,j) m_j x^(k-j).  Then f = T_d and, verified for d=3,4,5:
  T_(k-1) = T_k'/k,  f^(i) = (d!/(d-i)!) T_(d-i)  — differentiation is index lowering;
  the pure-power line is m_j = (-t)^j, on which every T_k = (x-t)^k.
The pure-power ideal is P = I_2(H), the ideal of 2x2 minors of the Hankel matrix H = (m_(i+j)):
the rank-one Hankel locus, i.e. the rational normal curve in moment coordinates. Hence
  CA  <=>  sqrt(I) = I_2(H),  I = (Res(T_d,T_k) : 1<=k<d).

## 2 The resultant IS a Hankel determinant (smx9fxw10/m5, coordinator-verified)

With rho_k = T_d mod T_k, rho_k/T_k = sum_s h_(k,s) x^(-s-1), Gamma_k = (h_(k,i+j))_(0<=i,j<k):
  det Gamma_k = (-1)^(k(k-1)/2+dk) Res(T_d,T_k)   (no correction factor),
  rank Gamma_k = k - deg gcd(T_d,T_k).
Coordinator check: exact for every k<d at d=4,5 (an earlier contrary computation of mine was a
truncation artefact: only k+1 Laurent terms were requested where 2k-2 are needed).
So the CA system is a system of singular Hankel matrices, and the conjecture reads: if every
Gamma_k is singular then the moment sequence is geometric.

## 3 P-adic structure (smx9fxw10/m6, coordinator-verified at d=3,4,5)

In coordinates u = m_1, q_n = m_n - u m_(n-1) one has P = (q_2,...,q_d) and, for S_k = Res(T_d,T_k),
  ord_P S_k = k,   S_k = S_1^k mod P^(k+1),   S_1 = +-T_d(-u) = +-Res(T_d,T_1).
Consequences: I is not P^t for any t>=2 (S_1 not in P^2) and not P (wt q_2 = 2 < d <= wt S_k), and
not a saturation; d=3 sharpens to I = (S_1, q_2^3). The leading-order data is therefore exhausted:
any proof on this route must use exactly the corrections that the congruence mod P^(k+1) discards.

## 4 The second condition in closed form (smx9fxw10/m2, coordinator-verified d=3..6)

F_d(y) = T_d(y-u) = E(y^2) + y O(y^2), c_2 = T_2(-u). Then
  rho_2 = Res(T_d,T_2) = E(-c_2)^2 + c_2 O(-c_2)^2,   #Supp rho_2 = floor(d^2/4).
The square pattern stops at k=3: at d=4, c_4=0 one has rho_3 = -27 c_3^2 (2 c_2^3 + c_3^2), negative
for real c_2>0. So "sum of squares therefore nonzero" is available only for k=2.

## 5 Apolarity: an entire locus removed (smx9fxw10/m4)

If a binary form F admits a nonzero quadratic apolar operator then CA holds for F: Q factors, and
Q = l1 l2 gives F = a X1^d + b X2^d (at most two distinct roots, so R_1 != 0), while Q = l^2 gives
F = X1^(d-1) L (R_1 = 0 but the last condition fails: R_(d-1) = +-(d!)^d (lambda/d)^(d-1) lambda (1/d-1)).
Hence CA <=> CA on the locus rank H_2 = 3. The trinomial witnesses have every internal catalecticant
of rank 2, so no numerical-rank strengthening is available.

## 6 Incidence geometry is exhausted (smx9fxw10/m1, coordinator-verified)

Res(f,f^(i))=0 is the two-vector incidence F_m(r) wedge F_m^(i)(r)=0, not order-(i+1) contact, and
every F_m is already a rational normal curve: rational normality cannot characterise the target.
Witness f = x^d + x: R_1 = (-1)^(d-1) d^d != 0 and R_i = 0 for every i>=2 (checked d=3..7). One
parameter value realises the maximal off-line vanishing pattern, more simply than any trinomial.
Combined with section 5, a counterexample must spread its d-1 incidences over at least two roots
with at most d-3 on any one.

## 7 Nilpotence table

Nilpotency index of P modulo I: 8, 19, 36 at d=4,5,6 (d=4 coordinator-verified exactly; d=5 by
whole-prime bounds with three systems, consistent with two independent exponent tables below).
Generator exponents (centred): (1,6,7), (1,10,13,19), (1,15,18,23,36)  [smx9anmh2/m2]
Top-subresultant exponents:     (7,6), (19,13,10), (36,23,18,15)      [smx9d3icp/m7, coordinator-verified at d=4]
Adjugate-ideal exponents:       (3,9,11), (4,17,19,33)                [smx9ehont/m3, m6]
The sequence 8,19,36 three times over is still a three-point fit; no d=7 value exists.

## 8 What the earlier three swarms settled

smx9anmh2 (resultant-ideal basics): no proper subset of the R_i has radical P (explicit f_(n,k));
the Taylor-companion determinant has radical P but is not inside I (weight 2 against weight d);
Smith exponents {1,3,...,2*mu-1} at t=0; I_n(stack)=P exactly; every determinantal ideal of the
block-diagonal assembly fails; R_(n-2) and its whole first-order jet vanish on a squarefree family.
smx9d3icp (pencils and lattices): the lambda-pencil ideal has radical P but is not inside I; the
coefficient lattice is the unit ideal in full and equals P at every cutoff L_k (k>=2); the Bezout
pencil has non-principal I_2, hence no global diagonal (Smith) form; uniform stratum nilpotence
b^(n+2 ceil(n/3)-2) in (b_0,...,b_(n-4),R_(n-3),R_(n-2)); conductors J^nu subset I with nu=3,7,19,36.
smx9ehont (the submatrix hunt): all maximal minors of the 12-row stack in I generate exactly I;
submaximal sizes give exactly (b_0); one block gives (R_i); two blocks give (b_0,R_i); the stacked
adjugates give a PROPER sub-ideal J with sqrt(J)=sqrt(I) for every d>=3 (weight bound n(n-1)>n
excludes b_0); compounds give radical sqrt(I). Nothing lies properly between (b_0) and I with radical P.

## 9 The open statement, in Hankel form

Prove: if every Gamma_k (1<=k<d) is singular, then m_j = (-t)^j for all j.
Equivalently, by section 5, it suffices to do this on rank H_2 = 3. Equivalently, by section 2, the
system of Hankel determinants is the original one. This is the sharpest form the project has reached;
nothing in the four swarms decides it.

## 10 Positional layer (swarms smx9ihgpp, smx9joaem, smx9kgqit)

Status after seven closed swarms and 54 accepted scoped results: CA still open, no counterexample.
The numerical layer is exhausted; what follows is what survives positionally.

### 10.1 The witness matrix

For each k and each root alpha of f let nu_(k,alpha) = mult_alpha(gcd(f,T_k)); the row sum is delta_k and
S_k = {alpha : nu_(k,alpha)>0}. The hypothesis is: no zero row. Verified facts:
- ker Gamma_k = B_k * {C : deg C < delta_k}, B_k = T_k/gcd(f,T_k)  [smx9ihgpp/m1];
- advance-by-one: q_k = ord_alpha(T_k) satisfies q_k in {0, q_(k-1)+1}; equivalently a witness either
  dies or advances by exactly one [smx9kgqit/m4];
- birth at 1, and B_(k-1) = (B_k/rad B_k) N_k with deg N_k = delta_k - delta_(k-1) + r_k - 1  [same, and smx9joaem/m1].

### 10.2 Rigid top of the matrix

T_1 = x - mu and T_2 = (x-mu)^2 - S_2/[d(d-1)] with mu the centroid and S_2 the root variance. Hence
S_1 = {mu} and S_2 is contained in {mu-s, mu+s} with mu excluded unless s = 0  [smx9kgqit/m8].
A plateau nu_k = nu_(k-1) > 0 is possible only if nu_k = a (full multiplicity) and k + a <= d-1; sharp,
attained by x^d + x^a  [smx9kgqit/m6].

### 10.3 The cross-root bound (the first non-combinatorial exclusion)

For non-pure f with every S_k nonempty and d>=4, each root witnesses AT MOST d-4 of the d-1 rows, and
root multiplicities satisfy e <= d-3. The proof forces d-3 visits into one of the binomial shapes
z^e(z^n+K), z^e(z^n+Az^q+K) and kills them by an empty gap row and by incompatible binomial equations
(a strict harmonic-mean inequality). Sharp: attained by the near-miss family below.  [smx9kgqit/m2]

### 10.4 The near-miss family and tightness

F_d = x^(d-3)(x-1)(x^2+x-(d(d-1)-2)/2) = x^d - A x^(d-2) + (A-1) x^(d-3), A = d(d-1)/2, has real roots,
is off the line, and has delta-patterns (1,1,0), (1,1,0,1), (1,1,0,1,2) at d = 4,5,6: exactly row 3 empty
and every other row nonempty [smx9kgqit/m3, coordinator-verified; smx9ihgpp/m7 independently, ranks
(0,1,3,3,...)]. Since every single-slot relaxation of the hypothesis is realised off the line, the CA
hypothesis is exactly one condition away from satisfiable at every degree, and row 3 is the pivot.

### 10.5 What is exhausted, and what is not

No-gos, all verified: numerical/pattern data (pigeonhole, degree recurrence, rootwise drop rule, shifted
determinants, Smith data, Dodgson within one k) cannot settle it; three independent abstract-matrix
families satisfy every such constraint without being realisable. Realisable pattern lists are complete for
d<=5 (4, 11, 35 patterns, with dimensions and witnesses) [smx9joaem/m2], and the d=6 five-or-more-root
case is settled with 60 classified support tuples all realised [smx9kgqit/m7]. A three-root configuration
cannot reach row 2; exactly four roots reduce to the real branch T_2 = x^2-1, S_1={0}, S_2={1},
c < -1 < 0 < 1 < b, where the exclusion is cited to Laterveer-Ounaies Prop. 5.
Open: five or more roots in general, two or more gaps, and the cross-root compatibility for any fixed M.

### 10.6 The one computation that would settle the index formula

The nilpotence index is 8, 19, 36 at d = 4,5,6. Two formulas fit: 3d^2-16d+24, and the socle bound
floor((d-1)(d-2)(d+1)/4)+1 derived from Omega = (d-1)(d-2)(d+1)/2 (socle weight = top degree). They agree
at 4,5,6 and diverge at d=7: 59 versus 61. A single exact d=7 index computation decides it.

## 11 The nilpotency index at d=7: 61 (settles 59 versus 61)

Two independent members of swarm smxah6j98 computed the least N with P^N subset I at d=7 and both
obtained 61 = floor(Omega/2)+1. The reduction is exact and short:

  b_0 is in I since R_6 = +-(7!)^7 b_0, so A/I = Q[c] (x) B/J with B = Q[z_2..z_6], z_j the centred
  coefficient of weight j; J is generated by R_1,...,R_5 of q = x^7 + z_2x^5 + z_3x^4 + z_4x^3 +
  z_5x^2 + z_6x. Every degree-61 monomial has weight >= 122 > Omega = 120, hence lies in J; among the
  degree-60 monomials only z_2^60 has weight <= 120. So N = 61 iff z_2^60 is not in J.

Modular data at two primes, computed by the coordinator independently of the members' runs:
  p = 32009: vdim(B/J) = 16807, z_2^60 -> 7610 z_6^20 != 0, z_2^61 -> 0.
  p = 32003 (members, two independent systems): vdim = 16807, z_2^60 -> -15681 z_6^20, z_2^61 -> 0.
Coordinator checks over Q of the same method at the two smaller degrees where the shape is identical:
  d = 5: vdim = 125 = 5^3, z_2^18 != 0, z_2^19 = 0, so N = 19;
  d = 6: vdim = 1296 = 6^4, z_2^35 != 0, z_2^36 = 0, so N = 36.
Both reproduce the known values exactly, with no modular step.

The one input, stated in both reports: codim_Q span(weight-120 monomial multiples of the R_i) = 1,
i.e. [z^120] of the closed-form Hilbert series = 1. The closed form is verified for d <= 6; at d = 7
it predicts length 16807 and top degree 120, both matched exactly by the modular computations. A
direct rational Groebner computation at d = 7 was attempted and did not finish in the time available
(two orderings, ~20 minutes each, over Q), so this input is not yet discharged unconditionally.

Consequence: the index sequence is 8, 19, 36, 61 and floor((d-1)(d-2)(d+1)/4)+1 predicts all four,
the fourth out of sample. The quadratic 3d^2-16d+24 fits 8, 19, 36 and is REFUTED at d = 7. The
general formula is NOT proved: the two accepted reports prove floor(Omega/2)+1 only at d = 7, and one
of them exhibits a weighted Gorenstein example showing socle degree alone cannot settle Loewy length.

## 12 Status of the d=7 index: unconditional or not

Correcting the claim in section 11: the shared input is NOT a technical Hilbert-series convenience. It
is equivalent to the conjecture in that degree.

In centred coordinates A/I = Q[c] (x) S/J, because R_(d-1) = +-(d!)^d b_0 makes b_0 lie in I and the
resultants are independent of the centroid c (verified: R_i in a-coordinates equals R_i of the centred
polynomial). Hence

    V(I) = C x V(J)          and          V(P) = C x {0},

so V(J) = {0} (equivalently: the five reduced resultants form a regular sequence, equivalently
dim_Q A = 16807 with top degree 120) is EQUIVALENT to V(I) = V(P), i.e. to Casas-Alvero at d=7.

Consequences for the record.
1. N(7) = 61 is a theorem GIVEN that input, and the input is true (CA is verified through degree 12 by
   Castryck-Laterveer-Ounaies). But the derivation is conditional and the index computation is not
   independent evidence for CA: it computes an invariant that presupposes CA in that degree.
2. An elementary proof of the input would be a new proof of CA at d=7. One member attempted it and it
   fails at the project's oldest trap: Res(q,q^(i)) = 0 does NOT force a root of multiplicity >= i+1.
   Explicit counterexample inside the reduced family: q = x^7 + x is centred and q(0)=0, all its roots
   are simple, q^(5) = 2520x^2, so r_5 = 0 (and r_2 = r_3 = r_4 = 0, r_1 = 46656). Same at d=4:
   q = x^4 + x has all simple roots and r_2 = 0 because q'' = 12x^2.
3. The correct elementary statement is: a common root of q and q^(i) forces EITHER a root of
   multiplicity at least i+1 OR an accident (a vanishing derivative of the stripped quotient). The
   accidents are exactly what makes the input nontrivial, and they are the same phenomenon the pattern
   swarm isolated as "advance by one versus accidents".

Verified values, to be quoted with the condition attached:
  index of P mod I:  8, 19, 36, 61 at d=4,5,6,7  (= floor((d-1)(d-2)(d+1)/4)+1 four times; the
  quadratic 3d^2-16d+24 is REFUTED at d=7);
  d=7 exponents (N_0..N_5) = (1,21,25,31,41,61), each verified by the coordinator at p=32009;
  d=6 pattern list: 129 realizable of 720, dimensions 1,71,36,15,5,1, cell (0,0,0,0,2) of dimension 3
  (= the (2,2,1,1) baseline, r=4).
