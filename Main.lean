import CAP.Core.Certificate
import CAP.Core.TrustBoundary
import CAP.Interop.GATTSInterface

def main : IO Unit := do
  IO.println "CAP proof-certificate core loaded."
  IO.println "GATTS proof-task interface loaded."
  IO.println "No external numerical result is accepted without a proof or an explicit trusted-checker boundary."
