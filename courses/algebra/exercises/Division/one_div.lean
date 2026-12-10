import Division.div_one

namespace Algebra

/- # Dividing `1` by `a`

Unfold `div_eq` to see `1 / a` equals `a⁻¹` in any group.
-/
theorem one_div {G : Type _} [Group G] (a : G) : 1 / a = a⁻¹ := by
  sorry

end Algebra
