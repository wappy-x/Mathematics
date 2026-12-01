-- Complexes in an abelian category: a short exact sequence of chain complexes gives a long exact homology sequence, and a chain map is a quasi-isomorphism exactly when its mapping cone is exact.
import Mathlib.Algebra.Homology.HomotopyCofiber
import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.QuasiIso
import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.Interval
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Homology.CochainComplexOpposite
import Mathlib.Algebra.Homology.HomotopyCategory.Acyclic
import Mathlib.Algebra.Homology.HomotopyCategory.Pretriangulated

open CategoryTheory CategoryTheory.Limits

variable {C : Type*} [Category C] [Abelian C]

theorem cochain_quasiIso_iff_acyclic {K L : CochainComplex C ℤ} (φ : K ⟶ L) :
    QuasiIso φ ↔ (HomologicalComplex.homotopyCofiber φ).Acyclic := by
  have := (HomotopyCategory.subcategoryAcyclic C).trW_iff_of_distinguished _
    (HomotopyCategory.mappingCone_triangleh_distinguished φ)
  rw [← HomotopyCategory.quasiIso_eq_trW_subcategoryAcyclic] at this
  dsimp [CochainComplex.mappingCone.triangleh] at this
  rw [HomotopyCategory.quotient_map_mem_quasiIso_iff,
    HomotopyCategory.quotient_obj_mem_subcategoryAcyclic_iff_acyclic,
    HomologicalComplex.mem_quasiIso_iff] at this
  exact this

