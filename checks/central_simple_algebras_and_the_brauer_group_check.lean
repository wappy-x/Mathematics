-- Central simple algebras and the Brauer group: a central simple algebra becomes a matrix ring over a finite extension field, so its dimension is a square, its automorphisms are conjugations, and Br(R) has two classes while Br(F_q) has one.
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Central.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Basic.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.RingTheory.SimpleRing.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib

open scoped TensorProduct Quaternion

universe u v

section
variable (k : Type*) [Field k] (A B : Type*) [Ring A] [Ring B] [Algebra k A] [Algebra k B]

theorem tensor_left_mul_equivFinsupp {κ : Type*} [DecidableEq κ] (β : Module.Basis κ k B)
    (a : A) (x : A ⊗[k] B) (i : κ) :
    TensorProduct.equivFinsuppOfBasisRight β ((a ⊗ₜ[k] (1 : B)) * x) i =
      a * TensorProduct.equivFinsuppOfBasisRight β x i := by
  induction x using TensorProduct.inductionOn with
  | tmul m n => simp [Algebra.TensorProduct.tmul_mul_tmul]
  | add y z hy hz => simp [mul_add, hy, hz]

theorem tensor_right_mul_equivFinsupp {κ : Type*} [DecidableEq κ] (β : Module.Basis κ k B)
    (c : A) (x : A ⊗[k] B) (i : κ) :
    TensorProduct.equivFinsuppOfBasisRight β (x * (c ⊗ₜ[k] (1 : B))) i =
      TensorProduct.equivFinsuppOfBasisRight β x i * c := by
  induction x using TensorProduct.inductionOn with
  | tmul m n => simp [Algebra.TensorProduct.tmul_mul_tmul]
  | add y z hy hz => simp [add_mul, hy, hz]

