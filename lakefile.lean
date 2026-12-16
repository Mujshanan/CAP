import Lake
open Lake DSL

package «cap» where
  version := v!"0.1.0"

@[default_target]
lean_lib CAP

@[default_target]
lean_exe cap where
  root := `Main
