-- Weight multiplicities: for sl(3), Kostant's partition count P(n₁α₁ + n₂α₂) is min(n₁, n₂) + 1 and 0 off the cone of positive roots, Kostant's signed sum gives 1 at every dominant top weight, and his sum reproduces the card's multiplicities 1, 2, 3 of V(2, 2), which also satisfy Freudenthal's recursion.
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Module.Prod
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Weights of sl(3) are pairs of whole numbers in fundamental-weight coordinates, as on the card.
The positive roots are α₁ = (2, -1), α₂ = (-1, 2) and α₁ + α₂ = (1, 1); ρ = (1, 1). -/

namespace Sl3Weights

/-- The simple root α₁ = (2, -1). -/
def α₁ : ℤ × ℤ := (2, -1)
/-- The simple root α₂ = (-1, 2). -/
def α₂ : ℤ × ℤ := (-1, 2)
/-- The half-sum of positive roots, ρ = (1, 1). -/
def ρ : ℤ × ℤ := (1, 1)

/-- Kostant's partition count P(ν): the number of ways to write ν as a sum of positive roots,
order ignored, i.e. the number of triples (c₁, c₂, c₃) of whole numbers with
c₁ α₁ + c₂ α₂ + c₃ (α₁ + α₂) = ν. -/
noncomputable def kostantP (ν : ℤ × ℤ) : ℕ :=
  Set.ncard {c : ℕ × ℕ × ℕ |
    (c.1 : ℤ) • α₁ + (c.2.1 : ℤ) • α₂ + (c.2.2 : ℤ) • (α₁ + α₂) = ν}

/-- The simple reflection s₁(μ) = (-μ₁, μ₁ + μ₂). -/
def s₁ (μ : ℤ × ℤ) : ℤ × ℤ := (-μ.1, μ.1 + μ.2)
/-- The simple reflection s₂(μ) = (μ₁ + μ₂, -μ₂). -/
def s₂ (μ : ℤ × ℤ) : ℤ × ℤ := (μ.1 + μ.2, -μ.2)

/-- The six members of the Weyl group e, s₁, s₂, s₁s₂, s₂s₁, s₁s₂s₁, each with its sign ε(w). -/
def weylGroup : List ((ℤ × ℤ → ℤ × ℤ) × ℤ) :=
  [(id, 1), (s₁, -1), (s₂, -1), (s₁ ∘ s₂, 1), (s₂ ∘ s₁, 1), (s₁ ∘ s₂ ∘ s₁, -1)]

/-- Kostant's signed sum Σ_{w ∈ W} ε(w) P(w(λ + ρ) - (μ + ρ)), for a given partition count P. -/
def kostantSum (P : ℤ × ℤ → ℤ) (lam μ : ℤ × ℤ) : ℤ :=
  (weylGroup.map fun w => w.2 * P (w.1 (lam + ρ) - (μ + ρ))).sum

/-- Membership in the partition set, in coordinates. -/
theorem kostantP_mem_iff (c : ℕ × ℕ × ℕ) (ν : ℤ × ℤ) :
    (c.1 : ℤ) • α₁ + (c.2.1 : ℤ) • α₂ + (c.2.2 : ℤ) • (α₁ + α₂) = ν ↔
      2 * ((c.1 : ℤ) + c.2.2) - ((c.2.1 : ℤ) + c.2.2) = ν.1 ∧
      -((c.1 : ℤ) + c.2.2) + 2 * ((c.2.1 : ℤ) + c.2.2) = ν.2 := by
  obtain ⟨ν1, ν2⟩ := ν
  simp only [α₁, α₂, Prod.ext_iff, Prod.smul_mk, Prod.mk_add_mk,
    smul_eq_mul]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> omega

/-- If ν is not a whole-number combination of the simple roots, the partition count is 0. -/
theorem kostantP_eq_zero_of (ν : ℤ × ℤ)
    (h : ∀ x y : ℤ, 0 ≤ x → 0 ≤ y → 2 * x - y = ν.1 → -x + 2 * y = ν.2 → False) :
    kostantP ν = 0 := by
  unfold kostantP
  have hempty : {c : ℕ × ℕ × ℕ |
      (c.1 : ℤ) • α₁ + (c.2.1 : ℤ) • α₂ + (c.2.2 : ℤ) • (α₁ + α₂) = ν} = ∅ := by
    refine Set.eq_empty_of_forall_notMem fun c hc => ?_
    obtain ⟨h1, h2⟩ := (kostantP_mem_iff c ν).mp hc
    exact h _ _ (by positivity) (by positivity) h1 h2
  rw [hempty, Set.ncard_empty]

