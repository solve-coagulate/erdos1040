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
