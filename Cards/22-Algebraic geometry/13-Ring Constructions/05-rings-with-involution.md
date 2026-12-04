# Rings with involution: an order-reversing map with (ab)* = b* a* and a** = a, as transpose on matrices and conjugation on quaternions, and the two kinds of involution on a central simple algebra

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Rings with involution

---

## General Overview

Take two 2 by 2 matrices, $`X`$ = `[[1, 2], [3, 4]]` and $`Y`$ = `[[0, 1], [1, 0]]`. Flip each one across its diagonal: that is the **transpose** $`X^T`$. The transpose of the product $`XY`$ is `[[2, 4], [1, 3]]`. That equals $`Y^T X^T`$, with the order reversed. The same-order product $`X^T Y^T`$ is `[[3, 1], [4, 2]]`, a different matrix.

Hamilton's quaternions do the same. The **conjugate** of $`1 + 2i + 3j + 4k`$ is $`1 - 2i - 3j - 4k`$, and the conjugate of a product is the product of the conjugates in reverse order. An element times its conjugate is a plain number: here $`1 + 4 + 9 + 16 = 30`$.

A map like this, which reverses products and undoes itself when applied twice, is an **involution**. A ring that carries one is a **ring with involution**, or a $`*`$-ring. The idea answers a practical question: which elements are "self-mirrored", and how many are there?

That count sorts involutions into types. On the 2 by 2 rational matrices $`M_2(\mathbb{Q})`$ there is another involution beside the transpose, the **adjugate** $`\mathrm{adj}`$: it sends `[[a, b], [c, d]]` to `[[d, -b], [-c, a]]`. The transpose fixes a 3-dimensional space of matrices. The adjugate fixes only the multiples of the identity, a 1-dimensional space. No change of basis turns one into the other. The quaternion conjugate behaves like the adjugate.

**An involution is a map with $`(ab)^* = b^* a^*`$ and $`a^{**} = a`$; on a central simple algebra it either fixes the centre (first kind) or moves it (second kind), a first-kind involution is orthogonal or symplectic by the dimension of its fixed elements, and Albert's theorem says one exists exactly when the algebra's Brauer class has order at most 2.**

**What kind of fact this is:** definitions (involution, symmetric, skew, kind, type) and theorems. The symmetric-plus-skew split, the form theorem on $`M_n(k)`$, the type count and one direction of Albert's theorem are proved in Why it works. The other direction and the second-kind results are stated with sources (Albert; Knus, Merkurjev, Rost and Tignol).

### The picture: sorting an involution

```mermaid
flowchart TB
    S["an involution * on a central simple algebra A of degree n"] --> Q{"does * fix every element of the centre?"}
    Q -->|"yes: first kind"| D{"dimension of the symmetric elements"}
    Q -->|"no: second kind"| U["unitary: conjugate transpose on M_2(Q(i))<br/>Hermitian matrices, Q-dimension 4"]
    D -->|"n(n+1)/2"| O["orthogonal: transpose on M_2(Q)<br/>3 symmetric, 1 skew"]
    D -->|"n(n-1)/2"| P["symplectic: adj on M_2(Q), conjugation on H<br/>1 symmetric, 3 skew"]
    D --> AL["exists only if 2[A] = 0 in Br(k): Albert"]
```

---

## The formula

Carried over, each in one line:

- A **central simple algebra** $`A`$ over a field $`k`$ has finite dimension, centre exactly $`k`$ (the elements that commute with everything), and no two-sided ideals but 0 and $`A`$. Its dimension is $`n^2`$, and $`n`$ is its **degree** ([Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md)).
- $`A^{\mathrm{op}}`$ is $`A`$ with every product reversed, and $`[A]`$ is the class of $`A`$ in the Brauer group $`\mathrm{Br}(k)`$, where $`-[A] = [A^{\mathrm{op}}]`$ (same card).
- $`\mathbb{H}`$ is Hamilton's quaternions, a division ring: every nonzero element has an inverse ([Division rings](../12-Noncommutative%20Rings/04-division-rings-wedderburn-and-frobenius.md)).

New on this card. A **ring with involution** is a ring $`R`$ with a map $`a \mapsto a^*`$ such that:

```math
(a + b)^* = a^* + b^*, \qquad (ab)^* = b^* a^*, \qquad (a^*)^* = a, \qquad \mathrm{Sym}(R) = \{a : a^* = a\}, \qquad \mathrm{Skew}(R) = \{a : a^* = -a\}
```

**Read it aloud:** star respects sums, reverses products and undoes itself; the symmetric elements are the ones star leaves alone, and the skew elements are the ones star negates.

On a central simple algebra $`A`$ over $`k`$, an involution of the **first kind** fixes every element of the centre; one of the **second kind** moves some. On $`M_n(k)`$, every first-kind involution has the shape below, for an invertible matrix $`B`$ (proved in Step 4):

```math
\sigma_B(X) = B^{-1} X^{T} B, \qquad B^{T} = \lambda B \ \text{ with } \lambda = \pm 1, \qquad \dim_k \mathrm{Sym} = \tfrac{n(n + \lambda)}{2}, \qquad \dim_k \mathrm{Skew} = \tfrac{n(n - \lambda)}{2}
```

**Read it aloud:** every involution of the first kind on n by n matrices is the transpose seen through a form B; if B is symmetric ($`\lambda = +1`$) the involution is **orthogonal** and fixes n(n+1)/2 dimensions, and if B is skew ($`\lambda = -1`$) it is **symplectic** and fixes n(n−1)/2.

The card's two running examples, with $`J`$ = `[[0, 1], [-1, 0]]`:

```math
\mathrm{adj}\begin{pmatrix} a & b \\ c & d \end{pmatrix} = J X^{T} J^{-1} = \begin{pmatrix} d & -b \\ -c & a \end{pmatrix} = (a + d)\, I - X, \qquad (a + bi + cj + dk)^* = a - bi - cj - dk, \qquad x x^* = a^2 + b^2 + c^2 + d^2
```

And Albert's theorem, for $`A`$ central simple over $`k`$:

```math
A \text{ has an involution of the first kind} \iff 2[A] = 0 \text{ in } \mathrm{Br}(k)
```

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`A`$, $`M_n(k)`$ | a ring; a central simple algebra; the n by n matrices over $`k`$ | $`M_2(\mathbb{Q})`$, $`\mathbb{H}`$ | — |
| $`a^*`$, $`\sigma`$ | the involution applied to $`a`$; the involution as a map | transpose, $`\mathrm{adj}`$, conjugation | — |
| $`\mathrm{Sym}`$, $`\mathrm{Skew}`$ | elements star fixes; elements star negates | dimensions 3 and 1 for transpose | when 2 is invertible their dimensions add to $`\dim R`$, which is $`n^2`$ for the first kind |
| $`k`$, $`K`$, $`L`$ | the base field (the centre, first kind); the centre for the second kind; a field that splits $`A`$ | $`\mathbb{Q}`$; $`\mathbb{Q}(i)`$; $`\mathbb{C}`$ for $`\mathbb{H}`$ | — |
| $`n`$ | degree: $`\dim A = n^2`$ | 2 | the gap between the two types, $`n`$, grows |
| $`X^T`$, $`\mathrm{tr}`$ | transpose: rows become columns; trace: the sum of the diagonal | `[[1, 3], [2, 4]]` for $`X`$ | — |
| $`J`$, $`\mathrm{adj}`$ | the skew matrix `[[0, 1], [-1, 0]]`; the adjugate | $`\mathrm{adj}\, X`$ = `[[4, -2], [-3, 1]]` | — |
| $`B`$, $`\lambda`$, $`b`$ | the matrix of the form behind $`\sigma`$; its sign, $`B^T = \lambda B`$; the form $`b(x, y) = x^T B y`$ | $`B = I`$, $`\lambda = +1`$; $`B = \pm J`$, $`\lambda = -1`$ | $`\lambda = +1`$ fixes more |
| $`i, j, k`$, $`x x^*`$ | quaternion units; an element times its conjugate: the **norm** | 30 for $`1 + 2i + 3j + 4k`$ | grows as the sum of squares |
| $`\mathbb{Q}[G]`$, $`g^{-1}`$, $`\rho`$ | the group algebra: formal sums of group elements; inverse in $`G`$; the 2-dimensional representation of $`S_3`$ | $`\mathbb{Q}[S_3]`$, symmetric part 5 | — |
| $`[A]`$, $`\mathrm{Br}(k)`$, $`A^{\mathrm{op}}`$ | Brauer class; Brauer group; products reversed | $`2[\mathbb{H}] = 0`$ | order above 2: no first-kind involution |
| $`A^+`$, $`N`$ | the Moore-Penrose inverse (Step 8); the test matrix `[[0, 1], [0, 0]]` | `[[1, 2], [2, 4]]`/25 | — |

On this card $`k`$ is the field, and also the quaternion $`ij`$; context tells which. The letters $`i`$, $`j`$ are quaternion units, and $`I`$ is the identity matrix.

### When it holds

- **2 is invertible.** The split $`a = \tfrac12(a + a^*) + \tfrac12(a - a^*)`$ divides by 2. Over $`\mathbb{F}_2`$, the field with two elements, transpose has symmetric and skew parts that are the same 3-dimensional space, and they do not fill $`M_2`$.
- **The product order reverses.** A map with $`(ab)^* = a^* b^*`$ is an automorphism, not an involution. On the 6561 pairs of a small grid, $`(XY)^T = X^T Y^T`$ holds for only 817.
- **First kind for the type count.** Conjugate transpose on $`M_2(\mathbb{Q}(i))`$ moves $`i`$ to $`-i`$. Its Hermitian matrices form a $`\mathbb{Q}`$-space of dimension 4, matching neither 3 nor 1.
- **Central simple for Albert.** The theorem speaks of the Brauer class $`[A]`$, which only a central simple algebra has. For a ring with a large centre, such as $`\mathbb{Q} \times M_2(\mathbb{Q})`$, test each simple block on its own.
- **A proper involution for Moore-Penrose.** With $`\mathrm{adj}`$, the nonzero matrix $`N`$ = `[[0, 1], [0, 0]]` has $`N\, \mathrm{adj}\, N = 0`$, and $`N`$ has no Moore-Penrose inverse.

---

## Why it works

### Step 0: an involution is an isomorphism with the opposite ring

Reversing products is the whole idea. A map with $`(ab)^* = b^* a^*`$ is the same thing as a ring map from $`R`$ to $`R^{\mathrm{op}}`$, the ring with products reversed. So a ring with an involution is a ring that looks the same in a mirror.

That fact drives the card. On matrices it makes every mirror a transpose seen through a form. On a central simple algebra, $`A \cong A^{\mathrm{op}}`$ forces $`[A] = -[A]`$ in the Brauer group.

### Step 1: every element is symmetric plus skew

If 2 is invertible, each element splits in one way:

```math
a = \tfrac12 (a + a^*) + \tfrac12 (a - a^*), \qquad R = \mathrm{Sym}(R) \oplus \mathrm{Skew}(R)
```

The first part is fixed by star and the second is negated. An element both fixed and negated has $`a = -a`$, so $`2a = 0`$ and $`a = 0`$. So $`\dim \mathrm{Sym} + \dim \mathrm{Skew} = \dim R`$.

For transpose on $`M_2(\mathbb{Q})`$: the symmetric matrices `[[a, b], [b, d]]` have three free entries, and the skew ones `[[0, b], [-b, 0]]` have one. That is $`3 + 1 = 4`$.

### Step 2: the four standard examples

Each one reverses products because the underlying operation does.

- **Transpose on $`M_n(k)`$.** Entry $`(r, c)`$ of $`(XY)^T`$ is row $`c`$ of $`X`$ against column $`r`$ of $`Y`$. That is entry $`(r, c)`$ of $`Y^T X^T`$.
- **Conjugate transpose on $`M_n(\mathbb{C})`$.** Transpose, then conjugate each entry. Complex conjugation keeps products, and transpose reverses them. This is the star of quantum mechanics and of [C-star algebras](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/03-c-star-algebras-in-outline.md).
- **Quaternion conjugation.** Check it on the units: $`(ij)^* = k^* = -k`$, and $`j^* i^* = (-j)(-i) = ji = -k`$. Both sides are linear, so the units settle it.
- **The group algebra $`\mathbb{Q}[G]`$.** Its elements are formal sums $`\sum a_g g`$ over a group $`G`$. Set $`(\sum a_g g)^* = \sum a_g g^{-1}`$. Since $`(gh)^{-1} = h^{-1} g^{-1}`$, products reverse.

In $`\mathbb{Q}[S_3]`$, the group algebra of the six shuffles of three objects, the symmetric part is spanned by the identity, the three swaps (each its own inverse) and $`r + r^2`$ for the rotation $`r`$. That is 5 dimensions. The skew part is spanned by $`r - r^2`$: 1 dimension.

The house ring of this shelf has one too. On [The Weyl algebra](02-weyl-algebras-and-differential-operators.md), write $`\partial`$ for that card's $`d`$ (differentiate), and set $`x^* = x`$ and $`\partial^* = -\partial`$. Then $`(\partial x - x \partial)^* = x^* \partial^* - \partial^* x^* = -x\partial + \partial x`$, so the rule $`\partial x - x\partial = 1`$ is kept. This star is integration by parts.

### Step 3: first kind or second kind

An involution maps the centre to itself, because $`z a = a z`$ for all $`a`$ gives $`a^* z^* = z^* a^*`$. On the centre it is a ring map that undoes itself. So it is the identity there, or it has order exactly 2.

