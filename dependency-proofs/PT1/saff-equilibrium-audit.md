# PT1 Saff equilibrium and Green source audit

## Source anchor

E. B. Saff, *Logarithmic Potential Theory with Applications to Approximation
Theory*, Surveys in Approximation Theory 5 (2010), archived as
`raw/references/saff-2010-logarithmic-potential-theory.pdf` and available at
[arXiv:1010.3760](https://arxiv.org/abs/1010.3760).

The active references are Definition 1.8, Theorem 1.9 and the surrounding
outer-boundary discussion, Theorem 1.12 (Frostman), and Definition 3.4 with
equation (3.1) for the unbounded Green function.

The source hypotheses must be carried literally: Frostman's Theorem 1.12 is
for a compact `E` with `cap(E) > 0`, gives the source potential bounded above
by the Robin constant on the plane, and gives equality with that constant
q.e. on `E`. Definition 3.4 defines the Green function on the unbounded
component of `ℂ \ E` by subtracting the source potential from that constant.
Thus the active adapter takes `E = filledHull(K)` and separately proves that
its unbounded complement is the required exterior domain.

## Convention and normalization

Saff uses the source kernel

```text
U_source^μ(z) = ∫ log(1/|z-w|) dμ(w)
```

and the Robin/Frostman constant `V_E`, with `cap(E)=exp(-V_E)`. The project
kernel is its negative. Therefore the source identities become

```text
U_project^(ω_E) = log cap(E)       q.e. on E,
U_project^(ω_E) = log cap(E) + g_E on the unbounded exterior domain.
```

The constants are removed only after the adapter has proved `cap(K)=1`.
Any source statement already normalized to zero must be checked for an
implicit capacity-one or shifted-potential hypothesis before it is used.

## Application to the filled hull

For compact `K`, set `H = filledHull(K)`. The adapter must establish:

1. `H` is compact and has the same capacity as `K`;
2. the equilibrium measure `ω_H` exists when `cap(K)=1`;
3. `ω_H` is a probability and is carried by the outer boundary
   `frontier(exterior H)`;
4. `frontier(H) ⊆ K`; and
5. the source Frostman theorem is applied to `H`, not merely to `K`.

Define the PT1 measure by `equilibriumMeasure(K) := ω_H`. Then the source
Frostman identity is already q.e. on all of `H`, and the outer-boundary
support transfers to `K` through
`frontier(exterior H) ⊆ frontier(H) ⊆ K`. No continuation across
bounded complementary components is used by the active route.

The source contract keeps these general constants. At capacity one, the
adapter specializes them to the required conclusions

```text
U_project^(equilibriumMeasure K) = 0 q.e. on H,
U_project^(equilibriumMeasure K) = greenFunction K on Hᶜ.
```

## Green-domain identification

Definition 3.4 and equation (3.1) identify the source Green function with the
equilibrium-potential difference on the unbounded component of the complement.
The adapter must prove that this component is exactly `ℂ \\ H`, and must carry
over positivity, continuity on the exterior domain, and the normalization at
infinity. These are not consequences of merely defining a total Lean function
called `greenFunction`.

## Integrability and exceptional sets

The source q.e. Frostman statement uses the classical extended-real potential.
The refactored PT1 witness additionally records, on the same named
exceptional-set complement, finiteness of both positive and negative canonical
kernel integrals. This is the precise condition consumed by the local
componentwise integrability bridge; it is stronger and more informative
than merely inspecting a totalized signed difference. The PT1 Lean boundary
then needs real-kernel integrability and a conversion to the real Bochner
potential on that same exceptional set.
That conversion is tracked in
[`../potential-kernel-integrability.md`](../potential-kernel-integrability.md)
and [`../potential-kernel-conversion.md`](../potential-kernel-conversion.md).
Finite energy supplies the required singleton-null result for the equilibrium
measure; the draft is in [`../atomlessness-proof-draft.md`](../atomlessness-proof-draft.md).

## Status

`source-text confirmed; local adapter checked`: the archived source anchors,
sign conversion, and filled-hull application are explicit. The exact project
capacity construction, named exceptional-set integrability, and Lean
extended-real source implementation remain unresolved at the source boundary.
