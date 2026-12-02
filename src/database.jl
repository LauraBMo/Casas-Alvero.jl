# Access to the bundled family database (lib/CAFamilies).

"""
    db_root() -> String

Directory holding `db/` (the cards) and `data/reports.tsv` (the run inventory).
"""
db_root() = dirname(dirname(pathof(CAFamilies)))

"""
    families() -> CAFamilies.Db

Load every card. Throws if a card does not parse; run the database's own checker
(`lib/CAFamilies/bin/cafam check`) for a report instead of an exception.
"""
families() = CAFamilies.load_db(db_root())

"""
    families_summary() -> NamedTuple

Card counts by kind, plus the total — the cheap way to see whether the database is
the one you think it is.
"""
function families_summary()
    d = families()
    kinds = ("stratum", "family", "result", "method", "reference", "question", "plan")
    counts = (; (Symbol(k) => count(c -> c.kind == k, d.cards) for k in kinds)...,)
    return merge((; cards = length(d.cards)), counts)
end
