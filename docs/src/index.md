```@meta
CurrentModule = CasasAlvero
```

# CasasAlvero

Tools for the Casas–Alvero problem, and access to the family database in `lib/CAFamilies`.

```julia
using CasasAlvero
hasse_derivatives([1, -2, 1])      # (x-1)^2 : H_0, H_1, H_2
is_pure_power([-8, 12, -6, 1])     # (x-2)^3
families_summary()                 # card counts by kind
```

## Family database

`lib/CAFamilies` records the families of polynomials examined in this project: 182 cards
(45 families, 96 results, 9 methods, 17 references, 7 strata, 5 questions, 1 plan), typed
relations between them, and a citation for every one of the 206 run reports behind them.

**[Open the interactive browser →](families.html)** — search by id, title or status, click
through the `part_of` / `settled_by` / `distinct_from` edges, and see each card's local
neighbourhood. One self-contained HTML file: no server, no network, no tracking.

![Containment tree](img/containment-tree.png)

*Every family placed under its stratum, coloured by status: green excluded, amber partial,
red open, grey closed.*

![Kind × status](img/card-matrix.png)

*The empty cells are meaningful: no family is `proved` (families are `excluded`), no result is
`open` (openness lives in questions and families).*

![Card anatomy](img/card-anatomy.png)

*One card and its typed neighbourhood — the figure that explains the schema better than prose does.*

```@index
```

```@autodocs
Modules = [CasasAlvero]
```

## Optional extensions

Four exported functions only have methods when the optional packages are loaded:

| function | needs |
|---|---|
| `grad`, `grad!` | `Nemo` |
| `to_hc`, `max_coeff` | `Nemo` and `HomotopyContinuation` |

They are declared here as generic functions with their docstrings, and implemented in
`ext/CasasAlveroNemoExt.jl` and `ext/CasasAlveroHCExt.jl`. `@autodocs` cannot list the
extension modules because they are not loaded in a plain `using CasasAlvero` session.
