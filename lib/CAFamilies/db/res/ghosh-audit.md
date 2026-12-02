---
id: res/ghosh-audit
title: "Audit of Ghosh 2501.09272: conditional, with the gap located"
kind: result
status: conditional
tags: [ghosh, audit, hypothesis-l, conditional]
rel:
  - [uses, res/hypothesis-l-resultant]
refs: [ref/ghosh-2025-conditional]
swarm: [smwzksze6/m2, smwzksze6/m3, smwzksze6/m4, smwzksze6/m5, smwzl31de/m1, smwzl31de/m2, smwzl31de/m3, smx5evpk7/m8]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smwzksze6/m5/report.md
    external: true
  - path: ../.ultramath/smwzksze6/m4/homological_audit.md
    external: true
  - path: ../.ultramath/smx5evpk7/m8/v3_dependency_ledger.md
    external: true
---

# What the Ghosh v3 audits found

The conditional structure is: a uniform Łojasiewicz estimate on the elementary-symmetric family,
proved on compact subsets of a Zariski-open set of coefficients; everything else follows.

The audits in this project (`smwzksze6`, `smwzl31de`, `smx5evpk7`) independently reconstruct the
regular-sequence reduction, the Abel–Gontcharoff/Brouwer step, the Koszul-depth argument, the
coefficient filtration, and the determinant steps. They find the **specialisation step** — passing
from a compact subset to the whole parameter space — unsupported, and in one version an explicit
failure of the Proposition 6.5 specialisation argument.

Consequence: cite Ghosh as *conditional*. The missing input has a finite formulation
([[res/hypothesis-l-resultant]]), so this is a case where the project's machinery could in principle
close a literature gap — but it has not.
