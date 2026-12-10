import Hom.map_inv

namespace Algebra

theorem map_mul_inv {G H : Type _} [Group G] [Group H] (f : GroupHom G H) (a b : G) : f.toFun (a * b⁻¹) = f.toFun a * (f.toFun b)⁻¹ := by
  rw [f.map_mul, map_inv]

theorem map_div {G H : Type _} [Group G] [Group H] (f : GroupHom G H) (a b : G) : f.toFun (a / b) = f.toFun a / f.toFun b := by
  rw [div_eq, div_eq, map_mul_inv]

end Algebra