theorem isSimpleRing_tensor_of_isCentral [Algebra.IsCentral k A] [IsSimpleRing A]
    [IsSimpleRing B] : IsSimpleRing (A ⊗[k] B) := by
  classical
  let β := Module.Basis.ofVectorSpace k B
  let e := TensorProduct.equivFinsuppOfBasisRight (M := A) β
  have he0 : ∀ y : A ⊗[k] B, e y = 0 → y = 0 := fun y hy => by
    simpa using congrArg e.symm hy
  have hnt : Nontrivial (A ⊗[k] B) := by
    obtain ⟨i, hi⟩ : ∃ i, β.repr 1 i ≠ 0 := by
      by_contra! h
      exact one_ne_zero (β.repr.injective (by ext i; simp [h i]))
    refine ⟨⟨1, 0, fun h => ?_⟩⟩
    have := congrArg (fun y => e y i) h
    simp only [Algebra.TensorProduct.one_def, e,
      TensorProduct.equivFinsuppOfBasisRight_apply_tmul_apply, map_zero,
      Finsupp.coe_zero, Pi.zero_apply] at this
    exact hi (by simpa using this)
  have hL : ∀ (a : A) (y : A ⊗[k] B) i, e ((a ⊗ₜ[k] (1 : B)) * y) i = a * e y i :=
    tensor_left_mul_equivFinsupp k A B β
  have hR : ∀ (a : A) (y : A ⊗[k] B) i, e (y * (a ⊗ₜ[k] (1 : B))) i = e y i * a :=
    tensor_right_mul_equivFinsupp k A B β
  have hsymm : ∀ f, e.symm f = f.sum fun i m => m ⊗ₜ[k] β i :=
    TensorProduct.equivFinsuppOfBasisRight_symm_apply β
  clear_value e
  refine IsSimpleRing.of_eq_bot_or_eq_top fun I => ?_
  by_cases hbot : I = ⊥
  · exact Or.inl hbot
  right
  have hex : ∃ n, ∃ x ∈ I, x ≠ 0 ∧ (e x).support.card = n := by
    by_contra! h
    apply hbot
    ext y
    rw [TwoSidedIdeal.mem_bot]
    exact ⟨fun hy => by by_contra hy0; exact h _ y hy hy0 rfl, fun hy => hy ▸ I.zero_mem⟩
  obtain ⟨x, hxI, hx0, hxn⟩ := Nat.find_spec hex
  have hmin : ∀ y ∈ I, y ≠ 0 → Nat.find hex ≤ (e y).support.card :=
    fun y hy hy0 => Nat.find_min' hex ⟨y, hy, hy0, rfl⟩
  obtain ⟨i₀, hi₀⟩ : ∃ i, e x i ≠ 0 := by
    by_contra! h
    exact hx0 (he0 x (by ext i; simp [h i]))
  -- the ideal of `A` of leading coefficients
  let T : TwoSidedIdeal A := TwoSidedIdeal.mk'
    {a | ∃ y ∈ I, (e y).support ⊆ (e x).support ∧ e y i₀ = a}
    ⟨0, I.zero_mem, by simp, by simp⟩
    (by
      rintro _ _ ⟨y, hy, hys, rfl⟩ ⟨z, hz, hzs, rfl⟩
      refine ⟨y + z, I.add_mem hy hz, ?_, by simp⟩
      rw [map_add]
      exact (Finsupp.support_add).trans (Finset.union_subset hys hzs))
    (by
      rintro _ ⟨y, hy, hys, rfl⟩
      exact ⟨-y, I.neg_mem hy, by simpa using hys, by simp⟩)
    (by
      rintro a _ ⟨y, hy, hys, rfl⟩
      refine ⟨(a ⊗ₜ[k] (1 : B)) * y, I.mul_mem_left _ _ hy, ?_, ?_⟩
      · intro i hi
        apply hys
        rw [Finsupp.mem_support_iff] at hi ⊢
        intro h
        apply hi
        simp only [hL] at h ⊢
        rw [h, mul_zero]
      · exact hL a y i₀)
    (by
      rintro _ c ⟨y, hy, hys, rfl⟩
      refine ⟨y * (c ⊗ₜ[k] (1 : B)), I.mul_mem_right _ _ hy, ?_, ?_⟩
      · intro i hi
        apply hys
        rw [Finsupp.mem_support_iff] at hi ⊢
        intro h
        apply hi
        simp only [hR] at h ⊢
        rw [h, zero_mul]
      · exact hR c y i₀)
  have h1T : (1 : A) ∈ T :=
    IsSimpleRing.one_mem_of_ne_zero_mem T hi₀
    ((TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _).mpr ⟨x, hxI, subset_rfl, rfl⟩)
  obtain ⟨y, hyI, hys, hy1⟩ := (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _).mp h1T
  have hy0 : y ≠ 0 := by
    rintro rfl
    simp at hy1
  -- the coefficients of `y` are central
  have hcen : ∀ i, e y i ∈ Subalgebra.center k A := by
    intro i
    rw [Subalgebra.mem_center_iff]
    intro c
    let z := (c ⊗ₜ[k] (1 : B)) * y - y * (c ⊗ₜ[k] (1 : B))
    have hzI : z ∈ I := I.sub_mem (I.mul_mem_left _ _ hyI) (I.mul_mem_right _ _ hyI)
    have hez : ∀ j, e z j = c * e y j - e y j * c := by
      intro j
      simp only [z, map_sub, Finsupp.coe_sub, Pi.sub_apply, hL, hR]
    have hz0 : z = 0 := by
      by_contra hz0
      have h1 := hmin z hzI hz0
      have hsub : (e z).support ⊆ ((e y).support).erase i₀ := by
        intro j hj
        rw [Finsupp.mem_support_iff, hez] at hj
        rw [Finset.mem_erase, Finsupp.mem_support_iff]
        refine ⟨?_, ?_⟩
        · rintro rfl
          apply hj
          rw [hy1]; simp
        · intro h; apply hj; rw [h]; simp
      have h2 := Finset.card_le_card hsub
      have h3 : i₀ ∈ (e y).support := by
        rw [Finsupp.mem_support_iff, hy1]; exact one_ne_zero
      rw [Finset.card_erase_of_mem h3] at h2
      have h4 := Finset.card_le_card hys
      have h5 : 0 < (e y).support.card := Finset.card_pos.mpr ⟨i₀, h3⟩
      omega
    have := hez i
    rw [hz0, map_zero, Finsupp.coe_zero, Pi.zero_apply] at this
    exact (sub_eq_zero.mp this.symm)
  choose c hc using fun i => (Algebra.IsCentral.mem_center_iff k).mp (hcen i)
  set b' : B := (e y).sum fun i _ => c i • β i with hb'
  have hyb : y = (1 : A) ⊗ₜ[k] b' := by
    conv_lhs => rw [← e.symm_apply_apply y]
    rw [hsymm, hb', Finsupp.sum, Finsupp.sum,
      TensorProduct.tmul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hc i, Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
  have hb'0 : b' ≠ 0 := by
    rintro h
    rw [h, TensorProduct.tmul_zero] at hyb
    exact hy0 hyb
  let T' : TwoSidedIdeal B := TwoSidedIdeal.mk' {b | (1 : A) ⊗ₜ[k] b ∈ I}
    (by simp)
    (by
      intro x y hx hy
      simpa [TensorProduct.tmul_add] using I.add_mem hx hy)
    (by
      intro x hx
      simpa [TensorProduct.tmul_neg] using I.neg_mem hx)
    (by
      intro x y hy
      have := I.mul_mem_left ((1 : A) ⊗ₜ[k] x) _ hy
      simpa [Algebra.TensorProduct.tmul_mul_tmul] using this)
    (by
      intro x y hx
      have := I.mul_mem_right _ ((1 : A) ⊗ₜ[k] y) hx
      simpa [Algebra.TensorProduct.tmul_mul_tmul] using this)
  have h1 : (1 : B) ∈ T' := IsSimpleRing.one_mem_of_ne_zero_mem T' hb'0 ((TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _).mpr (by
    show (1 : A) ⊗ₜ[k] b' ∈ I
    rw [← hyb]; exact hyI))
  rw [TwoSidedIdeal.mem_mk'] at h1
  exact (TwoSidedIdeal.one_mem_iff I).mp (by simpa [Algebra.TensorProduct.one_def] using h1)

theorem isSimpleRing_tensor_left_of_isCentral [Algebra.IsCentral k A] [IsSimpleRing A]
    [IsSimpleRing B] : IsSimpleRing (B ⊗[k] A) := by
  have := isSimpleRing_tensor_of_isCentral k A B
  exact IsSimpleRing.of_ringEquiv (Algebra.TensorProduct.comm k A B).toRingEquiv this

end

#print axioms tensor_left_mul_equivFinsupp
#print axioms tensor_right_mul_equivFinsupp
#print axioms isSimpleRing_tensor_of_isCentral
#print axioms isSimpleRing_tensor_left_of_isCentral

/-- A central simple algebra `A` over a field `k` (finite-dimensional, centre exactly `k`, no
two-sided ideals but `0` and `A`) is split by a finite extension `L` of `k`: base-changed to `L`
it becomes the matrix ring `M_n(L)`, and its dimension over `k` is the perfect square `n²`. -/
theorem central_simple_algebra_splits_over_finite_extension
    (k : Type u) [Field k] (A : Type v) [Ring A] [Algebra k A]
    [Algebra.IsCentral k A] [IsSimpleRing A] [FiniteDimensional k A] :
    ∃ (L : Type u) (_ : Field L) (_ : Algebra k L), FiniteDimensional k L ∧
      ∃ n : ℕ, Nonempty (L ⊗[k] A ≃ₐ[L] Matrix (Fin n) (Fin n) L) ∧
        Module.finrank k A = n ^ 2 := by
  classical
  let K := AlgebraicClosure k
  have : IsSimpleRing (K ⊗[k] A) := isSimpleRing_tensor_left_of_isCentral k A K
  obtain ⟨n, hn, ⟨e⟩⟩ := IsSimpleRing.exists_algEquiv_matrix_of_isAlgClosed K (K ⊗[k] A)
  have hdim : Module.finrank k A = n ^ 2 := by
    have h1 := e.toLinearEquiv.finrank_eq
    rw [Module.finrank_baseChange, Module.finrank_matrix] at h1
    simpa [sq] using h1
  let ψ : A →ₐ[k] Matrix (Fin n) (Fin n) K :=
    (e.toAlgHom.restrictScalars k).comp Algebra.TensorProduct.includeRight
  let b := Module.finBasis k A
  let S : Set K := Set.range fun t : Fin (Module.finrank k A) × Fin n × Fin n =>
    ψ (b t.1) t.2.1 t.2.2
  have : Finite S := Set.finite_range _
  let L := IntermediateField.adjoin k S
  have hL : FiniteDimensional k L :=
    IntermediateField.finiteDimensional_adjoin fun x _ => Algebra.IsIntegral.isIntegral x
  have hmem : ∀ a p q, ψ a p q ∈ L := by
    intro a p q
    rw [← b.sum_repr a, map_sum]
    simp only [map_smul, Matrix.sum_apply, Matrix.smul_apply]
    refine L.sum_mem fun i _ => L.smul_mem ?_
    exact IntermediateField.subset_adjoin k S ⟨(i, p, q), rfl⟩
  let ι : Matrix (Fin n) (Fin n) L →ₐ[k] Matrix (Fin n) (Fin n) K := L.val.mapMatrix
  have hι : Function.Injective ι := fun x y h => by
    ext p q
    exact congrFun (congrFun h p) q
  have hrange : ∀ a, ψ a ∈ ι.range := fun a =>
    ⟨Matrix.of fun p q => ⟨ψ a p q, hmem a p q⟩, by ext p q; rfl⟩
  let ψL : A →ₐ[k] Matrix (Fin n) (Fin n) L :=
    (AlgEquiv.ofInjective ι hι).symm.toAlgHom.comp (ψ.codRestrict ι.range hrange)
  let Φ : L ⊗[k] A →ₐ[L] Matrix (Fin n) (Fin n) L := AlgHom.liftEquiv k L A _ ψL
  have : IsSimpleRing (L ⊗[k] A) := isSimpleRing_tensor_left_of_isCentral k A L
  have hinj : Function.Injective Φ := by
    have := RingHom.injective Φ.toRingHom
    exact this
  have hfr : Module.finrank L (L ⊗[k] A) = Module.finrank L (Matrix (Fin n) (Fin n) L) := by
    rw [Module.finrank_baseChange, Module.finrank_matrix, hdim]
    simp [sq]
  have hsurj : Function.Surjective Φ :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hfr (f := Φ.toLinearMap)).mp hinj
  exact ⟨L, inferInstance, inferInstance, hL, n, ⟨AlgEquiv.ofBijective Φ ⟨hinj, hsurj⟩⟩, hdim⟩


