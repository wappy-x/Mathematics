-- Quasitriangular Hopf algebras: a universal R-matrix solves the Yang-Baxter equation, flip after R is a module isomorphism V ⊗ W → W ⊗ V, and k[Z/2] has a second R-matrix when 2 is invertible.
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.Algebra.Algebra.Tower
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp

open TensorProduct Coalgebra

namespace Quasitriangular

variable {R : Type*} [CommRing R] {H : Type*} [Ring H] [HopfAlgebra R H]

/-- `R₁₂ = Σ aᵢ ⊗ bᵢ ⊗ 1` in `(H ⊗ H) ⊗ H`. -/
noncomputable def r12 (x : H ⊗[R] H) : (H ⊗[R] H) ⊗[R] H := x ⊗ₜ[R] (1 : H)

/-- `R₁₃ = Σ aᵢ ⊗ 1 ⊗ bᵢ` in `(H ⊗ H) ⊗ H`. -/
noncomputable def r13 (x : H ⊗[R] H) : (H ⊗[R] H) ⊗[R] H :=
  TensorProduct.map ((TensorProduct.mk R H H).flip 1) LinearMap.id x

/-- `R₂₃ = Σ 1 ⊗ aᵢ ⊗ bᵢ` in `(H ⊗ H) ⊗ H`. -/
noncomputable def r23 (x : H ⊗[R] H) : (H ⊗[R] H) ⊗[R] H :=
  TensorProduct.map (TensorProduct.mk R H H 1) LinearMap.id x

/-- `(H, Rm)` is quasitriangular: `Rm` is invertible (a unit of `H ⊗ H`) and
QT1 `Rm Δ(h) Rm⁻¹ = Δᵒᵖ(h)`, QT2 `(Δ ⊗ id)(Rm) = R₁₃ R₂₃`, QT3 `(id ⊗ Δ)(Rm) = R₁₃ R₁₂`. -/
def IsUniversalRMatrix (Rm : (H ⊗[R] H)ˣ) : Prop :=
  (∀ h : H, (Rm : H ⊗[R] H) * comul (R := R) h * ((Rm⁻¹ : (H ⊗[R] H)ˣ) : H ⊗[R] H) =
      TensorProduct.comm R H H (comul (R := R) h)) ∧
  LinearMap.rTensor H (comul (R := R) (A := H)) (Rm : H ⊗[R] H) =
      r13 (Rm : H ⊗[R] H) * r23 (Rm : H ⊗[R] H) ∧
  (TensorProduct.assoc R H H H).symm
      (LinearMap.lTensor H (comul (R := R) (A := H)) (Rm : H ⊗[R] H)) =
      r13 (Rm : H ⊗[R] H) * r12 (Rm : H ⊗[R] H)

lemma qt1_mul (Rm : (H ⊗[R] H)ˣ) (hR : IsUniversalRMatrix Rm) (h : H) :
    (Rm : H ⊗[R] H) * comul (R := R) h =
      TensorProduct.comm R H H (comul (R := R) h) * (Rm : H ⊗[R] H) := by
  rw [← hR.1 h, mul_assoc ((Rm : H ⊗[R] H) * comul (R := R) h), Units.inv_mul, mul_one]

lemma swap12_r12_rTensor (Rm : (H ⊗[R] H)ˣ) (hR : IsUniversalRMatrix Rm) (x : H ⊗[R] H) :
    r12 (Rm : H ⊗[R] H) * LinearMap.rTensor H (comul (R := R) (A := H)) x =
      Algebra.TensorProduct.map (Algebra.TensorProduct.comm R H H).toAlgHom (AlgHom.id R H)
        (LinearMap.rTensor H (comul (R := R) (A := H)) x) * r12 (Rm : H ⊗[R] H) := by
  induction x using TensorProduct.inductionOn with
  | tmul a b =>
    simp only [r12, LinearMap.rTensor_tmul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul,
      Algebra.TensorProduct.map_tmul, AlgHom.coe_id, id_eq, qt1_mul Rm hR]
    rfl
  | add x y hx hy => simp only [map_add, mul_add, add_mul, hx, hy]