/-- **Kostant's partition count for sl(3).** If ν = n₁α₁ + n₂α₂ with n₁, n₂ whole numbers
at least 0, the number of ways to write ν as a sum of positive roots is min(n₁, n₂) + 1:
choose how many copies of α₁ + α₂ to use, from 0 up to min(n₁, n₂); the rest is forced. -/
theorem kostant_partition_count_sl3 (n₁ n₂ : ℕ) :
    kostantP ((n₁ : ℤ) • α₁ + (n₂ : ℤ) • α₂) = min n₁ n₂ + 1 := by
  unfold kostantP
  have hset : {c : ℕ × ℕ × ℕ |
      (c.1 : ℤ) • α₁ + (c.2.1 : ℤ) • α₂ + (c.2.2 : ℤ) • (α₁ + α₂) =
        (n₁ : ℤ) • α₁ + (n₂ : ℤ) • α₂} =
      ↑((Finset.range (min n₁ n₂ + 1)).image fun k => (n₁ - k, n₂ - k, k)) := by
    ext ⟨c1, c2, c3⟩
    simp only [Set.mem_ofPred_eq, Finset.coe_image, Finset.coe_range,
      Set.mem_image, Set.mem_Iio, Prod.mk.injEq, α₁, α₂, Prod.smul_mk, Prod.mk_add_mk,
      smul_eq_mul]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨c3, ?_, ?_, ?_, rfl⟩ <;> omega
    · rintro ⟨k, hk, rfl, rfl, rfl⟩
      constructor <;> omega
  rw [hset, Set.ncard_coe_finset, Finset.card_image_of_injective, Finset.card_range]
  intro k l hkl
  simp only [Prod.mk.injEq] at hkl
  exact hkl.2.2

/-- The partition count is 0 when ν is not n₁α₁ + n₂α₂ with n₁, n₂ whole numbers at least 0. -/
theorem kostant_partition_count_sl3_eq_zero (ν : ℤ × ℤ)
    (h : ¬ ∃ n₁ n₂ : ℕ, ν = (n₁ : ℤ) • α₁ + (n₂ : ℤ) • α₂) :
    kostantP ν = 0 := by
  apply kostantP_eq_zero_of
  intro x y hx hy h1 h2
  apply h
  refine ⟨x.toNat, y.toNat, ?_⟩
  obtain ⟨ν1, ν2⟩ := ν
  simp only [α₁, α₂, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq] at h1 h2 ⊢
  constructor <;> omega

/-- **Kostant's formula at the top.** For a dominant integral top weight λ = (a, b), with a and b
whole numbers at least 0, Kostant's signed sum gives multiplicity 1 at λ itself. -/
theorem kostant_sum_top_weight (a b : ℕ) :
    kostantSum (fun ν => (kostantP ν : ℤ)) ((a : ℤ), (b : ℤ)) ((a : ℤ), (b : ℤ)) = 1 := by
  have h0 : kostantP 0 = 1 := by
    have := kostant_partition_count_sl3 0 0
    simpa using this
  simp only [kostantSum, weylGroup, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    id, sub_self, h0]
  rw [kostantP_eq_zero_of, kostantP_eq_zero_of, kostantP_eq_zero_of, kostantP_eq_zero_of,
    kostantP_eq_zero_of]
  · norm_num
  all_goals
    intro x y hx hy h1 h2
    simp only [Function.comp, s₁, s₂, ρ, Prod.fst_sub, Prod.snd_sub, Prod.fst_add,
      Prod.snd_add] at h1 h2
    omega

/-! ### The card's worked numbers

`sl3P` is the card's closed form for P, which the two theorems above justify: write
ν = n₁α₁ + n₂α₂, so n₁ = (2ν₁ + ν₂)/3 and n₂ = (ν₁ + 2ν₂)/3. -/

/-- The closed form P(n₁α₁ + n₂α₂) = min(n₁, n₂) + 1 for whole n₁, n₂ ≥ 0, and 0 otherwise. -/
def sl3P (ν : ℤ × ℤ) : ℤ :=
  if (2 * ν.1 + ν.2) % 3 = 0 ∧ 0 ≤ 2 * ν.1 + ν.2 ∧ 0 ≤ ν.1 + 2 * ν.2 then
    min ((2 * ν.1 + ν.2) / 3) ((ν.1 + 2 * ν.2) / 3) + 1
  else 0

/-- Kostant's multiplicity with the closed-form partition count. -/
def kostantMult (lam μ : ℤ × ℤ) : ℤ := kostantSum sl3P lam μ

/-- Three times the card's inner product: (u, v) = (2u₁v₁ + u₁v₂ + u₂v₁ + 2u₂v₂)/3. -/
def ip3 (u v : ℤ × ℤ) : ℤ := 2 * u.1 * v.1 + u.1 * v.2 + u.2 * v.1 + 2 * u.2 * v.2

