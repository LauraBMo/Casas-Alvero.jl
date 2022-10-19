module CasasAlvero

using HomotopyContinuation, Nemo
const HC = HomotopyContinuation

include("utils.jl")

export I_Svars, I_Res, poly_P,
    Nemoresultants, HCresultants,
    Nemosylvester_matrices, HCsylvester_matrices, sylvester_matrix,
    MatSystem

# Setting indices for generic coeffs and resultants to consider.
# The generic poly is P = A0 + A1*x + ... + Ad*x^d (d+1 coeffs)
# We assume P monic, Ad = 1.
# We may consider zero being a simple or double root,
# that is resp. I_Svars(d) = 1:(d-1) or I_Svars(d) = 2:(d-1)
#### For example, assuming zero double root
#### We have d-2 letters A2,..,A(d-1)
#### AND d-2 derivatives P^(2),...,P^(d-1) for resultants
#
# In sum, poly_P builds x^d + sum(Ai*x^i for i in I_Svars(d))
# E.g., the full generic P = A0 + ... + Ad*x^d
# corresponds to I_Svars(d) = 0:d
I_Svars(d) = 2:(d-1)
# e.g., redefine as CasasAlvero.I_Svars(d) = 1:(d-1)

# These are the indices of the resultants
# we will consider as equations.
@noinline I_Res(d) = I_Svars(d)

# By redefining function I_Svars different P can be obtained.
# See definition of I_Svars.
# For more elaborates polynomials P's redefine poly_P itself.
function poly_P(S, d)
    P_vec = fill(S(0), d+1)
    P_vec[end] = S(1)
    P_vec[I_Svars(d) .+ 1] = gens(S)
    return P_vec
end

# d >= 3
# By redefining function I_Res different resultants can be considered.
function Nemoresultants(S, d)
    R, x = Nemo.PolynomialRing(S, "x")
    P = R(poly_P(S, d))
    @debug "The generic poly is:" P
    @debug "The derivatives are:" grad(P)
    return [empty_content(Nemo.resultant(P, p))
            for p in grad(P)[I_Res(d)]]
end
function Nemoresultants(d::Int)
    S, A = Nemo.PolynomialRing(Nemo.ZZ, ["A$i" for i in I_Svars(d)])
    return Nemoresultants(S, d)
end

# hc_vars = [HC.Variable(:A, i) for i in I]
HCresultants(d, vars) = NemoToHC(vars).(Nemoresultants(d))

function Nemosylvester_matrices(S, d)
    R, x = Nemo.PolynomialRing(S, "x")
    P = R(poly_P(S, d))
    @debug "The generic poly is:" P
    @debug "The derivatives are:" grad(P)
    polys = [p*inv(leading_coefficient(p)) for p in grad(P)[I_Res(d)]]
    return [sylvester_matrix(P, p) for p in polys]
end
function Nemosylvester_matrices(d::Int)
    S, A = Nemo.PolynomialRing(Nemo.QQ, ["A$i" for i in I_Svars(d)])
    return Nemosylvester_matrices(S, d)
end

# hc_vars = [HC.Variable(:A, i) for i in I]
function HCsylvester_matrices(d, vars)
    convert_QQcoeff(c) = Float64(Rational(QQ(c)))
    map(Nemosylvester_matrices(d)) do M
        NemoToHC(vars; f=convert_QQcoeff).(M)
    end
end

"""
 Storing a System (coming from a matrix) jointly with the matrix size.
 To recover the matrix shape once the system is evaluated.
"""
struct MatSystem
    F::System
    r::Int
    c::Int
end

MatSystem(M; variables = HC.variables(M)) = MatSystem(System(vec(M); variables = variables), size(M)...)
(M::MatSystem)(v) = reshape(M.F(v), (M.r, M.c))


# From
# https://github.com/fieker/Nemo-wbhart.jl/blob/c1b60788968046826ab4eaa9562b3185812e7833/src/generic/Poly.jl#L1816
function sylvester_matrix(p::Nemo.PolyElem{T}, q::Nemo.PolyElem{T}) where T <: RingElement
    Nemo.check_parent(p, q)
    R = Nemo.base_ring(p)
    if Nemo.length(p) == 0 || Nemo.length(q) == 0
        return Nemo.MatrixSpace(R, 0, 0)()
    end
    m = Nemo.degree(p)
    n = Nemo.degree(q)
    M = Nemo.MatrixSpace(R, m + n, m + n)()
    for i = 1:n
        for j = m:-1:0
            M[i, m - j + i] = Nemo.coeff(p, j)
        end
    end
    for i = 1:m
        for j = n:-1:0
            M[i + n, n - j + i] = Nemo.coeff(q, j)
        end
    end
    return M
end

end
