---
id: res/numerical-is-not-a-theorem
title: "Numerical emptiness is evidence, never a theorem (HC server never run)"
kind: result
status: obstruction
tags: [numerical, discipline, unrun]
rel: []
refs: []
swarm: [smx5z7p5i/m2, smx5zryug/m6]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../results/ca20-hc-server.tar.gz
    external: true
---

# The numerical rule

A numerically empty locus is evidence; a bounded scan is not a general proof; a numerical near-miss
is not a witness. A counterexample needs explicit algebraic coordinates plus an independent exact
verifier checking $\operatorname{Res}_x(f,H_kf)=0$ for $1\le k\le n-1$ and non-pure-power status.

Recorded here because the project built a `HomotopyContinuation.jl` server
(`results/ca20-hc-server/`, archived as a tarball) and **never ran it**. Any future numerical work
should come with a certification path, not with a bigger grid.
