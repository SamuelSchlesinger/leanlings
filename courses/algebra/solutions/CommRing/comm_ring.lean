import Ring.sub_distrib

namespace Algebra

theorem mul_rotate {R : Type _} [CommRing R] (a b c : R) : a * b * c = b * c * a := by
  rw [mul_assoc, CommRing.mul_comm]

theorem sq_expand {R : Type _} [CommRing R] (a b : R) : (a + b) * (a + b) = a * a + a * b + (a * b + b * b) := by
  rw [mul_add_mul, CommRing.mul_comm b a]

end Algebra
