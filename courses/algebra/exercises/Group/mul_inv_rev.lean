import Group.inv_eq_of_mul_eq_one

namespace Algebra

/- # The socks-and-shoes law

To undo putting on socks (`a`) and then shoes (`b`), take off the shoes (`b⁻¹`)
first and then the socks (`a⁻¹`). The unreversed formula `a⁻¹ * b⁻¹` fails when
`*` is not commutative (for instance with permutations or invertible matrices).

Can you prove it using inverse uniqueness (`inv_eq_of_mul_eq_one`)?
-/
theorem mul_inv_rev {G : Type _} [Group G] (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := by
  sorry

end Algebra
