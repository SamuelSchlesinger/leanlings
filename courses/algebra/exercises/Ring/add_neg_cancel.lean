/- # Right additive inverse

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

Because addition is commutative, `a + -a = 0` follows immediately from
`Ring.neg_add_cancel`.
-/
import Hom.map_div

namespace Algebra

theorem add_neg_cancel {R : Type _} [Ring R] (a : R) : a + -a = 0 := by
  sorry

end Algebra
