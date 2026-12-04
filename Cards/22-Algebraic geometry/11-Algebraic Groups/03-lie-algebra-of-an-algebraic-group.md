# The Lie algebra of an algebraic group: tangent vectors at the identity found with dual numbers, so the Lie algebra of SL_n is the matrices of trace zero

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → The Lie algebra of an algebraic group

---

## General Overview

A 2 × 2 matrix with determinant 1 moves the plane without changing any area: a shear such as `[[1, 1], [0, 1]]` slides the unit square into a parallelogram of area 1. These matrices form the group $`\mathrm{SL}_2`$, the **special linear group**. It is cut out of the four entries by one polynomial equation, $`ad - bc = 1`$, so it is an algebraic group ([Linear algebraic groups](01-linear-algebraic-groups.md)).

Start at the identity matrix I and nudge it a little in a direction X, a 2 × 2 matrix. Which directions keep the area? Take X = `[[1, 2], [3, -1]]` and a step of 1/100. The determinant of I + X/100 is 9993/10000: off by 0.07%, which is the square of the step times 7. Take W = `[[1, 2], [3, 0]]` instead, and the determinant is 5047/5000: off by almost 1%, the size of the step itself.

So X keeps the area to first order and W does not. The difference is the **trace**, the sum of the diagonal entries: X has trace 0 and W has trace 1. This card makes "to first order" exact with a **dual number** ε ("epsilon"), a symbol with $`\varepsilon^2 = 0`$. It proves that $`\det(I + \varepsilon X) = 1 + \varepsilon\,\mathrm{tr}\,X`$, so the first-order directions of $`\mathrm{SL}_2`$ are exactly the trace-zero matrices.

Those directions form the **Lie algebra** of the group. They carry a product of their own, the **bracket** $`[X, Y] = XY - YX`$. The Lie algebra turns questions about a curved group into linear algebra: it gives the group's dimension, 3 for $`\mathrm{SL}_2`$, and it shows that a group variety (a group with no hidden repeated factor in its equations, Step 6) over an algebraically closed field has no singular point.

**The Lie algebra of an algebraic group G is the set of matrices X with I + εX in G when ε² = 0; it is a vector space with the bracket XY − YX, for SL_n it is the trace-zero matrices because det(I + εX) = 1 + ε tr X, and by translation it has the group's dimension at every point.**

**What kind of fact this is:** a definition (the Lie algebra as the points over the identity with ε² = 0) and theorems proved on this card in Why it works: the trace and skew formulas, the bracket as a commutator, and the smoothness of a group variety. One input, that every variety has a smooth point, is stated with its source on [Smooth and singular points](../02-Affine%20and%20Projective%20Varieties/08-smooth-and-singular-points.md).

<p align="center"><img src="../figures/lie-algebra-of-an-algebraic-group.svg" alt="The circle x squared plus y squared equals 1, to scale, real points only, standing for the rotation group SO_2. At the identity (1, 0) a red arrow points straight up along the tangent line, labelled J, direction (0, 1). At g = (3/5, 4/5) a red arrow points along the tangent there, labelled gJ, direction (-4/5, 3/5)." width="420"></p>

Drawn to scale, real points only. The circle is the rotation group $`\mathrm{SO}_2`$: the matrices `[[x, -y], [y, x]]` with $`x^2 + y^2 = 1`$. Its Lie algebra is the vertical tangent line at I, spanned by J = `[[0, -1], [1, 0]]`. Multiplying by the rotation g carries that line onto the tangent line at g. This is why one tangent space decides all the others.

---

## The formula

Notation first, in words. The field k is ℚ, the rationals, unless a line names $`\mathbb{F}_p`$, the whole numbers modulo a prime p, or an algebraically closed field such as ℂ. Earlier cards give these:

- An **affine group scheme** G over k gives, for every k-algebra R (a ring holding k), a group G(R) of matrices with entries in R that satisfy G's equations ([Group schemes](02-group-schemes-and-the-functor-of-points.md)). That card already calls the kernel below the tangent space $`T_1 G`$; it writes the dual symbol e, which here names a matrix, so this card writes ε. That card's other ε, the counit, does not appear here.
- The **dual numbers** $`k[\varepsilon]`$ are the numbers $`a + b\varepsilon`$ with $`\varepsilon^2 = 0`$ ([Dimension and tangent space](../02-Affine%20and%20Projective%20Varieties/07-dimension-and-tangent-spaces.md)).

New on this card: the **Lie algebra** $`\mathrm{Lie}(G)`$, also written $`\mathfrak{g}`$, with $`\mathfrak{gl}_n`$, $`\mathfrak{sl}_n`$ and $`\mathfrak{o}_n`$ for the named groups; the **bracket** $`[X, Y]`$; and the **adjoint action** $`\mathrm{Ad}(g)X = gXg^{-1}`$ (Step 5).

The definition sends ε to 0 and keeps what lands on the identity:

```math
\mathrm{Lie}(G) = \ker\big(G(k[\varepsilon]) \to G(k)\big) = \{\, X : I + \varepsilon X \in G(k[\varepsilon]) \,\}, \qquad [X, Y] = XY - YX
```

**Read it aloud:** the Lie algebra is every matrix X for which I plus ε times X satisfies the group's equations when ε squared is zero; the bracket of two of them is XY minus YX.

The two worked groups:

```math
\det(I + \varepsilon X) = 1 + \varepsilon\,\mathrm{tr}\,X, \qquad (I + \varepsilon X)^{T}(I + \varepsilon X) = I + \varepsilon\,(X^{T} + X)
```

**Read it aloud:** the determinant of I plus εX is one plus ε times the trace of X; and I plus εX, transposed and multiplied by itself, is I plus ε times X-transpose plus X.

