# A1 atom: construction convergence and entirety

## Status

`source-required`

## Precise blocker

The next non-wrapper node in the A1 proof tree is to prove that the
Nazarov--Polterovich--Sodin separator construction converges locally uniformly
on every compact subset of `ℂ`, and hence defines an entire function. The
repository records the construction's provenance and target contract, but does
not contain the construction formula together with coefficient or term bounds
that would establish compact-uniform convergence, nor a formally verified
import of that result.

Consequently, no local Lean proof can be written from the current hypotheses
without introducing an unsupported source theorem or an interface. The next
advance requires the exact NPS formula and verified convergence estimates.

## Source records

- [`A1 separator proof tree`](A1-separator-entire-function-proof-tree.md)
- [`A1 separator atom`](A1-separator-entire-function.md)
- [`ENT source normalisation`](../source-normalization.md)
- [`source theorem ledger`](../../source-theorem-ledger.md)

## Verification

No Lean check was run: this node is source-required and has no proof file.
