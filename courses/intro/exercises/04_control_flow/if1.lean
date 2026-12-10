/- # Control Flow 1: If / Then / Else

  `if/then/else` is an expression in Lean: it always returns a value.

    if condition then value1 else value2

  Both branches must return the same type.

  For integers, you can compare with `<`, `>`, `<=`, `>=`, `==`.

  `Int` is the type of integers (..., -2, -1, 0, 1, 2, ...),
  unlike `Nat` which only includes non-negative numbers.
  Negate an `Int` with `-n`. When testing with `#eval`, wrap a
  negative argument in parentheses: `abs (-3)` (not `abs -3`, which
  parses as subtraction).

  TODO: Implement `abs` that returns the absolute value of an integer.
-/

def abs (n : Int) : Int := sorry
