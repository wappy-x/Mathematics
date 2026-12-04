-- Units and idempotents: an element with two different right inverses has infinitely many, finite, Noetherian, Artinian and commutative rings and matrix rings over a commutative ring are Dedekind-finite, and central idempotents are exactly the splittings of a ring into a product of two rings.
import Mathlib.RingTheory.Idempotents
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Noetherian.Defs
import Mathlib.RingTheory.Noetherian.Orzech
import Mathlib.LinearAlgebra.Matrix.InvariantBasisNumber
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open Matrix

universe u

theorem pow_mul_pow_eq_one_of_mul_eq_one {R : Type*} [Ring R] {a b : R} (hb : a * b = 1) :
    ∀ n : ℕ, a ^ n * b ^ n = 1
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ, pow_succ', mul_assoc, ← mul_assoc a, hb, one_mul,
      pow_mul_pow_eq_one_of_mul_eq_one hb n]

#print axioms pow_mul_pow_eq_one_of_mul_eq_one

theorem gap_mul_pow_ne {R : Type*} [Ring R] {a b : R} (hb : a * b = 1)
    (he : 1 - b * a ≠ 0) {j k : ℕ} (hjk : j < k) :
    (1 - b * a) * a ^ j ≠ (1 - b * a) * a ^ k := by
  intro h
  obtain ⟨m, rfl⟩ : ∃ m, k = j + m + 1 := ⟨k - j - 1, by omega⟩
  have hae : a * (1 - b * a) = 0 := by
    rw [mul_sub, mul_one, ← mul_assoc, hb, one_mul, sub_self]
  have hidem : (1 - b * a) * (1 - b * a) = 1 - b * a := by
    have hbaba : b * a * (b * a) = b * a := by rw [mul_assoc, ← mul_assoc a, hb, one_mul]
    rw [sub_mul, one_mul, mul_sub, mul_one, hbaba, sub_self, sub_zero]
  have h1 : (1 - b * a) = (1 - b * a) * a ^ (m + 1) := by
    calc (1 - b * a) = (1 - b * a) * (a ^ j * b ^ j) := by
            rw [pow_mul_pow_eq_one_of_mul_eq_one hb, mul_one]
      _ = (1 - b * a) * a ^ (j + m + 1) * b ^ j := by rw [← mul_assoc, h]
      _ = (1 - b * a) * a ^ (m + 1) := by
            rw [show j + m + 1 = (m + 1) + j by omega, pow_add, mul_assoc, mul_assoc,
              pow_mul_pow_eq_one_of_mul_eq_one hb, mul_one]
  apply he
  calc (1 - b * a) = (1 - b * a) * (1 - b * a) := hidem.symm
    _ = (1 - b * a) * a ^ (m + 1) * (1 - b * a) := by rw [← h1]
    _ = 0 := by rw [pow_succ, mul_assoc, mul_assoc, hae, mul_zero, mul_zero]

#print axioms gap_mul_pow_ne

/-- Jacobson's theorem: in a ring `R`, if `a` has two different right inverses `b ≠ c`, then the
gap `e = 1 - ba` is a nonzero idempotent, every `b_k = b + e a^k` is a right inverse of `a`, no
two of the `b_k` are equal, and so `a` has infinitely many right inverses. -/
theorem two_right_inverses_force_infinitely_many {R : Type*} [Ring R] {a b c : R}
    (hb : a * b = 1) (hc : a * c = 1) (hbc : b ≠ c) :
    IsIdempotentElem (1 - b * a) ∧ 1 - b * a ≠ 0 ∧
      (∀ k : ℕ, a * (b + (1 - b * a) * a ^ k) = 1) ∧
      Function.Injective (fun k : ℕ => b + (1 - b * a) * a ^ k) ∧
      Set.Infinite {x : R | a * x = 1} := by
  have hidem : IsIdempotentElem (1 - b * a) := by
    have hbaba : b * a * (b * a) = b * a := by rw [mul_assoc, ← mul_assoc a, hb, one_mul]
    rw [IsIdempotentElem, sub_mul, one_mul, mul_sub, mul_one, hbaba, sub_self, sub_zero]
  have hne : 1 - b * a ≠ 0 := by
    intro h
    have hba : b * a = 1 := (sub_eq_zero.mp h).symm
    apply hbc
    calc b = b * (a * c) := by rw [hc, mul_one]
      _ = c := by rw [← mul_assoc, hba, one_mul]
  have hinv : ∀ k : ℕ, a * (b + (1 - b * a) * a ^ k) = 1 := by
    intro k
    rw [mul_add, hb, ← mul_assoc, mul_sub, mul_one, ← mul_assoc, hb, one_mul, sub_self,
      zero_mul, add_zero]
  have hinj : Function.Injective (fun k : ℕ => b + (1 - b * a) * a ^ k) := by
    intro j k h
    have h' : (1 - b * a) * a ^ j = (1 - b * a) * a ^ k := add_left_cancel h
    rcases lt_trichotomy j k with hjk | hjk | hjk
    · exact absurd h' (gap_mul_pow_ne hb hne hjk)
    · exact hjk
    · exact absurd h'.symm (gap_mul_pow_ne hb hne hjk)
  exact ⟨hidem, hne, hinv, hinj, Set.infinite_of_injective_forall_mem hinj hinv⟩

