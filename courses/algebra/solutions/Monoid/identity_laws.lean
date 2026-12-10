import Semigroup.reassoc_deep

namespace Algebra

theorem bool_one : (1 : Bool) = true := by
  rfl

theorem one_idempotent {M : Type _} [Monoid M] : (1 : M) * 1 = 1 := by
  rw [mul_one]

end Algebra
