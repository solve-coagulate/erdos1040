---
id: "A3-logarithmic-witness-locus"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-logarithmic-witness-endpoints"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogWitnessLocus.lean"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved that the canonical logarithmic witness bottom locus is the singleton pole"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: logarithmic witness bottom locus

## Statement

For every `a : ℂ`, the set `{z | logNormE a z = ⊥}` equals the singleton
`{a}`.

## Proof

Apply the endpoint characterization `logNormE a z = ⊥ ↔ z = a` pointwise and
extensionality of sets.

## Dependencies

- `A3-logarithmic-witness-endpoints`;
- the canonical `logNormE` definition in the PT3 core.

## Status

`proven` as a local locus identity. Singleton polarity still depends on the
unresolved classical subharmonicity theorem for `logNormE`.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogWitnessLocus.lean`
