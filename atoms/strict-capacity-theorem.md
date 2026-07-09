# Strictly Supercritical Capacity Theorem

## Status

needs-check

## Statement

Let `K` be a compact subset of `C` with `cap(K)>1`. Then

`mu(K)=0`.

Equivalently, unit-lemniscate areas of monic polynomials with all zeros in
`K` can be made arbitrarily small.

## Source

- S. Ghosh and K. Ramachandran, *A note on the Erdős minimal area problem*,
  arXiv:2604.03036v2 (2026); recorded in
  [`index/bibliography.md`](../index/bibliography.md).
- The long raw note cites this result as the known `cap(K)>1` case.

## Dependencies

- logarithmic capacity
- the cited paper's construction

## Notes

This is a literature-supported boundary case, not a component of a proof at
capacity exactly one.  It must not be used with an outer approximation of a
capacity-one set: pushing roots from a thickening back to `K` is separately
recorded as failed in
[`failed-approaches/outer-approximation.md`](../failed-approaches/outer-approximation.md).

## Investigation

- [`investigations/2026-07-10-smooth-domain-literature-audit.md`](../investigations/2026-07-10-smooth-domain-literature-audit.md)
