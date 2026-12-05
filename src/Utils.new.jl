## This file contains utility functions to work with polynomials
##
##

## My defaults for HC.jl
const HCdefaults = (# start_system = :total_degree,
                    show_progress = false,
                    threading = true,
                    )

# Rightmost occurrence takes precedence in kwargs:
_solve(args...; kwargs...) = HC.solve(args...; HCdefaults..., kwargs...)

## - Polynomials are represented as vectors of coefficients.
## - Arrays of polynomials are represented as a single vector of the concatenated coefficients.
array_of_polynomials(curve::Vector) =
    Iterators.partition(curve, div(length(curve), N))

randcurve(::Type{T} = Float64, l = 33) where {T} = randn(T, 2*l)

complexfy(vector) = [x+y*im for (x,y) in zip(vector[begin:2:end], vector[(begin+1):2:end])]
# _distancecurve(curve1, curve2) = maximum(LA.norm.(curve1 .- curve2); init = 0.)
#
# vectors = [v1,...,vn] with length(vi) = length(vj) => length(vectors)
# So, v1,...,vn are the rows of a matrix, and we have less vectors than dimensions.
maxminors(vectors...) = CC.combinations.(vectors, length(vectors))

nullminor((px, py), (qx, qy); kwargs...) = isapprox(px*qy, py*qx; kwargs...)
proj_eq(ps, qs) = all(nullminor, maxminors(ps, qs))

function _evalpoly(curve::AbstractVector, coordinate)
    polynomials = array_of_polynomials(curve)
    return evalpoly.([coordinate], polynomials)
    # return evalpoly.(coordinate, polynomials)
end

# Fuzzy "uniquefy" an array.
intol(x, A; kwargs...) = any(y -> isapprox(y, x; kwargs...), A)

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
sort_byreal(x, y) = real(x) < real(y) ? [x, y] : [y, x]
