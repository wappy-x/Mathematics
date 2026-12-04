-- HNN extensions: Britton's lemma and the embedding of the old group in an HNN extension, the faithful model of BS(1, 2) as maps x ↦ 2^k x + c/2^p of the rationals, and the non-Hopfian group BS(2, 3).
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Subgroup.Pointwise

open HNNExtension

/-- **Britton's lemma, and the old group survives.** Let `φ : A ≃* B` be an isomorphism between
two subgroups of a group `G`, and form the HNN extension `G*_φ` with stable letter `t`, where
`t h t⁻¹ = φ h` for `h` in `A`. Then `G` sits inside `G*_φ` unchanged (the map `of` is
one-to-one), and a word `g₀ t^{e₁} g₁ t^{e₂} ⋯ t^{e_r} g_r` that uses `t` at least once
(`r ≥ 1`) and equals `1` contains a pinch: two neighbouring letters `t^{e_i} g_i t^{e_{i+1}}`
that are `t (A) t⁻¹` or `t⁻¹ (B) t`. The word is stored as `g₀` and the list of pairs
`(e_i, g_i)`, each pair standing for `t^{e_i} g_i`. -/
theorem britton_lemma {G : Type*} [Group G] {A B : Subgroup G} (φ : A ≃* B) :
    Function.Injective (of : G → HNNExtension G A B φ) ∧
    ∀ (g₀ : G) (l : List (ℤˣ × G)), l ≠ [] →
      (of g₀ * (l.map fun x => (t : HNNExtension G A B φ) ^ (x.1 : ℤ) * of x.2).prod = 1) →
      ∃ (i : ℕ) (hi : i + 1 < l.length),
        (l[i].1 = 1 ∧ l[i].2 ∈ A ∧ l[i + 1].1 = -1) ∨
        (l[i].1 = -1 ∧ l[i].2 ∈ B ∧ l[i + 1].1 = 1) := by
  refine ⟨of_injective φ, ?_⟩
  intro g₀ l hl hprod
  by_contra hno
  have hchain : l.IsChain (fun a b => a.2 ∈ toSubgroup A B a.1 → a.1 = b.1) := by
    by_contra hc
    obtain ⟨n, hn, hr⟩ := List.exists_not_getElem_of_not_isChain hc
    apply hno
    refine ⟨n, hn, ?_⟩
    simp only [not_imp] at hr
    obtain ⟨hmem, hne⟩ := hr
    rcases Int.units_eq_one_or l[n].1 with h1 | h1 <;>
      rcases Int.units_eq_one_or l[n+1].1 with h2 | h2
    · exact absurd (h1.trans h2.symm) hne
    · left; rw [h1] at hmem; exact ⟨h1, by simpa using hmem, h2⟩
    · right; rw [h1] at hmem; exact ⟨h1, by simpa using hmem, h2⟩
    · exact absurd (h1.trans h2.symm) hne
  let w : NormalWord.ReducedWord G A B := ⟨g₀, l, hchain⟩
  have := ReducedWord.toList_eq_nil_of_mem_of_range (φ := φ) w
    ⟨1, by simpa [NormalWord.ReducedWord.prod, w] using hprod.symm⟩
  exact hl this

/-- The Baumslag-Solitar group `BS(m, n) = ⟨a, t | t a^m t⁻¹ = a^n⟩`, as a presented group on
two letters: `a` is letter `0` and `t` is letter `1`. -/
abbrev BS (m n : ℤ) : Type :=
  PresentedGroup ({FreeGroup.of 1 * FreeGroup.of 0 ^ m * (FreeGroup.of 1)⁻¹ * (FreeGroup.of 0 ^ n)⁻¹}
    : Set (FreeGroup (Fin 2)))

/-- The letter `a` of `BS(m, n)`. -/
abbrev BS.a (m n : ℤ) : BS m n := PresentedGroup.of 0

/-- The letter `t` of `BS(m, n)`. -/
abbrev BS.t (m n : ℤ) : BS m n := PresentedGroup.of 1

