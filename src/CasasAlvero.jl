module CasasAlvero

using Nemo
import HomotopyContinuation as HC

include("Utils.jl")
include("Matrices.jl")
include("Loss.jl")

# include("SylvesterMatrix.jl")

# include("NumericResultant.jl")

# export I_Svars, I_Res, poly_P,
#     Nemoresultants, HCresultants,
#     Nemosylvester_matrices, HCsylvester_matrices,
#     MatSystem,
#     _solve

# # Setting indices for generic coeffs and resultants to consider.
# # The generic poly is P = A0 + A1*x + ... + Ad*x^d (d+1 coeffs)
# # We assume P monic, Ad = 1.
# # We may consider zero being a simple or double root,
# # that is resp. I_Svars(d) = 1:(d-1) or I_Svars(d) = 2:(d-1)
# #### For example, assuming zero double root
# #### We have d-2 letters A2,..,A(d-1)
# #### AND d-2 derivatives P^(2),...,P^(d-1) for resultants
# #
# # In sum, poly_P builds x^d + sum(Ai*x^i for i in I_Svars(d))
# # E.g., the full generic P = A0 + ... + Ad*x^d
# # corresponds to I_Svars(d) = 0:d
# I_Svars(d) = 1:(d-1)
# # e.g., redefine as CasasAlvero.I_Svars(d) = 2:(d-1)
# # for assuming double root at zero.


# # These are the indices of the resultants
# # we will consider as equations.
# @noinline I_Res(d) = I_Svars(d)

# # By redefining function I_Svars different P can be obtained.
# # See definition of I_Svars.
# # For more elaborates polynomials P's redefine poly_P itself.
# function poly_P(S, d)
#     P_vec = fill(S(0), d+1)
#     P_vec[end] = S(1)
#     P_vec[I_Svars(d) .+ 1] = gens(S)
#     return P_vec # P = [A_0,..,A_d]
# end

# # d >= 3
# # By redefining function I_Res different resultants can be considered.
# function Nemoresultants(S, d)
#     R, x = Nemo.PolynomialRing(S, "x")
#     P = R(poly_P(S, d))
#     @debug "The generic poly is:" P
#     @debug "The derivatives are:" grad(P)[I_Res(d)]
#     return [empty_content(Nemo.resultant(P, Q))
#             for Q in grad(P)[I_Res(d)]]
# end
# function Nemoresultants(d::Int)
#     S, A = Nemo.PolynomialRing(Nemo.ZZ, ["A$i" for i in I_Svars(d)])
#     return Nemoresultants(S, d)
# end

# # hc_vars = [HC.Variable(:A, i) for i in I]
# HCresultants(d, vars) = NemoToHC(vars).(Nemoresultants(d))

# function _solve(d::Int; kwargs...)
#     hc_vars = HCVariables(d)
#     F = System(HCresultants(d, hc_vars); variables = hc_vars)
#     HC.solve(F;
#              # start_system = :total_degree,
#              # show_progress = false,
#              # only_torus = false,
#              # threading = false,
#              kwargs...
#                  )

end

# ## For really big resultants, like deg 20...
# ## Seems more resonable to numerically aproximate the
# ## resultant (numerically computing the determinant), than
# ## actually computing the determinant polynomial (aka find coefficients and exponents)
# ##
# ## To be used with
# ## using NLsolve
# ## https://github.com/JuliaNLSolvers/NLsolve.jl
# function _resultants!(out::AbstractVector, P::AbstractVector)
#     # For example, all resultants
#     Q = P
#     for i in eachindex(out)
#         Q = _derivative(Q)
#         out[i] = det(sylvester_matrix(P,Q))
#     end
#     return out
# end

# end
