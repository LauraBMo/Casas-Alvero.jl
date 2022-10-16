module CasasAlvero

using HomotopyContinuation, Nemo
const HC = HomotopyContinuation

export _index, grad, NemoToHC!, _resultant,
    HCnormalizepoly, HCVariables, Nemoresultants, HCresultants

function grad!(out, P)
    out[begin] = Nemo.derivative(P)
    I = eachindex(out)
    for (i,j) in zip(Iterators.drop(I, 1), I)
        out[i] = Nemo.derivative(out[j])
    end
    return out
end

function grad(P)
    out = Vector{typeof(P)}(undef, Nemo.degree(P))
    return grad!(out, P)
end

function NemoToHC!(out, P, hcvars)
    for (e, c) in zip(Nemo.exponent_vectors(P), Int.(ZZ.(Nemo.coeffs(P))))
        out += c*prod(hcvars.^e)
    end
    return out
end

function max_coeff(p, vars, expanded = false)
    return maximum(HC.coefficients(p, vars, expanded = expanded))
end

function _resultant(p, q)
    r = Nemo.resultant(p, q)
    return r//Nemo.content(r)
end

function HCnormalizepoly(p, vars)
    return HC.expand(p/max_coeff(p, vars))
end

function HCVariables(d; symbol = :A)
    return [HC.Variable(symbol, i) for i in _index(d)];
end

# It must be coherent with P's def. in Nemoresultants.
_index(d) = 1:(d-1)
# d >= 3
function Nemoresultants(S, I)
    R, x = Nemo.PolynomialRing(S, "x");
    # wlog:
    # We assume our poly P monic: Ad=1 (dehomog.)
    # Shearing a root with its 1st derivative means having a double root.
    # We assume it is at zero: A0=A1=0 (via linear change of coordinates).
    z = fmpq(0)
    P = R([z, z, gens(S)..., z+1])

    # Now, we have d-2 letters A2,..,A(d-1)
    # AND d-2 derivatives P^(2),...,P^(d-1) for resultants
    # polys = grad(P)
    @debug "The generic poly is:" P
    @debug "The derivatives are:" grad(P)
    return res = [_resultant(P, p) for p in grad(P)[I]]
end
function Nemoresultants(d::Int)
    I = _index(d)
    S, A = Nemo.PolynomialRing(Nemo.QQ, ["A$i" for i in I])
    return Nemoresultants(S, I)
end

# hc_vars = [HC.Variable(:A, i) for i in I]
function HCresultants(d, vars)
    map(Nemoresultants(d)) do r
        hc_r = NemoToHC!(0, r, vars)
        HCnormalizepoly(hc_r, vars)
    end
end

end
