---
name: proof-loop
description: Advance one selected mathematical dependency atom at a time by writing a local Lean proof, narrowly checking it with the repository toolchain, and stopping after one verified advancement. Use for bottom-up formalisation work; never use it to build whole interfaces or complete an entire A-item.
---

# One proof loop

This skill performs exactly one Ralph-loop iteration for one selected
dependency. It does not produce a broad research report or attempt to finish
an entire A-item.

Use `$lean-lake` for every Lean command. Apply both skills only to the selected
dependency and atom.

## Procedure

1. Read the selected dependency's proof tree, atom records, and relevant
   repository instructions.
2. Find the smallest unresolved node that is locally provable from existing
   repository mathematics or Mathlib.
3. If necessary, decompose only that node into smaller propositions, then
   choose one smallest child that can be proved now.
4. Write exactly one local Lean atom. Do not create or widen an external
   interface or adapter. Do not use `axiom`, `sorry`, `admit`, or placeholders.
5. Run the narrowest possible Lean check for that one file with `$lean-lake`.
   Never run `lake build`, a repository build script, a dependency audit, or a
   whole-project command as part of this loop.
6. Fix only errors in the selected atom and rerun that same narrow check.
7. Update the atom or investigation record with its statement, human proof,
   Lean file, and exact verification command.
8. Mark the atom `proven` only after the narrow check exits successfully. If
   it does not, use `needs-check` or `verification pending`; never claim that
   it compiled or was formally verified.
9. Stop immediately. Do not continue to another atom, refactor neighbouring
   interfaces, or write a roadmap.

If the next node is cited from external mathematics, do not treat that
citation as an import endpoint. First recover the exact source statement or
construction into a curated repository record, then decompose it into smaller
human proof atoms and continue the loop on the first locally provable child.
Only record a blocker when the source statement or the next proof obligation
cannot currently be recovered or meaningfully decomposed. A citation alone is
not progress. One small Lean proof with a successful narrow check is the
desired unit of progress; full-project compilation is a separate activity.
