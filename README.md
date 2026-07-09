# Erdős capacity-one workbench

This repository is a working library for the capacity-one Erdős-Herzog-Piranian lemniscate problem.

## Start here

1. Read [`AGENTS.md`](AGENTS.md) for workspace rules.
2. Read [`index/master-map.md`](index/master-map.md) for the current structure and project map.
3. Read [`index/research-agenda.md`](index/research-agenda.md) before starting a new proof attempt.
4. Read [`index/claim-index.md`](index/claim-index.md) and [`index/source-coverage.md`](index/source-coverage.md) for the atomic library and source audit.
5. Read [`index/raw-retirement-audit.md`](index/raw-retirement-audit.md) before consulting `raw/`.
6. Use [`investigations/_template.md`](investigations/_template.md) to record substantive new research.
7. Read [`index/pdf-extraction.md`](index/pdf-extraction.md) if you need to rerun PDF text extraction.
8. Treat the atomized library as the working source of truth.

## Layout

- `atoms/`: one theorem, lemma, definition, claim, or counterexample per file.
- `strategies/`: working approaches and proof plans.
- `failed-approaches/`: dead ends and why they failed.
- `open-questions/`: one unresolved question per file.
- `investigations/`: chronological reasoning trails for new research attempts.
- `index/`: navigation pages and project maps.
- `index/source-bibliography.md`: provenance names for the original notes.
- `scripts/extract-pdf-text.py`: helper for PDF text extraction.

## Working rule

Work from the atomized library first. `raw/` is an archive of unstructured prior-agent work, not an authoritative mathematical source: it may contain duplicate files, incomplete proofs, and superseded conclusions. Its useful content has been mapped in `index/raw-retirement-audit.md`; consult it only for a specific provenance or wording question. Start substantive work from `index/research-agenda.md`, record it in `investigations/`, and promote only useful claims, proof paths, and failures into the working library.
