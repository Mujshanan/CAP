import CAP.Core.Certificate

namespace CAP.Interop

/-- Versioned request envelope sent by an adaptive orchestrator to CAP.
The formal proposition itself is supplied by the Lean-side task package. -/
structure ProofRequest where
  protocolVersion : String
  taskId : String
  claimId : String
  claimVersion : String
  formalizationId : String
  resourceBudgetMs : Nat
  deriving Repr

/-- CAP reports only a checked proof or an explicitly non-conclusive result.
Failure to construct a proof is not a counterexample. -/
inductive ProofOutcome (Claim : Prop) where
  | proved (certificate : ProofCertificate Claim)
  | notEstablished (reason : String)
  | unsupported (reason : String)

/-- Response metadata binds the outcome to the request identity.
The strings are identifiers and require external integrity validation. -/
structure ProofResponse (Claim : Prop) where
  protocolVersion : String
  taskId : String
  claimId : String
  claimVersion : String
  outcome : ProofOutcome Claim

/-- Extract only the proof-carrying branch; other outcomes produce no certificate. -/
def checkedProof {Claim : Prop} : ProofOutcome Claim → Option (ProofCertificate Claim)
  | .proved certificate => some certificate
  | .notEstablished _ => none
  | .unsupported _ => none

/-- If the interface extracts a certificate, its proposition follows from the proof term. -/
theorem checked_proof_sound {Claim : Prop}
    (outcome : ProofOutcome Claim)
    (certificate : ProofCertificate Claim)
    (h : checkedProof outcome = some certificate) : Claim := by
  cases outcome with
  | proved proofCertificate =>
      simp [checkedProof] at h
      cases h
      exact proofCertificate.proof
  | notEstablished reason =>
      simp [checkedProof] at h
  | unsupported reason =>
      simp [checkedProof] at h

end CAP.Interop
