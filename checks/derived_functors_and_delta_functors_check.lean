-- Derived functors: the right derived functors of a left exact additive functor start with the functor itself and vanish in every higher degree on an injective object that each object embeds in, and over F2[x]/(x^2) the kernel of multiplication by x is its image {0, x}, so the resolution of F2 never ends while every map in the Hom complex is 0.
import Mathlib.CategoryTheory.Abelian.RightDerived
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.RingTheory.Polynomial.Quotient
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Field.ZMod

open CategoryTheory Limits Polynomial

universe v u

section Derived

variable {C : Type u} [Category.{v} C] [Abelian C] [HasInjectiveResolutions C]
  {D : Type*} [Category* D] [Abelian D]

/-- The derived functors of a left exact additive F extend F and are effaceable (Steps 2 and 3).
In a category with enough injectives, the 0-th right derived functor R⁰F is F itself, and for
every degree n ≥ 1 every object M embeds (by a monomorphism) into an injective object I on which
Rⁿ F vanishes. These are the two facts that, by Grothendieck's theorem, make (RⁿF) the unique
universal δ-functor extending F. -/
theorem rightDerived_extends_and_is_effaceable (F : C ⥤ D) [F.Additive] [PreservesFiniteLimits F] :
    Nonempty (F.rightDerived 0 ≅ F) ∧
    ∀ (n : ℕ) (M : C), ∃ (I : C) (f : M ⟶ I),
      Mono f ∧ Injective I ∧ IsZero ((F.rightDerived (n + 1)).obj I) := by
  refine ⟨⟨F.rightDerivedZeroIsoSelf⟩, fun n M => ?_⟩
  exact ⟨(injectiveResolution M).cocomplex.X 0, (injectiveResolution M).ι.f 0,
    mono_of_isLimit_fork (injectiveResolution M).isLimitKernelFork, inferInstance,
    F.isZero_rightDerived_obj_injective_succ n _⟩

end Derived

/-- The resolution that never ends (house example). In A = F₂[x]/(x²), the element x is not 0,
and multiplying by x kills exactly the multiples of x: the kernel of × x equals its image,
{0, x}, which is never 0. So `⋯ → A --×x--> A --×x--> A → F₂ → 0` is exact at every spot and
cannot stop. -/
theorem kernel_of_times_x_eq_image_in_dual_numbers_mod_two :
    let A := (ZMod 2)[X] ⧸ Ideal.span {(X : (ZMod 2)[X]) ^ 2}
    let xA : A := Ideal.Quotient.mk _ X
    xA ≠ 0 ∧ ∀ a : A, xA * a = 0 ↔ ∃ b : A, a = xA * b := by
  intro A xA
  have hx2 : xA * xA = 0 := by
    rw [← map_mul, ← pow_two]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span rfl)
  refine ⟨?_, fun a => ⟨fun h => ?_, ?_⟩⟩
  · intro h
    have h' := Ideal.mem_span_singleton.mp (Ideal.Quotient.eq_zero_iff_mem.mp h)
    rw [Polynomial.X_pow_dvd_iff] at h'
    have := h' 1 (by norm_num)
    simp at this
  · obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective a
    rw [← map_mul] at h
    have h' := Ideal.mem_span_singleton.mp (Ideal.Quotient.eq_zero_iff_mem.mp h)
    rw [pow_two] at h'
    have hp : (X : (ZMod 2)[X]) ∣ p := (mul_dvd_mul_iff_left Polynomial.X_ne_zero).mp h'
    obtain ⟨q, rfl⟩ := hp
    exact ⟨Ideal.Quotient.mk _ q, by simp [xA]⟩
  · rintro ⟨b, rfl⟩
    rw [← mul_assoc, hx2, zero_mul]

