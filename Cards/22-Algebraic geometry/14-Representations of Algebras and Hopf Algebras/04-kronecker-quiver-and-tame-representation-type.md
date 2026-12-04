# The Kronecker quiver: pairs of linear maps between two spaces, which are pencils of matrices, fall into families with one parameter from the projective line, the first example of tame representation type

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → The Kronecker quiver

---

## General Overview

A vibrating structure is analysed by solving $`Kv = \lambda Mv`$: K is the stiffness matrix, M the mass matrix, v a shape of vibration and $`\lambda`$ its squared frequency. The problem is a pair of matrices, not one. Such a pair is a **pencil**, the family of matrices $`tK - sM`$ for all numbers s and t. If M is singular (a massless joint), one $`\lambda`$ is infinite.

In the smallest case both matrices are 1 by 1: a pair of numbers $`(a, b)`$, not both 0. Then $`av = \lambda bv`$ gives $`\lambda = a/b`$, or $`\infty`$ when $`b = 0`$. Changing the unit of v, or multiplying the equation by a nonzero number c, turns $`(a, b)`$ into $`(ca, cb)`$ and leaves $`\lambda`$ alone. So the pair really holds the ratio $`(a : b)`$: a point of the **projective line** $`\mathbb{P}^1`$, the set of lines through the origin of the plane ([Projective space](../02-Affine%20and%20Projective%20Varieties/03-projective-space-and-homogeneous-coordinates.md)). Over the two-element field $`\mathbb{F}_2`$ there are 3 points, $`(0 : 1)`$, $`(1 : 0)`$ and $`(1 : 1)`$. Over the rationals there are infinitely many.

A pair of maps between two spaces is a **representation of the Kronecker quiver**: two vertices, 1 and 2, joined by two arrows $`1 \to 2`$ ([Quivers and path algebras](01-quivers-and-path-algebras.md)). Two representations are **isomorphic** when a change of basis at each vertex carries one pair to the other. By [Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md), only quivers shaped like Dynkin diagrams have finitely many building blocks. The Kronecker quiver has infinitely many, but in good order: two discrete chains, plus one family for each point of $`\mathbb{P}^1`$.

**Every pair of matrices (A, B) of the same size splits, by changes of basis on both sides, into blocks of three kinds: rectangular blocks of sizes (n, n + 1) or (n + 1, n) with no continuous invariant, and square blocks of size (n, n), each sitting over one point of the projective line; the quivers that behave this way, one parameter at a time, are exactly the extended Dynkin diagrams.**

**What kind of fact this is:** a theorem (Weierstrass 1868, Kronecker 1890). The case (1, 1), the bridge to Jordan form, the finite-field counts and the tests for extended Dynkin diagrams are proved in Why it works. Kronecker's splitting of the rectangular blocks, Kac's theorem and Drozd's theorem are stated with key steps and named sources.

### The picture: two chains and a tube over every point

```mermaid
flowchart LR
    subgraph PP["preprojective: (n, n + 1)"]
        P0["(0, 1)"] --> P1["(1, 2)"] --> P2["(2, 3)"] --> P3["(3, 4) …"]
    end
    subgraph R["regular: (n, n), one family per point of P¹"]
        R0["over (0 : 1): (1, 1) ⊂ (2, 2) ⊂ …"]
        R1["over (1 : 1): (1, 1) ⊂ (2, 2) ⊂ …"]
        Rinf["over (1 : 0) = ∞: (1, 1) ⊂ (2, 2) ⊂ …"]
    end
    subgraph PI["preinjective: (n + 1, n)"]
        I3["… (3, 2)"] --> I2["(2, 1)"] --> I1["(1, 0)"]
    end
    PP --> R --> PI
```

The pairs of numbers are dimension vectors: the size of the space at vertex 1, then at vertex 2. Nonzero maps run only from left to right. Each point's chain of square blocks is a **tube**. Schematic: only the three points of $`\mathbb{P}^1`$ over $`\mathbb{F}_2`$ are drawn.

---

## The formula

Carried over, each in one line:

- A **representation** over a field k puts a vector space at each vertex and a matrix on each arrow; its **dimension vector** $`x = (x_1, x_2)`$ lists the dimensions ([Quivers and path algebras](01-quivers-and-path-algebras.md)).
- It is **indecomposable** when it is not a direct sum of two nonzero representations. Every representation is a direct sum of indecomposables, unique up to order (the Krull–Schmidt theorem).
- $`J_e(\lambda)`$ is the e by e **Jordan block**: $`\lambda`$ down the diagonal, ones just above it ([Jordan form](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/10-jordan-canonical-form.md)).
- $`\mathbb{F}_p`$ is the field of the p remainders mod a prime p ([Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md)). $`\mathbb{P}^1`$ over it has $`p + 1`$ points.

New here. A representation of the Kronecker quiver with dimension vector $`(m, n)`$ is a pair $`(A, B)`$ of n by m matrices. A change of basis is an invertible m by m matrix $`g_1`$ at vertex 1 and an invertible n by n matrix $`g_2`$ at vertex 2:

```math
(A, B) \;\sim\; (g_2 A g_1^{-1},\ g_2 B g_1^{-1})
```

**Read it aloud:** two pairs are the same representation when one change of basis on the input side and one on the output side carry both matrices at once.

Over an algebraically closed field (one where every polynomial has a root, such as $`\mathbb{C}`$), **Kronecker's theorem** lists the indecomposables. Write $`\mathrm{Id}_n`$ for the n by n identity matrix:

```math
P_n = \Big(\begin{bmatrix} \mathrm{Id}_n \\ 0 \end{bmatrix}, \begin{bmatrix} 0 \\ \mathrm{Id}_n \end{bmatrix}\Big),\ \ x = (n, n+1); \qquad R_{(\lambda : 1), e} = \big(J_e(\lambda),\ \mathrm{Id}_e\big),\ \ R_{(1 : 0), e} = \big(\mathrm{Id}_e,\ J_e(0)\big),\ \ x = (e, e); \qquad I_n = \big(\begin{bmatrix} \mathrm{Id}_n & 0 \end{bmatrix}, \begin{bmatrix} 0 & \mathrm{Id}_n \end{bmatrix}\big),\ \ x = (n+1, n)
```

**Read it aloud:** every indecomposable pair is a preprojective block $`P_n`$ or a preinjective block $`I_n`$ for some $`n \ge 0`$, or a regular block $`R_{z, e}`$ for a point z of the projective line and a size $`e \ge 1`$; no two on the list are isomorphic. Here n is a size, not a vertex as in [Quivers and path algebras](01-quivers-and-path-algebras.md), where $`P_0`$ and $`P_1`$ are named $`P_2`$ and $`P_1`$.

Over any field the regular blocks sit over **closed points** of $`\mathbb{P}^1`$: irreducible homogeneous polynomials $`f(s, t)`$ of degree d, up to a scalar. The block for f and e has dimension vector $`(de, de)`$, with $`B = \mathrm{Id}`$ and A the companion matrix of $`f(x, 1)^e`$: the standard sparse matrix whose characteristic polynomial is $`f(x, 1)^e`$. A and B swap roles for $`f = t`$. Its **pencil determinant** vanishes only at f:

```math
\det(tA - sB) = c\, f(s, t)^e, \qquad c \ne 0
```

Which dimension vectors carry indecomposables is read off the **Tits form**, the dimension of the change-of-basis group minus the dimension of the space of pairs:

```math
q(x) = x_1^2 + x_2^2 - 2x_1x_2 = (x_1 - x_2)^2
```

**Read it aloud:** q is the square of the gap between the two dimensions: 1 on the rectangular blocks, 0 on the square ones, and at least 4 elsewhere, where nothing is indecomposable.

For any quiver Q, $`q_Q(x) = \sum_i x_i^2 - \sum_{i \to j} x_i x_j`$, one minus term per arrow. Its symmetric matrix is $`C = 2\mathrm{Id} - (\text{adjacency})`$, so $`x^{\mathsf{T}} C x = 2q_Q(x)`$, with $`x^{\mathsf{T}}`$ the vector x written as a row. An **extended Dynkin diagram** is a connected graph whose Tits form is positive semi-definite but not definite: $`q \ge 0`$ everywhere, and $`q(\delta) = 0`$ for a positive vector $`\delta`$, the **null root**. For the Kronecker quiver, $`\delta = (1, 1)`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`\mathbb{F}_p`$ | the field; the field with p elements | $`\mathbb{F}_2`$, $`\mathbb{F}_3`$ | larger p, more points: $`p + 1`$ |
| $`(A, B)`$, $`(m, n)`$, $`x`$ | the two matrices on the arrows; their numbers of columns and rows; the dimension vector $`(x_1, x_2)`$ | $`(a, b)`$; (1, 1) | — |
| $`g_1`$, $`g_2`$, $`c`$ | changes of basis at vertices 1 and 2; a nonzero scalar | scalars $`c_1`$, $`c_2`$; $`c = c_2/c_1`$ | — |
| $`K`$, $`M`$, $`\lambda`$, $`v`$ | stiffness and mass matrices; squared frequency; vibration shape | $`(a, b)`$ with $`\lambda = a/b`$ | M singular: a $`\lambda`$ at $`\infty`$ |
| $`tA - sB`$, $`(s : t)`$ | the pencil and a point where it is read | $`ta - sb`$, zero at $`(a : b)`$ | — |
| $`\mathbb{P}^1`$, $`(a : b)`$ | projective line; a point of it | 3 points over $`\mathbb{F}_2`$ | — |
| $`P_n`$, $`I_n`$, $`R_{z, e}`$, $`\varepsilon`$ | preprojective, preinjective and regular blocks; the size index of a split-off block | (0, 1), (1, 0), $`R_{(a : b), 1}`$ | n or e grows: bigger blocks, same shape |
| $`J_e(\lambda)`$, $`\mathrm{Id}_n`$ | Jordan block; identity matrix | $`J_1(\lambda) = \lambda`$ | — |
| $`f(s, t)`$, $`d`$ | an irreducible homogeneous polynomial (a closed point); its degree | $`s^2 + st + t^2`$ over $`\mathbb{F}_2`$, d = 2 | more closed points, more blocks |
| $`q(x)`$, $`q_Q`$, $`C`$ | Tits form of the Kronecker quiver; of any quiver Q; its symmetric matrix | $`q(1, 1) = 0`$, $`C = \begin{bmatrix} 2 & -2 \\ -2 & 2 \end{bmatrix}`$ | more arrows, q goes negative |
| $`\delta`$; $`A_x(p)`$ | null root; number of absolutely indecomposable classes over $`\mathbb{F}_p`$ | (1, 1); $`p + 1`$ at (1, 1) | a third arrow: $`p^2 + p + 1`$ |

