-- Transfer: when a Sylow p-subgroup P lies in the centre of its normaliser, the kernel of the transfer from G to P is a normal subgroup of order |G|/|P| meeting P only in 1, so groups of order 2m with m odd have a normal subgroup of order m and groups of squarefree order are solvable.
import Mathlib.GroupTheory.Transfer
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.Data.Nat.Squarefree
import Mathlib.GroupTheory.SpecificGroups.ZGroup

open Subgroup

/-- **Burnside's normal complement theorem.** Let G be a finite group, p a prime and P a
Sylow p-subgroup of G that lies in the centre of its normaliser: every member of the
normaliser N(P) commutes with every member of P. Then the kernel K of the transfer
V : G → P is normal in G, has |G| / |P| members, and shares only 1 with P. -/
theorem burnside_normal_complement {G : Type*} [Group G] [Finite G] {p : ℕ} [Fact p.Prime]
    (P : Sylow p G) (hP : normalizer (P : Subgroup G) ≤ centralizer (P : Set G)) :
    (MonoidHom.transferSylow P hP).ker.Normal ∧
      Nat.card (MonoidHom.transferSylow P hP).ker = Nat.card G / Nat.card P ∧
      (MonoidHom.transferSylow P hP).ker ⊓ (P : Subgroup G) = ⊥ := by
  have h := MonoidHom.ker_transferSylow_isComplement' P hP
  refine ⟨MonoidHom.normal_ker _, ?_, disjoint_iff.mp h.disjoint⟩
  have hc := h.card_mul_card
  have hpos : 0 < Nat.card P := Nat.card_pos
  rw [← hc, Nat.mul_div_cancel _ hpos]

/-- **Groups of order 2m with m odd.** A finite group of order 2m, with m odd, has a normal
subgroup of order m. -/
theorem exists_normal_subgroup_card_eq_of_card_eq_two_mul_odd {G : Type*} [Group G] [Finite G]
    {m : ℕ} (hm : Odd m) (hG : Nat.card G = 2 * m) :
    ∃ K : Subgroup G, K.Normal ∧ Nat.card K = m := by
  have hm0 : m ≠ 0 := by rintro rfl; exact absurd hm (by decide)
  obtain ⟨P⟩ : Nonempty (Sylow 2 G) := inferInstance
  have hP2 : Nat.card P = 2 := by
    rw [P.card_eq_multiplicity, hG, Nat.factorization_mul (by norm_num) hm0]
    have h0 : (Nat.factorization m) 2 = 0 :=
      Nat.factorization_eq_zero_of_not_dvd (by rwa [← even_iff_two_dvd, Nat.not_even_iff_odd])
    simp [h0, Nat.Prime.factorization_self Nat.prime_two]
  have hcyc : IsCyclic P := isCyclic_of_prime_card hP2
  have hmin : (Nat.card G).minFac = 2 := by
    rw [hG]; exact Nat.minFac_eq_two_iff _ |>.mpr (dvd_mul_right 2 m)
  have h := IsCyclic.isComplement' hmin hcyc
  refine ⟨_, MonoidHom.normal_ker (MonoidHom.transferSylow P (hcyc.normalizer_le_centralizer hmin)), ?_⟩
  have hc := h.card_mul_card
  rw [hP2, hG, mul_comm] at hc
  exact Nat.eq_of_mul_eq_mul_left (by norm_num) hc

/-- **Squarefree order means solvable.** A finite group whose order is squarefree (no prime
divides it twice) is solvable. -/
theorem isSolvable_of_squarefree_card {G : Type*} [Group G] [Finite G]
    (hG : Squarefree (Nat.card G)) : IsSolvable G := by
  have := IsZGroup.of_squarefree hG
  exact (inferInstance : Group.IsSolvable G)

open DihedralGroup

-- D5, the symmetries of a regular pentagon, has 10 members; P = {1, f} has 10 / 2 = 5 cosets.
example : Fintype.card (DihedralGroup 5) = 10 := by decide
example : 10 / 2 = 5 := by norm_num

-- The flip f = sr 0 has f² = 1, and a flip reverses a turn: f rⁱ = r⁻ⁱ f for every i.
example : (sr 0 : DihedralGroup 5) * sr 0 = 1 := by decide
example : ∀ i : ZMod 5, (sr 0 : DihedralGroup 5) * r i = r (-i) * sr 0 := by decide

-- V(f) by the definition: five leftover parts, each f, so V(f) = f⁵ = f.
example : (sr 0 : DihedralGroup 5) ^ 5 = sr 0 := by decide

-- V(r) by the cycle formula: one cycle of length 5, so V(r) = r⁵ = 1.
example : (r 1 : DihedralGroup 5) ^ 5 = 1 := by decide

-- The kernel, the five turns, has 5 members.
example : (Finset.univ.filter (fun g : DihedralGroup 5 => ∃ i : ZMod 5, g = r i)).card = 5 := by
  decide

-- Order 30 = 2 × 15 with 15 odd, and 30 = 2 × 3 × 5 is squarefree.
example : 30 = 2 * 15 ∧ Odd 15 := by decide
example : Squarefree 30 := by decide +kernel

#print axioms burnside_normal_complement
#print axioms exists_normal_subgroup_card_eq_of_card_eq_two_mul_odd
#print axioms isSolvable_of_squarefree_card
