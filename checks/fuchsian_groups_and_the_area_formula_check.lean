-- Fuchsian groups: Gauss-Bonnet on a tile with cone, cusp and ordinary vertex cycles gives area 2π(2g − 2 + Σ(1 − 1/mᵢ) + s), the least positive bracket is 1/42 at (0; 2, 3, 7), and so a closed surface of genus g ≥ 2 has at most 84(g − 1) orientation-keeping symmetries.
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic

open Finset Real

namespace FuchsianArea

/-! ### How the card's objects are written here

Mathlib has no area of a quotient `Γ\ℍ²`, no Dirichlet polygon and no Gauss-Bonnet for
hyperbolic polygons, so the geometry is taken as the card's Steps 3 to 5 hand it over, and
what Lean checks is the exact part.

* A tile has `n` corners `Fin n` with angles `θ : Fin n → ℝ` (radians). Gluing paired sides
  sorts the corners into `k` vertex cycles, `cyc : Fin n → Fin k`.
* Each cycle `j` has an order `ord j : ℕ`: `0` for a cusp (angles add to 0), `1` for an
  ordinary point (angles add to `2π`), and `m ≥ 2` for a cone point of order `m` (angles add
  to `2π/m`), as in Step 3.
* Euler's count (Step 4) for one face, `n/2` edges and `k` vertices: `2 - 2g = k - n/2 + 1`.
* Gauss-Bonnet with curvature −1 (Step 5): the tile's area is `(n - 2)π - Σ θ`.
* A signature `(g; m₁, …, m_r; s)` is a genus `g : ℕ`, cone orders `m : Fin r → ℕ` with every
  `mᵢ ≥ 2`, and a number of cusps `s : ℕ`. Its bracket is `2g - 2 + Σᵢ (1 - 1/mᵢ) + s`, and
  the area formula says the quotient's area is `2π` times the bracket. -/

lemma one_div_nat_le {k m : ℕ} (hk : 0 < k) (h : k ≤ m) : (1 : ℝ) / m ≤ 1 / k :=
  one_div_le_one_div_of_le (by exact_mod_cast hk) (by exact_mod_cast h)

lemma one_div_nat_pos {m : ℕ} (hm : 2 ≤ m) : (0 : ℝ) < 1 / m := by
  have : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  positivity

