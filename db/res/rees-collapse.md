---
id: res/rees-collapse
title: "Rees leading forms collapse exactly; the reduced-resultant cocycle and its support obstruction"
kind: result
status: obstruction
tags: [obstruction, rees, leading-forms, cocycle, torus]
rel:
  - [uses, res/word-normal-forms]
refs: []
swarm: [smx04xati/m1, smx04xati/m6]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx04xati/m6/rees_interoperability.md
    external: true
  - path: ../.ultramath/smx04xati/m1/report.md
    external: true
---

# Rees collapse

* **Rees leading forms of the reduced models** (`smx04xati/m6`): they collapse exactly, with a norm
  cocycle governing how the collapse interacts with resultants. Stated by the report as an
  interoperability result and a **general method counterexample** — i.e. it is the reason "take the
  Rees leading form and argue on the torus" does not prove Hypothesis L.
* **Torus resultant interoperability** (`smx04xati/m1`): a reduced-resultant cocycle across charts and
  a sharp support obstruction — the cocycle tells you which charts you may glue, and the obstruction
  tells you where gluing fails.

These two are the geometric counterpart of `res/word-normal-forms`: the same failure (a naive
normal-form argument cannot see the missing nonvanishing) appears once algebraically and once
geometrically.
