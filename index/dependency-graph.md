# Dependency Graph

```mermaid
flowchart TD
  SRC1[index/source-bibliography.md]

  BG[atoms/background-and-notation.md]
  KC[atoms/known-context.md]
  SN[atoms/status-note.md]
  RC[atoms/reviewer-checklist.md]

  CCT[atoms/common-core-theorem.md]
  SAD[atoms/small-area-deletion.md]
  OID[atoms/obstruction-implies-representation.md]
  OMD[atoms/obstruction-measure-definition.md]
  CON[atoms/corollary-no-obstructions.md]
  L1[atoms/l1-cone-separation.md]
  EX[atoms/exterior-buffer.md]
  RCN[atoms/root-counting-approximation.md]
  ATR[atoms/area-transfer.md]
  NORM[atoms/normalization-issue.md]
  CU[atoms/closed-unbounded-sets.md]
  CT[atoms/conditional-capacity-one-theorem.md]
  SP[atoms/special-case-zero-area-hull.md]
  PT[atoms/proposed-capacity-one-theorem.md]
  PPM[atoms/potential-positivity-implies-mu-zero.md]
  GLC[atoms/green-level-set-capacity.md]
  BPI[atoms/balayage-potential-identity.md]
  GRS[atoms/green-level-root-sweeping-estimate.md]

  F1[failed-approaches/common-core-hull-confusion.md]
  F2[failed-approaches/monodromy-singularity.md]
  F3[failed-approaches/outer-approximation.md]
  F4[failed-approaches/truncated-kernel-minimax.md]

  Q1[open-questions/obstruction-lemma.md]
  Q2[open-questions/l1-cone-bridge.md]
  Q3[open-questions/potential-positivity-lemma.md]
  Q4[open-questions/obstruction-deletion-lemma.md]
  Q5[open-questions/green-level-regularization.md]
  Q6[open-questions/green-level-balayage-lemma.md]
  Q7[open-questions/counterexample-strategy.md]

  STR1[strategies/common-core-strategy.md]
  STR2[strategies/l1-cone-strategy.md]
  STR3[strategies/green-level-strategy.md]
  STR4[strategies/discretization-strategy.md]
  STR5[strategies/recommended-next-attack.md]

  SRC1 --> BG
  SRC1 --> SN
  SRC1 --> RC
  SRC1 --> CCT
  SRC1 --> SAD
  SRC1 --> OMD
  SRC1 --> OID
  SRC1 --> CON
  SRC1 --> L1
  SRC1 --> EX
  SRC1 --> RCN
  SRC1 --> ATR
  SRC1 --> CU
  SRC1 --> CT
  SRC1 --> PT
  SRC1 --> F1
  SRC1 --> Q1
  SRC1 --> Q2
  SRC1 --> Q3
  SRC1 --> Q4
  SRC1 --> Q5
  SRC1 --> Q6
  SRC1 --> Q7
  SRC1 --> SP
  SRC1 --> BG

  CCT -. failed dependency .-> SAD
  SAD --> CON
  OMD --> OID
  OID --> CON
  CON --> L1
  L1 --> EX
  L1 --> RCN
  RCN --> ATR
  EX --> PT
  ATR --> PT
  NORM --> PT
  CU --> PT
  SP --> PT
  PPM --> PT

  CCT --> F1
  F1 --> STR1
  OID --> Q1
  CON --> Q2
  L1 --> Q2
  PT --> Q3
  Q4 --> STR3
  Q5 --> STR3
  Q6 --> STR3
  GLC --> STR3
  BPI --> GRS
  GLC --> GRS
  GRS --> Q6
  Q6 --> PPM
  RCN --> STR4
  ATR --> STR4

  STR1 --> F1
  STR2 --> L1
  STR3 --> Q5
  STR4 --> PT
  STR5 --> Q3
  STR5 --> Q4
  STR5 --> Q6
```

## Reading guide

- The broken common-core route is quarantined behind `failed-approaches/common-core-hull-confusion.md`.
- The surviving work is concentrated in the `L^1`, exterior buffer, discretization, and Green-level question set.
- The conditional theorem and special case show what the review note believes is salvageable if the remaining questions are resolved.
- The dashed common-core edge records a failed dependency. The superseded long-note assembly is retained for provenance but is not an active input to the target theorem.
