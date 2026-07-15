---
id: "polynomial-lemniscate-hull-theorem"
package: "core"
kind: "research"
status: "needs-check"
depends_on: []
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Polynomial-Lemniscate Filled Hull Theorem

## Status

needs-check

## Evidence type

`source-required composite`: the cited paper statements and composition have
not been independently checked against the exact project definitions.

## Statement

Let `q` be a monic polynomial of degree `d`, let

`H={z:|q(z)|<=1}`,

and let `K` be any compact set with `bK=H`. Then `cap(K)=1` and `mu(K)=0`.
More quantitatively, the sharp disk/circle constructions composed with `q`
give monic root polynomials on `K` whose unit-lemniscate areas tend to zero at
rate at most a constant times `(log n)^(-1/d)` along degrees divisible by `d`.


## Source

- M. Krishnapur, E. Lundberg, and K. Ramachandran, *On the area of polynomial
  lemniscates*, arXiv:2503.18270 (2025), Proposition 14; see
  [`index/bibliography.md`](../index/bibliography.md).
- V. S. Pendyala, *Sharp order in Erdős's minimum-area problem for polynomial
  lemniscates*, arXiv:2606.17097 (2026), for the improved circle input.

## Dependencies

- capacity formula for a monic polynomial lemniscate
- the disk/circle capacity-one construction
- Crane's polynomial-preimage area inequality

## Notes

Take monic disk polynomials `p_n` with zeros on the unit circle and unit
lemniscate area `O(1/log n)`. Then `f_n=p_n(q)` is monic, and every zero of
`f_n` belongs to

`q^(-1)(boundary(D))=partial H subset K`.

Moreover

`{ |f_n|<1 }=q^(-1)({|p_n|<1})`.

Crane's inequality bounds the area of this preimage by the `1/d` power of the
disk lemniscate area, giving the displayed rate. This is a
literature-supported partial result; the external theorem has not been
independently formalized in this repository.
