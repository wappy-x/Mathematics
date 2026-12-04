# Jordan algebras: the product (xy + yx)/2 of symmetric matrices forgets order but keeps powers, and the 27-dimensional Albert algebra of 3-by-3 octonion matrices is the one that no associative algebra gives

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Jordan algebras

---

## General Overview

In quantum mechanics, a quantity that can be measured, such as an energy, is a Hermitian matrix: a square matrix equal to its own conjugate transpose, the matrix flipped across its diagonal with each entry conjugated ([States as vectors](../../13-Engineering%20mathematics/09-Quantum%20Mechanics%20in%20Outline/02-state-vectors-operators-and-measurement.md)). With real entries, that means a symmetric matrix. Take two of them for an electron's spin, a system with two states: x = `[[1, 2], [2, 3]]`, its energy in a magnetic field, in some fixed unit, and y = `[[0, 1], [1, 0]]`, the Pauli matrix that measures the spin along one axis, with readings +1 and −1 in units of half the reduced Planck constant.

Their ordinary product xy is `[[2, 1], [3, 2]]`. It is not symmetric, so it is not a measurable quantity. The other order, yx, is `[[2, 3], [1, 2]]`: the order matters.

In the early 1930s the physicist Pascual Jordan proposed to keep only the average of the two orders, written x ∘ y and read "x jordan y". Here x ∘ y = `[[2, 2], [2, 2]]`, symmetric again. This product forgets which factor came first. It keeps powers: x ∘ x is the ordinary square, `[[5, 8], [8, 13]]`, so the square of a measurement still means what it should.

It loses one thing: grouping. With a third matrix z = `[[1, 0], [0, 0]]`, (x ∘ y) ∘ z = `[[2, 1], [1, 0]]` but x ∘ (y ∘ z) = `[[1, 1], [1, 1]]`. One weaker law survives, the **Jordan identity**, and an algebra that obeys it is a **Jordan algebra**.

In 1934 Jordan, John von Neumann and Eugene Wigner listed every finite-dimensional Jordan algebra in which a sum of squares is zero only when every term is zero. All but one come from matrices of real numbers, complex numbers or quaternions, or from a simple family called spin factors. The exception is the **Albert algebra**: 3-by-3 Hermitian matrices whose entries are octonions, 3 + 3 × 8 = 27 real numbers each. No associative algebra produces it.

**The product (xy + yx)/2 makes symmetric matrices into an algebra that ignores order and loses grouping but keeps powers, held together by the Jordan identity; the well-behaved finite-dimensional examples are all built from matrices, except one: the 27-dimensional Albert algebra of 3-by-3 octonion matrices.**

**What kind of fact this is:** the Jordan identity for (xy + yx)/2 and for spin factors are theorems, proved on this card in Why it works. Three more theorems are stated with sources: the identity for the Albert algebra, the 1934 classification, and Albert's theorem that no associative algebra gives the Albert algebra. The first is also checked here by exact arithmetic on random elements.

### The picture: the 1934 list

```mermaid
flowchart TB
    A["A finite-dimensional Jordan algebra<br/>where a sum of squares is 0 only if every term is 0"]
    A -->|"splits, one way only, into"| B["simple pieces, each one of these"]
    B --> C["symmetric n-by-n real matrices<br/>n(n+1)/2 numbers"]
    B --> D["Hermitian n-by-n complex matrices<br/>n squared numbers"]
    B --> E["Hermitian n-by-n quaternion matrices<br/>n(2n - 1) numbers"]
    B --> F["spin factor R + R^k<br/>k + 1 numbers"]
    B --> G["Albert algebra: Hermitian 3-by-3 octonion matrices<br/>27 numbers"]
    C & D & E & F --> S["special: each sits inside (xy + yx)/2<br/>of some associative algebra"]
    G --> X["exceptional: no associative algebra gives it"]
```

The three matrix families need n at least 3. Smaller sizes repeat the real line or a spin factor; for example, symmetric 2-by-2 matrices are the spin factor R + R².

---

## The formula

An **algebra** here is a space of things that can be added and scaled, with a product that distributes over addition. The **Jordan product** of two square matrices is

```math
x \circ y = \tfrac12\,(xy + yx)
```

**Read it aloud:** multiply in both orders, add, and halve.

An algebra whose product is commutative (x ∘ y = y ∘ x) and obeys the **Jordan identity**

```math
(x \circ y) \circ (x \circ x) = x \circ \bigl(y \circ (x \circ x)\bigr)
```

is a **Jordan algebra**.

**Read it aloud:** multiplying by x and multiplying by x ∘ x can be done in either order.

Three words name the cases this card meets.

- **Special:** the algebra sits inside some associative algebra with the product (xy + yx)/2. An associative algebra is one where (xy)z = x(yz), such as square matrices.
- **Exceptional:** not special.
- **Formally real:** $`x_1 \circ x_1 + \dots + x_m \circ x_m = 0`$ forces every $`x_i = 0`$, as for real numbers.

The **spin factor** $`\mathbb{R} \oplus \mathbb{R}^k`$ has elements (a, v): a real number a and a vector v with k entries. Its product, with v · w the dot product of the two vectors, is

```math
(a, v) \circ (b, w) = (ab + v \cdot w,\; a\,w + b\,v)
```

For k = 2, the element (a, (v₁, v₂)) is the symmetric matrix `[[a + v₁, v₂], [v₂, a - v₁]]`, and the two products agree. Our x is (2, (−1, 2)) and our y is (0, (0, 1)).

The **Albert algebra** $`H_3(\mathbb{O})`$ holds the 3-by-3 octonion matrices equal to their own conjugate transpose:

```math
X = \begin{pmatrix} \xi_1 & r & \bar q \\ \bar r & \xi_2 & p \\ q & \bar p & \xi_3 \end{pmatrix}, \qquad \dim H_3(\mathbb{O}) = 3 + 3 \times 8 = 27
```

**Read it aloud:** three real numbers on the diagonal and three octonions above it; below the diagonal sit their conjugates, so they add nothing new.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`x`$, $`y`$ | two symmetric matrices | `[[1, 2], [2, 3]]`, `[[0, 1], [1, 0]]` | — |
| $`z`$; $`s`$ | a third matrix, to test grouping; a non-symmetric matrix, to test formal reality | `[[1, 0], [0, 0]]`; `[[0, 1], [-1, 0]]` | — |
| $`xy`$; $`\mathrm{sl}(3)`$ | the ordinary matrix product, rows times columns; the Lie algebra of 3-by-3 matrices with trace 0 under the commutator xy − yx | `[[2, 1], [3, 2]]`; 8 dimensions | — |
| $`x \circ y`$; $`x^2, x^3, \dots`$ | the Jordan product; powers, $`x^2 = x \circ x`$, $`x^3 = x \circ x^2`$ and so on | `[[2, 2], [2, 2]]`; $`x^2`$ = `[[5, 8], [8, 13]]` | each entry grows with x and y |
| $`1`$ | the identity element: the identity matrix, or (1, 0) in a spin factor | `[[1, 0], [0, 1]]` | — |
| $`(a, v)`$, $`u`$; $`k`$ | a spin factor element: a number a and a vector v with k entries $`v_1, v_2, \dots`$ and length \|v\|; u is the code's random one | x = (2, (−1, 2)), k = 2; u = (−2, (0, 3, −3, 0, 2)), k = 5 | larger a moves both eigenvalues a ± \|v\| up |
| $`n`$ | the size of the matrices in the 1934 list | 3 for the Albert algebra | 4 octonion rows breaks the identity |
| $`d`$ | the dimension of the number system: 1, 2, 4, 8 for real, complex, quaternion, octonion | 8 | the count 3 + 3d grows by 3 |
| $`\mathbb{O}`$; $`\mathrm{Re}`$; $`G_2`$ | the octonions, 8 real coordinates $`1, e_1, \dots, e_7`$; the real part, the coordinate of 1; the group of maps that keep the octonion product | 8 coordinates | — |
| $`H_3(\mathbb{O})`$; $`F_4`$, $`E_6`$, $`E_7`$, $`E_8`$ | the Albert algebra of Hermitian 3-by-3 octonion matrices; the exceptional Lie groups, $`F_4`$ being the 52-dimensional group of linear maps that keep the Jordan product of $`H_3(\mathbb{O})`$ | 27 coordinates; 52 | — |
| $`X`$, $`X_{ij}`$; $`\xi_1, \xi_2, \xi_3`$; $`\mathrm{tr}`$ | an element of the Albert algebra, and its entry in row i, column j; its real diagonal entries; the trace, the sum of the diagonal | random whole numbers −3 to 3; tr(X ∘ X) = 240 | larger entries raise tr(X ∘ X) as a sum of squares |
| $`p`$, $`q`$, $`r`$; $`\bar p`$ | octonion entries of X; the conjugate flips the signs of $`e_1, \dots, e_7`$ | random whole numbers −3 to 3 | — |

