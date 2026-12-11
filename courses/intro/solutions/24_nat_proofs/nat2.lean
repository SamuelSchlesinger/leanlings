def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

theorem sumTo_formula (n : Nat) : 2 * sumTo n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc 2 * sumTo (k + 1)
        _ = 2 * (sumTo k + (k + 1)) := rfl
        _ = 2 * sumTo k + 2 * (k + 1) := Nat.mul_add 2 (sumTo k) (k + 1)
        _ = k * (k + 1) + 2 * (k + 1) := by rw [ih]
        _ = (k + 2) * (k + 1) := (Nat.add_mul k 2 (k + 1)).symm
        _ = (k + 1) * (k + 2) := Nat.mul_comm (k + 2) (k + 1)

theorem sumTo_mono (n : Nat) : sumTo n ≤ sumTo (n + 1) := by
  simp [sumTo]
