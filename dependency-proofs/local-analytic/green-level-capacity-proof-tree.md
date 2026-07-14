# Green-level capacity scaling: depth-first proof tree

## Target composite claim

For a capacity-one filled compact `H` with exterior Green function `g`, the
Green sublevel set `H_t` is filled, its outer boundary has filled hull `H_t`,
and `cap(H_t)=cap(∂H_t)=e^t`.

## Recursive decomposition

```text
Green-level capacity scaling
├─ define H_t = H ∪ {z∈Ω | g(z)≤t}
│  ├─ measurability/closedness of the Green sublevel set
│  └─ compactness and boundedness from g(z)-log|z|→0
├─ identify the complement
│  ├─ ℂ\H_t = {z∈Ω | g(z)>t}
│  ├─ the relevant unbounded component is open and connected
│  └─ g-t is its Green function with pole at infinity
├─ prove H_t is filled
│  ├─ assume a bounded complementary component of {g>t}
│  ├─ use boundary values g=t q.e. on that component
│  ├─ apply the maximum/minimum principle with irregular polar points handled
│  └─ contradict g>t in the component
├─ compute capacity
│  ├─ asymptotic of g-t is log|z|-t+o(1)
│  ├─ match the project Green/capacity normalization
│  └─ conclude cap(H_t)=e^t
└─ pass from H_t to L_t=∂H_t
   ├─ prove filledHull(L_t)=H_t
   ├─ apply outer-boundary/capacity invariance
   └─ conclude cap(L_t)=e^t
```

## Depth-first leaf order

1. Close A9 Green existence, continuity, asymptotic, and q.e. boundary
   values.
2. Close the maximum-principle argument for bounded complementary components,
   including the polar irregular-boundary convention.
3. Close the Green normalization-to-capacity theorem (A6/A9).
4. Close the outer-boundary/filled-hull capacity invariance theorem (A6).

The claim is therefore source-dependent even though the final exponential
calculation is one line. It must not be treated as a purely geometric lemma.

## Related warning

Capacity scaling alone does not prove the Green-level root-sweeping route. The
threshold gap is recorded in
[`failed-approaches/green-level-capacity-lift-alone.md`](../../failed-approaches/green-level-capacity-lift-alone.md).

## Status and evidence

The composite statement is in [`atoms/green-level-set-capacity.md`](../../atoms/green-level-set-capacity.md),
with its source investigation in
[`2026-07-10-green-level-threshold-audit.md`](../../investigations/2026-07-10-green-level-threshold-audit.md).
It remains conditional-human-assembly/source-dependent until the A6/A9 leaves
are closed.
