# Dependency-proof workspaces

This directory is the active human-readable workspace for proving the four
external interfaces separately. It is intentionally separate from `raw/` and
from the conditional theorem paper.

Dependency-specific investigations live under each package's local
`investigations/` directory, for example
`dependency-proofs/PT2/investigations/`. Use those package-local directories
for source decomposition, proof-trail notes, and blocker records about a
particular dependency. The root `investigations/` directory is the historical
core-EHP record, not the active dependency-proof workspace.

Each dependency has its own folder:

- `PT1/`: capacity, equilibrium measure, filled hull, and Green theory;
- `PT2/`: exterior harmonic measure and balayage;
- `PT3/`: the polar predicate and planar area-nullness;
- `ENT/`: the entire separator and its strip/growth estimates.

Each folder should contain:

1. a source and normalization note;
2. a proof plan with exact intermediate lemmas;
3. investigations recording attempted arguments and failures;
4. only then, a Lean implementation of an individual closed local atom. Do
   not construct a new boundary structure merely to package an unresolved
   citation; the existing PT1/PT2/PT3/ENT boundary is frozen for regression.

The shared interface migration is recorded in
[`boundary-refactor.md`](boundary-refactor.md). It is part of the dependency
work, not an optional cleanup: the source q.e. identity and its extended-
potential finiteness must refer to one explicit exceptional set, and the
classical extended-real potential must not be conflated with a totalized real
logarithm. The later real-kernel integrability and conversion are shared
construction obligations.

The complete remaining-assumption inventory is
[`assumption-register.md`](assumption-register.md).
The compact source-to-field ledger is
[`source-theorem-ledger.md`](source-theorem-ledger.md).
The complete A1–A15 proof-tree and leaf-closure matrix is
[`atom-proof-tree-index.md`](atom-proof-tree-index.md).
The theorem-versus-adapter field-usage classification is in
[`field-usage-audit.md`](field-usage-audit.md).
The field-by-field mapping from the current Lean records to those drafts is
[`field-audit.md`](field-audit.md).
The shared real/extended logarithmic-potential boundary is drafted in
[`potential-kernel-conversion.md`](potential-kernel-conversion.md).
The distinction between the compiled historical boundary and the intended
refactored boundary is recorded in
[`legacy-boundary-migration.md`](legacy-boundary-migration.md).
The A14 atomlessness/null-singleton derivation is drafted in
[`atomlessness-proof-draft.md`](atomlessness-proof-draft.md).
The corresponding Lean-shaped adapter is
`formalization/Formalization/EHP/Dependencies/Atomlessness.lean.draft`.
The A10 signed-EReal/Bochner conversion contract is drafted in
[`potential-kernel-conversion.md`](potential-kernel-conversion.md), with its
shared API in
`formalization/Formalization/EHP/Dependencies/PotentialKernelConversion.lean.draft`.
The componentwise-finite-kernel integrability reduction is separately recorded
in [`potential-kernel-integrability.md`](potential-kernel-integrability.md) and
its directly checked Lean proof draft.
The A15 source-capacity/project-polar equivalence and named exceptional-set
adapter are drafted in
`formalization/Formalization/EHP/Dependencies/PolarConvention.lean.draft`.

The shared human proof trees are
[`shared/atoms/A10-source-finiteness-proof-tree.md`](shared/atoms/A10-source-finiteness-proof-tree.md),
[`shared/atoms/A14-source-atomlessness-proof-tree.md`](shared/atoms/A14-source-atomlessness-proof-tree.md),
and [`shared/atoms/A15-polar-convention-proof-tree.md`](shared/atoms/A15-polar-convention-proof-tree.md).
They identify the first source leaves for componentwise finiteness,
atomlessness, and polarity-convention equivalence.

The current source-normalized drafts are:

- ENT/source-normalization.md;
- ENT/proof-draft.md;
- PT3/definition-and-proof-draft.md;
- PT3/proof-draft.md;
- PT3/lean-api-draft.md;
- PT3/polar-convention-equivalence.md;
- PT1/source-normalization-and-proof-draft.md;
- PT1/proof-draft.md;
- PT1/adapter-contract.md;
- PT1/geometry-proof-draft.md;
- PT1/filled-hull-continuation.md;
- PT1/saff-equilibrium-audit.md;
- PT2/source-normalization-and-proof-draft.md;
- PT2/proof-draft.md;
- PT2/adapter-contract.md;
- PT2/saff-balayage-audit.md;
- potential-kernel-conversion.md;
- potential-kernel-integrability.md;
- atomlessness-proof-draft.md;
- PT3/polar-convention-equivalence.md.

The `proof-draft.md` files are the complete source-dependent mathematical
derivations. The `source-normalization` files retain the shorter field-by-field
normalization notes. Every source theorem and every formalization blocker is
stated rather than hidden as an assumption.

The Lean staging modules are under
`formalization/Formalization/EHP/Dependencies/`. They expose only explicit
implementation targets and are not imported by the conditional theorem. A
completed dependency may later be imported through an attributed adapter, but
the conditional proof must remain unchanged.
The Lean-side package map is documented in
[`formalization/Formalization/EHP/Dependencies/README.md`](../formalization/Formalization/EHP/Dependencies/README.md).

The adapter drafts are intentionally not in the Lake import graph. The
current monitored checks have compiled `ENTAdapter.lean.draft`,
`PT1Adapter.lean.draft`, `PT2Adapter.lean.draft`, and `PT3Adapter.lean.draft`.
Those checks validate record wiring and hypothesis transport only; each
cited source theorem remains an explicit parameter until its mathematics is
formally proved or imported with attribution.

The source contracts are now separately materialized as
`ENTSource.lean.draft`, `PT1Capacity.lean`,
`PT2HarmonicMeasure.lean.draft`, `PT2Balayage.lean.draft`, and
`PT3SubharmonicSource.lean.draft`. Their materialized modules and draft files
have also passed monitored foreground checks. They contain no global axioms;
their fields are explicit theorem-shaped source obligations.

The proposed shared signature migration is split across
`RefactoredKernel.lean.draft`, `PT3Refactored.lean.draft`,
`PT1Refactored.lean.draft`, `PT2Refactored.lean.draft`,
`ENTRefactored.lean.draft`, and `ExternalBundle.lean.draft` under
`formalization/Formalization/EHP/Dependencies/`; the similarly named
`BoundaryRefactor.lean.draft` is only their index. The split boundary modules
and the following local consequence/adapter drafts passed monitored direct
checks in the latest dependency audit:
`ERealFiniteAE.lean.draft`,
`PT1Geometry.lean.draft`,
`PT1Equilibrium.lean.draft`,
`PT3Subharmonic.lean.draft`,
`PotentialKernelConversion.lean.draft`,
`PotentialKernelIntegrability.lean.draft`, `Atomlessness.lean.draft`, and
`PolarConvention.lean.draft`. Those checks do not prove the source APIs. The
latest positive/negative-part and logarithmic-kernel measurability proof
drafts have also passed direct foreground Lean checks. These checks validate
local proof terms and wiring only; the source mathematics remains explicit.
The checks make the PT2-to-PT1 dependency, named potential witness, and
remaining external obligations explicit.
