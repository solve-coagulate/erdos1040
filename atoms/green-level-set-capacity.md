# Green-Level Set Capacity Scaling

## Status

needs-check

## Statement

Let `H` be a filled compact set with `cap(H)=1`, and let `g` be the Green function of the unbounded component of `C \ H` with pole at infinity, using the source note's logarithmic normalization. For `t > 0`, set

`H_t = {z : g(z) <= t}`.

The review route uses the identity `cap(H_t)=e^t`, so every positive level set has capacity greater than one.

## Source

- Source: review note PDF, Green-level route (see `index/source-bibliography.md`)

## Dependencies

- Green functions with pole at infinity
- logarithmic-capacity normalization

## Notes

This is the entry point for importing the known capacity-greater-than-one result. Verify the precise definition of `H_t`, including regularity and filling conventions, before using the identity.
