# Research Agenda

This page selects the next research target. It is a work-ordering device, not evidence that any listed statement is true.

## Start Protocol

1. Read this page, [`index/current-status.md`](current-status.md), and the linked records for the selected target.
2. Create an investigation from [`investigations/_template.md`](../investigations/_template.md) before developing a substantive new argument.
3. Work on one precise proposition or counterexample at a time.
4. At the end, promote the durable result or record the exact blocker under the promotion rules in [`investigations/README.md`](../investigations/README.md).

For external-dependency work, also read
[`strategies/bottom-up-dependency-formalization.md`](../strategies/bottom-up-dependency-formalization.md).
An external citation is provenance for a proof tree, not a completed atom.

## Current Formalization and Publication Roadmap

### Status now

The repository contains a Lean theorem that compiled at the last recorded
checkpoint,
`capacityOne_conditional_four_interfaces_draft`, conditional on four explicit
external interfaces: PT1, PT2, PT3, and ENT. The local construction chain was
proved at that checkpoint. The four interfaces are structured
mathematical inputs, not project-defined Lean axioms; they are not yet proved
in this repository. The human proof candidate is internally documented but is
not independently refereed and does not yet establish publication priority.

The 2026-07-13 audit repaired the most serious identified boundary issue:
the PT1 zero-potential/Green fields and PT2 balayage identity now require
compact `K` with `capacity K = 1`, and the ambiguous `logCapacity` field was
renamed to `capacity`. The remaining domain and literature correspondence of
the probability/support fields still needs expert review.

The persistent audit entry point is
[`formalization/Formalization/EHP/CapacityOneAudit.lean`](../formalization/Formalization/EHP/CapacityOneAudit.lean).
It prints the target theorem, the external-input bundle, all four interface
definitions, and the proof-term axiom audit.

### Phase 1: freeze the integration boundary and build dependency proof trees

1. Freeze the compiled conditional theorem as an integration regression test.
2. For each A-item, write the exact human proof decomposition before adding
   more adapter or interface code.
3. Create reusable proof atoms down to statements supported by Mathlib or a
   separately audited external theorem.
4. Prove the human atoms bottom-up first; only then formalize them in Lean
   when their dependencies are genuinely local or formally verified.
5. Keep PT1, PT2, PT3, and ENT in their own dependency packages; use the
   detailed handoff in [`strategies/bottom-up-dependency-formalization.md`](../strategies/bottom-up-dependency-formalization.md).

### Phase 2: close dependency atoms; formalize selectively

For each A-item in the source/status ledger:

1. State the exact mathematical theorem or lemma required by the proof.
2. Decompose it into human proof atoms and identify the first genuinely
   external node.
3. Compare its normalization, domain, exceptional sets, and finiteness
   hypotheses with the cited literature.
4. Prove each node locally, or record an exact verified-import requirement or
   blocker. Do not create a new Lean interface for an unresolved node.
5. Formalize a node in Lean only after its human proof and dependencies are
   closed, then record the result in an atom/investigation and update the
   dependency audit.

The current field-by-field checklist is
[`index/lean-interface-correspondence.md`](lean-interface-correspondence.md).
It records that the PT1 probability and support fields now have the compact
capacity-one hypotheses intended by the theorem and paper appendix; exact
source correspondence remains to be completed.

The separate human-proof and historical Lean staging workspaces are organized under
[`dependency-proofs/`](../dependency-proofs/) and
`formalization/Formalization/EHP/Dependencies/`. Each dependency must be
completed independently before any replacement of a conditional input is
considered. No new adapter is a substitute for that completion.
The refactored Lean boundary is now split into shared-kernel, PT3, PT1, PT2,
ENT, and external-bundle draft modules; the module map is maintained in the
dependency package README.
Within those packages, the classical source contracts are separately exposed
as `ENTSource`, `PT1Capacity`, `PT2HarmonicMeasure`, `PT2Balayage`, and
`PT3SubharmonicSource`; the corresponding adapters consume them without
adding hidden theorem inputs.

The complete package drafts are now present in each dependency directory. The
shared boundary refactor in
[`dependency-proofs/boundary-refactor.md`](../dependency-proofs/boundary-refactor.md)
has been materialized and checked: PT1/PT2 now use named q.e. witnesses whose
identity, kernel finiteness, and atomlessness refer to the same exceptional
set, and classical extended-real potentials are connected to the real-valued
Bochner representation only under explicit hypotheses. The remaining work is
source-to-field validation and formal proof or import of the classical source
facts.
The full remaining-input inventory is maintained in
[`dependency-proofs/assumption-register.md`](../dependency-proofs/assumption-register.md).
Uncompiled Lean-shaped PT1 and PT2 adapters now accompany the ENT adapter; they
are deliberately outside the Lake graph. The current monitored pass has
checked the split boundary, the four local adapters, and the shared
kernel/polar/atomlessness consequence drafts. The remaining source-theorem
obligations are still explicit.

Literature acceptance alone is not a Lean proof. A compiled adapter is not a
proof of the cited source theorem. A completed unconditional formalization
requires the relevant proof trees and their leaves to be proved or formally
imported; the existing interfaces are only the frozen regression boundary.
Until then, the correct status is “Lean-verified conditional theorem.”

