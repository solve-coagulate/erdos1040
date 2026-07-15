# Master Map

This file is the canonical overview of the repository structure and the current reasoning state.

## Source bibliography

The original source notes are recorded in [`index/source-bibliography.md`](source-bibliography.md). The working library no longer depends on raw source files.

## Repository model

- `raw/`: immutable archive of unstructured prior-agent work; provenance and context only.
- `atoms/`: atomic mathematical units.
- `strategies/`: proof plans and route maps.
- `failed-approaches/`: rejected or broken ideas, with failure reasons.
- `open-questions/`: unresolved subproblems.
- `investigations/`: the historical core-EHP research record and promotion
  decisions.
- `dependency-proofs/`: the active source audits and implementation contracts
  for the four external interfaces PT1--PT3 and ENT. New dependency work
  follows the bottom-up proof-tree handoff in
  [`strategies/bottom-up-dependency-formalization.md`](../strategies/bottom-up-dependency-formalization.md).
- `index/`: maps, summaries, and status pages.

## Primary entry points

- [`README.md`](../README.md)
- [`AGENTS.md`](../AGENTS.md)
- [`RELEASE.md`](../RELEASE.md)
- [`RELEASE_NOTES.md`](../RELEASE_NOTES.md)
- [`index/claim-index.md`](claim-index.md)
- [`index/dependency-graph.md`](dependency-graph.md)
- [`index/source-coverage.md`](source-coverage.md)
- [`index/raw-retirement-audit.md`](raw-retirement-audit.md)
- [`index/current-status.md`](current-status.md)
- [`index/research-agenda.md`](research-agenda.md)
- [`strategies/bottom-up-dependency-formalization.md`](../strategies/bottom-up-dependency-formalization.md)
- [`investigations/README.md`](../investigations/README.md)

## Recommended atomic file types

- theorem
- lemma
- proposition
- corollary
- definition
- claim
- counterexample
- normalization note
- dependency note

## Current atomic pages

- `atoms/common-core-theorem.md`
- `atoms/small-area-deletion.md`
- `atoms/obstruction-measure-definition.md`
- `atoms/obstruction-implies-representation.md`
- `atoms/l1-cone-separation.md`
- `atoms/exterior-buffer.md`
- `atoms/root-counting-approximation.md`
- `atoms/area-transfer.md`
- `atoms/corollary-no-obstructions.md`
- `atoms/closed-unbounded-sets.md`
- `atoms/strategy-dependency-note.md`
- `atoms/proposed-capacity-one-theorem.md`
- `atoms/potential-positivity-implies-mu-zero.md`
- `atoms/universal-harmonic-polynomial-separator.md`
- `atoms/exterior-circle-harmonic-realization.md`
- `atoms/finite-exterior-circle-realization.md`
- `atoms/whole-measure-exterior-balayage.md`
- `atoms/external-circle-capacity-one-theorem.md`
- `atoms/equilibrium-density-separator-implies-mu-zero.md`
- `atoms/boundary-balayage-approximation.md`
- `atoms/equilibrium-density-approximation.md`
- `atoms/finite-energy-boundary-single-layer-uniqueness.md`
- `atoms/zero-area-full-support-hull-theorem.md`
- `atoms/obstruction-deletion-implies-mu-zero.md`
- `atoms/outer-boundary-root-reduction.md`
- `atoms/green-level-set-capacity.md`
- `atoms/balayage-potential-identity.md`
- `atoms/green-level-root-sweeping-estimate.md`
- `atoms/strict-capacity-theorem.md`
- `atoms/smooth-capacity-one-theorem.md`
- `atoms/smooth-filled-hull-theorem.md`
- `atoms/disk-circle-sharp-rate-theorem.md`

## Formalization planning

- [`index/lean-formalization-map.md`](lean-formalization-map.md) maps the
  candidate proof into exact Lean theorem interfaces and modules.
- [`index/human-proof-audit.md`](human-proof-audit.md) checks the detailed
  proof against the human-readable/formalization-oriented standard.
- [`open-questions/planar-log-kernel-l1.md`](../open-questions/planar-log-kernel-l1.md)
  records the now-completed planar logarithmic-kernel `L1` development.
