---
id: "A10-source-finiteness"
package: "shared"
kind: "source"
status: "source-required"
depends_on: []
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A10 atom: source componentwise kernel finiteness

## Status

`source-required`

The local conversion theorem is separate. This atom asks whether the cited
potential-theory result supplies its hypotheses on the same exceptional set.

## Statement

For every point outside the named PT1/PT2 exceptional set, both positive and
negative canonical logarithmic kernel integrals against the source measure are
finite, or the source supplies an equivalent genuine extended-real potential
identity from which that finiteness can be derived.

## Human proof atom

Start with the source q.e. identity and inspect its meaning. If it is a
genuine extended-real integral with a finite right-hand side, prove the two
component integrals are finite under the source's hypotheses. Then A10’s
local positive/negative-part lemma yields real Bochner integrability. If the
source only uses a formal potential symbol, this atom is not discharged.

## Dependencies

- A12 or A7 source potential identity;
- A10 local kernel conversion;
- A13’s requirement that one exceptional set is reused;
- A14 atomlessness where conversion changes the singularity.

## Acceptance test

The source record must state the exact componentwise finiteness theorem or
leave the PT1/PT2 field explicitly source-required. No non-top/non-bottom
totalized difference is sufficient.
