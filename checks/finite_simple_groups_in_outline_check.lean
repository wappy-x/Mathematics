-- Finite simple groups in outline: PSL(2, q) over a field of q elements has q(q^2 - 1)/gcd(2, q - 1) members and is simple once q is at least 4, by Iwasawa's criterion, which is proved here too.
import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
import Mathlib.GroupTheory.GroupAction.Primitive
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.Tactic.NormNum

open scoped MatrixGroups Pointwise

/-- The centre of SL(2, q) consists of the scalars `c` with `c² = 1`: there are
`gcd(2, q - 1)` of them. -/
theorem card_center_SL_two {F : Type*} [Field F] [Fintype F] :
    Nat.card (Subgroup.center SL(2, F)) = Nat.gcd 2 (Fintype.card F - 1) := by
  rw [Nat.card_congr (Matrix.SpecialLinearGroup.center_equiv_rootsOfUnity' (0 : Fin 2)).toEquiv,
    Fintype.card_fin, rootsOfUnity_eq_ker, IsCyclic.card_powMonoidHom_ker, Nat.card_units,
    Nat.card_eq_fintype_card, Nat.gcd_comm]

/-- SL(2, q) has `q(q² - 1)` members. -/
theorem card_SL_two {F : Type*} [Field F] [Fintype F] :
    Nat.card SL(2, F) = Fintype.card F * (Fintype.card F ^ 2 - 1) := by
  rw [Matrix.card_SL_field]
  simp only [Fin.prod_univ_two, Fin.val_zero, Fin.val_one, pow_zero, pow_one]
  have hq : 2 ≤ Fintype.card F := Fintype.one_lt_card
  have h1 : 0 < Fintype.card F - 1 := by omega
  have : (Fintype.card F ^ 2 - 1) * (Fintype.card F ^ 2 - Fintype.card F)
      = Fintype.card F * (Fintype.card F ^ 2 - 1) * (Fintype.card F - 1) := by
    rw [show Fintype.card F ^ 2 - Fintype.card F = Fintype.card F * (Fintype.card F - 1) by
      rw [Nat.mul_sub, sq, mul_one]]
    ring
  rw [this, Nat.mul_div_cancel _ h1]

/-- Iwasawa's criterion. Let `G` act primitively on `X`, be perfect (its commutators generate
it), and let `A` be an abelian normal subgroup of the stabiliser of a point `x` whose
conjugates `g A g⁻¹` generate `G`. Then every normal subgroup `N` of `G` either moves no
point or is all of `G`. -/
theorem iwasawa_criterion {G X : Type*} [Group G] [MulAction G X]
    [MulAction.IsPreprimitive G X] (hperfect : commutator G = ⊤)
    (x : X) (A : Subgroup G) (hAH : A ≤ MulAction.stabilizer G x)
    (hAnormal : (A.subgroupOf (MulAction.stabilizer G x)).Normal)
    (hAcomm : IsMulCommutative A)
    (hgen : (⨆ g : G, MulAut.conj g • A) = ⊤)
    (N : Subgroup G) [N.Normal] :
    MulAction.fixedPoints N X = Set.univ ∨ N = ⊤ := by
  by_cases hNX : MulAction.fixedPoints N X = Set.univ
  · exact Or.inl hNX
  right
  have hT : MulAction.IsPretransitive N X :=
    MulAction.IsQuasiPreprimitive.isPretransitive_of_normal hNX
  have hsup : N ⊔ A = ⊤ := by
    rw [eq_top_iff, ← hgen, iSup_le_iff]
    intro g
    obtain ⟨n, hn⟩ := MulAction.exists_smul_eq N x (g • x)
    set h : G := (n : G)⁻¹ * g with hh
    have hstab : h ∈ MulAction.stabilizer G x := by
      rw [MulAction.mem_stabilizer_iff, hh, mul_smul, ← hn, Subgroup.smul_def, inv_smul_smul]
    rintro _ ⟨a, ha, rfl⟩
    have hconj : h * a * h⁻¹ ∈ A := by
      have := hAnormal.conj_mem ⟨a, hAH ha⟩ (by simpa [Subgroup.mem_subgroupOf] using ha)
        ⟨h, hstab⟩
      simpa [Subgroup.mem_subgroupOf] using this
    have hg : g = (n : G) * h := by rw [hh, mul_inv_cancel_left]
    have : (MulAut.conj g) a = (n : G) * (h * a * h⁻¹) * (n : G)⁻¹ := by
      rw [MulAut.conj_apply, hg]; group
    change (MulAut.conj g) a ∈ N ⊔ A
    rw [this]
    exact (N ⊔ A).mul_mem ((N ⊔ A).mul_mem (Subgroup.mem_sup_left n.2)
      (Subgroup.mem_sup_right hconj)) ((N ⊔ A).inv_mem (Subgroup.mem_sup_left n.2))
  exact top_le_iff.mp (hperfect ▸ Subgroup.Normal.commutator_le_of_self_sup_commutative_eq_top hsup)

