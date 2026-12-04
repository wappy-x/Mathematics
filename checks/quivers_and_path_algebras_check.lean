-- Quivers and path algebras: the path algebra of a finite quiver over a field is finite-dimensional exactly when the quiver has no directed cycle, and its paths from i to j of length L are counted by the adjacency matrix power A^L.
import Mathlib.Combinatorics.Quiver.Path
import Mathlib.LinearAlgebra.Finsupp.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Finite.Sigma

open Quiver Matrix

universe u v

variable {V : Type u} [Quiver.{v + 1} V]

/-- The vector space underlying the path algebra `kQ`: all finite `k`-combinations of the
paths of `Q` (from any vertex to any vertex), with the paths as a basis. -/
abbrev PathSpace (k : Type*) [Field k] (V : Type u) [Quiver.{v + 1} V] :=
  (Σ a b : V, Path a b) →₀ k

/-- The adjacency matrix of a finite quiver: entry `(i, j)` is the number of arrows `i ⟶ j`. -/
def adjMatrix (V : Type u) [Quiver.{v + 1} V] [∀ a b : V, Fintype (a ⟶ b)] : Matrix V V ℕ :=
  fun i j => Fintype.card (i ⟶ j)

namespace QuiverPathCount

/-- The set of vertices visited by a path. -/
def verts [DecidableEq V] {a : V} : ∀ {b : V}, Path a b → Finset V
  | _, Path.nil => {a}
  | _, Path.cons p (c := c) _ => insert c (verts p)

lemma path_of_mem_verts [DecidableEq V] {a : V} :
    ∀ {b : V} (p : Path a b) {x : V}, x ∈ verts p → Nonempty (Path x b)
  | _, Path.nil, x, hx => by
      simp only [verts, Finset.mem_singleton] at hx
      subst hx
      exact ⟨Path.nil⟩
  | _, Path.cons p e, x, hx => by
      simp only [verts, Finset.mem_insert] at hx
      rcases hx with hx | hx
      · subst hx
        exact ⟨Path.nil⟩
      · obtain ⟨r⟩ := path_of_mem_verts p hx
        exact ⟨r.cons e⟩

lemma card_verts_of_acyclic [DecidableEq V] (h : ∀ (a : V) (p : Path a a), p.length = 0)
    {a : V} : ∀ {b : V} (p : Path a b), (verts p).card = p.length + 1
  | _, Path.nil => by simp [verts]
  | _, Path.cons p (b := b) (c := c) e => by
      have hc : c ∉ verts p := by
        intro hc
        obtain ⟨r⟩ := path_of_mem_verts p hc
        have := h c (r.cons e)
        simp at this
      simp only [verts, Path.length_cons]
      rw [Finset.card_insert_of_notMem hc, card_verts_of_acyclic h p]

lemma length_lt_card_of_acyclic [Fintype V] (h : ∀ (a : V) (p : Path a a), p.length = 0)
    {a b : V} (p : Path a b) : p.length < Fintype.card V := by
  classical
  have h1 := card_verts_of_acyclic h p
  have h2 := Finset.card_le_univ (verts p)
  omega

