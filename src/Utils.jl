
# Fuzzy "uniquefy" an array.
intol(x, A; kwargs...) = any(y -> isapprox(y, x; kwargs...), A)

function intersectol(f::Function, A::AbstractArray{T}, B::AbstractArray{T}; kwarg...) where T
    out = T[]
    for a in A
        b = f(a)
        if intol(b, B; kwarg...)
            push!(out, a)
        end
    end
    return out
end
intersectol(f::Function, A, B; kwarg...) = intersectol(f, promote(A, B)...; kwarg...)
intersectol(A, B; kwarg...) = intersectol(identity, A, B; kwarg...)

function uniquetol(f::Function, A::AbstractArray{T}; kwargs...) where T
    out = T[]
    images = []
    for a in A
        b = f(a)
        if !(intol(b, images; kwargs...))
            push!(images, b)
            push!(out, a)
        end
    end
    return out
end
uniquetol(A; kwargs...) = uniquetol(identity, A; kwargs...)

function set_common!(p_out, p)
    for i in eachindex(p)
        p_out[i] = p[i]
    end
    return p_out
end

_derivative(P::AbstractVector) = P[(begin+1):end].*(1:(length(P)-1))
function _derivative(v::AbstractVector, n)
    if n < 2
        return _derivative(v)
    end
    return _derivative(_derivative(v), n-1)
    # return _derivative(__derivative(v, n-1))
end

# function _derivative(v::AbstractVector, n)
#     out = v[(begin+n):end]
#     coeffs = [prod((n+i-1):-1:i) for i in 1:length(out)]
#     return coeffs.*out
# end



# """
#     ___derivative(v::AbstractVector, n)

# TBW
# """
# function ___derivative(v::AbstractVector, n)
#     f = _one_derivative
#     for _ in 2:n
#         f = f∘f
#     end
#     return f(v)
# end


# function Derivative(v::AbstractVector, n)
#     out = _one_derivative(v)
#     for _ in 2:n
#         out = _one_derivative(out)
#     end
#     return out
# end


# using BenchmarkTools
# v = rand(5000);
# @benchmark _derivative($v, 3000)
# @benchmark __derivative($v, 3000)


# export grad, NemoToHC, HCnormalizepoly, HCVariables, sylvester_matrix

# function grad!(out, P)
#     Q = P
#     for i in eachindex(out)
#         Q = Nemo.derivative(Q)
#         out[i] = Q
#     end
#     return out
# end
# function grad(P)
#     out = Vector{typeof(P)}(undef, Nemo.degree(P))
#     return grad!(out, P)
# end

# function empty_content(r)
#     c = Nemo.gcd(collect(Nemo.coeffs(r)))
#     return (c != 0) ? divexact(r, c) : r
# end

# convert_QQcoeff(c) = Float64(Rational(QQ(c)))
# convert_ZZcoeffs(c) = Int(ZZ(c))
# function NemoToHC!(HC_P, Nemo_P, hcvars; f=convert_ZZcoeffs)
#     for (e, c) in zip(Nemo.exponent_vectors(Nemo_P), Nemo.coeffs(Nemo_P))
#         HC_P += f(c)*prod(hcvars.^e)
#     end
#     return HC_P
# end
# NemoToHC(P, hcvars; f=convert_ZZcoeffs) = NemoToHC!(zero(eltype(hcvars)), P, hcvars; f=f)
# NemoToHC(hcvars; f=convert_ZZcoeffs) = P -> NemoToHC(P, hcvars; f=f)

# function nemo2hc(expr_tree::Union{Expr,Symbol})
#     #traverse expr_tree
#     if typeof(expr_tree) == Symbol
#         return HomotopyContinuation.variables(expr_tree)[1]
#     end
#     if typeof(expr_tree) == Expr
#         if expr_tree.head == :call
#             if expr_tree.args[1] in [:+, :-, :*, :/, :^]
#                 return reduce(eval(expr_tree.args[1]), map(nemo2hc, expr_tree.args[2:end]))
#             end
#         end
#     end
# end

# function HCnormalizepoly(p, vars)
#     c = maximum(HC.coefficients(p, vars))
#     return p/c
# end
# HCnormalizepoly(vars) = p -> HCnormalizepoly(p, vars)

# function HCVariables(d; symbol = :A)
#     return [HC.Variable(symbol, i) for i in I_Svars(d)]
# end

_one_derivative(v::AbstractVector) = v[2:end].*(1:(size(v,1)-1))
# function _derivative(v::AbstractVector, n)
#     out = v[(begin+n):end]
#     coeffs = [prod((n+i-1):-1:i) for i in 1:length(out)]
#     return coeffs.*out
# end

# function __derivative(v::AbstractVector, n)
#     if n == 1
#         return _derivative(v)
#     end
#     # return _derivative(_derivative(v), n-1)
#     return _derivative(_derivative(v, n-1))
# end


# function ___derivative(v::AbstractVector, n)
#     f = _one_derivative
#     for _ in 2:n
#         f = f∘f
#     end
#     return f(v)
# end


# function Derivative(v::AbstractVector, n)
#     out = _one_derivative(v)
#     for _ in 2:n
#         out = _one_derivative(out)
#     end
#     return out
# end


# using BenchmarkTools
# v = rand(5000);
# @benchmark _derivative($v, 3000)
# @benchmark __derivative($v, 3000)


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
