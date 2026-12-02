using Test
using CAFamilies

# ---------------------------------------------------------------- fixtures ---
function card(dir, prefix, slug; kind, status, extra = "")
    mkpath(joinpath(dir, "db", prefix))
    open(joinpath(dir, "db", prefix, slug * ".md"), "w") do io
        print(io, """
---
id: $prefix/$slug
title: "Card $slug"
kind: $kind
status: $status
$extra---

# $slug

Body text.
""")
    end
end

const STRAT = """
tags: [n20]
rel: []
evidence: []
refs: []
swarm: []
created: 2026-12-02
updated: 2026-12-02
"""

@testset "front matter" begin
    fm, body = CAFamilies.parse_frontmatter("---\na: 1\nb: [x, y]\nc: \"q\"\n---\nbody\n")
    @test fm["a"] == 1
    @test fm["b"] == ["x", "y"]
    @test fm["c"] == "q"
    @test strip(body) == "body"

    fm, _ = CAFamilies.parse_frontmatter("""---
rel:
  - [part_of, strat/x]
  - [distinct_from, res/y, "a note long enough"]
evidence:
  - path: a.md
    cmd: "python3 v.py"
    status: pass
nested:
  k: v
---
""")
    @test fm["rel"][1] == ["part_of", "strat/x"]
    @test fm["rel"][2][3] == "a note long enough"
    @test fm["evidence"][1]["path"] == "a.md"
    @test fm["nested"]["k"] == "v"

    @test_throws CAFamilies.FrontMatterError CAFamilies.parse_frontmatter("no front matter")
    @test_throws CAFamilies.FrontMatterError CAFamilies.parse_frontmatter("---\na: 1\n")
    @test_throws CAFamilies.FrontMatterError CAFamilies.parse_frontmatter("---\na: 1\n\ta: 2\n---\n")
    @test_throws CAFamilies.FrontMatterError CAFamilies.parse_frontmatter("---\na: 1\na: 2\n---\n")
    @test_throws CAFamilies.FrontMatterError CAFamilies.parse_frontmatter("---\na: {b: 1}\n---\n")
end

@testset "card construction" begin
    d = mktempdir()
    card(d, "strat", "n20", kind = "stratum", status = "open", extra = STRAT)
    db = load_db(d)
    @test length(db.cards) == 1
    @test db.byid["strat/n20"].kind == "stratum"

    @test_throws ArgumentError CAFamilies.Card("db/fam/x.md",
        "---\nid: fam/x\ntitle: t\nkind: family\n---\n")
    @test_throws ArgumentError CAFamilies.Card("db/fam/x.md",
        "---\nid: fam/x\ntitle: t\nkind: nonsense\nstatus: open\n---\n")
    @test_throws ArgumentError CAFamilies.Card("db/fam/x.md",
        "---\nid: fam/x\ntitle: t\nkind: family\nstatus: open\nrel:\n  - [part_of]\n---\n")
    @test_throws ArgumentError CAFamilies.Card("db/fam/x.md",
        "---\nid: fam/x\ntitle: t\nkind: family\nstatus: open\nevidence:\n  - cmd: x\n---\n")
end

@testset "check codes" begin
    d = mktempdir()
    card(d, "strat", "n20", kind = "stratum", status = "open", extra = STRAT)
    card(d, "fam", "a", kind = "family", status = "open",
         extra = "tags: []\nrel:\n  - [part_of, strat/n20]\n  - [settled_by, res/missing]\nevidence: []\nrefs: []\nswarm: []\n")
    card(d, "fam", "b", kind = "family", status = "excluded",
         extra = "tags: []\nrel:\n  - [part_of, strat/n20]\nevidence: []\nrefs: []\nswarm: []\n")
    card(d, "res", "r", kind = "result", status = "proved",
         extra = "tags: []\nrel: []\nevidence: []\nrefs: []\nswarm: []\n")
    F = CAFamilies.check_db(load_db(d))
    codes = Set(f.code for f in F if f.level == :error)
    @test "E006" in codes                      # unresolved target
    @test "E023" in codes                      # proved result with no evidence
    @test "E024" in codes                      # excluded family with no settled_by

    # cycle + distinct_from note
    d2 = mktempdir()
    card(d2, "strat", "s", kind = "stratum", status = "open", extra = STRAT)
    card(d2, "fam", "p", kind = "family", status = "open",
         extra = "tags: []\nrel:\n  - [part_of, fam/q]\n  - [part_of, strat/s]\nevidence: []\nrefs: []\nswarm: []\n")
    card(d2, "fam", "q", kind = "family", status = "open",
         extra = "tags: []\nrel:\n  - [part_of, fam/p]\n  - [part_of, strat/s]\nevidence: []\nrefs: []\nswarm: []\n")
    card(d2, "res", "d1", kind = "result", status = "obstruction",
         extra = "tags: []\nrel:\n  - [distinct_from, res/d2]\nevidence:\n  - path: nowhere.md\nrefs: []\nswarm: []\n")
    card(d2, "res", "d2", kind = "result", status = "obstruction",
         extra = "tags: []\nrel: []\nevidence: []\nrefs: []\nswarm: []\n")
    F2 = CAFamilies.check_db(load_db(d2))
    codes2 = Set(f.code for f in F2 if f.level == :error)
    @test "E010" in codes2                     # part_of cycle
    @test "E009" in codes2                     # distinct_from without note

    # relation domain/range
    d3 = mktempdir()
    card(d3, "strat", "s", kind = "stratum", status = "open", extra = STRAT)
    card(d3, "ref", "r", kind = "reference", status = "read",
         extra = "tags: []\nrel: []\nevidence: []\nrefs: []\nswarm: []\n")
    card(d3, "fam", "f", kind = "family", status = "open",
         extra = "tags: []\nrel:\n  - [settled_by, ref/r]\n  - [part_of, strat/s]\nevidence: []\nrefs: [ref/r]\nswarm: []\n")
    F3 = CAFamilies.check_db(load_db(d3))
    @test "E008" in Set(f.code for f in F3)     # settled_by must point at a result
    @test !any(f -> f.code == "E018", F3)       # refs -> reference is fine