lemma swap12_r13 (x : H ⊗[R] H) :
    Algebra.TensorProduct.map (Algebra.TensorProduct.comm R H H).toAlgHom (AlgHom.id R H)
      (r13 x) = r23 x := by
  induction x using TensorProduct.inductionOn with
  | tmul a b => simp [r13, r23]
  | add x y hx hy => simp only [r13, r23, map_add] at *; rw [hx, hy]

lemma swap12_r23 (x : H ⊗[R] H) :
    Algebra.TensorProduct.map (Algebra.TensorProduct.comm R H H).toAlgHom (AlgHom.id R H)
      (r23 x) = r13 x := by
  induction x using TensorProduct.inductionOn with
  | tmul a b => simp [r13, r23]
  | add x y hx hy => simp only [r13, r23, map_add] at *; rw [hx, hy]

/-- The quantum Yang-Baxter equation: for a quasitriangular Hopf algebra `(H, R)`,
`R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂` in `H ⊗ H ⊗ H`. -/
theorem yang_baxter_of_universal_r_matrix (Rm : (H ⊗[R] H)ˣ) (hR : IsUniversalRMatrix Rm) :
    r12 (Rm : H ⊗[R] H) * r13 (Rm : H ⊗[R] H) * r23 (Rm : H ⊗[R] H) =
      r23 (Rm : H ⊗[R] H) * r13 (Rm : H ⊗[R] H) * r12 (Rm : H ⊗[R] H) := by
  rw [mul_assoc, ← hR.2.1, swap12_r12_rTensor Rm hR, hR.2.1, map_mul, swap12_r13, swap12_r23]

/-- How an element `Σ aᵢ ⊗ bᵢ` of `H ⊗ H` acts on `V ⊗ W`: `v ⊗ w ↦ Σ aᵢ v ⊗ bᵢ w`.
The action of `h ∈ H` on the tensor product module is that of `Δ(h)`. -/
noncomputable def act2 (V W : Type*) [AddCommGroup V] [Module R V] [Module H V]
    [IsScalarTower R H V] [AddCommGroup W] [Module R W] [Module H W] [IsScalarTower R H W] :
    H ⊗[R] H →ₗ[R] (V ⊗[R] W →ₗ[R] V ⊗[R] W) :=
  TensorProduct.homTensorHomMap (RingHom.id R) V W V W ∘ₗ
    TensorProduct.map (Algebra.lsmul R R V).toLinearMap (Algebra.lsmul R R W).toLinearMap

section act
variable (V W : Type*) [AddCommGroup V] [Module R V] [Module H V]
    [IsScalarTower R H V] [AddCommGroup W] [Module R W] [Module H W] [IsScalarTower R H W]

lemma act2_tmul (a b : H) (v : V) (w : W) :
    act2 V W (a ⊗ₜ[R] b) (v ⊗ₜ[R] w) = (a • v) ⊗ₜ[R] (b • w) := by
  simp [act2]

lemma act2_mul (x y : H ⊗[R] H) : act2 V W (x * y) = act2 V W x ∘ₗ act2 V W y := by
  induction x using TensorProduct.inductionOn with
  | tmul a b =>
    induction y using TensorProduct.inductionOn with
    | tmul c d =>
      apply TensorProduct.ext'
      intro v w
      simp [Algebra.TensorProduct.tmul_mul_tmul, act2_tmul, mul_smul]
    | add y z hy hz => simp only [mul_add, map_add, hy, hz, LinearMap.comp_add]
  | add x z hx hz => simp only [add_mul, map_add, hx, hz, LinearMap.add_comp]

lemma act2_one : act2 V W (1 : H ⊗[R] H) = LinearMap.id := by
  apply TensorProduct.ext'
  intro v w
  simp [Algebra.TensorProduct.one_def, act2_tmul]

lemma comm_act2 (y : H ⊗[R] H) (x : V ⊗[R] W) :
    TensorProduct.comm R V W (act2 V W y x) =
      act2 W V (TensorProduct.comm R H H y) (TensorProduct.comm R V W x) := by
  induction y using TensorProduct.inductionOn with
  | tmul a b =>
    induction x using TensorProduct.inductionOn with
    | tmul v w => simp [act2_tmul]
    | add x z hx hz => simp only [map_add, hx, hz]
  | add y z hy hz => simp only [map_add, LinearMap.add_apply, hy, hz]