theorem nonempty_linearEquiv_of_finrank_eq (k R M N : Type*) [Field k] [Ring R] [Algebra k R]
    [IsSimpleRing R] [FiniteDimensional k R]
    [AddCommGroup M] [Module k M] [Module R M] [IsScalarTower k R M] [FiniteDimensional k M]
    [AddCommGroup N] [Module k N] [Module R N] [IsScalarTower k R N] [FiniteDimensional k N]
    [Nontrivial M] (h : Module.finrank k M = Module.finrank k N) : Nonempty (M ≃ₗ[R] N) := by
  have : IsArtinianRing R := IsArtinianRing.of_finite k R
  have : Module.Finite R M := Module.Finite.of_restrictScalars_finite k R M
  have : Module.Finite R N := Module.Finite.of_restrictScalars_finite k R N
  obtain ⟨a, ha, S, hS, ⟨eM⟩⟩ := (IsSimpleRing.isIsotypic R M).linearEquiv_fun
  have hNS : IsIsotypicOfType R N S := by
    intro m hm
    have hiso := IsSimpleRing.isIsotypic R (N × S)
    let e1 : S ≃ₗ[R] (⊤ : Submodule R S).map (LinearMap.inr R N S) :=
      Submodule.topEquiv.symm.trans
        (Submodule.equivMapOfInjective _ (LinearMap.inr_injective) ⊤)
    let e2 : m ≃ₗ[R] m.map (LinearMap.inl R N S) :=
      Submodule.equivMapOfInjective _ (LinearMap.inl_injective) m
    have : IsSimpleModule R ((⊤ : Submodule R S).map (LinearMap.inr R N S)) :=
      IsSimpleModule.congr e1.symm
    have : IsSimpleModule R (m.map (LinearMap.inl R N S)) := IsSimpleModule.congr e2.symm
    obtain ⟨e3⟩ := hiso ((⊤ : Submodule R S).map (LinearMap.inr R N S))
      (m.map (LinearMap.inl R N S))
    exact ⟨e2.trans (e3.trans e1.symm)⟩
  obtain ⟨b, ⟨eN⟩⟩ := hNS.linearEquiv_fun
  have : Module.Finite k S :=
    Module.Finite.of_injective ((S.subtype).restrictScalars k) Subtype.val_injective
  have hM := (eM.restrictScalars k).finrank_eq
  have hN := (eN.restrictScalars k).finrank_eq
  rw [Module.finrank_pi_fintype] at hM hN
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at hM hN
  have hpos : 0 < Module.finrank k M := Module.finrank_pos
  have hab : a = b := by
    have hd : Module.finrank k S ≠ 0 := by
      intro h0; rw [h0, mul_zero] at hM; omega
    exact Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hd) (by rw [← hM, ← hN, h])
  subst hab
  exact ⟨eM.trans eN.symm⟩

section SkolemNoether

variable {k : Type*} [Field k] {A : Type*} [Ring A] [Algebra k A] {B : Type*} [Ring B]
  [Algebra k B]

/-- Right multiplication, as an algebra map from the opposite algebra. -/
def opMulRight (k A : Type*) [Field k] [Ring A] [Algebra k A] : Aᵐᵒᵖ →ₐ[k] Module.End k A where
  toFun a := LinearMap.mulRight k a.unop
  map_one' := by ext; simp
  map_mul' a b := by ext x; simp [mul_assoc]
  map_zero' := by ext; simp
  map_add' a b := by ext x; simp [mul_add]
  commutes' r := by ext x; simp [Algebra.commutes, Algebra.smul_def]

/-- `Aᵐᵒᵖ ⊗ B` acting on `A` by `(op a ⊗ b) • x = h b * x * a`. -/
def snAct (h : B →ₐ[k] A) : Aᵐᵒᵖ ⊗[k] B →ₐ[k] Module.End k A :=
  Algebra.TensorProduct.lift (opMulRight k A) ((Algebra.lmul k A).comp h) fun a b => by
    ext x
    simp [opMulRight, mul_assoc]

theorem snAct_tmul (h : B →ₐ[k] A) (a : Aᵐᵒᵖ) (b : B) (x : A) :
    snAct h (a ⊗ₜ[k] b) x = h b * x * a.unop := by
  simp [snAct, opMulRight]

/-- A copy of `A`, as a module over `Aᵐᵒᵖ ⊗ B` through `snAct h`. -/
def SNMod (_h : B →ₐ[k] A) : Type _ := A

instance (h : B →ₐ[k] A) : AddCommGroup (SNMod h) := inferInstanceAs (AddCommGroup A)
instance (h : B →ₐ[k] A) : Module k (SNMod h) := inferInstanceAs (Module k A)
instance (h : B →ₐ[k] A) : Module (Aᵐᵒᵖ ⊗[k] B) (SNMod h) := Module.compHom A (snAct h).toRingHom
instance (h : B →ₐ[k] A) : IsScalarTower k (Aᵐᵒᵖ ⊗[k] B) (SNMod h) :=
  ⟨fun c r x => by
    show snAct h (c • r) x = c • snAct h r x
    rw [map_smul]; rfl⟩

/-- The identity map `A → SNMod h`. -/
def SNMod.up (h : B →ₐ[k] A) (x : A) : SNMod h := x

/-- The identity map `SNMod h → A`. -/
def SNMod.down {h : B →ₐ[k] A} (x : SNMod h) : A := x

theorem snMod_down_smul (h : B →ₐ[k] A) (r : Aᵐᵒᵖ ⊗[k] B) (x : A) :
    (r • SNMod.up h x).down = snAct h r x := rfl

theorem snMod_up_down (h : B →ₐ[k] A) (x : SNMod h) : SNMod.up h x.down = x := rfl

end SkolemNoether

#print axioms nonempty_linearEquiv_of_finrank_eq
#print axioms snAct_tmul
#print axioms snMod_down_smul
#print axioms snMod_up_down

