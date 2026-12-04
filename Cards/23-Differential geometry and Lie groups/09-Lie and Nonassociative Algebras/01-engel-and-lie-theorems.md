# Engel's and Lie's theorems: a Lie algebra of nilpotent matrices can be made strictly upper triangular all at once, and over the complex numbers a solvable one upper triangular

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Engel's and Lie's theorems

---

## General Overview

In quantum mechanics, position and momentum do not commute. Apply the position operator and then the momentum operator, or the other way round, and the two results differ by a fixed constant times the state. Three 3 by 3 matrices copy this bracket pattern, with a matrix in the constant's place (finite matrices cannot use a true constant: the diagonal of $`XY - YX`$ always sums to 0, and that of a nonzero multiple of the identity does not):

- X = `[[-2, 2, -1], [-2, 2, -1], [0, 0, 0]]`
- Y = `[[1, -1, 1], [2, -2, 2], [1, -1, 1]]`
- Z = `[[1, -1, 1], [1, -1, 1], [0, 0, 0]]`

Their commutator XY − YX equals Z, and Z commutes with both. Together they span the **Heisenberg algebra**: X plays position, Y momentum, Z the constant.

Written this way, the three look unrelated. But one basis (one choice of axes) makes all three **strictly upper triangular** at once: zero on and below the diagonal. That basis is (1, 1, 0), (2, 1, −1), (2, 2, 1), and in it X becomes `[[0, -1, -1], [0, 0, 0], [0, 0, 0]]`. So all 27 products of three of the matrices are zero.

Two theorems say when such a basis exists, and their proofs find it:

- **Engel's theorem** works over any number system. If every member of a matrix family is nilpotent (some power is zero), and the family is closed under the commutator, one basis makes them all strictly upper triangular.
- **Lie's theorem** needs the complex numbers. If the family is solvable (defined below), one basis makes them all upper triangular, with the eigenvalues on the diagonal. It is a different result from [Lie's theorems](../06-Lie%20Groups/11-lies-theorems-and-covering-groups.md), which say the Lie algebra decides the group, up to a covering.

Bracket chains alone decide whether the algebra is nilpotent or solvable: bracket the family with itself again and again. Engel's matrix form also needs each matrix to be nilpotent. For the Heisenberg algebra the dimensions run 3, 1, 0.

**Bracket a family of matrices with itself again and again: if the chain dies, the algebra is nilpotent, and if every member is also a nilpotent matrix, Engel's theorem makes the family strictly upper triangular in one basis; if only the chain of brackets-of-brackets dies, it is solvable and, over the complex numbers, Lie's theorem makes it upper triangular.**

**What kind of fact this is:** two theorems, Engel's and Lie's, each proved on this card in Why it works, with a corollary, plus two definitions (nilpotent and the lower central series). Both are statements about finite-dimensional algebras. Engel's holds over every field (number system with the four operations). Lie's needs a field that is algebraically closed (every polynomial has a root in it) and of characteristic zero (adding 1 to itself never gives 0), such as the complex numbers. The card shows a failure when either hypothesis is dropped.

### The picture: from brackets to a triangle

```mermaid
flowchart TD
    A["a Lie algebra of matrices<br/>closed under XY − YX"] --> B{"lower central series<br/>g, [g, g], [g, [g, g]], ...<br/>reaches 0?"}
    B -->|"yes: nilpotent<br/>Heisenberg: 3, 1, 0"| C["each ad x is nilpotent (Engel's test)<br/>if each matrix is nilpotent too:<br/>one basis makes all strictly upper triangular"]
    B -->|"no"| D{"derived series<br/>g, [g, g], [[g, g], [g, g]], ...<br/>reaches 0?"}
    D -->|"yes: solvable<br/>[x, y] = y: 2, 1, 0"| E["over the complex numbers (Lie):<br/>one basis makes all upper triangular"]
    D -->|"no<br/>sl(3): 8, 8"| F["no common triangle:<br/>a semisimple part is present"]
```

A yes at the first question leads to Engel's theorem, a yes at the second to Lie's. The numbers on the arrows are chain dimensions that the code prints.

---

## The formula

A reminder from [Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md): a **Lie algebra** $`\mathfrak g`$ is a vector space with a **bracket** $`[x, y]`$. For matrices the bracket is $`xy - yx`$. The map $`\mathrm{ad}\,x`$ sends each $`y`$ to $`[x, y]`$, as on [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md).

New notation, in words first. The **lower central series** brackets the whole algebra into the last term each time. The **derived series** brackets the last term with itself. Square brackets between two subspaces mean the span of all brackets of one member from each.

```math
C^{0}\mathfrak g = \mathfrak g,\quad C^{k+1}\mathfrak g = [\mathfrak g,\, C^{k}\mathfrak g]; \qquad D^{0}\mathfrak g = \mathfrak g,\quad D^{k+1}\mathfrak g = [D^{k}\mathfrak g,\, D^{k}\mathfrak g]
```

**Read it aloud:** to get the next lower central term, bracket everything with the last term; to get the next derived term, bracket the last term with itself.

The algebra is **nilpotent** when some $`C^{s}\mathfrak g`$ is 0; the first such $`s`$ is its **step**. It is **solvable** when some $`D^{s}\mathfrak g`$ is 0, as defined on [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md). The two theorems:

```math
\text{Engel:}\quad \text{every } \mathrm{ad}\,x \text{ nilpotent} \iff C^{s}\mathfrak g = 0 \text{ for some } s
```

**Read it aloud:** an algebra is nilpotent exactly when bracketing by any one of its members, repeated enough times, kills everything.

```math
\text{Lie:}\quad \mathfrak g \subseteq \mathfrak{gl}(V) \text{ solvable, over } \mathbb{C} \implies Q^{-1} X Q \text{ is upper triangular for every } X \in \mathfrak g
```

**Read it aloud:** a solvable algebra of complex matrices has one change of basis, $`Q`$, that makes every member upper triangular.

Engel's theorem has a matrix form too: if every member of $`\mathfrak g \subseteq \mathfrak{gl}(V)`$ is a nilpotent matrix, some $`Q`$ makes every $`Q^{-1} X Q`$ strictly upper triangular. On the Heisenberg algebra, $`C^{1}`$ is spanned by Z alone and $`C^{2}`$ is 0. So the step is 2.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathfrak g`$; $`x, y, w`$; $`[x, y]`$ | a Lie algebra: a vector space with a bracket; its members (in the examples x, y, z also name basis members); the bracket, $`xy - yx`$ for matrices | the span of X, Y, Z; $`[X, Y] = Z`$ | more dimensions, longer chains |
| $`\mathrm{ad}\,x`$; $`L_x`$, $`R_x`$ | the map $`y \mapsto [x, y]`$; multiplying by $`x`$ on the left, on the right | $`\mathrm{ad}\,X`$ sends Y to Z and Z to 0 | — |
| $`C^{k}\mathfrak g`$, $`D^{k}\mathfrak g`$; $`s`$ | the k-th lower central and derived terms; the step, the first $`s`$ with $`C^{s}\mathfrak g = 0`$ | both 3, 1, 0; step 2 | larger k: a smaller or equal space |
| x, y, z; $`E_{ij}`$; $`q, p, i\hbar`$ | the Heisenberg algebra's basis; the matrix with a single 1 in row i, column j; its physics names | $`x = E_{12}`$, $`y = E_{23}`$, $`z = E_{13}`$ | — |
| $`P`$; X, Y, Z | the disguise; $`P x P^{-1}`$ and so on | P = `[[1, 1, 0], [1, 2, 1], [0, 1, 2]]`, determinant 1 | — |
| $`V`$; $`\mathfrak{gl}(V)`$; $`n`$ | the space the matrices act on; all linear maps of it; its dimension | 3-space; all 3 by 3 matrices; 3 | — |
| $`v_1, \dots, v_n`$; $`Q`$ | the common flag's basis; the matrix with those columns | (1, 1, 0), (2, 1, −1), (2, 2, 1) | — |
| $`K`$, $`k`$; $`u`$; $`W`$ | in the proofs: an ideal of one dimension less, and a member of it; a member outside it, called $`u`$ because z names the Heisenberg centre; the common killed vectors (or common eigenvectors) of $`K`$ | the span of Y and Z; X; vectors killed by Y and Z, among them (1, 1, 0) | — |
| $`\lambda`$; $`U`$, $`d`$ | a weight, the eigenvalue each member has on a common eigenvector; in the proof, the span of $`w, xw, x^2 w, \dots`$ and its dimension | weight 1 for x and 0 for y, in $`[x, y] = y`$ | — |
| $`\mathfrak b`$; $`\mathfrak{sl}(3)`$ | traceless upper triangular 3 by 3 matrices; all traceless ones | dimension 5; dimension 8 | — |
| $`\mathbb{F}_2`$; e, f, h, m, J; $`t`$ | arithmetic mod 2; the test matrices in What breaks; the unknown in an eigenvalue equation | $`h = [e, f]`$ is the identity mod 2 | — |

The **characteristic** of a field is the least number of 1s that add to 0: 2 in $`\mathbb{F}_2`$, and none (written 0) in the complex numbers.

### When it holds

- **Finite dimension.** Both proofs go by induction on dimension. In infinite dimension, Engel's test can pass while the chain never reaches 0.
- **Every member, not a basis.** Engel's test needs $`\mathrm{ad}\,x`$ nilpotent for every $`x`$. The basis e, f, m of $`\mathfrak{sl}(2)`$ has three nilpotent matrices, yet $`\mathfrak{sl}(2)`$ is not even solvable.
- **Engel's matrix form needs nilpotent matrices.** An abstractly nilpotent algebra can act by non-nilpotent matrices: the identity spans a nilpotent algebra, and it is upper triangular but not strictly.
- **Lie needs characteristic 0.** Over $`\mathbb{F}_2`$, $`\mathfrak{sl}(2)`$ is nilpotent (dimensions 3, 1, 0), yet e, f, h share no eigenvector, in any field of characteristic 2.
- **Lie needs algebraic closure.** Over the real numbers, the rotation generator J has $`J^2 = -I`$ and no real eigenvector. The one-member algebra it spans is solvable, yet it cannot be made upper triangular.

---

## Why it works

### Step 0: one common vector, then repeat

A triangle is built one column at a time. Suppose every member of the family kills one vector $`v_1`$ (sends it to 0). Make $`v_1`$ the first basis vector. Then the first column of every member is 0.

Now ignore the direction $`v_1`$: pass to the space of vectors counted up to adding multiples of $`v_1`$ (the **quotient** by $`v_1`$). The family still acts there, by nilpotent maps, in one dimension fewer. Find a common killed vector again. Lift it back to a $`v_2`$ that every member sends into the span of $`v_1`$. Repeat. The basis $`v_1, \dots, v_n`$ is a **flag**: each new vector is sent into the span of the earlier ones.

So both theorems reduce to one claim: **a common vector exists**. For Engel it is a vector killed by all. For Lie it is a common eigenvector: each member only stretches it.

### Step 1: the chains are built from brackets alone

