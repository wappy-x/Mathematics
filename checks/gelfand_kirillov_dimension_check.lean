-- Gelfand-Kirillov dimension: the growth exponent of the span of words in the generators does not depend on the generators chosen, is N for the polynomial ring in N variables, and is infinite for the free algebra on two letters.
import Mathlib.Algebra.Algebra.Operations
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.EReal.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Order.LiminfLimsup
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.Topology.Instances.EReal.Lemmas
import Mathlib.RingTheory.Finiteness.Subalgebra
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite

open Filter

variable {k : Type*} [Field k] {A : Type*} [Ring A] [Algebra k A]

/-- The growth function `d_V(n) = dim_k V^n`: the number of independent words of length at
most `n` in a generating space `V` (a subspace of `A` holding `1` and the generators). -/
noncomputable def growth (V : Submodule k A) (n : ℕ) : ℕ :=
  Module.finrank k ↥(V ^ n)

/-- The Gelfand-Kirillov dimension computed with the generating space `V`:
`limsup_{n → ∞} log d_V(n) / log n`, taken in the extended reals so that it may be `∞`. -/
noncomputable def gkdimWith (V : Submodule k A) : EReal :=
  limsup (fun n : ℕ => ((Real.log (growth V n) / Real.log n : ℝ) : EReal)) atTop

open Topology

theorem gk_pow_mono {V : Submodule k A} (h1 : (1 : A) ∈ V) {a b : ℕ} (h : a ≤ b) :
    V ^ a ≤ V ^ b :=
  pow_le_pow_right' (Submodule.one_le.mpr h1) h

#print axioms gk_pow_mono

theorem gk_finite_pow (V : Submodule k A) [FiniteDimensional k ↥V] (n : ℕ) :
    FiniteDimensional k ↥(V ^ n) := by
  have hV : V.FG := (Submodule.fg_iff_finiteDimensional V).mpr inferInstance
  exact (Submodule.fg_iff_finiteDimensional _).mp (hV.pow n)

#print axioms gk_finite_pow

theorem gk_exists_le_pow (V W : Submodule k A) [FiniteDimensional k ↥W]
    (hV1 : (1 : A) ∈ V) (hV : Algebra.adjoin k (V : Set A) = ⊤) :
    ∃ c : ℕ, 1 ≤ c ∧ W ≤ V ^ c := by
  -- every element lies in some power
  let S : Subalgebra k A := Submodule.toSubalgebra (⨆ n : ℕ, V ^ n)
    (Submodule.mem_iSup_of_mem 0 (by rw [pow_zero]; exact Submodule.one_le.mp le_rfl))
    (by
      intro x y hx hy
      have hdir : Directed (· ≤ ·) (fun n : ℕ => V ^ n) :=
        fun a b => ⟨max a b, gk_pow_mono hV1 (le_max_left a b), gk_pow_mono hV1 (le_max_right a b)⟩
      obtain ⟨a, ha⟩ := (Submodule.mem_iSup_of_directed _ hdir).mp hx
      obtain ⟨b, hb⟩ := (Submodule.mem_iSup_of_directed _ hdir).mp hy
      exact Submodule.mem_iSup_of_mem (a + b) (by rw [pow_add]; exact Submodule.mul_mem_mul ha hb))
  have hdir : Directed (· ≤ ·) (fun n : ℕ => V ^ n) :=
    fun a b => ⟨max a b, gk_pow_mono hV1 (le_max_left a b), gk_pow_mono hV1 (le_max_right a b)⟩
  have hall : ∀ x : A, ∃ n, x ∈ V ^ n := by
    intro x
    have hS : Algebra.adjoin k (V : Set A) ≤ S := by
      rw [Algebra.adjoin_le_iff]
      intro v hv
      exact Submodule.mem_iSup_of_mem 1 (by simpa using hv)
    rw [hV] at hS
    have hx : x ∈ S := hS Algebra.mem_top
    exact (Submodule.mem_iSup_of_directed _ hdir).mp hx
  obtain ⟨s, hs⟩ := (Submodule.fg_iff_finiteDimensional W).mpr inferInstance
  choose f hf using hall
  refine ⟨s.sup f + 1, le_add_self, ?_⟩
  rw [← hs, Submodule.span_le]
  intro x hx
  exact gk_pow_mono hV1 ((Finset.le_sup hx).trans (Nat.le_succ _)) (hf x)

