import Std

namespace CAP

/-- A proof certificate binds an explicit proposition to a kernel-checkable proof.
The metadata fields are provenance labels, not cryptographic authentication. -/
structure ProofCertificate (Claim : Prop) where
  proof : Claim
  certificateId : String
  sourceId : String
  sourceRevision : String
  sourceDigest : String
  locator : String

/-- The only theorem-level acceptance operation in the initial core:
a certificate yields exactly the proposition carried by its proof term. -/
theorem certificate_sound {Claim : Prop}
    (certificate : ProofCertificate Claim) : Claim :=
  certificate.proof

/-- A certificate for each component theorem can be composed into a conjunction. -/
def composePair {P Q : Prop}
    (p : ProofCertificate P) (q : ProofCertificate Q) :
    ProofCertificate (P ∧ Q) where
  proof := ⟨p.proof, q.proof⟩
  certificateId := p.certificateId ++ "+" ++ q.certificateId
  sourceId := "composed"
  sourceRevision := "composed"
  sourceDigest := "not-authenticated-by-Lean"
  locator := p.locator ++ ";" ++ q.locator

theorem composed_certificate_sound {P Q : Prop}
    (p : ProofCertificate P) (q : ProofCertificate Q) :
    P ∧ Q :=
  (composePair p q).proof

end CAP
