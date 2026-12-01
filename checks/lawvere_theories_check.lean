-- Lawvere theories: in the theory of vector spaces over the two-element field the n-ary operations are the 2^n linear forms on F2^n, an arrow from k to n is exactly a list of n arrows from k to 1, and the commutative-monoid operations whose counts add to at most 3 number C(n + 3, 3).
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Set.Card
import Mathlib.Data.Sym.NatCard
import Mathlib.Data.Finsupp.Multiset
import Mathlib.LinearAlgebra.StdBasis

/-- In the Lawvere theory of vector spaces over the two-element field F2, the n-ary
operations (the arrows from n to 1) are the linear forms on F2^n, and there are exactly
2^n of them: one for each choice of which of the n inputs to add. -/
theorem card_nary_operations_F2 (n : ℕ) :
    Nat.card (Module.Dual (ZMod 2) (Fin n → ZMod 2)) = 2 ^ n := by
  rw [Nat.card_congr (Module.piEquiv (Fin n) (ZMod 2) (ZMod 2)).toEquiv.symm,
    Nat.card_eq_fintype_card, Fintype.card_fun, ZMod.card, Fintype.card_fin]

/-- The object n of the theory is a product of n copies of 1: every list of n arrows from k
to 1 comes from exactly one arrow from k to n followed by the projections π_1, ..., π_n. -/
theorem arrow_to_n_is_list_of_n_operations (k n : ℕ) :
    Function.Bijective
      (fun g : (Fin k → ZMod 2) →ₗ[ZMod 2] (Fin n → ZMod 2) =>
        fun i : Fin n => (LinearMap.proj i : (Fin n → ZMod 2) →ₗ[ZMod 2] ZMod 2).comp g) := by
  constructor
  · intro f g h
    refine LinearMap.ext fun x => funext fun i => ?_
    have := congrArg (fun F => F i x) h
    simpa using this
  · intro f
    refine ⟨LinearMap.pi f, ?_⟩
    funext i
    exact LinearMap.proj_pi f i

/-- For commutative monoids the n-ary operations are the sums a_1 x_1 + ... + a_n x_n, one
for each list (a_1, ..., a_n) in N^n; those whose counts add to at most 3 number C(n + 3, 3). -/
theorem card_monoid_operations_sum_le_three (n : ℕ) :
    {a : Fin n → ℕ | ∑ i, a i ≤ 3}.ncard = (n + 3).choose 3 := by
  rw [← Nat.card_coe_set_eq]
  let e1 : {a : Fin n → ℕ | ∑ i, a i ≤ 3} ≃ {b : Fin (n + 1) → ℕ // ∑ i, b i = 3} :=
    { toFun := fun a => ⟨Fin.cons (3 - ∑ i, a.1 i) a.1, by
        have h : ∑ i, a.1 i ≤ 3 := a.2
        rw [Fin.sum_cons]; omega⟩
      invFun := fun b => ⟨Fin.tail b.1, by
        have h := b.2
        rw [Fin.sum_univ_succ] at h
        show ∑ i, Fin.tail b.1 i ≤ 3
        simp only [Fin.tail]; omega⟩
      left_inv := fun a => by
        apply Subtype.ext
        simp
      right_inv := fun b => by
        apply Subtype.ext
        have h := b.2
        rw [Fin.sum_univ_succ] at h
        have h0 : 3 - ∑ i, Fin.tail b.1 i = b.1 0 := by simp only [Fin.tail]; omega
        simp only [h0]
        exact Fin.cons_self_tail b.1 }
  rw [Nat.card_congr (e1.trans (Sym.equivNatSumOfFintype (Fin (n + 1)) 3).symm),
    Sym.natCard_sym_eq_choose, Nat.card_eq_fintype_card, Fintype.card_fin]
  congr 1

-- Four binary operations: one bit row per input, 2 rows of 2 choices.
example : Fintype.card (Fin 2 → ZMod 2) = 4 := by decide
-- The values of x + y at (x, y) = 00, 10, 01, 11 are 0, 1, 1, 0.
example : [((0 : ZMod 2), (0 : ZMod 2)), (1, 0), (0, 1), (1, 1)].map (fun p => p.1 + p.2)
    = [0, 1, 1, 0] := by decide
-- 16 arrows from 2 to 2 (2-by-2 bit matrices), and 16 × 16 = 256 composites.
example : Fintype.card (Matrix (Fin 2) (Fin 2) (ZMod 2)) = 16 := by decide
example : 16 * 16 = 256 := by norm_num
-- Brute force for n = 4: 16 linear forms among 2^(2^4) = 65,536 functions.
example : 2 ^ 2 ^ 4 = 65536 := by norm_num
-- The model F2^3: M(0), ..., M(3) have 1, 8, 64, 512 elements.
example : Fintype.card (Fin 3 → ZMod 2) = 8 := by decide
example : (List.range 4).map (8 ^ ·) = [1, 8, 64, 512] := by decide
-- Parity of the blocks u = (1,0,1) and w = (1,1,0) is (0,1,1).
example : (![1, 0, 1] + ![1, 1, 0] : Fin 3 → ZMod 2) = ![0, 1, 1] := by decide
-- Z/4 is no model: 1 + 1 = 2, not 0.
example : (1 + 1 : ZMod 4) = 2 ∧ (1 + 1 : ZMod 4) ≠ 0 := by decide
-- Monoid counts C(4,3), C(5,3), C(6,3) = 4, 10, 20.
example : Nat.choose 4 3 = 4 ∧ Nat.choose 5 3 = 10 ∧ Nat.choose 6 3 = 20 := by decide
-- The 10 binary monoid operations collapse to 4 once x + x = 0.
example : ((Finset.range 4 ×ˢ Finset.range 4).filter (fun p => p.1 + p.2 ≤ 3)).card = 10 := by decide
example : (((Finset.range 4 ×ˢ Finset.range 4).filter (fun p => p.1 + p.2 ≤ 3)).image
    (fun p => (p.1 % 2, p.2 % 2))).card = 4 := by decide

#print axioms card_nary_operations_F2
#print axioms arrow_to_n_is_list_of_n_operations
#print axioms card_monoid_operations_sum_le_three
