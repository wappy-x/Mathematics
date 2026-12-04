-- The word problem: free reduction decides whether a word is the identity in a free group, and the courier's square route a^n b^n A^n B^n has area exactly n^2 in the grid city Z^2.
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring

/-- Free reduction decides the word problem in a free group: a word (a list of letters, each a
generator with a sign, `false` for the inverse) equals the identity of the free group exactly
when cancelling neighbouring inverse pairs leaves nothing. -/
theorem free_reduction_decides_word_problem {α : Type*} [DecidableEq α] (w : List (α × Bool)) :
    FreeGroup.mk w = 1 ↔ FreeGroup.reduce w = [] := by
  rw [← FreeGroup.toWord_mk, FreeGroup.toWord_eq_nil_iff]

/-- The end result of free reduction does not depend on the order of cancelling: any sequence of
cancellations of neighbouring inverse pairs that ends at a word with nothing left to cancel ends
at the one reduced form of the word. -/
theorem free_reduction_order_independent {α : Type*} [DecidableEq α] (w w' : List (α × Bool))
    (h : FreeGroup.Red w w') (hstop : ∀ w'', ¬ FreeGroup.Red.Step w' w'') :
    w' = FreeGroup.reduce w := by
  obtain ⟨c, h1, h2⟩ := FreeGroup.Red.church_rosser h (FreeGroup.reduce.red (L := w))
  have hc : w' = c := by
    rcases Relation.ReflTransGen.cases_head h1 with h | ⟨d, hd, _⟩
    · exact h
    · exact absurd hd (hstop d)
  subst hc
  exact (FreeGroup.reduce.min h2).symm

/-- A proof of `w = 1` in the grid city `Z^2 = ⟨a, b | abAB⟩` with `m` relator moves writes `w`,
in the free group on `a` and `b`, as a product of `m` conjugates `u (abAB)^(±1) u⁻¹`. -/
def gridRelatorProduct (l : List (FreeGroup (Fin 2) × Bool)) : FreeGroup (Fin 2) :=
  let a : FreeGroup (Fin 2) := FreeGroup.of 0
  let b : FreeGroup (Fin 2) := FreeGroup.of 1
  (l.map fun p => p.1 * (if p.2 then a * b * a⁻¹ * b⁻¹ else (a * b * a⁻¹ * b⁻¹)⁻¹) * p.1⁻¹).prod

/-- The integer Heisenberg group, used to count signed relator moves. -/
@[ext] structure HeisInt where
  x : ℤ
  y : ℤ
  z : ℤ

instance : Mul HeisInt := ⟨fun p q => ⟨p.x + q.x, p.y + q.y, p.z + q.z + p.x * q.y⟩⟩
instance : One HeisInt := ⟨⟨0, 0, 0⟩⟩
instance : Inv HeisInt := ⟨fun p => ⟨-p.x, -p.y, -p.z + p.x * p.y⟩⟩

theorem HeisInt.mul_def (p q : HeisInt) :
    p * q = ⟨p.x + q.x, p.y + q.y, p.z + q.z + p.x * q.y⟩ := rfl

theorem HeisInt.inv_def (p : HeisInt) : p⁻¹ = ⟨-p.x, -p.y, -p.z + p.x * p.y⟩ := rfl

theorem HeisInt.one_def : (1 : HeisInt) = ⟨0, 0, 0⟩ := rfl

instance : Group HeisInt where
  mul_assoc p q r := by simp only [HeisInt.mul_def]; ext <;> simp <;> ring
  one_mul p := by simp only [HeisInt.mul_def, HeisInt.one_def]; ext <;> simp
  mul_one p := by simp only [HeisInt.mul_def, HeisInt.one_def]; ext <;> simp
  inv_mul_cancel p := by
    simp only [HeisInt.mul_def, HeisInt.one_def, HeisInt.inv_def]; ext <;> simp

theorem HeisInt.conj_central (g : HeisInt) (k : ℤ) : g * ⟨0, 0, k⟩ * g⁻¹ = ⟨0, 0, k⟩ := by
  simp only [HeisInt.mul_def, HeisInt.inv_def]
  ext <;> simp; ring

/-- The map from the free group on `a`, `b` to the Heisenberg group. -/
def heisMap : FreeGroup (Fin 2) →* HeisInt :=
  FreeGroup.lift fun i => if i = 0 then ⟨1, 0, 0⟩ else ⟨0, 1, 0⟩

theorem heisMap_relator :
    heisMap (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)
      = ⟨0, 0, 1⟩ := by
  simp only [heisMap, map_mul, map_inv, FreeGroup.lift_apply_of]
  rfl

theorem heisMap_gridRelatorProduct (l : List (FreeGroup (Fin 2) × Bool)) :
    ∃ k : ℤ, heisMap (gridRelatorProduct l) = ⟨0, 0, k⟩ ∧ k ≤ l.length := by
  induction l with
  | nil => exact ⟨0, rfl, by simp⟩
  | cons p l ih =>
    obtain ⟨k, hk, hkl⟩ := ih
    obtain ⟨g, s⟩ := p
    have hstep : gridRelatorProduct ((g, s) :: l) =
        g * (if s then FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
          else (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)⁻¹) * g⁻¹
          * gridRelatorProduct l := by
      simp [gridRelatorProduct]
    rw [hstep, map_mul, map_mul, map_mul, map_inv, hk]
    cases s
    · refine ⟨-1 + k, ?_, ?_⟩
      · simp only [Bool.false_eq_true, ↓reduceIte]
        rw [map_inv, heisMap_relator,
          show (⟨0, 0, 1⟩ : HeisInt)⁻¹ = ⟨0, 0, -1⟩ from rfl, HeisInt.conj_central]
        simp only [HeisInt.mul_def]; ext <;> simp
      · simp; omega
    · refine ⟨1 + k, ?_, ?_⟩
      · simp only [↓reduceIte]
        rw [heisMap_relator, HeisInt.conj_central]
        simp only [HeisInt.mul_def]; ext <;> simp
      · simp; omega

theorem heisMap_route (n : ℕ) :
    heisMap ((FreeGroup.of 0) ^ n * (FreeGroup.of 1) ^ n * (FreeGroup.of 0)⁻¹ ^ n
      * (FreeGroup.of 1)⁻¹ ^ n) = ⟨0, 0, (n : ℤ) ^ 2⟩ := by
  have hx : ∀ m : ℕ, (⟨1, 0, 0⟩ : HeisInt) ^ m = ⟨m, 0, 0⟩ := by
    intro m; induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ, ih, HeisInt.mul_def]; ext <;> simp
  have hy : ∀ m : ℕ, (⟨0, 1, 0⟩ : HeisInt) ^ m = ⟨0, m, 0⟩ := by
    intro m; induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ, ih, HeisInt.mul_def]; ext <;> simp
  simp only [heisMap, map_mul, map_pow, map_inv, FreeGroup.lift_apply_of, inv_pow]
  simp only [show ((1 : Fin 2) = 0) = False from by decide, ite_false, ite_true]
  simp only [hx, hy, HeisInt.mul_def, HeisInt.inv_def]
  ext <;> simp; ring

