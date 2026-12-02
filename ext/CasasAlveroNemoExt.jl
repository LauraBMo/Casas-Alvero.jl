"""
Extension on `Nemo`: the derivative ladder on Nemo/AbstractAlgebra polynomials.

Activated by `using Nemo`. Nothing else in `CasasAlvero` needs Nemo.
"""
module CasasAlveroNemoExt

using CasasAlvero
using Nemo

import CasasAlvero: grad!, grad

"""
    grad!(out, P) -> out

Fill `out` with `P', P'', …, P^(deg P)`. `out` must have length `degree(P)`.
"""
function grad!(out, P)
    out[begin] = derivative(P)
    I = eachindex(out)
    for (i, j) in zip(Iterators.drop(I, 1), I)
        out[i] = derivative(out[j])
    end
    return out
end

"""
    grad(P) -> Vector

The derivative ladder of `P`: `[P', P'', …, P^(deg P)]`.
"""
function grad(P)
    out = Vector{typeof(P)}(undef, Nemo.degree(P))
    return grad!(out, P)
end

end # module