end act

/-- For a quasitriangular Hopf algebra `(H, R)` and any two `H`-modules `V`, `W`, the braiding
`c = flip ∘ R : V ⊗ W → W ⊗ V`, `v ⊗ w ↦ Σ bᵢ w ⊗ aᵢ v`, is bijective and commutes with the
action of every `h ∈ H`; so `V ⊗ W ≅ W ⊗ V` as `H`-modules. -/
theorem braiding_is_module_isomorphism (Rm : (H ⊗[R] H)ˣ) (hR : IsUniversalRMatrix Rm)
    (V W : Type*) [AddCommGroup V] [Module R V] [Module H V] [IsScalarTower R H V]
    [AddCommGroup W] [Module R W] [Module H W] [IsScalarTower R H W] :
    Function.Bijective (TensorProduct.comm R V W ∘ act2 V W (Rm : H ⊗[R] H)) ∧
      ∀ (h : H) (x : V ⊗[R] W),
        TensorProduct.comm R V W (act2 V W (Rm : H ⊗[R] H) (act2 V W (comul (R := R) h) x)) =
          act2 W V (comul (R := R) h)
            (TensorProduct.comm R V W (act2 V W (Rm : H ⊗[R] H) x)) := by
  refine ⟨?_, ?_⟩
  · refine (TensorProduct.comm R V W).bijective.comp ?_
    refine Function.bijective_iff_has_inverse.mpr
      ⟨act2 V W ((Rm⁻¹ : (H ⊗[R] H)ˣ) : H ⊗[R] H), fun x => ?_, fun x => ?_⟩
    · rw [← LinearMap.comp_apply, ← act2_mul, Units.inv_mul, act2_one, LinearMap.id_apply]
    · rw [← LinearMap.comp_apply, ← act2_mul, Units.mul_inv, act2_one, LinearMap.id_apply]
  · intro h x
    rw [← LinearMap.comp_apply (act2 V W _), ← act2_mul, qt1_mul Rm hR, act2_mul,
      LinearMap.comp_apply, comm_act2, TensorProduct.comm_comm]

section z2
variable {k : Type*} [Field k] {A : Type*} [CommRing A] [HopfAlgebra k A]

