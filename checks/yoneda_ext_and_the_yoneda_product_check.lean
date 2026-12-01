-- Yoneda Ext: over A = F2[x]/(x^2) the Ext groups of F2 under the Yoneda product form the polynomial ring F2[t], and over the integers the Baer sum of the Z/9 extension of Z/3 by Z/3 with itself is the Z/9 extension with end map 1 to 2.
import Mathlib.Algebra.Category.ModuleCat.Ext.HasExt
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExtClass
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Data.ZMod.Basic

open CategoryTheory Abelian Polynomial

noncomputable section

namespace YonedaExt

/-! ### The house example: A = F₂[x]/(x²) and the module k = F₂ -/

/-- The house ring `A = F₂[x]/(x²)`. -/
abbrev A : Type := (ZMod 2)[X] ⧸ Ideal.span {(X ^ 2 : (ZMod 2)[X])}

/-- The letter `x` in `A`, with `x² = 0`. -/
abbrev x : A := Ideal.Quotient.mk _ X

/-- The module `k = F₂` over `A`, on which `x` acts as `0`, realised as `A/(x)`. -/
abbrev k : ModuleCat.{0} A := ModuleCat.of A (A ⧸ Ideal.span {x})

/-- `A` as a module over itself. -/
abbrev Amod : ModuleCat.{0} A := ModuleCat.of A A

/-- The map `k → A`, `1 ↦ x`. -/
def ι : k ⟶ Amod :=
  ModuleCat.ofHom ((Ideal.span {x}).liftQ (LinearMap.mulLeft A x) (by
    rw [Ideal.span_le, Set.singleton_subset_iff]
    refine LinearMap.mem_ker.mpr ?_
    show x * x = 0
    rw [← map_mul, Ideal.Quotient.eq_zero_iff_mem, ← pow_two]
    exact Ideal.mem_span_singleton_self _))

/-- The end map `A → k`, `a + b x ↦ a`. -/
def π : Amod ⟶ k := ModuleCat.ofHom (Ideal.span {x}).mkQ

/-- The sequence `0 → k → A → k → 0` (maps `1 ↦ x` and `a + b x ↦ a`) whose class is `t`. -/
def S : ShortComplex (ModuleCat.{0} A) :=
  ShortComplex.mk ι π (by
    refine ModuleCat.hom_ext (Submodule.linearMap_qext _ (LinearMap.ext fun a => ?_))
    simp only [ι, π, ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp,
      Function.comp_apply, LinearMap.zero_apply, ModuleCat.hom_zero, Submodule.mkQ_apply,
      Submodule.liftQ_apply, LinearMap.mulLeft_apply]
    exact (Submodule.Quotient.mk_eq_zero _).mpr
      (Ideal.mul_mem_right a _ (Ideal.mem_span_singleton_self x)))

/-- The Yoneda powers `t^n ∈ Ext^n(k, k)`: `t^0` is the identity of `k`, and `t^(n+1)` splices
one more copy of `t` onto `t^n` (the Yoneda product, `Ext.comp`). -/
def tpow (t : Ext k k 1) : (n : ℕ) → Ext k k n
  | 0 => Ext.mk₀ (𝟙 k)
  | n + 1 => (tpow t n).comp t rfl

/-! ### Helper lemmas for the house example -/

lemma tpow_zero' (t : Ext k k 1) : tpow t 0 = Ext.mk₀ (𝟙 k) := rfl

lemma tpow_succ' (t : Ext k k 1) (n : ℕ) : tpow t (n + 1) = (tpow t n).comp t rfl := rfl

lemma tpow_one' (t : Ext k k 1) : tpow t 1 = t := Ext.mk₀_id_comp t

lemma tpow_comp_tpow (t : Ext k k 1) (a b : ℕ) : ∀ (c : ℕ) (h : a + b = c),
    (tpow t a).comp (tpow t b) h = tpow t c := by
  induction b with
  | zero => intro c h; subst h; exact Ext.comp_mk₀_id _
  | succ b ih =>
    intro c h
    subst h
    rw [tpow_succ' t b, ← Ext.comp_assoc (tpow t a) (tpow t b) t rfl rfl
      (show a + b + 1 = a + (b + 1) by omega), ih (a + b) rfl]
    rfl

