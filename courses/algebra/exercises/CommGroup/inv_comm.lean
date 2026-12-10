import CommGroup.mul_right_comm

namespace Algebra

/- # Inverses commute too

`a⁻¹` and `b⁻¹` are just elements of `G`; a single axiom applies directly.
-/
theorem inv_comm {G : Type _} [CommGroup G] (a b : G) : a⁻¹ * b⁻¹ = b⁻¹ * a⁻¹ := by
  sorry

end Algebra
