---
id: "A1-separator-entire-function"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-construction-convergence-blocker", "A1-nps-cauchy-formula-domain", "A1-nps-kernel-diagonal-interpretation", "A1-nps-entirety-assembly", "A1-nps-real-axis-symmetry", "A1-nps-strip-bound-translation"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "refined A1 into exact formula, diagonal, entirety, symmetry, and strip-bound source children"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-construction-convergence-blocker.md|A1-construction-convergence-blocker]]
- [[dependency-proofs/ENT/atoms/A1-nps-cauchy-formula-domain.md|A1-nps-cauchy-formula-domain]]
- [[dependency-proofs/ENT/atoms/A1-nps-kernel-diagonal-interpretation.md|A1-nps-kernel-diagonal-interpretation]]
- [[dependency-proofs/ENT/atoms/A1-nps-entirety-assembly.md|A1-nps-entirety-assembly]]
- [[dependency-proofs/ENT/atoms/A1-nps-real-axis-symmetry.md|A1-nps-real-axis-symmetry]]
- [[dependency-proofs/ENT/atoms/A1-nps-strip-bound-translation.md|A1-nps-strip-bound-translation]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 atom: separator entire-function construction

## Status

`source-needed-for-decomposition`

This is the remaining genuine ENT source obligation. The repository has
matched the KLR contract to its NPS provenance, but has not proved or
formally imported the construction.

The recursive decomposition is recorded in the
[depth-first proof tree](A1-separator-entire-function-proof-tree.md).

## Statement

There exist an entire function `E : ℂ → ℂ` and a constant `c₁ ≥ 0` such that:

1. `Im(E(x)) = 0` for every real `x`;
2. `‖E(z)‖ ≤ c₁` whenever `Re(z) > 0` and `|Im(z)| ≥ π/2`;
3. `E(x) / exp(exp(x)) → 1` as real `x → +∞`.

The current theorem uses only these three clauses. Taylor-coefficient bounds
from the source belong to a separate quantitative approximation argument and
must not be added to the interface unless a later proof actually needs them.

## Human source decomposition

The exact normalized statement is reported immediately before equation (7) in
Krishnapur–Lundberg–Ramachandran, which attributes the construction to
Nazarov–Polterovich–Sodin, Section 6. The local source audit records the
distinction: NPS supplies the construction/estimates, while KLR supplies the
contract as used here. The clauses should be checked separately for whether
they are direct source conclusions or require a translation of variables,
strip, or asymptotic notation.

No elementary proof of the construction is currently available in the
repository. If it is formalized, the next human atoms are the NPS construction
formula, convergence/entirety of its series, real-axis symmetry, strip bound,
and real-axis asymptotic. Until those are supplied, A1 remains one attributed
external leaf rather than an adapter to be reshaped.

## Source records

- KLR exact contract: `dependency-proofs/ENT/source-normalization.md`;
- NPS construction and recursive source dossier:
  [`../investigations/2026-07-15-source-proof-tree.md`](../investigations/2026-07-15-source-proof-tree.md);
- curated bibliography and provenance:
  [`../../../index/source-bibliography.md`](../../../index/source-bibliography.md).

## Acceptance test

Prove the construction bottom-up from the recovered NPS formula. A source
reference, an opaque formal import, or a compiled `KLRSource` record alone is
not acceptance evidence.