lemma bracket_two (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (h : (0 : ℝ) < 1 - 1 / a - 1 / b) : 1 / 6 ≤ (1 : ℝ) - 1 / a - 1 / b := by
  rcases (show a = 2 ∨ 3 ≤ a by omega) with rfl | ha3 <;>
    rcases (show b = 2 ∨ 3 ≤ b by omega) with rfl | hb3
  · norm_num at h
  · have := one_div_nat_le (by norm_num) hb3; push_cast at *; linarith
  · have := one_div_nat_le (by norm_num) ha3; push_cast at *; linarith
  · have := one_div_nat_le (by norm_num) ha3; have := one_div_nat_le (by norm_num) hb3
    push_cast at *; linarith

lemma bracket_four (a b c d : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) (hd : 2 ≤ d)
    (h : (0 : ℝ) < 2 - 1 / a - 1 / b - 1 / c - 1 / d) :
    1 / 6 ≤ (2 : ℝ) - 1 / a - 1 / b - 1 / c - 1 / d := by
  have h2a := one_div_nat_le (by norm_num) ha
  have h2b := one_div_nat_le (by norm_num) hb
  have h2c := one_div_nat_le (by norm_num) hc
  have h2d := one_div_nat_le (by norm_num) hd
  rcases (show a = 2 ∨ 3 ≤ a by omega) with rfl | ha3
  · rcases (show b = 2 ∨ 3 ≤ b by omega) with rfl | hb3
    · rcases (show c = 2 ∨ 3 ≤ c by omega) with rfl | hc3
      · rcases (show d = 2 ∨ 3 ≤ d by omega) with rfl | hd3
        · norm_num at h
        · have := one_div_nat_le (by norm_num) hd3; push_cast at *; linarith
      · have := one_div_nat_le (by norm_num) hc3; push_cast at *; linarith
    · have := one_div_nat_le (by norm_num) hb3; push_cast at *; linarith
  · have := one_div_nat_le (by norm_num) ha3; push_cast at *; linarith

lemma bracket_three_sorted (a b c : ℕ) (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (h : (0 : ℝ) < 1 - 1 / a - 1 / b - 1 / c) : 1 / 42 ≤ (1 : ℝ) - 1 / a - 1 / b - 1 / c := by
  have hc0 := one_div_nat_pos (show 2 ≤ c by omega)
  rcases (show a = 2 ∨ a = 3 ∨ 4 ≤ a by omega) with rfl | rfl | ha4
  · rcases (show b = 2 ∨ b = 3 ∨ b = 4 ∨ 5 ≤ b by omega) with rfl | rfl | rfl | hb5
    · push_cast at *; linarith
    · rcases (show c ≤ 6 ∨ 7 ≤ c by omega) with hc6 | hc7
      · interval_cases c <;> norm_num at h
      · have := one_div_nat_le (by norm_num) hc7; push_cast at *; linarith
    · rcases (show c = 4 ∨ 5 ≤ c by omega) with rfl | hc5
      · norm_num at h
      · have := one_div_nat_le (by norm_num) hc5; push_cast at *; linarith
    · have := one_div_nat_le (by norm_num) hb5
      have := one_div_nat_le (by norm_num) (hb5.trans hbc); push_cast at *; linarith
  · rcases (show b = 3 ∨ 4 ≤ b by omega) with rfl | hb4
    · rcases (show c = 3 ∨ 4 ≤ c by omega) with rfl | hc4
      · norm_num at h
      · have := one_div_nat_le (by norm_num) hc4; push_cast at *; linarith
    · have := one_div_nat_le (by norm_num) hb4
      have := one_div_nat_le (by norm_num) (hb4.trans hbc); push_cast at *; linarith
  · have := one_div_nat_le (by norm_num) ha4
    have := one_div_nat_le (by norm_num) (ha4.trans hab)
    have := one_div_nat_le (by norm_num) ((ha4.trans hab).trans hbc); linarith

lemma bracket_three (a b c : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (h : (0 : ℝ) < 1 - 1 / a - 1 / b - 1 / c) : 1 / 42 ≤ (1 : ℝ) - 1 / a - 1 / b - 1 / c := by
  rcases le_total a b with h1 | h1 <;> rcases le_total b c with h2 | h2 <;>
    rcases le_total a c with h3 | h3 <;>
    first
    | linarith [bracket_three_sorted a b c (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted a c b (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted b a c (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted b c a (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted c a b (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted c b a (by omega) (by omega) (by omega) (by linarith)]

#print axioms one_div_nat_le
#print axioms one_div_nat_pos
#print axioms bracket_two
#print axioms bracket_four
#print axioms bracket_three_sorted
#print axioms bracket_three

/-- The area formula, from Gauss-Bonnet (Steps 3 to 5 and the detailed proof). Take a tile with
`n` corners of angles `θ`, whose corners glue into `k` vertex cycles. Each cusp cycle has
angles adding to 0, and each other cycle `j` has angles adding to `2π / ord j`, where `ord j`
is the order of the turn fixing that corner (1 for an ordinary point). If Euler's count gives
genus `g`, so that `2 - 2g = k - n/2 + 1`, then the Gauss-Bonnet area `(n - 2)π - Σ θ` equals
`2π(2g - 2 + Σ(1 - 1/mᵢ) + s)`, the sum running over the cone cycles (order at least 2) and
`s` counting the cusps. The ordinary cycles cancel. -/
theorem area_formula_from_gauss_bonnet (n k g : ℕ) (θ : Fin n → ℝ) (cyc : Fin n → Fin k)
    (ord : Fin k → ℕ)
    (hcycle : ∀ j : Fin k, (∑ v ∈ univ.filter (fun v => cyc v = j), θ v) =
      if ord j = 0 then 0 else 2 * π / ord j)
    (heuler : (2 : ℝ) - 2 * g = k - (n : ℝ) / 2 + 1) :
    ((n : ℝ) - 2) * π - ∑ v, θ v =
      2 * π * (2 * g - 2
        + ∑ j ∈ univ.filter (fun j => 2 ≤ ord j), (1 - 1 / (ord j : ℝ))
        + (univ.filter (fun j => ord j = 0)).card) := by
  have hsum : ∑ v, θ v = ∑ j, (if ord j = 0 then (0 : ℝ) else 2 * π / ord j) := by
    rw [← Finset.sum_fiberwise univ cyc θ]
    exact Finset.sum_congr rfl (fun j _ => hcycle j)
  have hterm : ∀ j, (if ord j = 0 then (0 : ℝ) else 2 * π / ord j) =
      2 * π - 2 * π * (if 2 ≤ ord j then 1 - 1 / (ord j : ℝ) else 0)
        - 2 * π * (if ord j = 0 then 1 else 0) := by
    intro j
    rcases (show ord j = 0 ∨ ord j = 1 ∨ 2 ≤ ord j by omega) with h0 | h1 | h2
    · simp [h0]
    · simp [h1]
    · have hne : ord j ≠ 0 := by omega
      have hr : (ord j : ℝ) ≠ 0 := by exact_mod_cast hne
      simp only [hne, h2, ite_false, ite_true]
      field_simp
      ring
  have e1 : ∑ j, 2 * π * (if 2 ≤ ord j then 1 - 1 / (ord j : ℝ) else 0) =
      2 * π * ∑ j ∈ univ.filter (fun j => 2 ≤ ord j), (1 - 1 / (ord j : ℝ)) := by
    rw [Finset.sum_filter, Finset.mul_sum]
  have e2 : ∑ j, 2 * π * (if ord j = 0 then (1 : ℝ) else 0) =
      2 * π * ((univ.filter (fun j => ord j = 0)).card : ℝ) := by
    rw [Finset.natCast_card_filter, Finset.mul_sum]
  rw [hsum, Finset.sum_congr rfl (fun j _ => hterm j), Finset.sum_sub_distrib,
    Finset.sum_sub_distrib, e1, e2, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  linear_combination (2 * π) * heuler

/-- The smallest positive bracket (Step 6). For every signature `(g; m₁, …, m_r; s)` with cone
orders `mᵢ ≥ 2`, if the bracket `2g - 2 + Σ(1 - 1/mᵢ) + s` is positive then it is at least
`1/42`, and the value `1/42` is attained by `(0; 2, 3, 7; 0)`. So no quotient of the
hyperbolic plane by a discrete group has area below `2π/42 = π/21`. -/
theorem least_positive_bracket (g r s : ℕ) (m : Fin r → ℕ) (hm : ∀ i, 2 ≤ m i)
    (hpos : 0 < 2 * (g : ℝ) - 2 + ∑ i, (1 - 1 / (m i : ℝ)) + s) :
    1 / 42 ≤ 2 * (g : ℝ) - 2 + ∑ i, (1 - 1 / (m i : ℝ)) + s ∧
      2 * ((0 : ℕ) : ℝ) - 2 + ∑ i : Fin 3, (1 - 1 / ((![2, 3, 7] : Fin 3 → ℕ) i : ℝ))
        + ((0 : ℕ) : ℝ) = 1 / 42 := by
  refine ⟨?_, by norm_num [Fin.sum_univ_three]⟩
  have hterm : ∀ i, (1 : ℝ) / 2 ≤ 1 - 1 / (m i : ℝ) := by
    intro i
    have := one_div_nat_le (by norm_num) (hm i)
    push_cast at this
    linarith
  by_cases hbig : 5 ≤ 4 * g + 2 * s + r
  · have hT : (r : ℝ) * (1 / 2) ≤ ∑ i, (1 - 1 / (m i : ℝ)) := by
      have := Finset.sum_le_sum (fun i (_ : i ∈ (univ : Finset (Fin r))) => hterm i)
      simpa [Finset.sum_const, Finset.card_univ, Fintype.card_fin] using this
    have h5 : (5 : ℝ) ≤ 4 * g + 2 * s + r := by exact_mod_cast hbig
    linarith
  · push Not at hbig
    rcases (show (g = 0 ∧ s = 0 ∧ r ≤ 4) ∨ (g = 0 ∧ s = 1 ∧ r ≤ 2) ∨ (g = 0 ∧ s = 2 ∧ r = 0)
        ∨ (g = 1 ∧ s = 0 ∧ r = 0) by omega) with ⟨rfl, rfl, hr⟩ | ⟨rfl, rfl, hr⟩ |
        ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
    · interval_cases r
      · simp only [Fin.sum_univ_zero, Nat.cast_zero] at hpos; linarith
      · have := one_div_nat_pos (hm 0)
        simp only [Fin.sum_univ_one, Nat.cast_zero] at hpos ⊢; linarith
      · have := one_div_nat_pos (hm 0); have := one_div_nat_pos (hm 1)
        simp only [Fin.sum_univ_two, Nat.cast_zero] at hpos ⊢; linarith
      · have := bracket_three (m 0) (m 1) (m 2) (hm 0) (hm 1) (hm 2)
          (by simp only [Fin.sum_univ_three, Nat.cast_zero] at hpos; linarith)
        simp only [Fin.sum_univ_three, Nat.cast_zero]; linarith
      · have := bracket_four (m 0) (m 1) (m 2) (m 3) (hm 0) (hm 1) (hm 2) (hm 3)
          (by simp only [Fin.sum_univ_four, Nat.cast_zero] at hpos; linarith)
        simp only [Fin.sum_univ_four, Nat.cast_zero]; linarith
    · interval_cases r
      · simp only [Fin.sum_univ_zero, Nat.cast_zero, Nat.cast_one] at hpos; linarith
      · have := one_div_nat_pos (hm 0)
        simp only [Fin.sum_univ_one, Nat.cast_zero, Nat.cast_one] at hpos ⊢; linarith
      · have := bracket_two (m 0) (m 1) (hm 0) (hm 1)
          (by simp only [Fin.sum_univ_two, Nat.cast_zero, Nat.cast_one] at hpos; linarith)
        simp only [Fin.sum_univ_two, Nat.cast_zero, Nat.cast_one]; linarith
    · simp only [Fin.sum_univ_zero, Nat.cast_zero, Nat.cast_ofNat] at hpos; norm_num at hpos
    · simp only [Fin.sum_univ_zero, Nat.cast_zero, Nat.cast_one] at hpos; norm_num at hpos

/-- Hurwitz's bound (Step 7, the counting). A closed surface of genus `g ≥ 2` has area
`2π(2g - 2)`. If `N` symmetries fold it onto a quotient of signature `(h; m₁, …, m_r; s)`
(cone orders `mᵢ ≥ 2`), so that the surface's area is `N` times the quotient's area
`2π(2h - 2 + Σ(1 - 1/mᵢ) + s)`, then `N ≤ 84(g - 1)`. -/
theorem hurwitz_bound (g : ℕ) (hg : 2 ≤ g) (N h r s : ℕ) (m : Fin r → ℕ) (hm : ∀ i, 2 ≤ m i)
    (harea : (N : ℝ) * (2 * π * (2 * (h : ℝ) - 2 + ∑ i, (1 - 1 / (m i : ℝ)) + s)) =
      2 * π * (2 * (g : ℝ) - 2)) :
    N ≤ 84 * (g - 1) := by
  set B : ℝ := 2 * (h : ℝ) - 2 + ∑ i, (1 - 1 / (m i : ℝ)) + s with hBdef
  have hg2 : (2 : ℝ) ≤ g := by exact_mod_cast hg
  have hπ : (2 * π) ≠ 0 := by positivity
  have hNB : (N : ℝ) * B = 2 * g - 2 := by
    apply mul_left_cancel₀ hπ
    linear_combination harea
  have hBpos : 0 < B := by
    by_contra hle
    push Not at hle
    have := mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg N) hle
    linarith
  have hB42 := (least_positive_bracket h r s m hm hBpos).1
  have hmul := mul_le_mul_of_nonneg_left hB42 (Nat.cast_nonneg (α := ℝ) N)
  have hN : (N : ℝ) ≤ ((84 * (g - 1) : ℕ) : ℝ) := by
    push_cast [Nat.cast_sub (show 1 ≤ g by omega)]
    linarith
  exact_mod_cast hN

/-! ### The card's worked numbers -/

-- The modular group, signature (0; 2, 3; 1): bracket −2 + 1/2 + 2/3 + 1 = 1/6, area π/3.
example : (2 * 0 - 2 + ((1 - 1 / 2) + (1 - 1 / 3)) + 1 : ℚ) = 1 / 6 := by norm_num
-- The modular tile by Gauss-Bonnet: angles 0, π/3, π, π/3, so (4 − 2)π − 5π/3 = π/3.
example : ((4 - 2) - (0 + 1 / 3 + 1 + 1 / 3) : ℚ) = 1 / 3 := by norm_num
-- Its cycles {∞}, {two side corners}, {i}: 2 − 2g = 3 − 4/2 + 1 = 2, so g = 0.
example : (3 - 4 / 2 + 1 : ℤ) = 2 - 2 * 0 := by norm_num
-- The (2, 3, 7) group: bracket −2 + 1/2 + 2/3 + 6/7 = 1/42, area π/21.
example : (-2 + 1 / 2 + 2 / 3 + 6 / 7 : ℚ) = 1 / 42 := by norm_num
-- The kite: angles 2π/7, π/2, 2π/3, π/2 add to 41π/21, and (4 − 2)π − 41π/21 = π/21.
example : (2 / 7 + 1 / 2 + 2 / 3 + 1 / 2 : ℚ) = 41 / 21 ∧ ((4 - 2) - 41 / 21 : ℚ) = 1 / 21 := by
  norm_num
-- The next brackets: (2, 3, 8) gives 1/24 and (2, 4, 5) gives 1/20.
example : (1 - 1 / 2 - 1 / 3 - 1 / 8 : ℚ) = 1 / 24 ∧ (1 - 1 / 2 - 1 / 4 - 1 / 5 : ℚ) = 1 / 20 := by
  norm_num
-- The genus-2 octagon: eight angles π/4, area (8 − 2)π − 2π = 4π = 2π(2·2 − 2).
example : ((8 - 2) - 8 * (1 / 4) : ℚ) = 2 * (2 * 2 - 2) := by norm_num
-- Genus 3: area 8π over π/21 gives 168 = 84(3 − 1); the bound at genus 2, 3, 7.
example : (2 * (2 * 3 - 2) : ℚ) / (2 / 42) = 168 ∧ 84 * (3 - 1) = 168 := by norm_num
example : [2, 3, 7].map (fun g => 84 * (g - 1)) = [84, 168, 504] := by decide
-- Γ(7): 168 tiles of area π/3 make 56π = 2π(2·3 − 2 + 24), genus 3 with 24 cusps.
example : (168 * (1 / 3) : ℚ) = 2 * (2 * 3 - 2 + 24) := by norm_num
-- Γ(2): 6 tiles of area π/3 make 2π = 2π(−2 + 3), signature (0; ∞, ∞, ∞).
example : (6 * (1 / 3) : ℚ) = 2 * (-2 + 3) := by norm_num
-- SL(2, ℤ/2) has 6 elements, the index of Γ(2).
example : Fintype.card (Matrix.SpecialLinearGroup (Fin 2) (ZMod 2)) = 6 := by decide
-- Mod 7, x = [[0, 6], [1, 0]] and y = [[0, 6], [1, 1]] have x² = −I, y³ = −I and (xy)⁷ = −I,
-- so as motions in PSL(2, 7) they have orders 2, 3 and 7.
example : (!![0, 6; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 7)) ^ 2 = -1 := by decide
example : (!![0, 6; 1, 1] : Matrix (Fin 2) (Fin 2) (ZMod 7)) ^ 3 = -1 := by decide
example : ((!![0, 6; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 7)) * !![0, 6; 1, 1]) ^ 7 = -1 := by
  decide
-- Hurwitz at genus 1 reads 84(1 − 1) = 0.
example : 84 * (1 - 1) = 0 := by decide

#print axioms area_formula_from_gauss_bonnet
#print axioms least_positive_bracket
#print axioms hurwitz_bound

end FuchsianArea
