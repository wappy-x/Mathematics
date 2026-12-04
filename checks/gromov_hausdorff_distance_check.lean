-- Gromov-Hausdorff distance: the distance between two compact metric spaces is half the smallest distortion of a correspondence, uniformly totally bounded families have convergent subsequences, and n evenly spaced marks on the unit circle are exactly pi/n from it.
import Mathlib.Topology.MetricSpace.GromovHausdorff
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

open Filter Topology GromovHausdorff Real

/-- A correspondence between `X` and `Y`: a set of pairs in which every point of `X`
and every point of `Y` has at least one partner. -/
def IsCorrespondence {X Y : Type*} (R : Set (X × Y)) : Prop :=
  (∀ x : X, ∃ y : Y, (x, y) ∈ R) ∧ ∀ y : Y, ∃ x : X, (x, y) ∈ R

/-- The distortion of a set of pairs: the worst mismatch `|d_X(x, x') - d_Y(y, y')|`
over two pairs `(x, y)` and `(x', y')` in it. -/
noncomputable def distortion {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (R : Set (X × Y)) : ℝ :=
  ⨆ (p : R) (q : R), |dist p.1.1 q.1.1 - dist p.1.2 q.1.2|

theorem distortion_nonneg {X Y : Type*} [MetricSpace X] [MetricSpace Y] (R : Set (X × Y)) :
    0 ≤ distortion R :=
  Real.iSup_nonneg fun _ => Real.iSup_nonneg fun _ => abs_nonneg _

#print axioms distortion_nonneg

theorem distortion_le_of_forall {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (R : Set (X × Y)) {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ p ∈ R, ∀ q ∈ R, |dist p.1 q.1 - dist p.2 q.2| ≤ c) : distortion R ≤ c :=
  Real.iSup_le (fun p => Real.iSup_le (fun q => h p.1 p.2 q.1 q.2) hc) hc

#print axioms distortion_le_of_forall

theorem le_distortion_of_mem {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] (R : Set (X × Y)) {p q : X × Y} (hp : p ∈ R)
    (hq : q ∈ R) : |dist p.1 q.1 - dist p.2 q.2| ≤ distortion R := by
  set C := Metric.diam (Set.univ : Set X) + Metric.diam (Set.univ : Set Y)
  have hb : ∀ a b : X × Y, |dist a.1 b.1 - dist a.2 b.2| ≤ C := by
    intro a b
    have h1 : dist a.1 b.1 ≤ Metric.diam (Set.univ : Set X) :=
      Metric.dist_le_diam_of_mem isCompact_univ.isBounded (Set.mem_univ _) (Set.mem_univ _)
    have h2 : dist a.2 b.2 ≤ Metric.diam (Set.univ : Set Y) :=
      Metric.dist_le_diam_of_mem isCompact_univ.isBounded (Set.mem_univ _) (Set.mem_univ _)
    rw [abs_le]
    constructor <;> nlinarith [dist_nonneg (x := a.1) (y := b.1), dist_nonneg (x := a.2) (y := b.2)]
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hb p p)
  have inner : ∀ a : R, BddAbove (Set.range fun b : R => |dist a.1.1 b.1.1 - dist a.1.2 b.1.2|) :=
    fun a => ⟨C, by rintro _ ⟨b, rfl⟩; exact hb _ _⟩
  have outer : BddAbove (Set.range fun a : R => ⨆ b : R, |dist a.1.1 b.1.1 - dist a.1.2 b.1.2|) :=
    ⟨C, by rintro _ ⟨a, rfl⟩; exact Real.iSup_le (fun b => hb _ _) hC⟩
  exact le_ciSup_of_le outer ⟨p, hp⟩ (le_ciSup (inner ⟨p, hp⟩) ⟨q, hq⟩)

#print axioms le_distortion_of_mem

theorem ghDist_le_half_distortion (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y] (R : Set (X × Y))
    (hR : IsCorrespondence R) : ghDist X Y ≤ distortion R / 2 := by
  refine le_of_forall_pos_le_add fun δ δ0 => ?_
  obtain ⟨x0⟩ := ‹Nonempty X›
  obtain ⟨y0, hy0⟩ := hR.1 x0
  have : Nonempty R := ⟨⟨(x0, y0), hy0⟩⟩
  set ε := distortion R / 2 + δ with hε
  have ε0 : 0 < ε := by have := distortion_nonneg R; linarith
  have H : ∀ p q : R, |dist (p.1.1) (q.1.1) - dist (p.1.2) (q.1.2)| ≤ 2 * ε := by
    intro p q
    have := le_distortion_of_mem R p.2 q.2
    linarith
  let _ : MetricSpace (X ⊕ Y) :=
    Metric.glueMetricApprox (fun p : R => p.1.1) (fun p : R => p.1.2) ε ε0 H
  let Fl := @Sum.inl X Y
  let Fr := @Sum.inr X Y
  have Il : Isometry Fl := Isometry.of_dist_eq fun x y => rfl
  have Ir : Isometry Fr := Isometry.of_dist_eq fun x y => rfl
  have h1 : ghDist X Y ≤ Metric.hausdorffDist (Set.range Fl) (Set.range Fr) :=
    ghDist_le_hausdorffDist Il Ir
  have h2 : Metric.hausdorffDist (Set.range Fl) (Set.range Fr) ≤ ε := by
    refine Metric.hausdorffDist_le_of_mem_dist ε0.le ?_ ?_
    · rintro _ ⟨x, rfl⟩
      obtain ⟨y, hy⟩ := hR.1 x
      refine ⟨Fr y, Set.mem_range_self _, le_of_eq ?_⟩
      exact Metric.glueDist_glued_points (fun p : R => p.1.1) (fun p : R => p.1.2) ε ⟨(x, y), hy⟩
    · rintro _ ⟨y, rfl⟩
      obtain ⟨x, hx⟩ := hR.2 y
      refine ⟨Fl x, Set.mem_range_self _, le_of_eq ?_⟩
      rw [dist_comm]
      exact Metric.glueDist_glued_points (fun p : R => p.1.1) (fun p : R => p.1.2) ε ⟨(x, y), hx⟩
  linarith

#print axioms ghDist_le_half_distortion

/-- The pairing formula: the Gromov-Hausdorff distance between two compact metric spaces
equals half the smallest distortion of any correspondence between them. -/
theorem ghDist_eq_half_inf_distortion (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y] :
    ghDist X Y = (1 / 2) * ⨅ R : {R : Set (X × Y) // IsCorrespondence R}, distortion R.1 := by
  have hcorr : IsCorrespondence (Set.univ : Set (X × Y)) :=
    ⟨fun x => ⟨Classical.arbitrary Y, trivial⟩, fun y => ⟨Classical.arbitrary X, trivial⟩⟩
  have : Nonempty {R : Set (X × Y) // IsCorrespondence R} := ⟨⟨_, hcorr⟩⟩
  have bdd : BddBelow (Set.range fun R : {R : Set (X × Y) // IsCorrespondence R} =>
      distortion R.1) := ⟨0, by rintro _ ⟨R, rfl⟩; exact distortion_nonneg _⟩
  set S := ⨅ R : {R : Set (X × Y) // IsCorrespondence R}, distortion R.1 with hS
  apply le_antisymm
  · have : 2 * ghDist X Y ≤ S := le_ciInf fun R => by
      have := ghDist_le_half_distortion X Y R.1 R.2
      linarith
    linarith
  · set r := ghDist X Y
    let Φ := optimalGHInjl X Y
    let Ψ := optimalGHInjr X Y
    have hΦ : Isometry Φ := isometry_optimalGHInjl X Y
    have hΨ : Isometry Ψ := isometry_optimalGHInjr X Y
    have hH : Metric.hausdorffDist (Set.range Φ) (Set.range Ψ) = r := hausdorffDist_optimal
    have fin : Metric.hausdorffEDist (Set.range Φ) (Set.range Ψ) ≠ ⊤ :=
      Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded (Set.range_nonempty _)
        (Set.range_nonempty _) (isCompact_range hΦ.continuous).isBounded
        (isCompact_range hΨ.continuous).isBounded
    suffices S ≤ 2 * r by linarith
    refine le_of_forall_pos_le_add fun ε ε0 => ?_
    let R : Set (X × Y) := {p | dist (Φ p.1) (Ψ p.2) < r + ε / 2}
    have hRc : IsCorrespondence R := by
      constructor
      · intro x
        obtain ⟨_, ⟨y, rfl⟩, hy⟩ := Metric.exists_dist_lt_of_hausdorffDist_lt (r := r + ε / 2)
          (Set.mem_range_self x) (by rw [hH]; linarith) fin
        exact ⟨y, hy⟩
      · intro y
        obtain ⟨_, ⟨x, rfl⟩, hx⟩ := Metric.exists_dist_lt_of_hausdorffDist_lt' (r := r + ε / 2)
          (Set.mem_range_self y) (by rw [hH]; linarith) fin
        exact ⟨x, hx⟩
    have hr : 0 ≤ r := by rw [← hH]; exact Metric.hausdorffDist_nonneg
    have hdis : distortion R ≤ 2 * r + ε := by
      refine distortion_le_of_forall R (by linarith) ?_
      intro p hp q hq
      have hp' : dist (Φ p.1) (Ψ p.2) < r + ε / 2 := hp
      have hq' : dist (Φ q.1) (Ψ q.2) < r + ε / 2 := hq
      rw [← hΦ.dist_eq, ← hΨ.dist_eq]
      have t1 := dist_triangle4 (Φ p.1) (Ψ p.2) (Ψ q.2) (Φ q.1)
      have t2 := dist_triangle4 (Ψ p.2) (Φ p.1) (Φ q.1) (Ψ q.2)
      rw [dist_comm (Ψ q.2) (Φ q.1)] at t1
      rw [dist_comm (Ψ p.2) (Φ p.1)] at t2
      rw [abs_le]
      constructor <;> linarith
    exact le_trans (ciInf_le bdd ⟨R, hRc⟩) hdis

/-- Gromov's compactness criterion: if every member of a family of compact metric spaces has
diameter at most `D` and, for every radius `ε > 0`, can be covered by at most `N ε` balls of
radius `ε`, then every sequence of members has a subsequence converging in the
Gromov-Hausdorff distance to a compact metric space. -/
theorem gromov_compactness_criterion (t : Set GHSpace) (D : ℝ) (N : ℝ → ℕ)
    (hdiam : ∀ p ∈ t, Metric.diam (Set.univ : Set p.Rep) ≤ D)
    (hcov : ∀ p ∈ t, ∀ ε > 0, ∃ s : Finset p.Rep, s.card ≤ N ε ∧
      ∀ x : p.Rep, ∃ c ∈ s, dist x c ≤ ε)
    (u : ℕ → GHSpace) (hu : ∀ n, u n ∈ t) :
    ∃ L : GHSpace, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (fun k => ghDist (u (φ k)).Rep L.Rep) atTop (𝓝 0) := by
  have hT : TotallyBounded t := by
    refine GromovHausdorff.totallyBounded (u := fun n : ℕ => 1 / ((n : ℝ) + 1))
      (K := fun n : ℕ => N (1 / ((n : ℝ) + 2))) tendsto_one_div_add_atTop_nhds_zero_nat hdiam ?_
    intro p hp n
    obtain ⟨s, hs, hc⟩ := hcov p hp (1 / ((n : ℝ) + 2)) (by positivity)
    refine ⟨(s : Set p.Rep), ?_, ?_⟩
    · rw [Finset.coe_sort_coe, Cardinal.mk_coe_finset]
      exact_mod_cast hs
    · intro x _
      obtain ⟨c, hcs, hd⟩ := hc x
      have hlt : 1 / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      exact Set.mem_iUnion₂.2 ⟨c, hcs, Metric.mem_ball.2 (lt_of_le_of_lt hd hlt)⟩
  have hK : IsCompact (closure t) := hT.closure.isCompact_of_isClosed isClosed_closure
  obtain ⟨L, -, φ, hφ, hlim⟩ := hK.tendsto_subseq (fun n => subset_closure (hu n))
  refine ⟨L, φ, hφ, ?_⟩
  have := (tendsto_iff_dist_tendsto_zero.1 hlim)
  simpa [Function.comp, dist_ghDist] using this

instance : Fact (0 < 2 * π) := ⟨two_pi_pos⟩

theorem circle_dist_coe_le (s t : ℝ) :
    dist (s : AddCircle (2 * π)) (t : AddCircle (2 * π)) ≤ |s - t| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub]
  exact (QuotientAddGroup.norm_mk_le_norm).trans_eq (Real.norm_eq_abs _)

#print axioms circle_dist_coe_le

theorem circle_marks_sep (n : ℕ) [NeZero n] (k j : Fin n) (hkj : k ≠ j) :
    2 * π / n ≤ dist ((2 * π * k / n : ℝ) : AddCircle (2 * π))
      ((2 * π * j / n : ℝ) : AddCircle (2 * π)) := by
  have hn : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  rw [dist_eq_norm, ← AddCircle.coe_sub, AddCircle.norm_eq]
  set m := round ((2 * π)⁻¹ * (2 * π * k / n - 2 * π * j / n))
  have heq : 2 * π * k / n - 2 * π * j / n - m * (2 * π) =
      2 * π * (((k : ℤ) - j - m * n : ℤ) : ℝ) / n := by
    push_cast
    field_simp
  rw [heq]
  have hz : ((k : ℤ) - j - m * n : ℤ) ≠ 0 := by
    intro h
    apply hkj
    have hk := k.isLt
    have hj := j.isLt
    have hm : m = 0 := by
      rcases lt_trichotomy m 0 with hm | hm | hm
      · have : m * (n : ℤ) ≤ -(n : ℤ) := by nlinarith
        omega
      · exact hm
      · have : (n : ℤ) ≤ m * (n : ℤ) := by nlinarith
        omega
    rw [hm] at h
    ext
    omega
  have h1 : (1 : ℝ) ≤ |(((k : ℤ) - j - m * n : ℤ) : ℝ)| := by
    exact_mod_cast Int.one_le_abs hz
  rw [abs_div, abs_mul, abs_of_pos two_pi_pos, abs_of_pos hn]
  apply div_le_div_of_nonneg_right _ hn.le
  nlinarith [two_pi_pos]

#print axioms circle_marks_sep

theorem circle_marks_cover (n : ℕ) [NeZero n] (z : AddCircle (2 * π)) :
    ∃ k : Fin n, dist z ((2 * π * k / n : ℝ) : AddCircle (2 * π)) ≤ π / n := by
  have hn : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  have hnz : (0 : ℤ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  induction z using QuotientAddGroup.induction_on with
  | H t =>
  set m := round (t * n / (2 * π))
  have h0 : 0 ≤ m % (n : ℤ) := Int.emod_nonneg _ hnz.ne'
  have h1 : m % (n : ℤ) < n := Int.emod_lt_of_pos _ hnz
  set k := (m % (n : ℤ)).toNat with hkdef
  have hk : (k : ℤ) = m % n := Int.toNat_of_nonneg h0
  have hklt : k < n := by omega
  refine ⟨⟨k, hklt⟩, ?_⟩
  have hdiv := Int.emod_def m n
  have hkr : (k : ℝ) = m - n * ((m / n : ℤ) : ℝ) := by
    have : (k : ℤ) = m - n * (m / n) := by omega
    exact_mod_cast this
  have eq : ((2 * π * ((⟨k, hklt⟩ : Fin n) : ℕ) / n : ℝ) : AddCircle (2 * π)) =
      ((2 * π * m / n : ℝ) : AddCircle (2 * π)) := by
    rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
    refine ⟨-(m / n), ?_⟩
    rw [zsmul_eq_mul]
    simp only [hkr]
    push_cast
    field_simp
    ring
  show dist ((t : ℝ) : AddCircle (2 * π)) _ ≤ _
  rw [eq]
  refine (circle_dist_coe_le _ _).trans ?_
  have : t - 2 * π * m / n = (2 * π / n) * (t * n / (2 * π) - m) := by
    field_simp
  rw [this, abs_mul, abs_of_pos (by positivity)]
  have := abs_sub_round (t * n / (2 * π))
  calc 2 * π / n * |t * n / (2 * π) - m| ≤ 2 * π / n * (1 / 2) :=
        mul_le_mul_of_nonneg_left this (by positivity)
    _ = π / n := by ring

#print axioms circle_marks_cover

/-- Finite samples converge to the circle: the `n` evenly spaced marks `2πk/n` on the circle
of radius 1 with arc distance (`AddCircle (2 * π)`), for `n ≥ 2`, are at Gromov-Hausdorff
distance exactly `π / n` from the whole circle. -/
theorem ghDist_marks_circle (n : ℕ) [NeZero n] (hn : 2 ≤ n) :
    ghDist (Set.range (fun k : Fin n => ((2 * π * k / n : ℝ) : AddCircle (2 * π))))
      (AddCircle (2 * π)) = π / n := by
  set M := Set.range (fun k : Fin n => ((2 * π * k / n : ℝ) : AddCircle (2 * π))) with hM
  have hnpos : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  apply le_antisymm
  · calc ghDist M (AddCircle (2 * π))
        ≤ Metric.hausdorffDist (Set.range (Subtype.val : M → AddCircle (2 * π)))
            (Set.range (id : AddCircle (2 * π) → AddCircle (2 * π))) :=
          ghDist_le_hausdorffDist isometry_subtype_coe isometry_id
      _ ≤ π / n := by
          refine Metric.hausdorffDist_le_of_mem_dist (by positivity) ?_ ?_
          · rintro x ⟨y, rfl⟩
            exact ⟨y.1, ⟨y.1, rfl⟩, by rw [dist_self]; positivity⟩
          · rintro y -
            obtain ⟨k, hk⟩ := circle_marks_cover n y
            exact ⟨_, ⟨⟨_, k, rfl⟩, rfl⟩, hk⟩
  · rw [ghDist_eq_half_inf_distortion]
    suffices h : 2 * π / n ≤ ⨅ R : {R : Set (M × AddCircle (2 * π)) // IsCorrespondence R},
        distortion R.1 by
      have : π / n = 1 / 2 * (2 * π / n) := by ring
      rw [this]
      exact mul_le_mul_of_nonneg_left h (by norm_num)
    have : Nonempty M := ⟨⟨_, ⟨0, rfl⟩⟩⟩
    have : Nonempty {R : Set (M × AddCircle (2 * π)) // IsCorrespondence R} :=
      ⟨⟨Set.univ, fun _ => ⟨0, trivial⟩, fun _ => ⟨Classical.arbitrary M, trivial⟩⟩⟩
    refine le_ciInf fun R => ?_
    by_contra hlt
    push Not at hlt
    set d := distortion R.1
    set δ := 2 * π / n - d with hδ
    have δpos : 0 < δ := by linarith
    choose f hf using R.2.2
    have sep : ∀ a b : M, a ≠ b → 2 * π / n ≤ dist a b := by
      rintro ⟨_, k, rfl⟩ ⟨_, j, rfl⟩ hab
      have hkj : k ≠ j := by
        rintro rfl
        exact hab rfl
      exact circle_marks_sep n k j hkj
    have loc : ∀ s t : ℝ, |s - t| < δ →
        f (s : AddCircle (2 * π)) = f (t : AddCircle (2 * π)) := by
      intro s t hst
      have h := le_distortion_of_mem R.1 (hf (s : AddCircle (2 * π))) (hf t)
      have h2 := circle_dist_coe_le s t
      by_contra hne
      have h3 := sep _ _ hne
      rw [abs_le] at h
      simp only at h
      linarith [h.2]
    have chain : ∀ K : ℕ, ∀ t : ℝ, 0 ≤ t → t ≤ K * (δ / 2) →
        f (t : AddCircle (2 * π)) = f ((0 : ℝ) : AddCircle (2 * π)) := by
      intro K
      induction K with
      | zero =>
        intro t h0 h1
        have : t = 0 := by simp at h1; linarith
        rw [this]
      | succ K ih =>
        intro t h0 h1
        by_cases ht : t ≤ δ / 2
        · apply loc
          rw [sub_zero, abs_of_nonneg h0]
          linarith
        · have e := ih (t - δ / 2) (by linarith) (by push_cast at h1; linarith)
          rw [← e]
          apply loc
          rw [show t - (t - δ / 2) = δ / 2 by ring, abs_of_pos (by linarith)]
          linarith
    obtain ⟨K, hK⟩ := exists_nat_ge (π / (δ / 2))
    have hπ : π ≤ K * (δ / 2) := by
      rwa [div_le_iff₀ (by linarith)] at hK
    have e := chain K π pi_pos.le hπ
    have h := le_distortion_of_mem R.1 (hf ((0 : ℝ) : AddCircle (2 * π))) (hf (π : AddCircle (2 * π)))
    simp only at h
    rw [e, dist_self] at h
    have hd : dist ((0 : ℝ) : AddCircle (2 * π)) (π : AddCircle (2 * π)) = π := by
      rw [dist_comm, dist_eq_norm, ← AddCircle.coe_sub, sub_zero]
      have := AddCircle.norm_half_period_eq (p := 2 * π)
      rw [abs_of_pos two_pi_pos, show 2 * π / 2 = π by ring] at this
      exact this
    rw [hd, zero_sub, abs_neg, abs_of_pos pi_pos] at h
    have : 2 * π / n ≤ π := by
      rw [div_le_iff₀ hnpos]
      nlinarith [pi_pos]
    linarith

-- Two towns against the triangle: all 25 correspondences between 2 points and 3 points.
example : ((Finset.univ : Finset (Finset (Fin 2 × Fin 3))).filter
    (fun R => (∀ x, ∃ y, (x, y) ∈ R) ∧ ∀ y, ∃ x, (x, y) ∈ R)).card = 25 := by decide

-- Three corners, two towns: every pairing sends two corners to one town.
example : ∀ f : Fin 3 → Fin 2, ¬ Function.Injective f := by decide

#print axioms ghDist_eq_half_inf_distortion
#print axioms gromov_compactness_criterion
#print axioms ghDist_marks_circle
