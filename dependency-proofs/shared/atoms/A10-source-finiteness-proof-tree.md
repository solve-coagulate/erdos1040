---
id: "A10-source-finiteness-proof-tree"
package: "shared"
kind: "structural"
status: "unclassified"
depends_on: []
history: [{"status": "unclassified", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A10 source componentwise finiteness: depth-first proof tree

## Target

Outside one named exceptional set, prove that both positive and negative
canonical logarithmic kernel integrals against each PT1/PT2 source measure
are finite, or retain a genuine extended-real identity that makes the
conversion unnecessary.

## Tree

1. Identify the source potential definition and determine whether it is a
   genuine extended-real integral or a totalized real difference.
2. If genuine, prove the right-hand side is finite on the q.e. complement.
3. Use nonnegativity of the positive and negative parts to infer each part is
   finite; a finite signed difference alone is insufficient.
4. Apply the local A10 conversion to obtain the real Bochner potential only
   after integrability and atomlessness are available.
5. Retain the same exceptional set throughout.

Leaves/source obligations:

- exact source definition of potential;
- componentwise finiteness theorem;
- measurability of the kernel;
- A14 null mass at the singularity;
- no hidden `infinity - infinity` cancellation.

## Honest status

`source-required` for source measures; the conversion theorem itself is a
local proof under these hypotheses.
