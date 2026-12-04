---
id: res/v3-induction-rees
title: "The conditional induction, its Rees/Koszul filtration, and Hypothesis L as total incidence"
kind: result
status: audit
tags: [audit, ghosh, induction, rees, incidence, hypothesis-l]
rel:
  - [uses, res/hypothesis-l-resultant]
  - [part_of, q/hypothesis-l]
refs: [ref/ghosh-2025-conditional]
swarm: [smx5evpk7/m2, smx5evpk7/m5, smx5evpk7/m6, smx5evpk7/m7]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx5evpk7/m5/conditional_induction.md
    external: true
  - path: ../.ultramath/smx5evpk7/m7/hypothesis_L_total_incidence.md
    external: true
---

# Where the induction lives

* **The conditional induction** (`smx5evpk7/m5`): the label/degree induction reconstructed in
  algebraic, geometric and analytic form, with the two normalised resultants and the word schemes
  written out. This is the load-bearing step: if the induction is sound, only Hypothesis L remains.
* **Deformations, Rees geometry, Koszul filtration** (`smx5evpk7/m2`): the filtration ingredient, with
  the two gradings kept separate (a bookkeeping detail that changes several statements).
* **Universal incidence and Vieta geometry** (`smx5evpk7/m6`): the labelled-root/coefficient-resultant
  and finite-cover parts, translated. This is what connects v3's covers to
  `res/witness-free-cover`.
* **Hypothesis L as a saturated total-incidence problem** (`smx5evpk7/m7`): the analytic hypothesis
  restated as a saturation/total-incidence condition — the formulation closest to a scheme-theoretic
  proof or refutation.

Collectively: the conditional proof is a *reduction*, and these four reports describe the reduction
honestly. What they do not do is discharge it.