open HomologicalComplex in
theorem chain_cochain_quasiIso_iff {P Q : ChainComplex C ℤ} (f : P ⟶ Q) :
    QuasiIso f ↔ QuasiIso (restrictionMap f ComplexShape.embeddingUpIntDownInt) := by
  rw [quasiIso_iff, quasiIso_iff]
  constructor
  · intro h n
    have := h (-n)
    rw [quasiIsoAt_iff' f (-(n-1)) (-n) (-(n+1)) (by simp; omega) (by simp; omega)] at this
    rw [quasiIsoAt_iff' _ (n-1) n (n+1) (by simp) (by simp)]
    exact this
  · intro h n
    obtain ⟨m, rfl⟩ : ∃ m, n = -m := ⟨-n, by simp⟩
    have := h m
    rw [quasiIsoAt_iff' _ (m-1) m (m+1) (by simp) (by simp)] at this
    rw [quasiIsoAt_iff' f (-(m-1)) (-m) (-(m+1)) (by simp; omega) (by simp; omega)]
    exact this

open HomologicalComplex in
theorem chain_cochain_acyclic_iff (K : ChainComplex C ℤ) :
    K.Acyclic ↔ (K.restriction ComplexShape.embeddingUpIntDownInt).Acyclic := by
  constructor
  · intro h n
    have := h (-n)
    rw [exactAt_iff' K (-(n-1)) (-n) (-(n+1)) (by simp; omega) (by simp; omega)] at this
    rw [exactAt_iff' _ (n-1) n (n+1) (by simp) (by simp)]
    exact this
  · intro h n
    obtain ⟨m, rfl⟩ : ∃ m, n = -m := ⟨-n, by simp⟩
    have := h m
    rw [exactAt_iff' _ (m-1) m (m+1) (by simp) (by simp)] at this
    rw [exactAt_iff' K (-(m-1)) (-m) (-(m+1)) (by simp; omega) (by simp; omega)]
    exact this

open HomologicalComplex homotopyCofiber in
set_option linter.unusedSimpArgs false in
theorem chain_cone_iso_exists {P Q : ChainComplex C ℤ} (f : P ⟶ Q) :
    Nonempty ((homotopyCofiber f).restriction ComplexShape.embeddingUpIntDownInt ≅
      homotopyCofiber (restrictionMap f ComplexShape.embeddingUpIntDownInt)) := by
  set φ' := restrictionMap f ComplexShape.embeddingUpIntDownInt
  have hrel : ∀ n : ℤ, (ComplexShape.down ℤ).Rel (-n) (-(n+1)) := fun n => by
    show -(n+1) + 1 = -n
    omega
  have hup : ∀ n : ℤ, (ComplexShape.up ℤ).Rel n (n+1) := fun n => rfl
  let rP : ∀ n : ℤ, (P.restriction ComplexShape.embeddingUpIntDownInt).X n ≅ P.X (-n) :=
    fun n => P.restrictionXIso _ rfl
  let rQ : ∀ n : ℤ, (Q.restriction ComplexShape.embeddingUpIntDownInt).X n ≅ Q.X (-n) :=
    fun n => Q.restrictionXIso _ rfl
  let isoX : ∀ n : ℤ, homotopyCofiber.X f (-n) ≅ homotopyCofiber.X φ' n := fun n =>
    { hom := fstX f (-n) (-(n+1)) (hrel n) ≫ (rP (n+1)).inv ≫ inlX φ' (n+1) n (hup n) +
        sndX f (-n) ≫ (rQ n).inv ≫ inrX φ' n
      inv := fstX φ' n (n+1) (hup n) ≫ (rP (n+1)).hom ≫ inlX f (-(n+1)) (-n) (hrel n) +
        sndX φ' n ≫ (rQ n).hom ≫ inrX f (-n)
      hom_inv_id := by
        apply ext_from_X f (-(n+1)) (-n) (hrel n)
        · simp
        · simp
      inv_hom_id := by
        apply ext_from_X φ' (n+1) n (hup n)
        · simp
        · simp }
  have h1 : ∀ n : ℤ, inlX f (-(n+1)) (-n) (hrel n) ≫ (isoX n).hom =
      (rP (n+1)).inv ≫ inlX φ' (n+1) n (hup n) := fun n => by simp [isoX]
  have h2 : ∀ n : ℤ, inrX f (-n) ≫ (isoX n).hom = (rQ n).inv ≫ inrX φ' n :=
    fun n => by simp [isoX]
  have h3 : ∀ n : ℤ, (isoX n).hom ≫ fstX φ' n (n+1) (hup n) =
      fstX f (-n) (-(n+1)) (hrel n) ≫ (rP (n+1)).inv := fun n => by simp [isoX]
  have h4 : ∀ n : ℤ, (isoX n).hom ≫ sndX φ' n = sndX f (-n) ≫ (rQ n).inv :=
    fun n => by simp [isoX]
  refine ⟨Hom.isoOfComponents isoX ?_⟩
  intro i j hij
  obtain rfl : j = i + 1 := hij.symm
  have hrel' : (ComplexShape.down ℤ).Rel (-(i+1)) (-(i+1+1)) := hrel (i+1)
  change (isoX i).hom ≫ homotopyCofiber.d φ' i (i+1) =
    homotopyCofiber.d f (-i) (-(i+1)) ≫ (isoX (i+1)).hom
  apply ext_from_X f (-(i+1)) (-i) (hrel i) <;> apply ext_to_X φ' (i+1) (i+1+1) (hup (i+1)) <;>
  · simp only [Category.assoc, d_fstX φ' i (i+1) (i+1+1) (hup i) (hup (i+1)),
      d_sndX φ' i (i+1) (hup i),
      inlX_d_assoc f (-i) (-(i+1)) (-(i+1+1)) (hrel i) hrel', inrX_d_assoc,
      reassoc_of% (h1 i), reassoc_of% (h1 (i+1)), reassoc_of% (h2 i), reassoc_of% (h2 (i+1)),
      reassoc_of% (h3 (i+1)), reassoc_of% (h4 i), reassoc_of% (h4 (i+1)),
      Preadditive.comp_neg, Preadditive.neg_comp, Preadditive.add_comp,
      Preadditive.comp_add, inlX_fstX_assoc, inrX_fstX_assoc, inlX_sndX_assoc, inrX_sndX_assoc,
      inlX_fstX, inrX_fstX, inlX_sndX, inrX_sndX, zero_comp, comp_zero, Category.comp_id,
      add_zero, zero_add, neg_zero]
    all_goals simp [rP, rQ, restrictionXIso, φ']

#print axioms cochain_quasiIso_iff_acyclic
#print axioms chain_cochain_quasiIso_iff
#print axioms chain_cochain_acyclic_iff
#print axioms chain_cone_iso_exists

/-- The cone criterion. In an abelian category, let `f : P ⟶ Q` be a chain map between
complexes indexed by the integers, with differentials lowering the degree by one. Its mapping
cone has `P_(n-1) ⊕ Q_n` in degree `n` and differential `d(p, q) = (-d p, f p + d q)`
(Mathlib's `homotopyCofiber`). Then `f` induces an isomorphism on homology in every degree
exactly when the cone is exact in every degree. -/
theorem quasiIso_iff_mappingCone_acyclic {P Q : ChainComplex C ℤ} (f : P ⟶ Q) :
    QuasiIso f ↔ (HomologicalComplex.homotopyCofiber f).Acyclic := by
  rw [chain_cochain_quasiIso_iff f, cochain_quasiIso_iff_acyclic,
    chain_cochain_acyclic_iff (HomologicalComplex.homotopyCofiber f)]
  obtain ⟨e⟩ := chain_cone_iso_exists f
  exact ⟨fun h n => (h n).of_iso e.symm, fun h n => (h n).of_iso e⟩

/-- The long exact sequence of homology. A short exact sequence of chain complexes
`0 → A → B → C → 0` in an abelian category has, in each degree `n`, a connecting map
`δ : H_n(C) → H_(n-1)(A)` such that `H_n(A) → H_n(B) → H_n(C) → H_(n-1)(A) → H_(n-1)(B)`
is exact at `H_n(B)`, at `H_n(C)` and at `H_(n-1)(A)`. -/
theorem homology_long_exact_sequence (S : ShortComplex (ChainComplex C ℤ))
    (hS : S.ShortExact) (n : ℤ) :
    ∃ (δ : S.X₃.homology n ⟶ S.X₁.homology (n - 1))
      (w₂ : HomologicalComplex.homologyMap S.g n ≫ δ = 0)
      (w₃ : δ ≫ HomologicalComplex.homologyMap S.f (n - 1) = 0),
      (ShortComplex.mk (HomologicalComplex.homologyMap S.f n)
        (HomologicalComplex.homologyMap S.g n)
        (by rw [← HomologicalComplex.homologyMap_comp, S.zero,
          HomologicalComplex.homologyMap_zero])).Exact ∧
      (ShortComplex.mk _ _ w₂).Exact ∧ (ShortComplex.mk _ _ w₃).Exact := by
  have h : (ComplexShape.down ℤ).Rel n (n - 1) := by simp
  exact ⟨hS.δ n (n - 1) h, hS.comp_δ n (n - 1) h, hS.δ_comp n (n - 1) h,
    hS.homology_exact₂ n, hS.homology_exact₃ n (n - 1) h, hS.homology_exact₁ n (n - 1) h⟩

/-- No map goes back from the parity bit to the whole numbers: the only additive map
`ℤ/2 → ℤ` is zero. So the quasi-isomorphism from `ℤ --2--> ℤ` to `ℤ/2` has no chain map back
except zero, hence no homotopy inverse, and the cone `ℤ → ℤ → ℤ/2` has no contraction. -/
theorem zmod_two_to_int_hom_eq_zero (g : ZMod 2 →+ ℤ) : g = 0 := by
  have h : g 1 + g 1 = 0 := by
    rw [← map_add]
    have : (1 + 1 : ZMod 2) = 0 := by decide
    rw [this, map_zero]
  refine AddMonoidHom.ext fun x => ?_
  rw [AddMonoidHom.zero_apply]
  fin_cases x
  · exact map_zero g
  · change g 1 = 0
    omega

-- The cone of the example: `d_1 ∘ d_2` sends `a` to `-2a mod 2`, which is zero, checked on -12..12.
example : ∀ a ∈ Finset.Icc (-12 : ℤ) 12, ((-2 * a : ℤ) : ZMod 2) = 0 := by decide

-- Exact in degree 1: every `x` in -12..12 killed by "mod 2" is `-2y` for some `y` in -6..6.
example : ∀ x ∈ Finset.Icc (-12 : ℤ) 12, ((x : ℤ) : ZMod 2) = 0 →
    ∃ y ∈ Finset.Icc (-6 : ℤ) 6, -2 * y = x := by decide

-- Exact in degree 2: "times -2" kills only 0 (window -12..12).
example : (Finset.Icc (-12 : ℤ) 12).filter (fun x => -2 * x = 0) = {0} := by decide

-- Maps back: the only `y` in -6..6 with `2y = 0` is 0.
example : (Finset.Icc (-6 : ℤ) 6).filter (fun y => 2 * y = 0) = {0} := by decide

-- Dropping the minus sign: the cone of the identity of P has `d_1 d_2 = 2 * 2 = 4`, not 0.
example : (2 : ℤ) * 2 = 4 := by norm_num

-- The house ring: "times x" on F2[x]/(x^2), in the basis 1, x, squares to zero.
example : (!![0, 0; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 2)) * !![0, 0; 1, 0] = 0 := by decide

#print axioms quasiIso_iff_mappingCone_acyclic
#print axioms homology_long_exact_sequence
#print axioms zmod_two_to_int_hom_eq_zero
