import Hom.map_inv

namespace Algebra

/- # Homomorphisms preserve division

Combine `f.map_mul` with `map_inv` to pull `f` through `a * b⁻¹`, then unfold
`/` via `div_eq` to transport the same result to division.
-/

-- Preserve `a * b⁻¹` directly using `f.map_mul` and `map_inv`.
theorem map_mul_inv {G H : Type _} [Group G] [Group H] (f : GroupHom G H) (a b : G) : f.toFun (a * b⁻¹) = f.toFun a * (f.toFun b)⁻¹ := by
  sorry

-- Expand `/` on both sides with `div_eq` and reuse `map_mul_inv`.
theorem map_div {G H : Type _} [Group G] [Group H] (f : GroupHom G H) (a b : G) : f.toFun (a / b) = f.toFun a / f.toFun b := by
  sorry

end Algebra
