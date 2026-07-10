# Faber-Separator Transfer Audit

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Can the boundary-zero Faber-separator construction for the unit circle be
transferred to an arbitrary compact capacity-one set?

## Read First

- [`atoms/disk-circle-sharp-rate-theorem.md`](../atoms/disk-circle-sharp-rate-theorem.md)
- [`atoms/smooth-capacity-one-theorem.md`](../atoms/smooth-capacity-one-theorem.md)
- [`open-questions/smooth-to-arbitrary-extension.md`](../open-questions/smooth-to-arbitrary-extension.md)
- [`atoms/equilibrium-density-separator-implies-mu-zero.md`](../atoms/equilibrium-density-separator-implies-mu-zero.md)

## Assumptions and Conventions

- `omega` is the equilibrium measure of a compact `K` with `cap(K)=1`.
- A bounded equilibrium-density separator is a real `s in L^infinity(omega)`
  for which `U^(s omega)` is positive outside an arbitrarily small area set in
  the filled hull.

## Attempt

1. Pendyala's disk proof constructs a thin keyhole and a Faber-polynomial
   separator `H_delta` positive away from it. Fourier identities for the
   circle logarithmic kernel turn this separator into the potential of a
   bounded trigonometric density `s_delta` relative to Haar measure.
2. The perturbed density `1+alpha s_delta` is positive, and analytic
   equal-weight quantization preserves its potential with exponentially small
   error. This is exactly a bounded equilibrium-density separator for the
   disk, since Haar measure is its equilibrium measure.
3. The smooth-domain proof has the same abstract form. Its boundary-potential
   approximation produces a signed arclength density, and the positive lower
   bound for the equilibrium density relative to arclength lets one dominate
   it by a multiple of `omega`. Hence it also yields bounded
   equilibrium-density separators.
4. The general implication is now isolated in
   [`atoms/equilibrium-density-separator-implies-mu-zero.md`](../atoms/equilibrium-density-separator-implies-mu-zero.md).
   It would finish the main theorem without a new discretization argument.
5. A direct transfer of Pendyala's proof is not justified for arbitrary `K`.
   Its key kernel identity uses the analytic circle parameter and reflection
   `z -> 1/conjugate(z)`; its quantization estimates use a holomorphic strip
   extension of that parameter. An exterior Riemann map of an arbitrary
   filled compact need not have a usable boundary parametrization, and exterior
   equilibrium measure can be singular relative to harmonic measures from the
   interior. The smooth proof's boundary-density and Poisson-control steps
   fail at exactly this point.

## Checks and Counterexamples

- Faber polynomials exist for many exterior domains, but that fact alone does
  not supply a boundary density whose *interior* logarithmic potential equals
  a separator. The circle Fourier identity is an additional ingredient.
- The unit-disk construction confirms the separator condition is non-vacuous;
  it does not demonstrate invariance under arbitrary conformal boundary maps.
- No claim is made that failure of the circle parametrization disproves the
  general theorem. It identifies the missing transfer theorem.

## Result

observation

The common core of the sharp disk proof and the `C^2` proof is a bounded
equilibrium-density separator. Establishing that separator for arbitrary
compacta is a sharpened form of the positive-potential problem. The Faber
construction alone does not establish it outside settings with sufficiently
controlled boundary parametrization.

## Promotion Decision

- Atom created: [`atoms/equilibrium-density-separator-implies-mu-zero.md`](../atoms/equilibrium-density-separator-implies-mu-zero.md).
- Open question refined: the arbitrary-boundary bounded-density separator.
- Exact blocker: construct or rule out the required boundary density when the
  exterior equilibrium measure and interior boundary geometry are singular.
