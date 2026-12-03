---
id: res/ca35-five-term-resultant-proofs
title: "Centered degree-35 five-term supports: independent resultant and collision certificates"
kind: result
status: proved
tags: [proved, degree-35, support, sparse, resultants, exact-certificate]
degree: 35
characteristic: 0
rel:
  - [distinct_from, res/ca35-five-term, "An independent proof route for the same scoped centered five-term theorem; the older complete all-place map remains a separate proof."]
  - [uses, res/ca35-211-audit]
  - [uses, meth/resultant-dictionary]
refs: []
swarm: [smx6v6stf/m1, smx6v6stf/m2, smx6v6stf/m3, smx6v6stf/m4, smx6v6stf/m5, smx6v6stf/m6, smx6v6stf/m7, smx6v6stf/m8, smx7assjn/m5, smx7assjn/m8]
created: 2026-12-03
updated: 2026-12-03
evidence:
  - path: ../.ultramath/smx6v6stf/m4/SOLUTION.md
    external: true
    status: pass
    sha256: "9c74b06417ed87ec9d03c6f76fc0074bbab760cfb6a039b9fe967736939e1501"
  - path: ../.ultramath/smx6v6stf/m3/results/structural_deflated/SOLUTION.md
    external: true
    status: pass
  - path: ../.ultramath/smx6v6stf/m2/results/REPORT_14242.md
    external: true
    status: pass
  - path: ../.ultramath/smx7assjn/m5/results/coverage_audit.json
    external: true
    status: pass
    sha256: "27da87e66c078d3b7bd87fd86a276c6159ab44ff99c101d032070527af908f98"
  - path: ../.ultramath/smx7assjn/m8/results/TRANSPORT_AUDIT.md
    external: true
    status: pass
    sha256: "a5c92afa5383e6e191d003b19d88154bb00b1a0412984054a409642253ffd10b"
  - path: ../results/ca35-five-term/paper/centered_five_term_ca35.pdf
    external: true
    status: pass
---

# Independent resultant proof of the centered five-term class

**Scoped theorem.** Over any algebraically closed characteristic-zero field, every
$f=x^{35}+a_jx^j+a_lx^l+a_mx^m+a_rx^r$ with $33\ge j>l>m>r\ge1$ and
$a_ja_la_ma_r\ne0$ fails at least one Casas–Alvero gcd condition. All
$\binom{33}{4}=40\,920$ supports and all witness-collision patterns are included.

The all-place zero-binomial calculation excludes 40,424 supports. Previously accepted
computations cover at most two distinct nonzero witness roots on every support and all
2,976 canonical $2+1+1$ systems on the 496 residual supports. The present route excludes
all 496 fully-distinct canonical systems: the repaired full-resultant band and 14 direct
replays bring the completed count to 460, and 36 generic plus 216 sign-collision charts
complete the other 36. This inventory now has 496 exclusions and zero unresolved members.

**Why the modular work lifts.** Rank-free Hasse minors give necessary resultants without
inverting coefficients. The full $T=\operatorname{Res}_z(r_z,S)$ is reconstructed from
$B+1$ values with $B=\deg(r_z)\deg_wS$, followed by genuine division and gcd. Ordinary
short-point interpolation does not reconstruct $T\bmod r_w$ and is not used. Preserved
Sylvester degrees and a surviving leading coefficient permit primitive-divisor lifting
from unit modular gcd to rational coprimality; no modular-ideal-emptiness inference is made.
The final collision charts retain allowed disjoint second sign relations rather than
incorrectly dividing them out. A sparse triangular-resultant route independently covers
all 159 systems of the earlier 337/159 frontier with a permanent degree-preservation dual.

This is a second independently checked route to the same scoped theorem as
[[res/ca35-five-term]], not a stronger proposition, an arbitrary-support CA35 theorem, or
a proof of general Casas–Alvero. Centering an ordinary-basis sparse polynomial need not
preserve an at-most-five-term bound. The anonymized paper synthesis pins the final
checkpoint and frontier hashes.
