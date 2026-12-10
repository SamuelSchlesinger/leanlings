import Real.Mul

namespace Analysis
open MyReal

theorem MyReal.add_comm (x y : MyReal) : x + y = y + x := by
  induction x using MyReal.ind with | _ f hf =>
  induction y using MyReal.ind with | _ g hg =>
  rw [add_mk, add_mk]
  exact eq_of_equiv (equiv_of_eq (fun n => MyRat.add_comm _ _))

theorem MyReal.add_assoc (x y z : MyReal) : x + y + z = x + (y + z) := by
  induction x using MyReal.ind with | _ f hf =>
  induction y using MyReal.ind with | _ g hg =>
  induction z using MyReal.ind with | _ h hh =>
  rw [add_mk, add_mk, add_mk, add_mk]
  exact eq_of_equiv (equiv_of_eq (fun n => MyRat.add_assoc _ _ _))

theorem MyReal.zero_add (x : MyReal) : 0 + x = x := by
  induction x using MyReal.ind with | _ f hf =>
  rw [zero_def, add_mk]
  exact eq_of_equiv (equiv_of_eq (fun n => MyRat.zero_add _))

theorem MyReal.add_zero (x : MyReal) : x + 0 = x := by
  rw [MyReal.add_comm, MyReal.zero_add]

theorem MyReal.neg_add_cancel (x : MyReal) : -x + x = 0 := by
  induction x using MyReal.ind with | _ f hf =>
  rw [neg_mk, add_mk, zero_def]
  exact eq_of_equiv (equiv_of_eq (fun n => MyRat.neg_add_cancel _))

end Analysis
