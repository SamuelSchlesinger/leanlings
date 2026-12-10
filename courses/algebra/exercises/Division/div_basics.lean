/- # Division notation in a group

In a group, division is shorthand for right-multiplying by an inverse:

  `div_eq : a / b = a * b⁻¹`

Unfold `/` with `div_eq` and simplify using the `Group` lemmas already in
scope. Every group element is invertible, so no nonzero guard is needed.
-/
import CommGroup.comm_rearrange

namespace Algebra

-- Dividing an element by itself gives `1`.
theorem div_self {G : Type _} [Group G] (a : G) : a / a = 1 := by
  sorry

-- Dividing by `1` leaves `a` unchanged.
theorem div_one {G : Type _} [Group G] (a : G) : a / 1 = a := by
  sorry

-- The reciprocal of `a` is `a⁻¹`.
theorem one_div {G : Type _} [Group G] (a : G) : 1 / a = a⁻¹ := by
  sorry

end Algebra
