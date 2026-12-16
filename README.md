# CAP — Computer-Assisted Proof

CAP is a research framework for constructing, composing, and independently checking mathematical proof evidence produced with computational assistance.

Its central question is: how can symbolic, numerical, and automated computation contribute to a mathematical proof while preserving a precise account of what has actually been proved and which assumptions remain trusted?

## Core principles
1. Claims are explicit: every certificate names the proposition it establishes.
2. Proof evidence is checkable: acceptance requires a proof object or a rigorously specified checker with an explicit soundness boundary.
3. Computation is not proof by assertion: floating-point output, solver convergence, and model confidence are not silently promoted to theorem evidence.
4. Assumptions are visible: axioms, trusted external checkers, imported theorems, and unverified provenance are separately recorded.
5. Composition is justified: local proofs combine only through explicit logical interfaces and dependency obligations.
6. Correspondence matters: proving a formal proposition is insufficient unless its relation to the intended mathematical claim is established.

## Initial implementation
The first milestone is a small Lean 4 certificate core defining proof-carrying certificates, provenance metadata, explicit trust assumptions, and composition interfaces. Metadata is not authentication: a string digest does not prove that a source is authentic or that a locator identifies the intended statement.

## Build
Requires Lean 4.19.0 and Lake:

```bash
lake build
lake exe cap
```

## Relationship to GATTS and CAL
- **GATTS** chooses which computation or proof strategy to run and manages resources and evidence state.
- **CAP** constructs and checks mathematical proof evidence.
- **CAL** validates evidence integrity, provenance, and claim-bounded certification decisions.

The intended interaction is certificate-based and versioned. GATTS may request a proof task from CAP; CAP returns a checkable proof artifact and explicit assumptions; CAL validates the evidence package and its admissibility. No layer silently substitutes its acceptance semantics for another.

The initial shared benchmark is the Navier–Stokes/CMI correspondence audit inherited from the GATTS research line. This is an infrastructure benchmark, not a claim that the CMI problem has been solved.

## Lean tooling

See [Lean tooling and verification stack](docs/LEAN_TOOLING.md). The pinned Lean 4.19.0 build remains the compatibility baseline. A separate Lean 4.35.0 `lake check --paranoid` CI lane is enabled:

- [Independent audit workflow](https://github.com/Mujshanan/CAP/actions/workflows/lean-independent-audit.yml)


## Architecture boundary

See [CAP ownership boundary](docs/ARCHITECTURE_BOUNDARY.md) and the [GATTS-CAP-CAL Protocol v1](https://github.com/Mujshanan/CAL/blob/architecture/three-layer-boundaries-v1/docs/integrations/GATTS_CAP_CAL_PROTOCOL_V1.md).
