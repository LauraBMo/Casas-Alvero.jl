
export grad, NemoToHC, HCnormalizepoly, HCVariables

function grad!(out, P)
    Q = P
    for i in eachindex(out)
        Q = Nemo.derivative(Q)
        out[i] = Q
    end
    return out
end
function grad(P)
    out = Vector{typeof(P)}(undef, Nemo.degree(P))
    return grad!(out, P)
end

function empty_content(r)
    c = Nemo.gcd(collect(Nemo.coeffs(r)))
    return (c != 0) ? divexact(r, c) : r
end

convert_ZZcoeffs(c) = Int(ZZ(c))
function NemoToHC!(HC_P, Nemo_P, hcvars; f=convert_ZZcoeffs)
    for (e, c) in zip(Nemo.exponent_vectors(Nemo_P), Nemo.coeffs(Nemo_P))
        HC_P += f(c)*prod(hcvars.^e)
    end
    return HC_P
end
NemoToHC(P, hcvars; f=convert_ZZcoeffs) = NemoToHC!(zero(eltype(hcvars)), P, hcvars; f=f)
NemoToHC(hcvars; f=convert_ZZcoeffs) = P -> NemoToHC(P, hcvars; f=f)

function HCnormalizepoly(p, vars)
    c = maximum(HC.coefficients(p, vars))
    return p/c
end
HCnormalizepoly(vars) = p -> HCnormalizepoly(p, vars)

function HCVariables(d; symbol = :A)
    return [HC.Variable(symbol, i) for i in I_Svars(d)]
end