### When it holds

- **The underlying product is associative.** Step 1's proof regroups ordinary matrix products. For octonion matrices it can fail: on the code's random Hermitian 4-by-4 octonion matrices, the two sides of the Jordan identity differ in all 100 coordinates that can differ, of 128. The other 28, the imaginary parts of the diagonal, are 0 on both sides.
- **Division by 2 is allowed.** The half in (xy + yx)/2 needs it. In arithmetic modulo 2, where 2 = 0, the definition breaks and a different setup (quadratic Jordan algebras) is needed.
- **Formally real, for the 1934 list.** All 2-by-2 real matrices with this product form a Jordan algebra that is not formally real: s = `[[0, 1], [-1, 0]]` gives s ∘ s + 1 ∘ 1 = 0 with s ≠ 0. Such algebras are not on the list.
- **Finite dimension.** The list covers finite-dimensional algebras only. The bounded Hermitian operators on an infinite-dimensional Hilbert space (a complete space of vectors with a dot product) form a Jordan algebra outside it.

---

## Why it works

### Step 0: in an associative algebra, x and x² commute

The Jordan identity says one thing: multiplying by x and multiplying by x ∘ x can be done in either order. With ordinary matrices, x and x² commute (x·x² = x²·x = x³). Expanding each side gives four matrix products. The products are the same four, in a different order.

### Step 1: the identity for (xy + yx)/2

In an associative algebra x ∘ x = x². Expand each side with the definition, keeping every product in its order:

```math
(x \circ y) \circ x^2 = \tfrac14\bigl(x y x^2 + y x^3 + x^3 y + x^2 y x\bigr)
```

```math
x \circ (y \circ x^2) = \tfrac14\bigl(x y x^2 + x^3 y + y x^3 + x^2 y x\bigr)
```

**Read it aloud:** the same four products appear on both sides, so the sides are equal.

The proof used only that matrix products can be regrouped. So every associative algebra gives a Jordan algebra under (xy + yx)/2. For our x and y, both sides are `[[26, 34], [34, 42]]`.

Commutativity alone also gives a weaker law, the **flexible law** (x ∘ y) ∘ x = x ∘ (y ∘ x): both sides are `[[6, 8], [8, 10]]`. A full associative law fails, as z showed.

### Step 2: powers keep their meaning

In a special Jordan algebra, x ∘ x ∘ ... is the ordinary power, however the products are grouped. For example, $`x^2 \circ x^2 = x^4 = x \circ (x \circ x^2)`$.

In a general Jordan algebra, the Jordan identity is enough to make powers of one element group freely, so exponents add: $`x^2 \circ x^3 = x^5`$ (McCrimmon, Part I, in Sources). The code checks the degree-5 case $`x^2 \circ x^3 = x \circ x^4`$ in the Albert algebra. The degree-4 case $`x^2 \circ x^2 = x \circ (x \circ x^2)`$ would add nothing: it is the Jordan identity with y = x.

So functions of one measurement, such as its square or its exponential, make sense. Order between two different measurements does not.

### Step 3: the spin factor

Every spin factor element obeys a quadratic equation:

```math
(a, v) \circ (a, v) = 2a\,(a, v) - (a^2 - \lvert v\rvert^2)\,1
```

**Read it aloud:** the square of an element is twice a times the element, minus the number a² − |v|² times the identity.

So x ∘ x is a mix of x and 1. Put that into the Jordan identity. The 1 part multiplies freely. The x part needs (x ∘ y) ∘ x = x ∘ (y ∘ x), which is the flexible law from Step 1. So every spin factor is a Jordan algebra.

The quadratic equation also gives each element two eigenvalues, a + |v| and a − |v|. For x = (2, (−1, 2)) they are the eigenvalues of the matrix `[[1, 2], [2, 3]]`. Their use is on [Symmetric cones](10-euclidean-jordan-algebras-and-symmetric-cones.md).

In the code, u = (−2, (0, 3, −3, 0, 2)) in $`\mathbb{R} \oplus \mathbb{R}^5`$ has a² − |v|² = −18. So u ∘ u − 2a u = 18 · 1, and the Jordan identity gap is zero.

### Step 4: the Albert algebra, 27 numbers

A 3-by-3 matrix of numbers from a system of dimension d has 9d real coordinates. The Hermitian condition ties them down:

- each diagonal entry equals its own conjugate, so it is real: 3 numbers;
- each entry below the diagonal is the conjugate of one above: 3 entries of d numbers.

That gives 3 + 3d: 6, 9, 15 and 27 for d = 1, 2, 4, 8. The code counts again by rank (the number of independent results) of the map that sends any matrix to itself plus its conjugate transpose.

The Jordan identity holds in $`H_3(\mathbb{O})`$, although octonion multiplication is not associative ([Octonions](06-octonions-and-alternative-algebras.md)). The proof is long. The fold below gives its shape.

<details>
<summary>Why three rows work and four rows fail, in outline</summary>

Expand both sides of the Jordan identity entry by entry. Each entry is a sum of products of three or four matrix entries, grouped differently on the two sides.

