---
id: "A3-common-finite-intersection-lean"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3CommonFiniteIntersection.lean"
source: "Mathlib MeasureTheory.Measure.Restrict.exists_mem_of_measure_ne_zero_of_ae"
history: [{"status": "proven", "date": "2026-07-15", "observation": "packaged the restricted-measure conull intersection used by A3 addition"}]
---
# A3 child: restricted-measure conull intersection

## Statement

For a set of nonzero measure, two almost-everywhere predicates on its
restricted measure have a common point in the set satisfying both predicates.

## Human proof

The conjunction of two restricted-measure almost-everywhere statements is
again almost everywhere. Mathlib's `exists_mem_of_measure_ne_zero_of_ae`
extracts a point of the positive-measure set satisfying that conjunction.

## Dependencies

- `Measure.exists_mem_of_measure_ne_zero_of_ae`;
- the A3 source application supplies the positive-measure disk and the two
  finite-a.e. predicates.

## Verification

Checked with:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3CommonFiniteIntersection.lean`
