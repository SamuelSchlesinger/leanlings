/- # List Proofs 1: Library Lemmas

  A warm-up on standard `List` lemmas before proving properties of a custom
  function in `list2`:
  - `List.append_assoc`:   `(a ++ b) ++ c = a ++ (b ++ c)`
  - `List.length_append`:  `(a ++ b).length = a.length + b.length`
  - `List.length_map`:     `(l.map f).length = l.length`
  - `List.map_id`:         `l.map id = l`
  - `List.length_reverse`: `l.reverse.length = l.length`

  `simp` knows all of these, so it closes each goal directly. For extra
  practice, try proving the append and `map` laws by `induction` on the first
  list argument instead.

  TODO: Prove these properties (by `simp`, explicit lemmas, or `induction`).
-/

-- Append is associative
theorem append_assoc' (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  sorry

-- Length of append
theorem length_append' (a b : List α) : (a ++ b).length = a.length + b.length := by
  sorry

-- Mapping preserves length
theorem map_length (f : α → β) (l : List α) :
    (l.map f).length = l.length := by
  sorry

-- Mapping id does nothing
theorem map_id' (l : List α) : l.map id = l := by
  sorry

-- Reverse preserves length
theorem reverse_length (l : List α) : l.reverse.length = l.length := by
  sorry