### Phase 3: independent mathematical review

Have the human proof and the four interface statements checked independently,
especially the logarithmic-potential convention, PT1/PT2 q.e. identities,
polar exceptional sets, circle/Fourier normalization, and the ENT growth
hypotheses. The review must check semantic correspondence, not merely whether
the Lean code compiles.

### Phase 4: paper and full-verification package

The theorem-first manuscript is now in [`paper/main.tex`](../paper/main.tex):
it contains the precise theorem, a complete human-readable proof conditional
on PT1--PT3 and ENT, the dependency table, and the formalization record.  The
formalization companion is in [`paper/formalization.tex`](../paper/formalization.tex).
The submission package must continue to include:

- the precise capacity-one theorem;
- the human proof in readable mathematical form;
- a dependency table for PT1, PT2, PT3, and ENT;
- the Lean theorem and module map;
- an explicit distinction between proved Lean infrastructure and external
  inputs;
- limitations, open formalization work, and source attribution.

The mechanical and metadata release checklist is in
[`RELEASE.md`](../RELEASE.md).

Only after the external interfaces are resolved should the paper claim an
unconditional fully formalized theorem. The repository may describe the
conditional result and proof candidate earlier, provided the qualification is
prominent.

### Phase 5: public release and priority record

The current conditional work can be released publicly now as a research
workbench, with conservative wording such as “Lean-verified conditional proof
relative to PT1–PT3 and ENT.” A GitHub repository provides a public development
history. For a citable archival record, create a tagged release and deposit
that exact version in an archival repository such as Zenodo to obtain a DOI.
The DOI identifies a fixed version and date; it does not certify correctness.

Do not claim an unconditional theorem, publication priority, or complete
formal verification until the human proof has received appropriate review and
the four external interfaces have been proved or formally imported. Credit can
still attach now to the proof strategy, formalization, dependency analysis,
and public research artifact, with those claims stated precisely.

### Completion criteria

The project is ready to present as a fully verified theorem only when:

- the clean boundary modules contain no legacy scaffold inputs;
- PT1, PT2, PT3, and ENT are proved or formally imported and attributed;
- the human proof has independent mathematical review;
- the full Lean build and audit module pass without project-defined axioms,
  `sorry`, or `admit`;
- the paper, README, bibliography, and archival release agree on the exact
  theorem status.

## Completed Audit: Green-Level Route

### Result

The level boundary, root-compatible sweep target, and `nt` loss are now fixed.
The strict-capacity theorem controls the unit threshold only and cannot alone
produce the required large-threshold estimate.  The unit-disk family in the
linked failure record makes this obstruction explicit.

### Read First

- [`atoms/green-level-set-capacity.md`](../atoms/green-level-set-capacity.md)
- [`atoms/balayage-potential-identity.md`](../atoms/balayage-potential-identity.md)
- [`atoms/green-level-root-sweeping-estimate.md`](../atoms/green-level-root-sweeping-estimate.md)
- [`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md)
- [`open-questions/green-level-balayage-lemma.md`](../open-questions/green-level-balayage-lemma.md)
- [`strategies/green-level-strategy.md`](../strategies/green-level-strategy.md)

### Remaining Green-Level Target

Any return to this route must prove the new large-threshold assertion in
[`open-questions/green-level-balayage-lemma.md`](../open-questions/green-level-balayage-lemma.md),
not merely reapply the strict-capacity theorem.

## Completed: Direct Positive-Potential Reduction

### Target

The positive-potential lemma is proved by exterior-circle balayage.

### Read First

- [`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md)
- [`atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)
- [`atoms/equilibrium-density-separator-implies-mu-zero.md`](../atoms/equilibrium-density-separator-implies-mu-zero.md)
- [`open-questions/boundary-single-layer-uniqueness.md`](../open-questions/boundary-single-layer-uniqueness.md)
- [`strategies/recommended-next-attack.md`](../strategies/recommended-next-attack.md)

### Completion Criterion

Independently verify the separator and balayage normalizations in the completed
proof.

## Priority 2: Obstruction Alternative

### Target

Formulate and test the smallest useful absolutely-continuous obstruction-deletion statement.

### Read First

- [`open-questions/obstruction-deletion-lemma.md`](../open-questions/obstruction-deletion-lemma.md)
- [`open-questions/obstruction-lemma.md`](../open-questions/obstruction-lemma.md)
- [`open-questions/l1-cone-bridge.md`](../open-questions/l1-cone-bridge.md)
- [`strategies/l1-cone-strategy.md`](../strategies/l1-cone-strategy.md)

### Completion Criterion

State an exact lemma with minimal assumptions, or record a counterexample/counterexample mechanism to the currently proposed form.

## Guardrails

- Do not restart the common-core/corridor route without a new statement that explicitly repairs the hull mismatch. See [`failed-approaches/common-core-hull-confusion.md`](../failed-approaches/common-core-hull-confusion.md).
- Do not claim the main theorem from a source-derived `needs-check` page.
- Keep mathematical validation separate from extraction: a source-derived statement may be useful enough to record while remaining unverified.
