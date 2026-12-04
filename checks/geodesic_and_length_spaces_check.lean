-- Length and geodesic spaces: a complete, locally compact length space has compact closed balls and a shortest path between any two points, while the plane without the origin is a length space with no shortest path from (-1, 0) to (1, 0).
import Mathlib.Topology.EMetricSpace.BoundedVariation
import Mathlib.Topology.Path
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Nat.Choose.Basic

open scoped ENNReal unitInterval

/-- The length of a path `γ : [0, 1] → X`: the supremum, over all partitions
`t₀ ≤ t₁ ≤ ⋯ ≤ tₙ` of the time interval, of `∑ d(γ(tᵢ₋₁), γ(tᵢ))`. -/
noncomputable def pathLength {X : Type*} [PseudoEMetricSpace X] {x y : X} (γ : Path x y) : ℝ≥0∞ :=
  eVariationOn (γ : I → X) Set.univ

/-- A length space: the distance between any two points is the infimum of the lengths of the
paths joining them. -/
def IsLengthSpace (X : Type*) [MetricSpace X] : Prop :=
  ∀ x y : X, edist x y = ⨅ γ : Path x y, pathLength γ

/-- A geodesic space: a length space in which that infimum is always attained, so any two
points are joined by a shortest path. -/
def IsGeodesicSpace (X : Type*) [MetricSpace X] : Prop :=
  IsLengthSpace X ∧ ∀ x y : X, ∃ γ : Path x y, pathLength γ = edist x y

theorem gls_eVariation_le_of_lipschitz {X : Type*} [PseudoMetricSpace X] (γ : I → X) (L : ℝ)
    (hL : 0 ≤ L) (h : ∀ s t : I, dist (γ s) (γ t) ≤ L * |(s : ℝ) - t|) :
    eVariationOn γ Set.univ ≤ ENNReal.ofReal L := by
  refine iSup_le fun p => ?_
  obtain ⟨n, u, hu, -⟩ := p
  calc ∑ i ∈ Finset.range n, edist (γ (u (i + 1))) (γ (u i))
      ≤ ∑ i ∈ Finset.range n, ENNReal.ofReal (L * ((u (i + 1) : ℝ) - u i)) := by
        refine Finset.sum_le_sum fun i _ => ?_
        rw [edist_dist]
        apply ENNReal.ofReal_le_ofReal
        have h1 := h (u (i + 1)) (u i)
        have h2 : (u i : ℝ) ≤ u (i + 1) := hu (Nat.le_succ i)
        rwa [abs_of_nonneg (by linarith)] at h1
    _ = ENNReal.ofReal (∑ i ∈ Finset.range n, L * ((u (i + 1) : ℝ) - u i)) := by
        rw [ENNReal.ofReal_sum_of_nonneg]
        intro i _
        have h2 : (u i : ℝ) ≤ u (i + 1) := hu (Nat.le_succ i)
        exact mul_nonneg hL (by linarith)
    _ ≤ ENNReal.ofReal L := by
        apply ENNReal.ofReal_le_ofReal
        rw [← Finset.mul_sum, Finset.sum_range_sub (fun i => (u i : ℝ))]
        have h3 := (u n).2.2
        have h4 := (u 0).2.1
        nlinarith

theorem gls_edist_add_edist_le {X : Type*} [PseudoEMetricSpace X] (γ : I → X) (t : I) :
    edist (γ 0) (γ t) + edist (γ t) (γ 1) ≤ eVariationOn γ Set.univ := by
  calc edist (γ 0) (γ t) + edist (γ t) (γ 1)
      ≤ eVariationOn γ (Set.univ ∩ Set.Icc 0 t) + eVariationOn γ (Set.univ ∩ Set.Icc t 1) :=
        add_le_add
          (eVariationOn.edist_le γ (show (0 : I) ∈ Set.univ ∩ Set.Icc 0 t from ⟨trivial, le_rfl, t.2.1⟩)
            (show t ∈ Set.univ ∩ Set.Icc 0 t from ⟨trivial, t.2.1, le_rfl⟩))
          (eVariationOn.edist_le γ (show t ∈ Set.univ ∩ Set.Icc t 1 from ⟨trivial, le_rfl, t.2.2⟩)
            (show (1 : I) ∈ Set.univ ∩ Set.Icc t 1 from ⟨trivial, t.2.2, le_rfl⟩))
    _ = eVariationOn γ (Set.univ ∩ Set.Icc 0 1) :=
        eVariationOn.Icc_add_Icc γ t.2.1 t.2.2 trivial
    _ ≤ eVariationOn γ Set.univ := eVariationOn.mono γ Set.inter_subset_left

