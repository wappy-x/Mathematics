-- CAT(0) spaces: in a complete geodesic space satisfying the CN inequality, shortest paths are unique, every bounded set has one smallest enclosing ball, and a finite group of isometries fixes a point.
import Mathlib.Topology.MetricSpace.IsometricSMul
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.UniformSpace.Cauchy
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic

/-! The card's CAT(0) hypothesis is written out as two conditions on a metric space `X`:

* `hgeod`, a geodesic space: any two points `y`, `z` are joined by a path `γ` with
  `γ 0 = y`, `γ (dist y z) = z` and `dist (γ s) (γ t) = |s - t|` on `[0, dist y z]`;
* `hCN`, the CN inequality: for every midpoint `m` of `y` and `z` and every point `x`,
  `d(x, m)^2 ≤ d(x, y)^2 / 2 + d(x, z)^2 / 2 - d(y, z)^2 / 4`.

CAT(0) gives CN at once (take `p = x`, `q = m` in the comparison test), so a theorem assumed
under CN holds in every CAT(0) space. -/

open Metric Set

/-- A midpoint, read off a geodesic at half its length. -/
lemma cat0_midpoint {X : Type*} [MetricSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (p q : X) : ∃ m : X, dist p m = dist p q / 2 ∧ dist m q = dist p q / 2 := by
  obtain ⟨γ, h0, h1, h⟩ := hgeod p q
  have hd : 0 ≤ dist p q := dist_nonneg
  have hA := h 0 ⟨le_rfl, hd⟩ (dist p q / 2) ⟨by linarith, by linarith⟩
  have hB := h (dist p q / 2) ⟨by linarith, by linarith⟩ (dist p q) ⟨hd, le_rfl⟩
  rw [h0] at hA
  rw [h1] at hB
  refine ⟨γ (dist p q / 2), ?_, ?_⟩
  · rw [hA, abs_of_nonpos (by linarith)]; ring
  · rw [hB, abs_of_nonpos (by linarith)]; ring

/-- Two smallest enclosing balls of the same radius have the same centre. -/
lemma cat0_seb_center_unique {X : Type*} [MetricSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (Q : Set X) (hne : Q.Nonempty) (c₁ c₂ : X) (r : ℝ)
    (h1 : Q ⊆ closedBall c₁ r) (h2 : Q ⊆ closedBall c₂ r)
    (hmin : ∀ c' : X, ∀ r' : ℝ, Q ⊆ closedBall c' r' → r ≤ r') : c₁ = c₂ := by
  obtain ⟨q0, hq0⟩ := hne
  have hr : 0 ≤ r := le_trans dist_nonneg (mem_closedBall.mp (h1 hq0))
  obtain ⟨m, hm1, hm2⟩ := cat0_midpoint hgeod c₁ c₂
  have hb : ∀ q ∈ Q, dist q m ^ 2 ≤ r ^ 2 - dist c₁ c₂ ^ 2 / 4 := by
    intro q hq
    have a1 := mem_closedBall.mp (h1 hq)
    have a2 := mem_closedBall.mp (h2 hq)
    have s1 : dist q c₁ ^ 2 ≤ r ^ 2 := pow_le_pow_left₀ dist_nonneg a1 2
    have s2 : dist q c₂ ^ 2 ≤ r ^ 2 := pow_le_pow_left₀ dist_nonneg a2 2
    have := hCN q c₁ c₂ m hm1 hm2
    linarith
  have hX0 : 0 ≤ r ^ 2 - dist c₁ c₂ ^ 2 / 4 := le_trans (sq_nonneg _) (hb q0 hq0)
  have hsub : Q ⊆ closedBall m (Real.sqrt (r ^ 2 - dist c₁ c₂ ^ 2 / 4)) := fun q hq =>
    mem_closedBall.mpr ((Real.le_sqrt dist_nonneg hX0).mpr (hb q hq))
  have h3 := (Real.le_sqrt hr hX0).mp (hmin m _ hsub)
  have h4 : dist c₁ c₂ ≤ 0 := by nlinarith [dist_nonneg (x := c₁) (y := c₂)]
  exact dist_le_zero.mp h4

/-- In a complete CN geodesic space a nonempty bounded set has a smallest enclosing ball. -/
lemma cat0_seb_exists {X : Type*} [MetricSpace X] [CompleteSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (Q : Set X) (hQ : Bornology.IsBounded Q) (hne : Q.Nonempty) :
    ∃ c : X, ∃ r : ℝ, Q ⊆ closedBall c r ∧
      ∀ c' : X, ∀ r' : ℝ, Q ⊆ closedBall c' r' → r ≤ r' := by
  obtain ⟨q0, hq0⟩ := hne
  set S : Set ℝ := {r | ∃ c, Q ⊆ closedBall c r} with hSdef
  have hSne : S.Nonempty := by
    obtain ⟨r, hr⟩ := hQ.subset_closedBall q0
    exact ⟨r, q0, hr⟩
  have hSlb : ∀ r ∈ S, 0 ≤ r := by
    rintro r ⟨c, hc⟩
    exact le_trans dist_nonneg (mem_closedBall.mp (hc hq0))
  have hSbdd : BddBelow S := ⟨0, hSlb⟩
  set R := sInf S with hRdef
  have hR0 : 0 ≤ R := le_csInf hSne hSlb
  have key : ∀ n : ℕ, ∃ c : X, ∃ r : ℝ, Q ⊆ closedBall c r ∧
      r ^ 2 < R ^ 2 + (1 / ((n : ℝ) + 1)) ^ 2 := by
    intro n
    have hε : 0 < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
    have hlt : R < Real.sqrt (R ^ 2 + (1 / ((n : ℝ) + 1)) ^ 2) :=
      (Real.lt_sqrt hR0).mpr (by nlinarith)
    obtain ⟨r, ⟨c, hc⟩, hr⟩ := exists_lt_of_csInf_lt hSne hlt
    exact ⟨c, r, hc, (Real.lt_sqrt (hSlb r ⟨c, hc⟩)).mp hr⟩
  choose c r hc hr using key
  have hRr : ∀ n, R ≤ r n := fun n => csInf_le hSbdd ⟨c n, hc n⟩
  have mid : ∀ n m, dist (c n) (c m) ^ 2 ≤ 2 * r n ^ 2 + 2 * r m ^ 2 - 4 * R ^ 2 := by
    intro n m
    obtain ⟨μ, h1, h2⟩ := cat0_midpoint hgeod (c n) (c m)
    have hb : ∀ q ∈ Q, dist q μ ^ 2 ≤
        r n ^ 2 / 2 + r m ^ 2 / 2 - dist (c n) (c m) ^ 2 / 4 := by
      intro q hq
      have a1 := mem_closedBall.mp (hc n hq)
      have a2 := mem_closedBall.mp (hc m hq)
      have s1 : dist q (c n) ^ 2 ≤ r n ^ 2 := pow_le_pow_left₀ dist_nonneg a1 2
      have s2 : dist q (c m) ^ 2 ≤ r m ^ 2 := pow_le_pow_left₀ dist_nonneg a2 2
      have := hCN q (c n) (c m) μ h1 h2
      linarith
    have hX0 : 0 ≤ r n ^ 2 / 2 + r m ^ 2 / 2 - dist (c n) (c m) ^ 2 / 4 :=
      le_trans (sq_nonneg _) (hb q0 hq0)
    have hsub : Q ⊆ closedBall μ
        (Real.sqrt (r n ^ 2 / 2 + r m ^ 2 / 2 - dist (c n) (c m) ^ 2 / 4)) := fun q hq =>
      mem_closedBall.mpr ((Real.le_sqrt dist_nonneg hX0).mpr (hb q hq))
    have h3 := (Real.le_sqrt hR0 hX0).mp (csInf_le hSbdd ⟨μ, hsub⟩)
    linarith
  have hcauchy : CauchySeq c := by
    refine cauchySeq_of_le_tendsto_0 (fun N : ℕ => 2 * (1 / ((N : ℝ) + 1))) ?_ ?_
    · intro n m N hn hm
      have hN : (N : ℝ) ≤ n := by exact_mod_cast hn
      have hM : (N : ℝ) ≤ m := by exact_mod_cast hm
      have en : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
      have em : 1 / ((m : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
      have p0 : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity
      have p1 : 0 ≤ 1 / ((m : ℝ) + 1) := by positivity
      have sn : (1 / ((n : ℝ) + 1)) ^ 2 ≤ (1 / ((N : ℝ) + 1)) ^ 2 :=
        pow_le_pow_left₀ p0 en 2
      have sm : (1 / ((m : ℝ) + 1)) ^ 2 ≤ (1 / ((N : ℝ) + 1)) ^ 2 :=
        pow_le_pow_left₀ p1 em 2
      have := mid n m
      have := hr n
      have := hr m
      have hsq : dist (c n) (c m) ^ 2 ≤ (2 * (1 / ((N : ℝ) + 1))) ^ 2 := by nlinarith
      have hpos : 0 ≤ 2 * (1 / ((N : ℝ) + 1)) := by positivity
      exact (pow_le_pow_iff_left₀ dist_nonneg hpos two_ne_zero).mp hsq
    · simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 2
  obtain ⟨c₀, hlim⟩ := cauchySeq_tendsto_of_complete hcauchy
  refine ⟨c₀, R, ?_, fun c' r' h => csInf_le hSbdd ⟨c', h⟩⟩
  intro q hq
  rw [mem_closedBall, dist_comm]
  have t1 : Filter.Tendsto (fun n => dist (c n) q) Filter.atTop (nhds (dist c₀ q)) :=
    hlim.dist tendsto_const_nhds
  have t2 : Filter.Tendsto (fun n : ℕ => R + 1 / ((n : ℝ) + 1)) Filter.atTop (nhds R) := by
    simpa using (tendsto_const_nhds (x := R)).add
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  refine le_of_tendsto_of_tendsto' t1 t2 (fun n => ?_)
  have a := mem_closedBall.mp (hc n hq)
  rw [dist_comm] at a
  have hε : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity
  have hsq : r n ^ 2 ≤ (R + 1 / ((n : ℝ) + 1)) ^ 2 := by nlinarith [hr n]
  have := (pow_le_pow_iff_left₀ (le_trans hR0 (hRr n)) (by positivity) two_ne_zero).mp hsq
  linarith

/-- Existence and uniqueness of the smallest enclosing ball's centre. -/
lemma cat0_seb_existsUnique {X : Type*} [MetricSpace X] [CompleteSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (Q : Set X) (hQ : Bornology.IsBounded Q) (hne : Q.Nonempty) :
    ∃! c : X, ∃ r : ℝ, Q ⊆ closedBall c r ∧
      ∀ c' : X, ∀ r' : ℝ, Q ⊆ closedBall c' r' → r ≤ r' := by
  obtain ⟨c, r, hc, hmin⟩ := cat0_seb_exists hgeod hCN Q hQ hne
  refine ⟨c, ⟨r, hc, hmin⟩, ?_⟩
  rintro c' ⟨r', hc', hmin'⟩
  have hrr : r' = r := le_antisymm (hmin' c r hc) (hmin c' r' hc')
  subst hrr
  exact cat0_seb_center_unique hgeod hCN Q hne c' c r' hc' hc hmin'

/-- Bruhat-Tits fixed-point theorem: a finite group of isometries of a complete CAT(0) space
(a complete geodesic space satisfying the CN inequality) fixes a point. -/
theorem bruhat_tits_fixed_point {X : Type*} [MetricSpace X] [CompleteSpace X] [Nonempty X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (G : Type*) [Group G] [Finite G] [MulAction G X] [IsIsometricSMul G X] :
    ∃ c : X, ∀ g : G, g • c = c := by
  obtain ⟨x0⟩ := ‹Nonempty X›
  have hQ : Bornology.IsBounded (range (fun g : G => g • x0)) := (finite_range _).isBounded
  obtain ⟨c, ⟨r, hc, hmin⟩, huniq⟩ :=
    cat0_seb_existsUnique hgeod hCN _ hQ (range_nonempty (fun g : G => g • x0))
  refine ⟨c, fun g => huniq (g • c) ⟨r, ?_, hmin⟩⟩
  rintro q ⟨h, rfl⟩
  rw [mem_closedBall]
  show dist (h • x0) (g • c) ≤ r
  have e : h • x0 = g • ((g⁻¹ * h) • x0) := by rw [smul_smul, mul_inv_cancel_left]
  rw [e, dist_smul]
  exact mem_closedBall.mp (hc ⟨g⁻¹ * h, rfl⟩)

/-- In a complete CAT(0) space every nonempty bounded set `Q` has exactly one smallest
enclosing ball: exactly one centre `c` admits a radius `r` with `Q` inside the closed ball
of radius `r` about `c`, no ball about any point holding `Q` having a smaller radius. -/
theorem unique_smallest_enclosing_ball {X : Type*} [MetricSpace X] [CompleteSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (Q : Set X) (hQ : Bornology.IsBounded Q) (hne : Q.Nonempty) :
    ∃! c : X, ∃ r : ℝ, Q ⊆ closedBall c r ∧
      ∀ c' : X, ∀ r' : ℝ, Q ⊆ closedBall c' r' → r ≤ r' := by
  exact cat0_seb_existsUnique hgeod hCN Q hQ hne

/-- In a CAT(0) space shortest paths are unique: two geodesics from `y` to `z`, each
parametrised by arc length on `[0, d(y, z)]`, agree at every time. -/
theorem geodesic_unique {X : Type*} [MetricSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (y z : X) (γ₁ γ₂ : ℝ → X)
    (h₁ : γ₁ 0 = y ∧ γ₁ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ₁ s) (γ₁ t) = |s - t|)
    (h₂ : γ₂ 0 = y ∧ γ₂ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ₂ s) (γ₂ t) = |s - t|) :
    ∀ t ∈ Icc 0 (dist y z), γ₁ t = γ₂ t := by
  intro t ht
  obtain ⟨a0, a1, ha⟩ := h₁
  obtain ⟨b0, b1, hb⟩ := h₂
  have hd0 : 0 ≤ dist y z := dist_nonneg
  have e1 : dist y (γ₁ t) = t := by
    have := ha 0 ⟨le_rfl, hd0⟩ t ht
    rw [a0] at this
    rw [this, abs_of_nonpos (by linarith [ht.1])]; ring
  have e2 : dist (γ₁ t) z = dist y z - t := by
    have := ha t ht (dist y z) ⟨hd0, le_rfl⟩
    rw [a1] at this
    rw [this, abs_of_nonpos (by linarith [ht.2])]; ring
  have f1 : dist y (γ₂ t) = t := by
    have := hb 0 ⟨le_rfl, hd0⟩ t ht
    rw [b0] at this
    rw [this, abs_of_nonpos (by linarith [ht.1])]; ring
  have f2 : dist (γ₂ t) z = dist y z - t := by
    have := hb t ht (dist y z) ⟨hd0, le_rfl⟩
    rw [b1] at this
    rw [this, abs_of_nonpos (by linarith [ht.2])]; ring
  obtain ⟨m, hm1, hm2⟩ := cat0_midpoint hgeod (γ₁ t) (γ₂ t)
  have c1 := hCN y (γ₁ t) (γ₂ t) m hm1 hm2
  have c2 := hCN z (γ₁ t) (γ₂ t) m hm1 hm2
  rw [e1, f1] at c1
  rw [dist_comm z (γ₁ t), dist_comm z (γ₂ t), e2, f2, dist_comm z m] at c2
  have tri : dist y z ≤ dist y m + dist m z := dist_triangle _ _ _
  by_contra hne
  have hpos : 0 < dist (γ₁ t) (γ₂ t) := dist_pos.mpr hne
  have k1 : dist y m < t := by
    have hs : dist y m ^ 2 < t ^ 2 := by nlinarith
    exact (pow_lt_pow_iff_left₀ dist_nonneg ht.1 two_ne_zero).mp hs
  have k2 : dist m z < dist y z - t := by
    have hs : dist m z ^ 2 < (dist y z - t) ^ 2 := by nlinarith
    exact (pow_lt_pow_iff_left₀ dist_nonneg (by linarith [ht.2]) two_ne_zero).mp hs
  linarith

/-! Worked numbers from the card. -/

-- The flat 3-4-5 triangle: its median to the side 5 is 5/2 (Apollonius, with equality).
example : (3 : ℚ) ^ 2 / 2 + 4 ^ 2 / 2 - 5 ^ 2 / 4 = (5 / 2) ^ 2 := by norm_num

-- The tripod with legs 1, 2, 3: tree median 3/2, and CN reads 9/4 ≤ 25/4.
example : ((3 : ℚ) / 2) ^ 2 ≤ 3 ^ 2 / 2 + 4 ^ 2 / 2 - 5 ^ 2 / 4 := by norm_num

-- Equilateral triangle of side 2: the CN bound, the flat median squared, is 3.
example : (2 : ℚ) ^ 2 / 2 + 2 ^ 2 / 2 - 2 ^ 2 / 4 = 3 := by norm_num

-- The 4-regular tree out to three steps has 1 + 4 + 12 + 36 = 53 vertices.
example : 1 + 4 + 4 * 3 + 4 * 3 * 3 = 53 := by norm_num

-- The modular group: S = [[0, -1], [1, 0]], T = [[1, 1], [0, 1]], ST = [[0, -1], [1, 1]],
-- with S² = -I and (ST)³ = -I, so as motions S has order 2 and ST order 3.
example : !![(0 : ℤ), -1; 1, 0] * !![1, 1; 0, 1] = !![0, -1; 1, 1] := by decide
example : !![(0 : ℤ), -1; 1, 0] ^ 2 = -1 := by decide
example : !![(0 : ℤ), -1; 1, 1] ^ 3 = -1 := by decide

#print axioms cat0_midpoint
#print axioms cat0_seb_center_unique
#print axioms cat0_seb_exists
#print axioms cat0_seb_existsUnique
#print axioms bruhat_tits_fixed_point
#print axioms unique_smallest_enclosing_ball
#print axioms geodesic_unique
