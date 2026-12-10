theorem append_nil' (l : List α) : l ++ [] = l := by
  simp

theorem append_assoc' (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  simp

theorem length_append' (a b : List α) : (a ++ b).length = a.length + b.length := by
  simp

-- Induction alternatives (also good practice for `list3`):
-- theorem append_nil'_ind (l : List α) : l ++ [] = l := by
--   induction l with
--   | nil => rfl
--   | cons _ t ih => rw [List.cons_append, ih]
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