theorem gls_approx_split {X : Type*} [MetricSpace X] (hX : IsLengthSpace X) (z y : X)
    {a b ε : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hε : 0 < ε) (hzy : dist z y ≤ a + b) :
    ∃ w, dist z w ≤ a ∧ dist w y < b + ε := by
  by_cases hle : dist z y ≤ a
  · exact ⟨y, hle, by simp; linarith⟩
  push Not at hle
  have hlt : edist z y < edist z y + ENNReal.ofReal ε :=
    ENNReal.lt_add_right (edist_ne_top z y) (by simpa using hε)
  have hlt' : (⨅ γ : Path z y, pathLength γ) < edist z y + ENNReal.ofReal ε := by
    rw [← hX z y]; exact hlt
  obtain ⟨γ, hγ⟩ := iInf_lt_iff.mp hlt'
  have hc : Continuous fun t : I => dist z (γ t) := continuous_const.dist γ.continuous
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hc
    (show a ∈ Set.Icc (dist z (γ 0)) (dist z (γ 1)) by simp; exact ⟨ha, hle.le⟩)
  simp only at ht
  refine ⟨γ t, ht.le, ?_⟩
  have h1 := gls_edist_add_edist_le (γ : I → X) t
  have h2 : edist (γ 0) (γ t) + edist (γ t) (γ 1) < edist z y + ENNReal.ofReal ε :=
    lt_of_le_of_lt h1 hγ
  simp only [Path.source, Path.target, edist_dist] at h2
  rw [← ENNReal.ofReal_add dist_nonneg dist_nonneg, ← ENNReal.ofReal_add dist_nonneg hε.le,
    ENNReal.ofReal_lt_ofReal_iff (by positivity)] at h2
  linarith

theorem gls_exact_split {X : Type*} [MetricSpace X] (hX : IsLengthSpace X) (z y : X)
    {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hK : IsCompact (Metric.closedBall z a))
    (hzy : dist z y ≤ a + b) : ∃ w, dist z w ≤ a ∧ dist w y ≤ b := by
  obtain ⟨w, hw, hmin⟩ := hK.exists_isMinOn ⟨z, Metric.mem_closedBall_self ha⟩
    (f := fun w => dist w y) (continuous_id.dist continuous_const).continuousOn
  refine ⟨w, by rw [dist_comm]; exact hw, ?_⟩
  refine le_of_forall_pos_lt_add fun ε hε => ?_
  obtain ⟨v, hv1, hv2⟩ := gls_approx_split hX z y ha hb hε hzy
  have := hmin (show v ∈ Metric.closedBall z a by rw [Metric.mem_closedBall, dist_comm]; exact hv1)
  simp only [Set.mem_ofPred_eq] at this
  linarith

