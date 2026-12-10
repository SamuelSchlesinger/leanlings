import Rat.mul_laws

namespace Analysis
open MyRat

theorem MyRat.left_distrib (x y z : MyRat) : x * (y + z) = x * y + x * z := by
  induction x using ind with | _ a b hb =>
  induction y using ind with | _ c d hd =>
  induction z using ind with | _ e f hf =>
  rw [add_mk, mul_mk, mul_mk, mul_mk, add_mk, mk_eq]; grind

theorem MyRat.right_distrib (x y z : MyRat) : (x + y) * z = x * z + y * z := by
  rw [MyRat.mul_comm, MyRat.left_distrib, MyRat.mul_comm z x, MyRat.mul_comm z y]

end Analysis