Both chains use only the bracket, never a basis, so their dimensions belong to the algebra, like a length that two charts agree on. The triangle's entries above the diagonal depend on which flag is picked. The weights on its diagonal do not, though their order can change.

Each derived term sits inside the matching lower central term, $`D^{k}\mathfrak g \subseteq C^{k}\mathfrak g`$. This follows by induction: if $`D^{k} \subseteq C^{k}`$, then $`[D^{k}, D^{k}] \subseteq [\mathfrak g, C^{k}]`$. So nilpotent implies solvable. The converse fails: for $`[x, y] = y`$ the derived dimensions run 2, 1, 0 but the lower central ones stick at 2, 1, 1.

### Step 2: Engel's theorem, the common killed vector

Take $`\mathfrak g \subseteq \mathfrak{gl}(V)`$, every member a nilpotent matrix. The proof runs by induction on the dimension of $`\mathfrak g`$:

1. If $`x`$ is a nilpotent matrix, so is $`\mathrm{ad}\,x`$.
2. Take a maximal proper subalgebra $`K`$ (no subalgebra lies strictly between it and $`\mathfrak g`$). By induction, some $`u`$ outside $`K`$ has $`[K, u]`$ inside $`K`$. Then $`K`$ plus $`u`$ is all of $`\mathfrak g`$, so $`K`$ is an **ideal** (a subspace the bracket keeps inside itself) of one dimension less.
3. By induction, the vectors killed by all of $`K`$ form a nonzero space $`W`$, and every member maps $`W`$ into itself.
4. $`u`$ is nilpotent on $`W`$, so it kills some nonzero $`w`$ there. Then everything in $`\mathfrak g`$ kills $`w`$.

On the Heisenberg family, $`K`$ is the span of Y and Z. Both kill (1, 1, 0), and so does X. Step 0 then gives the flag (1, 1, 0), (2, 1, −1), (2, 2, 1).

<details>
<summary>Detailed proof: Engel's theorem in four lines</summary>

**Line 1.** Write $`L_x y = xy`$ and $`R_x y = yx`$. These commute, and $`\mathrm{ad}\,x = L_x - R_x`$. If $`x^{k} = 0`$ then $`L_x^{k} = R_x^{k} = 0`$. The binomial theorem gives

$`\displaystyle (\mathrm{ad}\,x)^{2k-1} = \sum_{i=0}^{2k-1} \binom{2k-1}{i} L_x^{i} (-R_x)^{2k-1-i} = 0,`$

since every term has $`i \ge k`$ or $`2k-1-i \ge k`$.

**Line 2.** Let $`K`$ be a maximal proper subalgebra. Then $`\mathrm{ad}\,K`$ acts on the quotient $`\mathfrak g / K`$ by nilpotent maps (Line 1). That family has dimension at most that of $`K`$, less than that of $`\mathfrak g`$, so the induction hypothesis gives $`u + K \ne 0`$ with $`[K, u] \subseteq K`$. Then $`K`$ plus the multiples of $`u`$ is a subalgebra strictly larger than $`K`$, so it is $`\mathfrak g`$, and $`K`$ is an ideal of codimension 1.

**Line 3.** Let $`W = \{w : kw = 0 \text{ for all } k \in K\}`$, nonzero by induction. For $`x`$ in $`\mathfrak g`$, $`w`$ in $`W`$ and $`k`$ in $`K`$:

$`\displaystyle k(xw) = x(kw) - [x, k]w = 0 - 0 = 0,`$

since $`[x, k]`$ lies in the ideal $`K`$. So $`xW \subseteq W`$.

**Line 4.** $`u`$ restricted to $`W`$ is nilpotent, so it has a nonzero kernel vector $`w`$. Every member of $`\mathfrak g`$ is $`k + cu`$, which kills $`w`$.

</details>

### Step 3: Engel's test for an abstract algebra

Now let $`\mathfrak g`$ be any Lie algebra of dimension n, and suppose every $`\mathrm{ad}\,x`$ is nilpotent. Apply Step 2 to the family $`\mathrm{ad}\,\mathfrak g`$, acting on $`\mathfrak g`$ itself. One basis makes every $`\mathrm{ad}\,x`$ strictly upper triangular.

A product of n strictly upper triangular n by n matrices is zero: each factor pushes everything one step up the flag. So every n-fold bracket $`[x_1, [x_2, \dots [x_n, y]]]`$ is 0, and $`C^{n}\mathfrak g = 0`$. The converse is direct: if $`C^{s}\mathfrak g = 0`$, then $`(\mathrm{ad}\,x)^{s}`$ is 0 for every $`x`$.

The code runs this test on a grid of 125 elements of the Heisenberg algebra, every combination of x, y, z with coefficients from −2 to 2: every $`\mathrm{ad}\,v`$ is nilpotent. On $`[x, y] = y`$, only 5 of 25 grid elements pass: those with no $`x`$ part.

### Step 4: Lie's theorem, the common eigenvector

Now let $`\mathfrak g \subseteq \mathfrak{gl}(V)`$ be solvable, over the complex numbers. The shape is the same induction:

1. Solvable means $`[\mathfrak g, \mathfrak g]`$ is smaller than $`\mathfrak g`$. Any subspace $`K`$ of one dimension less that contains it is an ideal. Pick $`u`$ outside $`K`$.
2. By induction, $`K`$ has a common eigenvector. Its eigenvalues form a **weight** $`\lambda`$: $`kv = \lambda(k)v`$ for each $`k`$ in $`K`$. The vectors with this property form a nonzero space $`W`$.
3. The hard step: every member maps $`W`$ into itself. This needs $`\lambda([x, k]) = 0`$, which a trace argument gives after dividing by a whole number, the dimension $`d`$ of a space $`U`$ built in the proof. That division needs characteristic 0.
4. Over the complex numbers, $`u`$ has an eigenvector in $`W`$, and it is common to all of $`\mathfrak g`$.

On $`[x, y] = y`$: $`K`$ is the span of Y, which is $`[\mathfrak g, \mathfrak g]`$. Y kills (2, 1), so its weight there is 0. X sends (2, 1) to itself, weight 1. In the basis (2, 1), (1, 1), X becomes `[[1, 0], [0, 0]]` and Y becomes `[[0, 1], [0, 0]]`. The weight vanishes on Y, the bracket part, as item 3 requires.

<details>
<summary>Detailed proof: the invariance step, and where characteristic 0 enters</summary>

Fix $`w`$ in $`W`$ and $`x`$ in $`\mathfrak g`$. Let $`U`$ be the span of $`w, xw, x^{2}w, \dots`$, with dimension $`d`$; it is the first $`d`$ of them.

For $`k`$ in $`K`$, induction on $`i`$ shows $`k\,x^{i}w = \lambda(k)\,x^{i}w`$ plus a combination of the earlier $`x^{j}w`$. The key line is

$`\displaystyle k\,x^{i}w = x\,(k\,x^{i-1}w) - [x, k]\,x^{i-1}w,`$

and $`[x, k]`$ lies in $`K`$. So $`k`$ maps $`U`$ to itself, upper triangular in this basis, with $`\lambda(k)`$ on the whole diagonal. Its trace on $`U`$ is $`d\,\lambda(k)`$.

Apply this to $`k' = [x, k]`$, also in $`K`$. On $`U`$ it is the commutator of two maps of $`U`$, so its trace is 0:

$`\displaystyle d\,\lambda([x, k]) = \mathrm{tr}_U\,[x, k] = 0.`$

In characteristic 0, $`d \ne 0`$, so $`\lambda([x, k]) = 0`$. Then for $`w`$ in $`W`$:

$`\displaystyle k(xw) = x(kw) - [x, k]w = \lambda(k)\,xw - \lambda([x, k])\,w = \lambda(k)\,xw.`$

So $`xw`$ is in $`W`$. Over $`\mathbb{F}_2`$, whenever $`d = 2`$ the factor $`d`$ is 0, and the argument gives nothing.

</details>

### Step 5: why the field matters

Over $`\mathbb{F}_2`$, take e = `[[0, 1], [0, 0]]`, f = `[[0, 0], [1, 0]]` and $`h = [e, f]`$. Mod 2, $`h`$ is the identity. The lower central dimensions are 3, 1, 0: nilpotent, so solvable.

Yet e's only eigenvectors lie on the line through (1, 0), in any field: e sends (a, b) to (b, 0), which is a multiple of (a, b) only when b = 0. And f sends (1, 0) to (0, 1). No common eigenvector exists, and the code confirms that 0 of the 3 nonzero vectors in $`\mathbb{F}_2^2`$ is one.

Over the real numbers, J = `[[0, -1], [1, 0]]` turns the plane a quarter turn. Its eigenvalues solve $`t^2 + 1 = 0`$, with discriminant −4, so no real eigenvector exists.

### Step 6: the corollary, solvable means the bracket part is nilpotent

Over the complex numbers, if $`\mathfrak g`$ is solvable, then $`[\mathfrak g, \mathfrak g]`$ is nilpotent. Apply Lie's theorem to $`\mathrm{ad}\,\mathfrak g`$: every $`\mathrm{ad}\,x`$ is upper triangular in one basis. The commutator of two upper triangular matrices is strictly upper triangular, since their diagonals cancel. So every $`\mathrm{ad}\,x`$ with $`x`$ in $`[\mathfrak g, \mathfrak g]`$ is nilpotent, and Step 3 finishes.

The house example shows it. Inside $`\mathfrak{sl}(3)`$, the 8-dimensional algebra of traceless 3 by 3 matrices, sits $`\mathfrak b`$: the traceless upper triangular ones, dimension 5. Its derived dimensions run 5, 3, 1, 0: solvable. Its lower central ones stick at 5, 3, 3: not nilpotent. Its bracket part $`[\mathfrak b, \mathfrak b]`$ is the strictly upper triangular matrices, dimension 3, with lower central dimensions 3, 1, 0. That is the Heisenberg algebra again. $`\mathfrak{sl}(3)`$ itself has derived dimensions 8, 8: not solvable, as [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md) showed by Cartan's criterion.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| XY | row 1 of X times the columns of Y: −2 + 4 − 1, 2 − 4 + 1, −2 + 4 − 1 | `[[1, -1, 1], [1, -1, 1], [0, 0, 0]]`, which is Z |
| YX | row 1 of Y times the columns of X: −2 + 2 + 0, 2 − 2 + 0, −1 + 1 + 0; rows 2 and 3 of Y are 2 and 1 times row 1 | the zero matrix, so [X, Y] = Z |
| $`C^{1}`$ | brackets of X, Y, Z: only [X, Y] is nonzero | span of Z, dimension 1 |
| $`C^{2}`$ | [X, Z] = [Y, Z] = 0 | dimension 0: nilpotent, step 2 |
| $`v_1`$ | X(1, 1, 0) = (−2 + 2, −2 + 2, 0); Y and Z also give 0 | (1, 1, 0), killed by all three |
| $`v_2`$ | X(2, 1, −1) = (−4 + 2 + 1, −4 + 2 + 1, 0) = (−1, −1, 0) = −$`v_1`$; Y and Z give 0 | (2, 1, −1) |
| $`v_3`$ | X sends it to −$`v_1`$, Y to (1, 2, 1) = 3$`v_1`$ − $`v_2`$, Z to $`v_1`$ | (2, 2, 1) |
| the triangle | read those images as columns | X: `[[0, -1, -1], [0, 0, 0], [0, 0, 0]]`; Y: `[[0, 0, 3], [0, 0, -1], [0, 0, 0]]`; Z: `[[0, 0, 1], [0, 0, 0], [0, 0, 0]]` |
| products | three strictly upper triangular 3 by 3 factors | **all 27 products of three are zero** |

