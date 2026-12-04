-- Amenable groups: a finitely generated group has an invariant mean exactly when it has finite sets with few leaving edges for their size, every finite set of the free group's tree has at least 2|F| + 2 leaving edges, and the walk on that tree comes home at rate sqrt 3 / 2.
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Int.Interval
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Combinatorics.Hall.Basic

open FreeGroup Filter Topology

/-- A function on the group is bounded: its sizes have an upper bound. -/
def IsBoundedFun {G : Type*} (f : G → ℝ) : Prop :=
  BddAbove (Set.range fun x => |f x|)

/-- `G` has an invariant mean: a rule `m` giving each bounded function a number, with
`m 1 = 1`, `m f ≥ 0` when `f ≥ 0`, `m (f₁ + f₂) = m f₁ + m f₂`, and `m (f_s) = m f`
for the shift `f_s x = f (s * x)`. A group with one is amenable. -/
def HasInvariantMean (G : Type*) [Group G] : Prop :=
  ∃ m : (G → ℝ) → ℝ,
    m (fun _ => 1) = 1 ∧
    (∀ f, IsBoundedFun f → (∀ x, 0 ≤ f x) → 0 ≤ m f) ∧
    (∀ f₁ f₂, IsBoundedFun f₁ → IsBoundedFun f₂ → m (f₁ + f₂) = m f₁ + m f₂) ∧
    (∀ (s : G) f, IsBoundedFun f → m (fun x => f (s * x)) = m f)

/-- `|∂F|`: the edges of the Cayley graph of `(G, S)` leaving the finite set `F`,
one for each `x ∈ F` and letter `s ∈ S` with `s * x ∉ F`. -/
def edgeBoundary {G : Type*} [Group G] [DecidableEq G] (S F : Finset G) : ℕ :=
  ∑ s ∈ S, (F.filter (fun x => s * x ∉ F)).card

/-- Folner's test: for every `ε > 0` some nonempty finite `F` has `|∂F| / |F| < ε`. -/
def HasFolnerSets {G : Type*} [Group G] [DecidableEq G] (S : Finset G) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ F : Finset G, F.Nonempty ∧ (edgeBoundary S F : ℝ) / F.card < ε

section FolnerHelpers

open scoped Pointwise

lemma isBoundedFun_of {G : Type*} (f : G → ℝ) (M : ℝ) (h : ∀ x, |f x| ≤ M) : IsBoundedFun f :=
  ⟨M, by rintro _ ⟨x, rfl⟩; exact h x⟩

lemma isBoundedFun_bound {G : Type*} {f : G → ℝ} (h : IsBoundedFun f) :
    ∃ M, ∀ x, |f x| ≤ M := by
  obtain ⟨M, hM⟩ := h
  exact ⟨M, fun x => hM ⟨x, rfl⟩⟩

lemma isBoundedFun_add {G : Type*} {f g : G → ℝ} (hf : IsBoundedFun f) (hg : IsBoundedFun g) :
    IsBoundedFun (f + g) := by
  obtain ⟨M, hM⟩ := isBoundedFun_bound hf
  obtain ⟨N, hN⟩ := isBoundedFun_bound hg
  exact isBoundedFun_of _ (M + N) fun x => (abs_add_le _ _).trans (add_le_add (hM x) (hN x))

lemma mean_sum {G ι : Type*} (m : (G → ℝ) → ℝ)
    (hadd : ∀ f₁ f₂, IsBoundedFun f₁ → IsBoundedFun f₂ → m (f₁ + f₂) = m f₁ + m f₂)
    (s : Finset ι) (f : ι → G → ℝ) (hf : ∀ i, IsBoundedFun (f i)) :
    IsBoundedFun (∑ i ∈ s, f i) ∧ m (∑ i ∈ s, f i) = ∑ i ∈ s, m (f i) := by
  classical
  have h0 : IsBoundedFun (0 : G → ℝ) := isBoundedFun_of _ 0 fun x => by simp
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨by simpa using h0, ?_⟩
    have := hadd 0 0 h0 h0
    simp only [add_zero] at this
    simp only [Finset.sum_empty]
    linarith
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha]
    exact ⟨isBoundedFun_add (hf a) ih.1, by rw [hadd _ _ (hf a) ih.1, ih.2]⟩

lemma mean_mono {G : Type*} (m : (G → ℝ) → ℝ)
    (hpos : ∀ f, IsBoundedFun f → (∀ x, 0 ≤ f x) → 0 ≤ m f)
    (hadd : ∀ f₁ f₂, IsBoundedFun f₁ → IsBoundedFun f₂ → m (f₁ + f₂) = m f₁ + m f₂)
    (f g : G → ℝ) (hf : IsBoundedFun f) (hg : IsBoundedFun g) (hfg : ∀ x, f x ≤ g x) :
    m f ≤ m g := by
  have hgf : IsBoundedFun (g - f) := by
    obtain ⟨M, hM⟩ := isBoundedFun_bound hf
    obtain ⟨N, hN⟩ := isBoundedFun_bound hg
    exact isBoundedFun_of _ (N + M) fun x => (abs_sub _ _).trans (add_le_add (hN x) (hM x))
  have := hadd f (g - f) hf hgf
  rw [add_sub_cancel] at this
  have := hpos (g - f) hgf (fun x => by simp [hfg x])
  linarith

/-- If some finite `L` makes `|L * A| ≥ 2 |A|` for every finite `A`, there is no invariant mean. -/
lemma no_mean_of_doubling {G : Type*} [Group G] [DecidableEq G] (L : Finset G)
    (hL : ∀ A : Finset G, 2 * A.card ≤ (L * A).card) : ¬ HasInvariantMean G := by
  rintro ⟨m, hm1, hpos, hadd, hinv⟩
  obtain ⟨ψ, hψinj, hψ⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective
    (fun p : G × Fin 2 => L * {p.1})).1 (by
      intro s
      have hs : s ⊆ s.image Prod.fst ×ˢ Finset.univ := fun p hp =>
        Finset.mem_product.2 ⟨Finset.mem_image_of_mem _ hp, Finset.mem_univ _⟩
      have h1 := Finset.card_le_card hs
      rw [Finset.card_product, Finset.card_univ, Fintype.card_fin] at h1
      have h2 : L * s.image Prod.fst ⊆ s.biUnion (fun p : G × Fin 2 => L * {p.1}) := by
        intro y hy
        obtain ⟨l, hl, a, ha, rfl⟩ := Finset.mem_mul.1 hy
        obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 ha
        exact Finset.mem_biUnion.2 ⟨p, hp, Finset.mem_mul.2 ⟨l, hl, p.1, Finset.mem_singleton_self _, rfl⟩⟩
      have h3 := hL (s.image Prod.fst)
      have h4 := Finset.card_le_card h2
      omega)
  have hl : ∀ p : G × Fin 2, ψ p * p.1⁻¹ ∈ L := by
    intro p
    obtain ⟨l, hl, z, hz, e⟩ := Finset.mem_mul.1 (hψ p)
    rw [Finset.mem_singleton] at hz
    subst hz
    rw [← e]; simpa using hl
  set f : Fin 2 → G → G → ℝ := fun i l x => if ψ (x, i) * x⁻¹ = l then 1 else 0 with hf
  have hfb : ∀ i l, IsBoundedFun (f i l) := fun i l =>
    isBoundedFun_of _ 1 fun x => by simp only [hf]; split_ifs <;> norm_num
  have hrow : ∀ i, ∑ l ∈ L, m (f i l) = 1 := by
    intro i
    rw [← (mean_sum m hadd L (f i) (hfb i)).2]
    have : (∑ l ∈ L, f i l) = fun _ => 1 := by
      funext x
      rw [Finset.sum_apply]
      simp only [hf]
      rw [Finset.sum_ite_eq]
      simp [hl (x, i)]
    rw [this, hm1]
  set g : Fin 2 × G → G → ℝ := fun p y => f p.1 p.2 (p.2⁻¹ * y) with hg
  have hgb : ∀ p, IsBoundedFun (g p) := fun p =>
    isBoundedFun_of _ 1 fun x => by simp only [hg, hf]; split_ifs <;> norm_num
  have hgm : ∀ p, m (g p) = m (f p.1 p.2) := fun p => hinv p.2⁻¹ _ (hfb _ _)
  have hsum := mean_sum m hadd (Finset.univ ×ˢ L) g hgb
  have htwo : m (∑ p ∈ Finset.univ ×ˢ L, g p) = 2 := by
    rw [hsum.2, Finset.sum_product]
    simp only [hgm, hrow]
    norm_num
  have hle : ∀ y, (∑ p ∈ Finset.univ ×ˢ L, g p) y ≤ 1 := by
    intro y
    rw [Finset.sum_apply]
    simp only [hg, hf]
    rw [Finset.sum_boole]
    have : ((Finset.univ ×ˢ L).filter
        (fun p : Fin 2 × G => ψ (p.2⁻¹ * y, p.1) * (p.2⁻¹ * y)⁻¹ = p.2)).card ≤ 1 := by
      rw [Finset.card_le_one]
      intro p hp q hq
      simp only [Finset.mem_filter] at hp hq
      have key : ∀ r : Fin 2 × G, ψ (r.2⁻¹ * y, r.1) * (r.2⁻¹ * y)⁻¹ = r.2 →
          ψ (r.2⁻¹ * y, r.1) = y := by
        intro r h
        calc ψ (r.2⁻¹ * y, r.1) = ψ (r.2⁻¹ * y, r.1) * (r.2⁻¹ * y)⁻¹ * (r.2⁻¹ * y) := by group
          _ = y := by rw [h]; group
      have e := hψinj ((key p hp.2).trans (key q hq.2).symm)
      simp only [Prod.mk.injEq, mul_left_inj, inv_inj] at e
      exact Prod.ext e.2 e.1
    exact_mod_cast this
  have := mean_mono m hpos hadd _ _ hsum.1 (isBoundedFun_of _ 1 fun x => by simp) hle
  rw [htwo, hm1] at this
  norm_num at this

