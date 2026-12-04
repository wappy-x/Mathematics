# Cartan and Iwasawa decompositions: every real matrix of determinant 1 is rotation x positive diagonal x unipotent (KAN) and rotation x positive diagonal x rotation (KAK)

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Cartan and Iwasawa decompositions

---

## General Overview

A block of rubber is squeezed so that each point (x, y, z), in metres, moves to (x + 2y, y, x + z). The matrix of this move is $`g`$ = `[[1, 2, 0], [0, 1, 0], [1, 0, 1]]`. Its determinant (the factor by which it scales volume) is 1, so the rubber keeps its volume. How much of the move is turning, and how much is stretching? There are two standard answers.

- **Iwasawa, KAN.** A shear $`n`$ (a **unipotent** triangle: upper triangular with every diagonal entry 1, so each layer slides along the layers below it), then a stretch $`a`$ along the three axes, then a rotation $`k`$. The stretches are 1.414214, 1.732051 and 0.408248, which are $`\sqrt{2}`$, $`\sqrt{3}`$ and $`1/\sqrt{6}`$, with product 1.
- **Cartan, KAK.** A rotation $`k'`$, then a stretch $`a`$ along three axes, then a rotation $`k`$. The stretches are 2.457837, 1.367676 and 0.297484, the most and the least that $`g`$ stretches any direction, again with product 1.

The first is the QR factorisation; the second is the singular value decomposition. This card reads them as facts about the group SL(3, ℝ) (the 3 by 3 real matrices of determinant 1). Both come from one symmetry of it, the **Cartan involution** $`\Theta(g) = (g^T)^{-1}`$, a map that undoes itself when applied twice. On velocities (the Lie algebra: the speeds of paths through the identity matrix) it becomes $`\theta(X) = -X^T`$. That splits each velocity into a skew part, which turns, and a symmetric part, which stretches. The Killing form (a symmetric pairing of velocities built from brackets; unlike a dot product, it can be negative) is negative on the first and positive on the second. A Lie group is **semisimple** when its Killing form has no blind direction, as SL(3, ℝ)'s has none.

**Every matrix of determinant 1 is rotation × positive diagonal × unipotent triangle (Gram-Schmidt) and rotation × positive diagonal × rotation (singular values); both come from the Cartan involution, which splits velocities into turning and stretching, and both hold in every real semisimple Lie group.**

**What kind of fact this is:** theorems. For SL(d, ℝ) they are proved on this card in Why it works: KAN exists and is unique, $`g = u \exp X`$ exists and is unique, and KAK exists with $`a`$ unique up to the order of its entries. For a general real semisimple group they are stated, with the source that proves them (Knapp, chapters VI and VII).

### The picture: two roads from one matrix

```mermaid
flowchart LR
    G["g = [[1, 2, 0], [0, 1, 0], [1, 0, 1]]<br/>det 1"] -->|"Gram-Schmidt on the columns"| KAN["k a n<br/>a = diag(1.414214, 1.732051, 0.408248)"]
    G -->|"g^T g, then its eigenvalues"| P["g = u exp X<br/>X symmetric, trace 0"]
    P -->|"turn X to a diagonal"| KAK["k a k'<br/>a = diag(2.457837, 1.367676, 0.297484)"]
```

Both roads are ways to factor $`g^T g`$, the part of $`g`$ that a rotation cannot change: Gram-Schmidt splits it into triangles, the eigenvalue road diagonalises it.

---

## The formula

Notation first, in words. The size of the matrices is written $`d`$ here, since $`n`$ names the unipotent factor. $`G`$ = SL(d, ℝ). Three subgroups do the work:

- $`K`$ = SO(d), the rotations ([Lie group](../06-Lie%20Groups/01-lie-groups-and-matrix-groups.md));
- $`A`$, the diagonal matrices with positive entries and determinant 1;
- $`N`$, the **unipotent** upper triangular matrices: upper triangular, with every diagonal entry 1.

```math
G = K A N:\ g = k\,a\,n \text{ uniquely}, \qquad G = K\,\exp\mathfrak{p}:\ g = u \exp X \text{ uniquely}, \qquad G = K A K:\ g = k\,a\,k'
```

**Read it aloud:** every matrix of determinant 1 is, in exactly one way, a rotation times a positive diagonal times a unipotent triangle; in exactly one way a rotation times the exponential of a symmetric traceless matrix; and, in many ways but always with the same diagonal up to order, a rotation times a positive diagonal times a rotation.

The splitting of velocities that drives all three:

```math
\theta(X) = -X^T, \qquad \mathfrak{g} = \mathfrak{k} \oplus \mathfrak{p}, \qquad X = \tfrac{1}{2}(X - X^T) + \tfrac{1}{2}(X + X^T), \qquad B(X, Y) = 2d\,\mathrm{tr}(XY)
```

**Read it aloud:** the Cartan involution sends a velocity to minus its transpose; the algebra splits into the part it fixes, the skew matrices, and the part it negates, the symmetric traceless matrices; and the Killing form is 2d times the trace of the product, which is 6 tr(XY) for d = 3.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`g`$, $`d`$ | the matrix being split; the matrix size | `[[1, 2, 0], [0, 1, 0], [1, 0, 1]]`, d = 3 | a larger shear entry spreads both a's further from 1 |
| $`G`$, $`K`$ | SL(d, ℝ); its rotations SO(d) | — | — |
| $`k`$, $`k'`$, $`u`$, $`v`$, $`q`$ | rotations: det 1, $`k^T k = I`$; $`k`$ and $`k'`$ are the outer factors of a split, so KAN's $`k`$ and KAK's $`k`$ differ; $`u = g\,P^{-1}`$ is the polar rotation; $`v`$ turns $`g^T g`$ to a diagonal; $`q`$, with columns $`q_i`$, is Gram-Schmidt's orthonormal factor, equal to KAN's $`k`$ | KAN's $`k`$ has columns $`(1, 0, 1)/\sqrt{2}`$, …; KAK's $`k = u\,v`$ and $`k' = v^T`$ | — |
| $`A`$, $`a`$ | positive diagonals of determinant 1 | Iwasawa: diag(1.414214, 1.732051, 0.408248) | — |
| $`N`$, $`n`$, $`r`$ | unipotent upper triangles; Gram-Schmidt's triangle $`r = a\,n`$, with lengths $`r_{jj}`$ on its diagonal | entries 1, 1/2, −1/3 above the diagonal | — |
| $`\sigma_i`$, $`\lambda_i`$ | singular values, the Cartan a; their squares, the eigenvalues of $`g^T g`$ | σ = 2.457837, 1.367676, 0.297484 | the biggest grows with the shear |
| $`\Theta`$, $`\theta`$ | the Cartan involution on the group, $`(g^T)^{-1}`$, and on the algebra, $`-X^T`$ | fixes exactly SO(3) | — |
| $`\mathfrak{g}`$, $`\mathfrak{k}`$, $`\mathfrak{p}`$ | the Lie algebra (traceless matrices); its skew part; its symmetric traceless part | dimensions 8 = 3 + 5 | — |
| $`X`$, $`P`$, $`D`$ | the symmetric traceless matrix with $`g = u \exp X`$; the stretch $`P = \exp X`$; $`X`$ turned diagonal, $`\mathrm{diag}(\ln \sigma_i)`$ | trace X = 0 | — |
| $`B`$, $`B_\theta`$, $`Y`$, $`H`$ | the Killing form; its flipped form $`-B(X, \theta Y)`$; the test velocity $`Y = g - I`$; a second test velocity diag(1, −1, 0) | B = −15 on Y's skew part, +15 on its symmetric part | doubling Y quadruples B |
| $`\mathfrak{a}`$, $`\mathfrak{n}`$, $`W`$ | a largest commuting family in $`\mathfrak{p}`$; the strictly upper triangular matrices; the Weyl group, here the 6 reorderings | traceless diagonals; — ; 3! = 6 | — |
| $`h`$, $`i`$, $`\delta`$ | the shelf's house matrix in SL(2, ℝ); the point i of the upper half-plane; hyperbolic distance | h moves i to 1.5 + 0.5 i, δ = 1.924847 | — |

Letters said once: $`B`$ is the Killing form, not a binormal, $`H`$ is a test matrix, not a Hamiltonian, and $`i`$ is the point $`\sqrt{-1}`$ of the half-plane.

### When it holds

- **Determinant 1.** With det −1, Gram-Schmidt's $`k`$ has det −1.000000, a mirror. All of GL(d, ℝ) needs K = O(d), the orthogonal group.
- **Invertible.** With det 0, a Gram-Schmidt length comes out 0.000000 and no positive diagonal fits.
- **The right involution.** Plain transpose $`X \mapsto X^T`$ reverses brackets, off by 8.000000 on a test pair. Only $`-X^T`$ is an automorphism (a map that keeps brackets).
- **Order in KAK.** Its diagonal is unique only up to reordering by the Weyl group $`W`$. The rotations are not unique at all: for $`g = I`$, any $`k`$ with $`k' = k^{-1}`$ works.
- **Finite centre, for K compact.** The universal cover of SL(2, ℝ) still splits as $`K \exp\mathfrak{p}`$, but its $`K`$ is a line, not a circle.

---

## Why it works

### Step 0: one symmetry, and the part of g that rotations cannot see

The map $`\Theta(g) = (g^T)^{-1}`$ keeps products in order, $`\Theta(gh) = \Theta(g)\Theta(h)`$, and applied twice gives back $`g`$. The matrices it fixes satisfy $`g^T g = I`$: exactly the rotations, $`K`$.

Every $`g`$ has a part that measures how far it is from a rotation:

```math
g^T g = \Theta(g)^{-1} g, \qquad (k\,g)^T (k\,g) = g^T g \text{ for every rotation } k
```

**Read it aloud:** g transpose g is symmetric and positive, and following g by any rotation leaves it unchanged.

So $`g^T g`$ forgets the rotation and keeps all the stretching. Both decompositions are two ways to factor it. Iwasawa writes it as (triangle)ᵀ × triangle. Cartan diagonalises it with a rotation. Whatever is left over is the rotation $`k`$.

For our $`g`$, $`g^T g`$ = `[[2, 2, 1], [2, 5, 0], [1, 0, 1]]`, the table of dot products of the columns.

### Step 1: Iwasawa, G = KAN, is Gram-Schmidt

[QR](../../16-Numerical%20analysis/03-Numerical%20Linear%20Algebra/05-qr-householder-and-gram-schmidt.md) runs Gram-Schmidt on the columns: each column, minus its shadows on the earlier unit columns $`q_i`$, leaves a new direction of length $`r_{jj}`$. That is $`g = q\,r`$, with $`r`$ upper triangular and $`r_{jj} > 0`$. Split $`r`$ as $`a = \mathrm{diag}(r_{11}, r_{22}, r_{33})`$ times $`n = a^{-1} r`$, which has 1s on its diagonal. Then $`g = q\,a\,n`$, and two facts make it a statement about the group:

- **The pieces land in K, A and N.** $`\det g = \det q \cdot r_{11} r_{22} r_{33}`$. The product of lengths is positive and $`\det q = \pm 1`$, so $`\det g = 1`$ forces $`\det q = +1`$ and $`r_{11} r_{22} r_{33} = 1`$. So $`k = q`$ is a rotation and $`a`$ has determinant 1.
- **The split is unique.** If $`k a n = k_1 a_1 n_1`$, then $`k_1^{-1} k = a_1 n_1 n^{-1} a^{-1}`$. Call this matrix $`m`$. The left side says $`m`$ is a rotation, so $`m^{-1} = m^T`$, which is lower triangular. The right side says $`m`$ is upper triangular with a positive diagonal, so $`m^{-1}`$ is upper triangular too. A matrix both upper and lower triangular is diagonal. A diagonal rotation has entries ±1, and these are positive: $`m = I`$.

**A second road, with no square roots.** Since $`k^T k = I`$, $`g^T g = n^T a^2 n`$. Factoring the integer matrix $`g^T g`$ as (unit lower triangle) × diagonal × (unit upper triangle), in exact fractions, gives $`a^2`$ = 2, 3, 1/6 and the same $`n`$, entry for entry. The code does both roads.

### Step 2: the Cartan involution splits the velocities

Differentiate $`\Theta`$ along a path $`\exp(tX)`$: $`(\exp(tX)^T)^{-1} = \exp(-tX^T)`$, so on velocities ([Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md)) $`\Theta`$ becomes $`\theta(X) = -X^T`$. It keeps brackets:

```math
\theta[X, Y] = -(XY - YX)^T = X^T Y^T - Y^T X^T = [-X^T, -Y^T] = [\theta X, \theta Y]
```

**Read it aloud:** minus the transpose of a bracket is the bracket of the minus-transposes, because transposing reverses the order of a product and the two minus signs cancel.

Since $`\theta^2`$ is the identity, each velocity splits into a part $`\theta`$ fixes and a part it negates:

- $`\mathfrak{k}`$ = the skew matrices, $`X^T = -X`$: the rotation rates, 3 of them for d = 3;
- $`\mathfrak{p}`$ = the symmetric traceless matrices: the pure stretch rates, 5 of them.

The split is $`X = \frac12(X - X^T) + \frac12(X + X^T)`$, and $`3 + 5 = 8`$, the dimension of the traceless 3 by 3 matrices. The brackets follow the signs: two turns bracket to a turn, a turn and a stretch to a stretch, two stretches to a turn.

**The Killing form tells the parts apart.** [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md) computes $`B(X, Y) = \mathrm{tr}(\mathrm{ad}\,X\,\mathrm{ad}\,Y) = 6\,\mathrm{tr}(XY)`$ on these matrices. For a symmetric $`X`$, $`\mathrm{tr}(X^2)`$ is the sum of the squares of its entries, so $`B > 0`$. For a skew $`X`$ it is minus that sum, so $`B < 0`$. And $`B(\text{skew}, \text{symmetric}) = 0`$, because the trace of a skew-times-symmetric matrix equals minus itself. So

