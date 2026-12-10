import CommGroup.mul_inv

namespace Algebra

/- # Swapping the first two factors

A workhorse lemma for commutative products: swap `a` and `b` while keeping the
right-associated shape `x * (y * c)`. Pass explicit arguments to
`CommGroup.mul_comm` so `rw` picks the inner product you want.
-/
theorem mul_left_comm {G : Type _} [CommGroup G] (a b c : G) : a * (b * c) = b * (a * c) := by
  sorry

end Algebra
