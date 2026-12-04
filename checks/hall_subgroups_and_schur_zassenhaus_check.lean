-- Hall subgroups and Schur-Zassenhaus: a normal subgroup whose size is coprime to its index has a complement, complements are conjugate when N or G/N is solvable, and a finite solvable group has a conjugacy class of subgroups of size |G|_π for every set of primes π.
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.Solvable
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Simproc.Factors

open Pointwise

namespace HSZ

open Subgroup

theorem mem_conj {G : Type*} [Group G] (g x : G) (H : Subgroup G) :
    x ∈ MulAut.conj g • H ↔ g⁻¹ * x * g ∈ H := by
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
  simp [MulAut.smul_def]

theorem conj_mul {G : Type*} [Group G] (g h : G) (H : Subgroup G) :
    MulAut.conj (g * h) • H = MulAut.conj g • (MulAut.conj h • H) := by
  rw [map_mul, mul_smul]

theorem conj_normal {G : Type*} [Group G] (g : G) (N : Subgroup G) [hN : N.Normal] :
    MulAut.conj g • N = N := by
  ext x
  rw [mem_conj]
  constructor
  · intro h
    have := hN.conj_mem _ h g
    simpa [mul_assoc] using this
  · intro h
    have := hN.conj_mem _ h g⁻¹
    simpa [mul_assoc] using this

theorem conj_inf {G : Type*} [Group G] (g : G) (A B : Subgroup G) :
    MulAut.conj g • (A ⊓ B) = MulAut.conj g • A ⊓ MulAut.conj g • B := by
  ext x; simp only [mem_conj, mem_inf]

theorem conj_le {G : Type*} [Group G] (g : G) {A B : Subgroup G} (h : A ≤ B) :
    MulAut.conj g • A ≤ MulAut.conj g • B := by
  intro x; simp only [mem_conj]; exact fun hx => h hx

theorem card_conj {G : Type*} [Group G] (g : G) (H : Subgroup G) :
    Nat.card (MulAut.conj g • H : Subgroup G) = Nat.card H :=
  (Nat.card_congr (Subgroup.equivSMul (MulAut.conj g) H).toEquiv).symm

