---
id: res/hl-two-orbit
title: "Two-orbit configurations: balanced coprimality and a degree-uniform interior obstruction"
kind: result
status: proved
tags: [proved, two-orbit, rotational, obstruction, degree-uniform]
rel:
  - [part_of, q/hypothesis-l]
  - [uses, res/hl-restricted-barriers]
refs: []
swarm: [smx5zryug/m5, smx5zryug/m8]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx5zryug/m5/balanced_two_orbit_obstruction.md
    external: true
  - path: ../.ultramath/smx5zryug/m8/two_orbit_obstruction.md
    external: true
---

# Two orbits

* **Balanced case** (`smx5zryug/m5`): for two distinct rotational orbits, coprimality holds, and what
  remains is a single **same-orbit moment equation** — stated exactly, unsolved.
* **Interior case** (`smx5zryug/m8`): a *degree-uniform* obstruction excluding the interior two-orbit
  class of possible full CA root configurations in every degree.

The pair is the project's clearest example of a reduction that is complete except for one equation:
the balanced case is closed up to an explicit moment condition, not "morally closed". That residual
equation is a good target for the Abel–Vieta calculus (`meth/abel-vieta`).
