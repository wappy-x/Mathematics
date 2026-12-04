# Symmetric cones: in a Euclidean Jordan algebra the squares form a self-dual cone, and the second-order cone and the positive semidefinite cone are two cases of one theory

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Symmetric cones

---

## General Overview

A risk model for two assets, a stock and a bond, holds a 2-by-2 covariance table built from monthly returns in percent. The stock's variance is 4, the bond's is 2, and their covariance is 2. Row by row the table is `[[4, 2], [2, 2]]`. Before a portfolio optimiser uses it, it must pass one test: no mix of the two assets may have a negative variance. That test is the rule of [Semidefinite programs](../../15-Optimization/06-Conic%2C%20Quadratic%20and%20Stochastic%20Programs/05-semidefinite-programs-and-relaxations.md).

Rewrite the table as three numbers: the mean variance 3, half the gap between the variances 1, and the covariance 2. The table passes the test exactly when the point (1, 2) lies within distance 3 of the origin, because 1² + 2² = 5 is at most 3² = 9. That is membership of the ice cream cone of [Second-order cone programs](../../15-Optimization/06-Conic%2C%20Quadratic%20and%20Stochastic%20Programs/04-second-order-cone-programs.md). Two cones that look unrelated have given one answer.

The reason is an algebra. Both cones are the squares of a **Euclidean Jordan algebra**: a space with a symmetric product (a product that ignores the order of its two factors) and a compatible way to measure angles. In that algebra every element has eigenvalues (its stretch factors), a determinant and an inverse, all read off one decomposition. For the element (3, (1, 2)) the eigenvalues are 3 + √5 = 5.236068 and 3 − √5 = 0.763932. Both are positive, so the table is a valid covariance matrix. These are also the variances of the riskiest and the calmest mix with weights whose squares add to 1.

**In a Euclidean Jordan algebra every element splits into eigenvalues along a Jordan frame; the elements with no negative eigenvalue are exactly the squares, they form a cone that is its own dual and looks the same from every inside point, and the Koecher–Vinberg theorem says every cone with those two properties arises this way, so the second-order cone and the positive semidefinite cone are two cases of one theory.**

**What kind of fact this is:** definitions (the algebra, its frame, its cone of squares), with theorems proved on this card in Why it works for the spin factor: the decomposition, self-duality and homogeneity. The general self-duality proof uses one fact stated with its source. The Koecher–Vinberg theorem and the list of all symmetric cones are stated with sources, not proved.

### The picture: a slice of the cone

<p align="center"><img src="../figures/euclidean-jordan-algebras-and-symmetric-cones.svg" alt="Two circles centred at the origin of the (a, b) plane: a solid one of radius 3 and a dashed one of radius 1; the point (1, 2) sits inside the solid circle and outside the dashed one; a line through the centre and the point meets the solid circle 0.764 beyond the point and 5.236 behind it" width="420"></p>

The cone is three-dimensional, so the figure cuts it at fixed heights. At height x0 = 3 the slice is the solid circle of radius 3; at x0 = 1 it is the dashed circle of radius 1. The table's point (1, 2) is inside the solid circle. Along the line through the centre, it sits 0.764 from the near rim and 5.236 from the far rim. Those two distances are its eigenvalues. Put the same (1, 2) at height 1 and it falls outside the dashed circle: that element has a negative eigenvalue and is not a square.

---

## The formula

A **Jordan algebra** is a space with a product ∘ that is commutative ($`x \circ y = y \circ x`$) and obeys the Jordan identity $`(x \circ y) \circ (x \circ x) = x \circ (y \circ (x \circ x))`$; the card [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md) builds it from symmetric matrices with $`x \circ y = (xy + yx)/2`$. It is **Euclidean** when it has an identity $`e`$ and an inner product (a rule for lengths and angles) with $`\langle x \circ y, z\rangle = \langle y, x \circ z\rangle`$.

The smallest example used here is the **spin factor** $`\mathbb R \oplus \mathbb R^2`$. An element is $`x = (x_0, \bar x)`$: a number $`x_0`$ and a flat vector $`\bar x = (a, b)`$. The [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md) card writes the same element (a, v), with a the number. Here a is the vector's first coordinate, and the bar marks the vector part, not an octonion conjugate. Its product is

```math
x \circ y = \big(x_0 y_0 + \bar x \cdot \bar y,\;\; x_0\, \bar y + y_0\, \bar x\big), \qquad e = (1, (0, 0)).
```

**Read it aloud:** the new number is the product of the numbers plus the dot product of the vectors; the new vector is each number times the other element's vector.

Every element splits along a **Jordan frame**: elements $`c_1, \dots, c_r`$ that square to themselves, multiply to zero in pairs and add up to $`e`$. The count $`r`$ is the algebra's **rank**; the spin factor has rank 2.

```math
x = \lambda_1 c_1 + \lambda_2 c_2,\qquad \lambda_{1,2} = x_0 \pm \lvert \bar x\rvert,\qquad c_{1,2} = \tfrac12\big(1, \pm \bar x / \lvert \bar x\rvert\big)
```

**Read it aloud:** the eigenvalues are the number plus or minus the length of the vector, and the frame points along the vector and against it.

Everything else is read off the eigenvalues, in any Euclidean Jordan algebra:

```math
\mathrm{tr}\, x = \textstyle\sum_j \lambda_j,\quad \det x = \textstyle\prod_j \lambda_j,\quad x^{-1} = \textstyle\sum_j \lambda_j^{-1} c_j,\quad K = \{x \circ x\} = \{x : \text{every } \lambda_j \ge 0\} = K^{*}
```

**Read it aloud:** trace is the sum of the eigenvalues, determinant the product, the inverse inverts each one, and the cone of squares holds the elements with no negative eigenvalue and equals its own dual.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`x = (x_0, \bar x)`$, $`\bar x = (a, b)`$ | an element: a number and a flat vector, with coordinates a and b | (3, (1, 2)) | a larger $`x_0`$ lifts both eigenvalues |
| $`y`$, $`z`$, $`k`$, $`s`$, $`w`$; $`J`$ | other elements; $`k`$ runs over the cone's rim at height 1; $`s`$ is a conic program's dual point; $`w`$ is the element in $`P(w)`$; $`J`$ is one non-symmetric matrix, not wing 06's Jacobian | $`y`$ = (2, (1, 0)); $`w = x^{1/2}`$; $`J`$ = `[[0, 1], [-1, 0]]` | — |
| $`x \circ y`$ | the Jordan product | as a matrix, `[[12, 4], [4, 2]]` | — |
| $`e`$ | the identity element | (1, (0, 0)), the identity matrix | — |
| $`c_1, c_2`$, $`r`$, $`u`$; $`n`$ | the Jordan frame; the rank, how many frame elements; $`u`$ the unit vector along $`\bar x`$; $`n`$ the matrix size or vector length in Step 6's table | $`c_1`$ = (0.5, (0.223607, 0.447214)); $`r`$ = 2; $`n`$ = 2 | — |
| $`\lambda_1, \lambda_2`$; $`\mu_j`$, $`d_j`$ | eigenvalues; another element's eigenvalues and frame | 5.236068 and 0.763932 | a longer $`\bar x`$ spreads them apart |
| $`\mathrm{tr}\, x`$, $`\det x`$ | trace and determinant | 6 and 4 | det reaches 0 on the cone's rim |
| $`x^{-1}`$, $`x^{1/2}`$ | inverse and square root | (0.75, (−0.25, −0.5)); (1.581139, (0.316228, 0.632456)) | — |
| $`\langle x, y\rangle`$ | the trace inner product, $`\mathrm{tr}(x \circ y) = 2(x_0 y_0 + \bar x \cdot \bar y)`$ | $`\langle k, x\rangle`$ at least 1.5279 on the rim | — |
| $`K`$, $`K^{*}`$, $`\Omega`$ | the cone of squares; any cone in Step 6; its dual, every $`y`$ with $`\langle y, k\rangle \ge 0`$ for all $`k`$ in $`K`$ | here the Lorentz cone $`x_0 \ge \lvert\bar x\rvert`$ | — |
| $`L(y)`$, $`P(w)`$ | multiplication by $`y`$; the quadratic map $`P(w) = 2L(w)^2 - L(w \circ w)`$ | $`P(x^{1/2})`$ sends $`e`$ to $`x`$ | — |
| $`\varphi(x)`$; $`X`$, $`Y`$, $`A`$; $`I`$, $`S`$, $`T`$ | the matrix $`[[x_0 + a, b], [b, x_0 - a]]`$ of an element; the matrices of $`x`$, $`y`$ and $`w`$; three basis matrices in Step 1's proof | $`X`$ = `[[4, 2], [2, 2]]` | — |

### When it holds