lemma expansion {G : Type*} [Group G] [DecidableEq G] (S : Finset G) (ε : ℝ)
    (hF : ∀ F : Finset G, F.Nonempty → ε ≤ (edgeBoundary S F : ℝ) / F.card) (F : Finset G) :
    (1 + ε / (S.card + 1)) * F.card ≤ ((insert 1 S) * F).card := by
  rcases F.eq_empty_or_nonempty with rfl | hne
  · simp
  have hsub : ∀ s ∈ S, F.card + (F.filter (fun x => s * x ∉ F)).card ≤ ((insert 1 S) * F).card := by
    intro s hs
    rw [← Finset.card_image_of_injective (F.filter fun x => s * x ∉ F) (mul_right_injective s),
      ← Finset.card_union_of_disjoint]
    · apply Finset.card_le_card
      intro y hy
      rcases Finset.mem_union.1 hy with h | h
      · exact Finset.mem_mul.2 ⟨1, Finset.mem_insert_self _ _, y, h, one_mul y⟩
      · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 h
        exact Finset.mem_mul.2 ⟨s, Finset.mem_insert_of_mem hs, x, (Finset.mem_filter.1 hx).1, rfl⟩
    · rw [Finset.disjoint_left]
      intro y hy h
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 h
      exact (Finset.mem_filter.1 hx).2 hy
  have hF1 : F.card ≤ ((insert 1 S) * F).card := by
    apply Finset.card_le_card
    intro y hy
    exact Finset.mem_mul.2 ⟨1, Finset.mem_insert_self _ _, y, hy, one_mul y⟩
  have hsum := Finset.sum_le_sum hsub
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.sum_const, smul_eq_mul, smul_eq_mul] at hsum
  have hb : ε * F.card ≤ edgeBoundary S F := by
    have := hF F hne
    rwa [le_div_iff₀ (by exact_mod_cast hne.card_pos)] at this
  have hsumR : (S.card : ℝ) * F.card + edgeBoundary S F ≤ S.card * ((insert 1 S) * F).card := by
    exact_mod_cast hsum
  have hF1R : (F.card : ℝ) ≤ ((insert 1 S) * F).card := by exact_mod_cast hF1
  have hc : (0 : ℝ) < S.card + 1 := by positivity
  rw [add_mul, one_mul, div_mul_eq_mul_div]
  have : ε * F.card / (S.card + 1) ≤ ((insert 1 S) * F).card - F.card := by
    rw [div_le_iff₀ hc]; nlinarith
  linarith

