"""
    CasasAlvero

Tools for the Casas–Alvero problem, and the family database of the work on it.

The repository has two halves:

* this package — small **exact** utilities: the Hasse derivative ladder, the pure-power
  test, and access to the bundled database;
* `lib/CAFamilies` — the database itself, 180 cards recording the families
  examined, the results, the methods, the literature and the open questions.

`Nemo` and `HomotopyContinuation` are **optional**: load them and the package extensions
in `ext/` provide the polynomial ladder on Nemo types (`grad`, `grad!`) and the
HomotopyContinuation bridge (`to_hc`, `max_coeff`). Without them everything here still
works, which keeps `Pkg.test()` fast and dependency-free.
"""
module CasasAlvero

export hasse_derivative, hasse_derivatives, is_pure_power, pure_power_centre,
       db_root, families, families_summary,
       grad, grad!, to_hc, max_coeff

using CAFamilies

include("hasse.jl")
include("database.jl")

# Extended by the package extensions in ext/ (see Project.toml `[extensions]`).
# The docstrings live here, on the generic functions, so that `?grad` works even when
# Nemo is not loaded and the method does not exist yet.

"""
    grad(P) -> Vector

The derivative ladder `[P', P'', …, P^(deg P)]` of a polynomial `P`.

*Method from the `Nemo` extension.* Requires `using Nemo`.
"""
function grad end

"""
    grad!(out, P) -> out

Fill the preallocated vector `out` (length `degree(P)`) with `P', P'', …, P^(deg P)`.

*Method from the `Nemo` extension.* Requires `using Nemo`.
"""
function grad! end

"""
    to_hc(P, hcvars) -> HomotopyContinuation expression

Convert the Nemo polynomial `P` into a HomotopyContinuation expression in the variables
`hcvars`. Coefficients are pushed as `Int`; larger coefficients raise `InexactError`
rather than rounding. The result is returned (it does not mutate an argument).

*Method from the `Nemo` + `HomotopyContinuation` extension.*
"""
function to_hc end

"""
    max_coeff(p, vars; expanded = false) -> Number

Largest coefficient of the HomotopyContinuation expression `p` in the variables `vars`.

*Method from the `Nemo` + `HomotopyContinuation` extension.*
"""
function max_coeff end

end # module
