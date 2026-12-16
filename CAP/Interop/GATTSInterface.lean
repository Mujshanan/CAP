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

/-- Only the proved branch yields the requested mathematical proposition. -/
theorem proved_response_sound {Claim : Prop}
    (response : ProofResponse Claim)
    (h : response.outcome = ProofOutcome.proved certificate) :
    Claim := by
  cases response with
  | mk _ _ _ _ outcome =>
    cases outcome with
    | proved certificate => exact certificate.proof
    | notEstablished _ => cases h
    | unsupported _ => cases h

end CAP.Interop