/-- Skolem-Noether: if `A` is central simple over `k` and `B` is a simple `k`-algebra, any two
algebra maps `f, g : B → A` differ by conjugation by a unit `u` of `A`: `g b = u f(b) u⁻¹`.
With `B = A` and `f = id`, every automorphism of `A` is inner. -/
theorem skolem_noether
    (k : Type u) [Field k] (A : Type v) [Ring A] [Algebra k A]
    [Algebra.IsCentral k A] [IsSimpleRing A] [FiniteDimensional k A]
    {B : Type*} [Ring B] [Algebra k B] [IsSimpleRing B] (f g : B →ₐ[k] A) :
    ∃ u : Aˣ, ∀ b : B, g b = (u : A) * f b * (u⁻¹ : Aˣ) := by
  have hinj : Function.Injective f := by
    have := RingHom.injective f.toRingHom
    exact this
  have : FiniteDimensional k B := Module.Finite.of_injective f.toLinearMap hinj
  have : IsSimpleRing (Aᵐᵒᵖ ⊗[k] B) := isSimpleRing_tensor_of_isCentral k Aᵐᵒᵖ B
  have : FiniteDimensional k (SNMod f) := inferInstanceAs (FiniteDimensional k A)
  have : FiniteDimensional k (SNMod g) := inferInstanceAs (FiniteDimensional k A)
  have : Nontrivial (SNMod f) := inferInstanceAs (Nontrivial A)
  have hfr : Module.finrank k (SNMod f) = Module.finrank k (SNMod g) := rfl
  obtain ⟨φ⟩ := nonempty_linearEquiv_of_finrank_eq k (Aᵐᵒᵖ ⊗[k] B) (SNMod f) (SNMod g) hfr
  -- `φ` is left multiplication by `φ 1`
  have key : ∀ (h₁ h₂ : B →ₐ[k] A) (ψ : SNMod h₁ ≃ₗ[Aᵐᵒᵖ ⊗[k] B] SNMod h₂) (x : A),
      (ψ (SNMod.up h₁ x)).down = (ψ (SNMod.up h₁ 1)).down * x ∧
      ∀ b, (ψ (SNMod.up h₁ (h₁ b))).down = h₂ b * (ψ (SNMod.up h₁ 1)).down := by
    intro h₁ h₂ ψ x
    constructor
    · have : SNMod.up h₁ x = (MulOpposite.op x ⊗ₜ[k] (1 : B)) • SNMod.up h₁ 1 := by
        rw [← snMod_up_down h₁ (_ • _), snMod_down_smul, snAct_tmul]; simp
      rw [this, LinearEquiv.map_smul, ← snMod_up_down h₂ (ψ (SNMod.up h₁ 1)), snMod_down_smul,
        snAct_tmul]
      simp
      rfl
    · intro b
      have : SNMod.up h₁ (h₁ b) = (MulOpposite.op (1 : A) ⊗ₜ[k] b) • SNMod.up h₁ 1 := by
        rw [← snMod_up_down h₁ (_ • _), snMod_down_smul, snAct_tmul]; simp
      rw [this, LinearEquiv.map_smul, ← snMod_up_down h₂ (ψ (SNMod.up h₁ 1)), snMod_down_smul,
        snAct_tmul]
      simp
      rfl
  set u : A := (φ (SNMod.up f 1)).down with hu
  set w : A := (φ.symm (SNMod.up g 1)).down with hw
  have huw : u * w = 1 := by
    have h1 := (key f g φ w).1
    rw [← hu] at h1
    rw [← h1, hw, snMod_up_down, φ.apply_symm_apply]
    rfl
  have hwu : w * u = 1 := by
    have h1 := (key g f φ.symm u).1
    rw [← hw] at h1
    rw [← h1, hu, snMod_up_down, φ.symm_apply_apply]
    rfl
  refine ⟨⟨u, w, huw, hwu⟩, fun b => ?_⟩
  have h1 := (key f g φ (f b)).1
  have h2 := (key f g φ (f b)).2 b
  rw [← hu] at h1 h2
  show g b = u * f b * w
  rw [← h1, h2, mul_assoc, huw, mul_one]

section
open Polynomial

