-- Cayley graphs and quasi-isometry: a group acting by isometries, properly and cocompactly, on a proper geodesic space is finitely generated and quasi-isometric to that space, and changing finite generators changes word length by at most a fixed factor.
import Mathlib.Geometry.Group.WordMetric
import Mathlib.Topology.MetricSpace.IsometricSMul
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Algebra.Group.Pointwise.Set.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.Tactic.FinCases

open Pointwise

/-- A metric space is geodesic when any two points `x`, `y` are joined by a path whose length is
their distance: a copy of the segment `[0, d(x, y)]` that keeps every distance. -/
def IsGeodesicSpace (X : Type*) [MetricSpace X] : Prop :=
  ∀ x y : X, ∃ γ : ℝ → X, γ 0 = x ∧ γ (dist x y) = y ∧
    ∀ s ∈ Set.Icc 0 (dist x y), ∀ t ∈ Set.Icc 0 (dist x y), dist (γ s) (γ t) = |s - t|

/-- A map `f` between spaces with distances `dα` and `dβ` is a quasi-isometry when for some
`λ ≥ 1` and `C ≥ 0` it changes every distance by at most the factor `λ`, up to the error `C`,
and every point of the target lies within `C` of the image. -/
def IsQuasiIsometry {α β : Type*} (dα : α → α → ℝ) (dβ : β → β → ℝ) (f : α → β) : Prop :=
  ∃ lam : ℝ, 1 ≤ lam ∧ ∃ C : ℝ, 0 ≤ C ∧
    (∀ a a' : α, dα a a' / lam - C ≤ dβ (f a) (f a') ∧ dβ (f a) (f a') ≤ lam * dα a a' + C) ∧
    ∀ b : β, ∃ a : α, dβ b (f a) ≤ C

/-- A lower bound on word length: any `f` that is `0` at `1` and grows by at most one per letter. -/
lemma Group.Generators.le_wordLength_of {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (f : G → ℕ) (h1 : f 1 = 0)
    (hstep : ∀ (i : ι) (b : Bool) (p : G), f (cond b (P.val i) (P.val i)⁻¹ * p) ≤ f p + 1)
    (g : G) : f g ≤ P.wordLength g := by
  obtain ⟨l, hl, rfl⟩ := P.exists_isGeodesic g
  rw [hl.eq]
  clear hl
  induction l with
  | nil => simp [h1]
  | cons a l ih =>
    obtain ⟨i, b⟩ := a
    rw [Group.Generators.wordProd_cons]
    simpa using (hstep i b _).trans (Nat.add_le_add_right ih 1)

lemma Group.Generators.wordLength_val_le {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (i : ι) : P.wordLength (P.val i) ≤ 1 :=
  (P.wordLength_le_iff _).2 ⟨[(i, true)], by simp, by simp⟩

lemma Group.Generators.wordLength_pow_le {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (a : G) (m : ℕ) : P.wordLength (a ^ m) ≤ m * P.wordLength a := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ, Nat.succ_mul]
    exact (P.wordLength_mul_le _ _).trans (Nat.add_le_add_right ih _)

lemma Group.Generators.wordLength_zpow_le {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (a : G) (n : ℤ) : P.wordLength (a ^ n) ≤ n.natAbs * P.wordLength a := by
  cases n with
  | ofNat m => simpa using P.wordLength_pow_le a m
  | negSucc m =>
    rw [zpow_negSucc, Group.Generators.wordLength_inv]
    exact P.wordLength_pow_le a (m + 1)

lemma Group.Generators.wordLength_val_zpow_le {G ι : Type*} [Group G]
    (P : Group.Generators G ι) (i : ι) (n : ℤ) : P.wordLength (P.val i ^ n) ≤ n.natAbs :=
  (P.wordLength_zpow_le _ n).trans
    (by simpa using Nat.mul_le_mul_left n.natAbs (P.wordLength_val_le i))

/-- An upper bound on distance moved: each letter moves `x₀` by at most `M`. -/
lemma Group.Generators.dist_smul_le {G ι X : Type*} [Group G] [MetricSpace X] [MulAction G X]
    [IsIsometricSMul G X] (P : Group.Generators G ι) (x₀ : X) (M : ℝ)
    (hM : ∀ i, dist x₀ (P.val i • x₀) ≤ M) (g : G) :
    dist x₀ (g • x₀) ≤ M * P.wordLength g := by
  obtain ⟨l, hl, rfl⟩ := P.exists_isGeodesic g
  rw [hl.eq]
  clear hl
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨i, b⟩ := a
    rw [Group.Generators.wordProd_cons, mul_smul]
    have hc : dist x₀ (cond b (P.val i) (P.val i)⁻¹ • x₀) ≤ M := by
      cases b
      · simp only [Bool.cond_false]
        calc dist x₀ ((P.val i)⁻¹ • x₀) = dist (P.val i • x₀) x₀ := by
              rw [← dist_smul (P.val i), smul_inv_smul]
          _ ≤ M := by rw [dist_comm]; exact hM i
      · simpa using hM i
    calc dist x₀ (cond b (P.val i) (P.val i)⁻¹ • P.wordProd l • x₀)
        ≤ dist x₀ (cond b (P.val i) (P.val i)⁻¹ • x₀)
          + dist (cond b (P.val i) (P.val i)⁻¹ • x₀)
            (cond b (P.val i) (P.val i)⁻¹ • P.wordProd l • x₀) := dist_triangle _ _ _
      _ = dist x₀ (cond b (P.val i) (P.val i)⁻¹ • x₀) + dist x₀ (P.wordProd l • x₀) := by
          rw [dist_smul]
      _ ≤ M + M * (l.length : ℝ) := add_le_add hc ih
      _ = M * (((i, b) :: l).length : ℕ) := by rw [List.length_cons]; push_cast; ring

/-- The chain step of Svarc-Milnor: in a geodesic space covered by `D`-balls round the orbit,
an orbit point `h x₀` near a point `y` at distance at most `k` from `x₀` is a product of at most
`k + 1` elements that move `x₀` by at most `2D + 1`. -/
lemma svarc_chain {G X : Type*} [Group G] [MetricSpace X] (hX : IsGeodesicSpace X)
    [MulAction G X] [IsIsometricSMul G X] (x₀ : X) (D : ℝ)
    (hcover : ∀ x : X, ∃ g : G, dist x (g • x₀) ≤ D) (k : ℕ) :
    ∀ y : X, dist x₀ y ≤ k → ∀ h : G, dist y (h • x₀) ≤ D →
      ∃ l : List G, (∀ s ∈ l, dist x₀ (s • x₀) ≤ 2 * D + 1) ∧ l.prod = h ∧ l.length ≤ k + 1 := by
  have hD : 0 ≤ D := by
    obtain ⟨g, hg⟩ := hcover x₀
    exact (dist_nonneg).trans hg
  induction k with
  | zero =>
    intro y hy h hh
    refine ⟨[h], ?_, by simp, by simp⟩
    intro s hs
    rw [List.mem_singleton] at hs
    subst hs
    have := dist_triangle x₀ y (s • x₀)
    push_cast at hy
    linarith
  | succ k ih =>
    intro y hy h hh
    obtain ⟨γ, hγ0, hγL, hγ⟩ := hX x₀ y
    by_cases hyk : dist x₀ y ≤ k
    · obtain ⟨l, hl, hprod, hlen⟩ := ih y hyk h hh
      exact ⟨l, hl, hprod, by omega⟩
    push Not at hyk
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have hkmem : (k : ℝ) ∈ Set.Icc 0 (dist x₀ y) := ⟨hk0, hyk.le⟩
    have h0mem : (0 : ℝ) ∈ Set.Icc 0 (dist x₀ y) := ⟨le_rfl, dist_nonneg⟩
    have hLmem : dist x₀ y ∈ Set.Icc 0 (dist x₀ y) := ⟨dist_nonneg, le_rfl⟩
    set z := γ k with hz
    have hxz : dist x₀ z = k := by
      rw [← hγ0, hγ 0 h0mem k hkmem]; simp [abs_of_nonneg hk0]
    have hzy : dist z y ≤ 1 := by
      have := hγ k hkmem (dist x₀ y) hLmem
      rw [hγL] at this
      rw [this, abs_sub_comm, abs_of_nonneg (by linarith)]
      push_cast at hy
      linarith
    obtain ⟨h', hh'⟩ := hcover z
    obtain ⟨l, hl, hprod, hlen⟩ := ih z hxz.le h' hh'
    refine ⟨l ++ [h'⁻¹ * h], ?_, by simp [hprod], by simp; omega⟩
    intro s hs
    rw [List.mem_append, List.mem_singleton] at hs
    rcases hs with hs | rfl
    · exact hl s hs
    · rw [← dist_smul h', smul_smul, mul_inv_cancel_left]
      have h1 := dist_triangle (h' • x₀) z y
      have h2 := dist_triangle (h' • x₀) y (h • x₀)
      rw [dist_comm] at hh'
      linarith

/-- Word length of a product of generator values: a product of `l.length` elements, each of
word length at most `1`, has word length at most `l.length`. -/
lemma Group.Generators.wordLength_prod_le {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (l : List G) (hl : ∀ s ∈ l, P.wordLength s ≤ 1) : P.wordLength l.prod ≤ l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.prod_cons, List.length_cons]
    have ha := hl a (by simp)
    have := ih (fun s hs => hl s (by simp [hs]))
    exact (P.wordLength_mul_le _ _).trans (by omega)

/-- The Svarc-Milnor lemma. Let a group `G` act by isometries on a proper geodesic space `X`.
If the action is proper (for every compact set `K`, only finitely many `g` make `g K` meet `K`)
and cocompact (closed balls of radius `D` round the orbit points `g x₀` cover `X`), then `G` is
finitely generated, and for a finite generating set the orbit map `g ↦ g x₀` is a
quasi-isometry from `G` with its word metric `d(g, h) = |g⁻¹ h|` to `X`. -/
theorem svarc_milnor {G X : Type*} [Group G] [MetricSpace X] [ProperSpace X]
    (hX : IsGeodesicSpace X) [MulAction G X] [IsIsometricSMul G X]
    (hproper : ∀ K : Set X, IsCompact K → {g : G | ((g • K) ∩ K).Nonempty}.Finite)
    (x₀ : X) (D : ℝ) (hcover : ∀ x : X, ∃ g : G, dist x (g • x₀) ≤ D) :
    Group.FG G ∧ ∃ (n : ℕ) (P : Group.Generators G (Fin n)),
      IsQuasiIsometry (fun g h : G => (P.wordLength (g⁻¹ * h) : ℝ)) dist (fun g : G => g • x₀) := by
  have hD : 0 ≤ D := by
    obtain ⟨g, hg⟩ := hcover x₀
    exact dist_nonneg.trans hg
  let S : Set G := {s | dist x₀ (s • x₀) ≤ 2 * D + 1}
  have hSfin : S.Finite := by
    refine (hproper (Metric.closedBall x₀ (2 * D + 1)) (isCompact_closedBall _ _)).subset ?_
    intro s hs
    refine ⟨s • x₀, Set.smul_mem_smul_set (Metric.mem_closedBall_self (by linarith)), ?_⟩
    rw [Metric.mem_closedBall, dist_comm]
    exact hs
  have hchain : ∀ g : G, ∃ l : List G, (∀ s ∈ l, s ∈ S) ∧ l.prod = g ∧
      (l.length : ℝ) ≤ dist x₀ (g • x₀) + 2 := by
    intro g
    obtain ⟨l, hl, hprod, hlen⟩ := svarc_chain hX x₀ D hcover ⌈dist x₀ (g • x₀)⌉₊ (g • x₀)
      (Nat.le_ceil _) g (by simp [hD])
    refine ⟨l, hl, hprod, ?_⟩
    have h1 : (l.length : ℝ) ≤ (⌈dist x₀ (g • x₀)⌉₊ : ℝ) + 1 := by exact_mod_cast hlen
    have h2 := Nat.ceil_lt_add_one (dist_nonneg (x := x₀) (y := g • x₀))
    linarith
  have hcl : Subgroup.closure S = ⊤ := by
    rw [eq_top_iff]
    intro g _
    obtain ⟨l, hl, rfl, -⟩ := hchain g
    exact list_prod_mem (fun s hs => Subgroup.subset_closure (hl s hs))
  let _ : Fintype S := hSfin.fintype
  let P := (Group.Generators.ofSet hcl).reindex (Fintype.equivFin S).symm.surjective
  have hPval : ∀ i, dist x₀ (P.val i • x₀) ≤ 2 * D + 1 :=
    fun i => ((Fintype.equivFin S).symm i).2
  have hPS : ∀ s ∈ S, P.wordLength s ≤ 1 := by
    intro s hs
    have : P.val (Fintype.equivFin S ⟨s, hs⟩) = s := by simp [P]
    rw [← this]
    exact P.wordLength_val_le _
  refine ⟨P.fg, Fintype.card S, P, 2 * D + 1, by linarith, D + 2, by linarith, ?_, ?_⟩
  · intro a b
    have e : dist (a • x₀) (b • x₀) = dist x₀ ((a⁻¹ * b) • x₀) := by
      rw [← dist_smul a⁻¹, inv_smul_smul, smul_smul]
    simp only [e]
    constructor
    · obtain ⟨l, hl, hprod, hlen⟩ := hchain (a⁻¹ * b)
      have h1 : (P.wordLength (a⁻¹ * b) : ℝ) ≤ l.length := by
        rw [← hprod]
        exact_mod_cast P.wordLength_prod_le l (fun s hs => hPS s (hl s hs))
      have hw : (0 : ℝ) ≤ P.wordLength (a⁻¹ * b) := Nat.cast_nonneg _
      have : (P.wordLength (a⁻¹ * b) : ℝ) / (2 * D + 1) ≤ P.wordLength (a⁻¹ * b) :=
        div_le_self hw (by linarith)
      linarith
    · have := P.dist_smul_le x₀ (2 * D + 1) hPval (a⁻¹ * b)
      linarith
  · intro x
    obtain ⟨g, hg⟩ := hcover x
    exact ⟨g, by linarith⟩

/-- Changing generators changes word length by a bounded factor: for finite generating sets
`S₁` and `S₂`, with `λ` the longest spelling of a member of `S₂` in letters of `S₁`,
every `g` has `|g|_{S₁} ≤ λ |g|_{S₂}`. -/
theorem wordLength_le_mul_of_change_generators {G ι₁ ι₂ : Type*} [Group G] [Finite ι₁]
    [Fintype ι₂] (P₁ : Group.Generators G ι₁) (P₂ : Group.Generators G ι₂) (g : G) :
    P₁.wordLength g ≤ (Finset.univ.sup fun i => P₁.wordLength (P₂.val i)) * P₂.wordLength g := by
  set M := Finset.univ.sup fun i => P₁.wordLength (P₂.val i) with hM
  obtain ⟨l, hl, rfl⟩ := P₂.exists_isGeodesic g
  rw [hl.eq]
  clear hl
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨i, b⟩ := a
    rw [Group.Generators.wordProd_cons, List.length_cons, Nat.mul_succ]
    have hi : P₁.wordLength (P₂.val i) ≤ M :=
      Finset.le_sup (f := fun i => P₁.wordLength (P₂.val i)) (Finset.mem_univ i)
    have hc : P₁.wordLength (cond b (P₂.val i) (P₂.val i)⁻¹) ≤ M := by
      cases b <;> simpa using hi
    exact (P₁.wordLength_mul_le _ _).trans (by omega)

/-- `ℤ²` (written multiplicatively) with the generators `(1, 0)` and `(0, 1)`. -/
def zzS₁ : Group.Generators (Multiplicative (ℤ × ℤ)) (Fin 2) where
  val := ![Multiplicative.ofAdd (1, 0), Multiplicative.ofAdd (0, 1)]
  closure_eq_top := by
    rw [eq_top_iff]
    intro g _
    have hg : g = Multiplicative.ofAdd ((1 : ℤ), (0 : ℤ)) ^ (Multiplicative.toAdd g).1 *
        Multiplicative.ofAdd ((0 : ℤ), (1 : ℤ)) ^ (Multiplicative.toAdd g).2 := by
      apply Multiplicative.toAdd.injective
      ext <;> simp
    rw [hg]
    exact Subgroup.mul_mem _
      (Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 0)) _)
      (Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 1)) _)

/-- `ℤ²` (written multiplicatively) with the generators `(1, 0)` and `(1, 1)`. -/
def zzS₂ : Group.Generators (Multiplicative (ℤ × ℤ)) (Fin 2) where
  val := ![Multiplicative.ofAdd (1, 0), Multiplicative.ofAdd (1, 1)]
  closure_eq_top := by
    rw [eq_top_iff]
    intro g _
    have hg : g = Multiplicative.ofAdd ((1 : ℤ), (0 : ℤ)) ^
          ((Multiplicative.toAdd g).1 - (Multiplicative.toAdd g).2) *
        Multiplicative.ofAdd ((1 : ℤ), (1 : ℤ)) ^ (Multiplicative.toAdd g).2 := by
      apply Multiplicative.toAdd.injective
      ext <;> simp
    rw [hg]
    exact Subgroup.mul_mem _
      (Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 0)) _)
      (Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 1)) _)

