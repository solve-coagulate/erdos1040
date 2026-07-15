---
id: "A3-addition-singular-locus"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
source: "Ransford §§2.5–2.6 addition convention; repository dependency-proofs/PT3/implementation-proof-draft.md (exact theorem number pending)"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionSingularLocus.lean"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "decomposed the endpoint-arithmetic branch of finite-union closure"}, {"status": "proven", "date": "2026-07-15", "observation": "proved the two endpoint cases and their finite-union singular-locus inclusion under explicit no-top hypotheses"}]
---
# A3 child: addition preserves the singular-locus inclusion

## Statement

Let `u v : ℂ → EReal` never take `+∞`. If `u w = ⊥`, then
`u w + v w = ⊥`; symmetrically, if `v w = ⊥`, then
`u w + v w = ⊥`. Therefore

```text
{w | u w = ⊥} ∪ {w | v w = ⊥}
  ⊆ {w | u w + v w = ⊥}.
```

## Recovered proof step

The no-`+∞` hypotheses rule out the indeterminate endpoint expression
`⊥ + ⊤`. Extended-real addition therefore reduces to `⊥` whenever either
summand is `⊥`. Applying this pointwise to the two membership cases gives the
set inclusion used by the finite-union witness.

This child proves only the witness-set inclusion. It does not prove that the
sum is subharmonic or that it is nontrivial at a common finite point.

## Dependencies

- `EReal` endpoint addition lemmas, especially the no-`+∞` side condition;
- `SubharmonicOn.noTop` from `PT3SubharmonicCore`;
- `A3-subharmonic-addition` for the parent theorem.

## Source correspondence

Ransford §§2.5–2.6 addition convention and the repository
`PT3/implementation-proof-draft.md`; exact theorem number remains pending.

## Status

`proven` for the endpoint-arithmetic child. The parent A3 addition theorem
remains `source-required`: this atom does not prove subharmonicity or
nontriviality.

## Lean verification

Verified with:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionSingularLocus.lean`
