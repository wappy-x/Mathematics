-- Structure of locally compact abelian groups: every closed subgroup of ℝⁿ becomes ℝ^a × ℤ^b × 0 after an invertible linear change of coordinates, a subgroup of the line other than 0 is the grid εℤ or dense according as the infimum ε of its positive members is positive or zero, and the closure of the subgroup of the plane made by (1, 0), (0, 1) and (√2, 0) is ℝ × ℤ.
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.Algebra.Order.Group.Pointwise.CompleteLattice
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Algebra.GCDMonoid.Nat
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup

open Filter Topology

/-- In a closed subgroup `H` of ℝⁿ, the nonzero members of a subspace `W` that meets the
subspace of lines inside `H` only in 0 stay a fixed distance away from 0. -/
theorem lcag_small_elements_zero {n : ℕ} (H : AddSubgroup (Fin n → ℝ))
    (hH : IsClosed (H : Set (Fin n → ℝ))) (W : Submodule ℝ (Fin n → ℝ))
    (hW : ∀ u ∈ W, (∀ t : ℝ, t • u ∈ H) → u = 0) :
    ∃ ε > 0, ∀ x ∈ H, x ∈ W → ‖x‖ < ε → x = 0 := by
  by_contra hcon
  push Not at hcon
  have hseq : ∀ k : ℕ, ∃ x ∈ H, x ∈ W ∧ ‖x‖ < 1 / ((k : ℝ) + 1) ∧ x ≠ 0 :=
    fun k => hcon _ (by positivity)
  choose x hxH hxW hxn hx0 using hseq
  have hus : ∀ k, ‖x k‖⁻¹ • x k ∈ Metric.sphere (0 : Fin n → ℝ) 1 := by
    intro k
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm]
    exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hx0 k))
  obtain ⟨u0, hu0s, φ, hφ, hlim⟩ := (isCompact_sphere (0 : Fin n → ℝ) 1).tendsto_subseq hus
  have hu0W : u0 ∈ W := (Submodule.closed_of_finiteDimensional W).mem_of_tendsto hlim
    (Eventually.of_forall fun k => W.smul_mem _ (hxW _))
  have hxlim : Tendsto (fun k => ‖x k‖) atTop (𝓝 0) :=
    squeeze_zero (fun k => norm_nonneg _) (fun k => (hxn k).le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  have hxlim' : Tendsto (fun k => ‖x (φ k)‖) atTop (𝓝 0) := hxlim.comp hφ.tendsto_atTop
  have hV : ∀ t : ℝ, t • u0 ∈ H := by
    intro t
    refine hH.mem_of_tendsto (b := atTop) (f := fun k => (⌊t / ‖x (φ k)‖⌋ : ℤ) • x (φ k)) ?_ ?_
    · have h1 : Tendsto (fun k => t • (‖x (φ k)‖⁻¹ • x (φ k))) atTop (𝓝 (t • u0)) :=
        hlim.const_smul t
      have h2 : Tendsto (fun k => (((⌊t / ‖x (φ k)‖⌋ : ℤ) : ℝ) - t / ‖x (φ k)‖) • x (φ k))
          atTop (𝓝 0) := by
        apply squeeze_zero_norm (a := fun k => ‖x (φ k)‖) _ hxlim'
        intro k
        rw [norm_smul, Real.norm_eq_abs]
        have h3 : |(((⌊t / ‖x (φ k)‖⌋ : ℤ) : ℝ) - t / ‖x (φ k)‖)| ≤ 1 := by
          rw [abs_le]
          constructor <;>
            linarith [Int.floor_le (t / ‖x (φ k)‖), Int.lt_floor_add_one (t / ‖x (φ k)‖)]
        calc _ ≤ 1 * ‖x (φ k)‖ := mul_le_mul_of_nonneg_right h3 (norm_nonneg _)
          _ = _ := one_mul _
      have h4 := h1.add h2
      rw [add_zero] at h4
      refine h4.congr (fun k => ?_)
      rw [smul_smul, ← add_smul, ← Int.cast_smul_eq_zsmul ℝ]
      congr 1
      rw [div_eq_mul_inv]
      ring
    · exact Eventually.of_forall fun k => AddSubgroup.zsmul_mem _ (hxH _) _
  have := hW u0 hu0W hV
  rw [this] at hu0s
  simp at hu0s

#print axioms lcag_small_elements_zero

/-- A multiple `r` of a coordinate vector lies in the set ℝ^a × ℤ^b × 0 when the coordinate is
among the first `a`, or is among the next `b` and `r` is a whole number. -/
theorem lcag_single_mem {n a b : ℕ} (k : Fin n) (r : ℝ)
    (hk : k.val < a ∨ (a ≤ k.val ∧ k.val < a + b ∧ ∃ z : ℤ, r = z)) :
    r • Pi.single k (1 : ℝ) ∈ {x : Fin n → ℝ | ∀ i : Fin n, (a ≤ i.val → i.val < a + b →
      ∃ z : ℤ, x i = (z : ℝ)) ∧ (a + b ≤ i.val → x i = 0)} := by
  intro i
  by_cases hik : i = k
  · subst hik
    simp only [Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]
    rcases hk with hk | ⟨hk1, hk2, z, hz⟩
    · exact ⟨fun h1 _ => absurd h1 (by omega), fun h => absurd h (by omega)⟩
    · exact ⟨fun _ _ => ⟨z, hz⟩, fun h => absurd h (by omega)⟩
  · simp only [Pi.smul_apply, Pi.single_eq_of_ne hik, smul_eq_mul, mul_zero]
    exact ⟨fun _ _ => ⟨0, by simp⟩, fun _ => by simp⟩

#print axioms lcag_single_mem

/-- **Closed subgroups of ℝⁿ.** If H is a subgroup of ℝⁿ that is closed (it holds every point
it comes arbitrarily near), then there are whole numbers a and b with a + b ≤ n and an
invertible linear change of coordinates A of ℝⁿ that turns H into ℝ^a × ℤ^b × {0}^(n-a-b):
the first a coordinates are free, the next b are whole numbers, and the rest are 0. -/
theorem closed_subgroup_of_euclidean_space_eq_reals_times_integers {n : ℕ}
    (H : AddSubgroup (Fin n → ℝ)) (hH : IsClosed (H : Set (Fin n → ℝ))) :
    ∃ a b : ℕ, a + b ≤ n ∧ ∃ A : (Fin n → ℝ) ≃ₗ[ℝ] (Fin n → ℝ),
      A '' (H : Set (Fin n → ℝ)) =
        {x | ∀ i : Fin n, (a ≤ i.val → i.val < a + b → ∃ z : ℤ, x i = (z : ℝ)) ∧
          (a + b ≤ i.val → x i = 0)} := by
  classical
  -- the subspace of lines inside H
  let V : Submodule ℝ (Fin n → ℝ) :=
    { carrier := {v | ∀ t : ℝ, t • v ∈ H}
      add_mem' := fun {v w} hv hw t => by rw [smul_add]; exact H.add_mem (hv t) (hw t)
      zero_mem' := fun t => by rw [smul_zero]; exact H.zero_mem
      smul_mem' := fun c v hv t => by rw [smul_smul]; exact hv _ }
  have hVH : ∀ v ∈ V, v ∈ H := fun v hv => by simpa using hv 1
  obtain ⟨W, hVW⟩ := Submodule.exists_isCompl V
  have hWV : ∀ u ∈ W, (∀ t : ℝ, t • u ∈ H) → u = 0 :=
    fun u hu ht => (Submodule.disjoint_def.mp hVW.disjoint) u ht hu
  obtain ⟨ε, hε, hεH⟩ := lcag_small_elements_zero H hH W hWV
  let L : Submodule ℤ (Fin n → ℝ) := AddSubgroup.toIntSubmodule H ⊓ W.restrictScalars ℤ
  have hLmem : ∀ x, x ∈ L ↔ x ∈ H ∧ x ∈ W := fun x => Iff.rfl
  have hLd : DiscreteTopology L := by
    refine discreteTopology_of_isOpen_singleton_zero ?_
    rw [isOpen_induced_iff]
    refine ⟨Metric.ball 0 ε, Metric.isOpen_ball, ?_⟩
    ext y
    simp only [Set.mem_preimage, Metric.mem_ball, dist_zero_right, Set.mem_singleton_iff]
    constructor
    · intro hy
      have := hεH y ((hLmem y).1 y.2).1 ((hLmem y).1 y.2).2 hy
      exact Subtype.ext this
    · rintro rfl
      simpa using hε
  have hdec : ∀ h ∈ H, ∃ v ∈ V, ∃ l ∈ L, h = v + l := by
    intro h hh
    have : h ∈ V ⊔ W := hVW.sup_eq_top ▸ Submodule.mem_top
    obtain ⟨v, hv, w, hw, rfl⟩ := Submodule.mem_sup.mp this
    refine ⟨v, hv, w, (hLmem w).2 ⟨?_, hw⟩, rfl⟩
    simpa using H.sub_mem hh (hVH v hv)
  -- a basis of the lattice L
  let U := Submodule.span ℝ (L : Set (Fin n → ℝ))
  let L₀ : Submodule ℤ U := L.comap (U.subtype.restrictScalars ℤ)
  have h_img : U.subtype '' L₀ = L := by
    rw [← LinearMap.coe_restrictScalars ℤ U.subtype, ← Submodule.map_coe (U.subtype.restrictScalars ℤ),
      Submodule.map_comap_eq_self]
    exact fun x hx ↦ LinearMap.mem_range.mpr ⟨⟨x, Submodule.subset_span hx⟩, rfl⟩
  have : DiscreteTopology L₀ := by
    refine DiscreteTopology.preimage_of_continuous_injective (L : Set (Fin n → ℝ)) ?_
      (Submodule.injective_subtype _)
    exact LinearMap.continuous_of_finiteDimensional U.subtype
  have : IsZLattice ℝ L₀ := ⟨by
    rw [← (Submodule.map_injective_of_injective (Submodule.injective_subtype U)).eq_iff,
      Submodule.map_span, Submodule.map_top, Submodule.range_subtype, h_img]⟩
  have : Module.Free ℤ L₀ := ZLattice.module_free ℝ L₀
  have : Module.Finite ℤ L₀ := ZLattice.module_finite ℝ L₀
  let b := Module.finrank ℤ L₀
  let bL : Module.Basis (Fin b) ℤ L₀ := Module.finBasis ℤ L₀
  let bU := bL.ofZLatticeBasis ℝ L₀
  let e : Fin b → (Fin n → ℝ) := fun i => ((bL i : U) : Fin n → ℝ)
  have he_li : LinearIndependent ℝ e := by
    have := bU.linearIndependent.map' U.subtype (Submodule.ker_subtype U)
    convert this using 1
    ext i : 1
    simp [e, bU]
  have heL : ∀ i, e i ∈ L := fun i => (bL i).2
  have hLspan : ∀ l ∈ L, ∃ z : Fin b → ℤ, l = ∑ i, z i • e i := by
    intro l hl
    let l0 : L₀ := ⟨⟨l, Submodule.subset_span hl⟩, hl⟩
    refine ⟨fun i => bL.repr l0 i, ?_⟩
    let φ : L₀ →ₗ[ℤ] (Fin n → ℝ) := (U.subtype.restrictScalars ℤ).comp L₀.subtype
    calc l = φ l0 := rfl
      _ = φ (∑ i, bL.repr l0 i • bL i) := by rw [bL.sum_repr]
      _ = ∑ i, bL.repr l0 i • e i := by rw [map_sum]; simp only [map_zsmul]; rfl
  -- a basis of V
  let a := Module.finrank ℝ V
  let bV := Module.finBasis ℝ V
  let f : Fin a → (Fin n → ℝ) := fun j => (bV j : Fin n → ℝ)
  have hf_li : LinearIndependent ℝ f := bV.linearIndependent.map' V.subtype (Submodule.ker_subtype V)
  have hfV : ∀ v ∈ V, ∃ c : Fin a → ℝ, v = ∑ j, c j • f j := by
    intro v hv
    refine ⟨fun j => bV.repr ⟨v, hv⟩ j, ?_⟩
    calc v = V.subtype ⟨v, hv⟩ := rfl
      _ = V.subtype (∑ j, bV.repr ⟨v, hv⟩ j • bV j) := by rw [bV.sum_repr]
      _ = ∑ j, bV.repr ⟨v, hv⟩ j • f j := by rw [map_sum]; simp only [map_smul]; rfl
  -- together, completed to a basis of ℝⁿ
  let g : Fin a ⊕ Fin b → (Fin n → ℝ) := Sum.elim f e
  have hg_li : LinearIndependent ℝ g := by
    refine hf_li.sum_type he_li ?_
    refine Disjoint.mono (Submodule.span_le.mpr ?_) (Submodule.span_le.mpr ?_) hVW.disjoint
    · rintro _ ⟨j, rfl⟩; exact (bV j).2
    · rintro _ ⟨i, rfl⟩; exact ((hLmem _).1 (heL i)).2
  let S := Submodule.span ℝ (Set.range g)
  obtain ⟨C, hSC⟩ := Submodule.exists_isCompl S
  let c := Module.finrank ℝ C
  let bC := Module.finBasis ℝ C
  let k : Fin c → (Fin n → ℝ) := fun m => (bC m : Fin n → ℝ)
  have hk_li : LinearIndependent ℝ k := bC.linearIndependent.map' C.subtype (Submodule.ker_subtype C)
  let F : (Fin a ⊕ Fin b) ⊕ Fin c → (Fin n → ℝ) := Sum.elim g k
  have hF_li : LinearIndependent ℝ F := by
    refine hg_li.sum_type hk_li ?_
    refine Disjoint.mono_right (Submodule.span_le.mpr ?_) hSC.disjoint
    rintro _ ⟨m, rfl⟩; exact (bC m).2
  have hF_sp : ⊤ ≤ Submodule.span ℝ (Set.range F) := by
    rw [← hSC.sup_eq_top]
    refine sup_le ?_ ?_
    · exact Submodule.span_mono (by rintro _ ⟨s, rfl⟩; exact ⟨Sum.inl s, rfl⟩)
    · intro x hx
      have hx' : x = ∑ m, bC.repr ⟨x, hx⟩ m • k m := by
        calc x = C.subtype ⟨x, hx⟩ := rfl
          _ = C.subtype (∑ m, bC.repr ⟨x, hx⟩ m • bC m) := by rw [bC.sum_repr]
          _ = ∑ m, bC.repr ⟨x, hx⟩ m • k m := by rw [map_sum]; simp only [map_smul]; rfl
      rw [hx']
      exact Submodule.sum_mem _ fun m _ =>
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨Sum.inr m, rfl⟩)
  let B0 := Module.Basis.mk hF_li hF_sp
  have hcard : a + b + c = n := by
    have := Module.finrank_eq_card_basis B0
    simpa using this.symm
  let eqv : ((Fin a ⊕ Fin b) ⊕ Fin c) ≃ Fin n :=
    (Equiv.sumCongr finSumFinEquiv (Equiv.refl _)).trans (finSumFinEquiv.trans (finCongr hcard))
  let B := B0.reindex eqv
  refine ⟨a, b, by omega, B.equivFun, ?_⟩
  have hBF : ∀ s, B (eqv s) = F s := fun s => by simp [B, B0]
  have hAB : ∀ i, B.equivFun (B i) = Pi.single i (1 : ℝ) := by
    intro i
    ext j
    rw [B.equivFun_self]
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij]
  have hv1 : ∀ j : Fin a, (eqv (Sum.inl (Sum.inl j))).val = j.val := by intro j; simp [eqv]
  have hv2 : ∀ i : Fin b, (eqv (Sum.inl (Sum.inr i))).val = a + i.val := by intro i; simp [eqv]
  have hv3 : ∀ m : Fin c, (eqv (Sum.inr m)).val = a + b + m.val := by intro m; simp [eqv]
  let T : AddSubgroup (Fin n → ℝ) :=
    { carrier := {x | ∀ i : Fin n, (a ≤ i.val → i.val < a + b → ∃ z : ℤ, x i = (z : ℝ)) ∧
          (a + b ≤ i.val → x i = 0)}
      add_mem' := by
        intro x y hx hy i
        refine ⟨fun h1 h2 => ?_, fun h => ?_⟩
        · obtain ⟨z1, hz1⟩ := (hx i).1 h1 h2
          obtain ⟨z2, hz2⟩ := (hy i).1 h1 h2
          exact ⟨z1 + z2, by simp [hz1, hz2]⟩
        · simp [(hx i).2 h, (hy i).2 h]
      zero_mem' := fun i => ⟨fun _ _ => ⟨0, by simp⟩, fun _ => by simp⟩
      neg_mem' := by
        intro x hx i
        refine ⟨fun h1 h2 => ?_, fun h => ?_⟩
        · obtain ⟨z1, hz1⟩ := (hx i).1 h1 h2
          exact ⟨-z1, by simp [hz1]⟩
        · simp [(hx i).2 h] }
  change _ = (T : Set (Fin n → ℝ))
  ext x
  constructor
  · rintro ⟨h, hh, rfl⟩
    obtain ⟨v, hv, l, hl, rfl⟩ := hdec h hh
    rw [map_add]
    refine T.add_mem ?_ ?_
    · obtain ⟨cv, rfl⟩ := hfV v hv
      rw [map_sum]
      refine AddSubgroup.sum_mem _ fun j _ => ?_
      rw [map_smul, show f j = B (eqv (Sum.inl (Sum.inl j))) from (hBF (Sum.inl (Sum.inl j))).symm, hAB]
      exact lcag_single_mem _ _ (Or.inl (by rw [hv1]; exact j.2))
    · obtain ⟨z, rfl⟩ := hLspan l hl
      rw [map_sum]
      refine AddSubgroup.sum_mem _ fun i _ => ?_
      rw [map_zsmul, show e i = B (eqv (Sum.inl (Sum.inr i))) from (hBF (Sum.inl (Sum.inr i))).symm, hAB,
        ← Int.cast_smul_eq_zsmul ℝ]
      exact lcag_single_mem _ _ (Or.inr ⟨by rw [hv2]; omega, by rw [hv2]; omega, z i, rfl⟩)
  · intro hx
    refine ⟨B.equivFun.symm x, ?_, B.equivFun.apply_symm_apply x⟩
    rw [Module.Basis.equivFun_symm_apply]
    refine AddSubgroup.sum_mem _ fun i _ => ?_
    obtain ⟨s, rfl⟩ := eqv.surjective i
    rw [hBF]
    rcases s with (j | i') | m
    · exact hVH _ (V.smul_mem _ (bV j).2)
    · obtain ⟨z, hz⟩ := (hx (eqv (Sum.inl (Sum.inr i')))).1 (by rw [hv2]; omega) (by rw [hv2]; omega)
      rw [hz]
      simp only [F, g, Sum.elim_inl, Sum.elim_inr]
      rw [Int.cast_smul_eq_zsmul]
      exact AddSubgroup.zsmul_mem _ ((hLmem _).1 (heL _)).1 _
    · rw [(hx (eqv (Sum.inr m))).2 (by rw [hv3]; omega), zero_smul]
      exact H.zero_mem

/-- **On the line, a subgroup is a grid or dense.** Let H be a subgroup of ℝ other than {0},
and ε the infimum of its positive members. If ε > 0, then ε belongs to H and H is the grid εℤ
of its whole multiples; if ε = 0, then H is dense in ℝ. -/
theorem real_subgroup_is_grid_or_dense (H : AddSubgroup ℝ) (hH : H ≠ ⊥) :
    (0 < sInf {x : ℝ | x ∈ H ∧ 0 < x} →
        sInf {x : ℝ | x ∈ H ∧ 0 < x} ∈ H ∧
          H = AddSubgroup.zmultiples (sInf {x : ℝ | x ∈ H ∧ 0 < x})) ∧
      (sInf {x : ℝ | x ∈ H ∧ 0 < x} = 0 → Dense (H : Set ℝ)) := by
  have hne : ({x : ℝ | x ∈ H ∧ 0 < x}).Nonempty := by
    obtain ⟨⟨x, hx⟩, hx0⟩ := (H.ne_bot_iff_exists_ne_zero).mp hH
    have hx0' : x ≠ 0 := fun h => hx0 (Subtype.ext h)
    rcases lt_or_gt_of_ne hx0' with h | h
    · exact ⟨-x, H.neg_mem hx, by linarith⟩
    · exact ⟨x, hx, h⟩
  have hbdd : BddBelow {x : ℝ | x ∈ H ∧ 0 < x} := ⟨0, fun x hx => hx.2.le⟩
  refine ⟨fun hpos => ?_, fun hzero => ?_⟩
  · have hdisj : Disjoint (H : Set ℝ) (Set.Ioo 0 (sInf {x : ℝ | x ∈ H ∧ 0 < x})) := by
      rw [Set.disjoint_left]
      intro x hx hxI
      exact absurd (csInf_le hbdd ⟨hx, hxI.1⟩) (not_le.mpr hxI.2)
    obtain ⟨m, hm⟩ := AddSubgroup.exists_isLeast_pos hH hpos hdisj
    rw [hm.csInf_eq]
    exact ⟨hm.1.1, (AddSubgroup.zmultiples_eq_of_isLeast_mem_and_pos hm).symm⟩
  · apply AddSubgroup.dense_of_not_isolated_zero
    intro δ hδ
    obtain ⟨s, hs, hsδ⟩ := exists_lt_of_csInf_lt hne (hzero ▸ hδ)
    exact ⟨s, hs.1, hs.2, hsδ⟩


/-- **The closure of H₁ is ℝ × ℤ.** The subgroup of the plane made by the steps (1, 0), (0, 1)
and (√2, 0) comes arbitrarily near exactly the points whose second coordinate is a whole
number: its closure is the full line times the whole numbers. -/
theorem closure_of_h1_eq_line_times_integers :
    closure (AddSubgroup.closure
        {((1 : ℝ), (0 : ℝ)), ((0 : ℝ), (1 : ℝ)), (Real.sqrt 2, (0 : ℝ))} : Set (ℝ × ℝ)) =
      {p : ℝ × ℝ | ∃ k : ℤ, p.2 = (k : ℝ)} := by
  set G := AddSubgroup.closure
    {((1 : ℝ), (0 : ℝ)), ((0 : ℝ), (1 : ℝ)), (Real.sqrt 2, (0 : ℝ))} with hG
  ext p
  constructor
  · intro hp
    have hcl : IsClosed {p : ℝ × ℝ | ∃ k : ℤ, p.2 = (k : ℝ)} := by
      have : {p : ℝ × ℝ | ∃ k : ℤ, p.2 = (k : ℝ)} = Prod.snd ⁻¹' Set.range ((↑) : ℤ → ℝ) := by
        ext q; simp [eq_comm]
      rw [this]
      exact Int.isClosedEmbedding_coe_real.isClosed_range.preimage continuous_snd
    let T : AddSubgroup (ℝ × ℝ) :=
      { carrier := {p | ∃ k : ℤ, p.2 = k}
        add_mem' := by
          rintro x y ⟨k1, h1⟩ ⟨k2, h2⟩
          exact ⟨k1 + k2, by simp [h1, h2]⟩
        zero_mem' := ⟨0, by simp⟩
        neg_mem' := by
          rintro x ⟨k, h⟩
          exact ⟨-k, by simp [h]⟩ }
    have hle : G ≤ T := by
      rw [hG, AddSubgroup.closure_le]
      intro q hq
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq
      rcases hq with rfl | rfl | rfl
      · exact ⟨0, by simp⟩
      · exact ⟨1, by simp⟩
      · exact ⟨0, by simp⟩
    exact closure_minimal (fun q hq => hle hq) hcl hp
  · rintro ⟨k, hk⟩
    have hD : Dense (AddSubgroup.closure {Real.sqrt 2, (1 : ℝ)} : Set ℝ) :=
      dense_addSubgroupClosure_pair_iff.mpr (by rw [div_one]; exact irrational_sqrt_two)
    have hmap : ∀ x ∈ AddSubgroup.closure {Real.sqrt 2, (1 : ℝ)}, (x, (0 : ℝ)) ∈ G := by
      intro x hx
      induction hx using AddSubgroup.closure_induction with
      | mem y hy =>
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
        rcases hy with rfl | rfl
        · exact AddSubgroup.subset_closure (by simp)
        · exact AddSubgroup.subset_closure (by simp)
      | zero => simpa only [Prod.mk_zero_zero] using G.zero_mem
      | add y z _ _ hy hz => simpa using G.add_mem hy hz
      | neg y _ hy => simpa using G.neg_mem hy
    have hx0 : (p.1, (0 : ℝ)) ∈ closure (G : Set (ℝ × ℝ)) :=
      map_mem_closure (f := fun x : ℝ => (x, (0 : ℝ))) (t := (G : Set (ℝ × ℝ)))
        (continuous_id.prodMk continuous_const) (hD p.1)
        (fun x hx => hmap x hx)
    have hk' : ((0 : ℝ), (k : ℝ)) ∈ G := by
      have := AddSubgroup.zsmul_mem G
        (AddSubgroup.subset_closure (by simp) : ((0 : ℝ), (1 : ℝ)) ∈ G) k
      simpa using this
    have hx0' : (p.1, (0 : ℝ)) ∈ G.topologicalClosure := by
      rw [← SetLike.mem_coe, AddSubgroup.topologicalClosure_coe]; exact hx0
    have := G.topologicalClosure.add_mem hx0' (G.le_topologicalClosure hk')
    rw [← SetLike.mem_coe, AddSubgroup.topologicalClosure_coe] at this
    convert this using 1
    ext <;> simp [hk]


-- α = 3/2: the members (2m + 3n)/2 have smallest positive numerator gcd(2, 3) = 1, reached at m = -1, n = 1.
example : Nat.gcd 2 3 = 1 ∧ 2 * (-1 : ℤ) + 3 * 1 = 1 := by norm_num
-- H₂: the steps (1, 0) and (√2, 1) have determinant 1 · 1 - √2 · 0 = 1.
example : (1 : ℝ) * 1 - Real.sqrt 2 * 0 = 1 := by ring
-- 3(1, 0) + 5(√2, 1) = (3 + 5√2, 5), and (x - √2 y, y) sends it to (3, 5).
example : (3 + 5 * Real.sqrt 2) - Real.sqrt 2 * 5 = 3 := by ring
-- Types (a, b) with a + b ≤ n: 6 in the plane and 10 in space, (n + 1)(n + 2)/2.
example : ((Finset.range 3 ×ˢ Finset.range 3).filter (fun p : ℕ × ℕ => p.1 + p.2 ≤ 2)).card = 6 ∧
    ((Finset.range 4 ×ˢ Finset.range 4).filter (fun p : ℕ × ℕ => p.1 + p.2 ≤ 3)).card = 10 := by
  decide
-- Discrete ℚ: 1/1, ..., 1/10 make (1/2520)ℤ and 1/1, ..., 1/20 make (1/232792560)ℤ, which misses 1/23.
example : (Finset.Icc 1 10).lcm id = 2520 ∧ (Finset.Icc 1 20).lcm id = 232792560 ∧
    232792560 = 16 * 9 * 5 * 7 * 11 * 13 * 17 * 19 ∧ ¬ (23 ∣ 232792560) := by
  decide
-- Nonzero 2-adics: 12 = 2² · 3 and 40 = 2³ · 5 multiply to 480 = 2⁵ · 15.
example : 12 = 2 ^ 2 * 3 ∧ 40 = 2 ^ 3 * 5 ∧ 12 * 40 = 480 ∧ 480 = 2 ^ 5 * 15 := by norm_num
-- SL(2, ℝ) is not abelian: g = [[2, 1], [1, 1]] has determinant 1 and trace 3, gh = [[2, 3], [1, 2]], hg = [[3, 2], [1, 1]].
example : (2 : ℤ) * 1 - 1 * 1 = 1 ∧ (2 : ℤ) + 1 = 3 ∧
    !![(2 : ℤ), 1; 1, 1] * !![1, 1; 0, 1] = !![2, 3; 1, 2] ∧
    !![(1 : ℤ), 1; 0, 1] * !![2, 1; 1, 1] = !![3, 2; 1, 1] := by
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> rw [Matrix.mul_fin_two] <;> norm_num

#print axioms closed_subgroup_of_euclidean_space_eq_reals_times_integers
#print axioms real_subgroup_is_grid_or_dense
#print axioms closure_of_h1_eq_line_times_integers
