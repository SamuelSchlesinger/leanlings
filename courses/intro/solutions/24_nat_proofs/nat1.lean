theorem my_add_comm (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b

theorem my_add_assoc (a b c : Nat) : (a + b) + c = a + (b + c) := by
  exact Nat.add_assoc a b c

theorem add_zero_both (n : Nat) : 0 + n = n ∧ n + 0 = n := by
  exact ⟨Nat.zero_add n, Nat.add_zero n⟩

-- Automation alternatives:
-- theorem my_add_comm (a b : Nat) : a + b = b + a := by omega
-- theorem my_add_assoc (a b c : Nat) : (a + b) + c = a + (b + c) := by omega
-- theorem add_zero_both (n : Nat) : 0 + n = n ∧ n + 0 = n := by
--   constructor <;> omega
--
-- Manual induction alternative for `0 + n = n`:
--   induction n with
--   | zero => rfl
--   | succ k ih => rw [Nat.add_succ, ih]
