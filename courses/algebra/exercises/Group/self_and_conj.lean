import Group.eq_of_mul_inv

namespace Algebra

/- # Fixed-point laws and conjugation cancellation

In `Monoid`, `id_unique_right` needed `∀ a, a * e = a`. In a group, fixing even
a *single* element forces `b = 1`. That gives `map_one` for homomorphisms later.
-/

-- Only `1` fixes `a` on the right.
theorem mul_right_eq_self {G : Type _} [Group G] (a b : G) (h : a * b = a) : b = 1 := by
  sorry

-- Only `1` fixes `b` on the left.
theorem mul_left_eq_self {G : Type _} [Group G] (a b : G) (h : a * b = b) : a = 1 := by
  sorry

-- Cancel trailing conjugation `g⁻¹ * g` via `inv_mul_cancel_right`.
theorem conj_cancel {G : Type _} [Group G] (g a : G) : g * a * g⁻¹ * g = g * a := by
  sorry

end Algebra
