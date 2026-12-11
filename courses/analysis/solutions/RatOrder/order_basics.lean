import Rat.mul_inv_cancel

namespace Analysis
open MyRat

theorem MyRat.lt_irrefl (x : MyRat) : ¬ x < x := by
  induction x using ind with | _ a b hb =>
  rw [lt_mk]; omega

theorem MyRat.lt_trichotomy (x y : MyRat) : x < y ∨ x = y ∨ y < x := by
  induction x using ind with | _ a b hb =>
  induction y using ind with | _ c d hd =>
  simp only [lt_mk, mk_eq]; omega

theorem MyRat.le_refl (x : MyRat) : x ≤ x := by
  induction x using ind with | _ a b hb =>
  rw [le_mk]; omega

end Analysis