theorem gls_proper {X : Type*} [MetricSpace X] [CompleteSpace X] [LocallyCompactSpace X]
    (hX : IsLengthSpace X) (p : X) (r : ℝ) : IsCompact (Metric.closedBall p r) := by
  set S : Set ℝ := {r | IsCompact (Metric.closedBall p r)} with hS
  have hdown : ∀ r r', r' ≤ r → r ∈ S → r' ∈ S := fun r r' h hr =>
    IsCompact.of_isClosed_subset hr Metric.isClosed_closedBall
      (Metric.closedBall_subset_closedBall h)
  have h0 : (0 : ℝ) ∈ S := by
    show IsCompact (Metric.closedBall p 0)
    rw [Metric.closedBall_zero]; exact isCompact_singleton
  by_contra hr
  have hbdd : BddAbove S := ⟨r, fun r' hr' => by
    by_contra h; exact hr (hdown r' r (le_of_not_ge h) hr')⟩
  set ρ := sSup S with hρ
  have hρ0 : 0 ≤ ρ := le_csSup hbdd h0
  have hbelow : ∀ r' < ρ, r' ∈ S := fun r' h => by
    obtain ⟨s, hs, hlt⟩ := exists_lt_of_lt_csSup ⟨0, h0⟩ h
    exact hdown s r' hlt.le hs
  -- the ball of radius ρ is compact
  have hρS : ρ ∈ S := by
    apply TotallyBounded.isCompact_of_isClosed _ Metric.isClosed_closedBall
    rw [Metric.totallyBounded_iff]
    intro ε hε
    set r₀ := max (ρ - ε / 2) 0 with hr₀
    have hr₀S : r₀ ∈ S := by
      rcases le_total (ρ - ε / 2) 0 with h | h
      · rw [hr₀, max_eq_right h]; exact h0
      · rw [hr₀, max_eq_left h]; exact hbelow _ (by linarith)
    obtain ⟨t, -, htf, hcov⟩ := finite_cover_balls_of_compact hr₀S (e := ε / 4) (by linarith)
    refine ⟨t, htf, fun x hx => ?_⟩
    rw [Metric.mem_closedBall, dist_comm] at hx
    have hr₀0 : 0 ≤ r₀ := le_max_right _ _
    have hr₀ρ : ρ - ε / 2 ≤ r₀ := le_max_left _ _
    have hr₀ρ' : r₀ ≤ ρ := max_le (by linarith) hρ0
    obtain ⟨w, hw1, hw2⟩ := gls_approx_split hX p x hr₀0 (b := ρ - r₀) (ε := ε / 4)
      (by linarith) (by linarith) (by linarith)
    have hwmem : w ∈ Metric.closedBall p r₀ := by rw [Metric.mem_closedBall, dist_comm]; exact hw1
    obtain ⟨c, hc, hwc⟩ := Set.mem_iUnion₂.mp (hcov hwmem)
    refine Set.mem_iUnion₂.mpr ⟨c, hc, ?_⟩
    rw [Metric.mem_ball] at hwc ⊢
    have := dist_triangle x w c
    rw [dist_comm x w] at this
    linarith
  -- and it extends a bit further
  obtain ⟨K', hK'c, hK'⟩ := exists_compact_superset hρS
  obtain ⟨δ, hδ, hthick⟩ := hρS.exists_thickening_subset_open isOpen_interior hK'
  have : ρ + δ / 2 ∈ S := by
    refine IsCompact.of_isClosed_subset hK'c Metric.isClosed_closedBall fun x hx => ?_
    rw [Metric.mem_closedBall, dist_comm] at hx
    obtain ⟨w, hw1, hw2⟩ := gls_approx_split hX p x hρ0 (b := δ / 2) (ε := δ / 2)
      (by linarith) (by linarith) hx
    apply interior_subset
    apply hthick
    rw [Metric.mem_thickening_iff]
    exact ⟨w, by rw [Metric.mem_closedBall, dist_comm]; exact hw1, by rw [dist_comm]; linarith⟩
  have := le_csSup hbdd this
  linarith

