-- Action groupoids: the action groupoid of a finite group acting on a finite set has groupoid cardinality |X| / |G|, equivalent groupoids have equal cardinality, and finite sets with bijections have cardinality e.
import Mathlib.CategoryTheory.Action
import Mathlib.CategoryTheory.Core
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.IsomorphismClasses
import Mathlib.CategoryTheory.Equivalence
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Data.Finite.Perm

open CategoryTheory

universe u v u₁ v₁ u₂ v₂

/-- Groupoid cardinality: pick one object `x` from each isomorphism class and add up
`1 / |Aut(x)|`, where `Aut(x)` is the set of arrows from `x` back to itself. -/
noncomputable def groupoidCard (C : Type u) [Groupoid.{v} C] : ℝ :=
  ∑' c : Quotient (isIsomorphicSetoid C), (1 : ℝ) / Nat.card (c.out ⟶ c.out)

lemma gc_card_hom_self_eq_of_iso {C : Type u} [Groupoid.{v} C] {x y : C} (e : x ≅ y) :
    Nat.card (x ⟶ x) = Nat.card (y ⟶ y) :=
  Nat.card_congr
    { toFun := fun f => e.inv ≫ f ≫ e.hom
      invFun := fun g => e.hom ≫ g ≫ e.inv
      left_inv := fun f => by simp
      right_inv := fun g => by simp }

lemma gc_card_out_eq {C : Type u} [Groupoid.{v} C] (x : C) :
    Nat.card ((⟦x⟧ : Quotient (isIsomorphicSetoid C)).out ⟶
      (⟦x⟧ : Quotient (isIsomorphicSetoid C)).out) = Nat.card (x ⟶ x) := by
  obtain ⟨e⟩ : IsIsomorphic (⟦x⟧ : Quotient (isIsomorphicSetoid C)).out x :=
    Quotient.mk_out (s := isIsomorphicSetoid C) x
  exact gc_card_hom_self_eq_of_iso e

