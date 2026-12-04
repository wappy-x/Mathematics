-- Product-free sets and quasirandom groups: a product-free set in a finite group whose nontrivial irreducible complex representations all have dimension at least m has fewer than n / m^(1/3) members, every finite set of nonzero integers has a sum-free subset of more than a third of its size, and every nontrivial irreducible representation of PSL(2, p) has dimension at least (p - 1)/2.
import Mathlib.RepresentationTheory.Irreducible
import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Data.ZMod.Basic
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Analysis.InnerProductSpace.Rayleigh
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic

open scoped MatrixGroups

universe u

namespace PFHelp

open scoped InnerProductSpace

theorem finrank_ge_of_no_fixed {G : Type u} [Group G] (m : ℕ)
    (hm : ∀ (V : Type u) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : Representation ℂ G V), ρ.IsIrreducible → ρ ≠ 1 → m ≤ Module.finrank ℂ V)
    {V : Type u} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (R : Representation ℂ G V) (E : Submodule ℂ V) (hE : E ≠ ⊥)
    (hinv : ∀ g, ∀ v ∈ E, R g v ∈ E) (hfix : ∀ v ∈ E, (∀ g, R g v = v) → v = 0) :
    m ≤ Module.finrank ℂ E := by
  classical
  have hex : ∃ k, ∃ W : Subrepresentation R, W.toSubmodule ≤ E ∧ W.toSubmodule ≠ ⊥ ∧
      Module.finrank ℂ W.toSubmodule = k :=
    ⟨_, ⟨E, fun g v hv => hinv g v hv⟩, le_rfl, hE, rfl⟩
  obtain ⟨W, hWE, hW0, hWk⟩ := Nat.find_spec hex
  have hirr : W.toRepresentation.IsIrreducible := by
    refine { exists_pair_ne := ⟨⊥, ⊤, ?_⟩, eq_bot_or_eq_top := ?_ }
    · intro h
      apply hW0
      have h' : (⊥ : Submodule ℂ W.toSubmodule) = ⊤ :=
        congrArg Subrepresentation.toSubmodule h
      rw [Submodule.eq_bot_iff]
      intro v hv
      have : (⟨v, hv⟩ : W.toSubmodule) ∈ (⊥ : Submodule ℂ W.toSubmodule) := by
        rw [h']; trivial
      rw [Submodule.mem_bot] at this
      exact congrArg Subtype.val this
    · intro τ
      by_cases hτ : τ.toSubmodule = ⊥
      · left; exact Subrepresentation.ext hτ
      · right
        let τ' : Subrepresentation R := ⟨τ.toSubmodule.map W.toSubmodule.subtype, by
          rintro g _ ⟨x, hx, rfl⟩
          exact ⟨W.toRepresentation g x, τ.apply_mem_toSubmodule g hx, rfl⟩⟩
        have hτ'E : τ'.toSubmodule ≤ E := le_trans (Submodule.map_subtype_le _ _) hWE
        have hτ'0 : τ'.toSubmodule ≠ ⊥ := by
          obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hτ
          intro h
          have : (x : V) ∈ τ'.toSubmodule := ⟨x, hx, rfl⟩
          rw [h, Submodule.mem_bot] at this
          exact hx0 (Subtype.ext this)
        have hfr : Module.finrank ℂ τ'.toSubmodule = Module.finrank ℂ τ.toSubmodule :=
          Submodule.finrank_map_subtype_eq _ _
        have h1 : Nat.find hex ≤ Module.finrank ℂ τ'.toSubmodule :=
          Nat.find_min' hex ⟨τ', hτ'E, hτ'0, rfl⟩
        have h2 : Module.finrank ℂ τ.toSubmodule ≤ Module.finrank ℂ W.toSubmodule :=
          Submodule.finrank_le _
        exact Subrepresentation.ext (Submodule.eq_top_of_finrank_eq (by omega))
  have hne : W.toRepresentation ≠ 1 := by
    intro h
    obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hW0
    apply hv0
    apply hfix v (hWE hv)
    intro g
    have h2 : W.toRepresentation g ⟨v, hv⟩ = ⟨v, hv⟩ := by rw [h]; rfl
    exact Subrepresentation.toRepresentation_apply_mk.mp h2
  calc m ≤ Module.finrank ℂ W.toSubmodule := hm _ W.toRepresentation hirr hne
    _ ≤ Module.finrank ℂ E := Submodule.finrank_mono hWE

theorem spectral_bound {G : Type u} [Group G] (m : ℕ)
    (hm : ∀ (V : Type u) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : Representation ℂ G V), ρ.IsIrreducible → ρ ≠ 1 → m ≤ Module.finrank ℂ V)
    {V : Type u} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]
    (R : Representation ℂ G V) (hR : ∀ g x y, ⟪R g x, R g y⟫_ℂ = ⟪x, y⟫_ℂ)
    (T : V →ₗ[ℂ] V) (hT : ∀ g x, T (R g x) = R g (T x))
    (hfix : ∀ v, (∀ g, R g v = v) → T v = 0)
    (C : ℝ) (hC : ∀ (d : ℕ) (u : Fin d → V), Orthonormal ℂ u → ∑ j, ‖T (u j)‖ ^ 2 ≤ C)
    (x : V) : (m : ℝ) * ‖T x‖ ^ 2 ≤ C * ‖x‖ ^ 2 := by
  classical
  have hC0 : 0 ≤ C := by
    have := hC 0 Fin.elim0 (by rw [orthonormal_iff_ite]; intro i; exact Fin.elim0 i)
    simpa using this
  rcases eq_or_ne x 0 with rfl | hx
  · simp
  have hnt : Nontrivial V := ⟨⟨x, 0, hx⟩⟩
  set S : V →ₗ[ℂ] V := LinearMap.adjoint T ∘ₗ T with hSdef
  have hS : S.IsSymmetric := by
    intro a b
    simp only [hSdef, LinearMap.comp_apply, LinearMap.adjoint_inner_left,
      LinearMap.adjoint_inner_right]
  have hSre : ∀ v, RCLike.re ⟪S v, v⟫_ℂ = ‖T v‖ ^ 2 := by
    intro v
    rw [hSdef, LinearMap.comp_apply, LinearMap.adjoint_inner_left]
    exact inner_self_eq_norm_sq _
  have hray : ∀ v : V, v ≠ 0 → ‖T v‖ ^ 2 / ‖v‖ ^ 2 ≤ C := by
    intro v hv
    have hvn : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
    let u : Fin 1 → V := fun _ => ((‖v‖ : ℂ)⁻¹) • v
    have hu : Orthonormal ℂ u := by
      rw [orthonormal_iff_ite]
      intro i j
      have hij : i = j := Subsingleton.elim _ _
      subst hij
      simp only [↓reduceIte]
      rw [inner_smul_left, inner_smul_right, inner_self_eq_norm_sq_to_K]
      simp only [map_inv₀, Complex.conj_ofReal]
      have : (‖v‖ : ℂ) ≠ 0 := by exact_mod_cast hvn
      field_simp
      rfl
    have := hC 1 u hu
    simp only [u, Fin.sum_univ_one, map_smul, norm_smul, norm_inv, Complex.norm_real,
      Real.norm_eq_abs, abs_norm] at this
    rw [mul_pow, inv_pow] at this
    rw [div_eq_inv_mul]
    exact this
  set lam : ℝ := ⨆ v : {v : V // v ≠ 0}, RCLike.re ⟪S v, v⟫_ℂ / ‖(v : V)‖ ^ 2 with hlam
  have hbdd : BddAbove (Set.range fun v : {v : V // v ≠ 0} =>
      RCLike.re ⟪S v, v⟫_ℂ / ‖(v : V)‖ ^ 2) := by
    refine ⟨C, ?_⟩
    rintro _ ⟨v, rfl⟩
    simp only
    rw [hSre]
    exact hray v v.2
  have hle : ∀ v : V, ‖T v‖ ^ 2 ≤ lam * ‖v‖ ^ 2 := by
    intro v
    rcases eq_or_ne v 0 with rfl | hv
    · simp
    have := le_ciSup hbdd ⟨v, hv⟩
    simp only at this
    rw [hSre, div_le_iff₀ (by positivity)] at this
    exact this
  have hev : Module.End.HasEigenvalue S (lam : ℂ) := hS.hasEigenvalue_iSup_of_finiteDimensional
  rcases le_or_gt lam 0 with hl0 | hl0
  · have h1 : ‖T x‖ ^ 2 ≤ 0 := by
      have := hle x
      nlinarith [sq_nonneg ‖x‖]
    have h2 : (m : ℝ) * ‖T x‖ ^ 2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _) h1
    exact le_trans h2 (by positivity)
  set E := Module.End.eigenspace S (lam : ℂ) with hEdef
  have hE : E ≠ ⊥ := hev
  have hRinv : ∀ g a b, ⟪R g a, b⟫_ℂ = ⟪a, R g⁻¹ b⟫_ℂ := by
    intro g a b
    rw [← hR g a (R g⁻¹ b), ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one,
      Module.End.one_apply]
  have hTadj : ∀ g v, LinearMap.adjoint T (R g v) = R g (LinearMap.adjoint T v) := by
    intro g v
    apply ext_inner_right ℂ
    intro b
    rw [LinearMap.adjoint_inner_left, hRinv, hRinv, LinearMap.adjoint_inner_left, hT]
  have hSR : ∀ g v, S (R g v) = R g (S v) := by
    intro g v
    simp only [hSdef, LinearMap.comp_apply, hT, hTadj]
  have hinvE : ∀ g, ∀ v ∈ E, R g v ∈ E := by
    intro g v hv
    rw [Module.End.mem_eigenspace_iff] at hv ⊢
    rw [hSR, hv, map_smul]
  have hfixE : ∀ v ∈ E, (∀ g, R g v = v) → v = 0 := by
    intro v hv hg
    rw [Module.End.mem_eigenspace_iff] at hv
    have h1 : S v = 0 := by
      simp only [hSdef, LinearMap.comp_apply, hfix v hg, map_zero]
    rw [h1] at hv
    rcases smul_eq_zero.mp hv.symm with h | h
    · exact absurd (Complex.ofReal_eq_zero.mp h) hl0.ne'
    · exact h
  have hdim : m ≤ Module.finrank ℂ E := finrank_ge_of_no_fixed m hm R E hE hinvE hfixE
  let b := stdOrthonormalBasis ℂ E
  have hu : Orthonormal ℂ (fun j => ((b j : E) : V)) :=
    b.orthonormal.comp_linearIsometry E.subtypeₗᵢ
  have hsum : ∑ j, ‖T ((b j : E) : V)‖ ^ 2 = lam * Module.finrank ℂ E := by
    have h1 : ∀ j, ‖T ((b j : E) : V)‖ ^ 2 = lam := by
      intro j
      rw [← hSre]
      have hm1 : S ((b j : E) : V) = (lam : ℂ) • ((b j : E) : V) :=
        Module.End.mem_eigenspace_iff.mp (b j).2
      rw [hm1, inner_smul_left, Complex.conj_ofReal]
      have hn : ‖((b j : E) : V)‖ = 1 := hu.1 j
      rw [inner_self_eq_norm_sq_to_K, hn]
      simp
    simp only [h1, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  have hlamC : lam * m ≤ C := by
    calc lam * m ≤ lam * Module.finrank ℂ E := by
          apply mul_le_mul_of_nonneg_left _ hl0.le; exact_mod_cast hdim
      _ = _ := hsum.symm
      _ ≤ C := hC _ _ hu
  calc (m : ℝ) * ‖T x‖ ^ 2 ≤ m * (lam * ‖x‖ ^ 2) :=
        mul_le_mul_of_nonneg_left (hle x) (Nat.cast_nonneg _)
    _ = (lam * m) * ‖x‖ ^ 2 := by ring
    _ ≤ C * ‖x‖ ^ 2 := mul_le_mul_of_nonneg_right hlamC (sq_nonneg _)


/-- The right regular representation of `G` on `ℓ²(G)`. -/
noncomputable def rightReg (G : Type u) [Group G] [Fintype G] :
    Representation ℂ G (EuclideanSpace ℂ G) where
  toFun h :=
    { toFun := fun f => WithLp.toLp 2 (fun x => f (x * h))
      map_add' := fun f g => by ext x; simp
      map_smul' := fun c f => by ext x; simp }
  map_one' := by ext f x; simp
  map_mul' := fun h k => by ext f x; simp [mul_assoc]

theorem rightReg_apply {G : Type u} [Group G] [Fintype G] (h : G) (f : EuclideanSpace ℂ G)
    (x : G) : rightReg G h f x = f (x * h) := rfl

/-- The kernel of convolution by `A`, with its mean removed. -/
noncomputable def kern {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G)
    (x y : G) : ℝ :=
  (if x * y⁻¹ ∈ A then 1 else 0) - (A.card : ℝ) / Fintype.card G

/-- Convolution by `A` minus its average. -/
noncomputable def convOp {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G) :
    EuclideanSpace ℂ G →ₗ[ℂ] EuclideanSpace ℂ G where
  toFun f := WithLp.toLp 2 (fun x => ∑ y, (kern A x y : ℂ) * f y)
  map_add' f g := by ext x; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    ext x; simp [Finset.mul_sum]; exact Finset.sum_congr rfl (fun y _ => by ring)

theorem convOp_apply {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G)
    (f : EuclideanSpace ℂ G) (x : G) : convOp A f x = ∑ y, (kern A x y : ℂ) * f y := rfl

theorem count_eq {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G) (x : G) :
    ∑ y : G, (if x * y⁻¹ ∈ A then (1 : ℝ) else 0) = A.card := by
  have := Equiv.sum_comp ((Equiv.inv G).trans (Equiv.mulLeft x))
    (fun z => if z ∈ A then (1 : ℝ) else 0)
  simp only [Equiv.trans_apply, Equiv.inv_apply, Equiv.coe_mulLeft] at this
  rw [this, Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter]

theorem kern_sum {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G) (x : G) :
    ∑ y, kern A x y = 0 := by
  have hn : (Fintype.card G : ℝ) ≠ 0 := by
    have := Fintype.card_pos (α := G); positivity
  simp only [kern, Finset.sum_sub_distrib, count_eq, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul]
  field_simp
  ring

theorem kern_sq_sum {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G) (x : G) :
    ∑ y, kern A x y ^ 2 = A.card - (A.card : ℝ) ^ 2 / Fintype.card G := by
  have hn : (Fintype.card G : ℝ) ≠ 0 := by
    have := Fintype.card_pos (α := G); positivity
  set α : ℝ := (A.card : ℝ) / Fintype.card G with hα
  have h1 : ∀ y, kern A x y ^ 2 =
      (1 - 2 * α) * (if x * y⁻¹ ∈ A then (1 : ℝ) else 0) + α ^ 2 := by
    intro y; simp only [kern, ← hα]; split_ifs <;> ring
  simp only [h1, Finset.sum_add_distrib, ← Finset.mul_sum, count_eq, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul]
  rw [hα]
  field_simp
  ring


variable {F : Type*} [Field F]

/-- The upper unipotent matrix with corner `t`. -/
def U (t : F) : SL(2, F) := ⟨!![1, t; 0, 1], by simp [Matrix.det_fin_two]⟩
/-- The lower unipotent matrix with corner `t`. -/
def L (t : F) : SL(2, F) := ⟨!![1, 0; t, 1], by simp [Matrix.det_fin_two]⟩
/-- The Weyl element. -/
def W : SL(2, F) := ⟨!![0, 1; -1, 0], by simp [Matrix.det_fin_two]⟩
/-- The diagonal matrix `diag(a, a⁻¹)`. -/
def D (a : F) (ha : a ≠ 0) : SL(2, F) := ⟨!![a, 0; 0, a⁻¹], by simp [Matrix.det_fin_two, ha]⟩

theorem U_coe (t : F) : ((U t : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![1, t; 0, 1] := rfl
theorem L_coe (t : F) : ((L t : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![1, 0; t, 1] := rfl
theorem W_coe : ((W : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![0, 1; -1, 0] := rfl
theorem D_coe (a : F) (ha : a ≠ 0) :
    ((D a ha : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![a, 0; 0, a⁻¹] := rfl

theorem U_mul (s t : F) : U s * U t = U (s + t) := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, U_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  ring

theorem U_zero : U (0 : F) = 1 := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_one, U_coe]
  fin_cases i <;> fin_cases j <;> simp

theorem U_pow (n : ℕ) : U (1 : F) ^ n = U (n : F) := by
  induction n with
  | zero => simp [U_zero]
  | succ n ih => rw [pow_succ, ih, U_mul]; push_cast; rfl

theorem L_mul_W (t : F) : L t * W = W * U (-t) := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, U_coe, L_coe, W_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem D_mul_U (a : F) (ha : a ≠ 0) : D a ha * U 1 = U (a ^ 2) * D a ha := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, U_coe, D_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  field_simp

theorem decomp (g : SL(2, F)) (hc : g.1 1 0 ≠ 0) :
    g = U ((g.1 0 0 - 1) / g.1 1 0) * L (g.1 1 0) * U ((g.1 1 1 - 1) / g.1 1 0) := by
  have hdet : g.1 0 0 * g.1 1 1 - g.1 0 1 * g.1 1 0 = 1 := by
    have := g.2; rwa [Matrix.det_fin_two] at this
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, U_coe, L_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · field_simp; ring
  · field_simp; linear_combination -hdet
  · field_simp; ring

theorem L_one_mul (g : SL(2, F)) : (L 1 * g).1 1 0 = g.1 0 0 + g.1 1 0 := by
  rw [Matrix.SpecialLinearGroup.coe_mul, L_coe]
  simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem L_neg_mul_L : L (-1 : F) * L 1 = 1 := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_one, L_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem hom_trivial {N : Type*} [Monoid N] (φ : SL(2, F) →* N) (hU : ∀ t, φ (U t) = 1) :
    ∀ g, φ g = 1 := by
  have hL : ∀ t, φ (L t) = 1 := by
    intro t
    have h1 : L t = W * U (-t) * W⁻¹ := by rw [← L_mul_W, mul_inv_cancel_right]
    rw [h1, map_mul, map_mul, hU, mul_one, ← map_mul, mul_inv_cancel, map_one]
  have hmain : ∀ g : SL(2, F), g.1 1 0 ≠ 0 → φ g = 1 := by
    intro g hc
    rw [decomp g hc, map_mul, map_mul, hU, hU, hL, one_mul, one_mul]
  intro g
  by_cases hc : g.1 1 0 = 0
  · have hdet : g.1 0 0 * g.1 1 1 - g.1 0 1 * g.1 1 0 = 1 := by
      have := g.2; rwa [Matrix.det_fin_two] at this
    have ha : g.1 0 0 ≠ 0 := by
      intro h; rw [h, hc] at hdet; simp at hdet
    have h1 : g = L (-1) * (L 1 * g) := by rw [← mul_assoc, L_neg_mul_L, one_mul]
    rw [h1, map_mul, hL, one_mul]
    apply hmain
    rw [L_one_mul, hc, add_zero]; exact ha
  · exact hmain g hc

#print axioms finrank_ge_of_no_fixed
#print axioms spectral_bound
#print axioms rightReg_apply
#print axioms convOp_apply
#print axioms count_eq
#print axioms kern_sum
#print axioms kern_sq_sum
#print axioms U_coe
#print axioms L_coe
#print axioms W_coe
#print axioms D_coe
#print axioms U_mul
#print axioms U_zero
#print axioms U_pow
#print axioms L_mul_W
#print axioms D_mul_U
#print axioms decomp
#print axioms L_one_mul
#print axioms L_neg_mul_L
#print axioms hom_trivial

end PFHelp

/-- Gowers's bound. Let `G` be a finite group of order `n` in which every nontrivial
irreducible complex representation has dimension at least `m`. If `A` is product-free
(no `a * b` with `a`, `b` in `A`, repeats allowed, lands back in `A`), then
`|A| < n / m^(1/3)`, stated here without roots as `|A|^3 * m < n^3`. -/
theorem product_free_card_cube_mul_min_dim_lt_card_cube
    {G : Type u} [Group G] [Fintype G] (m : ℕ)
    (hm : ∀ (V : Type u) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : Representation ℂ G V), ρ.IsIrreducible → ρ ≠ 1 → m ≤ Module.finrank ℂ V)
    (A : Finset G) (hA : ∀ a ∈ A, ∀ b ∈ A, a * b ∉ A) :
    A.card ^ 3 * m < Fintype.card G ^ 3 := by
  classical
  have hnpos : 0 < Fintype.card G := Fintype.card_pos
  rcases Nat.eq_zero_or_pos A.card with hA0 | hApos
  · rw [hA0]; simp; positivity
  set n : ℝ := (Fintype.card G : ℝ) with hn
  set a : ℝ := (A.card : ℝ) with ha
  have hn0 : 0 < n := by rw [hn]; exact_mod_cast hnpos
  have ha0 : 0 < a := by rw [ha]; exact_mod_cast hApos
  -- the spectral bound
  have hR : ∀ g (x y : EuclideanSpace ℂ G), inner ℂ (PFHelp.rightReg G g x) (PFHelp.rightReg G g y) = inner ℂ (x) (y) := by
    intro g x y
    simp only [PiLp.inner_apply, PFHelp.rightReg_apply]
    exact Equiv.sum_comp (Equiv.mulRight g) (fun i => inner ℂ (x i) (y i))
  have hT : ∀ g x, PFHelp.convOp A (PFHelp.rightReg G g x) = PFHelp.rightReg G g (PFHelp.convOp A x) := by
    intro g x
    ext z
    simp only [PFHelp.convOp_apply, PFHelp.rightReg_apply]
    conv_rhs => rw [← Equiv.sum_comp (Equiv.mulRight g)]
    refine Finset.sum_congr rfl (fun y _ => ?_)
    simp only [Equiv.coe_mulRight, PFHelp.kern, mul_inv_rev, mul_assoc, mul_inv_cancel_left]
  have hfix : ∀ v, (∀ g, PFHelp.rightReg G g v = v) → PFHelp.convOp A v = 0 := by
    intro v hv
    have hc : ∀ y, v y = v 1 := by
      intro y
      have := congrArg (fun f : EuclideanSpace ℂ G => f 1) (hv y)
      simpa [PFHelp.rightReg_apply] using this
    ext z
    simp only [PFHelp.convOp_apply, hc, ← Finset.sum_mul]
    rw [← Complex.ofReal_sum, PFHelp.kern_sum]
    simp
  have hC : ∀ (d : ℕ) (u : Fin d → EuclideanSpace ℂ G), Orthonormal ℂ u →
      ∑ j, ‖PFHelp.convOp A (u j)‖ ^ 2 ≤ n * a - a ^ 2 := by
    intro d u hu
    let k : G → EuclideanSpace ℂ G := fun x => WithLp.toLp 2 (fun y => (PFHelp.kern A x y : ℂ))
    have hk : ∀ x f, PFHelp.convOp A f x = inner ℂ (k x) (f) := by
      intro x f
      simp only [PFHelp.convOp_apply, PiLp.inner_apply, k]
      refine Finset.sum_congr rfl (fun y _ => ?_)
      simp [inner, mul_comm]
    have hknorm : ∀ x, ‖k x‖ ^ 2 = a - a ^ 2 / n := by
      intro x
      rw [EuclideanSpace.norm_sq_eq, ha, hn, ← PFHelp.kern_sq_sum A x]
      refine Finset.sum_congr rfl (fun y _ => ?_)
      simp [k, Complex.norm_real]
    calc ∑ j, ‖PFHelp.convOp A (u j)‖ ^ 2 = ∑ x, ∑ j, ‖inner ℂ (u j) (k x)‖ ^ 2 := by
          simp only [EuclideanSpace.norm_sq_eq, hk]
          rw [Finset.sum_comm]
          simp only [norm_inner_symm]
      _ ≤ ∑ x : G, ‖k x‖ ^ 2 := Finset.sum_le_sum (fun x _ => Orthonormal.sum_inner_products_le (k x) hu)
      _ = n * a - a ^ 2 := by
          simp only [hknorm, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← hn]
          field_simp
  let ind : EuclideanSpace ℂ G := WithLp.toLp 2 (fun y => if y ∈ A then (1 : ℂ) else 0)
  have key := PFHelp.spectral_bound m hm (PFHelp.rightReg G) hR (PFHelp.convOp A) hT hfix _ hC ind
  have hind : ‖ind‖ ^ 2 = a := by
    rw [EuclideanSpace.norm_sq_eq]
    simp only [ind]
    rw [ha]
    simp [apply_ite (fun z : ℂ => ‖z‖ ^ 2), Finset.sum_ite_mem]
  have hval : ∀ x ∈ A, PFHelp.convOp A ind x = -((a / n * a : ℝ) : ℂ) := by
    intro x hx
    simp only [PFHelp.convOp_apply, ind, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_mem, Finset.univ_inter]
    have : ∀ y ∈ A, PFHelp.kern A x y = -(a / n) := by
      intro y hy
      have hxy : x * y⁻¹ ∉ A := by
        intro h
        have := hA _ h y hy
        rw [inv_mul_cancel_right] at this
        exact this hx
      simp only [PFHelp.kern, hxy, ↓reduceIte, zero_sub]
      rfl
    rw [Finset.sum_congr rfl (fun y hy => by rw [this y hy])]
    simp [ha]
    ring
  have hlow : a * (a / n * a) ^ 2 ≤ ‖PFHelp.convOp A ind‖ ^ 2 := by
    rw [EuclideanSpace.norm_sq_eq]
    calc a * (a / n * a) ^ 2 = ∑ x ∈ A, ‖PFHelp.convOp A ind x‖ ^ 2 := by
          rw [Finset.sum_congr rfl (fun x hx => by rw [hval x hx])]
          simp only [norm_neg, Complex.norm_real, Real.norm_eq_abs, sq_abs, Finset.sum_const,
            nsmul_eq_mul, ← ha]
      _ ≤ ∑ x, ‖PFHelp.convOp A ind x‖ ^ 2 :=
          Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
            (fun _ _ _ => sq_nonneg _)
  rw [hind] at key
  have h1 : (m : ℝ) * (a * (a / n * a) ^ 2) ≤ (n * a - a ^ 2) * a :=
    le_trans (mul_le_mul_of_nonneg_left hlow (Nat.cast_nonneg _)) key
  have h2 : (m : ℝ) * a ^ 3 * a ^ 2 ≤ n ^ 2 * (n - a) * a ^ 2 := by
    have : (m : ℝ) * (a * (a / n * a) ^ 2) = (m : ℝ) * a ^ 3 * a ^ 2 / n ^ 2 := by
      field_simp
    rw [this, div_le_iff₀ (by positivity)] at h1
    nlinarith
  have h3 : (m : ℝ) * a ^ 3 ≤ n ^ 2 * (n - a) := le_of_mul_le_mul_right h2 (by positivity)
  have h6 : 0 < n ^ 2 * a := by positivity
  have h4 : (m : ℝ) * a ^ 3 < n ^ 3 := by nlinarith [h6]
  have h5 : ((A.card ^ 3 * m : ℕ) : ℝ) < ((Fintype.card G ^ 3 : ℕ) : ℝ) := by
    push_cast; rw [← ha, ← hn]; linarith
  exact_mod_cast h5

/-- Erdős's sum-free subset theorem. Every nonempty finite set `S` of nonzero integers
has a sum-free subset `T` (no `a + b` with `a`, `b` in `T`, repeats allowed, lies in `T`)
holding more than a third of the members of `S`. -/
theorem erdos_sum_free_subset_gt_third (S : Finset ℤ) (hS : S.Nonempty)
    (h0 : ∀ s ∈ S, s ≠ 0) :
    ∃ T ⊆ S, (∀ a ∈ T, ∀ b ∈ T, a + b ∉ T) ∧ S.card < 3 * T.card := by
  classical
  set M : ℕ := ∏ s ∈ S, s.natAbs with hM
  have hMpos : 0 < M := Finset.prod_pos (fun s hs => Int.natAbs_pos.mpr (h0 s hs))
  set k : ℕ := M - 1 with hk
  have hkM : k + 1 = M := by omega
  have : NeZero (3 * k + 2) := ⟨by omega⟩
  have hunit : ∀ s ∈ S, ∃ q : ZMod (3 * k + 2), (s : ZMod (3 * k + 2)) * q = 1 := by
    intro s hs
    have hdvd : (s.natAbs : ℤ) ∣ (M : ℤ) :=
      Int.natCast_dvd_natCast.mpr (Finset.dvd_prod_of_mem _ hs)
    obtain ⟨q, hq⟩ : s ∣ (M : ℤ) := Int.natAbs_dvd.mp hdvd
    refine ⟨((3 * q : ℤ) : ZMod (3 * k + 2)), ?_⟩
    have h1 : ((s * (3 * q) : ℤ) : ZMod (3 * k + 2)) = 1 := by
      rw [show s * (3 * q) = 3 * (M : ℤ) by rw [hq]; ring, ← hkM]
      have h2 : ((3 * k + 2 : ℕ) : ZMod (3 * k + 2)) = 0 := ZMod.natCast_self _
      push_cast at h2 ⊢
      linear_combination h2
    rw [← Int.cast_mul]; exact h1
  let I : Finset (ZMod (3 * k + 2)) := (Finset.Icc (k + 1) (2 * k + 1)).image (fun n : ℕ => (n : ZMod (3 * k + 2)))
  have hI : ∀ z : ZMod (3 * k + 2), z ∈ I ↔ k + 1 ≤ z.val ∧ z.val ≤ 2 * k + 1 := by
    intro z
    simp only [I, Finset.mem_image, Finset.mem_Icc]
    constructor
    · rintro ⟨n, ⟨h1, h2⟩, rfl⟩
      rw [ZMod.val_natCast_of_lt (by omega)]
      exact ⟨h1, h2⟩
    · rintro ⟨h1, h2⟩
      exact ⟨z.val, ⟨h1, h2⟩, ZMod.natCast_zmod_val z⟩
  have hIcard : I.card = k + 1 := by
    rw [Finset.card_image_of_injOn]
    · simp; omega
    · intro a ha b hb hab
      simp only [Finset.coe_Icc, Set.mem_Icc] at ha hb
      have := congrArg ZMod.val hab
      simp only at this
      rwa [ZMod.val_natCast_of_lt (by omega), ZMod.val_natCast_of_lt (by omega)] at this
  have hIfree : ∀ u ∈ I, ∀ v ∈ I, u + v ∉ I := by
    intro u hu v hv huv
    rw [hI] at hu hv huv
    rw [ZMod.val_add] at huv
    by_cases hlt : u.val + v.val < 3 * k + 2
    · rw [Nat.mod_eq_of_lt hlt] at huv; omega
    · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)] at huv; omega
  let T : ZMod (3 * k + 2) → Finset ℤ := fun x => S.filter (fun s => x * (s : ZMod (3 * k + 2)) ∈ I)
  have hsum : ∑ x, (T x).card = S.card * (k + 1) := by
    simp only [T, Finset.card_filter]
    rw [Finset.sum_comm]
    rw [Finset.card_eq_sum_ones, Finset.sum_mul]
    refine Finset.sum_congr rfl (fun s hs => ?_)
    obtain ⟨q, hq⟩ := hunit s hs
    have hbij : Function.Bijective (fun x : ZMod (3 * k + 2) => x * (s : ZMod (3 * k + 2))) := by
      constructor
      · intro x y hxy
        simp only at hxy
        calc x = x * s * q := by rw [mul_assoc, hq, mul_one]
          _ = y * s * q := by rw [hxy]
          _ = y := by rw [mul_assoc, hq, mul_one]
      · intro y
        exact ⟨y * q, by simp only; rw [mul_assoc, mul_comm q, hq, mul_one]⟩
    rw [Fintype.sum_bijective _ hbij (fun x => if x * (s : ZMod (3 * k + 2)) ∈ I then 1 else 0)
      (fun y => if y ∈ I then 1 else 0) (fun x => rfl)]
    rw [Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter, hIcard]
    simp
  by_contra hcon
  push Not at hcon
  have hle : ∀ x, 3 * (T x).card ≤ S.card := by
    intro x
    apply hcon (T x) (Finset.filter_subset _ _)
    intro a ha b hb hab
    simp only [T, Finset.mem_filter] at ha hb hab
    apply hIfree _ ha.2 _ hb.2
    have := hab.2
    push_cast at this
    rwa [mul_add] at this
  have h3 : 3 * ∑ x, (T x).card ≤ (3 * k + 2) * S.card := by
    rw [Finset.mul_sum]
    calc ∑ x, 3 * (T x).card ≤ ∑ _x : ZMod (3 * k + 2), S.card := Finset.sum_le_sum (fun x _ => hle x)
      _ = (3 * k + 2) * S.card := by simp [ZMod.card]
  rw [hsum] at h3
  have := hS.card_pos
  nlinarith

/-- Frobenius's bound. For a prime `p`, every nontrivial irreducible finite-dimensional
complex representation of `PSL(2, p)` has dimension at least `(p - 1)/2`. -/
theorem psl_two_irreducible_dim_ge_half_pred (p : ℕ) [Fact p.Prime]
    {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ PSL(2, ZMod p) V) (hirr : ρ.IsIrreducible) (hnt : ρ ≠ 1) :
    (p - 1) / 2 ≤ Module.finrank ℂ V := by
  classical
  have hp : p.Prime := Fact.out
  let ρ' : SL(2, ZMod p) →* Module.End ℂ V := ρ.comp (QuotientGroup.mk' _)
  have hUt : ∀ t : ZMod p, PFHelp.U t = PFHelp.U (1 : ZMod p) ^ t.val := by
    intro t; rw [PFHelp.U_pow, ZMod.natCast_zmod_val]
  set A := ρ' (PFHelp.U 1) with hAdef
  have hA : A ≠ 1 := by
    intro h
    apply hnt
    have htriv := PFHelp.hom_trivial ρ' (fun t => by rw [hUt, map_pow, ← hAdef, h, one_pow])
    refine MonoidHom.ext (fun q => ?_)
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    exact htriv g
  have hAp : A ^ p = 1 := by
    rw [hAdef, ← map_pow, PFHelp.U_pow, ZMod.natCast_self, PFHelp.U_zero, map_one]
  set Q : Module.End ℂ V := ∑ i ∈ Finset.range p, A ^ i with hQ
  have hQA : Q * (A - 1) = 0 := by rw [hQ, geom_sum_mul, hAp, sub_self]
  have hcomm : Q * A = A * Q := by
    rw [hQ, Finset.sum_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => (pow_mul_comm' A i))
  obtain ⟨v, hv⟩ : ∃ v, A v ≠ v := by
    by_contra h
    push Not at h
    exact hA (LinearMap.ext (fun v => by simpa using h v))
  have hK : ∀ x ∈ LinearMap.ker Q, A x ∈ LinearMap.ker Q := by
    intro x hx
    rw [LinearMap.mem_ker] at hx ⊢
    rw [← Module.End.mul_apply, hcomm, Module.End.mul_apply, hx, map_zero]
  have hnontriv : Nontrivial (LinearMap.ker Q) := by
    refine ⟨⟨⟨A v - v, ?_⟩, 0, ?_⟩⟩
    · rw [LinearMap.mem_ker]
      have := congrArg (fun f : Module.End ℂ V => f v) hQA
      simpa [Module.End.mul_apply] using this
    · intro h
      apply hv
      have := congrArg Subtype.val h
      simpa [sub_eq_zero] using this
  obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue (A.restrict hK)
  obtain ⟨w, hw⟩ := hμ.exists_hasEigenvector
  have hAw : A (w : V) = μ • (w : V) := by
    have := congrArg Subtype.val hw.apply_eq_smul
    simpa using this
  have hw0 : (w : V) ≠ 0 := by
    intro h; exact hw.2 (Subtype.ext h)
  have hQw : Q (w : V) = 0 := w.2
  have hpow : ∀ n : ℕ, (A ^ n) (w : V) = μ ^ n • (w : V) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, hAw, smul_smul, pow_succ]
  have hμp : μ ^ p = 1 := by
    have h1 := hpow p
    rw [hAp, Module.End.one_apply] at h1
    have h2 : (μ ^ p - 1) • (w : V) = 0 := by rw [sub_smul, ← h1, one_smul, sub_self]
    rcases smul_eq_zero.mp h2 with h | h
    · exact sub_eq_zero.mp h
    · exact absurd h hw0
  have hμ1 : μ ≠ 1 := by
    intro h1
    have : Q (w : V) = (p : ℂ) • (w : V) := by
      show (∑ i ∈ Finset.range p, A ^ i) (w : V) = _
      rw [LinearMap.sum_apply]
      simp_rw [hpow, h1, one_pow, one_smul, Finset.sum_const, Finset.card_range]
      rw [Nat.cast_smul_eq_nsmul]
    rw [hQw] at this
    rcases smul_eq_zero.mp this.symm with h | h
    · exact hp.ne_zero (by exact_mod_cast h)
    · exact hw0 h
  have horder : orderOf μ = p := orderOf_eq_prime hμp hμ1
  have hinj : Function.Injective (fun c : ZMod p => μ ^ c.val) := by
    intro c d hcd
    simp only at hcd
    exact ZMod.val_injective _
      ((IsPrimitiveRoot.iff_orderOf.mpr horder).pow_inj (ZMod.val_lt c) (ZMod.val_lt d) hcd)
  have heig : ∀ (a : ZMod p) (ha : a ≠ 0),
      A.HasEigenvector (μ ^ (a ^ 2).val) (ρ' (PFHelp.D a ha)⁻¹ (w : V)) := by
    intro a ha
    have hgrp : PFHelp.U 1 * (PFHelp.D a ha)⁻¹ = (PFHelp.D a ha)⁻¹ * PFHelp.U (a ^ 2) := by
      rw [eq_inv_mul_iff_mul_eq, ← mul_assoc, PFHelp.D_mul_U, mul_inv_cancel_right]
    rw [Module.End.hasEigenvector_iff, Module.End.mem_eigenspace_iff]
    refine ⟨?_, ?_⟩
    · rw [hAdef, ← Module.End.mul_apply, ← map_mul, hgrp, map_mul, Module.End.mul_apply,
        hUt (a ^ 2), map_pow, ← hAdef, hpow, map_smul]
    · intro h
      apply hw0
      have : ρ' (PFHelp.D a ha) (ρ' (PFHelp.D a ha)⁻¹ (w : V)) = (w : V) := by
        rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]
      rw [← this, h, map_zero]
  set Sq : Finset (ZMod p) := (Finset.univ.filter (fun a : ZMod p => a ≠ 0)).image (fun a => a ^ 2)
    with hSq
  have hch : ∀ c : Sq, ∃ a : ZMod p, ∃ ha : a ≠ 0, a ^ 2 = c.1 := by
    intro c
    obtain ⟨a, ha, hac⟩ := Finset.mem_image.mp c.2
    exact ⟨a, (Finset.mem_filter.mp ha).2, hac⟩
  choose f hf hfc using hch
  have hli : LinearIndependent ℂ (fun c : Sq => ρ' (PFHelp.D (f c) (hf c))⁻¹ (w : V)) := by
    apply Module.End.eigenvectors_linearIndependent' A (fun c : Sq => μ ^ (c.1).val)
      (hinj.comp Subtype.val_injective)
    intro c
    have := heig (f c) (hf c)
    rwa [hfc c] at this
  have hcard : Sq.card ≤ Module.finrank ℂ V := by
    have := hli.fintype_card_le_finrank
    simpa using this
  have hsq : p - 1 ≤ 2 * Sq.card := by
    have h1 : (Finset.univ.filter (fun a : ZMod p => a ≠ 0)).card = p - 1 := by
      rw [Finset.filter_ne', Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
        ZMod.card]
    rw [← h1]
    apply Finset.card_le_mul_card_image
    intro b hb
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hb
    calc (Finset.filter (fun a => a ^ 2 = y ^ 2) (Finset.univ.filter (fun a : ZMod p => a ≠ 0))).card
        ≤ ({y, -y} : Finset (ZMod p)).card := by
          apply Finset.card_le_card
          intro a ha
          rw [Finset.mem_filter] at ha
          rcases sq_eq_sq_iff_eq_or_eq_neg.mp ha.2 with h | h <;> simp [h]
      _ ≤ 2 := Finset.card_le_two
  omega

-- The middle third {3, 4, 5} of Z mod 9 is sum-free.
example : ∀ a ∈ ({3, 4, 5} : Finset (ZMod 9)), ∀ b ∈ ({3, 4, 5} : Finset (ZMod 9)),
    a + b ∉ ({3, 4, 5} : Finset (ZMod 9)) := by decide

-- The closed middle third {3, 4, 5, 6} of Z mod 9 is not: 3 + 3 = 6.
example : ¬ ∀ a ∈ ({3, 4, 5, 6} : Finset (ZMod 9)), ∀ b ∈ ({3, 4, 5, 6} : Finset (ZMod 9)),
    a + b ∉ ({3, 4, 5, 6} : Finset (ZMod 9)) := by decide

-- The five odd residues of Z mod 10 are sum-free, beating the middle third's 3.
example : ∀ a ∈ ({1, 3, 5, 7, 9} : Finset (ZMod 10)), ∀ b ∈ ({1, 3, 5, 7, 9} : Finset (ZMod 10)),
    a + b ∉ ({1, 3, 5, 7, 9} : Finset (ZMod 10)) := by decide

-- Erdős with p = 101 on ten Fibonacci numbers: 340 hits in the block 34..67 over x = 1..100.
example : ((Finset.Ico 1 101).sum fun x =>
    (({1, 2, 3, 5, 8, 13, 21, 34, 55, 89} : Finset ℕ).filter
      fun b => x * b % 101 ∈ Finset.Icc 34 67).card) = 340 := by decide

-- The multiplier x = 12 keeps 3, 5, 13, 21, 55, 89, and they are sum-free.
example : (({1, 2, 3, 5, 8, 13, 21, 34, 55, 89} : Finset ℕ).filter
    fun b => 12 * b % 101 ∈ Finset.Icc 34 67) = {3, 5, 13, 21, 55, 89} := by decide
example : ∀ a ∈ ({3, 5, 13, 21, 55, 89} : Finset ℤ), ∀ b ∈ ({3, 5, 13, 21, 55, 89} : Finset ℤ),
    a + b ∉ ({3, 5, 13, 21, 55, 89} : Finset ℤ) := by decide

-- The exhaustive best subset of the ten, 1, 3, 5, 13, 21, 55, 89, is sum-free.
example : ∀ a ∈ ({1, 3, 5, 13, 21, 55, 89} : Finset ℤ),
    ∀ b ∈ ({1, 3, 5, 13, 21, 55, 89} : Finset ℤ),
    a + b ∉ ({1, 3, 5, 13, 21, 55, 89} : Finset ℤ) := by decide

-- PSL(2, 101) has 101 (101^2 - 1)/2 = 515,100 elements, and (101 - 1)/2 = 50.
example : 101 * (101 ^ 2 - 1) / 2 = 515100 ∧ (101 - 1) / 2 = 50 := by norm_num

-- The squares a^2 mod 101 for a = 1..100 take 50 distinct values.
set_option maxRecDepth 20000 in
example : ((Finset.Ico 1 101).image fun a => a * a % 101).card = 50 := by decide

-- Gowers's cap for PSL(2, 101) with m = 50: 139,819 fits under 515,100 / 50^(1/3), 139,820 does not.
example : 139819 ^ 3 * 50 < 515100 ^ 3 ∧ ¬ (139820 ^ 3 * 50 < 515100 ^ 3) := by norm_num

-- The coset of the upper-triangular subgroup has 515,100 / 102 = 5,050 elements.
example : 515100 / 102 = 5050 ∧ 515100 % 102 = 0 := by norm_num

#print axioms product_free_card_cube_mul_min_dim_lt_card_cube
#print axioms erdos_sum_free_subset_gt_third
#print axioms psl_two_irreducible_dim_ge_half_pred