theorem map_conj {G G' : Type*} [Group G] [Group G'] (f : G →* G') (g : G) (H : Subgroup G) :
    (MulAut.conj g • H).map f = MulAut.conj (f g) • H.map f := by
  ext x
  simp only [mem_map, mem_conj]
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨_, hy, by simp [map_mul, map_inv]⟩
  · rintro ⟨z, hz, hzx⟩
    refine ⟨g * z * g⁻¹, by simpa [mul_assoc] using hz, ?_⟩
    simp [map_mul, map_inv, hzx, mul_assoc]

theorem card_sup_normal {G : Type*} [Group G] [Finite G] (N X : Subgroup G) [N.Normal] :
    Nat.card (N ⊔ X : Subgroup G) * Nat.card (N ⊓ X : Subgroup G) = Nat.card N * Nat.card X := by
  have h1 := relIndex_mul_card N (N ⊔ X)
  have h2 := relIndex_mul_card N X
  rw [relIndex_sup_left, inf_of_le_left le_sup_left] at h1
  rw [← h1, ← h2]; ring

/-- cards in a quotient -/
theorem card_map_mk {G : Type*} [Group G] [Finite G] (B X : Subgroup G) [B.Normal] :
    Nat.card (X.map (QuotientGroup.mk' B)) * Nat.card B = Nat.card (X ⊔ B : Subgroup G) := by
  have hX : X.map (QuotientGroup.mk' B) = (X ⊔ B).map (QuotientGroup.mk' B) := by
    rw [Subgroup.map_sup, QuotientGroup.map_mk'_self, sup_bot_eq]
  rw [hX]
  have h1 := index_map_eq (H := X ⊔ B) (QuotientGroup.mk'_surjective B)
    (by rw [QuotientGroup.ker_mk']; exact le_sup_right)
  have h2 := card_mul_index ((X ⊔ B).map (QuotientGroup.mk' B))
  have h3 := card_mul_index (X ⊔ B)
  have h4 := card_eq_card_quotient_mul_card_subgroup B
  rw [h1] at h2
  have hpos : 0 < (X ⊔ B).index := Nat.pos_of_ne_zero index_ne_zero_of_finite
  have : Nat.card ((X ⊔ B).map (QuotientGroup.mk' B)) * Nat.card B * (X ⊔ B).index =
      Nat.card (X ⊔ B : Subgroup G) * (X ⊔ B).index := by
    rw [h3, h4, ← h2]; ring
  exact Nat.eq_of_mul_eq_mul_right hpos this

/-- pull back an equality of images in a quotient -/
theorem sup_eq_of_map_eq {G : Type*} [Group G] (B X Y : Subgroup G) [B.Normal]
    (h : X.map (QuotientGroup.mk' B) = Y.map (QuotientGroup.mk' B)) : X ⊔ B = Y ⊔ B := by
  have := congrArg (Subgroup.comap (QuotientGroup.mk' B)) h
  rwa [comap_map_eq, comap_map_eq, QuotientGroup.ker_mk'] at this

/-- conjugacy in a quotient lifts -/
theorem conj_sup_of_quot {G : Type*} [Group G] (B X Y : Subgroup G) [B.Normal]
    (q : G ⧸ B) (h : MulAut.conj q • X.map (QuotientGroup.mk' B) = Y.map (QuotientGroup.mk' B)) :
    ∃ g : G, MulAut.conj g • X ⊔ B = Y ⊔ B := by
  obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective B q
  refine ⟨g, sup_eq_of_map_eq B _ _ ?_⟩
  rw [map_conj]; exact h

/-- conjugacy in a subgroup lifts -/
theorem conj_of_sub {G : Type*} [Group G] (L : Subgroup G) (X Y : Subgroup G) (hX : X ≤ L)
    (hY : Y ≤ L) (l : L) (h : MulAut.conj l • X.subgroupOf L = Y.subgroupOf L) :
    MulAut.conj (l : G) • X = Y := by
  have := congrArg (Subgroup.map L.subtype) h
  rwa [map_conj, subgroupOf_map_subtype, subgroupOf_map_subtype, inf_of_le_left hX,
    inf_of_le_left hY] at this

theorem card_subgroupOf {G : Type*} [Group G] (L X : Subgroup G) (hX : X ≤ L) :
    Nat.card (X.subgroupOf L) = Nat.card X :=
  Nat.card_congr (subgroupOfEquivOfLe hX).toEquiv

theorem card_subgroupOf_inf {G : Type*} [Group G] (L X : Subgroup G) :
    Nat.card (X.subgroupOf L) = Nat.card (X ⊓ L : Subgroup G) := by
  rw [← subgroupOf_map_subtype, card_map_of_injective L.subtype_injective]

#print axioms mem_conj
#print axioms conj_mul
#print axioms conj_normal
#print axioms conj_inf
#print axioms conj_le
#print axioms card_conj
#print axioms map_conj
#print axioms card_sup_normal
#print axioms card_map_mk
#print axioms sup_eq_of_map_eq
#print axioms conj_sup_of_quot
#print axioms conj_of_sub
#print axioms card_subgroupOf
#print axioms card_subgroupOf_inf

end HSZ

namespace HSZ
open Subgroup

theorem compl_of_card {G : Type*} [Group G] [Finite G] (N H : Subgroup G)
    (hN : Nat.Coprime (Nat.card N) N.index) (hH : Nat.card H = N.index) : IsComplement' N H :=
  isComplement'_of_coprime (by rw [hH, card_mul_index]) (by rwa [hH])

theorem abelian_case {G : Type*} [Group G] [Finite G] (N : Subgroup G) [N.Normal]
    (hcomm : ⁅N, N⁆ = ⊥) (hN : Nat.Coprime (Nat.card N) N.index) (H K : Subgroup G)
    (hH : Nat.card H = N.index) (hK : Nat.card K = N.index) :
    ∃ g : G, MulAut.conj g • H = K := by
  have hc : N ≤ centralizer N := commutator_eq_bot_iff_le_centralizer.mp hcomm
  have : IsMulCommutative N :=
    ⟨⟨fun a b => Subtype.ext ((mem_centralizer_iff.mp (hc a.2)) b b.2).symm⟩⟩
  have key : ∀ X : Subgroup G, ∀ hX : Nat.card X = N.index, ∀ a : N.QuotientDiff,
      a = Quotient.mk'' (⟨(X : Set G), (compl_of_card N X hN hX).symm⟩ : N.LeftTransversal) →
      MulAction.stabilizer G a = X := by
    intro X hX a ha
    symm
    apply eq_of_le_of_card_ge
    · intro x hx
      rw [MulAction.mem_stabilizer_iff, ha]
      show Quotient.mk'' _ = _
      congr 1
      apply Subtype.ext
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩; exact X.mul_mem hz (X.inv_mem hx)
      · intro hy; exact ⟨y * x, X.mul_mem hy hx, by simp⟩
    · rw [hX]; exact ((isComplement'_stabilizer_of_coprime (α := a) hN).symm.index_eq_card).ge
  obtain ⟨a, ha⟩ : ∃ a : N.QuotientDiff,
      a = Quotient.mk'' (⟨(H : Set G), (compl_of_card N H hN hH).symm⟩ : N.LeftTransversal) :=
    ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : N.QuotientDiff,
      b = Quotient.mk'' (⟨(K : Set G), (compl_of_card N K hN hK).symm⟩ : N.LeftTransversal) :=
    ⟨_, rfl⟩
  obtain ⟨n, hn⟩ := exists_smul_eq hN a b
  refine ⟨n, ?_⟩
  have h1 := MulAction.stabilizer_smul_eq_stabilizer_map_conj (n : G) a
  rw [← Subgroup.smul_def, hn, key K hK b hb, key H hH a ha] at h1
  rw [h1]
  ext x
  rw [mem_conj, mem_map]
  constructor
  · intro hx; exact ⟨_, hx, by simp [mul_assoc]⟩
  · rintro ⟨y, hy, rfl⟩; simpa [mul_assoc] using hy
#print axioms compl_of_card
#print axioms abelian_case

end HSZ

namespace HSZ
open Subgroup

theorem commutator_lt_of_solvable {G : Type*} [Group G] (N : Subgroup G) [Group.IsSolvable N]
    (h : N ≠ ⊥) : ⁅N, N⁆ < N := by
  rw [← nontrivial_iff_ne_bot] at h
  rw [← N.range_subtype, MonoidHom.range_eq_map, ← map_commutator, map_subtype_lt_map_subtype]
  exact Group.IsSolvable.commutator_lt_top_of_nontrivial N

/-- a normal subgroup N meeting X trivially: |N ⊔ X| = |N| |X| -/
theorem card_sup_of_coprime {G : Type*} [Group G] [Finite G] (N X : Subgroup G) [N.Normal]
    (h : Nat.Coprime (Nat.card N) (Nat.card X)) :
    Nat.card (N ⊔ X : Subgroup G) = Nat.card N * Nat.card X := by
  have := card_sup_normal N X
  rwa [disjoint_iff.mp (disjoint_of_coprime_natCard h), card_bot, mul_one] at this

universe u

theorem solvN_aux (n : ℕ) : ∀ {G : Type u} [Group G] [Finite G], Nat.card G = n →
    ∀ (N : Subgroup G) [N.Normal], Group.IsSolvable N → Nat.Coprime (Nat.card N) N.index →
    ∀ H K : Subgroup G, Nat.card H = N.index → Nat.card K = N.index →
    ∃ g : G, MulAut.conj g • H = K := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro G _ _ hG N _ hsol hN H K hH hK
  by_cases hA : ⁅N, N⁆ = ⊥
  · exact abelian_case N hA hN H K hH hK
  set A := ⁅N, N⁆ with hAdef
  have hN0 : N ≠ ⊥ := by rintro rfl; exact hA (commutator_bot_left ⊥)
  have hAN : A < N := commutator_lt_of_solvable N hN0
  have hcardA : 1 < Nat.card A := A.one_lt_card_iff_ne_bot.mpr hA
  have hAdvd : Nat.card A ∣ Nat.card N := card_dvd_of_le hAN.le
  have hAN' : Nat.card A < Nat.card N := card_lt_of_lt hAN
  have hcopA : Nat.Coprime (Nat.card A) N.index := hN.coprime_dvd_left hAdvd
  have hsupH : ∀ X : Subgroup G, Nat.card X = N.index → Nat.card (X ⊔ A : Subgroup G) =
      Nat.card A * Nat.card X := by
    intro X hX
    rw [sup_comm]; exact card_sup_of_coprime A X (by rwa [hX])
  -- the quotient G / A
  have hQ : Nat.card (G ⧸ A) < n := by
    have := card_eq_card_quotient_mul_card_subgroup A
    rw [← hG, this]
    exact lt_mul_of_one_lt_right Nat.card_pos hcardA
  have hN'' : Nat.card (N.map (QuotientGroup.mk' A)) * Nat.card A = Nat.card N := by
    rw [card_map_mk, sup_of_le_left hAN.le]
  have hidx : (N.map (QuotientGroup.mk' A)).index = N.index :=
    N.index_map_eq (QuotientGroup.mk'_surjective A) (by rw [QuotientGroup.ker_mk']; exact hAN.le)
  have hX'' : ∀ X : Subgroup G, Nat.card X = N.index →
      Nat.card (X.map (QuotientGroup.mk' A)) = (N.map (QuotientGroup.mk' A)).index := by
    intro X hX
    have h1 := card_map_mk A X
    rw [hsupH X hX, mul_comm] at h1
    rw [hidx, ← hX]
    exact Nat.eq_of_mul_eq_mul_left (by omega) h1
  have : (N.map (QuotientGroup.mk' A)).Normal := Normal.map inferInstance _
    (QuotientGroup.mk'_surjective A)
  have : Group.IsSolvable (N.map (QuotientGroup.mk' A)) :=
    Group.isSolvable_of_surjective ((QuotientGroup.mk' A).subgroupMap_surjective N)
  obtain ⟨q, hq⟩ := ih _ hQ rfl (N.map (QuotientGroup.mk' A)) this
    (by rw [hidx]; exact hN.coprime_dvd_left ⟨Nat.card A, hN''.symm⟩)
    (H.map (QuotientGroup.mk' A)) (K.map (QuotientGroup.mk' A)) (hX'' H hH) (hX'' K hK)
  obtain ⟨g, hg⟩ := conj_sup_of_quot A H K q hq
  -- the subgroup L = K ⊔ A
  set L := K ⊔ A with hL
  have hH1 : MulAut.conj g • H ≤ L := hg ▸ le_sup_left
  have hAL : A ≤ L := le_sup_right
  have hcardL : Nat.card L = Nat.card A * Nat.card K := hsupH K hK
  have hLn : Nat.card L < n := by
    rw [hcardL, ← hG, ← card_mul_index N, ← hK]
    exact Nat.mul_lt_mul_of_pos_right hAN' Nat.card_pos
  have hA' : Nat.card (A.subgroupOf L) = Nat.card A := card_subgroupOf L A hAL
  have hidxA' : (A.subgroupOf L).index = Nat.card K := by
    have h1 := card_mul_index (A.subgroupOf L)
    rw [hA', hcardL] at h1
    exact Nat.eq_of_mul_eq_mul_left (by omega) h1
  have : Group.IsSolvable A := Group.isSolvable_of_isSolvable_injective
    (Subgroup.inclusion_injective hAN.le)
  have : Group.IsSolvable (A.subgroupOf L) := Group.isSolvable_of_isSolvable_injective
    (f := (subgroupOfEquivOfLe hAL).toMonoidHom) (subgroupOfEquivOfLe hAL).injective
  obtain ⟨l, hl⟩ := ih _ hLn rfl (A.subgroupOf L) this
    (by rw [hA', hidxA', hK]; exact hcopA)
    ((MulAut.conj g • H).subgroupOf L) (K.subgroupOf L)
    (by rw [card_subgroupOf L _ hH1, card_conj, hidxA', hH, hK])
    (by rw [card_subgroupOf L _ le_sup_left, hidxA'])
  refine ⟨l * g, ?_⟩
  rw [conj_mul]
  exact conj_of_sub L _ K hH1 le_sup_left l hl

#print axioms commutator_lt_of_solvable
#print axioms card_sup_of_coprime
#print axioms solvN_aux

end HSZ

namespace HSZ
open Subgroup

theorem exists_normal_pgroup {G : Type*} [Group G] [Finite G] [hs : Group.IsSolvable G]
    (hG : 1 < Nat.card G) :
    ∃ p : ℕ, p.Prime ∧ ∃ P : Subgroup G, P.Normal ∧ P ≠ ⊥ ∧ IsPGroup p P := by
  classical
  have hex : ∃ n, Subgroup.derivedSeries G n = ⊥ := hs.solvable
  have hn0 : Nat.find hex ≠ 0 := by
    intro h
    have := Nat.find_spec hex
    rw [h, Subgroup.derivedSeries_zero] at this
    have h2 := card_top (G := G)
    rw [this, card_bot] at h2
    omega
  set A := Subgroup.derivedSeries G (Nat.find hex - 1) with hAdef
  have hA : A ≠ ⊥ := Nat.find_min hex (by omega)
  have hcomm : ⁅A, A⁆ = ⊥ := by
    rw [hAdef, ← Subgroup.derivedSeries_succ, Nat.sub_add_cancel (Nat.pos_of_ne_zero hn0)]
    exact Nat.find_spec hex
  have hAn : A.Normal := Subgroup.derivedSeries_normal G _
  have hc : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a := fun a ha b hb =>
    (mem_centralizer_iff.mp (commutator_eq_bot_iff_le_centralizer.mp hcomm ha) b hb).symm
  obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd (n := Nat.card A)
    (fun h => hA (card_eq_one.mp h))
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := A) p hpd
  let P : Subgroup G :=
    { carrier := {g | g ∈ A ∧ g ^ p = 1}
      mul_mem' := fun {a b} ha hb => ⟨A.mul_mem ha.1 hb.1, by
        rw [(Commute.mul_pow (hc a ha.1 b hb.1)), ha.2, hb.2, one_mul]⟩
      one_mem' := ⟨A.one_mem, one_pow p⟩
      inv_mem' := fun {a} ha => ⟨A.inv_mem ha.1, by rw [inv_pow, ha.2, inv_one]⟩ }
  refine ⟨p, hp, P, ⟨fun a ha g => ⟨hAn.conj_mem a ha.1 g, by rw [conj_pow, ha.2]; group⟩⟩,
    ?_, ?_⟩
  · intro h
    have hxP : (x : G) ∈ P := ⟨x.2, by
      rw [← Subgroup.coe_pow, ← hx, pow_orderOf_eq_one, Subgroup.coe_one]⟩
    rw [h, mem_bot] at hxP
    have : x = 1 := Subtype.ext hxP
    rw [this, orderOf_one] at hx
    exact hp.one_lt.ne hx
  · intro g
    exact ⟨1, Subtype.ext (by simpa using g.2.2)⟩

#print axioms exists_normal_pgroup

end HSZ

namespace HSZ
open Subgroup

theorem conj_sup {G : Type*} [Group G] (g : G) (A B : Subgroup G) :
    MulAut.conj g • (A ⊔ B) = MulAut.conj g • A ⊔ MulAut.conj g • B := by
  simp only [Subgroup.pointwise_smul_def]
  exact Subgroup.map_sup _ _ _

theorem conj_eq_self {G : Type*} [Group G] (H A : Subgroup G)
    (hA : ∀ h ∈ H, ∀ a ∈ A, h * a * h⁻¹ ∈ A) (h : G) (hh : h ∈ H) : MulAut.conj h • A = A := by
  ext x
  rw [mem_conj]
  constructor
  · intro hx; simpa [mul_assoc] using hA h hh _ hx
  · intro hx; simpa using hA h⁻¹ (H.inv_mem hh) x hx

theorem le_normalizer_of_forall {G : Type*} [Group G] (X B : Subgroup G)
    (h : ∀ x ∈ X, MulAut.conj x • B = B) : X ≤ normalizer (B : Set G) := by
  intro x hx
  rw [mem_normalizer_iff]
  intro y
  conv_rhs => rw [← h x hx, mem_conj]
  simp [mul_assoc]

theorem le_normalizer_inf {G : Type*} [Group G] (X M : Subgroup G) [M.Normal] :
    X ≤ normalizer ((X ⊓ M : Subgroup G) : Set G) := by
  apply le_normalizer_of_forall
  intro x hx
  rw [conj_inf, conj_normal x M, conj_eq_self X X (fun h hh a ha => X.mul_mem (X.mul_mem hh ha)
    (X.inv_mem hh)) x hx]

#print axioms conj_sup
#print axioms conj_eq_self
#print axioms le_normalizer_of_forall
#print axioms le_normalizer_inf

end HSZ

namespace HSZ
open Subgroup

universe u

theorem solvable_conj {G : Type*} [Group G] (g : G) (H : Subgroup G) [Group.IsSolvable H] :
    Group.IsSolvable (MulAut.conj g • H : Subgroup G) :=
  Group.isSolvable_of_isSolvable_injective
    (f := (Subgroup.equivSMul (MulAut.conj g) H).symm.toMonoidHom)
    (Subgroup.equivSMul (MulAut.conj g) H).symm.injective

/-- the reduction step: complements agreeing on a nontrivial B normal in both -/
theorem solvH_step (n : ℕ) (ih : ∀ m < n, ∀ {G : Type u} [Group G] [Finite G], Nat.card G = m →
    ∀ (N : Subgroup G) [N.Normal], Nat.Coprime (Nat.card N) N.index →
    ∀ H K : Subgroup G, Nat.card H = N.index → Nat.card K = N.index → Group.IsSolvable H →
    ∃ g : G, MulAut.conj g • H = K)
    {G : Type u} [Group G] [Finite G] (hG : Nat.card G = n) (N : Subgroup G) [N.Normal]
    (hN : Nat.Coprime (Nat.card N) N.index) (H K B : Subgroup G) (hH : Nat.card H = N.index)
    (hK : Nat.card K = N.index) [Group.IsSolvable H] (hB : B ≠ ⊥) (hBH : B ≤ H) (hBK : B ≤ K)
    (hHL : H ≤ normalizer (B : Set G)) (hKL : K ≤ normalizer (B : Set G)) :
    ∃ g : G, MulAut.conj g • H = K := by
  have hcB : 1 < Nat.card B := B.one_lt_card_iff_ne_bot.mpr hB
  have hBdvd : Nat.card B ∣ N.index := hH ▸ card_dvd_of_le hBH
  have hNB : Nat.Coprime (Nat.card N) (Nat.card B) := hN.coprime_dvd_right hBdvd
  have hpos : 0 < N.index := Nat.pos_of_ne_zero index_ne_zero_of_finite
  have hNpos : 0 < Nat.card N := Nat.card_pos
  have hGN := card_mul_index N
  by_cases hL : normalizer (B : Set G) = ⊤
  · have : B.Normal := normalizer_eq_top_iff.mp hL
    have hQ : Nat.card (G ⧸ B) < n := by
      have := card_eq_card_quotient_mul_card_subgroup B
      rw [← hG, this]
      exact lt_mul_of_one_lt_right Nat.card_pos hcB
    have hQc := card_eq_card_quotient_mul_card_subgroup B
    have hN'' : Nat.card (N.map (QuotientGroup.mk' B)) = Nat.card N := by
      have h1 := card_map_mk B N
      rw [card_sup_of_coprime N B hNB] at h1
      exact Nat.eq_of_mul_eq_mul_right (by omega) h1
    have hidx : (N.map (QuotientGroup.mk' B)).index * Nat.card B = N.index := by
      have h1 := card_mul_index (N.map (QuotientGroup.mk' B))
      rw [hN''] at h1
      apply Nat.eq_of_mul_eq_mul_left hNpos
      rw [hGN, hQc, ← h1]; ring
    have hX : ∀ X : Subgroup G, B ≤ X → Nat.card X = N.index →
        Nat.card (X.map (QuotientGroup.mk' B)) = (N.map (QuotientGroup.mk' B)).index := by
      intro X hBX hXc
      have h1 := card_map_mk B X
      rw [sup_of_le_left hBX, hXc, ← hidx] at h1
      exact Nat.eq_of_mul_eq_mul_right (by omega) h1
    have : (N.map (QuotientGroup.mk' B)).Normal := Normal.map inferInstance _
      (QuotientGroup.mk'_surjective B)
    have : Group.IsSolvable (H.map (QuotientGroup.mk' B)) :=
      Group.isSolvable_of_surjective ((QuotientGroup.mk' B).subgroupMap_surjective H)
    obtain ⟨q, hq⟩ := ih _ hQ rfl (N.map (QuotientGroup.mk' B))
      (by rw [hN'']; exact hN.coprime_dvd_right ⟨Nat.card B, hidx.symm⟩)
      (H.map (QuotientGroup.mk' B)) (K.map (QuotientGroup.mk' B)) (hX H hBH hH) (hX K hBK hK)
      this
    obtain ⟨g, hg⟩ := conj_sup_of_quot B H K q hq
    rw [sup_of_le_left hBK] at hg
    refine ⟨g, (eq_of_le_of_card_ge (hg ▸ le_sup_left) ?_)⟩
    rw [card_conj, hH, hK]
  · have hLn : Nat.card (normalizer (B : Set G)) < n := by
      rw [← hG, ← card_top (G := G)]
      exact card_lt_of_lt (lt_top_iff_ne_top.mpr hL)
    set L := normalizer (B : Set G) with hLdef
    have hNL := card_sup_normal N L
    have htop : N ⊔ L = ⊤ := eq_top_iff.mpr
      ((compl_of_card N H hN hH).sup_eq_top ▸ sup_le_sup_left hHL N)
    rw [htop, card_top, ← hGN] at hNL
    have hNLpos : 0 < Nat.card (N ⊓ L : Subgroup G) := Nat.card_pos
    have hidx' : (N.subgroupOf L).index = N.index := by
      have h1 := card_mul_index (N.subgroupOf L)
      rw [card_subgroupOf_inf] at h1
      apply Nat.eq_of_mul_eq_mul_left hNLpos
      apply Nat.eq_of_mul_eq_mul_left hNpos
      rw [h1, ← hNL]; ring
    have : Group.IsSolvable (H.subgroupOf L) := Group.isSolvable_of_isSolvable_injective
      (f := (subgroupOfEquivOfLe hHL).toMonoidHom) (subgroupOfEquivOfLe hHL).injective
    obtain ⟨l, hl⟩ := ih _ hLn rfl (N.subgroupOf L)
      (by rw [hidx', card_subgroupOf_inf]; exact hN.coprime_dvd_left (card_dvd_of_le inf_le_left))
      (H.subgroupOf L) (K.subgroupOf L) (by rw [card_subgroupOf L H hHL, hidx', hH])
      (by rw [card_subgroupOf L K hKL, hidx', hK]) this
    exact ⟨l, conj_of_sub L H K hHL hKL l hl⟩

#print axioms solvable_conj
#print axioms solvH_step

end HSZ

namespace HSZ
open Subgroup

universe u

/-- if card X = N.index then |X ⊓ M| = |M| / |N| for N ≤ M normal -/
theorem card_inf_normal {G : Type*} [Group G] [Finite G] (N M X : Subgroup G) [M.Normal]
    (hNM : N ≤ M) (hN : Nat.Coprime (Nat.card N) N.index) (hX : Nat.card X = N.index) :
    Nat.card N * Nat.card (X ⊓ M : Subgroup G) = Nat.card M := by
  have h1 := card_sup_normal M X
  have htop : M ⊔ X = ⊤ := eq_top_iff.mpr
    ((compl_of_card N X hN hX).sup_eq_top ▸ sup_le_sup_right hNM X)
  rw [htop, card_top, ← card_mul_index N, ← hX, inf_comm] at h1
  have hXpos : 0 < Nat.card X := Nat.card_pos
  apply Nat.eq_of_mul_eq_mul_right hXpos
  rw [← h1]; ring

theorem solvH_aux (n : ℕ) : ∀ {G : Type u} [Group G] [Finite G], Nat.card G = n →
    ∀ (N : Subgroup G) [N.Normal], Nat.Coprime (Nat.card N) N.index →
    ∀ H K : Subgroup G, Nat.card H = N.index → Nat.card K = N.index → Group.IsSolvable H →
    ∃ g : G, MulAut.conj g • H = K := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro G _ _ hG N _ hN H K hH hK hsol
  by_cases h1 : Nat.card H = 1
  · have hH1 : H = ⊥ := card_eq_one.mp h1
    have hK1 : K = ⊥ := card_eq_one.mp (hK.trans (hH.symm.trans h1))
    exact ⟨1, by rw [hH1, hK1, map_one, one_smul]⟩
  have h1' : 1 < Nat.card H := by
    have : 0 < Nat.card H := Nat.card_pos
    omega
  obtain ⟨p, hp, P₀, hP₀n, hP₀b, hP₀p⟩ := exists_normal_pgroup (G := H) h1'
  have : Fact p.Prime := ⟨hp⟩
  set A := P₀.map H.subtype with hAdef
  have hAH : A ≤ H := map_subtype_le P₀
  have hAb : A ≠ ⊥ := by
    rw [hAdef, Ne, map_eq_bot_iff_of_injective _ H.subtype_injective]; exact hP₀b
  have hAp : IsPGroup p A := hP₀p.map H.subtype
  have hAnorm : ∀ h ∈ H, ∀ a ∈ A, h * a * h⁻¹ ∈ A := by
    rintro h hh _ ⟨a, ha, rfl⟩
    exact ⟨⟨h, hh⟩ * a * ⟨h, hh⟩⁻¹, hP₀n.conj_mem a ha ⟨h, hh⟩, rfl⟩
  have hAdvd : Nat.card A ∣ N.index := hH ▸ card_dvd_of_le hAH
  have hNA : Nat.Coprime (Nat.card N) (Nat.card A) := hN.coprime_dvd_right hAdvd
  set M := N ⊔ A with hMdef
  have hMn : M.Normal := by
    rw [← normalizer_eq_top_iff, eq_top_iff, ← (compl_of_card N H hN hH).sup_eq_top]
    apply sup_le (le_sup_left.trans le_normalizer)
    apply le_normalizer_of_forall
    intro h hh
    rw [conj_sup, conj_normal, conj_eq_self H A hAnorm h hh]
  have hcardM : Nat.card M = Nat.card N * Nat.card A := card_sup_of_coprime N A hNA
  have hXM : ∀ X : Subgroup G, Nat.card X = N.index →
      Nat.card (X ⊓ M : Subgroup G) = Nat.card A := by
    intro X hX
    have := card_inf_normal N M X le_sup_left hN hX
    rw [hcardM] at this
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos this
  have hHM : H ⊓ M = A := (eq_of_le_of_card_ge (le_inf hAH le_sup_right)
    (hXM H hH).le).symm
  set B := K ⊓ M with hBdef
  have hBc : Nat.card B = Nat.card A := hXM K hK
  -- p-subgroups of M have order dividing |A|
  have hpM : ∀ X : Subgroup G, X ≤ M → IsPGroup p X → Nat.card X ≤ Nat.card A := by
    intro X hXM hXp
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hXp
    have hd : Nat.card X ∣ Nat.card N * Nat.card A := hcardM ▸ card_dvd_of_le hXM
    have hcop : Nat.Coprime (Nat.card X) (Nat.card N) := by
      rw [hk]
      apply Nat.Coprime.pow_left
      rw [Nat.Prime.coprime_iff_not_dvd hp]
      intro hpN
      obtain ⟨j, hj⟩ := IsPGroup.iff_card.mp hAp
      have hj0 : j ≠ 0 := by
        rintro rfl
        rw [pow_zero] at hj
        exact hAb (card_eq_one.mp hj)
      have hpA : p ∣ Nat.card A := hj ▸ dvd_pow_self p hj0
      exact Nat.not_coprime_of_dvd_of_dvd hp.one_lt hpN hpA hNA
    exact Nat.le_of_dvd Nat.card_pos (hcop.dvd_of_dvd_mul_left hd)
  have hBp : IsPGroup p B := by
    obtain ⟨j, hj⟩ := IsPGroup.iff_card.mp hAp
    exact IsPGroup.of_card (hBc.trans hj)
  obtain ⟨P, hP⟩ := hAp.exists_le_sylow
  obtain ⟨Q, hQ⟩ := hBp.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G P Q
  have hgP : MulAut.conj g • (P : Subgroup G) = Q := by rw [← hg]; rfl
  have hQM : IsPGroup p ((Q : Subgroup G) ⊓ M : Subgroup G) := Q.isPGroup.to_inf_left
  have hle := hpM _ inf_le_right hQM
  have h1 : MulAut.conj g • A = (Q : Subgroup G) ⊓ M := by
    apply eq_of_le_of_card_ge
    · rw [← hgP, ← conj_normal g M, ← conj_inf]
      exact conj_le g (le_inf hP le_sup_right)
    · rwa [card_conj]
  have h2 : B = (Q : Subgroup G) ⊓ M := eq_of_le_of_card_ge (le_inf hQ inf_le_right) (hBc ▸ hle)
  have hH1 : MulAut.conj g • H ⊓ M = B := by
    rw [← conj_normal g M, ← conj_inf, hHM, h1, h2]
  have := solvable_conj g H
  obtain ⟨g', hg'⟩ := solvH_step n ih hG N hN (MulAut.conj g • H) K B (by rw [card_conj, hH]) hK
    (B.one_lt_card_iff_ne_bot.mp (hBc ▸ A.one_lt_card_iff_ne_bot.mpr hAb))
    (hH1 ▸ inf_le_left) inf_le_left
    (hH1 ▸ le_normalizer_inf _ M) (le_normalizer_inf K M)
  exact ⟨g' * g, by rw [conj_mul, hg']⟩

#print axioms card_inf_normal
#print axioms solvH_aux

end HSZ

namespace HSZ

theorem fz (n p k m : ℕ) (hp : p.Prime) (hn : n = p ^ k * m) (hm : ¬ p ∣ m) :
    n.factorization p = k := by
  subst hn
  have hm0 : m ≠ 0 := by rintro rfl; exact hm (dvd_zero p)
  rw [Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) hm0, Finsupp.add_apply,
    hp.factorization_pow, Finsupp.single_eq_same, Nat.factorization_eq_zero_of_not_dvd hm, add_zero]

open scoped Classical in
theorem hp_eq_prod (π : Set ℕ) (n : ℕ) :
    ∏ p ∈ n.primeFactors with p ∈ π, p ^ n.factorization p =
      n.factorization.prod (fun p k => if p ∈ π then p ^ k else 1) := by
  rw [Finset.prod_filter, Finsupp.prod, Nat.support_factorization]

open scoped Classical in
theorem hp_mul (π : Set ℕ) {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) :
    ∏ p ∈ (a * b).primeFactors with p ∈ π, p ^ (a * b).factorization p =
      (∏ p ∈ a.primeFactors with p ∈ π, p ^ a.factorization p) *
      (∏ p ∈ b.primeFactors with p ∈ π, p ^ b.factorization p) := by
  rw [hp_eq_prod, hp_eq_prod, hp_eq_prod, Nat.factorization_mul ha hb]
  apply Finsupp.prod_add_index'
  · intro p; split_ifs <;> simp
  · intro p k1 k2; split_ifs <;> simp [pow_add]

open scoped Classical in
theorem hp_prime_pow (π : Set ℕ) {p : ℕ} (hp : p.Prime) (k : ℕ) :
    ∏ q ∈ (p ^ k).primeFactors with q ∈ π, q ^ (p ^ k).factorization q =
      if p ∈ π then p ^ k else 1 := by
  rw [hp_eq_prod, hp.factorization_pow, Finsupp.prod_single_index]
  split_ifs <;> simp

open scoped Classical in
theorem hp_one (π : Set ℕ) :
    ∏ q ∈ (1 : ℕ).primeFactors with q ∈ π, q ^ (1 : ℕ).factorization q = 1 := by
  simp

open scoped Classical in
/-- the π-part times the π'-part is n -/
theorem hp_mul_compl (π : Set ℕ) {n : ℕ} (hn : n ≠ 0) :
    (∏ p ∈ n.primeFactors with p ∈ π, p ^ n.factorization p) *
      (∏ p ∈ n.primeFactors with p ∉ π, p ^ n.factorization p) = n := by
  rw [Finset.prod_filter_mul_prod_filter_not]
  exact (Nat.prod_primeFactors_pow_factorization hn).symm

open scoped Classical in
theorem coprime_hp_compl (π : Set ℕ) {p : ℕ} (hp : p.Prime) (hpi : p ∈ π) (n : ℕ) :
    Nat.Coprime p (∏ q ∈ n.primeFactors with q ∉ π, q ^ n.factorization q) := by
  apply Nat.Coprime.prod_right
  intro q hq
  rw [Finset.mem_filter] at hq
  apply Nat.Coprime.pow_right
  rw [Nat.coprime_primes hp (Nat.prime_of_mem_primeFactors hq.1)]
  rintro rfl; exact hq.2 hpi

open scoped Classical in
theorem coprime_hp (π : Set ℕ) {p : ℕ} (hp : p.Prime) (hpi : p ∉ π) (n : ℕ) :
    Nat.Coprime p (∏ q ∈ n.primeFactors with q ∈ π, q ^ n.factorization q) := by
  apply Nat.Coprime.prod_right
  intro q hq
  rw [Finset.mem_filter] at hq
  apply Nat.Coprime.pow_right
  rw [Nat.coprime_primes hp (Nat.prime_of_mem_primeFactors hq.1)]
  rintro rfl; exact hpi hq.2

#print axioms fz
#print axioms hp_eq_prod
#print axioms hp_mul
#print axioms hp_prime_pow
#print axioms hp_one
#print axioms hp_mul_compl
#print axioms coprime_hp_compl
#print axioms coprime_hp

end HSZ

namespace HSZ
open Subgroup

universe u

open scoped Classical in
/-- the π-part of n -/
noncomputable def hallPart (π : Set ℕ) (n : ℕ) : ℕ :=
  ∏ p ∈ n.primeFactors with p ∈ π, p ^ n.factorization p

open scoped Classical in
theorem hall_aux (π : Set ℕ) (n : ℕ) : ∀ {G : Type u} [Group G] [Finite G] [Group.IsSolvable G],
    Nat.card G = n → (∃ H : Subgroup G, Nat.card H = hallPart π n) ∧
    ∀ H K : Subgroup G, Nat.card H = hallPart π n → Nat.card K = hallPart π n →
      ∃ g : G, MulAut.conj g • H = K := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro G _ _ _ hG
  by_cases h1 : Nat.card G = 1
  · have hn : hallPart π n = 1 := by rw [← hG, h1]; exact hp_one π
    rw [hn]
    refine ⟨⟨⊥, card_bot⟩, fun H K hH hK => ⟨1, ?_⟩⟩
    rw [card_eq_one.mp hH, card_eq_one.mp hK, map_one, one_smul]
  have hG1 : 1 < Nat.card G := by
    have : 0 < Nat.card G := Nat.card_pos
    omega
  obtain ⟨p, hp, P, hPn, hPb, hPp⟩ := exists_normal_pgroup hG1
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hPp
  have hk0 : k ≠ 0 := by
    rintro rfl
    exact hPb (card_eq_one.mp (by rw [hk, pow_zero]))
  have hpk : 1 < p ^ k := Nat.one_lt_pow hk0 hp.one_lt
  have hQc := card_eq_card_quotient_mul_card_subgroup P
  have hQpos : 0 < Nat.card (G ⧸ P) := Nat.card_pos
  have hQlt : Nat.card (G ⧸ P) < n := by
    rw [← hG, hQc, hk]
    exact lt_mul_of_one_lt_right hQpos hpk
  have ihQ := ih _ hQlt (G := G ⧸ P) rfl
  have hsplit : hallPart π n = hallPart π (Nat.card (G ⧸ P)) * (if p ∈ π then p ^ k else 1) := by
    rw [← hG, hQc, hk]
    unfold hallPart
    rw [hp_mul π hQpos.ne' (pow_ne_zero _ hp.ne_zero), hp_prime_pow π hp]
  have hcompl : hallPart π n * ∏ q ∈ n.primeFactors with q ∉ π, q ^ n.factorization q = n := by
    unfold hallPart
    exact hp_mul_compl π (n := n) (by rw [← hG]; exact Nat.card_pos.ne')
  have hmapge : ∀ X : Subgroup G, P ≤ X →
      Nat.card (X.map (QuotientGroup.mk' P)) * p ^ k = Nat.card X := by
    intro X hX
    rw [← hk, card_map_mk, sup_of_le_left hX]
  constructor
  · -- existence
    obtain ⟨Hq, hHq⟩ := ihQ.1
    set H := Hq.comap (QuotientGroup.mk' P) with hHdef
    have hPH : P ≤ H := by
      intro x hx
      rw [hHdef, mem_comap, QuotientGroup.mk'_apply, (QuotientGroup.eq_one_iff x).mpr hx]
      exact Hq.one_mem
    have hmap : H.map (QuotientGroup.mk' P) = Hq :=
      map_comap_eq_self_of_surjective (QuotientGroup.mk'_surjective P) Hq
    have hcardH := hmapge H hPH
    rw [hmap, hHq] at hcardH
    by_cases hpi : p ∈ π
    · refine ⟨H, ?_⟩
      rw [hsplit, ← hcardH]; simp only [hpi, ↓reduceIte]
    · simp only [hpi, ↓reduceIte, mul_one] at hsplit
      rw [← hsplit] at hcardH
      have hP' : Nat.card (P.subgroupOf H) = p ^ k := by rw [card_subgroupOf H P hPH, hk]
      have hidx : (P.subgroupOf H).index = hallPart π n := by
        have h2 := card_mul_index (P.subgroupOf H)
        rw [hP', ← hcardH, mul_comm] at h2
        exact Nat.eq_of_mul_eq_mul_right (by omega) h2
      have hcop : Nat.Coprime (Nat.card (P.subgroupOf H)) (P.subgroupOf H).index := by
        rw [hP', hidx]
        exact (coprime_hp π hp hpi n).pow_left k
      obtain ⟨C, hC⟩ := exists_right_complement'_of_coprime hcop
      refine ⟨C.map H.subtype, ?_⟩
      rw [card_map_of_injective H.subtype_injective, ← hC.symm.index_eq_card, hidx]
  · -- conjugacy
    intro H K hH hK
    by_cases hpi : p ∈ π
    · simp only [hpi, ↓reduceIte] at hsplit
      have hcop : Nat.Coprime (p ^ k) (∏ q ∈ n.primeFactors with q ∉ π, q ^ n.factorization q) :=
        (coprime_hp_compl π hp hpi n).pow_left k
      have hPle : ∀ X : Subgroup G, Nat.card X = hallPart π n → P ≤ X := by
        intro X hX
        have h2 := card_sup_normal P X
        obtain ⟨t, ht⟩ := card_dvd_of_le (le_sup_right : X ≤ P ⊔ X)
        have hdvdG : Nat.card (P ⊔ X : Subgroup G) ∣ n := hG ▸ card_subgroup_dvd_card _
        have hXpos : 0 < Nat.card X := Nat.card_pos
        have htc : t ∣ ∏ q ∈ n.primeFactors with q ∉ π, q ^ n.factorization q := by
          rw [ht, ← hcompl, ← hX] at hdvdG
          exact Nat.dvd_of_mul_dvd_mul_left hXpos hdvdG
        have htp : t ∣ p ^ k := by
          rw [ht, hk, mul_assoc, mul_comm (p ^ k)] at h2
          exact Dvd.intro _ (Nat.eq_of_mul_eq_mul_left hXpos h2)
        have ht1 : t = 1 := Nat.Coprime.eq_one_of_dvd (hcop.coprime_dvd_left htp) htc
        rw [ht1, mul_one] at ht
        exact le_sup_left.trans (eq_of_le_of_card_ge le_sup_right ht.le).ge
      have hX'' : ∀ X : Subgroup G, Nat.card X = hallPart π n →
          Nat.card (X.map (QuotientGroup.mk' P)) = hallPart π (Nat.card (G ⧸ P)) := by
        intro X hX
        have h2 := hmapge X (hPle X hX)
        rw [hX, hsplit] at h2
        exact Nat.eq_of_mul_eq_mul_right (by omega) h2
      obtain ⟨q, hq⟩ := ihQ.2 _ _ (hX'' H hH) (hX'' K hK)
      obtain ⟨g, hg⟩ := conj_sup_of_quot P H K q hq
      rw [sup_of_le_left (hPle K hK)] at hg
      exact ⟨g, eq_of_le_of_card_ge (hg ▸ le_sup_left) (by rw [card_conj, hH, hK])⟩
    · simp only [hpi, ↓reduceIte, mul_one] at hsplit
      have hcop : ∀ X : Subgroup G, Nat.card X = hallPart π n →
          Nat.Coprime (Nat.card P) (Nat.card X) := by
        intro X hX
        rw [hk, hX]
        exact (coprime_hp π hp hpi n).pow_left k
      have hX'' : ∀ X : Subgroup G, Nat.card X = hallPart π n →
          Nat.card (X.map (QuotientGroup.mk' P)) = hallPart π (Nat.card (G ⧸ P)) := by
        intro X hX
        have h2 := card_map_mk P X
        rw [sup_comm, card_sup_of_coprime P X (hcop X hX), mul_comm] at h2
        rw [← hsplit, ← hX]
        exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h2
      obtain ⟨q, hq⟩ := ihQ.2 _ _ (hX'' H hH) (hX'' K hK)
      obtain ⟨g, hg⟩ := conj_sup_of_quot P H K q hq
      set L := K ⊔ P with hL
      have hH1 : MulAut.conj g • H ≤ L := hg ▸ le_sup_left
      have hPL : P ≤ L := le_sup_right
      have hcardL : Nat.card L = Nat.card P * Nat.card K := by
        rw [hL, sup_comm]; exact card_sup_of_coprime P K (hcop K hK)
      have hP' : Nat.card (P.subgroupOf L) = Nat.card P := card_subgroupOf L P hPL
      have hidx : (P.subgroupOf L).index = Nat.card K := by
        have h2 := card_mul_index (P.subgroupOf L)
        rw [hP', hcardL] at h2
        exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h2
      obtain ⟨l, hl⟩ := solvN_aux (Nat.card L) rfl (P.subgroupOf L) inferInstance
        (by rw [hP', hidx]; exact hcop K hK)
        ((MulAut.conj g • H).subgroupOf L) (K.subgroupOf L)
        (by rw [card_subgroupOf L _ hH1, card_conj, hidx, hH, hK])
        (by rw [card_subgroupOf L K le_sup_left, hidx])
      refine ⟨l * g, ?_⟩
      rw [conj_mul]
      exact conj_of_sub L _ K hH1 le_sup_left l hl

#print axioms hall_aux

end HSZ

/-- **Schur-Zassenhaus.** If N is a normal subgroup of a finite group G and the size of N
shares no factor with its index, then some subgroup H meets N only in the identity and,
multiplied with it, gives the whole group: H ∩ N = 1 and NH = G. -/
theorem schur_zassenhaus_exists_complement {G : Type*} [Group G] [Finite G]
    (N : Subgroup G) [N.Normal] (hN : Nat.Coprime (Nat.card N) N.index) :
    ∃ H : Subgroup G, H ⊓ N = ⊥ ∧ (N : Set G) * (H : Set G) = Set.univ := by
  obtain ⟨H, hH⟩ := Subgroup.exists_right_complement'_of_coprime hN
  refine ⟨H, ?_, ?_⟩
  · rw [inf_comm]; exact disjoint_iff.mp hH.disjoint
  · exact (Subgroup.isComplement'_def.mp hH).mul_eq

/-- **Complements are conjugate.** If N is a normal subgroup of a finite group G whose size
is coprime to its index, and N or G/N is solvable, then any two complements H and K of N
(each meeting N only in the identity, with NH = NK = G) are conjugate: K = gHg⁻¹. -/
theorem complements_conjugate_of_solvable {G : Type*} [Group G] [Finite G]
    (N : Subgroup G) [N.Normal] (hN : Nat.Coprime (Nat.card N) N.index)
    (hsolv : Group.IsSolvable N ∨ Group.IsSolvable (G ⧸ N)) (H K : Subgroup G)
    (hH : H ⊓ N = ⊥ ∧ (N : Set G) * (H : Set G) = Set.univ)
    (hK : K ⊓ N = ⊥ ∧ (N : Set G) * (K : Set G) = Set.univ) :
    ∃ g : G, MulAut.conj g • H = K := by
  have hc : ∀ X : Subgroup G, X ⊓ N = ⊥ ∧ (N : Set G) * (X : Set G) = Set.univ →
      Nat.card X = N.index := fun X hX =>
    (Subgroup.isComplement'_of_disjoint_and_mul_eq_univ
      (disjoint_iff.mpr (by rw [inf_comm]; exact hX.1)) hX.2).symm.index_eq_card.symm
  rcases hsolv with h | h
  · exact HSZ.solvN_aux _ rfl N h hN H K (hc H hH) (hc K hK)
  · have : Group.IsSolvable H := Group.isSolvable_of_isSolvable_injective
      (f := (QuotientGroup.mk' N).comp H.subtype) (by
        intro a b hab
        have h1 : (a : G)⁻¹ * b ∈ N := QuotientGroup.eq.mp hab
        have h2 : (a : G)⁻¹ * b ∈ H ⊓ N := ⟨H.mul_mem (H.inv_mem a.2) b.2, h1⟩
        rw [hH.1, Subgroup.mem_bot, inv_mul_eq_one] at h2
        exact Subtype.ext h2)
    exact HSZ.solvH_aux _ rfl N hN H K (hc H hH) (hc K hK) this

open scoped Classical in
/-- **Hall's theorem.** In a finite solvable group G, for every set π of primes there is a
subgroup whose size is |G|_π, the full part of |G| made of primes in π, and any two
subgroups of that size are conjugate. -/
theorem hall_subgroups_exist_and_are_conjugate {G : Type*} [Group G] [Finite G] [Group.IsSolvable G]
    (π : Set ℕ) :
    (∃ H : Subgroup G, Nat.card H =
        ∏ p ∈ (Nat.card G).primeFactors with p ∈ π, p ^ (Nat.card G).factorization p) ∧
    ∀ H K : Subgroup G,
      Nat.card H = ∏ p ∈ (Nat.card G).primeFactors with p ∈ π, p ^ (Nat.card G).factorization p →
      Nat.card K = ∏ p ∈ (Nat.card G).primeFactors with p ∈ π, p ^ (Nat.card G).factorization p →
      ∃ g : G, MulAut.conj g • H = K := by
    exact HSZ.hall_aux π (Nat.card G) rfl

-- A4 over the Klein group V: size 4, index 3, coprime, and 4 × 3 = 12.
example : Nat.Coprime 4 3 ∧ 4 * 3 = 12 := by decide
-- Coprimality makes cubing a bijection of V: 3a + 4b = 1 with a = -1, b = 1.
example : (-1 : ℤ) * 3 + 1 * 4 = 1 := by norm_num
-- 4^3 = 64 transversals, falling into 4 classes of 16.
example : 4 ^ 3 = 64 ∧ 4 * 16 = 64 := by norm_num
-- The 4-clock over {0, 2}: sizes 2 and 2 are not coprime.
example : ¬ Nat.Coprime 2 2 := by decide

open scoped Classical in
-- A group of 30: Hall sizes 15 for {3, 5}, 6 for {2, 3} and 10 for {2, 5}.
example :
    ∏ p ∈ (30 : ℕ).primeFactors with p ∈ ({3, 5} : Set ℕ), p ^ (30 : ℕ).factorization p = 15 ∧
    ∏ p ∈ (30 : ℕ).primeFactors with p ∈ ({2, 3} : Set ℕ), p ^ (30 : ℕ).factorization p = 6 ∧
    ∏ p ∈ (30 : ℕ).primeFactors with p ∈ ({2, 5} : Set ℕ), p ^ (30 : ℕ).factorization p = 10 := by
  have h : (30:ℕ).primeFactors = {2, 3, 5} := by
    rw [← Nat.toFinset_factors]; simp [Nat.primeFactorsList_ofNat]
  have h2 : (30:ℕ).factorization 2 = 1 := HSZ.fz 30 2 1 15 Nat.prime_two (by norm_num) (by norm_num)
  have h3 : (30:ℕ).factorization 3 = 1 := HSZ.fz 30 3 1 10 Nat.prime_three (by norm_num) (by norm_num)
  have h5 : (30:ℕ).factorization 5 = 1 := HSZ.fz 30 5 1 6 (by norm_num) (by norm_num) (by norm_num)
  rw [h]
  simp [Finset.filter_insert, Finset.filter_singleton, h2, h3, h5]

open scoped Classical in
-- A5, of size 60: the Hall sizes for {2, 3}, {3, 5} and {2, 5} are 12, 15 and 20.
example :
    ∏ p ∈ (60 : ℕ).primeFactors with p ∈ ({2, 3} : Set ℕ), p ^ (60 : ℕ).factorization p = 12 ∧
    ∏ p ∈ (60 : ℕ).primeFactors with p ∈ ({3, 5} : Set ℕ), p ^ (60 : ℕ).factorization p = 15 ∧
    ∏ p ∈ (60 : ℕ).primeFactors with p ∈ ({2, 5} : Set ℕ), p ^ (60 : ℕ).factorization p = 20 := by
  have h : (60:ℕ).primeFactors = {2, 3, 5} := by
    rw [← Nat.toFinset_factors]; simp [Nat.primeFactorsList_ofNat]
  have h2 : (60:ℕ).factorization 2 = 2 := HSZ.fz 60 2 2 15 Nat.prime_two (by norm_num) (by norm_num)
  have h3 : (60:ℕ).factorization 3 = 1 := HSZ.fz 60 3 1 20 Nat.prime_three (by norm_num) (by norm_num)
  have h5 : (60:ℕ).factorization 5 = 1 := HSZ.fz 60 5 1 12 (by norm_num) (by norm_num) (by norm_num)
  rw [h]
  simp [Finset.filter_insert, Finset.filter_singleton, h2, h3, h5]

open scoped Classical in
-- A4: the 2-part of 12 is 4, so 6 is not a Hall size; S4: Hall sizes 8 and 3 in 24.
example :
    ∏ p ∈ (12 : ℕ).primeFactors with p ∈ ({2} : Set ℕ), p ^ (12 : ℕ).factorization p = 4 ∧
    ∏ p ∈ (24 : ℕ).primeFactors with p ∈ ({2} : Set ℕ), p ^ (24 : ℕ).factorization p = 8 ∧
    ∏ p ∈ (24 : ℕ).primeFactors with p ∈ ({3} : Set ℕ), p ^ (24 : ℕ).factorization p = 3 := by
  have h12 : (12:ℕ).primeFactors = {2, 3} := by
    rw [← Nat.toFinset_factors]; simp [Nat.primeFactorsList_ofNat]
  have h24 : (24:ℕ).primeFactors = {2, 3} := by
    rw [← Nat.toFinset_factors]; simp [Nat.primeFactorsList_ofNat]
  have a2 : (12:ℕ).factorization 2 = 2 := HSZ.fz 12 2 2 3 Nat.prime_two (by norm_num) (by norm_num)
  have b2 : (24:ℕ).factorization 2 = 3 := HSZ.fz 24 2 3 3 Nat.prime_two (by norm_num) (by norm_num)
  have b3 : (24:ℕ).factorization 3 = 1 := HSZ.fz 24 3 1 8 Nat.prime_three (by norm_num) (by norm_num)
  rw [h12, h24]
  simp [Finset.filter_insert, Finset.filter_singleton, a2, b2, b3]

#print axioms schur_zassenhaus_exists_complement
#print axioms complements_conjugate_of_solvable
#print axioms hall_subgroups_exist_and_are_conjugate
