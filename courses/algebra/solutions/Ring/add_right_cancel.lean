import Ring.add_left_cancel

namespace Algebra

theorem add_right_cancel {R : Type _} [Ring R] (a b c : R) (h : a + c = b + c) : a = b := by
  rw [Ring.add_comm a c, Ring.add_comm b c] at h
  exact add_left_cancel c a b h

end Algebra
