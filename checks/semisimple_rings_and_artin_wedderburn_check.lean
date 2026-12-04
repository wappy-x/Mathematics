-- Semisimple rings and Artin-Wedderburn: a ring over which every module is a sum of simple modules is, uniquely, a finite product of matrix rings over division rings, and the complex group algebra of a finite group is a product of complex matrix rings whose squared sizes add up to the group's size.
import Mathlib.RingTheory.SimpleModule.IsAlgClosed
import Mathlib.RepresentationTheory.Maschke
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.LinearAlgebra.Matrix.InvariantBasisNumber

open Polynomial

universe u v w

/-- The corner `e * T * e` behaves like a division ring: every nonzero element of it has a
left inverse inside it, with `e` as the identity. -/
def AWDivCorner {T : Type*} [Ring T] (e : T) : Prop :=
  ∀ x : T, e * x * e = x → x ≠ 0 → ∃ y, e * y * e = y ∧ y * x = e

theorem aw_divCorner_single {D : Type*} [DivisionRing D] {n : Type*} [Fintype n] [DecidableEq n]
    (k : n) : AWDivCorner (Matrix.single k k (1 : D)) := by
  intro x hx hx0
  rw [Matrix.single_mul_mul_single, one_mul, mul_one] at hx
  have hk : x k k ≠ 0 := by
    intro h; apply hx0; rw [← hx, h, Matrix.single_zero]
  refine ⟨Matrix.single k k (x k k)⁻¹, ?_, ?_⟩
  · rw [Matrix.single_mul_mul_single, one_mul, mul_one, Matrix.single_apply_same]
  · calc Matrix.single k k (x k k)⁻¹ * x
          = Matrix.single k k (x k k)⁻¹ * Matrix.single k k (x k k) := by rw [hx]
      _ = Matrix.single k k 1 := by rw [Matrix.single_mul_single_same, inv_mul_cancel₀ hk]

