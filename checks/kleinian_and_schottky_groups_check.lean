-- Kleinian and Schottky groups: Mobius maps that pair off disjoint discs of the Riemann sphere, each sending the outside of one disc onto its partner's closed disc, generate a free discrete group, and the free group on two letters has 4 * 3^(n-1) reduced words of length n.
import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Set.Card

open Matrix OnePoint Complex

/-- Ping-pong for the circle pairing: every reduced word with first letter `x` sends `∞` into the
closed disc of `x`. -/
theorem schottky_ping_pong {ι : Type*} (g : ι → SpecialLinearGroup (Fin 2) ℂ)
    (c : ι × Bool → ℂ) (r : ι × Bool → ℝ)
    (hdisj : Pairwise fun x y => Disjoint (Metric.closedBall (c x) (r x))
      (Metric.closedBall (c y) (r y)))
    (hpair : ∀ i, (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) ''
        ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ =
      (↑) '' Metric.closedBall (c (i, true)) (r (i, true))) :
    ∀ (L : List (ι × Bool)), FreeGroup.IsReduced L → ∀ x, L.head? = Option.some x →
      (FreeGroup.lift (fun i =>
        MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i)))
        (FreeGroup.mk L)) ∞ ∈
        ((↑) '' Metric.closedBall (c x) (r x) : Set (OnePoint ℂ)) := by
  set F := fun i => MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i))
    with hF
  set D : ι × Bool → Set (OnePoint ℂ) := fun x => (↑) '' Metric.closedBall (c x) (r x) with hD
  have hFapp : ∀ i p, F i p = SpecialLinearGroup.toGL (g i) • p := fun _ _ => rfl
  have hinf : ∀ x, (∞ : OnePoint ℂ) ∉ D x := by
    intro x h
    obtain ⟨z, -, hz⟩ := h
    exact OnePoint.coe_ne_infty z hz
  have hDdisj : ∀ x y, x ≠ y → Disjoint (D x) (D y) := by
    intro x y hxy
    exact (Set.disjoint_image_iff OnePoint.coe_injective).mpr (hdisj hxy)
  -- one letter
  have hletter : ∀ x : ι × Bool, ∀ p : OnePoint ℂ, p ∉ D (x.1, !x.2) →
      (cond x.2 (F x.1) (F x.1)⁻¹) p ∈ D x := by
    rintro ⟨i, b⟩ p hp
    cases b with
    | true =>
      simp only [Bool.cond_true]
      have hp' : p ∈ ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ := by
        rintro ⟨z, hz, rfl⟩
        exact hp ⟨z, Metric.ball_subset_closedBall hz, rfl⟩
      have := Set.mem_image_of_mem (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) hp'
      rw [hpair i] at this
      rw [hFapp]
      exact this
    | false =>
      simp only [Bool.cond_false]
      set q := (F i)⁻¹ p with hq
      have hpq : F i q = p := by simp [hq]
      by_contra hcon
      apply hp
      have hq' : q ∈ ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ := by
        rintro ⟨z, hz, hzq⟩
        exact hcon ⟨z, Metric.ball_subset_closedBall hz, hzq⟩
      have := Set.mem_image_of_mem (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) hq'
      rw [hpair i] at this
      rw [← hpq, hFapp]
      exact this
  intro L
  induction L with
  | nil => intro _ x hx; simp at hx
  | cons x L ih =>
    intro hred y hy
    simp only [List.head?_cons, Option.some.injEq] at hy
    subst hy
    rw [FreeGroup.lift_mk, List.map_cons, List.prod_cons, Equiv.Perm.mul_apply,
      ← FreeGroup.lift_mk]
    apply hletter
    cases L with
    | nil =>
      have h1 : FreeGroup.mk ([] : List (ι × Bool)) = 1 := rfl
      rw [h1, map_one]
      exact hinf _
    | cons z L' =>
      rw [FreeGroup.IsReduced, List.isChain_cons_cons] at hred
      have hz := ih hred.2 z rfl
      have hne : z ≠ (x.1, !x.2) := by
        rintro rfl
        have := hred.1 rfl
        simp at this
      exact Set.disjoint_left.mp (hDdisj _ _ hne) hz

