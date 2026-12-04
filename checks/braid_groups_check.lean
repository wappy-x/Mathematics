-- Braid groups: Artin's braid group maps onto the shuffles S_n with kernel of index n!, and B_3 maps onto SL(2, Z) and, by the Burau matrices, into invertible 2 × 2 matrices, sending the full twist to a multiple of I.
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices

open Matrix

/-- Artin's rules on the crossings `σ_0, …, σ_(n-2)` (the card's `σ_1, …, σ_(n-1)`, counted
from 0): neighbouring crossings satisfy `σ_i σ_(i+1) σ_i = σ_(i+1) σ_i σ_(i+1)`, and crossings
two or more places apart commute. Each rule is written as a word equal to 1. -/
def braidRels (n : ℕ) : Set (FreeGroup (Fin (n - 1))) :=
  {r | ∃ i j : Fin (n - 1),
    (j.val = i.val + 1 ∧
      r = FreeGroup.of i * FreeGroup.of j * FreeGroup.of i *
        (FreeGroup.of j * FreeGroup.of i * FreeGroup.of j)⁻¹) ∨
    (i.val + 2 ≤ j.val ∧
      r = FreeGroup.of i * FreeGroup.of j * (FreeGroup.of j * FreeGroup.of i)⁻¹)}

/-- The braid group `B_n`, given by Artin's presentation. -/
abbrev BraidGroup (n : ℕ) := PresentedGroup (braidRels n)

/-- The crossing `σ_i` of strands `i` and `i + 1` (counted from 0). -/
def σ {n : ℕ} (i : Fin (n - 1)) : BraidGroup n := PresentedGroup.of i

/-- The left strand position `i` of the crossing `σ_i`, as one of the `n` places. -/
def leftPlace {n : ℕ} (i : Fin (n - 1)) : Fin n := ⟨i.val, by omega⟩

/-- The right strand position `i + 1` of the crossing `σ_i`, as one of the `n` places. -/
def rightPlace {n : ℕ} (i : Fin (n - 1)) : Fin n := ⟨i.val + 1, by omega⟩

/-- Any choice of images satisfying Artin's rules kills every relator. -/
theorem braidRels_lift {G : Type*} [Group G] {n : ℕ} (f : Fin (n - 1) → G)
    (h1 : ∀ i j : Fin (n - 1), j.val = i.val + 1 → f i * f j * f i = f j * f i * f j)
    (h2 : ∀ i j : Fin (n - 1), i.val + 2 ≤ j.val → f i * f j = f j * f i) :
    ∀ r ∈ braidRels n, FreeGroup.lift f r = 1 := by
  rintro r ⟨i, j, (⟨hij, rfl⟩ | ⟨hij, rfl⟩)⟩
  · simp [h1 i j hij]
  · simp [h2 i j hij]

theorem swap_braid {n : ℕ} (i j : Fin (n - 1)) (hij : j.val = i.val + 1) :
    Equiv.swap (leftPlace i) (rightPlace i) * Equiv.swap (leftPlace j) (rightPlace j) *
        Equiv.swap (leftPlace i) (rightPlace i) =
      Equiv.swap (leftPlace j) (rightPlace j) * Equiv.swap (leftPlace i) (rightPlace i) *
        Equiv.swap (leftPlace j) (rightPlace j) := by
  have hy : rightPlace i = leftPlace j := by simp [leftPlace, rightPlace, hij]
  have h1 : leftPlace i ≠ rightPlace i := by simp [leftPlace, rightPlace, Fin.ext_iff]
  have h2 : leftPlace i ≠ rightPlace j := by simp [leftPlace, rightPlace, Fin.ext_iff]; omega
  have h3 : rightPlace j ≠ rightPlace i := by simp [rightPlace, Fin.ext_iff]; omega
  have h4 : rightPlace j ≠ leftPlace i := by simp [leftPlace, rightPlace, Fin.ext_iff]; omega
  rw [← hy, Equiv.swap_mul_swap_mul_swap h1 h2]
  rw [Equiv.swap_comm (leftPlace i) (rightPlace i), Equiv.swap_comm (rightPlace i) (rightPlace j),
    Equiv.swap_mul_swap_mul_swap h3 h4, Equiv.swap_comm]

theorem swap_far {n : ℕ} (i j : Fin (n - 1)) (hij : i.val + 2 ≤ j.val) :
    Equiv.swap (leftPlace i) (rightPlace i) * Equiv.swap (leftPlace j) (rightPlace j) =
      Equiv.swap (leftPlace j) (rightPlace j) * Equiv.swap (leftPlace i) (rightPlace i) := by
  refine (Equiv.Perm.disjoint_swap_swap ?_).commute.eq
  simp [leftPlace, rightPlace, Fin.ext_iff]
  omega

#print axioms braidRels_lift
#print axioms swap_braid
#print axioms swap_far