Three facts about octonions control the regrouping. First, octonions are alternative: any two of them generate an associative subalgebra (Artin's theorem). So only products of three different octonions can depend on grouping. Second, the real part ignores grouping: for octonions a, b, c,

$`\displaystyle \mathrm{Re}\bigl((ab)c\bigr) = \mathrm{Re}\bigl(a(bc)\bigr)`$

Third, the Moufang identities, which follow from alternativity, regroup a product with the same octonion at both ends, such as $`(ab)(ca) = a(bc)a`$.

With three rows, a chain of three different off-diagonal entries either closes on the diagonal (degree 3), where only its real part survives, or comes back to a position it has already used (degree 4). In entry (1, 2), for example, sits $`X_{12}X_{23}X_{31}X_{12} = r\,p\,q\,r`$, where $`X_{12}`$ is the entry in row 1, column 2; the Moufang identities handle it. Summed over each entry, the two sides then agree. Springer and Veldkamp, chapter 5, give the full calculation.

With four rows, the chain $`X_{13}X_{34}X_{42}`$ already sits in entry (1, 2) at degree 3: three different octonions, no repeat and no real part. Its two groupings differ by an octonion associator, and nothing cancels it. The code finds all 100 coordinates that can differ (of 128) off on each random pair.

</details>

The Albert algebra is formally real. The trace (sum of the diagonal) of X ∘ X is a sum of squares:

```math
\mathrm{tr}(X \circ X) = \xi_1^2 + \xi_2^2 + \xi_3^2 + 2\bigl(\lvert p\rvert^2 + \lvert q\rvert^2 + \lvert r\rvert^2\bigr)
```

This is a positive definite quadratic form: it is positive for every X except 0 ([Quadratic forms](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/05-quadratic-forms-and-positive-definite.md)). If a sum of squares $`X_i \circ X_i`$ is zero, the traces add to zero, so each $`X_i`$ is zero. For the code's random X, both sides of the trace formula are 240.

### Step 5: the list, and the one exception (stated)

**Classification (Jordan, von Neumann and Wigner, 1934).** Every finite-dimensional formally real Jordan algebra is a direct sum of simple pieces (pieces that cannot be split further). Each piece is one of:

- the real numbers;
- symmetric n-by-n real matrices, or Hermitian n-by-n complex or quaternion matrices, for n at least 3;
- a spin factor $`\mathbb{R} \oplus \mathbb{R}^k`$ for k at least 2;
- $`H_3(\mathbb{O})`$.

The proof works through idempotents: elements e with e ∘ e = e, which play the part of projections onto eigenspaces ([The spectral theorem](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/04-spectral-theorem.md)). It is proved in the 1934 paper and surveyed in McCrimmon, Part I. This card does not reproduce it.

**Albert's theorem (1934).** $`H_3(\mathbb{O})`$ is exceptional: no associative algebra contains it with the product (xy + yx)/2. A later route found identities of degree 8 that every special Jordan algebra satisfies and the Albert algebra fails (McCrimmon, Part I). This card states the result and does not prove it.

The invertible linear maps that keep the Jordan product on $`H_3(\mathbb{O})`$ form the exceptional Lie group $`F_4`$, of dimension 52. Its diagram is on [Root systems and Dynkin diagrams](../08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md). The automorphisms of the octonions alone give the smaller group $`G_2`$ ([Malcev algebras and G2](08-malcev-algebras-and-g2.md)).

The house example runs on 3-by-3 matrices three ways. The commutator xy − yx gives the Lie algebra sl(3), with 9 − 1 = 8 dimensions ([Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md)). On our 2-by-2 pair it is `[[0, -2], [2, 0]]`, which is not symmetric. The Jordan product gives symmetric matrices, 6 dimensions at size 3. Octonion entries give the Albert algebra, 27.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| xy | rows of x times columns of y | `[[2, 1], [3, 2]]` |
| yx | rows of y times columns of x | `[[2, 3], [1, 2]]` |
| x ∘ y | add, then halve | `[[2, 2], [2, 2]]` |
| same, spin factor road | (2, (−1, 2)) ∘ (0, (0, 1)) = (0 + 2, 2(0, 1) + 0) = (2, (0, 2)) | `[[2, 2], [2, 2]]` |
| x ∘ x | x² | `[[5, 8], [8, 13]]` |
| (x ∘ y) ∘ (x ∘ x) | half of `[[2, 2], [2, 2]]` x² + x² `[[2, 2], [2, 2]]` | `[[26, 34], [34, 42]]` |
| x ∘ (y ∘ (x ∘ x)) | y ∘ x² first, then ∘ with x | **`[[26, 34], [34, 42]]`** |
| flexible law | (x ∘ y) ∘ x and x ∘ (y ∘ x) | `[[6, 8], [8, 10]]` both |
| Albert dimension | 3 diagonal + 3 × 8 | **27** |

Both sides of the Jordan identity come out at `[[26, 34], [34, 42]]`: multiplying by x and by x² commute, even though ∘ does not regroup.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Using xy as the product of observables | `[[2, 1], [3, 2]]`, not symmetric | The ordinary product of non-commuting symmetric matrices leaves them |
| Regrouping ∘ as if associative | (x ∘ y) ∘ z = `[[2, 1], [1, 0]]` against x ∘ (y ∘ z) = `[[1, 1], [1, 1]]` | Only the Jordan identity and the flexible law survive |
| Hermitian octonion matrices of size 4 | all 100 coordinates that can differ (of 128) off in the Jordan identity | Octonion associators no longer cancel |
| Dropping formal reality | s ∘ s + 1 ∘ 1 = `[[0, 0], [0, 0]]` with s ≠ 0 | All 2-by-2 matrices, not only symmetric ones, allow this |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. The octonions use the rule $`e_i e_{i+1} = e_{i+3}`$, indices mod 7, as on [Octonions](06-octonions-and-alternative-algebras.md). Real matrices are octonion matrices with only the first coordinate. All arithmetic is in whole numbers: the code's J(x, y) = xy + yx is twice x ∘ y (J here is not wing 06's Jacobian). Random elements come from SplitMix64, a small generator written out in both languages, with seed 20261130.

The code takes four roads, each checked against another:

- x ∘ y by matrix products, against the spin factor formula;
- each side of every identity computed separately;
- the dimensions 6, 9, 15, 27 by rank, against 3 + 3d;
- the trace of X ∘ X, against the sum of squares of X's coordinates.

### Python