/-- In a finite-dimensional real division algebra every element is `a + (square root of -c²)`. -/
theorem real_divAlg_exists_sq (D : Type*) [DivisionRing D] [Algebra ℝ D] [FiniteDimensional ℝ D]
    (x : D) : ∃ a c : ℝ, (x - algebraMap ℝ D a) ^ 2 = algebraMap ℝ D (-(c ^ 2)) := by
  have hint : IsIntegral ℝ x := Algebra.IsIntegral.isIntegral x
  set p := minpoly ℝ x with hpdef
  have hirr : Irreducible p := minpoly.irreducible hint
  have hmon : p.Monic := minpoly.monic hint
  have hdeg : p.natDegree ≤ 2 := hirr.natDegree_le_two
  have hpos : 0 < p.natDegree := minpoly.natDegree_pos hint
  have hev : aeval x p = 0 := minpoly.aeval ℝ x
  have hp := eq_quadratic_of_degree_le_two (natDegree_le_iff_degree_le.mp hdeg)
  have hlead : p.coeff p.natDegree = 1 := hmon.coeff_natDegree
  obtain h1 | h2 : p.natDegree = 1 ∨ p.natDegree = 2 := by omega
  · have hc2 : p.coeff 2 = 0 := coeff_eq_zero_of_natDegree_lt (by omega)
    rw [h1] at hlead
    rw [hp, hc2, hlead] at hev
    simp at hev
    refine ⟨-(p.coeff 0), 0, ?_⟩
    have : x = algebraMap ℝ D (-(p.coeff 0)) := by
      rw [map_neg, eq_neg_iff_add_eq_zero]; exact hev
    rw [← this]; simp
  · rw [h2] at hlead
    set b := p.coeff 1
    set c := p.coeff 0
    have hdisc : 0 ≤ c - b ^ 2 / 4 := by
      by_contra hneg
      push Not at hneg
      have hd : 0 ≤ b ^ 2 - 4 * c := by linarith
      set t := Real.sqrt (b ^ 2 - 4 * c)
      have ht : t ^ 2 = b ^ 2 - 4 * c := Real.sq_sqrt hd
      have hroot : p.IsRoot ((-b + t) / 2) := by
        rw [IsRoot, hp, hlead]
        simp
        linear_combination (1 / 4 : ℝ) * ht
      have := degree_eq_one_of_irreducible_of_root hirr hroot
      rw [degree_eq_natDegree hmon.ne_zero, h2] at this
      exact absurd this (by decide)
    set a := -b / 2
    set c' := Real.sqrt (c - b ^ 2 / 4)
    have hc' : c' ^ 2 = c - b ^ 2 / 4 := Real.sq_sqrt hdisc
    have e1 : (C b : ℝ[X]) = -(C a * 2) := by
      rw [show b = -(a * 2) by simp only [a]; ring, C_neg, C_mul]
      rfl
    have e2 : (C c : ℝ[X]) = C a ^ 2 + C (c' ^ 2) := by
      rw [← C_pow, ← C_add, hc']
      congr 1
      simp only [a]; ring
    have hpoly : p = (X - C a) ^ 2 + C (c' ^ 2) := by
      rw [hp, hlead, C_1, one_mul]
      linear_combination X * e1 + e2
    refine ⟨a, c', ?_⟩
    rw [hpoly] at hev
    simp only [map_add, map_pow, map_sub, aeval_X, aeval_C] at hev
    rw [map_neg, eq_neg_iff_add_eq_zero, map_pow]
    exact hev

end

/-- Frobenius, central case: a finite-dimensional central division algebra over `ℝ` is `ℝ` or `ℍ`. -/
theorem real_centralDivAlg_classify (D : Type*) [DivisionRing D] [Algebra ℝ D]
    [FiniteDimensional ℝ D] [Algebra.IsCentral ℝ D] :
    Nonempty (ℝ ≃ₐ[ℝ] D) ∨ Nonempty (ℍ[ℝ] ≃ₐ[ℝ] D) := by
  have hinjR : Function.Injective (algebraMap ℝ D) := (algebraMap ℝ D).injective
  by_cases hall : ∀ x : D, ∃ r, algebraMap ℝ D r = x
  · exact Or.inl ⟨AlgEquiv.ofBijective (Algebra.ofId ℝ D) ⟨hinjR, hall⟩⟩
  right
  push Not at hall
  obtain ⟨x, hx⟩ := hall
  have hsm : ∀ (r s : ℝ) (u v : D), (r • u) * (s • v) = (r * s) • (u * v) := by
    intro r s u v; rw [smul_mul_assoc, mul_smul_comm, smul_smul]
  have hroot : ∀ (y : D) (a c : ℝ), (y - algebraMap ℝ D a) ^ 2 = algebraMap ℝ D (-(c ^ 2)) →
      c ≠ 0 → (c⁻¹ • (y - algebraMap ℝ D a)) * (c⁻¹ • (y - algebraMap ℝ D a)) = -1 := by
    intro y a c h hc
    rw [hsm, show (y - algebraMap ℝ D a) * (y - algebraMap ℝ D a) = (y - algebraMap ℝ D a) ^ 2
      from (sq _).symm, h, Algebra.smul_def, ← map_mul,
      show c⁻¹ * c⁻¹ * -c ^ 2 = -1 by field_simp]
    simp
  have hrecon : ∀ (y : D) (a c : ℝ), c ≠ 0 →
      y = algebraMap ℝ D a + c • (c⁻¹ • (y - algebraMap ℝ D a)) := by
    intro y a c hc
    rw [smul_smul, mul_inv_cancel₀ hc, one_smul]; abel
  have hzero : ∀ (y : D) (a : ℝ), (y - algebraMap ℝ D a) ^ 2 = algebraMap ℝ D (-((0 : ℝ) ^ 2)) →
      y = algebraMap ℝ D a := by
    intro y a h
    have : (y - algebraMap ℝ D a) ^ 2 = 0 := by simpa using h
    exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp this)
  have hpm : ∀ u v : D, u * u = -1 → v * v = -1 → u * v = v * u → v = u ∨ v = -u := by
    intro u v hu hv huv
    have : (u - v) * (u + v) = 0 := by
      rw [sub_mul, mul_add, mul_add, hu, hv, huv]; abel
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl (sub_eq_zero.mp h).symm
    · exact Or.inr (eq_neg_of_add_eq_zero_right h)
  -- the first imaginary unit
  obtain ⟨a, c, hac⟩ := real_divAlg_exists_sq D x
  have hc : c ≠ 0 := by
    rintro rfl
    exact hx a (hzero x a hac).symm
  set i : D := c⁻¹ • (x - algebraMap ℝ D a) with hi
  clear_value i
  have hii : i * i = -1 := by rw [hi]; exact hroot x a c hac hc
  have hi0 : i ≠ 0 := by
    rintro h; rw [h, zero_mul] at hii; exact one_ne_zero (neg_eq_zero.mp hii.symm)
  -- elements commuting with `i` lie in `ℝ + ℝ i`
  have hplus : ∀ y : D, i * y = y * i → ∃ p q : ℝ, y = algebraMap ℝ D p + q • i := by
    intro y hy
    obtain ⟨a', c', h'⟩ := real_divAlg_exists_sq D y
    by_cases hc' : c' = 0
    · subst hc'
      exact ⟨a', 0, by rw [zero_smul, add_zero]; exact hzero y a' h'⟩
    · set j := c'⁻¹ • (y - algebraMap ℝ D a') with hj
      have hjj : j * j = -1 := by rw [hj]; exact hroot y a' c' h' hc'
      have hij : i * j = j * i := by
        rw [hj, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, hy, ← Algebra.commutes]
      rcases hpm i j hii hjj hij with h | h
      · exact ⟨a', c', by rw [← h]; exact hrecon y a' c' hc'⟩
      · exact ⟨a', -c', by rw [neg_smul, ← smul_neg, ← h]; exact hrecon y a' c' hc'⟩
  -- `i` is not central
  have hnc : ∃ z : D, i * z ≠ z * i := by
    by_contra! h
    have : i ∈ Subalgebra.center ℝ D := Subalgebra.mem_center_iff.mpr fun z => (h z).symm
    obtain ⟨r, hr⟩ := (Algebra.IsCentral.mem_center_iff ℝ).mp this
    rw [hr, ← map_mul, ← map_one (algebraMap ℝ D), ← map_neg] at hii
    have := hinjR hii
    nlinarith [sq_nonneg r]
  obtain ⟨z, hz⟩ := hnc
  set y := z + i * z * i with hy
  clear_value y
  have hyi1 : i * y = i * z - z * i := by
    rw [hy]; simp only [mul_add, ← mul_assoc, hii]; noncomm_ring
  have hyi2 : y * i = z * i - i * z := by
    rw [hy]; simp only [add_mul, mul_assoc, hii]; noncomm_ring
  have hanti : i * y = -(y * i) := by rw [hyi1, hyi2, neg_sub]
  have hy0 : y ≠ 0 := by
    intro h; apply hz; rw [h, mul_zero] at hyi1; exact sub_eq_zero.mp hyi1.symm
  have h2D : (2 : D) ≠ 0 := by
    rw [← map_ofNat (algebraMap ℝ D) 2]
    exact fun h => two_ne_zero (hinjR (h.trans (map_zero _).symm))
  obtain ⟨a₁, c₁, h₁⟩ := real_divAlg_exists_sq D y
  have ha₁ : a₁ = 0 := by
    by_contra ha
    have hyy : y * y = algebraMap ℝ D (2 * a₁) * y + algebraMap ℝ D (-(c₁ ^ 2) - a₁ ^ 2) := by
      have e : (y - algebraMap ℝ D a₁) ^ 2 =
          y * y - algebraMap ℝ D (2 * a₁) * y + algebraMap ℝ D (a₁ ^ 2) := by
        rw [sq, sub_mul, mul_sub, mul_sub, ← Algebra.commutes a₁ y, map_mul, map_pow, map_ofNat]
        noncomm_ring
      rw [e] at h₁
      rw [map_sub, ← h₁]; abel
    have hcomm2 : i * (y * y) = (y * y) * i := by
      calc i * (y * y) = (i * y) * y := (mul_assoc _ _ _).symm
        _ = (-(y * i)) * y := by rw [hanti]
        _ = -(y * (i * y)) := by rw [neg_mul, mul_assoc]
        _ = -(y * (-(y * i))) := by rw [hanti]
        _ = y * y * i := by rw [mul_neg, neg_neg, mul_assoc]
    rw [hyy] at hcomm2
    simp only [mul_add, add_mul, ← mul_assoc, ← Algebra.commutes] at hcomm2
    have hc' := add_right_cancel hcomm2
    rw [mul_assoc, mul_assoc] at hc'
    have h2a : algebraMap ℝ D (2 * a₁) ≠ 0 := fun h =>
      (mul_ne_zero two_ne_zero ha) (hinjR (h.trans (map_zero _).symm))
    have hc := mul_left_cancel₀ h2a hc'
    rw [hc] at hanti
    have h0 : (2 : D) * (y * i) = 0 := by
      rw [two_mul]; exact add_eq_zero_iff_eq_neg.mpr hanti
    rcases mul_eq_zero.mp h0 with h | h
    · exact h2D h
    · rcases mul_eq_zero.mp h with h | h
      · exact hy0 h
      · exact hi0 h
  subst ha₁
  have hc₁ : c₁ ≠ 0 := by
    rintro rfl
    exact hy0 (by simpa using hzero y 0 h₁)
  set j : D := c₁⁻¹ • (y - algebraMap ℝ D 0) with hj
  clear_value j
  have hjj : j * j = -1 := by rw [hj]; exact hroot y 0 c₁ h₁ hc₁
  have hij : i * j = -(j * i) := by
    rw [hj, map_zero, sub_zero, mul_smul_comm, smul_mul_assoc, hanti, smul_neg]
  let qb : QuaternionAlgebra.Basis D (-1 : ℝ) 0 (-1) :=
    { i := i, j := j, k := i * j
      i_mul_i := by rw [hii]; simp
      j_mul_j := by rw [hjj]; simp
      i_mul_j := rfl
      j_mul_i := by rw [hij]; simp }
  let φ : ℍ[ℝ] →ₐ[ℝ] D := qb.liftHom
  have hφ : ∀ q : ℍ[ℝ], φ q = algebraMap ℝ D q.re + q.imI • i + q.imJ • j + q.imK • (i * j) :=
    fun q => rfl
  have hinj : Function.Injective φ := by
    have := RingHom.injective φ.toRingHom
    exact this
  have hsurj : Function.Surjective φ := by
    intro w
    set wp : D := (2 : ℝ)⁻¹ • (w - i * w * i) with hwp
    set wm : D := (2 : ℝ)⁻¹ • (w + i * w * i) with hwm
    clear_value wp wm
    have hsplit : w = wp + wm := by
      rw [hwp, hwm, ← smul_add,
        show w - i * w * i + (w + i * w * i) = (2 : ℝ) • w by rw [two_smul]; abel,
        smul_smul, inv_mul_cancel₀ two_ne_zero, one_smul]
    have hwpc : i * wp = wp * i := by
      have l : i * (w - i * w * i) = i * w + w * i := by
        simp only [mul_sub, ← mul_assoc, hii]; noncomm_ring
      have r : (w - i * w * i) * i = i * w + w * i := by
        simp only [sub_mul, mul_assoc, hii]; noncomm_ring
      rw [hwp, mul_smul_comm, smul_mul_assoc, l, r]
    have hwma : i * wm = -(wm * i) := by
      have l : i * (w + i * w * i) = i * w - w * i := by
        simp only [mul_add, ← mul_assoc, hii]; noncomm_ring
      have r : (w + i * w * i) * i = w * i - i * w := by
        simp only [add_mul, mul_assoc, hii]; noncomm_ring
      rw [hwm, mul_smul_comm, smul_mul_assoc, l, r, ← smul_neg, neg_sub]
    have hwmj : i * (wm * j) = (wm * j) * i := by
      calc i * (wm * j) = (i * wm) * j := (mul_assoc _ _ _).symm
        _ = -(wm * i) * j := by rw [hwma]
        _ = -(wm * (i * j)) := by rw [neg_mul, mul_assoc]
        _ = -(wm * (-(j * i))) := by rw [hij]
        _ = wm * j * i := by rw [mul_neg, neg_neg, mul_assoc]
    obtain ⟨p, q, hpq⟩ := hplus wp hwpc
    obtain ⟨p', q', hpq'⟩ := hplus (wm * j) hwmj
    have hwm' : wm = -(wm * j * j) := by rw [mul_assoc, hjj, mul_neg, mul_one, neg_neg]
    refine ⟨⟨p, q, -p', -q'⟩, ?_⟩
    rw [hφ, hsplit, hpq, hwm', hpq', add_mul, smul_mul_assoc, ← Algebra.smul_def]
    dsimp only
    simp only [neg_smul]
    abel
  exact ⟨AlgEquiv.ofBijective φ ⟨hinj, hsurj⟩⟩

theorem isCentral_of_matrix (K D : Type*) [CommRing K] [Ring D] [Algebra K D] (n : ℕ) [NeZero n]
    [Algebra.IsCentral K (Matrix (Fin n) (Fin n) D)] : Algebra.IsCentral K D := by
  refine ⟨fun d hd => ?_⟩
  have hsc : Matrix.scalar (Fin n) d ∈ Subalgebra.center K (Matrix (Fin n) (Fin n) D) := by
    rw [Subalgebra.mem_center_iff]
    intro M
    exact (Matrix.scalar_commute d (fun r' => ((Subalgebra.mem_center_iff.mp hd) r').symm) M).symm
  obtain ⟨c, hc⟩ := (Algebra.IsCentral.mem_center_iff K).mp hsc
  have := congrFun (congrFun hc 0) 0
  rw [Matrix.algebraMap_matrix_apply] at this
  simp only [Matrix.scalar_apply, Matrix.diagonal_apply_eq, ite_true] at this
  exact ⟨c, this.symm⟩

