# One proof-loop invocation

Use the repository-local `$proof-loop` skill on exactly one selected
dependency and stop after one verified advancement.

Selected dependency: **replace this with one package or A-item, for example
`ENT/A1`**.

The skill must choose the smallest locally provable atom, write its Lean proof,
check only that Lean file with `$lean-lake`, update the atom status, and stop.
Do not attempt to complete the whole dependency or run a full project build.
