import Rat.Ops

namespace Analysis
open MyRat

theorem MyRat.add_comm (x y : MyRat) : x + y = y + x := by
  induction x using ind with | _ a b hb =>
  induction y using ind with | _ c d hd =>
  rw [add_mk, add_mk, mk_eq]; grind

theorem MyRat.add_assoc (x y z : MyRat) : x + y + z = x + (y + z) := by
  induction x using ind with | _ a b hb =>
  induction y using ind with | _ c d hd =>
  induction z using ind with | _ e f hf =>
  rw [add_mk, add_mk, add_mk, add_mk, mk_eq]; grind

theorem MyRat.zero_add (x : MyRat) : 0 + x = x := by
  induction x using ind with | _ a b hb =>
  rw [zero_def, add_mk, mk_eq]; grind

theorem MyRat.add_zero (x : MyRat) : x + 0 = x := by
  rw [MyRat.add_comm, MyRat.zero_add]

theorem MyRat.neg_add_cancel (x : MyRat) : -x + x = 0 := by
  induction x using ind with | _ a b hb =>
  rw [neg_mk, add_mk, zero_def, mk_eq]; grind

theorem MyRat.neg_neg (x : MyRat) : - -x = x := by
  induction x using ind with | _ a b hb =>
  rw [neg_mk, neg_mk, mk_eq]; grind

end Analysis
