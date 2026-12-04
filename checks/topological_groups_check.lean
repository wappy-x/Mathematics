-- Topological groups: in a topological group every open subgroup is closed, the identity component is a closed normal subgroup, a coset space G/H is Hausdorff exactly when H is closed, and in the 2-adic integers the multiples of 2^k form an open and closed subgroup of index 2^k.
import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.GroupTheory.Index
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Topology.Algebra.ProperAction.Basic

open Topology

/-- In a topological group (multiplication and inverse both continuous), every open
subgroup is also closed, and the connected component of the identity is a closed
normal subgroup. -/
theorem open_subgroup_closed_and_identity_component_closed_normal
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] :
    (∀ H : Subgroup G, IsOpen (H : Set G) → IsClosed (H : Set G)) ∧
      ((Subgroup.connectedComponentOfOne G : Set G) = connectedComponent (1 : G) ∧
        IsClosed (Subgroup.connectedComponentOfOne G : Set G) ∧
        (Subgroup.connectedComponentOfOne G).Normal) := by
  refine ⟨fun H hH => H.isClosed_of_isOpen hH, rfl, isClosed_connectedComponent, ?_⟩
  refine ⟨fun n hn g => ?_⟩
  have hc : Continuous fun x : G => g * x * g⁻¹ := by fun_prop
  have := hc.image_connectedComponent_subset (1 : G)
  simp only [mul_one, mul_inv_cancel] at this
  exact this ⟨n, hn, rfl⟩

/-- In a topological group, the coset space `G ⧸ H` with the quotient topology is
Hausdorff exactly when the subgroup `H` is closed. -/
theorem quotient_hausdorff_iff_subgroup_closed
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] (H : Subgroup G) :
    T2Space (G ⧸ H) ↔ IsClosed (H : Set G) := by
  constructor
  · intro h
    exact QuotientGroup.t1Space_iff.mp inferInstance
  · intro h
    have : IsClosed (H : Set G) := h
    infer_instance

/-- In the 2-adic integers, the multiples of `2^k` (the ball of 2-adic size at most
`2^(-k)`) form an additive subgroup that is open, hence closed, and has exactly `2^k`
cosets. -/
theorem two_adic_ball_open_closed_index (k : ℕ) :
    IsOpen ((Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]) : Set ℤ_[2]) ∧
      IsClosed ((Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]) : Set ℤ_[2]) ∧
      (Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]).toAddSubgroup.index = 2 ^ k := by
  have hset : ((Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]) : Set ℤ_[2]) =
      Metric.closedBall (0 : ℤ_[2]) ((2 : ℝ) ^ (-k : ℤ)) := by
    ext x
    simp only [SetLike.mem_coe, Metric.mem_closedBall, dist_zero_right]
    have := PadicInt.norm_le_pow_iff_mem_span_pow (p := 2) x k
    push_cast at this
    exact this.symm
  refine ⟨?_, ?_, ?_⟩
  · rw [hset]
    exact IsUltrametricDist.isOpen_closedBall _ (zpow_ne_zero _ two_ne_zero)
  · rw [hset]
    exact Metric.isClosed_closedBall
  · have hker : (PadicInt.toZModPow (p := 2) k).toAddMonoidHom.ker =
        (Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]).toAddSubgroup := by
      ext x
      have := PadicInt.ker_toZModPow (p := 2) k
      push_cast at this
      rw [← this]
      simp [RingHom.mem_ker]
    rw [← hker, AddSubgroup.index_ker]
    have hs : Function.Surjective (PadicInt.toZModPow (p := 2) k) :=
      ZMod.ringHom_surjective _
    rw [AddMonoidHom.range_eq_top.mpr hs]
    simp [Nat.card_eq_fintype_card, ZMod.card]

/-! Whole-number worked examples from the card. -/

-- g = [[2, 1], [1, 1]] has determinant 1 and trace 3; the mirror m = [[0, 1], [1, 0]] has determinant -1.
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by
  simp [Matrix.det_fin_two]
example : Matrix.trace (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  simp [Matrix.trace, Fin.sum_univ_two]
example : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ).det = -1 := by
  simp [Matrix.det_fin_two]
-- the det < 0 piece is not a subgroup: m * m = I lands back in GL⁺.
example : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![0, 1; 1, 0] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
-- g⁻¹ = [[1, -1], [-1, 2]].
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, -1; -1, 2] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
-- kept to 12 binary digits, the ball 2^3 Z_2 holds 512 of the 4096 points, with 8 cosets,
-- and 3584 points lie outside it.
example : ((Finset.range 4096).filter (fun x => 8 ∣ x)).card = 512 := by decide +kernel
example : 4096 / 512 = 8 := by norm_num
example : ((Finset.range 4096).filter (fun x => ¬ 8 ∣ x)).card = 3584 := by decide +kernel
-- 4096 / 2^11 = 2 points remain in the smallest ball kept.
example : 4096 / 2 ^ 11 = 2 := by norm_num
-- all 32640 pairs of points below 256.
example : 256 * 255 / 2 = 32640 := by norm_num
-- the Pell pair (577, 408): 577^2 - 2 * 408^2 = 1.
example : (577 : ℤ) ^ 2 - 2 * 408 ^ 2 = 1 := by norm_num

#print axioms open_subgroup_closed_and_identity_component_closed_normal
#print axioms quotient_hausdorff_iff_subgroup_closed
#print axioms two_adic_ball_open_closed_index