/-- `ℤ` (written multiplicatively) with the Svarc-Milnor generators of the line: the moves
`1` and `2` (with their undos `-1` and `-2`). -/
def zLine : Group.Generators (Multiplicative ℤ) (Fin 2) where
  val := ![Multiplicative.ofAdd 1, Multiplicative.ofAdd 2]
  closure_eq_top := by
    rw [eq_top_iff]
    intro g _
    have hg : g = Multiplicative.ofAdd (1 : ℤ) ^ Multiplicative.toAdd g := by
      apply Multiplicative.toAdd.injective
      simp
    rw [hg]
    exact Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 0)) _

/-- Word length in `ℤ²`: `(x, y)` has length `|x| + |y|` for the generators `(1, 0)`, `(0, 1)`,
and `|x - y| + |y|` for the generators `(1, 0)`, `(1, 1)`. -/
theorem zz_wordLength (x y : ℤ) :
    zzS₁.wordLength (Multiplicative.ofAdd (x, y)) = x.natAbs + y.natAbs ∧
      zzS₂.wordLength (Multiplicative.ofAdd (x, y)) = (x - y).natAbs + y.natAbs := by
  have e1 : Multiplicative.ofAdd (x, y) = zzS₁.val 0 ^ x * zzS₁.val 1 ^ y := by
    apply Multiplicative.toAdd.injective
    ext <;> simp [zzS₁]
  have e2 : Multiplicative.ofAdd (x, y) = zzS₂.val 0 ^ (x - y) * zzS₂.val 1 ^ y := by
    apply Multiplicative.toAdd.injective
    ext <;> simp [zzS₂]
  constructor
  · apply le_antisymm
    · rw [e1]
      have := zzS₁.wordLength_mul_le (zzS₁.val 0 ^ x) (zzS₁.val 1 ^ y)
      have := zzS₁.wordLength_val_zpow_le 0 x
      have := zzS₁.wordLength_val_zpow_le 1 y
      omega
    · have := zzS₁.le_wordLength_of
        (fun p => (Multiplicative.toAdd p).1.natAbs + (Multiplicative.toAdd p).2.natAbs)
        (by simp) (by intro i b p; fin_cases i <;> cases b <;> simp [zzS₁] <;> omega)
        (Multiplicative.ofAdd (x, y))
      simpa using this
  · apply le_antisymm
    · rw [e2]
      have := zzS₂.wordLength_mul_le (zzS₂.val 0 ^ (x - y)) (zzS₂.val 1 ^ y)
      have := zzS₂.wordLength_val_zpow_le 0 (x - y)
      have := zzS₂.wordLength_val_zpow_le 1 y
      omega
    · have := zzS₂.le_wordLength_of
        (fun p => ((Multiplicative.toAdd p).1 - (Multiplicative.toAdd p).2).natAbs +
          (Multiplicative.toAdd p).2.natAbs)
        (by simp) (by intro i b p; fin_cases i <;> cases b <;> simp [zzS₂] <;> omega)
        (Multiplicative.ofAdd (x, y))
      simpa using this

