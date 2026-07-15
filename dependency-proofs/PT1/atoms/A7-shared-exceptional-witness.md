---
id: "A7-shared-exceptional-witness"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: ["A7-equilibrium-measure-existence", "A7-frostman-sign-normalization", "A10-source-finiteness", "A14-source-atomlessness", "A15-polar-convention"]
source: "Saff 2010, Theorem 1.12 q.e. statement; shared boundary requirements A10/A14/A15"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "isolated the requirement for one named exceptional set shared by q.e. equality, kernel finiteness, atomlessness, and polarity convention"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A7-equilibrium-measure-existence.md|A7-equilibrium-measure-existence]]
- [[dependency-proofs/PT1/atoms/A7-frostman-sign-normalization.md|A7-frostman-sign-normalization]]
- [[dependency-proofs/shared/atoms/A10-source-finiteness.md|A10-source-finiteness]]
- [[dependency-proofs/shared/atoms/A14-source-atomlessness.md|A14-source-atomlessness]]
- [[dependency-proofs/shared/atoms/A15-polar-convention.md|A15-polar-convention]]

<!-- atom-query:graph-dependencies:end -->



# A7 child: shared extended-real exceptional witness

## Statement

There is one named polar exceptional set `N_H` such that on `H \ N_H` the
extended-real Frostman identity holds, both canonical positive and negative
log-kernel integrals are finite, and the equilibrium measure is atomless at
the logarithmic singularities required for the real-kernel conversion.

## Source correspondence and proof obligation

Determine whether the source q.e. theorem itself supplies this common witness.
If it supplies only separate null/polar statements, prove their finite-union
combination while retaining the exact polarity convention. A totalized
`Real.log 0 = 0` formula is not an acceptable substitute for the
extended-real source potential.