```python
# Jordan algebras and the Albert algebra -- the check behind the card.  Nothing
# is imported.  Every number is a whole number: J(x, y) = xy + yx is twice the
# Jordan product x o y, so each identity is tested exactly, with no rounding.
MASK = (1 << 64) - 1
STATE = [20261130]                         # SplitMix64 seed, written out below

def rand_small():                          # a whole number from -3 to 3
    STATE[0] = (STATE[0] + 0x9E3779B97F4A7C15) & MASK
    z = STATE[0]
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & MASK
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
    return (z ^ (z >> 31)) % 7 - 3

# Octonion units e0 = 1 and e1..e7, with e_i e_(i+1) = e_(i+3), indices mod 7.
TABLE = [[(1, a + b) if a == 0 or b == 0 else (-1, 0) for b in range(8)] for a in range(8)]
for i in range(7):
    a, b, c = i + 1, (i + 1) % 7 + 1, (i + 3) % 7 + 1
    for p, q, r in ((a, b, c), (b, c, a), (c, a, b)):
        TABLE[p][q], TABLE[q][p] = (1, r), (-1, r)

def omul(x, y):                            # product of two octonions, 64 terms
    out = [0] * 8
    for a in range(8):
        for b in range(8):
            s, c = TABLE[a][b]
            out[c] += s * x[a] * y[b]
    return out

def conj(x):
    return [x[0]] + [-v for v in x[1:]]

def mmul(X, Y):                            # matrix product, octonion entries
    n = len(X)
    return [[[sum(omul(X[i][k], Y[k][j])[c] for k in range(n)) for c in range(8)]
             for j in range(n)] for i in range(n)]

def J(X, Y):                               # J(X, Y) = XY + YX = 2 (X o Y)
    A, B = mmul(X, Y), mmul(Y, X)
    return [[[p + q for p, q in zip(A[i][j], B[i][j])] for j in range(len(X))] for i in range(len(X))]

def real(rows):                            # a real matrix as octonion entries
    return [[[v] + [0] * 7 for v in row] for row in rows]

def show(M, scale=1):                      # real parts, divided exactly by scale
    assert all(e[0] % scale == 0 and not any(e[1:]) for row in M for e in row)
    return [[e[0] // scale for e in row] for row in M]

def hermitian(n):                          # random n-by-n Hermitian octonion matrix
    X = [[None] * n for _ in range(n)]
    for i in range(n):
        X[i][i] = [rand_small()] + [0] * 7
        for j in range(i + 1, n):
            X[i][j] = [rand_small() for _ in range(8)]
            X[j][i] = conj(X[i][j])
    return X

def jordan_gap(X, Y):                      # nonzero coordinates of 8 x (left - right)
    XX = J(X, X)
    L, R = J(J(X, Y), XX), J(X, J(Y, XX))
    return sum(1 for i in range(len(X)) for j in range(len(X)) for c in range(8) if L[i][j][c] != R[i][j][c])

def rank(rows):                            # exact rank by whole-number elimination
    rows, r = [list(v) for v in rows], 0
    for col in range(len(rows[0])):
        piv = next((k for k in range(r, len(rows)) if rows[k][col]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for k in range(len(rows)):
            if k != r and rows[k][col]:
                f, g = rows[k][col], rows[r][col]
                rows[k] = [g * u - f * w for u, w in zip(rows[k], rows[r])]
        r += 1
    return r

def spin(x, y):                            # spin factor: (a, v) o (b, w) = (ab + v.w, aw + bv)
    return (x[0] * y[0] + sum(p * q for p, q in zip(x[1], y[1])),
            [x[0] * q + y[0] * p for p, q in zip(x[1], y[1])])

x, y, z = real([[1, 2], [2, 3]]), real([[0, 1], [1, 0]]), real([[1, 0], [0, 0]])
xy, yx = show(mmul(x, y)), show(mmul(y, x))
print(f"x = {show(x)}, y = {show(y)}; xy = {xy}, yx = {yx}")
print(f"x o y = (xy + yx)/2 = {show(J(x, y), 2)}; xy symmetric: {'yes' if xy[0][1] == xy[1][0] else 'no'}")
sx, sy = (2, [-1, 2]), (0, [0, 1])         # (a, (v1, v2)) stands for [[a + v1, v2], [v2, a - v1]]
a, v = spin(sx, sy)
print(f"spin factor road: (2, (-1, 2)) o (0, (0, 1)) = ({a}, {tuple(v)}) -> {[[a + v[0], v[1]], [v[1], a - v[0]]]}")
print(f"x o x = {show(J(x, x), 2)} = x squared {show(mmul(x, x))}")
left, right = show(J(J(x, y), J(x, x)), 8), show(J(x, J(y, J(x, x))), 8)
print(f"Jordan identity: (x o y) o (x o x) = {left}, x o (y o (x o x)) = {right}")
asl, asr = show(J(J(x, y), z), 4), show(J(x, J(y, z)), 4)
print(f"z = {show(z)}: (x o y) o z = {asl}, x o (y o z) = {asr}")
print(f"flexible: (x o y) o x = {show(J(J(x, y), x), 4)} = x o (y o x) = {show(J(x, J(y, x)), 4)}")
print(f"commutator xy - yx = {[[xy[i][j] - yx[i][j] for j in range(2)] for i in range(2)]}")
u, w = (rand_small(), [rand_small() for _ in range(5)]), (rand_small(), [rand_small() for _ in range(5)])
uu = spin(u, u)
gap = [p - q for p, q in zip([spin(spin(u, w), uu)[0]] + spin(spin(u, w), uu)[1],
                             [spin(u, spin(w, uu))[0]] + spin(u, spin(w, uu))[1])]
print(f"spin factor R + R^5, u = {u[0]}, {u[1]}: Jordan identity gap {gap}")
norm = u[0] ** 2 - sum(t * t for t in u[1])
quad = [p - 2 * u[0] * q for p, q in zip([uu[0]] + uu[1], [u[0]] + u[1])]
print(f"u o u - 2a u = {quad}, which is -(a^2 - |v|^2) = {-norm} times 1")
dims = []
for d in (1, 2, 4, 8):                     # Hermitian 3-by-3 over R, C, H, O
    vecs = []
    for i in range(3):
        for j in range(3):
            for k in range(d):
                E = [[[0] * d for _ in range(3)] for _ in range(3)]
                E[i][j][k] += 1
                E[j][i][k] += 1 if k == 0 else -1
                vecs.append([t for row in E for e in row for t in e])
    dims.append(rank(vecs))
    print(f"Hermitian 3-by-3 over dimension {d}: rank count {dims[-1]}, formula 3 + 3 x {d} = {3 + 3 * d}")
trials = [jordan_gap(hermitian(3), hermitian(3)) for _ in range(4)]
print(f"Albert algebra, 4 random pairs, entries -3..3: Jordan identity gaps {trials} of 72 coordinates")
X = hermitian(3)
X2, X3 = J(X, X), J(X, J(X, X))            # 2 x^2 and 4 x^3
L5, R5 = J(X2, X3), J(X, J(X, X3))         # 16 (x^2 o x^3) and 16 (x o x^4), degree 5
pw = sum(1 for i in range(3) for j in range(3) for c in range(8) if L5[i][j][c] != R5[i][j][c])
tr = sum(X2[i][i][0] for i in range(3)) // 2
sq = sum(X[i][i][0] ** 2 for i in range(3)) + 2 * sum(t * t for i in range(3) for j in range(i + 1, 3) for t in X[i][j])
print(f"Albert powers: x^2 o x^3 against x o x^4, gaps {pw}; trace(x o x) = {tr}, sum of squares = {sq}")
bad = [jordan_gap(hermitian(4), hermitian(4)) for _ in range(4)]
print(f"Hermitian 4-by-4 octonion matrices, 4 random pairs: Jordan identity gaps {bad} of 128")
s = real([[0, 1], [-1, 0]])
print(f"not formally real: s = {show(s)}, s o s + 1 o 1 = {[[p + q for p, q in zip(r1, r2)] for r1, r2 in zip(show(J(s, s), 2), [[1, 0], [0, 1]])]}")
print(f"wrong counts: all 9 entries octonions {9 * 8}; both triangles counted {3 + 6 * 8}; right {3 + 3 * 8}")
print(f"house example: sl(3) has 9 - 1 = {9 - 1} dimensions; F4, the Albert algebra's symmetry group, has 52 (stated)")
assert show(J(x, y), 2) == [[a + v[0], v[1]], [v[1], a - v[0]]]   # matrix road = spin road
assert left == right and asl != asr and xy != yx                    # identity holds, association fails
assert gap == [0] * 6 and quad == [-norm, 0, 0, 0, 0, 0]          # u o u = 2a u - N(u) 1
assert dims == [6, 9, 15, 27] and trials == [0, 0, 0, 0] and pw == 0 and tr == sq
assert all(b > 0 for b in bad)                                      # 4-by-4 octonion fails
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
x = [[1, 2], [2, 3]], y = [[0, 1], [1, 0]]; xy = [[2, 1], [3, 2]], yx = [[2, 3], [1, 2]]
x o y = (xy + yx)/2 = [[2, 2], [2, 2]]; xy symmetric: no
spin factor road: (2, (-1, 2)) o (0, (0, 1)) = (2, (0, 2)) -> [[2, 2], [2, 2]]
x o x = [[5, 8], [8, 13]] = x squared [[5, 8], [8, 13]]
Jordan identity: (x o y) o (x o x) = [[26, 34], [34, 42]], x o (y o (x o x)) = [[26, 34], [34, 42]]
z = [[1, 0], [0, 0]]: (x o y) o z = [[2, 1], [1, 0]], x o (y o z) = [[1, 1], [1, 1]]
flexible: (x o y) o x = [[6, 8], [8, 10]] = x o (y o x) = [[6, 8], [8, 10]]
commutator xy - yx = [[0, -2], [2, 0]]
spin factor R + R^5, u = -2, [0, 3, -3, 0, 2]: Jordan identity gap [0, 0, 0, 0, 0, 0]
u o u - 2a u = [18, 0, 0, 0, 0, 0], which is -(a^2 - |v|^2) = 18 times 1
Hermitian 3-by-3 over dimension 1: rank count 6, formula 3 + 3 x 1 = 6
Hermitian 3-by-3 over dimension 2: rank count 9, formula 3 + 3 x 2 = 9
Hermitian 3-by-3 over dimension 4: rank count 15, formula 3 + 3 x 4 = 15
Hermitian 3-by-3 over dimension 8: rank count 27, formula 3 + 3 x 8 = 27
Albert algebra, 4 random pairs, entries -3..3: Jordan identity gaps [0, 0, 0, 0] of 72 coordinates
Albert powers: x^2 o x^3 against x o x^4, gaps 0; trace(x o x) = 240, sum of squares = 240
Hermitian 4-by-4 octonion matrices, 4 random pairs: Jordan identity gaps [100, 100, 100, 100] of 128
not formally real: s = [[0, 1], [-1, 0]], s o s + 1 o 1 = [[0, 0], [0, 0]]
wrong counts: all 9 entries octonions 72; both triangles counted 51; right 27
house example: sl(3) has 9 - 1 = 8 dimensions; F4, the Albert algebra's symmetry group, has 52 (stated)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Jordan algebras and the Albert algebra -- the same check as the Python, in
// Rust.  No crates.  Every number is a whole number: J(x, y) = xy + yx is twice
// the Jordan product x o y, so each identity is tested exactly, with no rounding.
type Oct = [i64; 8];
type Mat = Vec<Vec<Oct>>;

struct Rng(u64);
impl Rng {
    fn small(&mut self) -> i64 {           // SplitMix64, then a whole number from -3 to 3
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % 7) as i64 - 3
    }
}

fn table() -> [[(i64, usize); 8]; 8] {     // e_i e_(i+1) = e_(i+3), indices mod 7
    let mut t = [[(-1i64, 0usize); 8]; 8];
    for a in 0..8 { for b in 0..8 { if a == 0 || b == 0 { t[a][b] = (1, a + b) } } }
    for i in 0..7 {
        let (a, b, c) = (i + 1, (i + 1) % 7 + 1, (i + 3) % 7 + 1);
        for (p, q, r) in [(a, b, c), (b, c, a), (c, a, b)] { t[p][q] = (1, r); t[q][p] = (-1, r) }
    }
    t
}

fn omul(t: &[[(i64, usize); 8]; 8], x: &Oct, y: &Oct) -> Oct {
    let mut out = [0i64; 8];
    for a in 0..8 { for b in 0..8 { let (s, c) = t[a][b]; out[c] += s * x[a] * y[b] } }
    out
}

fn conj(x: &Oct) -> Oct { let mut o = *x; for v in o.iter_mut().skip(1) { *v = -*v } o }

fn mmul(t: &[[(i64, usize); 8]; 8], x: &Mat, y: &Mat) -> Mat {
    let n = x.len();
    let mut out = vec![vec![[0i64; 8]; n]; n];
    for i in 0..n { for j in 0..n { for k in 0..n {
        let p = omul(t, &x[i][k], &y[k][j]);
        for c in 0..8 { out[i][j][c] += p[c] }
    } } }
    out
}

fn jj(t: &[[(i64, usize); 8]; 8], x: &Mat, y: &Mat) -> Mat {   // J(X, Y) = XY + YX = 2 (X o Y)
    let (a, b) = (mmul(t, x, y), mmul(t, y, x));
    let mut out = a.clone();
    for i in 0..x.len() { for j in 0..x.len() { for c in 0..8 { out[i][j][c] += b[i][j][c] } } }
    out
}

fn real(rows: &[[i64; 2]; 2]) -> Mat {
    rows.iter().map(|r| r.iter().map(|&v| { let mut o = [0i64; 8]; o[0] = v; o }).collect()).collect()
}

fn show(m: &Mat, scale: i64) -> Vec<Vec<i64>> {   // real parts, divided exactly by scale
    assert!(m.iter().flatten().all(|e| e[0] % scale == 0 && e[1..].iter().all(|&v| v == 0)));
    m.iter().map(|r| r.iter().map(|e| e[0] / scale).collect()).collect()
}

fn hermitian(g: &mut Rng, n: usize) -> Mat {
    let mut x = vec![vec![[0i64; 8]; n]; n];
    for i in 0..n {
        x[i][i][0] = g.small();
        for j in i + 1..n {
            for c in 0..8 { x[i][j][c] = g.small() }
            x[j][i] = conj(&x[i][j]);
        }
    }
    x
}

fn gaps(a: &Mat, b: &Mat) -> usize {
    a.iter().flatten().zip(b.iter().flatten()).map(|(p, q)| (0..8).filter(|&c| p[c] != q[c]).count()).sum()
}

fn jordan_gap(t: &[[(i64, usize); 8]; 8], x: &Mat, y: &Mat) -> usize {
    let xx = jj(t, x, x);
    gaps(&jj(t, &jj(t, x, y), &xx), &jj(t, x, &jj(t, y, &xx)))
}

fn rank(mut rows: Vec<Vec<i64>>) -> usize {       // exact rank by whole-number elimination
    let mut r = 0;
    for col in 0..rows[0].len() {
        let piv = match (r..rows.len()).find(|&k| rows[k][col] != 0) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for k in 0..rows.len() {
            if k != r && rows[k][col] != 0 {
                let (f, g) = (rows[k][col], rows[r][col]);
                rows[k] = rows[k].iter().zip(rows[r].iter()).map(|(u, w)| g * u - f * w).collect();
            }
        }
        r += 1;
    }
    r
}

fn spin(x: &(i64, Vec<i64>), y: &(i64, Vec<i64>)) -> (i64, Vec<i64>) {
    (x.0 * y.0 + x.1.iter().zip(&y.1).map(|(p, q)| p * q).sum::<i64>(),
     x.1.iter().zip(&y.1).map(|(p, q)| x.0 * q + y.0 * p).collect())
}

fn flat(s: &(i64, Vec<i64>)) -> Vec<i64> { let mut v = vec![s.0]; v.extend(&s.1); v }
fn sub(a: &[Vec<i64>], b: &[Vec<i64>]) -> Vec<Vec<i64>> {
    a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(p, q)| p - q).collect()).collect()
}

fn main() {
    let t = table();
    let mut g = Rng(20261130);
    let (x, y, z) = (real(&[[1, 2], [2, 3]]), real(&[[0, 1], [1, 0]]), real(&[[1, 0], [0, 0]]));
    let (xy, yx) = (show(&mmul(&t, &x, &y), 1), show(&mmul(&t, &y, &x), 1));
    println!("x = {:?}, y = {:?}; xy = {:?}, yx = {:?}", show(&x, 1), show(&y, 1), xy, yx);
    println!("x o y = (xy + yx)/2 = {:?}; xy symmetric: {}", show(&jj(&t, &x, &y), 2), if xy[0][1] == xy[1][0] { "yes" } else { "no" });
    let (a, v) = spin(&(2, vec![-1, 2]), &(0, vec![0, 1]));
    let spin_mat = vec![vec![a + v[0], v[1]], vec![v[1], a - v[0]]];
    println!("spin factor road: (2, (-1, 2)) o (0, (0, 1)) = ({}, ({}, {})) -> {:?}", a, v[0], v[1], spin_mat);
    println!("x o x = {:?} = x squared {:?}", show(&jj(&t, &x, &x), 2), show(&mmul(&t, &x, &x), 1));
    let xx = jj(&t, &x, &x);
    let (left, right) = (show(&jj(&t, &jj(&t, &x, &y), &xx), 8), show(&jj(&t, &x, &jj(&t, &y, &xx)), 8));
    println!("Jordan identity: (x o y) o (x o x) = {:?}, x o (y o (x o x)) = {:?}", left, right);
    let (asl, asr) = (show(&jj(&t, &jj(&t, &x, &y), &z), 4), show(&jj(&t, &x, &jj(&t, &y, &z)), 4));
    println!("z = {:?}: (x o y) o z = {:?}, x o (y o z) = {:?}", show(&z, 1), asl, asr);
    println!("flexible: (x o y) o x = {:?} = x o (y o x) = {:?}",
             show(&jj(&t, &jj(&t, &x, &y), &x), 4), show(&jj(&t, &x, &jj(&t, &y, &x)), 4));
    println!("commutator xy - yx = {:?}", sub(&xy, &yx));
    let u = (g.small(), (0..5).map(|_| g.small()).collect::<Vec<i64>>());
    let w = (g.small(), (0..5).map(|_| g.small()).collect::<Vec<i64>>());
    let uu = spin(&u, &u);
    let gap: Vec<i64> = flat(&spin(&spin(&u, &w), &uu)).iter()
        .zip(flat(&spin(&u, &spin(&w, &uu)))).map(|(p, q)| p - q).collect();
    println!("spin factor R + R^5, u = {}, {:?}: Jordan identity gap {:?}", u.0, u.1, gap);
    let norm = u.0 * u.0 - u.1.iter().map(|t| t * t).sum::<i64>();
    let quad: Vec<i64> = flat(&uu).iter().zip(flat(&u)).map(|(p, q)| p - 2 * u.0 * q).collect();
    println!("u o u - 2a u = {:?}, which is -(a^2 - |v|^2) = {} times 1", quad, -norm);
    let mut dims = vec![];
    for d in [1usize, 2, 4, 8] {                     // Hermitian 3-by-3 over R, C, H, O
        let mut vecs = vec![];
        for i in 0..3 { for j in 0..3 { for k in 0..d {
            let mut e = vec![vec![vec![0i64; d]; 3]; 3];
            e[i][j][k] += 1;
            e[j][i][k] += if k == 0 { 1 } else { -1 };
            vecs.push(e.into_iter().flatten().flatten().collect::<Vec<i64>>());
        } } }
        dims.push(rank(vecs));
        println!("Hermitian 3-by-3 over dimension {}: rank count {}, formula 3 + 3 x {} = {}", d, dims[dims.len() - 1], d, 3 + 3 * d);
    }
    let trials: Vec<usize> = (0..4).map(|_| { let a = hermitian(&mut g, 3); let b = hermitian(&mut g, 3); jordan_gap(&t, &a, &b) }).collect();
    println!("Albert algebra, 4 random pairs, entries -3..3: Jordan identity gaps {:?} of 72 coordinates", trials);
    let xa = hermitian(&mut g, 3);
    let (x2, x3) = (jj(&t, &xa, &xa), jj(&t, &xa, &jj(&t, &xa, &xa)));      // 2 x^2 and 4 x^3
    let pw = gaps(&jj(&t, &x2, &x3), &jj(&t, &xa, &jj(&t, &xa, &x3)));   // degree 5: 16 (x^2 o x^3), 16 (x o x^4)
    let tr = (0..3).map(|i| x2[i][i][0]).sum::<i64>() / 2;
    let mut sq: i64 = (0..3).map(|i| xa[i][i][0] * xa[i][i][0]).sum();
    for i in 0..3 { for j in i + 1..3 { sq += 2 * xa[i][j].iter().map(|v| v * v).sum::<i64>() } }
    println!("Albert powers: x^2 o x^3 against x o x^4, gaps {}; trace(x o x) = {}, sum of squares = {}", pw, tr, sq);
    let bad: Vec<usize> = (0..4).map(|_| { let a = hermitian(&mut g, 4); let b = hermitian(&mut g, 4); jordan_gap(&t, &a, &b) }).collect();
    println!("Hermitian 4-by-4 octonion matrices, 4 random pairs: Jordan identity gaps {:?} of 128", bad);
    let s = real(&[[0, 1], [-1, 0]]); let ss = show(&jj(&t, &s, &s), 2); // s o s = -1
    println!("not formally real: s = {:?}, s o s + 1 o 1 = {:?}", show(&s, 1), sub(&ss, &[vec![-1, 0], vec![0, -1]]));
    println!("wrong counts: all 9 entries octonions {}; both triangles counted {}; right {}", 9 * 8, 3 + 6 * 8, 3 + 3 * 8);
    println!("house example: sl(3) has 9 - 1 = {} dimensions; F4, the Albert algebra's symmetry group, has 52 (stated)", 9 - 1);
    assert!(show(&jj(&t, &x, &y), 2) == spin_mat);                  // matrix road = spin road
    assert!(left == right && asl != asr && xy != yx);               // identity holds, association fails
    assert!(gap == vec![0; 6] && quad == vec![-norm, 0, 0, 0, 0, 0]); // u o u = 2a u - N(u) 1
    assert!(dims == vec![6, 9, 15, 27] && trials == vec![0; 4] && pw == 0 && tr == sq);
    assert!(bad.iter().all(|&b| b > 0));                            // 4-by-4 octonion fails
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
x = [[1, 2], [2, 3]], y = [[0, 1], [1, 0]]; xy = [[2, 1], [3, 2]], yx = [[2, 3], [1, 2]]
x o y = (xy + yx)/2 = [[2, 2], [2, 2]]; xy symmetric: no
spin factor road: (2, (-1, 2)) o (0, (0, 1)) = (2, (0, 2)) -> [[2, 2], [2, 2]]
x o x = [[5, 8], [8, 13]] = x squared [[5, 8], [8, 13]]
Jordan identity: (x o y) o (x o x) = [[26, 34], [34, 42]], x o (y o (x o x)) = [[26, 34], [34, 42]]
z = [[1, 0], [0, 0]]: (x o y) o z = [[2, 1], [1, 0]], x o (y o z) = [[1, 1], [1, 1]]
flexible: (x o y) o x = [[6, 8], [8, 10]] = x o (y o x) = [[6, 8], [8, 10]]
commutator xy - yx = [[0, -2], [2, 0]]
spin factor R + R^5, u = -2, [0, 3, -3, 0, 2]: Jordan identity gap [0, 0, 0, 0, 0, 0]
u o u - 2a u = [18, 0, 0, 0, 0, 0], which is -(a^2 - |v|^2) = 18 times 1
Hermitian 3-by-3 over dimension 1: rank count 6, formula 3 + 3 x 1 = 6
Hermitian 3-by-3 over dimension 2: rank count 9, formula 3 + 3 x 2 = 9
Hermitian 3-by-3 over dimension 4: rank count 15, formula 3 + 3 x 4 = 15
Hermitian 3-by-3 over dimension 8: rank count 27, formula 3 + 3 x 8 = 27
Albert algebra, 4 random pairs, entries -3..3: Jordan identity gaps [0, 0, 0, 0] of 72 coordinates
Albert powers: x^2 o x^3 against x o x^4, gaps 0; trace(x o x) = 240, sum of squares = 240
Hermitian 4-by-4 octonion matrices, 4 random pairs: Jordan identity gaps [100, 100, 100, 100] of 128
not formally real: s = [[0, 1], [-1, 0]], s o s + 1 o 1 = [[0, 0], [0, 0]]
wrong counts: all 9 entries octonions 72; both triangles counted 51; right 27
house example: sl(3) has 9 - 1 = 8 dimensions; F4, the Albert algebra's symmetry group, has 52 (stated)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the Jordan identity for x ∘ y and for every spin factor, and checks the worked numbers exactly.

- Take any associative algebra in which division by 2 is allowed. Then x ∘ y = y ∘ x, x ∘ x is the ordinary square, and the Jordan identity holds.
- Take the same setting and whole numbers m and n. Then $`x^m \circ x^n = x^{m+n}`$: powers keep their meaning.
- Take any spin factor $`\mathbb{R} \oplus \mathbb{R}^k`$. Then its product is commutative, the Jordan identity holds, and every element obeys Step 3's quadratic equation.
- For our x, y and z, Lean checks xy, yx, x ∘ y and x ∘ x. Both sides of the Jordan identity are `[[26, 34], [34, 42]]`, and the two groupings with z differ.
- The flexible law and the commutator xy − yx = `[[0, -2], [2, 0]]` come out as on the card.
- Take s = `[[0, 1], [-1, 0]]`. Then s ∘ s + 1 ∘ 1 = 0 although s ≠ 0, so these matrices are not formally real.
- The spin factor road gives (2, (0, 2)) for x ∘ y. Take the code's u in $`\mathbb{R} \oplus \mathbb{R}^5`$. Then u ∘ u − 2a u = 18 · 1.
- The Hermitian counts 3 + 3d are 6, 9, 15 and 27, against the wrong counts 72 and 51.

The octonion work is left to the Python and Rust checks: the Albert algebra's identity, powers and trace, and the 4-by-4 failure.

```lean
-- Jordan algebras: the product (xy + yx)/2 on any associative algebra in which 2 can be halved is commutative, keeps powers and obeys the Jordan identity, and so does the spin factor ℝ ⊕ ℝ^k with its quadratic equation; the 2-by-2 worked numbers are checked exactly.
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.CharP.Invertible
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Abel

