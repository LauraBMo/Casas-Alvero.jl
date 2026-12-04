---
id: res/lean-core
title: "Lean/Mathlib core of the R≤4 theorem, no sorry"
kind: result
status: formalized
tags: [lean, mathlib, formalised, core-only]
rel: []
refs: [ref/formal-conjectures]
swarm: [smwz8cmie/m8]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../results/r-le-4-proof/formal-core/CasasAlvero.lean
    external: true
  - path: ../results/r-le-4-proof/formal-core/verify.sh
    external: true
    cmd: "bash verify.sh"
    status: pass
---

# The Lean core

`verify.sh` compiles the package and audits axioms: no `sorry`, standard axioms only, one harmless
unused-`simp` linter warning. It covers the backward-tower core, the gcd/root bridge, centroid and
tail reductions, two-root exclusion and the normalized three-root case.

It is **not** a formalisation of $R\le4$, and certainly not of CA. Formalising one stratum theorem
on top of [[ref/formal-conjectures]] is a realistic target; formalising the elimination certificates
is not.
