"""
Extension on `Nemo` + `HomotopyContinuation`: the numerical bridge.

Activated by `using Nemo, HomotopyContinuation`.
"""
module CasasAlveroHCExt

using CasasAlvero
using Nemo
using HomotopyContinuation
const HC = HomotopyContinuation

import CasasAlvero: to_hc, max_coeff

"""
    to_hc(P, hcvars) -> HC expression

Convert a Nemo polynomial `P` into a HomotopyContinuation expression in the variables
`hcvars`, by pushing every `(exponent vector, integer coefficient)` pair across.

Note the semantics inherited from `NemoToHC!`: this **returns** the expression. The old
name advertised mutation, but `out += …` rebinds, so the caller must use the result.
Coefficients are truncated to `Int`; polynomials whose coefficients exceed `Int` will
raise an `InexactError`, which is preferable to silently rounding.
"""
function to_hc(P, hcvars)
    out = zero(first(hcvars))
    for (e, c) in zip(exponent_vectors(P), Int.(ZZ.(coeffs(P))))
        out += c * prod(hcvars .^ e)
    end
    return out
end

"""
    max_coeff(p, vars; expanded = false) -> Number

Largest coefficient of the HomotopyContinuation expression `p` in `vars`.
"""
max_coeff(p, vars; expanded = false) = maximum(HC.coefficients(p, vars, expanded = expanded))

end # module
