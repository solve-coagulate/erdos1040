# Boundary Single-Layer Uniqueness

## Status

superseded

## Question

Let `H=closure(Omega)` be a filled compact set of capacity one, let
`B=partial H`, and let `omega` be its equilibrium measure. Must every finite
real signed measure `sigma` supported on `B` satisfying

`U^sigma=0 on Omega`

be a real multiple of `omega`?

## Source

- Isolated from the attempted rough-boundary extension of the smooth proof;
  see
  [`investigations/2026-07-10-zero-area-boundary-extension.md`](../investigations/2026-07-10-zero-area-boundary-extension.md).

## Notes

This holds in the smooth setting used by Lemma 12 of
Krishnapur--Lundberg--Ramachandran (2025), where the relevant potentials are
continuous and the maximum principle transfers equality from the boundary to
both complementary sides.

For an arbitrary signed boundary measure, zero potential in the interior does
not by itself visibly control exterior boundary limits. A proof of this
property would give the boundary-potential approximation required by
[`atoms/boundary-balayage-approximation.md`](../atoms/boundary-balayage-approximation.md)
and, together with zero boundary area and full equilibrium support, would
prove the capacity-one theorem in that class.

The property is proved for finite-energy signed measures when `Omega` is
non-thin at quasi-every boundary point; see
[`atoms/finite-energy-boundary-single-layer-uniqueness.md`](../atoms/finite-energy-boundary-single-layer-uniqueness.md).

A further sufficient route is fine accessibility: if `Omega` is non-thin at
quasi-every boundary point, fine continuity of logarithmic potentials transfers
the identity `U^sigma=0` from `Omega` to the boundary outside a polar set; the
exterior q.e. maximum principle would then prove uniqueness. What is not
settled here is whether this non-thinness condition is automatic for arbitrary
filled hulls, or whether an inward-thin nonpolar boundary set can support a
nontrivial boundary charge (possibly of infinite energy).

This question is no longer needed for the main theorem: exterior-circle
balayage realizes the needed separator without approximating it by rough
boundary charges; see
[`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
