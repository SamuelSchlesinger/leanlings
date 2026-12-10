import Group.mul_eq_one_of_eq_inv

namespace Algebra

/- # Only `1` fixes `a` on the right

If `a * b = a` for even a *single* element `a`, then `b = 1`. Contrast this
with `id_unique_right` in `Monoid`, which needed `∀ a, a * e = a`. In a group,
you can reduce `a * b = a` to a cancellation problem.
-/
theorem mul_right_eq_self {G : Type _} [Group G] (a b : G) (h : a * b = a) : b = 1 := by
  sorry

end Algebra
