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
The next children are: construction of a conjugation-symmetric cutoff; decay
and absolute integrability of the layer integral; the Cauchy-transform
`∂̄` identity; boundedness of `u`; and the resulting entirety, strip estimate,
and real-axis asymptotic. The source formula is a finite-area integral, not a
series, so “local uniform convergence of a series” is not the correct first
leaf.

## Source records

- [`A1 separator proof tree`](A1-separator-entire-function-proof-tree.md)
- [`A1 separator atom`](A1-separator-entire-function.md)
- [`ENT source normalisation`](../source-normalization.md)
- [`source theorem ledger`](../../source-theorem-ledger.md)
- [`A1 source dossier and recursive audit`](../investigations/2026-07-15-source-proof-tree.md)

## Verification

No Lean check was run: this node is a source-recovery/decomposition task and
has no proof file yet.
