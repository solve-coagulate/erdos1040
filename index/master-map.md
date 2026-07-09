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
- `investigations/`: chronological research attempts and promotion decisions.
- `index/`: maps, summaries, and status pages.

## Primary entry points

- [`README.md`](../README.md)
- [`AGENTS.md`](../AGENTS.md)
- [`index/claim-index.md`](claim-index.md)
- [`index/dependency-graph.md`](dependency-graph.md)
- [`index/source-coverage.md`](source-coverage.md)
- [`index/raw-retirement-audit.md`](raw-retirement-audit.md)
- [`index/current-status.md`](current-status.md)
- [`index/research-agenda.md`](research-agenda.md)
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
- `atoms/green-level-set-capacity.md`
- `atoms/balayage-potential-identity.md`
- `atoms/green-level-root-sweeping-estimate.md`
- `atoms/strict-capacity-theorem.md`
- `atoms/smooth-capacity-one-theorem.md`

## Additional source-derived pages

- `atoms/background-and-notation.md`
- `atoms/note-abstract.md`
- `atoms/known-context.md`
- `atoms/status-note.md`
- `atoms/reviewer-checklist.md`
- `atoms/review-note-purpose.md`
- `atoms/normalization-issue.md`
- `atoms/conditional-capacity-one-theorem.md`
- `atoms/special-case-zero-area-hull.md`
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
- `failed-approaches/outer-approximation.md`

## Recommended open questions

- exact form of the obstruction-to-representation lemma
- validity of the `L^1` cone-separation bridge
- discretization from positive measures to root-counting measures
- exterior buffer control near irregular boundary points

## Current open-question pages

- `open-questions/obstruction-lemma.md`
- `open-questions/l1-cone-bridge.md`
- `open-questions/green-level-regularization.md`
- `open-questions/potential-positivity-lemma.md`
- `open-questions/obstruction-deletion-lemma.md`
- `open-questions/green-level-balayage-lemma.md`
- `open-questions/counterexample-strategy.md`
- `open-questions/smooth-to-arbitrary-extension.md`

## Current status summary

The present source material contains two complementary narratives:

1. A longer proof skeleton that proposes a common-core based route to `mu(K)=0` for compact `cap(K)=1`.
2. A shorter review note that identifies the common-core/hull identification as broken and reframes the problem around potential-theoretic and Green-level lemmas.

The working assumption for future development is that the common-core/hull step is not currently reliable and should be treated as a failed approach unless independently repaired.

An external 2025 result proves the target for closures of bounded `C^2`
domains of capacity one.  Its proof route is now represented in the working
library, but its smoothness-dependent steps do not resolve the arbitrary
compact case.

## Raw-material policy

The files in `raw/` predate the structured library. They preserve useful progress, but also contain incomplete, duplicated, and invalid reasoning. [`index/raw-retirement-audit.md`](raw-retirement-audit.md) records the derived destination of every useful source item, including historical proof attempts and failures. The status on the derived page, not the raw wording, controls how the item may be used.

## Practical workflow

1. Select one target from [`index/research-agenda.md`](research-agenda.md).
2. Create an investigation and record the attempt, including conventions and checks.
3. Promote a reusable statement, failed route, or unresolved proposition into the appropriate library page.
4. Link each promoted item back to its provenance or investigation.
5. Keep the agenda, status page, and dependency map current as the project evolves.