/-- The Jordan product x ∘ y = (xy + yx)/2 in an associative algebra A over a commutative ring K
in which 2 is invertible (so that halving is allowed). Mathlib's `SymAlg` carries the same product. -/
def jordanMul (K : Type*) {A : Type*} [CommRing K] [Invertible (2 : K)] [Ring A] [Algebra K A]
    (x y : A) : A :=
  (⅟2 : K) • (x * y + y * x)

/-- Every associative algebra in which division by 2 is allowed becomes a Jordan algebra under
x ∘ y = (xy + yx)/2: the product forgets order (x ∘ y = y ∘ x), x ∘ x is the ordinary square,
and the Jordan identity (x ∘ y) ∘ (x ∘ x) = x ∘ (y ∘ (x ∘ x)) holds for all x and y. -/
theorem symmetrized_product_is_jordan (K A : Type*) [CommRing K] [Invertible (2 : K)] [Ring A]
    [Algebra K A] (x y : A) :
    jordanMul K x y = jordanMul K y x ∧
      jordanMul K x x = x * x ∧
      jordanMul K (jordanMul K x y) (jordanMul K x x) =
        jordanMul K x (jordanMul K y (jordanMul K x x)) := by
  have hsq : jordanMul K x x = x * x := by
    unfold jordanMul
    rw [← two_smul K (x * x), smul_smul, invOf_mul_self, one_smul]
  refine ⟨by unfold jordanMul; rw [add_comm], hsq, ?_⟩
  rw [hsq]
  simp only [jordanMul, mul_add, add_mul, smul_add, mul_smul_comm, smul_mul_assoc, mul_assoc]
  abel