#print axioms gk_exists_le_pow

theorem gk_limsup_le_of_le (dW dV : ℕ → ℕ) (c : ℕ) (hc : 1 ≤ c)
    (h : ∀ n, dW n ≤ dV (c * n)) :
    limsup (fun n : ℕ => ((Real.log (dW n) / Real.log n : ℝ) : EReal)) atTop ≤
      limsup (fun n : ℕ => ((Real.log (dV n) / Real.log n : ℝ) : EReal)) atTop := by
  apply le_of_forall_gt_imp_ge_of_dense
  intro t ht
  induction t using EReal.rec with
  | bot => exact absurd ht not_lt_bot
  | top => exact le_top
  | coe t =>
  obtain ⟨b, hLb, hbt⟩ := EReal.lt_iff_exists_real_btwn.mp ht
  have hbt' : b < t := EReal.coe_lt_coe_iff.mp hbt
  have hev : ∀ᶠ n in atTop, ((Real.log (dV n) / Real.log n : ℝ) : EReal) < b :=
    eventually_lt_of_limsup_lt hLb
  obtain ⟨M, hM⟩ := eventually_atTop.mp hev
  have hlog : Tendsto (fun n : ℕ => b * Real.log c / Real.log n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop)
  have hsmall := hlog.eventually (gt_mem_nhds (sub_pos.mpr hbt'))
  apply limsup_le_of_le (by isBoundedDefault)
  filter_upwards [hsmall, eventually_ge_atTop M, eventually_ge_atTop 2] with n hn hnM hn2
  rw [EReal.coe_le_coe_iff]
  have hcn : M ≤ c * n := le_trans hnM (Nat.le_mul_of_pos_left n hc)
  have h1 := EReal.coe_lt_coe_iff.mp (hM (c * n) hcn)
  have hn2' : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  have hlogn : 0 < Real.log n := Real.log_pos (by linarith)
  have hc' : (1 : ℝ) ≤ c := by exact_mod_cast hc
  have hlogcn : Real.log ((c * n : ℕ) : ℝ) = Real.log c + Real.log n := by
    rw [Nat.cast_mul, Real.log_mul (by positivity) (by positivity)]
  have hlogcn_pos : 0 < Real.log ((c * n : ℕ) : ℝ) := by
    rw [hlogcn]; have := Real.log_nonneg hc'; linarith
  rw [div_lt_iff₀ hlogcn_pos, hlogcn] at h1
  have hWV : Real.log (dW n) ≤ Real.log (dV (c * n)) := by
    rcases Nat.eq_zero_or_pos (dW n) with h0 | hpos
    · rw [h0, Nat.cast_zero, Real.log_zero]; exact Real.log_natCast_nonneg _
    · exact Real.log_le_log (by exact_mod_cast hpos) (by exact_mod_cast h n)
  rw [div_le_iff₀ hlogn]
  rw [div_lt_iff₀ hlogn] at hn
  nlinarith

#print axioms gk_limsup_le_of_le

theorem gk_growth_le (V W : Submodule k A) [FiniteDimensional k ↥W] (c : ℕ) (h : V ≤ W ^ c)
    (n : ℕ) : growth V n ≤ growth W (c * n) := by
  have := gk_finite_pow W (c * n)
  unfold growth
  apply Submodule.finrank_mono
  rw [pow_mul]
  exact pow_le_pow_left' h n

#print axioms gk_growth_le

theorem gk_free_basis (w : FreeMonoid (Fin 2)) :
    FreeAlgebra.basisFreeMonoid k (Fin 2) w = FreeMonoid.lift (FreeAlgebra.ι k) w := by
  simp [FreeAlgebra.basisFreeMonoid, FreeAlgebra.equivMonoidAlgebraFreeMonoid]

#print axioms gk_free_basis

theorem gk_free_word_mem (l : List (Fin 2)) :
    FreeMonoid.lift (FreeAlgebra.ι k) (FreeMonoid.ofList l) ∈
      (Submodule.span k (insert (1 : FreeAlgebra k (Fin 2))
        (Set.range (FreeAlgebra.ι k : Fin 2 → _)))) ^ l.length := by
  rw [FreeMonoid.lift_ofList]
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.map_cons, List.prod_cons, List.length_cons, pow_succ']
    exact Submodule.mul_mem_mul (Submodule.subset_span (Set.mem_insert_of_mem _ ⟨a, rfl⟩)) ih

#print axioms gk_free_word_mem

theorem gk_free_growth (n : ℕ) :
    2 ^ n ≤ growth (Submodule.span k (insert (1 : FreeAlgebra k (Fin 2))
      (Set.range (FreeAlgebra.ι k : Fin 2 → _)))) n := by
  set V := Submodule.span k (insert (1 : FreeAlgebra k (Fin 2))
      (Set.range (FreeAlgebra.ι k : Fin 2 → _))) with hVdef
  have hVf : FiniteDimensional k ↥V :=
    Module.Finite.span_of_finite k ((Set.finite_range _).insert _)
  have := gk_finite_pow V n
  let g : (Fin n → Fin 2) → FreeMonoid (Fin 2) := fun f => FreeMonoid.ofList (List.ofFn f)
  have hg : Function.Injective g := fun f₁ f₂ h =>
    List.ofFn_injective (FreeMonoid.ofList.injective h)
  let v : (Fin n → Fin 2) → ↥(V ^ n) := fun f =>
    ⟨FreeAlgebra.basisFreeMonoid k (Fin 2) (g f), by
      rw [gk_free_basis]
      simpa [g] using gk_free_word_mem (k := k) (List.ofFn f)⟩
  have hli : LinearIndependent k v := by
    apply LinearIndependent.of_comp (V ^ n).subtype
    exact (FreeAlgebra.basisFreeMonoid k (Fin 2)).linearIndependent.comp g hg
  have := LinearIndependent.fintype_card_le_finrank hli
  simpa [growth] using this

#print axioms gk_free_growth

theorem gk_mv_le_one (N : ℕ) :
    Submodule.span k (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))
      ≤ MvPolynomial.restrictTotalDegree (Fin N) k 1 := by
  rw [Submodule.span_le]
  rintro x (rfl | ⟨i, rfl⟩)
  · simp [MvPolynomial.mem_restrictTotalDegree]
  · simp [MvPolynomial.mem_restrictTotalDegree, MvPolynomial.totalDegree_X]

#print axioms gk_mv_le_one

theorem gk_mv_pow_le (N n : ℕ) :
    Submodule.span k (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))
      ^ n ≤ MvPolynomial.restrictTotalDegree (Fin N) k n := by
  induction n with
  | zero =>
    rw [pow_zero, Submodule.one_le]
    simp [MvPolynomial.mem_restrictTotalDegree]
  | succ n ih =>
    rw [pow_succ, Submodule.mul_le]
    intro p hp q hq
    have hp' := (MvPolynomial.mem_restrictTotalDegree _ _ _).mp (ih hp)
    have hq' := (MvPolynomial.mem_restrictTotalDegree _ _ _).mp (gk_mv_le_one N hq)
    exact (MvPolynomial.mem_restrictTotalDegree _ _ _).mpr
      ((MvPolynomial.totalDegree_mul p q).trans (by omega))

