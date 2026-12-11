theorem my_add_comm (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b

theorem my_add_assoc (a b c : Nat) : (a + b) + c = a + (b + c) := by
  exact Nat.add_assoc a b c

theorem add_zero_both (n : Nat) : 0 + n = n ∧ n + 0 = n := by
  exact ⟨Nat.zero_add n, Nat.add_zero n⟩

theorem my_le_trans (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c := by
  exact Nat.le_trans h1 h2

theorem add_le_add (a b c : Nat) (h : a ≤ b) : a + c ≤ b + c := by
  exact Nat.add_le_add_right h c

theorem le_antisymm' (a b : Nat) (h1 : a ≤ b) (h2 : b ≤ a) : a = b := by
  exact Nat.le_antisymm h1 h2

-- Automation alternatives (`omega` closes all six goals):
-- theorem my_add_comm_omega (a b : Nat) : a + b = b + a := by omega
-- theorem my_add_assoc_omega (a b c : Nat) : (a + b) + c = a + (b + c) := by omega
-- theorem add_zero_both_omega (n : Nat) : 0 + n = n ∧ n + 0 = n := by
--   constructor <;> omega
-- theorem my_le_trans_omega (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c := by omega
-- theorem add_le_add_omega (a b c : Nat) (h : a ≤ b) : a + c ≤ b + c := by omega
-- theorem le_antisymm'_omega (a b : Nat) (h1 : a ≤ b) (h2 : b ≤ a) : a = b := by omega
--
-- Manual induction alternatives:
-- theorem zero_add_ind (n : Nat) : 0 + n = n := by
--   induction n with
--   | zero => rfl
--   | succ k ih => rw [Nat.add_succ, ih]
-- theorem add_assoc_ind (a b c : Nat) : (a + b) + c = a + (b + c) := by
--   induction c with
--   | zero => rfl
--   | succ k ih => rw [Nat.add_succ, Nat.add_succ, Nat.add_succ, ih]
-- theorem add_le_add_ind (a b c : Nat) (h : a ≤ b) : a + c ≤ b + c := by
--   induction c with
--   | zero => exact h
--   | succ k ih => exact Nat.succ_le_succ ih