In the basis (1, 1, 0), (2, 1, −1), (2, 2, 1), all three matrices are strictly upper triangular, so the Heisenberg family is nilpotent of step 2, and any product of three of its members is zero.

That last fact is what makes the Heisenberg group easy to compute in. The exponential of any member is a finite sum, $`I + X + X^{2}/2`$, with no infinite series.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Testing only a basis for nilpotent members | e, f and m = `[[1, 1], [-1, -1]]` all square to 0, yet $`\mathfrak{sl}(2)`$ has derived dimensions 3, 3 | e + f squares to the identity; only 17 of 125 grid elements have nilpotent $`\mathrm{ad}`$ |
| Reading solvable as nilpotent | $`[x, y] = y`$: derived 2, 1, 0 but lower central 2, 1, 1; $`(\mathrm{ad}\,X)^{5}Y = Y`$ | the derived series dies, the lower central one does not; X has weight 1, a nonzero diagonal |
| Using Lie's theorem in characteristic 2 | $`\mathfrak{sl}(2)`$ over $`\mathbb{F}_2`$: lower central 3, 1, 0, yet 0 of 3 vectors is a common eigenvector | the trace step divides by $`d = 2`$, the dimension of $`U`$, which is 0 mod 2 |
| Using Lie's theorem over the real numbers | J: $`J^{2} = -I`$, discriminant −4, no real eigenvector | the real numbers are not algebraically closed |

The code prints every row.

---

## Code, from first principles, and it actually runs

Nothing imported knows the answer: Python uses `itertools`, `functools` and `math.gcd`, and Rust uses `std` only. Every matrix is a flat list of whole numbers, and ranks are found by exact row reduction, mod 2 where the field is $`\mathbb{F}_2`$. Three independent roads reach each verdict:

1. **Bracket chains.** The lower central and derived series, by exact rank.
2. **A triangle by search.** A common flag is found by trying small whole-number vectors. The family is then conjugated by its basis matrix Q and checked to be (strictly) upper triangular. Products of three are counted directly.
3. **Engel's test.** $`\mathrm{ad}\,v`$ is checked for nilpotence at every point of a grid in the algebra.

### Python

