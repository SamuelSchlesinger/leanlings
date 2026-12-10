theorem my_le_trans (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c := by
  exact Nat.le_trans h1 h2

theorem add_le_add (a b c : Nat) (h : a ≤ b) : a + c ≤ b + c := by
  exact Nat.add_le_add_right h c

theorem le_double (n : Nat) : n ≤ 2 * n := by
  omega

theorem le_antisymm' (a b : Nat) (h1 : a ≤ b) (h2 : b ≤ a) : a = b := by
  exact Nat.le_antisymm h1 h2

-- All four goals are also closed by `omega`.