theorem aw_divCorner_map {T T' : Type*} [Ring T] [Ring T'] (φ : T ≃+* T') {e : T}
    (h : AWDivCorner e) : AWDivCorner (φ e) := by
  intro x hx hx0
  obtain ⟨y, hy, hyx⟩ := h (φ.symm x) (by
      apply φ.injective; simp [map_mul, hx]) (by simpa using hx0)
  exact ⟨φ y, by rw [← map_mul, ← map_mul, hy], by rw [← hyx, map_mul, φ.apply_symm_apply]⟩

theorem aw_exists_sandwich_ne_zero {T : Type*} [Ring T] [IsSimpleRing T] {e f : T}
    (hee : e * e = e) (he : e ≠ 0) (hf : f ≠ 0) : ∃ a b : T, e * a * f * b * e ≠ 0 := by
  by_contra hcon
  push Not at hcon
  let I : TwoSidedIdeal T := TwoSidedIdeal.mk' {x | ∀ a b : T, e * a * x * b * e = 0}
    (by intro a b; simp)
    (by intro x y hx hy a b; have h1 := hx a b; have h2 := hy a b
        simp only [mul_add, add_mul] at *; rw [h1, h2, add_zero])
    (by intro x hx a b; have h1 := hx a b; simp only [mul_neg, neg_mul] at *; rw [h1, neg_zero])
    (by intro x y hy a b; have := hy (a * x) b; simpa [mul_assoc] using this)
    (by intro x y hx a b; have := hx a (y * b); simpa [mul_assoc] using this)
  rcases eq_bot_or_eq_top I with h | h
  · have hfI : f ∈ I := by rw [TwoSidedIdeal.mem_mk']; exact fun a b => hcon a b
    rw [h] at hfI; exact hf ((TwoSidedIdeal.mem_bot _).1 hfI)
  · have h1 : (1 : T) ∈ I := by rw [h]; trivial
    rw [TwoSidedIdeal.mem_mk'] at h1
    have := h1 1 1
    simp only [mul_one, hee] at this
    exact he this

theorem aw_exists_equiv_idem {T : Type*} [Ring T] [IsSimpleRing T] {e f : T}
    (he : e * e = e) (hf : f * f = f) (he0 : e ≠ 0) (hf0 : f ≠ 0)
    (hde : AWDivCorner e) (hdf : AWDivCorner f) :
    ∃ u v : T, e * u * f = u ∧ f * v * e = v ∧ u * v = e ∧ v * u = f := by
  have he' : ∀ x, e * (e * x) = e * x := fun x => by rw [← mul_assoc, he]
  have hf' : ∀ x, f * (f * x) = f * x := fun x => by rw [← mul_assoc, hf]
  obtain ⟨a, b, hab⟩ := aw_exists_sandwich_ne_zero he he0 hf0
  obtain ⟨c', hc', hc'c⟩ := hde (e * a * f * b * e) (by
      simp only [mul_assoc, he, he']) hab
  refine ⟨c' * (e * a * f), f * b * e, ?_, ?_, ?_, ?_⟩
  · rw [← hc']; simp only [mul_assoc, he', hf]
  · simp only [mul_assoc, he, hf']
  · rw [show c' * (e * a * f) * (f * b * e) = c' * (e * a * f * b * e) by
      simp only [mul_assoc, hf']]
    exact hc'c
  · set u := c' * (e * a * f)
    set v := f * b * e
    have huv : u * v = e := by
      rw [show u * v = c' * (e * a * f * b * e) by simp only [u, v, mul_assoc, hf']]
      exact hc'c
    have hve : v * e = v := by simp only [v, mul_assoc, he]
    have hfp : f * (v * u) * f = v * u := by
      simp only [u, v, mul_assoc, hf, hf']
    have hpp : v * u * (v * u) = v * u := by
      rw [show v * u * (v * u) = v * (u * v) * u by simp only [mul_assoc], huv, hve]
    have hp0 : v * u ≠ 0 := by
      intro h0; apply he0
      calc e = e * e := he.symm
        _ = u * v * (u * v) := by rw [huv]
        _ = u * (v * u) * v := by simp only [mul_assoc]
        _ = 0 := by rw [h0, mul_zero, zero_mul]
    obtain ⟨q, hq, hqp⟩ := hdf (v * u) hfp hp0
    calc v * u = f * (v * u) := by
          rw [← hfp]; simp only [mul_assoc, hf']
      _ = f := by rw [← hqp, mul_assoc, hpp]

theorem aw_corner_single {R : Type*} [Ring R] {n : Type*} [Fintype n] [DecidableEq n] (o : n)
    (y : Matrix n n R) (h : Matrix.single o o 1 * y * Matrix.single o o 1 = y) :
    y = Matrix.single o o (y o o) := by
  conv_lhs => rw [← h]
  rw [Matrix.single_mul_mul_single, one_mul, mul_one]

theorem aw_mul_apply_of_col {R : Type*} [Ring R] {n : Type*} [Fintype n] [DecidableEq n] (o : n)
    (x w : Matrix n n R) (h : x * Matrix.single o o 1 = x) (i j : n) :
    (x * w) i j = x i o * w o j := by
  conv_lhs => rw [← h]
  rw [Matrix.mul_assoc, Matrix.mul_apply, Finset.sum_eq_single o]
  · rw [Matrix.single_mul_apply_same, one_mul]
  · intro b _ hb; rw [Matrix.single_mul_apply_of_ne _ _ _ _ _ hb, mul_zero]
  · simp

theorem aw_matrix_iso_unique {D : Type v} {D' : Type w} [DivisionRing D] [DivisionRing D']
    {d d' : ℕ} (hd : 0 < d) (hd' : 0 < d')
    (φ : Matrix (Fin d) (Fin d) D ≃+* Matrix (Fin d') (Fin d') D') :
    d = d' ∧ Nonempty (D ≃+* D') := by
  classical
  have : Nonempty (Fin d') := ⟨⟨0, hd'⟩⟩
  set o' : Fin d' := ⟨0, hd'⟩
  set f : Matrix (Fin d') (Fin d') D' := Matrix.single o' o' 1 with hf_def
  have hf : f * f = f := by simp [f]
  have hf0 : f ≠ 0 := by
    intro h; have := congrFun (congrFun h o') o'; simp [f] at this
  have hdf : AWDivCorner f := aw_divCorner_single o'
  set E : Fin d → Matrix (Fin d) (Fin d) D := fun k => Matrix.single k k 1 with hE_def
  have hE : ∀ k, φ (E k) * φ (E k) = φ (E k) := by intro k; rw [← map_mul]; simp [E]
  have hE0 : ∀ k, φ (E k) ≠ 0 := by
    intro k h; rw [map_eq_zero_iff φ φ.injective] at h
    have := congrFun (congrFun h k) k; simp [E] at this
  have hEo : ∀ k l, k ≠ l → φ (E k) * φ (E l) = 0 := by
    intro k l hkl; rw [← map_mul]; simp only [E]
    rw [Matrix.single_mul_single_of_ne _ _ _ _ hkl, map_zero]
  have hEsum : ∑ k, φ (E k) = 1 := by rw [← map_sum]; simp [E, Matrix.sum_single_one]
  choose u v hu hv huv hvu using fun k => aw_exists_equiv_idem (hE k) hf (hE0 k) hf0
    (aw_divCorner_map φ (aw_divCorner_single k)) hdf
  have hfv : ∀ k, f * v k = v k := fun k => by
    rw [← hv k]; simp only [← mul_assoc, hf]
  have hve : ∀ k, v k * φ (E k) = v k := fun k => by
    rw [← hv k]; simp only [mul_assoc, hE]
  have heu : ∀ k, φ (E k) * u k = u k := fun k => by
    rw [← hu k]; simp only [← mul_assoc, hE]
  have huf : ∀ k, u k * f = u k := fun k => by
    rw [← hu k]; simp only [mul_assoc, hf]
  -- the size
  have hsize : d = d' := by
    let C : Matrix (Fin d') (Fin d) D' := Matrix.of fun i k => u k i o'
    let R : Matrix (Fin d) (Fin d') D' := Matrix.of fun k j => v k o' j
    have hRC : R * C = 1 := by
      ext k l
      have h1 : (R * C) k l = (v k * u l) o' o' := by
        simp [R, C, Matrix.mul_apply]
      rw [h1]
      by_cases hkl : k = l
      · subst hkl; rw [hvu]; simp [f]
      · have : v k * u l = 0 := by
          rw [← hve k, ← heu l, show v k * φ (E k) * (φ (E l) * u l)
            = v k * (φ (E k) * φ (E l)) * u l by simp only [mul_assoc], hEo k l hkl,
            mul_zero, zero_mul]
        rw [this]; simp [Matrix.one_apply_ne hkl]
    have hCR : C * R = 1 := by
      ext i j
      have h1 : (C * R) i j = (∑ k, u k * v k) i j := by
        rw [Matrix.sum_apply, Matrix.mul_apply]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [aw_mul_apply_of_col o' _ _ (huf k)]
        rfl
      rw [h1]
      simp only [huv, hEsum]
    exact (invariantBasisNumber_iff_matrix.1 inferInstance) d d' R C hRC hCR
  refine ⟨hsize, ?_⟩
  set k0 : Fin d := ⟨0, hd⟩
  let S : D → Matrix (Fin d) (Fin d) D := fun a => Matrix.single k0 k0 a
  let G : D → Matrix (Fin d') (Fin d') D' := fun a => v k0 * φ (S a) * u k0
  have hGc : ∀ a, f * G a * f = G a := fun a => by
    simp only [G]
    rw [show f * (v k0 * φ (S a) * u k0) * f = (f * v k0) * φ (S a) * (u k0 * f) by
      simp only [mul_assoc], hfv, huf]
  have hSE : ∀ a, S a * E k0 = S a := fun a => by
    simp only [S, E, Matrix.single_mul_single_same, mul_one]
  have hGm : ∀ a b, G (a * b) = G a * G b := fun a b => by
    simp only [G]
    rw [show v k0 * φ (S a) * u k0 * (v k0 * φ (S b) * u k0)
        = v k0 * (φ (S a) * (u k0 * v k0)) * φ (S b) * u k0 by simp only [mul_assoc],
      huv, ← map_mul, hSE, mul_assoc (v k0) (φ (S a)), ← map_mul]
    simp only [S, Matrix.single_mul_single_same]
  have hG1 : G 1 = f := by
    simp only [G]
    rw [show S 1 = E k0 from rfl, hve, hvu]
  have hprod : ∀ x y : Matrix (Fin d') (Fin d') D', f * x * f = x → f * y * f = y →
      (x * y) o' o' = x o' o' * y o' o' := by
    intro x y hx hy
    have h1 := aw_corner_single o' x hx
    have h2 := aw_corner_single o' y hy
    calc (x * y) o' o'
          = (Matrix.single o' o' (x o' o') * Matrix.single o' o' (y o' o')) o' o' := by
          rw [← h1, ← h2]
      _ = x o' o' * y o' o' := by rw [Matrix.single_mul_single_same, Matrix.single_apply_same]
  let g : D →+* D' :=
    { toFun := fun a => G a o' o'
      map_one' := by simp only [hG1, f, Matrix.single_apply_same]
      map_mul' := fun a b => by simp only [hGm]; exact hprod _ _ (hGc a) (hGc b)
      map_zero' := by simp [G, S]
      map_add' := fun a b => by simp [G, S, Matrix.single_add, mul_add, add_mul] }
  have hinj : Function.Injective g := g.injective
  have hsurj : Function.Surjective g := by
    intro c
    let x := u k0 * Matrix.single o' o' c * v k0
    have hx : E k0 * φ.symm x * E k0 = φ.symm x := by
      apply φ.injective
      simp only [map_mul, RingEquiv.apply_symm_apply, x]
      rw [show φ (E k0) * (u k0 * Matrix.single o' o' c * v k0) * φ (E k0)
          = (φ (E k0) * u k0) * Matrix.single o' o' c * (v k0 * φ (E k0)) by
          simp only [mul_assoc], heu, hve]
    refine ⟨φ.symm x k0 k0, ?_⟩
    have hw := aw_corner_single k0 (φ.symm x) hx
    show G (φ.symm x k0 k0) o' o' = c
    have : G (φ.symm x k0 k0) = Matrix.single o' o' c := by
      simp only [G]
      rw [show S (φ.symm x k0 k0) = φ.symm x from hw.symm, RingEquiv.apply_symm_apply]
      simp only [x]
      rw [show v k0 * (u k0 * Matrix.single o' o' c * v k0) * u k0
          = (v k0 * u k0) * Matrix.single o' o' c * (v k0 * u k0) by simp only [mul_assoc], hvu]
      simp [f]
    rw [this, Matrix.single_apply_same]
  exact ⟨RingEquiv.ofBijective g ⟨hinj, hsurj⟩⟩

theorem aw_central_idem_simple {T : Type*} [Ring T] [IsSimpleRing T] {c : T}
    (hc : ∀ x, c * x = x * c) (hcc : c * c = c) : c = 0 ∨ c = 1 := by
  let I : TwoSidedIdeal T := TwoSidedIdeal.mk' {x | c * x = x}
    (by simp)
    (by intro x y hx hy; simp only [Set.mem_ofPred_eq] at *; rw [mul_add, hx, hy])
    (by intro x hx; simp only [Set.mem_ofPred_eq] at *; rw [mul_neg, hx])
    (by intro x y hy; simp only [Set.mem_ofPred_eq] at *; rw [← mul_assoc, hc, mul_assoc, hy])
    (by intro x y hx; simp only [Set.mem_ofPred_eq] at *; rw [← mul_assoc, hx])
  rcases eq_bot_or_eq_top I with h | h
  · left
    have hcI : c ∈ I := by rw [TwoSidedIdeal.mem_mk']; exact hcc
    rw [h] at hcI; exact (TwoSidedIdeal.mem_bot _).1 hcI
  · right
    have h1 : (1 : T) ∈ I := by rw [h]; trivial
    rw [TwoSidedIdeal.mem_mk'] at h1
    simpa using h1

/-- A primitive central idempotent: a nonzero central idempotent that cannot be split by
any other central idempotent. -/
def AWPrimCentral {T : Type*} [Ring T] (c : T) : Prop :=
  (∀ x, c * x = x * c) ∧ c * c = c ∧ c ≠ 0 ∧
    ∀ c' : T, (∀ x, c' * x = x * c') → c' * c' = c' → c * c' = 0 ∨ c * c' = c

theorem aw_primCentral_map {T T' : Type*} [Ring T] [Ring T'] (φ : T ≃+* T') {c : T}
    (h : AWPrimCentral c) : AWPrimCentral (φ c) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨fun x => ?_, by rw [← map_mul, h2], by simpa using h3, fun c' hc' hcc' => ?_⟩
  · have := h1 (φ.symm x)
    apply φ.symm.injective
    simpa [map_mul] using this
  · have hc'' : ∀ x, φ.symm c' * x = x * φ.symm c' := fun x => by
      apply φ.injective; simpa [map_mul] using hc' (φ x)
    rcases h4 (φ.symm c') hc'' (by rw [← map_mul, hcc']) with h | h
    · left; have := congrArg φ h; simpa [map_mul] using this
    · right; have := congrArg φ h; simpa [map_mul] using this

theorem aw_pi_central_apply {ι : Type*} [DecidableEq ι] {A : ι → Type*} [∀ i, Ring (A i)]
    {c : Π i, A i} (hc : ∀ x, c * x = x * c) (k : ι) (y : A k) : c k * y = y * c k := by
  have := congrFun (hc (Pi.single k y)) k
  simpa using this

theorem aw_single_mul {ι : Type*} [DecidableEq ι] {A : ι → Type*} [∀ i, Ring (A i)]
    (j : ι) (y : Π i, A i) : Pi.single j (y j) = Pi.single j (1 : A j) * y := by
  ext k
  by_cases h : k = j
  · subst h; simp
  · simp [h]

theorem aw_primCentral_pi {ι : Type*} [DecidableEq ι] {A : ι → Type*} [∀ i, Ring (A i)]
    [∀ i, IsSimpleRing (A i)] (c : Π i, A i) :
    AWPrimCentral c ↔ ∃ i, c = Pi.single i 1 := by
  have hcomp : ∀ c' : Π i, A i, (∀ x, c' * x = x * c') → c' * c' = c' →
      ∀ k, c' k = 0 ∨ c' k = 1 :=
    fun c' hc' hcc' k => aw_central_idem_simple (aw_pi_central_apply hc' k) (congrFun hcc' k)
  have hsc : ∀ i, ∀ x : Π i, A i, Pi.single i (1 : A i) * x = x * Pi.single i 1 := by
    intro i x; ext k
    by_cases h : k = i
    · subst h; simp
    · simp [h]
  have hsi : ∀ i, Pi.single i (1 : A i) * Pi.single i 1 = Pi.single i 1 := by
    intro i; rw [← Pi.single_mul, one_mul]
  have hs0 : ∀ i, Pi.single i (1 : A i) ≠ 0 := by
    intro i h; have := congrFun h i; simp at this
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    obtain ⟨i, hi⟩ : ∃ i, c i ≠ 0 := by
      by_contra hne; push Not at hne; exact h3 (funext hne)
    have hci : c i = 1 := (hcomp c h1 h2 i).resolve_left hi
    refine ⟨i, ?_⟩
    have hcs : c * Pi.single i 1 = Pi.single i 1 := by
      rw [h1, ← aw_single_mul, hci]
    rcases h4 _ (hsc i) (hsi i) with h | h
    · exact absurd (hcs ▸ h) (hs0 i)
    · rw [← h, hcs]
  · rintro ⟨i, rfl⟩
    refine ⟨hsc i, hsi i, hs0 i, fun c' hc' hcc' => ?_⟩
    rw [← aw_single_mul]
    rcases hcomp c' hc' hcc' i with h | h
    · left; rw [h, Pi.single_zero]
    · right; rw [h]

theorem aw_block_equiv {ι κ : Type*} [DecidableEq ι] [DecidableEq κ] {A : ι → Type*}
    {B : κ → Type*} [∀ i, Ring (A i)] [∀ j, Ring (B j)] (f : (Π i, A i) ≃+* Π j, B j)
    (i : ι) (j : κ) (h : f (Pi.single i 1) = Pi.single j 1) : Nonempty (A i ≃+* B j) := by
  have h' : f.symm (Pi.single j 1) = Pi.single i 1 := by rw [← h, f.symm_apply_apply]
  exact ⟨{
    toFun := fun x => f (Pi.single i x) j
    invFun := fun y => f.symm (Pi.single j y) i
    left_inv := fun x => by
      simp only
      rw [aw_single_mul j, map_mul, h', f.symm_apply_apply, ← Pi.single_mul, one_mul,
        Pi.single_eq_same]
    right_inv := fun y => by
      simp only
      rw [aw_single_mul i, map_mul, h, f.apply_symm_apply, ← Pi.single_mul, one_mul,
        Pi.single_eq_same]
    map_mul' := fun x y => by
      rw [Pi.single_mul, map_mul]; rfl
    map_add' := fun x y => by
      rw [Pi.single_add, map_add]; rfl }⟩

theorem aw_pi_single_one_injective {ι : Type*} [DecidableEq ι] {M : ι → Type*}
    [∀ i, Ring (M i)] [∀ i, Nontrivial (M i)] (i i' : ι)
    (h : (Pi.single i (1 : M i) : Π i, M i) = Pi.single i' 1) : i = i' := by
  by_contra hne
  have := congrFun h i
  simp [Pi.single_eq_of_ne hne] at this

/-- **Artin-Wedderburn, existence.** If every module over a ring `R` is the sum of its simple
submodules, then `R` is isomorphic, as a ring, to a finite product of matrix rings
`M_{d_1}(D_1) × ⋯ × M_{d_n}(D_n)` with each `D_i` a division ring and each size `d_i ≥ 1`. -/
theorem semisimple_ring_iso_pi_matrix_divisionRing (R : Type u) [Ring R]
    (h : ∀ (M : Type u) [AddCommGroup M] [Module R M],
      sSup {N : Submodule R M | IsSimpleModule R N} = ⊤) :
    ∃ (n : ℕ) (D : Fin n → Type u) (d : Fin n → ℕ) (_ : ∀ i, DivisionRing (D i)),
      (∀ i, 0 < d i) ∧ Nonempty (R ≃+* Π i, Matrix (Fin (d i)) (Fin (d i)) (D i)) := by
  have : IsSemisimpleRing R := IsSemisimpleModule.of_sSup_simples_eq_top (h R)
  obtain ⟨n, D, d, _, hd, e⟩ := IsSemisimpleRing.exists_ringEquiv_pi_matrix_divisionRing R
  exact ⟨n, D, d, _, fun i => Nat.pos_of_ne_zero (hd i).out, e⟩

/-- **Artin-Wedderburn, uniqueness.** If a ring `R` is isomorphic to two products of matrix rings
over division rings, with every block size at least 1, then the two lists agree up to order:
they have the same number of blocks, and after reordering, matching blocks have the same size
and isomorphic division rings. -/
theorem artin_wedderburn_unique (R : Type u) [Ring R] {n m : ℕ}
    (D : Fin n → Type v) (D' : Fin m → Type w)
    [∀ i, DivisionRing (D i)] [∀ j, DivisionRing (D' j)]
    (d : Fin n → ℕ) (d' : Fin m → ℕ) (hd : ∀ i, 0 < d i) (hd' : ∀ j, 0 < d' j)
    (e : R ≃+* Π i, Matrix (Fin (d i)) (Fin (d i)) (D i))
    (e' : R ≃+* Π j, Matrix (Fin (d' j)) (Fin (d' j)) (D' j)) :
    ∃ σ : Fin n ≃ Fin m, ∀ i, d' (σ i) = d i ∧ Nonempty (D i ≃+* D' (σ i)) := by
  classical
  have : ∀ i, Nonempty (Fin (d i)) := fun i => ⟨⟨0, hd i⟩⟩
  have : ∀ j, Nonempty (Fin (d' j)) := fun j => ⟨⟨0, hd' j⟩⟩
  let f := e.symm.trans e'
  have hσ : ∀ i, ∃ j, f (Pi.single i 1) = Pi.single j 1 := fun i =>
    (aw_primCentral_pi _).1 (aw_primCentral_map f ((aw_primCentral_pi _).2 ⟨i, rfl⟩))
  have hτ : ∀ j, ∃ i, f.symm (Pi.single j 1) = Pi.single i 1 := fun j =>
    (aw_primCentral_pi _).1 (aw_primCentral_map f.symm ((aw_primCentral_pi _).2 ⟨j, rfl⟩))
  choose σ hσ using hσ
  choose τ hτ using hτ
  have h1 : ∀ i, τ (σ i) = i := by
    intro i; apply aw_pi_single_one_injective (M := fun i => Matrix (Fin (d i)) (Fin (d i)) (D i))
    rw [← hτ, ← hσ, f.symm_apply_apply]
  have h2 : ∀ j, σ (τ j) = j := by
    intro j; apply aw_pi_single_one_injective (M := fun j => Matrix (Fin (d' j)) (Fin (d' j)) (D' j))
    rw [← hσ, ← hτ, f.apply_symm_apply]
  refine ⟨⟨σ, τ, h1, h2⟩, fun i => ?_⟩
  obtain ⟨g⟩ := aw_block_equiv f i (σ i) (hσ i)
  obtain ⟨hdd, hD⟩ := aw_matrix_iso_unique (hd i) (hd' (σ i)) g
  exact ⟨hdd.symm, hD⟩

/-- **Molien-Wedderburn.** For a finite group `G`, the complex group algebra `ℂ[G]` is
isomorphic, as a complex algebra, to a finite product of full complex matrix algebras
`M_{d_1}(ℂ) × ⋯ × M_{d_s}(ℂ)`, and the group's size is the sum of the squared sizes:
`|G| = d_1² + ⋯ + d_s²`. -/
theorem complex_group_algebra_iso_pi_matrix (G : Type u) [Group G] [Fintype G] :
    ∃ (s : ℕ) (d : Fin s → ℕ), (∀ i, 0 < d i) ∧
      Nonempty (MonoidAlgebra ℂ G ≃ₐ[ℂ] Π i, Matrix (Fin (d i)) (Fin (d i)) ℂ) ∧
      ∑ i, d i ^ 2 = Fintype.card G := by
  have : NeZero (Nat.card G : ℂ) := ⟨by simp [Nat.card_eq_fintype_card]⟩
  have : FiniteDimensional ℂ (MonoidAlgebra ℂ G) := by
    exact Module.Finite.of_basis (MonoidAlgebra.basis G ℂ)
  obtain ⟨s, d, hd, ⟨e⟩⟩ :=
    IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed ℂ (MonoidAlgebra ℂ G)
  refine ⟨s, d, fun i => Nat.pos_of_ne_zero (hd i).out, ⟨e⟩, ?_⟩
  have h1 := e.toLinearEquiv.finrank_eq
  have h2 : Module.finrank ℂ (MonoidAlgebra ℂ G) = Fintype.card G := by
    rw [Module.finrank_eq_card_basis (MonoidAlgebra.basis G ℂ)]
  rw [h2, Module.finrank_pi_fintype] at h1
  simp only [Module.finrank_matrix, Fintype.card_fin, Module.finrank_self, mul_one] at h1
  rw [h1]; simp [sq]

-- C[S3] = C × C × M_2(C): 6 = 1 + 1 + 4.
example : 1 ^ 2 + 1 ^ 2 + 2 ^ 2 = 6 := by norm_num

-- Three blocks (three conjugacy classes) and dimension 6 force the sizes 1, 1, 2.
example : ∀ a ∈ Finset.Icc 1 2, ∀ b ∈ Finset.Icc a 2, ∀ c ∈ Finset.Icc b 2,
    a ^ 2 + b ^ 2 + c ^ 2 = 6 → (a, b, c) = (1, 1, 2) := by decide

-- The idempotent of the degree-2 character of S3 on the identity: (2/6) × 2 = 2/3.
example : (2 / 6 : ℚ) * 2 = 2 / 3 ∧ (2 / 6 : ℚ) * (-1) = -1 / 3 := by norm_num

-- R[Z/3] = R × C: x^3 - 1 = (x - 1)(x^2 + x + 1), and x^2 + x + 1 has discriminant -3.
example : (X - 1) * (X ^ 2 + X + 1) = (X ^ 3 - 1 : ℝ[X]) := by ring
example : (1 : ℤ) ^ 2 - 4 * 1 * 1 = -3 := by norm_num
example : 1 + 2 = 3 := by norm_num

-- Q[Z/4] = Q × Q × Q(i): x^4 - 1 = (x - 1)(x + 1)(x^2 + 1), and 4 = 1 + 1 + 2.
example : (X - 1) * (X + 1) * (X ^ 2 + 1) = (X ^ 4 - 1 : ℚ[X]) := by ring
example : 1 + 1 + 2 = 4 := by norm_num

-- R[Q8] = R^4 × H: 8 = 4 × 1 + 1 × 4, and the indicator (2 × 2 + 6 × (-2)) / 8 = -1.
example : 4 * 1 + 1 * 4 = 8 := by norm_num
example : ((2 * 2 + 6 * (-2)) / 8 : ℚ) = -1 := by norm_num

-- In Q8 exactly 2 members square to 1; in the tile group D4, 6 do.
example : (Finset.univ.filter (fun g : QuaternionGroup 2 => g ^ 2 = 1)).card = 2 := by decide
example : (Finset.univ.filter (fun g : DihedralGroup 4 => g ^ 2 = 1)).card = 6 := by decide

-- The upper triangular ring T: dimension 3 = 2 (for T/J) + 1 (for J).
example : 2 + 1 = 3 := by norm_num

#print axioms AWDivCorner
#print axioms aw_divCorner_single
#print axioms aw_divCorner_map
#print axioms aw_exists_sandwich_ne_zero
#print axioms aw_exists_equiv_idem
#print axioms aw_corner_single
#print axioms aw_mul_apply_of_col
#print axioms aw_matrix_iso_unique
#print axioms aw_central_idem_simple
#print axioms AWPrimCentral
#print axioms aw_primCentral_map
#print axioms aw_pi_central_apply
#print axioms aw_single_mul
#print axioms aw_primCentral_pi
#print axioms aw_block_equiv
#print axioms aw_pi_single_one_injective
#print axioms semisimple_ring_iso_pi_matrix_divisionRing
#print axioms artin_wedderburn_unique
#print axioms complex_group_algebra_iso_pi_matrix
