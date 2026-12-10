/- # Structures 2: Using Fields

  For the `Person` structure defined below, `p.firstName` is a String
  and `p.age` is a Nat. Dot notation selects one field of a value.

  You can also create a modified copy with `{ s with field := val }`.
  Try this example after the Person declaration:

    def younger (p : Person) : Person := { p with age := 10 }

  It keeps both names and changes only the age. It produces a new
  value; the original `p` is unchanged.

  TODO: Implement all three functions; each has a comment
        saying what it should do.
-/

structure Person where
  firstName : String
  lastName : String
  age : Nat
  deriving BEq  -- auto-generates `==`

-- Return the first and last name separated by a single space,
-- e.g. "Jane" and "Doe" become "Jane Doe". (Join strings with `++`.)
def fullName (p : Person) : String := sorry

-- Return true if the person is at least 18 years old.
-- A comparison like `x >= 10` is a decidable proposition; Lean can convert
-- it to `Bool` here, or `decide (...)` makes that conversion explicit.
def isAdult (p : Person) : Bool := sorry

-- Return a new Person with age incremented by 1.
-- Use `{ p with ... }` to copy all fields except the one you change.
def birthday (p : Person) : Person := sorry
