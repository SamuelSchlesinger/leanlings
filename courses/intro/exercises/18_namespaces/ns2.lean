/- # Namespaces 2: Sections and Variables

  `section` with `variable` lets you share common parameters across definitions:

    section
      variable {α : Type} [BEq α]

      def startsWith (x : α) : List α → Bool
        | []     => false
        | h :: _ => h == x

      def bothEqual (a b : α) : Bool :=
        a == b
    end

  Use `{α : Type}` (implicit) so callers do not have to pass the type argument
  by hand. A declaration includes only the section parameters it actually uses,
  including parameters needed by its type or type class instances. An unrelated
  definition such as `def answer : Nat := 42` would not acquire `α` or
  `[BEq α]` just because it is in this section.

  (Drop `:=` before writing `| [] => ...` clauses directly under `def`.)

  TODO: `myElem x xs` should say whether `x` occurs in `xs`.
  `myRemoveAll x xs` should remove every occurrence of `x`, leaving
  the other elements in their original order.
-/

section
  variable {α : Type} [BEq α]

  def myElem (x : α) : List α → Bool := sorry

  def myRemoveAll (x : α) : List α → List α := sorry
end
