# Green-Level Strategy

## Status

tentative

## Idea

Try to replace the broken common-core route with a Green-function or balayage-based construction:

1. Form outer Green level sets `H_t={g<=t}`, whose capacity is expected to be `e^t>1`.
2. Obtain useful root measures or polynomials on `H_t` from the capacity-greater-than-one theory.
3. Sweep those root measures back to `K`, controlling the potential loss by the level `t`.
4. Prove that the swept measure is positive on all but arbitrarily small area of `H`.
5. Apply the positive-potential conditional reduction and discretize onto roots in `K`.

## Why it is attractive

- It keeps the focus on potential theory instead of hull geometry.
- It aligns with the surviving remarks in the review note.
- It may connect directly to the known `cap(K) > 1` results via outer level sets.

## Current blockers

- The precise regularization lemma is not proved.
- The sweeping step must preserve the right sign, support, normalization, and area estimates.
- The final discretization must remain compatible with monic root counting.

## Dependencies

- `atoms/green-level-set-capacity.md`
- `atoms/balayage-potential-identity.md`
- `atoms/green-level-root-sweeping-estimate.md`
- `open-questions/green-level-balayage-lemma.md`
- `atoms/potential-positivity-implies-mu-zero.md`
