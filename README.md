# Casas-Alvero.jl

[![Build Status](https://github.com/LauraBMo/Casas-Alvero.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/LauraBMo/Casas-Alvero.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Docs](https://img.shields.io/badge/docs-dev-blue.svg)](https://LauraBMo.github.io/Casas-Alvero.jl/dev/)

Two things that belong together: **tools** for the Casas–Alvero problem, and the **family
database** of the work done on it.

```julia
julia> using CasasAlvero

julia> hasse_derivatives([1, -2, 1])       # (x-1)^2 : H_0, H_1, H_2
3-element Vector{Vector{Int64}}:
 [1, -2, 1]
 [0, 1, -2]
 [0, 0, 1]

julia> is_pure_power([-8, 12, -6, 1]), pure_power_centre([-8, 12, -6, 1])
(true, 2)

julia> families_summary()
(cards = 180, stratum = 7, family = 45, result = 96, method = 9,
 reference = 17, question = 5, plan = 1)
```

## Layout

```
Casas-Alvero.jl/
├── src/                 # this package: exact utilities, no heavy dependencies
├── ext/                 # optional bridges, loaded only when Nemo / HC are present
├── lib/CAFamilies/      # the family database (cards, checker, CLI, figures)
├── docs/                # Documenter site
├── test/                # Pkg.test() — fast, no Nemo, no HC
├── notes/               # scratch, kept out of the package
└── Project.toml         # [deps] CAFamilies + [sources] CAFamilies = lib/CAFamilies
```

`CAFamilies` is a sub-package resolved through the `[sources]` section, so a fresh clone
needs no registration and no `dev` call:

```julia
julia> using Pkg; Pkg.instantiate()   # resolves CAFamilies from lib/CAFamilies
julia> using CasasAlvero
```

`[sources]` needs Julia ≥ 1.12 (`[compat] julia = "1.12"`, the version CI tests).

## The two halves

**CasasAlvero** — exact, small, tested:

| function | meaning |
|---|---|
| `hasse_derivative(a, k)`, `hasse_derivatives(a)` | `H_k f = f^(k)/k!` on ascending coefficient vectors, exactly |
| `pure_power_centre(a)`, `is_pure_power(a)` | is `f = c(x-b)^n`? and what is `b` |
| `db_root()`, `families()`, `families_summary()` | the bundled database |

**Optional extensions** (activated by loading the packages, so `Pkg.test()` stays fast):

| function | needs | meaning |
|---|---|---|
| `grad(P)`, `grad!(out, P)` | `Nemo` | derivative ladder of a Nemo polynomial |
| `to_hc(P, hcvars)`, `max_coeff(p, vars)` | `Nemo`, `HomotopyContinuation` | push a Nemo polynomial into HomotopyContinuation |

`to_hc` returns the expression (the old `NemoToHC!` advertised mutation but rebinds `out`).

## The family database

[`lib/CAFamilies`](lib/CAFamilies) is a card database of the families of polynomials
examined in this line of work: 180 cards (45 families, 96 results, 9 methods, 17 references,
7 strata, 5 questions, 1 plan), 222 typed edges, and a citation for **every one of the 206
member reports** of the runs behind it.

```bash
lib/CAFamilies/bin/cafam check     # validate every card and the graph
lib/CAFamilies/bin/cafam build     # regenerate the HTML browser and figures
lib/CAFamilies/bin/cafam open      # what is still open, ranked by degree
```

Or open `lib/CAFamilies/db/` as an **Obsidian vault** — front matter and `[[id]]` links are
native, so the graph view and backlinks work with no plugin. Start with
[`lib/CAFamilies/README.md`](lib/CAFamilies/README.md).

The published documentation site carries the same material: an interactive browser at
`/families.html` plus the generated figures. After changing cards, refresh it with

```bash
lib/CAFamilies/bin/cafam build
lib/CAFamilies/bin/cafam export html --out docs/src/families.html
cp lib/CAFamilies/docs/img/*.png docs/src/img/
```

(`docs/src/` is the only place Documenter serves static files from, hence the copy.)

A one-card sample of what the database encodes:

```yaml
id: fam/n35-centred-5-term
kind: family
status: excluded              # 40,920 centred supports, complete
rel:
  - [part_of, strat/n35]
  - [settled_by, res/ca35-five-term]
  - [distinct_from, fam/n35-5-term-2-witness, "support statement vs witness-count statement"]
evidence:
  - path: ../.ultramath/smx69iv9s/m5/SOLUTION.md   # external: the run lives outside this repo
    cmd: "bash reproduce.sh"
```

The rule that keeps it honest: a card claiming `excluded` or `proved` must carry evidence and
a `settled_by` edge to a result card, or the checker fails.

## What changed in this restructure

* the module could not load (`module Casas-Alvero` is `Casas - Alvero`, and the file had no
  closing `end`); the package is now `CasasAlvero`, repo name unchanged;
* `Nemo` / `HomotopyContinuation` moved from hard dependencies to weak dependencies with
  extensions, so the core loads and tests in seconds;
* `src/laura.jl` moved to `notes/laura-scratch.jl` (it is a commented scratchpad, not code);
* the database entered as `lib/CAFamilies` with `[deps]` + `[sources]` wiring;
* CI matrix updated from Julia 1.0/1.8 to 1.11/1/nightly (1.0 cannot parse `[sources]`).

## Status

The database records what is known about the conjecture and does not settle it: no proof and
no characteristic-zero counterexample. See `lib/CAFamilies/build/where-to-look.md` for the
open fronts and `lib/CAFamilies/db/plan/attack-plan.md` for the current plan.

## Licence

MIT — see [LICENSE](LICENSE). The database text is additionally available under CC BY 4.0
(see `lib/CAFamilies/LICENSE`).
