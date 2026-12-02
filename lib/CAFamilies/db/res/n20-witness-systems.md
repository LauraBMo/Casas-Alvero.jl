---
id: res/n20-witness-systems
title: "Degree 20: witness systems, sparse modular classes, two-anchor lines"
kind: result
status: proved
tags: [degree-20, witness-systems, modular, coefficient-lines]
degree: 20
rel:
  - [uses, res/n20-support-5]
refs: []
swarm: [smx5jogvt/m2, smx5jogvt/m5, smx5mk665/m1, smx5mk665/m2, smx5mk665/m4, smx5mk665/m5, smx5mk665/m6]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx5mk665/m1/report.md
    external: true
  - path: ../.ultramath/smx5mk665/m6/report.md
    external: true
  - path: ../.ultramath/smx5jogvt/m2/report.md
    external: true
---

# Degree 20: witness-system bookkeeping

Where the degree-20 work kept its finer bookkeeping. These are the reports that make the chart counts
auditable, plus the scoped exclusions that do not belong to any single pattern card.

| content | source |
|---|---|
| 56 normalised five-monomial witness systems excluded, with centred root-space continuation | `smx5jogvt/m2` |
| the remaining regular-pair branch $(d,q)=(5,2)$ of phase 1 | `smx5jogvt/m5` |
| exact sparse modular classification and six-root scans | `smx5mk665/m1` |
| six-root strata with maximum multiplicity $\le6$ | `smx5mk665/m2` |
| complete conditional classification of a high-derivative witness stratum | `smx5mk665/m4` |
| six-root modular data from affine–Frobenius lifts | `smx5mk665/m5` |
| 5,985 affine coefficient lines with arbitrary root structure | `smx5mk665/m6` |

**Superseded sub-claim.** `smx5mk665/m2` (file named `report_max6_incomplete.md`) concludes a
multiplicity-$\le6$ exclusion by an earlier route; the accepted final statements are the
multiplicity-$\le10$ bound (`res/n20-max-mult-10`) and the chart assignment of `res/n20-six-root`.
The report's own file name flags the gap. Recorded here, not deleted: it is the audit trail for why
the later bound was needed.
