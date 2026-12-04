-- Commuting probability and random generation: two random members of a finite group commute with probability equal to its number of conjugacy classes over its order, which is at most 5/8 unless the group is abelian.
import Mathlib.GroupTheory.CommutingProbability
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.Perm.Fin

theorem commProbAux_two_mul_card_le_of_le_of_ne {G : Type*} [Group G] [Finite G]
    {H K : Subgroup G} (hle : H ≤ K) (hne : H ≠ K) : 2 * Nat.card H ≤ Nat.card K := by
  obtain ⟨m, hm⟩ := Subgroup.card_dvd_of_le hle
  have hK : 0 < Nat.card K := Nat.card_pos
  have hm0 : m ≠ 0 := by
    rintro rfl
    rw [mul_zero] at hm
    omega
  have hm1 : m ≠ 1 := by
    rintro rfl
    rw [mul_one] at hm
    exact hne (Subgroup.eq_of_le_of_card_ge hle hm.le)
  have hm2 : 2 ≤ m := by omega
  rw [hm, mul_comm 2]
  exact Nat.mul_le_mul_left _ hm2

theorem commProbAux_card_commute_eq {G : Type*} [Group G] (a : G) :
    Nat.card {b : G // Commute a b} = Nat.card (Subgroup.centralizer ({a} : Set G)) :=
  Nat.card_congr (Equiv.subtypeEquivRight fun _ =>
    (Subgroup.mem_centralizer_singleton_iff.trans eq_comm).symm)

theorem commProbAux_two_mul_card_pairs_le {G : Type*} [Group G] [Finite G] :
    2 * Nat.card {p : G × G // Commute p.1 p.2} ≤
      Nat.card G * (Nat.card G + Nat.card (Subgroup.center G)) := by
  classical
  have := Fintype.ofFinite G
  have hsum : Nat.card {p : G × G // Commute p.1 p.2} =
      ∑ a : G, Nat.card (Subgroup.centralizer ({a} : Set G)) := by
    rw [Nat.card_congr (Equiv.subtypeProdEquivSigmaSubtype Commute), Nat.card_sigma]
    exact Finset.sum_congr rfl fun a _ => commProbAux_card_commute_eq a
  have hpt : ∀ a : G, 2 * Nat.card (Subgroup.centralizer ({a} : Set G)) ≤
      Nat.card G + (if a ∈ Subgroup.center G then Nat.card G else 0) := by
    intro a
    by_cases ha : a ∈ Subgroup.center G
    · simp only [ha, ↓reduceIte]
      have : Nat.card (Subgroup.centralizer ({a} : Set G)) ≤ Nat.card G :=
        Subgroup.card_le_card_group _
      omega
    · simp only [ha, ↓reduceIte, add_zero]
      have hne : Subgroup.centralizer ({a} : Set G) ≠ ⊤ := by
        intro htop
        apply ha
        rw [Subgroup.mem_center_iff]
        intro g
        have hg : g ∈ Subgroup.centralizer ({a} : Set G) := htop ▸ Subgroup.mem_top g
        exact Subgroup.mem_centralizer_singleton_iff.mp hg
      have := commProbAux_two_mul_card_le_of_le_of_ne le_top hne
      rwa [Subgroup.card_top] at this
  have hc : Nat.card (Subgroup.center G) =
      (Finset.univ.filter (fun a : G => a ∈ Subgroup.center G)).card := by
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  rw [hsum, Finset.mul_sum]
  calc ∑ a : G, 2 * Nat.card (Subgroup.centralizer ({a} : Set G))
      ≤ ∑ a : G, (Nat.card G + (if a ∈ Subgroup.center G then Nat.card G else 0)) :=
        Finset.sum_le_sum fun a _ => hpt a
    _ = Nat.card G * (Nat.card G + Nat.card (Subgroup.center G)) := by
        rw [Finset.sum_add_distrib, Finset.sum_ite, Finset.sum_const_zero, add_zero,
          Finset.sum_const, Finset.sum_const, Finset.card_univ, smul_eq_mul, smul_eq_mul, hc,
          Nat.card_eq_fintype_card]
        ring

theorem commProbAux_le_one_add_center_share_div_two {G : Type*} [Group G] [Finite G] :
    commProb G ≤ (1 + (Nat.card (Subgroup.center G) : ℚ) / Nat.card G) / 2 := by
  have hn : (0 : ℚ) < Nat.card G := Nat.cast_pos.mpr Nat.card_pos
  have h : (2 * Nat.card {p : G × G // Commute p.1 p.2} : ℚ) ≤
      Nat.card G * (Nat.card G + Nat.card (Subgroup.center G)) := by
    exact_mod_cast commProbAux_two_mul_card_pairs_le
  rw [commProb_def, div_le_iff₀ (by positivity)]
  have e : (1 + (Nat.card (Subgroup.center G) : ℚ) / Nat.card G) / 2 * (Nat.card G : ℚ) ^ 2 =
      Nat.card G * (Nat.card G + Nat.card (Subgroup.center G)) / 2 := by
    field_simp
  rw [e]
  linarith

#print axioms commProbAux_two_mul_card_le_of_le_of_ne
#print axioms commProbAux_card_commute_eq
#print axioms commProbAux_two_mul_card_pairs_le
#print axioms commProbAux_le_one_add_center_share_div_two

/-- Gustafson's bound: in a finite group in which some two members do not commute, two members
chosen independently and uniformly at random (ordered pairs, repeats allowed) commute with
probability at most 5/8. -/
theorem commProb_le_five_eighths {G : Type*} [Group G] [Finite G]
    (h : ∃ a b : G, a * b ≠ b * a) : commProb G ≤ 5 / 8 := by
  obtain ⟨a, b, hab⟩ := h
  set K := Subgroup.centralizer ({a} : Set G)
  set L := K ⊓ Subgroup.centralizer ({b} : Set G)
  have hZL : Subgroup.center G ≤ L := by
    intro z hz
    rw [Subgroup.mem_center_iff] at hz
    exact ⟨Subgroup.mem_centralizer_singleton_iff.mpr (hz a).symm,
      Subgroup.mem_centralizer_singleton_iff.mpr (hz b).symm⟩
  have hLK : L ≠ K := by
    intro hLK
    have haK : a ∈ K := Subgroup.mem_centralizer_singleton_iff.mpr rfl
    rw [← hLK] at haK
    exact hab (Subgroup.mem_centralizer_singleton_iff.mp haK.2)
  have hKT : K ≠ ⊤ := by
    intro hKT
    have hb : b ∈ K := hKT ▸ Subgroup.mem_top b
    exact hab (Subgroup.mem_centralizer_singleton_iff.mp hb).symm
  have h1 : 2 * Nat.card L ≤ Nat.card K := commProbAux_two_mul_card_le_of_le_of_ne inf_le_left hLK
  have h2 : 2 * Nat.card K ≤ Nat.card (⊤ : Subgroup G) := commProbAux_two_mul_card_le_of_le_of_ne le_top hKT
  rw [Subgroup.card_top] at h2
  have h3 : Nat.card (Subgroup.center G) ≤ Nat.card L := Subgroup.card_le_of_le hZL
  have h4 : 4 * Nat.card (Subgroup.center G) ≤ Nat.card G := by omega
  have hn : (0 : ℚ) < Nat.card G := Nat.cast_pos.mpr Nat.card_pos
  have h4' : (Nat.card (Subgroup.center G) : ℚ) / Nat.card G ≤ 1 / 4 := by
    rw [div_le_iff₀ hn]
    have : (4 * Nat.card (Subgroup.center G) : ℚ) ≤ Nat.card G := by exact_mod_cast h4
    linarith
  have := commProbAux_le_one_add_center_share_div_two (G := G)
  linarith

/-- Counting pairs by classes: in a finite group the ordered commuting pairs number exactly the
number of conjugacy classes times the order, so the commuting probability is the number of
classes divided by the order. -/
theorem card_commuting_pairs_eq_classes_mul_order {G : Type*} [Group G] [Finite G] :
    Nat.card {p : G × G // p.1 * p.2 = p.2 * p.1} = Nat.card (ConjClasses G) * Nat.card G ∧
      commProb G = Nat.card (ConjClasses G) / Nat.card G := by
  exact ⟨card_comm_eq_card_conjClasses_mul_card G, commProb_def' G⟩

/-- Step 1 of the proof: since a noncentral member commutes with at most half of the group, the
commuting probability of a finite group is at most (1 + z)/2, where z is the centre's share
of the group. -/
theorem commProb_le_one_add_center_share_div_two {G : Type*} [Group G] [Finite G] :
    commProb G ≤ (1 + (Nat.card (Subgroup.center G) : ℚ) / Nat.card G) / 2 := by
  exact commProbAux_le_one_add_center_share_div_two

/-- D4, the eight symmetries of a square: 40 of its 64 ordered pairs commute. -/
example : Fintype.card {p : DihedralGroup 4 × DihedralGroup 4 // p.1 * p.2 = p.2 * p.1} = 40 := by
  decide

/-- Q8, the eight unit quaternions: 40 of its 64 ordered pairs commute. -/
example : Fintype.card {p : QuaternionGroup 2 × QuaternionGroup 2 // p.1 * p.2 = p.2 * p.1} = 40 := by
  decide

/-- S3: 18 of its 36 ordered pairs commute. -/
example : Fintype.card {p : Equiv.Perm (Fin 3) × Equiv.Perm (Fin 3) // p.1 * p.2 = p.2 * p.1} = 18 := by
  decide

/-- S4: 120 of its 576 ordered pairs commute. -/
example : Fintype.card {p : Equiv.Perm (Fin 4) × Equiv.Perm (Fin 4) // p.1 * p.2 = p.2 * p.1} = 120 := by
  decide +kernel

/-- D4's unordered pairs of different moves: 16 of 28 commute, not 5/8 of them. -/
example : (Finset.univ.filter (fun p : DihedralGroup 4 × DihedralGroup 4 =>
    p.1 ≠ p.2 ∧ p.1 * p.2 = p.2 * p.1)).card = 2 * 16 ∧ Nat.choose 8 2 = 28 := by
  decide

#print axioms commProb_le_five_eighths
#print axioms card_commuting_pairs_eq_classes_mul_order
#print axioms commProb_le_one_add_center_share_div_two
