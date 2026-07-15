---
id: "A14-source-atomlessness-proof-tree"
package: "shared"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A14 source-measure atomlessness: depth-first proof tree

## Target

For every source measure and point used by the logarithmic-potential
conversion, prove `mu {z}=0`, or avoid conversion by retaining a genuine
extended-real identity.

## Tree

### Equilibrium-measure route

1. Obtain finite logarithmic energy from the equilibrium theorem.
2. If `mu {z}=m>0`, the product measure assigns mass `m^2` to `(z,z)`.
3. Truncate the positive diagonal singularity at level `R`.
4. The truncated energy is at least `R*m^2` for every `R`.
5. Let `R` tend to infinity, contradicting finite energy.

Leaves/source obligations:

- exact finite-energy theorem;
- product-measure diagonal mass calculation;
- measurable truncated kernel and monotone-limit argument;
- source kernel sign convention.

### Harmonic-measure route

1. Use the PT3 singleton tree to prove `{z}` is polar.
2. Use source harmonic-measure invisibility of polar sets.
3. Conclude the singleton has zero swept measure.

Leaves/source obligations:

- PT3 singleton polarity;
- exact source polar-nullness theorem for harmonic measure;
- source/project polarity convention (A15).

### Avoidance route

If the source identity is genuinely extended-real and no real conversion is
needed, preserve it and do not introduce atomlessness as an artificial field.

## Honest status

`source-required`: select and close one route for each source measure.
