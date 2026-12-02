using CasasAlvero
using Documenter

DocMeta.setdocmeta!(CasasAlvero, :DocTestSetup, :(using CasasAlvero); recursive=true)

makedocs(;
    modules=[CasasAlvero],
    authors="Laura Brustenga i Moncusí <brust@math.ku.dk> and contributors",
    repo="https://github.com/LauraBMo/Casas-Alvero.jl/blob/{commit}{path}#{line}",
    sitename="Casas-Alvero.jl",
    format=Documenter.HTML(;
        prettyurls=get(ENV, "CI", "false") == "true",
        canonical="https://LauraBMo.github.io/Casas-Alvero.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/LauraBMo/Casas-Alvero.jl",
    devbranch="main",
)
