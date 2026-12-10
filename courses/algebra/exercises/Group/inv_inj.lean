import Group.inv_inv

namespace Algebra

/- # Inversion is injective

An invertible map cannot send two distinct elements to the same output. Reuse
`inv_inv` to get back from `a⁻¹ = b⁻¹` to `a = b`.
-/
theorem inv_inj {G : Type _} [Group G] (a b : G) (h : a⁻¹ = b⁻¹) : a = b := by
  sorry

end Algebra
