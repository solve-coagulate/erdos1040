# Universal harmonic-polynomial separator: depth-first proof tree

## Target composite claim

For every bounded compact `H`, probability measure `ω`, and `ε>0`, find a
centered real part of a polynomial whose small sublevel set in `H` has area
less than `ε`.

## Recursive decomposition

```text
universal separator
├─ normalize the geometry
│  ├─ choose A with H⊂D(0,A)
│  ├─ choose c>0 with cA<1/2
│  └─ choose large R from the ENT asymptotic
├─ construct the entire separator family
│  ├─ use A1 ENT: entire, real-axis, strip bound, asymptotic
│  ├─ define F_α(z)=Re E(R+cRze^{iα})
│  ├─ prove F_α is continuous/measurable on H×[0,2π]
│  └─ prove angular average of F_α is E(R)
├─ choose a good direction
│  ├─ integrate the ω-average in α
│  ├─ average equals E(R)
│  └─ some α has ω-average at least E(R)
├─ obtain positivity outside a thin strip
│  ├─ if the centered value is small, strip boundedness applies
│  ├─ translate the strip condition to |Im(ze^{iα})|<π/(2cR)
│  ├─ estimate the intersection of the strip with D(0,A)
│  └─ choose R so its area is <ε/2
├─ approximate by a polynomial
│  ├─ choose a disk containing H and the image region
│  ├─ Taylor polynomials converge uniformly on that disk
│  ├─ take the real part of a Taylor polynomial
│  ├─ center by subtracting its ω-average
│  └─ bound the centering and uniform approximation errors
└─ remove the constant term
   ├─ subtracting a constant does not change the centered function
   └─ retain a positive threshold outside the exceptional strip
```

## Depth-first leaf order

1. Close A1 ENT source construction and A2 positive-real growth.
2. Prove the angular integral identity, including complex conjugation and
   real-part interchange.
3. Prove the averaging/selection lemma for a probability measure.
4. Prove the strip-area estimate with explicit constants.
5. Match uniform Taylor approximation for entire functions on compact disks.
6. Close centering and constant-term arithmetic.

The entire-function citation is only one leaf. It does not prove the angular
average, strip-area, or Taylor approximation branches.

## Status and evidence

The composite claim is in
[`atoms/universal-harmonic-polynomial-separator.md`](../../atoms/universal-harmonic-polynomial-separator.md),
with the construction investigation in
[`2026-07-10-external-circle-sweep.md`](../../investigations/2026-07-10-external-circle-sweep.md).
It remains conditional-human-assembly until A1/A2 and the local analytic
leaves are closed.
