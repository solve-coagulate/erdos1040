---
id: "A3-logarithmic-witness-endpoints"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
source: "Ransford §§2.5–2.6 logarithmic example; repository PT3SubharmonicCore.lean (exact source theorem number pending)"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LogWitnessEndpoints.lean"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "recovered the local endpoint and singular-locus branch of the logarithmic witness"}, {"status": "proven", "date": "2026-07-15", "observation": "packaged the three endpoint/locus facts as a standalone Lean atom and checked it with the canonical narrow wrapper"}]
---
# A3 child: endpoint and locus facts for the logarithmic witness

## Statement

For
`logNormE a z = if z = a then ⊥ else (Real.log ‖z - a‖ : EReal)`, one has

```text
logNormE a z = ⊥ ↔ z = a,
logNormE a z ≠ ⊤,
logNormE a (a + 1) ≠ ⊥.
```

Consequently its `⊥`-locus is exactly the singleton `{a}`, and it is not
identically `-∞`.

## Recovered proof step

At `z = a`, the defining branch gives `⊥`. At `z ≠ a`, the norm difference is
strictly positive and finite, so its real logarithm coerces to a finite
`EReal`; hence neither endpoint occurs. At `a + 1`, the difference has norm
one and the value is the finite logarithm of one. The singleton inclusion is
then just rewriting membership in `{a}`.

## Dependencies

- `PT3SubharmonicCore.logNormE`;
- the norm-zero characterization in `ℂ`;
- positivity and finiteness of `Real.log ‖z-a‖` away from the pole;
- the elementary identity `‖(a + 1) - a‖ = 1`.

## Source correspondence

Ransford §§2.5–2.6 logarithmic example and the local definition in
`PT3SubharmonicCore.lean`; exact source theorem number remains pending.

## Status

`proven` for this local endpoint/locus child. The parent singleton witness
remains `source-required` because logarithmic-kernel subharmonicity has not
been proved or imported.

## Lean verification

The standalone wrapper atom imports the checked PT3 core and exposes the three
facts above under stable A3 names. Verified with:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LogWitnessEndpoints.lean`
