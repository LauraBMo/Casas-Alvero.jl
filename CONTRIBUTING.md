# Contributing (written for agents as much as for people)

The point of this database is that a claim made in a card can be traced to a report and re-checked
with a recorded command. Contributions that weaken that property are worth less than no
contribution.

## Adding or updating a card

```bash
bin/cafam new fam/n35-seven-terms --title "Degree 35, exactly seven terms"
$EDITOR db/fam/n35-seven-terms.md
bin/cafam check                       # must be clean (0 errors)
bin/cafam build
git add -A && git commit -m "fam: n35 seven-term support ledger"
```

Checklist:

1. **One card, one object.** A family is a *parametrized* set. A single polynomial (however
   interesting) is a card only as `near-miss`/`counterexample`.
2. **Say the scope in the body.** "Excluded in degree 35 for centred supports with all four
   coefficients nonzero" is a scope; "excluded" is not.
3. **`evidence:` for anything strong.** Path to the report or artifact, `cmd:` if a command
   regenerates the claim, `status:` how it went, `sha256:` if the artifact matters. Mark
   `external: true` for material outside this repo (for example `.ultramath/`).
4. **`swarm: [smx…/mN]`** for the run and member a claim comes from — the checker validates it
   against `data/reports.tsv`.
5. **`rel:` in both directions where it matters.** The parent gets nothing; the child says
   `part_of`. If two cards look alike, add `distinct_from` **with the note** saying why.
6. **Never upgrade a status beyond what the evidence says.** `modular` is not `proved`;
   `partial` is not `excluded`; "a computation suggests" is not a theorem.

## Adding a check (the code behind a claim)

A check is a directory under `checks/` with a `run.sh`, a `README.md` saying what it proves and how
long it takes, and the script plus any data it needs. Then cite it from the card:

```yaml
evidence:
  - path: checks/my-check/verify.py
    cmd: "cd checks/my-check && ./run.sh"
    status: pass            # pass | fail | skip | na | unknown
```

Rules: `run.sh` exits non-zero on failure; exact arithmetic for theorem-bearing work; if it takes
longer than a couple of minutes, say so in the README and record one output file — CI does not run
`checks/`, only `Pkg.test()`.

## Review checklist for a card someone else wrote

1. Does the id equal the path? (`cafam check` enforces it.)
2. Is the `status` the weakest one the evidence supports?
3. Does the body state the **scope** — degrees, characteristic, witness shape, support?
4. Is the evidence a path you can open, with a `cmd` you could run?
5. Is there a `distinct_from` edge with a note for the nearest look-alike statement?
6. If the card supersedes another, is the older one still there, marked?

## Reading discipline (the expensive lessons)

* An obstruction is not a counterexample; a defect in a written proof does not refute the claim.
* A nonzero modular resultant is **not** a nonzero resultant — audit leading coefficients per
  chart. Counterexample on record: `g=(32003·32009·32027·32029)x+1`.
* A bad modular point need not be Jacobian-singular (`f1=x(x−z)`, `f2=x+pz`, `Res=p(p+1)`).
* A runner that accepts a marker quoted inside a parser error certifies nothing; treat empty logs as
  stopped, not as finished.
* A run reporting `solved` means *accepted reports*, not a proof of the conjecture.
* A case that has been **superseded** is not progress: check `supersedes` edges before spending time.

## Coverage

`data/reports.tsv` is the inventory of every member report. `build/coverage.md` lists the reports no
card cites. Folding one of those into a card is the highest-value routine contribution: it is how the
database stays a description of the project rather than of one session.

## Hosting recommendation

* **GitHub, public or private**, with `db/` at the root of the repository (this directory can be a
  repository root as-is).
* **GitHub Pages** serving `build/html/index.html` — the browser is a single file with no external
  dependencies except an optional KaTeX script for maths, so Pages works with no build pipeline.
  Commit `build/html/` only if you want Pages from the repo; otherwise let CI build it.
* **Obsidian**: open `db/` as a vault. Front matter and `[[id]]` links are native Obsidian, so the
  graph view, backlinks and search come for free.
* Not recommended: a wiki (loses git history and typed edges), a database server (nothing here needs
  concurrency), or one giant file (defeats both Obsidian and `git diff`).
* The `.ultramath/` runs stay out of the published repository: they are ~3 GB and partly private
  working state. Cards cite them by path with `external: true`, so the claim is checkable inside the
  project and honest about being absent outside it.
