import CAP.Core.Certificate

namespace CAP

/-- Trust is explicit and separate from theorem evidence. -/
structure TrustAssumption where
  name : String
  propositionDescription : String
  justification : String

/-- An artifact may depend on declared external assumptions.
This record does not prove the assumptions or authenticate their descriptions. -/
structure TrustManifest where
  assumptions : List TrustAssumption
  trustedCheckerNames : List String
  unverifiedProvenance : List String

/-- A theorem established without additional assumptions in its local proof term. -/
def KernelDerived (P : Prop) (certificate : ProofCertificate P) : Prop :=
  certificate.proof

theorem kernel_derived_holds {P : Prop}
    (certificate : ProofCertificate P) : KernelDerived P certificate :=
  certificate.proof

end CAP