#print axioms schottky_ping_pong

/-- Every non-trivial element of the free group sends `∞` into one of the closed discs. -/
theorem schottky_moves_infty {ι : Type*} (g : ι → SpecialLinearGroup (Fin 2) ℂ)
    (c : ι × Bool → ℂ) (r : ι × Bool → ℝ)
    (hdisj : Pairwise fun x y => Disjoint (Metric.closedBall (c x) (r x))
      (Metric.closedBall (c y) (r y)))
    (hpair : ∀ i, (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) ''
        ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ =
      (↑) '' Metric.closedBall (c (i, true)) (r (i, true)))
    (w : FreeGroup ι) (hw : w ≠ 1) :
    ∃ x, (FreeGroup.lift (fun i =>
        MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i))) w) ∞ ∈
        ((↑) '' Metric.closedBall (c x) (r x) : Set (OnePoint ℂ)) := by
  classical
  have hL : w.toWord ≠ [] := by rwa [Ne, FreeGroup.toWord_eq_nil_iff]
  obtain ⟨x, hx⟩ : ∃ x, w.toWord.head? = Option.some x := by
    cases h : w.toWord with
    | nil => exact absurd h hL
    | cons x _ => exact ⟨x, rfl⟩
  refine ⟨x, ?_⟩
  have := schottky_ping_pong g c r hdisj hpair w.toWord FreeGroup.isReduced_toWord x hx
  rwa [FreeGroup.mk_toWord] at this

#print axioms schottky_moves_infty

