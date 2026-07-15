---
id: "disk-circle-sharp-rate-theorem"
package: "core"
kind: "research"
status: "needs-check"
depends_on: []
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Sharp Disk/Circle Rate Theorem

## Status

needs-check

## Evidence type

`source-required`: the paper citation is provenance; the exact theorem and
its hypotheses have not been independently checked or imported.

## Statement

There are absolute constants `c,C>0` such that, for all sufficiently large
degrees `n`,

`c/log n <= kappa_n(closed(D),1) <= kappa_n(T,1) <= C/log n`.

Here `T=partial D`, and `kappa_n(K,1)` is the least area of a unit lemniscate
of a monic degree-`n` polynomial whose zeros lie in `K`.

In particular, the boundary-zero and closed-disk critical problems have the
same sharp order `1/log n`.

## Source

- V. S. Pendyala, *Sharp order in Erdős's minimum-area problem for polynomial
  lemniscates*, arXiv:2606.17097 (2026), Theorem 1.1 and Proposition 4.1;
  recorded in [`index/bibliography.md`](../index/bibliography.md).

## Dependencies

- bounded-rotation Faber polynomial estimates on a tailored analytic keyhole
- a boundary density perturbation of Haar measure
- analytic equal-weight midpoint quantization
- the lower bound of Krishnapur--Lundberg--Ramachandran (2025)

## Notes

The upper-bound construction places all roots exactly on `T`. It constructs a
thin keyhole set, a Faber-polynomial separator that is positive away from the
keyhole, and a small signed perturbation of Haar measure whose potential has
that sign pattern. An analytic quantization then replaces the density by
equal-weight roots with exponentially small error.

This is a sharp solution for the disk/circle model, not for arbitrary compact
unit-capacity sets. The construction uses the circle's analytic boundary
coordinate and Fourier logarithmic-kernel identities. Whether an analogue
survives for an arbitrary exterior harmonic-measure parametrization is a
separate open question; see
[`investigations/2026-07-10-faber-separator-transfer-audit.md`](../investigations/2026-07-10-faber-separator-transfer-audit.md).
