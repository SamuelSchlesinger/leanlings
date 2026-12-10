/- # Induction 2: Induction on Lists

  Lists support induction too:

    induction l with
    | nil => ...          -- base case: empty list
    | cons h t ih => ...  -- inductive step: h :: t
                          -- ih is the hypothesis for t

  Notice that `α` is automatically treated as an implicit type variable
  without declaring `{α : Type}` (we cover implicit arguments in Unit 16).

  TODO: Prove that the length of two appended lists is the
        sum of their lengths.
-/

def myLength : List α → Nat
  | []     => 0
  | _ :: t => 1 + myLength t

-- Induct on `l1`, unfold `myLength` in each branch, and use `ih` plus
-- arithmetic reasoning (or `Nat.add_assoc`) to match both sides.
theorem myLength_append (l1 l2 : List α) :
    myLength (l1 ++ l2) = myLength l1 + myLength l2 := by
  sorry
