theorem exists_left (P Q : Nat → Prop) (h : ∃ n, P n ∧ Q n) : ∃ m, P m := by
  let ⟨n, hn⟩ := h
  exact ⟨n, hn.left⟩

theorem exists_shift (P : Nat → Prop) (h : ∃ n, P (n + 1)) :
    ∃ m, m > 0 ∧ P m := by
  let ⟨n, hn⟩ := h
  exact ⟨n + 1, ⟨by omega, hn⟩⟩
