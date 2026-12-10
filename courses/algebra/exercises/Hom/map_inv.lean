import Hom.map_one

namespace Algebra

/- # Homomorphisms preserve inverses

Preserving products also forces `f` to preserve inverses. Pay attention to
which group each operation lives in: inside `f.toFun (...)` is `G`; outside
is `H`. Together with `map_one`, inverse uniqueness in `H` gets you home.
-/
theorem map_inv {G H : Type _} [Group G] [Group H] (f : GroupHom G H) (a : G) : f.toFun a⁻¹ = (f.toFun a)⁻¹ := by
  sorry

end Algebra