- **First kind:** the identity on the centre $`k`$. Then star is $`k`$-linear.
- **Second kind:** order 2 on the centre $`K`$. Then $`K`$ is a degree-2 extension of the fixed field $`k`$, and star is only $`k`$-linear. These are also called **unitary**.

Conjugate transpose on $`M_2(\mathbb{Q}(i))`$ is second kind: it sends the central element $`iI`$ to $`-iI`$. Its Hermitian matrices (those with $`X^* = X`$) are not closed under multiplication by $`i`$. Over $`\mathbb{Q}`$ they have dimension 4, and the skew-Hermitian ones dimension 4 too.

### Step 4: on M_n(k), every first-kind involution comes from a symmetric or skew form

**Theorem.** Let $`\sigma`$ be an involution of the first kind on $`M_n(k)`$. Then $`\sigma(X) = B^{-1} X^T B`$ for an invertible $`B`$ with $`B^T = \pm B`$. The matrix $`B`$ is unique up to a nonzero scalar.

The idea: two order-reversing maps compose to an order-keeping one, and every order-keeping map of a matrix ring is a conjugation.

<details>
<summary>Detailed proof: compose with transpose, then use Skolem-Noether</summary>

The map $`X \mapsto \sigma(X^T)`$ reverses order twice, so it keeps products. It is $`k`$-linear and bijective, so it is an automorphism of $`M_n(k)`$. By the Skolem-Noether theorem of [Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md), it is a conjugation: $`\sigma(X^T) = U X U^{-1}`$. Replace $`X`$ by $`X^T`$ and put $`B = U^{-1}`$:

$`\displaystyle \sigma(X) = B^{-1} X^T B`$

Now apply $`\sigma`$ twice and use $`\sigma(\sigma(X)) = X`$:

$`\displaystyle X = B^{-1} (B^{-1} X^T B)^T B = (B^{-1} B^T)\, X\, (B^{-1} B^T)^{-1}`$

So $`C = B^{-1} B^T`$ commutes with every matrix. The centre of $`M_n(k)`$ is the scalars, so $`B^T = \lambda B`$. Transpose once more: $`B = \lambda B^T = \lambda^2 B`$, so $`\lambda = \pm 1`$.

Uniqueness: if $`B`$ and $`B'`$ both work, then $`B' B^{-1}`$ commutes with every $`X^T`$, so it is a scalar.

</details>

The form behind $`\sigma`$ is $`b(x, y) = x^T B y`$ on column vectors. The theorem says $`\sigma`$ is the **adjoint involution** of $`b`$: $`b(Xx, y) = b(x, \sigma(X) y)`$ for all $`x`$, $`y`$. Check: $`(Xx)^T B y = x^T X^T B y = x^T B (B^{-1} X^T B) y`$.

For our two examples the code searches all $`B`$ with entries $`-1, 0, 1`$:

- **Transpose:** $`B = \pm I`$, symmetric, $`\lambda = +1`$.
- **Adjugate:** $`B = \pm J`$, skew, $`\lambda = -1`$. Indeed $`\mathrm{adj}(X) = J X^T J^{-1}`$, and $`J^{-1} = -J`$.

A skew $`B`$ has $`\det B = \det B^T = (-1)^n \det B`$. For odd $`n`$ this forces $`\det B = 0`$. So symplectic involutions exist only in even degree.

For a second-kind involution on $`M_n(K)`$, the same argument with conjugate transpose gives $`\sigma(X) = B^{-1} \bar X^T B`$ with $`B`$ hermitian. That is stated here, with Knus, Merkurjev, Rost and Tignol (ch. I) as the source.

### Step 5: count the symmetric elements, read the type

**Claim.** For $`\sigma_B`$ on $`M_n(k)`$ with $`B^T = \lambda B`$, the symmetric elements have dimension $`n(n + \lambda)/2`$.

The map $`X \mapsto BX`$ is invertible. It turns $`\sigma_B`$-symmetric matrices into $`\lambda`$-symmetric ones:

```math
B^{-1} X^T B = X \iff X^T B = BX \iff (BX)^T = X^T B^T = \lambda\, X^T B = \lambda\, BX
```

Symmetric $`n`$ by $`n`$ matrices have $`n(n+1)/2`$ free entries, on and above the diagonal. Skew ones have $`n(n-1)/2`$, strictly above it. The code confirms both counts by rank for $`n = 2, 3, 4`$: transpose gives 3, 6, 10 and symplectic gives 1 and 6 (none for $`n = 3`$).

The two numbers differ, so transpose and the adjugate are different mirrors on the same ring.

**On any central simple algebra.** Extend the field to a splitting field $`L`$: allowing coefficients from $`L`$ turns $`A`$ into $`A \otimes_k L \cong M_n(L)`$. The extended involution is first kind, so Step 4 applies there. The symmetric elements are the kernel of the $`k`$-linear map $`a \mapsto a^* - a`$, and a kernel keeps its dimension when the field is extended. So the type can be read over $`k`$: $`\sigma`$ is **orthogonal** if $`\dim_k \mathrm{Sym} = n(n+1)/2`$ and **symplectic** if it is $`n(n-1)/2`$.

### Step 6: the quaternion conjugate is the adjugate in disguise

For a 2 by 2 matrix, $`\mathrm{adj}\, X = (\mathrm{tr}\, X)\, I - X`$, where $`\mathrm{tr}`$ is the trace (the sum of the diagonal). For a quaternion, $`x^* = 2a - x`$, where $`2a`$ is its **reduced trace**. An algebra isomorphism carries one recipe to the other. So whenever a quaternion algebra is written as 2 by 2 matrices, conjugation becomes the adjugate, and the norm $`x x^*`$ becomes the determinant.

The code checks two such models from [Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md):

- $`(1, 3)_{\mathbb{Q}} \cong M_2(\mathbb{Q})`$, with $`i \mapsto`$ `[[1, 0], [0, -1]]` and $`j \mapsto`$ `[[0, 3], [1, 0]]`. For $`1 + 2i + 3j + 4k`$ the norm is $`1 - 4 - 27 + 48 = 18`$, and so is the determinant of its matrix.
- $`(-1, -1)`$ over the integers mod 3, which is $`M_2(\mathbb{F}_3)`$. Conjugation matches the adjugate on all 81 test elements.

For $`\mathbb{H}`$ itself the symmetric elements $`x^* = x`$ are the reals, dimension 1. With $`n = 2`$ that is $`n(n-1)/2`$: **conjugation on $`\mathbb{H}`$ is symplectic**. Over $`\mathbb{C}`$, $`\mathbb{H}`$ becomes $`M_2(\mathbb{C})`$ and conjugation becomes the adjugate.

The group algebra fits the same frame. [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md) splits $`\mathbb{Q}[S_3]`$ into blocks $`\mathbb{Q} \times \mathbb{Q} \times M_2(\mathbb{Q})`$: trivial, sign and the 2-dimensional representation $`\rho`$. Summing $`\rho(g)^T \rho(g)`$ over the group gives the invariant form $`B`$ = `[[8, -4], [-4, 8]]`, symmetric. It satisfies $`\rho(g^{-1}) = B^{-1} \rho(g)^T B`$. So on the matrix block, $`g \mapsto g^{-1}`$ is orthogonal, with 3 symmetric dimensions. The total $`1 + 1 + 3 = 5`$ matches the direct count of Step 2.

### Step 7: Albert's theorem, one direction proved

**Proved: an involution of the first kind forces $`2[A] = 0`$.** A first-kind involution is $`k`$-linear and reverses products. So it is a $`k`$-algebra isomorphism $`A \to A^{\mathrm{op}}`$. Then $`[A] = [A^{\mathrm{op}}] = -[A]`$, and $`2[A] = 0`$.

The proof uses only "$`k`$-linear and order-reversing", so a class of order above 2 rules out any such map. A division algebra of degree 3 over the $`p`$-adic numbers $`\mathbb{Q}_p`$, with Hasse invariant $`\tfrac13`$ (the fraction that names its Brauer class), is one: its class has order 3. It has no involution of either kind, because $`\mathbb{Q}_p`$ has no automorphism but the identity to serve for the second kind.

**Stated: the converse.** If $`2[A] = 0`$, then $`A`$ has an involution of the first kind (Albert, 1939; Knus, Merkurjev, Rost and Tignol, ch. I, section 3). The proof builds an anti-automorphism from $`A \cong A^{\mathrm{op}}`$ and then corrects it to have order 2.

For the second kind, stated from the same source: $`A`$ central simple over $`K`$, with $`K/k`$ of degree 2, has a $`K/k`$-involution exactly when the corestriction of $`A`$ to $`k`$ (a central simple algebra over $`k`$ built from $`A`$ and its Galois conjugate) is split, that is, a matrix ring (Albert, Riehm and Scharlau).

### Step 8: positive and proper involutions, and the Moore-Penrose inverse

An involution on a $`\mathbb{Q}`$-algebra or $`\mathbb{R}`$-algebra is **positive** when the trace of $`x x^*`$ is above zero for every $`x \ne 0`$.

- **Transpose:** $`\mathrm{tr}(X X^T)`$ is the sum of the squares of all entries. Over the grid of 80 nonzero test matrices its least value is 1.
- **Quaternion conjugation:** $`x x^*`$ is a sum of four squares; its least value on the grid is 1.
- **Adjugate:** $`\mathrm{tr}(X\, \mathrm{adj}\, X) = 2 \det X`$, which reaches $`-4`$ on the grid, and 0 at $`N`$ = `[[0, 1], [0, 0]]`. Not positive.

An involution is **proper** when $`x^* x = 0`$ forces $`x = 0`$. A positive involution is proper. A ring is **regular** ([Von Neumann regular rings](../12-Noncommutative%20Rings/17-von-neumann-regular-rings.md)) when each $`a`$ has some $`x`$ with $`a x a = a`$; a regular ring with a proper involution is **$`*`$-regular**. There, each $`a`$ has exactly one **Moore-Penrose inverse** $`a^+`$:

```math
a\, a^+ a = a, \qquad a^+ a\, a^+ = a^+, \qquad (a a^+)^* = a a^+, \qquad (a^+ a)^* = a^+ a
```

$`M_n(\mathbb{Q})`$ with transpose is $`*`$-regular. For the rank-1 matrix $`A`$ = `[[1, 2], [2, 4]]`, $`A^+ = A^T / 25`$, where 25 is the sum of the squared entries. All four equations hold. $`A A^+`$ is $`\tfrac15`$`[[1, 2], [2, 4]]`, the orthogonal projection onto the line through $`(1, 2)`$: the sense in which $`A^+`$ solves least squares ([The singular value decomposition](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/06-singular-value-decomposition.md)).

With the adjugate the construction fails. Its symmetric elements are only scalars. So $`N Y`$ symmetric means $`N Y = cI`$; $`N Y`$ is singular, so $`c = 0`$, and then $`N = N Y N = 0`$, which is false.

---

## Worked numbers, by hand

The example is $`M_2(\mathbb{Q})`$ with its two involutions, and $`\mathbb{H}`$ beside it.

| Step | Arithmetic | Value |
| --- | --- | --- |
| transpose, symmetric | `[[a, b], [b, d]]`: $`a`$, $`b`$, $`d`$ free | 3 dimensions |
| transpose, skew | `[[0, b], [-b, 0]]`: $`b`$ free | 1 dimension |
| adjugate of $`X`$ = `[[1, 2], [3, 4]]` | `[[d, -b], [-c, a]]` | `[[4, -2], [-3, 1]]` |
| adjugate, symmetric | $`d = a`$, $`-b = b`$, $`-c = c`$ | scalars only: 1 dimension |
| adjugate, skew | $`d = -a`$; $`b`$, $`c`$ free | 3 dimensions |
| form of transpose | $`B = I`$, $`B^T = B`$ | $`\lambda = +1`$: orthogonal, $`2 \cdot 3/2 = 3`$ |
| form of adjugate | $`B = J`$, $`B^T = -B`$ | $`\lambda = -1`$: symplectic, $`2 \cdot 1/2 = 1`$ |
| $`\mathbb{H}`$: $`(1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k)`$ | $`1 + 4 + 9 + 16`$ | 30 |
| $`\mathbb{H}`$, symmetric | $`x^* = x`$ forces $`b = c = d = 0`$ | 1 dimension: symplectic |
| $`\mathbb{Q}[S_3]`$, symmetric | identity, 3 swaps, $`r + r^2`$ | 5; skew 1 |
| Albert for $`\mathbb{H}`$ over $`\mathbb{R}`$ | conjugation is $`\mathbb{H} \cong \mathbb{H}^{\mathrm{op}}`$ | $`2[\mathbb{H}] = 0`$ |
| result | dimensions (symmetric, skew) | **transpose (3, 1), orthogonal; adjugate and quaternion conjugation (1, 3), symplectic** |

So $`M_2(\mathbb{Q})`$ carries two mirrors that no change of basis can match, and the quaternion conjugate is the symplectic one.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| keep the product order: $`(XY)^T = X^T Y^T`$ | `[[3, 1], [4, 2]]`, not `[[2, 4], [1, 3]]` | transpose reverses products; same order fails on all but 817 of 6561 grid pairs |
| work over $`\mathbb{F}_2`$ | symmetric dimension 3, skew dimension 3, the same 8 matrices | $`-1 = 1`$, so the split into symmetric plus skew collapses |
| count types for a second-kind involution | Hermitian $`\mathbb{Q}`$-dimension 4: neither 3 nor 1 | conjugate transpose moves the centre, $`(iI)^* = -iI`$ |
| seek a Moore-Penrose inverse with $`\mathrm{adj}`$ | 0 candidates for $`N`$ = `[[0, 1], [0, 0]]`; transpose gives `[[0, 0], [1, 0]]` | $`\mathrm{adj}`$ is not proper: $`N\, \mathrm{adj}\, N = 0`$ |

