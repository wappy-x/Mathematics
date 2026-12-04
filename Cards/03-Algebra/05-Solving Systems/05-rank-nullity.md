# Rank and nullity: what a matrix keeps and what it kills, and why the two counts add up to the number of inputs

[Syllabus](../../../SYLLABUS.md) → [Algebra](../README.md) → [Solving Systems](../README.md#s05) → Rank and nullity

---

## General Overview

A game draws a 3D model on a flat screen, straight on. The model lives in a room with three directions: across, up, and depth — how far from the camera. The screen has two, so something must go.

The thing throwing it away is a matrix, written row by row in square brackets: `[[1, 0, 0], [0, 1, 0]]`. Two rows, three columns. Feed it a model point, written in round brackets as (3, 4, 5), and out comes the screen point (3, 4): across and up came through, depth did not.

Slide the point back to (3, 4, 9) and the picture is still (3, 4): a whole direction makes no difference to the output. Two directions kept, one killed, three fed in.

**A matrix keeps some directions and kills the rest, and the two counts always add up to the number of columns: the number of numbers you fed in.**

**What kind of fact this is:** a theorem, proved on this card in Why it works; rank and nullity are definitions.

### The picture: three directions in, two out, one dead

```mermaid
flowchart LR
  IN["the model<br>3 directions in:<br>across, up, depth"] --> P["the projector<br>rows (1, 0, 0) and (0, 1, 0)"]
  P --> KEPT["kept: across and up<br>the whole screen<br>rank 2"]
  P --> DEAD["killed: depth<br>the direction (0, 0, 1)<br>nullity 1"]
  KEPT --> SUM["2 + 1 = 3<br>the number of inputs"]
  DEAD --> SUM
```

Those two arrows are the projector's own axes. Not every direction is so tidy: (1, 0, 1) is neither kept nor killed, landing on (1, 0) minus its depth. What always falls into two piles is the columns, which the proof sorts.

---

## The formula

```math
\text{rank}(A) + \text{nullity}(A) = n
```

**Read it aloud:** the directions the matrix keeps, plus the directions it kills, is the number of numbers you feed in.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A`$ | the matrix, read as a machine: numbers in, numbers out | `[[1, 0, 0], [0, 1, 0]]` | — |
| $`n`$ | the number of columns: how many numbers go in | 3 | more to share between kept and killed |
| $`m`$ | the number of rows: how many numbers come out | 2 | more room to land in, the sum unchanged |
| $`x`$ | one input, a list of $`n`$ numbers | (3, 4, 5) | — |
| rank(A) | independent directions that survive: the size of the **column space**, or image — what the matrix hits | 2 | fewer get killed; the sum stays at $`n`$ |
| nullity(A) | independent directions sent to nothing: the size of the **null space**, or kernel — what it kills | 1 | fewer survive, same trade |

"Independent" means directions that are not copies or mixtures of each other ([Basis and dimension](../03-Vectors/05-basis-and-dimension.md)).

### When it holds

- **Finitely many rows and columns of ordinary numbers.** Both piles then have a size, and a column count to add them to.
- **A matrix, with nothing added on.** Shift every output by a fixed amount and the inputs sent to nothing no longer include the zero input: not a pile of directions at all.
- **Exact arithmetic.** A column nearly a mixture of the others still carries its own pivot, so measured data reads a rank too high; [The singular value decomposition](../07-Eigenvalues%20and%20Symmetric%20Matrices/06-singular-value-decomposition.md) grades near misses.

---

## Why it works

### Step 0: two inputs collide exactly when their difference dies

The points (3, 4, 5) and (3, 4, 9) both draw (3, 4). Subtract one from the other: (0, 0, 4). Feed that to the projector and nothing comes out — the zero output.

A matrix applied to a difference gives the difference of the results ([Linear maps](../04-Matrices/04-linear-maps-as-matrices.md)). So every collision is a killed direction showing up twice: counting killed directions counts every way information is lost.

### Step 1: elimination sorts the columns into two piles

Run the three legal row moves from [Gaussian elimination](02-gaussian-elimination.md) until the matrix is a staircase: each row starts further right than the row above, and all-zero rows sit at the bottom. Each column then either carries a pivot — the leading entry of a step — or it does not. No third option: pivot columns and free columns.

The projector is already a staircase, column 1 leading row 1, column 2 leading row 2, column 3 leading nothing: two pivot columns, one free.

### Step 2: each free column buys exactly one killed direction

To find an input the matrix kills, set the free column's number to 1, every other free number to 0, and let the staircase fill the rest in. For the projector, depth = 1 forces across = 0 and up = 0: the killed direction is (0, 0, 1).

Do that once per free column. The results are independent, they reach every killed input, and row moves never change which inputs die. So the nullity is the number of free columns.

### Step 3: each pivot column carries one surviving direction

The pivot columns are independent, and every free column is a mixture of the pivot columns to its left. Row moves keep those mixtures, so the matching columns of the original matrix are a basis for its column space: independent directions that build all of it ([Basis and dimension](../03-Vectors/05-basis-and-dimension.md)). So the rank is the number of pivot columns.

The projector's columns 1 and 2 are (1, 0) and (0, 1) — the whole screen. Rank 2. The loss is on the way in, not the way out.

<details>
<summary>Detailed proof: each pile really is a basis</summary>

Take the staircase in reduced form: every pivot is 1, its column 0 elsewhere. Row moves are reversible, so the staircase kills exactly what the matrix kills.

**Killed.** Step 2's directions are killed, and each carries a 1 where the others carry 0, so none is a mixture of the rest. They miss nothing. From a killed input, subtract those directions, weighted by its own free numbers. The leftover is killed with 0 in every free place, so each staircase row forces its pivot place to 0 too: nothing is left.

**Kept.** A mixture of pivot columns cancelling to nothing is a killed input with 0 in every free place, so that reading makes it zero: those columns are independent. Read backwards, they make each free column a mixture of pivot columns to its left. So the pivot columns build the whole column space.

</details>

### Step 4: add the piles back together

Every column sits in exactly one pile, so the two counts are all $`n`$ columns: rank plus nullity is $`n`$. Keep one more direction and you kill one fewer — a stock-take, not a discovery.

<details>
<summary>What about the rows?</summary>

The **row space** is everything you can build out of the rows, and its size is also the rank — which is why nobody says "column rank" out loud. Its leftover is the **left null space**: mixtures of rows cancelling to nothing, $`m`$ minus the rank of them. With this card's two, these are the four fundamental subspaces ([The four fundamental subspaces](../06-Dot%20Products%20and%20Best%20Fits/05-four-fundamental-subspaces.md)).

</details>

**The other route.** The rank is also the size of the biggest square block cut from the matrix — any rows with any columns — whose determinant is not zero, or 0 if every entry is zero ([Determinants](04-determinants.md)). The determinant is the one number that says how much a square block stretches space, so such a block squashes nothing flat. It shares no working with elimination, which is why the code takes it as the second road.

---

## Worked numbers, by hand

The projector, step by step.

| Step | Arithmetic | Value |
| --- | --- | --- |
| the matrix | `[[1, 0, 0], [0, 1, 0]]`, rows by columns | 2 by 3 |
| elimination | already a staircase | unchanged |
| pivot columns | column 1 leads row 1, column 2 leads row 2 | 1, 2 |
| **rank** | count the pivots | **2** |
| free columns | column 3 leads nothing | 3 |
| the killed direction | depth = 1 forces across = 0, up = 0 | (0, 0, 1) |
| **nullity** | count the killed directions | **1** |
| **rank + nullity** | 2 + 1 | **3 = columns** |

One direction's worth of the model is gone: the screen point (3, 4) has not one source but a line of them, (3, 4, 0) plus any amount of (0, 0, 1).

**A harder one.** The flattener B = `[[1, 2, 3], [2, 4, 6]]` is also 2 by 3. But its second row is twice its first, so one row move wipes it out: a staircase with one step. One pivot column, two free — rank 1, nullity 2, 1 + 2 still 3. B squashes the whole model onto one line.

```
five blocks = one direction, out of 3 inputs in both cases
P kept, the rank         ██████████  2
P killed, the nullity    █████       1
B kept, the rank         █████       1
B killed, the nullity    ██████████  2
```

Neither split changes the total, 3.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Adding rank and nullity to the number of rows | nullity 0 for the projector | The sum counts inputs, and there are 3 |
| Counting nonzero rows as the rank | rank 2 for the flattener | B's second row is twice its first; 1 pivot survives |
| Keeping that wrong rank and adding | 2 + 2 = 4, not 3 | If rank plus free columns is more than the column count, the rank was not found by elimination |

The code prints all three wrong numbers.

---

## Code, from first principles, and it actually runs

Nothing is imported, and the rank is reached two ways that share no working. Road one runs the row moves, counts pivots, and reads a killed direction off each free column. Road two finds the biggest square block whose determinant is not zero, that determinant written out by hand. Each killed direction is fed back to check it dies.

### Python

```python
# Rank and nullity -- the check behind the card.  Nothing is imported.  P is the
# projector: a 3D model in, a flat screen picture out; B flattens harder.  Two roads
# to the rank: count the staircase's pivots, or take the biggest square block whose
# determinant is not zero.  Every number quoted on the card is printed below.
P = [[1.0, 0.0, 0.0], [0.0, 1.0, 0.0]]           # keeps across and up, kills depth
B = [[1.0, 2.0, 3.0], [2.0, 4.0, 6.0]]           # row 2 is twice row 1
def combos(xs, k):                               # every k of the items, in order
    if k == 0 or len(xs) < k: return [[]] if k == 0 else []
    return [[xs[0]] + c for c in combos(xs[1:], k - 1)] + combos(xs[1:], k)
def det(M):                                      # determinant, expanding the top row
    if len(M) == 1: return M[0][0]
    return sum((-1) ** j * M[0][j] * det([r[:j] + r[j+1:] for r in M[1:]]) for j in range(len(M)))
def staircase(A):                                # legal row moves, until a pivot stands alone
    M, piv, r = [row[:] for row in A], [], 0
    for c in range(len(A[0])):
        s = next((i for i in range(r, len(M)) if abs(M[i][c]) > 1e-9), None)
        if s is None: continue                   # no pivot in this column: it is free
        M[r], M[s] = M[s], M[r]
        M[r] = [x / M[r][c] for x in M[r]]
        for i in range(len(M)):
            if i != r: M[i] = [a - M[i][c] * b for a, b in zip(M[i], M[r])]
        piv.append(c); r += 1
    return M, piv
def killed(A):                                   # one direction per column with no pivot
    M, piv, out = *staircase(A), []
    for j in (c for c in range(len(A[0])) if c not in piv):
        v = [0.0] * len(A[0]); v[j] = 1.0
        for i, c in enumerate(piv): v[c] = 0.0 - M[i][j]
        out.append(v)
    return out
def rank_by_blocks(A):                           # road 2: no elimination in here at all
    for k in range(min(len(A), len(A[0])), 0, -1):
        for rs in combos(list(range(len(A))), k):
            for cs in combos(list(range(len(A[0]))), k):
                if abs(det([[A[i][j] for j in cs] for i in rs])) > 1e-9: return k
    return 0
def apply(A, v): return [sum(a * b for a, b in zip(row, v)) for row in A]
def show(v): return "(" + ", ".join(f"{x:g}" for x in v) + ")"
def report(name, A):
    piv, ks, n = staircase(A)[1], killed(A), len(A[0])
    print(f"{name}: {len(A)} rows x {n} columns")
    print(f"  pivot columns             {', '.join(str(c + 1) for c in piv)}")
    print(f"  rank, by pivots           {len(piv)}")
    print(f"  rank, by biggest block    {rank_by_blocks(A)}")
    print(f"  nullity                   {len(ks)}")
    print(f"  killed directions         {', '.join(show(v) for v in ks)}")
    print(f"  rank + nullity            {len(piv)} + {len(ks)} = {len(piv) + len(ks)} = columns")
    return len(piv), ks
rP, kP = report("projector P = [[1, 0, 0], [0, 1, 0]]", P)
rB, kB = report("flattener B = [[1, 2, 3], [2, 4, 6]]", B)
front, back = [3.0, 4.0, 5.0], [3.0, 4.0, 9.0]
print(f"two model points            {show(front)} and {show(back)} both land on {show(apply(P, front))}")
print(f"their difference            {show([0.0, 0.0, 4.0])} = 4 x {show(kP[0])}, a killed direction")
print(f"every model point there     x = {show([3.0, 4.0, 0.0])} + t x {show(kP[0])}")
print(f"mistakes: rows - rank gives nullity {len(P) - rP} for P; B's {len(B)} nonzero rows read as rank {len(B)} give {len(B)} + {len(kB)} = {len(B) + len(kB)}, not {len(B[0])}")
assert rP == rank_by_blocks(P) and rB == rank_by_blocks(B)       # two roads, one rank
assert rP + len(kP) == len(P[0]) and rB + len(kB) == len(B[0])   # the theorem itself
assert all(max(abs(x) for x in apply(A, v)) < 1e-9 for A, ks in ((P, kP), (B, kB)) for v in ks)
assert apply(P, front) == apply(P, back) == [3.0, 4.0]           # depth moved, picture did not
print("ALL CHECKS PASS")
```

**Ran 2026-09-19 on macOS, Python 3.14.6, standard library only. All checks passed. Output, pasted from the run:**

```
projector P = [[1, 0, 0], [0, 1, 0]]: 2 rows x 3 columns
  pivot columns             1, 2
  rank, by pivots           2
  rank, by biggest block    2
  nullity                   1
  killed directions         (0, 0, 1)
  rank + nullity            2 + 1 = 3 = columns
flattener B = [[1, 2, 3], [2, 4, 6]]: 2 rows x 3 columns
  pivot columns             1
  rank, by pivots           1
  rank, by biggest block    1
  nullity                   2
  killed directions         (-2, 1, 0), (-3, 0, 1)
  rank + nullity            1 + 2 = 3 = columns
two model points            (3, 4, 5) and (3, 4, 9) both land on (3, 4)
their difference            (0, 0, 4) = 4 x (0, 0, 1), a killed direction
every model point there     x = (3, 4, 0) + t x (0, 0, 1)
mistakes: rows - rank gives nullity 0 for P; B's 2 nonzero rows read as rank 2 give 2 + 2 = 4, not 3
ALL CHECKS PASS
```

### Rust

Same rows, same labels, built with `rustc --edition 2021 -O`.

```rust
// Rank and nullity -- the same check as rank_nullity_check.py, in Rust.  No crates.
// P is the projector: a 3D model in, a flat screen picture out; B flattens harder.
// Two roads to the rank: the staircase's pivots, or the biggest square block whose
// determinant is not zero.  Same rows, same labels, same numbers as the Python.
type Mat = Vec<Vec<f64>>;
fn combos(xs: &[usize], k: usize) -> Vec<Vec<usize>> {   // every k of the items, in order
    if k == 0 || xs.len() < k { return if k == 0 { vec![vec![]] } else { vec![] }; }
    let mut out: Vec<Vec<usize>> = combos(&xs[1..], k - 1).into_iter()
        .map(|c| [vec![xs[0]], c].concat()).collect();
    out.extend(combos(&xs[1..], k)); out
}
fn det(m: &Mat) -> f64 {                                 // determinant, expanding the top row
    if m.len() == 1 { return m[0][0]; }
    (0..m.len()).map(|j| {
        let minor: Mat = m[1..].iter().map(|r| [&r[..j], &r[j + 1..]].concat()).collect();
        (if j % 2 == 0 { 1.0 } else { -1.0 }) * m[0][j] * det(&minor)
    }).sum()
}
fn staircase(a: &Mat) -> (Mat, Vec<usize>) {             // legal row moves, until a pivot stands alone
    let (mut m, mut piv, mut r) = (a.clone(), Vec::new(), 0usize);
    for c in 0..a[0].len() {
        let s = match (r..m.len()).find(|&i| m[i][c].abs() > 1e-9) {
            None => continue, Some(i) => i };             // no pivot in this column: it is free
        m.swap(r, s);
        let pv = m[r][c]; for x in m[r].iter_mut() { *x /= pv; }
        for i in 0..m.len() {
            let f = m[i][c];
            if i != r { for j in 0..m[i].len() { m[i][j] -= f * m[r][j]; } }
        }
        piv.push(c); r += 1;
    }
    (m, piv) }
fn killed(a: &Mat) -> Mat {                              // one direction per column with no pivot
    let ((m, piv), n, mut out) = (staircase(a), a[0].len(), Vec::new());
    for j in (0..n).filter(|c| !piv.contains(c)) {
        let mut v = vec![0.0; n]; v[j] = 1.0;
        for (i, &c) in piv.iter().enumerate() { v[c] = 0.0 - m[i][j]; }
        out.push(v); }
    out
}
fn rank_by_blocks(a: &Mat) -> usize {                    // road 2: no elimination in here at all
    let (rows, cols): (Vec<usize>, Vec<usize>) = ((0..a.len()).collect(), (0..a[0].len()).collect());
    for k in (1..=rows.len().min(cols.len())).rev() {
        for rs in combos(&rows, k) { for cs in combos(&cols, k) {
            let blk: Mat = rs.iter().map(|&i| cs.iter().map(|&j| a[i][j]).collect()).collect();
            if det(&blk).abs() > 1e-9 { return k; }
        } }
    }
    0
}
fn apply(a: &Mat, v: &[f64]) -> Vec<f64> { a.iter().map(|r| r.iter().zip(v).map(|(x, y)| x * y).sum()).collect() }
fn show(v: &[f64]) -> String { format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn report(name: &str, a: &Mat) -> (usize, Mat) {
    let (piv, ks, n) = (staircase(a).1, killed(a), a[0].len());
    println!("{}: {} rows x {} columns", name, a.len(), n);
    println!("  pivot columns             {}", piv.iter().map(|c| (c + 1).to_string()).collect::<Vec<_>>().join(", "));
    println!("  rank, by pivots           {}", piv.len());
    println!("  rank, by biggest block    {}", rank_by_blocks(a));
    println!("  nullity                   {}", ks.len());
    println!("  killed directions         {}", ks.iter().map(|v| show(v)).collect::<Vec<_>>().join(", "));
    println!("  rank + nullity            {} + {} = {} = columns", piv.len(), ks.len(), piv.len() + ks.len());
    (piv.len(), ks)
}
fn main() {
    let p: Mat = vec![vec![1.0, 0.0, 0.0], vec![0.0, 1.0, 0.0]];   // keeps across and up, kills depth
    let b: Mat = vec![vec![1.0, 2.0, 3.0], vec![2.0, 4.0, 6.0]];   // row 2 is twice row 1
    let (r_p, k_p) = report("projector P = [[1, 0, 0], [0, 1, 0]]", &p);
    let (r_b, k_b) = report("flattener B = [[1, 2, 3], [2, 4, 6]]", &b);
    let (front, back) = ([3.0, 4.0, 5.0], [3.0, 4.0, 9.0]);
    println!("two model points            {} and {} both land on {}", show(&front), show(&back), show(&apply(&p, &front)));
    println!("their difference            {} = 4 x {}, a killed direction", show(&[0.0, 0.0, 4.0]), show(&k_p[0]));
    println!("every model point there     x = {} + t x {}", show(&[3.0, 4.0, 0.0]), show(&k_p[0]));
    println!("mistakes: rows - rank gives nullity {} for P; B's {} nonzero rows read as rank {} give {} + {} = {}, not {}",
             p.len() - r_p, b.len(), b.len(), b.len(), k_b.len(), b.len() + k_b.len(), b[0].len());
    assert!(r_p == rank_by_blocks(&p) && r_b == rank_by_blocks(&b));           // two roads, one rank
    assert!(r_p + k_p.len() == p[0].len() && r_b + k_b.len() == b[0].len());   // the theorem itself
    for (a, ks) in [(&p, &k_p), (&b, &k_b)] { for v in ks { assert!(apply(a, v).iter().all(|x| x.abs() < 1e-9)); } }
    assert!(apply(&p, &front) == apply(&p, &back) && apply(&p, &front) == vec![3.0, 4.0]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-09-19 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
projector P = [[1, 0, 0], [0, 1, 0]]: 2 rows x 3 columns
  pivot columns             1, 2
  rank, by pivots           2
  rank, by biggest block    2
  nullity                   1
  killed directions         (0, 0, 1)
  rank + nullity            2 + 1 = 3 = columns
flattener B = [[1, 2, 3], [2, 4, 6]]: 2 rows x 3 columns
  pivot columns             1
  rank, by pivots           1
  rank, by biggest block    1
  nullity                   2
  killed directions         (-2, 1, 0), (-3, 0, 1)
  rank + nullity            1 + 2 = 3 = columns
two model points            (3, 4, 5) and (3, 4, 9) both land on (3, 4)
their difference            (0, 0, 4) = 4 x (0, 0, 1), a killed direction
every model point there     x = (3, 4, 0) + t x (0, 0, 1)
mistakes: rows - rank gives nullity 0 for P; B's 2 nonzero rows read as rank 2 give 2 + 2 = 4, not 3
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the three general claims for every matrix of ordinary numbers, of any size.

- The rank plus the nullity is the number of columns.
- Two inputs give the same output exactly when the matrix kills their difference.
- Different inputs always give different outputs exactly when the nullity is 0.

Finding each matrix's rank and nullity, by elimination and by the biggest square block, is left to the Python and Rust checks.

```lean
-- Rank and nullity: for every matrix of real numbers, the directions it keeps plus the directions it kills add up to its number of columns, two inputs collide exactly when their difference is killed, and nullity 0 means different inputs always give different outputs.
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

open Matrix

/-! A matrix with `m` rows and `n` columns of real numbers is `A : Matrix (Fin m) (Fin n) ℝ`.
An input is a list of `n` real numbers, `x : Fin n → ℝ`, and `A *ᵥ x` is the output.
`A.mulVecLin` is the matrix read as a machine (a linear map) from inputs to outputs.
Mathlib's `A.rank` is the dimension of the column space: everything the matrix hits
(the range of `A.mulVecLin`). The nullity is the dimension of the null space: every input the
matrix sends to zero, `Module.finrank ℝ (LinearMap.ker A.mulVecLin)`. -/

/-- Rank plus nullity is the number of columns. For every matrix of real numbers, with any
finite number `m` of rows and `n` of columns, the number of independent directions it keeps
(the rank, the size of the column space) plus the number of independent directions it sends to
zero (the nullity, the size of the null space) is `n`, the number of numbers fed in. -/
theorem rank_add_nullity_eq_columns {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    A.rank + Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n := by
  have h := A.mulVecLin.finrank_range_add_finrank_ker
  rw [Module.finrank_fin_fun] at h
  exact h

/-- Step 0: two inputs collide exactly when their difference dies. For every real matrix `A`
and any two inputs `x` and `y`, `A` gives them the same output exactly when `A` sends their
difference `x - y` to zero. -/
theorem collide_iff_difference_killed {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (x y : Fin n → ℝ) :
    A *ᵥ x = A *ᵥ y ↔ A *ᵥ (x - y) = 0 := by
  rw [Matrix.mulVec_sub, sub_eq_zero]

/-- Nullity 0 is one-to-one. For every real matrix `A`, different inputs always give different
outputs exactly when the nullity of `A` is 0. -/
theorem one_to_one_iff_nullity_zero {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    Function.Injective (fun x : Fin n → ℝ => A *ᵥ x) ↔
      Module.finrank ℝ (LinearMap.ker A.mulVecLin) = 0 := by
  rw [Submodule.finrank_eq_zero, LinearMap.ker_eq_bot]
  rfl

-- The projector P = [[1, 0, 0], [0, 1, 0]] sends (3, 4, 5) and (3, 4, 9) both to (3, 4).
example : (!![1, 0, 0; 0, 1, 0] : Matrix (Fin 2) (Fin 3) ℤ) *ᵥ ![3, 4, 5] = ![3, 4] ∧
    (!![1, 0, 0; 0, 1, 0] : Matrix (Fin 2) (Fin 3) ℤ) *ᵥ ![3, 4, 9] = ![3, 4] := by decide
-- Their difference is (0, 0, 4) = 4 × (0, 0, 1), and the projector kills both.
example : (![3, 4, 9] : Fin 3 → ℤ) - ![3, 4, 5] = ![0, 0, 4] ∧
    (![0, 0, 4] : Fin 3 → ℤ) = (4 : ℤ) • ![0, 0, 1] ∧
    (!![1, 0, 0; 0, 1, 0] : Matrix (Fin 2) (Fin 3) ℤ) *ᵥ ![0, 0, 4] = 0 ∧
    (!![1, 0, 0; 0, 1, 0] : Matrix (Fin 2) (Fin 3) ℤ) *ᵥ ![0, 0, 1] = 0 := by decide
-- The projector keeps 2 and kills 1: 2 + 1 = 3, the number of columns.
example : (2 : ℕ) + 1 = 3 := by decide
-- The flattener B = [[1, 2, 3], [2, 4, 6]]: row 2 is twice row 1, and B kills (-2, 1, 0) and (-3, 0, 1).
example : (!![1, 2, 3; 2, 4, 6] : Matrix (Fin 2) (Fin 3) ℤ) 1 =
      (2 : ℤ) • (!![1, 2, 3; 2, 4, 6] : Matrix (Fin 2) (Fin 3) ℤ) 0 ∧
    (!![1, 2, 3; 2, 4, 6] : Matrix (Fin 2) (Fin 3) ℤ) *ᵥ ![-2, 1, 0] = 0 ∧
    (!![1, 2, 3; 2, 4, 6] : Matrix (Fin 2) (Fin 3) ℤ) *ᵥ ![-3, 0, 1] = 0 := by decide
-- The flattener keeps 1 and kills 2: 1 + 2 = 3.
example : (1 : ℕ) + 2 = 3 := by decide
-- The mistakes: rows minus rank gives nullity 2 - 2 = 0 for P; reading B's rank as 2 gives 2 + 2 = 4, not 3.
example : (2 : ℕ) - 2 = 0 ∧ (2 : ℕ) + 2 = 4 ∧ (2 : ℕ) + 2 ≠ 3 := by decide
-- Try changing: B's second row as (2, 4, 7) still kills (-2, 1, 0), and the sum is 2 + 1 = 3.
example : (!![1, 2, 3; 2, 4, 7] : Matrix (Fin 2) (Fin 3) ℤ) *ᵥ ![-2, 1, 0] = 0 ∧
    (2 : ℕ) + 1 = 3 := by decide
-- Try changing: a dead fourth column on P kills (0, 0, 0, 1) as well as (0, 0, 1, 0); 2 + 2 = 4.
example : (!![1, 0, 0, 0; 0, 1, 0, 0] : Matrix (Fin 2) (Fin 4) ℤ) *ᵥ ![0, 0, 1, 0] = 0 ∧
    (!![1, 0, 0, 0; 0, 1, 0, 0] : Matrix (Fin 2) (Fin 4) ℤ) *ᵥ ![0, 0, 0, 1] = 0 ∧
    (2 : ℕ) + 2 = 4 := by decide
-- Try changing: P with a third row (0, 0, 1) sends (3, 4, 5) to itself.
example : (!![1, 0, 0; 0, 1, 0; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℤ) *ᵥ ![3, 4, 5] = ![3, 4, 5] := by
  decide

#print axioms rank_add_nullity_eq_columns
#print axioms collide_iff_difference_killed
#print axioms one_to_one_iff_nullity_zero
```

**Checked 2026-11-11 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'rank_add_nullity_eq_columns' depends on axioms: [propext, Classical.choice, Quot.sound]
'collide_iff_difference_killed' depends on axioms: [propext, Classical.choice, Quot.sound]
'one_to_one_iff_nullity_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. An assert stops the program if a number comes out wrong.
> - **Let the camera keep depth.** Give `P` a third row, `[0.0, 0.0, 1.0]`: rank 3, nullity 0, and (3, 4, 5) lands on itself. The killed-directions line is empty, and the program stops for want of one.
> - **Break the flattener's copied row.** Change B's second row to `[2.0, 4.0, 7.0]`: B gains a pivot, so rank 2, nullity 1, killed direction (-2, 1, 0), sum still 3.
> - **Bolt a dead column onto the projector.** Give both of P's rows a fourth entry, `0.0`: rank stays 2, nullity 2, the sum 4. It never counted rows.

---

## The usual mistake

> [!warning]
> **Adding up to the wrong number.** Rank plus nullity is the number of columns, not the number of rows. The projector has 2 rows and 3 columns; rank 2 plus nullity 1 is 3, the column count. Do it with rows and nullity comes out 0, saying the projector throws nothing away — while it is flattening a whole room onto a screen.
>
> - **Counting nonzero rows as the rank.** The flattener's rows both look full, but the second is twice the first. Elimination leaves rank 1, and 1 + 2 = 3; skipping it counts rank 2 and the impossible sum 2 + 2 = 4.
> - **Putting the null space in the wrong room.** The killed direction (0, 0, 1) has three numbers, because it is an input; screen points have two. Only the two counts are ever added.
> - **Reading rank as how full the matrix looks.** The projector is mostly zeros and has rank 2; the flattener has no zero anywhere and has rank 1. Rank counts independence, not ink.

---

## Where you meet it in real life

- **Every frame of a 3D game.** Depth dies on the way to the screen, which is why a renderer keeps a depth buffer: the flat picture cannot say what is in front.
- **Reading A x = b before solving it.** Nullity 0 means at most one answer; nullity 1 means none, or a line of them — one answer plus any amount of the killed direction ([Solving A x = b](01-matrix-equation-ax-b.md)).
- **Undoing a matrix, and one-to-one.** Nullity 0 says different inputs always give different outputs ([One-to-one and onto](../../01-Foundations/08-Relations%20and%20Functions/04-injective-surjective-bijective.md)), since collisions are killed directions. For a square matrix that is exactly when an inverse exists, the same fact as a nonzero determinant ([The inverse matrix](03-inverse-matrix.md), [Determinants](04-determinants.md)).
- **Spreadsheets and sensors.** A table with one column the sum of two others has nullity above zero, so fitting anything to it gives infinitely many equally good answers, not one. Rank warns first.

> **Say it back**
> Some input directions come through a matrix, some are sent to nothing. The count coming through is the rank, the count that dies is the nullity, and they add to the number of columns — going in, not coming out. Elimination gives both: pivot columns the rank, free columns the nullity. The projector `[[1, 0, 0], [0, 1, 0]]` keeps 2 and kills 1: 2 + 1 = 3.

---

## What this builds on

- [Gaussian elimination](02-gaussian-elimination.md): the row moves that build the staircase, and the pivots counted here.
- [Linear maps](../04-Matrices/04-linear-maps-as-matrices.md): a matrix read as a machine — what makes Step 0's rule true.
- [Basis and dimension](../03-Vectors/05-basis-and-dimension.md): what counting independent directions means, so both counts are numbers.
- [One-to-one and onto](../../01-Foundations/08-Relations%20and%20Functions/04-injective-surjective-bijective.md): one-to-one and onto in words. Nullity 0 is one-to-one; rank equal to $`m`$ is onto.

## Where this goes next

- [Cramer's rule](06-cramers-rule-and-the-adjugate.md): on a square matrix with nullity 0, each unknown is a ratio of two determinants.
- [The singular value decomposition](../07-Eigenvalues%20and%20Symmetric%20Matrices/06-singular-value-decomposition.md): splits any matrix into stretches, where the number of nonzero stretch sizes equals the rank.
- [Buckingham Pi](../../13-Engineering%20mathematics/01-Units%20and%20Modelling/02-dimensional-analysis-and-buckingham-pi.md): counts how many unit-free ratios a physics formula can use, as the nullity of a units table.
- [Can you steer every state, and can you see every state](../../13-Engineering%20mathematics/04-State%20Space%20and%20Optimal%20Control/03-controllability-and-observability.md): rank tests whether a control system can reach every state and infer every state from sensors.
- [Homology groups](../../17-Topology/05-Homology/02-homology-groups.md): compares what one boundary map kills with what the next one reaches to count holes in shapes.
- [Mayer-Vietoris and exact sequences](../../17-Topology/05-Homology/06-mayer-vietoris-and-long-exact-sequences.md): chains rank-and-nullity bookkeeping across linked maps to count holes in a glued shape from its pieces.
- [Compact operators](../../18-Functional%20analysis/03-Bounded%20Operators/05-compact-operators.md): linear maps on functions that behave almost like finite-rank matrices.
- [Fredholm alternative](../../18-Functional%20analysis/03-Bounded%20Operators/09-fredholm-alternative-and-integral-equations.md): extends the rank-nullity trade-off to infinite-dimensional function equations, showing when solutions exist.
- [Dimension and tangent space](../../22-Algebraic%20geometry/02-Affine%20and%20Projective%20Varieties/07-dimension-and-tangent-spaces.md): measures the dimension of a curved shape from the rank and nullity of its slope matrix.
- [Diffeomorphism, immersion, submersion](../../23-Differential%20geometry%20and%20Lie%20groups/03-Manifolds/04-diffeomorphisms-immersions-and-embeddings.md): full rank as the test for a map that folds nothing.
- [Constant rank theorem](../../06-Calculus%20and%20analysis/07-Several%20Variables/10-constant-rank-theorem.md): a map whose derivative keeps the same rank is a projection in disguise.
- [The four fundamental subspaces](../06-Dot%20Products%20and%20Best%20Fits/05-four-fundamental-subspaces.md): the rank sets the size of all four pieces: row space, null space, column space and left null space.
- [Generalised eigenvectors](../07-Eigenvalues%20and%20Symmetric%20Matrices/09-generalised-eigenvectors.md): when a square matrix has too few stretch directions (eigenvectors), bigger null spaces fill the gap.
- [Jordan form](../07-Eigenvalues%20and%20Symmetric%20Matrices/10-jordan-canonical-form.md): simplifies any square matrix over the complex numbers into near-diagonal blocks whose sizes are counted from ranks.
- [Direct sums and quotient spaces](../11-Duals%2C%20Quotients%20and%20Tensors/01-direct-sums-and-quotient-spaces.md): blur the null space to a point and what is left is the image, rank plus nullity again.
- [Dual spaces](../11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md): shows how transposing acts on linear readings and why row rank equals column rank.
- [Block designs](../../04-Combinatorics%20and%20graphs/16-Designs/01-block-designs-and-fishers-inequality.md): a full-rank matrix proves blocks never number fewer than points when blocks are smaller than the whole set, with at least two points and every pair meeting at least once.
- [Von Neumann regular rings](../../22-Algebraic%20geometry/12-Noncommutative%20Rings/17-von-neumann-regular-rings.md): every element a has a weak inverse y with aya = a, as in a matrix ring over a field, and these are exactly the rings over which every module is flat.

Nullity 0 on a square matrix says there is exactly one answer, but not what it is. A formula that writes each unknown straight from determinants is [Cramer's rule](06-cramers-rule-and-the-adjugate.md), the last card on this shelf.

---

## Sources

Verified 19 Sep 2026: every link below resolves to the publisher's page.

- Axler, Sheldon. *Linear Algebra Done Right*, 4th ed. Springer, 2024. [Publisher page](https://link.springer.com/book/10.1007/978-3-031-41026-0). The same result, called the fundamental theorem of linear maps.
- Strang, Gilbert. *Introduction to Linear Algebra*, 6th ed. Wellesley-Cambridge Press. [Book page](https://math.mit.edu/~gs/linearalgebra/). The pivot-and-free-column route, and the four subspaces.
- *18.06SC Linear Algebra*. MIT OpenCourseWare, Fall 2011. [Course page](https://ocw.mit.edu/courses/18-06sc-linear-algebra-fall-2011/). Free lectures on column space and null space.
- Beezer, Robert A. *A First Course in Linear Algebra*. AIM Open Textbook Initiative. [Textbook page](https://textbooks.aimath.org/textbooks/approved-textbooks/beezer/). Reads the null-space basis off the staircase.
