import Hom.map_mul_inv

namespace Algebra

/- # Homomorphisms preserve division

Expand `/` on both sides with `div_eq` and reuse `map_mul_inv`.
-/
theorem map_div {G H : Type _} [Group G] [Group H] (f : GroupHom G H) (a b : G) : f.toFun (a / b) = f.toFun a / f.toFun b := by
  sorry

end Algebra
