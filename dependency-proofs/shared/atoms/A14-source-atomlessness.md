---
id: "A14-source-atomlessness"
package: "shared"
kind: "source"
status: "source-required"
depends_on: []
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A14 atom: source-measure null mass at logarithmic singularities

## Status

`source-required`

The deductions are explicit, but the required finite-energy or
polar-invisibility theorem has not been proved or imported for the source
measures.

## Statement

For every point `z` at which the A10 conversion is used, the relevant source
measure `μ` satisfies `μ {z} = 0`.

## Human proof routes

For equilibrium measure, use the source theorem that its logarithmic energy is
finite. If `μ {z}=m>0`, the product measure gives mass `m²` to the diagonal
point `(z,z)`. Truncating the positive diagonal singularity from below gives
energy at least `R m²` for every truncation level `R`, contradicting finite
energy as `R→∞`.

For exterior harmonic measure, use the source theorem that polar sets have
zero harmonic measure. PT3’s explicit logarithmic singleton witness makes
`{z}` polar, so the source invisibility theorem gives `μ {z}=0`.

If the source already states the q.e. potential identity as a genuine
extended-real identity and no Bochner conversion is needed, retain that
identity instead; atomlessness is then not an artificial extra assumption.

## Dependencies

- PT3 singleton polarity;
- equilibrium finite-energy theorem and product-measure diagonal calculation,
  or harmonic-measure polar invisibility;
- A10 local conversion if a real potential is required.

## Source obligation

Identify which route applies to each PT1/PT2 measure, with exact source
theorem, kernel convention, and domain. Do not infer atomlessness from finite
total mass or from a merely totalized signed potential.

## Acceptance test

Produce a theorem for every source measure and every point needed by the
conversion, or preserve the source identity in extended-real form so the
conversion is not claimed.
