-- Root data: a reduced root datum on the lattice ℤ with a root is that of SL_2 or PGL_2 up to sign, the SL_2 and PGL_2 data exist and are dual, and GL_n has a self-dual root datum with roots e_i - e_j.
import Mathlib.LinearAlgebra.RootSystem.Reduced
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Dual

theorem intMulEqTwo (a b : ℤ) (h : a * b = 2) :
    (a = 2 ∧ b = 1) ∨ (a = 1 ∧ b = 2) ∨ (a = -2 ∧ b = -1) ∨ (a = -1 ∧ b = -2) := by
  have hd : a ∣ 2 := ⟨b, h.symm⟩
  have h1 : a ≤ 2 := Int.le_of_dvd (by norm_num) hd
  have h2 : -a ≤ 2 := Int.le_of_dvd (by norm_num) (neg_dvd.mpr hd)
  have h3 : -2 ≤ a := by omega
  interval_cases a <;> omega

theorem mulPerf : (LinearMap.mul ℤ ℤ).IsPerfPair where
  bijective_left := by
    constructor
    · intro a b h
      have := LinearMap.congr_fun h 1
      simpa using this
    · intro f
      refine ⟨f 1, ?_⟩
      ext
      simp
  bijective_right := by
    constructor
    · intro a b h
      have := LinearMap.congr_fun h 1
      simpa using this
    · intro f
      refine ⟨f 1, ?_⟩
      ext
      simp [mul_comm]

theorem glRefl {n : ℕ} (i j : Fin n) (x : Fin n → ℤ) :
    x - (x ⬝ᵥ (Pi.single i 1 - Pi.single j 1)) • (Pi.single i 1 - Pi.single j 1) =
      fun m => x (Equiv.swap i j m) := by
  funext m
  simp only [dotProduct_sub, dotProduct_single, mul_one, Pi.sub_apply, Pi.smul_apply,
    smul_eq_mul, Pi.single_apply, Equiv.swap_apply_def]
  by_cases hmi : m = i <;> by_cases hmj : m = j <;> simp_all

theorem glSwapSingle {n : ℕ} (i j k : Fin n) :
    (fun m => (Pi.single k (1 : ℤ) : Fin n → ℤ) (Equiv.swap i j m)) =
      Pi.single (Equiv.swap i j k) 1 := by
  funext m
  simp only [Pi.single_apply, Equiv.swap_apply_eq_iff]