lemma folner_of_mean {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hm : HasInvariantMean G) : HasFolnerSets S := by
  by_contra hF
  simp only [HasFolnerSets, not_forall, not_exists, not_and, not_lt] at hF
  obtain ⟨ε, hε, hF⟩ := hF
  set δ := ε / (S.card + 1) with hδ
  have hδ0 : 0 < δ := by positivity
  have hiter : ∀ n : ℕ, ∀ F : Finset G, (1 + δ) ^ n * F.card ≤ ((insert 1 S) ^ n * F).card := by
    intro n
    induction n with
    | zero => intro F; simp
    | succ n ih =>
      intro F
      calc (1 + δ) ^ (n + 1) * (F.card : ℝ) = (1 + δ) * ((1 + δ) ^ n * F.card) := by ring
        _ ≤ (1 + δ) * (((insert 1 S) ^ n * F).card : ℝ) :=
            mul_le_mul_of_nonneg_left (ih F) (by positivity)
        _ ≤ (((insert 1 S) * ((insert 1 S) ^ n * F)).card : ℝ) := expansion S ε hF _
        _ = (((insert 1 S) ^ (n + 1) * F).card : ℝ) := by rw [pow_succ', mul_assoc]
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (2 : ℝ) (by linarith : (1 : ℝ) < 1 + δ)
  refine no_mean_of_doubling ((insert 1 S) ^ n) (fun A => ?_) hm
  have := hiter n A
  have h2 : (2 : ℝ) * A.card ≤ ((insert 1 S) ^ n * A).card :=
    le_trans (mul_le_mul_of_nonneg_right hn.le (by positivity)) this
  exact_mod_cast h2

lemma moved_mul_le {G : Type*} [Group G] [DecidableEq G] (g h : G) (F : Finset G) :
    (F.filter (fun x => g * h * x ∉ F)).card ≤
      (F.filter (fun x => g * x ∉ F)).card + (F.filter (fun x => h * x ∉ F)).card := by
  calc (F.filter (fun x => g * h * x ∉ F)).card
      ≤ ((F.filter (fun x => h * x ∉ F)) ∪ (F.filter (fun x => h * x ∈ F ∧ g * (h * x) ∉ F))).card := by
        apply Finset.card_le_card
        intro x hx
        simp only [Finset.mem_filter, Finset.mem_union, mul_assoc] at hx ⊢
        by_cases hh : h * x ∈ F
        · exact Or.inr ⟨hx.1, hh, hx.2⟩
        · exact Or.inl ⟨hx.1, hh⟩
    _ ≤ (F.filter (fun x => h * x ∉ F)).card +
          (F.filter (fun x => h * x ∈ F ∧ g * (h * x) ∉ F)).card := Finset.card_union_le _ _
    _ ≤ _ := by
        rw [add_comm]
        refine add_le_add ?_ le_rfl
        refine Finset.card_le_card_of_injOn (fun x => h * x) ?_ ?_
        · intro x hx
          simp only [Finset.coe_filter] at hx ⊢
          exact ⟨hx.2.1, hx.2.2⟩
        · intro x _ y _ e
          exact mul_left_cancel e

lemma moved_le_of_closure {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hgen : Subgroup.closure (S : Set G) = ⊤) (hsymm : ∀ s ∈ S, s⁻¹ ∈ S) (g : G) :
    ∃ k : ℕ, ∀ F : Finset G, (F.filter (fun x => g * x ∉ F)).card ≤ k * edgeBoundary S F := by
  have hS : ∀ s ∈ S, ∀ F : Finset G, (F.filter (fun x => s * x ∉ F)).card ≤ edgeBoundary S F :=
    fun s hs F => Finset.single_le_sum (f := fun s => (F.filter (fun x => s * x ∉ F)).card)
      (fun _ _ => Nat.zero_le _) hs
  have hg : g ∈ Subgroup.closure (S : Set G) := by rw [hgen]; exact Subgroup.mem_top g
  induction hg using Subgroup.closure_induction_left with
  | one => exact ⟨0, fun F => by simp⟩
  | mul_left x hx y _ ih =>
    obtain ⟨k, hk⟩ := ih
    exact ⟨k + 1, fun F => (moved_mul_le x y F).trans (by
      have := hS x hx F; have := hk F; rw [add_mul, one_mul]; omega)⟩
  | inv_mul_cancel x hx y _ ih =>
    obtain ⟨k, hk⟩ := ih
    exact ⟨k + 1, fun F => (moved_mul_le x⁻¹ y F).trans (by
      have := hS x⁻¹ (hsymm x hx) F; have := hk F; rw [add_mul, one_mul]; omega)⟩

lemma abs_sum_le_card_mul {G : Type*} (f : G → ℝ) (M : ℝ) (hM : ∀ x, |f x| ≤ M) (T : Finset G) :
    |∑ x ∈ T, f x| ≤ M * T.card := by
  calc |∑ x ∈ T, f x| ≤ ∑ x ∈ T, |f x| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ x ∈ T, M := Finset.sum_le_sum fun x _ => hM x
    _ = M * T.card := by rw [Finset.sum_const, nsmul_eq_mul, mul_comm]

lemma abs_sum_shift_sub_le {G : Type*} [Group G] [DecidableEq G] (f : G → ℝ) (M : ℝ)
    (hM : ∀ x, |f x| ≤ M) (s : G) (F : Finset G) :
    |∑ x ∈ F, f (s * x) - ∑ x ∈ F, f x| ≤
      M * ((F.filter (fun x => s * x ∉ F)).card + (F.filter (fun x => s⁻¹ * x ∉ F)).card) := by
  have hM0 : 0 ≤ M := (abs_nonneg _).trans (hM 1)
  rw [← Finset.sum_image (f := f) (g := fun x => s * x) (fun x _ y _ e => mul_left_cancel e),
    ← Finset.sum_sdiff_sub_sum_sdiff]
  have h1 : (F.image (fun x => s * x) \ F).card ≤ (F.filter (fun x => s * x ∉ F)).card := by
    refine (Finset.card_le_card ?_).trans (Finset.card_image_le (f := fun x => s * x))
    intro y hy
    obtain ⟨hy1, hy2⟩ := Finset.mem_sdiff.1 hy
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy1
    exact Finset.mem_image.2 ⟨x, Finset.mem_filter.2 ⟨hx, hy2⟩, rfl⟩
  have h2 : (F \ F.image (fun x => s * x)).card ≤ (F.filter (fun x => s⁻¹ * x ∉ F)).card := by
    refine Finset.card_le_card ?_
    intro y hy
    obtain ⟨hy1, hy2⟩ := Finset.mem_sdiff.1 hy
    refine Finset.mem_filter.2 ⟨hy1, fun h => hy2 (Finset.mem_image.2 ⟨s⁻¹ * y, h, by group⟩)⟩
  calc |∑ x ∈ F.image (fun x => s * x) \ F, f x - ∑ x ∈ F \ F.image (fun x => s * x), f x|
      ≤ |∑ x ∈ F.image (fun x => s * x) \ F, f x| + |∑ x ∈ F \ F.image (fun x => s * x), f x| :=
        abs_sub _ _
    _ ≤ M * (F.image (fun x => s * x) \ F).card + M * (F \ F.image (fun x => s * x)).card :=
        add_le_add (abs_sum_le_card_mul f M hM _) (abs_sum_le_card_mul f M hM _)
    _ ≤ _ := by
        rw [mul_add]
        exact add_le_add (mul_le_mul_of_nonneg_left (by exact_mod_cast h1) hM0)
          (mul_le_mul_of_nonneg_left (by exact_mod_cast h2) hM0)

lemma mean_of_folner {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hgen : Subgroup.closure (S : Set G) = ⊤) (hsymm : ∀ s ∈ S, s⁻¹ ∈ S)
    (hF : HasFolnerSets S) : HasInvariantMean G := by
  choose F hFne hFlt using fun n : ℕ => hF (1 / ((n : ℝ) + 1)) (by positivity)
  set avg : (G → ℝ) → ℕ → ℝ := fun f n => (∑ x ∈ F n, f x) / (F n).card with havg
  set U : Ultrafilter ℕ := hyperfilter ℕ
  have hUle : (U : Filter ℕ) ≤ atTop := hyperfilter_le_cofinite.trans Nat.cofinite_eq_atTop.le
  have hcard : ∀ n, (0 : ℝ) < (F n).card := fun n => by exact_mod_cast (hFne n).card_pos
  have havg_le : ∀ f M, (∀ x, |f x| ≤ M) → ∀ n, |avg f n| ≤ M := by
    intro f M hM n
    simp only [havg, abs_div, Nat.abs_cast]
    rw [div_le_iff₀ (hcard n)]
    exact abs_sum_le_card_mul f M hM _
  have hT : ∀ f, IsBoundedFun f →
      Tendsto (avg f) U (𝓝 (limUnder (U : Filter ℕ) (avg f))) := by
    intro f hf
    obtain ⟨M, hM⟩ := isBoundedFun_bound hf
    obtain ⟨y, -, hy⟩ := (isCompact_Icc (a := -M) (b := M)).ultrafilter_le_nhds (U.map (avg f)) (by
      rw [Ultrafilter.coe_map, le_principal_iff]
      exact Filter.mem_map.2 (Filter.univ_mem' fun n => Set.mem_Icc.2 (abs_le.1 (havg_le f M hM n))))
    rw [Ultrafilter.coe_map] at hy
    exact tendsto_nhds_limUnder ⟨y, hy⟩
  refine ⟨fun f => limUnder (U : Filter ℕ) (avg f), ?_, ?_, ?_, ?_⟩
  · have hb : IsBoundedFun (fun _ : G => (1 : ℝ)) := isBoundedFun_of _ 1 fun _ => by simp
    have hc : avg (fun _ => 1) = fun _ => 1 := by
      funext n
      simp only [havg, Finset.sum_const, nsmul_eq_mul, mul_one]
      exact div_self (hcard n).ne'
    have := hT _ hb
    show limUnder (U : Filter ℕ) (avg fun _ => 1) = 1
    rw [hc] at this ⊢
    exact tendsto_nhds_unique this tendsto_const_nhds
  · intro f hf hpos
    refine ge_of_tendsto (hT f hf) (Filter.Eventually.of_forall fun n => ?_)
    exact div_nonneg (Finset.sum_nonneg fun x _ => hpos x) (hcard n).le
  · intro f₁ f₂ h₁ h₂
    have hs : avg (f₁ + f₂) = fun n => avg f₁ n + avg f₂ n := by
      funext n
      simp only [havg, Pi.add_apply, Finset.sum_add_distrib, add_div]
    have := hT _ (isBoundedFun_add h₁ h₂)
    show limUnder (U : Filter ℕ) (avg (f₁ + f₂)) =
      limUnder (U : Filter ℕ) (avg f₁) + limUnder (U : Filter ℕ) (avg f₂)
    rw [hs] at this ⊢
    exact tendsto_nhds_unique this ((hT f₁ h₁).add (hT f₂ h₂))
  · intro s f hf
    obtain ⟨M, hM⟩ := isBoundedFun_bound hf
    have hM0 : 0 ≤ M := (abs_nonneg _).trans (hM 1)
    have hfs : IsBoundedFun (fun x => f (s * x)) := isBoundedFun_of _ M fun x => hM _
    obtain ⟨k₁, hk₁⟩ := moved_le_of_closure S hgen hsymm s
    obtain ⟨k₂, hk₂⟩ := moved_le_of_closure S hgen hsymm s⁻¹
    have hdiff : Tendsto (fun n => avg (fun x => f (s * x)) n - avg f n) atTop (𝓝 0) := by
      have hlim : Tendsto (fun n : ℕ => M * (k₁ + k₂) * (1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
        simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_mul (M * (k₁ + k₂))
      refine squeeze_zero_norm (fun n => ?_) hlim
      rw [Real.norm_eq_abs]
      simp only [havg]
      rw [← sub_div, abs_div, Nat.abs_cast, div_le_iff₀ (hcard n)]
      refine (abs_sum_shift_sub_le f M hM s (F n)).trans ?_
      have e1 : ((F n).filter (fun x => s * x ∉ F n)).card ≤ k₁ * edgeBoundary S (F n) := hk₁ _
      have e2 : ((F n).filter (fun x => s⁻¹ * x ∉ F n)).card ≤ k₂ * edgeBoundary S (F n) := hk₂ _
      have e3 : (edgeBoundary S (F n) : ℝ) ≤ 1 / ((n : ℝ) + 1) * (F n).card := by
        have := (hFlt n).le
        rwa [div_le_iff₀ (hcard n)] at this
      have e1' : (((F n).filter (fun x => s * x ∉ F n)).card : ℝ) ≤ k₁ * edgeBoundary S (F n) := by
        exact_mod_cast e1
      have e2' : (((F n).filter (fun x => s⁻¹ * x ∉ F n)).card : ℝ) ≤ k₂ * edgeBoundary S (F n) := by
        exact_mod_cast e2
      calc M * ((((F n).filter (fun x => s * x ∉ F n)).card : ℝ) +
            ((F n).filter (fun x => s⁻¹ * x ∉ F n)).card)
          ≤ M * ((k₁ + k₂) * edgeBoundary S (F n)) := by
            apply mul_le_mul_of_nonneg_left _ hM0; linarith
        _ ≤ M * ((k₁ + k₂) * (1 / ((n : ℝ) + 1) * (F n).card)) := by
            apply mul_le_mul_of_nonneg_left _ hM0
            exact mul_le_mul_of_nonneg_left e3 (by positivity)
        _ = _ := by ring
    have h2 := (hT f hf).add (hdiff.mono_left hUle)
    rw [add_zero] at h2
    have h3 : Tendsto (avg (fun x => f (s * x))) U (𝓝 (limUnder (U : Filter ℕ) (avg f))) := by
      refine h2.congr fun n => ?_
      ring
    exact tendsto_nhds_unique (hT _ hfs) h3

end FolnerHelpers

/-- Folner's theorem: a group generated by a finite set `S` that holds each letter's undo
is amenable (has an invariant mean) exactly when, for every `ε > 0`, some finite set `F`
has fewer than `ε` leaving edges per member. -/
theorem amenable_iff_folner {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hgen : Subgroup.closure (S : Set G) = ⊤) (hsymm : ∀ s ∈ S, s⁻¹ ∈ S) :
    HasInvariantMean G ↔ HasFolnerSets S := by
  exact ⟨folner_of_mean S, mean_of_folner S hgen hsymm⟩

/-- The letters `a, A, b, B` of the free group `F₂` on two letters, `A` and `B` the undos. -/
def gens : Fin 4 → FreeGroup (Fin 2) := ![of 0, (of 0)⁻¹, of 1, (of 1)⁻¹]

/-- The letter set `S = {a, A, b, B}` of `F₂`, whose Cayley graph is the 4-regular tree. -/
def S2 : Finset (FreeGroup (Fin 2)) := Finset.univ.image gens

lemma norm_mk_mul (a : Fin 2) (b : Bool) (x : FreeGroup (Fin 2)) :
    (norm (mk [(a, b)] * x) + 1 = norm x ∧ x.toWord.head? = some (a, !b)) ∨
    (norm (mk [(a, b)] * x) = norm x + 1 ∧ x.toWord.head? ≠ some (a, !b)) := by
  unfold FreeGroup.norm
  rw [toWord_mk_mul_eq]
  split_ifs with h
  · left
    refine ⟨?_, h⟩
    cases hw : x.toWord with
    | nil => simp [hw] at h
    | cons c l => simp
  · right; simp [h]

lemma gens_mk (j : Fin 4) :
    gens j = mk [(![(0, true), (0, false), (1, true), (1, false)] : Fin 4 → Fin 2 × Bool) j] := by
  fin_cases j <;> simp [gens, of, inv_mk, invRev]

lemma norm_gens_mul (j : Fin 4) (x : FreeGroup (Fin 2)) :
    (norm (gens j * x) + 1 = norm x ∧
      x.toWord.head? = some ((![(0, false), (0, true), (1, false), (1, true)] : Fin 4 → Fin 2 × Bool) j)) ∨
    (norm (gens j * x) = norm x + 1 ∧
      x.toWord.head? ≠ some ((![(0, false), (0, true), (1, false), (1, true)] : Fin 4 → Fin 2 × Bool) j)) := by
  rw [gens_mk]
  fin_cases j <;> exact norm_mk_mul _ _ x

lemma norm_gens_mul_eq (j : Fin 4) (x : FreeGroup (Fin 2)) :
    norm (gens j * x) + 1 = norm x ∨ norm (gens j * x) = norm x + 1 := by
  rcases norm_gens_mul j x with h | h
  · exact Or.inl h.1
  · exact Or.inr h.1

lemma gens_mul_lt_unique (j j' : Fin 4) (x : FreeGroup (Fin 2)) (h : norm (gens j * x) < norm x)
    (h' : norm (gens j' * x) < norm x) : j = j' := by
  rcases norm_gens_mul j x with ⟨-, e⟩ | ⟨e, -⟩
  · rcases norm_gens_mul j' x with ⟨-, e'⟩ | ⟨e', -⟩
    · rw [e] at e'
      exact (by decide : ∀ j j' : Fin 4,
        (![(0, false), (0, true), (1, false), (1, true)] : Fin 4 → Fin 2 × Bool) j =
          (![(0, false), (0, true), (1, false), (1, true)] : Fin 4 → Fin 2 × Bool) j' → j = j')
        j j' (Option.some_injective _ e')
    · omega
  · omega

lemma exists_gens_mul_lt (x : FreeGroup (Fin 2)) (hx : x ≠ 1) :
    ∃ j, norm (gens j * x) < norm x := by
  obtain ⟨c, l, hc⟩ : ∃ c l, x.toWord = c :: l := by
    cases h : x.toWord with
    | nil => exact absurd (toWord_eq_nil_iff.mp h) hx
    | cons c l => exact ⟨c, l, rfl⟩
  have key : ∃ j, ((![(0, false), (0, true), (1, false), (1, true)] : Fin 4 → Fin 2 × Bool) j) = c := by
    obtain ⟨a, b⟩ := c
    fin_cases a <;> cases b <;> decide
  obtain ⟨j, hj⟩ := key
  refine ⟨j, ?_⟩
  rcases norm_gens_mul j x with ⟨h, -⟩ | ⟨-, h⟩
  · omega
  · exact absurd (by rw [hc, hj]; rfl) h

lemma gens_inj (j j' : Fin 4) (x : FreeGroup (Fin 2)) (h : gens j * x = gens j' * x) : j = j' :=
  (by decide : ∀ j j' : Fin 4, gens j = gens j' → j = j') j j' (mul_right_cancel h)

lemma gens_mul_ne (j : Fin 4) (x : FreeGroup (Fin 2)) : gens j * x ≠ x := by
  intro h
  rcases norm_gens_mul_eq j x with h' | h' <;> rw [h] at h' <;> omega

lemma gens_inv (j : Fin 4) : (gens j)⁻¹ = gens ((![1, 0, 3, 2] : Fin 4 → Fin 4) j) := by
  fin_cases j <;> simp [gens]

lemma edgeBoundary_S2_add (F : Finset (FreeGroup (Fin 2))) :
    edgeBoundary S2 F + ∑ j : Fin 4, (F.filter (fun x => gens j * x ∈ F)).card = 4 * F.card := by
  have hinj : Set.InjOn gens (Finset.univ : Finset (Fin 4)) := fun a _ b _ h =>
    (by decide : Function.Injective gens) h
  rw [edgeBoundary, S2, Finset.sum_image hinj, ← Finset.sum_add_distrib]
  rw [Finset.sum_congr rfl (fun j _ => (add_comm _ _).trans
    (Finset.card_filter_add_card_filter_not (s := F) (fun x => gens j * x ∈ F))), Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]

lemma internal_le (n : ℕ) : ∀ F : Finset (FreeGroup (Fin 2)), F.card = n + 1 →
    ∑ j : Fin 4, (F.filter (fun x => gens j * x ∈ F)).card + 2 ≤ 2 * F.card := by
  induction n with
  | zero =>
    intro F hF
    obtain ⟨x, rfl⟩ := Finset.card_eq_one.mp hF
    have : ∀ j : Fin 4, gens j ≠ 1 := by decide
    simp [Finset.filter_singleton, this]
  | succ n ih =>
    intro F hF
    have hne : F.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨x, hx, hmax⟩ := Finset.exists_max_image F FreeGroup.norm hne
    set F' := F.erase x with hF'
    have hF'c : F'.card = n + 1 := by rw [Finset.card_erase_of_mem hx]; omega
    have ih' := ih F' hF'c
    -- bound for each letter
    have step : ∀ j : Fin 4, (F.filter (fun y => gens j * y ∈ F)).card ≤
        (F'.filter (fun y => gens j * y ∈ F')).card + (if gens j * x ∈ F then 1 else 0) +
          (if (gens j)⁻¹ * x ∈ F then 1 else 0) := by
      intro j
      calc (F.filter (fun y => gens j * y ∈ F)).card
          ≤ ((F'.filter (fun y => gens j * y ∈ F')) ∪ (if gens j * x ∈ F then {x} else ∅) ∪
              (if (gens j)⁻¹ * x ∈ F then {(gens j)⁻¹ * x} else ∅)).card := by
            apply Finset.card_le_card
            intro y hy
            rw [Finset.mem_filter] at hy
            by_cases hyx : y = x
            · subst hyx; simp [hy.2]
            · by_cases hgy : gens j * y = x
              · have : y = (gens j)⁻¹ * x := by rw [← hgy]; group
                subst this; simp [hy.1]
              · simp [hF', hyx, hgy, hy.1, hy.2]
        _ ≤ _ := by
            refine (Finset.card_union_le _ _).trans ?_
            refine add_le_add ((Finset.card_union_le _ _).trans (add_le_add le_rfl ?_)) ?_
            · split_ifs <;> simp
            · split_ifs <;> simp
    have T1 : (Finset.univ.filter (fun j : Fin 4 => gens j * x ∈ F)).card ≤ 1 := by
      rw [Finset.card_le_one]
      intro a ha b hb
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
      have h1 := hmax _ ha
      have h2 := hmax _ hb
      have e1 := norm_gens_mul_eq a x
      have e2 := norm_gens_mul_eq b x
      exact gens_mul_lt_unique a b x (by omega) (by omega)
    have T2 : (Finset.univ.filter (fun j : Fin 4 => (gens j)⁻¹ * x ∈ F)).card ≤ 1 := by
      rw [Finset.card_le_one]
      intro a ha b hb
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, gens_inv] at ha hb
      have h1 := hmax _ ha
      have h2 := hmax _ hb
      have e1 := norm_gens_mul_eq ((![1, 0, 3, 2] : Fin 4 → Fin 4) a) x
      have e2 := norm_gens_mul_eq ((![1, 0, 3, 2] : Fin 4 → Fin 4) b) x
      exact (by decide : Function.Injective (![1, 0, 3, 2] : Fin 4 → Fin 4))
        (gens_mul_lt_unique _ _ x (by omega) (by omega))
    rw [Finset.card_filter] at T1 T2
    have hsum := Finset.sum_le_sum (fun j (_ : j ∈ Finset.univ) => step j)
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib] at hsum
    have : F.card = F'.card + 1 := by rw [Finset.card_erase_of_mem hx]; omega
    omega


/-- Every nonempty finite set `F` of words in `F₂` has at least `2|F| + 2` leaving edges in the
4-regular tree, so `|∂F| / |F| > 2` and `F₂` has no Folner sets. -/
theorem free_group_edgeBoundary_ge (F : Finset (FreeGroup (Fin 2))) (hF : F.Nonempty) :
    2 * F.card + 2 ≤ edgeBoundary S2 F := by
  have h1 := edgeBoundary_S2_add F
  have h2 := internal_le (F.card - 1) F (by have := hF.card_pos; omega)
  omega

/-- The number of the `4^n` walks of `n` letters from `{a, A, b, B}` that come back to `e`. -/
def returnCount (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun w : Fin n → Fin 4 => (List.ofFn (fun i => gens (w i))).prod = 1)).card

lemma ballot_step (U D P C C1 C2 A B : ℝ) (hU : 0 < U) (hD : 0 < D)
    (h1 : C1 * (U + D) = C * U) (h2 : (U + D) * C2 = C * D)
    (hA : P * (U - D) * C1 ≤ U * A) (hB : 3 * P * (U - D + 2) * C2 ≤ (U + 1) * B) :
    3 * P * (U - D + 1) * C ≤ (U + 1) * (3 * A + B) := by
  have hUD : 0 < U * (U + D) := by positivity
  have e1 := mul_le_mul_of_nonneg_left hA (by positivity : (0:ℝ) ≤ 3 * (U + 1) * (U + D))
  have e2 := mul_le_mul_of_nonneg_left hB (by positivity : (0:ℝ) ≤ U * (U + D))
  refine le_of_mul_le_mul_left ?_ hUD
  have : U * (U + D) * (3 * P * (U - D + 1) * C) =
      3 * (U + 1) * (U + D) * (P * (U - D) * C1) + U * (U + D) * (3 * P * (U - D + 2) * C2) := by
    linear_combination (-(3 * (U + 1) * P * (U - D))) * h1 - (3 * U * P * (U - D + 2)) * h2
  rw [this]
  nlinarith [e1, e2]

lemma ballot (c : ℕ → ℕ → ℝ) (h0 : 1 ≤ c 0 0)
    (hrec : ∀ n k, 3 * c n k + c n (k + 2) ≤ c (n + 1) (k + 1))
    (hz : ∀ n, c n 1 ≤ c (n + 1) 0) (hnn : ∀ n k, 0 ≤ c n k) :
    ∀ s u d : ℕ, u + d = s → d ≤ u →
      (3 : ℝ) ^ u * ((u : ℝ) - d + 1) * ((u + d).choose d : ℝ) ≤ ((u : ℝ) + 1) * c s (u - d) := by
  intro s
  induction s with
  | zero =>
    intro u d h _
    obtain ⟨rfl, rfl⟩ : u = 0 ∧ d = 0 := by omega
    simpa using h0
  | succ s ih =>
    intro u d hs hdu
    rcases Nat.eq_zero_or_pos d with rfl | hd
    · simp only [add_zero] at hs
      subst hs
      have h1 := ih s 0 (by simp) (by simp)
      have h2 := hrec s s
      have h3 := hnn s (s + 2)
      simp only [Nat.sub_zero, add_zero, Nat.choose_zero_right, Nat.cast_one, mul_one,
        CharP.cast_eq_zero, sub_zero] at h1 ⊢
      have h4 : (3 : ℝ) ^ s ≤ c s s := le_of_mul_le_mul_left (by linarith) (by positivity : (0:ℝ) < s + 1)
      push_cast
      rw [pow_succ]
      have : (3 : ℝ) ^ s * 3 ≤ c (s + 1) (s + 1) := by linarith
      nlinarith
    · obtain ⟨e, rfl⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
      rcases Nat.eq_or_lt_of_le hdu with rfl | hlt
      · -- u = d = e + 1
        have hs' : s = (e + 1) + e := by omega
        subst hs'
        have h1 := ih (e + 1) e rfl (by omega)
        have h2 := hz (e + 1 + e)
        have hc0 := Nat.add_one_mul_choose_eq (e + 1 + e) e
        rw [show e + 1 - e = 1 by omega] at h1
        rw [Nat.sub_self, show e + 1 + (e + 1) = e + 1 + e + 1 by omega]
        have hcR : ((e + 1 + e + 1 : ℕ) : ℝ) * ((e + 1 + e).choose e : ℕ) =
            ((e + 1 + e + 1).choose (e + 1) : ℕ) * ((e + 1 : ℕ) : ℝ) := by exact_mod_cast hc0
        push_cast at h1 hcR ⊢
        have hC : ((e + 1 + e + 1).choose (e + 1) : ℝ) = 2 * ((e + 1 + e).choose e : ℝ) := by
          have hpos : (0:ℝ) < e + 1 := by positivity
          apply mul_right_cancel₀ hpos.ne'
          linear_combination -hcR
        rw [hC]
        have h3 := mul_le_mul_of_nonneg_left h2 (by positivity : (0:ℝ) ≤ (e:ℝ) + 1 + 1)
        nlinarith
      · obtain ⟨k, rfl⟩ : ∃ k, u = e + 1 + k + 1 := ⟨u - e - 2, by omega⟩
        have hs' : s = e + k + 1 + (e + 1) := by omega
        have hA := ih (e + k + 1) (e + 1) (by omega) (by omega)
        have hB := ih (e + 1 + k + 1) e (by omega) (by omega)
        have hr := hrec s k
        rw [show e + k + 1 - (e + 1) = k by omega] at hA
        rw [show e + 1 + k + 1 - e = k + 2 by omega] at hB
        rw [show e + 1 + k + 1 - (e + 1) = k + 1 by omega]
        have c1 := Nat.choose_mul_succ_eq s (e + 1)
        have c2 := Nat.add_one_mul_choose_eq s e
        rw [show e + 1 + k + 1 + (e + 1) = s + 1 by omega]
        rw [show e + k + 1 + (e + 1) = s by omega] at hA
        rw [show e + 1 + k + 1 + e = s by omega] at hB
        rw [show s + 1 - (e + 1) = e + 1 + k + 1 by omega] at c1
        have c1' : (s.choose (e + 1) : ℝ) * ((e + 1 + k + 1 : ℕ) + (e + 1 : ℕ)) =
            ((s + 1).choose (e + 1) : ℝ) * (e + 1 + k + 1 : ℕ) := by
          rw [show ((e + 1 + k + 1 : ℕ) : ℝ) + ((e + 1 : ℕ) : ℝ) = ((s + 1 : ℕ) : ℝ) by
            push_cast; rw [hs']; push_cast; ring]
          exact_mod_cast c1
        have c2' : (((e + 1 + k + 1 : ℕ) : ℝ) + (e + 1 : ℕ)) * (s.choose e : ℝ) =
            ((s + 1).choose (e + 1) : ℝ) * (e + 1 : ℕ) := by
          rw [show ((e + 1 + k + 1 : ℕ) : ℝ) + ((e + 1 : ℕ) : ℝ) = ((s + 1 : ℕ) : ℝ) by
            push_cast; rw [hs']; push_cast; ring]
          exact_mod_cast c2
        have key := ballot_step (e + 1 + k + 1 : ℕ) (e + 1 : ℕ) (3 ^ (e + k + 1)) _ _ _
          (c s k) (c s (k + 2)) (by positivity) (by positivity) c1' c2'
          (by push_cast at hA ⊢; linarith) (by
            rw [show e + 1 + k + 1 = (e + k + 1) + 1 by ring] at hB
            push_cast at hB ⊢; rw [pow_succ] at hB; linarith)
        have hrr : (((e + 1 + k + 1 : ℕ) : ℝ) + 1) * (3 * c s k + c s (k + 2)) ≤
            (((e + 1 + k + 1 : ℕ) : ℝ) + 1) * c (s + 1) (k + 1) :=
          mul_le_mul_of_nonneg_left hr (by positivity)
        have : (3 : ℝ) ^ (e + 1 + k + 1) = 3 * 3 ^ (e + k + 1) := by ring
        rw [this]
        push_cast at key hrr ⊢
        linarith

lemma walk_sum_succ (n : ℕ) (f : FreeGroup (Fin 2) → ℝ) :
    ∑ w : Fin (n + 1) → Fin 4, f (List.ofFn (fun i => gens (w i))).prod =
      ∑ w : Fin n → Fin 4, ∑ j : Fin 4, f (gens j * (List.ofFn (fun i => gens (w i))).prod) := by
  rw [← (Fin.consEquiv (fun _ : Fin (n + 1) => Fin 4)).sum_comp, Fintype.sum_prod_type,
    Finset.sum_comm]
  simp [Fin.consEquiv, List.ofFn_succ]

lemma exists_j0 (x : FreeGroup (Fin 2)) :
    ∃ j0 : Fin 4, ∀ j, j ≠ j0 → norm (gens j * x) = norm x + 1 := by
  by_cases hx : x = 1
  · refine ⟨0, fun j _ => ?_⟩
    rcases norm_gens_mul_eq j x with h | h
    · subst hx; simp at h
    · exact h
  · obtain ⟨j0, hj0⟩ := exists_gens_mul_lt x hx
    refine ⟨j0, fun j hj => ?_⟩
    rcases norm_gens_mul_eq j x with h | h
    · exact absurd (gens_mul_lt_unique j j0 x (by omega) hj0) hj
    · exact h

lemma weight_sum_le (x : FreeGroup (Fin 2)) :
    ∑ j : Fin 4, (Real.sqrt 3)⁻¹ ^ norm (gens j * x) ≤
      2 * Real.sqrt 3 * (Real.sqrt 3)⁻¹ ^ norm x := by
  obtain ⟨j0, hj0⟩ := exists_j0 x
  have h3 : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)
  have hs : 0 < Real.sqrt 3 := by positivity
  have hr1 : (Real.sqrt 3)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by
    rw [show (1:ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt (by norm_num))
  have hr0 : 0 ≤ (Real.sqrt 3)⁻¹ := by positivity
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j0)]
  have hrest : ∑ j ∈ Finset.univ.erase j0, (Real.sqrt 3)⁻¹ ^ norm (gens j * x) =
      3 * ((Real.sqrt 3)⁻¹ * (Real.sqrt 3)⁻¹ ^ norm x) := by
    rw [Finset.sum_congr rfl (fun j hj => by rw [hj0 j (Finset.ne_of_mem_erase hj), pow_succ']),
      Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _)]
    simp
  have hfirst : (Real.sqrt 3)⁻¹ ^ norm (gens j0 * x) ≤ Real.sqrt 3 * (Real.sqrt 3)⁻¹ ^ norm x := by
    have hle : norm x ≤ norm (gens j0 * x) + 1 := by
      rcases norm_gens_mul_eq j0 x with h | h <;> omega
    have := pow_le_pow_of_le_one hr0 hr1 hle
    rw [pow_succ] at this
    calc (Real.sqrt 3)⁻¹ ^ norm (gens j0 * x)
        = Real.sqrt 3 * ((Real.sqrt 3)⁻¹ ^ norm (gens j0 * x) * (Real.sqrt 3)⁻¹) := by
          field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left this hs.le
  rw [hrest]
  have : 3 * ((Real.sqrt 3)⁻¹ * (Real.sqrt 3)⁻¹ ^ norm x) =
      Real.sqrt 3 * (Real.sqrt 3)⁻¹ ^ norm x := by
    field_simp
    linarith
  linarith

lemma weight_total_le (n : ℕ) :
    ∑ w : Fin n → Fin 4, (Real.sqrt 3)⁻¹ ^ norm (List.ofFn (fun i => gens (w i))).prod ≤
      (2 * Real.sqrt 3) ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [walk_sum_succ (f := fun x => (Real.sqrt 3)⁻¹ ^ norm x), pow_succ, mul_comm _ (2 * Real.sqrt 3)]
    refine (Finset.sum_le_sum fun w _ => weight_sum_le _).trans ?_
    rw [← Finset.mul_sum]
    exact mul_le_mul_of_nonneg_left ih (by positivity)

lemma returnCount_le (n : ℕ) : (returnCount (2 * n) : ℝ) ≤ 12 ^ n := by
  have h := weight_total_le (2 * n)
  have : (2 * Real.sqrt 3) ^ (2 * n) = 12 ^ n := by
    rw [pow_mul, mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
  rw [this] at h
  refine le_trans ?_ h
  rw [returnCount, Finset.card_filter, Nat.cast_sum]
  refine Finset.sum_le_sum fun w _ => ?_
  split_ifs with hw
  · simp [hw]
  · push_cast; positivity

lemma count_rec (n k : ℕ) :
    3 * (∑ w : Fin n → Fin 4,
        if norm (List.ofFn (fun i => gens (w i))).prod = k then (1 : ℝ) else 0) +
      (∑ w : Fin n → Fin 4,
        if norm (List.ofFn (fun i => gens (w i))).prod = k + 2 then (1 : ℝ) else 0) ≤
    ∑ w : Fin (n + 1) → Fin 4,
        if norm (List.ofFn (fun i => gens (w i))).prod = k + 1 then (1 : ℝ) else 0 := by
  rw [walk_sum_succ (f := fun x => if norm x = k + 1 then (1 : ℝ) else 0), Finset.mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun w _ => ?_
  set x := (List.ofFn (fun i => gens (w i))).prod
  have hnn : ∀ s : Finset (Fin 4), 0 ≤ ∑ j ∈ s, (if norm (gens j * x) = k + 1 then (1 : ℝ) else 0) :=
    fun s => Finset.sum_nonneg fun j _ => by split_ifs <;> norm_num
  by_cases h : norm x = k
  · obtain ⟨j0, hj0⟩ := exists_j0 x
    have : (3 : ℝ) ≤ ∑ j : Fin 4, (if norm (gens j * x) = k + 1 then (1 : ℝ) else 0) := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j0),
        Finset.sum_congr rfl (fun j hj => by rw [ite_eq_left (by rw [hj0 j (Finset.ne_of_mem_erase hj), h])]),
        Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _)]
      have h1 : 0 ≤ (if norm (gens j0 * x) = k + 1 then (1:ℝ) else 0) := by split_ifs <;> norm_num
      norm_num
      linarith
    rw [ite_eq_left h, ite_eq_right (by omega)]; linarith
  · by_cases h2 : norm x = k + 2
    · have hx : x ≠ 1 := by intro hx; rw [hx] at h2; simp at h2
      obtain ⟨j, hj⟩ := exists_gens_mul_lt x hx
      have hj' : norm (gens j * x) = k + 1 := by
        rcases norm_gens_mul_eq j x with e | e <;> omega
      have := Finset.single_le_sum (f := fun j => if norm (gens j * x) = k + 1 then (1 : ℝ) else 0)
        (fun j _ => by split_ifs <;> norm_num) (Finset.mem_univ j)
      simp only [hj', ite_true] at this
      rw [ite_eq_right h, ite_eq_left h2]; linarith
    · rw [ite_eq_right h, ite_eq_right h2]; simp

lemma count_rec0 (n : ℕ) :
    (∑ w : Fin n → Fin 4,
        if norm (List.ofFn (fun i => gens (w i))).prod = 1 then (1 : ℝ) else 0) ≤
    ∑ w : Fin (n + 1) → Fin 4,
        if norm (List.ofFn (fun i => gens (w i))).prod = 0 then (1 : ℝ) else 0 := by
  rw [walk_sum_succ (f := fun x => if norm x = 0 then (1 : ℝ) else 0)]
  refine Finset.sum_le_sum fun w _ => ?_
  set x := (List.ofFn (fun i => gens (w i))).prod
  by_cases h : norm x = 1
  · have hx : x ≠ 1 := by intro hx; rw [hx] at h; simp at h
    obtain ⟨j, hj⟩ := exists_gens_mul_lt x hx
    have hj' : norm (gens j * x) = 0 := by omega
    have := Finset.single_le_sum (f := fun j => if norm (gens j * x) = 0 then (1 : ℝ) else 0)
      (fun j _ => by split_ifs <;> norm_num) (Finset.mem_univ j)
    simp only [hj', ite_true] at this
    simp only [h, ite_true]; exact this
  · simp only [h, ite_false]
    exact Finset.sum_nonneg fun j _ => by split_ifs <;> norm_num

lemma returnCount_ge (n : ℕ) :
    (12 : ℝ) ^ n ≤ (2 * n + 1) * (n + 1) * (returnCount (2 * n) : ℝ) := by
  set c : ℕ → ℕ → ℝ := fun n k => ∑ w : Fin n → Fin 4,
    if norm (List.ofFn (fun i => gens (w i))).prod = k then (1 : ℝ) else 0 with hc
  have h0 : 1 ≤ c 0 0 := by simp [hc]
  have hb := ballot c h0 (fun n k => count_rec n k) (fun n => count_rec0 n)
    (fun n k => Finset.sum_nonneg fun w _ => by split_ifs <;> norm_num) (n + n) n n rfl le_rfl
  have hrc : (returnCount (2 * n) : ℝ) = c (2 * n) 0 := by
    simp only [hc, returnCount, Finset.card_filter, Nat.cast_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    simp only [FreeGroup.norm_eq_zero]
    push_cast; rfl
  rw [Nat.sub_self, ← two_mul] at hb
  rw [hrc]
  have hcb := Nat.four_pow_le_two_mul_add_one_mul_centralBinom n
  rw [Nat.centralBinom_eq_two_mul_choose] at hcb
  have hcb' : (4 : ℝ) ^ n ≤ (2 * n + 1) * ((2 * n).choose n : ℝ) := by exact_mod_cast hcb
  have : (12 : ℝ) ^ n = 3 ^ n * 4 ^ n := by rw [← mul_pow]; norm_num
  rw [this]
  simp only [sub_self, zero_add, mul_one] at hb
  calc (3 : ℝ) ^ n * 4 ^ n ≤ 3 ^ n * ((2 * n + 1) * ((2 * n).choose n : ℝ)) :=
        mul_le_mul_of_nonneg_left hcb' (by positivity)
    _ = (2 * n + 1) * (3 ^ n * ((2 * n).choose n : ℝ)) := by ring
    _ ≤ (2 * n + 1) * ((n + 1) * c (2 * n) 0) := mul_le_mul_of_nonneg_left hb (by positivity)
    _ = _ := by ring

lemma sqrt3_div_two : Real.sqrt 3 / 2 = (3 / 4 : ℝ) ^ (1 / 2 : ℝ) := by
  rw [← Real.sqrt_eq_rpow, Real.sqrt_div (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num)]

lemma pow_rpow_inv_two_mul (x : ℝ) (hx : 0 ≤ x) (n : ℕ) (hn : n ≠ 0) (m : ℕ) :
    (x ^ m) ^ (1 / (2 * n : ℝ)) = x ^ ((m : ℝ) / (2 * n)) := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hx]
  congr 1
  field_simp

/-- Kesten's value for `F₂`: the simple random walk's chance `p_{2n}` of being home after `2n`
steps has `p_{2n}^{1/(2n)} → √3 / 2`, below 1. -/
theorem free_group_return_rate :
    Tendsto (fun n : ℕ => ((returnCount (2 * n) : ℝ) / 4 ^ (2 * n)) ^ (1 / (2 * n : ℝ)))
      atTop (𝓝 (Real.sqrt 3 / 2)) := by
  have hL : Tendsto (fun n : ℕ => (Real.sqrt 3 / 2) /
      (2 * n + 1 : ℝ) ^ (2 / (1 * (2 * n + 1 : ℝ) + -1))) atTop (𝓝 (Real.sqrt 3 / 2)) := by
    have h1 := (tendsto_rpow_div_mul_add 2 1 (-1) (by norm_num)).comp
      ((tendsto_natCast_atTop_atTop.const_mul_atTop (by norm_num : (0:ℝ) < 2)).atTop_add
        (tendsto_const_nhds (x := (1 : ℝ))))
    have h2 := (tendsto_const_nhds (x := Real.sqrt 3 / 2)).div h1 one_ne_zero
    rw [div_one] at h2
    exact h2
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hL tendsto_const_nhds ?_ ?_
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have hn0 : n ≠ 0 := by omega
    have hge := returnCount_ge n
    have hrc0 : (0 : ℝ) ≤ returnCount (2 * n) := by positivity
    have h16 : (4 : ℝ) ^ (2 * n) = 16 ^ n := by rw [pow_mul]; norm_num
    have hlow : (3 / 4 : ℝ) ^ n / (2 * n + 1) ^ 2 ≤ (returnCount (2 * n) : ℝ) / 4 ^ (2 * n) := by
      rw [div_le_div_iff₀ (by positivity) (by positivity), h16, ← mul_pow]
      norm_num
      have : ((n : ℝ) + 1) ≤ 2 * n + 1 := by linarith
      nlinarith [mul_le_mul_of_nonneg_right this hrc0]
    calc Real.sqrt 3 / 2 / (2 * n + 1 : ℝ) ^ (2 / (1 * (2 * n + 1 : ℝ) + -1))
        = ((3 / 4 : ℝ) ^ n / (2 * n + 1) ^ 2) ^ (1 / (2 * n : ℝ)) := by
          rw [Real.div_rpow (by positivity) (by positivity),
            pow_rpow_inv_two_mul _ (by norm_num) n hn0, pow_rpow_inv_two_mul _ (by positivity) n hn0,
            sqrt3_div_two]
          congr 2
          · field_simp
          · push_cast; field_simp; ring
      _ ≤ _ := Real.rpow_le_rpow (by positivity) hlow (by positivity)
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have hn0 : n ≠ 0 := by omega
    have hle := returnCount_le n
    have h16 : (4 : ℝ) ^ (2 * n) = 16 ^ n := by rw [pow_mul]; norm_num
    have hup : (returnCount (2 * n) : ℝ) / 4 ^ (2 * n) ≤ (3 / 4 : ℝ) ^ n := by
      rw [div_le_iff₀ (by positivity), h16, ← mul_pow]
      norm_num
      exact hle
    calc ((returnCount (2 * n) : ℝ) / 4 ^ (2 * n)) ^ (1 / (2 * n : ℝ))
        ≤ ((3 / 4 : ℝ) ^ n) ^ (1 / (2 * n : ℝ)) := Real.rpow_le_rpow (by positivity) hup (by positivity)
      _ = Real.sqrt 3 / 2 := by
          rw [pow_rpow_inv_two_mul _ (by norm_num) n hn0, sqrt3_div_two]
          congr 1
          field_simp

-- F₂: the walk is home after 2 steps in 4 of 16 ways and after 4 steps in 28 of 256 ways.
example : returnCount 2 = 4 := by decide
example : returnCount 4 = 28 := by decide
example : (returnCount 4 : ℚ) / 4 ^ 4 = 7 / 64 := by
  rw [show returnCount 4 = 28 by decide]; norm_num

-- F₂: the radius-1 ball {e, a, A, b, B} has 12 = 2 * 5 + 2 leaving edges.
example : edgeBoundary S2 {1, of 0, (of 0)⁻¹, of 1, (of 1)⁻¹} = 12 := by decide

-- F₂: the segment e, a, ..., a^9 meets the bound: 10 words, 22 leaving edges.
example : edgeBoundary S2 ((Finset.range 10).image (fun k => (of (0 : Fin 2)) ^ k)) = 22 := by
  decide

/-- The box `[-n, n]^2` in `ℤ²`, written multiplicatively. -/
def box (n : ℤ) : Finset (Multiplicative (ℤ × ℤ)) :=
  ((Finset.Icc (-n) n) ×ˢ (Finset.Icc (-n) n)).map Multiplicative.ofAdd.toEmbedding

/-- The four unit steps of `ℤ²`. -/
def steps : Finset (Multiplicative (ℤ × ℤ)) :=
  {Multiplicative.ofAdd (1, 0), Multiplicative.ofAdd (-1, 0),
   Multiplicative.ofAdd (0, 1), Multiplicative.ofAdd (0, -1)}

-- ℤ²: the box n = 10 has 21 * 21 = 441 points and 4 * 21 = 84 leaving edges.
set_option maxRecDepth 100000 in
example : (box 10).card = 441 ∧ edgeBoundary steps (box 10) = 84 := by decide +kernel

#print axioms isBoundedFun_of
#print axioms isBoundedFun_bound
#print axioms isBoundedFun_add
#print axioms mean_sum
#print axioms mean_mono
#print axioms no_mean_of_doubling
#print axioms expansion
#print axioms folner_of_mean
#print axioms moved_mul_le
#print axioms moved_le_of_closure
#print axioms abs_sum_le_card_mul
#print axioms abs_sum_shift_sub_le
#print axioms mean_of_folner
#print axioms norm_mk_mul
#print axioms gens_mk
#print axioms norm_gens_mul
#print axioms norm_gens_mul_eq
#print axioms gens_mul_lt_unique
#print axioms exists_gens_mul_lt
#print axioms gens_inj
#print axioms gens_mul_ne
#print axioms gens_inv
#print axioms edgeBoundary_S2_add
#print axioms internal_le
#print axioms ballot_step
#print axioms ballot
#print axioms walk_sum_succ
#print axioms exists_j0
#print axioms weight_sum_le
#print axioms weight_total_le
#print axioms returnCount_le
#print axioms count_rec
#print axioms count_rec0
#print axioms returnCount_ge
#print axioms sqrt3_div_two
#print axioms pow_rpow_inv_two_mul
#print axioms amenable_iff_folner
#print axioms free_group_edgeBoundary_ge
#print axioms free_group_return_rate
