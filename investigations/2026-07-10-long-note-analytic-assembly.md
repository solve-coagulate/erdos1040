# Long-Note Analytic Assembly

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Assuming a compact set with no absolutely continuous logarithmic obstruction, can the long note's potential-theoretic and discretization steps produce monic polynomials with arbitrarily small unit lemniscates?

## Read First

- [`atoms/obstruction-implies-representation.md`](../atoms/obstruction-implies-representation.md)
- [`atoms/l1-cone-separation.md`](../atoms/l1-cone-separation.md)
- [`atoms/exterior-buffer.md`](../atoms/exterior-buffer.md)
- [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md)
- [`atoms/area-transfer.md`](../atoms/area-transfer.md)

## Assumptions and Conventions

- `cap(K)=1`, `H` is the filled hull, `omega` is the equilibrium measure, and `U^sigma(z)=int log|z-a| d sigma(a)`.
- The historical assembly also assumes the now-failed corridor deletion premise. This record preserves the analytic chain only; it does not reactivate that premise.

## Attempt

1. **Obstruction bridge.** For a probability measure `lambda` with `U^lambda<=0` quasi-everywhere on `K`, use the formal Fubini identity `int_K U^lambda d omega=int_H U^omega d lambda`. The source proposes that zero exterior boundary data then gives equality of exterior potentials, Cauchy transforms, and polynomial moments. It recommends restricting to absolutely continuous `lambda` to avoid polar mass.
2. **`L^1` separation.** In `L^1(L,dA)`, let `C` be the cone of logarithmic potentials of positive measures on `K` and `N` the nonpositive cone. If `1` is outside the closure of `C+N`, separate by `g in L^infinity`. The source argument derives `g>=0`, normalizes `g dA`, and obtains an absolutely continuous obstruction, contradicting the premise. Approximation of `1` by `U^nu+n` then gives small area for `{U^nu<=1/2}`.
3. **Exterior buffer.** Add `B omega` to `nu`. The source uses positivity of `U^omega` outside `H`, a small Green collar, and control of the negative part of `U^nu` to obtain positivity outside a small exceptional exterior set.
4. **Discretization.** Approximate a finite positive measure by scaled counting measures on `K`, using continuity of `a -> log|.-a|` into local `L^1`. Transfer area control by the sublevel inclusion and Chebyshev's inequality.
5. **Assembly.** The source combines the interior, exterior, and deleted-area exceptional sets, then uses normalized root-counting potentials to build monic polynomials.

## Checks and Counterexamples

- The source itself flags polar-set handling, `L^1` cone closure and sign conventions, boundary regularity in the exterior buffer, root-counting continuity, and scaling from normalized to unnormalized potentials.
- The common-core deletion needed to supply the no-obstruction premise has failed independently. The later chain remains useful only through a different source of positive potential or obstruction deletion.

## Result

tentative argument

This is a preserved source proof skeleton, not a validated proof. Its reusable pieces are recorded separately so a reviewer can validate or reject each one without reopening the raw note.

## Promotion Decision

- Atoms retained: obstruction bridge, `L^1` cone separation, exterior buffer, root-counting approximation, area transfer, and normalization issue.
- Superseded assembly: [`atoms/conditional-capacity-one-theorem.md`](../atoms/conditional-capacity-one-theorem.md)
- Surviving reduction: [`atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)
- Exact blocker: establish a valid source of positive potential or no-obstruction set independently of the failed common-core route.