---

## Code, from first principles, and it actually runs

The code uses integer matrices and quaternions, so every value is exact. It takes **three independent roads** to each type: brute force of the axioms on all pairs from an 81-element grid, and for conjugate transpose on 65536 pairs of Gaussian-integer matrices and for $`g \mapsto g^{-1}`$ on all 36 pairs of basis elements; symmetric and skew dimensions as kernel sizes by exact rank, against $`n(n \pm 1)/2`$; and a direct search for the form $`B`$ and its sign. Quaternions are checked again in two matrix models, $`\mathbb{Q}[S_3]`$ block by block, and the Moore-Penrose inverse by its four equations, by the projection $`v v^T / 5`$ and by a search over 2401 matrices.

### Python

```python
# Rings with involution -- the check behind the card.  Standard library only.
# An involution * reverses products, (xy)* = y* x*, and undoes itself, x** = x.
# Roads: brute force over grids of elements; the rank of sigma - 1 and sigma + 1 against n(n + 1)/2 and
# n(n - 1)/2; a search for the form B with sigma(X) = B^-1 X^T B; quaternions inside 2 by 2 matrices;
# the blocks of Q[S_3].  Every value is an exact integer.
from itertools import product, permutations
from math import gcd

def rank(rows, m=0):              # exact rank: over Q when m = 0 (rows kept gcd-reduced), else mod the prime m
    M = [list(r) for r in rows]; rk = 0
    for c in range(len(M[0])):
        if m: M = [[x % m for x in r] for r in M]
        piv = next((r for r in range(rk, len(M)) if M[r][c]), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]
        for r in range(len(M)):
            if r != rk and M[r][c]:
                f, p = M[r][c], M[rk][c]
                M[r] = [x * p - y * f for x, y in zip(M[r], M[rk])]
                g = 1 if m else gcd(*M[r])
                if g > 1: M[r] = [x // g for x in M[r]]
        rk += 1
    return rk

def kernel_dim(L, basis, m=0):    # dimension of the kernel of a linear map, from the images of a basis
    return len(basis) - rank([L(e) for e in basis], m)

def mul(A, B): return [[sum(A[r][k] * B[k][c] for k in range(len(B))) for c in range(len(B[0]))] for r in range(len(A))]
def tr(A): return [list(r) for r in zip(*A)]
def flat(A): return [x for r in A for x in r]
def units(n): return [[[1 if (r, c) == (a, b) else 0 for c in range(n)] for r in range(n)] for a in range(n) for b in range(n)]
def Jn(n): return [[1 if c == r + 1 and r % 2 == 0 else -1 if r == c + 1 and c % 2 == 0 else 0 for c in range(n)] for r in range(n)]
def symp(X): J = Jn(len(X)); return mul(mul(J, tr(X)), tr(J))      # J X^T J^-1, and J^-1 = J^T
def adj(X): return [[X[1][1], -X[0][1]], [-X[1][0], X[0][0]]]
def dims(s, n, m=0):              # (symmetric dimension, skew dimension) of an involution s on M_n
    E = units(n)
    return (kernel_dim(lambda X: [a - b for a, b in zip(flat(s(X)), flat(X))], E, m),
            kernel_dim(lambda X: [a + b for a, b in zip(flat(s(X)), flat(X))], E, m))

G = [[[a, b], [c, d]] for a, b, c, d in product((-1, 0, 1), repeat=4)]    # 81 matrices, 6561 pairs
for name, s in (("transpose", tr), ("adj", adj)):
    rev = all(s(mul(X, Y)) == mul(s(Y), s(X)) for X in G for Y in G); inv = all(s(s(X)) == X for X in G)
    keep = sum(s(mul(X, Y)) == mul(s(X), s(Y)) for X in G for Y in G)
    print(f"{name} on 6561 pairs: (XY)* = Y*X* {'yes' if rev else 'no'}, X** = X {'yes' if inv else 'no'}; (XY)* = X*Y* on {keep}")
    assert rev and inv and keep < 6561
assert all(adj(X) == symp(X) for X in G)            # the formula [[d, -b], [-c, a]] is J X^T J^-1
print(f"adj [[1, 2], [3, 4]] = {adj([[1, 2], [3, 4]])} = J X^T J^-1 = {symp([[1, 2], [3, 4]])}")
for n in (2, 3, 4):
    o = dims(tr, n); sp = dims(symp, n) if n % 2 == 0 else ("none", "none")
    print(f"M_{n}: transpose sym {o[0]} skew {o[1]}; symplectic sym {sp[0]} skew {sp[1]}; n(n+1)/2 = {n*(n+1)//2}, n(n-1)/2 = {n*(n-1)//2}")
    assert o == (n * (n + 1) // 2, n * (n - 1) // 2) and (n % 2 or sp == (n * (n - 1) // 2, n * (n + 1) // 2))
for name, s in (("transpose", tr), ("adj", adj)):     # Skolem-Noether: sigma(X) = B^-1 X^T B, and B^T = +B or -B
    Bs = [B for B in G if B[0][0] * B[1][1] != B[0][1] * B[1][0] and all(mul(B, s(E)) == mul(tr(E), B) for E in units(2))]
    sign = "+1, orthogonal" if all(tr(B) == B for B in Bs) else "-1, symplectic" if all(tr(B) == [[-x for x in r] for r in B] for B in Bs) else "?"
    print(f"{name}: forms B with B sigma(X) = X^T B, entries -1..1: {Bs}; B^T = {sign}")
    assert len(Bs) == 2 and sign == ("+1, orthogonal" if name == "transpose" else "-1, symplectic")

def qmul(x, y, a, b):             # (a, b): basis 1, i, j, k = ij with i^2 = a, j^2 = b, ij = -ji
    x0, x1, x2, x3 = x; y0, y1, y2, y3 = y
    return [x0*y0 + a*x1*y1 + b*x2*y2 - a*b*x3*y3, x0*y1 + x1*y0 - b*x2*y3 + b*x3*y2,
            x0*y2 + x2*y0 + a*x1*y3 - a*x3*y1, x0*y3 + x3*y0 + x1*y2 - x2*y1]
def conj(x): return [x[0], -x[1], -x[2], -x[3]]
Q4 = [list(t) for t in product((-1, 0, 1), repeat=4)]
rev = all(conj(qmul(x, y, -1, -1)) == qmul(conj(y), conj(x), -1, -1) for x in Q4 for y in Q4)
E4 = [[1 if r == c else 0 for c in range(4)] for r in range(4)]
hs = (kernel_dim(lambda e: [a - b for a, b in zip(conj(e), e)], E4), kernel_dim(lambda e: [a + b for a, b in zip(conj(e), e)], E4))
p = [1, 2, 3, 4]
print(f"H: (xy)* = y*x* on 6561 pairs {'yes' if rev else 'no'}; sym {hs[0]} skew {hs[1]}; (1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k) = {qmul(p, conj(p), -1, -1)}")
assert rev and hs == (1, 3) and qmul(p, conj(p), -1, -1) == [sum(t * t for t in p), 0, 0, 0]
for (a, b, I, J, m) in ((1, 3, [[1, 0], [0, -1]], [[0, 3], [1, 0]], 0), (-1, -1, [[0, -1], [1, 0]], [[1, 1], [1, -1]], 3)):
    md = lambda A: [[v % m for v in r] for r in A] if m else A
    phi = lambda x: md([[x[0] * (r == c) + x[1] * I[r][c] + x[2] * J[r][c] + x[3] * mul(I, J)[r][c] for c in range(2)] for r in range(2)])
    hom = all(phi(qmul(x, y, a, b)) == md(mul(phi(x), phi(y))) for x in Q4 for y in Q4)
    match = all(phi(conj(x)) == md(adj(phi(x))) for x in Q4)
    X = phi(p); nm = qmul(p, conj(p), a, b)[0]; dt = X[0][0] * X[1][1] - X[0][1] * X[1][0]
    if m: dt, nm = dt % m, nm % m
    print(f"({a}, {b}) in 2 by 2 matrices{' mod 3' if m else ''}: products kept {'yes' if hom else 'no'}; phi(x*) = adj phi(x) for 81 x {'yes' if match else 'no'}; det phi(1 + 2i + 3j + 4k) = {dt}, norm {nm}")
    assert hom and match and dt == nm

S3 = list(permutations(range(3))); ix = {g: t for t, g in enumerate(S3)}
def comp(g, h): return tuple(g[h[t]] for t in range(3))          # g after h
def ginv(g): return tuple(sorted(range(3), key=lambda t: g[t]))
def gmul(u, v):
    w = [0] * 6
    for g in S3:
        for h in S3: w[ix[comp(g, h)]] += u[ix[g]] * v[ix[h]]
    return w
def gstar(u): return [u[ix[ginv(g)]] for g in S3]
E6 = [[1 if t == s else 0 for t in range(6)] for s in range(6)]
gd = (kernel_dim(lambda e: [a - b for a, b in zip(gstar(e), e)], E6), kernel_dim(lambda e: [a + b for a, b in zip(gstar(e), e)], E6))
r, s = (1, 2, 0), (1, 0, 2); er, es = E6[ix[r]], E6[ix[s]]
order_kept = gstar(gmul(er, es)) == gmul(gstar(er), gstar(es))
grev = all(gstar(gmul(u, v)) == gmul(gstar(v), gstar(u)) and gstar(gstar(u)) == u for u in E6 for v in E6)   # both sides bilinear: basis pairs settle it
rho = {(0, 1, 2): [[1, 0], [0, 1]]}; gens = {r: [[0, -1], [1, -1]], s: [[0, 1], [1, 0]]}
while len(rho) < 6:
    for g in list(rho):
        for h, M in gens.items(): rho.setdefault(comp(g, h), mul(rho[g], M))
hom = all(rho[comp(g, h)] == mul(rho[g], rho[h]) for g in S3 for h in S3)
B = [[sum(mul(tr(rho[g]), rho[g])[i][j] for g in S3) for j in range(2)] for i in range(2)]
inv_form = all(mul(B, rho[ginv(g)]) == mul(tr(rho[g]), B) for g in S3)
blk = kernel_dim(lambda X: flat([[u - v for u, v in zip(a, b)] for a, b in zip(mul(B, X), mul(tr(X), B))]), units(2))
print(f"Q[S_3], g -> g^-1: sym {gd[0]} skew {gd[1]}; (uv)* = v*u*, u** = u on {len(E6) ** 2} basis pairs: {'yes' if grev else 'no'}; (rs)* = r*s*: {'yes' if order_kept else 'no'}; rho a homomorphism: {'yes' if hom else 'no'}")
print(f"  invariant form B = {B}, B^T = B: {'yes' if tr(B) == B else 'no'}; B rho(g^-1) = rho(g)^T B for all 6 g: {'yes' if inv_form else 'no'}; blocks 1 + 1 + {blk} = {2 + blk}")
assert gd == (5, 1) and grev and not order_kept and hom and tr(B) == B and inv_form and 2 + blk == gd[0]

C = [[[[1 if (r, c, t) == (a, b, u) else 0 for t in range(2)] for c in range(2)] for r in range(2)] for a in range(2) for b in range(2) for u in range(2)]
def ct(X): return [[[X[c][r][0], -X[c][r][1]] for c in range(2)] for r in range(2)]   # entries a + bi as [a, b]
def fl(X): return [v for row in X for e in row for v in e]
def cmul(X, Y): return [[[sum(X[r][k][0] * Y[k][c][0] - X[r][k][1] * Y[k][c][1] for k in range(2)), sum(X[r][k][0] * Y[k][c][1] + X[r][k][1] * Y[k][c][0] for k in range(2))] for c in range(2)] for r in range(2)]
CG = [[[a, b], [c, d]] for a, b, c, d in product(([0, 0], [1, 0], [0, 1], [-1, -1]), repeat=4)]   # entries 0, 1, i, -1 - i
crev = all(ct(cmul(X, Y)) == cmul(ct(Y), ct(X)) for X in CG for Y in CG) and all(ct(ct(X)) == X for X in CG)
ch = (kernel_dim(lambda X: [u - v for u, v in zip(fl(ct(X)), fl(X))], C), kernel_dim(lambda X: [u + v for u, v in zip(fl(ct(X)), fl(X))], C))
iI = [[[0, 1], [0, 0]], [[0, 0], [0, 1]]]
print(f"M_2(Q(i)), conjugate transpose: (XY)* = Y*X*, X** = X on {len(CG) ** 2} pairs {'yes' if crev else 'no'}; (iI)* = {ct(iI)}, centre moved; Hermitian Q-dim {ch[0]}, skew-Hermitian Q-dim {ch[1]}")
assert crev and ch == (4, 4) and ct(iI) != iI
F2 = [[[a, b], [c, d]] for a, b, c, d in product((0, 1), repeat=4)]
symF, skwF = [X for X in F2 if tr(X) == X], [X for X in F2 if tr(X) == [[(-v) % 2 for v in r] for r in X]]
print(f"M_2(F_2), transpose: sym dim {dims(tr, 2, 2)[0]}, skew dim {dims(tr, 2, 2)[1]}; {len(symF)} symmetric, {len(skwF)} skew, the same set: {'yes' if symF == skwF else 'no'}")
assert dims(tr, 2, 2) == (3, 3) and len(symF) == 8 and symF == skwF

nz = [X for X in G if X != [[0, 0], [0, 0]]]; N = [[0, 1], [0, 0]]
tT = min(sum(v * v for v in flat(X)) for X in nz); tA = min(sum(mul(X, adj(X))[t][t] for t in range(2)) for X in nz)
hq = min(qmul(x, conj(x), -1, -1)[0] for x in Q4 if x != [0, 0, 0, 0])
print(f"positivity on the 80 nonzero grid matrices: least Tr(X X^T) = {tT}, least Tr(X adj X) = {tA}; N = {N}: N adj N = {mul(N, adj(N))}; least x x* in H = {hq}")
assert tT == 1 and tA == -4 and mul(N, adj(N)) == [[0, 0], [0, 0]] and hq == 1
A = [[1, 2], [2, 4]]; M = tr(A)                     # A+ = M / 25, with 25 = Tr(A^T A)
AM, MA = mul(A, M), mul(M, A); v = [[1], [2]]
eqs = (mul(AM, A) == [[25 * x for x in r] for r in A], mul(MA, M) == [[25 * x for x in r] for r in M], tr(AM) == AM, tr(MA) == MA)
print(f"A = {A}: A+ = A^T/{sum(x * x for x in flat(A))}; Penrose equations {' '.join('yes' if e else 'no' for e in eqs)}; A A+ = (1/25){AM} = (1/5){mul(v, tr(v))}")
assert all(eqs) and AM == [[5 * x for x in r] for r in mul(v, tr(v))] and sum(x * x for x in flat(A)) == 25
R7 = [[[a, b], [c, d]] for a, b, c, d in product(range(-3, 4), repeat=4)]
mpT = [Y for Y in R7 if mul(mul(N, Y), N) == N and mul(mul(Y, N), Y) == Y and tr(mul(N, Y)) == mul(N, Y) and tr(mul(Y, N)) == mul(Y, N)]
mpA = [Y for Y in R7 if mul(mul(N, Y), N) == N and adj(mul(N, Y)) == mul(N, Y)]
print(f"N = {N}, Y with entries -3..3 ({len(R7)} matrices): Moore-Penrose for transpose {mpT}; for adj, Y with N Y N = N and N Y adj-symmetric: {len(mpA)}")
assert mpT == [[[0, 0], [1, 0]]] and mpA == []
X, Y = [[1, 2], [3, 4]], [[0, 1], [1, 0]]
print(f"what breaks: X = {X}, Y = {Y}: (XY)^T = {tr(mul(X, Y))}, X^T Y^T = {mul(tr(X), tr(Y))}, Y^T X^T = {mul(tr(Y), tr(X))}")
assert tr(mul(X, Y)) == mul(tr(Y), tr(X)) != mul(tr(X), tr(Y))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
transpose on 6561 pairs: (XY)* = Y*X* yes, X** = X yes; (XY)* = X*Y* on 817
adj on 6561 pairs: (XY)* = Y*X* yes, X** = X yes; (XY)* = X*Y* on 817
adj [[1, 2], [3, 4]] = [[4, -2], [-3, 1]] = J X^T J^-1 = [[4, -2], [-3, 1]]
M_2: transpose sym 3 skew 1; symplectic sym 1 skew 3; n(n+1)/2 = 3, n(n-1)/2 = 1
M_3: transpose sym 6 skew 3; symplectic sym none skew none; n(n+1)/2 = 6, n(n-1)/2 = 3
M_4: transpose sym 10 skew 6; symplectic sym 6 skew 10; n(n+1)/2 = 10, n(n-1)/2 = 6
transpose: forms B with B sigma(X) = X^T B, entries -1..1: [[[-1, 0], [0, -1]], [[1, 0], [0, 1]]]; B^T = +1, orthogonal
adj: forms B with B sigma(X) = X^T B, entries -1..1: [[[0, -1], [1, 0]], [[0, 1], [-1, 0]]]; B^T = -1, symplectic
H: (xy)* = y*x* on 6561 pairs yes; sym 1 skew 3; (1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k) = [30, 0, 0, 0]
(1, 3) in 2 by 2 matrices: products kept yes; phi(x*) = adj phi(x) for 81 x yes; det phi(1 + 2i + 3j + 4k) = 18, norm 18
(-1, -1) in 2 by 2 matrices mod 3: products kept yes; phi(x*) = adj phi(x) for 81 x yes; det phi(1 + 2i + 3j + 4k) = 0, norm 0
Q[S_3], g -> g^-1: sym 5 skew 1; (uv)* = v*u*, u** = u on 36 basis pairs: yes; (rs)* = r*s*: no; rho a homomorphism: yes
  invariant form B = [[8, -4], [-4, 8]], B^T = B: yes; B rho(g^-1) = rho(g)^T B for all 6 g: yes; blocks 1 + 1 + 3 = 5
M_2(Q(i)), conjugate transpose: (XY)* = Y*X*, X** = X on 65536 pairs yes; (iI)* = [[[0, -1], [0, 0]], [[0, 0], [0, -1]]], centre moved; Hermitian Q-dim 4, skew-Hermitian Q-dim 4
M_2(F_2), transpose: sym dim 3, skew dim 3; 8 symmetric, 8 skew, the same set: yes
positivity on the 80 nonzero grid matrices: least Tr(X X^T) = 1, least Tr(X adj X) = -4; N = [[0, 1], [0, 0]]: N adj N = [[0, 0], [0, 0]]; least x x* in H = 1
A = [[1, 2], [2, 4]]: A+ = A^T/25; Penrose equations yes yes yes yes; A A+ = (1/25)[[5, 10], [10, 20]] = (1/5)[[1, 2], [2, 4]]
N = [[0, 1], [0, 0]], Y with entries -3..3 (2401 matrices): Moore-Penrose for transpose [[[0, 0], [1, 0]]]; for adj, Y with N Y N = N and N Y adj-symmetric: 0
what breaks: X = [[1, 2], [3, 4]], Y = [[0, 1], [1, 0]]: (XY)^T = [[2, 4], [1, 3]], X^T Y^T = [[3, 1], [4, 2]], Y^T X^T = [[2, 4], [1, 3]]
ALL CHECKS PASS
```

