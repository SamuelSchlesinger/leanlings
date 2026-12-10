theorem arith1 (a b : Nat) (h : a < b) : a + 1 ≤ b := by omega

theorem arith2 (a b : Nat) : a + b = b + a := by omega

theorem simp_example (l : List Nat) : l ++ [] = l := by simp

theorem decide_example : 2 < 5 := by decide
