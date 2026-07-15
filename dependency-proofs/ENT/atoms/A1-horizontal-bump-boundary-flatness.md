---
id: "A1-horizontal-bump-boundary-flatness"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-flat-bump-exponential-domination", "A1-flat-bump-endpoint-flatness"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated endpoint flatness needed for the normalized horizontal cutoff"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split flatness into exponential domination child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "added the explicit endpoint-jet child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-flat-bump-exponential-domination.md|A1-flat-bump-exponential-domination]]
- [[dependency-proofs/ENT/atoms/A1-flat-bump-endpoint-flatness.md|A1-flat-bump-endpoint-flatness]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: flatness of the horizontal bump at the endpoints

## Statement

The standard bump

```text
rho(t) = exp(-1/(1-t^2))  for |t| < 1,
         0                 otherwise
```

is `C∞` on `ℝ`, and every derivative tends to zero at `t = ±1`. After an
affine rescaling to `(-1,0)`, the resulting bump is flat at both endpoints.

## Human proof

On the open interval, every derivative is a polynomial in `(1-t^2)^{-1}`
times the original exponential. For each fixed polynomial power, the
exponential dominates that power as `t` approaches either endpoint, so the
derivative tends to zero. Extending by zero therefore matches all one-sided
derivatives at `±1`; affine rescaling preserves smoothness and flatness.

## Dependencies and smaller children

- smoothness of the reciprocal-polynomial exponential on the open interval;
- exponential domination of every inverse-power singularity;
- the standard endpoint extension lemma for a flat function.

## Source correspondence

This supplies the unstated smooth matching at the two boundaries in the
cutoff construction used in NPS Section 6.1, pp. 25–26.

## Verification

No Lean check: the selected ENT formalization has no smooth bump or endpoint
jet interface. The atom is a durable source decomposition, not an imported
formal theorem.
