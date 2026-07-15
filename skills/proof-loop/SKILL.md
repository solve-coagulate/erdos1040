---
name: proof-loop
description: Advance one selected mathematical dependency atom at a time by writing a local Lean proof, narrowly checking it with the repository toolchain, and completing a bounded batch of at most five verified advancements. Repeat the skill until the dependency or A-item is complete; never attempt the whole A-item in one batch.
---

# One proof loop

This skill performs a bounded batch of up to five Ralph-loop iterations for
one selected dependency. Each iteration handles only one atom or one precise
source-decomposition step. Repeated batches are the intended way to complete
the dependency or A-item; do not consume one fresh worker context per atom.

Use `$lean-lake` for every Lean command. The first shell action in every
worker session must be reading `skills/lean-lake/SKILL.md` directly; do not
rely on automatic skill discovery. The exact skill name is `$lean-lake`, not
`$lake-lean`. Use only `./scripts/check-lean-file.sh` for a narrow check, as
specified by that skill; do not reconstruct the environment or invoke Lake
directly.
Apply both skills only to the selected dependency and atom.

## Procedure

1. Read the selected dependency's proof tree, atom records, and relevant
   repository instructions. Also inspect `dependency-proofs/atom-registry.md`
   and query `python3 scripts/atom-query.py frontier --root EHP-capacity-one`
   before choosing a node. The frontier query, not an arbitrary ready leaf,
   defines the breadth-first scheduling order.
2. Consult the output of `python3 scripts/atom-query.py suggestions
   --root EHP-capacity-one`. The `frontier` suggestions are the default
   breadth-first work order, but the list is advisory. A deeper `ready-leaf`
   may be selected for a concrete reason such as an immediately available
   library theorem, a shared unlock, or a blocked shallower branch. Record
   that scheduling exception and its reason in the atom history or
   investigation. Never select an atom already marked `proven` or an atom that
   already has dependency children as the advancement target. Rechecking or
   normalizing an existing record is maintenance, not a proof-loop
   advancement. Check Mathlib and compatible installed Lean packages for an
   existing theorem before recreating standard infrastructure, and record any
   exact library theorem/import used.
   Also inspect `python3 scripts/atom-query.py proven-lean` without a scope:
   root reachability does not limit reusable local Lean results. Prefer a
   proven local theorem when it genuinely matches the selected atom.
3. If necessary, decompose only that node into smaller propositions. The
   iteration must then take one of two concrete paths:
   - **Lean path:** choose the smallest child that can be proved now and write
     exactly one local Lean atom. Do not create or widen an external interface
     or adapter. Do not use `axiom`, `sorry`, `admit`, or placeholders.
   - **Source path:** when no child is locally provable yet, recover the exact
     cited/compressed source statement and write one durable human-proof atom,
     proof-tree node, or source dossier entry with its dependencies and next
     children. A prose claim that the step is “standard” or a blocker report
     without a new decomposition artifact does not count.
4. For the Lean path, run the narrowest possible Lean check for that one file
   with `$lean-lake`. Never run `lake build`, a repository build script, a
   dependency audit, or a whole-project command as part of this loop.
5. Fix only errors in the selected atom and rerun that same narrow check.
6. Update the atom or investigation record with its statement, human proof,
   source correspondence when applicable, status, and `lean_file` path when
   applicable (or exact reason Lean is not yet appropriate for a source atom).
   Update the atom's YAML front matter with dependencies and a dated
   status-history observation.
7. Mark a Lean atom `proven` only after the narrow check exits successfully.
   If it does not, use `needs-check` or `verification pending`; never claim
   that it compiled or was formally verified. Mark a source atom with an
   honest decomposition status such as `source-needed-for-decomposition` or
   `needs-check`.
8. Count this as one completed advancement. If fewer than five advancements
   have been completed in this batch, return to step 2 and select the next
   smallest unresolved node. Otherwise stop. Do not refactor neighbouring
   interfaces or write a roadmap.

If the next node is cited from external mathematics, do not treat that
citation as an import endpoint. First recover the exact source statement or
construction into a curated repository record, then decompose it into smaller
human proof atoms and continue the loop on the first locally provable child.
Only record a blocker when the source statement or the next proof obligation
cannot currently be recovered or meaningfully decomposed. A citation alone is
not progress. One small Lean proof with a successful narrow check is the
desired unit of progress; full-project compilation is a separate activity.
