# enable_autocomplete_brackets(false) # To deactivate OhMyREPL brackets autocompletion.

# ## For packages
# using DocStringExtensions: SIGNATURES, TYPEDEF
# using Requires # for macro @require
# using RecipesBase # For Plots recipes

# ## Base packages
# using Plots; pyplot()
# using DelimitedFiles
# using LinearAlgebra

# ## Alg. Geom. packages
# using Nemo
# using Polymake
# # using AbstractAlgebra
# import AbstractAlgebra as AA
# using Arblib
# using Polynomials # Polynomial type, roots function
# using PolynomialRoots # Doesn't need Polynomials

# ## HC
# using HomotopyContinuation
# const HC = HomotopyContinuation

# ## Mines
# using Revise
# using SymbolicCRN

# ## Networks
# using Catalyst # OrdinaryDiffEq
# using BifurcationKit, LinearAlgebra#, Sundials
# using Setfield # @lens, setproperties, @set
# const BK = BifurcationKit



# d = 5
# S, A = PolynomialRing(Nemo.QQ, ["A$i" for i in 0:d])
# R, x = PolynomialRing(S, "x");
# P = sum([A[i+1]*x^i for i in 0:d])
# resultant(P, derivative(P)) == A[d+1]*discriminant(P) ## true



# wlog:
# We assume our poly P monic: A5=1 (dehomog.)
# Shearing a root with its 1st derivative means having a double root.
# We assume it is at zero: A0=A1=0 (via linear change of coordinates).

d = 5
I = 2:(d-1)
S, A = PolynomialRing(Nemo.QQ, ["A$i" for i in I])
R, x = PolynomialRing(S, "x");


P = x^d + sum([A[i-1]*x^i for i in I])
# resultant(P, derivative(P)) == discriminant(P) ## true

# Now, we have d-2 letters A2,..,A(d-1)
# AND d-2 derivatives P^(2),...,P^(d-1) for resultants
# polys = grad(P)

res = [begin
           q = resultant(P, p)
           q//content(q)
       end
       for p in grad(P)[I]]

hcVars = [HC.Variable(:A, i-2) for i in I]
hcres = map(r -> NemoToHC!(0, r, hcVars), res)
maxcff = map(p -> max_coeff(p, hcVars), hcres)
hcres = expand.(hcres./maxcff)


# sols = HC.solve(hcres)
F = System(hcres; variables = hcVars)
sols = HC.solve(F;
                start_system = :total_degree,
                only_torus=false,
                threading = false)


v = solutions(sols; only_nonsingular = false)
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
