module Casas-Alvero

using HomotopyContinuation, Nemo
const HC = HomotopyContinuation

function grad!(out, P)
    out[begin] = P
    I = eachindex(out)
    for (i,j) in zip(Iterators.drop(I,1), I)
        out[i] = derivative(out[j])
    end
    return out
end

function grad(P)
    out = Vector{typeof(P)}(undef, Nemo.degree(P)+1)
    return grad!(out, P)
end

function NemoToHC!(out, P, hcvars)
    for (e, c) in zip(exponent_vectors(P), Int.(ZZ.(coeffs(P))))
        out += c*prod(hcvars.^e)
        end
    return out
end

# d = 5
# S, A = PolynomialRing(Nemo.QQ, ["A$i" for i in 0:d])
# R, x = PolynomialRing(S, "x");
# P = sum([A[i+1]*x^i for i in 0:d])
# resultant(P, derivative(P)) == A[d+1]*discriminant(P) ## true



# wlog:
# We assume our poly P monic: A5=1 (dehomog.)
# Shearing a root with its 1st derivative means having a double root.
# We assume it is at zero: A0=A1=0 (via linear change of coordinates).

d = 8
I = 2:(d-1)
S, A = PolynomialRing(Nemo.QQ, ["A$i" for i in I])
R, x = PolynomialRing(S, "x");
P = x^d + sum([A[i-1]*x^i for i in I])
# resultant(P, derivative(P)) == discriminant(P) ## true

# Now, we have d-2 letters A2,..,A(d-1)
# AND d-2 derivatives P^(2),...,P^(d-1) for resultants
polys = grad(P)

res = [begin
           R = resultant(P, polys[i])
           R//content(R)
       end
       for i in 3:d]

hcVars = [HC.Variable(:A, i) for i in I]
hcres = map(r -> NemoToHC!(0, r, hcVars), res)

HC.solve(hcres)

################ For d=5
# Computing mixed cells... 8       Time: 0:00:00
#   mixed_volume:  125
# Tracking 125 paths... 100%|█████████████████████████████| Time: 0:00:11
#   # paths tracked:                  125
#   # non-singular solutions (real):  0 (0)
#   # singular endpoints (real):      0 (0)
#   # total solutions (real):         0 (0)
# Result with 0 solutions
# =======================
# • 125 paths tracked
# • 0 non-singular solutions (0 real)
# • random_seed: 0x9b1c09a4
# • start_system: :polyhedral

################ For d=6
# Tracking 1296 paths... 100%|████████████████████████████| Time: 0:00:05
#   # paths tracked:                  1296
#   # non-singular solutions (real):  0 (0)
#   # singular endpoints (real):      0 (0)
#   # total solutions (real):         0 (0)
# Result with 0 solutions
# =======================
# • 1296 paths tracked
# • 0 non-singular solutions (0 real)
# • random_seed: 0x9db4007d
# • start_system: :polyhedral

################ For d=7
# Tracking 16807 paths... 100%|███████████████████████████| Time: 0:01:05
#   # paths tracked:                  16807
#   # non-singular solutions (real):  0 (0)
#   # singular endpoints (real):      0 (0)
#   # total solutions (real):         0 (0)
# Result with 0 solutions
# =======================
# • 16807 paths tracked
# • 0 non-singular solutions (0 real)
# • random_seed: 0x53ec4f83
# • start_system: :polyhedral
