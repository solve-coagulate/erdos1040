---
id: "universal-harmonic-polynomial-separator"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Universal Harmonic-Polynomial Separator

## Status

proven

## Evidence type

`conditional-human-assembly`: the ENT source is only one dependency; angular
averaging, strip-area geometry, Taylor approximation, and centering remain
separate leaves. Its depth-first proof tree is
[`universal-separator-proof-tree.md`](../dependency-proofs/local-analytic/universal-separator-proof-tree.md).

## Statement

Let `H` be a bounded compact set and let `omega` be any probability measure on
`H`. For every `epsilon>0`, there are a complex polynomial `P` with no
constant term and a number `t>0` such that

`area({z in H:Re P(z)-integral Re P d omega<=t})<epsilon`.

## Source

- Derived from the entire-function separator used in the proof of Theorem 6
  of Krishnapur--Lundberg--Ramachandran, arXiv:2503.18270 (2025), pp. 13--14;
  see [`investigations/2026-07-10-external-circle-sweep.md`](../investigations/2026-07-10-external-circle-sweep.md).

## Dependencies

- the Nazarov--Polterovich--Sodin entire function used in the cited proof
- uniform approximation of an entire function by its Taylor polynomials on a
  fixed disk

## Notes

The cited paper states the required properties explicitly: `E` is real on the
real axis, `E(x)~exp(exp(x))` as `x->infinity`, and `|E(w)|<=c_1` when
`Re w>0` and `|Im w|>=pi/2`.  If `H subset D(0,A)`, choose
`0<c<1/(2A)`. Averaging

`Re E(R+cR z exp(i alpha))`

over `alpha` gives `E(R)`. Choose a direction whose `omega` average is at
least `E(R)`, subtract that average, and negate. The resulting entire harmonic
function has zero `omega` mean and is larger than `E(R)/2` off a strip of
width `O(1/R)`, hence off arbitrarily small area in `H`.

Uniformly approximate that entire function on a disk containing `H` by the
real part of a polynomial, then subtract its `omega` mean. Taking the
approximation error much smaller than `E(R)` preserves a positive threshold
outside the strip. Removing the polynomial's constant term does not change
the centered function.

More explicitly, if `H subset D(0,A)`, choose `cA<1/2`. For large `R`, the
argument `R+cR z exp(i alpha)` has positive real part on `H`. If the centered
separator is at most `E(R)/2`, the boundedness property of `E` forces

`|Im(z exp(i alpha))|<pi/(2cR)`.

The intersection of this strip with `D(0,A)` has area `O_A(1/R)`. A uniform
Taylor approximation with error less than `E(R)/8`, followed by centering
against `omega`, loses at most `E(R)/4`; thus it leaves a strictly positive
margin. This proves the statement from the cited entire-function lemma.
