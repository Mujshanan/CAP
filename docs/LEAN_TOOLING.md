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
- `CAPChallenge.lean`: separately maintained challenge-side contracts for `CAP.Interop.checked_proof_sound`, `checkedProof_notEstablished_none`, and `checkedProof_unsupported_none`; its proof is intentionally left as a challenge hole.
- `comparator.json`: fixes the challenge module, solution module, theorem name and permitted standard axioms.
- `CAP/TrustAudit.lean`: prints axiom dependencies for certificate soundness, certificate composition and the GATTS-facing checked-proof theorem.
- `.github/workflows/lean-comparator.yml`: runs `lake comparator --paranoid --json` on Lean 4.35.0 in a clean, sandbox-capable Linux job, and separately prints the theorem trust-cone report.

The challenge library is registered only in the isolated comparator CI checkout. The challenge's `sorry` is intentional and is not part of the normal CAP library's default paranoid-check target. The challenge is a separate copy, not a third-party-authored specification. A human reviewer must validate challenge-to-paper correspondence before relying on it as an independent specification.


## 9. Additional active analysis and build-integrity correction

- **lean4-dep-audit** runs in a separate Lean 4.29.0 job, pinned to upstream commit `5289de326e9b5a60e805f0a3f0b51cc2b73b57a3`. It audits the transitive dependency cone of `CAP.Interop.checked_proof_sound` and uploads JSON. The successful run reported 14 visited declarations and no non-standard findings under the standard filter. It supplements, but does not replace, kernel checking.
- CAP now has an explicit `CAP.lean` library root and Lake default targets for the library and executable. This corrects an earlier CI weakness: prior bare `lake build` runs printed “Nothing to build” because no default target was declared. Those earlier green build runs must not be treated as source verification. The current branch compiles the actual library and executable.

## 10. Tools deliberately deferred

- **LeanBlueprint / checkdecls:** add after the stable CAP theorem inventory and paper correspondence records exist.
- **KnowTeX:** use when the formalization has a corresponding LaTeX/Markdown mathematical source to graph.
- **Lean Atlas / importGraph:** add only after the core Lake dependency and toolchain compatibility review; they are useful for visualization, not proof checking.
- **LeanExplore:** use for read-only lemma discovery; its results must be checked in Lean before use.
- **ProofLoom:** specialized proof-obligation-driven research workflow, not a generic CAP dependency.
- **ProofPatch / LeanTrail:** promising statement-review and paper-alignment aids, but not yet pinned as reproducible required CI dependencies.
