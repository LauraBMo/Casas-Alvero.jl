
# using Hecke
using Nemo

# CC = ComplexField()
# P, x = polynomial_ring(CC)
# p = P([CC(randn(2)...) for _ in 1:5])

randcurve(l::Int = 33) = randn(Float64, 2*l)
complexfy(vector, field; kwargs...) =
    [field(x, y; kwargs...) for (x,y) in zip(vector[begin:2:end], vector[(begin+1):2:end])]

build_poly(vector, field; kwargs) = append!(zeros(field, 2), complexfy(vector, field; kwargs...))

function loss(pp, ring = P, field = CC; kwargs...)
    p = ring(build_poly(pp, field; kwargs...))
    # println(p)
    q = derivative(p)
    out = []
    # println(degree(p))
    for _ in 2:(degree(p) -1)
        q = derivative(q)
        println(q)
        # println(roots(q))
        vals = [evaluate(p, r) for r in roots(q)]
        # println(vals)
        x, i = findmin(_2norm, vals)
        push!(out, [x, vals[i], sigma!(field(0), vals)])
    end
    loss = sum(first.(out))
    println(loss)
    loss += inv(sigma!(field(0), [d[2] for d in out]))
    println(loss)
    loss += inv(sum(last.(out)))
    return loss
end

_2norm(x) = real(x)^2 + imag(x)^2

_mean(data) = sum(data)/length(data)
function sigma!(s, data)
    m = _mean(data)
    for x in data
        s += _2norm(m - x)
    end
    return s
end



# C = CalciumField()
# Q, y = polynomial_ring(C)

# (a, b) = (sqrt(C(2)), sqrt(C(3)))
# q = (y-a-b)*(y-a+b)*(y+a-b)*(y+a+b)




I(n) = 3:(n-1)

linearpart(P) = Polynomial(coeffs(P)[1:2])

make_doubleroot(P) = P - linearpart(P)
make_monic(P) = inv(last(coeffs(P)))*P

add_doubleroot(P) = Polynomial(append!(zeros(eltype(P), 2), coeffs(P)))

function set_Chebyshev(P)
    Pout = convert(Polynomial, P)
    return convert(ChebyshevT, make_doubleroot(Pout))
end

function _derivative(poly, n = 1)
    out = poly[(begin+n):end]
    coeffs = [prod((n+i-1):-1:i) for i in 1:length(out)]
    return coeffs.*out
end

# function loss(P; roots)
#     map(I(degree(P))) do Q
#         minimum(P, roots(Q))
#     end
#     sigma = Statistics.std()
# end
