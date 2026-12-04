---
id: res/superseded-reports
title: "Ledger: reports with no card of their own, and why"
kind: result
status: audit
tags: [ledger, superseded, no-report, bookkeeping]
rel:
  - [uses, res/r-le-4]
  - [uses, res/three-roots]
refs: []
swarm: [smwz8cmie/m6, smwziyhfz/m2, smwziyhfz/m3, smwzkj38c/m2, smwzkj38c/m4, smx5jogvt/m7, smx5zryug/m7, smx69iv9s/m3, smx69iv9s/m4, smx69iv9s/m6, smx69iv9s/m7, smx6c29nz/m4, smx6c29nz/m6, smx5gj71v/m7]
created: 2026-12-02
updated: 2026-12-02
evidence:
  - path: data/reports.tsv
    cmd: "bin/cafam build && grep -A100 'Not yet mined' build/coverage.md"
    status: pass
---

# Ledger

Every report in `data/reports.tsv` is either cited by a card or listed here. Three verdicts recur:

**Duplicates.** A report copied between runs.

| report | verdict |
|---|---|
| `smwz8cmie/m6` | byte-identical copy of `smwz3dkrn/m6` (kept as `m6/ref/prior_report.md`); the content is carded as `res/r-le-4` and `res/three-roots` |
| `smx69iv9s/m7` | second copy of the m5 proof of the five-term map (same `SOLUTION.md` title and scope, `exact_certificate/` subtree); the carded statement is `res/ca35-five-term` |

**No report produced.** The member ran code but wrote no document, so there is no claim to card.

| report | state |
|---|---|
| `smwziyhfz/m2` | 25 files of coefficient-ideal/line-root-local code, no report |
| `smwziyhfz/m3` | positivity/crux scripts (`L4_positivity.py`, `moments*.py`), no report |
| `smwzkj38c/m2` | parametrised simple-centroid scripts and `.out` dumps, no report |
| `smx69iv9s/m3` | 42 Singular `.sing`/`.out` pairs, no report |
| `smx5gj71v/m7` | 29 files: per-degree exact ledgers (`n4_all_qq.jsonl` … `n7_sym_qq.jsonl`, Sage and `QQ` variants) with **no report** — raw data behind the restricted-form searches, superseded by the carded statements in `res/hl-restricted-nonvanishing` |

**Void or subsumed artifacts.**

| report | verdict |
|---|---|
| `smwzkj38c/m4` | the Singular runs failed at load: every log records `? cannot open groebner.lib`, so the Gröbner outputs certify nothing. The `.pkl` dumps are the failed run's state. The simple-centroid case stays **open** (`fam/n-5-1-5-simple-centroid`) |
| `smx69iv9s/m4` | artifact store only (`results/c211`, 4,657 files): the legacy 84-resultant 2+1+1 checks, which `smx69iv9s/m8` states are contained in the complete count and therefore not added again. The completed statements are `res/ca35-five-term` and `res/ca35-211-audit` |
| `smx69iv9s/m6` | scripts plus `qq_*` logs; two of the logs (`qq_33_31_30_29.log`, `qq_33_32_30_29.log`) are **empty**, i.e. stopped runs, not finished ones. Nothing to cite |
| `smx5jogvt/m7` | empty member directory (0 files) |
| `smx5zryug/m7` | empty member directory (0 files) |
| `smx6c29nz/m4` | 272 files, artifact-only (no report): certificate shards feeding `res/ca35-residual-orbit-audit` |
| `smx6c29nz/m6` | 45 files, artifact-only (no report): further shards of the same residual-orbit campaign |

The point of this card is that "not cited" is a decision with a reason, not an omission. Two of these
(the failed Singular load and the empty `qq` logs) are correctness-relevant: without the ledger, a
future reader would take those artifacts for evidence.