/-- The order of PSL(2, q): over a field with `q` elements, the group of maps
`z ↦ (az + b)/(cz + d)` with `ad - bc = 1`, that is SL(2, q) with `M` and `-M` merged,
has `q(q² - 1)/gcd(2, q - 1)` members. -/
theorem card_psl_two {F : Type*} [Field F] [Fintype F] :
    Nat.card PSL(2, F) =
      Fintype.card F * (Fintype.card F ^ 2 - 1) / Nat.gcd 2 (Fintype.card F - 1) := by
  have h := Subgroup.card_eq_card_quotient_mul_card_subgroup (Subgroup.center SL(2, F))
  rw [card_SL_two, card_center_SL_two] at h
  rw [h, Nat.mul_div_cancel _ (Nat.gcd_pos_of_pos_left _ two_pos)]

/-- PSL(2, q) is simple for every field size `q` of at least 4: over a finite field with at
least 4 elements, the only normal subgroups of PSL(2, q) are the trivial group and the whole
group. -/
theorem psl_two_isSimpleGroup {F : Type*} [Field F] [Fintype F]
    (hq : 4 ≤ Fintype.card F) :
    IsSimpleGroup PSL(2, F) := by
  exact Matrix.ProjectiveSpecialLinearGroup.rank_two_simple (by rwa [Nat.card_eq_fintype_card])

-- The card's worked numbers at q = 7: 336 matrices of determinant 1, 168 shuffles.
example : 7 * (7 ^ 2 - 1) = 336 := by norm_num
example : 7 * (7 ^ 2 - 1) / Nat.gcd 2 (7 - 1) = 168 := by norm_num
-- The stabiliser of infinity: 3 nonzero squares times 7 translations, and 8 points times 21.
example : 3 * 7 = 21 ∧ 8 * 21 = 168 := by norm_num
-- The class sizes of PSL(2, 7) add up to 168.
example : 1 + 21 + 24 + 24 + 42 + 56 = 168 := by norm_num
-- The five smallest nonabelian simple groups: PSL(2, q) at q = 4, 5, 7, 8, 9, 11.
example : 4 * (4 ^ 2 - 1) / Nat.gcd 2 (4 - 1) = 60 := by norm_num
example : 5 * (5 ^ 2 - 1) / Nat.gcd 2 (5 - 1) = 60 := by norm_num
example : 8 * (8 ^ 2 - 1) / Nat.gcd 2 (8 - 1) = 504 := by norm_num
example : 9 * (9 ^ 2 - 1) / Nat.gcd 2 (9 - 1) = 360 := by norm_num
example : 11 * (11 ^ 2 - 1) / Nat.gcd 2 (11 - 1) = 660 := by norm_num
-- The exceptions: PSL(2, 2) has 6 members (S3), PSL(2, 3) has 12 (A4).
example : 2 * (2 ^ 2 - 1) / Nat.gcd 2 (2 - 1) = 6 := by norm_num
example : 3 * (3 ^ 2 - 1) / Nat.gcd 2 (3 - 1) = 12 := by norm_num
-- The mistake of always halving: 252 at q = 8, not 504.
example : 8 * (8 ^ 2 - 1) / 2 = 252 := by norm_num
-- Step 4 at q = 7: s = 3 gives s^2 - 1 = 1 in the field of 7 elements.
example : (3 : ZMod 7) ^ 2 - 1 = 1 := by decide
-- Invertible 3 x 3 matrices over GF(2): (8 - 1)(8 - 2)(8 - 4) = 168, the order of PSL(3, 2).
example : (2 ^ 3 - 1) * (2 ^ 3 - 2) * (2 ^ 3 - 4) = 168 := by norm_num
-- The Suzuki group Sz(8): 64 x 65 x 7 = 29,120, not divisible by 3.
example : 64 * 65 * 7 = 29120 ∧ ¬ (3 ∣ 29120) := by norm_num
-- The Mathieu orders from transitivity.
example : 11 * 10 * 9 * 8 = 7920 := by norm_num
example : 12 * 11 * 10 * 9 * 8 = 95040 := by norm_num
example : 22 * 21 * 20 * 48 = 443520 := by norm_num
example : 23 * 22 * 21 * 20 * 48 = 10200960 := by norm_num
example : 24 * 23 * 22 * 21 * 20 * 48 = 244823040 := by norm_num
-- The Monster's order and its factorisation.
example : 2 ^ 46 * 3 ^ 20 * 5 ^ 9 * 7 ^ 6 * 11 ^ 2 * 13 ^ 3 * 17 * 19 * 23 * 29 * 31 * 41 * 47 * 59 * 71
    = 808017424794512875886459904961710757005754368000000000 := by norm_num
-- 60 = 4 x 3 x 5: three distinct prime factors, as Burnside requires.
example : 60 = 2 ^ 2 * 3 * 5 := by norm_num

#print axioms card_center_SL_two
#print axioms card_SL_two
#print axioms iwasawa_criterion
#print axioms card_psl_two
#print axioms psl_two_isSimpleGroup