lemma ext_comp_tpow (t : Ext k k 1) (n : ℕ) (h : 1 + n = n + 1) :
    t.comp (tpow t n) h = tpow t (n + 1) := by
  have := tpow_comp_tpow t 1 n (n + 1) h
  rwa [tpow_one'] at this

lemma x_mul_x : x * x = 0 := by
  rw [← map_mul, Ideal.Quotient.eq_zero_iff_mem, ← pow_two]
  exact Ideal.mem_span_singleton_self _

lemma A_nontrivial : Nontrivial A := by
  apply Ideal.Quotient.nontrivial_iff.mpr
  rw [Ne, Ideal.span_singleton_eq_top]
  intro h
  rw [pow_two] at h
  exact not_isUnit_X (isUnit_of_mul_isUnit_left h)

lemma x_not_isUnit : ¬ IsUnit x := by
  intro h
  have := A_nontrivial
  have h2 : IsUnit (x * x) := h.mul h
  rw [x_mul_x] at h2
  exact not_isUnit_zero h2

lemma one_ne_zero_k : (Submodule.Quotient.mk 1 : A ⧸ Ideal.span {x}) ≠ 0 := by
  rw [Ne, Submodule.Quotient.mk_eq_zero, ← Ideal.eq_top_iff_one, Ideal.span_singleton_eq_top]
  exact x_not_isUnit

lemma k_cases (q : A ⧸ Ideal.span {x}) : q = 0 ∨ q = Submodule.Quotient.mk 1 := by
  obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective q
  obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective a
  let φ := (Ideal.Quotient.mk (Ideal.span {x})).comp
    (Ideal.Quotient.mk (Ideal.span {(X ^ 2 : (ZMod 2)[X])}))
  have hX : φ X = φ 0 := by
    rw [map_zero]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _)
  have hp : φ p = φ (C (p.coeff 0)) := by
    conv_lhs => rw [← Polynomial.divX_mul_X_add p]
    rw [map_add, map_mul, hX, ← map_mul, mul_zero, map_zero, zero_add]
  change φ p = 0 ∨ φ p = Ideal.Quotient.mk _ (Ideal.Quotient.mk _ 1)
  rw [hp]
  rcases (by decide : ∀ c : ZMod 2, c = 0 ∨ c = 1) (p.coeff 0) with h | h <;> rw [h] <;> simp [φ]

lemma hom_k (f : k ⟶ k) : f = 0 ∨ f = 𝟙 k := by
  have key : ∀ a : A, f.hom (Submodule.Quotient.mk a) =
      a • f.hom (Submodule.Quotient.mk 1) := by
    intro a
    rw [← map_smul, ← Submodule.Quotient.mk_smul, smul_eq_mul, mul_one]
  rcases k_cases (f.hom (Submodule.Quotient.mk 1)) with h | h
  · left
    refine ModuleCat.hom_ext (LinearMap.ext fun q => ?_)
    obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [key, h, smul_zero]
    rfl
  · right
    refine ModuleCat.hom_ext (LinearMap.ext fun q => ?_)
    obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [key, h, ← Submodule.Quotient.mk_smul, smul_eq_mul, mul_one]
    rfl

lemma ι_comp_ne_id (g : Amod ⟶ k) : ι ≫ g ≠ 𝟙 k := by
  intro h
  have h1 := congrArg (fun f : k ⟶ k => f.hom (Submodule.Quotient.mk 1)) h
  have hι : ι.hom (Submodule.Quotient.mk 1) = x • (1 : A) := by
    show (Ideal.span {x}).liftQ _ _ (Submodule.Quotient.mk 1) = _
    rw [Submodule.liftQ_apply, LinearMap.mulLeft_apply, smul_eq_mul]
  have hx : ∀ q : k, x • q = 0 := by
    intro q
    obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero, smul_eq_mul]
    exact Ideal.mul_mem_right a _ (Ideal.mem_span_singleton_self x)
  simp only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply, ModuleCat.hom_id,
    LinearMap.id_coe, id_eq] at h1
  rw [hι, map_smul, hx] at h1
  exact one_ne_zero_k h1.symm

