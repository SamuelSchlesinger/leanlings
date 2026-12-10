import Field.mul_ne_zero

namespace Algebra

theorem mul_eq_zero {F : Type _} [Field F] (a b : F) (h : a * b = 0) : a = 0 ∨ b = 0 := by
  cases Classical.em (a = 0) with
  | inl ha => exact Or.inl ha
  | inr ha =>
    cases Classical.em (b = 0) with
    | inl hb => exact Or.inr hb
    | inr hb => exact absurd h (mul_ne_zero a b ha hb)

theorem mul_self_eq_zero {F : Type _} [Field F] (a : F) (h : a * a = 0) : a = 0 := by
  cases mul_eq_zero a a h with
  | inl ha => exact ha
  | inr ha => exact ha

end Algebra