theorem glRootInj (n : ℕ) :
    Function.Injective (fun p : {p : Fin n × Fin n // p.1 ≠ p.2} =>
      (Pi.single p.1.1 1 - Pi.single p.1.2 1 : Fin n → ℤ)) := by
  rintro ⟨⟨a, b⟩, hab⟩ ⟨⟨c, d⟩, hcd⟩ h
  simp only at h hab hcd
  have h1 := congr_fun h a
  have h2 := congr_fun h b
  simp only [Pi.sub_apply, Pi.single_apply] at h1 h2
  apply Subtype.ext
  simp only [Prod.mk.injEq]
  split_ifs at h1 h2 <;> omega

def glPerm {n : ℕ} (p : {p : Fin n × Fin n // p.1 ≠ p.2}) :
    {p : Fin n × Fin n // p.1 ≠ p.2} ≃ {p : Fin n × Fin n // p.1 ≠ p.2} :=
  (Equiv.prodCongr (Equiv.swap p.1.1 p.1.2) (Equiv.swap p.1.1 p.1.2)).subtypeEquiv
    (fun q => by simp)

/-- The rank-one list: a reduced root datum whose character and cocharacter lattices are both `ℤ`,
paired by `⟨x, y⟩ = x * y`, and which has at least one root, has roots `± a` with coroots `± b`
for a single pair `(a, b)` that is `(2, 1)` (the datum of `SL_2`) or `(1, 2)` (that of `PGL_2`). -/
theorem rank_one_reduced_root_datum_is_sl2_or_pgl2 {ι : Type*} [Nonempty ι]
    (P : RootDatum ι ℤ ℤ) (hP : ∀ x y : ℤ, P.toLinearMap x y = x * y) [P.IsReduced] :
    ∃ ab ∈ ({(2, 1), (1, 2)} : Set (ℤ × ℤ)), ∀ j,
      (P.root j, P.coroot j) = ab ∨ (P.root j, P.coroot j) = (-ab.1, -ab.2) := by
  obtain ⟨i0⟩ := ‹Nonempty ι›
  have hprod : ∀ j, P.root j * P.coroot j = 2 := fun j => by
    rw [← hP]; exact P.root_coroot_two j
  have hne : P.root i0 ≠ 0 := by
    intro h0; have := hprod i0; rw [h0] at this; simp at this
  have hdep : ∀ j, P.root j = P.root i0 ∨ P.root j = -P.root i0 := by
    intro j
    apply RootPairing.IsReduced.eq_or_eq_neg (P := P) j i0
    rw [LinearIndependent.pair_iff]
    intro h
    have := h (P.root i0) (-P.root j) (by simp only [smul_eq_mul]; ring)
    exact hne this.1
  have key : ∀ j, (P.root j = P.root i0 ∧ P.coroot j = P.coroot i0) ∨
      (P.root j = -P.root i0 ∧ P.coroot j = -P.coroot i0) := by
    intro j
    have h0 := hprod i0
    have hj := hprod j
    rcases hdep j with h | h
    · left
      refine ⟨h, ?_⟩
      rw [h, ← h0] at hj
      exact mul_left_cancel₀ hne hj
    · right
      refine ⟨h, ?_⟩
      rw [h, ← h0] at hj
      have : P.root i0 * (-P.coroot j) = P.root i0 * P.coroot i0 := by rw [← hj]; ring
      rw [← mul_left_cancel₀ hne this, neg_neg]
  rcases intMulEqTwo _ _ (hprod i0) with ⟨ha, hb⟩ | ⟨ha, hb⟩ | ⟨ha, hb⟩ | ⟨ha, hb⟩
  · refine ⟨(2, 1), by simp, fun j => ?_⟩
    simp only [Prod.mk.injEq]
    rcases key j with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
  · refine ⟨(1, 2), by simp, fun j => ?_⟩
    simp only [Prod.mk.injEq]
    rcases key j with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
  · refine ⟨(2, 1), by simp, fun j => ?_⟩
    simp only [Prod.mk.injEq]
    rcases key j with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
  · refine ⟨(1, 2), by simp, fun j => ?_⟩
    simp only [Prod.mk.injEq]
    rcases key j with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega

/-- The data of `SL_2` and `PGL_2`: on `X^* = X_* = ℤ` with `⟨x, y⟩ = x * y`, the roots `2, -2` with
coroots `1, -1` satisfy the root-datum axioms (pairing 2, reflection-stable), and the dual datum,
with the two halves swapped, has roots `1, -1` and coroots `2, -2`, the datum of `PGL_2`. -/
theorem sl2_root_datum_with_dual_pgl2 :
    ∃ P : RootDatum (Fin 2) ℤ ℤ, (∀ x y : ℤ, P.toLinearMap x y = x * y) ∧
      P.root 0 = 2 ∧ P.root 1 = -2 ∧ P.coroot 0 = 1 ∧ P.coroot 1 = -1 ∧
      (∀ x y : ℤ, P.flip.toLinearMap x y = x * y) ∧
      P.flip.root 0 = 1 ∧ P.flip.root 1 = -1 ∧ P.flip.coroot 0 = 2 ∧ P.flip.coroot 1 = -2 := by
  have := mulPerf
  refine ⟨{ toLinearMap := LinearMap.mul ℤ ℤ
            root := ⟨![2, -2], by intro a b h; fin_cases a <;> fin_cases b <;> simp_all⟩
            coroot := ⟨![1, -1], by intro a b h; fin_cases a <;> fin_cases b <;> simp_all⟩
            root_coroot_two := by intro i; fin_cases i <;> rfl
            reflectionPerm := fun _ => Equiv.swap 0 1
            reflectionPerm_root := by
              intro i j; fin_cases i <;> fin_cases j <;> rfl
            reflectionPerm_coroot := by
              intro i j; fin_cases i <;> fin_cases j <;> rfl }, ?_⟩
  refine ⟨fun x y => rfl, rfl, rfl, rfl, rfl, fun x y => ?_, rfl, rfl, rfl, rfl⟩
  show y * x = x * y
  exact mul_comm _ _

/-- The datum of `GL_n`: on `X^* = X_* = ℤ^n` with the dot product, the vectors `e_i - e_j`
(`i ≠ j`) as roots, each with itself as coroot, satisfy the root-datum axioms; since roots and
coroots are the same vectors, the datum is its own dual. -/
theorem gl_n_root_datum_self_dual (n : ℕ) :
    ∃ P : RootDatum {p : Fin n × Fin n // p.1 ≠ p.2} (Fin n → ℤ) (Fin n → ℤ),
      (∀ x y : Fin n → ℤ, P.toLinearMap x y = x ⬝ᵥ y) ∧
      ∀ p, P.root p = Pi.single p.1.1 1 - Pi.single p.1.2 1 ∧ P.coroot p = P.root p := by
  let e : {p : Fin n × Fin n // p.1 ≠ p.2} ↪ (Fin n → ℤ) := ⟨_, glRootInj n⟩
  have key : ∀ i j, e j - (e j ⬝ᵥ e i) • e i = e (glPerm i j) := by
    intro i j
    simp only [e, Function.Embedding.coeFn_mk]
    rw [glRefl]
    funext m
    simp only [Pi.sub_apply]
    have h1 := congr_fun (glSwapSingle i.1.1 i.1.2 j.1.1) m
    have h2 := congr_fun (glSwapSingle i.1.1 i.1.2 j.1.2) m
    rw [h1, h2]
    rfl
  refine ⟨{ toLinearMap := (dotProductEquiv ℤ (Fin n)).toLinearMap
            root := e
            coroot := e
            root_coroot_two := ?_
            reflectionPerm := glPerm
            reflectionPerm_root := fun i j => key i j
            reflectionPerm_coroot := fun i j => ?_ }, fun x y => rfl, fun p => ⟨rfl, rfl⟩⟩
  · rintro ⟨⟨a, b⟩, hab⟩
    show (Pi.single a 1 - Pi.single b 1 : Fin n → ℤ) ⬝ᵥ (Pi.single a 1 - Pi.single b 1) = 2
    simp only [dotProduct_sub, dotProduct_single, mul_one, Pi.sub_apply, Pi.single_apply]
    simp [Ne.symm hab, hab]
  · show e j - (e i ⬝ᵥ e j) • e i = e (glPerm i j)
    rw [dotProduct_comm]
    exact key i j

-- SL_2: root 2, coroot 1, pairing 2; the reflection sends 2 to 2 - 2 * 2 = -2, a root.
example : (2 : ℤ) * 1 = 2 ∧ (2 : ℤ) - (2 * 1) * 2 = -2 := by norm_num
-- PGL_2: root 1, coroot 2, pairing 2; the reflection sends 1 to -1.
example : (1 : ℤ) * 2 = 2 ∧ (1 : ℤ) - (1 * 2) * 1 = -1 := by norm_num
-- Mistake 4: root 2 with coroot 2 pairs to 4, and the reflection sends 2 to -6.
example : (2 : ℤ) * 2 = 4 ∧ (2 : ℤ) - (2 * 2) * 2 = -6 := by norm_num
-- GL_2: the root (1, -1) pairs with its coroot (1, -1) to 1 + 1 = 2.
example : ![(1 : ℤ), -1] ⬝ᵥ ![1, -1] = 2 := by decide
-- House example: the reflection in (1, -1) sends (1, 0) to (1, 0) - 1 * (1, -1) = (0, 1).
example : ![(1 : ℤ), 0] - (![(1 : ℤ), 0] ⬝ᵥ ![1, -1]) • ![(1 : ℤ), -1] = ![0, 1] := by decide
-- Rank one: the only whole-number solutions of a * b = 2 with entries up to 12.
example : ∀ a b : Fin 25, ((a : ℤ) - 12) * ((b : ℤ) - 12) = 2 →
    (((a : ℤ) - 12, (b : ℤ) - 12) ∈ [((2 : ℤ), (1 : ℤ)), (1, 2), (-2, -1), (-1, -2)]) := by decide
-- Weyl groups of GL_3 and GL_4: 3! = 6 and 4! = 24 elements.
example : Nat.factorial 3 = 6 ∧ Nat.factorial 4 = 24 := by decide
-- Orders over F_3: |SL_2(F_3)| = 24 and |GL_2(F_3)| = 48.
example : (Finset.univ.filter (fun g : Fin 2 → Fin 2 → ZMod 3 =>
    g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1)).card = 24 := by decide
example : (Finset.univ.filter (fun g : Fin 2 → Fin 2 → ZMod 3 =>
    g 0 0 * g 1 1 - g 0 1 * g 1 0 ≠ 0)).card = 48 := by decide
-- Predicted centres (q - 1)^f * gcd(d, q - 1) over F_3 and F_5: SL_2 2, 2; PGL_2 1, 1; GL_2 2, 4;
-- SL_2 x G_m 4, 8.
example : Nat.gcd 2 2 = 2 ∧ Nat.gcd 2 4 = 2 ∧ Nat.gcd 1 2 = 1 ∧ Nat.gcd 1 4 = 1 ∧
    2 * Nat.gcd 1 2 = 2 ∧ 4 * Nat.gcd 1 4 = 4 ∧ 2 * Nat.gcd 2 2 = 4 ∧ 4 * Nat.gcd 2 4 = 8 := by
  decide

#print axioms intMulEqTwo
#print axioms mulPerf
#print axioms glRefl
#print axioms glSwapSingle
#print axioms glRootInj
#print axioms glPerm
#print axioms rank_one_reduced_root_datum_is_sl2_or_pgl2
#print axioms sl2_root_datum_with_dual_pgl2
#print axioms gl_n_root_datum_self_dual