/-- **The Ext ring of `F₂` over `F₂[x]/(x²)` is the polynomial ring `F₂[t]`.**
Let `t ∈ Ext¹(k, k)` be the class of the exact sequence `0 → k → A → k → 0`
(maps `1 ↦ x`, `a + b x ↦ a`). Then in every degree `n`, splicing `n` copies of `t`
gives a class `tⁿ` that is never `0`; every member of `Extⁿ(k, k)` is `0` or `tⁿ`
(so each degree has exactly two members); and the Yoneda product (splicing) multiplies
`tᵃ · tᵇ = tᵃ⁺ᵇ`. -/
theorem ext_ring_eq_polynomial_ring (hS : S.ShortExact) :
    (∀ n : ℕ, tpow hS.extClass n ≠ 0) ∧
    (∀ (n : ℕ) (e : Ext k k n), e = 0 ∨ e = tpow hS.extClass n) ∧
    (∀ a b : ℕ, (tpow hS.extClass a).comp (tpow hS.extClass b) rfl =
      tpow hS.extClass (a + b)) := by
  have : Projective S.X₂ := (inferInstance : Projective Amod)
  have hsucc : ∀ n : ℕ, hS.extClass.comp (tpow hS.extClass n) (by omega : 1 + n = n + 1) =
      tpow hS.extClass (n + 1) := fun n => ext_comp_tpow _ n _
  refine ⟨fun n => ?_, fun n => ?_, fun a b => tpow_comp_tpow _ a b _ rfl⟩
  · induction n with
    | zero =>
      show Ext.mk₀ (𝟙 k) ≠ 0
      rw [Ne, Ext.mk₀_eq_zero_iff]
      intro h
      apply one_ne_zero_k
      have h1 := congrArg (fun f : k ⟶ k => f.hom (Submodule.Quotient.mk 1)) h
      simpa using h1
    | succ n ih =>
      intro h0
      rw [← hsucc n] at h0
      obtain ⟨x₂, hx₂⟩ := Ext.contravariant_sequence_exact₁ hS k (tpow hS.extClass n) _ h0
      cases n with
      | zero =>
        obtain ⟨g, rfl⟩ := (Ext.mk₀_bijective _ _).2 x₂
        rw [Ext.mk₀_comp_mk₀] at hx₂
        exact ι_comp_ne_id g ((Ext.mk₀_bijective _ _).1 hx₂)
      | succ m =>
        exact ih (by rw [← hx₂, Ext.eq_zero_of_projective x₂, Ext.comp_zero]; rfl)
  · induction n with
    | zero =>
      intro e
      obtain ⟨f, rfl⟩ := (Ext.mk₀_bijective _ _).2 e
      rcases hom_k f with rfl | rfl
      · left; exact Ext.mk₀_zero _ _
      · right; rfl
    | succ n ih =>
      intro e
      have h3 : (Ext.mk₀ S.g).comp e (zero_add _) = 0 := Ext.eq_zero_of_projective _
      obtain ⟨y, rfl⟩ := Ext.contravariant_sequence_exact₃ hS k e h3 (n₀ := n) (by omega)
      rcases ih y with rfl | rfl
      · left; exact Ext.comp_zero _ _ _ _ _
      · right; exact hsucc n

/-! ### Over the integers: the Baer sum of the 9-hour clock with itself -/

/-- `ℤ/3` as an abelian group (a `ℤ`-module). -/
abbrev Z3 : ModuleCat.{0} ℤ := ModuleCat.of ℤ (ZMod 3)

/-- `ℤ/9` as an abelian group (a `ℤ`-module). -/
abbrev Z9 : ModuleCat.{0} ℤ := ModuleCat.of ℤ (ZMod 9)

