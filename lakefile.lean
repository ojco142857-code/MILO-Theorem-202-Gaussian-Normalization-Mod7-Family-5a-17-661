import Lake
open Lake DSL

package «Teorema202Normalized7» where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib «Teorema202Normalized7» where

lean_lib «Teorema202Normalized7Verificado» where
