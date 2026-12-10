/- # Inductive Types 1: Enumerations

  Inductive types define a type with a fixed set of constructors:

    inductive Season where
      | spring
      | summer
      | autumn
      | winter

  Use pattern matching with `match d with` or shorthand equation clauses
  (dropping `:=` and the parameter name):

    def isWarm : Season → Bool
      | .spring => true
      | .summer => true
      | _ => false

  A leading `.` (like `.spring`) lets Lean infer the type's constructor when
  the expected type is known. Below, `open Direction in` brings `north`,
  `south`, `east`, and `west` into scope so both `north` and `.north` work
  (we cover `open` in Unit 18).

  TODO: Implement `opposite` that returns the opposite direction.
-/

inductive Direction where
  | north
  | south
  | east
  | west
  deriving Repr, BEq

open Direction in
def opposite (d : Direction) : Direction := sorry