/-- Every map in the Hom complex is 0 (house example, Step 5). Over A = F₂[x]/(x²), with F₂ the
module A/(x) on which x acts as 0, an A-linear map φ : A → F₂ is one of exactly 2 maps, and it
kills every multiple of x. So applying Hom_A(−, F₂) to the resolution gives F₂ in every degree
with all maps 0, and Extⁿ_A(F₂, F₂) = F₂ for every n ≥ 0. -/
theorem hom_complex_of_dual_numbers_mod_two_has_zero_maps :
    let A := (ZMod 2)[X] ⧸ Ideal.span {(X : (ZMod 2)[X]) ^ 2}
    let xA : A := Ideal.Quotient.mk _ X
    Nat.card (A →ₗ[A] (A ⧸ Ideal.span {xA})) = 2 ∧
    ∀ (φ : A →ₗ[A] (A ⧸ Ideal.span {xA})) (a : A), φ (xA * a) = 0 := by
  intro A xA
  refine ⟨?_, fun φ a => ?_⟩
  · rw [Nat.card_congr (LinearMap.ringLmapEquivSelf A A (A ⧸ Ideal.span {xA})).toEquiv]
    have hmap : Ideal.span {xA} =
        (Ideal.span {(X : (ZMod 2)[X])}).map
          (Ideal.Quotient.mk (Ideal.span {(X : (ZMod 2)[X]) ^ 2})) := by
      rw [Ideal.map_span, Set.image_singleton]
    have hsup : Ideal.span {(X : (ZMod 2)[X]) ^ 2} ⊔ Ideal.span {(X : (ZMod 2)[X])} =
        Ideal.span {X - C 0} := by
      rw [map_zero, sub_zero, sup_eq_right, Ideal.span_singleton_le_span_singleton]
      exact dvd_pow_self _ two_ne_zero
    rw [Nat.card_congr ((Ideal.quotientEquivAlgOfEq A hmap).toEquiv.trans
      ((DoubleQuot.quotQuotEquivQuotSup _ _).toEquiv.trans
      ((Ideal.quotientEquivAlgOfEq (ZMod 2) hsup).toEquiv.trans
      (Polynomial.quotientSpanXSubCAlgEquiv (0 : ZMod 2)).toEquiv)))]
    simp
  · rw [← smul_eq_mul, map_smul]
    obtain ⟨m, hm⟩ := Ideal.Quotient.mk_surjective (φ a)
    rw [← hm]
    show Ideal.Quotient.mk _ (xA * m) = 0
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mul_mem_right _ _ (Ideal.subset_span rfl))

-- The card's code writes A in the basis 1, x, with "multiply by x" as this matrix.
-- x times x is zero:
example : !![(0 : ZMod 2), 0; 1, 0] * !![(0 : ZMod 2), 0; 1, 0] = 0 := by decide
-- A has 4 members:
example : Fintype.card (Fin 2 → ZMod 2) = 4 := by decide
-- the kernel of × x has 2 members, {0, x}, and equals the image of × x:
example : (Finset.univ.filter (fun v : Fin 2 → ZMod 2 => !![(0 : ZMod 2), 0; 1, 0].mulVec v = 0)).card = 2 := by
  decide
example : Finset.univ.filter (fun v : Fin 2 → ZMod 2 => !![(0 : ZMod 2), 0; 1, 0].mulVec v = 0)
    = Finset.univ.image (fun v : Fin 2 → ZMod 2 => !![(0 : ZMod 2), 0; 1, 0].mulVec v) := by
  decide
-- Hom_A(A, F₂) has 2 members (row vectors F with F X = 0 · F), Hom_A(F₂, A) has 2, Hom_A(A, A) has 4:
example : (Finset.univ.filter (fun F : Matrix (Fin 1) (Fin 2) (ZMod 2) =>
    F * !![(0 : ZMod 2), 0; 1, 0] = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun G : Matrix (Fin 2) (Fin 1) (ZMod 2) =>
    !![(0 : ZMod 2), 0; 1, 0] * G = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun F : Matrix (Fin 2) (Fin 2) (ZMod 2) =>
    F * !![(0 : ZMod 2), 0; 1, 0] = !![(0 : ZMod 2), 0; 1, 0] * F)).card = 4 := by decide
-- over ℤ, Hom(ℤ, ℤ/2) --(× 2)--> Hom(ℤ, ℤ/2) is the zero map, so Ext⁰ and Ext¹ of ℤ/2 are ℤ/2:
example : ∀ a : ZMod 2, 2 * a = 0 := by decide

#print axioms rightDerived_extends_and_is_effaceable
#print axioms kernel_of_times_x_eq_image_in_dual_numbers_mod_two
#print axioms hom_complex_of_dual_numbers_mod_two_has_zero_maps