/-- The reduced words of length `n` that can follow the letter `x` number `3 ^ n`. -/
theorem card_reduced_continuations (n : ℕ) : ∀ x : Fin 2 × Bool,
    Finite {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = n} ∧
    Nat.card {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = n} = 3 ^ n := by
  induction n with
  | zero =>
    intro x
    have hu : ∀ L : {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = 0},
        L = ⟨[], by simp [FreeGroup.IsReduced], rfl⟩ := by
      rintro ⟨L, -, hL⟩
      simp only [List.length_eq_zero_iff] at hL
      subst hL
      rfl
    have : Unique {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = 0} :=
      ⟨⟨⟨[], by simp [FreeGroup.IsReduced], rfl⟩⟩, hu⟩
    exact ⟨inferInstance, Nat.card_unique⟩
  | succ n ih =>
    intro x
    have hchain : ∀ y : Fin 2 × Bool, (x.1 = y.1 → x.2 = y.2) ↔ y ≠ (x.1, !x.2) := by
      revert x; decide
    let f : (Σ y : {y : Fin 2 × Bool // y ≠ (x.1, !x.2)},
        {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (y.1 :: L) ∧ L.length = n}) →
        {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = n + 1} :=
      fun p => ⟨p.1.1 :: p.2.1, by
        refine ⟨?_, by simp [p.2.2.2]⟩
        rw [FreeGroup.IsReduced, List.isChain_cons_cons]
        exact ⟨(hchain _).mpr p.1.2, p.2.2.1⟩⟩
    have hf : Function.Bijective f := by
      constructor
      · rintro ⟨⟨y, hy⟩, ⟨L, hL⟩⟩ ⟨⟨y', hy'⟩, ⟨L', hL'⟩⟩ h
        simp only [f, Subtype.mk.injEq, List.cons.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        rfl
      · rintro ⟨L, hL, hlen⟩
        cases L with
        | nil => simp at hlen
        | cons y L =>
          rw [FreeGroup.IsReduced, List.isChain_cons_cons] at hL
          exact ⟨⟨⟨y, (hchain y).mp hL.1⟩, ⟨L, hL.2, by simpa using hlen⟩⟩, rfl⟩
    have : ∀ y : {y : Fin 2 × Bool // y ≠ (x.1, !x.2)},
        Finite {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (y.1 :: L) ∧ L.length = n} :=
      fun y => (ih y.1).1
    refine ⟨Finite.of_surjective f hf.2, ?_⟩
    rw [← Nat.card_eq_of_bijective f hf, Nat.card_sigma]
    simp only [fun y : {y : Fin 2 × Bool // y ≠ (x.1, !x.2)} => (ih y.1).2]
    simp [Fintype.card_subtype_compl, pow_succ, mul_comm]

#print axioms card_reduced_continuations

/-- **Schottky groups are free.** Take Mobius maps `g i` of determinant 1 (matrices in
`SL(2, ℂ)`, acting on the Riemann sphere `OnePoint ℂ`), one for each index `i`, and for each
letter `x = (i, true)` (the map `g i`) or `x = (i, false)` (its undo) an open disc `D x` of the
plane, of centre `c x` and radius `r x > 0`. Suppose the closed discs are pairwise disjoint and
each `g i` sends everything outside the undo's disc `D (i, false)` onto the closed disc of
`D (i, true)`. Then no non-empty reduced word in the maps acts as the identity on the sphere:
the map from the free group to Mobius maps of the sphere is injective. -/
theorem schottky_group_is_free {ι : Type*} (g : ι → SpecialLinearGroup (Fin 2) ℂ)
    (c : ι × Bool → ℂ) (r : ι × Bool → ℝ) (hr : ∀ x, 0 < r x)
    (hdisj : Pairwise fun x y => Disjoint (Metric.closedBall (c x) (r x))
      (Metric.closedBall (c y) (r y)))
    (hpair : ∀ i, (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) ''
        ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ =
      (↑) '' Metric.closedBall (c (i, true)) (r (i, true))) :
    Function.Injective (FreeGroup.lift fun i =>
      MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i))) := by
  rw [injective_iff_map_eq_one]
  intro w hw
  by_contra hne
  obtain ⟨x, hx⟩ := schottky_moves_infty g c r hdisj hpair w hne
  rw [hw] at hx
  obtain ⟨z, -, hz⟩ := hx
  exact OnePoint.coe_ne_infty z hz

/-- **Schottky groups are Kleinian.** Under the same circle pairing, with finitely many maps,
the group the maps generate is discrete in `SL(2, ℂ)`: no sequence of different elements tends
to the identity. -/
theorem schottky_group_is_discrete {ι : Type*} [Finite ι] (g : ι → SpecialLinearGroup (Fin 2) ℂ)
    (c : ι × Bool → ℂ) (r : ι × Bool → ℝ) (hr : ∀ x, 0 < r x)
    (hdisj : Pairwise fun x y => Disjoint (Metric.closedBall (c x) (r x))
      (Metric.closedBall (c y) (r y)))
    (hpair : ∀ i, (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) ''
        ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ =
      (↑) '' Metric.closedBall (c (i, true)) (r (i, true))) :
    DiscreteTopology (Subgroup.closure (Set.range g)) := by
  classical
  have := Fintype.ofFinite ι
  set R : ℝ := ∑ x : ι × Bool, (‖c x‖ + r x) with hRdef
  have hR0 : 0 ≤ R := Finset.sum_nonneg (fun x _ => add_nonneg (norm_nonneg _) (hr x).le)
  have hbound : ∀ γ ∈ Subgroup.closure (Set.range g), γ ≠ 1 →
      γ 1 0 ≠ 0 ∧ ‖γ 0 0‖ ≤ R * ‖γ 1 0‖ := by
    intro γ hγ hne
    rw [← FreeGroup.range_lift_eq_closure] at hγ
    obtain ⟨w, rfl⟩ := hγ
    have hw : w ≠ 1 := by rintro rfl; exact hne (map_one _)
    obtain ⟨x, hx⟩ := schottky_moves_infty g c r hdisj hpair w hw
    have hcomp : (MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ)).comp
        ((SpecialLinearGroup.toGL).comp (FreeGroup.lift g)) = FreeGroup.lift (fun i =>
        MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i))) := by
      ext i; simp
    rw [← hcomp] at hx
    change SpecialLinearGroup.toGL (FreeGroup.lift g w) • (∞ : OnePoint ℂ) ∈ _ at hx
    rw [OnePoint.smul_infty_eq_ite] at hx
    set γ := FreeGroup.lift g w
    have e00 : (SpecialLinearGroup.toGL γ) 0 0 = γ 0 0 := rfl
    have e10 : (SpecialLinearGroup.toGL γ) 1 0 = γ 1 0 := rfl
    rw [e00, e10] at hx
    by_cases h10 : γ 1 0 = 0
    · simp only [h10, ↓reduceIte] at hx
      obtain ⟨z, -, hz⟩ := hx
      exact absurd hz (OnePoint.coe_ne_infty z)
    · simp only [h10, ↓reduceIte] at hx
      obtain ⟨z, hz, hz'⟩ := hx
      have hzeq : z = γ 0 0 / γ 1 0 := OnePoint.coe_injective hz'
      refine ⟨h10, ?_⟩
      have hzR : ‖z‖ ≤ R := by
        have h1 : ‖z‖ ≤ ‖c x‖ + r x := by
          have := Metric.mem_closedBall.mp hz
          calc ‖z‖ = ‖(z - c x) + c x‖ := by ring_nf
            _ ≤ ‖z - c x‖ + ‖c x‖ := norm_add_le _ _
            _ ≤ r x + ‖c x‖ := by rw [← dist_eq_norm]; linarith
            _ = ‖c x‖ + r x := by ring
        exact h1.trans (Finset.single_le_sum (f := fun x : ι × Bool => ‖c x‖ + r x)
          (fun y _ => add_nonneg (norm_nonneg _) (hr y).le) (Finset.mem_univ x))
      have : γ 0 0 = z * γ 1 0 := by rw [hzeq]; field_simp
      rw [this, norm_mul]
      exact mul_le_mul_of_nonneg_right hzR (norm_nonneg _)
  rw [discreteTopology_iff_isOpen_singleton_one, isOpen_induced_iff]
  refine ⟨{A : SpecialLinearGroup (Fin 2) ℂ | 1 / 2 < ‖A 0 0‖ ∧ ‖A 1 0‖ * (2 * (R + 1)) < 1},
    ?_, ?_⟩
  · exact (isOpen_lt continuous_const
      (show Continuous fun A : SpecialLinearGroup (Fin 2) ℂ => ‖A 0 0‖ by fun_prop)).inter
      (isOpen_lt (show Continuous fun A : SpecialLinearGroup (Fin 2) ℂ =>
        ‖A 1 0‖ * (2 * (R + 1)) by fun_prop) continuous_const)
  · ext ⟨γ, hγ⟩
    simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h1, h2⟩
      by_contra hne
      have hne' : γ ≠ 1 := fun h => hne (Subtype.ext h)
      obtain ⟨h10, hle⟩ := hbound γ hγ hne'
      have hpos : 0 < ‖γ 1 0‖ := norm_pos_iff.mpr h10
      nlinarith
    · intro h
      rw [Subtype.ext_iff] at h
      simp only [Subgroup.coe_one] at h
      subst h
      norm_num

