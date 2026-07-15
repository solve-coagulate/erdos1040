---
id: "strict-capacity-theorem"
package: "core"
kind: "research"
status: "needs-check"
depends_on: []
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Strictly Supercritical Capacity Theorem

## Status

needs-check

## Evidence type

`source-required`: the cited supercritical result has not been independently
imported or formalized in this repository.

## Statement

Let `K` be a compact subset of `C` with `cap(K)>1`. Then

`mu(K)=0`. More quantitatively, for every fixed `t>1` there is `rho(t)>0`
such that `cap(K)>=t` implies the degree-`n` minimum area is at most
`exp(-rho(t)n)` for all sufficiently large `n`.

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
capacity exactly one. The cited source explicitly says that the general
capacity-one case remains open, while noting the separate `C^2` result. This
also resolves the misleading broad wording in the 2025 paper's abstract; see
[`atoms/literature-status-capacity-one.md`](literature-status-capacity-one.md).
It
must not be used with an outer approximation of a capacity-one set: pushing
roots from a thickening back to `K` is separately recorded as failed in
[`failed-approaches/outer-approximation.md`](../failed-approaches/outer-approximation.md).

## Investigation

- [`investigations/2026-07-10-smooth-domain-literature-audit.md`](../investigations/2026-07-10-smooth-domain-literature-audit.md)
