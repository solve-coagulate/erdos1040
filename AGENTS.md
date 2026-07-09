# Agent Instructions

## Purpose

This repository is a staged workspace for AI-assisted mathematical research. The goal is to preserve source material, then build a reusable library of claims, strategies, failures, and open questions.

## Raw Material and Working Library

`raw/` is an archive of unstructured work produced before this library was established. It may contain incomplete arguments, duplicate files, obsolete conclusions, and useful leads. It is provenance and context, not the working mathematical authority.

The working library is the curated record in `atoms/`, `strategies/`, `failed-approaches/`, `open-questions/`, and `index/`. Promote material from `raw/` only when it is useful for a current proof path, a reusable subclaim, or a failure record. Do not treat a statement in `raw/` as established merely because it was extracted.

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
- Record each substantive new attempt in `investigations/` using its template. An investigation is a reasoning trail, not an atomic claim.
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

## Current focus

The immediate focus is the capacity-one Erdős-Herzog-Piranian problem and the breakdown of the current proof skeleton into reusable subclaims.
