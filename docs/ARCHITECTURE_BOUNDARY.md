# CAP architecture boundary

CAP owns formal mathematical proof construction, proof composition, proof artifacts, Lean checking and explicit accounting of assumptions and axioms.

CAP does **not** own orchestration, adaptive resource allocation, external evidence certification, or the correspondence decision between a formal proposition and an external paper/engineering claim.

## Inputs and outputs

- Input: a versioned proof request identifying an exact reviewed formalization and bounded resource budget.
- Output: PROVED, NOT_ESTABLISHED or UNSUPPORTED, with proof artifact/checker metadata and explicit assumptions where applicable.

## Boundary rules

1. Only a proof artifact checked against the exact proposition may produce PROVED.
2. NOT_ESTABLISHED is not a counterexample and must not be converted into FAIL.
3. CAP does not decide retries; GATTS owns scheduling and resource budgets.
4. CAP does not certify evidence provenance, freshness, authorization or release admissibility; CAL owns those checks.
5. A Lean-valid theorem does not establish that the formal proposition faithfully represents an external claim. That correspondence is a separate reviewed obligation.
6. CAP proof internals remain private behind the versioned request/response contract.

The shared contract is [GATTS-CAP-CAL Protocol v1](https://github.com/Mujshanan/CAL/blob/architecture/three-layer-boundaries-v1/docs/integrations/GATTS_CAP_CAL_PROTOCOL_V1.md).
