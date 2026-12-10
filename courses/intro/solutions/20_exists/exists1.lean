theorem exists_gt_five : ∃ n : Nat, n > 5 := by
  exact ⟨6, by omega⟩

theorem exists_double : ∃ n : Nat, n + n = 10 := by
  exact ⟨5, rfl⟩

theorem exists_greater (n : Nat) : ∃ m : Nat, m > n := by
  exact ⟨n + 1, by omega⟩
