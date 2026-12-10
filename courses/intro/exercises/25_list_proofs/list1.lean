/- # List Proofs 1: Append Properties

  A quick warm-up on standard `List` lemmas before proving properties of
  custom functions in `list3`:
  - `List.append_nil`: `l ++ [] = l`
  - `List.append_assoc`: `(a ++ b) ++ c = a ++ (b ++ c)`
  - `List.length_append`: `(a ++ b).length = a.length + b.length`

  `simp` knows all of these, so it closes each goal directly. For extra
  practice, try proving them by `induction` on the first list instead.

  TODO: Prove these properties of `List` append.
-/

-- Appending nil on the right is identity
theorem append_nil' (l : List α) : l ++ [] = l := by
  sorry

-- Append is associative
theorem append_assoc' (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  sorry

-- Length of append
theorem length_append' (a b : List α) : (a ++ b).length = a.length + b.length := by
  sorry
