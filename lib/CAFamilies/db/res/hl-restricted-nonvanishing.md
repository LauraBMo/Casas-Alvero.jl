---
id: res/hl-restricted-nonvanishing
title: "Hypothesis L: exact nonvanishing on the families where it is known"
kind: result
status: proved
tags: [proved, scoped, hypothesis-l, nonvanishing, words]
rel:
  - [part_of, q/hypothesis-l]
refs: []
swarm: [smx5gj71v/m3, smx5gj71v/m4, smx5gj71v/m5, smx5jipjf/m2, smx5jipjf/m8]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: ../.ultramath/smx5gj71v/m3/prefix_CI_report.md
    external: true
  - path: ../.ultramath/smx5jipjf/m8/support_246_nonvanishing.md
    external: true
---

# What is proved about the restricted resultants

The honest positive ledger for the restricted Hypothesis-L forms. Each item is an *explicit infinite
family* of words for which the actual restricted projective resultant is proved nonzero in
characteristic zero — not a general result:

| family | source |
|---|---|
| every $n\ge4$ and every word with **at most two labels** | `smx5gj71v/m3` |
| centred sparse words (explicit infinite family) | `smx5gj71v/m4` |
| the valuation-barrier family (Theorem 1 of that note) | `smx5gj71v/m5` |
| unequal-endpoint words, via the **three-label block invariant** and its torus primes | `smx5jipjf/m2` |
| support $\{2,4,6\}$, all degrees | `smx5jipjf/m8` |

Two structural points worth keeping: the two-label case is the base of every induction attempted
later, and the three-label invariant is the first place where unequal endpoints (not just support
size) enter.

Universal Hypothesis L is **not** proved — see `q/hypothesis-l` and the barrier ledger
`res/hl-restricted-barriers`.
