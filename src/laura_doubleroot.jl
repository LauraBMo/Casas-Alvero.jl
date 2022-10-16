# d = 5
# S, A = PolynomialRing(Nemo.QQ, ["A$i" for i in 0:d])
# R, x = PolynomialRing(S, "x");
# P = sum([A[i+1]*x^i for i in 0:d])
# resultant(P, derivative(P)) == A[d+1]*discriminant(P) ## true

using HomotopyContinuation#, Nemo
const HC = HomotopyContinuation

using Revise
using CasasAlvero
const CA = CasasAlvero

d = 6;
hc_vars = CA.HCVariables(d);
hc_res = CA.HCresultants(d, hc_vars);

# sols = HC.solve(hcres)
F = System(hc_res; variables = hc_vars);
sols = [HC.solve(F;
                 start_system = :total_degree,
                 # show_progress = false,
                 # only_torus = false,
                 # threading = false,
                 ) for _ in 1:100];

sol = HC.solve(F;
         # start_system = :total_degree,
         # show_progress = false,
         only_torus = false,
         # threading = false,
         )

count(!isempty, map(s-> solutions(s; only_nonsingular = false), sols))
count(>(0), map(s-> nsolutions(s; only_nonsingular = false), sols))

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

################ For d=7
# Tracking 262144 paths... 100%|████████████████████████████████████████| Time: 0:16:36
#   # paths tracked:                  262144
#   # non-singular solutions (real):  0 (0)
#   # singular endpoints (real):      0 (0)
#   # total solutions (real):         0 (0)
# Result with 0 solutions
# =======================
# • 262144 paths tracked
# • 0 non-singular solutions (0 real)
# • random_seed: 0xe3873832
# • start_system: :polyhedral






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
