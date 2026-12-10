import Ring.neg_zero

namespace Algebra

/- # Uniqueness of additive inverses

The additive mirror of `inv_eq_of_mul_eq_one` (using a `calc` chain like
`eq_inv_of_mul_eq_one` in `Group`): if `a + b = 0`, then `-a = b`.
-/
theorem neg_eq_of_add_eq_zero {R : Type _} [Ring R] (a b : R) (h : a + b = 0) : -a = b := by
  sorry

end Algebra
