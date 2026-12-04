-- Locally compact groups: every neighbourhood of the identity in a locally compact, Hausdorff, totally disconnected group holds a compact open subgroup, SL(2, Z/2^n) has 3 * 2^(3n-2) elements, and the 2-adic integers have small subgroups.
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.Data.ZMod.Basic
import Mathlib.Topology.Separation.Regular
import Mathlib.RingTheory.ZMod.LocalRing
import Mathlib.Data.Nat.Totient
import Mathlib.Tactic.LinearCombination

open scoped Topology

/-- `SL(2, R)` is in bijection with the quadruples `(a, b, c, d)` with `a d - b c = 1`. -/
def SL2EquivQuad (R : Type*) [CommRing R] :
    Matrix.SpecialLinearGroup (Fin 2) R ≃
      {x : R × R × R × R // x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} where
  toFun A := ⟨((A : Matrix (Fin 2) (Fin 2) R) 0 0, (A : Matrix (Fin 2) (Fin 2) R) 0 1,
      (A : Matrix (Fin 2) (Fin 2) R) 1 0, (A : Matrix (Fin 2) (Fin 2) R) 1 1), by
    have := A.2; rw [Matrix.det_fin_two] at this; exact this⟩
  invFun x := ⟨!![x.1.1, x.1.2.1; x.1.2.2.1, x.1.2.2.2], by
    rw [Matrix.det_fin_two_of]; exact x.2⟩
  left_inv A := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  right_inv x := rfl

/-- Quadruples with `a` a unit. -/
noncomputable def quadUnitEquiv (R : Type*) [CommRing R] :
    {x : {x : R × R × R × R // x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} // IsUnit x.1.1} ≃
      Rˣ × R × R where
  toFun x := (x.2.unit, x.1.1.2.1, x.1.1.2.2.1)
  invFun y := ⟨⟨((y.1 : R), y.2.1, y.2.2, (↑y.1⁻¹ : R) * (1 + y.2.1 * y.2.2)), by
    simp only; rw [← mul_assoc, Units.mul_inv, one_mul]; ring⟩, y.1.isUnit⟩
  left_inv x := by
    obtain ⟨⟨⟨a, b, c, d⟩, h⟩, ha⟩ := x
    simp only at h ha
    ext
    · simp
    · simp
    · simp
    · simp only
      rw [Units.inv_mul_eq_iff_eq_mul, IsUnit.unit_spec]
      linear_combination -h
  right_inv y := by
    obtain ⟨u, b, c⟩ := y
    ext <;> simp

/-- Over a local ring, if `a d - b c = 1` and `a` is not a unit, then `b` is a unit. -/
theorem isUnit_b_of_not_isUnit_a {R : Type*} [CommRing R] [IsLocalRing R] {a b c d : R}
    (h : a * d - b * c = 1) (ha : ¬ IsUnit a) : IsUnit b := by
  have had : ¬ IsUnit (a * d) := fun h' => ha (isUnit_of_mul_isUnit_left h')
  have h1 : IsUnit (1 - a * d) :=
    (IsLocalRing.isUnit_or_isUnit_one_sub_self (a * d)).resolve_left had
  have : b * c = -(1 - a * d) := by rw [← h]; ring
  exact isUnit_of_mul_isUnit_left (this ▸ h1.neg)

/-- Quadruples with `a` not a unit, over a local ring: then `b` is a unit. -/
noncomputable def quadNonunitEquiv (R : Type*) [CommRing R] [IsLocalRing R] :
    {x : {x : R × R × R × R // x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} // ¬ IsUnit x.1.1} ≃
      {a : R // ¬ IsUnit a} × Rˣ × R where
  toFun x := (⟨x.1.1.1, x.2⟩, (isUnit_b_of_not_isUnit_a x.1.2 x.2).unit, x.1.1.2.2.2)
  invFun y := ⟨⟨((y.1 : R), (y.2.1 : R), (↑y.2.1⁻¹ : R) * (y.1 * y.2.2 - 1), y.2.2), by
    simp only; rw [← mul_assoc, Units.mul_inv, one_mul]; ring⟩, y.1.2⟩
  left_inv x := by
    obtain ⟨⟨⟨a, b, c, d⟩, h⟩, ha⟩ := x
    simp only at h ha
    ext
    · simp
    · simp
    · simp only
      rw [Units.inv_mul_eq_iff_eq_mul, IsUnit.unit_spec]
      linear_combination h
    · simp
  right_inv y := by
    obtain ⟨a, u, d⟩ := y
    ext <;> simp

theorem card_SL2_local (R : Type*) [CommRing R] [IsLocalRing R] [Fintype R] [DecidableEq R] :
    Nat.card (Matrix.SpecialLinearGroup (Fin 2) R) =
      Nat.card Rˣ * Nat.card R ^ 2 + (Nat.card R - Nat.card Rˣ) * Nat.card Rˣ * Nat.card R := by
  classical
  rw [Nat.card_congr (SL2EquivQuad R),
    Nat.card_congr (Equiv.sumCompl (fun x : {x : R × R × R × R //
      x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} => IsUnit x.1.1)).symm,
    Nat.card_sum, Nat.card_congr (quadUnitEquiv R), Nat.card_congr (quadNonunitEquiv R)]
  simp only [Nat.card_prod]
  have hnu : Nat.card {a : R // ¬ IsUnit a} = Nat.card R - Nat.card Rˣ := by
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype_compl, Nat.card_eq_fintype_card,
      Nat.card_eq_fintype_card]
    congr 1
    exact (Fintype.card_congr
      { toFun := fun u : Rˣ => (⟨u, u.isUnit⟩ : {a : R // IsUnit a})
        invFun := fun a => a.2.unit
        left_inv := fun u => by ext; simp
        right_inv := fun a => by ext; simp }).symm
  rw [hnu]; ring

#print axioms SL2EquivQuad
#print axioms quadUnitEquiv
#print axioms isUnit_b_of_not_isUnit_a
#print axioms quadNonunitEquiv
#print axioms card_SL2_local

/-- **van Dantzig's theorem.** In a topological group that is Hausdorff, locally compact
(the identity has a compact neighbourhood) and totally disconnected (its only connected
pieces are single points), every neighbourhood `U` of the identity contains a subgroup
that is both compact and open. -/
theorem exists_compact_open_subgroup_subset_nhds_one
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [LocallyCompactSpace G] [TotallyDisconnectedSpace G]
    {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ K : OpenSubgroup G, IsCompact (K : Set G) ∧ (K : Set G) ⊆ U := by
  obtain ⟨C, hCc, hC⟩ := WeaklyLocallyCompactSpace.exists_compact_mem_nhds (1 : G)
  obtain ⟨W, ⟨hWc, hW1⟩, hWsub⟩ :=
    (nhds_basis_isClopen (1 : G)).mem_iff.mp (Filter.inter_mem hU hC)
  have hWcpt : IsCompact W := hCc.of_isClosed_subset hWc.isClosed (hWsub.trans Set.inter_subset_right)
  obtain ⟨V, hV, hWV⟩ := compact_open_separated_mul_right hWcpt hWc.isOpen subset_rfl
  let S : Subgroup G :=
    { carrier := {g | ∀ w ∈ W, w * g ∈ W ∧ w * g⁻¹ ∈ W}
      mul_mem' := by
        intro a b ha hb w hw
        refine ⟨?_, ?_⟩
        · rw [← mul_assoc]; exact (hb _ (ha w hw).1).1
        · rw [mul_inv_rev, ← mul_assoc]; exact (ha _ (hb w hw).2).2
      one_mem' := by intro w hw; simpa using hw
      inv_mem' := by
        intro a ha w hw
        simpa [and_comm] using ha w hw }
  have hVS : V ∩ V⁻¹ ⊆ (S : Set G) := by
    intro g hg w hw
    exact ⟨hWV (Set.mul_mem_mul hw hg.1), hWV (Set.mul_mem_mul hw hg.2)⟩
  have hSn : (S : Set G) ∈ 𝓝 (1 : G) :=
    Filter.mem_of_superset (Filter.inter_mem hV (inv_mem_nhds_one G hV)) hVS
  let K : OpenSubgroup G := ⟨S, Subgroup.isOpen_of_mem_nhds S hSn⟩
  have hKW : (K : Set G) ⊆ W := fun g hg => by simpa using (hg 1 hW1).1
  exact ⟨K, hWcpt.of_isClosed_subset K.isClosed hKW, hKW.trans (hWsub.trans Set.inter_subset_left)⟩

/-- **The index of `K_n`.** For every `n ≥ 1` the group `SL(2, ℤ/2ⁿ)` of 2 by 2 tables
mod `2ⁿ` with determinant 1, whose size is the index of `K_n` in `SL(2, ℤ₂)`, has
exactly `3 · 2^(3n − 2)` elements: 6, 48, 384, 3072, … , each step 8 times the last. -/
theorem card_SL_two_zmod_two_pow (n : ℕ) (hn : 1 ≤ n) :
    Nat.card (Matrix.SpecialLinearGroup (Fin 2) (ZMod (2 ^ n))) = 3 * 2 ^ (3 * n - 2) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : NeZero n := ⟨by omega⟩
  rw [card_SL2_local, Nat.card_zmod, Nat.card_eq_fintype_card (α := (ZMod (2 ^ n))ˣ),
    ZMod.card_units_eq_totient, Nat.totient_prime_pow Nat.prime_two (by omega)]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have e1 : m + 1 - 1 = m := by omega
  have e2 : 3 * (m + 1) - 2 = 3 * m + 1 := by omega
  rw [e1, e2, pow_succ 2 m]
  have e3 : 2 ^ m * 2 - 2 ^ m * (2 - 1) = 2 ^ m := by omega
  rw [e3]
  ring

/-- **ℤ₂ has small subgroups.** Every neighbourhood of 0 in the 2-adic integers contains
a subgroup other than `{0}` (a ball `2ᵏ ℤ₂`), so ℤ₂ fails the no-small-subgroups test
that every Lie group passes. -/
theorem padicInt_two_has_small_subgroups
    {U : Set ℤ_[2]} (hU : U ∈ 𝓝 (0 : ℤ_[2])) :
    ∃ H : AddSubgroup ℤ_[2], H ≠ ⊥ ∧ (H : Set ℤ_[2]) ⊆ U := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  have h2 : ‖(2 : ℤ_[2])‖ < 1 := by
    have := PadicInt.norm_p (p := 2); push_cast at this; rw [this]; norm_num
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε h2
  refine ⟨AddSubgroup.zmultiples ((2 : ℤ_[2]) ^ k), ?_, ?_⟩
  · intro h
    have : (2 : ℤ_[2]) ^ k ∈ AddSubgroup.zmultiples ((2 : ℤ_[2]) ^ k) :=
      AddSubgroup.mem_zmultiples _
    rw [h, AddSubgroup.mem_bot] at this
    exact pow_ne_zero k two_ne_zero this
  · rintro x ⟨n, rfl⟩
    apply hball
    simp only [Metric.mem_ball, dist_zero_right]; rw [zsmul_eq_mul, norm_mul, norm_pow]
    calc ‖(n : ℤ_[2])‖ * ‖(2 : ℤ_[2])‖ ^ k ≤ 1 * ‖(2 : ℤ_[2])‖ ^ k := by
          gcongr; exact PadicInt.norm_le_one _
      _ < ε := by rw [one_mul]; exact hk

/-! Worked numbers from the card, checked exactly. -/

-- |SL(2, Z/2)| = 6 and |SL(2, Z/4)| = 48: the index of K_1 and of K_2.
example : ((Finset.univ : Finset (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2)).filter
    (fun x => x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1)).card = 6 := by decide
example : ((Finset.univ : Finset (ZMod 4 × ZMod 4 × ZMod 4 × ZMod 4)).filter
    (fun x => x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1)).card = 48 := by decide

-- The mistake: GL(2, Z/4) has 96 tables, not 48.
example : ((Finset.univ : Finset (ZMod 4 × ZMod 4 × ZMod 4 × ZMod 4)).filter
    (fun x => IsUnit (x.1 * x.2.2.2 - x.2.1 * x.2.2.1))).card = 96 := by decide

-- Trace-zero tables mod 2: 8 of the 16, the factor per step; 6 · 8 = 48, 48 · 8 = 384.
example : ((Finset.univ : Finset (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2)).filter
    (fun x => x.1 + x.2.2.2 = 0)).card = 8 := by decide
example : 3 * 2 ^ (3 * 2 - 2) = 6 * 8 ∧ 3 * 2 ^ (3 * 3 - 2) = 48 * 8 ∧
    3 * 2 ^ (3 * 4 - 2) = 3072 := by norm_num

-- The house table g = [[2, 1], [1, 1]]: g^3 and g^12 over the integers.
example : !![(2 : ℤ), 1; 1, 1] ^ 3 = !![13, 8; 8, 5] := by decide
example : !![(2 : ℤ), 1; 1, 1] ^ 12 = !![75025, 46368; 46368, 28657] := by decide

-- g^12 - I is divisible by 16 in every entry: g^12 lies in K_4.
example : (16 : ℤ) ∣ 75024 ∧ (16 : ℤ) ∣ 46368 ∧ (16 : ℤ) ∣ 28656 := by decide

-- g has order 3 mod 4, so g^3 lies in K_2.
example : !![(2 : ZMod 4), 1; 1, 1] ^ 3 = 1 ∧ !![(2 : ZMod 4), 1; 1, 1] ≠ 1 := by decide

#print axioms exists_compact_open_subgroup_subset_nhds_one
#print axioms card_SL_two_zmod_two_pow
#print axioms padicInt_two_has_small_subgroups