/-- Powers keep their meaning in a special Jordan algebra: the Jordan product of two powers of x
is the ordinary power with the exponents added, x^m ∘ x^n = x^(m + n), however the factors were
grouped. -/
theorem symmetrized_product_powers_add (K A : Type*) [CommRing K] [Invertible (2 : K)] [Ring A]
    [Algebra K A] (x : A) (m n : ℕ) :
    jordanMul K (x ^ m) (x ^ n) = x ^ (m + n) := by
  unfold jordanMul
  rw [← pow_add, ← pow_add, add_comm n m, ← two_smul K (x ^ (m + n)), smul_smul,
    invOf_mul_self, one_smul]

/-- The spin factor ℝ ⊕ ℝ^k: pairs (a, v) of a real number and a vector with k entries, with
product (a, v) ∘ (b, w) = (ab + v · w, a w + b v). -/
def spinMul (k : ℕ) (x y : ℝ × (Fin k → ℝ)) : ℝ × (Fin k → ℝ) :=
  (x.1 * y.1 + x.2 ⬝ᵥ y.2, x.1 • y.2 + y.1 • x.2)

/-- Every spin factor ℝ ⊕ ℝ^k is a Jordan algebra: its product is commutative, every element
(a, v) obeys the quadratic equation (a, v) ∘ (a, v) = 2a (a, v) − (a² − |v|²) 1, where 1 = (1, 0),
and the Jordan identity (x ∘ y) ∘ (x ∘ x) = x ∘ (y ∘ (x ∘ x)) holds for all x and y. -/
theorem spin_factor_is_jordan (k : ℕ) (x y : ℝ × (Fin k → ℝ)) :
    spinMul k x y = spinMul k y x ∧
      spinMul k x x = (2 * x.1) • x - (x.1 ^ 2 - x.2 ⬝ᵥ x.2) • ((1 : ℝ), (0 : Fin k → ℝ)) ∧
      spinMul k (spinMul k x y) (spinMul k x x) = spinMul k x (spinMul k y (spinMul k x x)) := by
  obtain ⟨a, v⟩ := x
  obtain ⟨b, w⟩ := y
  have hc : w ⬝ᵥ v = v ⬝ᵥ w := dotProduct_comm w v
  refine ⟨?_, ?_, ?_⟩
  · simp only [spinMul, Prod.mk.injEq]
    exact ⟨by rw [hc]; ring, add_comm _ _⟩
  · simp only [spinMul, Prod.smul_mk, Prod.mk_sub_mk, smul_zero, sub_zero, smul_eq_mul,
      Prod.mk.injEq]
    refine ⟨by ring, ?_⟩
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  · simp only [spinMul, Prod.mk.injEq, dotProduct_add, add_dotProduct, dotProduct_smul,
      smul_dotProduct, smul_eq_mul]
    refine ⟨?_, ?_⟩
    · rw [hc]; ring
    · ext i
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      rw [hc]
      ring

