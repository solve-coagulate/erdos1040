---
id: "A1-interval-length-formula"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the one-dimensional interval-length factor in rectangle area"}]
---

# A1 source atom: interval length

## Statement

For `a ≤ b`, the Lebesgue measure of the closed interval `[a,b]` is `b-a`.

## Human proof

The indicator of `[a,b]` is integrable and its integral is the fundamental
theorem of calculus applied to the constant function one. Endpoint choices
do not affect the measure.

## Dependencies and source correspondence

This is the one-dimensional factor needed by
`A1-rectangle-area-formula`; the product-measure/Tonelli step remains a
separate child. No Lean check is appropriate before ENT selects its planar
product-measure interface.
