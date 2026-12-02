---
id: res/word-normal-forms
title: "Word normal forms: carry-free forms, label-face cocycle, factor-adding obstruction"
kind: result
status: proved
tags: [proved, words, normal-forms, cocycle, obstruction]
rel:
  - [uses, res/witness-free-cover]
refs: []
swarm: [smx04xati/m2, smx04xati/m3, smx04xati/m4, smx04xati/m5]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx04xati/m4/report.md
    external: true
  - path: ../.ultramath/smx04xati/m5/contact-face-finiteness.md
    external: true
  - path: ../.ultramath/smx04xati/m3/factor_adding_obstruction.md
    external: true
---

# Normal forms for words

* **Carry-free word normal forms** (`smx04xati/m4`): a correct carry-free normal form for every word,
  plus an **exact arithmetic obstruction** — the obstruction that says a purely arithmetic
  normal-form argument cannot prove nonvanishing. The report is explicit that no general
  nonvanishing follows.
* **Label-face cocycle and finite minimal-contact strata** (`smx04xati/m5`): a characteristic-free
  collision/deletion law for the reduced systems, and finiteness of the minimal-contact strata.
* **Support strata and label degeneration** (`smx04xati/m2`): exact Vieta transport between a support
  stratum and its degenerate label configurations.
* **Factor-adding residual normal form** (`smx04xati/m3`): the residual normal form when a factor is
  added, plus the terminal-run multiplicity obstruction — an independent necessary condition.

The carry is the detail that breaks naive inductions on the word: coefficients at rung $d$ depend on
*all* earlier $b_h$, so "add a label" changes every row. The cocycle in `m5` is the exact bookkeeping
for that.
