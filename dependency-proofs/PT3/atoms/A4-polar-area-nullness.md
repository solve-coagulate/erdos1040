# A4 atom: polar sets have zero planar area

## Status

`assembly`

The recursive decomposition is recorded in the
[depth-first proof tree](A4-polar-area-nullness-proof-tree.md).

This is a local human proof, conditional only on A3 local finite-a.e.
integrability.

## Human proof atom

Let `S` be contained in the `-∞` locus of a nontrivial subharmonic witness
`u`. On each compact closed disk, A3 gives `u ≠ -∞` almost everywhere, so the
intersection of `S` with that disk has zero area. The closed disks of radius
`n+1` cover `ℂ`; countable-union nullness gives area `S = 0`.

## Dependencies

- A3 local extended-real integrability;
- restriction-measure monotonicity;
- compact closed-disk exhaustion and countable-union nullness.

## Acceptance test

The local disk-exhaustion proof may be formalized once A3 is available. It
must not be promoted to an unconditional PT3 theorem while A3 is a source
contract.