theorem BS.rel (m n : ℤ) : BS.t m n * BS.a m n ^ m * (BS.t m n)⁻¹ = BS.a m n ^ n := by
  have h := PresentedGroup.one_of_mem (rels := ({FreeGroup.of 1 * FreeGroup.of 0 ^ m *
    (FreeGroup.of 1)⁻¹ * (FreeGroup.of 0 ^ n)⁻¹} : Set (FreeGroup (Fin 2)))) (Set.mem_singleton _)
  simp only [map_mul, map_inv, map_zpow] at h
  exact mul_inv_eq_one.mp h

/-- A homomorphism out of `BS(m, n)` from images `x` of `a` and `y` of `t` obeying the relation. -/
def BS.lift {H : Type*} [Group H] (m n : ℤ) (x y : H) (h : y * x ^ m * y⁻¹ = x ^ n) :
    BS m n →* H :=
  PresentedGroup.toGroup (f := fun i : Fin 2 => if i = 0 then x else y) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [map_mul, map_inv, map_zpow, FreeGroup.lift_apply_of]
    simpa [mul_inv_eq_one] using h)

theorem BS.lift_a {H : Type*} [Group H] (m n : ℤ) (x y : H) (h : y * x ^ m * y⁻¹ = x ^ n) :
    BS.lift m n x y h (BS.a m n) = x := by simp [BS.lift]

theorem BS.lift_t {H : Type*} [Group H] (m n : ℤ) (x y : H) (h : y * x ^ m * y⁻¹ = x ^ n) :
    BS.lift m n x y h (BS.t m n) = y := by simp [BS.lift]

#print axioms BS.rel
#print axioms BS.lift
#print axioms BS.lift_a
#print axioms BS.lift_t

/-- The shift `x ↦ x + 1` of the rationals. -/
def bsShift : Equiv.Perm ℚ := ⟨fun x => x + 1, fun x => x - 1, fun x => by simp, fun x => by simp⟩

/-- The doubling `x ↦ 2 x` of the rationals. -/
def bsDouble : Equiv.Perm ℚ :=
  ⟨fun x => 2 * x, fun x => x / 2, fun x => by simp, fun x => by simp; ring⟩

theorem bsShift_zpow (c : ℤ) (x : ℚ) : (bsShift ^ c) x = x + c := by
  induction c using Int.induction_on generalizing x with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Equiv.Perm.mul_apply, ih]
    simp [bsShift]; ring
  | pred n ih =>
    rw [zpow_sub_one, Equiv.Perm.mul_apply, ih]
    simp [bsShift, Equiv.Perm.inv_def]; ring

theorem bsDouble_zpow (n : ℤ) (x : ℚ) : (bsDouble ^ n) x = 2 ^ n * x := by
  induction n using Int.induction_on generalizing x with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Equiv.Perm.mul_apply, ih]
    simp [bsDouble, zpow_add_one₀]; ring
  | pred n ih =>
    rw [zpow_sub_one, Equiv.Perm.mul_apply, ih]
    simp [bsDouble, Equiv.Perm.inv_def, zpow_sub_one₀]; ring

theorem bsDouble_rel : bsDouble * bsShift ^ (1 : ℤ) * bsDouble⁻¹ = bsShift ^ (2 : ℤ) := by
  ext x
  rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, bsShift_zpow, bsShift_zpow]
  simp [bsDouble, Equiv.Perm.inv_def]; ring

/-- The line model of `BS(1, 2)`. -/
def bs12Model : BS 1 2 →* Equiv.Perm ℚ := BS.lift 1 2 bsShift bsDouble bsDouble_rel

theorem bs12Model_word (m c n : ℤ) (x : ℚ) :
    bs12Model (BS.t 1 2 ^ m * BS.a 1 2 ^ c * BS.t 1 2 ^ n) x = 2 ^ m * (2 ^ n * x + c) := by
  simp only [map_mul, map_zpow, bs12Model, BS.lift_a, BS.lift_t, Equiv.Perm.mul_apply,
    bsShift_zpow, bsDouble_zpow]

