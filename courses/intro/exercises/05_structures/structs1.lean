/- # Structures 1: Defining Structures

  Structures group related data together:

    structure Point where
      x : Float
      y : Float

  Create instances with named fields:
    { x := 1.0, y := 2.0 : Point }
  Or with the anonymous constructor `⟨...⟩` (type `\langle` / `\rangle` or `\<` / `\>`):
    (⟨1.0, 2.0⟩ : Point)

  When the expected type is already given (as in `def alice : Person := ...`),
  you can omit the `: Type` annotation inside the braces or parentheses.

  `deriving Repr` at the end lets `#eval` print values of this type
  (covered in detail in Unit 12).

  TODO: Create a Person named "Alice" who is 30 years old.
        Use either named fields or the anonymous constructor.
-/

structure Person where
  name : String
  age : Nat
  deriving Repr

def alice : Person := sorry