-- (3, 2) has word length 5 for (1, 0), (0, 1).
example : zzS₁.wordLength (Multiplicative.ofAdd ((3 : ℤ), (2 : ℤ))) = 5 := by
  rw [(zz_wordLength 3 2).1]
  rfl
-- (3, 2) has word length 3 for (1, 0), (1, 1).
example : zzS₂.wordLength (Multiplicative.ofAdd ((3 : ℤ), (2 : ℤ))) = 3 := by
  rw [(zz_wordLength 3 2).2]
  rfl
-- The stretch factor is 2 both ways.
example : (Finset.univ.sup fun i => zzS₁.wordLength (zzS₂.val i)) = 2 := by
  have h0 : zzS₁.wordLength (zzS₂.val 0) = 1 := by
    rw [show zzS₂.val 0 = Multiplicative.ofAdd ((1 : ℤ), (0 : ℤ)) from rfl, (zz_wordLength 1 0).1]
    rfl
  have h1 : zzS₁.wordLength (zzS₂.val 1) = 2 := by
    rw [show zzS₂.val 1 = Multiplicative.ofAdd ((1 : ℤ), (1 : ℤ)) from rfl, (zz_wordLength 1 1).1]
    rfl
  apply le_antisymm
  · apply Finset.sup_le
    intro i _
    fin_cases i
    · simp [h0]
    · simp [h1]
  · exact h1.ge.trans <|
      Finset.le_sup (f := fun i => zzS₁.wordLength (zzS₂.val i)) (Finset.mem_univ 1)
