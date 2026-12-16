# Lean tooling stack for CAP

CAP is the proof-construction and proof-verification repository. This document distinguishes proof-producing assistance from the mechanisms that actually check a proof.

## 1. Pinned development baseline

Current project toolchain: Lean 4.19.0.

```bash
lake build
lake exe cap
```

Use elan and the Lean 4 VS Code extension for development. The Lean kernel remains the primary checker for proof terms compiled under this baseline.

## 2. Independent checking lane

A separate CI lane tests Lean 4.35.0 without silently changing the repository's pinned Lean 4.19.0 baseline:

```bash
lake build
lake check --paranoid
```

The newer Lake workflow includes independent checkers such as leanchecker-paranoid, lean4lean, nanoda, con-leche, and con-ron. This increases implementation diversity, but the checker's stated trust theorem, export/parser boundary, and assumptions still need to be recorded.

References:
- Lake validation and comparator: https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Lake/
- con-leche: https://github.com/leanprover/con-leche
- con-ron: https://github.com/leanprover/con-ron
- lean4lean: https://github.com/digama0/lean4lean
- nanoda: https://github.com/ammkrn/nanoda_lib
- lean4export: https://github.com/leanprover/lean4export

## 3. Challenge-based theorem verification

Use `lake comparator` on Lean 4.35.0 when CAP has independently reviewed challenge modules. A challenge must fix the intended proposition and permitted axioms independently of the submitted solution.

Comparator checks statement identity, axiom restrictions, and proof acceptance. It does not establish that the challenge statement faithfully captures a paper or informal mathematical claim; that correspondence needs a separate review record.

## 4. Certificate and trust audit

For each proof certificate, record:
- exact formal proposition and declaration name;
- Lean and dependency revisions;
- proof artifact/export digest;
- checker name, version, invocation, and result;
- permitted axioms and transitive dependencies;
- any external oracle, native code, or trusted checker assumptions;
- correspondence review linking the formal proposition to the intended claim.

Use `#print axioms`, Lean's dependency information, and optional lean4-dep-audit (https://github.com/levzlotnik/lean4-dep-audit) to inspect trust dependencies. Hashes and labels are identifiers unless the artifact bytes and origin are independently authenticated.

## 5. Formal proof documentation

Once CAP's core interfaces stabilize, add a LeanBlueprint:
- leanblueprint: https://github.com/PatrickMassot/leanblueprint
- checkdecls: checks that referenced Lean declaration names exist.
- KnowTeX: optional graphing of LaTeX proof dependencies outside Lean — https://github.com/ElifUskuplu/KnowTex

A blueprint is explanatory documentation. It does not replace Lean proof checking.

## 6. Discovery and proof-development tools

- LeanExplore: search Lean/Mathlib declarations and APIs — https://github.com/lean-explore/lean-explore
- Lean Atlas / Compass: dependency graph and theorem review-cone tooling — https://github.com/NyxFoundation/lean-atlas
- ProofLoom: optional proof-obligation-driven formalization workflow — https://github.com/Trace231/ProofLoom
- ProofPatch: statement review and semantic pinning is a relevant research direction; evaluate the maintained implementation before depending on it in CI.
- LeanTrail / paper-to-Lean alignment: review assistance only; not a formal proof checker.

These tools may help find lemmas, organize proof obligations, review theorem statements, and trace dependencies. Their output is not proof evidence until a proof term is produced and checked.

## 7. CAP-specific sequence

1. Preserve the small kernel-facing `ProofCertificate` core.
2. Add exact theorem challenge modules and permitted-axiom policies.
3. Run the pinned Lean 4.19.0 build.
4. Run the separate Lean 4.35.0 paranoid-check lane.
5. Add comparator challenge/solution checks for reviewed targets.
6. Add certificate export and reproducible checker manifests.
7. Add blueprint/checkdecls once the core theorem API is stable.
8. Evaluate proof search and generation tools only after a reproducible checker gate exists.

## Trust rule

CAP constructs and checks mathematical proof evidence. GATTS decides which proof or computational task to attempt. CAL validates the evidence package and provenance. No AI agent, search tool, numerical solver, dependency visualizer, or documentation generator can independently declare a theorem proved.


## 8. Active comparator and trust-audit workflow

The `tools/lean-verification-stack-v1` branch adds:
- `CAPChallenge.lean`: an independently authored challenge-side contract for `CAP.Interop.checked_proof_sound`; its proof is intentionally left as a challenge hole.
- `comparator.json`: fixes the challenge module, solution module, theorem name and permitted standard axioms.
- `CAP/TrustAudit.lean`: prints axiom dependencies for certificate soundness, certificate composition and the GATTS-facing checked-proof theorem.
- `.github/workflows/lean-comparator.yml`: runs `lake comparator --paranoid --json` on Lean 4.35.0 in a clean, sandbox-capable Linux job, and separately prints the theorem trust-cone report.

The challenge library is registered only in the isolated comparator CI checkout. The challenge's `sorry` is intentional and is not part of the normal CAP library's default paranoid-check target. Challenge-to-paper correspondence remains a separate human-reviewed obligation.