### Rust

```rust
// Rings with involution -- the check behind the card.  std only.
// An involution * reverses products, (xy)* = y* x*, and undoes itself, x** = x.
// Roads: brute force over grids of elements; the rank of sigma - 1 and sigma + 1 against n(n + 1)/2 and
// n(n - 1)/2; a search for the form B with sigma(X) = B^-1 X^T B; quaternions inside 2 by 2 matrices;
// the blocks of Q[S_3].  Every value is an exact integer.
use std::collections::HashMap;
type M = Vec<Vec<i64>>;
type P3 = [usize; 3];

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn rank(rows: Vec<Vec<i64>>, m: i64) -> usize { // exact rank: over Q when m = 0 (rows kept gcd-reduced), else mod the prime m
    let mut a = rows; let mut rk = 0;
    for c in 0..a[0].len() {
        if m > 0 { for r in a.iter_mut() { for x in r.iter_mut() { *x = x.rem_euclid(m); } } }
        let piv = match (rk..a.len()).find(|&r| a[r][c] != 0) { Some(r) => r, None => continue };
        a.swap(rk, piv);
        for r in 0..a.len() {
            if r != rk && a[r][c] != 0 {
                let (f, p) = (a[r][c], a[rk][c]);
                let new: Vec<i64> = a[r].iter().zip(a[rk].iter()).map(|(x, y)| x * p - y * f).collect();
                let g = if m > 0 { 1 } else { new.iter().fold(0, |g, &x| gcd(g, x)) };
                a[r] = if g > 1 { new.iter().map(|x| x / g).collect() } else { new };
            }
        }
        rk += 1;
    }
    rk
}
fn kernel_dim<T>(l: impl Fn(&T) -> Vec<i64>, basis: &[T], m: i64) -> usize { basis.len() - rank(basis.iter().map(|e| l(e)).collect(), m) }
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|r| (0..b[0].len()).map(|c| (0..b.len()).map(|k| a[r][k] * b[k][c]).sum()).collect()).collect() }
fn tr(a: &M) -> M { (0..a[0].len()).map(|c| (0..a.len()).map(|r| a[r][c]).collect()).collect() }
fn flat(a: &M) -> Vec<i64> { a.iter().flatten().cloned().collect() }
fn units(n: usize) -> Vec<M> { let mut v = vec![]; for a in 0..n { for b in 0..n { v.push((0..n).map(|r| (0..n).map(|c| if (r, c) == (a, b) { 1 } else { 0 }).collect()).collect()); } } v }
fn jn(n: usize) -> M { (0..n).map(|r| (0..n).map(|c| if c == r + 1 && r % 2 == 0 { 1 } else if r == c + 1 && c % 2 == 0 { -1 } else { 0 }).collect()).collect() }
fn symp(x: &M) -> M { let j = jn(x.len()); mul(&mul(&j, &tr(x)), &tr(&j)) } // J X^T J^-1, and J^-1 = J^T
fn adj(x: &M) -> M { vec![vec![x[1][1], -x[0][1]], vec![-x[1][0], x[0][0]]] }
fn neg(a: &M) -> M { a.iter().map(|r| r.iter().map(|x| -x).collect()).collect() }
fn scale(k: i64, a: &M) -> M { a.iter().map(|r| r.iter().map(|x| k * x).collect()).collect() }
fn dims(s: &dyn Fn(&M) -> M, n: usize, m: i64) -> (usize, usize) { // (symmetric dimension, skew dimension) on M_n
    let e = units(n);
    (kernel_dim(|x: &M| flat(&s(x)).iter().zip(flat(x)).map(|(a, b)| a - b).collect(), &e, m),
     kernel_dim(|x: &M| flat(&s(x)).iter().zip(flat(x)).map(|(a, b)| a + b).collect(), &e, m))
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn grid(vals: &[i64]) -> Vec<M> { let mut g = vec![]; for &a in vals { for &b in vals { for &c in vals { for &d in vals { g.push(vec![vec![a, b], vec![c, d]]); } } } } g }
fn qmul(x: &[i64], y: &[i64], a: i64, b: i64) -> Vec<i64> { // (a, b): basis 1, i, j, k = ij with i^2 = a, j^2 = b, ij = -ji
    let (x0, x1, x2, x3, y0, y1, y2, y3) = (x[0], x[1], x[2], x[3], y[0], y[1], y[2], y[3]);
    vec![x0*y0 + a*x1*y1 + b*x2*y2 - a*b*x3*y3, x0*y1 + x1*y0 - b*x2*y3 + b*x3*y2,
         x0*y2 + x2*y0 + a*x1*y3 - a*x3*y1, x0*y3 + x3*y0 + x1*y2 - x2*y1]
}
fn conj(x: &[i64]) -> Vec<i64> { vec![x[0], -x[1], -x[2], -x[3]] }
fn comp(g: &P3, h: &P3) -> P3 { [g[h[0]], g[h[1]], g[h[2]]] } // g after h
fn ginv(g: &P3) -> P3 { let mut v = [0; 3]; for t in 0..3 { v[g[t]] = t; } v }
fn ct(x: &Vec<M>) -> Vec<M> { (0..2).map(|r| (0..2).map(|c| vec![x[c][r][0], -x[c][r][1]]).collect()).collect() } // entries a + bi as [a, b]
fn cmul(x: &Vec<M>, y: &Vec<M>) -> Vec<M> {
    (0..2).map(|r| (0..2).map(|c| (0..2).fold(vec![0, 0], |s, k| vec![s[0] + x[r][k][0] * y[k][c][0] - x[r][k][1] * y[k][c][1], s[1] + x[r][k][0] * y[k][c][1] + x[r][k][1] * y[k][c][0]])).collect()).collect()
}

fn main() {
    let g = grid(&[-1, 0, 1]); // 81 matrices, 6561 pairs
    let sig: [(&str, fn(&M) -> M); 2] = [("transpose", tr), ("adj", adj)];
    for (name, s) in sig.iter() {
        let rev = g.iter().all(|x| g.iter().all(|y| s(&mul(x, y)) == mul(&s(y), &s(x))));
        let inv = g.iter().all(|x| s(&s(x)) == *x);
        let keep = g.iter().map(|x| g.iter().filter(|y| s(&mul(x, y)) == mul(&s(x), &s(y))).count()).sum::<usize>();
        println!("{} on 6561 pairs: (XY)* = Y*X* {}, X** = X {}; (XY)* = X*Y* on {}", name, yn(rev), yn(inv), keep);
        assert!(rev && inv && keep < 6561);
    }
    assert!(g.iter().all(|x| adj(x) == symp(x))); // the formula [[d, -b], [-c, a]] is J X^T J^-1
    let x12: M = vec![vec![1, 2], vec![3, 4]];
    println!("adj [[1, 2], [3, 4]] = {:?} = J X^T J^-1 = {:?}", adj(&x12), symp(&x12));
    for n in [2usize, 3, 4] {
        let o = dims(&tr, n, 0);
        let (s0, s1) = if n % 2 == 0 { let sp = dims(&symp, n, 0); (sp.0.to_string(), sp.1.to_string()) } else { ("none".to_string(), "none".to_string()) };
        println!("M_{}: transpose sym {} skew {}; symplectic sym {} skew {}; n(n+1)/2 = {}, n(n-1)/2 = {}", n, o.0, o.1, s0, s1, n * (n + 1) / 2, n * (n - 1) / 2);
        assert!(o == (n * (n + 1) / 2, n * (n - 1) / 2) && (n % 2 == 1 || (s0 == (n * (n - 1) / 2).to_string() && s1 == (n * (n + 1) / 2).to_string())));
    }
    for (name, s) in sig.iter() { // Skolem-Noether: sigma(X) = B^-1 X^T B, and B^T = +B or -B
        let bs: Vec<M> = g.iter().filter(|b| b[0][0] * b[1][1] != b[0][1] * b[1][0] && units(2).iter().all(|e| mul(b, &s(e)) == mul(&tr(e), b))).cloned().collect();
        let sign = if bs.iter().all(|b| tr(b) == *b) { "+1, orthogonal" } else if bs.iter().all(|b| tr(b) == neg(b)) { "-1, symplectic" } else { "?" };
        println!("{}: forms B with B sigma(X) = X^T B, entries -1..1: {:?}; B^T = {}", name, bs, sign);
        assert!(bs.len() == 2 && sign == if *name == "transpose" { "+1, orthogonal" } else { "-1, symplectic" });
    }
    let mut q4: Vec<Vec<i64>> = vec![];
    for a in -1..=1 { for b in -1..=1 { for c in -1..=1 { for d in -1..=1 { q4.push(vec![a, b, c, d]); } } } }
    let rev = q4.iter().all(|x| q4.iter().all(|y| conj(&qmul(x, y, -1, -1)) == qmul(&conj(y), &conj(x), -1, -1)));
    let e4: Vec<Vec<i64>> = (0..4).map(|r| (0..4).map(|c| if r == c { 1 } else { 0 }).collect()).collect();
    let hs = (kernel_dim(|e: &Vec<i64>| conj(e).iter().zip(e).map(|(a, b)| a - b).collect(), &e4, 0),
              kernel_dim(|e: &Vec<i64>| conj(e).iter().zip(e).map(|(a, b)| a + b).collect(), &e4, 0));
    let p = vec![1i64, 2, 3, 4];
    println!("H: (xy)* = y*x* on 6561 pairs {}; sym {} skew {}; (1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k) = {:?}", yn(rev), hs.0, hs.1, qmul(&p, &conj(&p), -1, -1));
    assert!(rev && hs == (1, 3) && qmul(&p, &conj(&p), -1, -1) == vec![p.iter().map(|t| t * t).sum::<i64>(), 0, 0, 0]);
    let models: [(i64, i64, M, M, i64); 2] = [(1, 3, vec![vec![1, 0], vec![0, -1]], vec![vec![0, 3], vec![1, 0]], 0),
                                               (-1, -1, vec![vec![0, -1], vec![1, 0]], vec![vec![1, 1], vec![1, -1]], 3)];
    for (a, b, i, j, m) in models.iter() {
        let md = |x: M| -> M { if *m > 0 { x.iter().map(|r| r.iter().map(|v| v.rem_euclid(*m)).collect()).collect() } else { x } };
        let ij = mul(i, j);
        let phi = |x: &[i64]| -> M { md((0..2).map(|r| (0..2).map(|c| x[0] * (r == c) as i64 + x[1] * i[r][c] + x[2] * j[r][c] + x[3] * ij[r][c]).collect()).collect()) };
        let hom = q4.iter().all(|x| q4.iter().all(|y| phi(&qmul(x, y, *a, *b)) == md(mul(&phi(x), &phi(y)))));
        let mat = q4.iter().all(|x| phi(&conj(x)) == md(adj(&phi(x))));
        let xm = phi(&p); let (mut nm, mut dt) = (qmul(&p, &conj(&p), *a, *b)[0], xm[0][0] * xm[1][1] - xm[0][1] * xm[1][0]);
        if *m > 0 { dt = dt.rem_euclid(*m); nm = nm.rem_euclid(*m); }
        println!("({}, {}) in 2 by 2 matrices{}: products kept {}; phi(x*) = adj phi(x) for 81 x {}; det phi(1 + 2i + 3j + 4k) = {}, norm {}", a, b, if *m > 0 { " mod 3" } else { "" }, yn(hom), yn(mat), dt, nm);
        assert!(hom && mat && dt == nm);
    }
    let s3: Vec<P3> = vec![[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let ix = |g: &P3| s3.iter().position(|h| h == g).unwrap();
    let gmul = |u: &Vec<i64>, v: &Vec<i64>| { let mut w = vec![0i64; 6]; for g in &s3 { for h in &s3 { w[ix(&comp(g, h))] += u[ix(g)] * v[ix(h)]; } } w };
    let gstar = |u: &Vec<i64>| -> Vec<i64> { s3.iter().map(|g| u[ix(&ginv(g))]).collect() };
    let e6: Vec<Vec<i64>> = (0..6).map(|s| (0..6).map(|t| if t == s { 1 } else { 0 }).collect()).collect();
    let gd = (kernel_dim(|e: &Vec<i64>| gstar(e).iter().zip(e).map(|(a, b)| a - b).collect(), &e6, 0),
              kernel_dim(|e: &Vec<i64>| gstar(e).iter().zip(e).map(|(a, b)| a + b).collect(), &e6, 0));
    let (r, s): (P3, P3) = ([1, 2, 0], [1, 0, 2]);
    let (er, es) = (e6[ix(&r)].clone(), e6[ix(&s)].clone());
    let order_kept = gstar(&gmul(&er, &es)) == gmul(&gstar(&er), &gstar(&es));
    let grev = e6.iter().all(|u| e6.iter().all(|v| gstar(&gmul(u, v)) == gmul(&gstar(v), &gstar(u))) && gstar(&gstar(u)) == *u); // both sides bilinear: basis pairs settle it
    let mut rho: HashMap<P3, M> = HashMap::new(); rho.insert([0, 1, 2], vec![vec![1, 0], vec![0, 1]]);
    let gens: [(P3, M); 2] = [(r, vec![vec![0, -1], vec![1, -1]]), (s, vec![vec![0, 1], vec![1, 0]])];
    while rho.len() < 6 {
        let keys: Vec<P3> = rho.keys().cloned().collect();
        for k in keys { for (h, mh) in gens.iter() { let v = mul(&rho[&k], mh); rho.entry(comp(&k, h)).or_insert(v); } }
    }
    let hom = s3.iter().all(|g| s3.iter().all(|h| rho[&comp(g, h)] == mul(&rho[g], &rho[h])));
    let bf: M = (0..2).map(|i| (0..2).map(|j| s3.iter().map(|g| mul(&tr(&rho[g]), &rho[g])[i][j]).sum()).collect()).collect();
    let inv_form = s3.iter().all(|g| mul(&bf, &rho[&ginv(g)]) == mul(&tr(&rho[g]), &bf));
    let blk = kernel_dim(|x: &M| flat(&mul(&bf, x)).iter().zip(flat(&mul(&tr(x), &bf))).map(|(u, v)| u - v).collect(), &units(2), 0);
    println!("Q[S_3], g -> g^-1: sym {} skew {}; (uv)* = v*u*, u** = u on {} basis pairs: {}; (rs)* = r*s*: {}; rho a homomorphism: {}", gd.0, gd.1, e6.len().pow(2), yn(grev), yn(order_kept), yn(hom));
    println!("  invariant form B = {:?}, B^T = B: {}; B rho(g^-1) = rho(g)^T B for all 6 g: {}; blocks 1 + 1 + {} = {}", bf, yn(tr(&bf) == bf), yn(inv_form), blk, 2 + blk);
    assert!(gd == (5, 1) && grev && !order_kept && hom && tr(&bf) == bf && inv_form && 2 + blk == gd.0);
    let mut cb: Vec<Vec<M>> = vec![];
    for a in 0..2 { for b in 0..2 { for u in 0..2 { cb.push((0..2).map(|r| (0..2).map(|c| (0..2).map(|t| if (r, c, t) == (a, b, u) { 1 } else { 0 }).collect()).collect()).collect()); } } }
    let fl = |x: &Vec<M>| -> Vec<i64> { x.iter().flatten().flatten().cloned().collect() };
    let ch = (kernel_dim(|x: &Vec<M>| fl(&ct(x)).iter().zip(fl(x)).map(|(u, v)| u - v).collect(), &cb, 0),
              kernel_dim(|x: &Vec<M>| fl(&ct(x)).iter().zip(fl(x)).map(|(u, v)| u + v).collect(), &cb, 0));
    let ents: [Vec<i64>; 4] = [vec![0, 0], vec![1, 0], vec![0, 1], vec![-1, -1]]; // entries 0, 1, i, -1 - i
    let cg: Vec<Vec<M>> = (0..256).map(|t| (0..2).map(|r| (0..2).map(|c| ents[t >> (2 * (2 * r + c)) & 3].clone()).collect()).collect()).collect();
    let crev = cg.iter().all(|x| cg.iter().all(|y| ct(&cmul(x, y)) == cmul(&ct(y), &ct(x))) && ct(&ct(x)) == *x);
    let ii: Vec<M> = vec![vec![vec![0, 1], vec![0, 0]], vec![vec![0, 0], vec![0, 1]]];
    println!("M_2(Q(i)), conjugate transpose: (XY)* = Y*X*, X** = X on {} pairs {}; (iI)* = {:?}, centre moved; Hermitian Q-dim {}, skew-Hermitian Q-dim {}", cg.len().pow(2), yn(crev), ct(&ii), ch.0, ch.1);
    assert!(crev && ch == (4, 4) && ct(&ii) != ii);
    let f2 = grid(&[0, 1]);
    let symf: Vec<&M> = f2.iter().filter(|x| tr(x) == **x).collect();
    let skwf: Vec<&M> = f2.iter().filter(|x| tr(x) == x.iter().map(|r| r.iter().map(|v| (-v).rem_euclid(2)).collect()).collect::<M>()).collect();
    let d2 = dims(&tr, 2, 2);
    println!("M_2(F_2), transpose: sym dim {}, skew dim {}; {} symmetric, {} skew, the same set: {}", d2.0, d2.1, symf.len(), skwf.len(), yn(symf == skwf));
    assert!(d2 == (3, 3) && symf.len() == 8 && symf == skwf);
    let zero: M = vec![vec![0, 0], vec![0, 0]];
    let nzm: Vec<&M> = g.iter().filter(|x| **x != zero).collect(); let nn: M = vec![vec![0, 1], vec![0, 0]];
    let t_t = nzm.iter().map(|x| flat(x).iter().map(|v| v * v).sum::<i64>()).min().unwrap();
    let t_a = nzm.iter().map(|x| { let y = mul(x, &adj(x)); y[0][0] + y[1][1] }).min().unwrap();
    let hq = q4.iter().filter(|x| **x != vec![0; 4]).map(|x| qmul(x, &conj(x), -1, -1)[0]).min().unwrap();
    println!("positivity on the 80 nonzero grid matrices: least Tr(X X^T) = {}, least Tr(X adj X) = {}; N = {:?}: N adj N = {:?}; least x x* in H = {}", t_t, t_a, nn, mul(&nn, &adj(&nn)), hq);
    assert!(t_t == 1 && t_a == -4 && mul(&nn, &adj(&nn)) == zero && hq == 1);
    let a: M = vec![vec![1, 2], vec![2, 4]]; let mm = tr(&a); // A+ = M / 25, with 25 = Tr(A^T A)
    let (am, ma) = (mul(&a, &mm), mul(&mm, &a)); let v: M = vec![vec![1], vec![2]];
    let eqs = [mul(&am, &a) == scale(25, &a), mul(&ma, &mm) == scale(25, &mm), tr(&am) == am, tr(&ma) == ma];
    let t25 = flat(&a).iter().map(|x| x * x).sum::<i64>();
    println!("A = {:?}: A+ = A^T/{}; Penrose equations {}; A A+ = (1/25){:?} = (1/5){:?}", a, t25, eqs.iter().map(|&e| yn(e)).collect::<Vec<_>>().join(" "), am, mul(&v, &tr(&v)));
    assert!(eqs.iter().all(|&e| e) && am == scale(5, &mul(&v, &tr(&v))) && t25 == 25);
    let r7 = grid(&[-3, -2, -1, 0, 1, 2, 3]);
    let mpt: Vec<M> = r7.iter().filter(|y| mul(&mul(&nn, y), &nn) == nn && mul(&mul(y, &nn), y) == **y && tr(&mul(&nn, y)) == mul(&nn, y) && tr(&mul(y, &nn)) == mul(y, &nn)).cloned().collect();
    let mpa = r7.iter().filter(|y| mul(&mul(&nn, y), &nn) == nn && adj(&mul(&nn, y)) == mul(&nn, y)).count();
    println!("N = {:?}, Y with entries -3..3 ({} matrices): Moore-Penrose for transpose {:?}; for adj, Y with N Y N = N and N Y adj-symmetric: {}", nn, r7.len(), mpt, mpa);
    assert!(mpt == vec![vec![vec![0, 0], vec![1, 0]]] && mpa == 0);
    let (x, y): (M, M) = (vec![vec![1, 2], vec![3, 4]], vec![vec![0, 1], vec![1, 0]]);
    println!("what breaks: X = {:?}, Y = {:?}: (XY)^T = {:?}, X^T Y^T = {:?}, Y^T X^T = {:?}", x, y, tr(&mul(&x, &y)), mul(&tr(&x), &tr(&y)), mul(&tr(&y), &tr(&x)));
    assert!(tr(&mul(&x, &y)) == mul(&tr(&y), &tr(&x)) && tr(&mul(&x, &y)) != mul(&tr(&x), &tr(&y)));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
transpose on 6561 pairs: (XY)* = Y*X* yes, X** = X yes; (XY)* = X*Y* on 817
adj on 6561 pairs: (XY)* = Y*X* yes, X** = X yes; (XY)* = X*Y* on 817
adj [[1, 2], [3, 4]] = [[4, -2], [-3, 1]] = J X^T J^-1 = [[4, -2], [-3, 1]]
M_2: transpose sym 3 skew 1; symplectic sym 1 skew 3; n(n+1)/2 = 3, n(n-1)/2 = 1
M_3: transpose sym 6 skew 3; symplectic sym none skew none; n(n+1)/2 = 6, n(n-1)/2 = 3
M_4: transpose sym 10 skew 6; symplectic sym 6 skew 10; n(n+1)/2 = 10, n(n-1)/2 = 6
transpose: forms B with B sigma(X) = X^T B, entries -1..1: [[[-1, 0], [0, -1]], [[1, 0], [0, 1]]]; B^T = +1, orthogonal
adj: forms B with B sigma(X) = X^T B, entries -1..1: [[[0, -1], [1, 0]], [[0, 1], [-1, 0]]]; B^T = -1, symplectic
H: (xy)* = y*x* on 6561 pairs yes; sym 1 skew 3; (1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k) = [30, 0, 0, 0]
(1, 3) in 2 by 2 matrices: products kept yes; phi(x*) = adj phi(x) for 81 x yes; det phi(1 + 2i + 3j + 4k) = 18, norm 18
(-1, -1) in 2 by 2 matrices mod 3: products kept yes; phi(x*) = adj phi(x) for 81 x yes; det phi(1 + 2i + 3j + 4k) = 0, norm 0
Q[S_3], g -> g^-1: sym 5 skew 1; (uv)* = v*u*, u** = u on 36 basis pairs: yes; (rs)* = r*s*: no; rho a homomorphism: yes
  invariant form B = [[8, -4], [-4, 8]], B^T = B: yes; B rho(g^-1) = rho(g)^T B for all 6 g: yes; blocks 1 + 1 + 3 = 5
M_2(Q(i)), conjugate transpose: (XY)* = Y*X*, X** = X on 65536 pairs yes; (iI)* = [[[0, -1], [0, 0]], [[0, 0], [0, -1]]], centre moved; Hermitian Q-dim 4, skew-Hermitian Q-dim 4
M_2(F_2), transpose: sym dim 3, skew dim 3; 8 symmetric, 8 skew, the same set: yes
positivity on the 80 nonzero grid matrices: least Tr(X X^T) = 1, least Tr(X adj X) = -4; N = [[0, 1], [0, 0]]: N adj N = [[0, 0], [0, 0]]; least x x* in H = 1
A = [[1, 2], [2, 4]]: A+ = A^T/25; Penrose equations yes yes yes yes; A A+ = (1/25)[[5, 10], [10, 20]] = (1/5)[[1, 2], [2, 4]]
N = [[0, 1], [0, 0]], Y with entries -3..3 (2401 matrices): Moore-Penrose for transpose [[[0, 0], [1, 0]]]; for adj, Y with N Y N = N and N Y adj-symmetric: 0
what breaks: X = [[1, 2], [3, 4]], Y = [[0, 1], [1, 0]]: (XY)^T = [[2, 4], [1, 3]], X^T Y^T = [[3, 1], [4, 2]], Y^T X^T = [[2, 4], [1, 3]]
ALL CHECKS PASS
```