theorem gridRelatorProduct_append (l₁ l₂ : List (FreeGroup (Fin 2) × Bool)) :
    gridRelatorProduct (l₁ ++ l₂) = gridRelatorProduct l₁ * gridRelatorProduct l₂ := by
  simp [gridRelatorProduct, List.prod_append]

theorem gridRelatorProduct_conj (g : FreeGroup (Fin 2)) (l : List (FreeGroup (Fin 2) × Bool)) :
    gridRelatorProduct (l.map fun p => (g * p.1, p.2)) = g * gridRelatorProduct l * g⁻¹ := by
  induction l with
  | nil => simp [gridRelatorProduct]
  | cons p l ih =>
    have h : ∀ m : List (FreeGroup (Fin 2) × Bool), gridRelatorProduct (p :: m) =
        p.1 * (if p.2 then FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
          else (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)⁻¹) * p.1⁻¹
          * gridRelatorProduct m := by
      intro m; simp [gridRelatorProduct]
    have h' : gridRelatorProduct ((g * p.1, p.2) :: l.map fun p => (g * p.1, p.2)) =
        (g * p.1) * (if p.2 then FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
          else (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)⁻¹) * (g * p.1)⁻¹
          * gridRelatorProduct (l.map fun p => (g * p.1, p.2)) := by
      simp [gridRelatorProduct]
    rw [List.map_cons, h', ih, h]
    generalize (if p.2 then FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
          else (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)⁻¹) = r
    group

/-- Relator moves for `a bᵐ A Bᵐ`. -/
def gridListOne : ℕ → List (FreeGroup (Fin 2) × Bool)
  | 0 => []
  | m + 1 => (1, true) :: (gridListOne m).map fun p => (FreeGroup.of 1 * p.1, p.2)

/-- Relator moves for `aⁿ bᵐ Aⁿ Bᵐ`. -/
def gridList : ℕ → ℕ → List (FreeGroup (Fin 2) × Bool)
  | 0, _ => []
  | n + 1, m => (gridList n m).map (fun p => (FreeGroup.of 0 * p.1, p.2)) ++ gridListOne m

theorem gridListOne_spec (m : ℕ) :
    (gridListOne m).length = m ∧
    gridRelatorProduct (gridListOne m) =
      FreeGroup.of 0 * FreeGroup.of 1 ^ m * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1 ^ m)⁻¹ := by
  induction m with
  | zero => simp [gridListOne, gridRelatorProduct]
  | succ m ih =>
    refine ⟨by simp [gridListOne, ih.1], ?_⟩
    have h : gridListOne (m + 1) = [(1, true)] ++ (gridListOne m).map fun p => (FreeGroup.of 1 * p.1, p.2) := rfl
    rw [h, gridRelatorProduct_append, gridRelatorProduct_conj, ih.2]
    simp only [gridRelatorProduct, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, ↓reduceIte]
    group

