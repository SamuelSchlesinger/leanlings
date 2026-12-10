/- # Type Classes 1: Using Type Classes

  Type classes provide overloaded operations:

  - `ToString α`: convert to `String` via `toString`
  - `Repr α`: display with `#eval` via `repr`
  - `BEq α`: equality check via `==`

  You can add these automatically with `deriving`:

    structure Foo where
      x : Nat
      deriving Repr, BEq

  Or define instances manually:

    instance : ToString Foo where
      toString f := s!"Foo({f.x})"

  To pattern match directly inside an `instance` block, drop `:=` and write
  `toString` followed by `| .red => ...` clauses (or keep `:=` with `fun | ...`).

  TODO: Add a `ToString` instance for `Color`. Return the lowercase
  names "red", "green", and "blue" for the corresponding constructors.
-/

inductive Color where
  | red
  | green
  | blue
  deriving Repr, BEq

instance : ToString Color where
  toString := sorry
