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
