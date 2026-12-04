using CasasAlvero
using Test

const ROOT = normpath(joinpath(@__DIR__, ".."))

@testset "front matter parser" begin
    fm, body = CasasAlvero.parse_frontmatter("---\na: 1\nb: [x, y]\nrel:\n  - [part_of, strat/x]\n---\nbody\n")
    @test fm["a"] == 1
    @test fm["b"] == ["x", "y"]
    @test fm["rel"][1] == ["part_of", "strat/x"]
    @test strip(body) == "body"
    @test_throws CasasAlvero.FrontMatterError CasasAlvero.parse_frontmatter("no front matter")
    @test_throws CasasAlvero.FrontMatterError CasasAlvero.parse_frontmatter("---\na: 1\n")
    @test_throws CasasAlvero.FrontMatterError CasasAlvero.parse_frontmatter("---\na: 1\n\ta: 2\n---\n")
end

@testset "the shipped database" begin
    d = load_db(ROOT)
    @test length(d.cards) >= 150
    # every card is where its id says it is
    @test all(c -> c.relpath == joinpath("db", split(c.id, '/')[1], split(c.id, '/')[2] * ".md"), d.cards)
    # the validator must be silent about errors
    F = check_db(d)
    errs = [f for f in F if f.level == :error]
    for e in errs
        @info "error" e.code e.where e.msg
    end
    @test isempty(errs)
    # one connected graph, no containment cycles
    g = build_graph(d)
    @test length(CasasAlvero.components(g)) == 1
    @test isempty(CasasAlvero.relation_cycles(g, "part_of"))
    # every strong family claim reaches a result card
    unanchored = [c.id for c in d.cards
                  if c.kind == "family" && c.status in ("excluded", "counterexample", "near-miss")
                  && !any(t -> d.byid[t].kind == "result",
                          [t for (r, t, _) in c.rel if r == "settled_by" && haskey(d.byid, t)])]
    @test isempty(unanchored)
end

@testset "in-repo checks exist" begin
    d = load_db(ROOT)
    for c in d.cards, e in c.evidence
        p = String(e["path"])
        startswith(p, "checks/") || continue
        @test isfile(joinpath(ROOT, p))
    end
    @test isfile(joinpath(ROOT, "checks", "r-le-4", "run.sh"))
end

@testset "exporters" begin
    d = load_db(ROOT)
    mktempdir() do tmp
        write(joinpath(tmp, "index.json"), CasasAlvero.json(build_index(d)))
        CasasAlvero.write_dot(d, joinpath(tmp, "g.dot"))
        CasasAlvero.write_mermaid(d, joinpath(tmp, "g.mmd"))
        CasasAlvero.write_html(d, joinpath(tmp, "index.html"))
        for f in ("index.json", "g.dot", "g.mmd", "index.html")
            @test isfile(joinpath(tmp, f))
        end
        @test occursin("\"cards\"", read(joinpath(tmp, "index.json"), String))
        @test occursin("flowchart", read(joinpath(tmp, "g.mmd"), String))
    end
end

@testset "sync inventory" begin
    mktempdir() do tmp
        # a miniature run tree: one member with a report, one without
        mkpath(joinpath(tmp, "runs", "sm123", "m1"))
        mkpath(joinpath(tmp, "runs", "sm123", "m2"))
        write(joinpath(tmp, "runs", "sm123", "m1", "report.md"), "# A report\n\ntext\n")
        out = joinpath(tmp, "reports.tsv")
        rows = CasasAlvero.write_reports_tsv(joinpath(tmp, "runs"), out)
        @test length(rows) == 2
        @test rows[1].id == "sm123/m1" && rows[1].title == "A report"
        @test rows[2].id == "sm123/m2" && rows[2].title == "(no markdown report)"
        @test CasasAlvero.read_report_ids(out) == ["sm123/m1", "sm123/m2"]
    end
end