lemma z2_sq (g : A) (hg : g * g = 1) (h2 : (2 : k) ≠ 0) :
    ((2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) *
      ((2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) = 1 := by
  have e : g ⊗ₜ[k] g = (g ⊗ₜ[k] (1 : A)) * ((1 : A) ⊗ₜ[k] g) := by
    simp [Algebra.TensorProduct.tmul_mul_tmul]
  have ha : (g ⊗ₜ[k] (1 : A)) * (g ⊗ₜ[k] (1 : A)) = 1 := by
    simp [Algebra.TensorProduct.tmul_mul_tmul, hg, Algebra.TensorProduct.one_def]
  have hb : ((1 : A) ⊗ₜ[k] g) * ((1 : A) ⊗ₜ[k] g) = 1 := by
    simp [Algebra.TensorProduct.tmul_mul_tmul, hg, Algebra.TensorProduct.one_def]
  have hc : algebraMap k (A ⊗[k] A) (2 : k)⁻¹ * 2 = 1 := by
    rw [← map_ofNat (algebraMap k (A ⊗[k] A)) 2, ← map_mul, inv_mul_cancel₀ h2, map_one]
  rw [e, Algebra.smul_def, ← Algebra.TensorProduct.one_def]
  generalize g ⊗ₜ[k] (1 : A) = a at *
  generalize (1 : A) ⊗ₜ[k] g = b at *
  generalize algebraMap k (A ⊗[k] A) (2 : k)⁻¹ = c at *
  linear_combination c ^ 2 * (2 + (b * b - 1) - 2 * b) * ha + c ^ 2 * (2 - 2 * a) * hb +
    (2 * c + 1) * hc

lemma z2_qt2 (g : A) (hg : g * g = 1) (hΔ : comul (R := k) g = g ⊗ₜ[k] g) (h2 : (2 : k) ≠ 0)
    (x : A ⊗[k] A)
    (hx : x = (2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) :
    LinearMap.rTensor A (comul (R := k) (A := A)) x = r13 x * r23 x := by
  subst hx
  simp only [r13, r23, map_smul, map_add, map_sub, LinearMap.rTensor_tmul, hΔ, Bialgebra.comul_one,
    TensorProduct.map_tmul, LinearMap.id_apply, TensorProduct.mk_apply, LinearMap.flip_apply,
    smul_mul_smul_comm, add_mul, mul_add, sub_mul, mul_sub, Algebra.TensorProduct.tmul_mul_tmul,
    mul_one, one_mul, hg, Algebra.TensorProduct.one_def]
  match_scalars
  all_goals (field_simp; try ring)

lemma z2_qt3 (g : A) (hg : g * g = 1) (hΔ : comul (R := k) g = g ⊗ₜ[k] g) (h2 : (2 : k) ≠ 0)
    (x : A ⊗[k] A)
    (hx : x = (2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) :
    (TensorProduct.assoc k A A A).symm (LinearMap.lTensor A (comul (R := k) (A := A)) x) =
      r13 x * r12 x := by
  subst hx
  simp only [r13, r12, map_smul, map_add, map_sub, LinearMap.lTensor_tmul, hΔ, Bialgebra.comul_one,
    TensorProduct.map_tmul, LinearMap.id_apply, TensorProduct.mk_apply, LinearMap.flip_apply,
    TensorProduct.assoc_symm_tmul, TensorProduct.add_tmul, TensorProduct.sub_tmul,
    ← TensorProduct.smul_tmul',
    smul_mul_smul_comm, add_mul, mul_add, sub_mul, mul_sub, Algebra.TensorProduct.tmul_mul_tmul,
    mul_one, one_mul, hg, Algebra.TensorProduct.one_def]
  match_scalars
  all_goals (field_simp; try ring)

lemma z2_universal [IsCocomm k A] (g : A) (hg : g * g = 1) (hΔ : comul (R := k) g = g ⊗ₜ[k] g)
    (h2 : (2 : k) ≠ 0) (Rm : (A ⊗[k] A)ˣ)
    (hx : (Rm : A ⊗[k] A) =
      (2 : k)⁻¹ • ((1 : A) ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] g + g ⊗ₜ[k] (1 : A) - g ⊗ₜ[k] g)) :
    IsUniversalRMatrix Rm := by
  refine ⟨fun h => ?_, z2_qt2 g hg hΔ h2 _ hx, z2_qt3 g hg hΔ h2 _ hx⟩
  rw [mul_comm (Rm : A ⊗[k] A), mul_assoc, Units.mul_inv, mul_one, comm_comul]

end z2

/-- On the group algebra `k[Z/2]` with generator `g`, over a field in which `2 ≠ 0`,
`R = ½(1 ⊗ 1 + 1 ⊗ g + g ⊗ 1 − g ⊗ g)` is a universal R-matrix different from `1 ⊗ 1`. -/
theorem z2_r_matrix (k : Type*) [Field k] (h2 : (2 : k) ≠ 0) :
    ∃ Rm : (MonoidAlgebra k (Multiplicative (ZMod 2)) ⊗[k]
        MonoidAlgebra k (Multiplicative (ZMod 2)))ˣ,
      (Rm : MonoidAlgebra k (Multiplicative (ZMod 2)) ⊗[k]
          MonoidAlgebra k (Multiplicative (ZMod 2))) =
        (2 : k)⁻¹ •
          ((1 : MonoidAlgebra k (Multiplicative (ZMod 2))) ⊗ₜ[k]
              (1 : MonoidAlgebra k (Multiplicative (ZMod 2))) +
            (1 : MonoidAlgebra k (Multiplicative (ZMod 2))) ⊗ₜ[k]
              MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) +
            MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) ⊗ₜ[k]
              (1 : MonoidAlgebra k (Multiplicative (ZMod 2))) -
            MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) ⊗ₜ[k]
              MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2))) ∧
      IsUniversalRMatrix Rm ∧ Rm ≠ 1 := by
  have hg : MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) *
      MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) = 1 := by
    rw [← map_mul, ← ofAdd_add, show (1 + 1 : ZMod 2) = 0 by decide, ofAdd_zero, map_one]
  have hΔ : comul (R := k) (MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2))) =
      MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) ⊗ₜ[k]
        MonoidAlgebra.of k _ (Multiplicative.ofAdd (1 : ZMod 2)) :=
    (MonoidAlgebra.isGroupLikeElem_of _).comul_eq_tmul_self
  have hne : Multiplicative.ofAdd (1 : ZMod 2) ≠ 1 := by decide
  refine ⟨⟨_, _, z2_sq _ hg h2, z2_sq _ hg h2⟩, rfl, z2_universal _ hg hΔ h2 _ rfl, ?_⟩
  intro h
  have h1 := congrArg Units.val h
  simp only [Units.val_one] at h1
  let φ : MonoidAlgebra k (Multiplicative (ZMod 2)) →ₗ[k] k :=
    Finsupp.lapply 1 ∘ₗ (MonoidAlgebra.coeffLinearEquiv k).toLinearMap
  have hφ1 : φ 1 = 1 := by simp [φ]
  have hφg : φ (MonoidAlgebra.single (Multiplicative.ofAdd (1 : ZMod 2)) 1) = 0 := by
    simp [φ, hne]
  have h3 := congrArg ((TensorProduct.lid k k).toLinearMap ∘ₗ TensorProduct.map φ φ) h1
  simp [Algebra.TensorProduct.one_def, hφ1, hφg] at h3
  exact one_ne_zero (by linear_combination h3 : (1 : k) = 0)

