# PT1 Normalization Audit

## Status

in-progress

## Date

2026-07-13

## Primary Question

Does the active PT1 Lean interface state the equilibrium-potential and
Green-function identities with the capacity-one hypothesis required by the
logarithmic-potential convention?

## Read First

- [`index/current-status.md`](../index/current-status.md)
- [`index/human-proof-audit.md`](../index/human-proof-audit.md)
- [`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md)
- [`index/lean-formalization-map.md`](../index/lean-formalization-map.md)

## Assumptions and Conventions

The formalization uses

`logPotential μ z = ∫ w, Real.log ‖z - w‖ ∂μ`.

For an equilibrium probability measure, the standard identity is
`U^ω = log(cap K)` quasi-everywhere on the compact and
`U^ω = log(cap K) + g_K` in the exterior.  At capacity one these become
`U^ω = 0` and `U^ω = g_K`.

## Attempt

1. Inspected `formalization/Formalization/EHP/CapacityGreen.lean`.
2. Found that `equilibriumPotential_qe`,
   `equilibriumPotential_filledHull_qe`, and
   `equilibriumPotential_eq_green` quantify over arbitrary `K` without
   compactness or `logCapacity K = 1` hypotheses.
3. Found that `CapacityOneFourInterfaceDraft.lean` carried
   `hcap : pt1.logCapacity K = 1` at the theorem stages, but the PT1 fields
   used by those stages do not consume `hcap`.
4. Found the same issue in the PT1 wrappers in `PotentialTheory.lean`.
5. The PT2 identity had the same normalization shape and should likewise be
   restricted to compact capacity-one inputs, or rewritten with the missing
   `logCapacity K` constant.

## Checks and Counterexamples

- The code's potential convention is the positive `log ‖z-w‖` convention.
- The target theorem supplies `pt1.logCapacity K = 1`, but this hypothesis is
  not part of the affected PT1 field types.
- The current PT1 probability/support fields also quantify over arbitrary sets;
  those should be reviewed for the nonpolar-compact domain on which an
  equilibrium probability measure is defined.
- No compiler run was used for this audit.

## Result

Observation: the reviewer-identified PT1 normalization gap was present in the
active source.  The interface has now been repaired for the identities used by
the active theorem: they require compact `K` and `capacity K = 1`.  The field
was also renamed from `logCapacity` to `capacity` so that the target equation
`capacity K = 1` cannot be confused with the logarithmic-capacity value
`log(capacity K) = 0`.

The same compact/capacity-one hypotheses now appear in the PT2 identity and
integrability fields, and the wrappers and active call sites have been
updated.  The full Lean build passes.  The remaining interface review is to
tighten the domain of the preliminary equilibrium probability/support fields
and verify every field against the cited literature.

## Checks after repair

- `./scripts/build-lean-formalization.sh` passes all 8,596 jobs.
- The paper now uses the title “A Conditional Exterior-Circle Reduction” and
  includes an ordinary-mathematics interface appendix.

## Second-pass domain audit

The remaining totalized PT1 fields were reviewed against the actual theorem
boundary. `capacity_filledHull` now requires compactness, while Green
positivity and exterior continuity require compactness together with
`capacity K = 1`. These hypotheses were propagated through the circle-kernel,
finite-partition, and Green-sublevel helper theorems used by the conditional
proof. The public interface therefore no longer requires arbitrary defaults
for unrelated sets.

The capacity-zero sanity model was not strengthened: it still proves only
`Nonempty (CapacityGreen.PT1 isPolar)`, not `Nonempty CapacityOneExternalInputs`
and not the existence of a capacity-one input.

## Checks after second repair

- `./scripts/build-lean-formalization.sh` passes all 8,596 jobs.
- `Formalization/EHP/CapacityOneAudit.lean` passes and prints the narrowed
  signatures.
- Both paper PDFs rebuild successfully; generated auxiliary files were
  removed so `paper/` contains only source, bibliography, and PDFs.

## Field-usage audit

The final theorem uses positive real-part divergence of the ENT separator, not
the separately stated norm-divergence field. The redundant
`E_tendsToInfinity` field and its unused helper/wrapper were removed from the
Lean boundary and the paper signatures. The remaining ENT growth field is the
one consumed by the active separator parameter-selection lemma.

## Promotion Decision

- Atom, failure record, strategy, or open question created/updated: none yet.
- Exact blocker: the full PT1/PT2 literature correspondence and the domain of
  the preliminary probability/support fields still require expert review.