theorem quaternion_isCentral : Algebra.IsCentral ℝ ℍ[ℝ] := by
  refine ⟨fun z hz => ?_⟩
  have hi := (Subalgebra.mem_center_iff.mp hz) ⟨0, 1, 0, 0⟩
  have hj := (Subalgebra.mem_center_iff.mp hz) ⟨0, 0, 1, 0⟩
  rw [QuaternionAlgebra.ext_iff] at hi hj
  simp at hi hj
  refine ⟨z.re, ?_⟩
  ext <;> simp <;> linarith

theorem not_matrix_quaternion_equiv_matrix_real (a b : ℕ) (hb : b ≠ 0)
    (φ : Matrix (Fin b) (Fin b) ℍ[ℝ] ≃ₐ[ℝ] Matrix (Fin a) (Fin a) ℝ) : False := by
  classical
  have hdim : a * a = b * b * 4 := by
    have := φ.toLinearEquiv.finrank_eq
    rw [Module.finrank_matrix, Module.finrank_matrix, Quaternion.finrank_eq_four,
      Module.finrank_self] at this
    simpa using this.symm
  let V := Fin a → ℝ
  let ψ : Matrix (Fin b) (Fin b) ℍ[ℝ] →ₐ[ℝ] Module.End ℝ V :=
    Matrix.toLinAlgEquiv'.toAlgHom.comp φ.toAlgHom
  let E : Fin b → Fin b → Module.End ℝ V := fun i j => ψ (Matrix.single i j 1)
  have hE : ∀ i j l, E i j * E j l = E i l := by
    intro i j l
    simp only [E, ← map_mul, Matrix.single_mul_single_same, one_mul]
  let i0 : Fin b := ⟨0, Nat.pos_of_ne_zero hb⟩
  set P := E i0 i0 with hPdef
  have hP : IsIdempotentElem P := hE i0 i0 i0
  have htr : ∀ i, LinearMap.trace ℝ V (E i i) = LinearMap.trace ℝ V P := by
    intro i
    rw [hPdef, ← hE i i0 i, ← hE i0 i i0, LinearMap.trace_mul_comm]
  have hsum : ∑ i, E i i = 1 := by
    simp only [E, ← map_sum, Matrix.sum_single_one, map_one]
  have ha : (a : ℝ) = b * LinearMap.trace ℝ V P := by
    have := congrArg (LinearMap.trace ℝ V) hsum
    rw [map_sum, LinearMap.trace_one, Module.finrank_fin_fun] at this
    simp only [htr, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at this
    exact this.symm
  have hPr : LinearMap.trace ℝ V P = (Module.finrank ℝ (LinearMap.range P) : ℝ) :=
    ((LinearMap.isProj_range_iff_isIdempotentElem P).mpr hP).trace
  set r := Module.finrank ℝ (LinearMap.range P) with hr
  have har : a = b * r := by
    rw [hPr] at ha; exact_mod_cast ha
  -- the quaternions act on `V`, and the range of `P` is stable
  let ρ : ℍ[ℝ] →+* Module.End ℝ V := ψ.toRingHom.comp (Matrix.scalar (Fin b))
  let _ : Module ℍ[ℝ] V := Module.compHom V ρ
  have hρ : ∀ (q : ℍ[ℝ]) (v : V), q • v = ρ q v := fun _ _ => rfl
  have hscal : ∀ (t : ℝ) (q : ℍ[ℝ]), Matrix.scalar (Fin b) (t • q) = t • Matrix.scalar (Fin b) q := by
    intro t q
    refine Matrix.ext fun i j => ?_
    simp only [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.smul_apply]
    split_ifs <;> simp
  have : IsScalarTower ℝ ℍ[ℝ] V := ⟨fun t q v => by
    rw [hρ, hρ]
    simp only [ρ, RingHom.comp_apply, hscal]
    rw [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, map_smul]
    rfl⟩
  have hcommP : ∀ q : ℍ[ℝ], ρ q * P = P * ρ q := by
    intro q
    simp only [ρ, RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe, P, E, ← map_mul]
    congr 1
    refine Matrix.ext fun i j => ?_
    simp only [Matrix.scalar_apply, Matrix.diagonal_mul, Matrix.mul_diagonal, Matrix.single_apply]
    split_ifs <;> simp
  let W : Submodule ℍ[ℝ] V :=
    { carrier := LinearMap.range P
      add_mem' := fun hx hy => (LinearMap.range P).add_mem hx hy
      zero_mem' := (LinearMap.range P).zero_mem
      smul_mem' := by
        rintro q _ ⟨v, rfl⟩
        refine ⟨ρ q v, ?_⟩
        rw [hρ, ← Module.End.mul_apply, ← hcommP]
        rfl }
  have hWr : Module.finrank ℝ W = r := by
    let e : W ≃ₗ[ℝ] LinearMap.range P :=
      { toFun := fun x => ⟨x.1, x.2⟩
        invFun := fun x => ⟨x.1, x.2⟩
        map_add' := fun _ _ => rfl
        map_smul' := fun _ _ => rfl
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    exact e.finrank_eq
  have h4 : 4 * Module.finrank ℍ[ℝ] W = r := by
    rw [← hWr, ← Module.finrank_mul_finrank ℝ ℍ[ℝ] W, Quaternion.finrank_eq_four]
  rw [har] at hdim
  have hb' : 0 < b * b := Nat.mul_pos (Nat.pos_of_ne_zero hb) (Nat.pos_of_ne_zero hb)
  have hrr : r * r = 4 := by
    have : b * b * (r * r) = b * b * 4 := by rw [← hdim]; ring
    exact Nat.eq_of_mul_eq_mul_left hb' this
  rw [← h4] at hrr
  set s := Module.finrank ℍ[ℝ] W
  rcases Nat.lt_or_ge s 1 with hs | hs
  · interval_cases s; omega
  · nlinarith

universe u0 v0

/-- `M₁(A) ≃ A`, with `Fin 1` as the index type. -/
def matrixFinOneAlgEquiv (K A : Type*) [CommSemiring K] [Semiring A] [Algebra K A] :
    Matrix (Fin 1) (Fin 1) A ≃ₐ[K] A where
  toFun M := M 0 0
  invFun a := Matrix.of fun _ _ => a
  left_inv M := by ext i j; fin_cases i; fin_cases j; rfl
  right_inv a := rfl
  map_mul' M N := by simp [Matrix.mul_apply]
  map_add' M N := rfl
  commutes' r := by simp [Matrix.algebraMap_matrix_apply]

theorem isBrauerEquivalent_of_algEquiv {K : Type u0} [Field K] (A B : CSA.{u0, v0} K) (n : ℕ)
    (hn : n ≠ 0) (e : A ≃ₐ[K] Matrix (Fin n) (Fin n) B) : IsBrauerEquivalent A B :=
  ⟨1, n, one_ne_zero, hn, ⟨(matrixFinOneAlgEquiv K A).trans e⟩⟩

theorem csa_finite_field_split (F : Type u0) [Field F] [Finite F] (A : CSA.{u0, u0} F) :
    ∃ n : ℕ, n ≠ 0 ∧ Nonempty (A ≃ₐ[F] Matrix (Fin n) (Fin n) F) := by
  have : IsArtinianRing A := IsArtinianRing.of_finite F A
  obtain ⟨n, hn, D, _, _, _, ⟨e⟩⟩ := IsSimpleRing.exists_algEquiv_matrix_divisionRing_finite F A
  have : Algebra.IsCentral F (Matrix (Fin n) (Fin n) D) := Algebra.IsCentral.of_algEquiv F A _ e
  have : Algebra.IsCentral F D := isCentral_of_matrix F D n
  have : Finite D := Module.finite_of_finite F
  have hsurj : Function.Surjective (algebraMap F D) := by
    intro d
    have hd : d ∈ Subalgebra.center F D := by
      rw [Subalgebra.mem_center_iff]
      intro b
      exact (Finite.isDomain_to_isField D).mul_comm b d
    obtain ⟨c, hc⟩ := (Algebra.IsCentral.mem_center_iff F).mp hd
    exact ⟨c, hc.symm⟩
  let e2 : F ≃ₐ[F] D :=
    AlgEquiv.ofBijective (Algebra.ofId F D) ⟨(algebraMap F D).injective, hsurj⟩
  exact ⟨n, NeZero.ne n, ⟨e.trans (AlgEquiv.mapMatrix e2.symm)⟩⟩

theorem csa_real_classify (A : CSA.{0, 0} ℝ) :
    ∃ n : ℕ, n ≠ 0 ∧ (Nonempty (A ≃ₐ[ℝ] Matrix (Fin n) (Fin n) ℝ) ∨
      Nonempty (A ≃ₐ[ℝ] Matrix (Fin n) (Fin n) ℍ[ℝ])) := by
  have : IsArtinianRing A := IsArtinianRing.of_finite ℝ A
  obtain ⟨n, hn, D, _, _, _, ⟨e⟩⟩ := IsSimpleRing.exists_algEquiv_matrix_divisionRing_finite ℝ A
  have : Algebra.IsCentral ℝ (Matrix (Fin n) (Fin n) D) := Algebra.IsCentral.of_algEquiv ℝ A _ e
  have : Algebra.IsCentral ℝ D := isCentral_of_matrix ℝ D n
  refine ⟨n, NeZero.ne n, ?_⟩
  rcases real_centralDivAlg_classify D with h | h
  · obtain ⟨e2⟩ := h
    exact Or.inl ⟨e.trans (AlgEquiv.mapMatrix e2.symm)⟩
  · obtain ⟨e2⟩ := h
    exact Or.inr ⟨e.trans (AlgEquiv.mapMatrix e2.symm)⟩

#print axioms real_divAlg_exists_sq
#print axioms real_centralDivAlg_classify
#print axioms isCentral_of_matrix
#print axioms quaternion_isCentral
#print axioms not_matrix_quaternion_equiv_matrix_real
#print axioms isBrauerEquivalent_of_algEquiv
#print axioms csa_finite_field_split
#print axioms csa_real_classify

/-- The Brauer group of the reals has exactly two classes (the reals and Hamilton's quaternions),
so `Br(ℝ) = ℤ/2`; the Brauer group of every finite field has exactly one class, so `Br(F_q) = 0`. -/
theorem brauerGroup_real_two_and_finite_field_trivial :
    Nat.card (BrauerGroup.{0, 0} ℝ) = 2 ∧
      ∀ (F : Type u) [Field F] [Finite F], Nat.card (BrauerGroup.{u, u} F) = 1 := by
  constructor
  · have : Algebra.IsCentral ℝ ℍ[ℝ] := quaternion_isCentral
    let R : CSA.{0, 0} ℝ := ⟨AlgCat.of ℝ ℝ⟩
    let H : CSA.{0, 0} ℝ := ⟨AlgCat.of ℝ ℍ[ℝ]⟩
    rw [Nat.card_eq_two_iff]
    refine ⟨Quotient.mk _ R, Quotient.mk _ H, ?_, ?_⟩
    · intro h
      have h' : IsBrauerEquivalent R H := Quotient.exact h
      obtain ⟨n, m, hn, hm, ⟨e⟩⟩ := h'
      exact not_matrix_quaternion_equiv_matrix_real n m hm e.symm
    · ext x
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_univ, iff_true]
      induction x using Quotient.inductionOn with
      | h A =>
        obtain ⟨n, hn, h | h⟩ := csa_real_classify A
        · obtain ⟨e⟩ := h
          exact Or.inl (Quotient.sound (isBrauerEquivalent_of_algEquiv A R n hn e))
        · obtain ⟨e⟩ := h
          exact Or.inr (Quotient.sound (isBrauerEquivalent_of_algEquiv A H n hn e))
  · intro F _ _
    let O : CSA.{u, u} F := ⟨AlgCat.of F F⟩
    have hall : ∀ x : BrauerGroup.{u, u} F, x = Quotient.mk _ O := by
      intro x
      induction x using Quotient.inductionOn with
      | h A =>
        obtain ⟨n, hn, ⟨e⟩⟩ := csa_finite_field_split F A
        exact Quotient.sound (isBrauerEquivalent_of_algEquiv A O n hn e)
    rw [Nat.card_eq_one_iff_unique]
    exact ⟨⟨fun x y => (hall x).trans (hall y).symm⟩, ⟨Quotient.mk _ O⟩⟩

/-! Worked examples from the card, checked exactly. -/

-- (1, 3): (1 + i)(1 - i) = 0, a zero divisor.
example : (⟨1, 1, 0, 0⟩ : ℍ[ℚ, 1, 3]) * ⟨1, -1, 0, 0⟩ = 0 := by
  ext <;> norm_num

-- (1, 3) is M_2(Q): I = [[1, 0], [0, -1]], J = [[0, 3], [1, 0]] obey I² = 1, J² = 3, IJ = -JI.
example : (!![1, 0; 0, -1] : Matrix (Fin 2) (Fin 2) ℚ) * !![1, 0; 0, -1] = 1 ∧
    (!![0, 3; 1, 0] : Matrix (Fin 2) (Fin 2) ℚ) * !![0, 3; 1, 0] = (3 : ℚ) • 1 ∧
    (!![1, 0; 0, -1] : Matrix (Fin 2) (Fin 2) ℚ) * !![0, 3; 1, 0] =
      -((!![0, 3; 1, 0] : Matrix (Fin 2) (Fin 2) ℚ) * !![1, 0; 0, -1]) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply]

-- (-1, -1): (1 + i + j + k)(1 - i - j - k) = 4, so the inverse is (1 - i - j - k)/4.
example : (⟨1, 1, 1, 1⟩ : ℍ[ℚ, -1, -1]) * ⟨1, -1, -1, -1⟩ = ⟨4, 0, 0, 0⟩ := by
  ext <;> norm_num

-- Skolem-Noether in (-1, -1): u = 1 + i + j + k satisfies u i = j u, u j = k u, u k = i u.
example :
    let u : ℍ[ℚ, -1, -1] := ⟨1, 1, 1, 1⟩
    u * ⟨0, 1, 0, 0⟩ = ⟨0, 0, 1, 0⟩ * u ∧ u * ⟨0, 0, 1, 0⟩ = ⟨0, 0, 0, 1⟩ * u ∧
      u * ⟨0, 0, 0, 1⟩ = ⟨0, 1, 0, 0⟩ * u := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> norm_num

-- (-1, -1) over F_3: I = [[0, -1], [1, 0]], J = [[1, 1], [1, -1]] obey I² = J² = -1, IJ = -JI.
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 3)) * !![0, -1; 1, 0] = -1 ∧
    (!![1, 1; 1, -1] : Matrix (Fin 2) (Fin 2) (ZMod 3)) * !![1, 1; 1, -1] = -1 ∧
    (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 3)) * !![1, 1; 1, -1] =
      -((!![1, 1; 1, -1] : Matrix (Fin 2) (Fin 2) (ZMod 3)) * !![0, -1; 1, 0]) := by
  decide

