import Lake
open Lake DSL

package "LeanPractice" where
  version := v!"0.1.0"

@[default_target]
lean_lib «LeanPractice» where
  -- add library configuration options here
