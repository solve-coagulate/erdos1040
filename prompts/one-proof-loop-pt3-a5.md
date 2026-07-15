# Proof-loop batch

Use the repository-local `$proof-loop` skill on exactly one selected
dependency. Make up to five separate proof-loop advancements in this worker
session, one atom or one precise source-decomposition step at a time. Stop
early if the dependency is blocked, the selected A-item is complete, or no
honest local advancement is available.

Selected dependency: **`PT3/A5`**.

The first shell action must be reading `skills/lean-lake/SKILL.md` directly.
The exact repository-local skill name is `$lean-lake` (not `$lake-lean`). Read
`dependency-proofs/atom-registry.md`, inspect
`dependency-proofs/audit/latest-audit.json` when present, and query the live
registry before selecting work. Missing dependency IDs are blockers: create
the smallest durable child atom for each missing ID before working on a
parent. Failed Lean checks and `needs-check` atoms take priority over unrelated
new source nodes.

For every advancement, either write and narrowly verify a locally provable
Lean file with `./scripts/check-lean-file.sh`, or recover one cited/compressed
step into a durable human-proof atom or proof-tree node with dependencies,
source correspondence, and smaller children. A blocker report without such
an artifact is not progress. Do not run a full project build. Never select an
atom already marked `proven`, and update front matter, body, and history for
every changed atom. Keep dependency IDs extensionless; Obsidian links use full
relative Markdown paths.