So $`\mathfrak{sl}_n`$ is the trace-zero matrices, of dimension $`n^2 - 1`$. The **orthogonal group** $`\mathrm{O}_n`$ is the matrices with $`g^T g = I`$, and $`\mathfrak{o}_n`$ is the **skew** matrices, $`X^T = -X`$, of dimension $`n(n - 1)/2`$. For $`\mathrm{SL}_2`$, $`\det(I + \varepsilon X) = (1 + \varepsilon a)(1 + \varepsilon d) - \varepsilon^2 bc = 1 + \varepsilon(a + d)`$: the condition a + d = 0 leaves 3 free entries.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$; $`p`$ | the field; its characteristic, the prime with p · 1 = 0 | ℚ; $`\mathbb{F}_2`$, $`\mathbb{F}_3`$, $`\mathbb{F}_5`$ where named | small p brings the warnings of Step 7 |
| $`\varepsilon`$; $`\eta`$ | dual symbols with $`\varepsilon^2 = \eta^2 = 0`$ ("eps", "eta" in the code) | $`\det(I + \varepsilon X) = 1 + 0\varepsilon`$ | — |
| $`G`$; $`G(R)`$; $`\mathrm{GL}_n`$, $`\mathrm{SL}_n`$, $`\mathrm{O}_n`$, $`\mathrm{SO}_2`$; $`B`$, $`T`$ | the algebraic group; its points with entries in R; the invertible, determinant-1, orthogonal and rotation matrices; the upper triangular and diagonal subgroups of $`\mathrm{GL}_2`$ | $`\mathrm{SL}_2`$, $`\mathrm{O}_2`$, $`\mathrm{GL}_2`$ | — |
| $`\mathrm{Lie}(G)`$, $`\mathfrak{g}`$; $`\mathfrak{gl}_n`$, $`\mathfrak{sl}_n`$, $`\mathfrak{o}_n`$ | the Lie algebra; the ones of $`\mathrm{GL}_n`$ (all matrices), $`\mathrm{SL}_n`$ and $`\mathrm{O}_n`$ | trace zero, dimension 3; skew, dimension 1 | larger n, dimension $`n^2 - 1`$ |
| $`I`$; $`n`$; $`X`$, $`Y`$, $`Z`$; $`W`$, $`S`$ | identity matrix; its size; members of a Lie algebra; a matrix outside it, a trace-zero matrix misused | X = `[[1, 2], [3, -1]]`; W = `[[1, 2], [3, 0]]`; S = `[[0, 1], [1, 0]]` | — |
| $`\mathrm{tr}\,X`$; $`\det`$; $`x_{ii}`$; $`a, b, c, d`$ | trace, the diagonal sum; determinant; diagonal entries of X; the entries of a 2 × 2 matrix, row by row | tr X = 0, tr W = 1 | trace 1 puts $`\det = 1 + \varepsilon`$ |
| $`h`$, $`e`$, $`f`$ | the standard basis of $`\mathfrak{sl}_2`$ (e here is a matrix, not Euler's number) | `[[1, 0], [0, -1]]`, `[[0, 1], [0, 0]]`, `[[0, 0], [1, 0]]` | — |
| $`[X, Y]`$ | the bracket XY − YX | [h, e] = 2e, [e, f] = h | — |
| $`\mathrm{Ad}(g)`$; $`\mathrm{ad}(Y)`$; $`t`$ | conjugation by g; its first-order part, $`[Y, \cdot\,]`$; the entry of diag(t, 1/t), or a step size | ad(h) scales e, h, f by 2, 0, −2 | — |
| $`J`$; $`g`$, $`g'`$; $`u`$ | the generator of $`\mathfrak{so}_2`$; group elements, in the figure a rotation; the shear | J = `[[0, -1], [1, 0]]`; g = `[[3/5, -4/5], [4/5, 3/5]]`; u = `[[1, 1], [0, 1]]` | — |
| $`\mu_2`$; $`C`$; $`i`$ | the group $`x^2 = 1`$; the curve $`y = x^3`$ as a group in characteristic 3; a square root of −1 in $`\mathbb{F}_9`$ | 1 point and Lie dimension 1 over $`\mathbb{F}_2`$; (i, 2i) on C | — |
| $`\mathrm{dim}\, G`$; $`T_P G`$ | the group's dimension; its tangent space at a point P | 3 for $`\mathrm{SL}_2`$; 27 directions at each point over $`\mathbb{F}_3`$ | — |

### When it holds

- **G must be given by its equations over k, as a group scheme.** The definition reads the equations at entries in $`k[\varepsilon]`$. A set of points with no equations has no ε-points, and so no Lie algebra.
- **The skew answer needs characteristic not 2.** Over $`\mathbb{F}_2`$, $`-1 = 1`$, so $`X^T + X = 0`$ says X is symmetric. The count of solutions is 8, not 2: the equations $`g^T g = I`$ then define a group scheme that is not smooth.
- **"Lie dimension equals group dimension" needs a reduced group**, one whose equations generate their own vanishing ideal. The scheme $`x^2 = 1`$ over $`\mathbb{F}_2`$ is $`(x - 1)^2 = 0`$: one point, but a Lie algebra of dimension 1.
- **The smoothness proof needs an algebraically closed field.** It moves a smooth point to every other point by a group element, so the group must have enough points. Over a field that is not perfect, a reduced group scheme can still be singular (Milne, in Sources).
- **The Lie algebra decides connected subgroups only in characteristic 0.** In characteristic 3 two different curves through the origin of the plane are subgroups with one Lie algebra (Step 7).

---

## Why it works

### Step 0: a first-order step out of the identity is a point over the dual numbers

A tangent direction at the identity is a step "I + small X" that satisfies the group's equations to first order. With $`\varepsilon^2 = 0`$ only the linear part of each equation survives, so a point of $`G(k[\varepsilon])`$ that becomes I when ε is set to 0 is exactly such a step. What is new for a group is that these steps can be multiplied.

### Step 1: the steps form a vector space

Multiplying two steps adds their directions, because the cross term carries $`\varepsilon^2`$:

```math
(I + \varepsilon X)(I + \varepsilon Y) = I + \varepsilon(X + Y) + \varepsilon^2 XY = I + \varepsilon(X + Y)
```

**Read it aloud:** one step times another is the step in the sum direction, since ε squared kills the product XY.

Scaling works too. For a number c, sending ε to cε is a ring map from $`k[\varepsilon]`$ to itself, and ring maps carry points of G to points of G. So $`I + \varepsilon cX`$ is in G whenever $`I + \varepsilon X`$ is. The inverse of $`I + \varepsilon X`$ is $`I - \varepsilon X`$.

### Step 2: the determinant to first order is the trace

Expand $`\det(I + \varepsilon X)`$ as a sum over permutations, one entry from each row and column. Every entry off the diagonal is ε times a number. A permutation other than the identity uses at least two off-diagonal entries, so its term has $`\varepsilon^2`$ and vanishes. Only the diagonal product is left:

```math
\det(I + \varepsilon X) = (1 + \varepsilon x_{11})(1 + \varepsilon x_{22}) \cdots (1 + \varepsilon x_{nn}) = 1 + \varepsilon\,(x_{11} + \dots + x_{nn})
```

**Read it aloud:** the determinant of I plus εX is the product of the diagonal entries, which to first order is one plus ε times their sum, the trace.

So $`I + \varepsilon X`$ lies in $`\mathrm{SL}_n`$ exactly when tr X = 0. The trace-zero matrices have one linear condition on $`n^2`$ entries, so $`\dim \mathfrak{sl}_n = n^2 - 1`$: 3 for n = 2, 8 for n = 3. For $`\mathrm{GL}_n`$, the invertible matrices, $`1 + \varepsilon\,\mathrm{tr}\,X`$ is always invertible, with inverse $`1 - \varepsilon\,\mathrm{tr}\,X`$. So $`\mathfrak{gl}_n`$ is every matrix.

The Jacobian road gives the same answer ([Smooth and singular points](../02-Affine%20and%20Projective%20Varieties/08-smooth-and-singular-points.md)). The gradient of $`ad - bc - 1`$ is (d, −c, −b, a), which at I is (1, 0, 0, 1). Its kernel is a + d = 0, of dimension 4 − 1 = 3.

### Step 3: the orthogonal group gives skew matrices

The orthogonal group keeps lengths: $`g^T g = I`$. Put in a step:

```math
(I + \varepsilon X)^{T}(I + \varepsilon X) = I + \varepsilon X^{T} + \varepsilon X + \varepsilon^2 X^{T} X = I + \varepsilon\,(X^{T} + X)
```

So X is in $`\mathfrak{o}_n`$ when $`X^T = -X`$. A skew matrix has zeros on the diagonal when 2 is invertible (characteristic not 2), and its entries above the diagonal fix those below. That leaves $`n(n - 1)/2`$ free entries: 1 for $`\mathrm{O}_2`$, the multiples of J, and 3 for $`\mathrm{O}_3`$, the three axes of rotation in space.

### Step 4: the bracket is the commutator of two steps

The commutator of two group elements, $`g g' g^{-1} g'^{-1}`$, measures how far they fail to commute. Use two independent dual symbols, with $`\varepsilon^2 = \eta^2 = 0`$ but $`\varepsilon\eta \neq 0`$. Take $`g = I + \varepsilon X`$ and $`g' = I + \eta Y`$. Their inverses are $`I - \varepsilon X`$ and $`I - \eta Y`$. Multiply out, dropping every $`\varepsilon^2`$ and $`\eta^2`$:

```math
(I + \varepsilon X)(I + \eta Y)(I - \varepsilon X)(I - \eta Y) = I + \varepsilon\eta\,(XY - YX)
```

**Read it aloud:** the commutator of a step in direction X with a step in direction Y is I plus ε times η times XY minus YX.

The first-order terms cancel in pairs, $`\varepsilon X`$ against $`-\varepsilon X`$. What is left is the second-order mixed term, and it defines the bracket. For $`\mathfrak{sl}_2`$:

```math
[h, e] = 2e, \qquad [h, f] = -2f, \qquad [e, f] = h
```

The bracket stays inside the Lie algebra. For matrices, $`\mathrm{tr}(XY) = \mathrm{tr}(YX)`$, so every bracket has trace 0 even when X and Y do not ([Matrix multiplication](../../03-Algebra/04-Matrices/03-matrix-multiplication.md)). For any G there is a cleaner reason, in the fold.

<details>
<summary>Why the bracket of two members of Lie(G) is in Lie(G), for every G</summary>

The commutator of two points of $`G(k[\varepsilon, \eta])`$ is again a point of that group. It equals $`I + \varepsilon\eta Z`$ with $`Z = XY - YX`$, so its entries lie in the subring of numbers $`a + b\,\varepsilon\eta`$.

That subring is a copy of $`k[\varepsilon]`$, since $`(\varepsilon\eta)^2 = 0`$. G's equations have coefficients in k, so evaluating them in the subring or in the whole ring gives the same values. So $`I + \varepsilon Z`$ satisfies G's equations over $`k[\varepsilon]`$, and Z is in Lie(G).

</details>

A **Lie algebra** is a vector space with a bracket that is bilinear (it distributes over sums and scales), satisfies $`[X, X] = 0`$, and satisfies the **Jacobi identity**:

```math
[X, [Y, Z]] + [Y, [Z, X]] + [Z, [X, Y]] = 0
```

**Read it aloud:** bracket X with the bracket of Y and Z, add the two cyclic shifts, and the total is zero.

<details>
<summary>Proof of the Jacobi identity for the bracket XY − YX</summary>

Expand the first term: $`[X, [Y, Z]] = XYZ - XZY - YZX + ZYX`$. The other two are the same with the letters shifted X → Y → Z → X:

$`\displaystyle [Y, [Z, X]] = YZX - YXZ - ZXY + XZY, \qquad [Z, [X, Y]] = ZXY - ZYX - XYZ + YXZ`$

Each of the six products of three letters appears once with + and once with −, so the twelve terms cancel. Antisymmetry is shorter: $`[X, X] = XX - XX = 0`$, and expanding $`[X + Y, X + Y] = 0`$ gives $`[X, Y] = -[Y, X]`$.

</details>

### Step 5: the group acts on its own Lie algebra

Conjugating a step by a group element gives another step over I: $`g(I + \varepsilon X)g^{-1} = I + \varepsilon\,gXg^{-1}`$. This linear action is the **adjoint representation** $`\mathrm{Ad}(g)X = gXg^{-1}`$. For the shear u = `[[1, 1], [0, 1]]`, $`\mathrm{Ad}(u)h`$ = `[[1, -2], [0, -1]]` = h − 2e, still of trace 0.

Its first-order part is the bracket. With $`g = I + \varepsilon Y`$:

```math
(I + \varepsilon Y)\,X\,(I - \varepsilon Y) = X + \varepsilon\,(YX - XY) = X + \varepsilon\,[Y, X]
```

So $`\mathrm{ad}(Y)X = [Y, X]`$. For Y = h it scales e by 2, h by 0 and f by −2. The diagonal group $`\mathrm{diag}(t, 1/t)`$ explains these numbers: it sends e to $`t^2 e`$ and f to $`t^{-2} f`$. At $`t = 1 + \varepsilon`$, $`t^2 = 1 + 2\varepsilon`$, which gives the 2. The nonzero scaling numbers, 2 and −2, are the roots of $`\mathrm{SL}_2`$ (the 0 belongs to h itself), which [Tori](06-tori-characters-and-cocharacters.md) and [Root data](09-root-data-and-reductive-groups.md) build on.

### Step 6: translation makes every point look like the identity

A **group variety** is an algebraic group whose equations generate their own vanishing ideal: it is **reduced**, with none of the fuzz of Step 7.

**Theorem.** A group variety G over an algebraically closed field k is smooth: every point is smooth, and $`\dim \mathrm{Lie}(G) = \dim G`$.

Left multiplication by a point g, $`x \mapsto gx`$, is a map of varieties given by polynomials. Multiplication by $`g^{-1}`$ undoes it, so it is an isomorphism. An isomorphism carries smooth points to smooth points. Every variety has a smooth point, and in fact a dense open set of them ([Smooth and singular points](../02-Affine%20and%20Projective%20Varieties/08-smooth-and-singular-points.md)). Call one $`x_0`$. Any other point y is $`(yx_0^{-1})\,x_0`$, the image of $`x_0`$ under multiplication by $`yx_0^{-1}`$. So y is smooth too.

At a smooth point the tangent space has the variety's dimension, and at I that tangent space is Lie(G). In dual numbers, translation reads: $`g + \varepsilon X`$ is in G exactly when $`I + \varepsilon\,g^{-1}X`$ is. So $`T_g G = g \cdot \mathrm{Lie}(G)`$.

Over $`\mathbb{F}_3`$, $`\mathrm{SL}_2`$ has 24 points. At each one, three counts agree: 27 = $`3^3`$ matrices X put $`g + \varepsilon X`$ in the group, those 27 are g times $`\mathfrak{sl}_2`$, and they are the kernel of the gradient (d, −c, −b, a). Over $`\mathbb{F}_5`$: 120 points, 125 = $`5^3`$ directions at each. Three directions everywhere; the dimension is 3.

### Step 7: the warnings of characteristic p

A field has **characteristic p** when p · 1 = 0 in it, for a prime p. Two things fail there.

- **A group scheme can be fatter than its points.** The square roots of 1, $`\mu_2`$, have one point over $`\mathbb{F}_2`$ but a tangent line, since $`(1 + b\varepsilon)^2 = 1`$ for both b ([Group schemes](02-group-schemes-and-the-functor-of-points.md)). Over $`\mathbb{F}_3`$ they have 2 points and Lie dimension 0. Such a group, like the kernel $`\mu_p`$ of the **Frobenius map** $`x \mapsto x^p`$, is not reduced, so Step 6 does not apply.
- **The Lie algebra does not decide connected subgroups.** In characteristic 3, cubing adds: $`(s + t)^3 = s^3 + t^3`$, since the middle coefficients are 3. So the curve C: $`y = x^3`$ is a subgroup of the plane under addition, connected and smooth. The code checks all 81 pairs over $`\mathbb{F}_9`$, the field of 9 elements. Its first-order points $`(a\varepsilon, b\varepsilon)`$ need $`b\varepsilon = a^3\varepsilon^3 = 0`$, so b = 0. That is the Lie algebra of the x-axis too. Yet C and the x-axis are different groups: C holds (i, 2i), where $`i^2 = -1`$. Over ℤ, $`(1 + 1)^3 = 8`$ and $`1^3 + 1^3 = 2`$, so C is no subgroup in characteristic 0.

In characteristic 0 neither failure happens. Cartier's theorem, stated on the Group schemes card, makes every group scheme of finite type smooth (Waterhouse, chapter 11). Two connected subgroups with the same Lie algebra are then equal (Humphreys, chapter V).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| area after a 1/100 step along X | (1 + t)(1 − t) − 6t² at t = 1/100 | 9993/10000 |
| area after a 1/100 step along W | (1 + t) − 6t² at t = 1/100 | 5047/5000 |
| determinant over the dual numbers | $`(1 + \varepsilon)(1 - \varepsilon) - 6\varepsilon^2`$ | $`1 + 0\varepsilon`$: X is in $`\mathfrak{sl}_2`$ |
| the condition for $`\mathfrak{sl}_2`$ | $`(1 + \varepsilon a)(1 + \varepsilon d) - \varepsilon^2 bc`$ | $`1 + \varepsilon(a + d)`$, so a + d = 0 |
| dimension | 4 entries, 1 condition | **3**, and 27 = $`3^3`$ over $`\mathbb{F}_3`$ |
| [h, e] | he − eh | `[[0, 2], [0, 0]]` = **2e** |
| [e, f] | ef − fe | `[[1, 0], [0, -1]]` = h |
| $`\mathfrak{o}_2`$ | $`X^T + X = 0`$ leaves X = b·J | dimension **1** |
| $`\mu_2`$ over $`\mathbb{F}_2`$ | $`(1 + b\varepsilon)^2 = 1 + 2b\varepsilon = 1`$ for b = 0, 1 | 1 point, Lie dimension **1** |

The area-keeping directions out of the identity are the trace-zero matrices, three independent ones: a 1% step along one loses only 0.07%. The last row is the warning: in characteristic 2 a group with one point can have a tangent line.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Use a trace-zero matrix as a group element | S = `[[0, 1], [1, 0]]`: det(I + S) = 0, not 1 | Lie(G) holds directions, not group elements; only $`I + \varepsilon S`$ is in the group |
| Take the product XY as the bracket | h h = I, trace 2, outside $`\mathfrak{sl}_2`$ | the product of two trace-zero matrices need not have trace 0; XY − YX always does |
| Read $`\mathfrak{o}_2`$ as skew over $`\mathbb{F}_2`$ | 8 = $`2^3`$ solutions, not 2 | in characteristic 2, $`X^T + X = 0`$ means symmetric |
| Read the group dimension off the Lie algebra of $`\mu_2`$ over $`\mathbb{F}_2`$ | Lie dimension 1 for 1 point | $`x^2 - 1 = (x - 1)^2`$ there: the scheme is not reduced, so Step 6 fails |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. A number in $`k[\varepsilon, \eta]`$ is four whole-number coefficients, of 1, ε, η and εη; all arithmetic is exact, in ℤ or modulo a small prime. The scripts take six roads:

1. **The trace formula:** $`\det(I + \varepsilon Y)`$ by Laplace expansion in dual numbers, against $`1 + \varepsilon\,\mathrm{tr}\,Y`$, for every 2 × 2 matrix over $`\mathbb{F}_5`$ and every 3 × 3 matrix over $`\mathbb{F}_3`$.
2. **Counting:** the X with $`\det(I + \varepsilon X) = 1`$ over $`\mathbb{F}_p`$, against $`p^{n^2 - 1}`$.
3. **The Jacobian:** the kernel of the gradient (d, −c, −b, a), at I and at every point of $`\mathrm{SL}_2(\mathbb{F}_p)`$.
4. **The bracket two ways:** the group commutator in $`\mathbb{Z}[\varepsilon, \eta]`$, against the matrix XY − YX, on 25 pairs; then antisymmetry and Jacobi on 125 triples.
5. **Translation:** at every point g of $`\mathrm{SL}_2(\mathbb{F}_3)`$ and $`\mathrm{SL}_2(\mathbb{F}_5)`$, the dual-number tangent set against g times $`\mathfrak{sl}_2`$ and against road 3.
6. **The orthogonal group:** the dual-number solutions against the skew matrices, found separately.

### Python

```python
# The Lie algebra of an algebraic group -- the check behind the card.  Nothing
# is imported.  A number in k[eps, eta], with eps^2 = eta^2 = 0, is a list of
# four coefficients, of 1, eps, eta and eps eta; a dual number a + b eps uses
# the first two.
# All arithmetic is in whole numbers, or mod a prime p when p is not 0: exact.
def red(a, p): return [x % p for x in a] if p else list(a)
def add(a, b, p=0): return red([x + y for x, y in zip(a, b)], p)
def mul(a, b, p=0):
    return red([a[0] * b[0], a[0] * b[1] + a[1] * b[0], a[0] * b[2] + a[2] * b[0],
                a[0] * b[3] + a[1] * b[2] + a[2] * b[1] + a[3] * b[0]], p)
def det(M, p=0):                              # Laplace expansion along the top row
    if len(M) == 1: return M[0][0]
    out = [0, 0, 0, 0]
    for j in range(len(M)):
        t = mul(M[0][j], det([r[:j] + r[j + 1:] for r in M[1:]], p), p)
        out = add(out, t if j % 2 == 0 else [-x for x in t], p)
    return out
def mm(A, B, p=0):                            # matrix product, entries in k[eps, eta]
    n = len(A)
    out = [[[0] * 4 for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(n):
            for k in range(n): out[i][j] = add(out[i][j], mul(A[i][k], B[k][j], p), p)
    return out
def lift(G, X, s=1, p=0):                     # G + eps X (s = 1) or G + eta X (s = 2)
    return [[red([G[i][j]] + [X[i][j] if s == t else 0 for t in (1, 2, 3)], p)
             for j in range(len(G))] for i in range(len(G))]
def part(M, s): return [[x[s] for x in r] for r in M]
def tp(M): return [list(r) for r in zip(*M)]
def ident(n): return [[int(i == j) for j in range(n)] for i in range(n)]
def imul(A, B, p=0): return part(mm(lift(A, A, 0, p), lift(B, B, 0, p), p), 0)
def neg(A): return [[-x for x in r] for r in A]
def br(A, B): return [[x - y for x, y in zip(r, s)] for r, s in zip(imul(A, B), imul(B, A))]
def tr(A): return sum(A[i][i] for i in range(len(A)))
def gcd(a, b): return gcd(b, a % b) if b else abs(a)
def mats(n, p): return [[[k // p ** (n * i + j) % p for j in range(n)] for i in range(n)] for k in range(p ** (n * n))]
def tangents(G, p):                           # every X with det(G + eps X) = 1 in F_p[eps]
    return [X for X in mats(len(G), p) if det(lift(G, X, 1, p), p) == [1, 0, 0, 0]]
def by_group(A, B):                           # the group commutator in Z[eps, eta]
    g, gi, h, hi = lift(I2, A, 1), lift(I2, neg(A), 1), lift(I2, B, 2), lift(I2, neg(B), 2)
    assert part(mm(g, gi), 0) == I2 and part(mm(g, gi), 1) == Z2      # I - eps A undoes I + eps A
    c = mm(mm(mm(g, h), gi), hi)
    assert part(c, 0) == I2 and part(c, 1) == Z2 and part(c, 2) == Z2
    return part(c, 3)
I2, Z2 = ident(2), [[0, 0], [0, 0]]
X, W, S = [[1, 2], [3, -1]], [[1, 2], [3, 0]], [[0, 1], [1, 0]]
H, E, F = [[1, 0], [0, -1]], [[0, 1], [0, 0]], [[0, 0], [1, 0]]
print("field: Q, exact, unless F_p is named; eps and eta are dual symbols, eps^2 = eta^2 = 0")
for name, Y in (("X", X), ("W", W)):
    big = [[100 * I2[i][j] + Y[i][j] for j in range(2)] for i in range(2)]
    d, num = det(lift(I2, Y)), det(lift(big, Y, 0))[0]
    print(f"{name} = {Y}, trace {tr(Y)}: det(I + {name}/100) = {num // gcd(num, 10000)}/{10000 // gcd(num, 10000)};"
          f" det(I + eps {name}) = {d[0]} + {d[1]} eps")
print("-- Lie(SL_n): three roads --")
same = all(det(lift(ident(n), Y, 1, p), p)[:2] == [1, tr(Y) % p] for n, p in ((2, 5), (3, 3)) for Y in mats(n, p))
print(f"road 1, det(I + eps Y) = 1 + eps tr Y for all 625 Y over F_5 and all 19683 3x3 Y over F_3: {'yes' if same else 'no'}")
counts = [(n, p, len(tangents(ident(n), p))) for n, p in ((2, 3), (2, 5), (3, 3))]
print("road 2, dual-number count at I: " + "; ".join(f"SL_{n} over F_{p}: {c}" for n, p, c in counts))
grad = [I2[1][1], -I2[1][0], -I2[0][1], I2[0][0]]           # d(ad - bc) = (d, -c, -b, a)
ker = sum(1 for Y in mats(2, 3) if (grad[0] * Y[0][0] + grad[1] * Y[0][1] + grad[2] * Y[1][0] + grad[3] * Y[1][1]) % 3 == 0)
dim = next(k for k in range(5) if 3 ** k == ker)
print(f"road 3, gradient of ad - bc at I: {grad}; its kernel over F_3 has {ker} = 3^{dim} members, so rank {4 - dim} and dimension {dim}")
print("-- the bracket, from the group commutator in Q[eps, eta] --")
for (a, A), (b, B) in ((("h", H), ("e", E)), (("h", H), ("f", F)), (("e", E), ("f", F))):
    print(f"[{a}, {b}]: commutator gives I + eps eta {by_group(A, B)}; {a}{b} - {b}{a} = {br(A, B)}")
T = [H, E, F, X, W]
agree = all(by_group(A, B) == br(A, B) for A in T for B in T)
anti = all(br(A, B) == neg(br(B, A)) and br(A, A) == Z2 for A in T for B in T)
jac = all(all(x == 0 for r in [[u + v + w for u, v, w in zip(*rows)] for rows in
          zip(br(A, br(B, C)), br(B, br(C, A)), br(C, br(A, B)))] for x in r) for A in T for B in T for C in T)
traces = sorted({tr(br(A, B)) for A in T for B in T})
print(f"5 test matrices h, e, f, X, W: commutator = XY - YX on all 25 pairs: {'yes' if agree else 'no'}")
print(f"antisymmetry: {'yes' if anti else 'no'}; Jacobi on all 125 triples: {'yes' if jac else 'no'}; traces of brackets: {traces}")
SH, SI = [[1, 1], [0, 1]], [[1, -1], [0, 1]]
print(f"adjoint: Ad(shear) h = {imul(imul(SH, H), SI)}, trace {tr(imul(imul(SH, H), SI))}")
ads = [part(mm(mm(lift(I2, H), lift(Y, Y, 0)), lift(I2, neg(H))), 1) for Y in (E, H, F)]
print(f"(I + eps h) Y (I - eps h), eps part, for Y = e, h, f: {ads[0]}, {ads[1]}, {ads[2]}: ad(h) = "
      f"{ads[0][0][1]}, {ads[1][0][0]}, {ads[2][1][0]} times Y")
print("-- Lie(O_n): (I + eps Y)^T (I + eps Y) = I + eps (Y^T + Y) --")
orth = {}
for n, p in ((2, 3), (2, 5), (3, 3), (2, 2)):
    sols = [Y for Y in mats(n, p) if mm(tp(lift(ident(n), Y, 1, p)), lift(ident(n), Y, 1, p), p) == lift(ident(n), ident(n), 0, p)]
    skew = [Y for Y in mats(n, p) if all((Y[i][j] + Y[j][i]) % p == 0 for i in range(n) for j in range(n))]
    orth[(n, p)] = len(sols) if sols == skew else -1
print("dual-number count = count of Y with Y^T = -Y: " + "; ".join(f"O_{n} over F_{p}: {c}" for (n, p), c in orth.items()))
naive = sum(1 for Y in mats(2, 2) if Y[0][0] == Y[1][1] == 0 and (Y[0][1] + Y[1][0]) % 2 == 0)
print(f"O_2 over F_2, skew with zero diagonal (the multiples of J): {naive}, against {orth[(2, 2)]} dual-number solutions")
print("-- smooth by translation: every point of SL_2(F_p) looks like I --")
smooth = []
for p in (3, 5):
    pts = [G for G in mats(2, p) if det(lift(G, G, 0, p), p)[0] == 1]
    sl = tangents(I2, p)
    ok = all(sorted(tangents(G, p)) == sorted(imul(G, Y, p) for Y in sl) == sorted(
        Y for Y in mats(2, p) if (G[1][1] * Y[0][0] - G[1][0] * Y[0][1] - G[0][1] * Y[1][0] + G[0][0] * Y[1][1]) % p == 0)
        for G in pts)
    smooth.append((len(pts), len(sl), ok))
    print(f"SL_2(F_{p}): {len(pts)} points; at each, dual count = G times sl_2 = gradient kernel, {len(sl)} directions: {'yes' if ok else 'no'}")
G5, J = [[3, -4], [4, 3]], [[0, -1], [1, 0]]
GJ = imul(G5, J)
on = mm(tp(lift(G5, GJ)), lift(G5, GJ)) == lift([[25, 0], [0, 25]], Z2, 0)
print(f"figure, circle radius 1; I = (1, 0) tangent (0, 1); g = ({G5[0][0]}/5, {G5[1][0]}/5) tangent ({GJ[0][0]}/5, {GJ[1][0]}/5); gJ tangent: {'yes' if on else 'no'}")
print("-- characteristic p --")
mu = {}
for p in (2, 3):
    sq = [(a, b) for a in range(p) for b in range(p) if mul([a, b, 0, 0], [a, b, 0, 0], p) == [1, 0, 0, 0]]
    mu[p] = (sorted({a for a, b in sq}), sum(1 for a, b in sq if a == 1))
    print(f"mu_2 over F_{p}: points {mu[p][0]}; solutions 1 + b eps: {mu[p][1]}")
def f9(s, t): return [(s[0] * t[0] - s[1] * t[1]) % 3, (s[0] * t[1] + s[1] * t[0]) % 3]   # F_9 = F_3[i], i^2 = -1
def cube(t): return f9(f9(t, t), t)
F9 = [[a, b] for a in range(3) for b in range(3)]
addit = all(cube([(s[0] + t[0]) % 3, (s[1] + t[1]) % 3]) == [(x + y) % 3 for x, y in zip(cube(s), cube(t))] for s in F9 for t in F9)
axis = [(a, b) for a in range(3) for b in range(3) if [0, b, 0, 0] == [0] * 4]
tang = [(a, b) for a in range(3) for b in range(3) if add([0, b, 0, 0], [-x for x in mul(mul([0, a, 0, 0], [0, a, 0, 0]), [0, a, 0, 0])], 3) == [0] * 4]
print(f"C = (t, t^3) in F_9^2 closed under +: {'yes' if addit else 'no'} (81 pairs); over Z (1 + 1)^3 = {2 ** 3}, 1^3 + 1^3 = 2")
print(f"dual points (a eps, b eps) on y = x^3 over F_3: {tang}; on the x-axis y = 0: {axis}")
print(f"t = i puts (i, {cube([0, 1])[1]}i) on C, off the x-axis: C and the axis are different groups")
print("-- house example: GL_2 over F_3 --")
gl = [G for G in mats(2, 3) if det(lift(G, G, 0, 3), 3)[0] != 0]
nb = sum(1 for G in gl if G[1][0] == 0)
print(f"|GL_2(F_3)| = {len(gl)}, |B| = {nb}; directions at I: GL_2 {3 ** 4}, B "
      f"{sum(1 for Y in mats(2, 3) if Y[1][0] == 0)}, T {sum(1 for Y in mats(2, 3) if Y[1][0] == Y[0][1] == 0)}")
print(f"mistake 1, trace-zero S = {S} used as a group element: det(I + S) = {det(lift([[1, 1], [1, 1]], S, 0))[0]}, not 1")
print(f"mistake 2, the product for the bracket: h h = {imul(H, H)}, trace {tr(imul(H, H))}, outside sl_2")
assert same and [c for n, p, c in counts] == [3 ** 3, 5 ** 3, 3 ** 8] and ker == 3 ** 3   # three roads agree with n^2 - 1
assert by_group(H, E) == imul([[2, 0], [0, 2]], E) and by_group(E, F) == H and agree and anti and jac
assert traces == [0] and ads == [imul([[2, 0], [0, 2]], E), Z2, imul([[-2, 0], [0, -2]], F)]
assert orth == {(2, 3): 3, (2, 5): 5, (3, 3): 27, (2, 2): 8} and naive == 2 and on and addit and tang == axis == [(0, 0), (1, 0), (2, 0)]
assert smooth == [(p * (p * p - 1), p ** 3, True) for p in (3, 5)] and mu == {2: ([1], 2), 3: ([1, 2], 1)}
assert len(gl) == (9 - 1) * (9 - 3) and nb == 2 * 2 * 3 and det(lift([[1, 1], [1, 1]], S, 0))[0] == 0 and tr(imul(H, H)) == 2
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
field: Q, exact, unless F_p is named; eps and eta are dual symbols, eps^2 = eta^2 = 0
X = [[1, 2], [3, -1]], trace 0: det(I + X/100) = 9993/10000; det(I + eps X) = 1 + 0 eps
W = [[1, 2], [3, 0]], trace 1: det(I + W/100) = 5047/5000; det(I + eps W) = 1 + 1 eps
-- Lie(SL_n): three roads --
road 1, det(I + eps Y) = 1 + eps tr Y for all 625 Y over F_5 and all 19683 3x3 Y over F_3: yes
road 2, dual-number count at I: SL_2 over F_3: 27; SL_2 over F_5: 125; SL_3 over F_3: 6561
road 3, gradient of ad - bc at I: [1, 0, 0, 1]; its kernel over F_3 has 27 = 3^3 members, so rank 1 and dimension 3
-- the bracket, from the group commutator in Q[eps, eta] --
[h, e]: commutator gives I + eps eta [[0, 2], [0, 0]]; he - eh = [[0, 2], [0, 0]]
[h, f]: commutator gives I + eps eta [[0, 0], [-2, 0]]; hf - fh = [[0, 0], [-2, 0]]
[e, f]: commutator gives I + eps eta [[1, 0], [0, -1]]; ef - fe = [[1, 0], [0, -1]]
5 test matrices h, e, f, X, W: commutator = XY - YX on all 25 pairs: yes
antisymmetry: yes; Jacobi on all 125 triples: yes; traces of brackets: [0]
adjoint: Ad(shear) h = [[1, -2], [0, -1]], trace 0
(I + eps h) Y (I - eps h), eps part, for Y = e, h, f: [[0, 2], [0, 0]], [[0, 0], [0, 0]], [[0, 0], [-2, 0]]: ad(h) = 2, 0, -2 times Y
-- Lie(O_n): (I + eps Y)^T (I + eps Y) = I + eps (Y^T + Y) --
dual-number count = count of Y with Y^T = -Y: O_2 over F_3: 3; O_2 over F_5: 5; O_3 over F_3: 27; O_2 over F_2: 8
O_2 over F_2, skew with zero diagonal (the multiples of J): 2, against 8 dual-number solutions
-- smooth by translation: every point of SL_2(F_p) looks like I --
SL_2(F_3): 24 points; at each, dual count = G times sl_2 = gradient kernel, 27 directions: yes
SL_2(F_5): 120 points; at each, dual count = G times sl_2 = gradient kernel, 125 directions: yes
figure, circle radius 1; I = (1, 0) tangent (0, 1); g = (3/5, 4/5) tangent (-4/5, 3/5); gJ tangent: yes
-- characteristic p --
mu_2 over F_2: points [1]; solutions 1 + b eps: 2
mu_2 over F_3: points [1, 2]; solutions 1 + b eps: 1
C = (t, t^3) in F_9^2 closed under +: yes (81 pairs); over Z (1 + 1)^3 = 8, 1^3 + 1^3 = 2
dual points (a eps, b eps) on y = x^3 over F_3: [(0, 0), (1, 0), (2, 0)]; on the x-axis y = 0: [(0, 0), (1, 0), (2, 0)]
t = i puts (i, 2i) on C, off the x-axis: C and the axis are different groups
-- house example: GL_2 over F_3 --
|GL_2(F_3)| = 48, |B| = 12; directions at I: GL_2 81, B 27, T 9
mistake 1, trace-zero S = [[0, 1], [1, 0]] used as a group element: det(I + S) = 0, not 1
mistake 2, the product for the bracket: h h = [[1, 0], [0, 1]], trace 2, outside sl_2
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// The Lie algebra of an algebraic group -- the same check as the Python, in
// Rust.  No crates.  A number in k[eps, eta], with eps^2 = eta^2 = 0, is four
// coefficients, of 1, eps, eta and eps eta; a dual number a + b eps uses the
// first two.  All arithmetic is in whole numbers, or mod a prime p when p is
// not 0: exact.
type R = [i64; 4];
type M = Vec<Vec<R>>;
type I = Vec<Vec<i64>>;
fn red(a: R, p: i64) -> R { if p == 0 { a } else { a.map(|x| x.rem_euclid(p)) } }
fn add(a: R, b: R, p: i64) -> R { red([a[0] + b[0], a[1] + b[1], a[2] + b[2], a[3] + b[3]], p) }
fn mul(a: R, b: R, p: i64) -> R {
    red([a[0] * b[0], a[0] * b[1] + a[1] * b[0], a[0] * b[2] + a[2] * b[0],
         a[0] * b[3] + a[1] * b[2] + a[2] * b[1] + a[3] * b[0]], p)
}
fn det(m: &M, p: i64) -> R {                      // Laplace expansion along the top row
    if m.len() == 1 { return m[0][0] }
    let mut out = [0; 4];
    for j in 0..m.len() {
        let minor: M = m[1..].iter().map(|r| [&r[..j], &r[j + 1..]].concat()).collect();
        let t = mul(m[0][j], det(&minor, p), p);
        out = add(out, if j % 2 == 0 { t } else { t.map(|x| -x) }, p);
    }
    out
}
fn mm(a: &M, b: &M, p: i64) -> M {                // matrix product, entries in k[eps, eta]
    let n = a.len();
    let mut out = vec![vec![[0; 4]; n]; n];
    for i in 0..n { for j in 0..n { for k in 0..n { out[i][j] = add(out[i][j], mul(a[i][k], b[k][j], p), p) } } }
    out
}
fn lift(g: &I, x: &I, s: usize, p: i64) -> M {    // G + eps X (s = 1) or G + eta X (s = 2)
    (0..g.len()).map(|i| (0..g.len()).map(|j| {
        let mut r = [g[i][j], 0, 0, 0];
        if s == 1 || s == 2 { r[s] = x[i][j] }
        red(r, p)
    }).collect()).collect()
}
fn part(m: &M, s: usize) -> I { m.iter().map(|r| r.iter().map(|x| x[s]).collect()).collect() }
fn tp<T: Copy>(m: &Vec<Vec<T>>) -> Vec<Vec<T>> { (0..m.len()).map(|j| m.iter().map(|r| r[j]).collect()).collect() }
fn ident(n: usize) -> I { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn imul(a: &I, b: &I, p: i64) -> I { part(&mm(&lift(a, a, 0, p), &lift(b, b, 0, p), p), 0) }
fn neg(a: &I) -> I { a.iter().map(|r| r.iter().map(|x| -x).collect()).collect() }
fn sub(a: &I, b: &I) -> I { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| x - y).collect()).collect() }
fn br(a: &I, b: &I) -> I { sub(&imul(a, b, 0), &imul(b, a, 0)) }
fn tr(a: &I) -> i64 { (0..a.len()).map(|i| a[i][i]).sum() }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn mats(n: usize, p: i64) -> Vec<I> {
    (0..p.pow((n * n) as u32)).map(|k| (0..n).map(|i| (0..n).map(|j| k / p.pow((n * i + j) as u32) % p).collect()).collect()).collect()
}
fn tangents(g: &I, p: i64) -> Vec<I> {            // every X with det(G + eps X) = 1 in F_p[eps]
    mats(g.len(), p).into_iter().filter(|x| det(&lift(g, x, 1, p), p) == [1, 0, 0, 0]).collect()
}
fn by_group(a: &I, b: &I) -> I {                  // the group commutator in Z[eps, eta]
    let (i2, z2) = (ident(2), vec![vec![0; 2]; 2]);
    let (g, gi, h, hi) = (lift(&i2, a, 1, 0), lift(&i2, &neg(a), 1, 0), lift(&i2, b, 2, 0), lift(&i2, &neg(b), 2, 0));
    assert!(part(&mm(&g, &gi, 0), 0) == i2 && part(&mm(&g, &gi, 0), 1) == z2);   // I - eps A undoes I + eps A
    let c = mm(&mm(&mm(&g, &h, 0), &gi, 0), &hi, 0);
    assert!(part(&c, 0) == i2 && part(&c, 1) == z2 && part(&c, 2) == z2);
    part(&c, 3)
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn f9(s: [i64; 2], t: [i64; 2]) -> [i64; 2] { [(s[0] * t[0] - s[1] * t[1]).rem_euclid(3), (s[0] * t[1] + s[1] * t[0]).rem_euclid(3)] }   // F_9 = F_3[i], i^2 = -1
fn cube(t: [i64; 2]) -> [i64; 2] { f9(f9(t, t), t) }
fn main() {
    let (i2, z2): (I, I) = (ident(2), vec![vec![0; 2]; 2]);
    let (x, w, s): (I, I, I) = (vec![vec![1, 2], vec![3, -1]], vec![vec![1, 2], vec![3, 0]], vec![vec![0, 1], vec![1, 0]]);
    let (h, e, f): (I, I, I) = (vec![vec![1, 0], vec![0, -1]], vec![vec![0, 1], vec![0, 0]], vec![vec![0, 0], vec![1, 0]]);
    println!("field: Q, exact, unless F_p is named; eps and eta are dual symbols, eps^2 = eta^2 = 0");
    for (name, y) in [("X", &x), ("W", &w)] {
        let big: I = (0..2).map(|i| (0..2).map(|j| 100 * i2[i][j] + y[i][j]).collect()).collect();
        let (d, num) = (det(&lift(&i2, y, 1, 0), 0), det(&lift(&big, y, 0, 0), 0)[0]);
        println!("{} = {:?}, trace {}: det(I + {}/100) = {}/{}; det(I + eps {}) = {} + {} eps",
                 name, y, tr(y), name, num / gcd(num, 10000), 10000 / gcd(num, 10000), name, d[0], d[1]);
    }
    println!("-- Lie(SL_n): three roads --");
    let same = [(2, 5), (3, 3)].iter().all(|&(n, p)| mats(n, p).iter().all(|y| {
        let d = det(&lift(&ident(n), y, 1, p), p);
        d[0] == 1 && d[1] == tr(y).rem_euclid(p) }));
    println!("road 1, det(I + eps Y) = 1 + eps tr Y for all 625 Y over F_5 and all 19683 3x3 Y over F_3: {}", yn(same));
    let counts: Vec<(usize, i64, usize)> = [(2, 3), (2, 5), (3, 3)].iter().map(|&(n, p)| (n, p, tangents(&ident(n), p).len())).collect();
    println!("road 2, dual-number count at I: {}", counts.iter().map(|(n, p, c)| format!("SL_{} over F_{}: {}", n, p, c)).collect::<Vec<_>>().join("; "));
    let grad = vec![i2[1][1], -i2[1][0], -i2[0][1], i2[0][0]];        // d(ad - bc) = (d, -c, -b, a)
    let ker = mats(2, 3).iter().filter(|y| (grad[0] * y[0][0] + grad[1] * y[0][1] + grad[2] * y[1][0] + grad[3] * y[1][1]).rem_euclid(3) == 0).count();
    let dim = (0..5u32).find(|&k| 3usize.pow(k) == ker).unwrap();
    println!("road 3, gradient of ad - bc at I: {:?}; its kernel over F_3 has {} = 3^{} members, so rank {} and dimension {}", grad, ker, dim, 4 - dim, dim);
    println!("-- the bracket, from the group commutator in Q[eps, eta] --");
    for ((a, ma), (b, mb)) in [(("h", &h), ("e", &e)), (("h", &h), ("f", &f)), (("e", &e), ("f", &f))] {
        println!("[{}, {}]: commutator gives I + eps eta {:?}; {}{} - {}{} = {:?}", a, b, by_group(ma, mb), a, b, b, a, br(ma, mb));
    }
    let t = [&h, &e, &f, &x, &w];
    let agree = t.iter().all(|a| t.iter().all(|b| by_group(a, b) == br(a, b)));
    let anti = t.iter().all(|a| t.iter().all(|b| br(a, b) == neg(&br(b, a)) && br(a, a) == z2));
    let jac = t.iter().all(|a| t.iter().all(|b| t.iter().all(|c| {
        let (u, v, q) = (br(a, &br(b, c)), br(b, &br(c, a)), br(c, &br(a, b)));
        (0..2).all(|i| (0..2).all(|j| u[i][j] + v[i][j] + q[i][j] == 0)) })));
    let mut traces: Vec<i64> = t.iter().flat_map(|a| t.iter().map(move |b| tr(&br(a, b)))).collect();
    traces.sort(); traces.dedup();
    println!("5 test matrices h, e, f, X, W: commutator = XY - YX on all 25 pairs: {}", yn(agree));
    println!("antisymmetry: {}; Jacobi on all 125 triples: {}; traces of brackets: {:?}", yn(anti), yn(jac), traces);
    let (sh, si): (I, I) = (vec![vec![1, 1], vec![0, 1]], vec![vec![1, -1], vec![0, 1]]);
    let adh = imul(&imul(&sh, &h, 0), &si, 0);
    println!("adjoint: Ad(shear) h = {:?}, trace {}", adh, tr(&adh));
    let ads: Vec<I> = [&e, &h, &f].iter().map(|y| part(&mm(&mm(&lift(&i2, &h, 1, 0), &lift(y, y, 0, 0), 0), &lift(&i2, &neg(&h), 1, 0), 0), 1)).collect();
    println!("(I + eps h) Y (I - eps h), eps part, for Y = e, h, f: {:?}, {:?}, {:?}: ad(h) = {}, {}, {} times Y",
             ads[0], ads[1], ads[2], ads[0][0][1], ads[1][0][0], ads[2][1][0]);
    println!("-- Lie(O_n): (I + eps Y)^T (I + eps Y) = I + eps (Y^T + Y) --");
    let mut orth: Vec<(usize, i64, i64)> = Vec::new();
    for (n, p) in [(2, 3), (2, 5), (3, 3), (2, 2)] {
        let id = ident(n);
        let sols: Vec<I> = mats(n, p).into_iter().filter(|y| mm(&tp(&lift(&id, y, 1, p)), &lift(&id, y, 1, p), p) == lift(&id, &id, 0, p)).collect();
        let skew: Vec<I> = mats(n, p).into_iter().filter(|y| (0..n).all(|i| (0..n).all(|j| (y[i][j] + y[j][i]) % p == 0))).collect();
        orth.push((n, p, if sols == skew { sols.len() as i64 } else { -1 }));
    }
    println!("dual-number count = count of Y with Y^T = -Y: {}", orth.iter().map(|(n, p, c)| format!("O_{} over F_{}: {}", n, p, c)).collect::<Vec<_>>().join("; "));
    let naive = mats(2, 2).iter().filter(|y| y[0][0] == 0 && y[1][1] == 0 && (y[0][1] + y[1][0]) % 2 == 0).count();
    println!("O_2 over F_2, skew with zero diagonal (the multiples of J): {}, against {} dual-number solutions", naive, orth[3].2);
    println!("-- smooth by translation: every point of SL_2(F_p) looks like I --");
    let mut smooth: Vec<(usize, usize, bool)> = Vec::new();
    for p in [3, 5] {
        let pts: Vec<I> = mats(2, p).into_iter().filter(|g| det(&lift(g, g, 0, p), p)[0] == 1).collect();
        let sl = tangents(&i2, p);
        let ok = pts.iter().all(|g| {
            let mut a = tangents(g, p); a.sort();
            let mut b: Vec<I> = sl.iter().map(|y| imul(g, y, p)).collect(); b.sort();
            let mut c: Vec<I> = mats(2, p).into_iter().filter(|y| (g[1][1] * y[0][0] - g[1][0] * y[0][1] - g[0][1] * y[1][0] + g[0][0] * y[1][1]).rem_euclid(p) == 0).collect(); c.sort();
            a == b && b == c });
        smooth.push((pts.len(), sl.len(), ok));
        println!("SL_2(F_{}): {} points; at each, dual count = G times sl_2 = gradient kernel, {} directions: {}", p, pts.len(), sl.len(), yn(ok));
    }
    let (g5, j): (I, I) = (vec![vec![3, -4], vec![4, 3]], vec![vec![0, -1], vec![1, 0]]);
    let gj = imul(&g5, &j, 0);
    let on = mm(&tp(&lift(&g5, &gj, 1, 0)), &lift(&g5, &gj, 1, 0), 0) == lift(&vec![vec![25, 0], vec![0, 25]], &z2, 0, 0);
    println!("figure, circle radius 1; I = (1, 0) tangent (0, 1); g = ({}/5, {}/5) tangent ({}/5, {}/5); gJ tangent: {}", g5[0][0], g5[1][0], gj[0][0], gj[1][0], yn(on));
    println!("-- characteristic p --");
    let mut mu: Vec<(Vec<i64>, usize)> = Vec::new();
    for p in [2, 3] {
        let sq: Vec<(i64, i64)> = (0..p).flat_map(|a| (0..p).map(move |b| (a, b))).filter(|&(a, b)| mul([a, b, 0, 0], [a, b, 0, 0], p) == [1, 0, 0, 0]).collect();
        let mut pts: Vec<i64> = sq.iter().map(|&(a, _)| a).collect(); pts.dedup();
        mu.push((pts, sq.iter().filter(|&&(a, _)| a == 1).count()));
        println!("mu_2 over F_{}: points {:?}; solutions 1 + b eps: {}", p, mu[mu.len() - 1].0, mu[mu.len() - 1].1);
    }
    let f9s: Vec<[i64; 2]> = (0..3).flat_map(|a| (0..3).map(move |b| [a, b])).collect();
    let addit = f9s.iter().all(|s| f9s.iter().all(|t| { let (cs, ct) = (cube(*s), cube(*t));
        cube([(s[0] + t[0]) % 3, (s[1] + t[1]) % 3]) == [(cs[0] + ct[0]) % 3, (cs[1] + ct[1]) % 3] }));
    let pairs: Vec<(i64, i64)> = (0..3).flat_map(|a| (0..3).map(move |b| (a, b))).collect();
    let axis: Vec<(i64, i64)> = pairs.iter().copied().filter(|&(_, b)| [0, b, 0, 0] == [0; 4]).collect();
    let tang: Vec<(i64, i64)> = pairs.iter().copied().filter(|&(a, b)| {
        let c = mul(mul([0, a, 0, 0], [0, a, 0, 0], 0), [0, a, 0, 0], 0);
        add([0, b, 0, 0], c.map(|x| -x), 3) == [0; 4] }).collect();
    println!("C = (t, t^3) in F_9^2 closed under +: {} (81 pairs); over Z (1 + 1)^3 = {}, 1^3 + 1^3 = 2", yn(addit), 2i64.pow(3));
    println!("dual points (a eps, b eps) on y = x^3 over F_3: {:?}; on the x-axis y = 0: {:?}", tang, axis);
    println!("t = i puts (i, {}i) on C, off the x-axis: C and the axis are different groups", cube([0, 1])[1]);
    println!("-- house example: GL_2 over F_3 --");
    let gl: Vec<I> = mats(2, 3).into_iter().filter(|g| det(&lift(g, g, 0, 3), 3)[0] != 0).collect();
    let nb = gl.iter().filter(|g| g[1][0] == 0).count();
    println!("|GL_2(F_3)| = {}, |B| = {}; directions at I: GL_2 {}, B {}, T {}", gl.len(), nb,
             3i64.pow(4), mats(2, 3).iter().filter(|y| y[1][0] == 0).count(), mats(2, 3).iter().filter(|y| y[1][0] == 0 && y[0][1] == 0).count());
    println!("mistake 1, trace-zero S = {:?} used as a group element: det(I + S) = {}, not 1", s, det(&lift(&vec![vec![1, 1], vec![1, 1]], &s, 0, 0), 0)[0]);
    let hh = imul(&h, &h, 0);
    println!("mistake 2, the product for the bracket: h h = {:?}, trace {}, outside sl_2", hh, tr(&hh));
    let two = |m: &I, c: i64| -> I { m.iter().map(|r| r.iter().map(|v| c * v).collect()).collect() };
    assert!(same && counts.iter().map(|c| c.2).collect::<Vec<_>>() == vec![27, 125, 6561] && ker == 27);   // three roads agree with n^2 - 1
    assert!(by_group(&h, &e) == two(&e, 2) && by_group(&e, &f) == h && agree && anti && jac);
    assert!(traces == vec![0] && ads == vec![two(&e, 2), z2.clone(), two(&f, -2)]);
    assert!(orth == vec![(2, 3, 3), (2, 5, 5), (3, 3, 27), (2, 2, 8)] && naive == 2 && on && addit && tang == axis && axis == vec![(0, 0), (1, 0), (2, 0)]);
    assert!(smooth == [3usize, 5].iter().map(|&p| (p * (p * p - 1), p.pow(3), true)).collect::<Vec<_>>() && mu == vec![(vec![1], 2), (vec![1, 2], 1)]);
    assert!(gl.len() == (9 - 1) * (9 - 3) && nb == 2 * 2 * 3 && det(&lift(&vec![vec![1, 1], vec![1, 1]], &s, 0, 0), 0)[0] == 0 && tr(&hh) == 2);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
field: Q, exact, unless F_p is named; eps and eta are dual symbols, eps^2 = eta^2 = 0
X = [[1, 2], [3, -1]], trace 0: det(I + X/100) = 9993/10000; det(I + eps X) = 1 + 0 eps
W = [[1, 2], [3, 0]], trace 1: det(I + W/100) = 5047/5000; det(I + eps W) = 1 + 1 eps
-- Lie(SL_n): three roads --
road 1, det(I + eps Y) = 1 + eps tr Y for all 625 Y over F_5 and all 19683 3x3 Y over F_3: yes
road 2, dual-number count at I: SL_2 over F_3: 27; SL_2 over F_5: 125; SL_3 over F_3: 6561
road 3, gradient of ad - bc at I: [1, 0, 0, 1]; its kernel over F_3 has 27 = 3^3 members, so rank 1 and dimension 3
-- the bracket, from the group commutator in Q[eps, eta] --
[h, e]: commutator gives I + eps eta [[0, 2], [0, 0]]; he - eh = [[0, 2], [0, 0]]
[h, f]: commutator gives I + eps eta [[0, 0], [-2, 0]]; hf - fh = [[0, 0], [-2, 0]]
[e, f]: commutator gives I + eps eta [[1, 0], [0, -1]]; ef - fe = [[1, 0], [0, -1]]
5 test matrices h, e, f, X, W: commutator = XY - YX on all 25 pairs: yes
antisymmetry: yes; Jacobi on all 125 triples: yes; traces of brackets: [0]
adjoint: Ad(shear) h = [[1, -2], [0, -1]], trace 0
(I + eps h) Y (I - eps h), eps part, for Y = e, h, f: [[0, 2], [0, 0]], [[0, 0], [0, 0]], [[0, 0], [-2, 0]]: ad(h) = 2, 0, -2 times Y
-- Lie(O_n): (I + eps Y)^T (I + eps Y) = I + eps (Y^T + Y) --
dual-number count = count of Y with Y^T = -Y: O_2 over F_3: 3; O_2 over F_5: 5; O_3 over F_3: 27; O_2 over F_2: 8
O_2 over F_2, skew with zero diagonal (the multiples of J): 2, against 8 dual-number solutions
-- smooth by translation: every point of SL_2(F_p) looks like I --
SL_2(F_3): 24 points; at each, dual count = G times sl_2 = gradient kernel, 27 directions: yes
SL_2(F_5): 120 points; at each, dual count = G times sl_2 = gradient kernel, 125 directions: yes
figure, circle radius 1; I = (1, 0) tangent (0, 1); g = (3/5, 4/5) tangent (-4/5, 3/5); gJ tangent: yes
-- characteristic p --
mu_2 over F_2: points [1]; solutions 1 + b eps: 2
mu_2 over F_3: points [1, 2]; solutions 1 + b eps: 1
C = (t, t^3) in F_9^2 closed under +: yes (81 pairs); over Z (1 + 1)^3 = 8, 1^3 + 1^3 = 2
dual points (a eps, b eps) on y = x^3 over F_3: [(0, 0), (1, 0), (2, 0)]; on the x-axis y = 0: [(0, 0), (1, 0), (2, 0)]
t = i puts (i, 2i) on C, off the x-axis: C and the axis are different groups
-- house example: GL_2 over F_3 --
|GL_2(F_3)| = 48, |B| = 12; directions at I: GL_2 81, B 27, T 9
mistake 1, trace-zero S = [[0, 1], [1, 0]] used as a group element: det(I + S) = 0, not 1
mistake 2, the product for the bracket: h h = [[1, 0], [0, 1]], trace 2, outside sl_2
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the trace and skew formulas for every n over any field, and the bracket as a commutator of two steps.

- Take any field k and any n × n matrix X. Then $`\det(I + \varepsilon X) = 1 + \varepsilon\,\mathrm{tr}\,X`$.
- Keep the same X. Then $`I + \varepsilon X`$ is in $`\mathrm{SL}_n`$ exactly when tr X = 0, that is, when X is in $`\mathfrak{sl}_n`$.
- Keep the same X, in any characteristic. Then $`I + \varepsilon X`$ satisfies $`g^T g = I`$ exactly when $`X^T = -X`$, that is, when X is in $`\mathfrak{o}_n`$.
- Take n × n matrices X and Y, and dual symbols with $`\varepsilon^2 = \eta^2 = 0`$ but $`\varepsilon\eta \neq 0`$. Then $`I - \varepsilon X`$ is the inverse of $`I + \varepsilon X`$. The commutator of $`I + \varepsilon X`$ with $`I + \eta Y`$ is $`I + \varepsilon\eta\,(XY - YX)`$.
- Take a step of 1/100. Then $`\det(I + X/100) = 9993/10000`$ and $`\det(I + W/100) = 5047/5000`$, with tr X = 0 and tr W = 1.
- Take the basis h, e, f of $`\mathfrak{sl}_2`$. Then $`[h, e] = 2e`$, $`[h, f] = -2f`$ and $`[e, f] = h`$.
- Over $`\mathbb{F}_3`$ there are 27 = $`3^3`$ trace-zero 2 × 2 matrices, and $`\mathrm{SL}_2(\mathbb{F}_3)`$ has 24 points.
- Over $`\mathbb{F}_2`$ the equation $`X^T = -X`$ has 8 solutions among 2 × 2 matrices, not 2.
- Over $`\mathbb{F}_2`$, $`\mu_2`$ has 1 point. Yet $`(1 + b\varepsilon)^2 = 1`$ for both b, so its Lie dimension is 1.

Jacobi, the adjoint action, smoothness by translation and the curve $`y = x^3`$ are left to the Python and Rust checks.

```lean
-- The Lie algebra of an algebraic group: over the dual numbers, where ε² = 0, the matrix I + εX has determinant 1 + ε tr X, so the Lie algebra of SL_n is the trace-zero matrices, the Lie algebra of O_n is the skew matrices, and the group commutator of two first-order steps is I + εη(XY − YX).
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Lie.Classical
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.Tactic.Abel

open Matrix DualNumber TrivSqZeroExt

/-- Helper: if `e * e = 0` then `(1 + eM)ᵀ (1 + eM) = 1 + e (Mᵀ + M)`. -/
theorem transpose_mul_self_of_sq_zero {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    [DecidableEq n] (e : R) (he : e * e = 0) (M : Matrix n n R) :
    (1 + e • M)ᵀ * (1 + e • M) = 1 + e • (Mᵀ + M) := by
  rw [transpose_add, transpose_one, transpose_smul, add_mul, mul_add, mul_add, one_mul, mul_one,
    one_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, he, zero_smul, add_zero, smul_add]
  abel

/-- Helper: the group commutator of `1 + eX` and `1 + ηY` when `e² = η² = 0`. -/
theorem commutator_of_sq_zero {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    [DecidableEq n] (e η : R) (he : e * e = 0) (hη : η * η = 0) (X Y : Matrix n n R) :
    (1 + e • X) * (1 - e • X) = 1 ∧
      (1 + e • X) * (1 + η • Y) * (1 - e • X) * (1 - η • Y) =
        1 + (e * η) • (X * Y - Y * X) := by
  have he' : ∀ x, e * (e * x) = 0 := fun x => by rw [← mul_assoc, he, zero_mul]
  constructor
  · simp only [add_mul, mul_sub, one_mul, mul_one, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
      he, zero_smul]
    abel
  · simp only [add_mul, mul_add, sub_mul, mul_sub, one_mul, mul_one, Matrix.smul_mul,
      Matrix.mul_smul, smul_smul, smul_sub, mul_assoc, mul_comm, mul_left_comm, he, hη, he',
      zero_smul, mul_zero, zero_mul]
    abel

/-- Helper: `ε • M = 0` over `k[ε]` exactly when `M = 0`. -/
theorem dual_smul_map_eq_zero_iff {k : Type*} [Field k] {n : Type*}
    (M : Matrix n n k) : (ε : k[ε]) • M.map (algebraMap k k[ε]) = 0 ↔ M = 0 := by
  constructor
  · intro h
    ext i j
    have := congrArg (fun A => (A i j).snd) h
    simpa [algebraMap_eq_inl] using this
  · rintro rfl
    simp

#print axioms transpose_mul_self_of_sq_zero
#print axioms commutator_of_sq_zero
#print axioms dual_smul_map_eq_zero_iff

/-- **The Lie algebra of `SL_n` is the trace-zero matrices.** Let `k` be a field and `X` an
`n × n` matrix over `k`. Over the dual numbers `k[ε]` (with `ε² = 0`), the determinant of
`I + εX` is `1 + ε · tr X`. So `I + εX` lies in `SL_n(k[ε])` (that is, `X` lies in
`Lie(SL_n) = ker(SL_n(k[ε]) → SL_n(k))`) exactly when `tr X = 0`, i.e. when `X` is in
Mathlib's `𝔰𝔩_n(k)`, the Lie subalgebra of trace-zero matrices with bracket `XY − YX`. -/
theorem lie_algebra_of_special_linear_group_is_trace_zero
    {k : Type*} [Field k] {n : Type*} [Fintype n] [DecidableEq n] (X : Matrix n n k) :
    (1 + (ε : k[ε]) • X.map (algebraMap k k[ε])).det = 1 + ε * algebraMap k k[ε] X.trace ∧
      ((1 + (ε : k[ε]) • X.map (algebraMap k k[ε])).det = 1 ↔
        X ∈ LieAlgebra.SpecialLinear.sl n k) := by
  have h : (1 + (ε : k[ε]) • X.map (algebraMap k k[ε])).det =
      1 + ε * algebraMap k k[ε] X.trace := by
    rw [det_one_add_smul, pow_two, eps_mul_eps, mul_zero, add_zero, mul_comm,
      ← AddMonoidHom.map_trace]
  refine ⟨h, ?_⟩
  rw [h, add_eq_left]
  change _ ↔ X.trace = 0
  constructor
  · intro h0
    have := congrArg TrivSqZeroExt.snd h0
    simpa [algebraMap_eq_inl] using this
  · intro h0
    simp [h0]

/-- **The Lie algebra of `O_n` is the skew matrices.** Let `k` be a field and `X` an `n × n`
matrix over `k`. The matrix `I + εX` over the dual numbers `k[ε]` satisfies the orthogonal
group's equations `gᵀ g = I` exactly when `Xᵀ = -X`, i.e. when `X` is in Mathlib's `𝔰𝔬_n(k)`.
(In characteristic 2 the condition `Xᵀ = -X` says that `X` is symmetric, as the card warns.) -/
theorem lie_algebra_of_orthogonal_group_is_skew
    {k : Type*} [Field k] {n : Type*} [Fintype n] [DecidableEq n] (X : Matrix n n k) :
    (1 + (ε : k[ε]) • X.map (algebraMap k k[ε]))ᵀ * (1 + (ε : k[ε]) • X.map (algebraMap k k[ε])) = 1 ↔
      X ∈ LieAlgebra.Orthogonal.so n k := by
  rw [LieAlgebra.Orthogonal.mem_so, transpose_mul_self_of_sq_zero _ eps_mul_eps, add_eq_left,
    ← transpose_map, ← Matrix.map_add _ (map_add _), dual_smul_map_eq_zero_iff,
    add_eq_zero_iff_eq_neg]

/-- **The bracket is the group commutator of two first-order steps.** Let `k` be a field and
work over `k[ε, η] = (k[ε])[η]`, with `ε² = η² = 0` but `εη ≠ 0`. For `n × n` matrices `X`, `Y`
over `k`, the step `I + εX` has inverse `I − εX`, and the commutator
`(I + εX)(I + ηY)(I − εX)(I − ηY)` equals `I + εη (XY − YX)`. -/
theorem group_commutator_of_steps_is_bracket
    {k : Type*} [Field k] {n : Type*} [Fintype n] [DecidableEq n] (X Y : Matrix n n k) :
    let e : k[ε][ε] := inl ε
    let η : k[ε][ε] := ε
    let X' := X.map (algebraMap k k[ε][ε])
    let Y' := Y.map (algebraMap k k[ε][ε])
    (1 + e • X') * (1 - e • X') = 1 ∧
      (1 + e • X') * (1 + η • Y') * (1 - e • X') * (1 - η • Y') =
        1 + (e * η) • (X' * Y' - Y' * X') := by
  intro e η X' Y'
  have he : e * e = 0 := by
    change (inl ε : k[ε][ε]) * inl ε = 0
    ext <;> simp
  exact commutator_of_sq_zero e η he eps_mul_eps X' Y'

-- A 1/100 step along X = [[1, 2], [3, -1]] (trace 0) changes the determinant to 9993/10000.
example : !![(1 : ℚ) + 1 / 100, 2 / 100; 3 / 100, 1 - 1 / 100].det = 9993 / 10000 := by
  norm_num [Matrix.det_fin_two_of]

-- The same step along W = [[1, 2], [3, 0]] (trace 1) gives 5047/5000.
example : !![(1 : ℚ) + 1 / 100, 2 / 100; 3 / 100, 1].det = 5047 / 5000 := by
  norm_num [Matrix.det_fin_two_of]

-- X has trace 0 and W has trace 1.
example : (!![1, 2; 3, -1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 0 ∧
    (!![1, 2; 3, 0] : Matrix (Fin 2) (Fin 2) ℤ).trace = 1 := by
  norm_num [Matrix.trace_fin_two]

-- [h, e] = 2e, [h, f] = -2f and [e, f] = h for h = diag(1, -1), e = [[0, 1], [0, 0]], f = [[0, 0], [1, 0]].
example : (!![1, 0; 0, -1] * !![0, 1; 0, 0] - !![0, 1; 0, 0] * !![1, 0; 0, -1] :
      Matrix (Fin 2) (Fin 2) ℤ) = 2 • !![0, 1; 0, 0] ∧
    (!![1, 0; 0, -1] * !![0, 0; 1, 0] - !![0, 0; 1, 0] * !![1, 0; 0, -1] :
      Matrix (Fin 2) (Fin 2) ℤ) = -2 • !![0, 0; 1, 0] ∧
    (!![0, 1; 0, 0] * !![0, 0; 1, 0] - !![0, 0; 1, 0] * !![0, 1; 0, 0] :
      Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 0, -1] := by
  decide

-- Over F_3 there are 27 = 3^3 trace-zero 2 × 2 matrices: sl_2 has dimension 3.
example : (Finset.univ.filter
    (fun X : Matrix (Fin 2) (Fin 2) (ZMod 3) => X 0 0 + X 1 1 = 0)).card = 27 := by
  decide

-- SL_2(F_3) has 24 points.
example : (Finset.univ.filter
    (fun X : Matrix (Fin 2) (Fin 2) (ZMod 3) => X 0 0 * X 1 1 - X 0 1 * X 1 0 = 1)).card = 24 := by
  decide

-- Over F_2 the equation Xᵀ = -X has 8 solutions among 2 × 2 matrices, not the 2 multiples of J.
example : (Finset.univ.filter
    (fun X : Matrix (Fin 2) (Fin 2) (ZMod 2) => Xᵀ = -X)).card = 8 := by
  decide

-- mu_2 over F_2: x^2 = 1 has one point, yet 1 + bε solves it for both b, a tangent line.
example : (Finset.univ.filter (fun x : ZMod 2 => x ^ 2 = 1)).card = 1 ∧
    ∀ b : ZMod 2, ((1 : (ZMod 2)[ε]) + inl b * ε) ^ 2 = 1 := by
  refine ⟨by decide, fun b => ?_⟩
  ext
  · simp [sq]
  · simp [sq]
    fin_cases b <;> decide

#print axioms lie_algebra_of_special_linear_group_is_trace_zero
#print axioms lie_algebra_of_orthogonal_group_is_skew
#print axioms group_commutator_of_steps_is_bracket
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'transpose_mul_self_of_sq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'commutator_of_sq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'dual_smul_map_eq_zero_iff' depends on axioms: [propext, Quot.sound]
'lie_algebra_of_special_linear_group_is_trace_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'lie_algebra_of_orthogonal_group_is_skew' depends on axioms: [propext, Classical.choice, Quot.sound]
'group_commutator_of_steps_is_bracket' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Rotations over a bigger field.** Guess first: how many skew 2 × 2 matrices are there over $`\mathbb{F}_7`$? Add (2, 7) to the list in the $`\mathrm{O}_n`$ loop: 7 = $`7^1`$, still dimension 1. The assert on `orth` then stops the run, since it pins the four original counts.
> - **Break the bracket.** Guess first: what if the commutator forgets to invert the second step? In `by_group`, change the line `c = mm(mm(mm(g, h), gi), hi)` to end in `h)`: the first-order η terms no longer cancel, and the assert inside `by_group` stops the run.
> - **Another characteristic.** Guess first: does $`\mu_2`$ over $`\mathbb{F}_5`$ have a tangent line? Add 5 to the $`\mu_2`$ loop: 2 points, 1 and 4, and 1 solution above 1, so Lie dimension 0. Only characteristic 2 thickens it.

---

## The usual mistake

> [!warning]
> **Treating the Lie algebra as a subgroup.** Lie(G) holds directions, not group elements. The trace-zero matrix S = `[[0, 1], [1, 0]]` is in $`\mathfrak{sl}_2`$, yet det(I + S) = 0: I + S is not even invertible. Only the first-order step $`I + \varepsilon S`$ lies in the group.
>
> - **Bracket as product.** h h = I, of trace 2: the product leaves $`\mathfrak{sl}_2`$. The bracket XY − YX never does.
> - **Skew matrices in characteristic 2.** Over $`\mathbb{F}_2`$, $`X^T + X = 0`$ has 8 solutions, the symmetric matrices, not the 2 multiples of J.
> - **Tangent dimension as group dimension.** $`\mu_2`$ over $`\mathbb{F}_2`$ has 1 point and Lie dimension 1: translation proves smoothness only for a reduced group.
> - **One Lie algebra, one subgroup.** In characteristic 3, the curve $`y = x^3`$ and the x-axis are different subgroups with the same Lie algebra, the line b = 0.

---

## Where you meet it in real life

- **Incompressible flow.** A linear flow in the plane, whose velocity at each point is X times the position, keeps every area exactly when tr X = 0: the divergence is the trace. That is $`\mathfrak{sl}_2`$. Liouville's theorem, that Hamiltonian motion keeps phase-space volume, is the same fact in many variables.
- **Rotations in flight and robotics.** An angular velocity is a 3 × 3 skew matrix, a member of $`\mathfrak{o}_3`$. A first-order attitude update multiplies the current rotation by I plus the time step times that skew matrix. The result is orthogonal to first order, so the software must correct the second-order drift.
- **Quantum angular momentum.** The raising and lowering operators of spin, with h twice the vertical component, obey [h, e] = 2e, [h, f] = −2f, [e, f] = h: the bracket table of $`\mathfrak{sl}_2`$.
- **The shelf's house example.** Over $`\mathbb{F}_3`$, $`\mathrm{GL}_2`$ (48 points) has 81 = $`3^4`$ directions at I, the upper triangular Borel subgroup B (12 points) has 27 = $`3^3`$, and the diagonal torus T has 9 = $`3^2`$: dimensions 4, 3 and 2.

> **Say it back**
> The Lie algebra of an algebraic group is every X for which I + εX satisfies the group's equations when ε² = 0. For SL_n the determinant to first order is 1 + ε tr X, so the Lie algebra is the trace-zero matrices; for O_n it is the skew matrices. Commuting two steps leaves I + εη(XY − YX), so the bracket is XY − YX, and it satisfies the Jacobi identity. Multiplying by a group element moves the identity onto any point, so a group variety over an algebraically closed field is smooth, of dimension dim Lie(G). In characteristic p a group scheme can be fatter than its points, and one Lie algebra can belong to two subgroups.

---

## What this builds on

- [Linear algebraic groups](01-linear-algebraic-groups.md): groups of matrices cut out by polynomial equations, such as $`\mathrm{SL}_n`$ and $`\mathrm{O}_n`$.
- [Group schemes](02-group-schemes-and-the-functor-of-points.md): a group read at every ring R, which is what lets the card evaluate G at $`k[\varepsilon]`$.
- [Dimension and tangent space](../02-Affine%20and%20Projective%20Varieties/07-dimension-and-tangent-spaces.md): the tangent space as first-order directions, and the dual-number test $`f(P + \varepsilon v) = 0`$.
- [Smooth and singular points](../02-Affine%20and%20Projective%20Varieties/08-smooth-and-singular-points.md): the Jacobian test, and the fact that every variety has smooth points, which Step 6 spreads by translation.
- [Kahler differentials](../08-Sheaf%20Cohomology%20and%20Differentials/01-kahler-differentials.md): derivations and dual numbers as algebra; Lie(G) is the dual of the differentials at the identity.
- [Matrix multiplication](../../03-Algebra/04-Matrices/03-matrix-multiplication.md): the products XY and YX, which differ, and whose traces agree.
- [Determinants](../../03-Algebra/05-Solving%20Systems/04-determinants.md): the permutation expansion behind $`\det(I + \varepsilon X) = 1 + \varepsilon\,\mathrm{tr}\,X`$.

## Where this goes next

- [Complete group varieties are commutative](04-complete-group-varieties-are-commutative.md): the next card; group varieties that are complete, such as elliptic curves, are forced to commute.
- [Jordan decomposition in an algebraic group](05-jordan-decomposition-and-unipotent-groups.md): splitting group elements and Lie algebra elements into semisimple and unipotent or nilpotent parts.
- [Tori](06-tori-characters-and-cocharacters.md): the diagonal groups whose characters, like $`t^2`$ on e, scale the Lie algebra.
- [Borel subgroups](07-borel-subgroups-and-the-flag-variety.md): the upper triangular group B and its Lie algebra of dimension 3 inside $`\mathfrak{gl}_2`$.
- [Root data](09-root-data-and-reductive-groups.md): the eigenvalues 2, 0, −2 of ad(h), organised for every reductive group.
- [Reductive groups and invariant theory](10-reductive-groups-and-invariant-theory.md): how the adjoint action and its invariants classify groups.
- [Lie algebra](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md): the same tangent space for a Lie group over ℝ, with the exponential map back into the group.
- [Representations of sl(2)](../../23-Differential%20geometry%20and%20Lie%20groups/08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md): the bracket table [h, e] = 2e, [h, f] = −2f, [e, f] = h turned into ladders of weights, the states of quantum spin.
- [The Killing form and roots](../../23-Differential%20geometry%20and%20Lie%20groups/08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md): a Lie algebra split into the directions a torus scales.
- [Lie's theorems](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/11-lies-theorems-and-covering-groups.md): over ℝ and ℂ the Lie algebra decides the group up to a covering, the statement that fails in characteristic p.
- [Universal enveloping algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/08-universal-enveloping-algebras-and-primitive-elements.md): every Lie algebra over a field sits inside an associative algebra U(g) with xy - yx = [x, y], which is a cocommutative Hopf algebra with basis the ordered monomials (Poincare-Birkhoff-Witt).

The question this card leaves open: over ℂ the exponential series carries a direction X back to a group element, but over $`\mathbb{F}_p`$ that series cannot be written, so what replaces it?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, and each DOI was checked against Crossref for title and first author.

- Humphreys, James E. *Linear Algebraic Groups*. Graduate Texts in Mathematics 21, Springer, 1975. [doi:10.1007/978-1-4684-9443-3](https://doi.org/10.1007/978-1-4684-9443-3). Chapter III, "Lie Algebras": the Lie algebra as left-invariant derivations, its bracket, and the differential of a morphism; chapter V, "Characteristic 0 Theory": a connected subgroup is decided by its Lie algebra.
- Springer, T. A. *Linear Algebraic Groups*, 2nd ed. Birkhäuser, 1998. [doi:10.1007/978-0-8176-4840-4](https://doi.org/10.1007/978-0-8176-4840-4). Chapter 4, "Derivations, Differentials, Lie Algebras": tangent spaces through derivations, and the Lie algebra of a linear algebraic group with its classical examples.
- Waterhouse, William C. *Introduction to Affine Group Schemes*. Graduate Texts in Mathematics 66, Springer, 1979. [doi:10.1007/978-1-4612-6217-6](https://doi.org/10.1007/978-1-4612-6217-6). Chapter 11, "Differentials", with Cartier's theorem in characteristic 0; chapter 12, "Lie Algebras", defined as the kernel of $`G(k[\varepsilon]) \to G(k)`$.
- Milne, J. S. *Algebraic Groups: The Theory of Group Schemes of Finite Type over a Field*. Cambridge University Press, 2017. [doi:10.1017/9781316711736](https://doi.org/10.1017/9781316711736). Group schemes that are not smooth, Frobenius kernels, and reduced but singular groups over imperfect fields.