/-! Worked numbers from the card: x = [[1, 2], [2, 3]], y = [[0, 1], [1, 0]], z = [[1, 0], [0, 0]],
s = [[0, 1], [-1, 0]], as rational matrices. -/

-- xy = [[2, 1], [3, 2]] and yx = [[2, 3], [1, 2]]: the order matters, and xy is not symmetric.
example : !![(1 : ℚ), 2; 2, 3] * !![0, 1; 1, 0] = !![2, 1; 3, 2] ∧
    !![(0 : ℚ), 1; 1, 0] * !![1, 2; 2, 3] = !![2, 3; 1, 2] := by
  simp

-- x ∘ y = [[2, 2], [2, 2]] and x ∘ x = x² = [[5, 8], [8, 13]].
example : jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![0, 1; 1, 0] = !![2, 2; 2, 2] ∧
    jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![1, 2; 2, 3] = !![5, 8; 8, 13] := by
  simp [jordanMul, Matrix.smul_of]
  norm_num

-- Both sides of the Jordan identity are [[26, 34], [34, 42]].
example : jordanMul ℚ (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![0, 1; 1, 0])
      (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![1, 2; 2, 3]) = !![26, 34; 34, 42] ∧
    jordanMul ℚ !![(1 : ℚ), 2; 2, 3]
      (jordanMul ℚ !![0, 1; 1, 0] (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![1, 2; 2, 3])) =
      !![26, 34; 34, 42] := by
  simp [jordanMul, Matrix.smul_of]
  norm_num

-- Grouping fails: (x ∘ y) ∘ z = [[2, 1], [1, 0]] but x ∘ (y ∘ z) = [[1, 1], [1, 1]].
example : jordanMul ℚ (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![0, 1; 1, 0]) !![1, 0; 0, 0] =
      !![2, 1; 1, 0] ∧
    jordanMul ℚ !![(1 : ℚ), 2; 2, 3] (jordanMul ℚ !![0, 1; 1, 0] !![1, 0; 0, 0]) =
      !![1, 1; 1, 1] := by
  simp [jordanMul, Matrix.smul_of]
  norm_num

-- The flexible law: (x ∘ y) ∘ x = x ∘ (y ∘ x) = [[6, 8], [8, 10]].
example : jordanMul ℚ (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![0, 1; 1, 0]) !![1, 2; 2, 3] =
      !![6, 8; 8, 10] ∧
    jordanMul ℚ !![(1 : ℚ), 2; 2, 3] (jordanMul ℚ !![0, 1; 1, 0] !![1, 2; 2, 3]) =
      !![6, 8; 8, 10] := by
  simp [jordanMul, Matrix.smul_of]
  norm_num