theorem bs12_conj (p : ℕ) (c : ℤ) :
    BS.t 1 2 ^ (p : ℤ) * BS.a 1 2 ^ c * BS.t 1 2 ^ (-(p : ℤ)) = BS.a 1 2 ^ (2 ^ p * c) := by
  induction p generalizing c with
  | zero => simp
  | succ p ih =>
    have hrel : BS.t 1 2 * BS.a 1 2 * (BS.t 1 2)⁻¹ = BS.a 1 2 ^ (2 : ℤ) := by
      simpa using BS.rel 1 2
    have e : BS.t 1 2 ^ ((p + 1 : ℕ) : ℤ) * BS.a 1 2 ^ c * BS.t 1 2 ^ (-((p + 1 : ℕ) : ℤ)) =
        BS.t 1 2 * (BS.t 1 2 ^ (p : ℤ) * BS.a 1 2 ^ c * BS.t 1 2 ^ (-(p : ℤ))) * (BS.t 1 2)⁻¹ := by
      push_cast; group
    rw [e, ih, ← conj_zpow, hrel, ← zpow_mul]
    congr 1; ring

/-- Every element of `BS(1, 2)` is `t^{-p} a^c t^q` with `p, q ≥ 0`. -/
theorem bs12_normal_form (g : BS 1 2) :
    ∃ (p q : ℕ) (c : ℤ), g = BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ) := by
  have hg : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → BS 1 2)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  -- moving `a^e` past `t^{-p}`
  have ha : ∀ (e : ℤ) (p : ℕ) (c : ℤ) (q : ℕ), BS.a 1 2 ^ e *
      (BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ)) =
      BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ (2 ^ p * e + c) * BS.t 1 2 ^ (q : ℤ) := by
    intro e p c q
    rw [zpow_add, ← bs12_conj]
    group
  have ht : ∀ (p : ℕ) (c : ℤ) (q : ℕ), ∃ (p' q' : ℕ) (c' : ℤ), BS.t 1 2 *
      (BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ)) =
      BS.t 1 2 ^ (-(p' : ℤ)) * BS.a 1 2 ^ c' * BS.t 1 2 ^ (q' : ℤ) := by
    intro p c q
    rcases p with _ | p
    · refine ⟨0, q + 1, 2 * c, ?_⟩
      have := bs12_conj 1 c
      simp only [Nat.cast_one, pow_one, zpow_one] at this
      rw [← this]
      push_cast
      group
    · refine ⟨p, q, c, ?_⟩
      group
  have hti : ∀ (p : ℕ) (c : ℤ) (q : ℕ), (BS.t 1 2)⁻¹ *
      (BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ)) =
      BS.t 1 2 ^ (-((p + 1 : ℕ) : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ (q : ℤ) := by
    intro p c q
    push_cast
    group
  induction hg using Subgroup.closure_induction_left with
  | one => exact ⟨0, 0, 0, by simp⟩
  | mul_left x hx y _ ih =>
    obtain ⟨j, rfl⟩ := hx
    obtain ⟨p, q, c, rfl⟩ := ih
    rcases j with ⟨_ | _ | _, hj⟩
    · exact ⟨p, q, 2 ^ p * 1 + c, by rw [← ha]; rfl⟩
    · exact ht p c q
    · omega
  | inv_mul_cancel x hx y _ ih =>
    obtain ⟨j, rfl⟩ := hx
    obtain ⟨p, q, c, rfl⟩ := ih
    rcases j with ⟨_ | _ | _, hj⟩
    · exact ⟨p, q, 2 ^ p * (-1) + c, by rw [← ha]; simp⟩
    · exact ⟨p + 1, q, c, hti p c q⟩
    · omega

#print axioms bsShift
#print axioms bsDouble
#print axioms bsShift_zpow
#print axioms bsDouble_zpow
#print axioms bsDouble_rel
#print axioms bs12Model
#print axioms bs12Model_word
#print axioms bs12_conj
#print axioms bs12_normal_form

/-- **The line model of `BS(1, 2)` is faithful.** Sending `a` to the shift `x ↦ x + 1` and `t` to
the doubling `x ↦ 2x` of the rationals (products composed right to left, like functions) defines
a map of `BS(1, 2)` that is one-to-one, and its image is exactly the maps
`x ↦ 2^k x + c/2^p` with `k`, `c` whole numbers and `p ≥ 0`. -/
theorem bs12_affine_model_faithful :
    ∃ f : BS 1 2 →* Equiv.Perm ℚ,
      (∀ x, f (BS.a 1 2) x = x + 1) ∧ (∀ x, f (BS.t 1 2) x = 2 * x) ∧
      Function.Injective f ∧
      Set.range f = {σ | ∃ (k c : ℤ) (p : ℕ), ∀ x, σ x = (2 : ℚ) ^ k * x + c / 2 ^ p} := by
  refine ⟨bs12Model, fun x => ?_, fun x => ?_, ?_, ?_⟩
  · simp [bs12Model, BS.lift_a, bsShift]
  · simp [bs12Model, BS.lift_t, bsDouble]
  · rw [injective_iff_map_eq_one]
    intro g hg
    obtain ⟨p, q, c, rfl⟩ := bs12_normal_form g
    have h0 := bs12Model_word (-(p : ℤ)) c q 0
    have h1 := bs12Model_word (-(p : ℤ)) c q 1
    rw [hg] at h0 h1
    simp only [Equiv.Perm.one_apply, mul_zero, zero_add] at h0 h1
    have hc : (c : ℚ) = 0 := by
      have h2 : (2 : ℚ) ^ (-(p : ℤ)) ≠ 0 := zpow_ne_zero _ (by norm_num)
      exact (mul_eq_zero.mp h0.symm).resolve_left h2
    have hc' : c = 0 := by exact_mod_cast hc
    subst hc'
    simp only [Int.cast_zero, add_zero, mul_one] at h1
    rw [← zpow_add₀ (by norm_num)] at h1
    have hpq : -(p : ℤ) + q = 0 := by
      have := (zpow_eq_one_iff_right₀ (by norm_num : (0:ℚ) ≤ 2) (by norm_num)).mp h1.symm
      exact this
    have : (q : ℤ) = p := by omega
    rw [this]
    group
  · ext σ
    constructor
    · rintro ⟨g, rfl⟩
      obtain ⟨p, q, c, rfl⟩ := bs12_normal_form g
      refine ⟨q - p, c, p, fun x => ?_⟩
      rw [bs12Model_word, zpow_sub₀ (by norm_num), zpow_neg, zpow_natCast, zpow_natCast]
      ring
    · rintro ⟨k, c, p, hσ⟩
      refine ⟨BS.t 1 2 ^ (-(p : ℤ)) * BS.a 1 2 ^ c * BS.t 1 2 ^ ((p : ℤ) + k), ?_⟩
      ext x
      rw [bs12Model_word, hσ, zpow_add₀ (by norm_num), zpow_neg, zpow_natCast]
      field_simp

/-- The base group `ℤ` (written multiplicatively) with the doubling and tripling maps. -/
abbrev bsSq : Multiplicative ℤ →* Multiplicative ℤ := zpowGroupHom 2
abbrev bsCu : Multiplicative ℤ →* Multiplicative ℤ := zpowGroupHom 3

theorem bsSq_inj : Function.Injective bsSq := by
  intro x y h
  have : 2 * x.toAdd = 2 * y.toAdd := by
    have := congrArg Multiplicative.toAdd h
    simpa using this
  exact Multiplicative.toAdd.injective (by omega)

theorem bsCu_inj : Function.Injective bsCu := by
  intro x y h
  have : 3 * x.toAdd = 3 * y.toAdd := by
    have := congrArg Multiplicative.toAdd h
    simpa using this
  exact Multiplicative.toAdd.injective (by omega)

noncomputable abbrev bsPhi : bsSq.range ≃* bsCu.range :=
  (MonoidHom.ofInjective bsSq_inj).symm.trans (MonoidHom.ofInjective bsCu_inj)

theorem bsPhi_apply (x : Multiplicative ℤ) :
    ((bsPhi ⟨bsSq x, x, rfl⟩ : bsCu.range) : Multiplicative ℤ) = bsCu x := by
  have e : (⟨bsSq x, x, rfl⟩ : bsSq.range) = MonoidHom.ofInjective bsSq_inj x :=
    Subtype.ext (by rw [MonoidHom.ofInjective_apply])
  rw [e, MulEquiv.trans_apply, MulEquiv.symm_apply_apply, MonoidHom.ofInjective_apply]

theorem bs_ofAdd_one_not_mem_sq (k : ℤ) (hk : k % 2 = 1) :
    Multiplicative.ofAdd k ∉ bsSq.range := by
  rintro ⟨y, hy⟩
  have := congrArg Multiplicative.toAdd hy
  simp at this
  omega

theorem bs_ofAdd_one_not_mem_cu (k : ℤ) (hk : k % 3 = 1) :
    Multiplicative.ofAdd k ∉ bsCu.range := by
  rintro ⟨y, hy⟩
  have := congrArg Multiplicative.toAdd hy
  simp at this
  omega

/-- `BS(2, 3)` maps to the HNN extension of `ℤ` along `2ℤ ≅ 3ℤ`. -/
noncomputable def bs23ToHNN : BS 2 3 →* HNNExtension (Multiplicative ℤ) bsSq.range bsCu.range bsPhi :=
  BS.lift 2 3 (of (Multiplicative.ofAdd 1)) t (by
    rw [← map_zpow of, ← map_zpow of]
    have h1 : (Multiplicative.ofAdd (1:ℤ)) ^ (2:ℤ) =
        ((⟨bsSq (Multiplicative.ofAdd 1), _, rfl⟩ : bsSq.range) : Multiplicative ℤ) := rfl
    rw [h1, t_mul_of, bsPhi_apply, mul_inv_cancel_right]
    rfl)

/-- The homomorphism `ψ` of `BS(2, 3)` with `a ↦ a²`, `t ↦ t`. -/
def bs23Psi : BS 2 3 →* BS 2 3 :=
  BS.lift 2 3 (BS.a 2 3 ^ 2) (BS.t 2 3) (by
    rw [← zpow_natCast, ← zpow_mul, ← zpow_mul, mul_comm, zpow_mul, ← conj_zpow, BS.rel,
      ← zpow_mul]
    rfl)

#print axioms bsSq
#print axioms bsCu
#print axioms bsSq_inj
#print axioms bsCu_inj
#print axioms bsPhi
#print axioms bsPhi_apply
#print axioms bs_ofAdd_one_not_mem_sq
#print axioms bs_ofAdd_one_not_mem_cu
#print axioms bs23ToHNN
#print axioms bs23Psi

/-- **`BS(2, 3)` is not Hopfian.** The map `ψ` of `BS(2, 3)` to itself with `a ↦ a²` and `t ↦ t`
is onto, yet it kills the word `w₂ = t a t⁻¹ a t a⁻¹ t⁻¹ a⁻¹`, which is not `1`. -/
theorem bs23_not_hopfian :
    ∃ ψ : BS 2 3 →* BS 2 3,
      ψ (BS.a 2 3) = BS.a 2 3 ^ 2 ∧ ψ (BS.t 2 3) = BS.t 2 3 ∧
      Function.Surjective ψ ∧
      (let a := BS.a 2 3; let t := BS.t 2 3
       ψ (t * a * t⁻¹ * a * t * a⁻¹ * t⁻¹ * a⁻¹) = 1 ∧ t * a * t⁻¹ * a * t * a⁻¹ * t⁻¹ * a⁻¹ ≠ 1) := by
  have hpa : bs23Psi (BS.a 2 3) = BS.a 2 3 ^ 2 := BS.lift_a _ _ _ _ _
  have hpt : bs23Psi (BS.t 2 3) = BS.t 2 3 := BS.lift_t _ _ _ _ _
  have hrel := BS.rel 2 3
  have hconj : bs23Psi (BS.t 2 3 * BS.a 2 3 * (BS.t 2 3)⁻¹) = BS.a 2 3 ^ 3 := by
    rw [map_mul, map_mul, map_inv, hpa, hpt]
    simpa using hrel
  refine ⟨bs23Psi, hpa, hpt, ?_, ?_⟩
  · rw [← MonoidHom.range_eq_top, eq_top_iff]
    intro x _
    refine PresentedGroup.generated_by _ _ (fun j => ?_) x
    rcases j with ⟨_ | _ | _, hj⟩
    · have : BS.a 2 3 = bs23Psi (BS.t 2 3 * BS.a 2 3 * (BS.t 2 3)⁻¹ * (BS.a 2 3)⁻¹) := by
        rw [map_mul, hconj, map_inv, hpa]; group
      exact ⟨_, this.symm⟩
    · exact ⟨_, hpt⟩
    · omega
  · intro a t
    refine ⟨?_, ?_⟩
    · have hconj' : bs23Psi (t * a⁻¹ * t⁻¹) = (BS.a 2 3 ^ 3)⁻¹ := by
        rw [← hconj]; simp only [map_mul, map_inv, a, t]; group
      have : t * a * t⁻¹ * a * t * a⁻¹ * t⁻¹ * a⁻¹ =
          (t * a * t⁻¹) * a * (t * a⁻¹ * t⁻¹) * a⁻¹ := by group
      rw [this, map_mul, map_mul, map_mul, hconj, hconj', map_inv, hpa]
      group
    · intro h
      have h2 := congrArg bs23ToHNN h
      simp only [map_mul, map_inv, map_one, bs23ToHNN, BS.lift_a, BS.lift_t, a, t] at h2
      have key := (britton_lemma bsPhi).2 1
        [(1, Multiplicative.ofAdd 1), (-1, Multiplicative.ofAdd 1),
         (1, (Multiplicative.ofAdd 1)⁻¹), (-1, (Multiplicative.ofAdd 1)⁻¹)] (by simp)
        (by simpa [mul_assoc] using h2)
      obtain ⟨i, hi, hc⟩ := key
      simp at hi
      have h1 := bs_ofAdd_one_not_mem_sq 1 (by decide)
      have h2 := bs_ofAdd_one_not_mem_cu 1 (by decide)
      have h3 : (Multiplicative.ofAdd (1:ℤ))⁻¹ ∉ bsSq.range :=
        bs_ofAdd_one_not_mem_sq (-1) (by decide)
      rcases i with _ | _ | _ | i
      · simp_all
      · simp_all
      · simp_all
      · omega

-- t a t⁻¹ on the point 5: halve, shift, double gives 7.
example : (2 : ℚ) * ((5 : ℚ) / 2 + 1) = 7 := by norm_num
-- t⁻¹ a t is the half-shift: double, shift by 1, halve.
example : ((2 : ℚ) * 5 + 1) / 2 = 5 + 1 / 2 := by norm_num
-- The normal form t⁻³ a³ t⁵ is x ↦ 2^(5-3) x + 3/2^3 = 4x + 3/8, an 11-letter word.
example : (2 : ℚ) ^ (5 - 3) = 4 ∧ (3 : ℚ) / 2 ^ 3 = 3 / 8 ∧ 3 + 3 + 5 = 11 := by norm_num
-- t^10 a t^-10: ten pinches, each doubling, give a^1024 from 21 letters.
example : 2 ^ 10 = 1024 ∧ 10 + 1 + 10 = 21 := by norm_num
-- ψ(w₂): the pinches give a^3 a^2 a^-3 a^-2, total power 0, so ψ(w₂) = 1.
example : (3 : ℤ) + 2 - 3 - 2 = 0 := by norm_num
-- Reduced words of lengths 1 to 10: 4 first letters, then 3 each, 118,096 in all.
example : ∑ L ∈ Finset.range 10, 4 * 3 ^ L = 118096 := by decide
-- S5: 120² = 14,400 pairs; 120 with a = 1 and 24 five-cycles times 5 choices of t give 240.
example : 120 ^ 2 = 14400 ∧ 120 + 24 * 5 = 240 := by norm_num

#print axioms britton_lemma
#print axioms bs12_affine_model_faithful
#print axioms bs23_not_hopfian
