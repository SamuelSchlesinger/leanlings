/- # Additive cancellation in a ring

A **ring** pairs a commutative additive group with a multiplicative `Monoid`
(e.g. integers or `2x2` matrices). Multiplication keeps the unqualified axioms
`mul_assoc`, `one_mul`, `mul_one`. All seven new axioms stay qualified:

  `Ring.add_assoc      : ∀ a b c, a + b + c = a + (b + c)`
  `Ring.zero_add       : ∀ a, 0 + a = a`
  `Ring.add_zero       : ∀ a, a + 0 = a`
  `Ring.neg_add_cancel : ∀ a, -a + a = 0`
  `Ring.add_comm       : ∀ a b, a + b = b + a`
  `Ring.left_distrib   : ∀ a b c, a * (b + c) = a * b + a * c`
  `Ring.right_distrib  : ∀ a b c, (a + b) * c = a * c + b * c`

Start by proving the additive counterparts of right inverse cancellation and
left/right cancellation from `Group`.
-/
import Hom.map_div

namespace Algebra

-- Commute `Ring.neg_add_cancel` to get `a + -a = 0`.
theorem add_neg_cancel {R : Type _} [Ring R] (a : R) : a + -a = 0 := by
  sorry

-- Additive mirror of `mul_left_cancel` using `-a` on the left.
theorem add_left_cancel {R : Type _} [Ring R] (a b c : R) (h : a + b = a + c) : b = c := by
  sorry

-- Commute the summands and reuse `add_left_cancel` (or mirror the `calc`).
theorem add_right_cancel {R : Type _} [Ring R] (a b c : R) (h : a + c = b + c) : a = b := by
  sorry

end Algebra
