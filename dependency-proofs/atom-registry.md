# Proof-atom registry

The YAML front matter at the top of each atom Markdown file is the
machine-readable dependency graph for the curated proof library. This includes
both the formalization atoms under `dependency-proofs/*/atoms/` and the broader
human research atoms under top-level `atoms/`. The body of the same file
remains the human-readable authority for its statement, proof, source
correspondence, and detailed notes.

The front matter carries scheduling data:

- `id`, `package`, and `kind`: stable identity and scheduling metadata;
- `status`: current status;
- `depends_on`: stable atom IDs that must be closed first;
- `history`: observed status transitions, with dates;
- optional `lean_file` and `source` fields. `lean_file` is only the path to the
  source module; toolchain commands are defined centrally by `$lean-lake`.

## Breadth-first theorem scheduling

`dependency-proofs/EHP/atoms/ehp-capacity-one.md` is the scheduling root. It
depends only on the four package interfaces `PT1-interface`, `PT2-interface`,
`PT3-interface`, and `ENT-interface`; it deliberately does not enumerate the
whole descendant graph. The interfaces expose their package atoms, and those
atoms expose smaller children incrementally.

Depth is measured from this root: the root is depth 0 and each dependency edge
adds one. The proof loop is breadth-first. At each step, select an atom at the
lowest depth that is unresolved and undecomposed. If the agent can prove it
directly, it should do so. Otherwise it must add a durable decomposition/source
atom, after which the new children are scheduled at the next depth.
The output of `frontier` is the default scheduling recommendation, not a hard
prohibition. `suggestions` labels those atoms as `frontier` and also lists
other dependency-ready atoms as `ready-leaf` opportunities. A worker may pick a
deeper ready leaf when it records a concrete reason, such as an immediately
available library theorem, a shared unlock, or a blocked shallower branch.

Use:

```sh
python3 scripts/atom-query.py frontier --root EHP-capacity-one
python3 scripts/atom-query.py suggestions --root EHP-capacity-one
python3 scripts/atom-query.py tree --root EHP-capacity-one
python3 scripts/atom-query.py proven-lean
python3 scripts/atom-status.py --root EHP-capacity-one
```

The HTML report includes each reachable atom's depth and BFS solution-tree
order. It reports `root-tree open`, `root-tree proven`, `core proven`, and
`detached proven` separately. Atoms outside the root's reachable component
remain visible but have no root-relative depth or order and do not contribute
to root-tree progress statistics.

Library discovery is part of each atom attempt. Check Mathlib and compatible
installed Lean packages before rebuilding a standard result locally; record the
exact theorem/import/version used, and narrow-check the resulting Lean file.
An existing library theorem is a transparent dependency, not a new project
interface. Project-specific results remain local unless they are later suitable
for an upstream Mathlib contribution.

`proven-lean` deliberately ignores root reachability and lists every atom
marked `kind: lean` and `status: proven`. Agents should search this list for
reusable local lemmas before deciding that a selected atom needs new source or
new Lean code.

Query it from the repository root:

```sh
python3 scripts/atom-query.py ready --scope ENT
python3 scripts/atom-query.py list --status proven --scope ENT
python3 scripts/atom-query.py dependents A1-layer-modulus-identity
python3 scripts/atom-query.py history A1-layer-modulus-identity
python3 scripts/atom-query.py audit
python3 scripts/atom-query.py audit --scope ENT --verify-lean
python3 scripts/atom-query.py audit --scope ENT --verify-lean \
  --report dependency-proofs/audit/latest-audit.json
```

`ready` returns unresolved atoms whose dependencies are all `proven`. Files
without front matter are reported by `audit`; they must be migrated before the
graph can be treated as complete. Structural proof-tree and blocker pages are
discoverable for auditing but are not proof leaves. Top-level research atoms
are audited but are not proof-loop candidates; use `--scope ENT`, `--scope PT3`,
or another dependency package to schedule formalization work.

The default audit is structural and does not invoke Lean. Add
`--verify-lean` to run the repository's narrow wrapper once for every atom
marked `kind: lean` and `status: proven`; any nonzero exit appears in
`lean_failures`. This remains a collection of single-file checks, never a full
project build. The wrapper and environment are not recorded in atom metadata.
With `--report`, the JSON report is rewritten after every individual check, so
it is a live record of progress rather than an all-or-nothing final summary.

When an agent changes an atom, it must update its front matter and body,
including a status-history observation. Never mark an atom `proven` merely
because its dependencies are proven: its own human proof and, for Lean atoms,
its canonical narrow check are still required.
