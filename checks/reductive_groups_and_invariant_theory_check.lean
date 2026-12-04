-- Reductive groups and invariant theory: when every representation inside the polynomial ring of a representation splits, the invariant ring is finitely generated and disjoint closed invariant sets are separated by an invariant; the invariants of the unit change t.(x, y) = (tx, y/t) are the polynomials in xy.
import Mathlib.Algebra.Algebra.Subalgebra.Operations
import Mathlib.RingTheory.Adjoin.FG
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.Nullstellensatz
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Mul

open MvPolynomial


section RGGeneric

variable {k V G : Type*} [Field k] [AddCommGroup V] [Module k V] [Group G]
  [DistribMulAction G V] [SMulCommClass G k V]

variable (G) in
/-- A subspace that every `g` keeps. -/
def RGStab (W : Submodule k V) : Prop := ∀ g : G, ∀ f ∈ W, g • f ∈ W

variable (G) in
/-- Every kept subspace of `M` has a kept complement inside `M`. -/
def RGCR (M : Submodule k V) : Prop :=
  ∀ U ≤ M, RGStab G U → ∃ C ≤ M, RGStab G C ∧ U ⊓ C = ⊥ ∧ U ⊔ C = M

variable (G) in
/-- The span of the differences `g • x - x` with `x ∈ M`. -/
def RGNsp (M : Submodule k V) : Submodule k V :=
  Submodule.span k {y | ∃ g : G, ∃ x ∈ M, y = g • x - x}

omit [SMulCommClass G k V] in
lemma rg_stab_sup {A B : Submodule k V} (hA : RGStab G A) (hB : RGStab G B) : RGStab G (A ⊔ B) := by
  intro g f hf
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hf
  rw [smul_add]; exact Submodule.add_mem_sup (hA g a ha) (hB g b hb)

omit [SMulCommClass G k V] in
lemma rg_stab_inf {A B : Submodule k V} (hA : RGStab G A) (hB : RGStab G B) : RGStab G (A ⊓ B) :=
  fun g f hf => ⟨hA g f hf.1, hB g f hf.2⟩

omit [SMulCommClass G k V] in
lemma rg_cr_bot : RGCR G (⊥ : Submodule k V) := by
  intro U hU _
  refine ⟨⊥, le_rfl, fun g f hf => ?_, inf_bot_eq U, ?_⟩
  · rw [Submodule.mem_bot] at hf ⊢; rw [hf, smul_zero]
  · rw [sup_bot_eq]; exact le_antisymm hU bot_le