theorem gridList_spec (n m : ℕ) :
    (gridList n m).length = n * m ∧
    gridRelatorProduct (gridList n m) =
      FreeGroup.of 0 ^ n * FreeGroup.of 1 ^ m * (FreeGroup.of 0 ^ n)⁻¹ * (FreeGroup.of 1 ^ m)⁻¹ := by
  induction n with
  | zero => simp [gridList, gridRelatorProduct]
  | succ n ih =>
    refine ⟨by simp [gridList, ih.1, (gridListOne_spec m).1]; ring, ?_⟩
    rw [gridList, gridRelatorProduct_append, gridRelatorProduct_conj, ih.2, (gridListOne_spec m).2]
    group

#print axioms HeisInt.mul_def
#print axioms HeisInt.inv_def
#print axioms HeisInt.one_def
#print axioms HeisInt.conj_central
#print axioms heisMap_relator
#print axioms heisMap_gridRelatorProduct
#print axioms heisMap_route
#print axioms gridRelatorProduct_append
#print axioms gridRelatorProduct_conj
#print axioms gridListOne_spec
#print axioms gridList_spec

/-- The courier's square route of side `n`, the word aⁿbⁿAⁿBⁿ, has area exactly `n²` in
`Z^2 = ⟨a, b | abAB⟩`: some proof that it equals the identity uses `n²` relator moves, and every
proof uses at least `n²`. -/
theorem courier_route_area_eq_sq (n : ℕ) :
    let a : FreeGroup (Fin 2) := FreeGroup.of 0
    let b : FreeGroup (Fin 2) := FreeGroup.of 1
    (∃ l, l.length = n ^ 2 ∧ a ^ n * b ^ n * a⁻¹ ^ n * b⁻¹ ^ n = gridRelatorProduct l) ∧
    ∀ l, a ^ n * b ^ n * a⁻¹ ^ n * b⁻¹ ^ n = gridRelatorProduct l → n ^ 2 ≤ l.length := by
  intro a b
  refine ⟨⟨gridList n n, by rw [(gridList_spec n n).1]; ring, ?_⟩, ?_⟩
  · rw [(gridList_spec n n).2, inv_pow, inv_pow]
  · intro l hl
    have h1 := heisMap_route n
    obtain ⟨k, hk, hkl⟩ := heisMap_gridRelatorProduct l
    have h2 : heisMap (a ^ n * b ^ n * a⁻¹ ^ n * b⁻¹ ^ n) = ⟨0, 0, k⟩ := by rw [hl, hk]
    rw [h1] at h2
    have h3 : ((n : ℤ) ^ 2) = k := congrArg HeisInt.z h2
    have : ((n ^ 2 : ℕ) : ℤ) ≤ (l.length : ℤ) := by push_cast; omega
    exact_mod_cast this

