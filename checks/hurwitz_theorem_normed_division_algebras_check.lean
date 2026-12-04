-- Hurwitz's theorem: a real algebra with a unit and a positive-definite quadratic norm that multiplies, N(xy) = N(x) N(y), is finite-dimensional of dimension 1, 2, 4 or 8, and the quaternion and octonion products give Euler's four-square and Degen's eight-square identities.
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Algebra.Ring.Identities
import Mathlib.Algebra.Quaternion
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.NormNum
import Mathlib

open Quaternion

section Hurwitz

open QuadraticMap

set_option linter.unusedSectionVars false


variable {A : Type*} [NonAssocRing A] [Module ℝ A] [IsScalarTower ℝ A A] [SMulCommClass ℝ A A]

/-- The trace `t(x) = polar N x 1` (twice the real part). -/
noncomputable def hzTr (N : QuadraticForm ℝ A) (x : A) : ℝ := polar N x 1

/-- The conjugate `x̄ = t(x) 1 - x`. -/
noncomputable def hzConj (N : QuadraticForm ℝ A) (x : A) : A := hzTr N x • (1 : A) - x

theorem hz_N_one [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) : N 1 = 1 := by
  have h := hmul 1 1
  rw [one_mul] at h
  have hp := hpos 1 one_ne_zero
  exact mul_left_cancel₀ hp.ne' (by rw [mul_one]; exact h.symm)

theorem hz_polar_one_one [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) : polar N 1 1 = 2 := by
  rw [polar_self, hz_N_one N hpos hmul]
  norm_num

theorem hz_N_add (N : QuadraticForm ℝ A) (x y : A) : N (x + y) = N x + N y + polar N x y := by
  simp only [polar]; ring

theorem hz_lin1 (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y z : A) :
    polar N (x * y) (x * z) = N x * polar N y z := by
  simp only [polar]; rw [← mul_add, hmul, hmul, hmul]; ring

theorem hz_lin1r (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y) (x w y : A) :
    polar N (x * y) (w * y) = polar N x w * N y := by
  simp only [polar]; rw [← add_mul, hmul, hmul, hmul]; ring

theorem hz_exch (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y)
    (x w y z : A) :
    polar N (x * y) (w * z) + polar N (w * y) (x * z) = polar N x w * polar N y z := by
  have h := hz_lin1 N hmul (x + w) y z
  have h1 := hz_lin1 N hmul x y z
  have h2 := hz_lin1 N hmul w y z
  simp only [add_mul, polar_add_left, polar_add_right, hz_N_add] at h
  linear_combination h - h1 - h2

theorem hz_L1 (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y z : A) :
    polar N (x * y) z = polar N y (hzConj N x * z) := by
  have h := hz_exch N hmul x 1 y z
  simp only [one_mul] at h
  simp only [hzConj, hzTr, sub_mul, smul_mul_assoc, one_mul, polar_sub_right, polar_smul_right,
    smul_eq_mul]
  linear_combination h

theorem hz_L1r (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y z : A) :
    polar N (x * y) z = polar N x (z * hzConj N y) := by
  have h := hz_exch N hmul x z y 1
  simp only [mul_one] at h
  simp only [hzConj, hzTr, mul_sub, mul_smul_comm, mul_one, polar_sub_right, polar_smul_right,
    smul_eq_mul]
  linear_combination h + polar_comm N x (z * y)

theorem hz_nondeg (N : QuadraticForm ℝ A) (hpos : N.PosDef) {u v : A}
    (h : ∀ z, polar N u z = polar N v z) : u = v := by
  by_contra hne
  have hp := hpos (u - v) (sub_ne_zero.mpr hne)
  have e : polar N (u - v) (u - v) = 0 := by rw [polar_sub_left, h, sub_self]
  rw [polar_self] at e
  norm_num at e
  linarith

theorem hz_tr_conj [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x : A) : hzTr N (hzConj N x) = hzTr N x := by
  simp only [hzConj, hzTr, polar_sub_left, polar_smul_left, smul_eq_mul,
    hz_polar_one_one N hpos hmul]
  ring

theorem hz_conj_conj [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x : A) : hzConj N (hzConj N x) = x := by
  rw [hzConj, hz_tr_conj N hpos hmul, hzConj, sub_sub_cancel]

