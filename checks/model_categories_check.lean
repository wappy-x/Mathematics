-- Model categories: arrows of the homotopy category are maps from a cofibrant replacement of the source to a fibrant replacement of the target counted up to homotopy, cofibrations are exactly the maps that lift against every trivial fibration, and the count from Z/m to Z/n[1] is gcd(m, n).
import Mathlib.AlgebraicTopology.ModelCategory.FundamentalLemma
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Int.Interval
import Mathlib.Data.ZMod.QuotientGroup

open CategoryTheory HomotopicalAlgebra

/-- Quillen's theorem on the homotopy category. In a model category, let `q : QX ⟶ X` be a
weak equivalence from a cofibrant object `QX` (a cofibrant replacement of `X`) and
`r : Y ⟶ RY` a weak equivalence into a fibrant object `RY` (a fibrant replacement of `Y`).
Then the arrows from `X` to `Y` in the homotopy category (any localization `L` of the
category at its weak equivalences) are exactly the maps `QX ⟶ RY` counted up to homotopy
(homotopy through cylinder objects): sending the class of `f` to `q⁻¹ ≫ f ≫ r⁻¹` is a
bijection. -/
theorem homotopy_category_hom_equiv_homotopy_classes
    {C : Type*} [Category* C] [ModelCategory C] {H : Type*} [Category* H]
    (L : C ⥤ H) [L.IsLocalization (weakEquivalences C)]
    {X Y QX RY : C} (q : QX ⟶ X) (r : Y ⟶ RY) [WeakEquivalence q] [WeakEquivalence r]
    [IsCofibrant QX] [IsFibrant RY] :
    Function.Bijective (fun f : LeftHomotopyClass QX RY =>
      (Localization.isoOfHom L (weakEquivalences C) q (mem_weakEquivalences q)).inv ≫
        leftHomotopyClassToHom L f ≫
        (Localization.isoOfHom L (weakEquivalences C) r (mem_weakEquivalences r)).inv) := by
  have h := (bijective_leftHomotopyClassToHom L QX RY)
  exact (Iso.homCongr (Localization.isoOfHom L (weakEquivalences C) q (mem_weakEquivalences q))
    (Localization.isoOfHom L (weakEquivalences C) r (mem_weakEquivalences r)).symm).bijective.comp h

/-- The retract argument (Step 1): in a model category, a map is a cofibration exactly when
it has the lifting property against every trivial fibration (a map that is both a fibration
and a weak equivalence). -/
theorem cofibration_iff_lifts_against_trivial_fibrations
    {C : Type*} [Category* C] [ModelCategory C] {A B : C} (i : A ⟶ B) :
    Cofibration i ↔
      ∀ ⦃E Y : C⦄ (p : E ⟶ Y), Fibration p → WeakEquivalence p → HasLiftingProperty i p := by
  rw [cofibration_iff, ← MorphismProperty.llp_eq_of_wfs (cofibrations C) (trivialFibrations C)]
  constructor
  · intro h E Y p hp hw
    exact h p ((mem_trivialFibrations_iff p).2 ⟨hp, hw⟩)
  · intro h E Y p hp
    obtain ⟨hp, hw⟩ := (mem_trivialFibrations_iff p).1 hp
    exact h p hp hw

/-- The count of Step 5: a chain map from the cofibrant replacement `Z --×m--> Z` of `Z/m` to
`Z/n[1]` is fixed by the image `c` of `1` in degree 1, an element of `Z/n`, and a chain
homotopy moves `c` by a multiple of `m`. So the homotopy classes are `Z/n` modulo the
multiples of `m`, and there are `gcd(m, n)` of them. -/
theorem homotopy_classes_to_shift_card_eq_gcd (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    Nat.card (ZMod n ⧸ AddSubgroup.zmultiples (m : ZMod n)) = Nat.gcd m n := by
  have h := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup
    (AddSubgroup.zmultiples (m : ZMod n))
  rw [Nat.card_zmultiples, ZMod.addOrderOf_coe _ hn.ne', Nat.card_zmod] at h
  have hd : 0 < n / n.gcd m :=
    Nat.div_pos (Nat.le_of_dvd hn (Nat.gcd_dvd_left n m)) (Nat.gcd_pos_of_pos_left _ hn)
  have h2 : n = n.gcd m * (n / n.gcd m) := (Nat.mul_div_cancel' (Nat.gcd_dvd_left n m)).symm
  rw [Nat.gcd_comm m n]
  exact Nat.eq_of_mul_eq_mul_right hd (h.symm.trans h2)

-- Z/2 is not cofibrant: a chain map Z/2 → QX sends 1 to some k with k + k = 0
-- (searched over -5..5), so only k = 0, and the identity of Z/2 has no lift through q.
example : (Finset.Icc (-5 : ℤ) 5).filter (fun k => k + k = 0) = {0} := by decide

-- Homotopy out of QX into Z/2[1] moves f₁(1) by h₀(2) = 2 h₀(1), which is 0 in Z/2:
-- the 2 chain maps stay 2 classes.
example : ∀ h : ZMod 2, 2 * h = 0 := by decide

-- Chain maps QX → QX with entries in -5..5 are pairs (a, b) with 2a = 2b: 11 of them.
example : ((Finset.Icc (-5 : ℤ) 5 ×ˢ Finset.Icc (-5 : ℤ) 5).filter
    (fun p => 2 * p.1 = 2 * p.2)).card = 11 := by decide

-- The table of arrows from Z/m to Z/n[1], m and n from 2 to 4, read as gcd(m, n).
example : Nat.gcd 2 2 = 2 ∧ Nat.gcd 2 3 = 1 ∧ Nat.gcd 2 4 = 2 ∧
    Nat.gcd 3 2 = 1 ∧ Nat.gcd 3 3 = 3 ∧ Nat.gcd 3 4 = 1 ∧
    Nat.gcd 4 2 = 2 ∧ Nat.gcd 4 3 = 1 ∧ Nat.gcd 4 4 = 4 := by decide

#print axioms homotopy_category_hom_equiv_homotopy_classes
#print axioms cofibration_iff_lifts_against_trivial_fibrations
#print axioms homotopy_classes_to_shift_card_eq_gcd
