---
id: res/terminal-residue-shear
title: "Global terminal-residue shear: Res(P,R) = Res(P,g)^s"
kind: result
status: proved
tags: [ia, shear, residue, sylvester, universal]
rel: []
refs: []
swarm: [smx6aw35q/m5]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx6aw35q/m5/universal_residue_sylvester_shear.md
    external: true
    sha256: 21d1f153072bed496f6dda8196780f98fbea7c4ab631290242ec9e212859ec4d
  - path: ../.ultramath/smx6aw35q/m5/audit_interleavings.py
    external: true
    cmd: "python3 audit_interleavings.py"
    status: pass
---

# The global residue shear

With $\rho_i=y_i^LF(-1/y_i)=(-1)^Lg+\sum_{d=r}^{L-1}K_{i,d}U_d$ and
$K_{i,d}=\sum_{h}(-1)^{d+h}e_hy_i^{L-d-h}$, the declared $(L+s)$-square Sylvester determinant
satisfies $R=\operatorname{Res}^{(L,s)}_T(F,E)=(-1)^{Ls}\prod_i\rho_i$, there are explicit cofactors
$H_d$ with $R-g^s=\sum H_dU_d$, and $\operatorname{Res}(P,\rho_i)=(-1)^{LB}\operatorname{Res}(P,g)$,
$\operatorname{Res}(P,R)=\operatorname{Res}(P,g)^s$.

$n=5$, $a=(1,1,2,0)$: $\rho_x=-g-yU_2$, $\rho_y=-g-xU_2$, residues $2316$ and $5363856=2316^2$.

This is a *factorization*, not an IA proof: everything reduces to nonvanishing of
$\operatorname{Res}(P,g)$, which is the same unknown.