omit [SMulCommClass G k V] in
lemma rg_cr_sup {m1 m2 : Submodule k V} (h1 : RGStab G m1) (h2 : RGStab G m2) (c1 : RGCR G m1)
    (c2 : RGCR G m2) : RGCR G (m1 ⊔ m2) := by
  intro u hu hus
  obtain ⟨C2, hC2le, hC2s, hpC2, hpC2'⟩ :=
    c2 ((u ⊔ m1) ⊓ m2) inf_le_right (rg_stab_inf (rg_stab_sup hus h1) h2)
  obtain ⟨C1, hC1le, hC1s, hqC1, hqC1'⟩ := c1 (u ⊓ m1) inf_le_right (rg_stab_inf hus h1)
  refine ⟨C1 ⊔ C2, sup_le_sup hC1le hC2le, rg_stab_sup hC1s hC2s, ?_, ?_⟩
  · rw [eq_bot_iff]
    intro x hx
    obtain ⟨hxu, hxc⟩ := hx
    obtain ⟨y1, hy1, y2, hy2, rfl⟩ := Submodule.mem_sup.1 hxc
    have hy2' : y2 ∈ (u ⊔ m1) ⊓ m2 ⊓ C2 := by
      refine ⟨⟨?_, hC2le hy2⟩, hy2⟩
      have : y2 = (y1 + y2) + (-y1) := by abel
      rw [this]
      exact Submodule.add_mem_sup hxu (Submodule.neg_mem _ (hC1le hy1))
    rw [hpC2, Submodule.mem_bot] at hy2'
    subst hy2'
    rw [add_zero] at hxu ⊢
    have : y1 ∈ u ⊓ m1 ⊓ C1 := ⟨⟨hxu, hC1le hy1⟩, hy1⟩
    rwa [hqC1] at this
  · have h1' : m1 ≤ u ⊔ (C1 ⊔ C2) := by
      rw [← hqC1']
      exact sup_le (inf_le_left.trans le_sup_left) (le_sup_left.trans le_sup_right)
    refine le_antisymm (sup_le hu (sup_le_sup hC1le hC2le)) (sup_le h1' ?_)
    rw [← hpC2']
    exact sup_le (inf_le_left.trans (sup_le le_sup_left h1')) (le_sup_right.trans le_sup_right)

omit [SMulCommClass G k V] in
lemma rg_cr_mono {M U : Submodule k V} (hM : RGCR G M) (hUM : U ≤ M) (hU : RGStab G U) : RGCR G U := by
  intro u hu hus
  obtain ⟨C, hCM, hCs, hi, hs⟩ := hM u (hu.trans hUM) hus
  refine ⟨C ⊓ U, inf_le_right, rg_stab_inf hCs hU, ?_, ?_⟩
  · rw [← inf_assoc, hi, bot_inf_eq]
  · rw [← sup_inf_assoc_of_le C hu, hs, inf_eq_right.2 hUM]

omit [SMulCommClass G k V] in
lemma rg_nsp_le {M : Submodule k V} (hM : RGStab G M) : RGNsp G M ≤ M := by
  rw [RGNsp, Submodule.span_le]
  rintro y ⟨g, x, hx, rfl⟩
  exact Submodule.sub_mem _ (hM g x hx) hx

omit [SMulCommClass G k V] in
lemma rg_nsp_mono {M N : Submodule k V} (h : M ≤ N) : RGNsp G M ≤ RGNsp G N := by
  apply Submodule.span_mono
  rintro y ⟨g, x, hx, rfl⟩
  exact ⟨g, x, h hx, rfl⟩

lemma rg_stab_nsp (M : Submodule k V) : RGStab G (RGNsp G M) := by
  intro g y hy
  induction hy using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨h, x, hx, rfl⟩ := hy
    have : g • (h • x - x) = ((g * h) • x - x) - (g • x - x) := by
      rw [smul_sub, mul_smul]; abel
    rw [this]
    exact Submodule.sub_mem _ (Submodule.subset_span ⟨g * h, x, hx, rfl⟩)
      (Submodule.subset_span ⟨g, x, hx, rfl⟩)
  | zero => rw [smul_zero]; exact Submodule.zero_mem _
  | add a b _ _ ha hb => rw [smul_add]; exact Submodule.add_mem _ ha hb
  | smul c a _ ha => rw [smul_comm]; exact Submodule.smul_mem _ c ha

lemma rg_exists_inv_sub_mem_nsp {M : Submodule k V} (hC : RGCR G M) (hM : RGStab G M) {x : V}
    (hx : x ∈ M) : ∃ a ∈ M, (∀ g : G, g • a = a) ∧ x - a ∈ RGNsp G M := by
  obtain ⟨C, hCM, hCs, hi, hs⟩ := hC (RGNsp G M) (rg_nsp_le hM) (rg_stab_nsp M)
  rw [← hs] at hx
  obtain ⟨y, hy, c, hc, rfl⟩ := Submodule.mem_sup.1 hx
  refine ⟨c, hCM hc, fun g => ?_, by rwa [add_sub_cancel_right]⟩
  have hmem : g • c - c ∈ RGNsp G M ⊓ C :=
    ⟨Submodule.subset_span ⟨g, c, hCM hc, rfl⟩, Submodule.sub_mem _ (hCs g c hc) hc⟩
  rw [hi, Submodule.mem_bot, sub_eq_zero] at hmem
  exact hmem

variable (G) in
/-- The vectors of `M` that every `g` fixes. -/
def RGInvSub (M : Submodule k V) : Submodule k V where
  carrier := {x | x ∈ M ∧ ∀ g : G, g • x = x}
  add_mem' ha hb := ⟨Submodule.add_mem _ ha.1 hb.1, fun g => by rw [smul_add, ha.2 g, hb.2 g]⟩
  zero_mem' := ⟨Submodule.zero_mem _, fun g => smul_zero g⟩
  smul_mem' c x hx := ⟨Submodule.smul_mem _ c hx.1, fun g => by rw [smul_comm, hx.2 g]⟩

lemma rg_eq_zero_of_mem_nsp {M : Submodule k V} (hC : RGCR G M) (hM : RGStab G M) {x : V}
    (hx : x ∈ RGNsp G M) (hxg : ∀ g : G, g • x = x) : x = 0 := by
  have hIs : RGStab G (RGInvSub G M) := fun g y hy => by rw [hy.2 g]; exact hy
  obtain ⟨C, hCM, hCs, hi, hs⟩ := hC (RGInvSub G M) (fun y hy => hy.1) hIs
  have hNC : RGNsp G M ≤ C := by
    rw [RGNsp, Submodule.span_le]
    rintro y ⟨g, z, hz, rfl⟩
    rw [← hs] at hz
    obtain ⟨a, ha, c, hc, rfl⟩ := Submodule.mem_sup.1 hz
    have : g • (a + c) - (a + c) = g • c - c := by rw [smul_add, ha.2 g]; abel
    rw [SetLike.mem_coe, this]
    exact Submodule.sub_mem _ (hCs g c hc) hc
  have : x ∈ RGInvSub G M ⊓ C := ⟨⟨rg_nsp_le hM hx, hxg⟩, hNC hx⟩
  rwa [hi, Submodule.mem_bot] at this

end RGGeneric

section RGPoly

variable {k : Type*} [Field k] {n : ℕ} {G : Type*} [Group G]
  [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)]

lemma rg_smul_mem_homog
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1)
    (g : G) {d : ℕ} {p : MvPolynomial (Fin n) k} (hp : p ∈ homogeneousSubmodule (Fin n) k d) :
    g • p ∈ homogeneousSubmodule (Fin n) k d := by
  have hφ : MulSemiringAction.toAlgHom k (MvPolynomial (Fin n) k) g = aeval (fun i => g • X i) :=
    MvPolynomial.algHom_ext fun i => by simp
  have h2 : g • p = aeval (fun i => g • X i) p := by
    rw [← hφ]; rfl
  rw [h2, mem_homogeneousSubmodule]
  simpa using (show p.IsHomogeneous d from hp).aeval _ (hlin g)

lemma rg_stab_homog
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1) (d : ℕ) :
    RGStab G (homogeneousSubmodule (Fin n) k d) :=
  fun g _ hp => rg_smul_mem_homog hlin g hp

omit [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_cr_homog
    (hsplit : ∀ (d : ℕ) (W : Submodule k (MvPolynomial (Fin n) k)),
      W ≤ homogeneousSubmodule (Fin n) k d → (∀ g : G, ∀ f ∈ W, g • f ∈ W) →
      ∃ W' : Submodule k (MvPolynomial (Fin n) k), W' ≤ homogeneousSubmodule (Fin n) k d ∧
        (∀ g : G, ∀ f ∈ W', g • f ∈ W') ∧ W ⊓ W' = ⊥ ∧
        W ⊔ W' = homogeneousSubmodule (Fin n) k d) (d : ℕ) :
    RGCR G (homogeneousSubmodule (Fin n) k d) :=
  fun U hU hUs => hsplit d U hU hUs

lemma rg_comp_inv
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1)
    {f : MvPolynomial (Fin n) k} (hf : ∀ g : G, g • f = f) (d : ℕ) (g : G) :
    g • homogeneousComponent d f = homogeneousComponent d f := by
  classical
  have hgc : ∀ j, g • homogeneousComponent j f ∈ homogeneousSubmodule (Fin n) k j :=
    fun j => rg_smul_mem_homog hlin g (homogeneousComponent_isHomogeneous j f)
  conv_rhs => rw [← hf g, ← sum_homogeneousComponent f, Finset.smul_sum, map_sum]
  rw [Finset.sum_congr rfl (fun j _ => homogeneousComponent_of_mem (hgc j)), Finset.sum_ite_eq]
  split_ifs with h
  · rfl
  · rw [Finset.mem_range, not_lt] at h
    rw [homogeneousComponent_eq_zero (φ := f) (n := d) (by omega), smul_zero]

variable (k n) in
/-- The polynomials of degree below `D`. -/
noncomputable def RGTot (D : ℕ) : Submodule k (MvPolynomial (Fin n) k) :=
  (Finset.range D).sup fun d => homogeneousSubmodule (Fin n) k d

omit [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_tot_succ (D : ℕ) :
    RGTot k n (D + 1) = homogeneousSubmodule (Fin n) k D ⊔ RGTot k n D := by
  rw [RGTot, RGTot, Finset.range_add_one, Finset.sup_insert]

omit [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_tot_zero : RGTot k n 0 = ⊥ := by
  rw [RGTot, Finset.range_zero, Finset.sup_empty]

lemma rg_stab_tot
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1) (D : ℕ) :
    RGStab G (RGTot k n D) := by
  induction D with
  | zero =>
    rw [rg_tot_zero]
    intro g f hf
    rw [Submodule.mem_bot] at hf ⊢; rw [hf, smul_zero]
  | succ D ih => rw [rg_tot_succ]; exact rg_stab_sup (rg_stab_homog hlin D) ih

lemma rg_cr_tot
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1)
    (hcr : ∀ d, RGCR G (homogeneousSubmodule (Fin n) k d)) (D : ℕ) :
    RGCR G (RGTot k n D) := by
  induction D with
  | zero => rw [rg_tot_zero]; exact rg_cr_bot
  | succ D ih =>
    rw [rg_tot_succ]
    exact rg_cr_sup (rg_stab_homog hlin D) (rg_stab_tot hlin D) (hcr D) ih

omit [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_mem_tot {p : MvPolynomial (Fin n) k} {D : ℕ} (h : p.totalDegree < D) :
    p ∈ RGTot k n D := by
  rw [← sum_homogeneousComponent p]
  refine Submodule.sum_mem _ fun j hj => ?_
  rw [Finset.mem_range] at hj
  exact (Finset.le_sup (f := fun d => homogeneousSubmodule (Fin n) k d)
    (Finset.mem_range.2 (by omega))) (homogeneousComponent_isHomogeneous j p)

omit [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_mul_mem_nsp {j e : ℕ} {x t : MvPolynomial (Fin n) k}
    (hx : x ∈ RGNsp G (homogeneousSubmodule (Fin n) k j))
    (ht : t ∈ homogeneousSubmodule (Fin n) k e) (htg : ∀ g : G, g • t = t) :
    x * t ∈ RGNsp G (homogeneousSubmodule (Fin n) k (j + e)) := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨g, z, hz, rfl⟩ := hy
    apply Submodule.subset_span
    refine ⟨g, z * t, (show z.IsHomogeneous j from hz).mul ht, ?_⟩
    rw [smul_mul', htg, sub_mul]
  | zero => rw [zero_mul]; exact Submodule.zero_mem _
  | add a b _ _ ha hb => rw [add_mul]; exact Submodule.add_mem _ ha hb
  | smul c a _ ha => rw [smul_mul_assoc]; exact Submodule.smul_mem _ c ha

end RGPoly

lemma rg_coeff_scale (s0 s1 : ℂ) (f : MvPolynomial (Fin 2) ℂ) (m : Fin 2 →₀ ℕ) :
    (aeval (![C s0 * X 0, C s1 * X 1] : Fin 2 → MvPolynomial (Fin 2) ℂ) f).coeff m = s0 ^ m 0 * s1 ^ m 1 * f.coeff m := by
  classical
  induction f using MvPolynomial.induction_on' with
  | monomial u a =>
    have h : aeval (![C s0 * X 0, C s1 * X 1] : Fin 2 → MvPolynomial (Fin 2) ℂ) (monomial u a) =
        monomial u (s0 ^ u 0 * s1 ^ u 1 * a) := by
      rw [monomial_eq, monomial_eq, Finsupp.prod_fintype _ _ (by simp), Fin.prod_univ_two]
      simp only [map_mul, map_pow, aeval_C, aeval_X, algebraMap_eq, Matrix.cons_val_zero,
        Matrix.cons_val_one]
      ring
    rw [h, coeff_monomial, coeff_monomial]
    split_ifs with hu
    · subst hu; ring
    · ring
  | add p q hp hq => rw [map_add]; simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply] at *; rw [hp, hq]; ring

#print axioms rg_stab_sup
#print axioms rg_stab_inf
#print axioms rg_cr_bot
#print axioms rg_cr_sup
#print axioms rg_cr_mono
#print axioms rg_nsp_le
#print axioms rg_nsp_mono
#print axioms rg_stab_nsp
#print axioms rg_exists_inv_sub_mem_nsp
#print axioms rg_eq_zero_of_mem_nsp
#print axioms rg_smul_mem_homog
#print axioms rg_stab_homog
#print axioms rg_cr_homog
#print axioms rg_comp_inv
#print axioms rg_tot_succ
#print axioms rg_tot_zero
#print axioms rg_stab_tot
#print axioms rg_cr_tot
#print axioms rg_mem_tot
#print axioms rg_mul_mem_nsp
#print axioms rg_coeff_scale

/-- Hilbert's finiteness theorem for a linearly reductive group. A group `G` acts linearly on a
representation `V = k^n`, that is, by `k`-algebra automorphisms of the polynomial ring `k[V]` that
send each coordinate function to a linear form. If the representations split (every subspace of
a homogeneous component `k[V]_d` that `G` keeps has a complement that `G` also keeps), then the
ring of invariants `k[V]^G` is finitely generated: `k[V]^G = k[f_1, ..., f_s]`. -/
theorem invariant_ring_finitely_generated_of_representations_split
    {k : Type*} [Field k] {n : ℕ} {G : Type*} [Group G]
    [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)]
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1)
    (hsplit : ∀ (d : ℕ) (W : Submodule k (MvPolynomial (Fin n) k)),
      W ≤ homogeneousSubmodule (Fin n) k d → (∀ g : G, ∀ f ∈ W, g • f ∈ W) →
      ∃ W' : Submodule k (MvPolynomial (Fin n) k), W' ≤ homogeneousSubmodule (Fin n) k d ∧
        (∀ g : G, ∀ f ∈ W', g • f ∈ W') ∧ W ⊓ W' = ⊥ ∧
        W ⊔ W' = homogeneousSubmodule (Fin n) k d) :
    (FixedPoints.subalgebra k (MvPolynomial (Fin n) k) G).FG := by
  classical
  have hcr := rg_cr_homog hsplit
  have hst := rg_stab_homog hlin
  let S : Set (MvPolynomial (Fin n) k) := {p | (∀ g : G, g • p = p) ∧
    ∃ e, 0 < e ∧ p ∈ homogeneousSubmodule (Fin n) k e}
  obtain ⟨T, hTS, hspan⟩ := (Submodule.fg_span_iff_fg_span_finset_subset S).1
    (IsNoetherian.noetherian (Submodule.span (MvPolynomial (Fin n) k) S))
  refine ⟨T, le_antisymm ?_ ?_⟩
  · rw [Algebra.adjoin_le_iff]
    intro t ht
    exact FixedPoints.mem_subalgebra.2 (hTS ht).1
  have key : ∀ d, ∀ h ∈ homogeneousSubmodule (Fin n) k d, (∀ g : G, g • h = h) →
      h ∈ Algebra.adjoin k (T : Set (MvPolynomial (Fin n) k)) := by
    intro d
    induction d using Nat.strong_induction_on with
    | _ d ih =>
    intro h hd hg
    rcases Nat.eq_zero_or_pos d with rfl | hdpos
    · have hC : h = C (h.coeff 0) := by
        rw [← homogeneousComponent_zero, homogeneousComponent_eq_self hd]
      rw [hC, ← algebraMap_eq]
      exact Subalgebra.algebraMap_mem _ _
    have hhS : h ∈ Submodule.span (MvPolynomial (Fin n) k) (T : Set (MvPolynomial (Fin n) k)) :=
      hspan ▸ Submodule.subset_span ⟨hg, d, hdpos, hd⟩
    obtain ⟨c, -, hc⟩ := Submodule.mem_span_finset.1 hhS
    let good : MvPolynomial (Fin n) k → Prop := fun y =>
      ∃ b ∈ Algebra.adjoin k (T : Set (MvPolynomial (Fin n) k)), (∀ g : G, g • b = b) ∧
        y - b ∈ RGNsp G (homogeneousSubmodule (Fin n) k d)
    have hadd : ∀ y z, good y → good z → good (y + z) := by
      rintro y z ⟨b, hb, hbg, hbn⟩ ⟨b', hb', hb'g, hb'n⟩
      refine ⟨b + b', Subalgebra.add_mem _ hb hb', fun g => by rw [smul_add, hbg, hb'g], ?_⟩
      have : y + z - (b + b') = (y - b) + (z - b') := by abel
      rw [this]
      exact Submodule.add_mem _ hbn hb'n
    have hzero : good 0 := ⟨0, Subalgebra.zero_mem _, fun g => smul_zero g, by
      rw [sub_zero]; exact Submodule.zero_mem _⟩
    have hsum : h = ∑ t ∈ T, ∑ j ∈ Finset.range ((c t).totalDegree + 1),
        homogeneousComponent d (homogeneousComponent j (c t) * t) := by
      conv_lhs => rw [← homogeneousComponent_eq_self hd, ← hc]
      rw [map_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [smul_eq_mul]
      conv_lhs => rw [← sum_homogeneousComponent (c t)]
      rw [Finset.sum_mul, map_sum]
    have hgood : good h := by
      rw [hsum]
      refine Finset.sum_induction _ good hadd hzero fun t ht => ?_
      obtain ⟨htg, e, hepos, he⟩ := hTS ht
      refine Finset.sum_induction _ good hadd hzero fun j _ => ?_
      have hmem : homogeneousComponent j (c t) * t ∈ homogeneousSubmodule (Fin n) k (j + e) :=
        (homogeneousComponent_isHomogeneous j (c t)).mul he
      rw [homogeneousComponent_of_mem hmem]
      split_ifs with hje
      · obtain ⟨a, ha, hag, han⟩ := rg_exists_inv_sub_mem_nsp (hcr j) (hst j)
          (homogeneousComponent_isHomogeneous j (c t))
        refine ⟨a * t, Subalgebra.mul_mem _ (ih j (by omega) a ha hag)
          (Algebra.subset_adjoin ht), fun g => by rw [smul_mul', hag, htg], ?_⟩
        rw [← sub_mul, hje]
        exact rg_mul_mem_nsp han he htg
      · exact hzero
    obtain ⟨b, hb, hbg, hbn⟩ := hgood
    have h0 := rg_eq_zero_of_mem_nsp (hcr d) (hst d) hbn (fun g => by rw [smul_sub, hg, hbg])
    rw [sub_eq_zero] at h0
    rw [h0]; exact hb
  intro f hf
  rw [← sum_homogeneousComponent f]
  exact Subalgebra.sum_mem _ fun d _ => key d _ (homogeneousComponent_isHomogeneous d f)
    (rg_comp_inv hlin (FixedPoints.mem_subalgebra.1 hf) d)

/-- Invariants separate disjoint closed invariant sets. Over an algebraically closed field `K`,
let `G` act linearly on `V = K^n` with every representation in `K[V]` splitting, as above. If
`Z₁` and `Z₂` are closed sets cut out by ideals that `G` keeps, and `Z₁` and `Z₂` do not meet, then
some invariant polynomial is `0` at every point of `Z₁` and `1` at every point of `Z₂`. -/
theorem invariant_separates_disjoint_closed_invariant_sets
    {K : Type*} [Field K] [IsAlgClosed K] {n : ℕ} {G : Type*} [Group G]
    [MulSemiringAction G (MvPolynomial (Fin n) K)] [SMulCommClass G K (MvPolynomial (Fin n) K)]
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) K).IsHomogeneous 1)
    (hsplit : ∀ (d : ℕ) (W : Submodule K (MvPolynomial (Fin n) K)),
      W ≤ homogeneousSubmodule (Fin n) K d → (∀ g : G, ∀ f ∈ W, g • f ∈ W) →
      ∃ W' : Submodule K (MvPolynomial (Fin n) K), W' ≤ homogeneousSubmodule (Fin n) K d ∧
        (∀ g : G, ∀ f ∈ W', g • f ∈ W') ∧ W ⊓ W' = ⊥ ∧
        W ⊔ W' = homogeneousSubmodule (Fin n) K d)
    (I₁ I₂ : Ideal (MvPolynomial (Fin n) K))
    (hI₁ : ∀ g : G, ∀ f ∈ I₁, g • f ∈ I₁) (hI₂ : ∀ g : G, ∀ f ∈ I₂, g • f ∈ I₂)
    (hdisj : Disjoint (zeroLocus K I₁) (zeroLocus K I₂)) :
    ∃ f ∈ FixedPoints.subalgebra K (MvPolynomial (Fin n) K) G,
      (∀ x ∈ zeroLocus K I₁, eval x f = 0) ∧ (∀ x ∈ zeroLocus K I₂, eval x f = 1) := by
  classical
  have hcr := rg_cr_homog hsplit
  have htop : I₁ ⊔ I₂ = ⊤ := by
    have h0 : zeroLocus K (I₁ ⊔ I₂) = ∅ := by
      apply Set.eq_empty_of_forall_notMem
      intro x hx
      exact Set.disjoint_left.1 hdisj (zeroLocus_anti_mono le_sup_left hx)
        (zeroLocus_anti_mono le_sup_right hx)
    rw [← Ideal.radical_eq_top, ← vanishingIdeal_zeroLocus_eq_radical (K := K), h0,
      vanishingIdeal_empty]
  have h1 : (1 : MvPolynomial (Fin n) K) ∈ I₁ ⊔ I₂ := htop ▸ Submodule.mem_top
  obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 h1
  have hMs := rg_stab_tot hlin (a.totalDegree + b.totalDegree + 1)
  have hMc := rg_cr_tot hlin hcr (a.totalDegree + b.totalDegree + 1)
  have hU₁s : RGStab G (I₁.restrictScalars K ⊓ RGTot K n (a.totalDegree + b.totalDegree + 1)) :=
    rg_stab_inf hI₁ hMs
  have hU₂s : RGStab G (I₂.restrictScalars K ⊓ RGTot K n (a.totalDegree + b.totalDegree + 1)) :=
    rg_stab_inf hI₂ hMs
  obtain ⟨a', ha'U, ha'g, ha'n⟩ := rg_exists_inv_sub_mem_nsp (rg_cr_mono hMc inf_le_right hU₁s)
    hU₁s (x := a) ⟨ha, rg_mem_tot (by omega)⟩
  obtain ⟨b', hb'U, hb'g, hb'n⟩ := rg_exists_inv_sub_mem_nsp (rg_cr_mono hMc inf_le_right hU₂s)
    hU₂s (x := b) ⟨hb, rg_mem_tot (by omega)⟩
  have hz : 1 - a' - b' = 0 := by
    refine rg_eq_zero_of_mem_nsp hMc hMs ?_ (fun g => by rw [smul_sub, smul_sub, smul_one,
      ha'g, hb'g])
    have : 1 - a' - b' = (a - a') + (b - b') := by linear_combination -hab
    rw [this]
    exact Submodule.add_mem _ (rg_nsp_mono inf_le_right ha'n) (rg_nsp_mono inf_le_right hb'n)
  refine ⟨a', FixedPoints.mem_subalgebra.2 ha'g, fun x hx => ?_, fun x hx => ?_⟩
  · exact (mem_zeroLocus_iff.1 hx) a' ha'U.1
  · have ha'eq : a' = 1 - b' := by linear_combination -hz
    have hb0 : eval x b' = 0 := (mem_zeroLocus_iff.1 hx) b' hb'U.1
    rw [ha'eq, map_sub, map_one, hb0, sub_zero]

/-- The unit change: the nonzero number `t` acts on the plane by `t.(x, y) = (tx, y/t)`. A
polynomial in `x, y` over `ℂ` gives the same answer after every unit change exactly when it is a
polynomial in `xy`: the invariant ring is `ℂ[xy]`. -/
theorem unit_change_invariants_are_polynomials_in_xy (f : MvPolynomial (Fin 2) ℂ) :
    (∀ t : ℂˣ, aeval ![C (t : ℂ) * X 0, C ((t⁻¹ : ℂˣ) : ℂ) * X 1] f = f) ↔
      f ∈ Algebra.adjoin ℂ {(X 0 * X 1 : MvPolynomial (Fin 2) ℂ)} := by
  classical
  constructor
  · intro hf
    have hm : ∀ m ∈ f.support, m 0 = m 1 := by
      intro m hm
      have h2 : (aeval (![C ((Units.mk0 (2 : ℂ) two_ne_zero : ℂˣ) : ℂ) * X 0,
          C (((Units.mk0 (2 : ℂ) two_ne_zero)⁻¹ : ℂˣ) : ℂ) * X 1] : Fin 2 → MvPolynomial (Fin 2) ℂ)
          f).coeff m = f.coeff m := by
        rw [hf]
      rw [rg_coeff_scale] at h2
      have hc : f.coeff m ≠ 0 := mem_support_iff.1 hm
      have h3 : ((Units.mk0 (2 : ℂ) two_ne_zero : ℂˣ) : ℂ) ^ m 0 *
          (((Units.mk0 (2 : ℂ) two_ne_zero)⁻¹ : ℂˣ) : ℂ) ^ m 1 = 1 :=
        mul_right_cancel₀ hc (h2.trans (one_mul _).symm)
      simp only [Units.val_inv_eq_inv_val, Units.val_mk0, inv_pow] at h3
      have h4 : (2 : ℂ) ^ m 0 = 2 ^ m 1 := by
        have h5 : (2 : ℂ) ^ m 1 ≠ 0 := pow_ne_zero _ two_ne_zero
        field_simp at h3
        exact h3
      have h5 : (2 : ℕ) ^ m 0 = 2 ^ m 1 := by exact_mod_cast h4
      exact Nat.pow_right_injective le_rfl h5
    rw [f.as_sum]
    refine Subalgebra.sum_mem _ fun m hmem => ?_
    have hmon : monomial m (f.coeff m) = C (f.coeff m) * (X 0 * X 1) ^ (m 0) := by
      rw [monomial_eq, Finsupp.prod_fintype _ _ (by simp), Fin.prod_univ_two, ← hm m hmem,
        mul_pow]
    rw [hmon, ← algebraMap_eq]
    exact Subalgebra.mul_mem _ (Subalgebra.algebraMap_mem _ _)
      (Subalgebra.pow_mem _ (Algebra.subset_adjoin rfl) _)
  · intro hf t
    have hle : Algebra.adjoin ℂ {(X 0 * X 1 : MvPolynomial (Fin 2) ℂ)} ≤
        AlgHom.equalizer (aeval ![C (t : ℂ) * X 0, C ((t⁻¹ : ℂˣ) : ℂ) * X 1])
          (AlgHom.id ℂ (MvPolynomial (Fin 2) ℂ)) := by
      rw [Algebra.adjoin_le_iff, Set.singleton_subset_iff]
      rw [SetLike.mem_coe, AlgHom.mem_equalizer, AlgHom.id_apply, map_mul, aeval_X, aeval_X]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [show C (t : ℂ) * X 0 * (C ((t⁻¹ : ℂˣ) : ℂ) * X 1) =
          C ((t : ℂ) * ((t⁻¹ : ℂˣ) : ℂ)) * (X 0 * X 1 : MvPolynomial (Fin 2) ℂ) by
            rw [map_mul]; ring, Units.mul_inv, map_one, one_mul]
    exact hle hf

-- The rod: 2 m at 3 kg per m becomes (200, 3/100) in centimetres; its mass xy = 6 both ways.
example : (2 : ℚ) * 100 = 200 ∧ (200 : ℚ) * (3 / 100) = 6 ∧ (2 : ℚ) * 3 = 6 := by norm_num
-- f = x^2y^2 + x^3 + y at the rod (2, 3) is 47; its weight-0 part R(f) = x^2y^2 is 36;
-- an average over 3 roots of unity also keeps x^3 and gives 36 + 8 = 44.
example : (2 : ℤ) ^ 2 * 3 ^ 2 + 2 ^ 3 + 3 = 47 ∧ (2 : ℤ) ^ 2 * 3 ^ 2 = 36 ∧
    (2 : ℤ) ^ 2 * 3 ^ 2 + 2 ^ 3 = 44 := by norm_num
-- Weights a - b of x^2y^2, x^3, y are 0, 3, -1.
example : ((2 : ℤ) - 2, (3 : ℤ) - 0, (0 : ℤ) - 1) = (0, 3, -1) := by norm_num
-- Weight-0 monomials x^a y^b of degree d = 0..8 number 1, 0, 1, 0, 1, 0, 1, 0, 1: the powers of xy.
example : (List.range 9).map (fun d => ((Finset.range (d + 1)).filter (fun a => 2 * a = d)).card) =
    [1, 0, 1, 0, 1, 0, 1, 0, 1] := by decide
-- The separating function: (1/3)(xy - 1) + x(xy - 1)(xy - 4) = x^3y^2 - 5x^2y + (1/3)xy + 4x - 1/3.
example (x y : ℚ) : (1 / 3) * (x * y - 1) + x * (x * y - 1) * (x * y - 4) =
    x ^ 3 * y ^ 2 - 5 * x ^ 2 * y + (1 / 3) * x * y + 4 * x - 1 / 3 := by ring
-- f1 at (1, 2) and (2, 1) is -5/3 and -11/3; R(f1) = (1/3)(xy - 1) is 1/3 at both.
example : (1 / 3 : ℚ) * (1 * 2 - 1) + 1 * (1 * 2 - 1) * (1 * 2 - 4) = -5 / 3 ∧
    (1 / 3 : ℚ) * (2 * 1 - 1) + 2 * (2 * 1 - 1) * (2 * 1 - 4) = -11 / 3 ∧
    (1 / 3 : ℚ) * (1 * 2 - 1) = 1 / 3 ∧ (1 / 3 : ℚ) * (2 * 1 - 1) = 1 / 3 := by norm_num
-- The shears x -> x + y and y -> x + y fix the discriminant b^2 - 4ac of ax^2 + bxy + cy^2.
example (a b c : ℚ) : (b + 2 * a) ^ 2 - 4 * a * (a + b + c) = b ^ 2 - 4 * a * c := by ring
example (a b c : ℚ) : (b + 2 * c) ^ 2 - 4 * (a + b + c) * c = b ^ 2 - 4 * a * c := by ring
-- x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y) has discriminant 25 - 24 = 1; after x -> x + 2y it is
-- (1, 9, 20), discriminant 81 - 80 = 1; (x + y)^2 has discriminant 0.
example (x y : ℚ) : x ^ 2 + 5 * x * y + 6 * y ^ 2 = (x + 2 * y) * (x + 3 * y) := by ring
example (x y : ℚ) : (x + 2 * y) ^ 2 + 5 * (x + 2 * y) * y + 6 * y ^ 2 =
    x ^ 2 + 9 * x * y + 20 * y ^ 2 := by ring
example : (5 : ℤ) ^ 2 - 4 * 1 * 6 = 1 ∧ (9 : ℤ) ^ 2 - 4 * 1 * 20 = 1 ∧
    (2 : ℤ) ^ 2 - 4 * 1 * 1 = 0 := by norm_num
-- Over F_7, xy takes 7 values, and the fibre over 0 has 13 = 1 + 6 + 6 points.
example : (Finset.univ.image (fun p : ZMod 7 × ZMod 7 => p.1 * p.2)).card = 7 := by decide
example : (Finset.univ.filter (fun p : ZMod 7 × ZMod 7 => p.1 * p.2 = 0)).card = 13 := by decide
-- G_a over F_7: the nonzero vectors that [[1, 1], [0, 1]] keeps on their line are the 6 nonzero
-- points of the line through (1, 0): 1 kept line of 8.
example : (Finset.univ.filter (fun v : ZMod 7 × ZMod 7 =>
    v ≠ 0 ∧ ∃ s : ZMod 7, (v.1 + v.2, v.2) = (s * v.1, s * v.2))).card = 6 := by decide
-- House example over F_3: |GL_2(F_3)| = 48, and (trace, det) takes all 9 values on the 81 matrices.
example : (Finset.univ.filter (fun g : Fin 2 → Fin 2 → ZMod 3 =>
    g 0 0 * g 1 1 - g 0 1 * g 1 0 ≠ 0)).card = 48 := by decide
example : ∀ t d : ZMod 3, ∃ g : Fin 2 → Fin 2 → ZMod 3,
    g 0 0 + g 1 1 = t ∧ g 0 0 * g 1 1 - g 0 1 * g 1 0 = d := by decide
-- Conjugating by diag(1/10, 1) turns [[1, 1], [0, 1]] into [[1, 1/10], [0, 1]].
example : !![(1 / 10 : ℚ), 0; 0, 1] * !![1, 1; 0, 1] * !![10, 0; 0, 1] = !![1, 1 / 10; 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

#print axioms invariant_ring_finitely_generated_of_representations_split
#print axioms invariant_separates_disjoint_closed_invariant_sets
#print axioms unit_change_invariants_are_polynomials_in_xy
