---
id: res/hl-support-three
title: "Hypothesis L for support three: uniform branches, arithmetic families, terminal blocks"
kind: result
status: proved
tags: [proved, scoped, hypothesis-l, support-three, terminal-blocks]
rel:
  - [part_of, q/hypothesis-l]
  - [uses, res/hl-restricted-nonvanishing]
refs: []
swarm: [smx5kobrw/m1, smx5kobrw/m3, smx5kobrw/m5, smx5kobrw/m6]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx5kobrw/m1/general_support_three_factor_audit.md
    external: true
  - path: ../.ultramath/smx5kobrw/m6/nonuniform_three_label_block.md
    external: true
---

# Support three, done properly

Four reports that together make support three the best-understood restricted family:

* **Uniform branches** (`smx5kobrw/m1`): an exact factorisation of the restricted resultant for every
  centred three-element coefficient pattern, with a proof audit of each branch.
* **Arithmetic families** (`smx5kobrw/m3`): exact exclusion in characteristic zero for supports
  $\{3,6,9\}$ and $\{4,8,12\}$ — arithmetic progressions of exponents, complete for those families.
* **Initial gap** (`smx5kobrw/m5`): the initial-support segment obstruction, complete proof for the
  family.
* **Nonuniform terminal three-label block** (`smx5kobrw/m6`): exact nonvanishing for every $n\ge5$
  with a nonuniform block — one of the few *degree-uniform* statements in this line.

The general elimination for every terminal block $X^{n-s-1}Y^{s-1}0$ is an exact partial
factorisation, explicitly not universal nonvanishing.
