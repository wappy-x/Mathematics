-- Exact functors: a functor with a right adjoint keeps every cokernel and one with a left adjoint keeps every kernel, the inverse limit of the rows 0 → 3^n ℤ → ℤ → ℤ/3^n → 0 is not onto because no integer is the 3-adic number 1/2, and every small abelian category embeds exactly and fully faithfully in modules over a ring.
import Mathlib.CategoryTheory.Adjunction.Limits
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.Data.ZMod.Basic

open CategoryTheory CategoryTheory.Limits

universe u

/-- The adjoint rule: if `F` is a left adjoint of `G` between abelian categories
(arrows `F X ⟶ Y` match arrows `X ⟶ G Y`, compatibly), then `F` keeps the cokernel of every
arrow `f`, so `F (coker f) ≅ coker (F f)`, and `G` keeps the kernel of every arrow `h`, so
`G (ker h) ≅ ker (G h)`. -/
theorem left_adjoint_keeps_cokernels_right_adjoint_keeps_kernels
    {C : Type*} {D : Type*} [Category C] [Category D] [Abelian C] [Abelian D]
    {F : C ⥤ D} {G : D ⥤ C} (adj : F ⊣ G)
    {A B : C} (f : A ⟶ B) {X Y : D} (h : X ⟶ Y) :
    PreservesColimit (parallelPair f 0) F ∧ PreservesLimit (parallelPair h 0) G := by
  have := adj.leftAdjoint_preservesColimits
  have := adj.rightAdjoint_preservesLimits
  exact ⟨inferInstance, inferInstance⟩

/-- The inverse limit of the exact rows `0 → 3^n ℤ → ℤ → ℤ/3^n → 0` is not onto at the end:
the residues of `1/2` modulo `3^n` (one `x n` with `2 * x n = 1` on each clock, each reducing
to the one before) form a point of the limit of the `ℤ/3^n`, yet no integer `N` reduces to
`x n` on every clock. -/
theorem inverse_limit_of_tower_misses_three_adic_half :
    ∃ x : (n : ℕ) → ZMod (3 ^ n),
      (∀ n, ZMod.castHom (pow_dvd_pow 3 (Nat.le_succ n)) (ZMod (3 ^ n)) (x (n + 1)) = x n) ∧
      (∀ n, 2 * x n = 1) ∧
      ¬ ∃ N : ℤ, ∀ n, (N : ZMod (3 ^ n)) = x n := by
  have hx : ∀ n : ℕ, 2 * (((3 ^ n + 1) / 2 : ℕ) : ZMod (3 ^ n)) = 1 := by
    intro n
    have hodd : Odd (3 ^ n) := Odd.pow (by decide)
    have h2 : 2 * ((3 ^ n + 1) / 2) = 3 ^ n + 1 := by
      have := Nat.two_mul_div_two_of_even (n := 3 ^ n + 1) (hodd.add_one)
      omega
    have : ((2 * ((3 ^ n + 1) / 2) : ℕ) : ZMod (3 ^ n)) = ((3 ^ n + 1 : ℕ) : ZMod (3 ^ n)) := by
      rw [h2]
    push_cast at this
    have h0 : ((3 ^ n : ℕ) : ZMod (3 ^ n)) = 0 := ZMod.natCast_self _
    push_cast at h0
    rw [this, h0, zero_add]
  have uniq : ∀ (R : Type) [CommRing R] (a b : R), 2 * a = 1 → 2 * b = 1 → a = b := by
    intro R _ a b ha hb
    calc a = a * (2 * b) := by rw [hb, mul_one]
      _ = (2 * a) * b := by ring
      _ = b := by rw [ha, one_mul]
  refine ⟨fun n => (((3 ^ n + 1) / 2 : ℕ) : ZMod (3 ^ n)), ?_, hx, ?_⟩
  · intro n
    apply uniq
    · rw [← map_ofNat (ZMod.castHom (pow_dvd_pow 3 (Nat.le_succ n)) (ZMod (3 ^ n))) 2, ← map_mul,
        hx, map_one]
    · exact hx n
  · rintro ⟨N, hN⟩
    have hdvd : ∀ n : ℕ, ((3 : ℤ) ^ n) ∣ 2 * N - 1 := by
      intro n
      have := (ZMod.intCast_zmod_eq_zero_iff_dvd (2 * N - 1) (3 ^ n)).1 (by
        push_cast
        rw [hN n, hx n, sub_self])
      exact_mod_cast this
    have hne : 2 * N - 1 ≠ 0 := by omega
    have := Int.natAbs_le_of_dvd_ne_zero (hdvd (2 * N - 1).natAbs) hne
    have hlt : (2 * N - 1).natAbs < 3 ^ (2 * N - 1).natAbs :=
      Nat.lt_pow_self (by norm_num)
    rw [Int.natAbs_pow] at this
    simp at this
    omega

