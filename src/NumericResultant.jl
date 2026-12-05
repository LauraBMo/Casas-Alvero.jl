

resultant_num1(P, Q) = LA.det(sylvester_matrix(P, Q))

resultant_num2(P, Q) = prod(evalpoly.(_roots(Q), [P]))

function general_discs_num(P, resultant = resultant_num1)
    Q = derivative(P)
    out = [resultant(P, Q)]
    for _ in 1:(length(P)-1)
        Q = derivative(P)
        push!(out, resultant(P, Q))
    end
    return out
end