end Quasitriangular

-- 2R on sign ⊗ sign: 1 + (-1) + (-1) - (-1)(-1) = -2, so R acts as -1.
example : (1 : ℤ) + (-1) + (-1) - (-1) * (-1) = -2 := by norm_num
-- 2R on trivial ⊗ sign: 1 + (-1) + 1 - (-1) = 2, so R acts as 1.
example : (1 : ℤ) + (-1) + 1 - (-1) = 2 := by norm_num
-- dim D(S_3) = |S_3|² = 36.
example : Fintype.card (Equiv.Perm (Fin 3)) * Fintype.card (Equiv.Perm (Fin 3)) = 36 := by
  decide
-- The squared dimensions of the 8 simple modules of D(S_3) fill 36.
example : 1 + 1 + 4 + 9 + 9 + 4 + 4 + 4 = 36 ∧ 3 + 2 + 3 = 8 := by norm_num
-- The wrong pairing (each class with all simple modules of S_3) gives 84.
example : (1 + 9 + 4) * 6 = 84 := by norm_num
-- 18 commuting pairs in S_3.
example : (Finset.univ.filter (fun p : Equiv.Perm (Fin 3) × Equiv.Perm (Fin 3) =>
    p.1 * p.2 = p.2 * p.1)).card = 18 := by decide
-- The twisted swap: s t s = (2 3) for s = (1 2), t = (1 3), written on Fin 3 as 0, 1, 2.
example : (Equiv.swap (0 : Fin 3) 1 * Equiv.swap 0 2 * Equiv.swap 0 1 : Equiv.Perm (Fin 3)) =
    Equiv.swap 1 2 := by decide

open Quasitriangular in
#print axioms yang_baxter_of_universal_r_matrix
open Quasitriangular in
#print axioms braiding_is_module_isomorphism
open Quasitriangular in
#print axioms z2_r_matrix
open Quasitriangular in
#print axioms qt1_mul
open Quasitriangular in
#print axioms swap12_r12_rTensor
open Quasitriangular in
#print axioms swap12_r13
open Quasitriangular in
#print axioms swap12_r23
open Quasitriangular in
#print axioms act2_tmul
open Quasitriangular in
#print axioms act2_mul
open Quasitriangular in
#print axioms act2_one
open Quasitriangular in
#print axioms comm_act2
open Quasitriangular in
#print axioms z2_sq
open Quasitriangular in
#print axioms z2_qt2
open Quasitriangular in
#print axioms z2_qt3
open Quasitriangular in
#print axioms z2_universal
