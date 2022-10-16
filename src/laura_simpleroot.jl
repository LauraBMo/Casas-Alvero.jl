
using HomotopyContinuation#, Nemo
const HC = HomotopyContinuation

using Revise
using CasasAlvero
const CA = CasasAlvero

d = 6;
hc_vars = CA.HCVariables(d);
hc_res = CA.HCresultants(d, hc_vars);

F = System(hc_res; variables = hc_vars);

sol = HC.solve(F;
               start_system = :total_degree,
               # show_progress = false,
               # only_torus = false,
               # threading = false,
               )

sols = solutions(sol; only_nonsingular=false)

using Nemo
I = _index(d)
S, A = Nemo.PolynomialRing(Nemo.ZZ, ["A$i" for i in I])
ENV["JULIA_DEBUG"] = CasasAlvero
Res = Nemoresultants(S,I);
f1 = divexact(Res[1], A[1]^2)

# I = Ideal(S, Res[2:end])


######################### d=5
# Tracking 625 paths... 100%|█████████████████████████████| Time: 0:00:01
#   # paths tracked:                  625
#   # non-singular solutions (real):  0 (0)
#   # singular endpoints (real):      5 (5)
#   # total solutions (real):         5 (5)
# Result with 1 solution
# ======================
# • 625 paths tracked
# • 0 non-singular solutions (0 real)
# • 1 singular solution (1 real)      286
# • random_seed: 0x1a047572s (real):  0 (0)
# • start_system: :polyhedrall):      5 (5)
# • multiplicity table of singular solutions:
# ╭───────┬───────┬────────┬────────────╮5)
# │ mult. │ total │ # real │ # non-real │5)
# ├───────┼───────┼────────┼────────────┤
# │   5   │   1   │   1    │     0      │
# ╰───────┴───────┴────────┴────────────╯
#  The solutions is (0,...,0)


######################### d=6
# Tracking 30240 paths... 100%|███████████████████████████| Time: 0:01:17
#   # paths tracked:                  30240
#   # non-singular solutions (real):  0 (0)
#   # singular endpoints (real):      6 (6)
#   # total solutions (real):         6 (6)
# Result with 1 solution
# ======================              180
# • 30240 paths trackedtions (real):  0 (0)
# • 0 non-singular solutions (0 real) 0 (0)
# • 1 singular solution (1 real)      0 (0)
# • random_seed: 0xb777168beal):      0 (0)
# • start_system: :total_degree       0 (0)
# • multiplicity table of singular solutions:
# ╭───────┬───────┬────────┬────────────╮
# │ mult. │ total │ # real │ # non-real │
# ├───────┼───────┼────────┼────────────┤
# │   6   │   1   │   1    │     0      │
# ╰───────┴───────┴────────┴────────────╯







######################### d=6
# Tracking 7776 paths... 100%|████████████████████████████| Time: 0:00:42
#   # paths tracked:                  7776
#   # non-singular solutions (real):  0 (0)
#   # singular endpoints (real):      7 (6)
#   # total solutions (real):         7 (6)
# Result with 2 solutions
# =======================
# • 7776 paths tracked
# • 0 non-singular solutions (0 real)
# • 2 singular solutions (1 real)
# • random_seed: 0xe1089629
# • start_system: :polyhedral
# • multiplicity table of singular solutions:
# ╭───────┬───────┬────────┬────────────╮
# │ mult. │ total │ # real │ # non-real │
# ├───────┼───────┼────────┼────────────┤
# │   1   │   1   │   0    │     1      │
# │   6   │   1   │   1    │     0      │
# ╰───────┴───────┴────────┴────────────╯

sols = solutions(sol; only_nonsingular=false)

anomalie = sols[1]
# 5-element Vector{ComplexF64}:
#  -6.15566e-03 + 1.68161e-02im
#  -2.05217e-01 + 7.38975e-02im
#  -8.75546e-01 - 5.09654e-01im
#  -3.85818e-01 - 2.22538e+00im
#   1.56065e+00 - 1.85367e+00im

xx = [-6.15566e-03 + 1.68161e-02im,
      -2.05217e-01 + 7.38975e-02im,
      -8.75546e-01 - 5.09654e-01im,
      -3.85818e-01 - 2.22538e+00im,
      1.56065e+00 - 1.85367e+00im]

# julia> F(xx)
# 5-element Vector{ComplexF64}:
#  -5.29396e-23 + 1.05879e-21im
#  -8.85658e-18 - 1.86889e-17im
#  -2.30896e-14 - 7.55804e-14im
#   4.61134e-11 + 5.24486e-10im
#  -1.00711e-05 + 1.86773e-05im

@var x

# 0*x^0 + A(I[1])*x^1 + .... + A(I[d-1])*x^(d-1) + x^d
p = x^6 + sum(reverse(anomalie) .* x.^(1:5))
p = x^6 + sum(anomalie .* x.^(1:5))
p_roots = solutions(HC.solve([p]))
HC.solve([p])

p1 = HC.differentiate(p,[x])
p1_roots =solutions(HC.solve(p1))

p1 = HC.differentiate(p,[x])
p1_roots =solutions(HC.solve(p1))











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