#print axioms gk_mv_pow_le

theorem gk_mv_restrictDegree (N m : ℕ) :
    Module.Finite k ↥(MvPolynomial.restrictDegree (Fin N) k m) ∧
      Module.finrank k ↥(MvPolynomial.restrictDegree (Fin N) k m) = (m + 1) ^ N := by
  let b := MvPolynomial.basisRestrictSupport k {s : Fin N →₀ ℕ | ∀ i, s i ≤ m}
  let e : ↥{s : Fin N →₀ ℕ | ∀ i, s i ≤ m} ≃ (Fin N → Fin (m + 1)) :=
    { toFun := fun s i => ⟨s.1 i, Nat.lt_succ_of_le (s.2 i)⟩
      invFun := fun f => ⟨Finsupp.equivFunOnFinite.symm (fun i => (f i : ℕ)),
        fun i => by simpa using Nat.le_of_lt_succ (f i).2⟩
      left_inv := fun s => by ext; simp
      right_inv := fun f => by ext; simp }
  have : Finite ↥{s : Fin N →₀ ℕ | ∀ i, s i ≤ m} := Finite.of_equiv _ e.symm
  refine ⟨Module.Finite.of_basis b, ?_⟩
  change Module.finrank k ↥(MvPolynomial.restrictSupport k {s : Fin N →₀ ℕ | ∀ i, s i ≤ m}) = _
  rw [Module.finrank_eq_nat_card_basis b, Nat.card_congr e]
  simp