```math
B_\theta(X, Y) = -B(X, \theta Y) \text{ is positive definite}
```

**Read it aloud:** the Killing form with one slot flipped by theta is a true inner product, positive on every nonzero velocity. That property is what makes $`\theta`$ a **Cartan involution** in any semisimple Lie algebra.

**The numbers.** Take $`Y = g - I`$ = `[[0, 2, 0], [0, 0, 0], [1, 0, 0]]`. Its skew part `[[0, 1, -0.5], [-1, 0, 0], [0.5, 0, 0]]` and symmetric part `[[0, 1, 0.5], [1, 0, 0], [0.5, 0, 0]]` each have squared entries summing to 2.5. So B is −15 on the first, +15 on the second, 0 across, and 0 on $`Y`$ itself: $`Y`$ is nilpotent ($`Y^3 = 0`$), invisible to B but not to $`B_\theta(Y, Y) = 15 + 15 = 30`$. On a basis of 3 skew and 5 symmetric matrices, the 8 by 8 trace of ad ad gives −12, −12, −12 and 12, 12, 12, 12, 36, with every cross pairing 0.

### Step 3: the polar form, G = K exp 𝔭

[Normal matrices and the polar form](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/11-normal-matrices-and-polar-decomposition.md) proves that every invertible matrix is a rotation-or-mirror times a unique positive symmetric stretch $`P = \sqrt{g^T g}`$. What the group adds is that the stretch is an exponential of something in $`\mathfrak{p}`$.

$`P`$ is symmetric and positive, so it is $`v\,\mathrm{diag}(\sigma_i)\,v^T`$ with $`v`$ a rotation. Its logarithm $`X = v\,\mathrm{diag}(\ln \sigma_i)\,v^T`$ is symmetric, and $`\mathrm{tr}\,X = \ln \det P = \ln 1 = 0`$. So $`X \in \mathfrak{p}`$ and $`P = \exp X`$. Then the polar rotation $`u = g\,P^{-1}`$ (written $`u`$, since each split has its own $`k`$) satisfies $`u^T u = P^{-1} g^T g P^{-1} = I`$ and $`\det u = 1`$.

```math
g = u \exp X, \qquad X = \begin{pmatrix}-0.206812&0.500234&0.730920\\0.500234&0.663740&-0.240402\\0.730920&-0.240402&-0.456929\end{pmatrix}
```

**Read it aloud:** g is a rotation times the exponential of this symmetric matrix, whose trace is 0.

Uniqueness: $`P^2 = g^T g`$ has one positive square root, so $`P`$, $`X`$ and $`u`$ are forced. So SL(3, ℝ), as a space, is the rotations times a flat 5-dimensional space, $`K \times \mathfrak{p}`$. The code checks $`\exp(2X) = g^T g`$ by summing the power series, with no eigenvalues involved.

### Step 4: Cartan, G = KAK, is the singular value decomposition

Turn $`X`$ itself to a diagonal: $`X = v\,D\,v^T`$ with $`D = \mathrm{diag}(\ln \sigma_i)`$. Then

```math
g = u \exp(v D v^T) = u\,v\,e^{D}\,v^T = (u v)\,\mathrm{diag}(\sigma_1, \sigma_2, \sigma_3)\,v^T
```

**Read it aloud:** g is the rotation u v, times the diagonal of singular values, times the rotation v transpose; so KAK's k is u v and its k′ is v transpose.

The $`\sigma_i`$ are the singular values of [The singular value decomposition](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/06-singular-value-decomposition.md): the square roots of the eigenvalues of $`g^T g`$. Its characteristic polynomial is

```math
\lambda^3 - 8\lambda^2 + 12\lambda - 1 = 0
```

**Read it aloud:** lambda cubed minus 8 lambda squared plus 12 lambda minus 1 is zero; 8 is the trace of g transpose g, 12 the sum of its 2 by 2 corner minors, 1 its determinant.

The roots are 6.040965, 1.870539 and 0.088497, so σ = 2.457837, 1.367676, 0.297484. Their product is 1 and their squares sum to 8.

The diagonal is unique only up to order. The reorderings form the **Weyl group** $`W`$, here the 3! = 6 permutations; sorting largest first picks one. If $`v`$ comes out with det −1, flip one column.

### Step 5: the same three statements in every real semisimple group

A Lie algebra is **semisimple** when its Killing form has no blind direction ([The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md)). For a real one, a **Cartan involution** is a bracket-keeping $`\theta`$ with $`\theta^2 = 1`$ and $`B_\theta`$ positive definite. One always exists, and any two are conjugate. Let $`\mathfrak{g} = \mathfrak{k} \oplus \mathfrak{p}`$ be its ±1 split. Take $`G`$ connected and semisimple, and $`K`$ the subgroup with Lie algebra $`\mathfrak{k}`$. Then:

1. **Cartan decomposition.** $`K \times \mathfrak{p} \to G`$, $`(u, X) \mapsto u \exp X`$, is a diffeomorphism (a smooth bijection with a smooth inverse). $`K`$ is compact when the centre of $`G`$ is finite.
2. **KAK.** Let $`\mathfrak{a} \subseteq \mathfrak{p}`$ be a largest family of commuting elements and $`A = \exp \mathfrak{a}`$. Then $`G = KAK`$, with the $`A`$ part unique up to the Weyl group.
3. **Iwasawa.** Under $`\mathrm{ad}\,\mathfrak{a}`$ the algebra splits into **restricted root** spaces, like roots for a torus but with real scalings. Choose the positive ones, and let $`\mathfrak{n}`$ be their sum and $`N = \exp\mathfrak{n}`$. Then $`K \times A \times N \to G`$ is a diffeomorphism.

For SL(d, ℝ), $`\mathfrak{a}`$ is the traceless diagonals, the restricted roots are $`e_i - e_j`$ (entry $`i`$ minus entry $`j`$), and $`\mathfrak{n}`$ is the strictly upper triangular matrices: Steps 1 to 4. The same theorems split the Lorentz group SO(3, 1), the real symplectic group Sp(2d, ℝ), and SL(d, ℂ) with $`K`$ = SU(d). The general proofs are in Knapp, chapters VI and VII, and Helgason, chapter VI.

### Step 6: the house example on the upper half-plane

[SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md) lets $`h`$ = `[[2, 1], [1, 1]]` act on the upper half-plane. There SO(2) fixes the point $`i`$ and turns around it, $`A`$ slides up the vertical line through $`i`$, and $`N`$ slides sideways.

- **KAN.** Gram-Schmidt gives a turn of 0.463648 rad (26.57°), $`a`$ = diag(2.236068, 0.447214), which is $`\sqrt{5}`$ and $`1/\sqrt{5}`$, and $`n`$ with 0.6 above the diagonal.
- **KAK.** $`h`$ is symmetric and positive, so its polar rotation $`u`$ is $`I`$, $`k = v`$ and $`k' = v^T = k^{-1}`$. The singular values are its eigenvalues, 2.618034 and 0.381966, which are $`(3 \pm \sqrt{5})/2`$.

KAK reads as geometry: turn about $`i`$, slide up the vertical line, turn again. Only the slide moves $`i`$, so the hyperbolic distance $`\delta`$ from $`i`$ to $`h \cdot i`$ is $`2 \ln \sigma_1`$. Check it a second way: $`h \cdot i = (2i + 1)/(i + 1) = 1.5 + 0.5i`$, and the half-plane formula $`\cosh \delta = 1 + \lvert z - w\rvert^2 / (2\,\mathrm{Im}\,z\,\mathrm{Im}\,w)`$ gives $`\cosh \delta = 3.5`$, so $`\delta`$ = 1.924847. That is $`2 \ln 2.618034`$, and it equals the shelf's stretch $`2\,\mathrm{arccosh}(3/2)`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| det g | expand along the first row: 1 × 1 − 2 × 0 | 1 |
| first length | $`\lvert(1, 0, 1)\rvert`$ | $`\sqrt{2}`$ = 1.414214 |
| second length | $`\lvert(2, 1, 0) - (1, 0, 1)\rvert = \lvert(1, 1, -1)\rvert`$ | $`\sqrt{3}`$ = 1.732051 |
| third length | $`\lvert(-1/6, 1/3, 1/6)\rvert`$ | $`1/\sqrt{6}`$ = 0.408248 |
| product of lengths | $`\sqrt{2}\sqrt{3}/\sqrt{6}`$ | 1 |
| n above the diagonal | $`\sqrt{2}/\sqrt{2}`$, $`(1/\sqrt{2})/\sqrt{2}`$, $`(-1/\sqrt{3})/\sqrt{3}`$ | 1, 0.5, −0.333333 |
| $`g^T g`$ | dot products of the columns | `[[2, 2, 1], [2, 5, 0], [1, 0, 1]]` |
| its trace, minors, det | 2 + 5 + 1; 6 + 1 + 5; 1 | 8, 12, 1 |
| eigenvalues | roots of $`\lambda^3 - 8\lambda^2 + 12\lambda - 1`$ | 6.040965, 1.870539, 0.088497 |
| singular values | square roots | **2.457837, 1.367676, 0.297484** |
| B on Y's two parts | 6 × (−2.5); 6 × 2.5 | −15 and 15 |

Both diagonals multiply to 1, as a volume-keeping move must, but only Cartan's gives the extreme stretches: no direction of the rubber is stretched by more than 2.457837 or less than 0.297484.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Iwasawa a read as singular values | (1.414214, 1.732051, 0.408248), not (2.457837, 1.367676, 0.297484) | Gram-Schmidt lengths depend on column order |
| $`X \mapsto X^T`$ as the involution | bracket error 8.000000 on Y and H = diag(1, −1, 0) | transpose reverses brackets |
| det −1 (first column negated) | Gram-Schmidt k has det −1.000000 | a mirror, not in SO(3) |
| det 0 (third column = first + second) | third length 0.000000 | no invertible a exists |

The code prints all four.

---

## Code, from first principles, and it actually runs

The scripts split the rubber matrix both ways, with five results each reached by two independent roads. KAN: floating-point Gram-Schmidt against an exact factorisation of $`g^T g`$ in fractions. KAK: Jacobi rotations (repeated 2 by 2 turns that clear the off-diagonal entries of $`g^T g`$) against bisection on the characteristic polynomial. Polar form: the exponential series for $`\exp(2X)`$ against $`g^T g`$. Killing form: an 8 by 8 trace of ad ad against 6 tr(XY). House example: the half-plane distance formula against 2 ln σ₁.

### Python

