theorem append_assoc' (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  simp

theorem length_append' (a b : List α) : (a ++ b).length = a.length + b.length := by
  simp

theorem map_length (f : α → β) (l : List α) :
    (l.map f).length = l.length := by
  simp

theorem map_id' (l : List α) : l.map id = l := by
  simp

theorem reverse_length (l : List α) : l.reverse.length = l.length := by
  simp

-- Induction alternatives (good practice for `list2`):
-- theorem append_assoc'_ind (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
--   induction a with
--   | nil => rfl
--   | cons _ t ih => rw [List.cons_append, List.cons_append, List.cons_append, ih]
-- theorem length_append'_ind (a b : List α) : (a ++ b).length = a.length + b.length := by
--   induction a with
--   | nil => simp
--   | cons _ t ih =>
--     rw [List.cons_append, List.length_cons, List.length_cons, ih]
--     omega
-- theorem map_length_ind (f : α → β) (l : List α) : (l.map f).length = l.length := by
--   induction l with
--   | nil => rfl
--   | cons _ t ih => rw [List.map_cons, List.length_cons, List.length_cons, ih]
-- theorem map_id'_ind (l : List α) : l.map id = l := by
--   induction l with
--   | nil => rfl
--   | cons _ t ih => rw [List.map_cons, id_eq, ih]
