# Finite-Energy Single-Layer Audit

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Which boundary charges can obstruct the single-layer uniqueness needed for the
rough-boundary extension?

## Read First

- [`open-questions/boundary-single-layer-uniqueness.md`](../open-questions/boundary-single-layer-uniqueness.md)
- [`atoms/boundary-balayage-approximation.md`](../atoms/boundary-balayage-approximation.md)

## Assumptions and Conventions

- `H=closure(Omega)` is filled and has capacity one; `Omega` is assumed
  non-thin at quasi-every point of `B`.
- A signed measure has finite energy when both Jordan parts have finite
  logarithmic energy, so their mutual energy is finite by Cauchy--Schwarz.

## Attempt

1. Let `sigma` be a finite-energy real signed measure on `B=partial H` with
   `U^sigma=0` in `Omega`, and put `m=sigma(B)`.
2. The signed measure `tau=sigma-m omega` has total mass zero and finite
   energy. Since `U^omega=0` in `Omega`, `U^tau=0` there.
3. Finite-energy potentials have quasi-continuous representatives. The
   non-thinness hypothesis makes every relevant boundary point a fine limit of
   `Omega`, giving `U^tau=0` quasi-everywhere on `B`.
4. The exterior q.e. maximum principle, together with `U^tau(infinity)=0`,
   yields `U^tau=0` on the unbounded complementary component.
5. The potential is therefore zero quasi-everywhere, so its finite energy is
   zero. Strict positive definiteness for zero-mass signed measures gives
   `tau=0`.

## Checks and Counterexamples

- This does not settle the open question because a Hahn--Banach annihilator
  in the dual of `C(B)` is an arbitrary finite signed measure; it need not
  have finite energy. More importantly, without non-thinness its interior
  zero value need not determine a fine boundary value.
- Fine continuity and non-thinness give a sufficient geometric repair, but it
  remains unchecked whether that property is automatic for filled hulls.

## Result

observation

Boundary single-layer uniqueness is established for finite-energy charges under
fine accessibility. The remaining issue can arise from either lack of fine
accessibility or an infinite-energy charge.

## Promotion Decision

- Atom created: [`atoms/finite-energy-boundary-single-layer-uniqueness.md`](../atoms/finite-energy-boundary-single-layer-uniqueness.md).
- Open question refined: establish fine accessibility or control boundary
  charges at inward-thin points.
