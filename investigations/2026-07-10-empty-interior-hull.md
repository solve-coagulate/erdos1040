# Empty-Interior Filled Hull Attempt

## Status

inconclusive

## Date

2026-07-10

## Primary Question

Can uniqueness of representing measures eliminate the obstruction-deletion
problem when the filled hull has no Euclidean interior?

## Read First

- [`atoms/obstruction-deletion-implies-mu-zero.md`](../atoms/obstruction-deletion-implies-mu-zero.md)
- [`open-questions/obstruction-deletion-lemma.md`](../open-questions/obstruction-deletion-lemma.md)

## Assumptions and Conventions

- `K` is compact with `cap(K)=1`; `H=bK` is its filled hull.
- `omega` denotes the equilibrium measure and its moment functional on
  `P(H)`.

## Attempt

1. By definition of the filled hull, `C\H` is connected. If `interior(H)` is
   empty, Mergelyan's theorem gives `P(H)=C(H)`.
2. The Riesz representation theorem then makes `omega` the unique
   representing probability measure for its moment functional.
3. Fix `x in supp(omega)`. For every `epsilon>0`, choose `r` with
   `area(B(x,r))<epsilon` and set `L=H\B(x,r)`.
4. Since `x` is in the support, `omega(B(x,r))>0`; hence `omega` is not
   supported on `L`. Uniqueness excludes every representing measure on `L`.
5. The hypotheses of the proved obstruction-deletion conditional theorem hold
   for this `L`, so `mu(K)=0`.

## Checks and Counterexamples

- The argument does not use `area(H)=0`; a fat compact with connected
  complement and empty interior is covered.
- It stops at the first genuinely different case: `interior(H)` nonempty.
  There Mergelyan identifies `P(H)` only with functions continuous on `H` and
  holomorphic on its interior, so representing measures need not be unique.

## Result

observation

The target theorem is proved for every capacity-one compact whose filled hull
has empty interior. The residual problem is restricted to filled hulls with
nonempty interior.

## Promotion Decision

- Atom created: [`atoms/empty-interior-hull-theorem.md`](../atoms/empty-interior-hull-theorem.md)
- Exact residual blocker: construct a small-area deletion set in the presence
  of nontrivial interior analytic structure.
