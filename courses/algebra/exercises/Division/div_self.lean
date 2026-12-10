/- # Dividing by yourself

In a group, division is shorthand for right-multiplying by an inverse:

  `div_eq : a / b = a * b⁻¹`

Unfold `/` with `div_eq` and cancel. (Every group element is invertible, so
unlike a field later, no nonzero hypothesis is needed.)
-/
import CommGroup.mul_mul_mul_comm

namespace Algebra

theorem div_self {G : Type _} [Group G] (a : G) : a / a = 1 := by
  sorry

end Algebra
