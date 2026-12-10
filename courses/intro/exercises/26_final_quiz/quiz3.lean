/- # Final Quiz: The Complete Picture

  This capstone exercise tests everything you've learned:
  recursive types, structural recursion, induction proofs,
  existentials, and tactic automation. Work through the four parts
  in order and check each definition before proving facts about it.

  The last theorem uses `A ↔ B` (type `<->` or `\iff`), read "A if and only
  if B". To prove it, use `constructor`: one goal is `A → B`, the other
  is `B → A`. Introduce the assumption in each direction, just as
  you did when proving implications earlier.

  Tree induction has two recursive hypotheses, one per subtree:

    induction t with
    | leaf => ...
    | node l v r ihl ihr => ...

  `ihl` proves the property for `l`; `ihr` proves it for `r`.
  Compare their types with the two recursive calls in your function.

  When defining a function with pattern clauses directly under `def`
  (like `Tree.size`), remove `:=` before `sorry`. Inside a `theorem Tree.foo`
  proof, names in the `Tree` namespace (`size`, `mirror`, etc.) are in scope
  without the `Tree.` prefix.

  TODO: Complete all definitions and proofs.
-/

-- =============================================
-- Part 1: Types & Functions (Units 6, 7)
-- =============================================

-- A binary tree that stores values at internal nodes.
inductive Tree (α : Type) where
  | leaf : Tree α
  | node (left : Tree α) (value : α) (right : Tree α) : Tree α
  deriving Repr, BEq

-- 1. Count the value-carrying `node` constructors. A `leaf` contributes 0.
def Tree.size : Tree α → Nat := sorry

-- 2. Collect the left subtree's values, then this node's value, then
--    the right subtree's values. A leaf contributes an empty list.
def Tree.toList : Tree α → List α := sorry

-- 3. Mirror a tree: swap left and right subtrees recursively.
def Tree.mirror : Tree α → Tree α := sorry

-- 4. Compute the depth (maximum number of `node`s from root to leaf).
--    A leaf has depth 0, so `(.node .leaf 1 .leaf).depth = 1` and
--    `sampleTree.depth = 2`.
def Tree.depth : Tree α → Nat := sorry

-- =============================================
-- Part 2: Simple Proofs (Units 8, 9, 10)
-- =============================================

-- 5. A leaf has size 0.
theorem Tree.size_leaf : (Tree.leaf : Tree α).size = 0 := by
  sorry

-- 6. toList of a leaf is empty.
theorem Tree.toList_leaf : (Tree.leaf : Tree α).toList = [] := by
  sorry

-- 7. A sample tree for testing.
def sampleTree : Tree Nat :=
  .node (.node .leaf 1 .leaf) 2 (.node .leaf 3 .leaf)

-- 8. Prove the size of the sample tree.
theorem sample_size : sampleTree.size = 3 := by
  sorry

-- 9. A node always has size ≥ 1.
--    Unfold `size` and use linear arithmetic.
theorem Tree.size_node_pos (l : Tree α) (v : α) (r : Tree α) :
    (Tree.node l v r).size ≥ 1 := by
  sorry

-- =============================================
-- Part 3: Induction (Units 11, 24, 25)
-- =============================================

-- 10. Mirroring preserves size.
--     Use tree induction on `t`, then simplify using both induction hypotheses.
theorem Tree.size_mirror (t : Tree α) : t.mirror.size = t.size := by
  sorry

-- 11. Mirroring preserves depth.
--     Hint: `Nat.max_comm` swaps the arguments of `max`.
theorem Tree.depth_mirror (t : Tree α) : t.mirror.depth = t.depth := by
  sorry

-- 12. Mirror is its own inverse: mirroring twice gives back
--     the original tree.
theorem Tree.mirror_mirror (t : Tree α) : t.mirror.mirror = t := by
  sorry

-- 13. The length of toList equals the size.
theorem Tree.toList_length (t : Tree α) : t.toList.length = t.size := by
  sorry

-- 14. Depth is always ≤ size.
theorem Tree.depth_le_size (t : Tree α) : t.depth ≤ t.size := by
  sorry

-- =============================================
-- Part 4: Existentials & Iff (Units 20, 21)
-- =============================================

-- 15. A node tree always contains at least one element.
--     Provide a witness and prove it's in the list.
--     `x ∈ xs` means that x occurs in the list xs (type \in for ∈).
--     For example, `example (x : α) : x ∈ [x] := by simp`.
--     `simp` also splits membership in an append into membership in
--     either list. Choose a witness, then unfold `Tree.toList` with simp.
theorem Tree.node_has_element (l : Tree α) (v : α) (r : Tree α) :
    ∃ x, x ∈ (Tree.node l v r).toList := by
  sorry

-- 16. A tree has size 0 if and only if it is a leaf.
--     Use `constructor` to split `↔` into two directions.
--     In the forward direction, `cases t` exposes a node contradiction with
--     `simp [size] at h` (rewriting inside a hypothesis instead of the goal).
theorem Tree.size_zero_iff_leaf (t : Tree α) : t.size = 0 ↔ t = .leaf := by
  sorry

-- =============================================