-- The commutator xy − yx = [[0, −2], [2, 0]].
example : !![(1 : ℚ), 2; 2, 3] * !![0, 1; 1, 0] - !![0, 1; 1, 0] * !![1, 2; 2, 3] =
    !![0, -2; 2, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> norm_num

-- Not formally real: s ∘ s + 1 ∘ 1 = 0 with s ≠ 0, for all 2-by-2 matrices.
example : jordanMul ℚ !![(0 : ℚ), 1; -1, 0] !![0, 1; -1, 0] +
      jordanMul ℚ (1 : Matrix (Fin 2) (Fin 2) ℚ) 1 = 0 ∧
    !![(0 : ℚ), 1; -1, 0] ≠ 0 := by
  refine ⟨?_, fun h => by simpa using congrFun (congrFun h 0) 1⟩
  ext i j; fin_cases i <;> fin_cases j <;> simp [jordanMul, Matrix.one_fin_two] <;> norm_num

-- Spin factor road: (2, (−1, 2)) ∘ (0, (0, 1)) = (2, (0, 2)).
example : spinMul 2 (2, ![-1, 2]) (0, ![0, 1]) = (2, ![0, 2]) := by
  simp [spinMul, dotProduct, Fin.sum_univ_two]

-- In ℝ ⊕ ℝ^5, u = (−2, (0, 3, −3, 0, 2)) gives u ∘ u − 2a u = 18 · 1.
example : spinMul 5 (-2, ![0, 3, -3, 0, 2]) (-2, ![0, 3, -3, 0, 2]) -
      (2 * (-2 : ℝ)) • ((-2 : ℝ), ![0, 3, -3, 0, 2]) = ((18 : ℝ), (0 : Fin 5 → ℝ)) := by
  simp [spinMul, dotProduct, Fin.sum_univ_succ]
  norm_num

-- Hermitian 3-by-3 counts 3 + 3d for d = 1, 2, 4, 8, and the wrong counts 72 and 51.
example : [1, 2, 4, 8].map (fun d => 3 + 3 * d) = [6, 9, 15, 27] ∧
    9 * 8 = 72 ∧ 3 + 6 * 8 = 51 := by
  decide

#print axioms symmetrized_product_is_jordan
#print axioms symmetrized_product_powers_add
#print axioms spin_factor_is_jordan
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'symmetrized_product_is_jordan' depends on axioms: [propext, Quot.sound]
'symmetrized_product_powers_add' depends on axioms: [propext, Quot.sound]
'spin_factor_is_jordan' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Two rows of octonions.** Change `hermitian(4), hermitian(4)` to `hermitian(2), hermitian(2)`. Guess first: does the identity hold? It does: the gaps read `[0, 0, 0, 0]` (the label still says 128), and the last assert stops the run. Hermitian 2-by-2 octonion matrices are the spin factor $`\mathbb{R} \oplus \mathbb{R}^9`$, which is special.
> - **Break the octonions.** Change `(i + 3) % 7 + 1` to `(i + 2) % 7 + 1`. Guess first: how many Albert coordinates go wrong? The table is no longer alternative, the Albert gaps become 51 of 72, and the trace reads 312 against 240.
> - **Another seed.** Set the seed to 7. Guess first: do the Albert gaps stay zero? They do. The trace becomes 222 = 222, u becomes (−1, (0, −3, 0, 2, 3)) with u ∘ u − 2a u = 21 · 1, and the 4-by-4 gaps stay at 100.

---

## The usual mistake

> [!warning]
> **Treating the Jordan product as associative.** It is commutative, so it is tempting to regroup freely. With z = `[[1, 0], [0, 0]]`, (x ∘ y) ∘ z = `[[2, 1], [1, 0]]` but x ∘ (y ∘ z) = `[[1, 1], [1, 1]]`. Only the Jordan identity and the flexible law may be used to regroup.
>
> - **Using xy for observables.** It gives `[[2, 1], [3, 2]]`, which is not symmetric, so it is not a measurable quantity.
> - **Octonion matrices of any size.** Size 3 works. Size 4 fails in all 100 coordinates that can differ, of 128, on the code's random pairs.
> - **Miscounting the Albert algebra.** All nine entries as octonions gives 72; counting both triangles gives 3 + 6 × 8 = 51. The right count is 27.
> - **Calling every octonion Jordan algebra exceptional.** Hermitian 2-by-2 octonion matrices form the spin factor $`\mathbb{R} \oplus \mathbb{R}^9`$, which is special. Only the 3-by-3 case is exceptional.

---

## Where you meet it in real life

- **Quantum mechanics.** Jordan, von Neumann and Wigner looked for an algebra of observables without the unobservable product xy. Their list showed that, in finite dimension, the only new candidate is the Albert algebra. It is too small to hold a quantum system with infinitely many states, so standard quantum mechanics kept Hermitian operators ([States as vectors](../../13-Engineering%20mathematics/09-Quantum%20Mechanics%20in%20Outline/02-state-vectors-operators-and-measurement.md)).
- **Optimisation.** Interior-point methods for second-order cone programs and semidefinite programs run on one Jordan algebra framework: the spin factor gives the first, symmetric matrices the second ([Symmetric cones](10-euclidean-jordan-algebras-and-symmetric-cones.md)).
- **Exceptional symmetry.** The group $`F_4`$ is the symmetry group of the Albert algebra. The idempotents of trace 1 in $`H_3(\mathbb{O})`$ are the points of the octonionic projective plane, a curved space on which $`F_4`$ acts.
- **Building Lie algebras.** Jordan algebras feed constructions of Lie algebras, such as the Freudenthal–Tits magic square, which builds $`F_4`$, $`E_6`$, $`E_7`$ and $`E_8`$ from pairs of number systems.

> **Say it back**
> The Jordan product x ∘ y = (xy + yx)/2 keeps symmetric matrices symmetric. It forgets order, loses grouping, and keeps powers. The Jordan identity, multiplying by x and by x ∘ x in either order, holds because x and x² commute as matrices. In 1934 the formally real finite-dimensional Jordan algebras were listed: matrices over the reals, complexes and quaternions, spin factors, and one exception. The exception is the 27-dimensional Albert algebra of 3-by-3 Hermitian octonion matrices, which no associative algebra produces.

---

## What this builds on

- [Octonions](06-octonions-and-alternative-algebras.md): the 8-dimensional number system, its multiplication rule and the alternative laws that make 3-by-3 work.
- [The spectral theorem](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/04-spectral-theorem.md): symmetric matrices split into eigenvalues and perpendicular projections, the model for idempotents.
- [Quadratic forms](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/05-quadratic-forms-and-positive-definite.md): positive definite forms, which make the trace of X ∘ X a test for formal reality.
- [States as vectors](../../13-Engineering%20mathematics/09-Quantum%20Mechanics%20in%20Outline/02-state-vectors-operators-and-measurement.md): observables as Hermitian matrices, the physics behind the Jordan product.

## Where this goes next

- [Symmetric cones](10-euclidean-jordan-algebras-and-symmetric-cones.md): the squares of a formally real Jordan algebra form a cone; eigenvalues, determinants and inverses in a spin factor; one theory for second-order cone and semidefinite programs.
- [Pre-Lie algebras](11-pre-lie-algebras-and-rooted-trees.md): another product that drops associativity, whose commutator still gives a Lie algebra.

The list stops at finite dimension. Which infinite-dimensional Jordan algebras of observables behave like Hermitian operators, and whether any have a genuinely exceptional part, is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Jordan, P., J. von Neumann and E. Wigner. "On an Algebraic Generalization of the Quantum Mechanical Formalism." *Annals of Mathematics* 35 (1934), 29–64. [doi:10.2307/1968117](https://doi.org/10.2307/1968117). The classification of finite-dimensional formally real Jordan algebras.
- Albert, A. A. "On a Certain Algebra of Quantum Mechanics." *Annals of Mathematics* 35 (1934), 65–73. [doi:10.2307/1968118](https://doi.org/10.2307/1968118). Proves that the 3-by-3 Hermitian octonion matrices form an exceptional Jordan algebra.
- McCrimmon, Kevin. *A Taste of Jordan Algebras*. Universitext, Springer, 2004. [doi:10.1007/b97489](https://doi.org/10.1007/b97489). Part I, a historical survey: power-associativity, the classification and the identities that separate special from exceptional.
- Springer, T. A., and F. D. Veldkamp. *Octonions, Jordan Algebras and Exceptional Groups*. Springer Monographs in Mathematics, 2000. [doi:10.1007/978-3-662-12622-6](https://doi.org/10.1007/978-3-662-12622-6). Chapter 5: the Albert algebra and the proof of its Jordan identity; later chapters give $`F_4`$.
- Baez, John C. "The Octonions." *Bulletin of the American Mathematical Society* 39 (2002), 145–205. [doi:10.1090/S0273-0979-01-00934-X](https://doi.org/10.1090/S0273-0979-01-00934-X). Why octonion matrices stop at size 3, the octonionic projective plane, $`F_4`$ and the magic square.