```python
# Engel's and Lie's theorems -- the check behind the card.  Standard library only.  Matrices are
# flat lists of whole numbers; p = 0 is exact arithmetic over the rationals, p = 2 is mod 2.
# Road 1: bracket chains, by exact rank.  Road 2: a common flag found by search, then the family
# conjugated into triangular form.  Road 3: ad v tested on a grid, and products counted.
from functools import reduce
from itertools import combinations, product
from math import gcd
def E(n, i, j):                                   # matrix unit: 1 at row i, column j
    return [1 if k == (i - 1) * n + j - 1 else 0 for k in range(n * n)]
def mul(a, b, n):
    return [sum(a[i * n + k] * b[k * n + j] for k in range(n)) for i in range(n) for j in range(n)]
def red(v, p):
    return [x % p for x in v] if p else list(v)
def br(a, b, n, p=0):                             # the bracket ab - ba
    return red([x - y for x, y in zip(mul(a, b, n), mul(b, a, n))], p)
def rank(vs, p=0):                                # exact row reduction, never dividing
    rows, r = [red(v, p) for v in vs], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(r + 1, len(rows)):
            row = red([rows[r][c] * x - rows[i][c] * y for x, y in zip(rows[i], rows[r])], p)
            g = reduce(gcd, row, 0)
            rows[i] = [x // g for x in row] if g and not p else row
        r += 1
    return r
def basis(vs, p=0):                               # keep each vector that adds to the span
    out = []
    for v in vs:
        if rank(out + [v], p) > len(out):
            out.append(v)
    return out
def series(g, n, p=0, lower=True):                # lower central (lower) or derived series
    dims, cur = [len(g)], g
    while True:
        nxt = basis([br(a, b, n, p) for a in (g if lower else cur) for b in cur], p)
        dims.append(len(nxt))
        if len(nxt) in (0, len(cur)):
            return dims
        cur = nxt
def ad_power(v, w, n, k):                         # (ad v)^k w = [v, [v, ... [v, w]]]
    for _ in range(k):
        w = br(v, w, n)
    return w
def ad_nilpotent(v, g, n):                        # (ad v)^dim kills every basis vector
    return all(not any(ad_power(v, w, n, len(g))) for w in g)
def engel_count(g, n):                            # grid: coefficients -2 to 2 on the basis
    grid = product(range(-2, 3), repeat=len(g))
    return sum(ad_nilpotent([sum(c * m[i] for c, m in zip(cs, g)) for i in range(n * n)], g, n) for cs in grid)
def minor(m, n, r, c):
    return [m[i * n + j] for i in range(n) for j in range(n) if i != r and j != c]
def det(m, n):                                    # cofactor expansion
    return m[0] if n == 1 else sum((-1) ** j * m[j] * det(minor(m, n, 0, j), n - 1) for j in range(n))
def adj(m, n):                                    # adjugate = inverse times determinant
    return [1] if n == 1 else [(-1) ** (i + j) * det(minor(m, n, j, i), n - 1) for i in range(n) for j in range(n)]
def apply(m, v, n):
    return [sum(m[i * n + k] * v[k] for k in range(n)) for i in range(n)]
def prim(cs, n):                                  # gcd of the k by k minors; 1 = extends to det 1 or -1
    k = len(cs)
    return reduce(gcd, [det([cs[j][i] for i in rs for j in range(k)], k) for rs in combinations(range(n), k)], 0)
def flag(fam, n, strict):                         # Engel (strict) or Lie: grow a common flag
    prev = []
    for k in range(n):
        for v in [list(v) for v in product(range(2, -3, -1), repeat=n)]:
            span = prev + ([] if strict else [v])
            if prim(prev + [v], n) == 1 and all(rank(span + [apply(X, v, n)]) == rank(span) for X in fam):
                prev.append(v)
                break
    Q = [prev[j][i] for i in range(n) for j in range(n)]
    s = det(Q, n)                                 # s = 1 or -1, so Q^-1 = s adj(Q)
    return prev, [[s * x for x in mul(mul(adj(Q, n), X, n), Q, n)] for X in fam]
def rows(m, n):
    return str([m[i * n:(i + 1) * n] for i in range(n)])
def upper(T, n, d):                               # zero below diagonal d (d = 1: strictly)
    return all(T[i * n + j] == 0 for i in range(n) for j in range(n) if j < i + d)
def yn(claim):
    return "yes" if claim else "no"

# The Heisenberg algebra n: x = E12, y = E23, z = E13, then disguised by P (det 1).
n3 = [E(3, 1, 2), E(3, 2, 3), E(3, 1, 3)]
P = [1, 1, 0, 1, 2, 1, 0, 1, 2]
X, Y, Z = [mul(mul(P, m, 3), adj(P, 3), 3) for m in n3]
print(f"det P = {det(P, 3)}; X = {rows(X, 3)}, Y = {rows(Y, 3)}, Z = {rows(Z, 3)}")
print(f"[X, Y] = Z: {yn(br(X, Y, 3) == Z)}; [X, Z] = 0: {yn(not any(br(X, Z, 3)))}; [Y, Z] = 0: {yn(not any(br(Y, Z, 3)))}")
lc_n, dr_n = series([X, Y, Z], 3), series([X, Y, Z], 3, lower=False)
print(f"road 1, Heisenberg: lower central dims {lc_n}, derived dims {dr_n}")
fl, Ts = flag([X, Y, Z], 3, True)
print(f"road 2, Engel flag: v1 = {fl[0]}, v2 = {fl[1]}, v3 = {fl[2]}")
for name, T in zip("XYZ", Ts):
    print(f"  {name} in the basis v1, v2, v3: {rows(T, 3)}")
strict = all(upper(T, 3, 1) for T in Ts)
triples = sum(not any(mul(mul(a, b, 3), c, 3)) for a in [X, Y, Z] for b in [X, Y, Z] for c in [X, Y, Z])
eng_n = engel_count(n3, 3)
print(f"  all three strictly upper triangular: {yn(strict)}; products of three that vanish: {triples} of 27")
print(f"road 3, Engel test: ad v nilpotent for {eng_n} of 125 grid elements")

# The 2-dimensional algebra [x, y] = y: x = E11, y = E12, disguised by P2 (det 1).
P2 = [2, 1, 1, 1]
X2, Y2 = [mul(mul(P2, m, 2), adj(P2, 2), 2) for m in [E(2, 1, 1), E(2, 1, 2)]]
print(f"[x, y] = y: X = {rows(X2, 2)}, Y = {rows(Y2, 2)}; [X, Y] = Y: {yn(br(X2, Y2, 2) == Y2)}")
lc_r, dr_r = series([X2, Y2], 2), series([X2, Y2], 2, lower=False)
print(f"road 1: lower central dims {lc_r} (stuck), derived dims {dr_r}; (ad X)^5 Y = Y: {yn(ad_power(X2, Y2, 2, 5) == Y2)}")
fl2, T2 = flag([X2, Y2], 2, False)
eng_r = engel_count([E(2, 1, 1), E(2, 1, 2)], 2)
print(f"road 2, Lie: common eigenvector v1 = {fl2[0]}, v2 = {fl2[1]}")
print(f"  X becomes {rows(T2[0], 2)}, Y becomes {rows(T2[1], 2)}; weight on v1: x -> {T2[0][0]}, y -> {T2[1][0]}")
print(f"road 3, Engel test: ad v nilpotent for {eng_r} of 25 grid elements")

# House example: sl(3), its upper triangular part b, and the corollary [b, b] nilpotent.
sl3 = [E(3, i, j) for i in range(1, 4) for j in range(1, 4) if i != j]
sl3 += [[a - b for a, b in zip(E(3, k, k), E(3, k + 1, k + 1))] for k in (1, 2)]
b3 = [m for m in sl3 if upper(m, 3, 0)]
bb = basis([br(a, c, 3) for a in b3 for c in b3])
d_sl3, d_b, l_b, l_bb = series(sl3, 3, lower=False), series(b3, 3, lower=False), series(b3, 3), series(bb, 3)
print(f"sl(3): derived dims {d_sl3}; b: derived dims {d_b}, lower central dims {l_b}")
print(f"[b, b]: dim {len(bb)}, strictly upper: {yn(all(upper(m, 3, 1) for m in bb))}, lower central dims {l_bb}")

# Traps: a basis of nilpotent matrices; characteristic 2; the real numbers.
e, f, m = E(2, 1, 2), E(2, 2, 1), [1, 1, -1, -1]
h = br(e, f, 2)
d_sl2 = series([e, f, m], 2, lower=False)
print(f"sl(2) basis e, f, m = {rows(m, 2)}: all square to zero: {yn(not any(mul(e, e, 2) + mul(f, f, 2) + mul(m, m, 2)))}")
print(f"  yet derived dims {d_sl2}; (e + f)^2 = {rows(mul([0, 1, 1, 0], [0, 1, 1, 0], 2), 2)}")
print(f"  Engel test on sl(2): ad v nilpotent for {engel_count([e, f, h], 2)} of 125 grid elements")
lc2 = series([e, f, h], 2, 2)
eig = [v for v in [[1, 0], [0, 1], [1, 1]] if all(rank([v, apply(M, v, 2)], 2) == 1 for M in [e, f, h])]
print(f"sl(2) over F2: h mod 2 = {rows(red(h, 2), 2)}; lower central dims {lc2}; common eigenvectors: {len(eig)} of 3")
print(f"  f sends (1, 0), the only eigenvector line of e, to {apply(f, [1, 0], 2)}")
J = [0, -1, 1, 0]
print(f"so(2) over R: J^2 = {rows(mul(J, J, 2), 2)}; eigenvalue equation t^2 + 1 = 0, discriminant {0 - 4 * det(J, 2)}")
assert lc_n == [3, 1, 0] and dr_n == [3, 1, 0] and br(X, Y, 3) == Z   # road 1: step 2
assert strict and triples == 27 and eng_n == 125 and Ts[1] == [0, 0, 3, 0, 0, -1, 0, 0, 0]
assert lc_r == [2, 1, 1] and dr_r == [2, 1, 0] and eng_r == 5 and ad_power(X2, Y2, 2, 5) == Y2
assert upper(T2[0], 2, 0) and upper(T2[1], 2, 0) and T2[0][0] == 1 and T2[1][0] == 0
assert d_sl3 == [8, 8] and d_b == [5, 3, 1, 0] and l_b == [5, 3, 3] and l_bb == [3, 1, 0]
assert d_sl2 == [3, 3] and not any(mul(m, m, 2)) and lc2 == [3, 1, 0] and eig == [] and engel_count([e, f, h], 2) == 17
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
det P = 1; X = [[-2, 2, -1], [-2, 2, -1], [0, 0, 0]], Y = [[1, -1, 1], [2, -2, 2], [1, -1, 1]], Z = [[1, -1, 1], [1, -1, 1], [0, 0, 0]]
[X, Y] = Z: yes; [X, Z] = 0: yes; [Y, Z] = 0: yes
road 1, Heisenberg: lower central dims [3, 1, 0], derived dims [3, 1, 0]
road 2, Engel flag: v1 = [1, 1, 0], v2 = [2, 1, -1], v3 = [2, 2, 1]
  X in the basis v1, v2, v3: [[0, -1, -1], [0, 0, 0], [0, 0, 0]]
  Y in the basis v1, v2, v3: [[0, 0, 3], [0, 0, -1], [0, 0, 0]]
  Z in the basis v1, v2, v3: [[0, 0, 1], [0, 0, 0], [0, 0, 0]]
  all three strictly upper triangular: yes; products of three that vanish: 27 of 27
road 3, Engel test: ad v nilpotent for 125 of 125 grid elements
[x, y] = y: X = [[2, -2], [1, -1]], Y = [[-2, 4], [-1, 2]]; [X, Y] = Y: yes
road 1: lower central dims [2, 1, 1] (stuck), derived dims [2, 1, 0]; (ad X)^5 Y = Y: yes
road 2, Lie: common eigenvector v1 = [2, 1], v2 = [1, 1]
  X becomes [[1, 0], [0, 0]], Y becomes [[0, 1], [0, 0]]; weight on v1: x -> 1, y -> 0
road 3, Engel test: ad v nilpotent for 5 of 25 grid elements
sl(3): derived dims [8, 8]; b: derived dims [5, 3, 1, 0], lower central dims [5, 3, 3]
[b, b]: dim 3, strictly upper: yes, lower central dims [3, 1, 0]
sl(2) basis e, f, m = [[1, 1], [-1, -1]]: all square to zero: yes
  yet derived dims [3, 3]; (e + f)^2 = [[1, 0], [0, 1]]
  Engel test on sl(2): ad v nilpotent for 17 of 125 grid elements
sl(2) over F2: h mod 2 = [[1, 0], [0, 1]]; lower central dims [3, 1, 0]; common eigenvectors: 0 of 3
  f sends (1, 0), the only eigenvector line of e, to [0, 1]
so(2) over R: J^2 = [[-1, 0], [0, -1]]; eigenvalue equation t^2 + 1 = 0, discriminant -4
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Engel's and Lie's theorems -- the same check as the Python, in Rust.  No crates.  Matrices are
// flat vectors of whole numbers; p = 0 is exact arithmetic over the rationals, p = 2 is mod 2.
// Road 1: bracket chains, by exact rank.  Road 2: a common flag found by search, then the family
// conjugated into triangular form.  Road 3: ad v tested on a grid, and products counted.
type M = Vec<i64>;
fn e_(n: usize, i: usize, j: usize) -> M { (0..n * n).map(|k| (k == (i - 1) * n + j - 1) as i64).collect() }  // E_ij
fn mul(a: &M, b: &M, n: usize) -> M { (0..n * n).map(|k| (0..n).map(|t| a[k / n * n + t] * b[t * n + k % n]).sum()).collect() }
fn red(v: &M, p: i64) -> M { if p > 0 { v.iter().map(|x| x.rem_euclid(p)).collect() } else { v.clone() } }
fn br(a: &M, b: &M, n: usize, p: i64) -> M {         // the bracket ab - ba
    red(&mul(a, b, n).iter().zip(&mul(b, a, n)).map(|(x, y)| x - y).collect(), p)
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn zero(v: &M) -> bool { v.iter().all(|&x| x == 0) }
fn rank(vs: &[M], p: i64) -> usize {                 // exact row reduction, never dividing
    let mut rows: Vec<M> = vs.iter().map(|v| red(v, p)).collect();
    let mut r = 0;
    let cols = if rows.is_empty() { 0 } else { rows[0].len() };
    for c in 0..cols {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(i) => i, None => continue };
        rows.swap(r, piv);
        for i in r + 1..rows.len() {
            let (a, b) = (rows[r][c], rows[i][c]);
            let row = red(&rows[i].iter().zip(&rows[r]).map(|(x, y)| a * x - b * y).collect(), p);
            let g = row.iter().fold(0, |g, &x| gcd(g, x));
            rows[i] = if g != 0 && p == 0 { row.iter().map(|x| x / g).collect() } else { row };
        }
        r += 1;
    }
    r
}
fn basis(vs: &[M], p: i64) -> Vec<M> {               // keep each vector that adds to the span
    let mut out: Vec<M> = Vec::new();
    for v in vs {
        let mut t = out.clone();
        t.push(v.clone());
        if rank(&t, p) > out.len() { out = t }
    }
    out
}
fn series(g: &[M], n: usize, p: i64, lower: bool) -> Vec<usize> {   // lower central or derived
    let (mut dims, mut cur) = (vec![g.len()], g.to_vec());
    loop {
        let left = if lower { g.to_vec() } else { cur.clone() };
        let all: Vec<M> = left.iter().flat_map(|a| cur.iter().map(move |b| br(a, b, n, p))).collect();
        let nxt = basis(&all, p);
        dims.push(nxt.len());
        if nxt.is_empty() || nxt.len() == cur.len() { return dims }
        cur = nxt;
    }
}
fn ad_power(v: &M, w: &M, n: usize, k: usize) -> M { (0..k).fold(w.clone(), |w, _| br(v, &w, n, 0)) }  // (ad v)^k w
fn grid(len: usize, hi_first: bool) -> Vec<M> {      // every vector with entries -2 to 2
    let mut out: Vec<M> = vec![vec![]];
    let vals: Vec<i64> = if hi_first { vec![2, 1, 0, -1, -2] } else { vec![-2, -1, 0, 1, 2] };
    for _ in 0..len {
        out = out.iter().flat_map(|v| vals.iter().map(move |&c| { let mut u = v.clone(); u.push(c); u })).collect();
    }
    out
}
fn engel_count(g: &[M], n: usize) -> usize {         // grid: coefficients -2 to 2 on the basis
    grid(g.len(), false).iter().filter(|cs| {
        let v: M = (0..n * n).map(|i| cs.iter().zip(g).map(|(c, m)| c * m[i]).sum()).collect();
        g.iter().all(|w| zero(&ad_power(&v, w, n, g.len())))
    }).count()
}
fn minor(m: &M, n: usize, r: usize, c: usize) -> M { (0..n * n).filter(|k| k / n != r && k % n != c).map(|k| m[k]).collect() }
fn det(m: &M, n: usize) -> i64 {                     // cofactor expansion
    if n == 1 { return m[0] }
    (0..n).map(|j| if j % 2 == 0 { 1 } else { -1 } * m[j] * det(&minor(m, n, 0, j), n - 1)).sum()
}
fn adj(m: &M, n: usize) -> M {                       // adjugate = inverse times determinant
    if n == 1 { return vec![1] }
    (0..n * n).map(|k| if (k / n + k % n) % 2 == 0 { 1 } else { -1 } * det(&minor(m, n, k % n, k / n), n - 1)).collect()
}
fn apply(m: &M, v: &M, n: usize) -> M { (0..n).map(|i| (0..n).map(|k| m[i * n + k] * v[k]).sum()).collect() }
fn prim(cs: &[M], n: usize) -> i64 {                // gcd of the k by k minors; 1 = extends to det 1 or -1
    let k = cs.len();
    (0..1usize << n).filter(|r| r.count_ones() as usize == k).map(|r| {
        let rs: Vec<usize> = (0..n).filter(|i| r >> i & 1 == 1).collect();
        det(&(0..k * k).map(|t| cs[t % k][rs[t / k]]).collect(), k)
    }).fold(0, |g, d| gcd(g, d))
}
fn flag(fam: &[M], n: usize, strict: bool) -> (Vec<M>, Vec<M>) {   // Engel (strict) or Lie
    let mut prev: Vec<M> = Vec::new();
    for _ in 0..n {
        for v in &grid(n, true) {
            let with = [prev.clone(), vec![v.clone()]].concat();
            let span = if strict { prev.clone() } else { with.clone() };
            if prim(&with, n) == 1
                && fam.iter().all(|x| rank(&[span.clone(), vec![apply(x, v, n)]].concat(), 0) == rank(&span, 0)) {
                prev.push(v.clone());
                break;
            }
        }
    }
    let q: M = (0..n * n).map(|k| prev[k % n][k / n]).collect();   // columns v1, ..., vn
    let s = det(&q, n);                              // s = 1 or -1, so Q^-1 = s adj(Q)
    let ts = fam.iter().map(|x| mul(&mul(&adj(&q, n), x, n), &q, n).iter().map(|y| s * y).collect()).collect();
    (prev, ts)
}
fn rows(m: &M, n: usize) -> String { format!("{:?}", m.chunks(n).collect::<Vec<_>>()) }
fn upper(t: &M, n: usize, d: usize) -> bool { (0..n * n).all(|k| k % n >= k / n + d || t[k] == 0) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn conj(p: &M, m: &M, n: usize) -> M { mul(&mul(p, m, n), &adj(p, n), n) }
fn main() {
    // The Heisenberg algebra n: x = E12, y = E23, z = E13, then disguised by P (det 1).
    let n3 = vec![e_(3, 1, 2), e_(3, 2, 3), e_(3, 1, 3)];
    let p: M = vec![1, 1, 0, 1, 2, 1, 0, 1, 2];
    let (x, y, z) = (conj(&p, &n3[0], 3), conj(&p, &n3[1], 3), conj(&p, &n3[2], 3));
    let fam = vec![x.clone(), y.clone(), z.clone()];
    println!("det P = {}; X = {}, Y = {}, Z = {}", det(&p, 3), rows(&x, 3), rows(&y, 3), rows(&z, 3));
    println!("[X, Y] = Z: {}; [X, Z] = 0: {}; [Y, Z] = 0: {}", yn(br(&x, &y, 3, 0) == z),
             yn(zero(&br(&x, &z, 3, 0))), yn(zero(&br(&y, &z, 3, 0))));
    let (lc_n, dr_n) = (series(&fam, 3, 0, true), series(&fam, 3, 0, false));
    println!("road 1, Heisenberg: lower central dims {:?}, derived dims {:?}", lc_n, dr_n);
    let (fl, ts) = flag(&fam, 3, true);
    println!("road 2, Engel flag: v1 = {:?}, v2 = {:?}, v3 = {:?}", fl[0], fl[1], fl[2]);
    for (name, t) in ["X", "Y", "Z"].iter().zip(&ts) { println!("  {} in the basis v1, v2, v3: {}", name, rows(t, 3)) }
    let strict = ts.iter().all(|t| upper(t, 3, 1));
    let triples = fam.iter().map(|a| fam.iter().map(|b| fam.iter().filter(|c| zero(&mul(&mul(a, b, 3), c, 3))).count()).sum::<usize>()).sum::<usize>();
    let eng_n = engel_count(&n3, 3);
    println!("  all three strictly upper triangular: {}; products of three that vanish: {} of 27", yn(strict), triples);
    println!("road 3, Engel test: ad v nilpotent for {} of 125 grid elements", eng_n);
    // The 2-dimensional algebra [x, y] = y: x = E11, y = E12, disguised by P2 (det 1).
    let p2: M = vec![2, 1, 1, 1];
    let (x2, y2) = (conj(&p2, &e_(2, 1, 1), 2), conj(&p2, &e_(2, 1, 2), 2));
    let fam2 = vec![x2.clone(), y2.clone()];
    println!("[x, y] = y: X = {}, Y = {}; [X, Y] = Y: {}", rows(&x2, 2), rows(&y2, 2), yn(br(&x2, &y2, 2, 0) == y2));
    let (lc_r, dr_r) = (series(&fam2, 2, 0, true), series(&fam2, 2, 0, false));
    println!("road 1: lower central dims {:?} (stuck), derived dims {:?}; (ad X)^5 Y = Y: {}", lc_r, dr_r,
             yn(ad_power(&x2, &y2, 2, 5) == y2));
    let (fl2, t2) = flag(&fam2, 2, false);
    let eng_r = engel_count(&[e_(2, 1, 1), e_(2, 1, 2)], 2);
    println!("road 2, Lie: common eigenvector v1 = {:?}, v2 = {:?}", fl2[0], fl2[1]);
    println!("  X becomes {}, Y becomes {}; weight on v1: x -> {}, y -> {}", rows(&t2[0], 2), rows(&t2[1], 2), t2[0][0], t2[1][0]);
    println!("road 3, Engel test: ad v nilpotent for {} of 25 grid elements", eng_r);
    // House example: sl(3), its upper triangular part b, and the corollary [b, b] nilpotent.
    let mut sl3: Vec<M> = Vec::new();
    for i in 1..4 { for j in 1..4 { if i != j { sl3.push(e_(3, i, j)) } } }
    for k in 1..3 { sl3.push(e_(3, k, k).iter().zip(&e_(3, k + 1, k + 1)).map(|(a, b)| a - b).collect()) }
    let b3: Vec<M> = sl3.iter().filter(|m| upper(m, 3, 0)).cloned().collect();
    let all: Vec<M> = b3.iter().flat_map(|a| b3.iter().map(move |c| br(a, c, 3, 0))).collect();
    let bb = basis(&all, 0);
    let (d_sl3, d_b, l_b, l_bb) = (series(&sl3, 3, 0, false), series(&b3, 3, 0, false), series(&b3, 3, 0, true), series(&bb, 3, 0, true));
    println!("sl(3): derived dims {:?}; b: derived dims {:?}, lower central dims {:?}", d_sl3, d_b, l_b);
    println!("[b, b]: dim {}, strictly upper: {}, lower central dims {:?}", bb.len(), yn(bb.iter().all(|m| upper(m, 3, 1))), l_bb);
    // Traps: a basis of nilpotent matrices; characteristic 2; the real numbers.
    let (e, f, m): (M, M, M) = (e_(2, 1, 2), e_(2, 2, 1), vec![1, 1, -1, -1]);
    let h = br(&e, &f, 2, 0);
    let d_sl2 = series(&[e.clone(), f.clone(), m.clone()], 2, 0, false);
    let sq = zero(&mul(&e, &e, 2)) && zero(&mul(&f, &f, 2)) && zero(&mul(&m, &m, 2));
    println!("sl(2) basis e, f, m = {}: all square to zero: {}", rows(&m, 2), yn(sq));
    println!("  yet derived dims {:?}; (e + f)^2 = {}", d_sl2, rows(&mul(&vec![0, 1, 1, 0], &vec![0, 1, 1, 0], 2), 2));
    println!("  Engel test on sl(2): ad v nilpotent for {} of 125 grid elements", engel_count(&[e.clone(), f.clone(), h.clone()], 2));
    let lc2 = series(&[e.clone(), f.clone(), h.clone()], 2, 2, true);
    let eig: Vec<M> = vec![vec![1, 0], vec![0, 1], vec![1, 1]].into_iter()
        .filter(|v| [&e, &f, &h].iter().all(|mm| rank(&[v.clone(), apply(mm, v, 2)], 2) == 1)).collect();
    println!("sl(2) over F2: h mod 2 = {}; lower central dims {:?}; common eigenvectors: {} of 3", rows(&red(&h, 2), 2), lc2, eig.len());
    println!("  f sends (1, 0), the only eigenvector line of e, to {:?}", apply(&f, &vec![1, 0], 2));
    let j: M = vec![0, -1, 1, 0];
    println!("so(2) over R: J^2 = {}; eigenvalue equation t^2 + 1 = 0, discriminant {}", rows(&mul(&j, &j, 2), 2), 0 - 4 * det(&j, 2));
    assert!(lc_n == vec![3, 1, 0] && dr_n == vec![3, 1, 0] && br(&x, &y, 3, 0) == z);   // road 1: step 2
    assert!(strict && triples == 27 && eng_n == 125 && ts[1] == vec![0, 0, 3, 0, 0, -1, 0, 0, 0]);
    assert!(lc_r == vec![2, 1, 1] && dr_r == vec![2, 1, 0] && eng_r == 5 && ad_power(&x2, &y2, 2, 5) == y2);
    assert!(upper(&t2[0], 2, 0) && upper(&t2[1], 2, 0) && t2[0][0] == 1 && t2[1][0] == 0);
    assert!(d_sl3 == vec![8, 8] && d_b == vec![5, 3, 1, 0] && l_b == vec![5, 3, 3] && l_bb == vec![3, 1, 0]);
    assert!(d_sl2 == vec![3, 3] && zero(&mul(&m, &m, 2)) && lc2 == vec![3, 1, 0] && eig.is_empty() && engel_count(&[e.clone(), f.clone(), h.clone()], 2) == 17);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
det P = 1; X = [[-2, 2, -1], [-2, 2, -1], [0, 0, 0]], Y = [[1, -1, 1], [2, -2, 2], [1, -1, 1]], Z = [[1, -1, 1], [1, -1, 1], [0, 0, 0]]
[X, Y] = Z: yes; [X, Z] = 0: yes; [Y, Z] = 0: yes
road 1, Heisenberg: lower central dims [3, 1, 0], derived dims [3, 1, 0]
road 2, Engel flag: v1 = [1, 1, 0], v2 = [2, 1, -1], v3 = [2, 2, 1]
  X in the basis v1, v2, v3: [[0, -1, -1], [0, 0, 0], [0, 0, 0]]
  Y in the basis v1, v2, v3: [[0, 0, 3], [0, 0, -1], [0, 0, 0]]
  Z in the basis v1, v2, v3: [[0, 0, 1], [0, 0, 0], [0, 0, 0]]
  all three strictly upper triangular: yes; products of three that vanish: 27 of 27
road 3, Engel test: ad v nilpotent for 125 of 125 grid elements
[x, y] = y: X = [[2, -2], [1, -1]], Y = [[-2, 4], [-1, 2]]; [X, Y] = Y: yes
road 1: lower central dims [2, 1, 1] (stuck), derived dims [2, 1, 0]; (ad X)^5 Y = Y: yes
road 2, Lie: common eigenvector v1 = [2, 1], v2 = [1, 1]
  X becomes [[1, 0], [0, 0]], Y becomes [[0, 1], [0, 0]]; weight on v1: x -> 1, y -> 0
road 3, Engel test: ad v nilpotent for 5 of 25 grid elements
sl(3): derived dims [8, 8]; b: derived dims [5, 3, 1, 0], lower central dims [5, 3, 3]
[b, b]: dim 3, strictly upper: yes, lower central dims [3, 1, 0]
sl(2) basis e, f, m = [[1, 1], [-1, -1]]: all square to zero: yes
  yet derived dims [3, 3]; (e + f)^2 = [[1, 0], [0, 1]]
  Engel test on sl(2): ad v nilpotent for 17 of 125 grid elements
sl(2) over F2: h mod 2 = [[1, 0], [0, 1]]; lower central dims [3, 1, 0]; common eigenvectors: 0 of 3
  f sends (1, 0), the only eigenvector line of e, to [0, 1]
so(2) over R: J^2 = [[-1, 0], [0, -1]]; eigenvalue equation t^2 + 1 = 0, discriminant -4
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Engel's and Lie's theorems for matrices of any size, Engel's test for any finite-dimensional Lie algebra, and the card's small examples.

- Take n by n matrices over any field, closed under the commutator, each one nilpotent. Then one basis makes them all strictly upper triangular (Engel's theorem).
- Take a solvable Lie algebra of n by n matrices over an algebraically closed field of characteristic 0. Then one basis makes them all upper triangular (Lie's theorem).
- Take a finite-dimensional Lie algebra over any field. Then it is nilpotent exactly when every $`\mathrm{ad}\,x`$ is nilpotent (Engel's test).
- Take the Heisenberg matrices X, Y, Z and the disguise P. Then P has determinant 1, $`XY - YX = Z`$, and Z commutes with X and Y.
- Take the flag basis (1, 1, 0), (2, 1, −1), (2, 2, 1). Then X, Y and Z become the strictly upper triangular matrices in the worked numbers.
- Take any three of X, Y, Z, repeats allowed. Then their product is zero, for all 27 choices.
- Take X = `[[2, -2], [1, -1]]` and Y = `[[-2, 4], [-1, 2]]`, the algebra $`[x, y] = y`$. Then $`[X, Y] = Y`$, so $`(\mathrm{ad}\,X)^{5}Y = Y`$.
- Take the basis (2, 1), (1, 1). Then X becomes `[[1, 0], [0, 0]]` and Y becomes `[[0, 1], [0, 0]]`.
- Take e, f and m from What breaks. Then each squares to 0, yet $`(e + f)^2 = I`$.
- Take e and f over $`\mathbb{F}_2`$. Then $`[e, f]`$ is the identity, and no nonzero vector is an eigenvector of both.
- Take J = `[[0, -1], [1, 0]]` over the real numbers. Then $`J^2 = -I`$, and J has no real eigenvector.

The chain dimensions, the grid counts, the flag search and the $`\mathfrak{sl}(3)`$ house example are left to the Python and Rust checks.

```lean
-- Engel's and Lie's theorems: a Lie algebra of nilpotent matrices is strictly upper triangular in one basis, a solvable one over an algebraically closed field of characteristic 0 is upper triangular in one basis, and an algebra is nilpotent exactly when every ad x is.
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.LieTheorem
import Mathlib.Algebra.Lie.Solvable
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.ZMod.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Lie.Matrix
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable

-- Square matrices form a Lie algebra under the commutator `[X, Y] = X * Y - Y * X`.
attribute [local instance 100] LieRing.ofAssociativeRing

theorem engelLie_flag {K L : Type*} [Field K] [LieRing L] [LieAlgebra K L] {n : ℕ}
    [LieRingModule L (Fin n → K)] [LieModule K L (Fin n → K)] (p : Prop)
    (hstep : ∀ W : LieSubmodule K L (Fin n → K), W ≠ ⊤ →
      ∃ u ∉ W, ∀ x : L, ∃ a : K, (¬p → a = 0) ∧ ⁅x, u⁆ - a • u ∈ W) :
    ∃ v : Fin n → (Fin n → K), LinearIndependent K v ∧ ∀ (x : L) (j : Fin n),
      ∃ c : Fin n → K, (∀ i, c i ≠ 0 → i < j ∨ (p ∧ i = j)) ∧ ⁅x, v j⁆ = ∑ i, c i • v i := by
  suffices H : ∀ k ≤ n, ∃ v : Fin k → (Fin n → K), LinearIndependent K v ∧
      ∀ (x : L) (j : Fin k), ∃ c : Fin k → K, (∀ i, c i ≠ 0 → i < j ∨ (p ∧ i = j)) ∧
        ⁅x, v j⁆ = ∑ i, c i • v i from H n le_rfl
  intro k
  induction k with
  | zero => intro _; exact ⟨Fin.elim0, linearIndependent_empty_type, fun _ j => j.elim0⟩
  | succ k ih =>
    intro hk
    obtain ⟨v, hv, hc⟩ := ih (by omega)
    have hinv : ∀ (x : L), ∀ w ∈ Submodule.span K (Set.range v),
        ⁅x, w⁆ ∈ Submodule.span K (Set.range v) := by
      intro x w hw
      induction hw using Submodule.span_induction with
      | mem w hw =>
        obtain ⟨j, rfl⟩ := hw
        obtain ⟨c, -, hcj⟩ := hc x j
        rw [hcj]
        exact Submodule.sum_mem _ fun i _ =>
          Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
      | zero => simp
      | add a b _ _ ha hb => rw [lie_add]; exact Submodule.add_mem _ ha hb
      | smul a w _ hw => rw [lie_smul]; exact Submodule.smul_mem _ _ hw
    let W : LieSubmodule K L (Fin n → K) :=
      { Submodule.span K (Set.range v) with lie_mem := fun {x w} hw => hinv x w hw }
    have hWtop : W ≠ ⊤ := by
      intro hW
      have h1 : Submodule.span K (Set.range v) = ⊤ := by
        have := congrArg LieSubmodule.toSubmodule hW
        simpa [W] using this
      have h2 := finrank_span_eq_card hv
      rw [h1, finrank_top, Module.finrank_fin_fun, Fintype.card_fin] at h2
      omega
    obtain ⟨u, hu, hux⟩ := hstep W hWtop
    have huW : u ∉ Submodule.span K (Set.range v) := hu
    choose a ha hmem using hux
    refine ⟨Fin.snoc v u, hv.finSnoc huW, fun x j => ?_⟩
    induction j using Fin.lastCases with
    | last =>
      have hm : ⁅x, u⁆ - a x • u ∈ Submodule.span K (Set.range v) := hmem x
      obtain ⟨b, hb⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp hm
      refine ⟨Fin.snoc b (a x), fun i hi => ?_, ?_⟩
      · induction i using Fin.lastCases with
        | last =>
          right
          refine ⟨?_, rfl⟩
          by_contra hp
          exact hi (by simp [ha x hp])
        | cast i => left; exact Fin.castSucc_lt_last i
      · rw [Fin.sum_univ_castSucc]
        simp only [Fin.snoc_last, Fin.snoc_castSucc]
        rw [hb, sub_add_cancel]
    | cast j =>
      obtain ⟨c, hc1, hc2⟩ := hc x j
      refine ⟨Fin.snoc c 0, fun i hi => ?_, ?_⟩
      · induction i using Fin.lastCases with
        | last => simp at hi
        | cast i =>
          simp only [Fin.snoc_castSucc] at hi
          rcases hc1 i hi with h | ⟨hp, rfl⟩
          · left; exact Fin.castSucc_lt_castSucc_iff.mpr h
          · right; exact ⟨hp, rfl⟩
      · rw [Fin.sum_univ_castSucc]
        simp only [Fin.snoc_last, Fin.snoc_castSucc, zero_smul, add_zero]
        exact hc2

