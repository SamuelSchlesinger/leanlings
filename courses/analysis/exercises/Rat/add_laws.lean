import Rat.Ops

namespace Analysis
open MyRat

/- # Rat world: the arithmetic laws of ℚ

`Rat.Ops` gives every operation on `MyRat`. The unit notes show the pattern:
choose representatives, compute the operations with the `_mk` lemmas, turn
the equation of rationals into one of integers, and close it. Read the
integer equation before letting automation check it.

Additive group laws for ℚ: prove `add_comm`, `add_assoc`, `zero_add`,
`neg_add_cancel`, and `neg_neg` via representatives, and derive `add_zero`
directly from earlier laws without returning to fractions. -/

/- Commutativity of addition. -/
theorem MyRat.add_comm (x y : MyRat) : x + y = y + x := by
  sorry

/- Associativity of addition. -/
theorem MyRat.add_assoc (x y z : MyRat) : x + y + z = x + (y + z) := by
  sorry

/- `0 + x = x`. The number `0` is itself a fraction. -/
theorem MyRat.zero_add (x : MyRat) : 0 + x = x := by
  sorry

/- `x + 0 = x`. This follows directly from `add_comm` and `zero_add`,
without returning to representatives. -/
theorem MyRat.add_zero (x : MyRat) : x + 0 = x := by
  sorry

/- `-x + x = 0`. -/
theorem MyRat.neg_add_cancel (x : MyRat) : -x + x = 0 := by
  sorry

/- `- -x = x`. -/
theorem MyRat.neg_neg (x : MyRat) : - -x = x := by
  sorry

end Analysis
