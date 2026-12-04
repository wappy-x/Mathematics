-- Lie algebra cohomology: for a finite-dimensional semisimple Lie algebra over a field of characteristic 0, every derivation is inner (H^1 of the adjoint module vanishes), every 2-cocycle with trivial coefficients is a coboundary (H^2 vanishes), every 1-cocycle in a finite-dimensional module is a coboundary, and every submodule has a complement.
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Killing
import Mathlib.Algebra.Lie.Semisimple.Basic
import Mathlib.Algebra.Lie.Abelian
import Mathlib.Algebra.Lie.CartanCriterion
import Mathlib.Algebra.Lie.Engel
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul

open LieModule.Cohomology Matrix

/-- Helper: every ideal of a finite-dimensional semisimple Lie algebra in characteristic 0 is
perfect, `⁅I, I⁆ = I`. -/
theorem lacw_lie_self_eq {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L] (I : LieIdeal K L) :
    ⁅I, I⁆ = I := by
  apply le_antisymm (LieSubmodule.lie_le_right I I)
  set D : LieIdeal K L := ⁅I, I⁆ with hD
  have hc := LieIdeal.isCompl_killingCompl D
  set C := LieIdeal.killingCompl K L D
  have hA : I ⊓ C = ⊥ := by
    have : IsLieAbelian (↥(I ⊓ C)) := by
      rw [LieSubmodule.lie_abelian_iff_lie_self_eq_bot]
      have h1 : ⁅I ⊓ C, I ⊓ C⁆ ≤ D := LieSubmodule.mono_lie inf_le_left inf_le_left
      have h2 : ⁅I ⊓ C, I ⊓ C⁆ ≤ C := (LieSubmodule.lie_le_right _ _).trans inf_le_right
      exact eq_bot_iff.mpr (hc.inf_eq_bot ▸ le_inf h1 h2)
    exact LieAlgebra.IsKilling.ideal_eq_bot_of_isLieAbelian _
  intro x hx
  have hx' : x ∈ D ⊔ C := hc.sup_eq_top ▸ LieSubmodule.mem_top x
  obtain ⟨d, hd, c, hc', rfl⟩ := (LieSubmodule.mem_sup _ _ _).mp hx'
  have hcI : c ∈ I := by
    have := I.sub_mem hx (LieSubmodule.lie_le_right I I hd)
    simpa using this
  have hcC : c ∈ I ⊓ C := (LieSubmodule.mem_inf _ _ _).mpr ⟨hcI, hc'⟩
  rw [hA, LieSubmodule.mem_bot] at hcC
  rw [hcC, add_zero]
  exact hd

#print axioms lacw_lie_self_eq