theorem hz_L2 [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y : A) :
    hzConj N x * (x * y) = N x • y := by
  apply hz_nondeg N hpos
  intro z
  rw [hz_L1 N hmul, hz_conj_conj N hpos hmul, hz_lin1 N hmul, polar_smul_left, smul_eq_mul]

theorem hz_L2r [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y : A) :
    (y * x) * hzConj N x = N x • y := by
  apply hz_nondeg N hpos
  intro z
  rw [hz_L1r N hmul, hz_conj_conj N hpos hmul, hz_lin1r N hmul, polar_smul_left, smul_eq_mul,
    mul_comm]

theorem hz_conj_add (N : QuadraticForm ℝ A) (x y : A) :
    hzConj N (x + y) = hzConj N x + hzConj N y := by
  simp only [hzConj, hzTr, polar_add_left, add_smul]; abel

theorem hz_linL [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (p q r : A) :
    hzConj N p * (q * r) + hzConj N q * (p * r) = polar N p q • r := by
  have h := hz_L2 N hpos hmul (p + q) r
  simp only [hz_conj_add, add_mul, mul_add, hz_N_add, add_smul, hz_L2 N hpos hmul] at h
  linear_combination (norm := module) h

theorem hz_linR [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (p q r : A) :
    (r * p) * hzConj N q + (r * q) * hzConj N p = polar N p q • r := by
  have h := hz_L2r N hpos hmul (p + q) r
  simp only [hz_conj_add, add_mul, mul_add, hz_N_add, add_smul, hz_L2r N hpos hmul] at h
  linear_combination (norm := module) h

theorem hz_conj_mul [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y : A) :
    hzConj N (x * y) = hzConj N y * hzConj N x := by
  have h8 := hz_linL N hpos hmul y x 1
  simp only [mul_one] at h8
  have ht : hzTr N (x * y) = hzTr N y * hzTr N x - polar N x y := by
    simp only [hzTr]
    rw [hz_L1r N hmul, one_mul, hzConj, hzTr, polar_sub_right, polar_smul_right, smul_eq_mul]
  rw [hzConj, ht]
  simp only [hzConj, sub_mul, smul_mul_assoc, one_mul, mul_sub, mul_smul_comm, mul_one] at h8 ⊢
  linear_combination (norm := module) h8 - (polar_comm N x y) • (1 : A)

theorem hz_conj_mem (N : QuadraticForm ℝ A) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {x : A}
    (hx : x ∈ D) : hzConj N x ∈ D :=
  D.sub_mem (D.smul_mem _ h1) hx

theorem hz_conj_orth (N : QuadraticForm ℝ A) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) : hzConj N a = -a := by
  rw [hzConj, hzTr, polar_comm, ha 1 h1, zero_smul, zero_sub]

theorem hz_cancel_right [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) {a p q : A} (ha0 : a ≠ 0) (h : p * a = q * a) :
    p = q := by
  have e1 := hz_L2r N hpos hmul a p
  have e2 := hz_L2r N hpos hmul a q
  rw [h, e2] at e1
  exact smul_right_injective A (hpos a ha0).ne' e1.symm

theorem hz_cancel_left [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) {a p q : A} (ha0 : a ≠ 0) (h : a * p = a * q) :
    p = q := by
  have e1 := hz_L2 N hpos hmul a p
  have e2 := hz_L2 N hpos hmul a q
  rw [h, e2] at e1
  exact smul_right_injective A (hpos a ha0).ne' e1.symm

theorem hz_ra_y [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {y : A} (hy : y ∈ D) (r : A) :
    (r * a) * y = (r * hzConj N y) * a := by
  have h := hz_linR N hpos hmul a (hzConj N y) r
  rw [hz_conj_conj N hpos hmul, hz_conj_orth N D h1 ha, polar_comm,
    ha _ (hz_conj_mem N D h1 hy), zero_smul, mul_neg, ← sub_eq_add_neg, sub_eq_zero] at h
  exact h

theorem hz_a_y [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {y : A} (hy : y ∈ D) :
    a * y = hzConj N y * a := by
  have h := hz_ra_y N hpos hmul D h1 ha hy 1
  simpa only [one_mul] using h

theorem hz_q_ar [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {q : A} (hq : q ∈ D) (r : A) :
    hzConj N q * (a * r) = a * (q * r) := by
  have h := hz_linL N hpos hmul a q r
  rw [hz_conj_orth N D h1 ha, polar_comm, ha _ hq, zero_smul, neg_mul, neg_add_eq_sub,
    sub_eq_zero] at h
  exact h

theorem hz_x_ya [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D)
    (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {x y : A} (hx : x ∈ D) (hy : y ∈ D) :
    x * (y * a) = (y * x) * a := by
  have e1 : y * a = a * hzConj N y := by
    rw [hz_a_y N hpos hmul D h1 ha (hz_conj_mem N D h1 hy), hz_conj_conj N hpos hmul]
  have e2 := hz_q_ar N hpos hmul D h1 ha (hz_conj_mem N D h1 hx) (hzConj N y)
  rw [hz_conj_conj N hpos hmul] at e2
  rw [e1, e2, ← hz_conj_mul N hpos hmul,
    hz_a_y N hpos hmul D h1 ha (hz_conj_mem N D h1 (hm _ hy _ hx)), hz_conj_conj N hpos hmul]

theorem hz_conj_va [Nontrivial A] (N : QuadraticForm ℝ A)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {v : A} (hv : v ∈ D) :
    hzConj N (v * a) = -(v * a) := by
  rw [hzConj, hzTr, hz_L1 N hmul, polar_comm, mul_one, ha _ (hz_conj_mem N D h1 hv), zero_smul,
    zero_sub]

theorem hz_polar_u_va (N : QuadraticForm ℝ A)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D)
    (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {u v : A} (hu : u ∈ D) (hv : v ∈ D) :
    polar N u (v * a) = 0 := by
  rw [polar_comm, hz_L1 N hmul, polar_comm, ha _ (hm _ (hz_conj_mem N D h1 hv) _ hu)]

theorem hz_assoc [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D)
    (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A} (ha0 : a ≠ 0)
    (ha : ∀ x ∈ D, polar N x a = 0) {x y z : A} (hx : x ∈ D) (hy : y ∈ D) (hz : z ∈ D) :
    (x * y) * z = x * (y * z) := by
  have key : ∀ u ∈ D, ∀ v ∈ D, ∀ w ∈ D,
      (v * hzConj N w) * hzConj N u = v * (hzConj N w * hzConj N u) := by
    intro u hu v hv w hw
    have h := hz_linL N hpos hmul u (v * a) w
    rw [hz_conj_va N hmul D h1 ha hv, hz_polar_u_va N hmul D h1 hm ha hu hv, zero_smul,
      neg_mul, add_neg_eq_zero] at h
    rw [hz_ra_y N hpos hmul D h1 ha hw v, hz_ra_y N hpos hmul D h1 ha (hm _ hu _ hw) v,
      hz_x_ya N hpos hmul D h1 hm ha (hz_conj_mem N D h1 hu) (hm _ hv _ (hz_conj_mem N D h1 hw)),
      hz_conj_mul N hpos hmul] at h
    exact hz_cancel_right N hpos hmul ha0 h
  have := key (hzConj N z) (hz_conj_mem N D h1 hz) x hx (hzConj N y) (hz_conj_mem N D h1 hy)
  simpa only [hz_conj_conj N hpos hmul] using this

theorem hz_aa_mem [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D)
    (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {y v : A} (hy : y ∈ D) (hv : v ∈ D) :
    (y * a) * (v * a) ∈ D := by
  have h := hz_linL N hpos hmul (y * a) a (hzConj N v)
  have e1 : a * hzConj N v = v * a := by
    rw [hz_a_y N hpos hmul D h1 ha (hz_conj_mem N D h1 hv), hz_conj_conj N hpos hmul]
  have e2 : (y * a) * hzConj N v = a * hzConj N (y * v) := by
    rw [hz_ra_y N hpos hmul D h1 ha (hz_conj_mem N D h1 hv), hz_conj_conj N hpos hmul,
      hz_a_y N hpos hmul D h1 ha (hz_conj_mem N D h1 (hm _ hy _ hv)), hz_conj_conj N hpos hmul]
  have e3 : a * (a * hzConj N (y * v)) = -(N a • hzConj N (y * v)) := by
    rw [← hz_L2 N hpos hmul a, hz_conj_orth N D h1 ha, neg_mul, neg_neg]
  rw [hz_conj_va N hmul D h1 ha hy, hz_conj_orth N D h1 ha, e1, e2, neg_mul, neg_mul, e3]
    at h
  have e4 : (y * a) * (v * a) =
      N a • hzConj N (y * v) - polar N (y * a) a • hzConj N v := by
    rw [← h]; abel
  rw [e4]
  exact D.sub_mem (D.smul_mem _ (hz_conj_mem N D h1 (hm _ hy _ hv)))
    (D.smul_mem _ (hz_conj_mem N D h1 hv))

theorem hz_exists_orth (N : QuadraticForm ℝ A) (hpos : N.PosDef) (D : Submodule ℝ A)
    [FiniteDimensional ℝ D] (hD : D ≠ ⊤) : ∃ a : A, a ≠ 0 ∧ ∀ x ∈ D, polar N x a = 0 := by
  obtain ⟨u, hu⟩ : ∃ u, u ∉ D := by
    by_contra h
    push Not at h
    exact hD (eq_top_iff.mpr fun x _ => h x)
  let φ : D →ₗ[ℝ] Module.Dual ℝ D := (polarBilin N).compl₁₂ D.subtype D.subtype
  have hinj : Function.Injective φ := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro w hw
    rw [LinearMap.mem_ker] at hw
    have e : polar N (w : A) w = 0 := by
      have := LinearMap.congr_fun hw w
      simpa [φ] using this
    by_contra hne
    have hw0 : (w : A) ≠ 0 := fun h => hne (Subtype.ext h)
    have hp := hpos _ hw0
    rw [polar_self] at e
    norm_num at e
    linarith
  have hsurj : Function.Surjective φ :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq).symm).mp hinj
  obtain ⟨w, hw⟩ := hsurj ((polarBilin N u).comp D.subtype)
  refine ⟨u - w, fun h => hu (by rw [sub_eq_zero] at h; rw [h]; exact w.2), fun x hx => ?_⟩
  have := LinearMap.congr_fun hw ⟨x, hx⟩
  simp only [φ, LinearMap.compl₁₂_apply, Submodule.subtype_apply, polarBilin_apply_apply,
    LinearMap.coe_comp, Function.comp_apply] at this
  rw [polar_sub_right, polar_comm N x u, polar_comm N x w, this, sub_self]

theorem hz_double [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) [FiniteDimensional ℝ D]
    (h1 : (1 : A) ∈ D) (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A} (ha0 : a ≠ 0)
    (ha : ∀ x ∈ D, polar N x a = 0) :
    ∃ D' : Submodule ℝ A, FiniteDimensional ℝ D' ∧ (1 : A) ∈ D' ∧
      (∀ x ∈ D', ∀ y ∈ D', x * y ∈ D') ∧ Module.finrank ℝ D' = 2 * Module.finrank ℝ D ∧
      D ≤ D' ∧ a ∈ D' := by
  let f : A →ₗ[ℝ] A := LinearMap.mulRight ℝ a
  have hf : Function.Injective f := fun p q h => hz_cancel_right N hpos hmul ha0 h
  let E := D.map f
  have hmem : ∀ z, z ∈ D ⊔ E ↔ ∃ x ∈ D, ∃ y ∈ D, x + y * a = z := by
    intro z
    rw [Submodule.mem_sup]
    constructor
    · rintro ⟨x, hx, e, he, rfl⟩
      obtain ⟨y, hy, rfl⟩ := (Submodule.mem_map).mp he
      exact ⟨x, hx, y, hy, rfl⟩
    · rintro ⟨x, hx, y, hy, rfl⟩
      exact ⟨x, hx, y * a, Submodule.mem_map_of_mem (f := f) hy, rfl⟩
  have hdisj : D ⊓ E = ⊥ := by
    rw [Submodule.eq_bot_iff]
    rintro z ⟨hzD, hzE⟩
    obtain ⟨y, hy, rfl⟩ := (Submodule.mem_map).mp hzE
    by_contra hne
    have hp : 0 < N (y * a) := hpos _ hne
    have e := hz_polar_u_va N hmul D h1 hm ha hzD hy
    change polar N (y * a) (y * a) = 0 at e
    rw [polar_self] at e
    norm_num at e
    linarith
  have hE : Module.finrank ℝ E = Module.finrank ℝ D :=
    (Submodule.equivMapOfInjective f hf D).finrank_eq.symm
  refine ⟨D ⊔ E, inferInstance, ?_, ?_, ?_, le_sup_left, ?_⟩
  · exact (hmem 1).mpr ⟨1, h1, 0, D.zero_mem, by simp⟩
  · intro p hp q hq
    obtain ⟨x, hx, y, hy, rfl⟩ := (hmem p).mp hp
    obtain ⟨u, hu, v, hv, rfl⟩ := (hmem q).mp hq
    refine (hmem _).mpr ⟨x * u + (y * a) * (v * a), D.add_mem (hm _ hx _ hu)
      (hz_aa_mem N hpos hmul D h1 hm ha hy hv), v * x + y * hzConj N u,
      D.add_mem (hm _ hv _ hx) (hm _ hy _ (hz_conj_mem N D h1 hu)), ?_⟩
    simp only [mul_add, add_mul]
    rw [hz_x_ya N hpos hmul D h1 hm ha hx hv, hz_ra_y N hpos hmul D h1 ha hu y]
    abel
  · have := Submodule.finrank_sup_add_finrank_inf_eq D E
    rw [hdisj, finrank_bot, add_zero, hE] at this
    rw [this]; ring
  · exact (hmem a).mpr ⟨0, D.zero_mem, 1, h1, by simp⟩

theorem hz_finish (D : Submodule ℝ A) [FiniteDimensional ℝ D] (hD : D = ⊤)
    (hk : Module.finrank ℝ D ∈ ({1, 2, 4, 8} : Set ℕ)) :
    FiniteDimensional ℝ A ∧ Module.finrank ℝ A ∈ ({1, 2, 4, 8} : Set ℕ) := by
  subst hD
  exact ⟨Module.Finite.equiv Submodule.topEquiv, by rwa [finrank_top] at hk⟩

end Hurwitz

#print axioms hz_N_one
#print axioms hz_polar_one_one
#print axioms hz_N_add
#print axioms hz_lin1
#print axioms hz_lin1r
#print axioms hz_exch
#print axioms hz_L1
#print axioms hz_L1r
#print axioms hz_nondeg
#print axioms hz_tr_conj
#print axioms hz_conj_conj
#print axioms hz_L2
#print axioms hz_L2r
#print axioms hz_conj_add
#print axioms hz_linL
#print axioms hz_linR
#print axioms hz_conj_mul
#print axioms hz_conj_mem
#print axioms hz_conj_orth
#print axioms hz_cancel_right
#print axioms hz_cancel_left
#print axioms hz_ra_y
#print axioms hz_a_y
#print axioms hz_q_ar
#print axioms hz_x_ya
#print axioms hz_conj_va
#print axioms hz_polar_u_va
#print axioms hz_assoc
#print axioms hz_aa_mem
#print axioms hz_exists_orth
#print axioms hz_double
#print axioms hz_finish

/-- **Hurwitz's theorem.** Let `A` be a real algebra: a real vector space with a product that
is bilinear (`(r • x) * y = r • (x * y) = x * (r • y)`), not assumed associative or
commutative, with a unit `1` (so `A` is not the zero space). Let `N` be a positive-definite
quadratic form on `A` (`N x > 0` whenever `x ≠ 0`) that multiplies: `N (x * y) = N x * N y`
for all `x, y`. Then `A` is finite-dimensional and its dimension is 1, 2, 4 or 8. -/
theorem composition_algebra_dimension_is_one_two_four_or_eight
    {A : Type*} [NonAssocRing A] [Nontrivial A] [Module ℝ A]
    [IsScalarTower ℝ A A] [SMulCommClass ℝ A A]
    (N : QuadraticForm ℝ A) (hpos : N.PosDef) (hmul : ∀ x y : A, N (x * y) = N x * N y) :
    FiniteDimensional ℝ A ∧ Module.finrank ℝ A ∈ ({1, 2, 4, 8} : Set ℕ) := by
  let D0 : Submodule ℝ A := Submodule.span ℝ {(1 : A)}
  have h10 : (1 : A) ∈ D0 := Submodule.mem_span_singleton_self 1
  have hm0 : ∀ x ∈ D0, ∀ y ∈ D0, x * y ∈ D0 := by
    intro x hx y hy
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hx
    obtain ⟨d, rfl⟩ := Submodule.mem_span_singleton.mp hy
    rw [smul_mul_assoc, one_mul, smul_smul]
    exact Submodule.smul_mem _ _ h10
  have hr0 : Module.finrank ℝ D0 = 1 := finrank_span_singleton one_ne_zero
  by_cases hD0 : D0 = ⊤
  · exact hz_finish D0 hD0 (by rw [hr0]; simp)
  obtain ⟨a1, ha1, ho1⟩ := hz_exists_orth N hpos D0 hD0
  obtain ⟨D1, hf1, h11, hm1, hr1, hle1, ha1m⟩ := hz_double N hpos hmul D0 h10 hm0 ha1 ho1
  rw [hr0] at hr1
  by_cases hD1 : D1 = ⊤
  · exact hz_finish D1 hD1 (by rw [hr1]; simp)
  obtain ⟨a2, ha2, ho2⟩ := hz_exists_orth N hpos D1 hD1
  obtain ⟨D2, hf2, h12, hm2, hr2, hle2, ha2m⟩ := hz_double N hpos hmul D1 h11 hm1 ha2 ho2
  rw [hr1] at hr2
  by_cases hD2 : D2 = ⊤
  · exact hz_finish D2 hD2 (by rw [hr2]; simp)
  obtain ⟨a3, ha3, ho3⟩ := hz_exists_orth N hpos D2 hD2
  obtain ⟨D3, hf3, h13, hm3, hr3, hle3, ha3m⟩ := hz_double N hpos hmul D2 h12 hm2 ha3 ho3
  rw [hr2] at hr3
  by_cases hD3 : D3 = ⊤
  · exact hz_finish D3 hD3 (by rw [hr3]; simp)
  exfalso
  obtain ⟨a4, ha4, ho4⟩ := hz_exists_orth N hpos D3 hD3
  -- D3 is associative, so D2 is commutative.
  have hcomm : ∀ x ∈ D2, ∀ y ∈ D2, x * y = y * x := by
    intro x hx y hy
    apply hz_cancel_right N hpos hmul ha3
    rw [hz_assoc N hpos hmul D3 h13 hm3 ha4 ho4 (hle3 hx) (hle3 hy) ha3m,
      hz_x_ya N hpos hmul D2 h12 hm2 ho3 hx hy]
  have e1 := hcomm a1 (hle2 ha1m) a2 ha2m
  have e2 := hz_a_y N hpos hmul D1 h11 ho2 ha1m
  rw [hz_conj_orth N D0 h10 ho1, neg_mul] at e2
  rw [e2] at e1
  have hz : a1 * a2 = 0 := by
    have : (2 : ℝ) • (a1 * a2) = 0 := by rw [two_smul]; nth_rewrite 1 [e1]; simp
    exact (smul_eq_zero.mp this).resolve_left two_ne_zero
  have := congrArg N hz
  rw [hmul, QuadraticMap.map_zero] at this
  exact (mul_pos (hpos a1 ha1) (hpos a2 ha2)).ne' this

/-- **Euler's four-square identity**, the quaternion norm rule `N(xy) = N(x) N(y)` written in
coordinates: for `x = x₁ + x₂ i + x₃ j + x₄ k` and `y = y₁ + y₂ i + y₃ j + y₄ k`, the four
coordinates of the quaternion product `xy` (with `ij = k`) have squares adding to
`(x₁² + x₂² + x₃² + x₄²)(y₁² + y₂² + y₃² + y₄²)`. -/
theorem euler_four_square_identity {R : Type*} [CommRing R] (x₁ x₂ x₃ x₄ y₁ y₂ y₃ y₄ : R) :
    (x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2) * (y₁ ^ 2 + y₂ ^ 2 + y₃ ^ 2 + y₄ ^ 2) =
      (x₁ * y₁ - x₂ * y₂ - x₃ * y₃ - x₄ * y₄) ^ 2 + (x₁ * y₂ + x₂ * y₁ + x₃ * y₄ - x₄ * y₃) ^ 2 +
        (x₁ * y₃ - x₂ * y₄ + x₃ * y₁ + x₄ * y₂) ^ 2 +
        (x₁ * y₄ + x₂ * y₃ - x₃ * y₂ + x₄ * y₁) ^ 2 := by
  ring

/-- **Degen's eight-square identity**, the octonion norm rule `N(xy) = N(x) N(y)` written in
coordinates: the eight coordinates of the octonion product of `(x₁, …, x₈)` and
`(y₁, …, y₈)`, built by Cayley-Dickson doubling, have squares adding to
`(x₁² + ⋯ + x₈²)(y₁² + ⋯ + y₈²)`. -/
theorem degen_eight_square_identity {R : Type*} [CommRing R]
    (x₁ x₂ x₃ x₄ x₅ x₆ x₇ x₈ y₁ y₂ y₃ y₄ y₅ y₆ y₇ y₈ : R) :
    (x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 + x₅ ^ 2 + x₆ ^ 2 + x₇ ^ 2 + x₈ ^ 2) *
      (y₁ ^ 2 + y₂ ^ 2 + y₃ ^ 2 + y₄ ^ 2 + y₅ ^ 2 + y₆ ^ 2 + y₇ ^ 2 + y₈ ^ 2) =
    (x₁ * y₁ - x₂ * y₂ - x₃ * y₃ - x₄ * y₄ - x₅ * y₅ - x₆ * y₆ - x₇ * y₇ - x₈ * y₈) ^ 2 +
      (x₁ * y₂ + x₂ * y₁ + x₃ * y₄ - x₄ * y₃ + x₅ * y₆ - x₆ * y₅ - x₇ * y₈ + x₈ * y₇) ^ 2 +
      (x₁ * y₃ - x₂ * y₄ + x₃ * y₁ + x₄ * y₂ + x₅ * y₇ + x₆ * y₈ - x₇ * y₅ - x₈ * y₆) ^ 2 +
      (x₁ * y₄ + x₂ * y₃ - x₃ * y₂ + x₄ * y₁ + x₅ * y₈ - x₆ * y₇ + x₇ * y₆ - x₈ * y₅) ^ 2 +
      (x₁ * y₅ - x₂ * y₆ - x₃ * y₇ - x₄ * y₈ + x₅ * y₁ + x₆ * y₂ + x₇ * y₃ + x₈ * y₄) ^ 2 +
      (x₁ * y₆ + x₂ * y₅ - x₃ * y₈ + x₄ * y₇ - x₅ * y₂ + x₆ * y₁ - x₇ * y₄ + x₈ * y₃) ^ 2 +
      (x₁ * y₇ + x₂ * y₈ + x₃ * y₅ - x₄ * y₆ - x₅ * y₃ + x₆ * y₄ + x₇ * y₁ - x₈ * y₂) ^ 2 +
      (x₁ * y₈ - x₂ * y₇ + x₃ * y₆ + x₄ * y₅ - x₅ * y₄ - x₆ * y₃ + x₇ * y₂ + x₈ * y₁) ^ 2 := by
  ring

-- Euler: (1 + i + j + k)(1 + 2i + 3j + 4k) = -8 + 4i + 2j + 6k in the integer quaternions.
example : (⟨1, 1, 1, 1⟩ : ℍ[ℤ]) * ⟨1, 2, 3, 4⟩ = ⟨-8, 4, 2, 6⟩ := by
  ext <;> norm_num

-- Their norms are 4 and 30, and the product's norm is 120 = 64 + 16 + 4 + 36.
example : Quaternion.normSq (⟨1, 1, 1, 1⟩ : ℍ[ℤ]) = 4 ∧
    Quaternion.normSq (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) = 30 ∧
    Quaternion.normSq (⟨-8, 4, 2, 6⟩ : ℍ[ℤ]) = 120 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Quaternion.normSq_def']

example : (1 ^ 2 + 1 ^ 2 + 1 ^ 2 + 1 ^ 2) * (1 ^ 2 + 2 ^ 2 + 3 ^ 2 + 4 ^ 2) = 120 ∧
    (8 : ℕ) ^ 2 + 4 ^ 2 + 2 ^ 2 + 6 ^ 2 = 120 := by
  norm_num

-- <x, y> = (N(x + y) - N(x) - N(y)) / 2 = (54 - 4 - 30) / 2 = 10 = 1 + 2 + 3 + 4.
example : ((2 ^ 2 + 3 ^ 2 + 4 ^ 2 + 5 ^ 2 : ℤ) - 4 - 30) / 2 = 10 ∧ (1 + 2 + 3 + 4 : ℤ) = 10 := by
  norm_num

-- The same product by doubling over C, with a = b = 1 + i, c = 1 + 2i, d = 3 + 4i:
-- ac - conj(d) b = -8 + 4i and d a + b conj(c) = 2 + 6i.
example : (1 + Complex.I) * (1 + 2 * Complex.I) - (3 - 4 * Complex.I) * (1 + Complex.I) =
      -8 + 4 * Complex.I ∧
    (3 + 4 * Complex.I) * (1 + Complex.I) + (1 + Complex.I) * (1 - 2 * Complex.I) =
      2 + 6 * Complex.I := by
  constructor <;> apply Complex.ext <;> norm_num

-- Degen: (1, ..., 1) times (1, ..., 8) in the octonions is (-34, 4, 6, 8, -6, 8, 14, 8),
-- read off the coordinates of the eight-square identity.
example :
    (1 * 1 - 1 * 2 - 1 * 3 - 1 * 4 - 1 * 5 - 1 * 6 - 1 * 7 - 1 * 8 : ℤ) = -34 ∧
    (1 * 2 + 1 * 1 + 1 * 4 - 1 * 3 + 1 * 6 - 1 * 5 - 1 * 8 + 1 * 7 : ℤ) = 4 ∧
    (1 * 3 - 1 * 4 + 1 * 1 + 1 * 2 + 1 * 7 + 1 * 8 - 1 * 5 - 1 * 6 : ℤ) = 6 ∧
    (1 * 4 + 1 * 3 - 1 * 2 + 1 * 1 + 1 * 8 - 1 * 7 + 1 * 6 - 1 * 5 : ℤ) = 8 ∧
    (1 * 5 - 1 * 6 - 1 * 7 - 1 * 8 + 1 * 1 + 1 * 2 + 1 * 3 + 1 * 4 : ℤ) = -6 ∧
    (1 * 6 + 1 * 5 - 1 * 8 + 1 * 7 - 1 * 2 + 1 * 1 - 1 * 4 + 1 * 3 : ℤ) = 8 ∧
    (1 * 7 + 1 * 8 + 1 * 5 - 1 * 6 - 1 * 3 + 1 * 4 + 1 * 1 - 1 * 2 : ℤ) = 14 ∧
    (1 * 8 - 1 * 7 + 1 * 6 + 1 * 5 - 1 * 4 - 1 * 3 + 1 * 2 + 1 * 1 : ℤ) = 8 := by
  norm_num

-- 8 × 204 = 1632 = 1156 + 16 + 36 + 64 + 36 + 64 + 196 + 64.
example : (8 : ℤ) * (1 + 4 + 9 + 16 + 25 + 36 + 49 + 64) = 1632 ∧
    (-34 : ℤ) ^ 2 + 4 ^ 2 + 6 ^ 2 + 8 ^ 2 + (-6) ^ 2 + 8 ^ 2 + 14 ^ 2 + 8 ^ 2 = 1632 := by
  norm_num

-- Three squares: 3 = 1 + 1 + 1 and 5 = 4 + 1 + 0, but 15 = 3 × 5 is no sum of three squares
-- (each square is at most 15, so each of a, b, c is at most 3), and 15 mod 8 = 7.
example : (3 : ℕ) = 1 ^ 2 + 1 ^ 2 + 1 ^ 2 ∧ (5 : ℕ) = 2 ^ 2 + 1 ^ 2 + 0 ^ 2 ∧ 3 * 5 = 15 ∧
    15 % 8 = 7 := by
  decide

example : ∀ a < 4, ∀ b < 4, ∀ c < 4, a ^ 2 + b ^ 2 + c ^ 2 ≠ 15 := by
  decide

#print axioms composition_algebra_dimension_is_one_two_four_or_eight
#print axioms euler_four_square_identity
#print axioms degen_eight_square_identity
