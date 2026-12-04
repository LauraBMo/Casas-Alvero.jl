---
id: res/ph-explicit-minors
title: "Explicit PH sections and nonzero integral minors for three infinite families"
kind: result
status: proved
tags: [proved, ph, minor, explicit, families]
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/macaulay-minor]
refs: []
swarm: [smx654l0p/m3, smx654l0p/m4, smx654l0p/m5]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx654l0p/m3/explicit_terminal_ph_minor.md
    external: true
  - path: ../.ultramath/smx654l0p/m4/initial_two_rung_minor.md
    external: true
  - path: ../.ultramath/smx654l0p/m5/dummy_terminal_sylvester_minor.md
    external: true
---

# Three written-down minors

The value of these reports is that the certificate is *explicit*: a section, a matrix, a determinant,
not an existence statement.

* **Two infinite families** (`smx654l0p/m3`): explicit PH section plus a nonzero integral Macaulay
  minor; the two gates are kept separate in the write-up.
* **Two-initial-rung family** (`smx654l0p/m4`): a **unimodular** Macaulay minor — determinant $\pm1$,
  so the certificate is a unit over $\mathbb Z$ and survives every prime.
* **Dummy-terminal family** (`smx654l0p/m5`): an exact integral Sylvester/socle minor, complete
  characteristic-zero proof for the labelled family.

The unimodular case is worth singling out: a $\pm1$ minor needs no good-prime argument at all, which
is the strongest form a certificate can take in this project.