example : (Finset.univ.sup fun i => zzS₂.wordLength (zzS₁.val i)) = 2 := by
  have h0 : zzS₂.wordLength (zzS₁.val 0) = 1 := by
    rw [show zzS₁.val 0 = Multiplicative.ofAdd ((1 : ℤ), (0 : ℤ)) from rfl, (zz_wordLength 1 0).2]
    rfl
  have h1 : zzS₂.wordLength (zzS₁.val 1) = 2 := by
    rw [show zzS₁.val 1 = Multiplicative.ofAdd ((0 : ℤ), (1 : ℤ)) from rfl, (zz_wordLength 0 1).2]
    rfl
  apply le_antisymm
  · apply Finset.sup_le
    intro i _
    fin_cases i
    · simp [h0]
    · simp [h1]
  · exact h1.ge.trans <|
      Finset.le_sup (f := fun i => zzS₂.wordLength (zzS₁.val i)) (Finset.mem_univ 1)
-- The bound holds at (3, 2): 5 ≤ 2 × 3 and 3 ≤ 2 × 5.
example : (5 : ℕ) ≤ 2 * 3 ∧ (3 : ℕ) ≤ 2 * 5 := by decide
-- ℤ on the line with S = {-2, -1, 1, 2}: the element 7 has word length 4.
example : zLine.wordLength (Multiplicative.ofAdd (7 : ℤ)) = 4 := by
  apply le_antisymm
  · have e : Multiplicative.ofAdd (7 : ℤ) = zLine.val 1 ^ (3 : ℤ) * zLine.val 0 ^ (1 : ℤ) := by
      apply Multiplicative.toAdd.injective
      simp [zLine]
    rw [e]
    have := zLine.wordLength_mul_le (zLine.val 1 ^ (3 : ℤ)) (zLine.val 0 ^ (1 : ℤ))
    have := zLine.wordLength_val_zpow_le 1 3
    have := zLine.wordLength_val_zpow_le 0 1
    simp only [Int.reduceAbs] at *
    omega
  · have := zLine.le_wordLength_of (fun p => ((Multiplicative.toAdd p).natAbs + 1) / 2)
      (by simp) (by intro i b p; fin_cases i <;> cases b <;> simp [zLine] <;> omega)
      (Multiplicative.ofAdd (7 : ℤ))
    simpa using this

#print axioms Group.Generators.le_wordLength_of
#print axioms Group.Generators.wordLength_val_le
#print axioms Group.Generators.wordLength_pow_le
#print axioms Group.Generators.wordLength_zpow_le
#print axioms Group.Generators.wordLength_val_zpow_le
#print axioms Group.Generators.dist_smul_le
#print axioms svarc_chain
#print axioms Group.Generators.wordLength_prod_le
#print axioms svarc_milnor
#print axioms wordLength_le_mul_of_change_generators
#print axioms zz_wordLength
