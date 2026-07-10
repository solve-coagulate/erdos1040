# Green-Level Strategy

## Status

tentative

## Idea

Try to replace the broken common-core route with a Green-function or balayage-based construction:

1. Form the outer level boundary `L_t=partial(H union {g<=t})`, whose filled
   hull has capacity `e^t>1`.
2. Choose roots on `L_t`; harmonic-measure sweeping lands on `partial H`,
   while the polar exceptional boundary portion is already in `K` and is left
   fixed.
3. Sweep the roots to `K`; this loses exactly `nt` in the logarithmic
   potential of a degree-`n` polynomial.
4. Prove the resulting large-threshold estimate
   `area({z in H:|P(z)|<=e^(nt)})` is arbitrarily small.
5. Apply the positive-potential conditional reduction and discretize onto roots in `K`.

## Why it is attractive

- It keeps the focus on potential theory instead of hull geometry.
- It aligns with the surviving remarks in the review note.
- It may connect directly to the known `cap(K) > 1` results via outer level sets.

## Current blockers

- The required large-threshold regularization lemma is not proved.
- The strict-capacity theorem controls only the unit threshold; the disk shows
  this is insufficient after sweeping.
- The final discretization must remain compatible with monic root counting.

## Dependencies

- `atoms/green-level-set-capacity.md`
- `atoms/balayage-potential-identity.md`
- `atoms/green-level-root-sweeping-estimate.md`
- `open-questions/green-level-balayage-lemma.md`
- `atoms/potential-positivity-implies-mu-zero.md`

## Validated Conventions

The level boundary/sweep identity is now proved in the listed atoms.  The
direct capacity-lift shortcut is explicitly ruled out in
[`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md).