/-- The map `ℤ/3 → ℤ/9`, `1 ↦ 3`, onto `{0, 3, 6}`. -/
def ιZ : Z3 ⟶ Z9 :=
  ModuleCat.ofHom (ZMod.lift 3 ⟨zmultiplesHom (ZMod 9) 3, by decide⟩).toIntLinearMap

/-- The end map `ℤ/9 → ℤ/3`, `1 ↦ a`. -/
def πZ (a : ℤ) : Z9 ⟶ Z3 :=
  ModuleCat.ofHom
    (a • (ZMod.castHom (show 3 ∣ 9 by norm_num) (ZMod 3)).toAddMonoidHom.toIntLinearMap)

/-- The sequence `0 → ℤ/3 → ℤ/9 → ℤ/3 → 0` with maps `1 ↦ 3` and end map `1 ↦ a`. -/
def SZ (a : ℤ) : ShortComplex (ModuleCat.{0} ℤ) :=
  ShortComplex.mk ιZ (πZ a) (by
    have h : ∀ e : ZMod 3,
        ZMod.castHom (show 3 ∣ 9 by norm_num) (ZMod 3) (ιZ.hom e) = 0 := by
      decide
    refine ModuleCat.hom_ext (LinearMap.ext fun e => ?_)
    simp [πZ, h])

/-! ### Helper lemma for the integer example -/

lemma ιZ_comp_ne_id (g : Z9 ⟶ Z3) : ιZ ≫ g ≠ 𝟙 Z3 := by
  intro hg
  have h1 := congrArg (fun f : Z3 ⟶ Z3 => f.hom (1 : ZMod 3)) hg
  have hι : ιZ.hom (1 : ZMod 3) = (3 : ℤ) • (1 : ZMod 9) := by decide
  simp only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply, ModuleCat.hom_id,
    LinearMap.id_coe, id_eq, hι, map_zsmul] at h1
  have h3' : ∀ y : ZMod 3, (3 : ℤ) • y ≠ 1 := by decide
  exact h3' _ h1

/-- **The Baer sum doubles the clock class.** In `Ext¹_ℤ(ℤ/3, ℤ/3)`, whose addition is the
Baer sum, the class of `ℤ/9` with end map `1 ↦ 1` added to itself is the class of `ℤ/9` with
end map `1 ↦ 2`, and the two classes are different. -/
theorem baer_sum_z9_self (h₁ : (SZ 1).ShortExact) (h₂ : (SZ 2).ShortExact) :
    h₁.extClass + h₁.extClass = h₂.extClass ∧ h₁.extClass ≠ h₂.extClass := by
  let φ : SZ 1 ⟶ SZ 2 :=
    { τ₁ := 𝟙 Z3
      τ₂ := 𝟙 Z9
      τ₃ := 𝟙 Z3 + 𝟙 Z3
      comm₁₂ := by
        refine ModuleCat.hom_ext (LinearMap.ext fun e => ?_)
        rfl
      comm₂₃ := by
        refine ModuleCat.hom_ext (LinearMap.ext fun e => ?_)
        simp [SZ, πZ, two_smul, ModuleCat.hom_add] }
  have hnat : h₁.extClass = h₂.extClass + h₂.extClass := by
    have hn := ShortComplex.ShortExact.extClass_naturality h₁ h₂ φ
    have e1 : h₁.extClass.comp (Ext.mk₀ φ.τ₁) (add_zero 1) = h₁.extClass := Ext.comp_mk₀_id _
    have e2 : (Ext.mk₀ φ.τ₃).comp h₂.extClass (zero_add 1) = h₂.extClass + h₂.extClass := by
      show (Ext.mk₀ (𝟙 (SZ 2).X₃ + 𝟙 (SZ 2).X₃)).comp h₂.extClass (zero_add 1) = _
      rw [Ext.mk₀_add, Ext.add_comp, Ext.mk₀_id_comp]
    rw [← e1, hn, e2]
  have h3 : (𝟙 (SZ 2).X₃ + 𝟙 (SZ 2).X₃ + 𝟙 (SZ 2).X₃ : (SZ 2).X₃ ⟶ (SZ 2).X₃) = 0 := by
    refine ModuleCat.hom_ext (LinearMap.ext fun e => ?_)
    simp only [ModuleCat.hom_add, ModuleCat.hom_id, LinearMap.add_apply, LinearMap.id_coe,
      id_eq, ModuleCat.hom_zero, LinearMap.zero_apply]
    have : ∀ y : ZMod 3, y + y + y = 0 := by decide
    exact this e
  have h3e : h₂.extClass + h₂.extClass + h₂.extClass = 0 := by
    have := congrArg (fun f => (Ext.mk₀ f).comp h₂.extClass (zero_add 1)) h3
    simpa only [Ext.mk₀_add, Ext.add_comp, Ext.mk₀_id_comp, Ext.mk₀_zero, Ext.zero_comp]
      using this
  have hne : h₂.extClass ≠ 0 := by
    intro he
    have hz : h₂.extClass.comp (Ext.mk₀ (𝟙 (SZ 2).X₁)) (add_zero 1) = 0 := by
      rw [Ext.comp_mk₀_id]; exact he
    obtain ⟨x₂, hx₂⟩ :=
      Ext.contravariant_sequence_exact₁ h₂ (SZ 2).X₁ (Ext.mk₀ (𝟙 (SZ 2).X₁)) _ hz
    obtain ⟨g, rfl⟩ := (Ext.mk₀_bijective _ _).2 x₂
    rw [Ext.mk₀_comp_mk₀] at hx₂
    have hg := (Ext.mk₀_bijective _ _).1 hx₂
    exact ιZ_comp_ne_id g hg
  constructor
  · rw [hnat]
    calc h₂.extClass + h₂.extClass + (h₂.extClass + h₂.extClass)
        = (h₂.extClass + h₂.extClass + h₂.extClass) + h₂.extClass := by abel
      _ = h₂.extClass := by rw [h3e, zero_add]
  · intro heq
    rw [hnat] at heq
    exact hne (add_left_cancel (heq.trans (add_zero _).symm))

