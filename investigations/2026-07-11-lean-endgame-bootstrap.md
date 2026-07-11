# Lean Endgame Bootstrap

## Status

in-progress

## Date

2026-07-11

## Primary Question

What is the smallest Lean theorem from the positivity-to-roots endgame that
can be proved without assuming any of PT1--PT3 or ENT?

## Read First

- [`atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)
- [`atoms/area-transfer.md`](../atoms/area-transfer.md)
- [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md)
- [`index/lean-formalization-map.md`](../index/lean-formalization-map.md)
- [`formalization/README.md`](../formalization/README.md)

## Assumptions and Conventions

- The initial module is independent of complex analysis and applies to real
  functions on an arbitrary measurable space.
- Its conclusion uses `ENNReal`-valued measures. No measurability or
  integrability hypothesis is needed for the set-theoretic decomposition.
- The later Chebyshev step will require those hypotheses explicitly; it is not
  smuggled into this bootstrap lemma.

## Attempt

1. For real functions `f` and `g`, threshold `a`, and margin `eta`, show
   that `{g <= a}` is contained in
   `{f <= a + eta} union {eta <= |f - g|}`.
2. Apply monotonicity and subadditivity of an arbitrary measure to obtain the
   corresponding measure bound.
3. Represent a finite family of roots by its counting measure and prove its
   test-function integration formula, retaining multiplicities.
4. Define its associated monic polynomial and prove its linear-factor
   evaluation formula.
5. Place these results in `Formalization.EHP` modules and export them from the
   project root module.

## Checks and Counterexamples

- The sign check is pointwise: if `g(x) <= a` but `f(x) > a + eta`, then
  `f(x) - g(x) > eta`, hence `|f(x) - g(x)| >= eta`.
- This is exactly the inclusion used before the `L1`/Chebyshev estimate in the
  human area-transfer atom.

## Result

observation.

The project now contains a compiled conditional area-transfer theorem for an
arbitrary finite measure. The initial set decomposition does not need
positivity of the margin; its deviation-set term is paired with a separate
Chebyshev estimate, which does require a positive margin and integrability of
the difference. Mathlib supplies that estimate as
`mul_meas_ge_le_integral_of_nonneg`.

The root-counting measure identity is also compiled and is an independent
finite-atomic foundation for the later empirical-root approximation.
The monic root-polynomial construction and its finite product evaluation are
also compiled, as is its a.e. log-product bridge for planar volume. The bridge
is explicitly a.e. because Lean's `Real.log 0` is totalized as `0`.

## Promotion Decision

- Lean modules created/updated: `formalization/Formalization/EHP/AreaTransfer.lean`,
  `formalization/Formalization/EHP/EmpiricalRoots.lean`,
  `formalization/Formalization/EHP/RootPolynomial.lean`.
- The next blocker is the new planar logarithmic-kernel `L1` theory needed to
  prove root-potential convergence. No potential-theory interface has been
  assumed in these modules.