#print axioms gk_mv_restrictDegree

theorem gk_mv_monomial_mem (N : ℕ) (s : Fin N →₀ ℕ) :
    MvPolynomial.monomial s (1 : k) ∈
      Submodule.span k (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))
        ^ (s.sum fun _ e => e) := by
  induction s using Finsupp.induction with
  | zero => simpa using ⟨1, map_one _⟩
  | single_add a b f ha hb ih =>
    rw [Finsupp.sum_add_index' (by simp) (by intros; rfl), Finsupp.sum_single_index rfl, pow_add]
    have : MvPolynomial.monomial (Finsupp.single a b + f) (1 : k) =
        MvPolynomial.X a ^ b * MvPolynomial.monomial f 1 := by
      rw [MvPolynomial.X_pow_eq_monomial, MvPolynomial.monomial_mul_monomial, one_mul]
    rw [this]
    refine Submodule.mul_mem_mul ?_ ih
    exact Submodule.pow_mem_pow _ (Submodule.subset_span (Set.mem_insert_of_mem _ (Set.mem_range_self a))) b

#print axioms gk_mv_monomial_mem

theorem gk_mv_restrictDegree_le (N m n : ℕ) (h : N * m ≤ n) :
    MvPolynomial.restrictDegree (Fin N) k m ≤
      Submodule.span k (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))
        ^ n := by
  rw [MvPolynomial.restrictDegree, MvPolynomial.restrictSupport_eq_span, Submodule.span_le]
  rintro _ ⟨s, hs, rfl⟩
  refine gk_pow_mono (Submodule.subset_span (Set.mem_insert _ _)) ?_ (gk_mv_monomial_mem N s)
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)]
  calc ∑ i, s i ≤ ∑ _i : Fin N, m := Finset.sum_le_sum fun i _ => hs i
    _ = N * m := by simp
    _ ≤ n := h

#print axioms gk_mv_restrictDegree_le

theorem gk_mv_growth_bounds (N n : ℕ) :
    (n / N + 1) ^ N ≤ growth (Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n ∧
    growth (Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n
        ≤ (n + 1) ^ N := by
  set V := Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _))) with hVdef
  have hVf : FiniteDimensional k ↥V :=
    Module.Finite.span_of_finite k ((Set.finite_range _).insert _)
  have := gk_finite_pow V n
  obtain ⟨hf1, hr1⟩ := gk_mv_restrictDegree (k := k) N (n / N)
  obtain ⟨hf2, hr2⟩ := gk_mv_restrictDegree (k := k) N n
  constructor
  · rw [← hr1]
    exact Submodule.finrank_mono (gk_mv_restrictDegree_le N (n / N) n (Nat.mul_div_le n N))
  · rw [← hr2]
    exact Submodule.finrank_mono ((gk_mv_pow_le N n).trans
      (MvPolynomial.restrictTotalDegree_le_restrictDegree _ _ n))

#print axioms gk_mv_growth_bounds