- [`dependency-proofs/assumption-register.md`](../dependency-proofs/assumption-register.md)
  is the current inventory of source mathematics still required for an
  unconditional Lean theorem.

## Additional source-derived pages

- `atoms/background-and-notation.md`
- `atoms/note-abstract.md`
- `atoms/known-context.md`
- `atoms/literature-status-capacity-one.md`
- `atoms/status-note.md`
- `atoms/reviewer-checklist.md`
- `atoms/review-note-purpose.md`
- `atoms/normalization-issue.md`
- `atoms/polynomial-level-boundary-zero-area.md`
- `atoms/conditional-capacity-one-theorem.md`
- `atoms/special-case-zero-area-hull.md`
- `atoms/empty-interior-hull-theorem.md`
- `atoms/polynomial-lemniscate-hull-theorem.md`
- `atoms/conclusion.md`
- `atoms/review-note-bottom-line.md`

## Recommended strategy files

- `strategies/common-core-strategy.md`
- `strategies/l1-cone-strategy.md`
- `strategies/green-level-strategy.md`
- `strategies/discretization-strategy.md`

## Current strategy pages

- `strategies/common-core-strategy.md`
- `strategies/l1-cone-strategy.md`
- `strategies/green-level-strategy.md`
- `strategies/discretization-strategy.md`
- `strategies/recommended-next-attack.md`

## Recommended failure files

- `failed-approaches/common-core-hull-confusion.md`
- `failed-approaches/monodromy-singularity.md`
- `failed-approaches/truncated-kernel-minimax.md`
- `failed-approaches/equilibrium-collar-sweep.md`
- `failed-approaches/electrostatic-skeleton-reduction.md`
- `failed-approaches/outer-approximation.md`
- `failed-approaches/green-level-capacity-lift-alone.md`

## Historical open questions

The source-derived questions remain as records, but the main positive-potential
question is resolved by the external-circle proof.

## Open-question records

- `open-questions/green-level-regularization.md`
- `open-questions/green-level-balayage-lemma.md`
- `open-questions/counterexample-strategy.md`

The omitted source-derived question records have been superseded as routes to
the main theorem; they are retained for provenance.

## Current status summary

The present source material contains two complementary narratives:

1. A longer proof skeleton that proposes a common-core based route to `mu(K)=0` for compact `cap(K)=1`.
2. A shorter review note that identifies the common-core/hull identification as broken and reframes the problem around potential-theoretic and Green-level lemmas.

The working assumption for future development is that the common-core/hull step is not currently reliable and should be treated as a failed approach unless independently repaired.

An external 2025 result proves the target for closures of bounded `C^2`
domains of capacity one. The present library now contains an independent
human proof candidate for every compact capacity-one set, conditional on the
four explicit external interfaces PT1--PT3 and ENT; see
[`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
The complete local deduction from those interfaces is compiled in Lean, but
the interfaces themselves are not yet proved or formally imported.

The paper's arXiv abstract uses broader wording than its formal theorem. The
scope discrepancy and the independent 2026 confirmation that the arbitrary
critical case remains open are recorded in
[`atoms/literature-status-capacity-one.md`](../atoms/literature-status-capacity-one.md).

The Green-level route now has fixed, root-compatible conventions.  Its direct
reduction from the strict-capacity theorem fails because sweeping changes the
needed unit threshold to `e^(nt)`; the disk calculation is recorded in
[`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md).

## Raw-material policy

The files in `raw/` predate the structured library. They preserve useful progress, but also contain incomplete, duplicated, and invalid reasoning. [`index/raw-retirement-audit.md`](raw-retirement-audit.md) records the derived destination of every useful source item, including historical proof attempts and failures. The status on the derived page, not the raw wording, controls how the item may be used.

## Practical workflow

1. Select one target from [`index/research-agenda.md`](research-agenda.md).
2. Create an investigation and record the attempt, including conventions and checks.
3. Promote a reusable statement, failed route, or unresolved proposition into the appropriate library page.
4. Link each promoted item back to its provenance or investigation.
5. Keep the agenda, status page, and dependency map current as the project evolves.
