"""
    CasasAlvero

Tools for the Casas–Alvero problem, and the family database of the work on it.

The repository has two halves:

* this package — small **exact** utilities: the Hasse derivative ladder, the pure-power
  test, and access to the bundled database;
* [`CAFamilies`](lib/CAFamilies) — the database itself, 180 cards recording the families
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
function grad! end
function grad end
function to_hc end
function max_coeff end

end # module