/-! ### The card's whole-number worked examples -/

-- the maps of the clock extensions: `1 ↦ 3` in, and end map `1 ↦ 2`
example : ιZ.hom 1 = 3 := by decide
example : (πZ 2).hom 1 = 2 := by decide
-- carries: lift 1 to s, multiply by 3, read as ι(c) = 3c: s = 1 gives 3 = ι(1), s = 2 gives 6 = ι(2)
example : (3 : ZMod 9) * 1 = ιZ.hom 1 ∧ (3 : ZMod 9) * 2 = ιZ.hom 2 := by decide
-- carry of the Baer sum: 3·(1, 1) = (3, 3), minus (ι 2, -ι 2) = (6, 3), leaves (6, 0) = ι(2)
example : ((3 : ZMod 9), (3 : ZMod 9)) - ((6 : ZMod 9), -(6 : ZMod 9)) = (6, 0) := by decide
-- the pullback over ℤ/3 has 27 members and the direct sum 81; dividing by {(3a, -3a)} leaves 9
example : (Finset.univ.filter
    (fun p : ZMod 9 × ZMod 9 => p.1.val % 3 = p.2.val % 3)).card = 27 := by decide
example : Fintype.card (ZMod 9 × ZMod 9) = 81 := by decide
example : 27 / 3 = 9 := by norm_num
-- adding class 1 three times gives class 0; class 2 plus class 2 is class 1
example : (1 + 1 + 1 : ZMod 3) = 0 ∧ (2 + 2 : ZMod 3) = 1 := by decide

#print axioms tpow_zero'
#print axioms tpow_succ'
#print axioms tpow_one'
#print axioms tpow_comp_tpow
#print axioms ext_comp_tpow
#print axioms x_mul_x
#print axioms A_nontrivial
#print axioms x_not_isUnit
#print axioms one_ne_zero_k
#print axioms k_cases
#print axioms hom_k
#print axioms ι_comp_ne_id
#print axioms ext_ring_eq_polynomial_ring
#print axioms ιZ_comp_ne_id
#print axioms baer_sum_z9_self

end YonedaExt

end
