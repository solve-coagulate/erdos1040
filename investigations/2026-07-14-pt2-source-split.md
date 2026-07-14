# PT2 source-package split

## Status

in-progress

## Question

Can the PT2 boundary be separated into the harmonic-measure existence/support
theorem and the one-pole balayage identity without changing the theorem-facing
interface?

## Attempt

The source was split into two indexed contracts:

1. `PT2HarmonicMeasure.Source pt3 kernel pt1` supplies the total harmonic
   measure map, probability, and support on
   `frontier (greenDomain K)` under compactness, capacity one, and exteriority;
   the PT1 domain identity identifies this with the outer boundary of the
   filled hull.
2. `PT2Balayage.Source pt3 kernel pt1 harmonic` supplies the named
   `QEPotentialWitness` for that exact harmonic measure on the whole filled
   hull, with the project sign convention.

`PT2Adapter.lean.draft` consumes both contracts and transfers outer-boundary
support to `K` by rewriting `frontier (greenDomain K)` as the filled-hull
frontier and applying the selected PT1 frontier theorem. It does not introduce
another exceptional set or a second harmonic-measure object.

## Checks

The materialized source modules, both `.lean.draft` files, and the adapter all
passed monitored foreground Lean checks on 2026-07-14. No `axiom`, `sorry`, or
`admit` was added.

## Remaining source obligations

The split is structural, not a proof of the classical inputs. The source must
still establish the exterior harmonic measure, its mass/support properties,
the whole-filled-hull q.e. balayage identity, matching exceptional-set
integrability, and the source/project polarity conversion. These remain
attributed potential-theory obligations in the PT2 ledger.

## Promotion decision

Promote the module map and field ownership to the PT2 README and field-usage
audit. Keep this investigation `in-progress` until the Saff source hypotheses
and the extended-real potential conversion are formally matched or proved.
