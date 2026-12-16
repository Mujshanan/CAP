import CAP.Core.Certificate

namespace CAP.Interop

/-- Challenge-side copy of the CAP proof outcome contract. -/
inductive ProofOutcome (Claim : Prop) where
  | proved (certificate : ProofCertificate Claim)
  | notEstablished (reason : String)
  | unsupported (reason : String)

/-- Only a proof-carrying outcome exposes a certificate. -/
def checkedProof {Claim : Prop} : ProofOutcome Claim → Option (ProofCertificate Claim)
  | .proved certificate => some certificate
  | .notEstablished _ => none
  | .unsupported _ => none

/-- Separately maintained challenge statement for the checked-proof soundness result. -/
theorem checked_proof_sound {Claim : Prop}
    (outcome : ProofOutcome Claim)
    (certificate : ProofCertificate Claim)
    (h : checkedProof outcome = some certificate) : Claim := by
  sorry

end CAP.Interop
