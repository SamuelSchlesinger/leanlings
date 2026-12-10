/- # Namespaces 1: Organizing Code

  Namespaces group related definitions:

    namespace Geometry
      def area (r : Float) : Float := 3.14159 * r * r
    end Geometry

    #eval Geometry.area 5.0  -- fully qualified

  `open` brings names into scope for a single declaration or expression:

    open Geometry in
    #eval area 5.0  -- no prefix needed

  TODO: Complete the namespace and use `open`.
-/

namespace MyMath
  def square (n : Nat) : Nat := sorry
  def cube (n : Nat) : Nat := sorry
end MyMath

-- Use `open MyMath in` before the body to access square and cube:
--   def foo (...) : ... :=
--     open MyMath in
--     ...use square, cube without prefix...
-- Return n squared plus n cubed; for example, sumOfPowers 2 = 4 + 8.
def sumOfPowers (n : Nat) : Nat := sorry
