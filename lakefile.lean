import Lake
open Lake DSL

package «lean-kerr-stability» where
  version := v!"0.1.0"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.23.0"

lean_lib KerrFullStability where
  srcDir := "lean"