/-- Reading off where the strands end maps braids onto shuffles: there is a homomorphism
`perm : B_n → S_n` sending each crossing `σ_i` to the swap of places `i` and `i + 1`; it is onto,
and its kernel, the pure braids `P_n`, has index `n!` in `B_n`. -/
theorem braid_perm_onto_pure_braids_index_factorial (n : ℕ) :
    ∃ perm : BraidGroup n →* Equiv.Perm (Fin n),
      (∀ i, perm (σ i) = Equiv.swap (leftPlace i) (rightPlace i)) ∧
      Function.Surjective perm ∧
      perm.ker.index = n.factorial := by
  classical
  let perm : BraidGroup n →* Equiv.Perm (Fin n) :=
    PresentedGroup.toGroup (braidRels_lift (fun i => Equiv.swap (leftPlace i) (rightPlace i))
      (fun i j h => swap_braid i j h) (fun i j h => swap_far i j h))
  have hσ : ∀ i, perm (σ i) = Equiv.swap (leftPlace i) (rightPlace i) := fun i =>
    PresentedGroup.toGroup.of _
  have hsurj : Function.Surjective perm := by
    cases n with
    | zero => intro g; exact ⟨1, Subsingleton.elim _ _⟩
    | succ m =>
      rw [← MonoidHom.range_eq_top, eq_top_iff,
        ← Subgroup.closure_eq_top_of_mclosure_eq_top (Equiv.Perm.mclosure_swap_castSucc_succ m),
        Subgroup.closure_le]
      rintro _ ⟨i, rfl⟩
      refine ⟨σ (⟨i.val, by omega⟩ : Fin (m + 1 - 1)), ?_⟩
      rw [hσ]
      rfl
  refine ⟨perm, hσ, hsurj, ?_⟩
  rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hsurj, Subgroup.card_top,
    Nat.card_eq_fintype_card, Fintype.card_perm, Fintype.card_fin]

