/- # List Proofs 2: Map and Reverse

  More standard `List` lemmas:
  - `List.length_map`: `(l.map f).length = l.length`
  - `List.map_id`: `l.map id = l`
  - `List.length_reverse`: `l.reverse.length = l.length`

  `simp` closes all three directly. For extra practice, try proving
  `map_length` and `map_id'` by `induction l with`.

  TODO: Prove these properties (by `simp`, explicit lemmas, or `induction`).
-/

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
