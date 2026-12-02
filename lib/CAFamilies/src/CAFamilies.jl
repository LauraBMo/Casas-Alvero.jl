"""
    CAFamilies

A card database for the families of polynomials examined in the Casas–Alvero
project: one markdown file per family, result, method, reference or open
question, with checked front matter and a relation graph.

Entry point: `CAFamilies.main(ARGS)` (see `bin/cafam`).
"""
module CAFamilies

using SHA
using Dates

include("frontmatter.jl")
include("card.jl")
include("db.jl")
include("graph.jl")
include("check.jl")
include("index.jl")
include("render.jl")
include("visuals.jl")
include("cli.jl")

export Card, Db, load_db, check_db, build_graph, build_index, main

end # module
