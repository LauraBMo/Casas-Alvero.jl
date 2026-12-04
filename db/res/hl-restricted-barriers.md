---
id: res/hl-restricted-barriers
title: "Hypothesis L: the barrier ledger — why the restricted forms still have zeros"
kind: result
status: obstruction
tags: [obstruction, hypothesis-l, barriers, roots, geometry]
rel:
  - [part_of, q/hypothesis-l]
  - [uses, res/hl-restricted-nonvanishing]
refs: []
swarm: [smx5gj71v/m1, smx5gj71v/m2, smx5gj71v/m6, smx5jipjf/m1, smx5jipjf/m3, smx5jipjf/m4, smx5jipjf/m5, smx5jipjf/m6, smx5jipjf/m7]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx5gj71v/m2/collision_support_barrier.md
    external: true
  - path: ../.ultramath/smx5jipjf/m3/equicircular_obstruction.md
    external: true
---

# The barrier ledger

Every entry is an exact statement about *where a nonzero common zero could be*, and each one removes
a region. Together they are the strongest evidence that the restricted resultants are nonzero
everywhere — and the precise reason that is still unproved.

* **Collision-support barrier** (`smx5gj71v/m2`): for every $n,j,u$ in characteristic zero, a nonzero
  common zero of the actual restricted forms must have at least **three distinct nonzero** root
  values. So two-support configurations cannot be the obstruction.
* **Analytic root localisation** (`smx5gj71v/m1`): two root-localisation statements for every degree
  and word, plus nonvanishing for one exact family.
* **Torus/configuration identities** (`smx5gj71v/m6`): exact necessary conditions for a nonzero common
  zero, as identities on the torus.
* **Equicircular obstruction** (`smx5jipjf/m3`, complete proof of the equicircular case): roots on a
  common circle force a contradiction.
* **Rotational orbits** (`smx5jipjf/m4`): exact derivative factorisations, resolving the
  **multi-radius** ansatz.
* **Radial Vandermonde obstruction** (`smx5jipjf/m6`): exact exclusion whenever the distinct nonzero
  root values are radially aligned.
* **First-support moment / equimodular exclusion** (`smx5jipjf/m7`): a new exact necessary condition,
  excluding the equimodular configuration.
* **Centre homotopies** (`smx5jipjf/m5`): exact resultant factorisation for centre homotopies, hence a
  precise obstruction to propagating Hypothesis L by naive centre homotopy — the tempting
  "move the centre continuously" argument.
* **Reciprocal transport + uniform denominator barrier** (`smx5jipjf/m1`): the first-rung transport
  identity holds exactly, but a uniform denominator obstruction blocks the naive induction.

Pattern: every barrier says "not *that* configuration", and none says "no configuration". That is
what a proof of Hypothesis L has to close.
