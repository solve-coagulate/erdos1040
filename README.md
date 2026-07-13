# Erdős capacity-one workbench

This repository is a working library for the capacity-one Erdős-Herzog-Piranian lemniscate problem.

## Start here

1. Read [`AGENTS.md`](AGENTS.md) for the workspace rules and handoff
   protocol.
2. Read [`index/current-status.md`](index/current-status.md). It states the
   current mathematical result, its verification boundary, and the one active
   next task.
3. Follow the links from [`index/research-agenda.md`](index/research-agenda.md)
   for a mathematical investigation, or [`formalization/README.md`](formalization/README.md)
   for Lean work.
4. Before relying on the main result, read its
   [`human-proof audit`](index/human-proof-audit.md) and the detailed
   [`external-circle proof`](atoms/external-circle-capacity-one-theorem.md).

The atomized library is the working source of truth. `raw/` is provenance
only; consult [`index/raw-retirement-audit.md`](index/raw-retirement-audit.md)
before opening it.

## Layout

- `atoms/`: one theorem, lemma, definition, claim, or counterexample per file.
- `strategies/`: working approaches and proof plans.
- `failed-approaches/`: dead ends and why they failed.
- `open-questions/`: one unresolved question per file.
- `investigations/`: chronological reasoning trails for new research attempts.
- `index/`: navigation pages and project maps.
- `index/source-bibliography.md`: provenance names for the original notes.
- `paper/`: theorem-first and formalization LaTeX manuscripts, PDFs, and shared bibliography.
- `scripts/extract-pdf-text.py`: helper for PDF text extraction.
- `formalization/`: repository-local Lean/mathlib project and formalization
  plan.

## Working rule

Work from the atomized library first. `raw/` is an archive of unstructured
prior-agent work, not an authoritative mathematical source: it may contain
duplicate files, incomplete proofs, and superseded conclusions. Its useful
content has been mapped in `index/raw-retirement-audit.md`; consult it only
for a specific provenance or wording question. Start substantive work from
`index/research-agenda.md`, record it in `investigations/`, and promote only
useful claims, proof paths, and failures into the working library.
