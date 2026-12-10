import Ring.neg_mul

namespace Algebra

/- # Product of two negatives

Why is "minus times minus equals plus" true in *every* ring? You now have both
sign rules (`neg_mul`, `mul_neg`) and double negation (`neg_neg`).
-/
theorem neg_mul_neg {R : Type _} [Ring R] (a b : R) : -a * -b = a * b := by
  sorry

end Algebra
