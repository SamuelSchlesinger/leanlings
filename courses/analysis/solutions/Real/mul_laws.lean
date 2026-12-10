import Real.add_laws

namespace Analysis
open MyReal

theorem MyReal.mul_comm (x y : MyReal) : x * y = y * x := by
  induction x using MyReal.ind with | _ f hf =>
  induction y using MyReal.ind with | _ g hg =>
  rw [mul_mk, mul_mk]
  exact eq_of_equiv (equiv_of_eq (fun n => MyRat.mul_comm _ _))

theorem MyReal.mul_assoc (x y z : MyReal) : x * y * z = x * (y * z) := by
  induction x using MyReal.ind with | _ f hf =>
  induction y using MyReal.ind with | _ g hg =>
  induction z using MyReal.ind with | _ h hh =>
  rw [mul_mk, mul_mk, mul_mk, mul_mk]
  exact eq_of_equiv (equiv_of_eq (fun n => MyRat.mul_assoc _ _ _))

theorem MyReal.one_mul (x : MyReal) : 1 * x = x := by
  induction x using MyReal.ind with | _ f hf =>
  rw [one_def, mul_mk]
  exact eq_of_equiv (equiv_of_eq (fun n => MyRat.one_mul _))

theorem MyReal.mul_one (x : MyReal) : x * 1 = x := by
  rw [MyReal.mul_comm, MyReal.one_mul]

theorem MyReal.left_distrib (x y z : MyReal) : x * (y + z) = x * y + x * z := by
  induction x using MyReal.ind with | _ f hf =>
  induction y using MyReal.ind with | _ g hg =>
  induction z using MyReal.ind with | _ h hh =>
  rw [add_mk, mul_mk, mul_mk, mul_mk, add_mk]
  exact eq_of_equiv (equiv_of_eq (fun n => MyRat.left_distrib _ _ _))

end Analysis
