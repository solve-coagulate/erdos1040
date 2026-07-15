# Agent Instructions

## Purpose

This repository is a staged workspace for AI-assisted mathematical research. The goal is to preserve source material, then build a reusable library of claims, strategies, failures, and open questions.

## Raw Material and Working Library

`raw/` is an archive of unstructured work produced before this library was established. It may contain incomplete arguments, duplicate files, obsolete conclusions, and useful leads. It is provenance and context, not the working mathematical authority.

The working library is the curated record in `atoms/`, `strategies/`, `failed-approaches/`, `open-questions/`, and `index/`. Promote material from `raw/` only when it is useful for a current proof path, a reusable subclaim, or a failure record. Do not treat a statement in `raw/` as established merely because it was extracted.

The machine-readable proof graph is the YAML front matter in the atom
Markdown files; its workflow is documented in
[`dependency-proofs/atom-registry.md`](dependency-proofs/atom-registry.md).
Use `python3 scripts/atom-query.py ready --scope <package>` to select
unresolved leaves, and update the atom's front matter and body when a status or
dependency changes. The front matter is authoritative and the body remains
the human proof record.

The theorem-level scheduling root is `EHP-capacity-one`. Proof-loop scheduling
is breadth-first from that root: use
`python3 scripts/atom-query.py frontier --root EHP-capacity-one` and work only
on the lowest depth containing an unresolved, undecomposed atom. An agent may
prove that atom directly or decompose it into smaller atoms; only then does its
next layer enter the frontier. The complete reachable ordering is available
with `python3 scripts/atom-query.py tree --root EHP-capacity-one`.

[`index/raw-retirement-audit.md`](index/raw-retirement-audit.md) records the structured destination of each raw source. Once a source is covered there, do not read it by default; use it only for a specific provenance or wording question.

## Priority order

1. `index/master-map.md` is the top-level guide to the structure.
2. `index/source-bibliography.md` records provenance names for the original notes.
3. `atoms/`, `strategies/`, `failed-approaches/`, and `open-questions/` hold the working library.

## Operating rules

- Prefer one claim per file in `atoms/`.
- Use `atoms/_template-theorem.md` and `atoms/_template-lemma.md` as the starting point for new atomic claim files.
- Record failures explicitly in `failed-approaches/` instead of deleting them.
- Keep strategy pages separate from claim pages.
- Update the index when the structure or status changes in a meaningful way.
- Start new work from `index/research-agenda.md`, then read the linked atom, strategy, and failure records before attempting a proof.
- Record each substantive new attempt in an `investigations/` directory using
  its template. The top-level `investigations/` folder is the historical
  core-EHP record; active source decomposition and proof work for a
  dependency belongs under `dependency-proofs/<package>/investigations/`.
  An investigation is a reasoning trail, not an atomic claim.
- End an investigation by promoting durable output to an atom, failure record, or open question, or by recording its exact blocker as inconclusive.

## Suggested status labels

- `proven`
- `tentative`
- `needs-check`
- `failed`
- `open`
- `superseded`

For files in `investigations/`, use `in-progress` or `inconclusive` when no mathematical status is yet warranted. Record the result type separately as an observation, conjecture, tentative argument, or failed route.

## File conventions

- Use short, stable filenames.
- Include a statement, dependencies, status, and notes in each atomic file.
- Keep synthesis pages concise and navigational.
- Use `index/source-bibliography.md` for source provenance names instead of raw-file links.
- Use `index/pdf-extraction.md` for the local PDF text extraction workflow.
- Use `scripts/extract-pdf-text.py` when you need to extract text from a PDF.

## Repository-local skills

Codex may not discover skills under this repository automatically. Before
starting a task, inspect `./skills/` for a matching local skill and read its
`SKILL.md` when the task fits. The current local skills are:

- [`skills/lean-lake/SKILL.md`](skills/lean-lake/SKILL.md) for the pinned
  repository-local Lean/Elan/Lake toolchain and narrow file checks;
- [`skills/proof-loop/SKILL.md`](skills/proof-loop/SKILL.md) for one-atom,
  bottom-up formalization iterations.

Use the exact skill names `$lean-lake` and `$proof-loop`; do not substitute
`$lake-lean` or a global Lean workflow. The skill instructions are part of the
repository workflow, not optional background documentation.

## Current focus

The immediate focus is formalizing and independently checking the
capacity-one Erdős-Herzog-Piranian proof candidate. Start with
[`index/current-status.md`](index/current-status.md), not with `raw/` or an
historical strategy page.

## Handoff protocol

The current library contains an internally audited human proof candidate for
the arbitrary compact capacity-one theorem. It is **not** a compiled Lean
theorem, a peer-reviewed result, or a claim of publication priority. Before
changing its mathematical status, read:

1. [`index/human-proof-audit.md`](index/human-proof-audit.md);
2. [`atoms/external-circle-capacity-one-theorem.md`](atoms/external-circle-capacity-one-theorem.md);
3. [`index/lean-formalization-map.md`](index/lean-formalization-map.md).

For Lean work, use the repository-local project in `formalization/`. Run
`./scripts/setup-lean-formalization.sh` from the repository root; it keeps
Elan and its cache in ignored `.elan/` and `.cache/` directories. Do not
assume a global Lean installation or a default global toolchain.

The finite root-counting, root-polynomial a.e.-logarithm, conditional
area-transfer, planar logarithmic-kernel `L1`, finite root-log-sum continuity,
fixed-disk `Lp ℝ 1` packaging, compact-support Bochner integrability, and
Banach-valued strong-law empirical-root steps are already implemented. The
exact design trail is in
[`investigations/2026-07-12-lean-empirical-strong-law.md`](investigations/2026-07-12-lean-empirical-strong-law.md).
The next implementation target is the genuine PT3 source theory: local
extended-real subharmonic integrability, addition, and the logarithmic
singleton witness, followed by the source-to-project polar-convention bridge.
Do not begin by treating the equilibrium, Green/balayage, polar-nullness, or
entire-separator inputs as already available in mathlib; their exact required
interfaces are PT1--PT3 and ENT in the Lean map. Do not use `Real.log 0 = 0`
as a pointwise substitute for an extended-real logarithmic potential.
