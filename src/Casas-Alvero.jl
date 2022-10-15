module Casas-Alvero

using HomotopyContinuation, Nemo
const HC = HomotopyContinuation

function grad!(out, P)
    out[begin] = derivative(P)
    I = eachindex(out)
    for (i,j) in zip(Iterators.drop(I,1), I)
        out[i] = derivative(out[j])
    end
    return out
end

function grad(P)
    out = Vector{typeof(P)}(undef, Nemo.degree(P))
    return grad!(out, P)
end

function NemoToHC!(out, P, hcvars)
    for (e, c) in zip(exponent_vectors(P), Int.(ZZ.(coeffs(P))))
        out += c*prod(hcvars.^e)
    end
    return out
end

function max_coeff(p, vars, expanded = false)
    return maximum(HC.coefficients(p, vars, expanded = expanded))
end

