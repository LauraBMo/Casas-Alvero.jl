
export Sylvester_matrix, Bezout_matrix

# From
# https://github.com/fieker/Nemo-wbhart.jl/blob/c1b60788968046826ab4eaa9562b3185812e7833/src/generic/Poly.jl#L1816
# Copy for Julia arrays.
# v,u vectors representing polynomials.
# v = [a_0,..,a_d] <-> P = a_0+...+a_d*x^d.
# Be careful: v[1] = a_0 and deg(P) = length(v)-1
#
"""
    Sylvester_matrix(p, q)

Compute the Sylvester matrix of two polynomials p, q.

Inputs: (vectors)
- `p` - first polynomial
- `q` - second polynomial

Output: (matrix)
- `M` - The Sylvester matrix
"""
function Sylvester_matrix!(out, v, u)
    m = length(v) - 1
    n = length(u) - 1
    ## Nothing to compute if `v` or `u` is a constant.
    if m < 0 || n < 0
        return out
    end
    for i = 1:n
        for j = m:-1:0
            out[i, m-j+i] = v[j+1] # Nemo.coeff(p, j)
        end
    end
    for i = 1:m
        for j = n:-1:0
            out[i+n, n-j+i] = u[j+1] # Nemo.coeff(q, j)
        end
    end
    return out
end
function Sylvester_matrix(v::AbstractVector{T}, u::AbstractVector{T}) where {T}
    m = length(v) - 1
    n = length(u) - 1
    return Sylvester_matrix!(zeros(T, m + n, m + n), v, u)
end
Sylvester_matrix(v, u) = Sylvester_matrix(promote(v, u)...)

function disc_sequence(p)
    p_diff = _derivative(p)
    out = [Sylvester_matrix(p, p_diff)]
    for _ in 2:(length(p)-2)
        p_diff = _derivative(p_diff)
        push!(out, Sylvester_matrix(p, p_diff))
    end
    return out
end


"""
    Bezout_matrix(p, q)

Compute the Bezout matrix of two polynomials p, q.

Inputs: (vectors)
- `p` - first polynomial
- `q` - second polynomial

Output: (matrix)
- `M` - The Bezout matrix
"""
function Bezout_matrix(p::AbstractVector{T}, q::AbstractVector{T}) where {T}
    deg_p = length(p) - 1
    deg_q = length(q) - 1
    n = max(deg_p, deg_q)
    coeffs_p = set_common!(zeros(T, n + 1), p)
    coeffs_q = set_common!(zeros(T, n + 1), q)
    M = zeros(T, n, n)
    for i in 1:n
        for j in 1:n
            M[i, j] = sum(
                coeffs_p[j+k+1] * coeffs_q[i-k] -
                coeffs_q[j+k+1] * coeffs_p[i-k] for k in 0:min(i - 1, n - j)
            )
        end
    end
    return M
end
Bezout_matrix(p, q) = Bezout_matrix(promote(p, q)...)

# From
# https://github.com/fieker/Nemo-wbhart.jl/blob/c1b60788968046826ab4eaa9562b3185812e7833/src/generic/Poly.jl#L1816
# function sylvester_matrix(p, q)
#     Nemo.check_parent(p, q)
#     R = Nemo.base_ring(p)
#     if Nemo.length(p) == 0 || Nemo.length(q) == 0
#         return Nemo.MatrixSpace(R, 0, 0)()
#     end
#     m = Nemo.degree(p)
#     n = Nemo.degree(q)
#     M = Nemo.MatrixSpace(R, m + n, m + n)()
#     for i = 1:n
#         for j = m:-1:0
#             M[i, m - j + i] = Nemo.coeff(p, j)
#         end
#     end
#     for i = 1:m
#         for j = n:-1:0
#             M[i + n, n - j + i] = Nemo.coeff(q, j)
#         end
#     end
#     return M
# end

# function Nemosylvester_matrices(S, d)
#     R, x = Nemo.PolynomialRing(S, "x")
#     P = R(poly_P(S, d))
#     @debug "The generic poly is:" P
#     @debug "The derivatives are:" grad(P)[I_Res(d)]
#     polys = [p*inv(leading_coefficient(p)) for p in grad(P)[I_Res(d)]]
#     return [sylvester_matrix(P, Q) for Q in polys]
# end
# function Nemosylvester_matrices(d::Int)
#     S, A = Nemo.PolynomialRing(Nemo.QQ, ["A$i" for i in I_Svars(d)])
#     return Nemosylvester_matrices(S, d)
# end

# # hc_vars = [HC.Variable(:A, i) for i in I]
# function HCsylvester_matrices(d, vars)
#     map(Nemosylvester_matrices(d)) do M
#         NemoToHC(vars; f=convert_QQcoeff).(M)
#     end
# end

# """
#  Storing a System (coming from a matrix) jointly with the matrix size.
#  To recover the matrix shape once the system is evaluated.
# """
# struct MatSystem
#     F::System
#     r::Int
#     c::Int
# end

# MatSystem(M; variables = HC.variables(M)) = MatSystem(System(vec(M); variables = variables), size(M)...)
# (M::MatSystem)(v) = reshape(M.F(v), (M.r, M.c))