/-- Five kinds of Dedekind-finite ring, where `ab = 1` forces `ba = 1`: a ring that is finite,
left Noetherian, left Artinian or commutative, and the n by n matrices over any commutative
ring `K`. -/
theorem dedekind_finite_rings :
    (∀ (R : Type u) [Ring R],
      (Finite R ∨ IsNoetherianRing R ∨ IsArtinianRing R ∨ ∀ x y : R, x * y = y * x) →
        IsDedekindFiniteMonoid R) ∧
    (∀ (K : Type u) [CommRing K] (n : ℕ) (A B : Matrix (Fin n) (Fin n) K),
        A * B = 1 → B * A = 1) := by
  refine ⟨fun R _ h => ?_, fun K _ n A B h => mul_eq_one_comm.mp h⟩
  rcases h with h | h | h | h
  · infer_instance
  · infer_instance
  · infer_instance
  · exact ⟨fun {x y} hxy => by rwa [h] at hxy⟩

/-- Central idempotents are exactly the splittings of a ring as a product. If `e` is an
idempotent with `er = re` for every `r`, then `r ↦ (er, (1 - e)r)` is a ring isomorphism from `R`
onto the product of the corner rings `eRe` and `(1 - e)R(1 - e)`. Conversely, every ring
isomorphism `φ : R ≅ R₁ × R₂` comes from one: `e = φ⁻¹(1, 0)` is a central idempotent, and
`φ(er)` is the first part of `φ(r)` with 0 beside it. -/
theorem central_idempotents_split_ring {R : Type*} [Ring R] :
    (∀ (e : R) (he : IsIdempotentElem e), (∀ r : R, e * r = r * e) →
      ∃ φ : R ≃+* he.Corner × he.one_sub.Corner,
        ∀ r : R, (φ r).1.1 = e * r ∧ (φ r).2.1 = (1 - e) * r) ∧
    (∀ (R₁ R₂ : Type*) [Ring R₁] [Ring R₂] (φ : R ≃+* R₁ × R₂),
      IsIdempotentElem (φ.symm (1, 0)) ∧ (∀ r : R, φ.symm (1, 0) * r = r * φ.symm (1, 0)) ∧
        ∀ r : R, φ (φ.symm (1, 0) * r) = ((φ r).1, 0)) := by
  refine ⟨fun e he hc => ?_, fun R₁ R₂ _ _ φ => ?_⟩
  · have hc' : ∀ r : R, (1 - e) * r = r * (1 - e) := fun r => by
      rw [sub_mul, mul_sub, one_mul, mul_one, hc]
    have mem1 : ∀ r : R, e * r ∈ Subsemigroup.corner e := fun r =>
      (Subsemigroup.mem_corner_iff he).mpr
        ⟨by rw [← mul_assoc, he.eq], by rw [mul_assoc, ← hc, ← mul_assoc, he.eq]⟩
    have mem2 : ∀ r : R, (1 - e) * r ∈ Subsemigroup.corner (1 - e) := fun r =>
      (Subsemigroup.mem_corner_iff he.one_sub).mpr
        ⟨by rw [← mul_assoc, he.one_sub.eq], by
          rw [mul_assoc, ← hc', ← mul_assoc, he.one_sub.eq]⟩
    have hef : e * (1 - e) = 0 := by rw [mul_sub, mul_one, he.eq, sub_self]
    have hfe : (1 - e) * e = 0 := by rw [sub_mul, one_mul, he.eq, sub_self]
    let φ : R ≃+* he.Corner × he.one_sub.Corner :=
      { toFun := fun r => (⟨e * r, mem1 r⟩, ⟨(1 - e) * r, mem2 r⟩)
        invFun := fun p => p.1.1 + p.2.1
        left_inv := fun r => by
          show e * r + (1 - e) * r = r
          rw [← add_mul, add_sub_cancel, one_mul]
        right_inv := fun p => by
          obtain ⟨⟨x, hx⟩, ⟨y, hy⟩⟩ := p
          obtain ⟨hx1, -⟩ := (Subsemigroup.mem_corner_iff he).mp hx
          obtain ⟨hy1, -⟩ := (Subsemigroup.mem_corner_iff he.one_sub).mp hy
          have hey : e * y = 0 := by rw [← hy1, ← mul_assoc, hef, zero_mul]
          have hfx : (1 - e) * x = 0 := by rw [← hx1, ← mul_assoc, hfe, zero_mul]
          refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
          · show e * (x + y) = x
            rw [mul_add, hx1, hey, add_zero]
          · show (1 - e) * (x + y) = y
            rw [mul_add, hy1, hfx, zero_add]
        map_mul' := fun r s => by
          refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
          · show e * (r * s) = e * r * (e * s)
            exact (by rw [← mul_assoc, mul_assoc e r e, ← hc r, ← mul_assoc e e r, he.eq,
              mul_assoc] : e * r * (e * s) = e * (r * s)).symm
          · show (1 - e) * (r * s) = (1 - e) * r * ((1 - e) * s)
            exact (by rw [← mul_assoc, mul_assoc (1 - e) r (1 - e), ← hc' r,
              ← mul_assoc (1 - e) (1 - e) r, he.one_sub.eq, mul_assoc] :
              (1 - e) * r * ((1 - e) * s) = (1 - e) * (r * s)).symm
        map_add' := fun r s => by
          refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
          · show e * (r + s) = e * r + e * s
            rw [mul_add]
          · show (1 - e) * (r + s) = (1 - e) * r + (1 - e) * s
            rw [mul_add] }
    exact ⟨φ, fun r => ⟨rfl, rfl⟩⟩
  · have key : ∀ r : R, φ (φ.symm (1, 0) * r) = ((φ r).1, 0) := fun r => by
      rw [map_mul, RingEquiv.apply_symm_apply]
      ext <;> simp
    have key' : ∀ r : R, φ (r * φ.symm (1, 0)) = ((φ r).1, 0) := fun r => by
      rw [map_mul, RingEquiv.apply_symm_apply]
      ext <;> simp
    refine ⟨?_, fun r => φ.injective (by rw [key, key']), key⟩
    rw [IsIdempotentElem, ← map_mul]
    congr 1
    ext <;> simp

-- Matrices over Z/4: A = [[1, 2], [3, 3]] has determinant 1, and B = [[3, 2], [1, 1]] is a
-- two-sided inverse: AB = BA = I.
example : (!![1, 2; 3, 3] : Matrix (Fin 2) (Fin 2) (ZMod 4)).det = 1 := by
  decide
example : (!![1, 2; 3, 3] : Matrix (Fin 2) (Fin 2) (ZMod 4)) * !![3, 2; 1, 1] = 1 ∧
    (!![3, 2; 1, 1] : Matrix (Fin 2) (Fin 2) (ZMod 4)) * !![1, 2; 3, 3] = 1 := by
  decide

-- Peirce corners in T over Q: e = [[1, 3], [0, 0]] is idempotent, 1 - e = [[0, -3], [0, 1]], and
-- r = [[2, 5], [0, 7]] splits as ere + er(1 - e) + (1 - e)re + (1 - e)r(1 - e).
example : (!![1, 3; 0, 0] : Matrix (Fin 2) (Fin 2) ℚ) * !![1, 3; 0, 0] = !![1, 3; 0, 0] := by
  rw [Matrix.mul_fin_two]; norm_num
example : (1 : Matrix (Fin 2) (Fin 2) ℚ) - !![1, 3; 0, 0] = !![0, -3; 0, 1] := by
  rw [Matrix.one_fin_two, ← Matrix.ext_iff]; norm_num [Fin.forall_fin_two]
example :
    let e : Matrix (Fin 2) (Fin 2) ℚ := !![1, 3; 0, 0]
    let f : Matrix (Fin 2) (Fin 2) ℚ := !![0, -3; 0, 1]
    let r : Matrix (Fin 2) (Fin 2) ℚ := !![2, 5; 0, 7]
    e * r * e = !![2, 6; 0, 0] ∧ e * r * f = !![0, 20; 0, 0] ∧ f * r * e = !![0, 0; 0, 0] ∧
      f * r * f = !![0, -21; 0, 7] ∧ e * r * e + e * r * f + f * r * e + f * r * f = r := by
  intro e f r
  simp only [e, f, r, Matrix.mul_fin_two, Matrix.of_add_of, Matrix.cons_add_cons]; norm_num

-- In T every [[1, b], [0, 0]] is an idempotent.
example (b : ℚ) : IsIdempotentElem (!![1, b; 0, 0] : Matrix (Fin 2) (Fin 2) ℚ) := by
  rw [IsIdempotentElem, Matrix.mul_fin_two]; norm_num

-- T_2(F_5), with [[a, b], [0, c]] stored as (a, b, c): 12 = 2 + 2 x 5 idempotents, and only
-- 0 and 1 are central idempotents.
example : ((Finset.univ : Finset (ZMod 5 × ZMod 5 × ZMod 5)).filter
    fun u => (u.1 * u.1, u.1 * u.2.1 + u.2.1 * u.2.2, u.2.2 * u.2.2) = u).card = 12 := by
  decide
set_option maxRecDepth 100000 in
example : ((Finset.univ : Finset (ZMod 5 × ZMod 5 × ZMod 5)).filter
    fun u => (u.1 * u.1, u.1 * u.2.1 + u.2.1 * u.2.2, u.2.2 * u.2.2) = u ∧
      ∀ v : ZMod 5 × ZMod 5 × ZMod 5, (u.1 * v.1, u.1 * v.2.1 + u.2.1 * v.2.2, u.2.2 * v.2.2) =
        (v.1 * u.1, v.1 * u.2.1 + v.2.1 * u.2.2, v.2.2 * u.2.2)) = {(0, 0, 0), (1, 0, 1)} := by
  decide

-- M_2(Z/4), with [[a, b], [c, d]] stored as (a, b, c, d): 96 matrices have odd determinant ad - bc.
example : ((Finset.univ : Finset (ZMod 4 × ZMod 4 × ZMod 4 × ZMod 4)).filter
    fun u => (u.1 * u.2.2.2 - u.2.1 * u.2.2.1).val % 2 = 1).card = 96 := by
  decide

-- Z/6: the idempotents are 0, 1, 3 and 4, and r ↦ (3r, 4r) is one-to-one.
example : (Finset.univ.filter fun x : ZMod 6 => x * x = x) = {0, 1, 3, 4} := by
  decide
example : ∀ u v : ZMod 6, 3 * u = 3 * v → 4 * u = 4 * v → u = v := by
  decide

-- The stream x = (1, 4, 9, 16, ...) of squares, the left shift L (drop the front), the right shift
-- S (push right, 0 in front) and the gap e (keep only the first entry).
def squares (n : ℕ) : ℚ := ((n : ℚ) + 1) ^ 2
def leftShift (x : ℕ → ℚ) : ℕ → ℚ := fun n => x (n + 1)
def rightShift (x : ℕ → ℚ) : ℕ → ℚ := fun n => if n = 0 then 0 else x (n - 1)
def keepFirst (x : ℕ → ℚ) : ℕ → ℚ := fun n => if n = 0 then x 0 else 0

-- L(Sx) = x, but S(Lx) = (0, 4, 9, 16, ...) has lost x_0 = 1, which is exactly ex = (1, 0, 0, ...).
example : (List.range 4).map (leftShift (rightShift squares)) = [1, 4, 9, 16] := by
  norm_num [leftShift, rightShift, squares, List.range_succ]
example : (List.range 4).map (rightShift (leftShift squares)) = [0, 4, 9, 16] := by
  norm_num [leftShift, rightShift, squares, List.range_succ]
example : (List.range 4).map (fun n => squares n - rightShift (leftShift squares) n) = [1, 0, 0, 0] := by
  norm_num [leftShift, rightShift, squares, List.range_succ]

-- Jacobson's b_2 = S + e L^2 sends x to (9, 1, 4, 9, ...): x_2 = 9 in front, then Sx.
example : (List.range 4).map (fun n => rightShift squares n + keepFirst (leftShift (leftShift squares)) n)
    = [9, 1, 4, 9] := by
  norm_num [leftShift, rightShift, keepFirst, squares, List.range_succ]

#print axioms two_right_inverses_force_infinitely_many
#print axioms dedekind_finite_rings
#print axioms central_idempotents_split_ring
