import AlgebraLib.Prelude

namespace Algebra

theorem bool_and : (true * false : Bool) = false := by
  rfl

theorem bool_comm : ∀ a b : Bool, a * b = b * a := by
  decide

theorem bool_assoc : ∀ a b c : Bool, a * b * c = a * (b * c) := by
  decide

end Algebra
