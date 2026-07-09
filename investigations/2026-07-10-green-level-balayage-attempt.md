# Green-Level Balayage Attempt

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Can capacity-greater-than-one constructions on outer Green level sets be swept back to `K` while retaining a potential positive on almost all of the filled hull?

## Read First

- [`strategies/green-level-strategy.md`](../strategies/green-level-strategy.md)
- [`atoms/green-level-set-capacity.md`](../atoms/green-level-set-capacity.md)
- [`atoms/balayage-potential-identity.md`](../atoms/balayage-potential-identity.md)
- [`atoms/green-level-root-sweeping-estimate.md`](../atoms/green-level-root-sweeping-estimate.md)
- [`open-questions/green-level-balayage-lemma.md`](../open-questions/green-level-balayage-lemma.md)

## Assumptions and Conventions

- `K` is compact with `cap(K)=1`, `H` is its filled hull, and `g` is the exterior Green function in the source normalization.
- The review PDF leaves the exact sweep target (`K` or `H`) and the precise Green-collar support convention unresolved. They must not be silently fixed by this historical record.

## Attempt

1. Form `H_t={z:g(z)<=t}` for `t>0`; the source proposes `cap(H_t)=e^t>1`.
2. Use the known capacity-greater-than-one result to seek polynomials with roots `a_1,...,a_n` in `H_t` and small capacity-threshold sublevel area.
3. Sweep each `delta_{a_j}` to a measure `beta_{a_j}` on the chosen target. The source proposes, quasi-everywhere on `H`, `U^{beta_a}(z)=log|z-a|-g(a)`.
4. With `P(z)=prod_j(z-a_j)` and `beta=sum_j beta_{a_j}`, infer `U^beta(z)=log|P(z)|-sum_j g(a_j)>=log|P(z)|-nt`.
5. If the threshold set `{z in H:log|P(z)|<=nt}` has small area, conclude that `U^beta` is positive on almost all of `H`; then add equilibrium measure if needed and discretize onto roots in `K`.

## Checks and Counterexamples

- The review note explicitly leaves open the Green-level regularization lemma that produces the required measure or polynomial.
- The source does not fix the sweep target, exact support of the pre-sweep measure, or all normalization conventions. These are the immediate proof obligations, not omissions to be filled by assumption.

## Result

conjecture

This is the review note's most promising alternative route. It is preserved as a conditional construction, with the missing regularization lemma isolated rather than hidden in the strategy.

## Promotion Decision

- Atoms created: Green-level capacity scaling, balayage potential identity, and root-sweeping estimate.
- Open question updated: [`open-questions/green-level-balayage-lemma.md`](../open-questions/green-level-balayage-lemma.md)
- Strategy updated: [`strategies/green-level-strategy.md`](../strategies/green-level-strategy.md)
- Exact blocker: prove or disprove a regularization lemma with fixed support, sweep, and area-control conventions.
