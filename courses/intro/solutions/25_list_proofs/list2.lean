theorem map_length (f : α → β) (l : List α) :
    (l.map f).length = l.length := by
  simp

theorem map_id' (l : List α) : l.map id = l := by
  simp

theorem reverse_length (l : List α) : l.reverse.length = l.length := by
  simp

-- Induction alternatives:
-- theorem map_length_ind (f : α → β) (l : List α) : (l.map f).length = l.length := by
--   induction l with
--   | nil => rfl
--   | cons _ t ih => rw [List.map_cons, List.length_cons, List.length_cons, ih]
-- theorem map_id'_ind (l : List α) : l.map id = l := by
--   induction l with
--   | nil => rfl
--   | cons _ t ih => rw [List.map_cons, id_eq, ih]