```python
# Cartan and Iwasawa decompositions -- the check behind the card.  Standard
# library only: math for sqrt, log, exp, atan2, acosh; fractions for exact LDL.
import math
from fractions import Fraction as Fr

def mul(a, b): return [[sum(a[i][t] * b[t][j] for t in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def tp(a): return [list(r) for r in zip(*a)]
def lin(a, b, s, t): return [[s * a[i][j] + t * b[i][j] for j in range(len(a))] for i in range(len(a))]
def eye(n): return [[float(i == j) for j in range(n)] for i in range(n)]
def diag(d): return [[d[i] if i == j else 0.0 for j in range(len(d))] for i in range(len(d))]
def gap(a, b): return max(abs(a[i][j] - b[i][j]) for i in range(len(a)) for j in range(len(a)))
def trace(a): return sum(a[i][i] for i in range(len(a)))
def det(a): return a[0][0] * a[1][1] - a[0][1] * a[1][0] if len(a) == 2 else sum(
    (-1) ** j * a[0][j] * det([r[:j] + r[j + 1:] for r in a[1:]]) for j in range(len(a)))
def f6(x): return f"{(0.0 if abs(x) < 5e-13 else x):.6f}"
def show(a): return "[" + ", ".join("[" + ", ".join(f6(x) for x in r) + "]" for r in a) + "]"
def yes(e): return "yes" if e < 1e-12 else "no"
def vec(v): return "(" + ", ".join(f6(x) for x in v) + ")"

def gram_schmidt(g):                         # columns of g -> g = k r, k orthonormal, r upper triangular
    n, cols, qs = len(g), tp(g), []
    r = [[0.0] * n for _ in range(n)]
    for j in range(n):
        w = cols[j][:]
        for i in range(j):
            r[i][j] = sum(qs[i][t] * cols[j][t] for t in range(n))
            w = [w[t] - r[i][j] * qs[i][t] for t in range(n)]
        r[j][j] = math.sqrt(sum(x * x for x in w))
        qs.append([x / r[j][j] if r[j][j] > 1e-12 else 0.0 for x in w])
    return tp(qs), r

def jacobi(s):                               # symmetric s -> eigenvalues (largest first), rotation v
    n, a, v = len(s), [r[:] for r in s], eye(len(s))
    for _ in range(30):
        for p in range(n):
            for q in range(p + 1, n):
                th = 0.5 * math.atan2(2 * a[p][q], a[q][q] - a[p][p])
                j = eye(n); j[p][p] = j[q][q] = math.cos(th); j[p][q] = math.sin(th); j[q][p] = -j[p][q]
                a, v = mul(tp(j), mul(a, j)), mul(v, j)
    order = sorted(range(n), key=lambda i: -a[i][i])
    v = [[v[i][c] for c in order] for i in range(n)]
    if det(v) < 0: v = [r[:-1] + [-r[-1]] for r in v]
    return [a[i][i] for i in order], v

def expm(x):                                 # exp by its power series, 40 terms
    out, term = eye(len(x)), eye(len(x))
    for k in range(1, 40):
        term = [[t / k for t in r] for r in mul(term, x)]
        out = lin(out, term, 1, 1)
    return out

print("the example g, a 3 by 3 matrix of determinant 1")
g = [[1.0, 2.0, 0.0], [0.0, 1.0, 0.0], [1.0, 0.0, 1.0]]
print(f"g = {show(g)}, det {det(g):.0f}")
print("Iwasawa G = KAN, road one: Gram-Schmidt on the columns")
k, r = gram_schmidt(g)
a = [r[i][i] for i in range(3)]
n = [[r[i][j] / r[i][i] for j in range(3)] for i in range(3)]
print(f"k = {show(k)}, det {det(k):.6f}")
print(f"a = diag{vec(a)}, product {f6(a[0] * a[1] * a[2])}")
print(f"n = {show(n)}")
print(f"k^T k = I and k a n = g to 1e-12: {yes(gap(mul(tp(k), k), eye(3)) + gap(mul(k, mul(diag(a), n)), g))}")
gi = [[Fr(int(x)) for x in row] for row in g]       # road two: exact LDL of the Gram matrix g^T g = n^T a^2 n
M = mul(tp(gi), gi)
D, L = [Fr(0)] * 3, [[Fr(int(i == j)) for j in range(3)] for i in range(3)]
for j in range(3):
    D[j] = M[j][j] - sum(L[t][j] ** 2 * D[t] for t in range(j))
    for i in range(j + 1, 3):
        L[j][i] = (M[j][i] - sum(L[t][j] * L[t][i] * D[t] for t in range(j))) / D[j]
print(f"road two, exact: g^T g = {[[int(x) for x in row] for row in M]}; a^2 = {[str(x) for x in D]}")
print(f"  n from exact LDL: {[[str(x) for x in row] for row in L]}")
print(f"  so a = diag(sqrt 2, sqrt 3, 1/sqrt 6) = {vec([math.sqrt(x) for x in D])}")
print("Cartan G = KAK, road one: Jacobi rotations on g^T g")
lam, v = jacobi([[float(x) for x in row] for row in M])
sig = [math.sqrt(x) for x in lam]
k1, k2 = mul(g, mul(v, diag([1 / s for s in sig]))), tp(v)
print(f"singular values sigma = {vec(sig)}, product {f6(sig[0] * sig[1] * sig[2])}, sum of squares {f6(sum(lam))}")
print(f"k = {show(k1)}, det {det(k1):.6f}")
print(f"k' = {show(k2)}, det {det(k2):.6f}")
print(f"k a k' = g to 1e-12: {yes(gap(mul(k1, mul(diag(sig), k2)), g))}")
c = [trace(M), sum(M[i][i] * M[j][j] - M[i][j] ** 2 for i in range(3) for j in range(i + 1, 3)), det(M)]
def cp(x): return x ** 3 - float(c[0]) * x ** 2 + float(c[1]) * x - float(c[2])
roots = []                                    # road two: bisection on the characteristic polynomial
for s in range(100 * int(c[0])):
    lo, hi = s / 100, (s + 1) / 100
    if cp(lo) * cp(hi) < 0:
        for _ in range(80):
            mid = (lo + hi) / 2
            lo, hi = (mid, hi) if cp(lo) * cp(mid) > 0 else (lo, mid)
        roots.append(lo)
roots.sort(reverse=True)
print(f"road two: lambda^3 - {c[0]} lambda^2 + {c[1]} lambda - {c[2]} = 0 has roots {vec(roots)}, square roots {vec([math.sqrt(x) for x in roots])}")
X = mul(v, mul(diag([math.log(s) for s in sig]), tp(v)))
kp = mul(g, expm(lin(X, X, -1, 0)))
print(f"polar form g = u exp(X): X = {show(X)}, trace {f6(trace(X))}")
print(f"exp(2X) = g^T g to 1e-12: {yes(gap(expm(lin(X, X, 2, 0)), M))}; polar u = {show(kp)}")
print(f"polar u = k k' from KAK to 1e-12: {yes(gap(kp, mul(k1, k2)))}")
Y = lin(g, eye(3), 1, -1)
sk, sy = lin(Y, tp(Y), 0.5, -0.5), lin(Y, tp(Y), 0.5, 0.5)
print(f"Y = g - I = {show(Y)} = skew part {show(sk)} + symmetric part {show(sy)}")
def br(x, y): return lin(mul(x, y), mul(y, x), 1, -1)
def unit(i, j): return [[float((r, s) == (i, j)) for s in range(3)] for r in range(3)]
basis = [unit(i, j) for i in range(3) for j in range(3) if i != j] + [diag([1.0, -1.0, 0.0]), diag([0.0, 1.0, -1.0])]
def coords(x): return [x[i][j] for i in range(3) for j in range(3) if i != j] + [x[0][0], x[0][0] + x[1][1]]
def ad(x): return tp([coords(br(x, b)) for b in basis])
def kill(x, y): return trace(mul(ad(x), ad(y)))
th, Z = (lambda x: lin(tp(x), x, -1, 0)), diag([1.0, -1.0, 0.0])
for lab, p, q in (("B(skew, skew)", sk, sk), ("B(sym, sym)", sy, sy), ("B(skew, sym)", sk, sy), ("B(Y, Y)", Y, Y)):
    print(f"{lab}: trace of ad ad {f6(kill(p, q))}; 6 tr(XY) {f6(6 * trace(mul(p, q)))}")
kb = [lin(unit(i, j), unit(j, i), 1, s) for s in (-1, 1) for i in range(3) for j in range(i + 1, 3)] + [Z, diag([1.0, 1.0, -2.0])]
gram = [[kill(x, y) for y in kb] for x in kb]
print(f"B on 3 skew (k), then 5 symmetric traceless (p) basis members: {', '.join(f'{gram[i][i]:.0f}' for i in range(8))}; "
      f"largest pairing of two different members {f6(max(abs(gram[i][j]) for i in range(8) for j in range(8) if i != j))}")
e_good, e_bad = gap(th(br(Y, Z)), br(th(Y), th(Z))), gap(tp(br(Y, Z)), br(tp(Y), tp(Z)))
print(f"theta(X) = -X^T keeps brackets: |theta[Y,H] - [theta Y, theta H]| = {f6(e_good)}")
print("house example: h = [[2, 1], [1, 1]] in SL(2,R)")
h = [[2.0, 1.0], [1.0, 1.0]]; hk, hr = gram_schmidt(h)
print(f"KAN: turn {f6(math.atan2(hk[1][0], hk[0][0]))} rad ({math.degrees(math.atan2(hk[1][0], hk[0][0])):.2f} deg), a = diag{vec([hr[0][0], hr[1][1]])}, n = [[1, {f6(hr[0][1] / hr[0][0])}], [0, 1]]")
hs = [math.sqrt(x) for x in jacobi(mul(tp(h), h))[0]]
z = complex(2j + 1) / complex(1j + 1)
dist = math.acosh(1 + abs(z - 1j) ** 2 / (2 * z.imag))
print(f"KAK: sigma = {vec(hs)}; 2 ln sigma_1 = {f6(2 * math.log(hs[0]))}")
print(f"h moves i to {f6(z.real)} + {f6(z.imag)} i, hyperbolic distance {f6(dist)}; 2 arccosh(3/2) = {f6(2 * math.acosh(1.5))}")
print("what breaks")
print(f"Iwasawa a read as singular values: {vec(a)} against {vec(sig)}")
print(f"theta(X) = +X^T as the involution: |theta[Y,H] - [theta Y, theta H]| = {f6(e_bad)}")
gm = [[-x for x in r[:1]] + r[1:] for r in g]
print(f"first column negated, det {det(gm):.0f}: Gram-Schmidt k has det {det(gram_schmidt(gm)[0]):.6f}, not a rotation")
gs = [r[:2] + [r[0] + r[1]] for r in g]
print(f"third column = first + second, det {det(gs):.0f}: third Gram-Schmidt length {f6(gram_schmidt(gs)[1][2][2])}")
assert abs(det(k) - 1) < 1e-12 and gap(mul(k, mul(diag(a), n)), g) < 1e-12           # k a n rebuilds g
assert all(abs(a[i] - math.sqrt(D[i])) < 1e-12 and abs(n[i][j] - L[i][j]) < 1e-12 for i in range(3) for j in range(3))
assert all(abs(lam[i] - roots[i]) < 1e-9 for i in range(3)) and abs(sig[0] * sig[1] * sig[2] - 1) < 1e-12
assert abs(det(k1) - 1) < 1e-12 and gap(mul(tp(k1), k1), eye(3)) < 1e-12 and gap(mul(k1, mul(diag(sig), k2)), g) < 1e-12
assert gap(expm(lin(X, X, 2, 0)), M) < 1e-9 and gap(kp, mul(k1, k2)) < 1e-9 and abs(trace(X)) < 1e-12
assert abs(kill(sy, sy) - 6 * trace(mul(sy, sy))) < 1e-9 and kill(sy, sy) > 0 > kill(sk, sk)
assert [x > 0 for x in (gram[i][i] for i in range(8))] == [False] * 3 + [True] * 5 and all(abs(gram[i][j]) < 1e-9 for i in range(8) for j in range(8) if i != j)
assert abs(kill(Y, Y) - 6 * trace(mul(Y, Y))) < 1e-9 and e_good < 1e-12 < e_bad
assert abs(dist - 2 * math.log(hs[0])) < 1e-12 and abs(dist - 2 * math.acosh(1.5)) < 1e-12
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
the example g, a 3 by 3 matrix of determinant 1
g = [[1.000000, 2.000000, 0.000000], [0.000000, 1.000000, 0.000000], [1.000000, 0.000000, 1.000000]], det 1
Iwasawa G = KAN, road one: Gram-Schmidt on the columns
k = [[0.707107, 0.577350, -0.408248], [0.000000, 0.577350, 0.816497], [0.707107, -0.577350, 0.408248]], det 1.000000
a = diag(1.414214, 1.732051, 0.408248), product 1.000000
n = [[1.000000, 1.000000, 0.500000], [0.000000, 1.000000, -0.333333], [0.000000, 0.000000, 1.000000]]
k^T k = I and k a n = g to 1e-12: yes
road two, exact: g^T g = [[2, 2, 1], [2, 5, 0], [1, 0, 1]]; a^2 = ['2', '3', '1/6']
  n from exact LDL: [['1', '1', '1/2'], ['0', '1', '-1/3'], ['0', '0', '1']]
  so a = diag(sqrt 2, sqrt 3, 1/sqrt 6) = (1.414214, 1.732051, 0.408248)
Cartan G = KAK, road one: Jacobi rotations on g^T g
singular values sigma = (2.457837, 1.367676, 0.297484), product 1.000000, sum of squares 8.000000
k = [[0.905859, 0.123144, -0.405284], [0.359399, 0.282915, 0.889264], [0.224169, -0.951207, 0.212024]], det 1.000000
k' = [[0.459765, 0.883344, 0.091206], [-0.605452, 0.386937, -0.695491], [-0.649649, 0.264542, 0.712723]], det 1.000000
k a k' = g to 1e-12: yes
road two: lambda^3 - 8 lambda^2 + 12 lambda - 1 = 0 has roots (6.040965, 1.870539, 0.088497), square roots (2.457837, 1.367676, 0.297484)
polar form g = u exp(X): X = [[-0.206812, 0.500234, 0.730920], [0.500234, 0.663740, -0.240402], [0.730920, -0.240402, -0.456929]], trace 0.000000
exp(2X) = g^T g to 1e-12: yes; polar u = [[0.605217, 0.740620, -0.291881], [-0.583762, 0.662191, 0.469813], [0.541234, -0.113949, 0.833115]]
polar u = k k' from KAK to 1e-12: yes
Y = g - I = [[0.000000, 2.000000, 0.000000], [0.000000, 0.000000, 0.000000], [1.000000, 0.000000, 0.000000]] = skew part [[0.000000, 1.000000, -0.500000], [-1.000000, 0.000000, 0.000000], [0.500000, 0.000000, 0.000000]] + symmetric part [[0.000000, 1.000000, 0.500000], [1.000000, 0.000000, 0.000000], [0.500000, 0.000000, 0.000000]]
B(skew, skew): trace of ad ad -15.000000; 6 tr(XY) -15.000000
B(sym, sym): trace of ad ad 15.000000; 6 tr(XY) 15.000000
B(skew, sym): trace of ad ad 0.000000; 6 tr(XY) 0.000000
B(Y, Y): trace of ad ad 0.000000; 6 tr(XY) 0.000000
B on 3 skew (k), then 5 symmetric traceless (p) basis members: -12, -12, -12, 12, 12, 12, 12, 36; largest pairing of two different members 0.000000
theta(X) = -X^T keeps brackets: |theta[Y,H] - [theta Y, theta H]| = 0.000000
house example: h = [[2, 1], [1, 1]] in SL(2,R)
KAN: turn 0.463648 rad (26.57 deg), a = diag(2.236068, 0.447214), n = [[1, 0.600000], [0, 1]]
KAK: sigma = (2.618034, 0.381966); 2 ln sigma_1 = 1.924847
h moves i to 1.500000 + 0.500000 i, hyperbolic distance 1.924847; 2 arccosh(3/2) = 1.924847
what breaks
Iwasawa a read as singular values: (1.414214, 1.732051, 0.408248) against (2.457837, 1.367676, 0.297484)
theta(X) = +X^T as the involution: |theta[Y,H] - [theta Y, theta H]| = 8.000000
first column negated, det -1: Gram-Schmidt k has det -1.000000, not a rotation
third column = first + second, det 0: third Gram-Schmidt length 0.000000
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Cartan and Iwasawa decompositions -- the same check as the Python, in Rust.
// No crates: matrices are Vec<Vec<f64>>, and a small fraction type does the exact LDL.
type M = Vec<Vec<f64>>;

fn mul(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| { let mut s = 0.0; for t in 0..b.len() { s += a[i][t] * b[t][j] } s }).collect()).collect()
}
fn tp(a: &M) -> M { (0..a[0].len()).map(|j| (0..a.len()).map(|i| a[i][j]).collect()).collect() }
fn lin(a: &M, b: &M, s: f64, t: f64) -> M { (0..a.len()).map(|i| (0..a.len()).map(|j| s * a[i][j] + t * b[i][j]).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| if i == j { 1.0 } else { 0.0 }).collect()).collect() }
fn diag(d: &[f64]) -> M { (0..d.len()).map(|i| (0..d.len()).map(|j| if i == j { d[i] } else { 0.0 }).collect()).collect() }
fn gap(a: &M, b: &M) -> f64 { let mut m = 0.0f64; for i in 0..a.len() { for j in 0..a.len() { m = m.max((a[i][j] - b[i][j]).abs()) } } m }
fn trace(a: &M) -> f64 { let mut s = 0.0; for i in 0..a.len() { s += a[i][i] } s }
fn det(a: &M) -> f64 {
    if a.len() == 2 { return a[0][0] * a[1][1] - a[0][1] * a[1][0] }
    let mut s = 0.0;
    for j in 0..3 { s += (if j % 2 == 0 { 1.0 } else { -1.0 }) * a[0][j] * det(&a[1..].iter().map(|r| [&r[..j], &r[j + 1..]].concat()).collect()) }
    s
}
fn f6(x: f64) -> String { format!("{:.6}", if x.abs() < 5e-13 { 0.0 } else { x }) }
fn yes(e: f64) -> &'static str { if e < 1e-12 { "yes" } else { "no" } }
fn show(a: &M) -> String { format!("[{}]", a.iter().map(|r| format!("[{}]", r.iter().map(|&x| f6(x)).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(", ")) }
fn vecs(v: &[f64]) -> String { format!("({})", v.iter().map(|&x| f6(x)).collect::<Vec<_>>().join(", ")) }
fn gram_schmidt(g: &M) -> (M, M) {           // columns of g -> g = k r, k orthonormal, r upper triangular
    let (n, cols) = (g.len(), tp(g));
    let (mut qs, mut r): (M, M) = (vec![], vec![vec![0.0; n]; n]);
    for j in 0..n {
        let mut w = cols[j].clone();
        for i in 0..j {
            let mut s = 0.0; for t in 0..n { s += qs[i][t] * cols[j][t] } r[i][j] = s;
            w = (0..n).map(|t| w[t] - r[i][j] * qs[i][t]).collect();
        }
        let mut s = 0.0; for x in &w { s += x * x } r[j][j] = s.sqrt();
        qs.push(w.iter().map(|x| if r[j][j] > 1e-12 { x / r[j][j] } else { 0.0 }).collect());
    }
    (tp(&qs), r)
}
fn jacobi(s: &M) -> (Vec<f64>, M) {           // symmetric s -> eigenvalues (largest first), rotation v
    let n = s.len();
    let (mut a, mut v) = (s.clone(), eye(n));
    for _ in 0..30 { for p in 0..n { for q in p + 1..n {
        let th = 0.5 * (2.0 * a[p][q]).atan2(a[q][q] - a[p][p]);
        let mut j = eye(n); j[p][p] = th.cos(); j[q][q] = th.cos(); j[p][q] = th.sin(); j[q][p] = -j[p][q];
        a = mul(&tp(&j), &mul(&a, &j)); v = mul(&v, &j);
    } } }
    let mut order: Vec<usize> = (0..n).collect();
    order.sort_by(|&x, &y| (-a[x][x]).partial_cmp(&-a[y][y]).unwrap());
    let mut v: M = (0..n).map(|i| order.iter().map(|&c| v[i][c]).collect()).collect();
    if det(&v) < 0.0 { for r in v.iter_mut() { r[n - 1] = -r[n - 1] } }
    (order.iter().map(|&i| a[i][i]).collect(), v)
}
fn expm(x: &M) -> M {                           // exp by its power series, 40 terms
    let (mut out, mut term) = (eye(x.len()), eye(x.len()));
    for k in 1..40 { term = mul(&term, x).iter().map(|r| r.iter().map(|t| t / k as f64).collect()).collect(); out = lin(&out, &term, 1.0, 1.0) } out
}
#[derive(Clone, Copy, PartialEq)]
struct Q(i64, i64);                             // exact fraction, numerator over positive denominator
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i64, d: i64) -> Q { let s = if d < 0 { -1 } else { 1 }; let g = gcd(n, d).max(1); Q(s * n / g, s * d / g) }
impl std::ops::Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { q(self.0 * o.1 - o.0 * self.1, self.1 * o.1) } }
impl std::ops::Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q { q(self.0 * o.0, self.1 * o.1) } }
impl std::ops::Div for Q { type Output = Q; fn div(self, o: Q) -> Q { q(self.0 * o.1, self.1 * o.0) } }
impl Q { fn s(&self) -> String { if self.1 == 1 { format!("'{}'", self.0) } else { format!("'{}/{}'", self.0, self.1) } } fn f(&self) -> f64 { self.0 as f64 / self.1 as f64 } }
fn br(x: &M, y: &M) -> M { lin(&mul(x, y), &mul(y, x), 1.0, -1.0) }
fn unit(i: usize, j: usize) -> M { (0..3).map(|r| (0..3).map(|s| if (r, s) == (i, j) { 1.0 } else { 0.0 }).collect()).collect() }
fn coords(x: &M) -> Vec<f64> {
    let mut c: Vec<f64> = (0..9).filter(|t| t % 4 != 0).map(|t| x[t / 3][t % 3]).collect(); c.push(x[0][0]); c.push(x[0][0] + x[1][1]); c
}
fn ad(x: &M, basis: &[M]) -> M { tp(&basis.iter().map(|b| coords(&br(x, b))).collect()) }
fn kill(x: &M, y: &M, basis: &[M]) -> f64 { trace(&mul(&ad(x, basis), &ad(y, basis))) }
fn theta(x: &M) -> M { lin(&tp(x), x, -1.0, 0.0) }
fn main() {
    println!("the example g, a 3 by 3 matrix of determinant 1");
    let g: M = vec![vec![1.0, 2.0, 0.0], vec![0.0, 1.0, 0.0], vec![1.0, 0.0, 1.0]];
    println!("g = {}, det {:.0}", show(&g), det(&g));
    println!("Iwasawa G = KAN, road one: Gram-Schmidt on the columns");
    let (k, r) = gram_schmidt(&g);
    let a: Vec<f64> = (0..3).map(|i| r[i][i]).collect();
    let n: M = (0..3).map(|i| (0..3).map(|j| r[i][j] / r[i][i]).collect()).collect();
    println!("k = {}, det {:.6}", show(&k), det(&k));
    println!("a = diag{}, product {}", vecs(&a), f6(a[0] * a[1] * a[2]));
    println!("n = {}", show(&n));
    println!("k^T k = I and k a n = g to 1e-12: {}", yes(gap(&mul(&tp(&k), &k), &eye(3)) + gap(&mul(&k, &mul(&diag(&a), &n)), &g)));
    let gi: Vec<Vec<i64>> = g.iter().map(|r| r.iter().map(|&x| x as i64).collect()).collect();   // road two: exact LDL
    let mi: Vec<Vec<i64>> = (0..3).map(|i| (0..3).map(|j| (0..3).map(|t| gi[t][i] * gi[t][j]).sum()).collect()).collect();
    let mq: Vec<Vec<Q>> = mi.iter().map(|r| r.iter().map(|&x| q(x, 1)).collect()).collect();
    let (mut d, mut l) = (vec![q(0, 1); 3], (0..3).map(|i| (0..3).map(|j| q((i == j) as i64, 1)).collect()).collect::<Vec<Vec<Q>>>());
    for j in 0..3 {
        d[j] = mq[j][j]; for t in 0..j { d[j] = d[j] - l[t][j] * l[t][j] * d[t] }
        for i in j + 1..3 { let mut s = mq[j][i]; for t in 0..j { s = s - l[t][j] * l[t][i] * d[t] } l[j][i] = s / d[j] }
    }
    let qrow = |r: &Vec<Q>| format!("[{}]", r.iter().map(|x| x.s()).collect::<Vec<_>>().join(", "));
    println!("road two, exact: g^T g = {:?}; a^2 = {}", mi, qrow(&d));
    println!("  n from exact LDL: [{}]", l.iter().map(|r| qrow(r)).collect::<Vec<_>>().join(", "));
    println!("  so a = diag(sqrt 2, sqrt 3, 1/sqrt 6) = {}", vecs(&d.iter().map(|x| x.f().sqrt()).collect::<Vec<_>>()));
    println!("Cartan G = KAK, road one: Jacobi rotations on g^T g");
    let mf: M = mi.iter().map(|r| r.iter().map(|&x| x as f64).collect()).collect();
    let (lam, v) = jacobi(&mf);
    let sig: Vec<f64> = lam.iter().map(|x| x.sqrt()).collect();
    let (k1, k2) = (mul(&g, &mul(&v, &diag(&sig.iter().map(|s| 1.0 / s).collect::<Vec<_>>()))), tp(&v));
    println!("singular values sigma = {}, product {}, sum of squares {}", vecs(&sig), f6(sig[0] * sig[1] * sig[2]), f6(lam[0] + lam[1] + lam[2]));
    println!("k = {}, det {:.6}", show(&k1), det(&k1));
    println!("k' = {}, det {:.6}", show(&k2), det(&k2));
    println!("k a k' = g to 1e-12: {}", yes(gap(&mul(&k1, &mul(&diag(&sig), &k2)), &g)));
    let mut c1 = 0; for i in 0..3 { for j in i + 1..3 { c1 += mi[i][i] * mi[j][j] - mi[i][j] * mi[i][j] } }
    let c = [mi[0][0] + mi[1][1] + mi[2][2], c1, det(&mf).round() as i64];
    let cp = |x: f64| x.powi(3) - c[0] as f64 * x.powi(2) + c[1] as f64 * x - c[2] as f64;
    let mut roots = vec![];                     // road two: bisection on the characteristic polynomial
    for s in 0..100 * c[0] {
        let (mut lo, mut hi) = (s as f64 / 100.0, (s + 1) as f64 / 100.0);
        if cp(lo) * cp(hi) < 0.0 {
            for _ in 0..80 { let mid = (lo + hi) / 2.0; if cp(lo) * cp(mid) > 0.0 { lo = mid } else { hi = mid } }
            roots.push(lo);
        }
    }
    roots.sort_by(|x, y| y.partial_cmp(x).unwrap());
    println!("road two: lambda^3 - {} lambda^2 + {} lambda - {} = 0 has roots {}, square roots {}", c[0], c[1], c[2], vecs(&roots), vecs(&roots.iter().map(|x| x.sqrt()).collect::<Vec<_>>()));
    let x = mul(&v, &mul(&diag(&sig.iter().map(|s| s.ln()).collect::<Vec<_>>()), &tp(&v)));
    let kp = mul(&g, &expm(&lin(&x, &x, -1.0, 0.0)));
    println!("polar form g = u exp(X): X = {}, trace {}", show(&x), f6(trace(&x)));
    println!("exp(2X) = g^T g to 1e-12: {}; polar u = {}", yes(gap(&expm(&lin(&x, &x, 2.0, 0.0)), &mf)), show(&kp));
    println!("polar u = k k' from KAK to 1e-12: {}", yes(gap(&kp, &mul(&k1, &k2))));
    let y = lin(&g, &eye(3), 1.0, -1.0);
    let (sk, sy) = (lin(&y, &tp(&y), 0.5, -0.5), lin(&y, &tp(&y), 0.5, 0.5));
    println!("Y = g - I = {} = skew part {} + symmetric part {}", show(&y), show(&sk), show(&sy));
    let mut basis: Vec<M> = (0..9).filter(|t| t % 4 != 0).map(|t| unit(t / 3, t % 3)).collect();
    basis.push(diag(&[1.0, -1.0, 0.0])); basis.push(diag(&[0.0, 1.0, -1.0]));
    for (lab, p, qq) in [("B(skew, skew)", &sk, &sk), ("B(sym, sym)", &sy, &sy), ("B(skew, sym)", &sk, &sy), ("B(Y, Y)", &y, &y)] {
        println!("{}: trace of ad ad {}; 6 tr(XY) {}", lab, f6(kill(p, qq, &basis)), f6(6.0 * trace(&mul(p, qq))));
    }
    let z = diag(&[1.0, -1.0, 0.0]);
    let mut kb: Vec<M> = vec![];
    for s in [-1.0, 1.0] { for i in 0..3 { for j in i + 1..3 { kb.push(lin(&unit(i, j), &unit(j, i), 1.0, s)) } } }
    kb.push(z.clone()); kb.push(diag(&[1.0, 1.0, -2.0]));
    let gram: M = kb.iter().map(|p| kb.iter().map(|qq| kill(p, qq, &basis)).collect()).collect();
    let mut off = 0.0f64; for i in 0..8 { for j in 0..8 { if i != j { off = off.max(gram[i][j].abs()) } } }
    println!("B on 3 skew (k), then 5 symmetric traceless (p) basis members: {}; largest pairing of two different members {}",
             (0..8).map(|i| format!("{:.0}", gram[i][i])).collect::<Vec<_>>().join(", "), f6(off));
    let (e_good, e_bad) = (gap(&theta(&br(&y, &z)), &br(&theta(&y), &theta(&z))), gap(&tp(&br(&y, &z)), &br(&tp(&y), &tp(&z))));
    println!("theta(X) = -X^T keeps brackets: |theta[Y,H] - [theta Y, theta H]| = {}", f6(e_good));
    println!("house example: h = [[2, 1], [1, 1]] in SL(2,R)");
    let h: M = vec![vec![2.0, 1.0], vec![1.0, 1.0]]; let (hk, hr) = gram_schmidt(&h);
    println!("KAN: turn {} rad ({:.2} deg), a = diag{}, n = [[1, {}], [0, 1]]", f6(hk[1][0].atan2(hk[0][0])), hk[1][0].atan2(hk[0][0]).to_degrees(), vecs(&[hr[0][0], hr[1][1]]), f6(hr[0][1] / hr[0][0]));
    let hs: Vec<f64> = jacobi(&mul(&tp(&h), &h)).0.iter().map(|x| x.sqrt()).collect();
    let (zr, zi) = ((1.0 * 1.0 + 2.0 * 1.0) / 2.0, (2.0 * 1.0 - 1.0 * 1.0) / 2.0);   // (1 + 2i) / (1 + i)
    let dist = (1.0 + (zr * zr + (zi - 1.0f64).powi(2)) / (2.0 * zi)).acosh();
    println!("KAK: sigma = {}; 2 ln sigma_1 = {}", vecs(&hs), f6(2.0 * hs[0].ln()));
    println!("h moves i to {} + {} i, hyperbolic distance {}; 2 arccosh(3/2) = {}", f6(zr), f6(zi), f6(dist), f6(2.0 * 1.5f64.acosh()));
    println!("what breaks");
    println!("Iwasawa a read as singular values: {} against {}", vecs(&a), vecs(&sig));
    println!("theta(X) = +X^T as the involution: |theta[Y,H] - [theta Y, theta H]| = {}", f6(e_bad));
    let gm: M = g.iter().map(|r| vec![-r[0], r[1], r[2]]).collect();
    println!("first column negated, det {:.0}: Gram-Schmidt k has det {:.6}, not a rotation", det(&gm), det(&gram_schmidt(&gm).0));
    let gs: M = g.iter().map(|r| vec![r[0], r[1], r[0] + r[1]]).collect();
    println!("third column = first + second, det {:.0}: third Gram-Schmidt length {}", det(&gs), f6(gram_schmidt(&gs).1[2][2]));
    assert!((det(&k) - 1.0).abs() < 1e-12 && gap(&mul(&k, &mul(&diag(&a), &n)), &g) < 1e-12);   // k a n rebuilds g
    assert!((0..3).all(|i| (a[i] - d[i].f().sqrt()).abs() < 1e-12 && (0..3).all(|j| (n[i][j] - l[i][j].f()).abs() < 1e-12)));
    assert!((0..3).all(|i| (lam[i] - roots[i]).abs() < 1e-9) && (sig[0] * sig[1] * sig[2] - 1.0).abs() < 1e-12);
    assert!((det(&k1) - 1.0).abs() < 1e-12 && gap(&mul(&tp(&k1), &k1), &eye(3)) < 1e-12 && gap(&mul(&k1, &mul(&diag(&sig), &k2)), &g) < 1e-12);
    assert!(gap(&expm(&lin(&x, &x, 2.0, 0.0)), &mf) < 1e-9 && gap(&kp, &mul(&k1, &k2)) < 1e-9 && trace(&x).abs() < 1e-12);
    assert!((kill(&sy, &sy, &basis) - 6.0 * trace(&mul(&sy, &sy))).abs() < 1e-9 && kill(&sy, &sy, &basis) > 0.0 && 0.0 > kill(&sk, &sk, &basis));
    assert!((0..8).map(|i| gram[i][i] > 0.0).collect::<Vec<_>>() == [false, false, false, true, true, true, true, true] && off < 1e-9);
    assert!((kill(&y, &y, &basis) - 6.0 * trace(&mul(&y, &y))).abs() < 1e-9 && e_good < 1e-12 && 1e-12 < e_bad);
    assert!((dist - 2.0 * hs[0].ln()).abs() < 1e-12 && (dist - 2.0 * 1.5f64.acosh()).abs() < 1e-12);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
the example g, a 3 by 3 matrix of determinant 1
g = [[1.000000, 2.000000, 0.000000], [0.000000, 1.000000, 0.000000], [1.000000, 0.000000, 1.000000]], det 1
Iwasawa G = KAN, road one: Gram-Schmidt on the columns
k = [[0.707107, 0.577350, -0.408248], [0.000000, 0.577350, 0.816497], [0.707107, -0.577350, 0.408248]], det 1.000000
a = diag(1.414214, 1.732051, 0.408248), product 1.000000
n = [[1.000000, 1.000000, 0.500000], [0.000000, 1.000000, -0.333333], [0.000000, 0.000000, 1.000000]]
k^T k = I and k a n = g to 1e-12: yes
road two, exact: g^T g = [[2, 2, 1], [2, 5, 0], [1, 0, 1]]; a^2 = ['2', '3', '1/6']
  n from exact LDL: [['1', '1', '1/2'], ['0', '1', '-1/3'], ['0', '0', '1']]
  so a = diag(sqrt 2, sqrt 3, 1/sqrt 6) = (1.414214, 1.732051, 0.408248)
Cartan G = KAK, road one: Jacobi rotations on g^T g
singular values sigma = (2.457837, 1.367676, 0.297484), product 1.000000, sum of squares 8.000000
k = [[0.905859, 0.123144, -0.405284], [0.359399, 0.282915, 0.889264], [0.224169, -0.951207, 0.212024]], det 1.000000
k' = [[0.459765, 0.883344, 0.091206], [-0.605452, 0.386937, -0.695491], [-0.649649, 0.264542, 0.712723]], det 1.000000
k a k' = g to 1e-12: yes
road two: lambda^3 - 8 lambda^2 + 12 lambda - 1 = 0 has roots (6.040965, 1.870539, 0.088497), square roots (2.457837, 1.367676, 0.297484)
polar form g = u exp(X): X = [[-0.206812, 0.500234, 0.730920], [0.500234, 0.663740, -0.240402], [0.730920, -0.240402, -0.456929]], trace 0.000000
exp(2X) = g^T g to 1e-12: yes; polar u = [[0.605217, 0.740620, -0.291881], [-0.583762, 0.662191, 0.469813], [0.541234, -0.113949, 0.833115]]
polar u = k k' from KAK to 1e-12: yes
Y = g - I = [[0.000000, 2.000000, 0.000000], [0.000000, 0.000000, 0.000000], [1.000000, 0.000000, 0.000000]] = skew part [[0.000000, 1.000000, -0.500000], [-1.000000, 0.000000, 0.000000], [0.500000, 0.000000, 0.000000]] + symmetric part [[0.000000, 1.000000, 0.500000], [1.000000, 0.000000, 0.000000], [0.500000, 0.000000, 0.000000]]
B(skew, skew): trace of ad ad -15.000000; 6 tr(XY) -15.000000
B(sym, sym): trace of ad ad 15.000000; 6 tr(XY) 15.000000
B(skew, sym): trace of ad ad 0.000000; 6 tr(XY) 0.000000
B(Y, Y): trace of ad ad 0.000000; 6 tr(XY) 0.000000
B on 3 skew (k), then 5 symmetric traceless (p) basis members: -12, -12, -12, 12, 12, 12, 12, 36; largest pairing of two different members 0.000000
theta(X) = -X^T keeps brackets: |theta[Y,H] - [theta Y, theta H]| = 0.000000
house example: h = [[2, 1], [1, 1]] in SL(2,R)
KAN: turn 0.463648 rad (26.57 deg), a = diag(2.236068, 0.447214), n = [[1, 0.600000], [0, 1]]
KAK: sigma = (2.618034, 0.381966); 2 ln sigma_1 = 1.924847
h moves i to 1.500000 + 0.500000 i, hyperbolic distance 1.924847; 2 arccosh(3/2) = 1.924847
what breaks
Iwasawa a read as singular values: (1.414214, 1.732051, 0.408248) against (2.457837, 1.367676, 0.297484)
theta(X) = +X^T as the involution: |theta[Y,H] - [theta Y, theta H]| = 8.000000
first column negated, det -1: Gram-Schmidt k has det -1.000000, not a rotation
third column = first + second, det 0: third Gram-Schmidt length 0.000000
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves all three splits of SL(d, ℝ) for every size $`d`$, and checks the card's whole-number examples exactly.

- Take a real $`d`$ by $`d`$ matrix $`g`$ of determinant 1. Then $`g = k a n`$ in exactly one way, with $`k`$ in $`K`$, $`a`$ in $`A`$ and $`n`$ in $`N`$.
- Take the same $`g`$. Then $`g = u \exp X`$ in exactly one way, with $`u`$ a rotation and $`X`$ symmetric of trace 0.
- Take the same $`g`$. Then $`g = k a k'`$ for some rotations $`k`$ and $`k'`$ and some $`a`$ in $`A`$.
- Suppose $`g = k_1 a_1 k_1' = k_2 a_2 k_2'`$, with rotations and positive diagonals. Then $`a_2`$ is $`a_1`$ with its entries reordered.
- The rubber move $`g`$ has determinant 1. Its $`g^T g`$ is `[[2, 2, 1], [2, 5, 0], [1, 0, 1]]`.
- Take $`a^2`$ = diag(2, 3, 1/6) and $`n`$ with 1, 1/2, −1/3 above the diagonal. Then $`n^T a^2 n = g^T g`$, and 2 × 3 × 1/6 = 1.
- $`g^T g`$ has trace 8 and determinant 1, and its corner minors 6, 1 and 5 sum to 12.
- The test velocity $`Y = g - I`$ has $`Y^3 = 0`$.
- Take $`X`$ as $`Y`$'s skew part, then as its symmetric part. Then $`6\,\mathrm{tr}(X X)`$ is −15, then 15.
- Negating the first column of $`g`$ gives determinant −1. Making the third column the first plus the second gives determinant 0.
- The house matrix $`h`$ has determinant 1 and trace 3, and moves $`i`$ to 1.5 + 0.5 i.
- Take $`z`$ = 1.5 + 0.5 i and $`w = i`$. Then the half-plane formula gives $`\cosh \delta`$ = 3.5, and 2 × (3/2)² − 1 is also 3.5.

The decimals, the Gram-Schmidt and Jacobi runs, the trace of ad ad and the bracket test are left to the Python and Rust checks.

```lean
-- Cartan and Iwasawa decompositions: every real d by d matrix of determinant 1 is, in exactly one way, a rotation times a positive diagonal of determinant 1 times a unipotent upper triangle (KAN), it is in exactly one way a rotation times the exponential of a symmetric traceless matrix (polar form), and it is a rotation times a positive diagonal of determinant 1 times a rotation (KAK) with the diagonal unique up to order; the card's whole-number examples are exact.
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.InnerProductSpace.GramSchmidtOrtho
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Basic

