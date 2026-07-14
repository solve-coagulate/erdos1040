# Polynomial level boundary: depth-first proof tree

## Target composite claim

For a nonconstant complex polynomial `p` and `r>0`, the planar set
`{z | ‖p(z)‖ = r}` has Lebesgue area zero.

## Recursive decomposition

```text
polynomial level boundary
├─ encode the level set as a real polynomial zero set
│  ├─ write z = x + iy
│  ├─ real and imaginary parts of p(x+iy) are real polynomials
│  ├─ Q(x,y) = Re(p)^2 + Im(p)^2 - r² is a real polynomial
│  └─ {‖p(z)‖=r} = {Q(x,y)=0}
├─ prove Q is not the zero polynomial
│  ├─ Q=0 would imply ‖p(z)‖=r everywhere
│  ├─ a nonconstant polynomial is unbounded as ‖z‖→∞
│  └─ contradiction
├─ analyze vertical sections
│  ├─ choose a nonzero coefficient q_j(x) in Q(x,y)=Σq_j(x)y^j
│  ├─ one-variable nonzero q_j has finitely many real roots
│  ├─ outside those exceptional x, Q(x,·) is nonzero
│  └─ each such vertical zero section is finite, hence 1D-null
├─ handle exceptional vertical lines
│  ├─ finitely many x-values form a finite union of lines
│  └─ each vertical line has planar area zero
├─ apply Fubini/Tonelli to the measurable zero set
└─ convert strict to non-strict sublevels
   ├─ {‖p‖≤r} is the disjoint union of {‖p‖<r} and {‖p‖=r}
   └─ the boundary part has area zero
```

## Depth-first leaf order

1. Prove polynomial coercivity: nonconstant complex polynomials satisfy
   `‖p(z)‖→∞` as `‖z‖→∞`.
2. Prove the real-polynomial encoding and equality of level sets.
3. Match the theorem that a nonzero one-variable real polynomial has finitely
   many roots.
4. Match measurability of polynomial zero sets and the one-dimensional
   nullness of finite sets.
5. Match Fubini for the indicator of the zero set.
6. Prove the final set disjoint-union measure identity.

The only genuinely analytic leaf is the Fubini/measurability package; no
potential-theory citation is involved. The claim should not be called a
verified Lean atom until these leaves are either proved or matched to exact
Mathlib declarations.

## Status and evidence

The composite human proof is in
[`atoms/polynomial-level-boundary-zero-area.md`](../../atoms/polynomial-level-boundary-zero-area.md).
It is an elementary candidate, but remains a composite assembly until the
leaf-level Mathlib checks are recorded.