/-- Paths of length `L + 1` ending at `c` split as a path of length `L` and a last arrow. -/
def succEquiv (i c : V) (L : ℕ) :
    {p : Path i c // p.length = L + 1} ≃ Σ b : V, {q : Path i b // q.length = L} × (b ⟶ c) where
  toFun x :=
    match x with
    | ⟨Path.cons q e, hp⟩ => ⟨_, ⟨q, by simpa using hp⟩, e⟩
  invFun y := ⟨y.2.1.1.cons y.2.2, by simp [y.2.1.2]⟩
  left_inv x := by
    rcases x with ⟨p, hp⟩
    cases p with
    | nil => simp at hp
    | cons q e => rfl
  right_inv y := by
    rcases y with ⟨b, ⟨q, hq⟩, e⟩
    rfl

lemma finite_paths_of_length [Fintype V] [∀ a b : V, Fintype (a ⟶ b)] (i : V) (L : ℕ) :
    ∀ j : V, Finite {p : Path i j // p.length = L} := by
  induction L with
  | zero =>
    intro j
    refine Finite.of_injective (fun _ => ()) ?_
    rintro ⟨p, hp⟩ ⟨q, hq⟩ _
    have hij := Path.eq_of_length_zero p hp
    subst hij
    obtain rfl := Path.eq_nil_of_length_zero p hp
    obtain rfl := Path.eq_nil_of_length_zero q hq
    rfl
  | succ L ih =>
    intro j
    have : ∀ b, Finite {q : Path i b // q.length = L} := ih
    have : Finite (Σ b : V, {q : Path i b // q.length = L} × (b ⟶ j)) := inferInstance
    exact Finite.of_equiv _ (succEquiv i j L).symm

lemma card_paths_zero [DecidableEq V] (i j : V) :
    Nat.card {p : Path i j // p.length = 0} = if i = j then 1 else 0 := by
  split_ifs with hij
  · subst hij
    rw [Nat.card_eq_one_iff_exists]
    refine ⟨⟨Path.nil, rfl⟩, ?_⟩
    rintro ⟨q, hq⟩
    exact Subtype.ext (Path.eq_nil_of_length_zero q hq)
  · rw [Nat.card_eq_zero]
    left
    exact ⟨fun ⟨p, hp⟩ => hij (Path.eq_of_length_zero p hp)⟩

/-- Repeating a cycle `n` times. -/
def cyclePow {a : V} (p : Path a a) : ℕ → Path a a
  | 0 => Path.nil
  | n + 1 => (cyclePow p n).comp p

lemma length_cyclePow {a : V} (p : Path a a) (n : ℕ) :
    (cyclePow p n).length = n * p.length := by
  induction n with
  | zero => simp [cyclePow]
  | succ n ih => simp [cyclePow, Path.length_comp, ih, Nat.succ_mul]

end QuiverPathCount

open QuiverPathCount

/-- **Finite exactly when acyclic.** For a finite quiver `Q` (finitely many vertices and
finitely many arrows, loops and repeated arrows allowed) and a field `k`, the path algebra
`kQ`, which has the paths of `Q` as a basis, is finite-dimensional over `k` exactly when `Q`
has no directed cycle, that is, when every path from a vertex back to itself is the trivial
path of length 0. -/
theorem path_algebra_finite_dimensional_iff_acyclic (k : Type*) [Field k]
    [Fintype V] [∀ a b : V, Fintype (a ⟶ b)] :
    FiniteDimensional k (PathSpace k V) ↔ ∀ (a : V) (p : Path a a), p.length = 0 := by
  classical
  constructor
  · intro hfd
    have hfin : Finite (Σ a b : V, Path a b) :=
      Module.Finite.finite_basis (Finsupp.basisSingleOne : Module.Basis _ k (PathSpace k V))
    intro a p
    by_contra hp
    have hinj : Function.Injective
        (fun n : ℕ => (⟨a, a, cyclePow p n⟩ : Σ a b : V, Path a b)) := by
      intro m n hmn
      have := congrArg (fun x : (Σ a b : V, Path a b) => x.2.2.length) hmn
      simp only [length_cyclePow] at this
      exact Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hp) this
    have : Finite ℕ := Finite.of_injective _ hinj
    exact not_finite ℕ
  · intro h
    have hpath : ∀ a b : V, Finite (Path a b) := by
      intro a b
      have : ∀ L : Fin (Fintype.card V), Finite {q : Path a b // q.length = L} :=
        fun L => finite_paths_of_length a L b
      have : Finite (Σ L : Fin (Fintype.card V), {q : Path a b // q.length = L}) :=
        Finite.instSigma
      let f : Path a b → Σ L : Fin (Fintype.card V), {q : Path a b // q.length = L} :=
        fun p => ⟨⟨p.length, length_lt_card_of_acyclic h p⟩, ⟨p, rfl⟩⟩
      let g : (Σ L : Fin (Fintype.card V), {q : Path a b // q.length = L}) → Path a b :=
        fun x => x.2.1
      have hgf : Function.LeftInverse g f := fun _ => rfl
      exact Finite.of_injective f hgf.injective
    have := hpath
    exact Module.Finite.of_basis (Finsupp.basisSingleOne : Module.Basis _ k (PathSpace k V))

/-- **Paths are counted by adjacency powers.** In a finite quiver with adjacency matrix `A`
(`A i j` counts the arrows from `i` to `j`), the number of paths of length `L` from `i` to `j`
is the entry `(A ^ L) i j`. -/
theorem card_paths_of_length_eq_adjMatrix_pow [Fintype V] [DecidableEq V]
    [∀ a b : V, Fintype (a ⟶ b)] (L : ℕ) (i j : V) :
    Nat.card {p : Path i j // p.length = L} = (adjMatrix V ^ L) i j := by
  induction L generalizing j with
  | zero =>
    rw [card_paths_zero, pow_zero, Matrix.one_apply]
  | succ L ih =>
    have : ∀ b, Finite {q : Path i b // q.length = L} := fun b => finite_paths_of_length i L b
    rw [Nat.card_congr (succEquiv i j L), Nat.card_sigma, pow_succ, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Nat.card_prod, ih, Nat.card_eq_fintype_card]
    rfl

/-- **No cycle, so no long paths.** If a finite quiver with `n` vertices has no directed cycle,
then every path has at most `n - 1` arrows, so the `n`-th power of its adjacency matrix is 0. -/
theorem adjMatrix_pow_card_eq_zero_of_acyclic [Fintype V] [DecidableEq V]
    [∀ a b : V, Fintype (a ⟶ b)] (h : ∀ (a : V) (p : Path a a), p.length = 0) :
    adjMatrix V ^ Fintype.card V = 0 := by
  ext i j
  rw [← card_paths_of_length_eq_adjMatrix_pow, Matrix.zero_apply, Nat.card_eq_zero]
  left
  exact ⟨fun ⟨p, hp⟩ => by
    have := length_lt_card_of_acyclic h p
    omega⟩

/-! Worked whole-number examples from the card. -/

-- 1 → 2 → 3: adjacency matrix, A^3 = 0, path counts C = I + A + A^2, six paths in all.
example : (!![0, 1, 0; 0, 0, 1; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℕ) ^ 3 = 0 := by decide
example : (1 + !![0, 1, 0; 0, 0, 1; 0, 0, 0] + !![0, 1, 0; 0, 0, 1; 0, 0, 0] ^ 2 :
    Matrix (Fin 3) (Fin 3) ℕ) = !![1, 1, 1; 0, 1, 1; 0, 0, 1] := by decide
example : ∑ i : Fin 3, ∑ j : Fin 3, (!![1, 1, 1; 0, 1, 1; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℕ) i j
    = 6 := by decide
-- C (I - A) = I on 1 → 2 → 3.
example : (!![1, 1, 1; 0, 1, 1; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℤ) *
    (1 - !![0, 1, 0; 0, 0, 1; 0, 0, 0]) = 1 := by decide
-- Kronecker quiver, two arrows 1 → 2: A^2 = 0 and I + A has entries summing to 4 paths.
example : (!![0, 2; 0, 0] : Matrix (Fin 2) (Fin 2) ℕ) ^ 2 = 0 := by decide
example : ∑ i : Fin 2, ∑ j : Fin 2, ((1 + !![0, 2; 0, 0] : Matrix (Fin 2) (Fin 2) ℕ)) i j
    = 4 := by decide
-- Euler form ⟨d, e⟩ = dᵀ (I - A) e: on 1 → 2, ⟨(1, 0), (0, 1)⟩ = -1; on the Kronecker quiver, -2.
example : (![1, 0] : Fin 2 → ℤ) ⬝ᵥ ((1 - !![0, 1; 0, 0]) *ᵥ ![0, 1]) = -1 := by decide
example : (![1, 0] : Fin 2 → ℤ) ⬝ᵥ ((1 - !![0, 2; 0, 0]) *ᵥ ![0, 1]) = -2 := by decide

#print axioms path_of_mem_verts
#print axioms card_verts_of_acyclic
#print axioms length_lt_card_of_acyclic
#print axioms finite_paths_of_length
#print axioms card_paths_zero
#print axioms length_cyclePow
#print axioms path_algebra_finite_dimensional_iff_acyclic
#print axioms card_paths_of_length_eq_adjMatrix_pow
#print axioms adjMatrix_pow_card_eq_zero_of_acyclic