### When it holds

- **Exactly two arrows, same direction.** One arrow leaves only the rank: three indecomposables. Three arrows give (1, 1) a whole projective plane: 7 indecomposables over $`\mathbb{F}_2`$ instead of 3.
- **One base change serves both matrices.** Changed separately, A and B would each reduce to a rank. The invariant $`(a : b)`$ exists because the same $`g_1`$ and $`g_2`$ act on both.
- **The field decides the points.** Over $`\mathbb{C}`$ every regular block sits over some $`(\lambda : 1)`$ or $`\infty`$. Over $`\mathbb{F}_2`$, $`s^2 + st + t^2`$ has no root and gives a fourth (2, 2) block that no Jordan block describes.
- **Jordan form needs B invertible.** Only 6 of the 16 classes of dimension (2, 2) over $`\mathbb{F}_2`$ have B invertible.

---

## Why it works

### Step 0: count parameters, and the projective line appears

Pairs of dimension (1, 1) form a plane. The base changes are two nonzero scalars $`c_1`$, $`c_2`$, sending $`(a, b)`$ to $`(c_2 a / c_1,\ c_2 b / c_1)`$. Only the ratio $`c_2 / c_1`$ acts: one dimension of motion against two of pairs. One parameter survives, the ratio $`(a : b)`$.

In general the group has dimension $`x_1^2 + x_2^2`$, the pairs $`2x_1x_2`$, and scalars act trivially, so at least $`1 - q(x)`$ parameters survive. For the Kronecker quiver that bound is 1 at (n, n) and below 1 elsewhere.

### Step 1: dimension (1, 1), in full

- **The zero pair splits.** If $`a = b = 0`$, the representation is the simple at vertex 1 (one dimension there, nothing at vertex 2) plus the simple at vertex 2: $`(1, 0) \oplus (0, 1)`$.
- **Any other pair is indecomposable.** A splitting would put all of vertex 1 in one piece and all of vertex 2 in the other, with no map between them. That forces $`a = b = 0`$.
- **Two nonzero pairs are isomorphic exactly when they are proportional.** The only base changes are scalars, and they multiply both numbers by the same $`c_2 / c_1`$.

So the indecomposables of dimension (1, 1) are the points of $`\mathbb{P}^1`$. Over $`\mathbb{F}_p`$ there are $`p^2 - 1`$ nonzero pairs in groups of $`p - 1`$:

```math
\frac{p^2 - 1}{p - 1} = p + 1
```

That gives 3 over $`\mathbb{F}_2`$ and 4 over $`\mathbb{F}_3`$: $`(0 : 1)`$, $`(1 : 0)`$, $`(1 : 1)`$ and $`(1 : 2)`$. The checks find the same lists by brute force over all pairs, and the counts 6 and 8 over $`\mathbb{F}_5`$ and $`\mathbb{F}_7`$.

### Step 2: square and regular is Jordan form

Suppose $`(A, B)`$ is square, n by n, with B invertible. Take $`g_2 = B^{-1}`$ and $`g_1 = \mathrm{Id}`$:

```math
(A, B) \;\sim\; (B^{-1}A,\ \mathrm{Id})
```

Now keep the second matrix equal to $`\mathrm{Id}`$. That needs $`g_2 g_1^{-1} = \mathrm{Id}`$, so $`g_2 = g_1`$, and the first matrix moves by $`B^{-1}A \mapsto g_1(B^{-1}A)g_1^{-1}`$. That is similarity. So pairs with B invertible are exactly square matrices up to similarity, and [Jordan form](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/10-jordan-canonical-form.md) classifies them. Over a field that is not algebraically closed, the invariant factors of $`x\mathrm{Id} - B^{-1}A`$ do the same job ([Smith normal form](../06-Schemes%20and%20Modern%20Language/06-smith-normal-form-and-canonical-forms.md)).

An indecomposable matrix up to similarity is a single Jordan block $`J_e(\lambda)`$, or over any field the companion matrix of $`f^e`$ with f irreducible. Its pencil determinant is

```math
\det(tJ_e(\lambda) - s\mathrm{Id}) = (t\lambda - s)^e,
```

which vanishes only at the point $`(\lambda : 1)`$. That is $`R_{(\lambda : 1), e}`$.

The point $`\infty = (1 : 0)`$ is not special: recombining A and B by an invertible 2 by 2 matrix moves the points of $`\mathbb{P}^1`$, and swapping A and B puts $`(\mathrm{Id}, J_e(0))`$ over $`(1 : 0)`$. There the pencil is $`-B`$. So if k is infinite and $`\det(tA - sB)`$ is not identically zero, moving a point where it is nonzero to $`(1 : 0)`$ makes B invertible. Over a finite field every point can be a root, as for $`st(s + t)`$ over $`\mathbb{F}_2`$; the invariant factors of the pencil then do the job. So every **regular pencil** (square, determinant not identically zero) is a sum of blocks $`R_{z, e}`$: Weierstrass's theorem.

**Checked over finite fields.** Over $`\mathbb{F}_2`$, 6 of the 16 classes of dimension (2, 2) have B invertible. Conjugating all 16 matrices separately also gives 6 similarity classes, as $`p^2 + p`$ predicts. Over $`\mathbb{F}_3`$ both counts are 12.

### Step 3: the rectangular blocks, and why they carry no parameter

A description of $`P_n`$ shows why it is rigid. Let $`V_1`$ be the homogeneous polynomials in s and t of degree $`n - 1`$ (dimension n) and $`V_2`$ those of degree n (dimension $`n + 1`$). Let A multiply by s and B by t. In monomial bases this is exactly $`P_n`$.

At any point $`(s_0 : t_0)`$, the map $`t_0A - s_0B`$ multiplies by the linear form $`t_0 s - s_0 t`$, which is injective. No point is special for $`P_n`$: no eigenvalue, no parameter. The preinjective $`I_n`$ is its transpose. Both have $`q(x) = 1`$.

Kronecker's theorem says these blocks split off from any **singular pencil** (one with $`\det(tA - sB) \equiv 0`$, or one that is not square).

<details>
<summary>Key steps of Kronecker's reduction of singular pencils</summary>

Suppose the n by m pencil $`tA - sB`$ has a nonzero kernel over the polynomials in s and t. This always happens when $`m > n`$. Choose a kernel vector $`v(s, t)`$ whose entries are homogeneous of the least possible degree $`\varepsilon`$. This $`\varepsilon`$ is the first **minimal column index**.

Write $`v = \sum_{i=0}^{\varepsilon} s^{\varepsilon - i} t^{i} v_i`$. Comparing coefficients in $`(tA - sB)v = 0`$ gives

$`\displaystyle B v_0 = 0,\quad A v_{i-1} = B v_{i}\ (1 \le i \le \varepsilon),\quad A v_{\varepsilon} = 0`$

This is exactly the pattern of $`I_\varepsilon`$ on its standard basis $`e_0, \dots, e_\varepsilon`$, whose kernel vector is $`(s^{\varepsilon}, s^{\varepsilon - 1}t, \dots, t^{\varepsilon})`$. Minimality makes the vectors $`v_0, \dots, v_\varepsilon`$ independent, and also their images $`Av_0, \dots, Av_{\varepsilon - 1}`$.

Complete these vectors to bases at both vertices. The pair becomes block triangular with $`I_\varepsilon`$ in a corner, and a second use of minimality clears the off-diagonal block. So $`I_\varepsilon`$ splits off as a direct summand.

Repeat until no kernel is left. The same argument on the transposed pencil splits off the blocks $`P_n`$. What remains is square with a determinant that is not identically zero: a regular pencil, handled in Step 2. Full details, in module language: Ringel 1984.

</details>

### Step 4: the full count over a finite field

Combining Steps 1 to 3, the number of indecomposables of dimension $`(m, n)`$ over $`\mathbb{F}_p`$ is Kronecker's list:

- 1 when $`|m - n| = 1`$: one preprojective or one preinjective block.
- At $`(n, n)`$: one block for each closed point f of degree d and each e with $`de = n`$. At (1, 1) that is $`p + 1`$. At (2, 2) it is the $`p + 1`$ points of degree 1, each with $`e = 2`$, plus the monic irreducible quadratics, $`(p^2 - p)/2`$ of them.
- 0 everywhere else.

Over $`\mathbb{F}_2`$, (2, 2) has $`3 + 1 = 4`$ indecomposables, with pencil determinants $`s^2`$, $`t^2`$, $`(s + t)^2 = s^2 + t^2`$ and the irreducible $`s^2 + st + t^2`$. Over $`\mathbb{F}_3`$ it has $`4 + 3 = 7`$. The checks find these numbers by brute force: every pair, every class, and each class's endomorphisms.

### Step 5: extended Dynkin diagrams, the semi-definite ones

The Kronecker quiver is the smallest. The full list:

| Diagram | Vertices | Shape | Null root $`\delta`$ | Sum |
| --- | --- | --- | --- | --- |
| $`\tilde{A}_n`$, $`n \ge 1`$ | $`n + 1`$ | a cycle; for n = 1 two vertices and a double edge, the Kronecker quiver | all 1 | n + 1 |
| $`\tilde{D}_n`$, $`n \ge 4`$ | $`n + 1`$ | a path with two extra leaves at each end | 1, 1, 2, …, 2, 1, 1 | 2n − 2 |
| $`\tilde{E}_6`$ | 7 | three arms of length 2 | centre 3, arms 2, 1 | 12 |
| $`\tilde{E}_7`$ | 8 | arms of length 3, 3, 1 | centre 4; 3, 2, 1; 3, 2, 1; 2 | 18 |
| $`\tilde{E}_8`$ | 9 | arms of length 5, 2, 1 | centre 6; 5, 4, 3, 2, 1; 4, 2; 3 | 30 |

Orientation does not change q; for $`\tilde{A}_n`$ the arrows must not run round the whole cycle. Three facts make each diagram semi-definite and not definite:

1. **$`\delta`$ is in the radical** (the vectors C sends to 0): $`C\delta = 0`$. At each vertex, twice $`\delta_i`$ is the sum over its neighbours; at the centre of $`\tilde{E}_8`$, $`2 \cdot 6 = 5 + 4 + 3`$.
2. **$`\det C = 0`$**, so the form is not definite.
3. **Cutting a vertex with $`\delta_i = 1`$ leaves a Dynkin diagram.** Its leading minors (determinants of top-left corners) are all positive, so its matrix is positive definite (Sylvester's criterion). The last minor is 2 for $`A_1`$, 4 for $`A_3`$ and $`D_4`$, 3 for $`E_6`$, 2 for $`E_7`$, 1 for $`E_8`$.

By Cauchy interlacing, the eigenvalues of C and of the cut matrix alternate, so C has at most one eigenvalue that is not positive, and $`\det C = 0`$ makes it 0. Hence $`q \ge 0`$, with $`q(x) = 0`$ only on multiples of $`\delta`$. That no other connected graph is semi-definite and not definite is proved in Assem, Simson and Skowroński: any other graph is Dynkin or contains one of these as a proper subgraph.

### Step 6: tame, wild, and Kac's theorem

**Tame.** A quiver is **tame** when, in each dimension vector, all but finitely many indecomposables lie in finitely many one-parameter families. The Kronecker quiver is tame: at (n, n) the regular blocks run over $`\mathbb{P}^1`$.

**Wild.** Add a third arrow. Now $`q(1, 1) = 1 + 1 - 3 = -1`$, so 2 parameters survive: the (1, 1) indecomposables are the points $`(a : b : c)`$ of the projective plane, $`p^2 + p + 1`$ over $`\mathbb{F}_p`$. At (n, n), fix the first matrix as $`\mathrm{Id}`$. As in Step 2 this forces $`g_2 = g_1`$, so one $`g_1`$ conjugates the other two matrices at once: simultaneous similarity. That problem contains the modules over every finite-dimensional algebra; a quiver that contains it is **wild**.

**The theorem for quivers** (Donovan and Freislich; Nazarova; both 1973). A connected quiver without oriented cycles has finitely many indecomposables when its graph is Dynkin, is tame with infinitely many when its graph is extended Dynkin, and is wild otherwise.

**Drozd's theorem** (1980). Every finite-dimensional algebra over an algebraically closed field is of finite type, tame or wild, and never both tame and wild.

**Kac's theorem** (1980). For any quiver without loops, over an algebraically closed field:

- the dimension vectors of indecomposables are exactly the positive roots of the Kac–Moody root system of the quiver's graph (vectors built from the matrix C), whatever the orientation;
- at a **real root** ($`q(x) = 1`$ here) there is exactly one indecomposable;
- at an **imaginary root** ($`q(x) \le 0`$) there are infinitely many, in families with $`1 - q(x)`$ parameters.

Over $`\mathbb{F}_p`$, the number of **absolutely indecomposable** classes (those that stay indecomposable over every larger field) is a polynomial $`A_x(p)`$ with integer coefficients, independent of orientation; $`A_{(1,1)}(p) = p + 1`$ here. Kac conjectured the coefficients are never negative; Hausel, Letellier and Rodriguez-Villegas proved it in 2013.

For the Kronecker quiver the positive roots are the real roots $`(n, n + 1)`$, $`(n + 1, n)`$ and the imaginary roots $`(n, n)`$, matching Kronecker's list. Its matrix C is the one that builds the affine Lie algebra of $`\mathfrak{sl}_2`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| vibration: $`K`$ = `[[2, -1], [-1, 1]]`, $`M`$ = `[[1, 0], [0, 0]]` | $`\det(tK - sM)`$: 0 at $`(1 : 1)`$, $`(1 : 0)`$; 1 at $`(0 : 1)`$ | $`t(t - s)`$ |
| a base change | $`K \mapsto \mathrm{Id}_2`$, $`M \mapsto`$ `[[1, 0], [0, 0]]` | $`R_{(1 : 1), 1} \oplus R_{(1 : 0), 1}`$: $`\lambda = 1`$ and $`\infty`$ |
| pairs (a, b) over $`\mathbb{F}_2`$ | $`2^2`$ | 4 |
| drop (0, 0) | splits as $`(1, 0) \oplus (0, 1)`$ | 3 left |
| classes of the 3 | scalars over $`\mathbb{F}_2`$: only $`c = 1`$ | 3 points |
| the same over $`\mathbb{F}_3`$ | $`(9 - 1)/(3 - 1)`$ | 4 points |
| Tits form at (1, 1) | $`1 + 1 - 2 \cdot 1 \cdot 1`$ | 0: imaginary root |
| Tits form at (1, 2), (2, 3) | $`1 + 4 - 4`$, $`4 + 9 - 12`$ | 1, 1: real roots |
| Tits form at (1, 3) | $`1 + 9 - 6`$ | 4: no indecomposable |
| (2, 2) over $`\mathbb{F}_2`$ | 3 points with e = 2, plus $`s^2 + st + t^2`$ | 4 indecomposables |
| (2, 2) with B invertible | $`2^2 + 2`$ similarity classes | 6 of 16 classes |
| three arrows, (1, 1) over $`\mathbb{F}_2`$ | $`4 + 2 + 1`$ | 7 |

**In dimension (1, 1) the Kronecker quiver has exactly $`p + 1`$ indecomposables over $`\mathbb{F}_p`$, one for each point $`(a : b)`$ of the projective line: 3 over $`\mathbb{F}_2`$, 4 over $`\mathbb{F}_3`$.** They are the first members of one family with one parameter, which is what tame means.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Count every class at (1, 1) | 4 over $`\mathbb{F}_2`$, not 3 | the zero pair is $`(1, 0) \oplus (0, 1)`$, not a point |
| Use Jordan form of $`B^{-1}A`$ for every (2, 2) pair | 6 of the 16 classes over $`\mathbb{F}_2`$ | B singular in the other 10, including the block over $`\infty`$ with determinant $`t^2`$ |
| Count only the $`p + 1`$ points at (2, 2) | 3, but there are 4 | the closed point $`s^2 + st + t^2`$ of degree 2 is missing |
| Treat three arrows like two | 7 at (1, 1) over $`\mathbb{F}_2`$, not 3 | $`q(1, 1) = -1`$: two parameters, wild |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. A representation is a list of matrices over $`\mathbb{F}_p`$, stored as flat tuples. Four independent roads meet. Brute force lists every pair, finds the classes as orbits of the base changes, and tests each class by listing its endomorphisms (base-change-compatible maps from the representation to itself): a class is indecomposable when each one is invertible or nilpotent (some power is zero). Kronecker's list predicts the same counts, with the irreducible quadratics found by testing for roots. The Jordan bridge is checked against similarity classes found by conjugation. The extended Dynkin tests use exact integer determinants.

### Python

```python
# The Kronecker quiver -- the check behind the card.  Nothing is imported.
# A representation of a quiver with r arrows 1 -> 2 and dimension vector (m, n) over F_p is
# r matrices of size n by m; a pair (P, Q) of invertible matrices sends each M to Q M P.
# Roads: brute-force classes over F_2 to F_7 against Kronecker's list with P^1's closed points
# counted apart; the Jordan bridge against similarity classes; Tits forms by exact determinants.
def mul(X, Y, a, b, c, p):            # (a by b) times (b by c), flat row-major tuples, mod p
    return tuple(sum(X[i * b + k] * Y[k * c + j] for k in range(b)) % p
                 for i in range(a) for j in range(c))
def tuples(p, L):                      # every length-L tuple over F_p, in lexicographic order
    out = [()]
    for _ in range(L):
        out = [t + (v,) for t in out for v in range(p)]
    return out
def rank(X, r, c, p):                  # Gaussian elimination mod p
    rows, rk = [list(X[i * c:(i + 1) * c]) for i in range(r)], 0
    for j in range(c):
        piv = next((i for i in range(rk, r) if rows[i][j]), None)
        if piv is None: continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        inv = pow(rows[rk][j], p - 2, p)
        rows[rk] = [v * inv % p for v in rows[rk]]
        for i in range(r):
            if i != rk and rows[i][j]:
                f = rows[i][j]
                rows[i] = [(a - f * b) % p for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk
def gl(n, p, GL={}):                   # the invertible n by n matrices over F_p, kept in GL
    if (n, p) not in GL: GL[(n, p)] = [X for X in tuples(p, n * n) if rank(X, n, n, p) == n]
    return GL[(n, p)]
def nilpotent(P, n, p):                # P to the n-th power is zero
    X = tuple(int(i == j) for i in range(n) for j in range(n))
    for _ in range(n): X = mul(X, P, n, n, n, p)
    return not any(X)
def classify(r, m, n, p):              # one representative per class: the least in its orbit
    L, seen, classes = n * m, set(), []
    for rep in tuples(p, r * L):
        if rep in seen: continue
        Ms = [rep[i * L:(i + 1) * L] for i in range(r)]
        seen |= {sum((mul(mul(Q, M, n, n, m, p), P, n, m, m, p) for M in Ms), ())
                 for P in gl(m, p) for Q in gl(n, p)}
        classes.append(Ms)
    return classes
def indecomposable(Ms, m, n, p):       # local endomorphism ring: each map is a unit or nilpotent
    units_m, units_n = set(gl(m, p)), set(gl(n, p))
    for P in tuples(p, m * m):
        MP = [mul(M, P, n, m, m, p) for M in Ms]
        for Q in tuples(p, n * n):
            if all(mul(Q, M, n, n, m, p) == X for M, X in zip(Ms, MP)):
                if not ((P in units_m and Q in units_n) or (nilpotent(P, m, p) and nilpotent(Q, n, p))):
                    return False
    return True
def kronecker_list(m, n, p):           # Kronecker: one at each real root; at (n, n) closed points
    if abs(m - n) == 1: return 1
    if m != n or n == 0: return 0
    quad = sum(1 for c1 in range(p) for c0 in range(p)                # x^2 + c1 x + c0, no root
               if all((x * x + c1 * x + c0) % p for x in range(p)))
    return p + 1 + (quad if n == 2 else 0)        # p + 1 points of degree 1, quad of degree 2
def tits(x, y, r=2): return x * x + y * y - r * x * y
print("Kronecker quiver: two arrows 1 -> 2; a representation is a pair (A, B) of n by m matrices")
for p, dims in [(2, [(a, b) for a in range(4) for b in range(4) if 0 < a + b <= 5]),
                (3, [(a, b) for a in range(3) for b in range(3) if 0 < a + b])]:
    for m, n in dims:
        cls = classify(2, m, n, p)
        ind = [Ms for Ms in cls if indecomposable(Ms, m, n, p)]
        q, pred = tits(m, n), kronecker_list(m, n, p)
        print(f"F_{p} ({m}, {n}): pairs {p ** (2 * m * n)}, classes {len(cls)}, "
              f"indecomposable {len(ind)}, Kronecker's list {pred}, q = {q}")
        assert len(ind) == pred and q == (m - n) ** 2 and (len(ind) > 0) == (q in (0, 1))   # q: the gap squared
        if (m, n) == (1, 1) and p == 3: print("F_3 (1, 1) points (a : b):", *(f"({M[0][0]} : {M[1][0]})" for M in ind))
        if (m, n) == (2, 2):
            forms = []
            for A, B in ind:                                         # det(tA - sB) = s^2, st, t^2
                f = [(B[0] * B[3] - B[1] * B[2]) % p, (A[1] * B[2] + B[1] * A[2] - A[0] * B[3] - B[0] * A[3]) % p,
                     (A[0] * A[3] - A[1] * A[2]) % p]
                lead = next(v for v in f if v)
                forms.append(tuple(v * pow(lead, p - 2, p) % p for v in f))
            print(f"F_{p} (2, 2) det(tA - sB), coefficients of s^2, st, t^2:", sorted(forms))
            with_b, seen, sim = sum(1 for A, B in cls if rank(B, 2, 2, p) == 2), set(), 0
            inverse = {g: h for g in gl(2, p) for h in gl(2, p) if mul(g, h, 2, 2, 2, p) == (1, 0, 0, 1)}
            for X in tuples(p, 4):
                if X not in seen:
                    sim += 1
                    seen |= {mul(mul(g, X, 2, 2, 2, p), inverse[g], 2, 2, 2, p) for g in gl(2, p)}
            print(f"F_{p} (2, 2) classes with B invertible {with_b}, similarity classes of 2 by 2 "
                  f"matrices {sim}, p^2 + p = {p * p + p}")
            assert with_b == sim == p * p + p
            if p == 2: assert sorted(forms) == [(0, 0, 1), (1, 0, 0), (1, 0, 1), (1, 1, 1)]
print("dimension (1, 1): indecomposables with 2 arrows against 3 arrows")
for p in (2, 3, 5, 7):
    two = sum(1 for Ms in classify(2, 1, 1, p) if indecomposable(Ms, 1, 1, p))
    three = sum(1 for Ms in classify(3, 1, 1, p) if indecomposable(Ms, 1, 1, p))
    print(f"F_{p}: two arrows {two} (p + 1 = {p + 1}), three arrows {three} (p^2 + p + 1 = {p * p + p + 1})")
    assert two == p + 1 and three == p * p + p + 1
def det(C):                            # Bareiss elimination: exact integer determinant
    A, n, sign, prev = [row[:] for row in C], len(C), 1, 1
    for k in range(n - 1):
        piv = next((i for i in range(k, n) if A[i][k]), None)
        if piv is None: return 0
        if piv != k: A[k], A[piv], sign = A[piv], A[k], -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                A[i][j] = (A[i][j] * A[k][k] - A[i][k] * A[k][j]) // prev
        prev = A[k][k]
    return sign * A[n - 1][n - 1]
def cartan(nv, edges):                 # C = 2I - adjacency, so x^T C x = 2 q(x)
    C = [[2 * (i == j) for j in range(nv)] for i in range(nv)]
    for i, j in edges: C[i][j], C[j][i] = C[i][j] - 1, C[j][i] - 1
    return C
def arms(lengths):                     # a star: centre 0 and arms of the given lengths
    edges, v = [], 1
    for L in lengths:
        edges += [(0 if k == 0 else v + k - 1, v + k) for k in range(L)]
        v += L
    return v, edges
EXT = [("A~1 (Kronecker)", 2, [(0, 1), (0, 1)], [1, 1], 1, 2),
       ("A~3", 4, [(0, 1), (1, 2), (2, 3), (3, 0)], [1, 1, 1, 1], 3, 4),
       ("D~4", *arms([1, 1, 1, 1]), [2, 1, 1, 1, 1], 4, 4),
       ("E~6", *arms([2, 2, 2]), [3, 2, 1, 2, 1, 2, 1], 2, 3),
       ("E~7", *arms([3, 3, 1]), [4, 3, 2, 1, 3, 2, 1, 2], 3, 2),
       ("E~8", *arms([5, 2, 1]), [6, 5, 4, 3, 2, 1, 4, 2, 3], 5, 1)]
print("extended Dynkin diagrams: null root d, C d, det C, and the Dynkin diagram left by one vertex")
for name, nv, edges, d, cut, dynkin_det in EXT:
    C = cartan(nv, edges)
    Cd = [sum(C[i][j] * d[j] for j in range(nv)) for i in range(nv)]
    D = [[C[i][j] for j in range(nv) if j != cut] for i in range(nv) if i != cut]
    minors = [det([row[:k] for row in D[:k]]) for k in range(1, nv)]
    print(f"{name}: d = {d}, sum {sum(d)}, C d = 0: {not any(Cd)}, det C = {det(C)}, "
          f"minors after cutting a 1: {minors}")
    assert not any(Cd) and det(C) == 0 and all(v > 0 for v in minors) and minors[-1] == dynkin_det
K3 = cartan(2, [(0, 1)] * 3)
print(f"three arrows: q(1, 1) = {tits(1, 1, 3)}, det C = {det(K3)}: indefinite, wild")
assert tits(1, 1, 3) == -1 and det(K3) < 0
Kv, Mv, G1, G2 = [2, -1, -1, 1], [1, 0, 0, 0], [1, 0, 1, 1], [1, 1, 0, 1]   # vibration, joint 2 massless; G1 is g1^-1
pen = [P[0] * P[3] - P[1] * P[2] for s, t in ((1, 1), (1, 0), (0, 1)) for P in [[t * k - s * w for k, w in zip(Kv, Mv)]]]
m22 = lambda X, Y: [X[i] * Y[j] + X[i + 1] * Y[j + 2] for i in (0, 2) for j in (0, 1)]   # exact 2 by 2 product
print(f"vibration K = {Kv}, M = {Mv}, row by row: det(tK - sM) at (1 : 1), (1 : 0), (0 : 1) = {pen}\n"
      f"vibration g2 K g1^-1, g2 M g1^-1 = {[m22(m22(G2, X), G1) for X in (Kv, Mv)]}")
assert pen == [0, 0, 1] and [m22(m22(G2, X), G1) for X in (Kv, Mv)] == [[1, 0, 0, 1], [1, 0, 0, 0]]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Kronecker quiver: two arrows 1 -> 2; a representation is a pair (A, B) of n by m matrices
F_2 (0, 1): pairs 1, classes 1, indecomposable 1, Kronecker's list 1, q = 1
F_2 (0, 2): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 4
F_2 (0, 3): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 9
F_2 (1, 0): pairs 1, classes 1, indecomposable 1, Kronecker's list 1, q = 1
F_2 (1, 1): pairs 4, classes 4, indecomposable 3, Kronecker's list 3, q = 0
F_2 (1, 2): pairs 16, classes 5, indecomposable 1, Kronecker's list 1, q = 1
F_2 (1, 3): pairs 64, classes 5, indecomposable 0, Kronecker's list 0, q = 4
F_2 (2, 0): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 4
F_2 (2, 1): pairs 16, classes 5, indecomposable 1, Kronecker's list 1, q = 1
F_2 (2, 2): pairs 256, classes 16, indecomposable 4, Kronecker's list 4, q = 0
F_2 (2, 2) det(tA - sB), coefficients of s^2, st, t^2: [(0, 0, 1), (1, 0, 0), (1, 0, 1), (1, 1, 1)]
F_2 (2, 2) classes with B invertible 6, similarity classes of 2 by 2 matrices 6, p^2 + p = 6
F_2 (2, 3): pairs 4096, classes 20, indecomposable 1, Kronecker's list 1, q = 1
F_2 (3, 0): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 9
F_2 (3, 1): pairs 64, classes 5, indecomposable 0, Kronecker's list 0, q = 4
F_2 (3, 2): pairs 4096, classes 20, indecomposable 1, Kronecker's list 1, q = 1
F_3 (0, 1): pairs 1, classes 1, indecomposable 1, Kronecker's list 1, q = 1
F_3 (0, 2): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 4
F_3 (1, 0): pairs 1, classes 1, indecomposable 1, Kronecker's list 1, q = 1
F_3 (1, 1): pairs 9, classes 5, indecomposable 4, Kronecker's list 4, q = 0
F_3 (1, 1) points (a : b): (0 : 1) (1 : 0) (1 : 1) (1 : 2)
F_3 (1, 2): pairs 81, classes 6, indecomposable 1, Kronecker's list 1, q = 1
F_3 (2, 0): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 4
F_3 (2, 1): pairs 81, classes 6, indecomposable 1, Kronecker's list 1, q = 1
F_3 (2, 2): pairs 6561, classes 24, indecomposable 7, Kronecker's list 7, q = 0
F_3 (2, 2) det(tA - sB), coefficients of s^2, st, t^2: [(0, 0, 1), (1, 0, 0), (1, 0, 1), (1, 1, 1), (1, 1, 2), (1, 2, 1), (1, 2, 2)]
F_3 (2, 2) classes with B invertible 12, similarity classes of 2 by 2 matrices 12, p^2 + p = 12
dimension (1, 1): indecomposables with 2 arrows against 3 arrows
F_2: two arrows 3 (p + 1 = 3), three arrows 7 (p^2 + p + 1 = 7)
F_3: two arrows 4 (p + 1 = 4), three arrows 13 (p^2 + p + 1 = 13)
F_5: two arrows 6 (p + 1 = 6), three arrows 31 (p^2 + p + 1 = 31)
F_7: two arrows 8 (p + 1 = 8), three arrows 57 (p^2 + p + 1 = 57)
extended Dynkin diagrams: null root d, C d, det C, and the Dynkin diagram left by one vertex
A~1 (Kronecker): d = [1, 1], sum 2, C d = 0: True, det C = 0, minors after cutting a 1: [2]
A~3: d = [1, 1, 1, 1], sum 4, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4]
D~4: d = [2, 1, 1, 1, 1], sum 6, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4, 4]
E~6: d = [3, 2, 1, 2, 1, 2, 1], sum 12, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4, 5, 4, 3]
E~7: d = [4, 3, 2, 1, 3, 2, 1, 2], sum 18, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4, 5, 6, 7, 2]
E~8: d = [6, 5, 4, 3, 2, 1, 4, 2, 3], sum 30, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4, 5, 6, 7, 8, 1]
three arrows: q(1, 1) = -1, det C = -5: indefinite, wild
vibration K = [2, -1, -1, 1], M = [1, 0, 0, 0], row by row: det(tK - sM) at (1 : 1), (1 : 0), (0 : 1) = [0, 0, 1]
vibration g2 K g1^-1, g2 M g1^-1 = [[1, 0, 0, 1], [1, 0, 0, 0]]
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// The Kronecker quiver -- the check behind the card, in Rust with std only.
// A representation of a quiver with r arrows 1 -> 2 and dimension vector (m, n) over F_p is
// r matrices of size n by m; a pair (P, Q) of invertible matrices sends each M to Q M P.
// Same roads as the Python: classes against Kronecker's list, the Jordan bridge, Tits forms.
use std::collections::{HashMap, HashSet};
type Mat = Vec<u32>;
fn mul(x: &[u32], y: &[u32], a: usize, b: usize, c: usize, p: u32) -> Mat {
    let mut out = Vec::with_capacity(a * c);
    for i in 0..a { for j in 0..c { out.push((0..b).map(|k| x[i * b + k] * y[k * c + j]).sum::<u32>() % p); } }
    out
}
fn tuples(p: u32, l: usize) -> Vec<Mat> {
    let mut out: Vec<Mat> = vec![vec![]];
    for _ in 0..l { out = out.iter().flat_map(|t| (0..p).map(move |v| { let mut s = t.clone(); s.push(v); s })).collect(); }
    out
}
fn pw(b: u32, e: u32, p: u32) -> u32 { (0..e).fold(1, |acc, _| acc * b % p) }
fn rank(x: &[u32], r: usize, c: usize, p: u32) -> usize {
    let (mut rows, mut rk): (Vec<Vec<u32>>, usize) = ((0..r).map(|i| x[i * c..(i + 1) * c].to_vec()).collect(), 0);
    for j in 0..c {
        let piv = match (rk..r).find(|&i| rows[i][j] != 0) { Some(i) => i, None => continue };
        rows.swap(rk, piv);
        let inv = pw(rows[rk][j], p - 2, p);
        rows[rk] = rows[rk].iter().map(|v| v * inv % p).collect();
        for i in 0..r {
            let f = rows[i][j];
            if i != rk && f != 0 { rows[i] = (0..c).map(|t| (rows[i][t] + p * p - f * rows[rk][t] % p) % p).collect(); }
        }
        rk += 1;
    }
    rk
}
fn gl(n: usize, p: u32) -> Vec<Mat> { tuples(p, n * n).into_iter().filter(|x| rank(x, n, n, p) == n).collect() }
fn nilpotent(pm: &[u32], n: usize, p: u32) -> bool {
    let mut x: Mat = (0..n * n).map(|k| (k / n == k % n) as u32).collect();
    for _ in 0..n { x = mul(&x, pm, n, n, n, p); }
    x.iter().all(|&v| v == 0)
}
fn classify(r: usize, m: usize, n: usize, p: u32) -> Vec<Vec<Mat>> {
    let (l, gm, gn) = (n * m, gl(m, p), gl(n, p));
    let (mut seen, mut classes): (HashSet<Mat>, Vec<Vec<Mat>>) = (HashSet::new(), vec![]);
    for rep in tuples(p, r * l) {
        if seen.contains(&rep) { continue; }
        let ms: Vec<Mat> = (0..r).map(|i| rep[i * l..(i + 1) * l].to_vec()).collect();
        for pm in &gm { for q in &gn {
            seen.insert(ms.iter().flat_map(|mm| mul(&mul(q, mm, n, n, m, p), pm, n, m, m, p)).collect());
        } }
        classes.push(ms);
    }
    classes
}
fn indecomposable(ms: &[Mat], m: usize, n: usize, p: u32) -> bool {
    let (um, un): (HashSet<Mat>, HashSet<Mat>) = (gl(m, p).into_iter().collect(), gl(n, p).into_iter().collect());
    for pm in tuples(p, m * m) {
        let mp: Vec<Mat> = ms.iter().map(|mm| mul(mm, &pm, n, m, m, p)).collect();
        for q in tuples(p, n * n) {
            if ms.iter().zip(&mp).all(|(mm, x)| &mul(&q, mm, n, n, m, p) == x) {
                if !((um.contains(&pm) && un.contains(&q)) || (nilpotent(&pm, m, p) && nilpotent(&q, n, p))) { return false; }
            }
        }
    }
    true
}
fn kronecker_list(m: usize, n: usize, p: u32) -> usize {
    if m.abs_diff(n) == 1 { return 1; } else if m != n || n == 0 { return 0; }
    let quad = (0..p).flat_map(|c1| (0..p).map(move |c0| (c1, c0)))
        .filter(|&(c1, c0)| (0..p).all(|x| (x * x + c1 * x + c0) % p != 0)).count();
    p as usize + 1 + if n == 2 { quad } else { 0 }
}
fn tits(x: i64, y: i64, r: i64) -> i64 { x * x + y * y - r * x * y }
fn list(v: &[i64]) -> String { format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn det(c: &[Vec<i64>]) -> i64 {
    let (mut a, n, mut sign, mut prev) = (c.to_vec(), c.len(), 1, 1);
    for k in 0..n - 1 {
        let piv = match (k..n).find(|&i| a[i][k] != 0) { Some(i) => i, None => return 0 };
        if piv != k { a.swap(k, piv); sign = -sign; }
        for i in k + 1..n { for j in k + 1..n { a[i][j] = (a[i][j] * a[k][k] - a[i][k] * a[k][j]) / prev; } }
        prev = a[k][k];
    }
    sign * a[n - 1][n - 1]
}
fn cartan(nv: usize, edges: &[(usize, usize)]) -> Vec<Vec<i64>> {
    let mut c: Vec<Vec<i64>> = (0..nv).map(|i| (0..nv).map(|j| 2 * (i == j) as i64).collect()).collect();
    for &(i, j) in edges { c[i][j] -= 1; c[j][i] -= 1; }
    c
}
fn arms(lengths: &[usize]) -> (usize, Vec<(usize, usize)>) {
    let (mut edges, mut v) = (vec![], 1);
    for &l in lengths {
        for k in 0..l { edges.push((if k == 0 { 0 } else { v + k - 1 }, v + k)); }
        v += l;
    }
    (v, edges)
}
fn main() {
    println!("Kronecker quiver: two arrows 1 -> 2; a representation is a pair (A, B) of n by m matrices");
    let f2: Vec<(usize, usize)> = (0..4).flat_map(|a| (0..4).map(move |b| (a, b))).filter(|&(a, b)| a + b > 0 && a + b <= 5).collect();
    let f3: Vec<(usize, usize)> = (0..3).flat_map(|a| (0..3).map(move |b| (a, b))).filter(|&(a, b)| a + b > 0).collect();
    for (p, dims) in [(2u32, f2), (3u32, f3)] {
        for (m, n) in dims {
            let cls = classify(2, m, n, p);
            let ind: Vec<&Vec<Mat>> = cls.iter().filter(|ms| indecomposable(ms, m, n, p)).collect();
            let (q, pred) = (tits(m as i64, n as i64, 2), kronecker_list(m, n, p));
            println!("F_{} ({}, {}): pairs {}, classes {}, indecomposable {}, Kronecker's list {}, q = {}",
                p, m, n, p.pow((2 * m * n) as u32), cls.len(), ind.len(), pred, q);
            assert!(ind.len() == pred && q == (m as i64 - n as i64).pow(2) && (ind.len() > 0) == (q == 0 || q == 1));   // q: the gap squared
            if (m, n) == (1, 1) && p == 3 { println!("F_3 (1, 1) points (a : b): {}",
                ind.iter().map(|ms| format!("({} : {})", ms[0][0], ms[1][0])).collect::<Vec<_>>().join(" ")); }
            if (m, n) == (2, 2) {
                let mut forms: Vec<Vec<u32>> = ind.iter().map(|ms| {
                    let (a, b, pp) = (&ms[0], &ms[1], p * p * 4);
                    let f = vec![(b[0] * b[3] + pp - b[1] * b[2]) % p,
                                 (a[1] * b[2] + b[1] * a[2] + 2 * pp - a[0] * b[3] - b[0] * a[3]) % p,
                                 (a[0] * a[3] + pp - a[1] * a[2]) % p];
                    let inv = pw(*f.iter().find(|&&v| v != 0).unwrap(), p - 2, p);
                    f.iter().map(|v| v * inv % p).collect()
                }).collect();
                forms.sort(); let fs: Vec<String> = forms.iter().map(|f| format!("({}, {}, {})", f[0], f[1], f[2])).collect();
                println!("F_{} (2, 2) det(tA - sB), coefficients of s^2, st, t^2: [{}]", p, fs.join(", "));
                let (with_b, mut seen, mut sim) = (cls.iter().filter(|ms| rank(&ms[1], 2, 2, p) == 2).count(), HashSet::<Mat>::new(), 0usize);
                let g2 = gl(2, p);
                let mut inverse: HashMap<Mat, Mat> = HashMap::new();
                for g in &g2 { for h in &g2 { if mul(g, h, 2, 2, 2, p) == vec![1, 0, 0, 1] { inverse.insert(g.clone(), h.clone()); } } }
                for x in tuples(p, 4) {
                    if !seen.contains(&x) { sim += 1; for g in &g2 { seen.insert(mul(&mul(g, &x, 2, 2, 2, p), &inverse[g], 2, 2, 2, p)); } }
                }
                println!("F_{} (2, 2) classes with B invertible {}, similarity classes of 2 by 2 matrices {}, p^2 + p = {}", p, with_b, sim, p * p + p);
                assert!(with_b == sim && sim == (p * p + p) as usize);
                if p == 2 { assert_eq!(forms, vec![vec![0, 0, 1], vec![1, 0, 0], vec![1, 0, 1], vec![1, 1, 1]]); }
            }
        }
    }
    println!("dimension (1, 1): indecomposables with 2 arrows against 3 arrows");
    for p in [2u32, 3, 5, 7] {
        let two = classify(2, 1, 1, p).iter().filter(|ms| indecomposable(ms, 1, 1, p)).count();
        let three = classify(3, 1, 1, p).iter().filter(|ms| indecomposable(ms, 1, 1, p)).count();
        println!("F_{}: two arrows {} (p + 1 = {}), three arrows {} (p^2 + p + 1 = {})", p, two, p + 1, three, p * p + p + 1);
        assert!(two == (p + 1) as usize && three == (p * p + p + 1) as usize);
    }
    let ext: Vec<(&str, (usize, Vec<(usize, usize)>), Vec<i64>, usize, i64)> = vec![
        ("A~1 (Kronecker)", (2, vec![(0, 1), (0, 1)]), vec![1, 1], 1, 2),
        ("A~3", (4, vec![(0, 1), (1, 2), (2, 3), (3, 0)]), vec![1, 1, 1, 1], 3, 4),
        ("D~4", arms(&[1, 1, 1, 1]), vec![2, 1, 1, 1, 1], 4, 4),
        ("E~6", arms(&[2, 2, 2]), vec![3, 2, 1, 2, 1, 2, 1], 2, 3),
        ("E~7", arms(&[3, 3, 1]), vec![4, 3, 2, 1, 3, 2, 1, 2], 3, 2),
        ("E~8", arms(&[5, 2, 1]), vec![6, 5, 4, 3, 2, 1, 4, 2, 3], 5, 1)];
    println!("extended Dynkin diagrams: null root d, C d, det C, and the Dynkin diagram left by one vertex");
    for (name, (nv, edges), d, cut, dynkin_det) in ext {
        let c = cartan(nv, &edges);
        let cd: Vec<i64> = (0..nv).map(|i| (0..nv).map(|j| c[i][j] * d[j]).sum()).collect();
        let dd: Vec<Vec<i64>> = (0..nv).filter(|&i| i != cut).map(|i| (0..nv).filter(|&j| j != cut).map(|j| c[i][j]).collect()).collect();
        let minors: Vec<i64> = (1..nv).map(|k| det(&dd[..k].iter().map(|row| row[..k].to_vec()).collect::<Vec<_>>())).collect();
        let zero = cd.iter().all(|&v| v == 0);
        println!("{}: d = {}, sum {}, C d = 0: {}, det C = {}, minors after cutting a 1: {}",
            name, list(&d), d.iter().sum::<i64>(), if zero { "True" } else { "False" }, det(&c), list(&minors));
        assert!(zero && det(&c) == 0 && minors.iter().all(|&v| v > 0) && minors[nv - 2] == dynkin_det);
    }
    let k3 = cartan(2, &[(0, 1), (0, 1), (0, 1)]);
    println!("three arrows: q(1, 1) = {}, det C = {}: indefinite, wild", tits(1, 1, 3), det(&k3));
    assert!(tits(1, 1, 3) == -1 && det(&k3) < 0);
    let (kv, mv, g1, g2) = (vec![2i64, -1, -1, 1], vec![1i64, 0, 0, 0], vec![1i64, 0, 1, 1], vec![1i64, 1, 0, 1]);   // vibration; g1 is g1^-1
    let pen: Vec<i64> = [(1i64, 1i64), (1, 0), (0, 1)].iter().map(|&(s, t)| (0..4).map(|k| t * kv[k] - s * mv[k]).collect::<Vec<i64>>())
        .map(|w| w[0] * w[3] - w[1] * w[2]).collect();   // det(tK - sM) at three points
    let m22 = |x: &[i64], y: &[i64]| -> Vec<i64> { (0..4).map(|k| x[k / 2 * 2] * y[k % 2] + x[k / 2 * 2 + 1] * y[k % 2 + 2]).collect() };   // exact
    let bc: Vec<Vec<i64>> = [&kv, &mv].iter().map(|x| m22(&m22(&g2, x), &g1)).collect();
    println!("vibration K = {}, M = {}, row by row: det(tK - sM) at (1 : 1), (1 : 0), (0 : 1) = {}", list(&kv), list(&mv), list(&pen));
    println!("vibration g2 K g1^-1, g2 M g1^-1 = [{}, {}]", list(&bc[0]), list(&bc[1]));
    assert!(pen == vec![0, 0, 1] && bc == vec![vec![1, 0, 0, 1], vec![1, 0, 0, 0]]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Kronecker quiver: two arrows 1 -> 2; a representation is a pair (A, B) of n by m matrices
F_2 (0, 1): pairs 1, classes 1, indecomposable 1, Kronecker's list 1, q = 1
F_2 (0, 2): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 4
F_2 (0, 3): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 9
F_2 (1, 0): pairs 1, classes 1, indecomposable 1, Kronecker's list 1, q = 1
F_2 (1, 1): pairs 4, classes 4, indecomposable 3, Kronecker's list 3, q = 0
F_2 (1, 2): pairs 16, classes 5, indecomposable 1, Kronecker's list 1, q = 1
F_2 (1, 3): pairs 64, classes 5, indecomposable 0, Kronecker's list 0, q = 4
F_2 (2, 0): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 4
F_2 (2, 1): pairs 16, classes 5, indecomposable 1, Kronecker's list 1, q = 1
F_2 (2, 2): pairs 256, classes 16, indecomposable 4, Kronecker's list 4, q = 0
F_2 (2, 2) det(tA - sB), coefficients of s^2, st, t^2: [(0, 0, 1), (1, 0, 0), (1, 0, 1), (1, 1, 1)]
F_2 (2, 2) classes with B invertible 6, similarity classes of 2 by 2 matrices 6, p^2 + p = 6
F_2 (2, 3): pairs 4096, classes 20, indecomposable 1, Kronecker's list 1, q = 1
F_2 (3, 0): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 9
F_2 (3, 1): pairs 64, classes 5, indecomposable 0, Kronecker's list 0, q = 4
F_2 (3, 2): pairs 4096, classes 20, indecomposable 1, Kronecker's list 1, q = 1
F_3 (0, 1): pairs 1, classes 1, indecomposable 1, Kronecker's list 1, q = 1
F_3 (0, 2): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 4
F_3 (1, 0): pairs 1, classes 1, indecomposable 1, Kronecker's list 1, q = 1
F_3 (1, 1): pairs 9, classes 5, indecomposable 4, Kronecker's list 4, q = 0
F_3 (1, 1) points (a : b): (0 : 1) (1 : 0) (1 : 1) (1 : 2)
F_3 (1, 2): pairs 81, classes 6, indecomposable 1, Kronecker's list 1, q = 1
F_3 (2, 0): pairs 1, classes 1, indecomposable 0, Kronecker's list 0, q = 4
F_3 (2, 1): pairs 81, classes 6, indecomposable 1, Kronecker's list 1, q = 1
F_3 (2, 2): pairs 6561, classes 24, indecomposable 7, Kronecker's list 7, q = 0
F_3 (2, 2) det(tA - sB), coefficients of s^2, st, t^2: [(0, 0, 1), (1, 0, 0), (1, 0, 1), (1, 1, 1), (1, 1, 2), (1, 2, 1), (1, 2, 2)]
F_3 (2, 2) classes with B invertible 12, similarity classes of 2 by 2 matrices 12, p^2 + p = 12
dimension (1, 1): indecomposables with 2 arrows against 3 arrows
F_2: two arrows 3 (p + 1 = 3), three arrows 7 (p^2 + p + 1 = 7)
F_3: two arrows 4 (p + 1 = 4), three arrows 13 (p^2 + p + 1 = 13)
F_5: two arrows 6 (p + 1 = 6), three arrows 31 (p^2 + p + 1 = 31)
F_7: two arrows 8 (p + 1 = 8), three arrows 57 (p^2 + p + 1 = 57)
extended Dynkin diagrams: null root d, C d, det C, and the Dynkin diagram left by one vertex
A~1 (Kronecker): d = [1, 1], sum 2, C d = 0: True, det C = 0, minors after cutting a 1: [2]
A~3: d = [1, 1, 1, 1], sum 4, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4]
D~4: d = [2, 1, 1, 1, 1], sum 6, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4, 4]
E~6: d = [3, 2, 1, 2, 1, 2, 1], sum 12, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4, 5, 4, 3]
E~7: d = [4, 3, 2, 1, 3, 2, 1, 2], sum 18, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4, 5, 6, 7, 2]
E~8: d = [6, 5, 4, 3, 2, 1, 4, 2, 3], sum 30, C d = 0: True, det C = 0, minors after cutting a 1: [2, 3, 4, 5, 6, 7, 8, 1]
three arrows: q(1, 1) = -1, det C = -5: indefinite, wild
vibration K = [2, -1, -1, 1], M = [1, 0, 0, 0], row by row: det(tK - sM) at (1 : 1), (1 : 0), (0 : 1) = [0, 0, 1]
vibration g2 K g1^-1, g2 M g1^-1 = [[1, 0, 0, 1], [1, 0, 0, 0]]
ALL CHECKS PASS
```

### Lean

Lean proves dimension (1, 1) in full over any field, and the Kronecker quiver's Tits form for all whole numbers.

- Take any field $`k`$ and a pair $`(a, b)`$ of numbers in it. Then the pair is indecomposable exactly when it is not $`(0, 0)`$.
- Take two nonzero pairs $`(a, b)`$ and $`(a', b')`$. Then they are isomorphic exactly when they give the same point $`(a : b)`$ of $`\mathbb{P}^1`$.
- Take a finite field with N elements, such as $`\mathbb{F}_p`$ with $`N = p`$. Then dimension (1, 1) has exactly $`N + 1`$ indecomposables, up to isomorphism.
- Take any whole numbers $`x_1`$ and $`x_2`$. Then the Tits form is $`q(x) = (x_1 - x_2)^2`$.
- So q is 0 on square vectors, 1 when the gap is 1, and at least 4 when the gap is 2 or more.
- The worked numbers check too: $`p + 1`$ points for p = 2, 3, 5, 7, the Tits values, both matrices C and the vibration base change.

Kronecker's list beyond dimension (1, 1) and the extended Dynkin diagrams are left to the Python and Rust checks, on the printed cases.

```lean
-- The Kronecker quiver: in dimension (1, 1) the indecomposable pairs of linear maps, up to change of basis, are exactly the points of the projective line, q + 1 of them over a field with q elements, and the Tits form is the squared gap (x₁ - x₂)^2.
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open Projectivization

namespace Kronecker

variable {K : Type*} [Field K]

/-- A representation of the Kronecker quiver (two arrows `1 → 2`) is a pair of linear maps
`A B : V₁ → V₂`. It is decomposable when both spaces split as `V₁ = U₁ ⊕ W₁`, `V₂ = U₂ ⊕ W₂`,
with `A` and `B` both sending `U₁` into `U₂` and `W₁` into `W₂`, and neither piece zero. -/
def Decomposable {V₁ V₂ : Type*} [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂]
    [Module K V₂] (A B : V₁ →ₗ[K] V₂) : Prop :=
  ∃ (U₁ W₁ : Submodule K V₁) (U₂ W₂ : Submodule K V₂),
    IsCompl U₁ W₁ ∧ IsCompl U₂ W₂ ∧
    U₁.map A ≤ U₂ ∧ U₁.map B ≤ U₂ ∧ W₁.map A ≤ W₂ ∧ W₁.map B ≤ W₂ ∧
    (U₁ ≠ ⊥ ∨ U₂ ≠ ⊥) ∧ (W₁ ≠ ⊥ ∨ W₂ ≠ ⊥)

/-- A representation is indecomposable when it is nonzero and not a direct sum of two
nonzero representations. -/
def Indecomposable {V₁ V₂ : Type*} [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂]
    [Module K V₂] (A B : V₁ →ₗ[K] V₂) : Prop :=
  (Nontrivial V₁ ∨ Nontrivial V₂) ∧ ¬ Decomposable A B

/-- Two representations are isomorphic when one change of basis `g₁` at vertex 1 and one
change of basis `g₂` at vertex 2 carry both maps at once: `g₂ A = A' g₁` and `g₂ B = B' g₁`. -/
def Iso {V₁ V₂ V₁' V₂' : Type*} [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂]
    [Module K V₂] [AddCommGroup V₁'] [Module K V₁'] [AddCommGroup V₂'] [Module K V₂']
    (A B : V₁ →ₗ[K] V₂) (A' B' : V₁' →ₗ[K] V₂') : Prop :=
  ∃ (g₁ : V₁ ≃ₗ[K] V₁') (g₂ : V₂ ≃ₗ[K] V₂'),
    (g₂ : V₂ →ₗ[K] V₂') ∘ₗ A = A' ∘ₗ (g₁ : V₁ →ₗ[K] V₁') ∧
    (g₂ : V₂ →ₗ[K] V₂') ∘ₗ B = B' ∘ₗ (g₁ : V₁ →ₗ[K] V₁')

/-- The representation of dimension vector (1, 1) given by a pair of numbers `(a, b)`:
both spaces are `K`, and the two arrows multiply by `a` and by `b`. -/
def pairRep (a : K) : K →ₗ[K] K := a • LinearMap.id

theorem pairRep_map_top_le_bot_iff (a : K) :
    (⊤ : Submodule K K).map (pairRep a) ≤ ⊥ ↔ a = 0 := by
  constructor
  · intro h
    have := h (Submodule.mem_map_of_mem (f := pairRep a) (Submodule.mem_top (x := (1 : K))))
    simpa [pairRep] using this
  · rintro rfl
    simp [pairRep]

theorem indecomposable_pairRep_iff (a b : K) :
    Indecomposable (pairRep a) (pairRep b) ↔ (a, b) ≠ 0 := by
  unfold Indecomposable Decomposable
  constructor
  · rintro ⟨_, h⟩ hab
    apply h
    simp only [Prod.ext_iff, Prod.fst_zero, Prod.snd_zero] at hab
    obtain ⟨rfl, rfl⟩ := hab
    refine ⟨⊤, ⊥, ⊥, ⊤, isCompl_top_bot, isCompl_bot_top, ?_, ?_, by simp, by simp,
      Or.inl top_ne_bot, Or.inr top_ne_bot⟩ <;> simp [pairRep]
  · intro hab
    refine ⟨Or.inl inferInstance, ?_⟩
    rintro ⟨U₁, W₁, U₂, W₂, h1, h2, hA, hB, hA', hB', hU, hW⟩
    have hab' : ¬ (a = 0 ∧ b = 0) := by simpa [Prod.ext_iff] using hab
    rw [← pairRep_map_top_le_bot_iff a, ← pairRep_map_top_le_bot_iff b] at hab'
    rcases Ideal.eq_bot_or_top U₁ with rfl | rfl <;>
    rcases Ideal.eq_bot_or_top W₁ with rfl | rfl <;>
    rcases Ideal.eq_bot_or_top U₂ with rfl | rfl <;>
    rcases Ideal.eq_bot_or_top W₂ with rfl | rfl <;>
    try simp_all
    all_goals exact absurd h2.inf_eq_bot (by simp)

theorem linearEquiv_self_apply (g : K ≃ₗ[K] K) (x : K) : g x = x * g 1 := by
  rw [← smul_eq_mul, ← map_smul, smul_eq_mul, mul_one]

theorem iso_pairRep_iff (a b a' b' : K) (h : (a, b) ≠ 0) (h' : (a', b') ≠ 0) :
    Iso (pairRep a) (pairRep b) (pairRep a') (pairRep b') ↔
      mk K (a, b) h = mk K (a', b') h' := by
  rw [mk_eq_mk_iff']
  constructor
  · rintro ⟨g₁, g₂, hA, hB⟩
    have e1 := LinearMap.congr_fun hA 1
    have e2 := LinearMap.congr_fun hB 1
    simp only [LinearMap.comp_apply, pairRep, LinearMap.smul_apply, LinearMap.id_apply,
      LinearEquiv.coe_coe, smul_eq_mul, mul_one] at e1 e2
    rw [linearEquiv_self_apply g₂] at e1 e2
    have c1 : g₁ 1 ≠ 0 := by simp
    have c2 : g₂ 1 ≠ 0 := by simp
    refine ⟨g₁ 1 / g₂ 1, ?_⟩
    ext
    · simp
      field_simp
      linear_combination -e1
    · simp
      field_simp
      linear_combination -e2
  · rintro ⟨u, hu⟩
    simp only [Prod.ext_iff, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at hu
    obtain ⟨rfl, rfl⟩ := hu
    have hu0 : u ≠ 0 := by
      rintro rfl
      exact h (by simp)
    refine ⟨LinearEquiv.refl K K, LinearEquiv.smulOfNeZero K K u⁻¹ (inv_ne_zero hu0), ?_, ?_⟩ <;>
      ext <;> simp [pairRep] <;> field_simp

/-- Dimension (1, 1), over any field: the pair `(a, b)` is indecomposable exactly when it is
not `(0, 0)`, and two nonzero pairs are isomorphic exactly when they give the same point
`(a : b)` of the projective line. So the indecomposables of dimension (1, 1) are the points
of `ℙ¹`. -/
theorem dim_one_one_indecomposables_are_points_of_projective_line :
    (∀ a b : K, Indecomposable (pairRep a) (pairRep b) ↔ (a, b) ≠ 0) ∧
    (∀ (a b a' b' : K) (h : (a, b) ≠ 0) (h' : (a', b') ≠ 0),
      Iso (pairRep a) (pairRep b) (pairRep a') (pairRep b') ↔
        mk K (a, b) h = mk K (a', b') h') :=
  ⟨indecomposable_pairRep_iff, iso_pairRep_iff⟩

/-- Over a finite field with `q` elements, the Kronecker quiver has exactly `q + 1`
isomorphism classes of indecomposable representations of dimension (1, 1). -/
theorem card_dim_one_one_indecomposables [Finite K] :
    Nat.card (Quot (fun x y : {v : K × K // Indecomposable (pairRep v.1) (pairRep v.2)} =>
      Iso (pairRep x.1.1) (pairRep x.1.2) (pairRep y.1.1) (pairRep y.1.2))) =
      Nat.card K + 1 := by
  let f : Quot (fun x y : {v : K × K // Indecomposable (pairRep v.1) (pairRep v.2)} =>
      Iso (pairRep x.1.1) (pairRep x.1.2) (pairRep y.1.1) (pairRep y.1.2)) → Projectivization K (K × K) :=
    Quot.lift (fun x => mk K x.1 ((indecomposable_pairRep_iff _ _).1 x.2))
      (fun x y hxy => (iso_pairRep_iff _ _ _ _ _ _).1 hxy)
  have hf : Function.Bijective f := by
    constructor
    · intro x y hxy
      induction x using Quot.ind
      induction y using Quot.ind
      exact Quot.sound ((iso_pairRep_iff _ _ _ _ _ _).2 hxy)
    · intro p
      induction p using Projectivization.ind with
      | h v hv => exact ⟨Quot.mk _ ⟨v, (indecomposable_pairRep_iff _ _).2 hv⟩, rfl⟩
  rw [Nat.card_eq_of_bijective f hf]
  exact card_of_finrank_two K (K × K) (by simp)

/-- The Tits form of a quiver with `r` arrows `1 → 2`: `q(x) = x₁² + x₂² - r x₁ x₂`. -/
def tits (r x₁ x₂ : ℤ) : ℤ := x₁ ^ 2 + x₂ ^ 2 - r * x₁ * x₂

/-- For the Kronecker quiver (two arrows) the Tits form is the squared gap `(x₁ - x₂)²`:
0 on the square dimension vectors `(n, n)`, 1 on the rectangular ones `(n, n + 1)` and
`(n + 1, n)`, and at least 4 everywhere else. -/
theorem tits_kronecker_eq_sq_gap (x₁ x₂ : ℤ) :
    tits 2 x₁ x₂ = (x₁ - x₂) ^ 2 ∧
    (x₁ = x₂ → tits 2 x₁ x₂ = 0) ∧
    (|x₁ - x₂| = 1 → tits 2 x₁ x₂ = 1) ∧
    (2 ≤ |x₁ - x₂| → 4 ≤ tits 2 x₁ x₂) := by
  have key : tits 2 x₁ x₂ = (x₁ - x₂) ^ 2 := by unfold tits; ring
  refine ⟨key, fun h => by rw [key, h, sub_self]; norm_num, fun h => ?_, fun h => ?_⟩
  · rw [key, ← sq_abs, h]; norm_num
  · rw [key, ← sq_abs]; nlinarith

end Kronecker

open Kronecker

/-! Worked numbers from the card. -/

-- Points of ℙ¹: (p² - 1)/(p - 1) = p + 1, so 3 over F₂, 4 over F₃, 6 over F₅, 8 over F₇.
example : (2 ^ 2 - 1) / (2 - 1) = 3 := by norm_num
example : (3 ^ 2 - 1) / (3 - 1) = 4 := by norm_num
example : (5 ^ 2 - 1) / (5 - 1) = 6 := by norm_num
example : (7 ^ 2 - 1) / (7 - 1) = 8 := by norm_num

-- Three arrows at (1, 1): p² + p + 1 points of the projective plane: 7, 13, 31, 57.
example : (2 ^ 2 + 2 + 1, 3 ^ 2 + 3 + 1, 5 ^ 2 + 5 + 1, 7 ^ 2 + 7 + 1) = (7, 13, 31, 57) := by
  norm_num

-- Tits form values: q(1, 1) = 0, q(1, 2) = q(2, 3) = 1, q(1, 3) = 4; three arrows q(1, 1) = -1.
example : tits 2 1 1 = 0 := by decide
example : tits 2 1 2 = 1 := by decide
example : tits 2 2 3 = 1 := by decide
example : tits 2 1 3 = 4 := by decide
example : tits 3 1 1 = -1 := by decide

-- Monic quadratics x² + c₁x + c₀ with no root: 1 over F₂ (x² + x + 1), 3 over F₃.
example : (Finset.univ.filter
    (fun c : ZMod 2 × ZMod 2 => ∀ x : ZMod 2, x * x + c.1 * x + c.2 ≠ 0)).card = 1 := by
  decide
example : (Finset.univ.filter
    (fun c : ZMod 3 × ZMod 3 => ∀ x : ZMod 3, x * x + c.1 * x + c.2 ≠ 0)).card = 3 := by
  decide

-- Dimension (2, 2): (p + 1) + (p² - p)/2 indecomposables: 4 over F₂, 7 over F₃;
-- with B invertible, p² + p similarity classes: 6 over F₂, 12 over F₃.
example : (2 + 1) + (2 ^ 2 - 2) / 2 = 4 := by norm_num
example : (3 + 1) + (3 ^ 2 - 3) / 2 = 7 := by norm_num
example : (2 ^ 2 + 2, 3 ^ 2 + 3) = (6, 12) := by norm_num

-- Null roots: C δ = 0 for the Kronecker quiver, C = [[2, -2], [-2, 2]], δ = (1, 1),
-- and at the centre of E~8: 2 · 6 = 5 + 4 + 3.
example : (!![2, -2; -2, 2] : Matrix (Fin 2) (Fin 2) ℤ).mulVec ![1, 1] = 0 := by decide
example : (!![2, -2; -2, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = 0 := by decide
example : 2 * 6 = 5 + 4 + 3 := by norm_num
-- Three arrows: C = [[2, -3], [-3, 2]] has det -5, indefinite.
example : (!![2, -3; -3, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = -5 := by decide

-- Vibration: K = [[2, -1], [-1, 1]], M = [[1, 0], [0, 0]]; det(tK - sM) at (1 : 1), (1 : 0), (0 : 1).
example : (!![2 - 1, -1; -1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 0 := by decide
example : (!![-1, 0; 0, 0] : Matrix (Fin 2) (Fin 2) ℤ).det = 0 := by decide
example : (!![2, -1; -1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by decide
-- The base change g₂ = [[1, 1], [0, 1]], g₁⁻¹ = [[1, 0], [1, 1]] sends (K, M) to (Id, M).
example : !![(1 : ℤ), 1; 0, 1] * !![2, -1; -1, 1] * !![1, 0; 1, 1] = 1 := by decide
example : !![(1 : ℤ), 1; 0, 1] * !![1, 0; 0, 0] * !![1, 0; 1, 1] = !![1, 0; 0, 0] := by decide

#print axioms pairRep_map_top_le_bot_iff
#print axioms indecomposable_pairRep_iff
#print axioms linearEquiv_self_apply
#print axioms iso_pairRep_iff
#print axioms dim_one_one_indecomposables_are_points_of_projective_line
#print axioms card_dim_one_one_indecomposables
#print axioms tits_kronecker_eq_sq_gap
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'Kronecker.pairRep_map_top_le_bot_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Kronecker.indecomposable_pairRep_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Kronecker.linearEquiv_self_apply' depends on axioms: [propext, Quot.sound]
'Kronecker.iso_pairRep_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Kronecker.dim_one_one_indecomposables_are_points_of_projective_line' depends on axioms: [propext, Classical.choice, Quot.sound]
'Kronecker.card_dim_one_one_indecomposables' depends on axioms: [propext, Classical.choice, Quot.sound]
'Kronecker.tits_kronecker_eq_sq_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: how many indecomposables of dimension (3, 3) over $`\mathbb{F}_2`$?** In the Rust, change `a + b <= 5` to `a + b <= 6`. It finds 52 classes and 5 indecomposables, then stops, because `kronecker_list` knows closed points only up to degree 2 and says 3. The missing 2 are the irreducible cubics $`x^3 + x + 1`$ and $`x^3 + x^2 + 1`$.
> - **Guess first: four arrows at (1, 1).** In the last brute-force loop, change `classify(3, 1, 1, p)` to `classify(4, 1, 1, p)`. Over $`\mathbb{F}_2`$ it prints 15, that is $`p^3 + p^2 + p + 1`$: three parameters. The assert then stops the run.
> - **Guess first: is $`\tilde{D}_5`$ semi-definite?** Add `("D~5", 6, [(0, 2), (1, 2), (2, 3), (3, 4), (3, 5)], [1, 1, 2, 2, 1, 1], 0, 4)` to `EXT`. It prints `C d = 0: True`, `det C = 0` and minors `[2, 3, 4, 5, 4]`, ending in 4 for $`D_5`$.
> - **Guess first: a wrong null root.** In the $`\tilde{E}_8`$ row, change the last 3 of $`\delta`$ to 2. `C d = 0` prints `False` and the assert stops the run.

---

## The usual mistake

> [!warning]
> **Reaching for Jordan form of $`B^{-1}A`$ without checking that B is invertible.** Over $`\mathbb{F}_2`$ it covers only 6 of the 16 classes of dimension (2, 2). It misses the block over $`\infty`$ (pencil determinant $`t^2`$) and every pair with a rectangular block. Split off the rectangular blocks first, then move a point where the pencil is invertible to $`(1 : 0)`$, where the pencil is $`-B`$.
>
> Smaller traps:
> - **Counting the zero pair as a point.** At (1, 1) there are 4 classes over $`\mathbb{F}_2`$ but only 3 indecomposables: $`(0, 0)`$ splits.
> - **Expecting $`p + 1`$ blocks at every (n, n).** At (2, 2) over $`\mathbb{F}_2`$ there are 4, because $`s^2 + st + t^2`$ adds one; over $`\mathbb{F}_3`$ there are 7, not 4.
> - **Reading $`q(x) = 0`$ as one indecomposable.** Exactly one holds only at real roots, where $`q = 1`$. At (1, 1), $`q = 0`$ and there is a family.
> - **Thinking a third arrow adds a little.** At (1, 1) over $`\mathbb{F}_7`$ two arrows give 8 indecomposables and three give 57.

---

## Where you meet it in real life

- **Structural vibration.** Finite-element models give $`Kv = \lambda Mv`$; the squared frequencies are the points of the regular part. The QZ algorithm in numerical libraries finds them without inverting M, so a singular M yields a point at $`\infty`$.
- **Circuit simulation.** A circuit obeys $`E\dot{x} = Fx`$, with $`\dot{x}`$ the rate of change of the state x and E singular. It has a unique solution from each consistent start exactly when $`sE - F`$ is a regular pencil. Its blocks over $`\infty`$ are the algebraic constraints; the largest sets the index, which decides how hard the system is to integrate.
- **Control theory.** For a controllable system $`\dot{x} = Fx + Gu`$, with input u, the pencil $`\begin{bmatrix} s\mathrm{Id} - F & G \end{bmatrix}`$ is rectangular. The sizes of its rectangular blocks are the controllability indices used in feedback design.
- **Sheaves on the projective line.** The blocks $`P_n`$ match line bundles on $`\mathbb{P}^1`$, and regular blocks match sheaves at one point; [Tilting in outline](06-tilting-modules-and-derived-equivalences-in-outline.md) makes this an equivalence of derived categories (both sides have the same chain complexes up to equivalence).

> **Say it back**
> A representation of the Kronecker quiver is a pair of matrices of the same size, changed by one base change on each side. Kronecker and Weierstrass showed it splits into rectangular blocks with no parameter, of sizes (n, n + 1) and (n + 1, n), and square blocks that each sit over one point of the projective line. In dimension (1, 1) the blocks are the points $`(a : b)`$ themselves: 3 over $`\mathbb{F}_2`$, 4 over $`\mathbb{F}_3`$. The Tits form, the square of the gap between the dimensions, is 1 on the rigid blocks and 0 on the families. Quivers with this one-parameter behaviour are exactly the extended Dynkin diagrams; all others with infinitely many blocks are wild, and Kac's theorem says the dimension vectors are always the positive roots.

---

## What this builds on

- [Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md): the Dynkin case, with finitely many indecomposables at the roots; this card is the first step beyond it.
- [Quivers and path algebras](01-quivers-and-path-algebras.md): representations, dimension vectors and direct sums.
- [Projective space](../02-Affine%20and%20Projective%20Varieties/03-projective-space-and-homogeneous-coordinates.md): the projective line that parametrises the regular blocks, with $`p + 1`$ points over $`\mathbb{F}_p`$.
- [Smith normal form](../06-Schemes%20and%20Modern%20Language/06-smith-normal-form-and-canonical-forms.md): invariant factors, which classify a square matrix up to similarity over any field.
- [Jordan form](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/10-jordan-canonical-form.md): the regular blocks with B invertible, one Jordan block each.
- [Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md): the fields $`\mathbb{F}_2`$ and $`\mathbb{F}_3`$ where every count on this card is checked.

---

## Where this goes next

- [Auslander-Reiten theory](05-auslander-reiten-sequences-and-the-ar-quiver.md): the arrows between the blocks, the preprojective chain as one component and the regular blocks as tubes.
- [Tilting in outline](06-tilting-modules-and-derived-equivalences-in-outline.md): the Kronecker algebra and the sheaves on $`\mathbb{P}^1`$ have the same derived category.
- [Affine Kac-Moody algebras](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/05-kac-moody-and-affine-lie-algebras.md): the root system whose positive roots Kac's theorem matches with dimension vectors, built from the same matrix C.

The question this card leaves open: for a wild quiver, where no list is possible, what can still be said about the families of indecomposables and how many parameters they need?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Assem, Simson and Skowroński, [*Elements of the Representation Theory of Associative Algebras*, Vol. 1](https://doi.org/10.1017/CBO9780511614309) (Cambridge, 2006): quadratic forms of quivers, Dynkin and extended Dynkin graphs, and the Kronecker algebra as the standard example.
- Ringel, [*Tame Algebras and Integral Quadratic Forms*](https://doi.org/10.1007/BFb0072870), Lecture Notes in Mathematics 1099 (Springer, 1984): tame hereditary algebras, tubes, and the Kronecker modules in module language.
- Kac, [Infinite root systems, representations of graphs and invariant theory](https://doi.org/10.1007/BF01403155), Invent. Math. 56 (1980) 57–92: dimension vectors of indecomposables are the positive roots, and the counting polynomials over finite fields.
- Drozd, [Tame and wild matrix problems](https://doi.org/10.1007/BFb0088467), Representation Theory II, Lecture Notes in Mathematics 832 (1980) 242–258: the tame–wild dichotomy.
- Hausel, Letellier and Rodriguez-Villegas, [Positivity for Kac polynomials and DT-invariants of quivers](https://doi.org/10.4007/annals.2013.177.3.8), Ann. of Math. 177 (2013) 1147–1168: the proof that Kac's polynomials have non-negative coefficients.
