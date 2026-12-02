# Hasse derivatives on coefficient vectors.
#
# `a[i+1]` is the coefficient of `x^i`, ascending, so `a` may have trailing zeros.
# The convention is the one used throughout the family database:
#     H_k f = f^(k) / k!,   H_k (x^i) = C(i,k) x^(i-k).

"""
    hasse_derivative(a, k) -> Vector

The `k`-th Hasse derivative `H_k f = f^(k)/k!` of `f(x) = sum(a[i+1] x^i)`, as an
ascending coefficient vector of the same length as `a` (trailing zeros included).

Exact for exact coefficient types (`Int`, `Rational`, `BigInt`, …); the binomial
coefficients are computed exactly by `Base.binomial`.
"""
function hasse_derivative(a::AbstractVector, k::Integer)
    n = length(a) - 1
    (0 <= k <= max(n, 0)) || throw(ArgumentError("k=$k outside 0..$n"))
    T = promote_type(eltype(a), Int)
    out = zeros(T, n + 1)
    for i in k:n
        # the x^i term of f contributes C(i,k) x^(i-k) to H_k f
        out[i-k+1] = binomial(i, k) * a[i+1]
    end
    return out
end

"""
    hasse_derivatives(a) -> Vector{Vector}

`[H_0 f, H_1 f, …, H_n f]`, i.e. the whole ladder. `H_0 f == f`.
"""
hasse_derivatives(a::AbstractVector) = [hasse_derivative(a, k) for k in 0:length(a)-1]

"""
    pure_power_centre(a) -> centre or `nothing`

If `f(x) = c (x-b)^n` exactly, return `b`; otherwise `nothing`. Requires exact
coefficients — a floating-point `a` will fail the comparison for harmless reasons.
"""
function pure_power_centre(a::AbstractVector)
    n = length(a) - 1
    n < 0 && return nothing
    c = a[end]
    iszero(c) && return nothing
    n == 0 && return zero(eltype(a)) / one(eltype(a))
    b = -a[n] / (n * c)
    for i in 0:n
        a[i+1] == c * binomial(n, i) * (-b)^(n - i) || return nothing
    end
    return b
end

"""
    is_pure_power(a) -> Bool

`true` when `f(x) = c (x-b)^n` for some `b`, i.e. when `f` is the only kind of
polynomial the Casas–Alvero conjecture allows.
"""
is_pure_power(a::AbstractVector) = pure_power_centre(a) !== nothing
