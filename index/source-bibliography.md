# Provenance Notes

The following working notes were ingested into the library. They are provenance for the extracted library pages, not the mathematical references themselves.

## Long LaTeX note

- `A Common-Core Strategy for the Capacity-One Erdős-Herzog-Piranian Lemniscate Problem`
- Draft date: July 2026
- Nature: long proof skeleton / research note
- Canonical raw version: `erdos_capacity_one_research_note.tex`
- Companion PDF: `erdos_capacity_one_research_note.pdf`; checked as a compiled rendering of the same section structure and bibliography

## Review note PDF

- `Research Notes for Further AI Review: Erdős-Herzog-Piranian Lemniscate Problem, Capacity-One Case`
- Nature: review-oriented critique and alternative-route note

## Review prompt

- `Review prompt for the Erdős capacity-one lemniscate note`
- Nature: adversarial-review instructions for the long note
- Role: records the intended verification targets and the requirement to identify a counterexample or a repair hypothesis when a step fails

## Files originally supplied

- `erdos_capacity_one_research_note.tex`
- `erdos_capacity_one_research_note.pdf`
- `erdos_capacity_one_review_prompt.md`
- `Research Notes for Further AI Review- Erdős–Herzog–Piranian Lemniscate Problem, Capacity-One Case.pdf`

## Use

Reference this page when you need the names of the working notes that produced the extraction.

## Archived external dependency sources

The freely available source papers used for the separate PT1--PT3/ENT audit
are archived in [`raw/references/`](../raw/references/).  The archive README
records URLs, roles, and hashes.  These files are source material for
normalization and attribution; they do not replace a proof or source-to-field
audit.

The current exact source anchors are:

The latest source-text comparison, kept separate from formal proof evidence,
is recorded in
[`investigations/2026-07-14-source-text-audit.md`](../investigations/2026-07-14-source-text-audit.md).

- PT1: Saff, Definition 1.8, Theorem 1.9 and its outer-boundary discussion,
  Theorem 1.12, and Definition 3.4/equation (3.1);
- PT2: Saff, equations (3.14)--(3.16), together with Saff--Totik, Theorem
  II.4.4, p. 115; Pritsker, equation (5.11), is retained as a normalization
  cross-check. The active route applies the unbounded-domain theorem directly
  to the exterior component, so its q.e. domain is the whole filled hull;
  the continuation record is fallback-only;
- ENT: KLR, the paragraph immediately preceding equation (7), with the
  underlying construction attributed there to Nazarov--Polterovich--Sodin,
  *Sign and area in nodal geometry of Laplace eigenfunctions*, Section 6
  ([arXiv:math/0402412](https://arxiv.org/abs/math/0402412), DOI
  [10.1353/ajm.2005.0030](https://doi.org/10.1353/ajm.2005.0030));
  the retrieved PDF and SHA-256 are recorded in
  [`raw/references/README.md`](../raw/references/README.md), and the
  KLR-to-NPS boundary comparison is in
  [`raw/references/nps-section-6-audit.md`](../raw/references/nps-section-6-audit.md).
- PT3: Ransford, *Potential Theory in the Complex Plane*, Chapter 3
  ("Potential Theory"), §3.5 ("Minus-Infinity Sets"), pp. 53--84;
  chapter DOI: [10.1017/CBO9780511623776.005](https://doi.org/10.1017/CBO9780511623776.005).
  No openly licensed copy is archived locally, and the exact source theorem
  still needs to be matched field-by-field to the Lean source contract.
  Ransford §§2.5--2.6 are the relevant source anchors for the subharmonic
  definition and local-integrability theorem. Boris Khoruzhenko's accessible
  QMUL lecture notes, §§2.5--2.6, are retained only as corroborating context:
  <https://webspace.maths.qmul.ac.uk/b.khoruzhenko/potential_th_notes%202.pdf>.
