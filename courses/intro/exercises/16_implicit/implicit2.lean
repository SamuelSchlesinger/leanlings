/- # Implicit Arguments 2: Type Class Constraints

  Note: `[BEq α]` (square brackets) is different from `{α : Type}`
  (curly braces); both are filled in automatically, but in different ways:
  - `{α : Type}`: Lean infers the type from usage
  - `[BEq α]`: Lean finds a type class *instance* automatically

  Square brackets `[...]` pass type class instances:

    def printTwice [ToString α] (x : α) : String :=
      toString x ++ ", " ++ toString x

  Lean treats an unbound lowercase Greek letter like `α` as an implicit
  type parameter automatically, so writing `{α : Type}` is optional here.
  This works with any type that has a `ToString` instance.

  TODO: Implement these polymorphic functions using type class constraints.
-/

-- Check if a list contains an element (needs BEq)
def myContains [BEq α] (x : α) (l : List α) : Bool := sorry

-- Remove duplicates, keeping each value's last occurrence and preserving order
-- (needs BEq). For example: myDedup [1, 2, 1, 3, 2] = [1, 3, 2].
def myDedup [BEq α] (l : List α) : List α := sorry