open Matrix

lemma kak_memSO {d : ℕ} (A : Matrix (Fin d) (Fin d) ℝ) :
    A ∈ specialOrthogonalGroup (Fin d) ℝ ↔ Aᵀ * A = 1 ∧ A.det = 1 := by
  rw [mem_specialOrthogonalGroup_iff, mem_orthogonalGroup_iff']

#print axioms kak_memSO

lemma kak_orth_diag {d : ℕ} (S : Matrix (Fin d) (Fin d) ℝ) (hS : Sᵀ = S) :
    ∃ (U : Matrix (Fin d) (Fin d) ℝ) (μ : Fin d → ℝ), Uᵀ * U = 1 ∧ U * Uᵀ = 1 ∧
      S = U * diagonal μ * Uᵀ := by
  have hH : S.IsHermitian := by
    rw [IsHermitian, conjTranspose_eq_transpose_of_trivial, hS]
  refine ⟨(hH.eigenvectorUnitary : Matrix (Fin d) (Fin d) ℝ), hH.eigenvalues, ?_, ?_, ?_⟩
  · have := Unitary.coe_star_mul_self hH.eigenvectorUnitary
    simpa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] using this
  · have := Unitary.coe_mul_star_self hH.eigenvectorUnitary
    simpa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] using this
  · conv_lhs => rw [hH.spectral_theorem]
    simp [Unitary.conjStarAlgAut_apply, star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial]

