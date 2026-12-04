-- Modules, comodules and integrals: a finite-dimensional Hopf algebra over a field is semisimple exactly when a nonzero left integral has nonzero counit, and in a group algebra k[G] the sum of all g is a left integral with counit |G|, so k[G] is semisimple exactly when |G| is nonzero in k.
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RepresentationTheory.Maschke
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Matrix.Mul
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Projection

open Coalgebra

open TensorProduct in
/-- The averaging map `a ⊗ b ↦ (v ↦ a * p (b * v))`. -/
noncomputable def hopfAvg {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H) :
    H ⊗[k] H →ₗ[k] (H →ₗ[k] H) :=
  TensorProduct.lift <| LinearMap.mk₂ k
    (fun a b => LinearMap.mulLeft k a ∘ₗ p ∘ₗ LinearMap.mulLeft k b)
    (by intros; ext; simp [add_mul])
    (by intros; ext; simp)
    (by intros; ext; simp [add_mul, mul_add])
    (by intros; ext; simp)

#print axioms hopfAvg

open TensorProduct in
lemma hopfAvg_tmul {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H) (a b v : H) :
    hopfAvg p (a ⊗ₜ b) v = a * p (b * v) := rfl

#print axioms hopfAvg_tmul

open TensorProduct in
lemma hopfAvg_mul_right {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H)
    (t : H ⊗[k] H) (h v : H) :
    hopfAvg p (t * (1 ⊗ₜ h)) v = hopfAvg p t (h * v) := by
  induction t using TensorProduct.inductionOn with
  | tmul a b => simp [Algebra.TensorProduct.tmul_mul_tmul, hopfAvg_tmul, mul_assoc]
  | add x y hx hy => simp [add_mul, hx, hy]

#print axioms hopfAvg_mul_right

open TensorProduct in
lemma hopfAvg_mul_left {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H)
    (t : H ⊗[k] H) (h v : H) :
    hopfAvg p ((h ⊗ₜ 1) * t) v = h * hopfAvg p t v := by
  induction t using TensorProduct.inductionOn with
  | tmul a b => simp [Algebra.TensorProduct.tmul_mul_tmul, hopfAvg_tmul, mul_assoc]
  | add x y hx hy => simp [mul_add, hx, hy]

#print axioms hopfAvg_mul_left

open TensorProduct in
lemma hopfAvg_mem {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H)
    (W : Submodule H H) (hp : ∀ v, p v ∈ W) (t : H ⊗[k] H) (v : H) :
    hopfAvg p t v ∈ W := by
  induction t using TensorProduct.inductionOn with
  | tmul a b => exact W.smul_mem a (hp _)
  | add x y hx hy => simpa using W.add_mem hx hy

#print axioms hopfAvg_mem

open TensorProduct in
lemma hopfAvg_of_mem {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H)
    (W : Submodule H H) (hp : ∀ w ∈ W, p w = w) (t : H ⊗[k] H) (w : H) (hw : w ∈ W) :
    hopfAvg p t w = LinearMap.mul' k H t * w := by
  induction t using TensorProduct.inductionOn with
  | tmul a b =>
    have hb : b * w ∈ W := W.smul_mem b hw
    simp [hopfAvg_tmul, hp _ hb, mul_assoc]
  | add x y hx hy => simp [hx, hy, add_mul]

#print axioms hopfAvg_of_mem