end

@testset "graph" begin
    d = mktempdir()
    card(d, "strat", "s", kind = "stratum", status = "open", extra = STRAT)
    card(d, "fam", "a", kind = "family", status = "open",
         extra = "tags: []\nrel:\n  - [part_of, strat/s]\nevidence: []\nrefs: []\nswarm: []\n")
    card(d, "fam", "b", kind = "family", status = "open",
         extra = "tags: []\nrel:\n  - [part_of, fam/a]\nevidence: []\nrefs: []\nswarm: []\n")
    card(d, "res", "r", kind = "result", status = "obstruction",
         extra = "tags: []\nrel: []\nevidence: []\nrefs: []\nswarm: []\n")
    # isolated card + body mention from b to r
    db = load_db(d)
    g = build_graph(db)
    @test CAFamilies.shortest_path(g, "fam/b", "strat/s") == ["fam/b", "fam/a", "strat/s"]
    @test length(CAFamilies.components(g)) == 2
    @test isempty(CAFamilies.relation_cycles(g, "part_of"))
    # :down follows out-edges (sub-case -> parent), :up follows in-edges (parent -> sub-cases)
    r = CAFamilies.reachable(g, "strat/s"; direction = :up)
    @test Set(keys(r)) == Set(["fam/a", "fam/b"])
    r2 = CAFamilies.reachable(g, "fam/b"; direction = :down)
    @test Set(keys(r2)) == Set(["fam/a", "strat/s"])
    r3 = CAFamilies.reachable(g, "fam/b"; direction = :down, depth = 1)
    @test Set(keys(r3)) == Set(["fam/a"])
end

@testset "io round trip" begin
    d = mktempdir()
    card(d, "strat", "s", kind = "stratum", status = "open", extra = STRAT)
    db = load_db(d)
    idx = CAFamilies.build_index(db)
    @test idx["count"] == 1
    s = CAFamilies.json(idx)
    @test occursin("\"strat/s\"", s) && startswith(s, "{")
    # builder refuses to build on a broken db, works on a clean one
    @test CAFamilies.cmd_build(["--root", d]) == 0
    @test isfile(joinpath(d, "build", "index.json"))
    @test isfile(joinpath(d, "build", "html", "index.html"))
    @test isfile(joinpath(d, "build", "graph.dot"))
    html = read(joinpath(d, "build", "html", "index.html"), String)
    @test occursin("strat/s", html)
end

@testset "shipped database" begin
    root = dirname(@__DIR__)
    db = load_db(root)
    @test length(db.cards) > 50
    F = CAFamilies.check_db(db)
    errs = [f for f in F if f.level == :error]
    for e in errs
        @info "error" e.code e.where e.msg
    end
    @test isempty(errs)
    g = build_graph(db)
    @test length(CAFamilies.components(g)) == 1
    @test isempty(CAFamilies.relation_cycles(g, "part_of"))
    # every strong family card reaches a result card
    unanchored = [c.id for c in db.cards
                  if c.kind == "family" && c.status in ("excluded", "counterexample", "near-miss")
                  && !any(t -> db.byid[t].kind == "result",
                          [t for (r, t, _) in c.rel if r == "settled_by" && haskey(db.byid, t)])]
    @test isempty(unanchored)
end