#print axioms kak_orth_diag

lemma kak_exp_conj {d : ℕ} (W : Matrix (Fin d) (Fin d) ℝ) (e : Fin d → ℝ) (h1 : Wᵀ * W = 1)
    (h2 : W * Wᵀ = 1) :
    NormedSpace.exp (W * diagonal e * Wᵀ) = W * diagonal (fun i => Real.exp (e i)) * Wᵀ := by
  have hinv : W⁻¹ = Wᵀ := Matrix.inv_eq_left_inv h1
  have hU : IsUnit W := ⟨⟨W, Wᵀ, h2, h1⟩, rfl⟩
  rw [← hinv, Matrix.exp_conj W _ hU, Matrix.exp_diagonal, Pi.exp_def]
  simp only [Real.exp_eq_exp_ℝ]

#print axioms kak_exp_conj

lemma kak_conj_single {d : ℕ} (W : Matrix (Fin d) (Fin d) ℝ) (f : Fin d → ℝ) (h1 : Wᵀ * W = 1)
    (j : Fin d) :
    (W * diagonal f * Wᵀ) *ᵥ (W *ᵥ Pi.single j 1) = f j • (W *ᵥ Pi.single j 1) := by
  rw [mulVec_mulVec, Matrix.mul_assoc, Matrix.mul_assoc, h1, Matrix.mul_one, ← mulVec_mulVec,
    diagonal_mulVec_single, mul_one, ← mulVec_smul]
  congr 1
  ext i
  simp [Pi.single_apply]

#print axioms kak_conj_single

lemma kak_exp_eigen {d : ℕ} (Y : Matrix (Fin d) (Fin d) ℝ) (hY : Yᵀ = Y) (v : Fin d → ℝ) (c : ℝ)
    (h : NormedSpace.exp Y *ᵥ v = Real.exp c • v) : Y *ᵥ v = c • v := by
  obtain ⟨W, e, h1, h2, rfl⟩ := kak_orth_diag Y hY
  rw [kak_exp_conj W e h1 h2] at h
  have hv : v = W *ᵥ (Wᵀ *ᵥ v) := by rw [mulVec_mulVec, h2, one_mulVec]
  have hsplit : ∀ f : Fin d → ℝ,
      (W * diagonal f * Wᵀ) *ᵥ v = W *ᵥ (diagonal f *ᵥ (Wᵀ *ᵥ v)) := by
    intro f
    rw [mulVec_mulVec, mulVec_mulVec, Matrix.mul_assoc]
  have h' : diagonal (fun i => Real.exp (e i)) *ᵥ (Wᵀ *ᵥ v) = Real.exp c • (Wᵀ *ᵥ v) := by
    have := congrArg (fun z => Wᵀ *ᵥ z) h
    rw [hsplit, mulVec_mulVec, h1, one_mulVec, mulVec_smul] at this
    exact this
  have h'' : diagonal e *ᵥ (Wᵀ *ᵥ v) = c • (Wᵀ *ᵥ v) := by
    ext i
    have := congrFun h' i
    simp only [mulVec_diagonal, Pi.smul_apply, smul_eq_mul] at this ⊢
    by_cases hw : (Wᵀ *ᵥ v) i = 0
    · rw [hw]; ring
    · have := mul_right_cancel₀ hw this
      rw [Real.exp_eq_exp] at this
      rw [this]
  rw [hsplit, h'', mulVec_smul, ← hv]

