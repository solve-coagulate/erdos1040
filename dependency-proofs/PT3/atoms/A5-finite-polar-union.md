# A5 atom: finite unions of polar sets

## Status

`assembly`

The recursive decomposition is recorded in the
[depth-first proof tree](A5-finite-polar-union-proof-tree.md).

This is a local consequence of A3, not a second external interface.

## Human proof atom

Choose nontrivial subharmonic witnesses for `S` and `T`. By A3 local
finite-a.e. integrability, there is a point where both witnesses are finite.
A3 addition makes their sum a nontrivial subharmonic witness. At a point of
`S`, the first summand is `-∞` and the second is not `+∞`, so the sum is
`-∞`; similarly for `T`. Hence `S ∪ T` is polar. Induction gives finite
unions; no countable-union polarity is claimed.

## Dependencies

- A3 local finite-a.e. integrability;
- A3 subharmonic addition;
- `EReal` endpoint arithmetic.

## Acceptance test

Derive the finite-family theorem from the binary theorem and remove the legacy
duplicate PT2 field once the shared PT3 package is complete.
