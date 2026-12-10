/- # Type Classes 2: Defining Instances

  You can define your own type classes:

    class Describable (α : Type) where
      describe : α → String

  And provide instances for specific types:

    instance : Describable Nat where
      describe n := s!"the number {n}"

  Note: a custom `class` puts its method in its own namespace, so outside the
  instance you call `Describable.describe x` (or `open Describable in describe x`).
  Drop `:=` inside `instance` to write pattern-match clauses (`| a, b => ...`).

  TODO: 1. Implement the `BEq` instance for `Suit`. Two values should be equal
           exactly when they use the same constructor.
        2. Implement the `Describable` instance for `Suit`, returning "Hearts",
           "Diamonds", "Clubs", and "Spades" respectively.
-/

inductive Suit where
  | hearts
  | diamonds
  | clubs
  | spades
  deriving Repr

class Describable (α : Type) where
  describe : α → String

instance : BEq Suit where
  beq := sorry

instance : Describable Suit where
  describe := sorry