#print axioms kak_exp_eigen

lemma kak_exp_inj {d : ℕ} (Y₁ Y₂ : Matrix (Fin d) (Fin d) ℝ) (h₁ : Y₁ᵀ = Y₁) (h₂ : Y₂ᵀ = Y₂)
    (h : NormedSpace.exp Y₁ = NormedSpace.exp Y₂) : Y₁ = Y₂ := by
  obtain ⟨W, e, hW1, hW2, hY⟩ := kak_orth_diag Y₁ h₁
  have hcol : ∀ j, Y₁ *ᵥ (W *ᵥ Pi.single j 1) = Y₂ *ᵥ (W *ᵥ Pi.single j 1) := by
    intro j
    have hexp : NormedSpace.exp Y₂ *ᵥ (W *ᵥ Pi.single j 1) =
        Real.exp (e j) • (W *ᵥ Pi.single j 1) := by
      rw [← h, hY, kak_exp_conj W e hW1 hW2, kak_conj_single W _ hW1 j]
    rw [kak_exp_eigen Y₂ h₂ _ _ hexp, hY, kak_conj_single W _ hW1 j]
  have hW : Y₁ * W = Y₂ * W := by
    ext i j
    have := congrFun (hcol j) i
    rw [mulVec_mulVec, mulVec_mulVec, mulVec_single_one, mulVec_single_one] at this
    simpa using this
  calc Y₁ = Y₁ * W * Wᵀ := by rw [Matrix.mul_assoc, hW2, Matrix.mul_one]
    _ = Y₂ * W * Wᵀ := by rw [hW]
    _ = Y₂ := by rw [Matrix.mul_assoc, hW2, Matrix.mul_one]

#print axioms kak_exp_inj