-- Odd places: 1² + 1² ≡ -1 (mod 3), 0² + 2² ≡ -1 (mod 5), 2² + 3² ≡ -1 (mod 7).
example : (1 ^ 2 + 1 ^ 2 + 1) % 3 = 0 ∧ (0 ^ 2 + 2 ^ 2 + 1) % 5 = 0 ∧
    (2 ^ 2 + 3 ^ 2 + 1) % 7 = 0 := by
  decide

-- Place 2: four squares, not all even, never add to 0 mod 8.
example : ∀ x y z w : ZMod 8, x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2 = 0 →
    2 ∣ x.val ∧ 2 ∣ y.val ∧ 2 ∣ z.val ∧ 2 ∣ w.val := by
  decide

-- Br(F_p) = 0 for quaternions: over F_5 and F_7 every (a, b) with a, b ≠ 0 splits.
example : ∀ a b : ZMod 5, a ≠ 0 → b ≠ 0 → ∃ x y : ZMod 5, a * x ^ 2 + b * y ^ 2 = 1 := by
  decide

example : ∀ a b : ZMod 7, a ≠ 0 → b ≠ 0 → ∃ x y : ZMod 7, a * x ^ 2 + b * y ^ 2 = 1 := by
  decide

#print axioms central_simple_algebra_splits_over_finite_extension
#print axioms skolem_noether
#print axioms brauerGroup_real_two_and_finite_field_trivial
