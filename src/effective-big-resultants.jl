
## HC
using HomotopyContinuation
const HC = HomotopyContinuation
using LinearAlgebra
using Nemo


using Revise
using CasasAlvero
const CA = CasasAlvero


d = 4; hc_vars = HCVariables(d);

F = System(HCnormalizepoly(hc_vars).(HCresultants(d, hc_vars));
           variables = hc_vars);

F = System(HCresultants(d, hc_vars);
           variables = hc_vars);
HC_Syl = HCsylvester_matrices(d, hc_vars);
FMs = map(HC_Syl) do M
    MatSystem(M; variables = hc_vars)
end;

v = [1,2]
F(v)
FMs[1](v)

numF(p) = [LinearAlgebra.det(FM(p)) for FM in FMs]
numF(p) = [LinearAlgebra.det(FM(p)) for FM in FMs]

## We'd like....
numF(v) .≈ F(v)


S, A = Nemo.PolynomialRing(Nemo.QQ, ["A$i" for i in I_Svars(d)])
# R, x = Nemo.PolynomialRing(S, "x")

# ENV["JULIA_DEBUG"] = CasasAlvero
Ms = Nemosylvester_matrices(d);











enable_autocomplete_brackets(false) # To deactivate OhMyREPL brackets autocompletion.

## For packages
using DocStringExtensions: SIGNATURES, TYPEDEF
using Requires # for macro @require
using RecipesBase # For Plots recipes

## Base packages
using Plots; pyplot()
using DelimitedFiles
using LinearAlgebra

## Alg. Geom. packages
using Nemo
using Polymake
# using AbstractAlgebra
import AbstractAlgebra as AA
using Arblib
using Polynomials # Polynomial type, roots function
using PolynomialRoots # Doesn't need Polynomials

## HC
using HomotopyContinuation
const HC = HomotopyContinuation

## Mines
using Revise
using SymbolicCRN

## Networks
using Catalyst # OrdinaryDiffEq
using BifurcationKit, LinearAlgebra#, Sundials
using Setfield # @lens, setproperties, @set
const BK = BifurcationKit
