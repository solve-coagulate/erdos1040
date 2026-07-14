# Proof-loop batch

Use the repository-local `$proof-loop` skill on exactly one selected
dependency. Make up to five separate proof-loop advancements in this worker
session, one atom or one precise source-decomposition step at a time. Stop
early if the dependency is blocked, the selected A-item is complete, or no
honest local advancement is available. A later fresh worker can continue the
same dependency.

Selected dependency: **replace this with one package or A-item, for example
`ENT/A1`**.

Before checking Lean, read `skills/lean-lake/SKILL.md` directly. The exact
repository-local skill name is `$lean-lake` (not `$lake-lean`); if skill lookup
does not resolve it, open that file and follow its commands. Each advancement
must choose the smallest locally provable atom, write its Lean proof, check
only that Lean file with `$lean-lake`, update the atom status, and then begin
the next separate advancement if fewer than five have been completed. Do not
run a full project build.
