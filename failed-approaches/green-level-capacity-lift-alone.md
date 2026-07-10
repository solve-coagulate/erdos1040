# Green-Level Capacity Lift Alone

## Status

failed

## What was tried

Apply the known `cap>1` theorem to the outer Green level `L_t`, then sweep
the resulting roots to `K`.

## Why it fails

If `a_1,...,a_n in L_t`, then their harmonic-measure/identity sweep `beta`
satisfies

`U^beta(z)>=log|P(z)|-nt`

on the original filled hull `H` quasi-everywhere.  (Equality holds when the
roots lie in the genuine exterior level.) Positivity requires small area for
`{|P|<=e^(nt)}`, whereas the strict-capacity theorem only asserts small area
for `{|P|<=1}`.

This is a real threshold gap, not a normalization detail.  For the unit disk
and `L_t={|z|=R}`, the monic polynomials `P_n=z^n-R^n` have unit-lemniscate
area tending to zero.  Yet after sweeping their roots to the unit circle,

`U^beta_n(z)=log|1-(z/R)^n|`,

and the set in the unit disk where this is nonpositive has area tending to
`pi/2`.

## Use Going Forward

Do not infer the needed Green-level positivity from capacity scaling plus the
strict-capacity theorem alone.  A successful Green-level route must prove an
additional large-threshold/non-equilibrium regularization estimate.

## Source Record

- Independent calculation in
  [`investigations/2026-07-10-green-level-threshold-audit.md`](../investigations/2026-07-10-green-level-threshold-audit.md).