lemma kak_SO_diag {d : ℕ} (S : Matrix (Fin d) (Fin d) ℝ) (hS : Sᵀ = S) :
    ∃ (U : Matrix (Fin d) (Fin d) ℝ) (μ : Fin d → ℝ), Uᵀ * U = 1 ∧ U * Uᵀ = 1 ∧ U.det = 1 ∧
      S = U * diagonal μ * Uᵀ := by
  obtain ⟨U, μ, h1, h2, hS'⟩ := kak_orth_diag S hS
  have hdet : U.det * U.det = 1 := by
    have := congrArg det h1
    rwa [det_mul, det_transpose, det_one] at this
  rcases mul_self_eq_one_iff.mp hdet with h | h
  · exact ⟨U, μ, h1, h2, h, hS'⟩
  · rcases Nat.eq_zero_or_pos d with hd | hd
    · subst hd
      rw [det_fin_zero] at h
      norm_num at h
    · set s : Fin d → ℝ := fun i => if i = ⟨0, hd⟩ then -1 else 1 with hs_def
      have hs : ∀ i, s i * s i = 1 := by
        intro i
        simp only [hs_def]
        split_ifs <;> norm_num
      have hD : diagonal s * diagonal s = 1 := by
        rw [diagonal_mul_diagonal, ← diagonal_one]
        congr 1
        ext i
        exact hs i
      refine ⟨U * diagonal s, μ, ?_, ?_, ?_, ?_⟩
      · rw [transpose_mul, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc Uᵀ, h1,
          Matrix.one_mul, hD]
      · rw [transpose_mul, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc (diagonal s),
          hD, Matrix.one_mul, h2]
      · rw [det_mul, h, det_diagonal]
        simp [hs_def, Finset.prod_ite_eq']
      · have hsμ : diagonal s * diagonal μ * diagonal s = diagonal μ := by
          rw [diagonal_mul_diagonal, diagonal_mul_diagonal]
          congr 1
          ext i
          calc s i * μ i * s i = (s i * s i) * μ i := by ring
            _ = μ i := by rw [hs i, one_mul]
        rw [hS', transpose_mul, diagonal_transpose]
        calc U * diagonal μ * Uᵀ = U * (diagonal s * diagonal μ * diagonal s) * Uᵀ := by rw [hsμ]
          _ = U * diagonal s * diagonal μ * (diagonal s * Uᵀ) := by simp only [Matrix.mul_assoc]

#print axioms kak_SO_diag

lemma kak_exists {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    ∃ (k k' : Matrix (Fin d) (Fin d) ℝ) (a : Fin d → ℝ),
      k ∈ specialOrthogonalGroup (Fin d) ℝ ∧ k' ∈ specialOrthogonalGroup (Fin d) ℝ ∧
      (∀ i, 0 < a i) ∧ ∏ i, a i = 1 ∧ g = k * diagonal a * k' := by
  obtain ⟨U, μ, h1, h2, hU, hS⟩ :=
    kak_SO_diag (gᵀ * g) (by rw [transpose_mul, transpose_transpose])
  have hD : (g * U)ᵀ * (g * U) = diagonal μ := by
    rw [transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc gᵀ, hS]
    simp only [Matrix.mul_assoc, h1, Matrix.mul_one]
    rw [← Matrix.mul_assoc, h1, Matrix.one_mul]
  have hμnn : ∀ i, 0 ≤ μ i := by
    intro i
    have := congrFun (congrFun hD i) i
    rw [diagonal_apply_eq, Matrix.mul_apply] at this
    rw [← this]
    exact Finset.sum_nonneg (fun k _ => by rw [transpose_apply]; exact mul_self_nonneg _)
  have hprod : ∏ i, μ i = 1 := by
    have := congrArg det hD
    rw [det_mul, det_transpose, det_mul, hg, hU, det_diagonal] at this
    simpa using this.symm
  have hμpos : ∀ i, 0 < μ i := by
    intro i
    rcases (hμnn i).lt_or_eq with h | h
    · exact h
    · exfalso
      have : ∏ j, μ j = 0 := Finset.prod_eq_zero (Finset.mem_univ i) h.symm
      rw [hprod] at this
      exact one_ne_zero this
  set a : Fin d → ℝ := fun i => Real.sqrt (μ i) with ha_def
  have ha : ∀ i, 0 < a i := fun i => Real.sqrt_pos.mpr (hμpos i)
  have haa : ∀ i, a i * a i = μ i := fun i => Real.mul_self_sqrt (hμnn i)
  have hpa : ∏ i, a i = 1 := by
    have h0 : 0 ≤ ∏ i, a i := Finset.prod_nonneg (fun i _ => (ha i).le)
    have h1 : (∏ i, a i) * (∏ i, a i) = 1 := by
      rw [← Finset.prod_mul_distrib]
      simp only [haa]
      exact hprod
    rcases mul_self_eq_one_iff.mp h1 with h | h
    · exact h
    · linarith
  set b : Fin d → ℝ := fun i => (a i)⁻¹ with hb_def
  refine ⟨g * U * diagonal b, Uᵀ, a, ?_, ?_, ha, hpa, ?_⟩
  · rw [kak_memSO]
    constructor
    · rw [transpose_mul, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc (g * U)ᵀ, hD,
        diagonal_mul_diagonal, diagonal_mul_diagonal, ← diagonal_one]
      congr 1
      ext i
      simp only [hb_def]
      rw [← haa i]
      have := (ha i).ne'
      field_simp
    · rw [det_mul, det_mul, hg, hU, det_diagonal]
      simp only [hb_def]
      rw [Finset.prod_inv_distrib, hpa]
      norm_num
  · rw [kak_memSO, transpose_transpose, det_transpose]
    exact ⟨h2, hU⟩
  · have hba : diagonal b * diagonal a = 1 := by
      rw [diagonal_mul_diagonal, ← diagonal_one]
      congr 1
      ext i
      exact inv_mul_cancel₀ (ha i).ne'
    rw [Matrix.mul_assoc (g * U), hba, Matrix.mul_one, Matrix.mul_assoc, h2, Matrix.mul_one]

#print axioms kak_exists

lemma kak_polar_unique {d : ℕ} (u₁ u₂ X₁ X₂ : Matrix (Fin d) (Fin d) ℝ) (hu₁ : u₁ᵀ * u₁ = 1)
    (hu₂ : u₂ᵀ * u₂ = 1) (hX₁ : X₁ᵀ = X₁) (hX₂ : X₂ᵀ = X₂)
    (h : u₁ * NormedSpace.exp X₁ = u₂ * NormedSpace.exp X₂) : u₁ = u₂ ∧ X₁ = X₂ := by
  have key : ∀ (u X : Matrix (Fin d) (Fin d) ℝ), uᵀ * u = 1 → Xᵀ = X →
      (u * NormedSpace.exp X)ᵀ * (u * NormedSpace.exp X) = NormedSpace.exp (X + X) := by
    intro u X hu hX
    rw [transpose_mul, ← Matrix.exp_transpose, hX, Matrix.mul_assoc, ← Matrix.mul_assoc uᵀ, hu,
      Matrix.one_mul, Matrix.exp_add_of_commute X X (Commute.refl X)]
  have h2 : NormedSpace.exp (X₁ + X₁) = NormedSpace.exp (X₂ + X₂) := by
    rw [← key u₁ X₁ hu₁ hX₁, ← key u₂ X₂ hu₂ hX₂, h]
  have hX : X₁ = X₂ := by
    have h3 := kak_exp_inj _ _ (by rw [transpose_add, hX₁]) (by rw [transpose_add, hX₂]) h2
    calc X₁ = (2:ℝ)⁻¹ • (X₁ + X₁) := by rw [← two_smul ℝ X₁, smul_smul]; norm_num
      _ = (2:ℝ)⁻¹ • (X₂ + X₂) := by rw [h3]
      _ = X₂ := by rw [← two_smul ℝ X₂, smul_smul]; norm_num
  subst hX
  exact ⟨(Matrix.isUnit_exp X₁).mul_right_cancel h, rfl⟩

#print axioms kak_polar_unique

lemma kak_perm {d : ℕ} (f g : Fin d → ℝ)
    (h : Multiset.map f Finset.univ.val = Multiset.map g Finset.univ.val) :
    ∃ σ : Equiv.Perm (Fin d), g = f ∘ σ := by
  classical
  have hc : ∀ c, Fintype.card {a // g a = c} = Fintype.card {b // f b = c} := by
    intro c
    have := congrArg (Multiset.count c) h
    rw [Multiset.count_map, Multiset.count_map] at this
    rw [Fintype.card_subtype, Fintype.card_subtype]
    simpa [Finset.card, Finset.filter_val, eq_comm] using this.symm
  let e : ∀ c, {a // g a = c} ≃ {b // f b = c} := fun c => Fintype.equivOfCardEq (hc c)
  refine ⟨Equiv.ofFiberEquiv e, ?_⟩
  funext i
  exact (Equiv.ofFiberEquiv_map e i).symm

#print axioms kak_perm

lemma kak_charpoly_sq {d : ℕ} (g k k' : Matrix (Fin d) (Fin d) ℝ) (a : Fin d → ℝ)
    (hk : kᵀ * k = 1) (hk' : k'ᵀ * k' = 1) (hg : g = k * diagonal a * k') :
    (gᵀ * g).charpoly = ∏ i, (Polynomial.X - Polynomial.C (a i * a i)) := by
  have : gᵀ * g = k'ᵀ * (diagonal (fun i => a i * a i) * k') := by
    subst hg
    rw [transpose_mul, transpose_mul, diagonal_transpose, ← diagonal_mul_diagonal]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc kᵀ k, hk, Matrix.one_mul]
  rw [this, charpoly_mul_comm, Matrix.mul_assoc, mul_eq_one_comm.mp hk', Matrix.mul_one,
    charpoly_diagonal]

#print axioms kak_charpoly_sq

lemma kak_qr {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) :
    ∃ Q T : Matrix (Fin d) (Fin d) ℝ, Qᵀ * Q = 1 ∧ T.IsUpperTriangular ∧ g = Q * T := by
  have hdim : Module.finrank ℝ (EuclideanSpace ℝ (Fin d)) = Fintype.card (Fin d) := by simp
  let f : Fin d → EuclideanSpace ℝ (Fin d) := fun j => WithLp.toLp 2 (fun i => g i j)
  let e := InnerProductSpace.gramSchmidtOrthonormalBasis hdim f
  let std := EuclideanSpace.basisFun (Fin d) ℝ
  refine ⟨std.toBasis.toMatrix e, e.toBasis.toMatrix f, ?_,
    InnerProductSpace.gramSchmidtOrthonormalBasis_inv_isUpperTriangular hdim f, ?_⟩
  · have := std.toMatrix_orthonormalBasis_mem_unitary e
    rw [mem_unitaryGroup_iff'] at this
    simpa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] using this
  · have h := Module.Basis.toMatrix_mul_toMatrix std.toBasis e.toBasis f
    rw [OrthonormalBasis.coe_toBasis] at h
    rw [h]
    ext i j
    simp [Module.Basis.toMatrix_apply, f, std]

#print axioms kak_qr

lemma kak_kan_exists {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    ∃ (k : Matrix (Fin d) (Fin d) ℝ) (a : Fin d → ℝ) (n : Matrix (Fin d) (Fin d) ℝ),
      k ∈ specialOrthogonalGroup (Fin d) ℝ ∧ (∀ i, 0 < a i) ∧ ∏ i, a i = 1 ∧
      (∀ i j, j < i → n i j = 0) ∧ (∀ i, n i i = 1) ∧ g = k * diagonal a * n := by
  obtain ⟨Q, T, hQ, hT, hgQT⟩ := kak_qr g
  have hdetT : T.det = ∏ i, T i i := det_of_isUpperTriangular hT
  have hTii : ∀ i, T i i ≠ 0 := by
    intro i hi
    have : g.det = 0 := by
      rw [hgQT, det_mul, hdetT, Finset.prod_eq_zero (f := fun j => T j j) (Finset.mem_univ i) hi, mul_zero]
    rw [hg] at this
    exact one_ne_zero this
  set a : Fin d → ℝ := fun i => |T i i| with ha_def
  set s : Fin d → ℝ := fun i => T i i / |T i i| with hs_def
  set n : Matrix (Fin d) (Fin d) ℝ := diagonal (fun i => (T i i)⁻¹) * T with hn_def
  have ha : ∀ i, 0 < a i := fun i => abs_pos.mpr (hTii i)
  have hss : ∀ i, s i * s i = 1 := by
    intro i
    simp only [hs_def]
    rw [div_mul_div_comm, abs_mul_abs_self, div_self (mul_ne_zero (hTii i) (hTii i))]
  have hsa : ∀ i, s i * a i * (T i i)⁻¹ = 1 := by
    intro i
    simp only [hs_def, ha_def]
    have := abs_pos.mpr (hTii i)
    rw [div_mul_cancel₀ _ (ne_of_gt this), mul_inv_cancel₀ (hTii i)]
  have hn0 : ∀ i j, j < i → n i j = 0 := by
    intro i j hij
    simp only [hn_def, diagonal_mul]
    rw [hT hij, mul_zero]
  have hn1 : ∀ i, n i i = 1 := by
    intro i
    simp only [hn_def, diagonal_mul]
    exact inv_mul_cancel₀ (hTii i)
  have hnU : n.IsUpperTriangular := fun i j hij => hn0 i j hij
  have hdetn : n.det = 1 := by
    rw [det_of_isUpperTriangular hnU]
    simp [hn1]
  set k := Q * diagonal s with hk_def
  have hk : kᵀ * k = 1 := by
    rw [hk_def, transpose_mul, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc Qᵀ, hQ,
      Matrix.one_mul, diagonal_mul_diagonal, ← diagonal_one]
    congr 1
    ext i
    exact hss i
  have hgk : g = k * diagonal a * n := by
    have hD : diagonal s * diagonal a * diagonal (fun i => (T i i)⁻¹) = 1 := by
      rw [diagonal_mul_diagonal, diagonal_mul_diagonal, ← diagonal_one]
      congr 1
      ext i
      exact hsa i
    calc g = Q * (diagonal s * diagonal a * diagonal (fun i => (T i i)⁻¹)) * T := by
          rw [hD, Matrix.mul_one, hgQT]
      _ = k * diagonal a * n := by simp only [hk_def, hn_def, Matrix.mul_assoc]
  have hdk : k.det * k.det = 1 := by
    have := congrArg det hk
    rwa [det_mul, det_transpose, det_one] at this
  have hpa : 0 < ∏ i, a i := Finset.prod_pos (fun i _ => ha i)
  have hdg : k.det * ∏ i, a i = 1 := by
    have := congrArg det hgk
    rwa [hg, det_mul, det_mul, hdetn, mul_one, det_diagonal, eq_comm] at this
  have hk1 : k.det = 1 := by
    rcases mul_self_eq_one_iff.mp hdk with h | h
    · exact h
    · rw [h] at hdg; linarith
  rw [hk1, one_mul] at hdg
  exact ⟨k, a, n, (kak_memSO k).mpr ⟨hk, hk1⟩, ha, hdg, hn0, hn1, hgk⟩

#print axioms kak_kan_exists

lemma kak_kan_unique {d : ℕ} (k₁ k₂ n₁ n₂ : Matrix (Fin d) (Fin d) ℝ) (a₁ a₂ : Fin d → ℝ)
    (hk₁ : k₁ᵀ * k₁ = 1) (hk₂ : k₂ᵀ * k₂ = 1) (ha₁ : ∀ i, 0 < a₁ i) (ha₂ : ∀ i, 0 < a₂ i)
    (hn₁ : ∀ i j, j < i → n₁ i j = 0) (hn₂ : ∀ i j, j < i → n₂ i j = 0)
    (hn₁' : ∀ i, n₁ i i = 1) (hn₂' : ∀ i, n₂ i i = 1)
    (h : k₁ * diagonal a₁ * n₁ = k₂ * diagonal a₂ * n₂) : k₁ = k₂ ∧ a₁ = a₂ ∧ n₁ = n₂ := by
  set T₁ := diagonal a₁ * n₁ with hT₁
  set T₂ := diagonal a₂ * n₂ with hT₂
  have hkT : k₁ * T₁ = k₂ * T₂ := by simpa only [hT₁, hT₂, Matrix.mul_assoc] using h
  have hTu₁ : T₁.IsUpperTriangular := fun i j hij => by
    simp [hT₁, diagonal_mul, hn₁ i j hij]
  have hTu₂ : T₂.IsUpperTriangular := fun i j hij => by
    simp [hT₂, diagonal_mul, hn₂ i j hij]
  have hTd₁ : ∀ i, T₁ i i = a₁ i := fun i => by simp [hT₁, diagonal_mul, hn₁']
  have hTd₂ : ∀ i, T₂ i i = a₂ i := fun i => by simp [hT₂, diagonal_mul, hn₂']
  have hdet₁ : IsUnit T₁.det := by
    rw [det_of_isUpperTriangular hTu₁]
    simp only [hTd₁]
    exact (Finset.prod_pos (fun i _ => ha₁ i)).ne'.isUnit
  have : Invertible T₁ := T₁.invertibleOfIsUnitDet hdet₁
  set W := k₂ᵀ * k₁ with hW
  have hWT : W * T₁ = T₂ := by
    rw [hW, Matrix.mul_assoc, hkT, ← Matrix.mul_assoc, hk₂, Matrix.one_mul]
  have hWo : Wᵀ * W = 1 := by
    rw [hW, transpose_mul, transpose_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc k₂,
      mul_eq_one_comm.mp hk₂, Matrix.one_mul, hk₁]
  have hWeq : W = T₂ * T₁⁻¹ := by
    rw [← hWT, Matrix.mul_assoc, Matrix.mul_inv_of_invertible, Matrix.mul_one]
  have hWu : W.IsUpperTriangular := by
    rw [hWeq]
    exact hTu₂.mul (blockTriangular_inv_of_blockTriangular hTu₁)
  have hWdet : IsUnit W.det := by
    have := congrArg det hWo
    rw [det_mul, det_transpose, det_one] at this
    exact (left_ne_zero_of_mul_eq_one this).isUnit
  have : Invertible W := W.invertibleOfIsUnitDet hWdet
  have hWinv : W⁻¹ = Wᵀ := inv_eq_left_inv hWo
  have hWtu : Wᵀ.IsUpperTriangular := by
    rw [← hWinv]
    exact blockTriangular_inv_of_blockTriangular hWu
  have hoff : ∀ i j, i ≠ j → W i j = 0 := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · have := hWtu (i := j) (j := i) h
      simpa using this
    · exact hWu h
  have hdiag : ∀ i, W i i * a₁ i = a₂ i := by
    intro i
    have := congrFun (congrFun hWT i) i
    rw [Matrix.mul_apply, Finset.sum_eq_single i, hTd₁, hTd₂] at this
    · exact this
    · intro b _ hb
      rw [hoff i b (Ne.symm hb), zero_mul]
    · simp
  have hWsq : ∀ i, W i i * W i i = 1 := by
    intro i
    have := congrFun (congrFun hWo i) i
    rw [Matrix.mul_apply, Finset.sum_eq_single i] at this
    · simpa using this
    · intro b _ hb
      rw [transpose_apply, hoff b i hb, zero_mul]
    · simp
  have hW1 : W = 1 := by
    ext i j
    by_cases hij : i = j
    · subst hij
      rw [one_apply_eq]
      have h1 := hdiag i
      have h2 := ha₁ i
      have h3 := ha₂ i
      have h4 := hWsq i
      have hp : 0 < W i i := by
        by_contra hc
        rw [not_lt] at hc
        nlinarith
      nlinarith
    · rw [hoff i j hij, one_apply_ne hij]
  rw [hW1, Matrix.one_mul] at hWT
  have ha : a₁ = a₂ := funext fun i => by rw [← hTd₁, ← hTd₂, hWT]
  refine ⟨?_, ha, ?_⟩
  · have h' : k₁ * T₁ = k₂ * T₁ := by rw [hkT, hWT]
    calc k₁ = k₁ * T₁ * T₁⁻¹ := by rw [Matrix.mul_assoc, Matrix.mul_inv_of_invertible, Matrix.mul_one]
      _ = k₂ * T₁ * T₁⁻¹ := by rw [h']
      _ = k₂ := by rw [Matrix.mul_assoc, Matrix.mul_inv_of_invertible, Matrix.mul_one]
  · ext i j
    have := congrFun (congrFun hWT i) j
    simp only [hT₁, hT₂, diagonal_mul, ha] at this
    exact mul_left_cancel₀ (ha₂ i).ne' this

#print axioms kak_kan_unique

/-- Iwasawa decomposition G = KAN for SL(d, ℝ): every real d by d matrix `g` of determinant 1
is, in exactly one way, `g = k * a * n` with `k` a rotation (in SO(d)), `a` a diagonal matrix
with positive entries whose product is 1, and `n` upper triangular with every diagonal entry 1. -/
theorem iwasawa_kan_decomposition {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    ∃! kan : Matrix (Fin d) (Fin d) ℝ × (Fin d → ℝ) × Matrix (Fin d) (Fin d) ℝ,
      kan.1 ∈ specialOrthogonalGroup (Fin d) ℝ ∧
      (∀ i, 0 < kan.2.1 i) ∧ ∏ i, kan.2.1 i = 1 ∧
      (∀ i j, j < i → kan.2.2 i j = 0) ∧ (∀ i, kan.2.2 i i = 1) ∧
      g = kan.1 * diagonal kan.2.1 * kan.2.2 := by
  obtain ⟨k, a, n, hk, ha, hpa, hn0, hn1, hg'⟩ := kak_kan_exists g hg
  refine ⟨(k, a, n), ⟨hk, ha, hpa, hn0, hn1, hg'⟩, ?_⟩
  rintro ⟨k₂, a₂, n₂⟩ ⟨hk₂, ha₂, -, hn₂0, hn₂1, hg₂⟩
  obtain ⟨h1, h2, h3⟩ := kak_kan_unique k₂ k n₂ n a₂ a ((kak_memSO _).mp hk₂).1
    ((kak_memSO _).mp hk).1 ha₂ ha hn₂0 hn0 hn₂1 hn1 (hg₂.symm.trans hg')
  subst h1 h2 h3
  rfl

/-- Polar form G = K exp 𝔭 for SL(d, ℝ): every real d by d matrix `g` of determinant 1 is,
in exactly one way, `g = u * exp X` with `u` a rotation (in SO(d)) and `X` a symmetric matrix
of trace 0. -/
theorem polar_decomposition_k_exp_p {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    ∃! uX : Matrix (Fin d) (Fin d) ℝ × Matrix (Fin d) (Fin d) ℝ,
      uX.1 ∈ specialOrthogonalGroup (Fin d) ℝ ∧ uX.2ᵀ = uX.2 ∧ uX.2.trace = 0 ∧
      g = uX.1 * NormedSpace.exp uX.2 := by
  obtain ⟨k, k', a, hk, hk', ha, hpa, hg'⟩ := kak_exists g hg
  have hk'S := (kak_memSO k').mp hk'
  have hk'2 : k' * k'ᵀ = 1 := mul_eq_one_comm.mp hk'S.1
  set X := k'ᵀ * diagonal (fun i => Real.log (a i)) * k' with hX
  have hXs : Xᵀ = X := by
    rw [hX, transpose_mul, transpose_mul, transpose_transpose, diagonal_transpose,
      Matrix.mul_assoc]
  have hexp : NormedSpace.exp X = k'ᵀ * diagonal a * k' := by
    have := kak_exp_conj k'ᵀ (fun i => Real.log (a i))
      (by rw [transpose_transpose]; exact hk'2) (by rw [transpose_transpose]; exact hk'S.1)
    rw [transpose_transpose] at this
    rw [hX, this]
    congr 3
    funext i
    exact Real.exp_log (ha i)
  have hu : k * k' ∈ specialOrthogonalGroup (Fin d) ℝ := mul_mem hk hk'
  have hgX : g = (k * k') * NormedSpace.exp X := by
    rw [hexp, hg']
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc k' k'ᵀ, hk'2, Matrix.one_mul]
  refine ⟨(k * k', X), ⟨hu, hXs, ?_, hgX⟩, ?_⟩
  · rw [hX, Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, hk'2, Matrix.mul_one,
      trace_diagonal, ← Real.log_prod (fun i _ => (ha i).ne'), hpa, Real.log_one]
  · rintro ⟨u, Y⟩ ⟨hu', hYs, -, hgY⟩
    obtain ⟨h1, h2⟩ := kak_polar_unique u (k * k') Y X ((kak_memSO u).mp hu').1
      ((kak_memSO _).mp hu).1 hYs hXs (hgY.symm.trans hgX)
    subst h1 h2
    rfl

/-- Cartan decomposition G = KAK for SL(d, ℝ): every real d by d matrix `g` of determinant 1
is `g = k * a * k'` with `k` and `k'` rotations (in SO(d)) and `a` a diagonal matrix with
positive entries whose product is 1; the rotations need not be unique, but the diagonal is
unique up to reordering its entries (the Weyl group). -/
theorem cartan_kak_decomposition {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    (∃ (k k' : Matrix (Fin d) (Fin d) ℝ) (a : Fin d → ℝ),
      k ∈ specialOrthogonalGroup (Fin d) ℝ ∧ k' ∈ specialOrthogonalGroup (Fin d) ℝ ∧
      (∀ i, 0 < a i) ∧ ∏ i, a i = 1 ∧ g = k * diagonal a * k') ∧
    ∀ (k₁ k₁' k₂ k₂' : Matrix (Fin d) (Fin d) ℝ) (a₁ a₂ : Fin d → ℝ),
      k₁ ∈ specialOrthogonalGroup (Fin d) ℝ → k₁' ∈ specialOrthogonalGroup (Fin d) ℝ →
      k₂ ∈ specialOrthogonalGroup (Fin d) ℝ → k₂' ∈ specialOrthogonalGroup (Fin d) ℝ →
      (∀ i, 0 < a₁ i) → (∀ i, 0 < a₂ i) →
      g = k₁ * diagonal a₁ * k₁' → g = k₂ * diagonal a₂ * k₂' →
      ∃ σ : Equiv.Perm (Fin d), a₂ = a₁ ∘ σ := by
  refine ⟨kak_exists g hg, ?_⟩
  intro k₁ k₁' k₂ k₂' a₁ a₂ hk₁ hk₁' hk₂ hk₂' ha₁ ha₂ hg₁ hg₂
  have e := (kak_charpoly_sq g k₁ k₁' a₁ ((kak_memSO _).mp hk₁).1 ((kak_memSO _).mp hk₁').1
    hg₁).symm.trans (kak_charpoly_sq g k₂ k₂' a₂ ((kak_memSO _).mp hk₂).1
    ((kak_memSO _).mp hk₂').1 hg₂)
  have hm : Multiset.map (fun i => a₁ i * a₁ i) Finset.univ.val =
      Multiset.map (fun i => a₂ i * a₂ i) Finset.univ.val := by
    have r : ∀ f : Fin d → ℝ, (∏ i, (Polynomial.X - Polynomial.C (f i))).roots =
        Multiset.map f Finset.univ.val := by
      intro f
      rw [← Polynomial.roots_multiset_prod_X_sub_C (Multiset.map f Finset.univ.val),
        Multiset.map_map, Finset.prod_eq_multiset_prod]
      rfl
    have := congrArg Polynomial.roots e
    rwa [r, r] at this
  have hm' : Multiset.map a₁ Finset.univ.val = Multiset.map a₂ Finset.univ.val := by
    have := congrArg (Multiset.map Real.sqrt) hm
    rw [Multiset.map_map, Multiset.map_map] at this
    have e1 : (Real.sqrt ∘ fun i => a₁ i * a₁ i) = a₁ :=
      funext fun i => Real.sqrt_mul_self (ha₁ i).le
    have e2 : (Real.sqrt ∘ fun i => a₂ i * a₂ i) = a₂ :=
      funext fun i => Real.sqrt_mul_self (ha₂ i).le
    rwa [e1, e2] at this
  exact kak_perm a₁ a₂ hm'

/-! The card's whole-number worked examples, checked exactly. -/

-- The rubber move g has determinant 1.
example : (!![1, 2, 0; 0, 1, 0; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 1 := by
  simp [Matrix.det_fin_three]

-- g^T g, the table of dot products of the columns, is [[2, 2, 1], [2, 5, 0], [1, 0, 1]].
example : (!![1, 2, 0; 0, 1, 0; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ)ᵀ *
    !![1, 2, 0; 0, 1, 0; 1, 0, 1] = !![2, 2, 1; 2, 5, 0; 1, 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num

-- The road with no square roots: g^T g = n^T a^2 n with a^2 = diag(2, 3, 1/6) and n having
-- 1, 1/2, -1/3 above the diagonal; the squared lengths multiply to 1.
example : (!![1, 1, 1/2; 0, 1, -1/3; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ)ᵀ *
    diagonal ![2, 3, 1/6] * !![1, 1, 1/2; 0, 1, -1/3; 0, 0, 1] =
    !![2, 2, 1; 2, 5, 0; 1, 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num

example : (2 : ℚ) * 3 * (1 / 6) = 1 := by norm_num

-- The characteristic polynomial λ^3 - 8 λ^2 + 12 λ - 1 of g^T g: trace 8, corner minors 12, det 1.
example : (!![2, 2, 1; 2, 5, 0; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).trace = 8 := by
  simp [Matrix.trace, Fin.sum_univ_three]; norm_num

example : ((2 : ℚ) * 5 - 2 * 2) + (2 * 1 - 1 * 1) + (5 * 1 - 0 * 0) = 12 := by norm_num

example : (!![2, 2, 1; 2, 5, 0; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 1 := by
  simp [Matrix.det_fin_three]; norm_num

-- The test velocity Y = g - I is nilpotent: Y^3 = 0.
example : (!![0, 2, 0; 0, 0, 0; 1, 0, 0] : Matrix (Fin 3) (Fin 3) ℚ) ^ 3 = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_three]

-- The Killing form B(X, X) = 6 tr(X X) is -15 on Y's skew part and +15 on its symmetric part.
example : 6 * ((!![0, 1, -1/2; -1, 0, 0; 1/2, 0, 0] : Matrix (Fin 3) (Fin 3) ℚ) *
    !![0, 1, -1/2; -1, 0, 0; 1/2, 0, 0]).trace = -15 := by
  simp [Matrix.trace, Fin.sum_univ_three]; norm_num

example : 6 * ((!![0, 1, 1/2; 1, 0, 0; 1/2, 0, 0] : Matrix (Fin 3) (Fin 3) ℚ) *
    !![0, 1, 1/2; 1, 0, 0; 1/2, 0, 0]).trace = 15 := by
  simp [Matrix.trace, Fin.sum_univ_three]; norm_num

-- What breaks: first column negated gives det -1; third column = first + second gives det 0.
example : (!![-1, 2, 0; 0, 1, 0; -1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = -1 := by
  simp [Matrix.det_fin_three]

example : (!![1, 2, 3; 0, 1, 1; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 0 := by
  simp [Matrix.det_fin_three]; norm_num

-- The house matrix h = [[2, 1], [1, 1]] lies in SL(2, ℝ) and has trace 3.
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℚ).det = 1 := by
  simp [Matrix.det_fin_two]; norm_num

example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℚ).trace = 3 := by
  simp [Matrix.trace, Fin.sum_univ_two]; norm_num

-- h moves i to 3/2 + i/2; then cosh δ = 1 + |z - i|^2 / (2 Im z Im i) = 7/2,
-- which is cosh(2 arccosh(3/2)) = 2 (3/2)^2 - 1.
example : ((2 : ℂ) * Complex.I + 1) / (1 * Complex.I + 1) = 3 / 2 + 1 / 2 * Complex.I := by
  have h : (1 * Complex.I + 1) ≠ 0 := by
    intro h; have := congrArg Complex.re h; simp at this
  rw [div_eq_iff h]; ring_nf; rw [Complex.I_sq]; ring

example : 1 + ((3 / 2 : ℚ) ^ 2 + (1 / 2 - 1) ^ 2) / (2 * (1 / 2) * 1) = 7 / 2 := by norm_num

example : 2 * (3 / 2 : ℚ) ^ 2 - 1 = 7 / 2 := by norm_num

#print axioms iwasawa_kan_decomposition
#print axioms polar_decomposition_k_exp_p
#print axioms cartan_kak_decomposition
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'kak_memSO' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_orth_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_exp_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_conj_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_exp_eigen' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_exp_inj' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_SO_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_polar_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_perm' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_charpoly_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_qr' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_kan_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'kak_kan_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'iwasawa_kan_decomposition' depends on axioms: [propext, Classical.choice, Quot.sound]
'polar_decomposition_k_exp_p' depends on axioms: [propext, Classical.choice, Quot.sound]
'cartan_kak_decomposition' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Reorder the columns.** In the Python, replace `g = [[1.0, 2.0, 0.0], [0.0, 1.0, 0.0], [1.0, 0.0, 1.0]]` with `g = [[2.0, -1.0, 0.0], [1.0, 0.0, 0.0], [0.0, -1.0, 1.0]]`: the same columns, swapped, with one sign flipped so det stays 1. Guess first: which diagonal changes, Iwasawa's or Cartan's? Answer: only Iwasawa's, to (2.236068, 1.095445, 0.408248). The singular values stay 2.457837, 1.367676, 0.297484, and every check still passes.
> - **A harder shear.** Change the `2.0` in the first row of `g` to `5.0`. Guess first: does the largest stretch grow past 5? Answer: yes, to 5.196295, with the smallest down to 0.136771. Exactly, $`a^2`$ becomes 2, 27/2 and 1/27.
> - **The wrong involution.** In `th, Z = (lambda x: lin(tp(x), x, -1, 0))`, change `-1` to `1`. Guess first: does plain transpose keep brackets? Answer: no. The bracket line prints 8.000000, and the assert stops the run.

---

## The usual mistake

> [!warning]
> **Taking the two diagonals for the same thing.** Both decompositions end in a positive diagonal of determinant 1, and both are called "the A part". They are different numbers. For the rubber move, Iwasawa's is (1.414214, 1.732051, 0.408248) and Cartan's is (2.457837, 1.367676, 0.297484). Iwasawa's depends on the order of the columns, because Gram-Schmidt does; Cartan's is the true largest and smallest stretch, and no reordering changes it.
>
> - **Plain transpose as the involution.** $`X \mapsto X^T`$ reverses brackets, off by 8.000000 on the test pair. The minus sign in $`-X^T`$ is what makes it an automorphism.
> - **Taking SVD factors as rotations.** A library may return $`v`$ with det −1. Flip one column of each factor to get both into SO(d).
> - **Expecting KAK to be unique.** The diagonal is fixed only up to the 6 reorderings of the Weyl group, and for $`g = I`$ the rotations can be anything with $`k' = k^{-1}`$.

---

## Where you meet it in real life

- **Rubber and soft tissue.** Continuum mechanics writes a deformation as rotation × stretch, the polar form of Step 3. The principal stretches are the KAK diagonal; for an incompressible material they multiply to 1, as 2.457837 × 1.367676 × 0.297484 does.
- **Quantum optics.** A linear optical circuit with squeezing is a symplectic matrix. Its KAK split, the Bloch-Messiah decomposition, is an interferometer, then single-mode squeezers, then another interferometer.
- **Quantum computing.** The KAK split of SU(4) writes any two-qubit gate as one-qubit gates around an interaction fixed by three numbers. Compilers use it to count the entangling gates a circuit needs.
- **Number theory.** On the upper half-plane, $`x + iy`$ are Iwasawa coordinates: slide by $`x`$, scale by $`y`$. Modular forms are expanded in them.

> **Say it back**
> Every matrix of determinant 1 splits as a rotation times a positive diagonal times a unipotent triangle, uniquely, by Gram-Schmidt on its columns. It also splits as a rotation times a positive diagonal times a rotation, where the diagonal is the singular values, unique up to order. Both splits come from the Cartan involution, minus the transpose on velocities, which separates turning (skew, Killing form negative) from stretching (symmetric, Killing form positive). Through the polar form, every matrix is a rotation times the exponential of a symmetric traceless matrix. The same three splits hold in every real semisimple Lie group, with the Cartan involution, restricted roots and the Weyl group doing the work.

---

## What this builds on

- [SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md): the house matrix acting on the upper half-plane, and its stretch 2 arccosh(3/2), which KAK reads as 2 ln σ₁.
- [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md): B = 6 tr(XY) on sl(3), and semisimple as "no blind direction".
- [Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md): velocities at the identity, the exponential map and the bracket.
- [The singular value decomposition](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/06-singular-value-decomposition.md): the algorithm behind KAK, and singular values as extreme stretches.
- [Normal matrices and the polar form](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/11-normal-matrices-and-polar-decomposition.md): every matrix as a turn times a positive stretch.
- [QR](../../16-Numerical%20analysis/03-Numerical%20Linear%20Algebra/05-qr-householder-and-gram-schmidt.md): Gram-Schmidt and Householder, the algorithms behind KAN.

## Where this goes next

- [Riemannian symmetric spaces](07-riemannian-symmetric-spaces.md): $`G/K`$, here the positive symmetric matrices of determinant 1, as a curved space; the polar form says it is $`\exp\mathfrak{p}`$, and Iwasawa says it is $`AN`$.
- [Induced representations](10-induced-representations-and-the-mackey-machine.md): representations built from a subgroup such as $`AN`$, which Iwasawa makes available.
- [Unitary representations of SL(2, R)](12-unitary-representations-of-sl2r.md): the principal series, written in KAN coordinates.
- [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md): KAK reduces decay of matrix coefficients to the diagonal part going to infinity.

This card splits each matrix once, but leaves open what the splits do to measure: how Haar measure looks in KAN and KAK coordinates, and why integrals over $`G`$ reduce to integrals over $`A`$.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Knapp, Anthony W. *Lie Groups Beyond an Introduction*. Project Euclid edition, 2023; 2nd ed. first published as Progress in Mathematics 140, Birkhäuser, 2002. [Chapter VI, Structure Theory of Semisimple Groups](https://doi.org/10.3792/euclid/9798989504206-7). Cartan involutions, the global Cartan decomposition, restricted roots and the Iwasawa decomposition for real semisimple groups; KAK follows in chapter VII.
- Helgason, Sigurdur. *Differential Geometry, Lie Groups, and Symmetric Spaces*. Graduate Studies in Mathematics 34, American Mathematical Society, 2001 (reprint of the 1978 edition). [Chapter VI, Symmetric Spaces of the Noncompact Type](https://doi.org/10.1090/gsm/034/06). The decompositions G = K exp 𝔭 and G = KAN, proved from the geometry of G/K.
- Iwasawa, Kenkichi. "On Some Types of Topological Groups". *Annals of Mathematics* 50 (1949), 507. [DOI](https://doi.org/10.2307/1969548). The original KAN decomposition of a connected semisimple Lie group.
- Higham, Nicholas J. "Computing the Polar Decomposition—with Applications". *SIAM Journal on Scientific and Statistical Computing* 7 (1986), 1160–1174. [DOI](https://doi.org/10.1137/0907079). The polar form as a computation, by a Newton iteration for the rotation factor, with applications.