- **The algebra is Euclidean.** All 2-by-2 matrices with the product $`(xy + yx)/2`$ form a Jordan algebra, but $`J`$ = `[[0, 1], [-1, 0]]` (a name for this matrix only, not wing 06's Jacobian) has $`J \circ J = -e`$. Then $`e`$ and $`-e`$ are both squares, and the squares no longer form a cone with a tip.
- **The dimension is finite.** The Koecher–Vinberg theorem and the list of five families are finite-dimensional results. Infinite-dimensional analogues exist, with different statements.
- **Self-duality depends on the inner product.** The narrow cone $`x_0 \ge 2\lvert\bar x\rvert`$ has the same shape up to a stretch, but under the trace inner product its dual is wider than itself (What breaks).
- **The frame is unique only when the eigenvalues differ.** At $`\bar x = 0`$, $`x = x_0 e`$ and every frame works; the formula for $`c_{1,2}`$ divides by $`\lvert\bar x\rvert`$ and fails there.
- **Homogeneity is for inside points.** A point on the rim has determinant 0, and every cone map multiplies determinants by a positive factor, so no such map sends it inside.

---

## Why it works

### Step 0: one element at a time, the algebra behaves like diagonal matrices

The Jordan product is not associative: $`(x \circ y) \circ z`$ and $`x \circ (y \circ z)`$ can differ. But the powers of a single element multiply as ordinary powers do. So each element sits in a small associative, commutative piece of the algebra. There it acts like a diagonal matrix, and a diagonal matrix is described completely by its diagonal entries, its eigenvalues.

Everything on this card follows from that. Eigenvalues give the determinant, the inverse and the square root. Positivity of the eigenvalues gives the cone.

### Step 1: diagonalise (3, (1, 2)) by a Jordan frame

Let $`u = \bar x / \lvert\bar x\rvert = (1, 2)/\sqrt 5`$, the unit vector along $`\bar x`$. Set $`c_1 = \tfrac12(1, u)`$ and $`c_2 = \tfrac12(1, -u)`$. The product rule gives $`c_1 \circ c_1 = (\tfrac14 + \tfrac14, \tfrac12 u) = c_1`$, likewise for $`c_2`$, and $`c_1 \circ c_2 = (\tfrac14 - \tfrac14, \tfrac14 u - \tfrac14 u) = 0`$. Their sum is $`e`$.

Then $`\lambda_1 c_1 + \lambda_2 c_2 = \big(\tfrac12(\lambda_1 + \lambda_2), \tfrac12(\lambda_1 - \lambda_2)\, u\big)`$. Matching this with $`(3, \sqrt 5\, u)`$ forces $`\lambda_1 + \lambda_2 = 6`$ and $`\lambda_1 - \lambda_2 = 2\sqrt 5`$. So $`\lambda_{1,2} = 3 \pm \sqrt 5`$.

The matrix road agrees. The map $`\varphi`$ sends $`(x_0, (a, b))`$ to $`[[x_0 + a, b], [b, x_0 - a]]`$ and turns $`\circ`$ into $`(XY + YX)/2`$. It sends $`x`$ to $`X`$ = `[[4, 2], [2, 2]]`. A Jacobi rotation (one turn of the axes that clears the off-diagonal entry) gives eigenvalues 5.236068 and 0.763932. The frame element $`c_1`$ becomes `[[0.723607, 0.447214], [0.447214, 0.276393]]`, the projection onto the riskiest mix: frame elements are the algebra's version of projections onto eigenvector lines ([The spectral theorem](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/04-spectral-theorem.md)).

<details>
<summary>Detailed proof: the spin factor is the algebra of 2-by-2 symmetric matrices</summary>

Write $`\varphi(x) = x_0 I + a S + b T`$, with $`I`$ the identity, $`S`$ = `[[1, 0], [0, -1]]` and $`T`$ = `[[0, 1], [1, 0]]`. Direct multiplication gives $`S^2 = T^2 = I`$ and $`ST + TS = 0`$.

Multiply out $`\tfrac12\big(\varphi(x)\varphi(y) + \varphi(y)\varphi(x)\big)`$. The $`S^2`$ and $`T^2`$ terms give $`(aa' + bb')\, I`$. The mixed terms carry $`(ab' + a'b)(ST + TS)/2`$ and vanish. What is left is

$`\displaystyle (x_0 y_0 + a a' + b b')\, I + (x_0 a' + y_0 a)\, S + (x_0 b' + y_0 b)\, T = \varphi(x \circ y).`$

So $`\varphi`$ carries the spin factor's product to the symmetrised matrix product. It is one to one and both spaces have dimension 3, so the two algebras are the same. Trace and determinant match too: $`\mathrm{tr}\, \varphi(x) = 2x_0`$ and $`\det \varphi(x) = x_0^2 - a^2 - b^2`$.

</details>

### Step 2: eigenvalues give determinant, inverse and square root

The determinant is $`\lambda_1 \lambda_2 = 9 - 5 = 4`$, which is $`x_0^2 - \lvert\bar x\rvert^2`$, and $`\det X = 4 \cdot 2 - 2 \cdot 2 = 4`$. Trace and determinant also satisfy the algebra's own Cayley–Hamilton rule: $`x \circ x - 6x + 4e = 0`$.

Functions act on eigenvalues and keep the frame. The inverse is

```math
x^{-1} = \tfrac{1}{\lambda_1} c_1 + \tfrac{1}{\lambda_2} c_2 = \frac{(x_0, -\bar x)}{\det x} = \big(0.75, (-0.25, -0.5)\big).
```

**Read it aloud:** invert each eigenvalue; in the spin factor that means flip the vector and divide by the determinant.

Its matrix is `[[0.5, -0.5], [-0.5, 1]]`, which is $`X^{-1}`$: the precision matrix of the risk model. The square root $`x^{1/2} = \sqrt{\lambda_1}\, c_1 + \sqrt{\lambda_2}\, c_2 = (1.581139, (0.316228, 0.632456))`$ matches the 2-by-2 matrix formula $`(X + \sqrt{\det X}\, I)/\sqrt{\mathrm{tr}\, X + 2\sqrt{\det X}}`$.

### Step 3: the squares are the elements with no negative eigenvalue

Square $`x = \sum \lambda_j c_j`$. The cross terms die because $`c_i \circ c_j = 0`$, and $`c_j \circ c_j = c_j`$, so $`x \circ x = \sum \lambda_j^2 c_j`$. Every square has eigenvalues at least 0. Conversely, an element with eigenvalues at least 0 is the square of $`\sum \sqrt{\lambda_j}\, c_j`$.

In the spin factor, $`\lambda_2 = x_0 - \lvert\bar x\rvert \ge 0`$ says $`\lvert\bar x\rvert \le x_0`$: the **Lorentz cone**, the second-order cone of three dimensions. Through $`\varphi`$ the same condition says $`X`$ has no negative eigenvalue: the positive semidefinite cone of 2-by-2 matrices. The figure shows the slice: $`\lambda_2`$ is the distance to the near rim, $`\lambda_1`$ to the far rim.

### Step 4: the cone is its own dual

The **dual cone** $`K^{*}`$ holds every $`y`$ that makes a non-negative inner product with every element of $`K`$. Self-dual means $`K^{*} = K`$: the cone is exactly the set of directions that never point against it.

- **Every square passes the test.** Take $`y`$ in $`K`$. By the Euclidean rule, $`\langle x \circ x, y\rangle = \langle x, y \circ x\rangle = \langle x, L(y)\, x\rangle`$. Write $`y = \sum \mu_j d_j`$ with all $`\mu_j \ge 0`$. Then $`L(y) = \sum \mu_j L(d_j)`$. For a frame element $`d`$, $`L(d)`$ only scales, by 1, 1/2 or 0 (the Peirce decomposition, stated in Faraut and Korányi, ch. IV). So $`L(y)`$ is positive semidefinite and the inner product is at least 0.
- **Nothing else passes.** If $`y`$ has an eigenvalue $`\mu_j < 0`$, test it against the frame element $`d_j`$, which is a square: $`\langle d_j, y\rangle = \mu_j \langle d_j, d_j\rangle < 0`$.

The check sees the Peirce scales directly. $`L(c_1)`$ scales $`c_1`$ by 1, $`c_2`$ by 0 and $`(0, (-0.447214, 0.223607))`$, at right angles to $`u`$, by 0.5. On a grid of 343 points, the eigenvalue test, the matrix test and the dual test against 3,600 rim points pick out the same 48 points.

<details>
<summary>Detailed proof: the Lorentz cone is self-dual, by Cauchy–Schwarz alone</summary>

Take $`x`$ and $`y`$ with $`x_0 \ge \lvert\bar x\rvert`$ and $`y_0 \ge \lvert\bar y\rvert`$. Cauchy–Schwarz gives $`\bar x \cdot \bar y \ge -\lvert\bar x\rvert\,\lvert\bar y\rvert`$, so

$`\displaystyle \tfrac12\langle x, y\rangle = x_0 y_0 + \bar x \cdot \bar y \ge x_0 y_0 - \lvert\bar x\rvert\,\lvert\bar y\rvert \ge 0.`$

So $`K \subseteq K^{*}`$. For the other direction, take $`y`$ with $`y_0 < \lvert\bar y\rvert`$ and test it against $`k = (\lvert\bar y\rvert, -\bar y)`$, which lies on the rim of $`K`$:

$`\displaystyle \tfrac12\langle k, y\rangle = \lvert\bar y\rvert\, y_0 - \lvert\bar y\rvert^2 = \lvert\bar y\rvert\,(y_0 - \lvert\bar y\rvert) < 0.`$

So $`y`$ is not in $`K^{*}`$, and $`K^{*} = K`$. The least value of $`\langle k, x\rangle`$ over the rim at height 1 is $`2(x_0 - \lvert\bar x\rvert) = 2\lambda_2`$, which is 1.5279 for our $`x`$.

</details>

### Step 5: the cone looks the same from every inside point

A cone is **homogeneous** when, for any two inside points, some invertible linear map keeps the cone in place and carries one point to the other. The map that does it is the quadratic map of an element $`w`$, $`P(w) = 2L(w)^2 - L(w \circ w)`$. For matrices it is $`P(A)\,Y = AYA`$, the change of units of [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md).

Three facts make it work, for an invertible $`w`$. $`P(w)\,e = w \circ w`$. $`\det\big(P(w)\,y\big) = (\det w)^2 \det y`$. And $`P(w)`$ has inverse $`P(w^{-1})`$.

In the spin factor all three come from matrices. Let $`A`$ and $`Y`$ be the matrices of $`w`$ and $`y`$, so that $`w \circ y`$ becomes $`(AY + YA)/2`$. Then

```math
P(w)\,y = 2w \circ (w \circ y) - (w \circ w) \circ y = \tfrac12\big(A^2Y + 2AYA + YA^2\big) - \tfrac12\big(A^2Y + YA^2\big) = AYA
```

**Read it aloud:** the quadratic map squeezes $`Y`$ between two copies of $`A`$.

So $`P(w)\,e = A^2`$, which is $`w \circ w`$. Next, $`\det(AYA) = (\det A)^2 \det Y`$, because determinants multiply. And $`A^{-1}(AYA)A^{-1} = Y`$, so $`P(w^{-1})`$ undoes $`P(w)`$. In a general Euclidean Jordan algebra the three facts also hold; this card states them there, with Faraut and Korányi as the source.

Why the cone stays put: the inside of the cone is one connected piece, $`P(w)`$ sends $`e`$ to the inside point $`w \circ w`$, and by the second fact its image never crosses the rim, where the determinant is 0. So $`P(x^{1/2})`$ carries $`e`$ to $`x`$, keeps the cone, and $`P(x^{-1/2})`$ carries $`x`$ back to $`e`$. Any inside point reaches any other through $`e`$.

On numbers: $`P(x^{1/2})`$ sends $`y = (2, (1, 0))`$, determinant 3, to $`(7, (4.2, 4.4))`$, determinant 12 = 4 × 3. The matrix road $`X^{1/2} Y X^{1/2}`$ gives `[[11.2, 4.4], [4.4, 2.8]]`, the same element.

A cone that is both self-dual and homogeneous is called **symmetric**.

### Step 6: Koecher–Vinberg, and the five families

The converse is the deep part. Max Koecher (1957) and Ernest Vinberg (1960) proved independently:

```math
\Omega \text{ is a symmetric cone} \iff \Omega = \text{the interior of the cone of squares of a Euclidean Jordan algebra}
```

**Read it aloud:** a cone is self-dual and homogeneous exactly when it is the inside of the squares of some Euclidean Jordan algebra.

Here $`\Omega`$ is an open convex cone in a finite-dimensional inner-product space with no straight line inside it. The proof is not given here; it is Faraut and Korányi, ch. III. Pascual Jordan, John von Neumann and Eugene Wigner had already listed every Euclidean Jordan algebra in 1934. Each one is a product of simple pieces, so each symmetric cone is a product of these five families:

| Algebra | Its cone | Dimension | Rank |
| --- | --- | --- | --- |
| real symmetric $`n \times n`$ matrices | positive semidefinite real matrices | n(n + 1)/2 | n |
| complex Hermitian $`n \times n`$ | positive semidefinite complex matrices | n² | n |
| quaternion Hermitian $`n \times n`$ | positive semidefinite quaternion matrices | n(2n − 1) | n |
| octonion Hermitian 3 × 3, the Albert algebra | the exceptional cone | 27 | 3 |
| spin factor $`\mathbb R \oplus \mathbb R^n`$ | Lorentz cone $`x_0 \ge \lvert\bar x\rvert`$ | n + 1 | 2 |

The shelf's house example sits in rows one and four: symmetric 3 × 3 matrices, and their octonion cousin, the [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md) card's Albert algebra. The rows overlap at small sizes: the spin factor with n = 2 is row one with n = 2, as Step 1 showed. Row one with n = 1 is the half-line of non-negative numbers; n copies of it give the non-negative orthant of linear programming.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| length of the vector | $`\sqrt{1^2 + 2^2}`$ | √5 = 2.236068 |
| eigenvalues | $`3 \pm \sqrt 5`$ | 5.236068 and 0.763932 |
| frame | $`\tfrac12(1, \pm(1, 2)/\sqrt 5)`$ | (0.5, ±(0.223607, 0.447214)) |
| trace, determinant | $`2 \times 3`$; $`9 - 5`$ | 6 and 4 |
| inverse | $`(3, -(1, 2))/4`$ | (0.75, (−0.25, −0.5)) |
| as a matrix | $`[[3 + 1, 2], [2, 3 - 1]]`$ | `[[4, 2], [2, 2]]`, trace 6, det 4 |
| in the cone? | smaller eigenvalue 0.763932 ≥ 0 | **yes: a valid covariance matrix** |

The table passes the risk test with a margin: the calmest mix with weights whose squares add to 1 still has variance 0.763932 percent squared.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Positive coordinates read as "inside": (1, (1, 2)) | eigenvalues 3.236068 and −1.236068, det −4 | the cone asks $`x_0 \ge \lvert\bar x\rvert`$, and 1 < 2.236068 |
| Inverse entry by entry: (1/3, (1, 1/2)) | $`x \circ`$ it = (3, (3.333333, 2.166667)), not $`e`$ | the inverse inverts eigenvalues, not coordinates |
| Ordinary product $`XY`$ for $`y = (2, (1, 0))`$ | `[[12, 2], [6, 2]]`, not symmetric | only $`(XY + YX)/2`$ = `[[12, 4], [4, 2]]` stays in the algebra |
| Narrow cone $`x_0 \ge 2\lvert\bar x\rvert`$ called self-dual | $`z = (1, (1.5, 0))`$ scores at least 1.0000 against it, yet is outside it | self-duality needs the trace inner product to match the cone |

The code prints all four.

---

## Code, from first principles, and it actually runs

The script works in the spin factor $`\mathbb R \oplus \mathbb R^2`$ and in 2-by-2 matrices side by side. It takes three independent roads. The first is the Jordan frame formulas. The second is matrix arithmetic: a Jacobi rotation for eigenvalues, the adjugate for the inverse and a closed-form square root. The third is a brute-force dual test against 3,600 rim points, which never mentions eigenvalues. The cone census asks all three roads about the same 343 grid points.

### Python

```python
# Symmetric cones -- the check behind the card.  Standard library only.
# The spin factor R + R^2: an element is x = (x0, a, b), the scalar part x0 and
# the vector part (a, b).  The same element is the symmetric 2-by-2 matrix
# [[x0 + a, b], [b, x0 - a]].  Every number is reached twice: by the Jordan
# algebra's own formulas, and by matrix arithmetic with a Jacobi rotation.
from math import sqrt, atan2, cos, sin, pi

def jp(x, y):                      # Jordan product of the spin factor
    return (x[0]*y[0] + x[1]*y[1] + x[2]*y[2], x[0]*y[1] + y[0]*x[1], x[0]*y[2] + y[0]*x[2])
def inner(x, y):                   # trace inner product <x, y> = tr(x o y)
    return 2.0 * (x[0]*y[0] + x[1]*y[1] + x[2]*y[2])
def lin(s, p, t, q):               # s p + t q
    return tuple(s*pi + t*qi for pi, qi in zip(p, q))
def frame(x):                      # eigenvalues and Jordan frame of x
    n = sqrt(x[1]*x[1] + x[2]*x[2])
    c1, c2 = (0.5, x[1]/(2*n), x[2]/(2*n)), (0.5, -x[1]/(2*n), -x[2]/(2*n))
    return x[0] + n, x[0] - n, c1, c2
def quad(w, y):                    # quadratic representation P(w)y = 2 w o (w o y) - (w o w) o y
    return lin(2.0, jp(w, jp(w, y)), -1.0, jp(jp(w, w), y))
def mat(x):                        # the element as a symmetric matrix
    return ((x[0] + x[1], x[2]), (x[2], x[0] - x[1]))
def mmul(A, B):
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)) for i in range(2))
def jacobi(A):                     # one rotation diagonalises a symmetric 2-by-2 matrix
    t = 0.5 * atan2(2*A[0][1], A[0][0] - A[1][1]); c, s = cos(t), sin(t)
    l1 = c*c*A[0][0] + 2*s*c*A[0][1] + s*s*A[1][1]
    l2 = s*s*A[0][0] - 2*s*c*A[0][1] + c*c*A[1][1]
    return max(l1, l2), min(l1, l2)
def mdet(A): return A[0][0]*A[1][1] - A[0][1]*A[1][0]
def minv(A):
    d = mdet(A); return ((A[1][1]/d, -A[0][1]/d), (-A[1][0]/d, A[0][0]/d))
def msqrt(A):                      # (A + sqrt(det) I) / sqrt(tr + 2 sqrt(det)), for 2-by-2 only
    r = sqrt(mdet(A)); k = sqrt(A[0][0] + A[1][1] + 2*r)
    return ((( A[0][0] + r)/k, A[0][1]/k), (A[1][0]/k, (A[1][1] + r)/k))
def close(p, q): return max(abs(u - v) for u, v in zip(p, q)) < 1e-12
def flat(A): return (A[0][0], A[0][1], A[1][0], A[1][1])
def f(v): return ", ".join(f"{(t if abs(t) >= 5e-7 else 0.0):.6f}" for t in v)
def m(A): return f"[[{A[0][0]:.6f}, {A[0][1]:.6f}], [{A[1][0]:.6f}, {A[1][1]:.6f}]]"
def yn(c): return "yes" if c else "no"
RIM = [(1.0, cos(2*pi*i/3600), sin(2*pi*i/3600)) for i in range(3600)]   # rim of the cone at height 1

e, x, y = (1.0, 0.0, 0.0), (3.0, 1.0, 2.0), (2.0, 1.0, 0.0)
X = mat(x)
l1, l2, c1, c2 = frame(x)
j1, j2 = jacobi(X)
print(f"x = ({f(x)}); as a matrix X = {m(X)}")
nx = sqrt(x[1]**2 + x[2]**2)
print(f"table: mean variance {(X[0][0] + X[1][1])/2:.6f}, half the gap {(X[0][0] - X[1][1])/2:.6f}, "
      f"covariance {X[0][1]:.6f}; |(a, b)| = {nx:.6f}, a^2 + b^2 = {nx*nx:.6f} <= x0^2 = {x[0]**2:.6f}: {yn(nx <= x[0])}")
print(f"eigenvalues by the Jordan frame: {l1:.6f} and {l2:.6f}")
print(f"eigenvalues of X by a Jacobi rotation: {j1:.6f} and {j2:.6f}")
print(f"frame c1 = ({f(c1)}), c2 = ({f(c2)})")
print(f"c1 o c1 = c1: {yn(close(jp(c1, c1), c1))}; c2 o c2 = c2: {yn(close(jp(c2, c2), c2))}; "
      f"c1 o c2 = 0: {yn(close(jp(c1, c2), (0, 0, 0)))}; c1 + c2 = e: {yn(close(lin(1, c1, 1, c2), e))}")
print(f"l1 c1 + l2 c2 = ({f(lin(l1, c1, l2, c2))})")
print(f"c1 as a matrix = {m(mat(c1))}, a projection: {yn(close(flat(mmul(mat(c1), mat(c1))), flat(mat(c1))))}")
w = (0.0, -c1[2], c1[1])
print(f"L(c1) scales c1, c2, (0, {w[1]:.6f}, {w[2]:.6f}) by "
      + ", ".join(f"{inner(jp(c1, v), v) / inner(v, v):.6f}" for v in (c1, c2, w)))
print(f"trace: l1 + l2 = {l1 + l2:.6f}, 2 x0 = {2*x[0]:.6f}, tr X = {X[0][0] + X[1][1]:.6f}")
print(f"det: l1 l2 = {l1*l2:.6f}, x0^2 - a^2 - b^2 = {x[0]**2 - x[1]**2 - x[2]**2:.6f}, det X = {mdet(X):.6f}")
print(f"x o x - 6 x + 4 e = ({f(lin(1, lin(1, jp(x, x), -6, x), 4, e))})")
xinv = lin(1/l1, c1, 1/l2, c2)
print(f"inverse by the frame: ({f(xinv)}); x o x^-1 = ({f(jp(x, xinv))})")
print(f"X^-1 = {m(minv(X))}, matches the frame's inverse: {yn(close(flat(minv(X)), flat(mat(xinv))))}")
half = lin(sqrt(l1), c1, sqrt(l2), c2)
print(f"square root by the frame: ({f(half)}); as a matrix {m(mat(half))}")
print(f"square root of X by the 2-by-2 formula: {m(msqrt(X))}")
gy = quad(half, y)
G = mmul(mmul(msqrt(X), mat(y)), msqrt(X))
print(f"P(x^1/2) e = ({f(quad(half, e))}); P(x^1/2) y for y = ({f(y)}) is ({f(gy)})")
print(f"X^1/2 Y X^1/2 = {m(G)}")
print(f"det y = {mdet(mat(y)):.6f}, det P(x^1/2) y = {mdet(mat(gy)):.6f} = det x times det y")
print(f"P(x^-1/2) sends x back to ({f(quad(lin(1/sqrt(l1), c1, 1/sqrt(l2), c2), x))})")
grid = [(float(p), float(q), float(r)) for p in range(-3, 4) for q in range(-3, 4) for r in range(-3, 4)]
by_eig = [z for z in grid if z[0] - sqrt(z[1]**2 + z[2]**2) >= 0]
by_mat = [z for z in grid if mat(z)[0][0] + mat(z)[1][1] >= 0 and mdet(mat(z)) >= 0]
by_dual = [z for z in grid if min(inner(k, z) for k in RIM) >= -1e-9]
print(f"grid of {len(grid)} points; in the cone by eigenvalues {len(by_eig)}, by the matrix test "
      f"{len(by_mat)}, by <k, z> >= 0 on the rim {len(by_dual)}; same points: {yn(by_eig == by_mat == by_dual)}")
print(f"least <k, x> on the rim: sampled {min(inner(k, x) for k in RIM):.4f}, exact 2 l2 = {2*l2:.4f}")
bad = (1.0, 1.0, 2.0); b1, b2, _, _ = frame(bad)
print(f"mistake 1, (1, 1, 2) has positive coordinates: matrix {m(mat(bad))}, eigenvalues {b1:.6f} and {b2:.6f}, det {mdet(mat(bad)):.6f}")
naive = (1/3, 1.0, 0.5)
print(f"mistake 2, inverse entry by entry ({f(naive)}): x o it = ({f(jp(x, naive))}), not e")
XY, YX = mmul(X, mat(y)), mmul(mat(y), X)
sym = tuple((u + v) / 2 for u, v in zip(flat(XY), flat(YX)))
print(f"mistake 3, ordinary product XY = {m(XY)}; Jordan x o y = {m(mat(jp(x, y)))} = (XY + YX)/2: {yn(close(sym, flat(mat(jp(x, y)))))}")
J = ((0.0, 1.0), (-1.0, 0.0))
print(f"not Euclidean: J = {m(J)} has J o J = {m(mmul(J, J))}, minus the identity")
z = (1.0, 1.5, 0.0)
nd = min(inner((2*k[0], k[1], k[2]), z) for k in RIM)
print(f"mistake 4, narrow cone x0 >= 2|(a, b)|: least <k, z> for z = ({f(z)}) is {nd:.4f}, "
      f"yet z in the narrow cone: {yn(z[0] >= 2*sqrt(z[1]**2 + z[2]**2))}")
u = (x[1]/sqrt(5), x[2]/sqrt(5))
print(f"figure, slice radius at x0 = 3: 3.000000, at x0 = 1: 1.000000; point ({x[1]:.6f}, {x[2]:.6f}); "
      f"rim along u: ({3*u[0]:.6f}, {3*u[1]:.6f}) and ({-3*u[0]:.6f}, {-3*u[1]:.6f})")
assert abs(l1 - j1) < 1e-12 and abs(l2 - j2) < 1e-12              # frame against Jacobi
assert abs(l1*l2 - mdet(X)) < 1e-12 and close(jp(x, xinv), e)     # det and inverse, two roads
assert close(flat(minv(X)), flat(mat(xinv)))                      # inverse against the matrix inverse
assert abs(inner(x, y) - mmul(X, mat(y))[0][0] - mmul(X, mat(y))[1][1]) < 1e-12  # <x, y> = tr XY
assert close(flat(mat(half)), flat(msqrt(X))) and close(flat(mat(gy)), flat(G))
assert by_eig == by_mat == by_dual and len(by_eig) > 0            # self-dual on the grid
assert b2 < 0 and nd > 0 and not close(jp(x, naive), e) and close(sym, flat(mat(jp(x, y))))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
x = (3.000000, 1.000000, 2.000000); as a matrix X = [[4.000000, 2.000000], [2.000000, 2.000000]]
table: mean variance 3.000000, half the gap 1.000000, covariance 2.000000; |(a, b)| = 2.236068, a^2 + b^2 = 5.000000 <= x0^2 = 9.000000: yes
eigenvalues by the Jordan frame: 5.236068 and 0.763932
eigenvalues of X by a Jacobi rotation: 5.236068 and 0.763932
frame c1 = (0.500000, 0.223607, 0.447214), c2 = (0.500000, -0.223607, -0.447214)
c1 o c1 = c1: yes; c2 o c2 = c2: yes; c1 o c2 = 0: yes; c1 + c2 = e: yes
l1 c1 + l2 c2 = (3.000000, 1.000000, 2.000000)
c1 as a matrix = [[0.723607, 0.447214], [0.447214, 0.276393]], a projection: yes
L(c1) scales c1, c2, (0, -0.447214, 0.223607) by 1.000000, 0.000000, 0.500000
trace: l1 + l2 = 6.000000, 2 x0 = 6.000000, tr X = 6.000000
det: l1 l2 = 4.000000, x0^2 - a^2 - b^2 = 4.000000, det X = 4.000000
x o x - 6 x + 4 e = (0.000000, 0.000000, 0.000000)
inverse by the frame: (0.750000, -0.250000, -0.500000); x o x^-1 = (1.000000, 0.000000, 0.000000)
X^-1 = [[0.500000, -0.500000], [-0.500000, 1.000000]], matches the frame's inverse: yes
square root by the frame: (1.581139, 0.316228, 0.632456); as a matrix [[1.897367, 0.632456], [0.632456, 1.264911]]
square root of X by the 2-by-2 formula: [[1.897367, 0.632456], [0.632456, 1.264911]]
P(x^1/2) e = (3.000000, 1.000000, 2.000000); P(x^1/2) y for y = (2.000000, 1.000000, 0.000000) is (7.000000, 4.200000, 4.400000)
X^1/2 Y X^1/2 = [[11.200000, 4.400000], [4.400000, 2.800000]]
det y = 3.000000, det P(x^1/2) y = 12.000000 = det x times det y
P(x^-1/2) sends x back to (1.000000, 0.000000, 0.000000)
grid of 343 points; in the cone by eigenvalues 48, by the matrix test 48, by <k, z> >= 0 on the rim 48; same points: yes
least <k, x> on the rim: sampled 1.5279, exact 2 l2 = 1.5279
mistake 1, (1, 1, 2) has positive coordinates: matrix [[2.000000, 2.000000], [2.000000, 0.000000]], eigenvalues 3.236068 and -1.236068, det -4.000000
mistake 2, inverse entry by entry (0.333333, 1.000000, 0.500000): x o it = (3.000000, 3.333333, 2.166667), not e
mistake 3, ordinary product XY = [[12.000000, 2.000000], [6.000000, 2.000000]]; Jordan x o y = [[12.000000, 4.000000], [4.000000, 2.000000]] = (XY + YX)/2: yes
not Euclidean: J = [[0.000000, 1.000000], [-1.000000, 0.000000]] has J o J = [[-1.000000, 0.000000], [0.000000, -1.000000]], minus the identity
mistake 4, narrow cone x0 >= 2|(a, b)|: least <k, z> for z = (1.000000, 1.500000, 0.000000) is 1.0000, yet z in the narrow cone: no
figure, slice radius at x0 = 3: 3.000000, at x0 = 1: 1.000000; point (1.000000, 2.000000); rim along u: (1.341641, 2.683282) and (-1.341641, -2.683282)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Symmetric cones -- the same check as the Python, in Rust.  No crates.
// The spin factor R + R^2: an element is x = (x0, a, b), the scalar part x0 and
// the vector part (a, b).  The same element is the symmetric 2-by-2 matrix
// [[x0 + a, b], [b, x0 - a]].  Every number is reached twice: by the Jordan
// algebra's own formulas, and by matrix arithmetic with a Jacobi rotation.
use std::f64::consts::PI;
type V = [f64; 3];
type M = [[f64; 2]; 2];

fn jp(x: V, y: V) -> V {                     // Jordan product of the spin factor
    [x[0]*y[0] + x[1]*y[1] + x[2]*y[2], x[0]*y[1] + y[0]*x[1], x[0]*y[2] + y[0]*x[2]]
}
fn inner(x: V, y: V) -> f64 { 2.0 * (x[0]*y[0] + x[1]*y[1] + x[2]*y[2]) }  // tr(x o y)
fn lin(s: f64, p: V, t: f64, q: V) -> V { [s*p[0] + t*q[0], s*p[1] + t*q[1], s*p[2] + t*q[2]] }
fn frame(x: V) -> (f64, f64, V, V) {         // eigenvalues and Jordan frame of x
    let n = (x[1]*x[1] + x[2]*x[2]).sqrt();
    (x[0] + n, x[0] - n, [0.5, x[1]/(2.0*n), x[2]/(2.0*n)], [0.5, -x[1]/(2.0*n), -x[2]/(2.0*n)])
}
fn quad(w: V, y: V) -> V { lin(2.0, jp(w, jp(w, y)), -1.0, jp(jp(w, w), y)) }  // P(w)y
fn mat(x: V) -> M { [[x[0] + x[1], x[2]], [x[2], x[0] - x[1]]] }
fn mmul(a: M, b: M) -> M {
    let mut c = [[0.0; 2]; 2];
    for i in 0..2 { for j in 0..2 { for k in 0..2 { c[i][j] += a[i][k]*b[k][j] } } }
    c
}
fn jacobi(a: M) -> (f64, f64) {              // one rotation diagonalises a symmetric 2-by-2 matrix
    let t = 0.5 * (2.0*a[0][1]).atan2(a[0][0] - a[1][1]);
    let (c, s) = (t.cos(), t.sin());
    let l1 = c*c*a[0][0] + 2.0*s*c*a[0][1] + s*s*a[1][1];
    let l2 = s*s*a[0][0] - 2.0*s*c*a[0][1] + c*c*a[1][1];
    (l1.max(l2), l1.min(l2))
}
fn mdet(a: M) -> f64 { a[0][0]*a[1][1] - a[0][1]*a[1][0] }
fn minv(a: M) -> M { let d = mdet(a); [[a[1][1]/d, -a[0][1]/d], [-a[1][0]/d, a[0][0]/d]] }
fn msqrt(a: M) -> M {                        // (A + sqrt(det) I) / sqrt(tr + 2 sqrt(det)), 2-by-2 only
    let r = mdet(a).sqrt();
    let k = (a[0][0] + a[1][1] + 2.0*r).sqrt();
    [[(a[0][0] + r)/k, a[0][1]/k], [a[1][0]/k, (a[1][1] + r)/k]]
}
fn close(p: &[f64], q: &[f64]) -> bool { p.iter().zip(q).all(|(u, v)| (u - v).abs() < 1e-12) }
fn flat(a: M) -> [f64; 4] { [a[0][0], a[0][1], a[1][0], a[1][1]] }
fn f(v: &[f64]) -> String {
    v.iter().map(|&t| format!("{:.6}", if t.abs() >= 5e-7 { t } else { 0.0 })).collect::<Vec<_>>().join(", ")
}
fn m(a: M) -> String { format!("[[{:.6}, {:.6}], [{:.6}, {:.6}]]", a[0][0], a[0][1], a[1][0], a[1][1]) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn main() {
    let rim: Vec<V> = (0..3600).map(|i| { let t = 2.0*PI*(i as f64)/3600.0; [1.0, t.cos(), t.sin()] }).collect();
    let least = |z: V, h: f64| rim.iter().map(|k| inner([h*k[0], k[1], k[2]], z)).fold(f64::INFINITY, f64::min);
    let (e, x, y): (V, V, V) = ([1.0, 0.0, 0.0], [3.0, 1.0, 2.0], [2.0, 1.0, 0.0]);
    let xm = mat(x);
    let (l1, l2, c1, c2) = frame(x);
    let (j1, j2) = jacobi(xm);
    println!("x = ({}); as a matrix X = {}", f(&x), m(xm));
    let nx = (x[1]*x[1] + x[2]*x[2]).sqrt();
    println!("table: mean variance {:.6}, half the gap {:.6}, covariance {:.6}; |(a, b)| = {:.6}, a^2 + b^2 = {:.6} <= x0^2 = {:.6}: {}",
             (xm[0][0] + xm[1][1])/2.0, (xm[0][0] - xm[1][1])/2.0, xm[0][1], nx, nx*nx, x[0]*x[0], yn(nx <= x[0]));
    println!("eigenvalues by the Jordan frame: {:.6} and {:.6}", l1, l2);
    println!("eigenvalues of X by a Jacobi rotation: {:.6} and {:.6}", j1, j2);
    println!("frame c1 = ({}), c2 = ({})", f(&c1), f(&c2));
    println!("c1 o c1 = c1: {}; c2 o c2 = c2: {}; c1 o c2 = 0: {}; c1 + c2 = e: {}",
             yn(close(&jp(c1, c1), &c1)), yn(close(&jp(c2, c2), &c2)),
             yn(close(&jp(c1, c2), &[0.0; 3])), yn(close(&lin(1.0, c1, 1.0, c2), &e)));
    println!("l1 c1 + l2 c2 = ({})", f(&lin(l1, c1, l2, c2)));
    println!("c1 as a matrix = {}, a projection: {}", m(mat(c1)),
             yn(close(&flat(mmul(mat(c1), mat(c1))), &flat(mat(c1)))));
    let w: V = [0.0, -c1[2], c1[1]];
    let sc: Vec<String> = [c1, c2, w].iter().map(|&v| format!("{:.6}", inner(jp(c1, v), v) / inner(v, v))).collect();
    println!("L(c1) scales c1, c2, (0, {:.6}, {:.6}) by {}", w[1], w[2], sc.join(", "));
    println!("trace: l1 + l2 = {:.6}, 2 x0 = {:.6}, tr X = {:.6}", l1 + l2, 2.0*x[0], xm[0][0] + xm[1][1]);
    println!("det: l1 l2 = {:.6}, x0^2 - a^2 - b^2 = {:.6}, det X = {:.6}",
             l1*l2, x[0].powi(2) - x[1].powi(2) - x[2].powi(2), mdet(xm));
    println!("x o x - 6 x + 4 e = ({})", f(&lin(1.0, lin(1.0, jp(x, x), -6.0, x), 4.0, e)));
    let xinv = lin(1.0/l1, c1, 1.0/l2, c2);
    println!("inverse by the frame: ({}); x o x^-1 = ({})", f(&xinv), f(&jp(x, xinv)));
    println!("X^-1 = {}, matches the frame's inverse: {}", m(minv(xm)), yn(close(&flat(minv(xm)), &flat(mat(xinv)))));
    let half = lin(l1.sqrt(), c1, l2.sqrt(), c2);
    println!("square root by the frame: ({}); as a matrix {}", f(&half), m(mat(half)));
    println!("square root of X by the 2-by-2 formula: {}", m(msqrt(xm)));
    let gy = quad(half, y);
    let g = mmul(mmul(msqrt(xm), mat(y)), msqrt(xm));
    println!("P(x^1/2) e = ({}); P(x^1/2) y for y = ({}) is ({})", f(&quad(half, e)), f(&y), f(&gy));
    println!("X^1/2 Y X^1/2 = {}", m(g));
    println!("det y = {:.6}, det P(x^1/2) y = {:.6} = det x times det y", mdet(mat(y)), mdet(mat(gy)));
    println!("P(x^-1/2) sends x back to ({})", f(&quad(lin(1.0/l1.sqrt(), c1, 1.0/l2.sqrt(), c2), x)));
    let mut grid: Vec<V> = Vec::new();
    for p in -3..4 { for q in -3..4 { for r in -3..4 { grid.push([p as f64, q as f64, r as f64]) } } }
    let by_eig: Vec<V> = grid.iter().copied().filter(|z| z[0] - (z[1]*z[1] + z[2]*z[2]).sqrt() >= 0.0).collect();
    let by_mat: Vec<V> = grid.iter().copied()
        .filter(|&z| mat(z)[0][0] + mat(z)[1][1] >= 0.0 && mdet(mat(z)) >= 0.0).collect();
    let by_dual: Vec<V> = grid.iter().copied().filter(|&z| least(z, 1.0) >= -1e-9).collect();
    println!("grid of {} points; in the cone by eigenvalues {}, by the matrix test {}, by <k, z> >= 0 on the rim {}; same points: {}",
             grid.len(), by_eig.len(), by_mat.len(), by_dual.len(), yn(by_eig == by_mat && by_mat == by_dual));
    println!("least <k, x> on the rim: sampled {:.4}, exact 2 l2 = {:.4}", least(x, 1.0), 2.0*l2);
    let bad: V = [1.0, 1.0, 2.0];
    let (b1, b2, _, _) = frame(bad);
    println!("mistake 1, (1, 1, 2) has positive coordinates: matrix {}, eigenvalues {:.6} and {:.6}, det {:.6}",
             m(mat(bad)), b1, b2, mdet(mat(bad)));
    let naive: V = [1.0/3.0, 1.0, 0.5];
    println!("mistake 2, inverse entry by entry ({}): x o it = ({}), not e", f(&naive), f(&jp(x, naive)));
    let (xy, yx) = (flat(mmul(xm, mat(y))), flat(mmul(mat(y), xm)));
    let sym: Vec<f64> = (0..4).map(|i| (xy[i] + yx[i]) / 2.0).collect();
    let jy = flat(mat(jp(x, y)));
    println!("mistake 3, ordinary product XY = {}; Jordan x o y = {} = (XY + YX)/2: {}",
             m(mmul(xm, mat(y))), m(mat(jp(x, y))), yn(close(&sym, &jy)));
    let jm: M = [[0.0, 1.0], [-1.0, 0.0]];
    println!("not Euclidean: J = {} has J o J = {}, minus the identity", m(jm), m(mmul(jm, jm)));
    let z: V = [1.0, 1.5, 0.0];
    let nd = least(z, 2.0);
    println!("mistake 4, narrow cone x0 >= 2|(a, b)|: least <k, z> for z = ({}) is {:.4}, yet z in the narrow cone: {}",
             f(&z), nd, yn(z[0] >= 2.0*(z[1]*z[1] + z[2]*z[2]).sqrt()));
    let u = [x[1]/5f64.sqrt(), x[2]/5f64.sqrt()];
    println!("figure, slice radius at x0 = 3: 3.000000, at x0 = 1: 1.000000; point ({:.6}, {:.6}); rim along u: ({:.6}, {:.6}) and ({:.6}, {:.6})",
             x[1], x[2], 3.0*u[0], 3.0*u[1], -3.0*u[0], -3.0*u[1]);
    assert!((l1 - j1).abs() < 1e-12 && (l2 - j2).abs() < 1e-12);           // frame against Jacobi
    assert!((l1*l2 - mdet(xm)).abs() < 1e-12 && close(&jp(x, xinv), &e));  // det and inverse, two roads
    assert!(close(&flat(minv(xm)), &flat(mat(xinv))));                     // inverse against the matrix inverse
    let txy = mmul(xm, mat(y));
    assert!((inner(x, y) - txy[0][0] - txy[1][1]).abs() < 1e-12);           // <x, y> = tr XY
    assert!(close(&flat(mat(half)), &flat(msqrt(xm))) && close(&flat(mat(gy)), &flat(g)));
    assert!(by_eig == by_mat && by_mat == by_dual && !by_eig.is_empty());  // self-dual on the grid
    assert!(b2 < 0.0 && nd > 0.0 && !close(&jp(x, naive), &e) && close(&sym, &jy));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
x = (3.000000, 1.000000, 2.000000); as a matrix X = [[4.000000, 2.000000], [2.000000, 2.000000]]
table: mean variance 3.000000, half the gap 1.000000, covariance 2.000000; |(a, b)| = 2.236068, a^2 + b^2 = 5.000000 <= x0^2 = 9.000000: yes
eigenvalues by the Jordan frame: 5.236068 and 0.763932
eigenvalues of X by a Jacobi rotation: 5.236068 and 0.763932
frame c1 = (0.500000, 0.223607, 0.447214), c2 = (0.500000, -0.223607, -0.447214)
c1 o c1 = c1: yes; c2 o c2 = c2: yes; c1 o c2 = 0: yes; c1 + c2 = e: yes
l1 c1 + l2 c2 = (3.000000, 1.000000, 2.000000)
c1 as a matrix = [[0.723607, 0.447214], [0.447214, 0.276393]], a projection: yes
L(c1) scales c1, c2, (0, -0.447214, 0.223607) by 1.000000, 0.000000, 0.500000
trace: l1 + l2 = 6.000000, 2 x0 = 6.000000, tr X = 6.000000
det: l1 l2 = 4.000000, x0^2 - a^2 - b^2 = 4.000000, det X = 4.000000
x o x - 6 x + 4 e = (0.000000, 0.000000, 0.000000)
inverse by the frame: (0.750000, -0.250000, -0.500000); x o x^-1 = (1.000000, 0.000000, 0.000000)
X^-1 = [[0.500000, -0.500000], [-0.500000, 1.000000]], matches the frame's inverse: yes
square root by the frame: (1.581139, 0.316228, 0.632456); as a matrix [[1.897367, 0.632456], [0.632456, 1.264911]]
square root of X by the 2-by-2 formula: [[1.897367, 0.632456], [0.632456, 1.264911]]
P(x^1/2) e = (3.000000, 1.000000, 2.000000); P(x^1/2) y for y = (2.000000, 1.000000, 0.000000) is (7.000000, 4.200000, 4.400000)
X^1/2 Y X^1/2 = [[11.200000, 4.400000], [4.400000, 2.800000]]
det y = 3.000000, det P(x^1/2) y = 12.000000 = det x times det y
P(x^-1/2) sends x back to (1.000000, 0.000000, 0.000000)
grid of 343 points; in the cone by eigenvalues 48, by the matrix test 48, by <k, z> >= 0 on the rim 48; same points: yes
least <k, x> on the rim: sampled 1.5279, exact 2 l2 = 1.5279
mistake 1, (1, 1, 2) has positive coordinates: matrix [[2.000000, 2.000000], [2.000000, 0.000000]], eigenvalues 3.236068 and -1.236068, det -4.000000
mistake 2, inverse entry by entry (0.333333, 1.000000, 0.500000): x o it = (3.000000, 3.333333, 2.166667), not e
mistake 3, ordinary product XY = [[12.000000, 2.000000], [6.000000, 2.000000]]; Jordan x o y = [[12.000000, 4.000000], [4.000000, 2.000000]] = (XY + YX)/2: yes
not Euclidean: J = [[0.000000, 1.000000], [-1.000000, 0.000000]] has J o J = [[-1.000000, 0.000000], [0.000000, -1.000000]], minus the identity
mistake 4, narrow cone x0 >= 2|(a, b)|: least <k, z> for z = (1.000000, 1.500000, 0.000000) is 1.0000, yet z in the narrow cone: no
figure, slice radius at x0 = 3: 3.000000, at x0 = 1: 1.000000; point (1.000000, 2.000000); rim along u: (1.341641, 2.683282) and (-1.341641, -2.683282)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves self-duality and homogeneity for every spin factor, the matrix picture for n = 2, and the worked numbers.

- Take any spin factor $`\mathbb R \oplus \mathbb R^n`$. Then the squares $`x \circ x`$ are exactly the elements with no negative eigenvalue.
- Take the same spin factor. Then those elements form the Lorentz cone $`x_0 \ge \lvert\bar x\rvert`$.
- The cone equals its own dual under the trace inner product, so it is self-dual.
- Take two elements whose eigenvalues are both positive. Then some invertible linear map keeps the cone in place and carries the first to the second.
- Take the spin factor with n = 2. Then $`\varphi`$ turns $`x \circ y`$ into $`(XY + YX)/2`$.
- Take the same n = 2. Then an element lies in the Lorentz cone exactly when its matrix is positive semidefinite.
- For our x, Lean checks the matrix `[[4, 2], [2, 2]]`, trace 6 and determinant 4.
- It checks the Cayley–Hamilton rule $`x \circ x - 6x + 4e = 0`$.
- It checks the inverse (0.75, (−0.25, −0.5)) and its matrix $`X^{-1}`$ = `[[0.5, -0.5], [-0.5, 1]]`.
- Step 5's determinants check out: 3 for y, and 12 = 4 × 3 for (7, (4.2, 4.4)).
- The matrix of (1, (1, 2)), `[[2, 2], [2, 0]]`, has determinant −4.
- The entry-by-entry inverse gives $`x \circ`$ it = (3, (10/3, 13/6)), not $`e`$.
- Take y = (2, (1, 0)). Then $`x \circ y`$ is `[[12, 4], [4, 2]]`, but $`XY`$ = `[[12, 2], [6, 2]]`.
- $`J`$ = `[[0, 1], [-1, 0]]` squares to minus the identity.
- Of the 343 integer grid points with coordinates from −3 to 3, exactly 48 lie in the cone.

The Jordan frame, square root, Peirce scales and narrow cone are left to the Python and Rust checks; Koecher–Vinberg stays stated, not proved.

```lean
-- Symmetric cones: in the spin factor ℝ ⊕ ℝⁿ the squares are exactly the elements with no negative eigenvalue, they form the Lorentz cone, which is its own dual and homogeneous, and for n = 2 the same cone is the positive semidefinite cone of 2-by-2 symmetric matrices.
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Matrix.PosDef

/-- The spin factor ℝ ⊕ ℝⁿ: an element x = (x₀, x̄) is a number x₀ and a vector x̄. -/
abbrev SpinFactor (n : ℕ) := ℝ × EuclideanSpace ℝ (Fin n)

namespace SpinFactor

variable {n : ℕ}

/-- The Jordan product x ∘ y = (x₀ y₀ + x̄ · ȳ, x₀ ȳ + y₀ x̄). -/
noncomputable def jmul (x y : SpinFactor n) : SpinFactor n :=
  (x.1 * y.1 + inner ℝ x.2 y.2, x.1 • y.2 + y.1 • x.2)

/-- The identity element e = (1, 0). -/
def e : SpinFactor n := (1, 0)

/-- The trace inner product ⟨x, y⟩ = tr (x ∘ y) = 2 (x₀ y₀ + x̄ · ȳ). -/
noncomputable def traceInner (x y : SpinFactor n) : ℝ :=
  2 * (x.1 * y.1 + inner ℝ x.2 y.2)

/-- The larger eigenvalue λ₁ = x₀ + |x̄|, read off the Jordan frame. -/
noncomputable def lam1 (x : SpinFactor n) : ℝ := x.1 + ‖x.2‖

/-- The smaller eigenvalue λ₂ = x₀ − |x̄|, read off the Jordan frame. -/
noncomputable def lam2 (x : SpinFactor n) : ℝ := x.1 - ‖x.2‖

/-- The elements with no negative eigenvalue. -/
def cone (n : ℕ) : Set (SpinFactor n) := {x | 0 ≤ lam1 x ∧ 0 ≤ lam2 x}

/-- The dual cone K*: every y with ⟨k, y⟩ ≥ 0 for all k in K. -/
noncomputable def dual (K : Set (SpinFactor n)) : Set (SpinFactor n) :=
  {y | ∀ k ∈ K, 0 ≤ traceInner k y}

/-- For n = 2, the element (x₀, (a, b)) as the symmetric matrix [[x₀ + a, b], [b, x₀ − a]]. -/
def toMatrix (x : SpinFactor 2) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![x.1 + x.2 0, x.2 1; x.2 1, x.1 - x.2 0]

end SpinFactor

lemma SpinFactor.mem_cone_iff {n : ℕ} (x : SpinFactor n) : x ∈ cone n ↔ ‖x.2‖ ≤ x.1 := by
  simp only [cone, lam1, lam2, Set.mem_ofPred_eq]
  have := norm_nonneg x.2
  constructor
  · rintro ⟨h1, h2⟩; linarith
  · intro h; constructor <;> linarith

lemma SpinFactor.jmul_self_mem_cone {n : ℕ} (x : SpinFactor n) : jmul x x ∈ cone n := by
  rw [mem_cone_iff]
  simp only [jmul, real_inner_self_eq_norm_sq]
  rw [← two_smul ℝ (x.1 • x.2), smul_smul, norm_smul, Real.norm_eq_abs, abs_mul, abs_two]
  nlinarith [sq_nonneg (|x.1| - ‖x.2‖), sq_abs x.1]

lemma SpinFactor.exists_sqrt {n : ℕ} (y : SpinFactor n) (hy : y ∈ cone n) :
    ∃ x, jmul x x = y := by
  rw [mem_cone_iff] at hy
  set r := ‖y.2‖ with hr
  have hr0 : 0 ≤ r := norm_nonneg _
  set s := Real.sqrt (y.1 + r) with hs
  set t := Real.sqrt (y.1 - r) with ht
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have ht0 : 0 ≤ t := Real.sqrt_nonneg _
  have hs2 : s ^ 2 = y.1 + r := Real.sq_sqrt (by linarith)
  have ht2 : t ^ 2 = y.1 - r := Real.sq_sqrt (by linarith)
  rcases (add_nonneg hs0 ht0).lt_or_eq with hp | hz
  · refine ⟨((s + t) / 2, (s + t)⁻¹ • y.2), ?_⟩
    have hne : s + t ≠ 0 := hp.ne'
    simp only [jmul]
    ext
    · simp only [inner_smul_left, inner_smul_right, real_inner_self_eq_norm_sq, ← hr,
        RCLike.conj_to_real]
      have hrst : r = (s ^ 2 - t ^ 2) / 2 := by rw [hs2, ht2]; ring
      field_simp
      rw [hrst]
      nlinarith [hs2, ht2]
    · simp only [smul_smul, ← add_smul]
      rw [show (s + t) / 2 * (s + t)⁻¹ + (s + t) / 2 * (s + t)⁻¹ = 1 by field_simp; ring, one_smul]
  · have hs' : s = 0 := by linarith
    have ht' : t = 0 := by linarith
    have hr' : r = 0 := by nlinarith
    have hy1 : y.1 = 0 := by nlinarith
    have hy2 : y.2 = 0 := norm_eq_zero.mp hr'
    refine ⟨0, ?_⟩
    ext
    · simp [jmul, hy1]
    · simp [jmul, hy2]

lemma SpinFactor.mem_dual_iff {n : ℕ} (y : SpinFactor n) : y ∈ dual (cone n) ↔ ‖y.2‖ ≤ y.1 := by
  simp only [dual, Set.mem_ofPred_eq, traceInner]
  constructor
  · intro h
    have h1 := h (1, 0) (by rw [mem_cone_iff]; simp)
    have h2 := h (‖y.2‖, -y.2) (by rw [mem_cone_iff]; simp)
    simp only [inner_zero_left, inner_neg_left, real_inner_self_eq_norm_sq] at h1 h2
    rcases (norm_nonneg y.2).lt_or_eq with hp | hz
    · nlinarith
    · rw [← hz]; linarith
  · intro hy k hk
    rw [mem_cone_iff] at hk
    have := neg_le_of_abs_le (abs_real_inner_le_norm k.2 y.2)
    nlinarith [norm_nonneg k.2, norm_nonneg y.2,
      mul_le_mul hk hy (norm_nonneg _) ((norm_nonneg _).trans hk)]

namespace SpinFactor
variable {n : ℕ}

noncomputable def qdet (w : SpinFactor n) : ℝ := w.1 ^ 2 - ‖w.2‖ ^ 2

noncomputable def quadRep (w y : SpinFactor n) : SpinFactor n :=
  (2 * (w.1 * y.1 + inner ℝ w.2 y.2) * w.1 - qdet w * y.1,
    (2 * (w.1 * y.1 + inner ℝ w.2 y.2)) • w.2 + qdet w • y.2)

noncomputable def winv (w : SpinFactor n) : SpinFactor n := (w.1 / qdet w, -(qdet w)⁻¹ • w.2)

lemma qdet_winv (w : SpinFactor n) : qdet (winv w) = (qdet w)⁻¹ := by
  by_cases hd : qdet w = 0
  · have hd2 := hd
    simp only [qdet] at hd2
    simp [qdet, winv, hd2]
  · have hd' := hd
    simp only [qdet, winv, norm_neg, norm_smul, Real.norm_eq_abs, abs_inv, mul_pow, inv_pow, sq_abs,
      div_pow] at hd' ⊢
    field_simp

lemma winv_winv (w : SpinFactor n) (hd : qdet w ≠ 0) : winv (winv w) = w := by
  rw [winv, qdet_winv]
  refine Prod.ext ?_ ?_
  · simp only [winv]; field_simp
  · simp only [winv, inv_inv, smul_smul]
    rw [neg_mul_neg, mul_inv_cancel₀ hd, one_smul]

lemma quadRep_winv (w y : SpinFactor n) (hd : qdet w ≠ 0) :
    quadRep (winv w) (quadRep w y) = y := by
  have hs : (winv w).1 * (quadRep w y).1 + inner ℝ (winv w).2 (quadRep w y).2 =
      w.1 * y.1 + inner ℝ w.2 y.2 := by
    simp only [winv, quadRep, inner_add_right, inner_smul_left, inner_smul_right, inner_neg_left,
      real_inner_self_eq_norm_sq, RCLike.conj_to_real]
    have hq : ‖w.2‖ ^ 2 = w.1 ^ 2 - qdet w := by simp [qdet]
    rw [hq]
    field_simp
    ring
  rw [quadRep, hs, qdet_winv]
  refine Prod.ext ?_ ?_
  · simp only [winv, quadRep]; field_simp; ring
  · simp only [winv, quadRep]
    rw [show (2 * (w.1 * y.1 + inner ℝ w.2 y.2)) • -(qdet w)⁻¹ • w.2 +
        (qdet w)⁻¹ • ((2 * (w.1 * y.1 + inner ℝ w.2 y.2)) • w.2 + qdet w • y.2) =
        ((qdet w)⁻¹ * qdet w) • y.2 by module, inv_mul_cancel₀ hd, one_smul]

noncomputable def quadRepL (w : SpinFactor n) : SpinFactor n →ₗ[ℝ] SpinFactor n where
  toFun := quadRep w
  map_add' x y := by
    refine Prod.ext ?_ ?_
    · simp only [quadRep, Prod.fst_add, Prod.snd_add, inner_add_right]; ring
    · simp only [quadRep, Prod.fst_add, Prod.snd_add, inner_add_right]; module
  map_smul' c x := by
    refine Prod.ext ?_ ?_
    · simp only [quadRep, Prod.smul_fst, Prod.smul_snd, inner_smul_right, smul_eq_mul,
        RingHom.id_apply]; ring
    · simp only [quadRep, Prod.smul_fst, Prod.smul_snd, inner_smul_right, smul_eq_mul,
        RingHom.id_apply]; module

noncomputable def quadRepE (w : SpinFactor n) (hd : qdet w ≠ 0) : SpinFactor n ≃ₗ[ℝ] SpinFactor n :=
  { quadRepL w with
    invFun := quadRep (winv w)
    left_inv := fun y => quadRep_winv w y hd
    right_inv := fun y => by
      have hd' : qdet (winv w) ≠ 0 := by rw [qdet_winv]; exact inv_ne_zero hd
      have := quadRep_winv (winv w) y hd'
      rwa [winv_winv w hd] at this }

lemma quadRep_mem_cone (w y : SpinFactor n) (hy : y ∈ cone n) : quadRep w y ∈ cone n := by
  rw [mem_cone_iff] at hy ⊢
  have hy0 : 0 ≤ y.1 := (norm_nonneg _).trans hy
  set a := inner ℝ w.2 y.2 with ha
  have hab : |a| ≤ ‖w.2‖ * y.1 :=
    (abs_real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left hy (norm_nonneg _))
  have h1 : -(|w.1| * |a|) ≤ w.1 * a := by rw [← abs_mul]; exact neg_abs_le _
  have hz0 : 0 ≤ (quadRep w y).1 := by
    simp only [quadRep, qdet]
    nlinarith [mul_le_mul_of_nonneg_left hab (abs_nonneg w.1), sq_nonneg (|w.1| - ‖w.2‖), sq_abs w.1,
      mul_nonneg hy0 (sq_nonneg (|w.1| - ‖w.2‖))]
  have hQ : (quadRep w y).1 ^ 2 - ‖(quadRep w y).2‖ ^ 2 = qdet w ^ 2 * (y.1 ^ 2 - ‖y.2‖ ^ 2) := by
    simp only [quadRep]
    rw [norm_add_sq_real, norm_smul, norm_smul, inner_smul_left, inner_smul_right,
      Real.norm_eq_abs, Real.norm_eq_abs, mul_pow, mul_pow, sq_abs, sq_abs, ← ha]
    simp only [qdet, RCLike.conj_to_real]
    ring
  have hyq : 0 ≤ y.1 ^ 2 - ‖y.2‖ ^ 2 := by nlinarith [norm_nonneg y.2]
  have : ‖(quadRep w y).2‖ ^ 2 ≤ (quadRep w y).1 ^ 2 := by
    nlinarith [mul_nonneg (sq_nonneg (qdet w)) hyq]
  by_contra hc
  push Not at hc
  nlinarith [norm_nonneg (quadRep w y).2]

lemma quadRep_e (w : SpinFactor n) : quadRep w e = jmul w w := by
  refine Prod.ext ?_ ?_
  · simp only [quadRep, e, jmul, qdet, inner_zero_right, real_inner_self_eq_norm_sq]; ring
  · simp only [quadRep, e, jmul, inner_zero_right, smul_zero]; module

lemma qdet_ne_zero_of_sq (w x : SpinFactor n) (hw : jmul w w = x) (hx : 0 < lam2 x) :
    qdet w ≠ 0 := by
  have h1 : 0 < lam1 x := by
    have := norm_nonneg x.2; simp only [lam1, lam2] at hx ⊢; linarith
  have hpos : 0 < x.1 ^ 2 - ‖x.2‖ ^ 2 := by
    have := mul_pos h1 hx; simp only [lam1, lam2] at this; nlinarith
  have hq : x.1 ^ 2 - ‖x.2‖ ^ 2 = qdet w ^ 2 := by
    subst hw
    simp only [jmul, qdet, real_inner_self_eq_norm_sq]
    rw [← two_smul ℝ (w.1 • w.2), smul_smul, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
    ring
  intro h
  rw [hq, h] at hpos
  norm_num at hpos

lemma image_quadRepE (w : SpinFactor n) (hd : qdet w ≠ 0) : quadRepE w hd '' cone n = cone n := by
  ext z
  constructor
  · rintro ⟨u, hu, rfl⟩; exact quadRep_mem_cone w u hu
  · intro hz
    exact ⟨quadRep (winv w) z, quadRep_mem_cone _ z hz, (quadRepE w hd).apply_symm_apply z⟩

end SpinFactor

lemma norm_sq_two (v : EuclideanSpace ℝ (Fin 2)) : ‖v‖ ^ 2 = v 0 ^ 2 + v 1 ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two]; simp [sq_abs]

open SpinFactor

/-- The cone of squares is self-dual. In the spin factor ℝ ⊕ ℝⁿ, the squares x ∘ x are exactly
the elements with no negative eigenvalue (λ₁, λ₂ = x₀ ± |x̄| both at least 0); this set is the
Lorentz cone |x̄| ≤ x₀; and it equals its own dual under the trace inner product:
K = {x ∘ x} = {x : every λⱼ ≥ 0} = K*. -/
theorem squares_eq_cone_eq_dual (n : ℕ) :
    Set.range (fun x : SpinFactor n => jmul x x) = cone n ∧
      cone n = {x : SpinFactor n | ‖x.2‖ ≤ x.1} ∧
      dual (cone n) = cone n := by
  refine ⟨?_, ?_, ?_⟩
  · ext y
    constructor
    · rintro ⟨x, rfl⟩; exact jmul_self_mem_cone x
    · intro hy; obtain ⟨x, hx⟩ := exists_sqrt y hy; exact ⟨x, hx⟩
  · ext x; exact mem_cone_iff x
  · ext y; rw [mem_dual_iff, mem_cone_iff]

/-- The cone looks the same from every inside point: for any two elements x and y with both
eigenvalues positive, some invertible linear map of the spin factor carries the cone onto itself
and sends x to y. -/
theorem cone_homogeneous {n : ℕ} (x y : SpinFactor n) (hx : 0 < lam2 x) (hy : 0 < lam2 y) :
    ∃ T : SpinFactor n ≃ₗ[ℝ] SpinFactor n, T '' cone n = cone n ∧ T x = y := by
  have hxc : x ∈ cone n := ⟨by have := norm_nonneg x.2; simp only [lam1, lam2] at hx ⊢; linarith, hx.le⟩
  have hyc : y ∈ cone n := ⟨by have := norm_nonneg y.2; simp only [lam1, lam2] at hy ⊢; linarith, hy.le⟩
  obtain ⟨a, ha⟩ := exists_sqrt x hxc
  obtain ⟨b, hb⟩ := exists_sqrt y hyc
  have hda := qdet_ne_zero_of_sq a x ha hx
  have hdb := qdet_ne_zero_of_sq b y hb hy
  refine ⟨(quadRepE a hda).symm.trans (quadRepE b hdb), ?_, ?_⟩
  · ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      show quadRep b (quadRep (winv a) u) ∈ cone n
      exact quadRep_mem_cone _ _ (quadRep_mem_cone _ _ hu)
    · intro hz
      refine ⟨quadRepE a hda ((quadRepE b hdb).symm z), ?_, ?_⟩
      · show quadRep a (quadRep (winv b) z) ∈ cone n
        exact quadRep_mem_cone _ _ (quadRep_mem_cone _ _ hz)
      · show quadRepE b hdb ((quadRepE a hda).symm (quadRepE a hda ((quadRepE b hdb).symm z))) = z
        rw [LinearEquiv.symm_apply_apply, LinearEquiv.apply_symm_apply]
  · have hxe : (quadRepE a hda).symm x = e := by
      rw [LinearEquiv.symm_apply_eq]
      show x = quadRep a e
      rw [quadRep_e, ha]
    rw [LinearEquiv.trans_apply, hxe]
    show quadRep b e = y
    rw [quadRep_e, hb]

/-- The second-order cone and the positive semidefinite cone are two cases of one theory: the map
(x₀, (a, b)) ↦ [[x₀ + a, b], [b, x₀ − a]] turns the spin factor's Jordan product into the
symmetrised matrix product (XY + YX)/2, and an element lies in the Lorentz cone exactly when its
matrix is positive semidefinite. -/
theorem toMatrix_jmul_and_cone_iff_posSemidef (x y : SpinFactor 2) :
    toMatrix (jmul x y) = (1 / 2 : ℝ) • (toMatrix x * toMatrix y + toMatrix y * toMatrix x) ∧
      (x ∈ cone 2 ↔ (toMatrix x).PosSemidef) := by
  refine ⟨?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [toMatrix, jmul, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct,
        Matrix.mul_apply] <;> ring
  · have hn := norm_sq_two x.2
    have hn0 := norm_nonneg x.2
    rw [mem_cone_iff, Matrix.posSemidef_iff_dotProduct_mulVec]
    have hH : (toMatrix x).IsHermitian := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [toMatrix]
    have key : ∀ v : Fin 2 → ℝ, dotProduct (star v) ((toMatrix x).mulVec v) =
        (x.1 + x.2 0) * v 0 ^ 2 + 2 * x.2 1 * v 0 * v 1 + (x.1 - x.2 0) * v 1 ^ 2 := by
      intro v
      simp [toMatrix, dotProduct, Matrix.mulVec, Fin.sum_univ_two]; ring
    constructor
    · intro h
      refine ⟨hH, fun v => ?_⟩
      rw [key]
      have hx0 : 0 ≤ x.1 := hn0.trans h
      have hsq : x.2 0 ^ 2 + x.2 1 ^ 2 ≤ x.1 ^ 2 := by nlinarith
      set a := x.2 0
      set b := x.2 1
      set p := v 0
      set q := v 1
      have hid : (a * (p ^ 2 - q ^ 2) + 2 * b * p * q) ^ 2 + (b * (p ^ 2 - q ^ 2) - 2 * a * p * q) ^ 2
          = (a ^ 2 + b ^ 2) * (p ^ 2 + q ^ 2) ^ 2 := by ring
      have hu : (a * (p ^ 2 - q ^ 2) + 2 * b * p * q) ^ 2 ≤ (x.1 * (p ^ 2 + q ^ 2)) ^ 2 := by
        nlinarith [sq_nonneg (b * (p ^ 2 - q ^ 2) - 2 * a * p * q), sq_nonneg (p ^ 2 + q ^ 2)]
      have hpq : 0 ≤ x.1 * (p ^ 2 + q ^ 2) := by positivity
      have := (abs_le_of_sq_le_sq' hu hpq).1
      nlinarith
    · rintro ⟨-, h⟩
      have h1 := h ![1, 0]
      have h2 := h ![0, 1]
      have h3 := h ![-x.2 1, x.1 + x.2 0]
      have h4 := h ![x.1 - x.2 0, -x.2 1]
      have h5 := h ![1, 1]
      have h6 := h ![1, -1]
      rw [key] at h1 h2 h3 h4 h5 h6
      simp at h1 h2 h3 h4 h5 h6
      have hx0 : 0 ≤ x.1 := by linarith
      have hsq : ‖x.2‖ ^ 2 ≤ x.1 ^ 2 := by
        rw [hn]
        rcases hx0.lt_or_eq with hp | hz
        · nlinarith
        · have ha : x.2 0 = 0 := by linarith
          have hb : x.2 1 = 0 := by rw [← hz, ha] at h5 h6; linarith
          rw [← hz, ha, hb]; norm_num
      exact (abs_le_of_sq_le_sq' hsq hx0).2

-- The element x = (3, (1, 2)) is the covariance table [[4, 2], [2, 2]], trace 6, determinant 4.
example : toMatrix ((3 : ℝ), !₂[(1 : ℝ), 2]) = !![4, 2; 2, 2] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [toMatrix] <;> norm_num
example : (!![4, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 4 := by
  simp [Matrix.det_fin_two]; norm_num
example : (!![4, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).trace = 6 := by
  simp [Matrix.trace_fin_two]; norm_num
-- It is in the cone: 1² + 2² = 5 ≤ 3² = 9, and det x = 9 − 5 = 4.
example : (1 : ℤ) ^ 2 + 2 ^ 2 ≤ 3 ^ 2 ∧ (3 : ℤ) ^ 2 - (1 ^ 2 + 2 ^ 2) = 4 := by norm_num

-- Cayley–Hamilton in the algebra: x ∘ x − 6x + 4e = 0.
example : jmul ((3 : ℝ), !₂[(1 : ℝ), 2]) (3, !₂[1, 2]) - 6 • ((3 : ℝ), !₂[(1 : ℝ), 2]) + 4 • e = 0 := by
  ext i
  · simp [jmul, e, EuclideanSpace.norm_eq, Fin.sum_univ_two]; norm_num
  · fin_cases i <;> simp [jmul, e] <;> norm_num

-- The inverse x⁻¹ = (3, (−1, −2))/4 = (3/4, (−1/4, −1/2)): x ∘ x⁻¹ = e.
example : jmul ((3 : ℝ), !₂[(1 : ℝ), 2]) (3 / 4, !₂[-1 / 4, -1 / 2]) = e := by
  ext i
  · simp [jmul, e, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct]; norm_num
  · fin_cases i <;> simp [jmul, e] <;> norm_num

-- Its matrix is X⁻¹ = [[1/2, −1/2], [−1/2, 1]], the precision matrix.
example : (!![4, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ) * !![1 / 2, -1 / 2; -1 / 2, 1] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> norm_num

-- With y = (2, (1, 0)): x ∘ y is the matrix [[12, 4], [4, 2]], while the ordinary product XY is
-- [[12, 2], [6, 2]], not symmetric.
example : toMatrix (jmul ((3 : ℝ), !₂[(1 : ℝ), 2]) (2, !₂[1, 0])) = !![12, 4; 4, 2] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [toMatrix, jmul, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct] <;>
    norm_num
example : (!![4, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ) * !![3, 0; 0, 1] = !![12, 2; 6, 2] := by
  simp; norm_num

-- P(x^1/2) sends y (det 3) to (7, (21/5, 22/5)), whose det is 12 = 4 × 3.
example : (7 : ℚ) ^ 2 - ((21 / 5) ^ 2 + (22 / 5) ^ 2) = 12 ∧ (2 : ℚ) ^ 2 - 1 ^ 2 = 3 := by norm_num

-- Mistake 1: (1, (1, 2)) has positive coordinates but det 1 − 5 = −4, so it is outside the cone;
-- its matrix [[2, 2], [2, 0]] has determinant −4.
example : (!![2, 2; 2, 0] : Matrix (Fin 2) (Fin 2) ℝ).det = -4 := by
  simp [Matrix.det_fin_two]; norm_num

-- Mistake 2: the entry-by-entry inverse (1/3, (1, 1/2)) gives x ∘ it = (3, (10/3, 13/6)), not e.
example : jmul ((3 : ℝ), !₂[(1 : ℝ), 2]) (1 / 3, !₂[1, 1 / 2]) = (3, !₂[10 / 3, 13 / 6]) := by
  ext i
  · simp [jmul, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct]; norm_num
  · fin_cases i <;> simp [jmul] <;> norm_num

-- Not Euclidean: J = [[0, 1], [−1, 0]] has J J = −I.
example : (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) ℝ) * !![0, 1; -1, 0] = -1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

-- The census: of the 343 integer points (x₀, a, b) in [−3, 3]³, exactly 48 lie in the cone.
example : ((Finset.Icc (-3 : ℤ) 3 ×ˢ Finset.Icc (-3 : ℤ) 3 ×ˢ Finset.Icc (-3 : ℤ) 3).filter
    (fun t => 0 ≤ t.1 ∧ t.2.1 ^ 2 + t.2.2 ^ 2 ≤ t.1 ^ 2)).card = 48 := by decide

#print axioms squares_eq_cone_eq_dual
#print axioms cone_homogeneous
#print axioms toMatrix_jmul_and_cone_iff_posSemidef
#print axioms SpinFactor.mem_cone_iff
#print axioms SpinFactor.jmul_self_mem_cone
#print axioms SpinFactor.exists_sqrt
#print axioms SpinFactor.mem_dual_iff
#print axioms qdet_winv
#print axioms winv_winv
#print axioms quadRep_winv
#print axioms quadRep_mem_cone
#print axioms quadRep_e
#print axioms qdet_ne_zero_of_sq
#print axioms image_quadRepE
#print axioms norm_sq_two
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'squares_eq_cone_eq_dual' depends on axioms: [propext, Classical.choice, Quot.sound]
'cone_homogeneous' depends on axioms: [propext, Classical.choice, Quot.sound]
'toMatrix_jmul_and_cone_iff_posSemidef' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.mem_cone_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.jmul_self_mem_cone' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.exists_sqrt' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.mem_dual_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.qdet_winv' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.winv_winv' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.quadRep_winv' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.quadRep_mem_cone' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.quadRep_e' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.qdet_ne_zero_of_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpinFactor.image_quadRepE' depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_sq_two' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: what are the eigenvalues of (3, (2, 2))? Set `x` to `(3.0, 2.0, 2.0)`. They are 5.828427 and 0.171573, det 1 and the inverse (3, (−2, −2)). The line `x o x - 6 x + 4 e` now reads (3, 0, 0): it still uses det 4, and with det 1 the rule gives zero.
> - Guess first: where does a rim point go? Set `y` to `(5.0, 3.0, 4.0)`, which has det 0. $`P(x^{1/2})`$ sends it to (26, (13.2, 22.4)), det 0 again: rim goes to rim.
> - Guess first: is the rim point (3, (3, 0)) invertible? Set `x` to it. The run stops at the inverse with a division by zero, because $`\lambda_2 = 0`$.
> - Guess first: what if the narrow cone is not narrow? Change `2*k[0]` to `1*k[0]` in mistake 4. The least inner product becomes −1.0000, so z fails the dual test of the Lorentz cone too, and the assert on it stops the run.

---

## The usual mistake

> [!warning]
> **Reading cone membership off the coordinates.** The element (1, (1, 2)) has three positive coordinates, yet it is outside the cone: its eigenvalues are 3.236068 and −1.236068. Membership is a statement about eigenvalues, which mix the coordinates. The same holds for matrices: `[[2, 2], [2, 0]]`, its matrix, has only non-negative entries and a negative eigenvalue.
>
> - **Inverting entry by entry.** (1/3, (1, 1/2)) multiplies $`x`$ to (3, (3.333333, 2.166667)), not $`e`$. The true inverse is (0.75, (−0.25, −0.5)).
> - **Using the ordinary product.** $`XY`$ = `[[12, 2], [6, 2]]` is not symmetric, so it has left the algebra. The Jordan product gives `[[12, 4], [4, 2]]`.
> - **Taking any Jordan algebra as Euclidean.** In all 2-by-2 matrices, `[[0, 1], [-1, 0]]` squares to minus the identity, and the squares stop forming a cone.
> - **Forgetting that self-dual depends on the inner product.** The narrow cone $`x_0 \ge 2\lvert\bar x\rvert`$ is a stretched Lorentz cone, but against the trace inner product its dual also holds (1, (1.5, 0)), which it does not.

---

## Where you meet it in real life

- **Conic solvers.** An interior-point method for second-order cone and semidefinite programs needs, at each step, an inverse, a square root and the condition $`x \circ s`$ = a multiple of $`e`$ for the central path, with $`s`$ the dual point. The Jordan algebra supplies all three once, so one code serves both cone types and their products ([Interior point methods](../../15-Optimization/03-Constrained%20Optimisation/08-interior-point-methods.md)).
- **Risk models.** A 2-by-2 covariance block is valid exactly when its spin-factor point lies in the Lorentz cone. A solver can use this to replace a small semidefinite block by a cheaper cone constraint.
- **Covariance geometry.** The change of units $`P(A)\,Y = AYA`$ is the symmetry of the positive definite matrices. The curved geometry of [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md) is the geometry of this symmetric cone.
- **Special relativity.** The Lorentz cone of $`\mathbb R \oplus \mathbb R^3`$ is the future light cone, the events a signal from the origin can reach. Its determinant $`x_0^2 - \lvert\bar x\rvert^2`$ is the squared proper time, in units where light speed is 1.
- **Quantum mechanics.** Observables are Hermitian matrices, and the Jordan product is their symmetrised product. Jordan, von Neumann and Wigner wrote the 1934 classification for that reason.

> **Say it back**
> A Euclidean Jordan algebra has a symmetric product and an inner product that fits it.
> Every element splits along a Jordan frame, and its eigenvalues give its determinant, inverse and square root.
> The squares are the elements with no negative eigenvalue, and they form a cone.
> That cone is its own dual and looks the same from every inside point, which makes it symmetric.
> Koecher and Vinberg proved these are all the symmetric cones; with the 1934 list, each one is a product of matrix cones, Lorentz cones and the 27-dimensional Albert cone.
> The covariance table `[[4, 2], [2, 2]]` and the spin-factor point (3, (1, 2)) are one element seen in two of them.

---

## What this builds on

- [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md) gives the symmetrised product, the Jordan identity and the Albert algebra; this card adds the inner product, the frame and the cone.
- [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md) gives the positive definite matrices as a curved space with the change of units $`AYA`$, which is this card's map $`P(A)`$.
- [Second-order cone programs](../../15-Optimization/06-Conic%2C%20Quadratic%20and%20Stochastic%20Programs/04-second-order-cone-programs.md) gives the Lorentz cone and conic duality; this card shows the cone is self-dual because it is a cone of squares.
- [Semidefinite programs](../../15-Optimization/06-Conic%2C%20Quadratic%20and%20Stochastic%20Programs/05-semidefinite-programs-and-relaxations.md) gives the positive semidefinite cone and shows that every second-order cone program is a semidefinite program; this card explains why the two share one algebra.

---

## Where this goes next

- [Pre-Lie algebras](11-pre-lie-algebras-and-rooted-trees.md), the next card, drops associativity in a different way: its product is not symmetric, but its commutator is a Lie bracket.

The question this card leaves open: the exponential cone of [Geometric programs](../../15-Optimization/06-Conic%2C%20Quadratic%20and%20Stochastic%20Programs/11-geometric-programming-and-the-exponential-cone.md) is not its own dual, so it is not a symmetric cone and has no Jordan product. The map $`P(w)`$ that gives symmetric cones their matched primal and dual steps has no exact counterpart there; what replaces it?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Jacques Faraut and Adam Korányi, *Analysis on Symmetric Cones*, Oxford University Press, 1994, [doi:10.1093/oso/9780198534778.001.0001](https://doi.org/10.1093/oso/9780198534778.001.0001). The standard text: Jordan frames and the spectral theorem, the Peirce decomposition, the Koecher–Vinberg theorem and the classification.
- Pascual Jordan, John von Neumann and Eugene Wigner, "On an algebraic generalization of the quantum mechanical formalism", *Annals of Mathematics* 35 (1934), 29–64, [doi:10.2307/1968117](https://doi.org/10.2307/1968117). The original list of the simple Euclidean Jordan algebras.
- Leonid Faybusovich, "Euclidean Jordan algebras and interior-point algorithms", *Positivity* 1 (1997), 331–357, [doi:10.1023/A:1009701824047](https://doi.org/10.1023/A:1009701824047). One interior-point method for every symmetric cone, written in Jordan algebra terms.
- Farid Alizadeh and Donald Goldfarb, "Second-order cone programming", *Mathematical Programming* 95 (2003), 3–51, [doi:10.1007/s10107-002-0339-5](https://doi.org/10.1007/s10107-002-0339-5). The spin-factor algebra of the second-order cone, its frames and its use in solvers.