lemma gc_card_eq_sum {C : Type u} [Groupoid.{v} C] [Finite C] (N : ℕ) (hN : N ≠ 0)
    (h : ∀ x : C, Nat.card {y : C // IsIsomorphic y x} * Nat.card (x ⟶ x) = N) :
    groupoidCard C = (Nat.card C : ℝ) / N := by
  classical
  have : Fintype C := Fintype.ofFinite C
  unfold groupoidCard
  rw [tsum_fintype]
  have key : ∀ c : Quotient (isIsomorphicSetoid C),
      (1 : ℝ) / Nat.card (c.out ⟶ c.out) =
        ∑ y ∈ Finset.univ.filter (fun y : C => (⟦y⟧ : Quotient (isIsomorphicSetoid C)) = c),
          (1 : ℝ) / N := by
    intro c
    have hc := h c.out
    rw [Finset.sum_const, nsmul_eq_mul]
    have hcard : (Finset.univ.filter
        (fun y : C => (⟦y⟧ : Quotient (isIsomorphicSetoid C)) = c)).card =
        Nat.card {y : C // IsIsomorphic y c.out} := by
      rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
      congr 1
      ext y
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · intro hy
        exact Quotient.exact (hy.trans (Quotient.out_eq c).symm)
      · intro hy
        exact (Quotient.sound hy).trans (Quotient.out_eq c)
    rw [hcard]
    have hpos : (Nat.card (c.out ⟶ c.out) : ℝ) ≠ 0 := by
      intro h0
      rw [Nat.cast_eq_zero] at h0
      rw [h0, mul_zero] at hc
      exact hN hc.symm
    have hpos2 : (Nat.card {y : C // IsIsomorphic y c.out} : ℝ) ≠ 0 := by
      intro h0
      rw [Nat.cast_eq_zero] at h0
      rw [h0, zero_mul] at hc
      exact hN hc.symm
    rw [← hc]
    push_cast
    field_simp
  rw [Finset.sum_congr rfl (fun c _ => key c), Finset.sum_fiberwise, Finset.sum_const,
    nsmul_eq_mul, Finset.card_univ, Nat.card_eq_fintype_card]
  ring

lemma gc_core_card_hom (x : Core FintypeCat.{u}) :
    Nat.card (x ⟶ x) = (Nat.card x.of).factorial := by
  rw [← Nat.card_perm]
  exact Nat.card_congr
    { toFun := fun f => FintypeCat.equivEquivIso.symm f.iso
      invFun := fun σ => ⟨FintypeCat.equivEquivIso σ⟩
      left_inv := fun f => by
        apply CoreHom.ext
        simp
      right_inv := fun σ => by simp }

lemma gc_core_isIsomorphic_iff (x y : Core FintypeCat.{u}) :
    IsIsomorphic x y ↔ Nat.card x.of = Nat.card y.of := by
  constructor
  · rintro ⟨e⟩
    exact Nat.card_congr (FintypeCat.equivEquivIso.symm e.hom.iso)
  · intro h
    obtain ⟨σ⟩ := (Finite.card_eq).mp h
    exact ⟨Core.isoMk (FintypeCat.equivEquivIso σ)⟩

/-- For a finite group `G` acting on a finite set `X`, the action groupoid `X // G`
(one object per member of `X`, one arrow `g : x ⟶ g • x` per move) has groupoid
cardinality `|X| / |G|`. -/
theorem groupoidCard_actionCategory (G : Type u₁) (X : Type u₂) [Group G] [MulAction G X]
    [Finite G] [Finite X] :
    groupoidCard (ActionCategory G X) = (Nat.card X : ℝ) / Nat.card G := by
  have : Finite (ActionCategory G X) := Finite.of_equiv _ (ActionCategory.objEquiv G X)
  rw [gc_card_eq_sum (Nat.card G) Nat.card_pos.ne',
    Nat.card_congr (ActionCategory.objEquiv G X).symm]
  intro x
  have h1 : Nat.card {y : ActionCategory G X // IsIsomorphic y x} =
      Nat.card (MulAction.orbit G x.back) := by
    refine Nat.card_congr ((ActionCategory.objEquiv G X).symm.subtypeEquiv ?_)
    intro y
    rw [Groupoid.isIsomorphic_iff_nonempty_hom]
    change _ ↔ y.back ∈ MulAction.orbit G x.back
    rw [MulAction.mem_orbit_iff]
    constructor
    · rintro ⟨f⟩
      refine ⟨(f.hom : G)⁻¹, ?_⟩
      have hf : (f.hom : G) • y.back = x.back := f.map_val
      rw [← hf, inv_smul_smul]
    · rintro ⟨g, hg⟩
      exact ⟨Functor.Elements.homMk (show G from g⁻¹)
        (show g⁻¹ • y.back = x.back by rw [← hg, inv_smul_smul])⟩
  have h2 : Nat.card (x ⟶ x) = Nat.card (MulAction.stabilizer G x.back) := by
    refine Nat.card_congr
      { toFun := fun f => ⟨f.hom, f.map_val⟩
        invFun := fun g => Functor.Elements.homMk (show G from g.1) g.2
        left_inv := fun f => rfl
        right_inv := fun g => rfl }
  rw [h1, h2, mul_comm, Nat.card_coe_set_eq, ← MulAction.index_stabilizer,
    Subgroup.card_mul_index]

/-- Equivalent groupoids have the same groupoid cardinality. -/
theorem groupoidCard_eq_of_equivalence (C : Type u₁) [Groupoid.{v₁} C]
    (D : Type u₂) [Groupoid.{v₂} D] (e : C ≌ D) :
    groupoidCard C = groupoidCard D := by
  let φ : Quotient (isIsomorphicSetoid C) ≃ Quotient (isIsomorphicSetoid D) :=
    { toFun := Quotient.map e.functor.obj (fun _ _ ⟨i⟩ => ⟨e.functor.mapIso i⟩)
      invFun := Quotient.map e.inverse.obj (fun _ _ ⟨i⟩ => ⟨e.inverse.mapIso i⟩)
      left_inv := fun c => by
        induction c using Quotient.inductionOn with
        | h x => exact Quotient.sound ⟨(e.unitIso.app x).symm⟩
      right_inv := fun d => by
        induction d using Quotient.inductionOn with
        | h y => exact Quotient.sound ⟨e.counitIso.app y⟩ }
  unfold groupoidCard
  rw [← φ.tsum_eq]
  congr 1
  funext c
  have hφ : φ c = ⟦e.functor.obj c.out⟧ := by
    conv_lhs => rw [← Quotient.out_eq c]
    rfl
  rw [hφ, gc_card_out_eq, ← Nat.card_congr (e.fullyFaithfulFunctor.homEquiv (X := c.out) (Y := c.out))]

/-- The groupoid of finite sets and bijections (one class per size `n`, with `n!` symmetries)
has groupoid cardinality `e = 1 + 1 + 1/2 + 1/6 + ...`. -/
theorem groupoidCard_finite_sets : groupoidCard (Core FintypeCat.{u}) = Real.exp 1 := by
  let φ : Quotient (isIsomorphicSetoid (Core FintypeCat.{u})) → ℕ :=
    Quotient.lift (fun x => Nat.card x.of) (fun a b h => (gc_core_isIsomorphic_iff a b).mp h)
  have hφ : Function.Bijective φ := by
    constructor
    · intro c d hcd
      induction c using Quotient.inductionOn with
      | h x =>
      induction d using Quotient.inductionOn with
      | h y => exact Quotient.sound ((gc_core_isIsomorphic_iff x y).mpr hcd)
    · intro n
      refine ⟨⟦⟨FintypeCat.of (ULift.{u} (Fin n))⟩⟧, ?_⟩
      change Nat.card (ULift.{u} (Fin n)) = n
      simp
  let e := Equiv.ofBijective φ hφ
  have hterm : ∀ c : Quotient (isIsomorphicSetoid (Core FintypeCat.{u})),
      (1 : ℝ) / Nat.card (c.out ⟶ c.out) = (fun n : ℕ => (1 : ℝ) / n.factorial) (e c) := by
    intro c
    have : e c = Nat.card c.out.of := by
      change φ c = _
      conv_lhs => rw [← Quotient.out_eq c]
      rfl
    rw [this, gc_core_card_hom]
  unfold groupoidCard
  rw [tsum_congr hterm]
  refine (e.tsum_eq (fun n : ℕ => (1 : ℝ) / n.factorial)).trans ?_
  have hs := NormedSpace.expSeries_div_hasSum_exp (1 : ℝ)
  simp only [one_pow] at hs
  rw [hs.tsum_eq, Real.exp_eq_exp_ℝ]


-- Z/2 swapping a = 0 and b = 1 and holding c = 2: point a is held by 1 move, point c by 2.
example : (({1, Equiv.swap 0 1} : Finset (Equiv.Perm (Fin 3))).filter (fun g => g 0 = 0)).card = 1 := by
  decide
example : (({1, Equiv.swap 0 1} : Finset (Equiv.Perm (Fin 3))).filter (fun g => g 2 = 2)).card = 2 := by
  decide
-- Its cardinality: 1/1 + 1/2 = 3/2, which is 3 points over a group of order 2.
example : (1 : ℚ) / 1 + 1 / 2 = 3 / 2 := by norm_num
-- The mistakes: over every object 5/2, weighting by |Aut| 3, Burnside's orbit count 2.
example : (1 : ℚ) / 1 + 1 / 1 + 1 / 2 = 5 / 2 := by norm_num
example : (1 : ℚ) + 2 = 3 := by norm_num
example : (3 + 1) / 2 = 2 := by norm_num
-- Graphs on 3 labelled corners: 2^3 = 8 drawings, 3! = 6 relabellings, 1/6 + 1/2 + 1/2 + 1/6 = 8/6 = 4/3.
example : 2 ^ 3 = 8 ∧ Nat.factorial 3 = 6 := by decide
example : (1 : ℚ) / 6 + 1 / 2 + 1 / 2 + 1 / 6 = 8 / 6 ∧ (8 : ℚ) / 6 = 4 / 3 := by norm_num
-- Graphs on 4 corners: 64 drawings over 24 relabellings, summed over the 11 classes, gives 8/3.
example : (1 : ℚ) / 24 + 1 / 4 + 1 / 2 + 1 / 6 + 1 / 6 + 1 / 8 + 1 / 2 + 1 / 2 + 1 / 8 + 1 / 4
    + 1 / 24 = 64 / 24 ∧ (64 : ℚ) / 24 = 8 / 3 := by norm_num
-- Each class size times its symmetry count is the group order (orbit-stabiliser).
example : [1 * 6, 3 * 2, 3 * 2, 1 * 6] = [6, 6, 6, 6] := by decide
example : [1 * 24, 6 * 4, 12 * 2, 4 * 6, 4 * 6, 3 * 8, 12 * 2, 12 * 2, 3 * 8, 6 * 4, 1 * 24]
    = List.replicate 11 24 := by decide
-- Finite sets, sizes 0 to 4: 1 + 1 + 1/2 + 1/6 + 1/24.
example : ((Finset.range 5).sum fun n => (1 : ℚ) / Nat.factorial n) = 65 / 24 := by
  simp [Finset.sum_range_succ, Nat.factorial]; norm_num
-- |GL(3, F2)| = (8 - 1)(8 - 2)(8 - 4) = 168.
example : (2 ^ 3 - 1) * (2 ^ 3 - 2) * (2 ^ 3 - 4) = 168 := by norm_num

#print axioms gc_card_hom_self_eq_of_iso
#print axioms gc_card_out_eq
#print axioms gc_card_eq_sum
#print axioms gc_core_card_hom
#print axioms gc_core_isIsomorphic_iff
#print axioms groupoidCard_actionCategory
#print axioms groupoidCard_eq_of_equivalence
#print axioms groupoidCard_finite_sets