open TensorProduct HopfAlgebra in
lemma lTensor_antipode_tmul_mul {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (b d : H) (z : H ⊗[k] H) :
    (antipode k).lTensor H ((b ⊗ₜ d) * z) =
      (b ⊗ₜ 1) * (antipode k).lTensor H z * (1 ⊗ₜ antipode k d) := by
  induction z using TensorProduct.inductionOn with
  | tmul u v => simp [Algebra.TensorProduct.tmul_mul_tmul, antipode_mul_antidistrib]
  | add x y hx hy => simp [mul_add, add_mul, hx, hy]

#print axioms lTensor_antipode_tmul_mul

open TensorProduct in
/-- `a ⊗ c ↦ (a ⊗ 1) X (1 ⊗ c)`. -/
noncomputable def sandwich {k H : Type*} [Field k] [Ring H] [Algebra k H] (X : H ⊗[k] H) :
    H ⊗[k] H →ₗ[k] H ⊗[k] H :=
  TensorProduct.lift <| LinearMap.mk₂ k
    (fun a c => (a ⊗ₜ 1) * X * (1 ⊗ₜ c))
    (by intros; simp [add_tmul, add_mul])
    (by intros; rw [← smul_tmul', smul_mul_assoc, smul_mul_assoc])
    (by intros; simp [tmul_add, mul_add])
    (by intros; simp [tmul_smul])

#print axioms sandwich

open TensorProduct in
lemma sandwich_tmul {k H : Type*} [Field k] [Ring H] [Algebra k H] (X : H ⊗[k] H) (a c : H) :
    sandwich X (a ⊗ₜ c) = (a ⊗ₜ 1) * X * (1 ⊗ₜ c) := rfl

#print axioms sandwich_tmul

open TensorProduct HopfAlgebra in
lemma integral_tensor_identity {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (Λ : H) (hΛ : ∀ h : H, h * Λ = counit (R := k) h • Λ) (h : H) :
    (antipode k).lTensor H (comul Λ) * (1 ⊗ₜ h) =
      (h ⊗ₜ 1) * (antipode k).lTensor H (comul Λ) := by
  set X := (antipode k).lTensor H (comul (R := k) Λ) with hX
  set M : H ⊗[k] H →ₗ[k] H := LinearMap.mul' k H ∘ₗ (antipode k).rTensor H with hM
  set N : H ⊗[k] H →ₗ[k] H := TensorProduct.lift (LinearMap.lsmul k H ∘ₗ counit) with hN
  -- inner claim
  have claim2 : ∀ (s : H ⊗[k] H) (c : H),
      sandwich X (M.lTensor H (TensorProduct.assoc k H H H (s ⊗ₜ c))) =
        (antipode k).lTensor H (s * comul Λ) * (1 ⊗ₜ c) := by
    intro s c
    induction s using TensorProduct.inductionOn with
    | tmul b d =>
      rw [lTensor_antipode_tmul_mul]
      simp [hM, hX, sandwich_tmul, mul_assoc, Algebra.TensorProduct.tmul_mul_tmul]
    | add x y hx hy => simp [add_tmul, hx, hy, add_mul]
  have claim : ∀ t : H ⊗[k] H,
      sandwich X (M.lTensor H (TensorProduct.assoc k H H H (comul.rTensor H t))) =
        X * (1 ⊗ₜ N t) := by
    intro t
    induction t using TensorProduct.inductionOn with
    | tmul a c =>
      rw [LinearMap.rTensor_tmul, claim2, ← Bialgebra.comul_mul, hΛ]
      simp [hN, hX, tmul_smul]
    | add x y hx hy => simp [hx, hy, tmul_add, mul_add]
  have hNc : N (comul h) = h := by
    simpa using congr($(lift_lsmul_comp_counit_comp_comul (R := k) (A := H)) h)
  have hMc : M.lTensor H (comul.lTensor H (comul (R := k) h)) = h ⊗ₜ 1 := by
    rw [← LinearMap.lTensor_comp_apply]
    have : M ∘ₗ comul = Algebra.linearMap k H ∘ₗ counit := by
      rw [hM, LinearMap.comp_assoc]; exact mul_antipode_rTensor_comul
    rw [this, LinearMap.lTensor_comp_apply, lTensor_counit_comul]
    simp
  calc X * (1 ⊗ₜ h) = X * (1 ⊗ₜ N (comul h)) := by rw [hNc]
    _ = sandwich X (M.lTensor H (TensorProduct.assoc k H H H (comul.rTensor H (comul h)))) :=
        (claim _).symm
    _ = sandwich X (h ⊗ₜ 1) := by rw [coassoc_apply, hMc]
    _ = (h ⊗ₜ 1) * X := by rw [sandwich_tmul, ← Algebra.TensorProduct.one_def, mul_one]

#print axioms integral_tensor_identity


/-- Maschke's theorem for Hopf algebras (Larson and Sweedler). Let H be a finite-dimensional
Hopf algebra over a field k and let Λ be a nonzero left integral, that is, h Λ = ε(h) Λ for
every h in H. Then H is semisimple (every module splits into simple pieces) exactly when
ε(Λ) ≠ 0. -/
theorem isSemisimpleRing_iff_counit_left_integral_ne_zero
    {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H] [FiniteDimensional k H]
    (Λ : H) (hΛ0 : Λ ≠ 0) (hΛ : ∀ h : H, h * Λ = counit (R := k) h • Λ) :
    IsSemisimpleRing H ↔ counit (R := k) Λ ≠ 0 := by
  constructor
  · intro hss hε
    obtain ⟨M, hM⟩ := exists_isCompl (Submodule.span H {Λ})
    let π := Submodule.projectionOnto _ M hM
    have h1 : π Λ = ⟨Λ, Submodule.mem_span_singleton_self Λ⟩ :=
      Submodule.projectionOnto_apply_left hM ⟨Λ, Submodule.mem_span_singleton_self Λ⟩
    obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp (π 1).2
    have h2 : π Λ = Λ • π 1 := by rw [← π.map_smul, smul_eq_mul, mul_one]
    have h3 : ((π Λ : _) : H) = 0 := by
      rw [h2, Submodule.coe_smul, ← ha, smul_eq_mul, smul_eq_mul, ← mul_assoc, hΛ,
        Bialgebra.counit_mul, hε, zero_mul, zero_smul]
    exact hΛ0 (by rw [h1] at h3; exact h3)
  · intro hε
    refine { exists_isCompl := fun W => ?_ }
    obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective (W.restrictScalars k).subtype
      (Submodule.ker_subtype _)
    let p : H →ₗ[k] H := (W.restrictScalars k).subtype ∘ₗ g
    have hp1 : ∀ v, p v ∈ W := fun v => (g v).2
    have hp2 : ∀ w ∈ W, p w = w := fun w hw => by
      have := congr($hg ⟨w, hw⟩)
      simp only [LinearMap.comp_apply, LinearMap.id_apply] at this
      exact congrArg Subtype.val this
    let X := (HopfAlgebra.antipode k).lTensor H (comul (R := k) Λ)
    let P := hopfAvg p X
    have hPmul : ∀ h v, P (h * v) = h * P v := by
      intro h v
      simp only [P, X]
      rw [← hopfAvg_mul_right, integral_tensor_identity Λ hΛ, hopfAvg_mul_left]
    have hPW : ∀ w ∈ W, P w = counit (R := k) Λ • w := by
      intro w hw
      simp only [P, X]
      rw [hopfAvg_of_mem p W hp2 _ w hw, HopfAlgebra.mul_antipode_lTensor_comul_apply,
        Algebra.smul_def]
    let f : H →ₗ[H] W :=
      { toFun := fun v => ⟨(counit (R := k) Λ)⁻¹ • P v,
          W.smul_of_tower_mem _ (hopfAvg_mem p W hp1 X v)⟩
        map_add' := by intros; ext; simp [smul_add]
        map_smul' := by
          intro h v
          ext
          simp [hPmul] }
    refine ⟨LinearMap.ker f, LinearMap.isCompl_of_proj (fun x => ?_)⟩
    ext
    simp [f, hPW _ x.2, smul_smul, inv_mul_cancel₀ hε]

/-- In the group algebra k[G] of a finite group, Λ = Σ_g g is a left integral,
h Λ = ε(h) Λ for every h, and its counit is ε(Λ) = |G|. -/
theorem group_algebra_sum_is_left_integral_with_counit_card
    {k G : Type*} [Field k] [Group G] [Fintype G] :
    (∀ h : MonoidAlgebra k G,
      h * (∑ g : G, MonoidAlgebra.single g (1 : k)) =
        counit (R := k) h • (∑ g : G, MonoidAlgebra.single g (1 : k))) ∧
    counit (R := k) (∑ g : G, MonoidAlgebra.single g (1 : k)) = (Fintype.card G : k) := by
  constructor
  · intro h
    induction h using MonoidAlgebra.induction_linear with
    | zero => simp
    | add f g hf hg => rw [add_mul, hf, hg, map_add, add_smul]
    | single x a =>
      calc MonoidAlgebra.single x a * (∑ g : G, MonoidAlgebra.single g (1 : k))
          = ∑ g : G, MonoidAlgebra.single (x * g) a := by
            simp [Finset.mul_sum, MonoidAlgebra.single_mul_single]
        _ = ∑ g : G, MonoidAlgebra.single g a :=
            Fintype.sum_equiv (Equiv.mulLeft x) _ _ (fun _ => rfl)
        _ = counit (R := k) (MonoidAlgebra.single x a) •
              (∑ g : G, MonoidAlgebra.single g (1 : k)) := by
            simp [Finset.smul_sum, MonoidAlgebra.counit_single]
  · simp [map_sum]

/-- Classical Maschke and its converse, the case H = k[G] of the theorem: the group algebra of a
finite group over a field k is semisimple exactly when |G| is nonzero in k, that is, when the
characteristic of k does not divide |G|. -/
theorem group_algebra_isSemisimpleRing_iff_card_ne_zero
    {k G : Type*} [Field k] [Group G] [Fintype G] :
    IsSemisimpleRing (MonoidAlgebra k G) ↔ (Fintype.card G : k) ≠ 0 := by
  obtain ⟨h1, h2⟩ := group_algebra_sum_is_left_integral_with_counit_card (k := k) (G := G)
  constructor
  · intro hss
    have hΛ0 : (∑ g : G, MonoidAlgebra.single g (1 : k)) ≠ 0 := by
      intro h0
      have := congrArg (fun f => f.coeff 1) h0
      simp [MonoidAlgebra.coeff_sum, MonoidAlgebra.coeff_single] at this
    have := (isSemisimpleRing_iff_counit_left_integral_ne_zero _ hΛ0 h1).mp hss
    rwa [h2] at this
  · intro h
    have : NeZero (Nat.card G : k) := ⟨by simpa [Nat.card_eq_fintype_card] using h⟩
    infer_instance

-- The triangle's group S_3 has six symmetries, so ε(Λ) = 6.
example : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by decide
-- 6 mod 2, 3, 5, 7 is 0, 0, 1, 6: k[S_3] fails mod 2 and 3, splits mod 5 and 7.
example : (6 : ZMod 2) = 0 := by decide
example : (6 : ZMod 3) = 0 := by decide
example : (6 : ZMod 5) = 1 := by decide
example : (6 : ZMod 7) = 6 := by decide
-- The idempotent mod 7: 6 × 6 = 36 is 1 mod 7, so e = 6 Λ.
example : (6 * 6 : ZMod 7) = 1 := by decide
-- Nichols-Zoeller in H_4: span(1, g) has dimension 2, which divides 4; span(1, x, gx) has
-- dimension 3, which does not, and 4 mod 3 = 1.
example : 2 ∣ 4 ∧ ¬ 3 ∣ 4 ∧ 4 % 3 = 1 := by decide
-- Comodules on the plane: over F_2, 8 idempotent 2 by 2 matrices (gradings) and 4 with A A = 1
-- (actions of Z/2); over F_3, 14 of each.
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 2) => A * A = A).card = 8 := by
  decide
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 2) => A * A = 1).card = 4 := by
  decide
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => A * A = A).card = 14 := by
  decide
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => A * A = 1).card = 14 := by
  decide

#print axioms isSemisimpleRing_iff_counit_left_integral_ne_zero
#print axioms group_algebra_sum_is_left_integral_with_counit_card
#print axioms group_algebra_isSemisimpleRing_iff_card_ne_zero
