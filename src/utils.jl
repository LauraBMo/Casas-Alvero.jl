
export grad, NemoToHC, HCnormalizepoly, HCVariables, sylvester_matrix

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

convert_QQcoeff(c) = Float64(Rational(QQ(c)))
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

_derivative(v::AbstractVector) = v[2:end].*(1:(size(v,1)-1))
function _derivative(v::AbstractVector, n)
    out = v[(begin+n):end]
    coeffs = [prod((n+i-1):-1:i) for i in 1:size(out,1)]
    return coeffs.*out
end

# using BenchmarkTools
# v = rand(5000);
# @benchmark _derivative($v, 3000)
# @benchmark _derivative_iter($v, 3000)
# @benchmark _derivative_eff($v, 3000) # Evidentment ho peta.
# isapprox.(_derivative_eff(v,5), _derivative(v,5)) |> all

# _derivative(v::AbstractVector) = v[2:end].*(1:(size(v,1)-1))
# function _derivative(v, i)
#     out = v
#     for _ in 1:i
#         out = _derivative(out)
#     end
#     return out
# end
# function _derivative_iter(v,i)
#     if i == 0
#         v
#     else
#         _derivative(_derivative_iter(v,i-1))
#     end
# end
