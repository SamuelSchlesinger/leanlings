import Hom.map_inv

namespace Algebra

/- # Preserving `a * b⁻¹`

Combine `f.map_mul` with `map_inv`.
-/
theorem map_mul_inv {G H : Type _} [Group G] [Group H] (f : GroupHom G H) (a b : G) : f.toFun (a * b⁻¹) = f.toFun a * (f.toFun b)⁻¹ := by
  sorry

end Algebra