theorem gls_finite_chain {X : Type*} [MetricSpace X] (hX : IsLengthSpace X)
    (hP : ∀ (p : X) (r : ℝ), IsCompact (Metric.closedBall p r)) (x y : X) (F : Finset I) :
    ∃ f : I → X, f 0 = x ∧ f 1 = y ∧ (∀ t, dist x (f t) ≤ dist x y) ∧
      ∀ s ∈ insert 0 (insert 1 F), ∀ t ∈ insert 0 (insert 1 F),
        dist (f s) (f t) ≤ dist x y * |(s : ℝ) - t| := by
  set D := dist x y with hD
  have hD0 : 0 ≤ D := dist_nonneg
  induction F using Finset.induction_on with
  | empty =>
    refine ⟨fun t => if t = 1 then y else x, by simp, by simp, fun t => ?_, ?_⟩
    · by_cases ht : t = 1 <;> simp [ht, hD]
    · intro s hs t ht
      simp only [insert_empty_eq, Finset.mem_insert, Finset.mem_singleton] at hs ht
      rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> simp [hD, dist_comm]
  | insert t F htF ih =>
    obtain ⟨f, hf0, hf1, hfx, hf⟩ := ih
    set G := insert (0 : I) (insert 1 F) with hG
    by_cases htG : t ∈ G
    · refine ⟨f, hf0, hf1, hfx, ?_⟩
      have : insert (0 : I) (insert 1 (insert t F)) = G := by
        ext u; simp only [hG, Finset.mem_insert] at htG ⊢
        constructor
        · rintro (h | h | h | h)
          · exact Or.inl h
          · exact Or.inr (Or.inl h)
          · subst h; exact htG
          · exact Or.inr (Or.inr h)
        · tauto
      rw [this]; exact hf
    have ht0 : (0 : I) ≠ t := fun h => htG (by rw [hG, h]; exact Finset.mem_insert_self _ _)
    have ht1 : (1 : I) ≠ t := fun h => htG (by
      rw [hG, h]; exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
    have h0t : (0 : I) < t := lt_of_le_of_ne t.2.1 ht0
    have ht1' : t < (1 : I) := lt_of_le_of_ne t.2.2 ht1.symm
    have hLo : (G.filter (· < t)).Nonempty :=
      ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_insert_self _ _, h0t⟩⟩
    have hHi : (G.filter (t < ·)).Nonempty :=
      ⟨1, Finset.mem_filter.mpr ⟨Finset.mem_insert_of_mem (Finset.mem_insert_self _ _), ht1'⟩⟩
    set sl := (G.filter (· < t)).max' hLo with hsl
    set sh := (G.filter (t < ·)).min' hHi with hsh
    have hslm := Finset.mem_filter.mp ((G.filter (· < t)).max'_mem hLo)
    have hshm := Finset.mem_filter.mp ((G.filter (t < ·)).min'_mem hHi)
    rw [← hsl] at hslm
    rw [← hsh] at hshm
    have hslt : (sl : ℝ) < t := hslm.2
    have htsh : (t : ℝ) < sh := hshm.2
    have hsplit : dist (f sl) (f sh) ≤ D * ((t : ℝ) - sl) + D * ((sh : ℝ) - t) := by
      have := hf sl hslm.1 sh hshm.1
      rw [abs_of_neg (by linarith)] at this
      linarith
    obtain ⟨w, hw1, hw2⟩ := gls_exact_split hX (f sl) (f sh)
      (mul_nonneg hD0 (by linarith)) (mul_nonneg hD0 (by linarith)) (hP _ _) hsplit
    have hw : ∀ u ∈ G, dist (f u) w ≤ D * |(u : ℝ) - t| := by
      intro u hu
      have hut : u ≠ t := fun h => htG (by rw [← h]; exact hu)
      rcases lt_or_gt_of_ne hut with h | h
      · have hle : u ≤ sl := Finset.le_max' _ u (Finset.mem_filter.mpr ⟨hu, h⟩)
        have h1 := hf u hu sl hslm.1
        have hle' : (u : ℝ) ≤ sl := hle
        have hut' : (u : ℝ) < t := h
        rw [abs_of_nonpos (by linarith)] at h1
        rw [abs_of_neg (by linarith)]
        calc dist (f u) w ≤ dist (f u) (f sl) + dist (f sl) w := dist_triangle _ _ _
          _ ≤ D * -((u : ℝ) - sl) + D * ((t : ℝ) - sl) := add_le_add h1 hw1
          _ = D * -((u : ℝ) - t) := by ring
      · have hle : sh ≤ u := Finset.min'_le _ u (Finset.mem_filter.mpr ⟨hu, h⟩)
        have h1 := hf u hu sh hshm.1
        have hle' : (sh : ℝ) ≤ u := hle
        have hut' : (t : ℝ) < u := h
        rw [abs_of_nonneg (by linarith)] at h1
        rw [abs_of_pos (by linarith)]
        calc dist (f u) w ≤ dist (f u) (f sh) + dist (f sh) w := dist_triangle _ _ _
          _ ≤ D * ((u : ℝ) - sh) + D * ((sh : ℝ) - t) := add_le_add h1 (by rw [dist_comm]; exact hw2)
          _ = D * ((u : ℝ) - t) := by ring
    refine ⟨Function.update f t w, by rw [Function.update_of_ne ht0]; exact hf0,
      by rw [Function.update_of_ne ht1]; exact hf1, fun u => ?_, ?_⟩
    · by_cases hu : u = t
      · subst hu
        rw [Function.update_self, ← hf0]
        have := hw 0 (Finset.mem_insert_self _ _)
        have h2 : |((0 : I) : ℝ) - u| ≤ 1 := by
          rw [abs_le]; have := u.2.1; have := u.2.2; constructor <;> simp <;> linarith
        calc dist (f 0) w ≤ D * |((0 : I) : ℝ) - u| := this
          _ ≤ D * 1 := mul_le_mul_of_nonneg_left h2 hD0
          _ = D := mul_one D
      · rw [Function.update_of_ne hu]; exact hfx u
    · have hmem : ∀ u, u ∈ insert (0 : I) (insert 1 (insert t F)) → u = t ∨ u ∈ G := by
        intro u hu
        simp only [hG, Finset.mem_insert] at hu ⊢
        tauto
      intro s hs u hu
      rcases hmem s hs with rfl | hs' <;> rcases hmem u hu with rfl | hu'
      · simp
      · rw [Function.update_self, Function.update_of_ne (fun h => htG (by rw [← h]; exact hu')), dist_comm,
          abs_sub_comm]
        exact hw u hu'
      · rw [Function.update_self, Function.update_of_ne (fun h => htG (by rw [← h]; exact hs'))]
        exact hw s hs'
      · rw [Function.update_of_ne (fun h => htG (by rw [← h]; exact hs')),
          Function.update_of_ne (fun h => htG (by rw [← h]; exact hu'))]
        exact hf s hs' u hu'

theorem gls_geodesic {X : Type*} [MetricSpace X] (hX : IsLengthSpace X)
    (hP : ∀ (p : X) (r : ℝ), IsCompact (Metric.closedBall p r)) (x y : X) :
    ∃ γ : Path x y, pathLength γ = edist x y := by
  set D := dist x y with hD
  have hD0 : 0 ≤ D := dist_nonneg
  let T : I × I → Set (I → X) := fun i =>
    {f | f 0 = x ∧ f 1 = y ∧ dist (f i.1) (f i.2) ≤ D * |(i.1 : ℝ) - i.2|}
  have hTc : ∀ i, IsClosed (T i) := fun i =>
    (isClosed_eq (continuous_apply 0) continuous_const).inter
      ((isClosed_eq (continuous_apply 1) continuous_const).inter
      (isClosed_le ((continuous_apply i.1).dist (continuous_apply i.2)) continuous_const))
  have hK : IsCompact (Set.pi Set.univ fun _ : I => Metric.closedBall x D) :=
    isCompact_univ_pi fun _ => hP x D
  obtain ⟨f, hfK, hfT⟩ := hK.inter_iInter_nonempty T hTc (fun u => by
    obtain ⟨f, hf0, hf1, hfx, hf⟩ :=
      gls_finite_chain hX hP x y (u.image Prod.fst ∪ u.image Prod.snd)
    refine ⟨f, fun t _ => by rw [Metric.mem_closedBall, dist_comm]; exact hfx t, ?_⟩
    refine Set.mem_iInter₂.mpr fun i hi => ⟨hf0, hf1, hf i.1 ?_ i.2 ?_⟩
    · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hi)))
    · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hi))))
  have hfT' := Set.mem_iInter.mp hfT
  have hf0 : f 0 = x := (hfT' (0, 0)).1
  have hf1 : f 1 = y := (hfT' (0, 0)).2.1
  have hlip : ∀ s t : I, dist (f s) (f t) ≤ D * |(s : ℝ) - t| := fun s t => (hfT' (s, t)).2.2
  have hcont : Continuous f := by
    refine (LipschitzWith.of_dist_le_mul (K := Real.toNNReal D) fun s t => ?_).continuous
    rw [Real.coe_toNNReal _ hD0, Subtype.dist_eq, Real.dist_eq]
    exact hlip s t
  let γ : Path x y := { toFun := f, continuous_toFun := hcont, source' := hf0, target' := hf1 }
  refine ⟨γ, le_antisymm ?_ ?_⟩
  · rw [edist_dist]
    exact gls_eVariation_le_of_lipschitz f D hD0 hlip
  · have := eVariationOn.edist_le f (Set.mem_univ (0 : I)) (Set.mem_univ (1 : I))
    rw [hf0, hf1] at this
    exact this

/-- Hopf-Rinow-Cohn-Vossen: in a complete, locally compact length space every closed ball is
compact, and the distance between any two points is the length of some path joining them, so
the space is a geodesic space. -/
theorem complete_locally_compact_length_space_is_geodesic
    (X : Type*) [MetricSpace X] [CompleteSpace X] [LocallyCompactSpace X]
    (hX : IsLengthSpace X) :
    (∀ (x : X) (r : ℝ), IsCompact (Metric.closedBall x r)) ∧ IsGeodesicSpace X := by
  exact ⟨fun x r => gls_proper hX x r, hX, gls_geodesic hX (fun x r => gls_proper hX x r)⟩

/-- The plane without the origin, with the ordinary straight-line distance. -/
abbrev PuncturedPlane : Type := {p : EuclideanSpace ℝ (Fin 2) // p ≠ 0}

/-- The point (-1, 0) of the punctured plane. -/
noncomputable def ptLeft : PuncturedPlane := ⟨!₂[-1, 0], by
  intro h; have := congrArg (fun v : EuclideanSpace ℝ (Fin 2) => v 0) h; simp at this⟩

/-- The point (1, 0) of the punctured plane. -/
noncomputable def ptRight : PuncturedPlane := ⟨!₂[1, 0], by
  intro h; have := congrArg (fun v : EuclideanSpace ℝ (Fin 2) => v 0) h; simp at this⟩

theorem gls_euclid_eq_zero {v : EuclideanSpace ℝ (Fin 2)} (h0 : v 0 = 0) (h1 : v 1 = 0) :
    v = 0 := by
  ext i; fin_cases i <;> simp [h0, h1]

theorem gls_dist_plane (v w : EuclideanSpace ℝ (Fin 2)) :
    dist v w = Real.sqrt ((v 0 - w 0) ^ 2 + (v 1 - w 1) ^ 2) := by
  rw [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, Real.dist_eq, sq_abs, sq_abs]

theorem gls_punctured_path (x y : PuncturedPlane) {h : ℝ} (hh : 0 < h) :
    ∃ γ : Path x y, pathLength γ ≤ ENNReal.ofReal (dist x y * (1 + h)) := by
  obtain ⟨x, hx⟩ := x
  obtain ⟨y, hy⟩ := y
  set a := y 0 - x 0 with ha
  set b := y 1 - x 1 with hb
  set k := -(x 0) * b + x 1 * a with hk
  set c : ℝ := if 0 ≤ k then h else -h with hc
  have hck : 0 ≤ c * k := by
    rw [hc]; split_ifs with h' <;> nlinarith
  have hc2 : c ^ 2 = h ^ 2 := by rw [hc]; split_ifs <;> ring
  set J : EuclideanSpace ℝ (Fin 2) := !₂[-b, a] with hJ
  let m : ℝ → ℝ := fun t => min t (1 - t)
  let g : I → EuclideanSpace ℝ (Fin 2) := fun t =>
    x + (t : ℝ) • (y - x) + (c * m t) • J
  have hg0 : ∀ t : I, g t 0 = x 0 + t * a - c * m t * b := by
    intro t; simp [g, hJ, ha]; ring
  have hg1 : ∀ t : I, g t 1 = x 1 + t * b + c * m t * a := by
    intro t; simp [g, hJ, hb]
  have hgne : ∀ t : I, g t ≠ 0 := by
    intro t ht
    have e0 := hg0 t
    have e1 := hg1 t
    rw [ht] at e0 e1
    simp only [PiLp.zero_apply] at e0 e1
    have hm0 : 0 ≤ m t := le_min t.2.1 (by linarith [t.2.2])
    have hkey : k + c * m t * (a ^ 2 + b ^ 2) = 0 := by
      linear_combination b * e0 - a * e1
    have hkey2 : h ^ 2 * (m t * (a ^ 2 + b ^ 2)) = 0 := by
      have : c * k + c ^ 2 * (m t * (a ^ 2 + b ^ 2)) = 0 := by linear_combination c * hkey
      rw [hc2] at this
      have h1 : 0 ≤ h ^ 2 * (m t * (a ^ 2 + b ^ 2)) := by positivity
      linarith
    rcases mul_eq_zero.mp hkey2 with h2 | h2
    · exact absurd h2 (by positivity)
    rcases mul_eq_zero.mp h2 with h3 | h3
    · rcases min_choice (t : ℝ) (1 - t) with h4 | h4
      · have : (t : ℝ) = 0 := by rw [← h4]; exact h3
        rw [h3, this] at e0 e1
        exact hx (gls_euclid_eq_zero (by linarith) (by linarith))
      · have : (1 : ℝ) - t = 0 := by rw [← h4]; exact h3
        have : (t : ℝ) = 1 := by linarith
        rw [h3, this] at e0 e1
        exact hy (gls_euclid_eq_zero (by linarith) (by linarith))
    · have ha0 : a = 0 := by nlinarith
      have hb0 : b = 0 := by nlinarith
      rw [ha0, hb0] at e0 e1
      exact hx (gls_euclid_eq_zero (by linarith) (by linarith))
  have hgc : Continuous g := by
    have : Continuous m := continuous_id.min (continuous_const.sub continuous_id)
    fun_prop
  let γ : Path (⟨x, hx⟩ : PuncturedPlane) ⟨y, hy⟩ :=
    { toFun := fun t => ⟨g t, hgne t⟩
      continuous_toFun := hgc.subtype_mk _
      source' := by ext1; simp [g, m]
      target' := by ext1; simp [g, m] }
  refine ⟨γ, ?_⟩
  have hD : dist (⟨x, hx⟩ : PuncturedPlane) ⟨y, hy⟩ = Real.sqrt (a ^ 2 + b ^ 2) := by
    rw [Subtype.dist_eq, gls_dist_plane]; congr 1; ring
  rw [hD]
  apply gls_eVariation_le_of_lipschitz _ _ (by positivity)
  intro s t
  show dist (g s) (g t) ≤ _
  rw [gls_dist_plane, hg0, hg0, hg1, hg1]
  have hm : (m s - m t) ^ 2 ≤ ((s : ℝ) - t) ^ 2 := by
    rw [sq_le_sq]
    have := abs_min_sub_min_le_max (s : ℝ) (1 - s) t (1 - t)
    rw [show (1 - (s : ℝ)) - (1 - t) = -((s : ℝ) - t) by ring, abs_neg, max_self] at this
    exact this
  rw [Real.sqrt_le_iff]
  refine ⟨by positivity, ?_⟩
  rw [mul_pow, mul_pow, sq_abs, Real.sq_sqrt (by positivity)]
  have hE : (x 0 + s * a - c * m s * b - (x 0 + t * a - c * m t * b)) ^ 2 +
      (x 1 + s * b + c * m s * a - (x 1 + t * b + c * m t * a)) ^ 2 =
      (a ^ 2 + b ^ 2) * (((s : ℝ) - t) ^ 2 + h ^ 2 * (m s - m t) ^ 2) := by
    linear_combination (a ^ 2 + b ^ 2) * (m s - m t) ^ 2 * hc2
  rw [hE]
  have hab : 0 ≤ a ^ 2 + b ^ 2 := by positivity
  have : ((s : ℝ) - t) ^ 2 + h ^ 2 * (m s - m t) ^ 2 ≤ (1 + h) ^ 2 * ((s : ℝ) - t) ^ 2 := by
    nlinarith [mul_le_mul_of_nonneg_left hm (sq_nonneg h), mul_nonneg hh.le (sq_nonneg ((s : ℝ) - t))]
  calc (a ^ 2 + b ^ 2) * (((s : ℝ) - t) ^ 2 + h ^ 2 * (m s - m t) ^ 2)
      ≤ (a ^ 2 + b ^ 2) * ((1 + h) ^ 2 * ((s : ℝ) - t) ^ 2) := mul_le_mul_of_nonneg_left this hab
    _ = _ := by ring

/-- The plane with the origin removed, with the ordinary distance, is a length space. -/
theorem punctured_plane_is_length_space : IsLengthSpace PuncturedPlane := by
  intro x y
  apply le_antisymm
  · refine le_iInf fun γ => ?_
    have := eVariationOn.edist_le (γ : I → PuncturedPlane) (Set.mem_univ (0 : I))
      (Set.mem_univ (1 : I))
    simpa [pathLength] using this
  · refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
    set D := dist x y with hD
    have hD0 : 0 ≤ D := dist_nonneg
    have hε' : (0 : ℝ) < ε := hε
    obtain ⟨γ, hγ⟩ := gls_punctured_path x y (h := ε / (D + 1)) (by positivity)
    refine (iInf_le _ γ).trans (hγ.trans ?_)
    rw [edist_dist, ← hD, ← ENNReal.ofReal_coe_nnreal, ← ENNReal.ofReal_add hD0 hε'.le]
    apply ENNReal.ofReal_le_ofReal
    have : D * (ε / (D + 1)) ≤ ε := by
      rw [mul_div_assoc', div_le_iff₀ (by positivity)]
      nlinarith
    nlinarith

/-- In the plane without the origin, (-1, 0) and (1, 0) are at distance 2, but every path
between them avoiding the origin is longer than 2: no shortest path exists, so the punctured
plane is not a geodesic space. -/
theorem punctured_plane_no_shortest_path :
    edist ptLeft ptRight = 2 ∧ ∀ γ : Path ptLeft ptRight, 2 < pathLength γ := by
  constructor
  · rw [Subtype.edist_eq, edist_dist, gls_dist_plane]
    simp [ptLeft, ptRight]
    rw [show ((-1 : ℝ) - 1) ^ 2 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · intro γ
    have hc : Continuous fun t : I => (γ t : EuclideanSpace ℝ (Fin 2)) 0 := by fun_prop
    obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hc
      (show (0 : ℝ) ∈ Set.Icc ((γ 0 : EuclideanSpace ℝ (Fin 2)) 0) ((γ 1 : EuclideanSpace ℝ (Fin 2)) 0) by
        rw [γ.source, γ.target]; simp [ptLeft, ptRight])
    simp only at ht
    set v : EuclideanSpace ℝ (Fin 2) := (γ t : EuclideanSpace ℝ (Fin 2)) with hv
    have hv1 : v 1 ≠ 0 := fun h => (γ t).2 (gls_euclid_eq_zero ht h)
    have hsq : 0 < v 1 ^ 2 := by positivity
    have h1 : 1 < dist ptLeft (γ t) := by
      rw [Subtype.dist_eq, gls_dist_plane, ← hv, ht]
      simp [ptLeft]
      rw [Real.lt_sqrt (by norm_num)]
      nlinarith
    have h2 : 1 < dist (γ t) ptRight := by
      rw [Subtype.dist_eq, gls_dist_plane, ← hv, ht]
      simp [ptRight]
      rw [Real.lt_sqrt (by norm_num)]
      nlinarith
    have h3 := gls_edist_add_edist_le (γ : I → PuncturedPlane) t
    simp only [Path.source, Path.target, edist_dist] at h3
    rw [← ENNReal.ofReal_add dist_nonneg dist_nonneg] at h3
    refine lt_of_lt_of_le ?_ h3
    have h4 : ENNReal.ofReal 2 < ENNReal.ofReal (dist ptLeft (γ t) + dist (γ t) ptRight) :=
      (ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr (by linarith)
    rwa [ENNReal.ofReal_ofNat] at h4

-- The 5-step routes along the grid from (0, 0) to (3, 2): strings of 5 steps with exactly
-- 3 east steps. There are 10 of them, which is C(5, 2).
example : (Finset.univ.filter
    (fun s : Fin 5 → Bool => (Finset.univ.filter (fun i => s i = true)).card = 3)).card = 10 := by
  decide
example : Nat.choose 5 2 = 10 := by decide
-- Half-block and third-block grids: C(10, 4) = 210 and C(15, 6) = 5005 shortest grid routes.
example : Nat.choose 10 4 = 210 := by decide
example : Nat.choose 15 6 = 5005 := by decide
-- Taxicab distance from (0, 0) to (3, 2): 3 blocks east plus 2 blocks north.
example : |(3 : ℤ) - 0| + |(2 : ℤ) - 0| = 5 := by decide

#print axioms complete_locally_compact_length_space_is_geodesic
#print axioms punctured_plane_is_length_space
#print axioms punctured_plane_no_shortest_path
#print axioms gls_eVariation_le_of_lipschitz
#print axioms gls_edist_add_edist_le
#print axioms gls_approx_split
#print axioms gls_exact_split
#print axioms gls_proper
#print axioms gls_finite_chain
#print axioms gls_geodesic
#print axioms gls_euclid_eq_zero
#print axioms gls_dist_plane
#print axioms gls_punctured_path