/-- Sending `σ_1` to `[[1, 1], [0, 1]]` and `σ_2` to `[[1, 0], [-1, 1]]` gives a homomorphism
from `B_3` onto `SL(2, ℤ)`, and it sends the full twist `(σ_1 σ_2)^3` to `-I`. -/
theorem braid_three_onto_SL2Z_full_twist_neg_one :
    ∃ f : BraidGroup 3 →* SpecialLinearGroup (Fin 2) ℤ,
      ((f (σ 0) : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 0, 1] ∧
      ((f (σ 1) : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -1, 1] ∧
      ((f ((σ 0 * σ 1) ^ 3) : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) = -1 ∧
      Function.Surjective f := by
  let A : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 1; 0, 1], by simp [det_fin_two_of]⟩
  let B : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 0; -1, 1], by simp [det_fin_two_of]⟩
  let g : Fin (3 - 1) → SpecialLinearGroup (Fin 2) ℤ := fun i => if i.val = 0 then A else B
  have h1 : ∀ i j : Fin (3 - 1), j.val = i.val + 1 → g i * g j * g i = g j * g i * g j := by
    decide
  have h2 : ∀ i j : Fin (3 - 1), i.val + 2 ≤ j.val → g i * g j = g j * g i := by
    intro i j h
    omega
  let f : BraidGroup 3 →* SpecialLinearGroup (Fin 2) ℤ :=
    PresentedGroup.toGroup (braidRels_lift g h1 h2)
  have hf0 : f (σ 0) = A := PresentedGroup.toGroup.of _
  have hf1 : f (σ 1) = B := PresentedGroup.toGroup.of _
  have hS : f ((σ 0 * σ 1 * σ 0) ^ 3) = ModularGroup.S := by
    rw [map_pow, map_mul, map_mul, hf0, hf1]
    decide
  refine ⟨f, by rw [hf0], by rw [hf1], ?_, ?_⟩
  · rw [map_pow, map_mul, hf0, hf1]
    decide
  · rw [← MonoidHom.range_eq_top, eq_top_iff, ← SpecialLinearGroup.SL2Z_generators,
      Subgroup.closure_le]
    rintro _ (rfl | rfl)
    · exact ⟨_, hS⟩
    · exact ⟨σ 0, hf0⟩

/-- The reduced Burau matrices: for any nonzero number `t`, sending `σ_1` to `[[-t, 1], [0, 1]]`
and `σ_2` to `[[1, 0], [t, -t]]` gives a homomorphism from `B_3` into invertible 2 × 2 matrices,
and it sends the full twist `(σ_1 σ_2)^3` to `t^3` times `I`. -/
theorem braid_three_burau_full_twist (K : Type*) [Field K] (t : K) (ht : t ≠ 0) :
    ∃ f : BraidGroup 3 →* GL (Fin 2) K,
      ((f (σ 0) : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) = !![-t, 1; 0, 1] ∧
      ((f (σ 1) : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) = !![1, 0; t, -t] ∧
      ((f ((σ 0 * σ 1) ^ 3) : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) = t ^ 3 • (1 : Matrix (Fin 2) (Fin 2) K) := by
  let A : GL (Fin 2) K := GeneralLinearGroup.mkOfDetNeZero !![-t, 1; 0, 1]
    (by simpa [det_fin_two_of] using ht)
  let B : GL (Fin 2) K := GeneralLinearGroup.mkOfDetNeZero !![1, 0; t, -t]
    (by simpa [det_fin_two_of] using ht)
  let g : Fin (3 - 1) → GL (Fin 2) K := fun i => if i.val = 0 then A else B
  have h1 : ∀ i j : Fin (3 - 1), j.val = i.val + 1 → g i * g j * g i = g j * g i * g j := by
    rintro ⟨i, hi⟩ ⟨j, hj⟩ h
    simp only at h hi hj
    obtain rfl : i = 0 := by omega
    obtain rfl : j = 1 := by omega
    ext a b
    fin_cases a <;> fin_cases b <;>
      simp [g, A, B, Matrix.mul_apply, Fin.sum_univ_two]
  have h2 : ∀ i j : Fin (3 - 1), i.val + 2 ≤ j.val → g i * g j = g j * g i := by
    intro i j h
    omega
  let f : BraidGroup 3 →* GL (Fin 2) K := PresentedGroup.toGroup (braidRels_lift g h1 h2)
  have hf0 : f (σ 0) = A := PresentedGroup.toGroup.of _
  have hf1 : f (σ 1) = B := PresentedGroup.toGroup.of _
  refine ⟨f, by rw [hf0]; rfl, by rw [hf1]; rfl, ?_⟩
  rw [map_pow, map_mul, hf0, hf1, Units.val_pow_eq_pow_val, Units.val_mul]
  simp only [A, B, GeneralLinearGroup.val_mkOfDetNeZero, pow_succ, pow_zero, one_mul]
  ext a b
  fin_cases a <;> fin_cases b <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

-- Worked numbers, with M_1 = [[1, 1], [0, 1]] and M_2 = [[1, 0], [-1, 1]].
-- Both readings of the half twist, s1 s2 s1 and s2 s1 s2, give [[0, 1], [-1, 0]].
example : !![(1 : ℤ), 1; 0, 1] * !![1, 0; -1, 1] * !![1, 1; 0, 1] = !![0, 1; -1, 0] := by
  decide
example : !![(1 : ℤ), 0; -1, 1] * !![1, 1; 0, 1] * !![1, 0; -1, 1] = !![0, 1; -1, 0] := by
  decide
-- Neighbouring crossings do not commute: M_1 M_2 and M_2 M_1 differ.
example : !![(1 : ℤ), 1; 0, 1] * !![1, 0; -1, 1] = !![0, 1; -1, 1] := by decide
example : !![(1 : ℤ), 0; -1, 1] * !![1, 1; 0, 1] = !![1, 1; -1, 0] := by decide
-- The full twist (M_1 M_2)^3 is -I.
example : (!![(1 : ℤ), 1; 0, 1] * !![1, 0; -1, 1]) ^ 3 = -1 := by decide
-- x = M_1 M_2 M_1 has order 4: x^2 = -I is not I, and x^4 = I.
example : (!![(0 : ℤ), 1; -1, 0]) ^ 2 ≠ 1 ∧ (!![(0 : ℤ), 1; -1, 0]) ^ 4 = 1 := by decide
-- y = M_1 M_2 has order 6: y^2 and y^3 are not I, and y^6 = I.
example : (!![(0 : ℤ), 1; -1, 1]) ^ 2 ≠ 1 ∧ (!![(0 : ℤ), 1; -1, 1]) ^ 3 ≠ 1 ∧
    (!![(0 : ℤ), 1; -1, 1]) ^ 6 = 1 := by decide
-- The pure braid s1^2 at t = -1 is [[1, 2], [0, 1]], and at t = 2 is [[4, -1], [0, 1]].
example : !![(1 : ℤ), 1; 0, 1] ^ 2 = !![1, 2; 0, 1] := by decide
example : !![(-2 : ℤ), 1; 0, 1] ^ 2 = !![4, -1; 0, 1] := by decide
-- (s1 s2)^6 is I at t = -1 but 64 I at t = 2, so it is not the identity braid.
example : (!![(1 : ℤ), 1; 0, 1] * !![1, 0; -1, 1]) ^ 6 = 1 := by decide
example : (!![(-2 : ℤ), 1; 0, 1] * !![1, 0; 2, -2]) ^ 6 = !![64, 0; 0, 64] := by decide
-- S_3 has 3! = 6 shuffles.
example : Fintype.card (Equiv.Perm (Fin 3)) = Nat.factorial 3 ∧ Nat.factorial 3 = 6 := by decide

#print axioms braid_perm_onto_pure_braids_index_factorial
#print axioms braid_three_onto_SL2Z_full_twist_neg_one
#print axioms braid_three_burau_full_twist
