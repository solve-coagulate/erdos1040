---
id: "A1-construction-convergence-blocker"
package: "ENT"
kind: "structural"
status: "needs-check"
depends_on: ["A1-nps-cauchy-formula-domain", "A1-nps-kernel-diagonal-interpretation", "A1-nps-entirety-assembly", "A1-nps-real-axis-symmetry", "A1-nps-strip-bound-translation"]
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "needs-check", "date": "2026-07-15", "observation": "linked five recovered NPS/KLR source-decomposition children"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-nps-cauchy-formula-domain.md|A1-nps-cauchy-formula-domain]]
- [[dependency-proofs/ENT/atoms/A1-nps-kernel-diagonal-interpretation.md|A1-nps-kernel-diagonal-interpretation]]
- [[dependency-proofs/ENT/atoms/A1-nps-entirety-assembly.md|A1-nps-entirety-assembly]]
- [[dependency-proofs/ENT/atoms/A1-nps-real-axis-symmetry.md|A1-nps-real-axis-symmetry]]
- [[dependency-proofs/ENT/atoms/A1-nps-strip-bound-translation.md|A1-nps-strip-bound-translation]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 atom: construction convergence and entirety

## Status

`needs-check`

## Precise blocker

The exact NPS construction has now been recovered from Section 6.1, pp.
25--26 of the archived PDF and recorded in the A1 source dossier. It is not
yet a closed leaf: the source invokes the Cauchy-transform/`∂̄` identity and
the boundedness of the transform with “readily follows” estimates. Those
analytic facts must be split into local lemmas before a Lean proof can begin.

This is not permission to import the whole NPS result as an opaque theorem.
The next children are now durable source atoms: the conjugation-symmetric
cutoff (`A1-symmetric-cutoff-source`), the layer majorant
(`A1-layer-majorant-source`), the normalized Cauchy-transform `∂̄` identity
(`A1-cauchy-transform-dbar-source`), uniform boundedness of `u`
(`A1-cauchy-transform-bounded-source`), and their assembly into entirety and
the NPS estimates (`A1-entirety-and-source-estimates`). The boundedness branch
is further split into the test-function fundamental solution
(`A1-cauchy-fundamental-solution-test-function`), near-diagonal estimate
(`A1-cauchy-near-diagonal-estimate`), and far-field estimate
(`A1-cauchy-far-field-estimate`). The real-axis branch now has an explicit
conjugation-symmetry atom (`A1-cauchy-transform-conjugation-symmetry`). The
source formula is a finite-area integral, not a series, so “local uniform
convergence of a series” is not the correct first leaf.

The current decomposition also records the exact formula/domain, diagonal
convention, entirety assembly, real-axis symmetry, and strip-bound translation
as separate source children. These remain source obligations rather than Lean
claims.

## Source records

- [`A1 separator proof tree`](A1-separator-entire-function-proof-tree.md)
- [`A1 separator atom`](A1-separator-entire-function.md)
- [`ENT source normalisation`](../source-normalization.md)
- [`source theorem ledger`](../../source-theorem-ledger.md)
- [`A1 source dossier and recursive audit`](../investigations/2026-07-15-source-proof-tree.md)

## Verification

No Lean check was run: this node is a source-recovery/decomposition task and
has no proof file yet.