/-- Helper: the Casimir identity. If `u`, `v` are dual families for an invariant form `β` modulo
`J`, then `∑ P ⁅x, u i⁆ (v i) + P (u i) ⁅x, v i⁆ = 0` for every bilinear `P` vanishing on `J`. -/
theorem lacw_casimir_sum {K L V ι : Type*} [Field K] [LieRing L] [LieAlgebra K L]
    [AddCommGroup V] [Module K V] [Fintype ι]
    (β : L →ₗ[K] L →ₗ[K] K) (hβ : ∀ x a b : L, β ⁅x, a⁆ b = - β ⁅x, b⁆ a)
    (J : Submodule K L) (u v : ι → L)
    (h1 : ∀ y, y - ∑ k, β y (v k) • u k ∈ J) (h2 : ∀ y, y - ∑ k, β y (u k) • v k ∈ J)
    (P : L →ₗ[K] L →ₗ[K] V) (hPl : ∀ j ∈ J, ∀ b, P j b = 0) (hPr : ∀ a, ∀ j ∈ J, P a j = 0)
    (x : L) : ∑ i, (P ⁅x, u i⁆ (v i) + P (u i) ⁅x, v i⁆) = 0 := by
  have e1 : ∀ a b, P a b = ∑ k, β a (v k) • P (u k) b := by
    intro a b
    have := hPl _ (h1 a) b
    simpa [sub_eq_zero, map_sum, map_smul] using this
  have e2 : ∀ a b, P a b = ∑ k, β b (u k) • P a (v k) := by
    intro a b
    have := hPr a _ (h2 b)
    simpa [sub_eq_zero, map_sum, map_smul] using this
  have s1 : ∑ i, P ⁅x, u i⁆ (v i) = ∑ i, ∑ k, β ⁅x, u i⁆ (v k) • P (u k) (v i) :=
    Finset.sum_congr rfl fun i _ => e1 _ _
  have s2 : ∑ i, P (u i) ⁅x, v i⁆ = ∑ i, ∑ k, β ⁅x, v i⁆ (u k) • P (u i) (v k) :=
    Finset.sum_congr rfl fun i _ => e2 _ _
  rw [Finset.sum_add_distrib, s1, s2,
    Finset.sum_comm (f := fun i k => β ⁅x, v i⁆ (u k) • P (u i) (v k)),
    ← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun a _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun b _ => ?_
  rw [hβ, neg_smul, neg_add_cancel]

#print axioms lacw_casimir_sum


universe w

/-- Helper: Whitehead's first lemma for a module with no proper nonzero submodule, via the
Casimir operator of the trace form. -/
theorem lacw_whitehead_irred {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L]
    (M : Type w) [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
    [FiniteDimensional K M] (hred : ∀ N : LieSubmodule K L M, N ≠ ⊥ → N = ⊤)
    (f : L →ₗ[K] M) (hf : ∀ x y, ⁅x, f y⁆ - ⁅y, f x⁆ - f ⁅x, y⁆ = 0) :
    ∃ m : M, ∀ x, f x = ⁅x, m⁆ := by
  rcases subsingleton_or_nontrivial M with hM | hM
  · exact ⟨0, fun x => Subsingleton.elim _ _⟩
  set β := LieModule.traceForm K L M with hβdef
  let J : LieIdeal K L :=
    { carrier := {x | ∀ y, β x y = 0}
      add_mem' := fun {a b} ha hb y => by simp [ha y, hb y]
      zero_mem' := fun y => by simp
      smul_mem' := fun c a ha y => by simp [ha y]
      lie_mem := fun {z x} hx y => by
        show β ⁅z, x⁆ y = 0
        rw [LieModule.traceForm_apply_lie_apply', show β x ⁅z, y⁆ = 0 from hx _, neg_zero] }
  have memJ : ∀ x, x ∈ J ↔ ∀ y, β x y = 0 := fun x => Iff.rfl
  have hperf : ⁅J, J⁆ = J := lacw_lie_self_eq J
  -- J acts trivially on M
  have hJ : ∀ j ∈ J, ∀ m : M, ⁅j, m⁆ = 0 := by
    have htf : LieModule.traceForm K J M = 0 := by
      ext ⟨x, hx⟩ ⟨y, hy⟩
      exact hx y
    have hnil := LieModule.isNilpotent_derivedSeries_of_traceForm_eq_zero htf
    have hds : LieAlgebra.derivedSeries K J 1 = ⊤ := by
      rw [LieIdeal.derivedSeries_eq_derivedSeriesOfIdeal_comap,
        LieAlgebra.derivedSeriesOfIdeal_succ, LieAlgebra.derivedSeriesOfIdeal_zero, hperf,
        LieIdeal.comap_incl_self]
    have hnil' : ∀ j : J, IsNilpotent (LieModule.toEnd K J M j) := by
      intro j
      exact (LieModule.isNilpotent_iff_forall' (R := K)).mp hnil ⟨j, hds ▸ LieSubmodule.mem_top j⟩
    have : LieModule.IsNilpotent J M := (LieModule.isNilpotent_iff_forall' (R := K)).mpr hnil'
    have := LieModule.nontrivial_max_triv_of_isNilpotent K J M
    obtain ⟨⟨m0, hm0⟩, hne⟩ := exists_ne (0 : LieModule.maxTrivSubmodule K J M)
    let N : LieSubmodule K L M :=
      { carrier := {m | ∀ j ∈ J, ⁅j, m⁆ = 0}
        add_mem' := fun {a b} ha hb j hj => by simp [ha j hj, hb j hj]
        zero_mem' := fun j hj => by simp
        smul_mem' := fun c a ha j hj => by simp [ha j hj]
        lie_mem := fun {x m} hm j hj => by
          show ⁅j, ⁅x, m⁆⁆ = 0
          rw [leibniz_lie, hm _ (lie_mem_left K L J j x hj), hm j hj, lie_zero, add_zero] }
    have hN : N ≠ ⊥ := by
      intro h
      have hm0N : m0 ∈ N := fun j hj => (LieModule.mem_maxTrivSubmodule K J M m0).mp hm0 ⟨j, hj⟩
      rw [h, LieSubmodule.mem_bot] at hm0N
      exact hne (by simp [hm0N])
    have hNt := hred N hN
    intro j hj m
    have : m ∈ N := hNt ▸ LieSubmodule.mem_top m
    exact this j hj
  -- f vanishes on J
  have hfJ : ∀ j ∈ J, f j = 0 := by
    intro j hj
    rw [← hperf, ← LieSubmodule.mem_toSubmodule, LieSubmodule.lieIdeal_oper_eq_linear_span'] at hj
    induction hj using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨a, ha, b, hb, rfl⟩ := hz
      simpa [hJ a ha, hJ b hb] using hf a b
    | zero => simp
    | add a b _ _ ha hb => simp [ha, hb]
    | smul c a _ ha => simp [ha]
  -- a complement of `J` and dual bases for the restricted trace form
  obtain ⟨L', hL'⟩ := Submodule.exists_isCompl J.toSubmodule
  have hsplit : ∀ y : L, ∃ j ∈ J, ∃ y' ∈ L', j + y' = y := by
    intro y
    have : y ∈ J.toSubmodule ⊔ L' := hL'.sup_eq_top ▸ Submodule.mem_top
    obtain ⟨j, hj, y', hy', h⟩ := Submodule.mem_sup.mp this
    exact ⟨j, hj, y', hy', h⟩
  have hrefl : β.IsRefl := (LieModule.traceForm_isSymm K L M).isRefl
  have hdisj : Disjoint L' (β.orthogonal L') := by
    rw [Submodule.disjoint_def]
    intro y hy hy'
    have hyJ : y ∈ J := by
      intro z
      obtain ⟨j, hj, z', hz', rfl⟩ := hsplit z
      have h1 : β y j = 0 := by rw [LieModule.traceForm_comm]; exact hj y
      have h2 : β y z' = 0 := by
        rw [LieModule.traceForm_comm]; exact (LinearMap.BilinForm.mem_orthogonal_iff.mp hy') z' hz'
      rw [map_add, h1, h2, add_zero]
    exact (Submodule.disjoint_def.mp hL'.disjoint) y hyJ hy
  have hnd := LinearMap.BilinForm.nondegenerate_restrict_of_disjoint_orthogonal β hrefl hdisj
  set B := β.restrict L' with hB
  have hBsymm : B.IsSymm := ⟨fun a b => LieModule.traceForm_comm K L M a b⟩
  set r := Module.finrank K L'
  have hexp : ∀ (b' : Module.Basis (Fin r) K L') (y : L),
      y - ∑ k, β y (b' k) • ((B.dualBasis hnd b' k : L')  : L) ∈ J := by
    intro b' y
    obtain ⟨j, hj, y', hy', rfl⟩ := hsplit y
    have e := congrArg Subtype.val ((B.dualBasis hnd b').sum_repr ⟨y', hy'⟩)
    simp only [LinearMap.BilinForm.dualBasis_repr_apply, Submodule.coe_sum,
      Submodule.coe_smul] at e
    have e2 : ∀ k, β (j + y') (b' k) = B ⟨y', hy'⟩ (b' k) := by
      intro k
      rw [map_add, LinearMap.add_apply, show β j (b' k) = 0 from hj _, zero_add]
      rfl
    simp_rw [e2, e, add_sub_cancel_right]
    exact hj
  let b := Module.finBasis K L'
  let d := B.dualBasis hnd b
  let u : Fin r → L := fun i => (d i : L)
  let v : Fin r → L := fun i => (b i : L)
  have h1 : ∀ y, y - ∑ k, β y (v k) • u k ∈ J := hexp b
  have h2 : ∀ y, y - ∑ k, β y (u k) • v k ∈ J := by
    intro y
    have := hexp d y
    rwa [LinearMap.BilinForm.dualBasis_dualBasis hnd hBsymm] at this
  have hβinv : ∀ x a b : L, β ⁅x, a⁆ b = - β ⁅x, b⁆ a := by
    intro x a b
    rw [LieModule.traceForm_apply_lie_apply', LieModule.traceForm_comm]
  -- degenerate case: `J = L`
  by_cases hr : r = 0
  · refine ⟨0, fun x => ?_⟩
    have : IsEmpty (Fin r) := by rw [hr]; infer_instance
    have hx := h1 x
    simp only [Finset.univ_eq_empty, Finset.sum_empty, sub_zero] at hx
    rw [hfJ x hx, lie_zero]
  -- the Casimir operator
  let C : Module.End K M := ∑ i, LieModule.toEnd K L M (u i) * LieModule.toEnd K L M (v i)
  have hC : ∀ m, C m = ∑ i, ⁅u i, ⁅v i, m⁆⁆ := by
    intro m
    simp [C, LinearMap.sum_apply]
  have hcomm : ∀ (x : L) (m : M), ⁅x, C m⁆ = C ⁅x, m⁆ := by
    intro x m
    let P : L →ₗ[K] L →ₗ[K] M := LinearMap.mk₂ K (fun a b => ⁅a, ⁅b, m⁆⁆)
      (fun a a' b => add_lie a a' _) (fun c a b => smul_lie c a _)
      (fun a b b' => by rw [add_lie, lie_add]) (fun c a b => by rw [smul_lie, lie_smul])
    have hcas := lacw_casimir_sum β hβinv J.toSubmodule u v h1 h2 P
      (fun j hj b => hJ j hj _) (fun a j hj => by simp [P, hJ j hj]) x
    simp only [P, LinearMap.mk₂_apply] at hcas
    calc ⁅x, C m⁆
        = ∑ i, ((⁅⁅x, u i⁆, ⁅v i, m⁆⁆ + ⁅u i, ⁅⁅x, v i⁆, m⁆⁆) + ⁅u i, ⁅v i, ⁅x, m⁆⁆⁆) := by
          rw [hC, lie_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [leibniz_lie x (u i), leibniz_lie x (v i), lie_add, add_assoc]
      _ = (∑ i, (⁅⁅x, u i⁆, ⁅v i, m⁆⁆ + ⁅u i, ⁅⁅x, v i⁆, m⁆⁆)) + ∑ i, ⁅u i, ⁅v i, ⁅x, m⁆⁆⁆ :=
          Finset.sum_add_distrib
      _ = C ⁅x, m⁆ := by rw [hcas, zero_add, hC]
  set w : M := ∑ i, ⁅u i, f (v i)⁆
  have hCf : ∀ x, C (f x) = ⁅x, w⁆ := by
    intro x
    let P : L →ₗ[K] L →ₗ[K] M := LinearMap.mk₂ K (fun a b => ⁅a, f b⁆)
      (fun a a' b => add_lie a a' _) (fun c a b => smul_lie c a _)
      (fun a b b' => by rw [map_add, lie_add]) (fun c a b => by rw [map_smul, lie_smul])
    have hcas := lacw_casimir_sum β hβinv J.toSubmodule u v h1 h2 P
      (fun j hj b => hJ j hj _) (fun a j hj => by simp [P, hfJ j hj]) x
    simp only [P, LinearMap.mk₂_apply] at hcas
    have hfx : ∀ y, ⁅x, f y⁆ = ⁅y, f x⁆ + f ⁅x, y⁆ := by
      intro y
      have := hf x y
      rwa [sub_sub, sub_eq_zero] at this
    symm
    calc ⁅x, w⁆
        = ∑ i, ((⁅⁅x, u i⁆, f (v i)⁆ + ⁅u i, f ⁅x, v i⁆⁆) + ⁅u i, ⁅v i, f x⁆⁆) := by
          rw [lie_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [leibniz_lie x (u i), hfx (v i), lie_add]
          abel
      _ = (∑ i, (⁅⁅x, u i⁆, f (v i)⁆ + ⁅u i, f ⁅x, v i⁆⁆)) + ∑ i, ⁅u i, ⁅v i, f x⁆⁆ :=
          Finset.sum_add_distrib
      _ = C (f x) := by rw [hcas, zero_add, hC]
  -- the Casimir operator has trace `r ≠ 0`, so it is invertible
  have htr : LinearMap.trace K M C = (r : K) := by
    have : ∀ i, LinearMap.trace K M (LieModule.toEnd K L M (u i) * LieModule.toEnd K L M (v i))
        = 1 := by
      intro i
      have := LinearMap.BilinForm.apply_dualBasis_left hnd b i i
      simp only [↓reduceIte] at this
      exact this
    simp [C, map_sum, this]
  have hinj : Function.Injective C := by
    rw [← LinearMap.ker_eq_bot]
    by_contra hne
    let KC : LieSubmodule K L M :=
      { toSubmodule := LinearMap.ker C
        lie_mem := fun {x m} hm => by
          simp only [Submodule.carrier_eq_coe, SetLike.mem_coe, LinearMap.mem_ker] at hm ⊢
          rw [← hcomm, hm, lie_zero] }
    have hKC : KC ≠ ⊥ := by
      intro h
      apply hne
      rw [← LieSubmodule.toSubmodule_inj] at h
      exact h
    have hKCt := hred KC hKC
    have hC0 : C = 0 := by
      ext m
      have : m ∈ KC := hKCt ▸ LieSubmodule.mem_top m
      exact this
    rw [hC0, map_zero] at htr
    exact hr (by exact_mod_cast htr.symm)
  obtain ⟨m, hm⟩ := (LinearMap.injective_iff_surjective.mp hinj) w
  refine ⟨m, fun x => hinj ?_⟩
  rw [hCf, ← hcomm, hm]

#print axioms lacw_whitehead_irred


/-- Helper: Whitehead's first lemma, by induction on the dimension of the module. -/
theorem lacw_whitehead_core {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L] (n : ℕ) :
    ∀ (M : Type w) [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
      [FiniteDimensional K M], Module.finrank K M = n → ∀ (f : L →ₗ[K] M),
      (∀ x y, ⁅x, f y⁆ - ⁅y, f x⁆ - f ⁅x, y⁆ = 0) → ∃ m : M, ∀ x, f x = ⁅x, m⁆ := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro M _ _ _ _ _ hn f hf
  by_cases hred : ∃ N : LieSubmodule K L M, N ≠ ⊥ ∧ N ≠ ⊤
  · obtain ⟨N, hN0, hNt⟩ := hred
    have hN0' : N.toSubmodule ≠ ⊥ := by
      intro h; apply hN0; rwa [← LieSubmodule.toSubmodule_eq_bot]
    have hNt' : N.toSubmodule ≠ ⊤ := by
      intro h; apply hNt; rwa [← LieSubmodule.toSubmodule_eq_top]
    have hpos : 0 < Module.finrank K N.toSubmodule := by
      rw [Nat.pos_iff_ne_zero, Ne, Submodule.finrank_eq_zero]; exact hN0'
    have hq := Submodule.finrank_quotient_add_finrank N.toSubmodule
    have hlt1 : Module.finrank K (M ⧸ N) < n := by
      rw [← hn]; change Module.finrank K (M ⧸ N.toSubmodule) < _; omega
    have hlt2 : Module.finrank K N < n := by
      rw [← hn]; exact Submodule.finrank_lt hNt'
    let π := LieSubmodule.Quotient.mk' N
    obtain ⟨mq, hmq⟩ := ih _ hlt1 (M ⧸ N) rfl ((π : M →ₗ[K] M ⧸ N) ∘ₗ f) (by
      intro x y
      simp only [LinearMap.comp_apply, LieModuleHom.coe_toLinearMap, ← LieModuleHom.map_lie,
        ← map_sub, hf, map_zero])
    obtain ⟨m, rfl⟩ := LieSubmodule.Quotient.surjective_mk' N mq
    have hmem : ∀ x, f x - ⁅x, m⁆ ∈ N := by
      intro x
      have := hmq x
      simp only [LinearMap.comp_apply, LieModuleHom.coe_toLinearMap, ← LieModuleHom.map_lie] at this
      rw [← LieSubmodule.Quotient.mk_eq_zero, map_sub, this, sub_self]
    let g : L →ₗ[K] N :=
      { toFun := fun x => ⟨f x - ⁅x, m⁆, hmem x⟩
        map_add' := fun a b => by ext; simp [add_lie]; abel
        map_smul' := fun c a => by ext; simp [smul_sub] }
    obtain ⟨n', hn'⟩ := ih _ hlt2 N rfl g (by
      intro x y
      ext
      simp only [LieSubmodule.coe_sub, LieSubmodule.coe_bracket, LinearMap.coe_mk, AddHom.coe_mk,
        g, LieSubmodule.coe_zero]
      calc ⁅x, f y - ⁅y, m⁆⁆ - ⁅y, f x - ⁅x, m⁆⁆ - (f ⁅x, y⁆ - ⁅⁅x, y⁆, m⁆)
          = ⁅x, f y⁆ - ⁅y, f x⁆ - f ⁅x, y⁆ := by rw [lie_lie, lie_sub, lie_sub]; abel
        _ = 0 := hf x y)
    refine ⟨m + n', fun x => ?_⟩
    have := congrArg Subtype.val (hn' x)
    simp only [LieSubmodule.coe_bracket, LinearMap.coe_mk, AddHom.coe_mk, g] at this
    rw [lie_add, ← this]
    abel
  · exact lacw_whitehead_irred M (fun N h0 => by
      by_contra ht
      exact hred ⟨N, h0, ht⟩) f hf

#print axioms lacw_whitehead_core

/-- Whitehead's lemmas in the card's title: for a finite-dimensional Lie algebra `L` over a field
of characteristic 0 with no nonzero solvable ideal (semisimple), `H^1(L, L) = 0`, that is every
derivation is inner, `D = ad x`; and `H^2(L, K) = 0` for the trivial module `K`, that is every
2-cocycle `c` is a coboundary `c = d f`, so every central extension of `L` by a line splits. -/
theorem semisimple_derivations_inner_and_central_extensions_split
    {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L] :
    (∀ D : LieDerivation K L L, ∃ x : L, LieDerivation.ad K L x = D) ∧
    (∀ c ∈ twoCocycle K L (TrivialLieModule K L K),
      ∃ f : oneCochain K L (TrivialLieModule K L K),
        d₁₂ K L (TrivialLieModule K L K) f = c) := by
  refine ⟨fun D => LieDerivation.IsKilling.exists_eq_ad D, fun c hc => ?_⟩
  rw [mem_twoCocycle_iff_of_trivial] at hc
  have : FiniteDimensional K (TrivialLieModule K L K) := inferInstanceAs (FiniteDimensional K K)
  let φ : L →ₗ[K] (L →ₗ[K] TrivialLieModule K L K) := c.1
  have hφ : ∀ x y, φ x y = c x y := fun x y => rfl
  obtain ⟨ξ, hξ⟩ := lacw_whitehead_core (K := K) (L := L) _ _ rfl φ (by
    intro x y
    ext z
    simp only [LinearMap.sub_apply, LieHom.lie_apply, hφ, trivial_lie_zero,
      zero_sub, LinearMap.zero_apply]
    rw [hc x y z]
    abel)
  refine ⟨ξ, ?_⟩
  ext x y
  have := LinearMap.congr_fun (hξ x) y
  rw [hφ, LieHom.lie_apply, trivial_lie_zero, zero_sub] at this
  show (d₁₂ K L (TrivialLieModule K L K) ξ) x y = c x y
  rw [d₁₂_apply_apply_ofTrivial, this]

/-- Whitehead's first lemma: for a finite-dimensional semisimple Lie algebra `L` over a field of
characteristic 0 and a finite-dimensional module `M`, `H^1(L, M) = 0`: every 1-cocycle `f`
(`d f = 0`) is the coboundary of a vector `m`, `f x = x • m`. -/
theorem whitehead_first_lemma
    {K L M : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L]
    [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M] [FiniteDimensional K M]
    (f : oneCochain K L M) (hf : d₁₂ K L M f = 0) :
    ∃ m : M, ∀ x : L, f x = ⁅x, m⁆ := by
  refine lacw_whitehead_core _ M rfl f fun x y => ?_
  have := congrArg (fun c : twoCochain K L M => c x y) hf
  simp only [d₁₂_apply_apply] at this
  exact this.trans rfl

/-- Weyl's theorem on complete reducibility, proved on the card from the first lemma: for a
finite-dimensional semisimple Lie algebra over a field of characteristic 0, every submodule `W`
of a finite-dimensional module `M` has a complementary submodule. -/
theorem weyl_complete_reducibility
    {K L M : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L]
    [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M] [FiniteDimensional K M]
    (W : LieSubmodule K L M) :
    ∃ W' : LieSubmodule K L M, IsCompl W W' := by
  obtain ⟨p0, hp⟩ := LinearMap.exists_leftInverse_of_injective W.toSubmodule.subtype
    (Submodule.ker_subtype _)
  let p : M →ₗ[K] W := p0
  have hpw : ∀ w (hw : w ∈ W), p w = ⟨w, hw⟩ := fun w hw => LinearMap.congr_fun hp ⟨w, hw⟩
  let 𝒲 : LieSubmodule K L (M →ₗ[K] W) :=
    { carrier := {φ | ∀ w ∈ W, φ w = 0}
      add_mem' := fun {a b} ha hb w hw => by
        rw [LinearMap.add_apply, ha w hw, hb w hw, add_zero]
      zero_mem' := fun w hw => LinearMap.zero_apply w
      smul_mem' := fun c a ha w hw => by rw [LinearMap.smul_apply, ha w hw, smul_zero]
      lie_mem := fun {x φ} hφ w hw => by
        show ⁅x, φ⁆ w = 0
        rw [LieHom.lie_apply, hφ w hw, hφ _ (W.lie_mem hw), lie_zero, sub_zero] }
  have hmem : ∀ x : L, ⁅x, p⁆ ∈ 𝒲 := by
    intro x w hw
    show ⁅x, p⁆ w = 0
    rw [LieHom.lie_apply, hpw w hw, hpw _ (W.lie_mem hw)]
    ext
    simp
  let F : L →ₗ[K] 𝒲 :=
    { toFun := fun x => ⟨⁅x, p⁆, hmem x⟩
      map_add' := fun a b => by ext1; simp [add_lie]
      map_smul' := fun c a => by ext1; simp [smul_lie] }
  obtain ⟨ψ, hψ⟩ := lacw_whitehead_core _ 𝒲 rfl F (by
    intro x y
    ext1
    simp only [LieSubmodule.coe_sub, LieSubmodule.coe_bracket, LinearMap.coe_mk, AddHom.coe_mk,
      F, LieSubmodule.coe_zero]
    rw [lie_lie]
    abel)
  let q : M →ₗ[K] W := p - (ψ : M →ₗ[K] W)
  have hq : ∀ x : L, ⁅x, q⁆ = 0 := by
    intro x
    have := congrArg Subtype.val (hψ x)
    simp only [LieSubmodule.coe_bracket, LinearMap.coe_mk, AddHom.coe_mk, F] at this
    simp only [q, lie_sub, this, sub_self]
  have hqw : ∀ w (hw : w ∈ W), q w = ⟨w, hw⟩ := by
    intro w hw
    have h0 : (ψ : M →ₗ[K] W) w = 0 := (ψ.2 : ∀ w ∈ W, (ψ : M →ₗ[K] W) w = 0) w hw
    simp only [q, LinearMap.sub_apply, hpw w hw, h0, sub_zero]
  have hqlie : ∀ (x : L) (m : M), q ⁅x, m⁆ = ⁅x, q m⁆ := by
    intro x m
    have := LinearMap.congr_fun (hq x) m
    rw [LieHom.lie_apply, LinearMap.zero_apply, sub_eq_zero] at this
    exact this.symm
  let W' : LieSubmodule K L M :=
    { toSubmodule := LinearMap.ker q
      lie_mem := fun {x m} hm => by
        simp only [Submodule.carrier_eq_coe, SetLike.mem_coe, LinearMap.mem_ker] at hm ⊢
        rw [hqlie, hm, lie_zero] }
  refine ⟨W', ?_⟩
  rw [← LieSubmodule.isCompl_toSubmodule]
  exact LinearMap.isCompl_of_proj (f := q) fun w => hqw w.1 w.2

/-! The card's two-spin example: `sl(2)` acting on `C^2 ⊗ C^2` in the basis
`e11, e12, e21, e22`. -/

/-- `H` on two spins. -/
def VH : Matrix (Fin 4) (Fin 4) ℤ := !![2, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, -2]
/-- `E` on two spins. -/
def VE : Matrix (Fin 4) (Fin 4) ℤ := !![0, 1, 1, 0; 0, 0, 0, 1; 0, 0, 0, 1; 0, 0, 0, 0]
/-- `F` on two spins. -/
def VF : Matrix (Fin 4) (Fin 4) ℤ := !![0, 0, 0, 0; 1, 0, 0, 0; 1, 0, 0, 0; 0, 1, 1, 0]

-- the matrices obey the sl(2) brackets [E, F] = H, [H, E] = 2E, [H, F] = -2F
example : VE * VF - VF * VE = VH := by decide
example : VH * VE - VE * VH = 2 • VE := by decide
example : VH * VF - VF * VH = -2 • VF := by decide
-- trace-form Gram entries: beta(H, H) = 8, beta(E, F) = 4, beta(E, E) = 0
example : (VH * VH).trace = 8 := by decide
example : (VE * VF).trace = 4 := by decide
example : (VE * VE).trace = 0 := by decide
-- the careless lift s(1) = e12 gives the cocycle f(H) = 0, f(E) = e11, f(F) = e22
example : VH *ᵥ ![0, 1, 0, 0] = ![0, 0, 0, 0] := by decide
example : VE *ᵥ ![0, 1, 0, 0] = ![1, 0, 0, 0] := by decide
example : VF *ᵥ ![0, 1, 0, 0] = ![0, 0, 0, 1] := by decide
-- the complement s - v = (e12 - e21)/2 (scaled by 2): H, E and F all kill the singlet
example : VH *ᵥ ![0, 1, -1, 0] = 0 := by decide
example : VE *ᵥ ![0, 1, -1, 0] = 0 := by decide
example : VF *ᵥ ![0, 1, -1, 0] = 0 := by decide
-- sizes of C^0, C^1, C^2 for the plane with trivial values: 1, 2, 1
example : (Nat.choose 2 0, Nat.choose 2 1, Nat.choose 2 2) = (1, 2, 1) := by decide

#print axioms semisimple_derivations_inner_and_central_extensions_split
#print axioms whitehead_first_lemma
#print axioms weyl_complete_reducibility
