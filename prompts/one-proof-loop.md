# Proof-loop batch

Use the repository-local `$proof-loop` skill on exactly one selected
dependency. Make up to five separate proof-loop advancements in this worker
session, one atom or one precise source-decomposition step at a time. Stop
early if the dependency is blocked, the selected A-item is complete, or no
honest local advancement is available. A later fresh worker can continue the
same dependency.

Selected dependency: **`ENT/A1`**.

The first shell action must be reading `skills/lean-lake/SKILL.md` directly.
The exact repository-local skill name is `$lean-lake` (not `$lake-lean`). Each
worker must also read `dependency-proofs/atom-registry.md` and run
`python3 scripts/atom-query.py suggestions --root EHP-capacity-one` before
selecting work. Frontier suggestions are the default breadth-first order, but
the query is advisory. A deeper ready leaf is allowed when there is a concrete
reason, such as an immediately available library theorem, a shared unlock, or
a blocked shallower branch; record that scheduling exception and its reason.
Before editing, also run `python3 scripts/atom-query.py proven-lean` without a
scope and inspect reusable local Lean theorems regardless of root reachability.
When it
exists, the worker must also inspect
`dependency-proofs/audit/latest-audit.json`; failed Lean checks and atoms
demoted to `needs-check` take priority over unrelated new source nodes.
Missing dependency IDs reported by the audit are also blockers in the proof
graph: create the smallest durable child atom for each missing ID before
working on a parent that names it. Each
advancement should normally choose a frontier atom from the lowest unresolved,
undecomposed depth. It may choose a deeper suggestion when it records a
concrete scheduling exception. Check Mathlib and compatible Lean packages for
existing results before recreating standard infrastructure. A selected atom
may be proved directly or decomposed into durable children. For a Lean advancement, write its proof,
check only that Lean file with `$lean-lake`, record only its `lean_file` path in
front matter, and update the atom status. If no child is
locally provable, instead recover one cited/compressed step into a durable
human-proof atom, proof-tree node, or source-dossier entry with dependencies
and smaller children; a blocker report without such an artifact is not an
advancement. Then begin the next separate advancement if fewer than five have
been completed. Do not run a full project build or reconstruct the Lake
environment from memory. Never select an atom already marked `proven`; merely
rechecking or normalizing a proven atom is not progress. When changing an
atom, update its YAML front matter and Markdown body with its dependency edges
and status-history observation.
