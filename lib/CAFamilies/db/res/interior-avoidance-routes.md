---
id: res/interior-avoidance-routes
title: "Interior associated-prime avoidance: four routes, one modular countermodel"
kind: result
status: obstruction
tags: [obstruction, ia, associated-primes, strategies, socle]
rel:
  - [part_of, q/universal-ia]
  - [uses, res/universal-ia-gate]
refs: []
swarm: [smx6371uv/m3, smx6371uv/m5, smx6371uv/m6, smx6371uv/m7]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx6371uv/m3/interior_avoidance_counterexample_lab.md
    external: true
  - path: ../.ultramath/smx6371uv/m5/socle_colon_strategy.md
    external: true
---

# Four routes into the gate

* **Counterexample lab** (`smx6371uv/m3`): an actual minimal-label **modular obstruction** with an
  exact good-prime route around it. This is the report that shows the gate can genuinely fail at a
  prime without failing over $\mathbb Q$ — the distinction every later argument has to respect.
* **Socle-degree colon criterion** (`smx6371uv/m5`): a sharp finite criterion of the form
  "$g$ is regular iff a specific colon/degree condition holds", certified on one actual reduced
  $n=10,w=4$ word as a finite regression.
* **Degree-dropped terminal numerator** (`smx6371uv/m6`): an exact reduction replacing the terminal
  form by a lower-degree numerator — the algebraic basis for the single-chart unit criterion.
* **Terminal factorization + Koszul plan** (`smx6371uv/m7`): a terminal factorisation criterion and
  the Koszul verification plan that became the closure route (B)/(C) in `res/universal-ia-gate`.

What is missing is the same in all four: a proof that the criterion holds for *every* word rather
than at a chosen chart. The modular countermodel is why that is not a formality.