#print axioms engelLie_flag

theorem engelLie_matrix {K : Type*} [Field K] {n : ℕ} (v : Fin n → (Fin n → K))
    (hv : LinearIndependent K v) (X : Matrix (Fin n) (Fin n) K) (R : Fin n → Fin n → Prop)
    (hX : ∀ j, ∃ c : Fin n → K, (∀ i, c i ≠ 0 → R i j) ∧ X.mulVec (v j) = ∑ i, c i • v i) :
    IsUnit (Matrix.of fun i j => v j i).det ∧
      ∀ i j, ¬ R i j → ((Matrix.of fun i j => v j i)⁻¹ * X * (Matrix.of fun i j => v j i)) i j = 0 := by
  set Q : Matrix (Fin n) (Fin n) K := Matrix.of fun i j => v j i with hQdef
  have hQ : IsUnit Q := Matrix.linearIndependent_col_iff_isUnit.mp (show LinearIndependent K Q.col from hv)
  have hQd : IsUnit Q.det := (Matrix.isUnit_iff_isUnit_det Q).mp hQ
  refine ⟨hQd, ?_⟩
  choose c hc1 hc2 using hX
  set C : Matrix (Fin n) (Fin n) K := Matrix.of fun i j => c j i
  have hXQ : X * Q = Q * C := by
    ext r j
    have := congrFun (hc2 j) r
    simp only [Matrix.mulVec, dotProduct, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simp only [Matrix.mul_apply, Q, C, Matrix.of_apply, this]
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  have hC : Q⁻¹ * X * Q = C := by
    rw [Matrix.mul_assoc, hXQ, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hQd, Matrix.one_mul]
  intro i j hij
  rw [hC]
  by_contra h
  exact hij (hc1 j i h)

#print axioms engelLie_matrix

theorem engelLie_engel_step {K L V : Type*} [Field K] [LieRing L] [LieAlgebra K L]
    [AddCommGroup V] [Module K V] [FiniteDimensional K V] [LieRingModule L V] [LieModule K L V]
    (h : ∀ x : L, IsNilpotent (LieModule.toEnd K L V x))
    (W : LieSubmodule K L V) (hW : W ≠ ⊤) : ∃ u ∉ W, ∀ x : L, ⁅x, u⁆ ∈ W := by
  have hV : LieModule.IsNilpotent L V := (LieModule.isNilpotent_iff_forall' (R := K)).mpr h
  have hQ : LieModule.IsNilpotent L (V ⧸ W) := by
    rw [LieModule.isNilpotent_quotient_iff K L V W]
    obtain ⟨k, hk⟩ := (LieModule.isNilpotent_iff K L V).mp hV
    exact ⟨k, hk ▸ bot_le⟩
  have : Nontrivial (V ⧸ W) := by
    obtain ⟨v, hv⟩ : ∃ v, v ∉ W := by
      by_contra hc
      push Not at hc
      exact hW (eq_top_iff.mpr fun v _ => hc v)
    exact ⟨⟨LieSubmodule.Quotient.mk' W v, 0, by rwa [Ne, LieSubmodule.Quotient.mk_eq_zero]⟩⟩
  have := LieModule.nontrivial_max_triv_of_isNilpotent K L (V ⧸ W)
  obtain ⟨⟨q, hq⟩, hq0⟩ := exists_ne (0 : LieModule.maxTrivSubmodule K L (V ⧸ W))
  obtain ⟨u, rfl⟩ := LieSubmodule.Quotient.surjective_mk' W q
  refine ⟨u, ?_, fun x => ?_⟩
  · intro hu
    apply hq0
    ext
    simpa [LieSubmodule.Quotient.mk_eq_zero] using hu
  · have := (LieModule.mem_maxTrivSubmodule K L _ _).mp hq x
    rw [← LieModuleHom.map_lie, LieSubmodule.Quotient.mk_eq_zero] at this
    exact this

#print axioms engelLie_engel_step

theorem engelLie_lie_step {K L V : Type*} [Field K] [IsAlgClosed K] [CharZero K]
    [LieRing L] [LieAlgebra K L] [LieAlgebra.IsSolvable L]
    [AddCommGroup V] [Module K V] [FiniteDimensional K V] [LieRingModule L V] [LieModule K L V]
    (W : LieSubmodule K L V) (hW : W ≠ ⊤) : ∃ u ∉ W, ∀ x : L, ∃ a : K, ⁅x, u⁆ - a • u ∈ W := by
  have : Nontrivial (V ⧸ W) := by
    obtain ⟨v, hv⟩ : ∃ v, v ∉ W := by
      by_contra hc
      push Not at hc
      exact hW (eq_top_iff.mpr fun v _ => hc v)
    exact ⟨⟨LieSubmodule.Quotient.mk' W v, 0, by rwa [Ne, LieSubmodule.Quotient.mk_eq_zero]⟩⟩
  have : LieModule.IsTriangularizable K L (V ⧸ W) :=
    ⟨fun x => Module.End.iSup_maxGenEigenspace_eq_top _⟩
  obtain ⟨χ, hχ⟩ := LieModule.exists_nontrivial_weightSpace_of_isSolvable K L (V ⧸ W)
  obtain ⟨⟨q, hq⟩, hq0⟩ := exists_ne (0 : LieModule.weightSpace (V ⧸ W) χ)
  obtain ⟨u, rfl⟩ := LieSubmodule.Quotient.surjective_mk' W q
  refine ⟨u, ?_, fun x => ⟨χ x, ?_⟩⟩
  · intro hu
    apply hq0
    ext
    simpa [LieSubmodule.Quotient.mk_eq_zero] using hu
  · have := (LieModule.mem_weightSpace _ _).mp hq x
    rw [← LieModuleHom.map_lie, ← map_smul, ← sub_eq_zero, ← map_sub,
      LieSubmodule.Quotient.mk_eq_zero] at this
    exact this

#print axioms engelLie_lie_step

/-- **Engel's theorem, matrix form.** Over any field, if a family of `n` by `n` matrices is closed
under the commutator `XY - YX` (a Lie subalgebra `g` of all matrices) and every member is a
nilpotent matrix, then one change of basis `Q` makes every member strictly upper triangular at
once: `Q⁻¹ X Q` is zero on and below the diagonal for every `X` in `g`. -/
theorem engel_nilpotent_matrices_strictly_upper_triangular
    {K : Type*} [Field K] {n : ℕ} (g : LieSubalgebra K (Matrix (Fin n) (Fin n) K))
    (hg : ∀ X ∈ g, IsNilpotent X) :
    ∃ Q : Matrix (Fin n) (Fin n) K, IsUnit Q.det ∧
      ∀ X ∈ g, ∀ i j : Fin n, j ≤ i → (Q⁻¹ * X * Q) i j = 0 := by
  let f : g →ₗ⁅K⁆ Module.End K (Fin n → K) :=
    (lieEquivMatrix' (R := K) (n := Fin n)).symm.toLieHom.comp g.incl
  let := LieRingModule.compLieHom (Fin n → K) f
  have := LieModule.compLieHom (R := K) (Fin n → K) f
  have hbr : ∀ (x : g) (w : Fin n → K), ⁅x, w⁆ = (x : Matrix (Fin n) (Fin n) K).mulVec w :=
    fun x w => rfl
  have hnil : ∀ x : g, IsNilpotent (LieModule.toEnd K g (Fin n → K) x) := by
    intro x
    have h1 := (hg x x.2).map (Matrix.toLinAlgEquiv' (R := K) (n := Fin n))
    convert h1 using 1
    exact LinearMap.ext fun w => hbr x w
  obtain ⟨v, hv, hc⟩ := engelLie_flag (K := K) (L := g) (n := n) False (fun W hW => by
    obtain ⟨u, hu, hux⟩ := engelLie_engel_step hnil W hW
    exact ⟨u, hu, fun x => ⟨0, fun _ => rfl, by simpa using hux x⟩⟩)
  refine ⟨_, (engelLie_matrix v hv 0 (fun i j => i < j ∨ (False ∧ i = j))
    (fun j => ⟨0, by simp, by simp⟩)).1, fun X hX i j hji => ?_⟩
  refine (engelLie_matrix v hv X (fun i j => i < j ∨ (False ∧ i = j)) (fun j => ?_)).2 i j ?_
  · obtain ⟨c, hc1, hc2⟩ := hc ⟨X, hX⟩ j
    exact ⟨c, hc1, by rw [← hc2]; rfl⟩
  · rintro (h | ⟨h, -⟩)
    · exact absurd h (not_lt.mpr hji)
    · exact h

/-- **Lie's theorem, matrix form.** Over an algebraically closed field of characteristic 0 (such as
the complex numbers), if a family of `n` by `n` matrices closed under the commutator is solvable
(its derived series `g, [g, g], [[g, g], [g, g]], ...` reaches 0), then one change of basis `Q`
makes every member upper triangular at once: `Q⁻¹ X Q` is zero below the diagonal for every `X`
in `g`. -/
theorem lie_solvable_matrices_upper_triangular
    {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {n : ℕ}
    (g : LieSubalgebra k (Matrix (Fin n) (Fin n) k))
    (hg : ∃ s, LieAlgebra.derivedSeries k g s = ⊥) :
    ∃ Q : Matrix (Fin n) (Fin n) k, IsUnit Q.det ∧
      ∀ X ∈ g, ∀ i j : Fin n, j < i → (Q⁻¹ * X * Q) i j = 0 := by
  have : LieAlgebra.IsSolvable g := (LieAlgebra.isSolvable_iff k g).mpr hg
  let f : g →ₗ⁅k⁆ Module.End k (Fin n → k) :=
    (lieEquivMatrix' (R := k) (n := Fin n)).symm.toLieHom.comp g.incl
  let := LieRingModule.compLieHom (Fin n → k) f
  have := LieModule.compLieHom (R := k) (Fin n → k) f
  obtain ⟨v, hv, hc⟩ := engelLie_flag (K := k) (L := g) (n := n) True (fun W hW => by
    obtain ⟨u, hu, hux⟩ := engelLie_lie_step (K := k) (L := g) (V := Fin n → k) W hW
    exact ⟨u, hu, fun x => by
      obtain ⟨a, ha⟩ := hux x
      exact ⟨a, fun h => (h trivial).elim, ha⟩⟩)
  refine ⟨_, (engelLie_matrix v hv 0 (fun i j => i < j ∨ (True ∧ i = j))
    (fun j => ⟨0, by simp, by simp⟩)).1, fun X hX i j hji => ?_⟩
  refine (engelLie_matrix v hv X (fun i j => i < j ∨ (True ∧ i = j)) (fun j => ?_)).2 i j ?_
  · obtain ⟨c, hc1, hc2⟩ := hc ⟨X, hX⟩ j
    exact ⟨c, hc1, by rw [← hc2]; rfl⟩
  · rintro (h | ⟨-, h⟩)
    · exact absurd h (lt_asymm hji)
    · exact absurd h hji.ne'

/-- **Engel's test.** Over any field, a finite-dimensional Lie algebra `g` is nilpotent (its lower
central series `g, [g, g], [g, [g, g]], ...` reaches 0) exactly when bracketing by any one member,
`ad x : y ↦ [x, y]`, is a nilpotent map for every `x` in `g`. -/
theorem nilpotent_iff_every_ad_nilpotent
    {K : Type*} [Field K] {g : Type*} [LieRing g] [LieAlgebra K g] [FiniteDimensional K g] :
    (∀ x : g, IsNilpotent (LieAlgebra.ad K g x)) ↔
      ∃ s, LieModule.lowerCentralSeries K g g s = ⊥ :=
  (LieAlgebra.isNilpotent_iff_forall (R := K)).symm.trans (LieModule.isNilpotent_iff K g g)

-- The Heisenberg family X, Y, Z: the disguise P has determinant 1 and X P = P E₁₂, Y P = P E₂₃,
-- Z P = P E₁₃.
example : (!![1, 1, 0; 1, 2, 1; 0, 1, 2] : Matrix (Fin 3) (Fin 3) ℤ).det = 1 := by
  simp [Matrix.det_fin_three]
example :
    let P : Matrix (Fin 3) (Fin 3) ℤ := !![1, 1, 0; 1, 2, 1; 0, 1, 2]
    !![-2, 2, -1; -2, 2, -1; 0, 0, 0] * P = P * !![0, 1, 0; 0, 0, 0; 0, 0, 0] ∧
    !![1, -1, 1; 2, -2, 2; 1, -1, 1] * P = P * !![0, 0, 0; 0, 0, 1; 0, 0, 0] ∧
    !![1, -1, 1; 1, -1, 1; 0, 0, 0] * P = P * !![0, 0, 1; 0, 0, 0; 0, 0, 0] := by
  intro P
  simp only [P, Matrix.mul_fin_three]
  norm_num
-- [X, Y] = Z, [X, Z] = 0 and [Y, Z] = 0.
example :
    let X : Matrix (Fin 3) (Fin 3) ℤ := !![-2, 2, -1; -2, 2, -1; 0, 0, 0]
    let Y : Matrix (Fin 3) (Fin 3) ℤ := !![1, -1, 1; 2, -2, 2; 1, -1, 1]
    let Z : Matrix (Fin 3) (Fin 3) ℤ := !![1, -1, 1; 1, -1, 1; 0, 0, 0]
    X * Y - Y * X = Z ∧ X * Z - Z * X = 0 ∧ Y * Z - Z * Y = 0 := by
  intro X Y Z
  simp only [X, Y, Z, Matrix.mul_fin_three]
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> norm_num
-- The flag basis (1, 1, 0), (2, 1, -1), (2, 2, 1), as the columns of Q (determinant -1), makes
-- X, Y, Z strictly upper triangular: X Q = Q T for the triangles on the card.
example :
    let Q : Matrix (Fin 3) (Fin 3) ℤ := !![1, 2, 2; 1, 1, 2; 0, -1, 1]
    Q.det = -1 ∧
    !![-2, 2, -1; -2, 2, -1; 0, 0, 0] * Q = Q * !![0, -1, -1; 0, 0, 0; 0, 0, 0] ∧
    !![1, -1, 1; 2, -2, 2; 1, -1, 1] * Q = Q * !![0, 0, 3; 0, 0, -1; 0, 0, 0] ∧
    !![1, -1, 1; 1, -1, 1; 0, 0, 0] * Q = Q * !![0, 0, 1; 0, 0, 0; 0, 0, 0] := by
  intro Q
  simp only [Q, Matrix.mul_fin_three, Matrix.det_fin_three]
  norm_num
-- All 27 products of three of X, Y, Z are zero.
example :
    let L : List (Matrix (Fin 3) (Fin 3) ℤ) :=
      [!![-2, 2, -1; -2, 2, -1; 0, 0, 0], !![1, -1, 1; 2, -2, 2; 1, -1, 1],
        !![1, -1, 1; 1, -1, 1; 0, 0, 0]]
    ∀ A ∈ L, ∀ B ∈ L, ∀ C ∈ L, A * B * C = 0 := by
  intro L
  simp only [L, List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff, forall_const,
    and_true, Matrix.mul_fin_three]
  norm_num
  ext i j
  fin_cases i <;> fin_cases j <;> rfl
-- The algebra [x, y] = y as X = !![2, -2; 1, -1], Y = !![-2, 4; -1, 2]: [X, Y] = Y, and
-- (ad X)^5 Y = Y, so the chain never dies.
example :
    let X : Matrix (Fin 2) (Fin 2) ℤ := !![2, -2; 1, -1]
    let Y : Matrix (Fin 2) (Fin 2) ℤ := !![-2, 4; -1, 2]
    X * Y - Y * X = Y ∧ (fun W => X * W - W * X)^[5] Y = Y := by
  intro X Y
  have h : X * Y - Y * X = Y := by
    simp only [X, Y, Matrix.mul_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> norm_num
  exact ⟨h, Function.iterate_fixed h 5⟩
-- Lie's common eigenvector (2, 1) and the basis (2, 1), (1, 1): X becomes !![1, 0; 0, 0] and Y
-- becomes !![0, 1; 0, 0], so the weight is 1 on x and 0 on y.
example :
    let P : Matrix (Fin 2) (Fin 2) ℤ := !![2, 1; 1, 1]
    !![2, -2; 1, -1] * P = P * !![1, 0; 0, 0] ∧ !![-2, 4; -1, 2] * P = P * !![0, 1; 0, 0] := by
  intro P
  simp only [P, Matrix.mul_fin_two]
  norm_num
-- What breaks, a basis of nilpotent matrices: e, f, m all square to 0, yet (e + f)^2 = I.
example :
    let e : Matrix (Fin 2) (Fin 2) ℤ := !![0, 1; 0, 0]
    let f : Matrix (Fin 2) (Fin 2) ℤ := !![0, 0; 1, 0]
    let m : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; -1, -1]
    e * e = 0 ∧ f * f = 0 ∧ m * m = 0 ∧ (e + f) * (e + f) = 1 := by
  intro e f m
  simp only [e, f, m]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
-- What breaks, characteristic 2: over F2, h = [e, f] is the identity, and no nonzero vector is
-- an eigenvector of both e and f.
example :
    let e : Matrix (Fin 2) (Fin 2) (ZMod 2) := !![0, 1; 0, 0]
    let f : Matrix (Fin 2) (Fin 2) (ZMod 2) := !![0, 0; 1, 0]
    e * f - f * e = 1 ∧
      ¬ ∃ v : Fin 2 → ZMod 2, v ≠ 0 ∧ (∃ a : ZMod 2, e.mulVec v = a • v) ∧
        ∃ b : ZMod 2, f.mulVec v = b • v := by
  decide
-- What breaks, the real numbers: J = !![0, -1; 1, 0] has J^2 = -I and no real eigenvector.
example :
    let J : Matrix (Fin 2) (Fin 2) ℝ := !![0, -1; 1, 0]
    J * J = -1 ∧ ¬ ∃ (t : ℝ) (v : Fin 2 → ℝ), v ≠ 0 ∧ J.mulVec v = t • v := by
  intro J
  refine ⟨?_, ?_⟩
  · simp only [J]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · rintro ⟨t, v, hv, h⟩
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp [J, Matrix.mulVec, dotProduct, Fin.sum_univ_two] at h0 h1
    apply hv
    have hv1 : v 1 = 0 := by
      have h2 : v 1 * (1 + t ^ 2) = 0 := by rw [h1] at h0; linear_combination -h0
      rcases mul_eq_zero.mp h2 with h3 | h3
      · exact h3
      · nlinarith [sq_nonneg t]
    have hv0 : v 0 = 0 := by rw [hv1] at h1; linarith
    ext i; fin_cases i <;> simp [hv0, hv1]

#print axioms engel_nilpotent_matrices_strictly_upper_triangular
#print axioms lie_solvable_matrices_upper_triangular
#print axioms nilpotent_iff_every_ad_nilpotent
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'engelLie_flag' depends on axioms: [propext, Classical.choice, Quot.sound]
'engelLie_matrix' depends on axioms: [propext, Classical.choice, Quot.sound]
'engelLie_engel_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'engelLie_lie_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'engel_nilpotent_matrices_strictly_upper_triangular' depends on axioms: [propext, Classical.choice, Quot.sound]
'lie_solvable_matrices_upper_triangular' depends on axioms: [propext, Classical.choice, Quot.sound]
'nilpotent_iff_every_ad_nilpotent' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does a different disguise change the chain dimensions? Set `P = [2, 1, 0, 1, 1, 0, 0, 0, 1]`. X, Y and Z change, and so does the flag: (2, 1, 0), (1, 1, 0), (2, 2, 1). The dimensions stay 3, 1, 0, because they belong to the algebra.
> - Guess first: is $`\mathfrak{sl}(2)`$ still nilpotent mod 3? Change `series([e, f, h], 2, 2)` to `series([e, f, h], 2, 3)`. The lower central dimensions become 3, 3: mod 3, $`[h, e] = 2e`$ is no longer 0, so the chain never shrinks.
> - Guess first: what does Lie's search find for $`[x, y] = y`$ with no disguise? Set `P2 = [1, 1, 0, 1]`. The common eigenvector is (1, 0), the first standard axis, and X starts out as `[[1, -1], [0, 0]]`, already upper triangular.
> - Guess first: how many of the 125 grid points of $`\mathfrak{sl}(2)`$ are nilpotent? 17. They are the matrices `[[a, b], [c, -a]]` with $`a^2 + bc = 0`$, a cone in a 3-dimensional space.

---

## The usual mistake

> [!warning]
> **Checking a basis instead of every element.** Engel's test asks that $`\mathrm{ad}\,x`$ be nilpotent for every $`x`$. The basis e, f, m of $`\mathfrak{sl}(2)`$ has three nilpotent matrices, but e + f squares to the identity. $`\mathfrak{sl}(2)`$ has derived dimensions 3, 3: it is not even solvable. Nilpotent matrices are not closed under addition, so a basis says nothing.
>
> - **Confusing the two chains.** $`[x, y] = y`$ is solvable (2, 1, 0) but not nilpotent (2, 1, 1): $`(\mathrm{ad}\,X)^{5}Y`$ is still Y.
> - **Lie's theorem over $`\mathbb{F}_2`$.** $`\mathfrak{sl}(2)`$ there is nilpotent (3, 1, 0), yet 0 of 3 vectors is a common eigenvector.
> - **Lie's theorem over the real numbers.** J spans a solvable algebra, but $`t^2 + 1`$ has discriminant −4: no real eigenvector.
> - **Expecting unique entries.** Another disguise gives another flag and other entries above the diagonal. Only the diagonal weights, up to order, and the chain dimensions stay fixed.

---

## Where you meet it in real life

- **Quantum mechanics.** Position $`q`$, momentum $`p`$ and the constant $`i\hbar`$ satisfy $`[q, p] = i\hbar`$: a Heisenberg algebra, nilpotent of step 2. That is why products of exponentials of $`q`$ and $`p`$ need only one bracket correction ([Baker-Campbell-Hausdorff](../06-Lie%20Groups/03-baker-campbell-hausdorff-in-outline.md)): the higher brackets are all 0.
- **Time-frequency analysis.** Shifting a signal in time and shifting it in frequency commute only up to a phase factor. Together with those phases, the shifts form a Heisenberg group, the setting of Gabor analysis of sound and radio signals.
- **Switched control systems.** A system that switches between several stable linear modes can still blow up. If the mode matrices generate a solvable Lie algebra, Lie's theorem makes them all upper triangular in one basis. Then the system is stable under every switching pattern.
- **Robot motion planning.** A wheeled robot that can drive and turn but not slide gets sideways motion from a bracket, as in parallel parking ([Lie bracket](../03-Manifolds/08-lie-brackets-and-frobenius-theorem.md)). Its simplest local model has two motion fields whose brackets span the Heisenberg algebra. Because that algebra is nilpotent, the model's motions can be computed exactly, which makes it a standard first step in steering such robots.

> **Say it back**
> Bracket a Lie algebra with itself again and again. If that chain reaches 0, the algebra is nilpotent; if only the chain of brackets-of-brackets does, it is solvable. Engel's theorem, over any field: nilpotent matrices closed under the bracket share a killed vector, so one basis makes them all strictly upper triangular. Lie's theorem, over the complex numbers: a solvable family shares an eigenvector, so one basis makes it upper triangular. The Heisenberg family has chains 3, 1, 0 and is strictly upper triangular in the basis (1, 1, 0), (2, 1, −1), (2, 2, 1).

---

## What this builds on

- [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md): ideals, the derived series and solvable algebras, and Cartan's criterion, whose proof rests on the two theorems proved here.
- [Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md): the bracket $`XY - YX`$ and the exponential map that turns the Heisenberg algebra into the Heisenberg group.
- [Schur's triangle](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/07-schur-triangularisation.md): one matrix made upper triangular by one eigenvector at a time; this card does the same for a whole family at once.

## Where this goes next

- [Weyl's character formula, proved](02-weyl-character-formula-proved.md): the next card on this shelf. It proves the character formula for highest weights by integrating over a compact group; a highest weight vector is a common eigenvector of the upper triangular $`\mathfrak b`$, which Lie's theorem supplies.
- [Lie algebra cohomology](04-lie-algebra-cohomology-and-whitehead-lemmas.md): the Levi decomposition, which splits any finite-dimensional complex Lie algebra into a solvable part and a semisimple part.
- [Growth of groups](../11-Geometric%20Group%20Theory/07-growth-of-groups.md): nilpotent groups, such as the Heisenberg group, grow polynomially, and Gromov's theorem says polynomial growth means virtually nilpotent.
- [The Heisenberg group and Stone-von Neumann](../10-Lie%20and%20Topological%20Groups%20in%20Depth/11-heisenberg-group-and-stone-von-neumann.md): the group of this card's algebra, and its one irreducible unitary representation for each nonzero value of Planck's constant.

Every finite-dimensional complex Lie algebra is a solvable part plus a semisimple part, so what does the semisimple part's representation theory look like in full?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Humphreys, James E. *Introduction to Lie Algebras and Representation Theory*. Graduate Texts in Mathematics 9, Springer, 1972. [doi:10.1007/978-1-4612-6398-2](https://doi.org/10.1007/978-1-4612-6398-2). Nilpotent and solvable algebras, Engel's theorem and Lie's theorem with the proofs followed here, in sections 3 and 4.
- Fulton, William, and Joe Harris. *Representation Theory: A First Course*. Graduate Texts in Mathematics 129, Springer, 1991. [doi:10.1007/978-1-4612-0979-9](https://doi.org/10.1007/978-1-4612-0979-9). Lecture 9, sections 9.1 and 9.2: solvable and nilpotent algebras, Engel's theorem and Lie's theorem.
- Erdmann, Karin, and Mark J. Wildon. *Introduction to Lie Algebras*. Springer Undergraduate Mathematics Series, Springer, 2006. [doi:10.1007/1-84628-490-2](https://doi.org/10.1007/1-84628-490-2). The invariance lemma behind Lie's theorem, and both theorems, at an introductory level.
- Liberzon, Daniel, João P. Hespanha, and A. Stephen Morse. "Stability of switched systems: a Lie-algebraic condition." *Systems & Control Letters* 37, no. 3 (1999): 117–122. [doi:10.1016/S0167-6911(99)00012-2](https://doi.org/10.1016/S0167-6911(99)00012-2). Stability under arbitrary switching when the modes generate a solvable Lie algebra, by Lie's theorem.
