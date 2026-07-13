# Dependency-proof workspaces

This directory is the human-readable workspace for proving the four external
interfaces separately. It is intentionally separate from `raw/` and from the
conditional theorem paper.

Each dependency has its own folder:

- `PT1/`: capacity, equilibrium measure, filled hull, and Green theory;
- `PT2/`: exterior harmonic measure and balayage;
- `PT3/`: the polar predicate and planar area-nullness;
- `ENT/`: the entire separator and its strip/growth estimates.

Each folder should contain:

1. a source and normalization note;
2. a proof plan with exact intermediate lemmas;
3. investigations recording attempted arguments and failures;
4. only then, a Lean implementation that constructs the corresponding
boundary structure without `axiom`, `sorry`, or `admit`.

The current source-normalized drafts are:

- ENT/source-normalization.md;
- PT3/definition-and-proof-draft.md;
- PT1/source-normalization-and-proof-draft.md;
- PT2/source-normalization-and-proof-draft.md.

These are complete mathematical proof drafts with formalization blockers
stated rather than hidden as assumptions.

The Lean staging modules are under
`formalization/Formalization/EHP/Dependencies/`. They expose only explicit
implementation targets and are not imported by the conditional theorem. A
completed dependency may later be imported through an attributed adapter, but
the conditional proof must remain unchanged.
