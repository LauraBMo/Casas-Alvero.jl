---
id: res/ia-cofactor-algebra
title: "Integral residue cofactors, Sylvester power laws, and centre-block transport"
kind: result
status: proved
tags: [proved, ia, cofactors, sylvester, centre-block]
rel:
  - [part_of, q/universal-ia]
  - [uses, res/terminal-residue-shear]
refs: []
swarm: [smx6aw35q/m2, smx6aw35q/m7]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx6aw35q/m2/direct_ci_residue_cofactors.md
    external: true
  - path: ../.ultramath/smx6aw35q/m7/center_change_algebra.md
    external: true
---

# Word-uniform integral algebra for the gate

* **Direct CI residue cofactors** (`smx6aw35q/m2`): new word-uniform algebra, for every actual
  normalised $F/U$ word, with explicit integral cofactors and a declared Sylvester power law. This
  is the "cofactor, not just determinant" version of the product law.
* **Centre-block transport** (`smx6aw35q/m7`): two word-uniform integral recurrence identities and a
  canonical last-form representative derived from them, with the exact terminal residual equation.

Both are *identities*, true for every word; neither is a nonvanishing theorem. They are the raw
material for route (C) of `res/universal-ia-gate` — what is still missing is the statement that the
cofactor does not vanish, which no identity can supply.