/-- **Counting reduced words.** In the free group on two letters `a`, `b`, the elements whose
reduced word has length exactly `n ≥ 1` number `4 * 3^(n-1)`: four choices for the first letter,
three for each later one. -/
theorem card_reduced_words_length (n : ℕ) (hn : 1 ≤ n) :
    {w : FreeGroup (Fin 2) | w.norm = n}.ncard = 4 * 3 ^ (n - 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  let f : (Σ x : Fin 2 × Bool,
      {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = m}) →
      {w : FreeGroup (Fin 2) | w.norm = m + 1} :=
    fun p => ⟨FreeGroup.mk (p.1 :: p.2.1), by
      simp [FreeGroup.norm, FreeGroup.toWord_mk, p.2.2.1.reduce_eq, p.2.2.2]⟩
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨x, ⟨L, hL⟩⟩ ⟨x', ⟨L', hL'⟩⟩ h
      have h1 := congrArg Subtype.val h
      simp only [f] at h1
      have h2 := congrArg FreeGroup.toWord h1
      rw [FreeGroup.toWord_mk, FreeGroup.toWord_mk, hL.1.reduce_eq, hL'.1.reduce_eq,
        List.cons.injEq] at h2
      obtain ⟨rfl, rfl⟩ := h2
      rfl
    · rintro ⟨w, hw⟩
      simp only [Set.mem_ofPred_eq, FreeGroup.norm] at hw
      have hred : FreeGroup.IsReduced w.toWord := FreeGroup.isReduced_toWord
      cases h : w.toWord with
      | nil => rw [h] at hw; simp at hw
      | cons x L =>
        rw [h] at hw hred
        refine ⟨⟨x, ⟨L, hred, by simpa using hw⟩⟩, ?_⟩
        apply Subtype.ext
        change FreeGroup.mk (x :: L) = w
        rw [← h, FreeGroup.mk_toWord]
  have : ∀ x : Fin 2 × Bool,
      Finite {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = m} :=
    fun x => (card_reduced_continuations m x).1
  rw [← Nat.card_coe_set_eq, ← Nat.card_eq_of_bijective f hf, Nat.card_sigma]
  simp only [fun x : Fin 2 × Bool => (card_reduced_continuations m x).2]
  simp

-- det a = 2 * 2 - 3 * 1 = 1 and trace a = 4, for a = [[2, 3], [1, 2]]
example : (!![2, 3; 1, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by
  norm_num [det_fin_two_of]
example : (!![2, 3; 1, 2] : Matrix (Fin 2) (Fin 2) ℤ).trace = 4 := by
  norm_num [trace_fin_two_of]
-- det b = 4 - (3i)(-i) = 1, for b = [[2, 3i], [-i, 2]]
example : (!![2, 3 * I; -I, 2] : Matrix (Fin 2) (Fin 2) ℂ).det = 1 := by
  norm_num [det_fin_two_of, mul_assoc]
-- a(-1) = 1, a(-3) = 3, a(-2 + i) = 2 + i: rim points of |z + 2| = 1 go to |z - 2| = 1
example : (2 * (-1 : ℂ) + 3) / (-1 + 2) = 1 := by norm_num
example : (2 * (-3 : ℂ) + 3) / (-3 + 2) = 3 := by norm_num
example : (2 * (-2 + I) + 3) / ((-2 + I) + 2) = 2 + I := by
  norm_num [div_eq_iff, Complex.ext_iff]
-- a(-1.5) = 0: the inside of the left disc goes outside the right one
example : (2 * (-3 / 2 : ℂ) + 3) / (-3 / 2 + 2) = 0 := by norm_num
-- the radius of D_aa is 1 / (4^2 - 1^2) = 1/15
example : (1 : ℚ) / (4 ^ 2 - 1 ^ 2) = 1 / 15 := by norm_num
-- the circles are disjoint: centres 2 and 2i are 2 sqrt 2 apart, and (2 sqrt 2)^2 = 8 > 2^2
example : (2 : ℤ) ^ 2 + 2 ^ 2 > (1 + 1) ^ 2 := by decide
-- each circle meets |z| = sqrt 3 at right angles: 2^2 = 3 + 1^2
example : (2 : ℤ) ^ 2 = 3 + 1 ^ 2 := by decide
-- elements of length 1..8: 4, 12, 36, 108, 324, 972, 2916, 8748; strings of length 8: 65,536
example : (List.range 8).map (fun n => 4 * 3 ^ n) = [4, 12, 36, 108, 324, 972, 2916, 8748] := by
  decide
example : 4 ^ 8 = 65536 := by norm_num
-- the 1,456 reduced words of length 1 to 6 that the ping-pong check runs over
example : ((List.range 6).map (fun n => 4 * 3 ^ n)).sum = 1456 := by decide
-- cyclically reduced words of length 1..5: 3^n + 2 + (-1)^n = 4, 12, 28, 84, 244
example : (List.range 5).map (fun n : ℕ => (3 : ℤ) ^ (n + 1) + 2 + (-1) ^ (n + 1)) =
    [4, 12, 28, 84, 244] := by decide
-- the quotient surface: chi = 2 - 4 = -2, and 2 - 2 * genus = -2 gives genus 2
example : (2 : ℤ) - 4 = -2 ∧ (2 : ℤ) - 2 * 2 = -2 := by decide
-- the modular group is not free: S^2 = -I and (ST)^3 = -I
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![0, -1; 1, 0] = -1 := by
  decide
example : ((!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 1; 0, 1]) ^ 3 = -1 := by
  decide

#print axioms schottky_group_is_free
#print axioms schottky_group_is_discrete
#print axioms card_reduced_words_length