/-- Three times Freudenthal's left side, (|λ+ρ|² - |μ+ρ|²) m(μ), with m from Kostant. -/
def freudenthalLHS (lam μ : ℤ × ℤ) : ℤ :=
  (ip3 (lam + ρ) (lam + ρ) - ip3 (μ + ρ) (μ + ρ)) * kostantMult lam μ

/-- Three times Freudenthal's right side, 2 Σ_{α>0} Σ_{k=1}^{6} m(μ+kα)(μ+kα, α), with m from
Kostant; six steps cover every root string of V(2, 2). -/
def freudenthalRHS (lam μ : ℤ × ℤ) : ℤ :=
  2 * (([α₁, α₂, α₁ + α₂].map fun α =>
    ((List.range 6).map fun j =>
      let v := μ + ((j + 1 : ℕ) : ℤ) • α
      kostantMult lam v * ip3 v α).sum).sum)

-- P(2α₁ + 2α₂) = 3 at the centre of V(2, 2); P(4α₁ + 4α₂) = 5, P(α₁ + 4α₂) = P(4α₁ + α₂) = 2.
example : sl3P ((2 : ℤ) • α₁ + (2 : ℤ) • α₂) = 3 := by decide
example : sl3P ((4 : ℤ) • α₁ + (4 : ℤ) • α₂) = 5 := by decide
example : sl3P ((1 : ℤ) • α₁ + (4 : ℤ) • α₂) = 2 := by decide
example : sl3P ((4 : ℤ) • α₁ + (1 : ℤ) • α₂) = 2 := by decide

-- V(2, 2): multiplicity 1 at the top (2, 2), at (3, 0), (0, 3) and the lowest weight (-2, -2),
-- 2 on the hexagon point (1, 1), 3 at the centre (0, 0).
example : kostantMult (2, 2) (2, 2) = 1 := by decide
example : kostantMult (2, 2) (3, 0) = 1 := by decide
example : kostantMult (2, 2) (0, 3) = 1 := by decide
example : kostantMult (2, 2) (1, 1) = 2 := by decide
example : kostantMult (2, 2) (0, 0) = 3 := by decide
example : kostantMult (2, 2) (-2, -2) = 1 := by decide

-- The 19 weights of V(2, 2) carry 27 states in all; the box -6..6 holds every weight.
set_option maxRecDepth 20000 in
example : (((List.range 13).flatMap fun i => (List.range 13).map fun j =>
    kostantMult (2, 2) ((i : ℤ) - 6, (j : ℤ) - 6))).sum = 27 := by decide
set_option maxRecDepth 20000 in
example : (((List.range 13).flatMap fun i => (List.range 13).map fun j =>
    if kostantMult (2, 2) ((i : ℤ) - 6, (j : ℤ) - 6) ≠ 0 then 1 else 0)).sum = 19 := by decide

-- Weyl's dimension formula (a + 1)(b + 1)(a + b + 2)/2 for V(2, 2).
example : (2 + 1) * (2 + 1) * (2 + 2 + 2) / 2 = 27 := by norm_num

-- |λ + ρ|² = 18 and |ρ|² = 2 (times 3), so the Casimir value on V(2, 2) is 18 - 2 = 16.
example : ip3 ((2, 2) + ρ) ((2, 2) + ρ) = 3 * 18 ∧ ip3 ρ ρ = 3 * 2 := by decide

-- Freudenthal's recursion holds on Kostant's numbers at (3, 0), (1, 1) and (0, 0):
-- 4 · 1 = 2 · 2, 10 · 2 = 20, 16 · 3 = 48 (all times 3).
example : freudenthalLHS (2, 2) (3, 0) = freudenthalRHS (2, 2) (3, 0) := by decide
example : freudenthalLHS (2, 2) (1, 1) = freudenthalRHS (2, 2) (1, 1) := by decide
example : freudenthalLHS (2, 2) (0, 0) = freudenthalRHS (2, 2) (0, 0) := by decide
example : freudenthalLHS (2, 2) (0, 0) = 3 * 48 := by decide

-- The gluons V(1, 1): the zero weight has multiplicity 2.
example : kostantMult (1, 1) (0, 0) = 2 := by decide

-- What breaks: the top weight (-1, 0) is not dominant, and Kostant's sum gives 0 there, not 1.
example : kostantMult (-1, 0) (-1, 0) = 0 := by decide

end Sl3Weights

open Sl3Weights

#print axioms kostantP_mem_iff
#print axioms kostantP_eq_zero_of
#print axioms kostant_partition_count_sl3
#print axioms kostant_partition_count_sl3_eq_zero
#print axioms kostant_sum_top_weight
