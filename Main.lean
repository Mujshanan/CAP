import CAP.Core.Certificate
import CAP.Core.TrustBoundary

def main : IO Unit := do
  IO.println "CAP proof-certificate core loaded."
  IO.println "No external numerical result is accepted without a proof or an explicit trusted-checker boundary."
