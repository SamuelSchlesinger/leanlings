import Rat.add_laws

namespace Analysis
open MyRat

theorem MyRat.mul_comm (x y : MyRat) : x * y = y * x := by
  induction x using ind with | _ a b hb =>
  induction y using ind with | _ c d hd =>
  rw [mul_mk, mul_mk, mk_eq]; grind

theorem MyRat.mul_assoc (x y z : MyRat) : x * y * z = x * (y * z) := by
  induction x using ind with | _ a b hb =>
  induction y using ind with | _ c d hd =>
  induction z using ind with | _ e f hf =>
  rw [mul_mk, mul_mk, mul_mk, mul_mk, mk_eq]; grind

theorem MyRat.one_mul (x : MyRat) : 1 * x = x := by
  induction x using ind with | _ a b hb =>
  rw [one_def, mul_mk, mk_eq]; grind

theorem MyRat.mul_one (x : MyRat) : x * 1 = x := by
  rw [MyRat.mul_comm, MyRat.one_mul]

theorem MyRat.mul_zero (x : MyRat) : x * 0 = 0 := by
  induction x using ind with | _ a b hb =>
  rw [zero_def, mul_mk, mk_eq]; grind

end Analysis