-- abBaAA reduces to nothing, so it is the identity in F₂; abAB stays as it is.
example : FreeGroup.reduce [((0 : Fin 2), true), (1, true), (1, false), (0, true), (0, false), (0, false)] = [] := by
  decide
example : FreeGroup.reduce [((0 : Fin 2), true), (1, true), (0, false), (1, false)]
    = [(0, true), (1, true), (0, false), (1, false)] := by
  decide

-- abAB is not the identity in F₂, but is the identity in Z² = ⟨a, b | abAB⟩.
example : (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹ : FreeGroup (Fin 2)) ≠ 1 := by
  decide

-- Words of 1 to 8 letters over a, b, A, B: 87380.
example : ∑ k ∈ Finset.range 8, 4 ^ (k + 1) = 87380 := by
  decide

-- Trivial words in F₂ of length 2 and 4: 4 and 28.
example : (Finset.univ.filter fun f : Fin 2 → Fin 2 × Bool => FreeGroup.reduce (List.ofFn f) = []).card = 4 := by
  decide
example : (Finset.univ.filter fun f : Fin 4 → Fin 2 × Bool => FreeGroup.reduce (List.ofFn f) = []).card = 28 := by
  decide

-- The courier's numbers at n = 3, N = 12: area 3 × 3 = 9, Dehn function bounds 12²/16 = 9 and 12²/4 = 36.
example : 3 * 3 = 9 ∧ 12 ^ 2 / 16 = 9 ∧ 12 ^ 2 / 4 = 36 := by
  norm_num

-- Genus 2, letters a1 = 0, b1 = 1, a2 = 2, b2 = 3: the relator r cancels nothing under free reduction.
example : FreeGroup.reduce [((0 : Fin 4), true), (1, true), (0, false), (1, false), (2, true), (3, true), (2, false), (3, false)]
    = [(0, true), (1, true), (0, false), (1, false), (2, true), (3, true), (2, false), (3, false)] := by
  decide

-- The 14-letter word a1 b1 A1 B1 a2 b2 b2 A2 B2 a1 b1 A1 B1 B2 is, in the free group, a product of
-- two conjugates of r, so it is the identity in the genus-2 group with area at most 2.
example :
    let a1 : FreeGroup (Fin 4) := FreeGroup.of 0
    let b1 : FreeGroup (Fin 4) := FreeGroup.of 1
    let a2 : FreeGroup (Fin 4) := FreeGroup.of 2
    let b2 : FreeGroup (Fin 4) := FreeGroup.of 3
    let r := a1 * b1 * a1⁻¹ * b1⁻¹ * a2 * b2 * a2⁻¹ * b2⁻¹
    let u := b2 * (a1 * b1 * a1⁻¹ * b1⁻¹)⁻¹
    a1 * b1 * a1⁻¹ * b1⁻¹ * a2 * b2 * b2 * a2⁻¹ * b2⁻¹ * a1 * b1 * a1⁻¹ * b1⁻¹ * b2⁻¹
      = r * (u * r * u⁻¹) := by
  decide

-- SL(2, Z): with S = [[0, -1], [1, 0]] and T = [[1, 1], [0, 1]], (ST)³ = S² = -I.
example : (!![0, -1; 1, 0] * !![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 3 = !![0, -1; 1, 0] ^ 2 ∧
    (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) ^ 2 = !![-1, 0; 0, -1] := by
  decide

#print axioms free_reduction_decides_word_problem
#print axioms free_reduction_order_independent
#print axioms courier_route_area_eq_sq