theorem gk_mv_log_bounds (N n : ℕ) (hn : 2 ≤ n) :
    (N : ℝ) - N * Real.log N / Real.log n ≤
      Real.log (growth (Submodule.span k
        (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n) /
        Real.log n ∧
    Real.log (growth (Submodule.span k
        (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n) /
        Real.log n ≤ (N : ℝ) + N * Real.log 2 / Real.log n := by
  obtain ⟨hlo, hhi⟩ := gk_mv_growth_bounds (k := k) N n
  set d := growth (Submodule.span k
        (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hlogn : 0 < Real.log n := Real.log_pos (by linarith)
  have hd : (0 : ℝ) < d := by
    have : 0 < (n / N + 1) ^ N := by positivity
    exact_mod_cast this.trans_le hlo
  have hlo' : (N : ℝ) * Real.log ((n / N : ℕ) + 1 : ℝ) ≤ Real.log d := by
    rw [← Real.log_pow]
    exact Real.log_le_log (by positivity) (by exact_mod_cast hlo)
  have hhi' : Real.log d ≤ (N : ℝ) * Real.log ((n : ℝ) + 1) := by
    rw [← Real.log_pow]
    exact Real.log_le_log hd (by exact_mod_cast hhi)
  constructor
  · rw [le_div_iff₀ hlogn, sub_mul, div_mul_cancel₀ _ hlogn.ne']
    rcases Nat.eq_zero_or_pos N with h0 | hN
    · subst h0; simp; exact Real.log_nonneg (by exact_mod_cast hd)
    · have hN' : (0 : ℝ) < N := by exact_mod_cast hN
      have hlt : (n : ℝ) / N ≤ ((n / N : ℕ) : ℝ) + 1 := by
        rw [div_le_iff₀ hN']
        have := Nat.lt_mul_div_succ n hN
        have : (n : ℝ) < N * ((n / N : ℕ) + 1 : ℕ) := by exact_mod_cast this
        push_cast at this; linarith
      have hlog : Real.log n - Real.log N ≤ Real.log (((n / N : ℕ) : ℝ) + 1) := by
        rw [← Real.log_div (by positivity) hN'.ne']
        exact Real.log_le_log (by positivity) hlt
      nlinarith
  · rw [div_le_iff₀ hlogn, add_mul, div_mul_cancel₀ _ hlogn.ne']
    have h2 : Real.log ((n : ℝ) + 1) ≤ Real.log 2 + Real.log n := by
      rw [← Real.log_mul (by norm_num) (by positivity)]
      exact Real.log_le_log (by positivity) (by linarith)
    have hN0 : (0 : ℝ) ≤ N := by positivity
    nlinarith

#print axioms gk_mv_log_bounds

/-- A polynomial ring in `N` variables has Gelfand-Kirillov dimension `N`: with `V` the span
of `1, X_0, ..., X_(N-1)`, the exponent `limsup log dim V^n / log n` equals `N`. -/
theorem gkdim_mvPolynomial_eq_card_vars (N : ℕ) :
    gkdimWith (Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) =
      (N : EReal) := by
  unfold gkdimWith
  apply Tendsto.limsup_eq
  have hlog : Tendsto (fun n : ℕ => Real.log n) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have hreal : Tendsto (fun n : ℕ => Real.log (growth (Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n) /
        Real.log n) atTop (𝓝 (N : ℝ)) := by
    have h1 : Tendsto (fun n : ℕ => (N : ℝ) - N * Real.log N / Real.log n) atTop (𝓝 (N : ℝ)) := by
      simpa using tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop hlog)
    have h2 : Tendsto (fun n : ℕ => (N : ℝ) + N * Real.log 2 / Real.log n) atTop
        (𝓝 (N : ℝ)) := by
      simpa using tendsto_const_nhds.add (tendsto_const_nhds.div_atTop hlog)
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h1 h2 ?_ ?_
    · filter_upwards [eventually_ge_atTop 2] with n hn using (gk_mv_log_bounds N n hn).1
    · filter_upwards [eventually_ge_atTop 2] with n hn using (gk_mv_log_bounds N n hn).2
  have := EReal.tendsto_coe.mpr hreal
  simpa using this

/-- The Gelfand-Kirillov dimension does not depend on the generators chosen: two
finite-dimensional generating spaces `V` and `W`, each holding `1`, give the same exponent. -/
theorem gkdimWith_eq_of_generating (V W : Submodule k A)
    [FiniteDimensional k ↥V] [FiniteDimensional k ↥W]
    (hV1 : (1 : A) ∈ V) (hW1 : (1 : A) ∈ W)
    (hV : Algebra.adjoin k (V : Set A) = ⊤) (hW : Algebra.adjoin k (W : Set A) = ⊤) :
    gkdimWith V = gkdimWith W := by
  obtain ⟨c, hc, hWV⟩ := gk_exists_le_pow V W hV1 hV
  obtain ⟨d, hd, hVW⟩ := gk_exists_le_pow W V hW1 hW
  apply le_antisymm
  · exact gk_limsup_le_of_le _ _ d hd (gk_growth_le V W d hVW)
  · exact gk_limsup_le_of_le _ _ c hc (gk_growth_le W V c hWV)

/-- The free algebra `k⟨x, y⟩` on two letters has Gelfand-Kirillov dimension `∞`: with `V`
the span of `1, x, y`, the ratio `log dim V^n / log n` is unbounded. -/
theorem gkdim_freeAlgebra_two_eq_top :
    gkdimWith (Submodule.span k
      (insert (1 : FreeAlgebra k (Fin 2)) (Set.range (FreeAlgebra.ι k : Fin 2 → _)))) = ⊤ := by
  unfold gkdimWith
  apply Tendsto.limsup_eq
  rw [EReal.tendsto_coe_nhds_top_iff, tendsto_atTop]
  intro M
  have hc : 0 < Real.log 2 / (|M| + 1) := by positivity
  have hb := (Real.isLittleO_log_id_atTop.bound hc)
  have hb' := tendsto_natCast_atTop_atTop.eventually hb
  filter_upwards [hb', eventually_ge_atTop 2] with n hn hn2
  have hn2' : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  have hlogn : 0 < Real.log n := Real.log_pos (by linarith)
  simp only [id, Real.norm_eq_abs, abs_of_pos hlogn, abs_of_pos (by linarith : (0:ℝ) < n)] at hn
  have hgrowth : (n : ℝ) * Real.log 2 ≤ Real.log (growth (Submodule.span k
      (insert (1 : FreeAlgebra k (Fin 2)) (Set.range (FreeAlgebra.ι k : Fin 2 → _)))) n) := by
    rw [← Real.log_pow]
    apply Real.log_le_log (by positivity)
    exact_mod_cast gk_free_growth n
  rw [le_div_iff₀ hlogn]
  have hM : M ≤ |M| := le_abs_self M
  have h1 : (|M| + 1) * Real.log n ≤ (n : ℝ) * Real.log 2 := by
    calc (|M| + 1) * Real.log n ≤ (|M| + 1) * (Real.log 2 / (|M| + 1) * n) := by
          apply mul_le_mul_of_nonneg_left hn (by positivity)
      _ = (n : ℝ) * Real.log 2 := by field_simp
  nlinarith

-- k[x, y]: monomials x^a y^b with a + b ≤ 10 number (10 + 1)(10 + 2)/2 = 66.
example : ((Finset.range 11 ×ˢ Finset.range 11).filter (fun p => p.1 + p.2 ≤ 10)).card = 66 := by
  decide
example : (10 + 1) * (10 + 2) / 2 = 66 := by norm_num
-- At n = 20 the count is 231.
example : (20 + 1) * (20 + 2) / 2 = 231 := by norm_num
-- The second generating space W = span(1, x, y, xy): (n + 1)^2 = 121 at n = 10, and 66 ≤ 121 ≤ 231.
example : ((Finset.range 11 ×ˢ Finset.range 11).filter (fun p => p.1 ≤ 10 ∧ p.2 ≤ 10)).card = 121 := by
  decide
example : (66 : ℕ) ≤ 121 ∧ (121 : ℕ) ≤ 231 := by norm_num
-- M_2(k[x]): 4n + 1 = 41 at n = 10; T[x]: 3n + 1 = 31.
example : 4 * 10 + 1 = 41 := by norm_num
example : 3 * 10 + 1 = 31 := by norm_num
-- k⟨x, y⟩: 1 + 2 + 4 + ... + 2^10 = 2^11 - 1 = 2047 words of length at most 10.
example : ∑ i ∈ Finset.range 11, 2 ^ i = 2047 := by decide
example : 2 ^ (10 + 1) - 1 = 2047 := by norm_num
-- The twisted cubic's cone: Σ_{t=0}^{10} (3t + 1) = (10 + 1)(3·10 + 2)/2 = 176.
example : ∑ t ∈ Finset.range 11, (3 * t + 1) = 176 := by decide
example : (10 + 1) * (3 * 10 + 2) / 2 = 176 := by norm_num

#print axioms gkdim_mvPolynomial_eq_card_vars
#print axioms gkdimWith_eq_of_generating
#print axioms gkdim_freeAlgebra_two_eq_top