### Lean

Lean proves Steps 4 and 5 for every $`n`$, the proved half of Albert's theorem, and the card's 2 by 2 numbers.

- Suppose $`\sigma`$ is an involution of the first kind on $`M_n(k)`$, over any field $`k`$. Then $`\sigma(X) = B^{-1} X^T B`$ for an invertible $`B`$ with $`B^T = \lambda B`$ and $`\lambda = \pm 1`$.
- Suppose two invertible matrices $`B`$ and $`B'`$ both give $`\sigma`$ this way. Then $`B' = cB`$ for some nonzero scalar $`c`$.
- Take $`\sigma(X) = B^{-1} X^T B`$ with $`B`$ invertible, $`B^T = B`$, and 2 invertible in $`k`$. Then $`\mathrm{Sym}`$ has dimension $`n(n+1)/2`$ and $`\mathrm{Skew}`$ has dimension $`n(n-1)/2`$.
- Suppose instead $`B^T = -B`$. Then the two dimensions swap, and the involution is symplectic.
- Suppose $`A`$ is central simple over $`k`$ and has an involution of the first kind. Then $`[A] = [A^{\mathrm{op}}]`$ in $`\mathrm{Br}(k)`$. Lean's library has no addition on $`\mathrm{Br}(k)`$ yet, so $`2[A] = 0`$ uses the card's $`-[A] = [A^{\mathrm{op}}]`$.
- Take $`X`$ = `[[1, 2], [3, 4]]` and $`Y`$ = `[[0, 1], [1, 0]]`. Then $`(XY)^T = Y^T X^T`$ = `[[2, 4], [1, 3]]`, while $`X^T Y^T`$ = `[[3, 1], [4, 2]]`.
- Take the same $`X`$. Then $`\mathrm{adj}\, X`$ = `[[4, -2], [-3, 1]]`, and this equals $`J X^T J^{-1}`$.
- Take $`N`$ = `[[0, 1], [0, 0]]`. Then $`N\, \mathrm{adj}\, N = 0`$.
- Take $`x = 1 + 2i + 3j + 4k`$ in $`\mathbb{H}`$. Then $`x x^* = 30`$.
- Take the same $`x`$ in $`(1, 3)_{\mathbb{Q}}`$. Then $`x x^* = 18`$, and its matrix in the card's model is `[[3, 21], [-1, -1]]`, with determinant 18.
- Over $`\mathbb{F}_2`$, a 2 by 2 matrix is symmetric exactly when it is skew.
- Take $`A`$ = `[[1, 2], [2, 4]]`. Then $`A A^T A = 25 A`$, and $`A A^T`$ is 5 times `[[1, 2], [2, 4]]`.

