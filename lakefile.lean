import Lake
open Lake DSL

package «cap» where
  version := v!"0.1.0"

lean_lib CAP

lean_exe cap where
  root := `Main
