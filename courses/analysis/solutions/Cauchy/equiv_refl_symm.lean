import Cauchy.neg_isCauchy

namespace Analysis
open MyRat

theorem equiv_refl (f : ℕ → MyRat) : CauchyEquiv f f := by
  intro ε hε
  refine ⟨0, fun n _ => ?_⟩
  rw [MyRat.sub_self, MyRat.abs_zero]
  exact hε

theorem equiv_symm {f g : ℕ → MyRat} (h : CauchyEquiv f g) : CauchyEquiv g f := by
  intro ε hε
  obtain ⟨N, hN⟩ := h ε hε
  refine ⟨N, fun n hn => ?_⟩
  rw [MyRat.abs_sub_comm]
  exact hN n hn

end Analysis
