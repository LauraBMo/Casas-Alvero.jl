---
id: res/mobius-transport-failure
title: "Reciprocal Möbius transport fails rung-by-rung (no global negative result)"
kind: result
status: proved
tags: [mobius, reciprocal, induction, transport]
rel: []
refs: []
swarm: [smwziyhfz/m5, smwzj1uvn/m3]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smwziyhfz/m5/proof.md
    external: true
    cmd: "python3 verify_all_m5.py"
    status: pass
  - path: ../.ultramath/smwzj1uvn/m3/verify_mobius.py
    external: true
    cmd: "python3 verify_mobius.py"
    status: pass
---

# Möbius transport

Reciprocating $f=x^MG$ to $q=x^RG(1/x)/G(0)$ gives an exact Möbius transport identity for each
root-local coefficient polynomial. What fails is the *pointwise rung-by-rung* rule: the transported
rung conditions do not line up level by level.

**Scope discipline.** The accepted reports limit themselves to that pointwise failure. They do not
prove that every global reciprocal induction is impossible — that stronger claim was submitted,
rejected, and withdrawn. All C1–C12 exact checks pass on rerun.