/-- The Freyd–Mitchell embedding theorem: for every small abelian category there is a ring `R`
and a functor into `R`-modules that is fully faithful and exact (it keeps finite limits, such as
kernels, and finite colimits, such as cokernels). -/
theorem freyd_mitchell_embedding_of_small_abelian
    (𝒜 : Type u) [SmallCategory 𝒜] [Abelian 𝒜] :
    ∃ (R : Type u) (_ : Ring R) (E : 𝒜 ⥤ ModuleCat.{u} R),
      E.Full ∧ E.Faithful ∧ PreservesFiniteLimits E ∧ PreservesFiniteColimits E := by
  exact CategoryTheory.Abelian.freyd_mitchell 𝒜

-- The residues of 1/2 on the 3-, 9-, 27- and 81-hour clocks.
example : (2 : ZMod 3) * 2 = 1 := by decide
example : (2 : ZMod 9) * 5 = 1 := by decide
example : (2 : ZMod 27) * 14 = 1 := by decide
example : (2 : ZMod 81) * 41 = 1 := by decide
-- They are compatible: 41 mod 27 = 14, 14 mod 9 = 5, 5 mod 3 = 2.
example : 41 % 27 = 14 ∧ 14 % 9 = 5 ∧ 5 % 3 = 2 := by decide
-- The formula (3^n + 1)/2 for n = 1..8.
example : (List.range' 1 8).map (fun n => (3 ^ n + 1) / 2)
    = [2, 5, 14, 41, 122, 365, 1094, 3281] := by decide
-- 41 matches 1/2 to level 4 and fails mod 243: 41 against 122.
example : 2 * 41 - 1 = 3 ^ 4 ∧ (3 ^ 5 + 1) / 2 = 122 ∧ 41 % 243 ≠ 122 := by decide
-- 3281 matches 1/2 to level 8 and fails mod 19683: 3281 against 9842.
example : 2 * 3281 - 1 = 3 ^ 8 ∧ (3 ^ 9 + 1) / 2 = 9842 ∧ 3281 % 19683 ≠ 9842 := by norm_num
-- The gaps between the lifts are 3, 9, 27, 81.
example : [5 - 2, 14 - 5, 41 - 14, 122 - 41] = [3, 9, 27, 81] := by decide
-- Times 4 on Z/6 has image {0, 2, 4}, so its cokernel has 6 / 3 = 2 elements = gcd(4, 6).
example : (Finset.univ.image (fun u : ZMod 6 => 4 * u)) = {0, 2, 4} := by decide
example : 6 / 3 = Nat.gcd 4 6 ∧ Nat.gcd 4 6 = 2 := by decide
-- Arrows Z → Hom(Z/6, Z/c) killing 4, for c = 1..12.
example : (List.range' 1 12).map
    (fun c => ((Finset.range c).filter (fun t => 6 * t % c = 0 ∧ 4 * t % c = 0)).card)
    = [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2] := by decide
-- Hom(Z/6, Z/4) has 2 elements.
example : ((Finset.range 4).filter (fun t => 6 * t % 4 = 0)).card = 2 := by decide

#print axioms left_adjoint_keeps_cokernels_right_adjoint_keeps_kernels
#print axioms inverse_limit_of_tower_misses_three_adic_half
#print axioms freyd_mitchell_embedding_of_small_abelian
