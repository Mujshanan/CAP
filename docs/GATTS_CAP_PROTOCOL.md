# GATTS–CAP protocol boundary

## Responsibilities

GATTS selects and schedules computational or proof actions. CAP receives a proof task, attempts proof construction, and returns a checkable proof artifact or a non-conclusive status. CAL may independently validate artifact provenance and claim-bounded admissibility.

## Request identity

The initial Lean interface defines a versioned `ProofRequest` envelope with:
- protocol version;
- task ID;
- claim ID and claim version;
- formalization ID;
- resource budget.

The formal proposition is a Lean-level type parameter, not a string interpreted as a proposition. A serialized request must therefore point to a versioned formalization/artifact; it cannot reconstruct a Lean proposition from an arbitrary text field.

## Response semantics

The Lean interface distinguishes:
- `proved`: carries a `ProofCertificate Claim`;
- `notEstablished`: CAP did not establish the requested proposition;
- `unsupported`: CAP does not support the requested task.

Neither non-conclusive status is a mathematical counterexample. Only the proved branch yields the requested proposition through its proof term.

## Trust and provenance

Certificate IDs, source revisions, digests, and locators are metadata. They do not authenticate source bytes by themselves. The external artifact transport must bind the exact proof artifact and formalization revision; the Lean kernel checks the proof term against the formal proposition. Any external checker or oracle must be declared in the trust manifest with its soundness assumptions.

## Compatibility rule

GATTS and CAP must not share internal implementation dependencies merely to exchange task metadata. The protocol is the stable boundary. Changes require a protocol version update and conformance tests.