The second-kind results, $`\mathbb{Q}[S_3]`$, the grid counts and the other Moore-Penrose equations are left to the Python and Rust checks.

```lean
-- Rings with involution: every involution of the first kind on n by n matrices is the transpose seen through a symmetric or skew form, its symmetric elements have dimension n(n+1)/2 or n(n-1)/2, a first-kind involution on a central simple algebra puts its Brauer class equal to that of the opposite algebra, and the card's whole-number examples are exact.
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Central.Basic
import Mathlib.RingTheory.SimpleRing.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum
import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Data.Sym.Card

open Matrix Module

theorem riv_scalar_of_commute {k : Type*} [Field k] {n : ℕ} (D : Matrix (Fin n) (Fin n) k)
    (h : ∀ Y, D * Y = Y * D) : ∃ c : k, D = c • (1 : Matrix (Fin n) (Fin n) k) := by
  obtain ⟨c, hc⟩ := (mem_range_scalar_iff_commute_single' (M := D)).mpr (fun i j => (h _).symm)
  refine ⟨c, ?_⟩
  rw [← hc]
  ext i j
  simp [Matrix.one_apply, Matrix.diagonal_apply]

#print axioms riv_scalar_of_commute

theorem riv_finrank_ker_add {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] (h2 : (2 : k) ≠ 0) (φ : V →ₗ[k] V) (hφ : ∀ v, φ (φ v) = v) :
    finrank k (LinearMap.ker (φ - LinearMap.id)) + finrank k (LinearMap.ker (φ + LinearMap.id)) =
      finrank k V := by
  have hinf : LinearMap.ker (φ - LinearMap.id) ⊓ LinearMap.ker (φ + LinearMap.id) = ⊥ := by
    rw [eq_bot_iff]
    intro v hv
    simp only [Submodule.mem_inf, LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.add_apply,
      LinearMap.id_apply] at hv
    have h : (2 : k) • v = 0 := by
      rw [two_smul]
      have := congrArg₂ (· - ·) hv.2 hv.1
      simpa using this
    rw [Submodule.mem_bot]
    exact (smul_eq_zero.mp h).resolve_left h2
  have hsup : LinearMap.ker (φ - LinearMap.id) ⊔ LinearMap.ker (φ + LinearMap.id) = ⊤ := by
    rw [eq_top_iff]
    intro v _
    have hv : v = (2 : k)⁻¹ • (v + φ v) + (2 : k)⁻¹ • (v - φ v) := by
      rw [← smul_add, add_add_sub_cancel, ← two_smul k v, smul_smul, inv_mul_cancel₀ h2, one_smul]
    rw [hv]
    refine Submodule.add_mem_sup ?_ ?_
    · simp only [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.id_apply, map_smul, map_add, hφ]
      rw [sub_add_sub_cancel, sub_self, smul_zero]
    · simp only [LinearMap.mem_ker, LinearMap.add_apply, LinearMap.id_apply, map_smul, map_sub, hφ]
      rw [show φ v + v - (v + φ v) = 0 by abel, smul_zero]
  have := Submodule.finrank_sup_add_finrank_inf_eq (LinearMap.ker (φ - LinearMap.id))
    (LinearMap.ker (φ + LinearMap.id))
  rw [hinf, hsup, finrank_bot, finrank_top, add_zero] at this
  exact this.symm

#print axioms riv_finrank_ker_add

theorem riv_finrank_sym {k : Type*} [Field k] (n : ℕ) :
    finrank k (LinearMap.ker
      ((transposeLinearEquiv (Fin n) (Fin n) k k).toLinearMap - LinearMap.id)) = n * (n + 1) / 2 := by
  let e : LinearMap.ker
      ((transposeLinearEquiv (Fin n) (Fin n) k k).toLinearMap - LinearMap.id) ≃ₗ[k]
      (Sym2 (Fin n) → k) :=
    { toFun := fun Y => Sym2.lift ⟨fun i j => (Y : Matrix (Fin n) (Fin n) k) i j, fun i j => by
          have h := Y.2
          simp only [LinearMap.mem_ker, LinearMap.sub_apply, LinearEquiv.coe_coe,
            transposeLinearEquiv_apply, LinearMap.id_apply, sub_eq_zero] at h
          show (Y : Matrix (Fin n) (Fin n) k) i j = (Y : Matrix (Fin n) (Fin n) k) j i
          exact congrFun (congrFun h j) i⟩
      invFun := fun f => ⟨Matrix.of fun i j => f s(i, j), by
          simp only [LinearMap.mem_ker, LinearMap.sub_apply, LinearEquiv.coe_coe,
            transposeLinearEquiv_apply, LinearMap.id_apply, sub_eq_zero]
          ext i j
          simp [Sym2.eq_swap]⟩
      map_add' := fun Y Z => by
        funext s; induction s using Sym2.ind; simp
      map_smul' := fun c Y => by
        funext s; induction s using Sym2.ind; simp
      left_inv := fun Y => by
        ext i j; simp
      right_inv := fun f => by
        funext s; induction s using Sym2.ind; simp }
  rw [e.finrank_eq, Module.finrank_fintype_fun_eq_card, Sym2.card, Fintype.card_fin,
    Nat.choose_two_right, Nat.add_sub_cancel, mul_comm]

#print axioms riv_finrank_sym

theorem riv_half_arith (n a : ℕ) (h : n * (n + 1) / 2 + a = n * n) : a = n * (n - 1) / 2 := by
  obtain ⟨r, hr⟩ := Nat.even_mul_succ_self n
  rcases n with _ | m
  · simp at h ⊢; omega
  · have h1 : (m + 1) * (m + 1 - 1) = (m + 1) * (m + 1) - (m + 1) := by
      rw [Nat.mul_sub, mul_one]
    have h2 : (m + 1) * (m + 1 + 1) = (m + 1) * (m + 1) + (m + 1) := by ring
    rw [h1]
    rw [h2] at hr h
    generalize (m + 1) * (m + 1) = N at *
    omega

#print axioms riv_half_arith

/-- The form theorem on M_n(k). Let k be a field and let σ be an involution of the first kind
on the n by n matrices over k: σ respects sums, reverses products, σ(XY) = σ(Y) σ(X), undoes
itself, σ(σ(X)) = X, and fixes every element of the centre, the scalar matrices c I. Then
σ(X) = B⁻¹ Xᵀ B for an invertible matrix B with Bᵀ = ε B, where ε = 1 (B symmetric) or
ε = -1 (B skew), and B is unique up to a nonzero scalar factor. -/
theorem first_kind_involution_eq_transpose_through_form {k : Type*} [Field k] {n : ℕ}
    (σ : Matrix (Fin n) (Fin n) k →+ Matrix (Fin n) (Fin n) k)
    (h_rev : ∀ X Y, σ (X * Y) = σ Y * σ X)
    (h_inv : ∀ X, σ (σ X) = X)
    (h_first : ∀ c : k, σ (scalar (Fin n) c) = scalar (Fin n) c) :
    ∃ (B : Matrix (Fin n) (Fin n) k) (ε : k), IsUnit B ∧ (ε = 1 ∨ ε = -1) ∧ Bᵀ = ε • B ∧
      (∀ X, σ X = B⁻¹ * Xᵀ * B) ∧
      ∀ B' : Matrix (Fin n) (Fin n) k, IsUnit B' → (∀ X, σ X = B'⁻¹ * Xᵀ * B') →
        ∃ c : k, c ≠ 0 ∧ B' = c • B := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact ⟨1, 1, isUnit_one, Or.inl rfl, Subsingleton.elim _ _, fun X => Subsingleton.elim _ _,
      fun B' _ _ => ⟨1, one_ne_zero, Subsingleton.elim _ _⟩⟩
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have hsc : ∀ c : k, scalar (Fin n) c = c • (1 : Matrix (Fin n) (Fin n) k) := by
    intro c; ext i j; simp [Matrix.one_apply, Matrix.diagonal_apply]
  have hsmul : ∀ (c : k) X, σ (c • X) = c • σ X := by
    intro c X
    have : c • X = scalar (Fin n) c * X := by rw [hsc, smul_mul_assoc, one_mul]
    rw [this, h_rev, h_first, hsc, mul_smul_comm, mul_one]
  let τ : Matrix (Fin n) (Fin n) k ≃ₐ[k] Matrix (Fin n) (Fin n) k :=
    { toFun := fun X => (σ X)ᵀ
      invFun := fun X => σ Xᵀ
      left_inv := fun X => by simp [h_inv]
      right_inv := fun X => by simp [h_inv]
      map_mul' := fun X Y => by simp [h_rev, Matrix.transpose_mul]
      map_add' := fun X Y => by simp [Matrix.transpose_add]
      commutes' := fun c => by
        change (σ (scalar (Fin n) c))ᵀ = scalar (Fin n) c
        rw [h_first, hsc]; simp }
  have hτ_apply : ∀ X, τ X = (σ X)ᵀ := fun X => rfl
  set f := (LinearMap.toMatrixAlgEquiv'.trans τ).trans LinearMap.toMatrixAlgEquiv'.symm with hf
  obtain ⟨T, hT⟩ := f.eq_linearEquivConjAlgEquiv
  set P := LinearMap.toMatrix' (T : (Fin n → k) →ₗ[k] (Fin n → k)) with hP
  set Q := LinearMap.toMatrix' (T.symm : (Fin n → k) →ₗ[k] (Fin n → k)) with hQ
  have hPQ : P * Q = 1 := by
    rw [hP, hQ, ← LinearMap.toMatrix'_comp]; simp
  have hQP : Q * P = 1 := by
    rw [hP, hQ, ← LinearMap.toMatrix'_comp]; simp
  have hτ : ∀ X, (σ X)ᵀ = P * X * Q := by
    intro X
    have h1 := congrArg (fun g => LinearMap.toMatrix' (g (Matrix.toLin' X))) hT
    simp only [hf, AlgEquiv.trans_apply, LinearEquiv.conjAlgEquiv_apply] at h1
    rw [LinearMap.toMatrix'_comp, LinearMap.toMatrix'_comp, LinearMap.toMatrix'_toLin'] at h1
    have e1 : LinearMap.toMatrixAlgEquiv' (Matrix.toLin' X) = X := LinearMap.toMatrix'_toLin' X
    have e2 : ∀ M : Matrix (Fin n) (Fin n) k, LinearMap.toMatrix'
        ((LinearMap.toMatrixAlgEquiv' : ((Fin n → k) →ₗ[k] Fin n → k) ≃ₐ[k] _).symm M) = M :=
      fun M => (LinearMap.toMatrixAlgEquiv' : ((Fin n → k) →ₗ[k] Fin n → k) ≃ₐ[k] _).apply_symm_apply M
    rw [e1, e2, ← mul_assoc] at h1
    rw [← hτ_apply, h1]
  set B : Matrix (Fin n) (Fin n) k := Pᵀ with hBdef
  have hB1 : Qᵀ * B = 1 := by rw [hBdef, ← transpose_mul, hPQ, transpose_one]
  have hB2 : B * Qᵀ = 1 := by rw [hBdef, ← transpose_mul, hQP, transpose_one]
  have hBu : IsUnit B := ⟨⟨B, Qᵀ, hB2, hB1⟩, rfl⟩
  have hBinv : B⁻¹ = Qᵀ := inv_eq_left_inv hB1
  have hform : ∀ X, σ X = B⁻¹ * Xᵀ * B := by
    intro X
    rw [hBinv, ← transpose_transpose (σ X), hτ, hBdef]
    simp [transpose_mul, mul_assoc]
  -- C = B⁻¹ Bᵀ = Qᵀ * P commutes with everything
  have hC : ∀ Y, (Qᵀ * P) * Y = Y * (Qᵀ * P) := by
    intro Y
    have h := h_inv Y
    rw [hform (σ Y), hform Y, hBinv, hBdef] at h
    simp only [transpose_mul, transpose_transpose] at h
    have hB2' : Pᵀ * Qᵀ = 1 := by rw [← transpose_mul, hQP, transpose_one]
    calc Qᵀ * P * Y = Qᵀ * P * Y * (Q * (Pᵀ * Qᵀ) * P) := by rw [hB2', mul_one, hQP, mul_one]
      _ = (Qᵀ * (P * (Y * Q)) * Pᵀ) * (Qᵀ * P) := by simp only [mul_assoc]
      _ = Y * (Qᵀ * P) := by rw [h]
  obtain ⟨l, hl⟩ := riv_scalar_of_commute _ hC
  have hBT : Bᵀ = l • B := by
    have : Bᵀ = B * (Qᵀ * P) := by
      rw [← mul_assoc, hB2, one_mul, hBdef, transpose_transpose]
    rw [this, hl, mul_smul_comm, mul_one]
  have hB0 : B ≠ 0 := hBu.ne_zero
  have hl2 : l * l = 1 := by
    have h := congrArg transpose hBT
    rw [transpose_transpose, transpose_smul, hBT, smul_smul] at h
    have h' : (l * l - 1) • B = 0 := by rw [sub_smul, ← h, one_smul, sub_self]
    rcases smul_eq_zero.mp h' with h'' | h''
    · exact sub_eq_zero.mp h''
    · exact absurd h'' hB0
  refine ⟨B, l, hBu, mul_self_eq_one_iff.mp hl2, hBT, hform, ?_⟩
  intro B' hB'u hB'
  have hBB : B * B⁻¹ = 1 := Matrix.mul_nonsing_inv B ((isUnit_iff_isUnit_det B).mp hBu)
  have hBB' : B' * B'⁻¹ = 1 := Matrix.mul_nonsing_inv B' ((isUnit_iff_isUnit_det B').mp hB'u)
  have hD : ∀ Y, (B' * B⁻¹) * Y = Y * (B' * B⁻¹) := by
    intro Y
    have h := (hform Yᵀ).symm.trans (hB' Yᵀ)
    rw [transpose_transpose] at h
    calc B' * B⁻¹ * Y = B' * (B⁻¹ * Y * B) * B⁻¹ := by
          rw [show B' * (B⁻¹ * Y * B) * B⁻¹ = B' * B⁻¹ * Y * (B * B⁻¹) by simp only [mul_assoc],
            hBB, mul_one]
      _ = B' * (B'⁻¹ * Y * B') * B⁻¹ := by rw [h]
      _ = Y * (B' * B⁻¹) := by
          rw [show B' * (B'⁻¹ * Y * B') * B⁻¹ = (B' * B'⁻¹) * Y * (B' * B⁻¹) by simp only [mul_assoc],
            hBB', one_mul]
  obtain ⟨c, hc⟩ := riv_scalar_of_commute _ hD
  have hB'eq : B' = c • B := by
    have : B' = (B' * B⁻¹) * B := by
      rw [mul_assoc, Matrix.nonsing_inv_mul B ((isUnit_iff_isUnit_det B).mp hBu), mul_one]
    rw [this, hc, smul_mul_assoc, one_mul]
  refine ⟨c, ?_, hB'eq⟩
  rintro rfl
  rw [zero_smul] at hB'eq
  exact hB'u.ne_zero hB'eq

/-- The type count. Let k be a field in which 2 is invertible, let B be an invertible n by n
matrix with Bᵀ = ε B for ε = 1 or ε = -1, and let σ be the involution σ(X) = B⁻¹ Xᵀ B.
If B is symmetric (ε = 1, orthogonal type), the symmetric elements {X : σ(X) = X} form a
k-space of dimension n(n+1)/2 and the skew elements {X : σ(X) = -X} one of dimension
n(n-1)/2. If B is skew (ε = -1, symplectic type), the two dimensions are swapped. -/
theorem finrank_symmetric_skew_of_form {k : Type*} [Field k] {n : ℕ} (h2 : (2 : k) ≠ 0)
    (B : Matrix (Fin n) (Fin n) k) (hB : IsUnit B) (ε : k) (hε : ε = 1 ∨ ε = -1)
    (hBT : Bᵀ = ε • B)
    (σ : Matrix (Fin n) (Fin n) k →ₗ[k] Matrix (Fin n) (Fin n) k)
    (hσ : ∀ X, σ X = B⁻¹ * Xᵀ * B) :
    (ε = 1 → finrank k (LinearMap.ker (σ - LinearMap.id)) = n * (n + 1) / 2 ∧
              finrank k (LinearMap.ker (σ + LinearMap.id)) = n * (n - 1) / 2) ∧
    (ε = -1 → finrank k (LinearMap.ker (σ - LinearMap.id)) = n * (n - 1) / 2 ∧
              finrank k (LinearMap.ker (σ + LinearMap.id)) = n * (n + 1) / 2) := by
  have hdet : IsUnit B.det := (isUnit_iff_isUnit_det B).mp hB
  have hBB : B * B⁻¹ = 1 := Matrix.mul_nonsing_inv B hdet
  have hε2 : ε * ε = 1 := by rcases hε with rfl | rfl <;> norm_num
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε2
  have hK : (B⁻¹)ᵀ * B = ε • (1 : Matrix (Fin n) (Fin n) k) := by
    have h1 : (B⁻¹)ᵀ * Bᵀ = 1 := by rw [← transpose_mul, hBB, transpose_one]
    rw [hBT, mul_smul_comm] at h1
    calc (B⁻¹)ᵀ * B = (ε * ε) • ((B⁻¹)ᵀ * B) := by rw [hε2, one_smul]
      _ = ε • (ε • ((B⁻¹)ᵀ * B)) := by rw [smul_smul]
      _ = ε • 1 := by rw [h1]
  have key : ∀ Y, σ (B⁻¹ * Y) = ε • (B⁻¹ * Yᵀ) := by
    intro Y
    rw [hσ, transpose_mul,
      show B⁻¹ * (Yᵀ * B⁻¹ᵀ) * B = B⁻¹ * Yᵀ * (B⁻¹ᵀ * B) by simp only [mul_assoc], hK,
      mul_smul_comm, mul_one]
  have hcancel : ∀ Z : Matrix (Fin n) (Fin n) k, B⁻¹ * Z = 0 ↔ Z = 0 := by
    intro Z
    constructor
    · intro h
      rw [← Matrix.mul_nonsing_inv_cancel_left B Z hdet, h, mul_zero]
    · rintro rfl; rw [mul_zero]
  let e : Matrix (Fin n) (Fin n) k ≃ₗ[k] Matrix (Fin n) (Fin n) k :=
    { toFun := fun X => B * X
      invFun := fun X => B⁻¹ * X
      map_add' := fun X Y => mul_add B X Y
      map_smul' := fun c X => mul_smul_comm c B X
      left_inv := fun X => Matrix.nonsing_inv_mul_cancel_left B X hdet
      right_inv := fun X => Matrix.mul_nonsing_inv_cancel_left B X hdet }
  set T := (transposeLinearEquiv (Fin n) (Fin n) k k).toLinearMap with hT
  have hTT : ∀ Y, T (T Y) = Y := fun Y => by simp [hT]
  have hT_apply : ∀ Y, T Y = Yᵀ := fun Y => rfl
  have hm1 : (LinearMap.ker (σ - LinearMap.id)).map (e : _ →ₗ[k] _) =
      LinearMap.ker (T - ε • LinearMap.id) := by
    ext Y
    rw [Submodule.mem_map_equiv]
    change σ (B⁻¹ * Y) - B⁻¹ * Y = 0 ↔ T Y - ε • Y = 0
    rw [key, hT_apply,
      show ε • (B⁻¹ * Yᵀ) - B⁻¹ * Y = B⁻¹ * (ε • (Yᵀ - ε • Y)) by
        rw [smul_sub, smul_smul, hε2, one_smul, Matrix.mul_sub, mul_smul_comm],
      hcancel, smul_eq_zero, or_iff_right hε0]
  have hm2 : (LinearMap.ker (σ + LinearMap.id)).map (e : _ →ₗ[k] _) =
      LinearMap.ker (T + ε • LinearMap.id) := by
    ext Y
    rw [Submodule.mem_map_equiv]
    change σ (B⁻¹ * Y) + B⁻¹ * Y = 0 ↔ T Y + ε • Y = 0
    rw [key, hT_apply,
      show ε • (B⁻¹ * Yᵀ) + B⁻¹ * Y = B⁻¹ * (ε • (Yᵀ + ε • Y)) by
        rw [smul_add, smul_smul, hε2, one_smul, Matrix.mul_add, mul_smul_comm],
      hcancel, smul_eq_zero, or_iff_right hε0]
  have hf1 : finrank k (LinearMap.ker (σ - LinearMap.id)) =
      finrank k (LinearMap.ker (T - ε • LinearMap.id)) := by
    rw [← hm1, LinearEquiv.finrank_map_eq]
  have hf2 : finrank k (LinearMap.ker (σ + LinearMap.id)) =
      finrank k (LinearMap.ker (T + ε • LinearMap.id)) := by
    rw [← hm2, LinearEquiv.finrank_map_eq]
  have hsum := riv_finrank_ker_add h2 T hTT
  rw [finrank_matrix, Fintype.card_fin, finrank_self, mul_one] at hsum
  have hsym := riv_finrank_sym (k := k) n
  rw [← hT] at hsym
  have hskew := riv_half_arith n _ (hsym ▸ hsum)
  refine ⟨fun h1 => ?_, fun h1 => ?_⟩
  · subst h1
    rw [hf1, hf2, one_smul]
    exact ⟨hsym, hskew⟩
  · subst h1
    have e1 : T - (-1 : k) • LinearMap.id = T + LinearMap.id := by ext; simp
    have e2 : T + (-1 : k) • LinearMap.id = T - LinearMap.id := by ext; simp [sub_eq_add_neg]
    rw [hf1, hf2, e1, e2]
    exact ⟨hskew, hsym⟩

/-- Albert's theorem, the direction the card proves. Let A be a central simple algebra over
a field k carrying an involution σ of the first kind: σ respects sums, reverses products,
undoes itself and fixes every element of the centre k. Then σ is an isomorphism of A with
its opposite algebra Aᵒᵖ, so A and Aᵒᵖ have the same class in the Brauer group Br(k):
[A] = [Aᵒᵖ] = -[A], that is, 2[A] = 0. (Mathlib's Brauer group is the set of classes,
not yet with its group law, so the conclusion is stated as [A] = [Aᵒᵖ].) -/
theorem brauer_class_eq_op_of_first_kind_involution {k : Type*} [Field k] (A : CSA k)
    (σ : A →+ A) (h_rev : ∀ a b, σ (a * b) = σ b * σ a) (h_inv : ∀ a, σ (σ a) = a)
    (h_first : ∀ c : k, σ (algebraMap k A c) = algebraMap k A c) :
    Quotient.mk (Brauer.CSA_Setoid k) A =
      Quotient.mk (Brauer.CSA_Setoid k) (CSA.mk (AlgCat.of k Aᵐᵒᵖ)) := by
  let f : A ≃ₐ[k] Aᵐᵒᵖ :=
    { toFun := fun a => MulOpposite.op (σ a)
      invFun := fun b => σ b.unop
      left_inv := fun a => by simp [h_inv]
      right_inv := fun b => by simp [h_inv]
      map_mul' := fun a b => by simp [h_rev]
      map_add' := fun a b => by simp
      commutes' := fun c => by simp [h_first, MulOpposite.algebraMap_apply] }
  exact Quotient.sound ⟨1, 1, one_ne_zero, one_ne_zero, ⟨f.mapMatrix⟩⟩

-- Transpose reverses products: for X = [[1, 2], [3, 4]] and Y = [[0, 1], [1, 0]],
-- (XY)ᵀ = Yᵀ Xᵀ = [[2, 4], [1, 3]], while Xᵀ Yᵀ = [[3, 1], [4, 2]].
example : (!![1, 2; 3, 4] * !![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ = !![2, 4; 1, 3] := by
  decide
example : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ * (!![1, 2; 3, 4])ᵀ = !![2, 4; 1, 3] := by
  decide
example : (!![1, 2; 3, 4] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ * (!![0, 1; 1, 0])ᵀ = !![3, 1; 4, 2] := by
  decide

-- The adjugate of [[1, 2], [3, 4]] is [[4, -2], [-3, 1]], and it equals J Xᵀ J⁻¹ with
-- J = [[0, 1], [-1, 0]], whose inverse is Jᵀ = -J.
example : adjugate (!![1, 2; 3, 4] : Matrix (Fin 2) (Fin 2) ℤ) = !![4, -2; -3, 1] := by
  simp [adjugate_fin_two_of]
example : (!![0, 1; -1, 0] * (!![1, 2; 3, 4])ᵀ * (!![0, 1; -1, 0])ᵀ : Matrix (Fin 2) (Fin 2) ℤ)
    = !![4, -2; -3, 1] := by
  decide

-- The adjugate is not positive: N = [[0, 1], [0, 0]] has N adj(N) = 0.
example : (!![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) ℤ) * adjugate !![0, 1; 0, 0] = 0 := by
  simp [adjugate_fin_two_of]
  decide

-- In Hamilton's quaternions, (1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k) = 1 + 4 + 9 + 16 = 30.
example : (⟨1, 2, 3, 4⟩ : Quaternion ℚ) * star ⟨1, 2, 3, 4⟩ = 30 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat,
    QuaternionAlgebra.imK_ofNat]

-- In (1, 3)_Q, with i² = 1 and j² = 3, the norm of 1 + 2i + 3j + 4k is 1 - 4 - 27 + 48 = 18,
-- the determinant of its matrix [[3, 21], [-1, -1]] in the model i ↦ [[1, 0], [0, -1]],
-- j ↦ [[0, 3], [1, 0]].
example : (⟨1, 2, 3, 4⟩ : QuaternionAlgebra ℚ 1 0 3) * star ⟨1, 2, 3, 4⟩ = 18 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat,
    QuaternionAlgebra.imK_ofNat]
example : (1 : Matrix (Fin 2) (Fin 2) ℤ) + 2 • !![1, 0; 0, -1] + 3 • !![0, 3; 1, 0]
    + 4 • (!![1, 0; 0, -1] * !![0, 3; 1, 0]) = !![3, 21; -1, -1] := by
  decide
example : det (!![3, 21; -1, -1] : Matrix (Fin 2) (Fin 2) ℤ) = 18 := by
  simp [det_fin_two_of]

-- Over F_2 the split fails: a 2 by 2 matrix over ZMod 2 is symmetric exactly when it is skew.
example : ∀ X : Matrix (Fin 2) (Fin 2) (ZMod 2), Xᵀ = X ↔ Xᵀ = -X := by
  decide

-- Moore-Penrose for A = [[1, 2], [2, 4]] with A⁺ = Aᵀ/25: A Aᵀ A = 25 A, Aᵀ A Aᵀ = 25 Aᵀ,
-- and A Aᵀ = 5 v vᵀ for v = (1, 2), so A A⁺ is the projection v vᵀ/5.
example : (!![1, 2; 2, 4] * (!![1, 2; 2, 4])ᵀ * !![1, 2; 2, 4] : Matrix (Fin 2) (Fin 2) ℤ)
    = 25 • !![1, 2; 2, 4] := by
  decide
example : (!![1, 2; 2, 4] * (!![1, 2; 2, 4])ᵀ : Matrix (Fin 2) (Fin 2) ℤ)
    = 5 • ((!![1; 2] : Matrix (Fin 2) (Fin 1) ℤ) * (!![1, 2] : Matrix (Fin 1) (Fin 2) ℤ)) := by
  decide

#print axioms first_kind_involution_eq_transpose_through_form
#print axioms finrank_symmetric_skew_of_form
#print axioms brauer_class_eq_op_of_first_kind_involution
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'riv_scalar_of_commute' depends on axioms: [propext, Classical.choice, Quot.sound]
'riv_finrank_ker_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'riv_finrank_sym' depends on axioms: [propext, Classical.choice, Quot.sound]
'riv_half_arith' depends on axioms: [propext, Classical.choice, Quot.sound]
'first_kind_involution_eq_transpose_through_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'finrank_symmetric_skew_of_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'brauer_class_eq_op_of_first_kind_involution' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many symmetric dimensions does transpose have on $`M_5`$? Change `(2, 3, 4)` to `(2, 3, 4, 5)`. Answer: 15, and 10 skew; $`n = 5`$ has no symplectic line.
> - Guess first: which 817 of the 6561 pairs keep the order, $`(XY)^T = X^T Y^T`$? Change the `keep` test to `mul(X, Y) == mul(Y, X)`. Answer: the same 817. Same-order transpose holds exactly when $`X`$ and $`Y`$ commute, since $`(XY)^T = Y^T X^T`$ always.
> - Guess first: what is $`x x^*`$ for $`2 + i + j + k`$ in $`\mathbb{H}`$? Set `p = [2, 1, 1, 1]`. Answer: 7, and the line prints `[7, 0, 0, 0]`.
> - Guess first: what is the Moore-Penrose inverse of `[[1, 1], [1, 1]]`? Set `A = [[1, 1], [1, 1]]` and `v = [[1], [1]]`, and change the 25s to 4 and `5 *` to `2 *`. Answer: $`A^T/4`$, and $`A A^+`$ is $`\tfrac12`$`[[1, 1], [1, 1]]`.

---

## The usual mistake

> [!warning]
> **Treating every involution on a matrix ring as "the transpose".** On $`M_2(\mathbb{Q})`$ the adjugate is also an involution of the first kind, and it is not the transpose in another basis. A change of basis keeps the dimension of the symmetric elements, and the two have 3 and 1. The quaternion conjugate is the adjugate's kind, symplectic, which is why $`\mathbb{H}`$ has only the reals as symmetric elements.
>
> Smaller traps:
> - **Keeping the product order.** $`(XY)^T`$ is `[[2, 4], [1, 3]]`; $`X^T Y^T`$ is `[[3, 1], [4, 2]]`.
> - **Splitting in characteristic 2.** Over $`\mathbb{F}_2`$ the symmetric and skew parts are the same 8 matrices, of dimension 3, not 3 and 1.
> - **Reading Hermitian matrices as a space over the centre.** Over $`\mathbb{Q}(i)`$ they are not closed under multiplying by $`i`$; over $`\mathbb{Q}`$ they have dimension 4.
> - **Expecting an involution on every central simple algebra.** Albert's test is the order of $`[A]`$. The degree-3 division algebra over $`\mathbb{Q}_p`$ has class of order 3, not 1 or 2, so it has 0 involutions of either kind.

---

## Where you meet it in real life

- **Least squares and data fitting.** The pseudoinverse $`A^+`$ behind every least-squares solver is the Moore-Penrose inverse of a $`*`$-regular ring. For `[[1, 2], [2, 4]]` it is the transpose over 25.
- **Quantum mechanics.** Observables are the symmetric elements of conjugate transpose, a second-kind involution. The star of [C-star algebras](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/03-c-star-algebras-in-outline.md) adds a norm to it.
- **Mechanics and symmetry groups.** The elements with $`x x^* = 1`$ form a group. For transpose it is the orthogonal group of rotations and reflections. For a symplectic involution it is the symplectic group that keeps Hamilton's equations in shape.
- **Differential operators.** On the Weyl algebra, $`\partial^* = -\partial`$ is integration by parts, the formal adjoint used for boundary problems.
- **Abelian varieties.** These are the higher-dimensional cousins of elliptic curves: shapes that are also groups. Albert classified the algebras with a positive involution, to describe the endomorphisms of an abelian variety under the Rosati involution.

> **Say it back**
> An involution reverses products and undoes itself, like the transpose of a matrix or the conjugate of a quaternion. When 2 is invertible, every element splits into a symmetric part and a skew part. On a central simple algebra, an involution either fixes the centre (first kind) or moves it (second kind). A first-kind involution on n by n matrices is the transpose seen through a symmetric or skew form, and it fixes n(n+1)/2 or n(n−1)/2 dimensions: orthogonal or symplectic. Since an involution is an isomorphism with the opposite algebra, its class has order at most 2, and Albert proved the converse.

---

## What this builds on

- [Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md): Skolem-Noether, which turns every first-kind involution into a form, and $`-[A] = [A^{\mathrm{op}}]`$, which gives Albert's easy direction.
- [Division rings](../12-Noncommutative%20Rings/04-division-rings-wedderburn-and-frobenius.md): Hamilton's quaternions and their norm, here read as a symplectic involution.
- [Skew group rings and crossed products](03-skew-group-rings-and-crossed-products.md): group rings and twisted group rings, on which $`g \mapsto g^{-1}`$ is the standard involution.
- [Von Neumann regular rings](../12-Noncommutative%20Rings/17-von-neumann-regular-rings.md): the equation $`a x a = a`$; a proper involution picks one solution out of many, the Moore-Penrose inverse.
- [The inverse matrix](../../03-Algebra/05-Solving%20Systems/03-inverse-matrix.md): the 2 by 2 inverse formula, whose numerator is the adjugate.
- [Quadratic forms](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/05-quadratic-forms-and-positive-definite.md): symmetric matrices as forms, and positivity, the source of orthogonal and positive involutions.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): the split of $`\mathbb{Q}[S_3]`$ into blocks, and averaging over the group to build an invariant form.

## Where this goes next

- [Noncommutative Groebner bases and Bergman's diamond lemma](06-noncommutative-groebner-bases-and-the-diamond-lemma.md): the next card; normal forms for words, which also decide when a star defined on generators respects the relations.
- [Quaternion algebras over Q](10-quaternion-algebras-over-the-rationals.md): the reduced norm $`x x^*`$ of the symplectic involution, as the tool that classifies quaternion algebras.
- [Orders in quaternion algebras](11-quaternion-orders-and-the-hurwitz-integers.md): whole-number versions, where the norm counts units and ideals.
- [Lie group](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/01-lie-groups-and-matrix-groups.md): the classical groups, orthogonal, symplectic and unitary, as the elements with $`x x^* = 1`$ for an involution of each type.

The question this card leaves open: which algebras admit a positive involution, and what does that list say about the endomorphisms of abelian varieties?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Knus, Max-Albert, Alexander Merkurjev, Markus Rost, and Jean-Pierre Tignol. *The Book of Involutions*. AMS Colloquium Publications 44, 1998. [doi:10.1090/coll/044](https://doi.org/10.1090/coll/044). Chapter I: adjoint involutions, kinds and types, and the existence theorems of Albert and of Albert, Riehm and Scharlau.
- Albert, A. Adrian. *Structure of Algebras*. AMS Colloquium Publications 24, 1939. [doi:10.1090/coll/024](https://doi.org/10.1090/coll/024). Chapter X: involutions of algebras, and the theorem that an algebra isomorphic to its opposite has one.
- Scharlau, Winfried. *Quadratic and Hermitian Forms*. Grundlehren der mathematischen Wissenschaften 270, Springer, 1985. [doi:10.1007/978-3-642-69971-9](https://doi.org/10.1007/978-3-642-69971-9). Involutions as adjoints of bilinear and hermitian forms.
- Gille, Philippe, and Tamás Szamuely. *Central Simple Algebras and Galois Cohomology*, 2nd ed. Cambridge University Press, 2017. [doi:10.1017/9781316661277](https://doi.org/10.1017/9781316661277). Skolem-Noether and the Brauer group used in Steps 4 and 7.
- Penrose, Roger. "A generalized inverse for matrices." *Mathematical Proceedings of the Cambridge Philosophical Society* 51 (1955): 406–413. [doi:10.1017/S0305004100030401](https://doi.org/10.1017/S0305004100030401). The four equations that define the Moore-Penrose inverse.
