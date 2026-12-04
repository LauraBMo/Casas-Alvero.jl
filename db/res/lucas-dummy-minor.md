---
id: res/lucas-dummy-minor
title: "Lucas-dummy theorem: PH is free under DLC_p, with an explicit socle minor"
kind: result
status: proved
tags: [ph, lucas, artinian, every-characteristic, minor]
rel: []
refs: []
swarm: [smx654l0p/m2, smx654l0p/m8, smx654l0p/m6]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx654l0p/m2/lucas_dummy_minor.md
    external: true
    cmd: "python3 verify_lucas_dummy_minor.py"
    status: pass
  - path: ../.ultramath/smx654l0p/m6/adversarial_ph_restoration_audit.md
    external: true
---

# The Lucas-dummy theorem

Under the dummy-Lucas condition DLC$_p$: for $1\le d\le n-2$, $p\nmid\binom nd$ implies $b_d=0$ —
a division-free cofactor identity makes the proper prefix **Artinian in every characteristic**, with
box bases giving $\mu_{U_L}\equiv(-1)^L I_D \pmod p$ and $\det\equiv(-1)^{LD}$.

DLC$_p$ holds for every word when $n=p^e$. Verified: $n=12/p=2$ (negative control), $n=16/p=2$,
$n=18/p=2$, $n=25/p=5$ via `verify_lucas_dummy_minor.py`; the independent audit is
`verify_n11_macaulay.py` (note: `audit_dummy_terminal.py` / `audit_n11_macaulay.py` do not exist,
despite being cited in older notes).

This is a PH theorem inside a restricted family, not universal PH — the prefix outside the
DLC/FR/staircase families remains open.
