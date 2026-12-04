# Semisimple rings and Artin-Wedderburn: a ring over which every module splits into simple pieces is a finite product of matrix rings over division rings

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Semisimple rings and Artin-Wedderburn

---

## General Overview

A triangle has six symmetries: three turns (by 0, 1 and 2 thirds) and three flips. Order matters: a turn then a flip differs from that flip then that turn.

Now allow sums of symmetries with complex coefficients, such as $`\tfrac{2}{3}`$ × (no move) $`- \tfrac{1}{3}`$ × (first turn) $`- \tfrac{1}{3}`$ × (second turn). They add, and they multiply by the triangle's own rule. This 6-dimensional ring is the **group algebra** $`\mathbb{C}[S_3]`$, where $`S_3`$ names the six symmetries.

The ring looks tangled. It is not. The **Artin-Wedderburn theorem** says it is the same ring as three simple rings side by side: a copy of $`\mathbb{C}`$, another copy of $`\mathbb{C}`$, and the 2 by 2 complex matrices. The dimensions match: 6 = 1 + 1 + 4. Each block is one irreducible representation of the triangle (a piece that cannot split further): trivial, sign, and the 2-dimensional one from [Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md).

Why it matters: a module over $`\mathbb{C}[S_3]`$ is a representation of the triangle. Once the ring is split, every module splits with it, and work in the group algebra becomes work with small matrices.

Over other number systems the blocks change. Over the real numbers, the 8-member quaternion group $`Q_8`$ gives four copies of $`\mathbb{R}`$ and one copy of the **quaternions** $`\mathbb{H}`$. That is a ring where every nonzero element has an inverse, yet $`ij = -ji`$. And some rings do not split at all: the 2 by 2 upper triangular rational matrices keep a line with no partner line.

**A ring over which every module is a sum of simple modules is, in exactly one way, a finite product of matrix rings over division rings; for a finite group over the complex numbers, the matrix sizes are the degrees of the irreducible characters.**

**What kind of fact this is:** a theorem, proved on this card in Why it works, using Schur's lemma and the Jordan-Holder theorem from earlier cards; "semisimple" is a definition, and each group-algebra split is a finite computation checked in the code.

### The picture: one ring, three blocks

```mermaid
flowchart LR
    A["C[S3]<br/>6 dimensions<br/>sums of the triangle's symmetries"] -->|"trivial, degree 1"| B["C<br/>1 dimension"]
    A -->|"sign, degree 1"| C["C<br/>1 dimension"]
    A -->|"2-dimensional, degree 2"| D["M_2(C)<br/>2 by 2 matrices, 4 dimensions"]
```

Each block is a ring on its own, and blocks multiply independently, coordinate by coordinate.

```
dimension of each block

C[S3]   C       #            1
        C       #            1
        M_2(C)  ####         4     total 6
R[Q8]   R x4    ####         4
        H       ####         4     total 8
```

---

## The formula

Notation first, in words. Rings have a 1, and $`ab`$ may differ from $`ba`$.

- A **module** $`M`$ over a ring $`R`$ is a set that adds, with ring members multiplying from the left ([Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md)). A **submodule** $`N`$ is a part closed under both.
- A module is **simple** when it is nonzero and its only submodules are 0 and itself. The letter $`S`$ marks a simple module.
- $`\oplus`$ is the **direct sum**: pieces that share only 0 and together give everything. $`S^n`$ means n copies of S side by side.
- A module is **semisimple** when it is a direct sum of simple modules. A ring is **semisimple** when it is semisimple as a module over itself; Step 2 shows that then every module over it is semisimple.
- A **division ring** $`D`$ is a ring in which every nonzero element has a two-sided inverse ([Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md)). $`M_n(D)`$ is the ring of n by n matrices with entries in $`D`$.

```math
R \;\cong\; M_{n_1}(D_1) \times M_{n_2}(D_2) \times \cdots \times M_{n_s}(D_s)
```

**Read it aloud:** a semisimple ring is the same ring as a list of s matrix rings, the i-th of size $`n_i`$ with entries from a division ring $`D_i`$, multiplied block by block; the sizes and division rings are fixed by R, up to order and renaming.

The sign $`\cong`$ means "is isomorphic to": a one-to-one match that respects adding and multiplying. When R is an algebra over a field F, counting dimensions over F gives

```math
\dim_F R = n_1^2 \dim_F D_1 + \cdots + n_s^2 \dim_F D_s
```

For a finite group $`G`$ over the complex numbers every $`D_i`$ is $`\mathbb{C}`$, and the sizes are the character degrees $`d_i`$:

```math
\mathbb{C}[G] \;\cong\; M_{d_1}(\mathbb{C}) \times \cdots \times M_{d_s}(\mathbb{C}), \qquad \lvert G\rvert = d_1^2 + \cdots + d_s^2
```

**Read it aloud:** the complex group algebra is one full matrix ring per irreducible representation, of that representation's size, so the group's size is the sum of the squared degrees.

For the triangle, 6 = 1 + 1 + 4. For $`\mathbb{R}[Q_8]`$ over the reals, 8 = 4 × 1 + 1 × 4: four blocks $`\mathbb{R}`$ and one block $`\mathbb{H}`$ of dimension 4.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`r`$, $`\cong`$ | a ring; one of its members; "is isomorphic to" | $`\mathbb{C}[S_3]`$; $`\tfrac{1}{3}(2 - t - t^2)`$ | — |
| $`M`$, $`N`$, $`N'`$, $`S`$, $`S^n`$, $`m`$ | a module; a submodule; its complement; a simple module; n copies of it; the number of simple pieces of R; in the fold, v is a member and $`K`$, $`L`$, $`P`$ and $`S_\alpha`$ (indexed by $`\alpha`$, $`\beta`$ in a family A′) are helper submodules | columns $`\mathbb{Q}^2`$; the line of (1, 0) | — |
| $`D`$, $`D_i`$, $`D^{\mathrm{op}}`$ | division rings; $`D`$ with the order of products reversed | $`\mathbb{C}`$, $`\mathbb{H}`$ | a bigger $`D`$ takes more dimensions per block |
| $`M_n(D)`$, $`n_i`$, $`s`$ | n by n matrices over D; the i-th block size; number of blocks | $`M_2(\mathbb{C})`$; 1, 1, 2; s = 3 | a bigger $`n_i`$ takes $`n_i^2`$ dimensions |
| $`\mathrm{End}_R(M)`$, $`R^{\mathrm{op}}`$, $`f`$, $`a`$, $`b`$ | maps of M to itself that respect R; R with products reversed; one such map; members it multiplies by | $`\mathrm{End}_R(R) \cong R^{\mathrm{op}}`$ | — |
| $`F`$, $`\dim_F`$ | the field of coefficients; dimension over it | $`\mathbb{Q}`$, $`\mathbb{R}`$ or $`\mathbb{C}`$; 6 | a smaller field gives fewer, bigger blocks |
| $`G`$, $`g`$, $`\lvert G\rvert`$, $`F[G]`$, $`\lambda`$ | a finite group; a member; its size; its group algebra; a complex number | $`S_3`$, 6 | more blocks |
| $`\chi_i`$, $`d_i`$, $`e_i`$, $`e`$ | an irreducible character; its degree; its central idempotent; in Step 4, any idempotent ($`e^2 = e`$) | (2, −1, −1, 0, 0, 0); 2; $`\tfrac{1}{3}(2 - t - t^2)`$ | $`d_i^2`$ dimensions |
| $`t`$, $`x`$, $`z`$ | a third of a turn; a generator of the cyclic group $`\mathbb{Z}/n`$; the central member of order 2 | $`t^3 = 1`$; $`x^3 = 1`$; −1 in $`Q_8`$ | — |
| $`\mathbb{H}`$, $`i`$, $`j`$, $`k`$, $`q`$, $`q_0`$ to $`q_3`$, $`\bar q`$ | the quaternions; their units; a quaternion, its four real coefficients, its conjugate | $`i^2 = j^2 = -1`$, $`ij = k`$ | — |
| $`T`$, $`J`$, $`E_{ij}`$ | upper triangular 2 by 2 rational matrices; its strictly upper part; the matrix with one 1, in row i, column j | J spanned by $`E_{12}`$, $`J^2 = 0`$ | — |
| $`\nu`$ | the indicator $`\frac{1}{\lvert G\rvert}\sum \chi(g^2)`$ | 1 for $`S_3`$, −1 for $`Q_8`$ | decides $`M_2(\mathbb{R})`$ against $`\mathbb{H}`$ |

### When it holds

- **Every module splits, not only some.** The upper triangular ring T has simple modules, but its column vectors $`\mathbb{Q}^2`$ keep the line of the column (1, 0) and no partner for it. Then T is not semisimple, and it is not a product of matrix rings.
- **Finitely many pieces.** The ring of all rational sequences contains each sequence with a single 1 as a simple piece. Those pieces add up only to the sequences with finitely many nonzero terms, never to (1, 1, 1, …). That ring is not semisimple.
- **For group algebras, division by the group's size.** Maschke's theorem needs $`\lvert G\rvert`$ to be invertible in F. Modulo a prime dividing $`\lvert G\rvert`$ the split fails ([Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md) shows it mod 2).
- **The division rings depend on the field.** Over $`\mathbb{C}`$ every $`D_i`$ is $`\mathbb{C}`$. Over $`\mathbb{R}`$ a block can be $`\mathbb{R}`$, $`\mathbb{C}`$ or $`\mathbb{H}`$; over $`\mathbb{Q}`$ many more occur.
- **Unique as a list, not as a map.** The blocks and their sizes are fixed. The matching map is not: conjugating by any invertible member of R gives another.

---

## Why it works

### Step 0: a ring is rebuilt from the maps of itself

The proof reads R off its own module structure. Two facts do the work.

- **Schur's lemma, ring version.** A map between simple modules that respects R is 0 or an isomorphism. So the maps of a simple module S to itself form a division ring, $`\mathrm{End}_R(S)`$ ([Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md), Step 5; the group version is [Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md)).
- **A ring is its own maps, reversed.** A map f of R to itself that respects R obeys $`f(r) = f(r \cdot 1) = r f(1)`$. So f is right multiplication by $`a = f(1)`$. Doing a then b multiplies by $`ab`$, but as maps that is "b after a": the order flips. So $`\mathrm{End}_R(R) \cong R^{\mathrm{op}}`$.

### Step 1: three ways to say "semisimple"

For a module M these are equivalent:

1. M is a sum of simple submodules (they may overlap).
2. M is a direct sum of simple submodules.
3. Every submodule N has a **complement**: a submodule N′ with $`M = N \oplus N'`$.

The idea: from a sum of simple pieces, keep adding pieces that meet what is already there only in 0. A simple piece either lies inside or meets it in 0, since its only submodules are 0 and itself. So the greedy choice ends in a direct sum, with any given N as a starting point.

<details>
<summary>Detailed proof: the three forms are equivalent</summary>

From 1 to 2 and 3. Let $`M = \sum S_\alpha`$ with each $`S_\alpha`$ simple, and let N be any submodule. Choose a family A′ of indices, largest under inclusion (Zorn's lemma, the rule that a largest choice exists when every chain of choices has an upper bound; a finite search when M has finite length), such that the sum of N and the $`S_\alpha`$ for $`\alpha`$ in A′ is direct. Call that sum P. For any other index $`\beta`$, $`S_\beta \cap P`$ is a submodule of $`S_\beta`$, so it is 0 or $`S_\beta`$. If it were 0, adding $`\beta`$ would keep the sum direct, against the choice. So every $`S_\beta`$ lies in P, and P = M. Then the $`S_\alpha`$ in A′ give a complement of N. With N = 0, M is a direct sum of simples.

From 3 to 1. Complements pass to submodules: if L lies in M and K lies in L, a complement K′ of K in M gives $`L = K \oplus (K' \cap L)`$. Every nonzero submodule contains a simple one: take a nonzero member v, a maximal submodule K of $`Rv`$ (Zorn again), and its complement in $`Rv`$, which is isomorphic to $`Rv/K`$ and so simple. Let N be the sum of all simple submodules. If its complement were nonzero it would hold a simple submodule outside N, which is impossible. So N = M.

</details>

### Step 2: a semisimple ring has finitely many pieces, so finite length

Write R as a direct sum of simple modules over itself. The element 1 is a finite sum of components, one from each of finitely many simple pieces. Every r equals $`r \cdot 1`$, so it lies in those same finitely many pieces. So $`R = S_1 \oplus \cdots \oplus S_m`$.

Consequences:

- **Finite length.** The chain $`0 \subset S_1 \subset S_1 \oplus S_2 \subset \cdots \subset R`$ has simple steps, so R has a composition series of length m. Any strictly growing or shrinking chain of left ideals has at most m + 1 terms. So R is **Artinian** (every shrinking chain of left ideals stops) and **Noetherian** (every growing chain stops).
- **The pieces are fixed.** Jordan-Holder ([Composition series](../../03-Algebra/08-Groups/14-composition-series-and-jordan-holder.md)) says two composition series of a finite group have the same simple pieces with the same counts, up to order and isomorphism. Its proof works for modules too, with submodules for normal subgroups and induction on length instead of size.
- **Every module splits.** Any module is a sum of images of copies of R, one per element. An image of a simple module is 0 or simple, so the module is a sum of simples, hence semisimple by Step 1.

### Step 3: group like pieces, and the matrices appear

Collect isomorphic pieces: $`R \cong S_1^{n_1} \oplus \cdots \oplus S_s^{n_s}`$ with $`S_1, \dots, S_s`$ pairwise non-isomorphic. Let $`D_i' = \mathrm{End}_R(S_i)`$, a division ring by Schur.

A map from $`S_i^{n_i}`$ to $`S_j^{n_j}`$ is an $`n_j`$ by $`n_i`$ table of maps from $`S_i`$ to $`S_j`$. By Schur, every entry is 0 when $`i \ne j`$. So a map of R to itself is block diagonal:

```math
\mathrm{End}_R(R) \;\cong\; M_{n_1}(D_1') \times \cdots \times M_{n_s}(D_s')
```

**Read it aloud:** a map of the ring to itself only mixes copies of the same simple piece, and on the $`n_i`$ copies of $`S_i`$ it is an $`n_i`$ by $`n_i`$ matrix with entries in $`D_i'`$.

Step 0 gives $`R \cong \mathrm{End}_R(R)^{\mathrm{op}}`$. Transposing shows $`M_n(D)^{\mathrm{op}} \cong M_n(D^{\mathrm{op}})`$, and $`D^{\mathrm{op}}`$ is again a division ring. With $`D_i = (D_i')^{\mathrm{op}}`$, this is the formula.

### Step 4: the converse, matrix rings are semisimple

$`M_n(D)`$, as a module over itself, is n columns. Each column is a copy of $`D^n`$, the column vectors. A nonzero column vector reaches every column vector by multiplying with a suitable matrix, so $`D^n`$ is simple. So $`M_n(D)`$ is $`(D^n)^n`$: semisimple, with one simple module, n times.

A product of rings acts on a module through its **central idempotents** $`e_i`$. These are elements with $`e_i^2 = e_i`$, $`e_i e_j = 0`$ for $`i \ne j`$, adding up to 1, and commuting with everything. Each module M splits into the parts $`e_i M`$, one part per block. So a finite product of semisimple rings is semisimple.

The house example shows the contrast. Of the 16 lines through 0 in $`\mathbb{Q}^2`$ with small whole-number directions, $`M_2(\mathbb{Q})`$ keeps none: the columns are simple. The upper triangular ring T keeps exactly one, the line of (1, 0).

- **Its columns.** As a module over itself, T is its two columns, of dimensions 1 and 2. The second is the column vectors $`\mathbb{Q}^2`$, and the line of (1, 0) sits inside it with no complement.
- **Its radical.** J, the matrices with only a top-right entry, is a two-sided ideal with $`J^2 = 0`$ ([The Jacobson radical](07-jacobson-radical.md)). In a semisimple ring J would have a complement, so $`J = Re`$ for an idempotent e in J. Then $`e = e^2`$ lies in $`J^2 = 0`$, so J = 0. It is not, so T is not semisimple.

### Step 5: the list is unique

Everything in the formula is read off R itself:

- s is the number of simple modules up to isomorphism: each simple module is an image of R, so it is one of the $`S_i`$;
- $`n_i`$ is how many times $`S_i`$ occurs in R, fixed by Jordan-Holder;
- $`D_i`$ is $`\mathrm{End}_R(S_i)^{\mathrm{op}}`$, fixed up to isomorphism.

A second road: the centre of $`M_n(D)`$ is the centre of D, so the number of blocks shows in the centre of R.

### Step 6: Molien-Wedderburn, the complex group algebra

Maschke's theorem makes $`\mathbb{C}[G]`$ semisimple ([Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md)). Its simple modules are the irreducible representations. The simple module of the block $`M_{n_i}(D_i)`$ is its columns $`D_i^{n_i}`$, of dimension $`n_i \dim_{\mathbb{C}} D_i`$, so $`n_i = d_i`$ once $`D_i = \mathbb{C}`$, shown next.

Each $`D_i`$ is a division ring of finite dimension over $`\mathbb{C}`$, with $`\mathbb{C}`$ inside its centre. Take a in $`D_i`$. Its powers are dependent, so some polynomial kills a. Over $`\mathbb{C}`$ it splits into factors $`a - \lambda`$. A product of nonzero elements in a division ring is nonzero, so one factor is 0 and $`a = \lambda`$. So $`D_i = \mathbb{C}`$.

The centre of $`M_{d}(\mathbb{C})`$ is the multiples of the identity, of dimension 1. So the number of blocks is the dimension of the centre of $`\mathbb{C}[G]`$. The class sums (each conjugacy class added up) form a basis of that centre, so it is the number of conjugacy classes. For the triangle the code reaches $`\mathbb{C} \times \mathbb{C} \times M_2(\mathbb{C})`$ three ways:

1. **Centre and squares.** The centre of $`\mathbb{Q}[S_3]`$ has dimension 3, and the only way to write 6 as three squares is 1 + 1 + 4.
2. **An explicit map.** Send each symmetry to (trivial value, sign, 2 by 2 matrix). This respects all 36 products, and its 6 by 6 table has rank 6: a one-to-one match.
3. **Idempotents from characters.** $`e_i = \frac{d_i}{\lvert G\rvert}\sum_g \chi_i(g^{-1})\, g`$. For the degree-2 character this is $`\tfrac{2}{3}`$ on the identity and $`-\tfrac{1}{3}`$ on each turn. The three pieces $`e_i\, \mathbb{Q}[S_3]`$ have dimensions 1, 1, 4.

The map in road 2 uses whole numbers, so it already works over $`\mathbb{Q}`$: $`\mathbb{Q}[S_3] \cong \mathbb{Q} \times \mathbb{Q} \times M_2(\mathbb{Q})`$.

### Step 7: smaller fields, and the quaternions

When F lacks roots, blocks merge and division rings grow.

- **Cyclic groups.** $`F[\mathbb{Z}/n]`$ is the polynomials in x with $`x^n = 1`$. It splits into one field per irreducible factor of $`x^n - 1`$. Over $`\mathbb{R}`$, $`x^3 - 1 = (x - 1)(x^2 + x + 1)`$, and $`x^2 + x + 1`$ has discriminant −3, so no real root. The idempotent $`\tfrac{1}{3}(1 + x + x^2)`$ and 1 minus it give $`\mathbb{R}[\mathbb{Z}/3] = \mathbb{R} \times \mathbb{C}`$, with pieces of dimension 1 and 2. Over $`\mathbb{Q}`$, $`x^4 - 1 = (x - 1)(x + 1)(x^2 + 1)`$ gives $`\mathbb{Q}[\mathbb{Z}/4] = \mathbb{Q} \times \mathbb{Q} \times \mathbb{Q}(i)`$, pieces 1, 1, 2.
- **The quaternion group.** In $`Q_8`$ = {±1, ±i, ±j, ±k}, the member z = −1 is central. The idempotents $`\tfrac{1}{2}(1 + z)`$ and $`\tfrac{1}{2}(1 - z)`$ cut $`\mathbb{R}[Q_8]`$ into two 4-dimensional pieces. The first is the group algebra of a group of four members of order at most 2: four copies of $`\mathbb{R}`$. In the second, z acts as −1, so $`i^2 = j^2 = -1`$ and $`ij = k`$: that is $`\mathbb{H}`$.
- **Why $`\mathbb{H}`$ is a division ring.** For $`q = q_0 + q_1 i + q_2 j + q_3 k`$, its conjugate $`\bar q = q_0 - q_1 i - q_2 j - q_3 k`$ gives $`q \bar q = q_0^2 + q_1^2 + q_2^2 + q_3^2`$. That is positive unless q = 0, so $`q^{-1} = \bar q / (q \bar q)`$.

The tile group $`D_4`$ ([Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md)) has the same complex character table as $`Q_8`$, yet $`\mathbb{R}[D_4] = \mathbb{R}^4 \times M_2(\mathbb{R})`$. The **Frobenius-Schur indicator** $`\nu = \frac{1}{\lvert G\rvert}\sum_g \chi(g^2)`$ tells them apart. For an irreducible character $`\chi`$ of degree d:

- $`\nu = 1`$: the representation can be written with real matrices, and the real block is $`M_d(\mathbb{R})`$.
- $`\nu = -1`$: it needs quaternions, and the block is $`M_{d/2}(\mathbb{H})`$.
- $`\nu = 0`$: its character takes non-real values, and the block is $`M_d(\mathbb{C})`$.

The code finds 1 for $`D_4`$ and for $`S_3`$, and −1 for $`Q_8`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| dimension of $`\mathbb{C}[S_3]`$ | one coordinate per symmetry | 6 |
| conjugacy classes | identity; two turns; three flips | 3 blocks |
| three squares making 6 | 1 + 1 + 4 | sizes 1, 1, 2 |
| idempotent of the degree-2 character | $`\tfrac{2}{6}`$ × (2, −1, −1, 0, 0, 0) | $`\tfrac{2}{3}`$, $`-\tfrac{1}{3}`$, $`-\tfrac{1}{3}`$, 0, 0, 0 |
| **triangle** | 6 = 1 + 1 + 4 | $`\mathbf{\mathbb{C} \times \mathbb{C} \times M_2(\mathbb{C})}`$ |
| $`\mathbb{R}[\mathbb{Z}/3]`$ | discriminant 1 − 4 = −3 | $`\mathbb{R} \times \mathbb{C}`$, 3 = 1 + 2 |
| $`\mathbb{Q}[\mathbb{Z}/4]`$ | $`x^4 - 1 = (x - 1)(x + 1)(x^2 + 1)`$ | $`\mathbb{Q} \times \mathbb{Q} \times \mathbb{Q}(i)`$, 4 = 1 + 1 + 2 |
| $`\mathbb{R}[Q_8]`$ | $`\nu`$ = (2 × 2 + 6 × (−2)) / 8 = −1 | $`\mathbb{R}^4 \times \mathbb{H}`$, 8 = 4 + 4 |
| T | dimension 3, $`J`$ of dimension 1, $`T/J`$ of dimension 2 | **not semisimple** |

The triangle's algebra is three independent rings, and every representation of the triangle is a module over one or more of them. In $`Q_8`$, the 2 members ±1 square to 1, where the 2-dimensional character is 2; the other 6 square to −1, where it is −2.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| $`\mathbb{R}[Q_8]`$ read off the complex degrees as $`\mathbb{R}^4 \times M_2(\mathbb{R})`$ | 0 zero products in its 4-dimensional piece, against 256 in $`D_4`$'s | the indicator is −1: the block is $`\mathbb{H}`$, which has no zero divisors |
| $`\mathbb{R}[\mathbb{Z}/3]`$ taken as $`\mathbb{R} \times \mathbb{R} \times \mathbb{R}`$ | 1 real root of $`x^3 - 1`$, not 3 | $`x^2 + x + 1`$ does not split over $`\mathbb{R}`$ |
| T taken as $`\mathbb{Q} \times \mathbb{Q}`$ | dimension 2, not 3; 0 complements for the line of (1, 0) | dividing out $`J`$ loses a dimension; T itself is not semisimple |
| $`\mathbb{C}[S_3]`$ taken as six copies of $`\mathbb{C}`$ | centre of dimension 3, not 6 | blocks count classes, not members; a turn and a flip do not commute |

The code prints each wrong answer.

---

## Code, from first principles, and it actually runs

Nothing imported knows a ring decomposition. Each group is a multiplication table; a group-algebra member is a list of exact fractions, one per member; rank comes from Gaussian elimination written out. The triangle's split is reached by three independent roads: the centre with a count of squares, an explicit isomorphism, and idempotents built from characters. Searches for zero products, kept lines and ideals then separate $`\mathbb{H}`$ from $`M_2(\mathbb{R})`$ and T from $`M_2(\mathbb{Q})`$.

### Python

```python
# Semisimple rings and Artin-Wedderburn -- the check behind the card.  Standard
# library only, every number an exact fraction.  A member of a group algebra
# Q[G] is a list of coefficients, one per group member, multiplied by the table.
from fractions import Fraction as F
from itertools import product
from math import gcd

def rank(rows):                                     # Gaussian elimination over Q
    rows, r = [[F(a) for a in row] for row in rows], 0
    for c in range(len(rows[0])):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c] / rows[r][c]
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[r])]
        r += 1
    return r

def algebra(table):                                 # product and basis of Q[G]
    n = len(table)
    def mul(x, y):
        z = [F(0)] * n
        for i in range(n):
            for j in range(n):
                z[table[i][j]] += x[i] * y[j]
        return z
    return mul, [[F(int(i == j)) for j in range(n)] for i in range(n)]

def add(*xs): return [sum(c) for c in zip(*xs)]
def scale(c, x): return [F(c) * a for a in x]
def piece_dim(mul, basis, e): return rank([mul(e, b) for b in basis])      # dimension of e * Q[G]
def centre_dim(mul, basis):                         # x with x*g = g*x for every g: solve for x
    rows = [[mul(b, g)[c] - mul(g, b)[c] for b in basis] for g in basis for c in range(len(basis))]
    return len(basis) - rank(rows)
def cyclic(n): return [[(i + j) % n for j in range(n)] for i in range(n)]
def mm(a, b): return [[sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def yn(claim): return "yes" if claim else "no"
# ---- C[S3]: three roads to C x C x M_2(C) ----
P = [(0, 1, 2), (1, 2, 0), (2, 0, 1), (1, 0, 2), (0, 2, 1), (2, 1, 0)]
S3 = [[P.index(tuple(p[q[x]] for x in range(3))) for q in P] for p in P]
mul, B = algebra(S3)
sign = [(-1) ** sum(p[a] > p[b] for a in range(3) for b in range(a + 1, 3)) for p in P]
def std(p):                                         # p on the plane x + y + z = 0, basis e0-e1, e1-e2
    cols = []
    for v in ((1, -1, 0), (0, 1, -1)):
        w = [0, 0, 0]
        for x in range(3):
            w[p[x]] += v[x]
        cols.append((w[0], -w[2]))
    return [[cols[0][0], cols[1][0]], [cols[0][1], cols[1][1]]]
M = [std(p) for p in P]
phi = [[1, sign[g], M[g][0][0], M[g][0][1], M[g][1][0], M[g][1][1]] for g in range(6)]
hom = all(sign[S3[g][h]] == sign[g] * sign[h] and M[S3[g][h]] == mm(M[g], M[h]) for g in range(6) for h in range(6))
zc = centre_dim(mul, B)
splits = [(a, b, c) for a in range(1, 3) for b in range(a, 3) for c in range(b, 3) if a * a + b * b + c * c == 6]
inv = [row.index(0) for row in S3]
chis = [[1] * 6, sign, [M[g][0][0] + M[g][1][1] for g in range(6)]]
E = [[F(chi[0] * chi[inv[g]], 6) for g in range(6)] for chi in chis]
idem = all(mul(E[a], E[b]) == (E[a] if a == b else [0] * 6) for a in range(3) for b in range(3)) and add(*E) == B[0]
dims = [piece_dim(mul, B, e) for e in E]
fs3 = F(sum(chis[2][S3[g][g]] for g in range(6)), 6)
print(f"C[S3]: dimension 6; the turn and the swap commute: {yn(S3[1][3] == S3[3][1])}")
print(f"road 1, centre of Q[S3] has dimension {zc}; sums of {zc} squares making 6: {splits}")
print(f"road 2, trivial x sign x 2-by-2 respects all 36 products: {yn(hom)}; rank of the 6 x 6 map: {rank(phi)}")
print(f"road 3, characters {chis}")
print(f"  central idempotents square to themselves, multiply to 0, add to 1: {yn(idem)}; degree-2 one: {', '.join(map(str, E[2]))}")
print(f"  pieces e * Q[S3] have dimensions {dims} = squares of the degrees {[c[0] for c in chis]}")
# ---- R[Z/3] = R x C and Q[Z/4] = Q x Q x Q(i) ----
mul3, B3 = algebra(cyclic(3))
e1 = [F(1, 3)] * 3
e2 = add(B3[0], scale(-1, e1))
y = mul3(B3[1], e2)
ok3 = mul3(e1, e1) == e1 and mul3(e2, e2) == e2 and add(mul3(y, y), y, e2) == [0] * 3
disc = 1 - 4 * 1 * 1
real_roots = 1 + (2 if disc > 0 else 1 if disc == 0 else 0)
print(f"Q[Z/3]: pieces {[piece_dim(mul3, B3, e) for e in (e1, e2)]}; y = x*e2 obeys y^2 + y + 1 = 0: {yn(ok3)}")
print(f"  discriminant of t^2 + t + 1: {disc}; real roots of x^3 - 1: {real_roots}; over R: R x C")
mul4, B4 = algebra(cyclic(4))
E4 = [[F(1, 4)] * 4, [F(1, 4), F(-1, 4), F(1, 4), F(-1, 4)], [F(1, 2), 0, F(-1, 2), 0]]
w = mul4(B4[1], E4[2])
ok4 = all(mul4(e, e) == e for e in E4) and add(*E4) == B4[0] and mul4(w, w) == scale(-1, E4[2])
print(f"Q[Z/4]: pieces {[piece_dim(mul4, B4, e) for e in E4]}; w = x*e3 obeys w^2 = -1: {yn(ok4)}; Q x Q x Q(i)")
# ---- R[Q8] = R^4 x H, against the tile group D4 with the same character table ----
def qu(a, b):                                       # units 1, i, j, k as 0..3: (sign, unit)
    if a == 0 or b == 0:
        return 1, a + b
    if a == b:
        return -1, 0
    return (1 if (a, b) in ((1, 2), (2, 3), (3, 1)) else -1), 6 - a - b
def q8(g, h):                                       # member u + 4s is (-1)^s times unit u
    s, u = qu(g % 4, h % 4)
    return u + 4 * ((g // 4 + h // 4 + (s < 0)) % 2)
Q8 = [[q8(g, h) for h in range(8)] for g in range(8)]
D4 = [[(g % 4 + (h % 4 if g < 4 else -(h % 4))) % 4 + 4 * ((g // 4 + h // 4) % 2) for h in range(8)] for g in range(8)]
res = {}
for name, T, z, part in (("Q8", Q8, 4, (0, 1, 2, 3)), ("D4", D4, 2, (0, 1, 4, 5))):
    m, Bg = algebra(T)
    em = scale(F(1, 2), add(Bg[0], scale(-1, Bg[z])))   # (1 - z)/2, z the central member of order 2
    ep = add(Bg[0], scale(-1, em))
    q = [m(em, Bg[g]) for g in part]
    small = [add(*[scale(c, x) for c, x in zip(cs, q)]) for cs in product((-1, 0, 1), repeat=4) if any(cs)]
    zero = sum(m(x, v) == [0] * 8 for x in small for v in small)
    ind = F(sum({0: 2, z: -2}.get(T[g][g], 0) for g in range(8)), 8)
    quat = m(q[1], q[1]) == scale(-1, q[0]) and m(q[2], q[2]) == scale(-1, q[0]) and m(q[1], q[2]) == q[3]
    res[name] = (zero, ind, quat)
    print(f"R[{name}]: centre {centre_dim(m, Bg)}; pieces (1+z)/2, (1-z)/2: {piece_dim(m, Bg, ep)} + {piece_dim(m, Bg, em)}; "
          f"indicator {ind}; i^2 = j^2 = -1, ij = k: {yn(quat)}")
    print(f"  zero products xy = 0 among {len(small)} x {len(small)} small nonzero x, y in the 4-dim part: {zero}")
print(f"indicator of the 2-dim character of S3: {fs3}; so R[Q8] = R^4 x H, R[D4] = R^4 x M_2(R)")
# ---- the house example: T = upper triangular 2 x 2 over Q, beside M_2(Q) ----
U = [[[1, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [0, 1]]]          # E11, E12, E22
M2 = U + [[[0, 0], [1, 0]]]                                         # add E21
lines = sorted({(a // gcd(a, b) * (1 if (a, b) > (0, 0) else -1), b // gcd(a, b) * (1 if (a, b) > (0, 0) else -1))
                for a in range(-3, 4) for b in range(-3, 4) if a or b})
def kept(basis): return [v for v in lines if all(v[0] * (A[1][0] * v[0] + A[1][1] * v[1]) ==
                                                v[1] * (A[0][0] * v[0] + A[0][1] * v[1]) for A in basis)]
def ideal(basis, X): return rank([sum(mm(mm(A, X), C), []) for A in basis for C in basis])
J2 = mm(U[1], U[1])
tj = rank([sum(A, []) for A in U]) - rank([sum(U[1], [])])          # dim T - dim J
col = [rank([sum(mm(A, U[k]), []) for A in U]) for k in (0, 2)]
comm = [[a - b for a, b in zip(r, s)] for r, s in zip(mm(U[0], U[1]), mm(U[1], U[0]))]
print(f"T: of {len(lines)} lines in Q^2 searched, kept by T: {kept(U)}; kept by M_2(Q): {kept(M2)}")
print(f"T: two-sided ideal made by E12 has dimension {ideal(U, U[1])}; in M_2(Q): {ideal(M2, U[1])}")
print(f"T: J = Q*E12, J^2 = {J2}; T/J has dimension {tj}; columns T*E11, T*E22 have dimensions {col}")
print(f"T: E11*E12 - E12*E11 = {comm}")
print(f"mistake 1, R[Q8] read as R^4 x M_2(R): zero products {res['Q8'][0]} in its 4-dim part, {res['D4'][0]} in D4's")
print(f"mistake 2, R[Z/3] taken as R x R x R: real roots of x^3 - 1 are {real_roots}, not 3")
print(f"mistake 3, T taken as Q x Q: dimension {tj}, not 3; complements of the line (1, 0): {len(kept(U)) - 1}")
assert zc == 3 and splits == [(1, 1, 2)] and fs3 == 1               # road 1: centre and squares
assert hom and rank(phi) == 6                                       # road 2: an explicit isomorphism
assert idem and dims == [1, 1, 4] and ok3 and ok4                   # road 3: idempotents from characters
assert res["Q8"][2] and res["Q8"][0] == 0 and res["Q8"][1] == -1    # H: no zero divisors
assert res["D4"][0] > 0 and res["D4"][1] == 1                       # M_2: zero divisors
assert kept(U) == [(1, 0)] and kept(M2) == [] and J2 == [[0, 0], [0, 0]]
assert ideal(U, U[1]) == 1 and ideal(M2, U[1]) == 4 and col == [1, 2] and tj == 2
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
C[S3]: dimension 6; the turn and the swap commute: no
road 1, centre of Q[S3] has dimension 3; sums of 3 squares making 6: [(1, 1, 2)]
road 2, trivial x sign x 2-by-2 respects all 36 products: yes; rank of the 6 x 6 map: 6
road 3, characters [[1, 1, 1, 1, 1, 1], [1, 1, 1, -1, -1, -1], [2, -1, -1, 0, 0, 0]]
  central idempotents square to themselves, multiply to 0, add to 1: yes; degree-2 one: 2/3, -1/3, -1/3, 0, 0, 0
  pieces e * Q[S3] have dimensions [1, 1, 4] = squares of the degrees [1, 1, 2]
Q[Z/3]: pieces [1, 2]; y = x*e2 obeys y^2 + y + 1 = 0: yes
  discriminant of t^2 + t + 1: -3; real roots of x^3 - 1: 1; over R: R x C
Q[Z/4]: pieces [1, 1, 2]; w = x*e3 obeys w^2 = -1: yes; Q x Q x Q(i)
R[Q8]: centre 5; pieces (1+z)/2, (1-z)/2: 4 + 4; indicator -1; i^2 = j^2 = -1, ij = k: yes
  zero products xy = 0 among 80 x 80 small nonzero x, y in the 4-dim part: 0
R[D4]: centre 5; pieces (1+z)/2, (1-z)/2: 4 + 4; indicator 1; i^2 = j^2 = -1, ij = k: no
  zero products xy = 0 among 80 x 80 small nonzero x, y in the 4-dim part: 256
indicator of the 2-dim character of S3: 1; so R[Q8] = R^4 x H, R[D4] = R^4 x M_2(R)
T: of 16 lines in Q^2 searched, kept by T: [(1, 0)]; kept by M_2(Q): []
T: two-sided ideal made by E12 has dimension 1; in M_2(Q): 4
T: J = Q*E12, J^2 = [[0, 0], [0, 0]]; T/J has dimension 2; columns T*E11, T*E22 have dimensions [1, 2]
T: E11*E12 - E12*E11 = [[0, 1], [0, 0]]
mistake 1, R[Q8] read as R^4 x M_2(R): zero products 0 in its 4-dim part, 256 in D4's
mistake 2, R[Z/3] taken as R x R x R: real roots of x^3 - 1 are 1, not 3
mistake 3, T taken as Q x Q: dimension 2, not 3; complements of the line (1, 0): 0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Semisimple rings and Artin-Wedderburn -- the same check as the Python, in Rust.
// No crates, every number an exact fraction (i128, checked, so overflow stops
// the run).  A member of Q[G] is a list of coefficients, one per group member.
use std::fmt;
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q {
    let g = gcd(n, d).max(1);
    let s = if d < 0 { -1 } else { 1 };
    Q { n: s * n / g, d: s * d / g }
}
fn qi(n: i64) -> Q { q(n as i128, 1) }
impl std::ops::Add for Q { type Output = Q; fn add(self, o: Q) -> Q {
    q(self.n.checked_mul(o.d).unwrap().checked_add(o.n.checked_mul(self.d).unwrap()).unwrap(), self.d.checked_mul(o.d).unwrap()) } }
impl std::ops::Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { self + Q { n: -o.n, d: o.d } } }
impl std::ops::Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q {
    q(self.n.checked_mul(o.n).unwrap(), self.d.checked_mul(o.d).unwrap()) } }
impl std::ops::Div for Q { type Output = Q; fn div(self, o: Q) -> Q { self * Q { n: o.d, d: o.n } } }
impl fmt::Display for Q { fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
    if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }
type V = Vec<Q>;
type Table = Vec<Vec<usize>>;
fn rank(mut rows: Vec<V>) -> usize {                  // Gaussian elimination over Q
    let mut r = 0;
    for c in 0..rows[0].len() {
        let Some(p) = (r..rows.len()).find(|&i| rows[i][c].n != 0) else { continue };
        rows.swap(r, p);
        for i in 0..rows.len() {
            if i != r && rows[i][c].n != 0 {
                let f = rows[i][c] / rows[r][c];
                let pivot = rows[r].clone();
                for (a, b) in rows[i].iter_mut().zip(pivot) { *a = *a - f * b }
            }
        }
        r += 1;
    }
    r
}
fn mul(t: &Table, x: &V, y: &V) -> V {                // product in Q[G]
    let mut z = vec![qi(0); t.len()];
    for i in 0..t.len() { for j in 0..t.len() { z[t[i][j]] = z[t[i][j]] + x[i] * y[j] } }
    z
}
fn basis(n: usize) -> Vec<V> { (0..n).map(|i| (0..n).map(|j| qi((i == j) as i64)).collect()).collect() }
fn add(xs: &[&V]) -> V { (0..xs[0].len()).map(|c| xs.iter().fold(qi(0), |s, x| s + x[c])).collect() }
fn scale(c: Q, x: &V) -> V { x.iter().map(|&a| c * a).collect() }
fn zero(x: &V) -> bool { x.iter().all(|a| a.n == 0) }
fn piece_dim(t: &Table, e: &V) -> usize { rank(basis(t.len()).iter().map(|b| mul(t, e, b)).collect()) }
fn centre_dim(t: &Table) -> usize {                   // x with x*g = g*x for every g: solve for x
    let bs = basis(t.len());
    let mut rows = vec![];
    for g in &bs { for c in 0..t.len() { rows.push(bs.iter().map(|b| mul(t, b, g)[c] - mul(t, g, b)[c]).collect()) } }
    t.len() - rank(rows)
}
fn cyclic(n: usize) -> Table { (0..n).map(|i| (0..n).map(|j| (i + j) % n).collect()).collect() }
type M2 = [[i64; 2]; 2];
fn mm(a: &M2, b: &M2) -> M2 { [0, 1].map(|i| [0, 1].map(|j| a[i][0] * b[0][j] + a[i][1] * b[1][j])) }
fn flat(m: &M2) -> V { vec![qi(m[0][0]), qi(m[0][1]), qi(m[1][0]), qi(m[1][1])] }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn qu(a: usize, b: usize) -> (i64, usize) {           // units 1, i, j, k as 0..3: (sign, unit)
    if a == 0 || b == 0 { return (1, a + b) }
    if a == b { return (-1, 0) }
    (if [(1, 2), (2, 3), (3, 1)].contains(&(a, b)) { 1 } else { -1 }, 6 - a - b)
}
fn main() {
    // ---- C[S3]: three roads to C x C x M_2(C) ----
    let p: [[usize; 3]; 6] = [[0, 1, 2], [1, 2, 0], [2, 0, 1], [1, 0, 2], [0, 2, 1], [2, 1, 0]];
    let s3: Table = p.iter().map(|a| p.iter().map(|b| p.iter().position(|c| (0..3).all(|x| c[x] == a[b[x]])).unwrap()).collect()).collect();
    let sign: Vec<i64> = p.iter().map(|a| { let mut s = 1; for i in 0..3 { for j in i + 1..3 { if a[i] > a[j] { s = -s } } } s }).collect();
    let m: Vec<M2> = p.iter().map(|a| {                // a on the plane x + y + z = 0, basis e0-e1, e1-e2
        let mut cols = vec![];
        for v in [[1, -1, 0], [0, 1, -1]] { let mut w = [0i64; 3]; for x in 0..3 { w[a[x]] += v[x] } cols.push((w[0], -w[2])) }
        [[cols[0].0, cols[1].0], [cols[0].1, cols[1].1]]
    }).collect();
    let phi: Vec<V> = (0..6).map(|g| [1, sign[g], m[g][0][0], m[g][0][1], m[g][1][0], m[g][1][1]].iter().map(|&x| qi(x)).collect()).collect();
    let hom = (0..6).all(|g| (0..6).all(|h| sign[s3[g][h]] == sign[g] * sign[h] && m[s3[g][h]] == mm(&m[g], &m[h])));
    let zc = centre_dim(&s3);
    let mut splits = vec![];
    for a in 1..3 { for b in a..3 { for c in b..3 { if a * a + b * b + c * c == 6 { splits.push((a, b, c)) } } } }
    let inv: Vec<usize> = s3.iter().map(|row| row.iter().position(|&x| x == 0).unwrap()).collect();
    let chis: Vec<Vec<i64>> = vec![vec![1; 6], sign.clone(), (0..6).map(|g| m[g][0][0] + m[g][1][1]).collect()];
    let e: Vec<V> = chis.iter().map(|c| (0..6).map(|g| q((c[0] * c[inv[g]]) as i128, 6)).collect()).collect();
    let b6 = basis(6);
    let idem = (0..3).all(|a| (0..3).all(|b| { let pr = mul(&s3, &e[a], &e[b]); if a == b { pr == e[a] } else { zero(&pr) } }))
        && add(&[&e[0], &e[1], &e[2]]) == b6[0];
    let dims: Vec<usize> = e.iter().map(|x| piece_dim(&s3, x)).collect();
    let fs3 = q((0..6).map(|g| chis[2][s3[g][g]]).sum::<i64>() as i128, 6);
    println!("C[S3]: dimension 6; the turn and the swap commute: {}", yn(s3[1][3] == s3[3][1]));
    println!("road 1, centre of Q[S3] has dimension {}; sums of {} squares making 6: {:?}", zc, zc, splits);
    println!("road 2, trivial x sign x 2-by-2 respects all 36 products: {}; rank of the 6 x 6 map: {}", yn(hom), rank(phi.clone()));
    println!("road 3, characters {:?}", chis);
    println!("  central idempotents square to themselves, multiply to 0, add to 1: {}; degree-2 one: {}", yn(idem), e[2].iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "));
    println!("  pieces e * Q[S3] have dimensions {:?} = squares of the degrees {:?}", dims, chis.iter().map(|c| c[0]).collect::<Vec<_>>());
    // ---- R[Z/3] = R x C and Q[Z/4] = Q x Q x Q(i) ----
    let c3 = cyclic(3);
    let b3 = basis(3);
    let e1 = vec![q(1, 3); 3];
    let e2 = add(&[&b3[0], &scale(qi(-1), &e1)]);
    let y = mul(&c3, &b3[1], &e2);
    let ok3 = mul(&c3, &e1, &e1) == e1 && mul(&c3, &e2, &e2) == e2 && zero(&add(&[&mul(&c3, &y, &y), &y, &e2]));
    let disc: i64 = 1 - 4 * 1 * 1;
    let real_roots = 1 + if disc > 0 { 2 } else if disc == 0 { 1 } else { 0 };
    println!("Q[Z/3]: pieces {:?}; y = x*e2 obeys y^2 + y + 1 = 0: {}", [piece_dim(&c3, &e1), piece_dim(&c3, &e2)], yn(ok3));
    println!("  discriminant of t^2 + t + 1: {}; real roots of x^3 - 1: {}; over R: R x C", disc, real_roots);
    let c4 = cyclic(4);
    let b4 = basis(4);
    let e4: Vec<V> = vec![vec![q(1, 4); 4], vec![q(1, 4), q(-1, 4), q(1, 4), q(-1, 4)], vec![q(1, 2), qi(0), q(-1, 2), qi(0)]];
    let w = mul(&c4, &b4[1], &e4[2]);
    let ok4 = e4.iter().all(|x| mul(&c4, x, x) == *x) && add(&[&e4[0], &e4[1], &e4[2]]) == b4[0] && mul(&c4, &w, &w) == scale(qi(-1), &e4[2]);
    println!("Q[Z/4]: pieces {:?}; w = x*e3 obeys w^2 = -1: {}; Q x Q x Q(i)", e4.iter().map(|x| piece_dim(&c4, x)).collect::<Vec<_>>(), yn(ok4));
    // ---- R[Q8] = R^4 x H, against the tile group D4 with the same character table ----
    let q8: Table = (0..8).map(|g| (0..8).map(|h| { let (s, u) = qu(g % 4, h % 4); u + 4 * ((g / 4 + h / 4 + (s < 0) as usize) % 2) }).collect()).collect();
    let d4: Table = (0..8).map(|g| (0..8).map(|h| {
        let r = if g < 4 { (g % 4 + h % 4) % 4 } else { (g % 4 + 4 - h % 4) % 4 };
        r + 4 * ((g / 4 + h / 4) % 2) }).collect()).collect();
    let mut res = vec![];
    for (name, t, z, part) in [("Q8", &q8, 4usize, [0usize, 1, 2, 3]), ("D4", &d4, 2, [0, 1, 4, 5])] {
        let bg = basis(8);
        let em = scale(q(1, 2), &add(&[&bg[0], &scale(qi(-1), &bg[z])]));
        let ep = add(&[&bg[0], &scale(qi(-1), &em)]);
        let qs: Vec<V> = part.iter().map(|&g| mul(t, &em, &bg[g])).collect();
        let mut small: Vec<V> = vec![];
        for k in 0..81 {
            let cs = [k / 27 % 3, k / 9 % 3, k / 3 % 3, k % 3].map(|d| d as i64 - 1);
            if cs.iter().any(|&c| c != 0) { small.push((0..8).map(|i| (0..4).fold(qi(0), |s, j| s + qi(cs[j]) * qs[j][i])).collect()) }
        }
        let zeros = small.iter().map(|x| small.iter().filter(|v| zero(&mul(t, x, v))).count()).sum::<usize>();
        let ind = q((0..8).map(|g| { let s = t[g][g]; if s == 0 { 2 } else if s == z { -2 } else { 0 } }).sum::<i64>() as i128, 8);
        let quat = mul(t, &qs[1], &qs[1]) == scale(qi(-1), &qs[0]) && mul(t, &qs[2], &qs[2]) == scale(qi(-1), &qs[0]) && mul(t, &qs[1], &qs[2]) == qs[3];
        println!("R[{}]: centre {}; pieces (1+z)/2, (1-z)/2: {} + {}; indicator {}; i^2 = j^2 = -1, ij = k: {}",
                 name, centre_dim(t), piece_dim(t, &ep), piece_dim(t, &em), ind, yn(quat));
        println!("  zero products xy = 0 among {} x {} small nonzero x, y in the 4-dim part: {}", small.len(), small.len(), zeros);
        res.push((zeros, ind, quat));
    }
    println!("indicator of the 2-dim character of S3: {}; so R[Q8] = R^4 x H, R[D4] = R^4 x M_2(R)", fs3);
    // ---- the house example: T = upper triangular 2 x 2 over Q, beside M_2(Q) ----
    let u: Vec<M2> = vec![[[1, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [0, 1]]];   // E11, E12, E22
    let m2: Vec<M2> = u.iter().copied().chain([[[0, 0], [1, 0]]]).collect();       // add E21
    let mut lines: Vec<(i64, i64)> = vec![];
    for a in -3i64..4 { for b in -3i64..4 { if a != 0 || b != 0 {
        let g = gcd(a as i128, b as i128) as i64;
        let s = if (a, b) > (0, 0) { 1 } else { -1 };
        if !lines.contains(&(s * a / g, s * b / g)) { lines.push((s * a / g, s * b / g)) }
    } } }
    lines.sort();
    let kept = |bs: &Vec<M2>| -> Vec<(i64, i64)> { lines.iter().copied().filter(|v| bs.iter().all(|a|
        v.0 * (a[1][0] * v.0 + a[1][1] * v.1) == v.1 * (a[0][0] * v.0 + a[0][1] * v.1))).collect() };
    let ideal = |bs: &Vec<M2>, x: &M2| -> usize { rank(bs.iter().flat_map(|a| bs.iter().map(move |c| flat(&mm(&mm(a, x), c)))).collect()) };
    let j2 = mm(&u[1], &u[1]);
    let tj = rank(u.iter().map(flat).collect()) - rank(vec![flat(&u[1])]);   // dim T - dim J
    let col: Vec<usize> = [0, 2].iter().map(|&k| rank(u.iter().map(|a| flat(&mm(a, &u[k]))).collect())).collect();
    let (x, y2) = (mm(&u[0], &u[1]), mm(&u[1], &u[0]));
    let comm = [[x[0][0] - y2[0][0], x[0][1] - y2[0][1]], [x[1][0] - y2[1][0], x[1][1] - y2[1][1]]];
    println!("T: of {} lines in Q^2 searched, kept by T: {:?}; kept by M_2(Q): {:?}", lines.len(), kept(&u), kept(&m2));
    println!("T: two-sided ideal made by E12 has dimension {}; in M_2(Q): {}", ideal(&u, &u[1]), ideal(&m2, &u[1]));
    println!("T: J = Q*E12, J^2 = {:?}; T/J has dimension {}; columns T*E11, T*E22 have dimensions {:?}", j2, tj, col);
    println!("T: E11*E12 - E12*E11 = {:?}", comm);
    println!("mistake 1, R[Q8] read as R^4 x M_2(R): zero products {} in its 4-dim part, {} in D4's", res[0].0, res[1].0);
    println!("mistake 2, R[Z/3] taken as R x R x R: real roots of x^3 - 1 are {}, not 3", real_roots);
    println!("mistake 3, T taken as Q x Q: dimension {}, not 3; complements of the line (1, 0): {}", tj, kept(&u).len() - 1);
    assert!(zc == 3 && splits == vec![(1, 1, 2)] && fs3 == qi(1));          // road 1: centre and squares
    assert!(hom && rank(phi) == 6);                                         // road 2: an explicit isomorphism
    assert!(idem && dims == vec![1, 1, 4] && ok3 && ok4);                   // road 3: idempotents from characters
    assert!(res[0].2 && res[0].0 == 0 && res[0].1 == qi(-1));               // H: no zero divisors
    assert!(res[1].0 > 0 && res[1].1 == qi(1));                             // M_2: zero divisors
    assert!(kept(&u) == vec![(1, 0)] && kept(&m2).is_empty() && j2 == [[0, 0], [0, 0]]);
    assert!(ideal(&u, &u[1]) == 1 && ideal(&m2, &u[1]) == 4 && col == vec![1, 2] && tj == 2);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
C[S3]: dimension 6; the turn and the swap commute: no
road 1, centre of Q[S3] has dimension 3; sums of 3 squares making 6: [(1, 1, 2)]
road 2, trivial x sign x 2-by-2 respects all 36 products: yes; rank of the 6 x 6 map: 6
road 3, characters [[1, 1, 1, 1, 1, 1], [1, 1, 1, -1, -1, -1], [2, -1, -1, 0, 0, 0]]
  central idempotents square to themselves, multiply to 0, add to 1: yes; degree-2 one: 2/3, -1/3, -1/3, 0, 0, 0
  pieces e * Q[S3] have dimensions [1, 1, 4] = squares of the degrees [1, 1, 2]
Q[Z/3]: pieces [1, 2]; y = x*e2 obeys y^2 + y + 1 = 0: yes
  discriminant of t^2 + t + 1: -3; real roots of x^3 - 1: 1; over R: R x C
Q[Z/4]: pieces [1, 1, 2]; w = x*e3 obeys w^2 = -1: yes; Q x Q x Q(i)
R[Q8]: centre 5; pieces (1+z)/2, (1-z)/2: 4 + 4; indicator -1; i^2 = j^2 = -1, ij = k: yes
  zero products xy = 0 among 80 x 80 small nonzero x, y in the 4-dim part: 0
R[D4]: centre 5; pieces (1+z)/2, (1-z)/2: 4 + 4; indicator 1; i^2 = j^2 = -1, ij = k: no
  zero products xy = 0 among 80 x 80 small nonzero x, y in the 4-dim part: 256
indicator of the 2-dim character of S3: 1; so R[Q8] = R^4 x H, R[D4] = R^4 x M_2(R)
T: of 16 lines in Q^2 searched, kept by T: [(1, 0)]; kept by M_2(Q): []
T: two-sided ideal made by E12 has dimension 1; in M_2(Q): 4
T: J = Q*E12, J^2 = [[0, 0], [0, 0]]; T/J has dimension 2; columns T*E11, T*E22 have dimensions [1, 2]
T: E11*E12 - E12*E11 = [[0, 1], [0, 0]]
mistake 1, R[Q8] read as R^4 x M_2(R): zero products 0 in its 4-dim part, 256 in D4's
mistake 2, R[Z/3] taken as R x R x R: real roots of x^3 - 1 are 1, not 3
mistake 3, T taken as Q x Q: dimension 2, not 3; complements of the line (1, 0): 0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Artin-Wedderburn, existence and uniqueness, for every ring, and Molien-Wedderburn for every finite group.

- Take a ring R over which every module is a sum of simple submodules. Then R is isomorphic to a finite product of rings $`M_{n_i}(D_i)`$. Each $`D_i`$ is a division ring, and each $`n_i \ge 1`$.
- Suppose R is isomorphic to two such products, each size at least 1. Then the blocks pair off one to one, with equal sizes and isomorphic division rings.
- Take a finite group G. Then $`\mathbb{C}[G]`$ is isomorphic to a product of rings $`M_{d_i}(\mathbb{C})`$, respecting complex multiples, with each $`d_i \ge 1`$. The squares add up: $`\lvert G\rvert = d_1^2 + \cdots + d_s^2`$.
- Three squares of whole numbers 1 or 2 make 6 only as 1 + 1 + 4.
- The degree-2 idempotent has $`\tfrac{2}{3}`$ on the identity and $`-\tfrac{1}{3}`$ on each turn.
- Over $`\mathbb{R}`$, $`x^3 - 1 = (x - 1)(x^2 + x + 1)`$. The second factor has discriminant −3.
- Over $`\mathbb{Q}`$, $`x^4 - 1 = (x - 1)(x + 1)(x^2 + 1)`$.
- For $`Q_8`$ the indicator is (2 × 2 + 6 × (−2)) / 8 = −1.
- In $`Q_8`$ exactly 2 members square to 1. In the tile group $`D_4`$, 6 do.
- The dimension counts 3 = 1 + 2, 4 = 1 + 1 + 2, 8 = 4 + 4 and 3 = 2 + 1 hold.

The Python and Rust checks keep the link to character degrees, the explicit maps, the quaternion block and the ring T.

```lean
-- Semisimple rings and Artin-Wedderburn: a ring over which every module is a sum of simple modules is, uniquely, a finite product of matrix rings over division rings, and the complex group algebra of a finite group is a product of complex matrix rings whose squared sizes add up to the group's size.
import Mathlib.RingTheory.SimpleModule.IsAlgClosed
import Mathlib.RepresentationTheory.Maschke
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.LinearAlgebra.Matrix.InvariantBasisNumber

open Polynomial

universe u v w

/-- The corner `e * T * e` behaves like a division ring: every nonzero element of it has a
left inverse inside it, with `e` as the identity. -/
def AWDivCorner {T : Type*} [Ring T] (e : T) : Prop :=
  ∀ x : T, e * x * e = x → x ≠ 0 → ∃ y, e * y * e = y ∧ y * x = e

theorem aw_divCorner_single {D : Type*} [DivisionRing D] {n : Type*} [Fintype n] [DecidableEq n]
    (k : n) : AWDivCorner (Matrix.single k k (1 : D)) := by
  intro x hx hx0
  rw [Matrix.single_mul_mul_single, one_mul, mul_one] at hx
  have hk : x k k ≠ 0 := by
    intro h; apply hx0; rw [← hx, h, Matrix.single_zero]
  refine ⟨Matrix.single k k (x k k)⁻¹, ?_, ?_⟩
  · rw [Matrix.single_mul_mul_single, one_mul, mul_one, Matrix.single_apply_same]
  · calc Matrix.single k k (x k k)⁻¹ * x
          = Matrix.single k k (x k k)⁻¹ * Matrix.single k k (x k k) := by rw [hx]
      _ = Matrix.single k k 1 := by rw [Matrix.single_mul_single_same, inv_mul_cancel₀ hk]

theorem aw_divCorner_map {T T' : Type*} [Ring T] [Ring T'] (φ : T ≃+* T') {e : T}
    (h : AWDivCorner e) : AWDivCorner (φ e) := by
  intro x hx hx0
  obtain ⟨y, hy, hyx⟩ := h (φ.symm x) (by
      apply φ.injective; simp [map_mul, hx]) (by simpa using hx0)
  exact ⟨φ y, by rw [← map_mul, ← map_mul, hy], by rw [← hyx, map_mul, φ.apply_symm_apply]⟩

theorem aw_exists_sandwich_ne_zero {T : Type*} [Ring T] [IsSimpleRing T] {e f : T}
    (hee : e * e = e) (he : e ≠ 0) (hf : f ≠ 0) : ∃ a b : T, e * a * f * b * e ≠ 0 := by
  by_contra hcon
  push Not at hcon
  let I : TwoSidedIdeal T := TwoSidedIdeal.mk' {x | ∀ a b : T, e * a * x * b * e = 0}
    (by intro a b; simp)
    (by intro x y hx hy a b; have h1 := hx a b; have h2 := hy a b
        simp only [mul_add, add_mul] at *; rw [h1, h2, add_zero])
    (by intro x hx a b; have h1 := hx a b; simp only [mul_neg, neg_mul] at *; rw [h1, neg_zero])
    (by intro x y hy a b; have := hy (a * x) b; simpa [mul_assoc] using this)
    (by intro x y hx a b; have := hx a (y * b); simpa [mul_assoc] using this)
  rcases eq_bot_or_eq_top I with h | h
  · have hfI : f ∈ I := by rw [TwoSidedIdeal.mem_mk']; exact fun a b => hcon a b
    rw [h] at hfI; exact hf ((TwoSidedIdeal.mem_bot _).1 hfI)
  · have h1 : (1 : T) ∈ I := by rw [h]; trivial
    rw [TwoSidedIdeal.mem_mk'] at h1
    have := h1 1 1
    simp only [mul_one, hee] at this
    exact he this

theorem aw_exists_equiv_idem {T : Type*} [Ring T] [IsSimpleRing T] {e f : T}
    (he : e * e = e) (hf : f * f = f) (he0 : e ≠ 0) (hf0 : f ≠ 0)
    (hde : AWDivCorner e) (hdf : AWDivCorner f) :
    ∃ u v : T, e * u * f = u ∧ f * v * e = v ∧ u * v = e ∧ v * u = f := by
  have he' : ∀ x, e * (e * x) = e * x := fun x => by rw [← mul_assoc, he]
  have hf' : ∀ x, f * (f * x) = f * x := fun x => by rw [← mul_assoc, hf]
  obtain ⟨a, b, hab⟩ := aw_exists_sandwich_ne_zero he he0 hf0
  obtain ⟨c', hc', hc'c⟩ := hde (e * a * f * b * e) (by
      simp only [mul_assoc, he, he']) hab
  refine ⟨c' * (e * a * f), f * b * e, ?_, ?_, ?_, ?_⟩
  · rw [← hc']; simp only [mul_assoc, he', hf]
  · simp only [mul_assoc, he, hf']
  · rw [show c' * (e * a * f) * (f * b * e) = c' * (e * a * f * b * e) by
      simp only [mul_assoc, hf']]
    exact hc'c
  · set u := c' * (e * a * f)
    set v := f * b * e
    have huv : u * v = e := by
      rw [show u * v = c' * (e * a * f * b * e) by simp only [u, v, mul_assoc, hf']]
      exact hc'c
    have hve : v * e = v := by simp only [v, mul_assoc, he]
    have hfp : f * (v * u) * f = v * u := by
      simp only [u, v, mul_assoc, hf, hf']
    have hpp : v * u * (v * u) = v * u := by
      rw [show v * u * (v * u) = v * (u * v) * u by simp only [mul_assoc], huv, hve]
    have hp0 : v * u ≠ 0 := by
      intro h0; apply he0
      calc e = e * e := he.symm
        _ = u * v * (u * v) := by rw [huv]
        _ = u * (v * u) * v := by simp only [mul_assoc]
        _ = 0 := by rw [h0, mul_zero, zero_mul]
    obtain ⟨q, hq, hqp⟩ := hdf (v * u) hfp hp0
    calc v * u = f * (v * u) := by
          rw [← hfp]; simp only [mul_assoc, hf']
      _ = f := by rw [← hqp, mul_assoc, hpp]

theorem aw_corner_single {R : Type*} [Ring R] {n : Type*} [Fintype n] [DecidableEq n] (o : n)
    (y : Matrix n n R) (h : Matrix.single o o 1 * y * Matrix.single o o 1 = y) :
    y = Matrix.single o o (y o o) := by
  conv_lhs => rw [← h]
  rw [Matrix.single_mul_mul_single, one_mul, mul_one]

theorem aw_mul_apply_of_col {R : Type*} [Ring R] {n : Type*} [Fintype n] [DecidableEq n] (o : n)
    (x w : Matrix n n R) (h : x * Matrix.single o o 1 = x) (i j : n) :
    (x * w) i j = x i o * w o j := by
  conv_lhs => rw [← h]
  rw [Matrix.mul_assoc, Matrix.mul_apply, Finset.sum_eq_single o]
  · rw [Matrix.single_mul_apply_same, one_mul]
  · intro b _ hb; rw [Matrix.single_mul_apply_of_ne _ _ _ _ _ hb, mul_zero]
  · simp

theorem aw_matrix_iso_unique {D : Type v} {D' : Type w} [DivisionRing D] [DivisionRing D']
    {d d' : ℕ} (hd : 0 < d) (hd' : 0 < d')
    (φ : Matrix (Fin d) (Fin d) D ≃+* Matrix (Fin d') (Fin d') D') :
    d = d' ∧ Nonempty (D ≃+* D') := by
  classical
  have : Nonempty (Fin d') := ⟨⟨0, hd'⟩⟩
  set o' : Fin d' := ⟨0, hd'⟩
  set f : Matrix (Fin d') (Fin d') D' := Matrix.single o' o' 1 with hf_def
  have hf : f * f = f := by simp [f]
  have hf0 : f ≠ 0 := by
    intro h; have := congrFun (congrFun h o') o'; simp [f] at this
  have hdf : AWDivCorner f := aw_divCorner_single o'
  set E : Fin d → Matrix (Fin d) (Fin d) D := fun k => Matrix.single k k 1 with hE_def
  have hE : ∀ k, φ (E k) * φ (E k) = φ (E k) := by intro k; rw [← map_mul]; simp [E]
  have hE0 : ∀ k, φ (E k) ≠ 0 := by
    intro k h; rw [map_eq_zero_iff φ φ.injective] at h
    have := congrFun (congrFun h k) k; simp [E] at this
  have hEo : ∀ k l, k ≠ l → φ (E k) * φ (E l) = 0 := by
    intro k l hkl; rw [← map_mul]; simp only [E]
    rw [Matrix.single_mul_single_of_ne _ _ _ _ hkl, map_zero]
  have hEsum : ∑ k, φ (E k) = 1 := by rw [← map_sum]; simp [E, Matrix.sum_single_one]
  choose u v hu hv huv hvu using fun k => aw_exists_equiv_idem (hE k) hf (hE0 k) hf0
    (aw_divCorner_map φ (aw_divCorner_single k)) hdf
  have hfv : ∀ k, f * v k = v k := fun k => by
    rw [← hv k]; simp only [← mul_assoc, hf]
  have hve : ∀ k, v k * φ (E k) = v k := fun k => by
    rw [← hv k]; simp only [mul_assoc, hE]
  have heu : ∀ k, φ (E k) * u k = u k := fun k => by
    rw [← hu k]; simp only [← mul_assoc, hE]
  have huf : ∀ k, u k * f = u k := fun k => by
    rw [← hu k]; simp only [mul_assoc, hf]
  -- the size
  have hsize : d = d' := by
    let C : Matrix (Fin d') (Fin d) D' := Matrix.of fun i k => u k i o'
    let R : Matrix (Fin d) (Fin d') D' := Matrix.of fun k j => v k o' j
    have hRC : R * C = 1 := by
      ext k l
      have h1 : (R * C) k l = (v k * u l) o' o' := by
        simp [R, C, Matrix.mul_apply]
      rw [h1]
      by_cases hkl : k = l
      · subst hkl; rw [hvu]; simp [f]
      · have : v k * u l = 0 := by
          rw [← hve k, ← heu l, show v k * φ (E k) * (φ (E l) * u l)
            = v k * (φ (E k) * φ (E l)) * u l by simp only [mul_assoc], hEo k l hkl,
            mul_zero, zero_mul]
        rw [this]; simp [Matrix.one_apply_ne hkl]
    have hCR : C * R = 1 := by
      ext i j
      have h1 : (C * R) i j = (∑ k, u k * v k) i j := by
        rw [Matrix.sum_apply, Matrix.mul_apply]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [aw_mul_apply_of_col o' _ _ (huf k)]
        rfl
      rw [h1]
      simp only [huv, hEsum]
    exact (invariantBasisNumber_iff_matrix.1 inferInstance) d d' R C hRC hCR
  refine ⟨hsize, ?_⟩
  set k0 : Fin d := ⟨0, hd⟩
  let S : D → Matrix (Fin d) (Fin d) D := fun a => Matrix.single k0 k0 a
  let G : D → Matrix (Fin d') (Fin d') D' := fun a => v k0 * φ (S a) * u k0
  have hGc : ∀ a, f * G a * f = G a := fun a => by
    simp only [G]
    rw [show f * (v k0 * φ (S a) * u k0) * f = (f * v k0) * φ (S a) * (u k0 * f) by
      simp only [mul_assoc], hfv, huf]
  have hSE : ∀ a, S a * E k0 = S a := fun a => by
    simp only [S, E, Matrix.single_mul_single_same, mul_one]
  have hGm : ∀ a b, G (a * b) = G a * G b := fun a b => by
    simp only [G]
    rw [show v k0 * φ (S a) * u k0 * (v k0 * φ (S b) * u k0)
        = v k0 * (φ (S a) * (u k0 * v k0)) * φ (S b) * u k0 by simp only [mul_assoc],
      huv, ← map_mul, hSE, mul_assoc (v k0) (φ (S a)), ← map_mul]
    simp only [S, Matrix.single_mul_single_same]
  have hG1 : G 1 = f := by
    simp only [G]
    rw [show S 1 = E k0 from rfl, hve, hvu]
  have hprod : ∀ x y : Matrix (Fin d') (Fin d') D', f * x * f = x → f * y * f = y →
      (x * y) o' o' = x o' o' * y o' o' := by
    intro x y hx hy
    have h1 := aw_corner_single o' x hx
    have h2 := aw_corner_single o' y hy
    calc (x * y) o' o'
          = (Matrix.single o' o' (x o' o') * Matrix.single o' o' (y o' o')) o' o' := by
          rw [← h1, ← h2]
      _ = x o' o' * y o' o' := by rw [Matrix.single_mul_single_same, Matrix.single_apply_same]
  let g : D →+* D' :=
    { toFun := fun a => G a o' o'
      map_one' := by simp only [hG1, f, Matrix.single_apply_same]
      map_mul' := fun a b => by simp only [hGm]; exact hprod _ _ (hGc a) (hGc b)
      map_zero' := by simp [G, S]
      map_add' := fun a b => by simp [G, S, Matrix.single_add, mul_add, add_mul] }
  have hinj : Function.Injective g := g.injective
  have hsurj : Function.Surjective g := by
    intro c
    let x := u k0 * Matrix.single o' o' c * v k0
    have hx : E k0 * φ.symm x * E k0 = φ.symm x := by
      apply φ.injective
      simp only [map_mul, RingEquiv.apply_symm_apply, x]
      rw [show φ (E k0) * (u k0 * Matrix.single o' o' c * v k0) * φ (E k0)
          = (φ (E k0) * u k0) * Matrix.single o' o' c * (v k0 * φ (E k0)) by
          simp only [mul_assoc], heu, hve]
    refine ⟨φ.symm x k0 k0, ?_⟩
    have hw := aw_corner_single k0 (φ.symm x) hx
    show G (φ.symm x k0 k0) o' o' = c
    have : G (φ.symm x k0 k0) = Matrix.single o' o' c := by
      simp only [G]
      rw [show S (φ.symm x k0 k0) = φ.symm x from hw.symm, RingEquiv.apply_symm_apply]
      simp only [x]
      rw [show v k0 * (u k0 * Matrix.single o' o' c * v k0) * u k0
          = (v k0 * u k0) * Matrix.single o' o' c * (v k0 * u k0) by simp only [mul_assoc], hvu]
      simp [f]
    rw [this, Matrix.single_apply_same]
  exact ⟨RingEquiv.ofBijective g ⟨hinj, hsurj⟩⟩

theorem aw_central_idem_simple {T : Type*} [Ring T] [IsSimpleRing T] {c : T}
    (hc : ∀ x, c * x = x * c) (hcc : c * c = c) : c = 0 ∨ c = 1 := by
  let I : TwoSidedIdeal T := TwoSidedIdeal.mk' {x | c * x = x}
    (by simp)
    (by intro x y hx hy; simp only [Set.mem_ofPred_eq] at *; rw [mul_add, hx, hy])
    (by intro x hx; simp only [Set.mem_ofPred_eq] at *; rw [mul_neg, hx])
    (by intro x y hy; simp only [Set.mem_ofPred_eq] at *; rw [← mul_assoc, hc, mul_assoc, hy])
    (by intro x y hx; simp only [Set.mem_ofPred_eq] at *; rw [← mul_assoc, hx])
  rcases eq_bot_or_eq_top I with h | h
  · left
    have hcI : c ∈ I := by rw [TwoSidedIdeal.mem_mk']; exact hcc
    rw [h] at hcI; exact (TwoSidedIdeal.mem_bot _).1 hcI
  · right
    have h1 : (1 : T) ∈ I := by rw [h]; trivial
    rw [TwoSidedIdeal.mem_mk'] at h1
    simpa using h1

/-- A primitive central idempotent: a nonzero central idempotent that cannot be split by
any other central idempotent. -/
def AWPrimCentral {T : Type*} [Ring T] (c : T) : Prop :=
  (∀ x, c * x = x * c) ∧ c * c = c ∧ c ≠ 0 ∧
    ∀ c' : T, (∀ x, c' * x = x * c') → c' * c' = c' → c * c' = 0 ∨ c * c' = c

theorem aw_primCentral_map {T T' : Type*} [Ring T] [Ring T'] (φ : T ≃+* T') {c : T}
    (h : AWPrimCentral c) : AWPrimCentral (φ c) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨fun x => ?_, by rw [← map_mul, h2], by simpa using h3, fun c' hc' hcc' => ?_⟩
  · have := h1 (φ.symm x)
    apply φ.symm.injective
    simpa [map_mul] using this
  · have hc'' : ∀ x, φ.symm c' * x = x * φ.symm c' := fun x => by
      apply φ.injective; simpa [map_mul] using hc' (φ x)
    rcases h4 (φ.symm c') hc'' (by rw [← map_mul, hcc']) with h | h
    · left; have := congrArg φ h; simpa [map_mul] using this
    · right; have := congrArg φ h; simpa [map_mul] using this

theorem aw_pi_central_apply {ι : Type*} [DecidableEq ι] {A : ι → Type*} [∀ i, Ring (A i)]
    {c : Π i, A i} (hc : ∀ x, c * x = x * c) (k : ι) (y : A k) : c k * y = y * c k := by
  have := congrFun (hc (Pi.single k y)) k
  simpa using this

theorem aw_single_mul {ι : Type*} [DecidableEq ι] {A : ι → Type*} [∀ i, Ring (A i)]
    (j : ι) (y : Π i, A i) : Pi.single j (y j) = Pi.single j (1 : A j) * y := by
  ext k
  by_cases h : k = j
  · subst h; simp
  · simp [h]

theorem aw_primCentral_pi {ι : Type*} [DecidableEq ι] {A : ι → Type*} [∀ i, Ring (A i)]
    [∀ i, IsSimpleRing (A i)] (c : Π i, A i) :
    AWPrimCentral c ↔ ∃ i, c = Pi.single i 1 := by
  have hcomp : ∀ c' : Π i, A i, (∀ x, c' * x = x * c') → c' * c' = c' →
      ∀ k, c' k = 0 ∨ c' k = 1 :=
    fun c' hc' hcc' k => aw_central_idem_simple (aw_pi_central_apply hc' k) (congrFun hcc' k)
  have hsc : ∀ i, ∀ x : Π i, A i, Pi.single i (1 : A i) * x = x * Pi.single i 1 := by
    intro i x; ext k
    by_cases h : k = i
    · subst h; simp
    · simp [h]
  have hsi : ∀ i, Pi.single i (1 : A i) * Pi.single i 1 = Pi.single i 1 := by
    intro i; rw [← Pi.single_mul, one_mul]
  have hs0 : ∀ i, Pi.single i (1 : A i) ≠ 0 := by
    intro i h; have := congrFun h i; simp at this
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    obtain ⟨i, hi⟩ : ∃ i, c i ≠ 0 := by
      by_contra hne; push Not at hne; exact h3 (funext hne)
    have hci : c i = 1 := (hcomp c h1 h2 i).resolve_left hi
    refine ⟨i, ?_⟩
    have hcs : c * Pi.single i 1 = Pi.single i 1 := by
      rw [h1, ← aw_single_mul, hci]
    rcases h4 _ (hsc i) (hsi i) with h | h
    · exact absurd (hcs ▸ h) (hs0 i)
    · rw [← h, hcs]
  · rintro ⟨i, rfl⟩
    refine ⟨hsc i, hsi i, hs0 i, fun c' hc' hcc' => ?_⟩
    rw [← aw_single_mul]
    rcases hcomp c' hc' hcc' i with h | h
    · left; rw [h, Pi.single_zero]
    · right; rw [h]

theorem aw_block_equiv {ι κ : Type*} [DecidableEq ι] [DecidableEq κ] {A : ι → Type*}
    {B : κ → Type*} [∀ i, Ring (A i)] [∀ j, Ring (B j)] (f : (Π i, A i) ≃+* Π j, B j)
    (i : ι) (j : κ) (h : f (Pi.single i 1) = Pi.single j 1) : Nonempty (A i ≃+* B j) := by
  have h' : f.symm (Pi.single j 1) = Pi.single i 1 := by rw [← h, f.symm_apply_apply]
  exact ⟨{
    toFun := fun x => f (Pi.single i x) j
    invFun := fun y => f.symm (Pi.single j y) i
    left_inv := fun x => by
      simp only
      rw [aw_single_mul j, map_mul, h', f.symm_apply_apply, ← Pi.single_mul, one_mul,
        Pi.single_eq_same]
    right_inv := fun y => by
      simp only
      rw [aw_single_mul i, map_mul, h, f.apply_symm_apply, ← Pi.single_mul, one_mul,
        Pi.single_eq_same]
    map_mul' := fun x y => by
      rw [Pi.single_mul, map_mul]; rfl
    map_add' := fun x y => by
      rw [Pi.single_add, map_add]; rfl }⟩

theorem aw_pi_single_one_injective {ι : Type*} [DecidableEq ι] {M : ι → Type*}
    [∀ i, Ring (M i)] [∀ i, Nontrivial (M i)] (i i' : ι)
    (h : (Pi.single i (1 : M i) : Π i, M i) = Pi.single i' 1) : i = i' := by
  by_contra hne
  have := congrFun h i
  simp [Pi.single_eq_of_ne hne] at this

/-- **Artin-Wedderburn, existence.** If every module over a ring `R` is the sum of its simple
submodules, then `R` is isomorphic, as a ring, to a finite product of matrix rings
`M_{d_1}(D_1) × ⋯ × M_{d_n}(D_n)` with each `D_i` a division ring and each size `d_i ≥ 1`. -/
theorem semisimple_ring_iso_pi_matrix_divisionRing (R : Type u) [Ring R]
    (h : ∀ (M : Type u) [AddCommGroup M] [Module R M],
      sSup {N : Submodule R M | IsSimpleModule R N} = ⊤) :
    ∃ (n : ℕ) (D : Fin n → Type u) (d : Fin n → ℕ) (_ : ∀ i, DivisionRing (D i)),
      (∀ i, 0 < d i) ∧ Nonempty (R ≃+* Π i, Matrix (Fin (d i)) (Fin (d i)) (D i)) := by
  have : IsSemisimpleRing R := IsSemisimpleModule.of_sSup_simples_eq_top (h R)
  obtain ⟨n, D, d, _, hd, e⟩ := IsSemisimpleRing.exists_ringEquiv_pi_matrix_divisionRing R
  exact ⟨n, D, d, _, fun i => Nat.pos_of_ne_zero (hd i).out, e⟩

/-- **Artin-Wedderburn, uniqueness.** If a ring `R` is isomorphic to two products of matrix rings
over division rings, with every block size at least 1, then the two lists agree up to order:
they have the same number of blocks, and after reordering, matching blocks have the same size
and isomorphic division rings. -/
theorem artin_wedderburn_unique (R : Type u) [Ring R] {n m : ℕ}
    (D : Fin n → Type v) (D' : Fin m → Type w)
    [∀ i, DivisionRing (D i)] [∀ j, DivisionRing (D' j)]
    (d : Fin n → ℕ) (d' : Fin m → ℕ) (hd : ∀ i, 0 < d i) (hd' : ∀ j, 0 < d' j)
    (e : R ≃+* Π i, Matrix (Fin (d i)) (Fin (d i)) (D i))
    (e' : R ≃+* Π j, Matrix (Fin (d' j)) (Fin (d' j)) (D' j)) :
    ∃ σ : Fin n ≃ Fin m, ∀ i, d' (σ i) = d i ∧ Nonempty (D i ≃+* D' (σ i)) := by
  classical
  have : ∀ i, Nonempty (Fin (d i)) := fun i => ⟨⟨0, hd i⟩⟩
  have : ∀ j, Nonempty (Fin (d' j)) := fun j => ⟨⟨0, hd' j⟩⟩
  let f := e.symm.trans e'
  have hσ : ∀ i, ∃ j, f (Pi.single i 1) = Pi.single j 1 := fun i =>
    (aw_primCentral_pi _).1 (aw_primCentral_map f ((aw_primCentral_pi _).2 ⟨i, rfl⟩))
  have hτ : ∀ j, ∃ i, f.symm (Pi.single j 1) = Pi.single i 1 := fun j =>
    (aw_primCentral_pi _).1 (aw_primCentral_map f.symm ((aw_primCentral_pi _).2 ⟨j, rfl⟩))
  choose σ hσ using hσ
  choose τ hτ using hτ
  have h1 : ∀ i, τ (σ i) = i := by
    intro i; apply aw_pi_single_one_injective (M := fun i => Matrix (Fin (d i)) (Fin (d i)) (D i))
    rw [← hτ, ← hσ, f.symm_apply_apply]
  have h2 : ∀ j, σ (τ j) = j := by
    intro j; apply aw_pi_single_one_injective (M := fun j => Matrix (Fin (d' j)) (Fin (d' j)) (D' j))
    rw [← hσ, ← hτ, f.apply_symm_apply]
  refine ⟨⟨σ, τ, h1, h2⟩, fun i => ?_⟩
  obtain ⟨g⟩ := aw_block_equiv f i (σ i) (hσ i)
  obtain ⟨hdd, hD⟩ := aw_matrix_iso_unique (hd i) (hd' (σ i)) g
  exact ⟨hdd.symm, hD⟩

/-- **Molien-Wedderburn.** For a finite group `G`, the complex group algebra `ℂ[G]` is
isomorphic, as a complex algebra, to a finite product of full complex matrix algebras
`M_{d_1}(ℂ) × ⋯ × M_{d_s}(ℂ)`, and the group's size is the sum of the squared sizes:
`|G| = d_1² + ⋯ + d_s²`. -/
theorem complex_group_algebra_iso_pi_matrix (G : Type u) [Group G] [Fintype G] :
    ∃ (s : ℕ) (d : Fin s → ℕ), (∀ i, 0 < d i) ∧
      Nonempty (MonoidAlgebra ℂ G ≃ₐ[ℂ] Π i, Matrix (Fin (d i)) (Fin (d i)) ℂ) ∧
      ∑ i, d i ^ 2 = Fintype.card G := by
  have : NeZero (Nat.card G : ℂ) := ⟨by simp [Nat.card_eq_fintype_card]⟩
  have : FiniteDimensional ℂ (MonoidAlgebra ℂ G) := by
    exact Module.Finite.of_basis (MonoidAlgebra.basis G ℂ)
  obtain ⟨s, d, hd, ⟨e⟩⟩ :=
    IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed ℂ (MonoidAlgebra ℂ G)
  refine ⟨s, d, fun i => Nat.pos_of_ne_zero (hd i).out, ⟨e⟩, ?_⟩
  have h1 := e.toLinearEquiv.finrank_eq
  have h2 : Module.finrank ℂ (MonoidAlgebra ℂ G) = Fintype.card G := by
    rw [Module.finrank_eq_card_basis (MonoidAlgebra.basis G ℂ)]
  rw [h2, Module.finrank_pi_fintype] at h1
  simp only [Module.finrank_matrix, Fintype.card_fin, Module.finrank_self, mul_one] at h1
  rw [h1]; simp [sq]

-- C[S3] = C × C × M_2(C): 6 = 1 + 1 + 4.
example : 1 ^ 2 + 1 ^ 2 + 2 ^ 2 = 6 := by norm_num

-- Three blocks (three conjugacy classes) and dimension 6 force the sizes 1, 1, 2.
example : ∀ a ∈ Finset.Icc 1 2, ∀ b ∈ Finset.Icc a 2, ∀ c ∈ Finset.Icc b 2,
    a ^ 2 + b ^ 2 + c ^ 2 = 6 → (a, b, c) = (1, 1, 2) := by decide

-- The idempotent of the degree-2 character of S3 on the identity: (2/6) × 2 = 2/3.
example : (2 / 6 : ℚ) * 2 = 2 / 3 ∧ (2 / 6 : ℚ) * (-1) = -1 / 3 := by norm_num

-- R[Z/3] = R × C: x^3 - 1 = (x - 1)(x^2 + x + 1), and x^2 + x + 1 has discriminant -3.
example : (X - 1) * (X ^ 2 + X + 1) = (X ^ 3 - 1 : ℝ[X]) := by ring
example : (1 : ℤ) ^ 2 - 4 * 1 * 1 = -3 := by norm_num
example : 1 + 2 = 3 := by norm_num

-- Q[Z/4] = Q × Q × Q(i): x^4 - 1 = (x - 1)(x + 1)(x^2 + 1), and 4 = 1 + 1 + 2.
example : (X - 1) * (X + 1) * (X ^ 2 + 1) = (X ^ 4 - 1 : ℚ[X]) := by ring
example : 1 + 1 + 2 = 4 := by norm_num

-- R[Q8] = R^4 × H: 8 = 4 × 1 + 1 × 4, and the indicator (2 × 2 + 6 × (-2)) / 8 = -1.
example : 4 * 1 + 1 * 4 = 8 := by norm_num
example : ((2 * 2 + 6 * (-2)) / 8 : ℚ) = -1 := by norm_num

-- In Q8 exactly 2 members square to 1; in the tile group D4, 6 do.
example : (Finset.univ.filter (fun g : QuaternionGroup 2 => g ^ 2 = 1)).card = 2 := by decide
example : (Finset.univ.filter (fun g : DihedralGroup 4 => g ^ 2 = 1)).card = 6 := by decide

-- The upper triangular ring T: dimension 3 = 2 (for T/J) + 1 (for J).
example : 2 + 1 = 3 := by norm_num

#print axioms AWDivCorner
#print axioms aw_divCorner_single
#print axioms aw_divCorner_map
#print axioms aw_exists_sandwich_ne_zero
#print axioms aw_exists_equiv_idem
#print axioms aw_corner_single
#print axioms aw_mul_apply_of_col
#print axioms aw_matrix_iso_unique
#print axioms aw_central_idem_simple
#print axioms AWPrimCentral
#print axioms aw_primCentral_map
#print axioms aw_pi_central_apply
#print axioms aw_single_mul
#print axioms aw_primCentral_pi
#print axioms aw_block_equiv
#print axioms aw_pi_single_one_injective
#print axioms semisimple_ring_iso_pi_matrix_divisionRing
#print axioms artin_wedderburn_unique
#print axioms complex_group_algebra_iso_pi_matrix
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'AWDivCorner' does not depend on any axioms
'aw_divCorner_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'aw_divCorner_map' depends on axioms: [propext, Quot.sound]
'aw_exists_sandwich_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'aw_exists_equiv_idem' depends on axioms: [propext, Classical.choice, Quot.sound]
'aw_corner_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'aw_mul_apply_of_col' depends on axioms: [propext, Classical.choice, Quot.sound]
'aw_matrix_iso_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'aw_central_idem_simple' depends on axioms: [propext, Quot.sound]
'AWPrimCentral' does not depend on any axioms
'aw_primCentral_map' depends on axioms: [propext, Quot.sound]
'aw_pi_central_apply' does not depend on any axioms
'aw_single_mul' depends on axioms: [propext, Quot.sound]
'aw_primCentral_pi' depends on axioms: [propext, Classical.choice, Quot.sound]
'aw_block_equiv' depends on axioms: [propext, Classical.choice, Quot.sound]
'aw_pi_single_one_injective' depends on axioms: [propext]
'semisimple_ring_iso_pi_matrix_divisionRing' depends on axioms: [propext, Classical.choice, Quot.sound]
'artin_wedderburn_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'complex_group_algebra_iso_pi_matrix' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the card's numbers, so expect one to stop the run.
> - **Bigger search.** Change `product((-1, 0, 1), repeat=4)` to `product((-2, -1, 0, 1, 2), repeat=4)`. Guess first: does $`\mathbb{H}`$ gain a zero product? No: 624 × 624 tried, still 0 for $`Q_8`$, and 2432 for $`D_4`$.
> - **Drop the corner entry.** In `U`, replace $`E_{12}`$ = `[[0, 1], [0, 0]]` by the zero matrix, leaving the diagonal ring $`\mathbb{Q} \times \mathbb{Q}`$. Guess first: how many lines are kept? Two, (0, 1) and (1, 0): the line of (1, 0) now has a partner.
> - **A wrong character.** In `chis`, replace `sign` by `[1] * 6`. Guess first: do the idempotents still multiply to 0? No: two copies of the trivial idempotent multiply to itself, and road 3 stops the run.

---

## The usual mistake

> [!warning]
> **Reading the real or rational split off the complex character degrees.** Over $`\mathbb{C}`$, $`Q_8`$ and $`D_4`$ both give $`\mathbb{C}^4 \times M_2(\mathbb{C})`$. Over $`\mathbb{R}`$ they differ: the 4-dimensional piece of $`\mathbb{R}[Q_8]`$ has 0 zero products among 80 × 80 small elements, the piece of $`\mathbb{R}[D_4]`$ has 256. One is $`\mathbb{H}`$, the other $`M_2(\mathbb{R})`$. The indicator, −1 against 1, decides.
>
> - **Counting real roots as complex ones.** $`\mathbb{R}[\mathbb{Z}/3]`$ is not $`\mathbb{R}^3`$: $`x^3 - 1`$ has 1 real root, and the pair of complex roots makes one block $`\mathbb{C}`$.
> - **Calling a quotient the ring.** $`T/J`$ is $`\mathbb{Q} \times \mathbb{Q}`$, of dimension 2, but T has dimension 3, and the line of (1, 0) has 0 complements.
> - **Semisimple is not simple.** $`\mathbb{C}[S_3]`$ is semisimple with 3 blocks, so it has proper two-sided ideals. $`M_2(\mathbb{Q})`$ is simple: the two-sided ideal made by $`E_{12}`$ has dimension 4, the whole ring, against 1 in T.
> - **One block per member.** Blocks count conjugacy classes: 3 for the triangle, not 6.

---

## Where you meet it in real life

- **Symmetry in chemistry and physics.** The central idempotents $`e_i`$ are the "projection operators" that sort a molecule's states or vibrations by symmetry type, one block at a time.
- **Fourier analysis on groups.** The isomorphism $`\mathbb{C}[G] \cong \prod M_{d_i}(\mathbb{C})`$ is the group's Fourier transform: it turns convolution (the product in $`\mathbb{C}[G]`$) into block-by-block matrix products. For a cyclic group every block is 1 by 1, and it is the discrete Fourier transform.
- **Cyclic error-correcting codes.** A cyclic code is an ideal of $`F[x]/(x^n - 1)`$. When the field's characteristic does not divide n, this ring is a product of fields, one per irreducible factor of $`x^n - 1`$, and every cyclic code is a choice of factors.
- **Rotations in 3-D graphics.** The quaternions $`\mathbb{H}`$, a block of $`\mathbb{R}[Q_8]`$, store rotations of space: a unit quaternion q turns a vector v to $`q v \bar q`$, with no singular positions.

> **Say it back**
> A module is semisimple when it is a direct sum of simple modules; a ring is semisimple when it is, as a module over itself, and then all its modules are. Such a ring has finitely many pieces, so it is Artinian and Noetherian. Grouping like pieces and using Schur's lemma turns the ring's maps of itself into block-diagonal matrices over division rings, and $`\mathrm{End}_R(R) \cong R^{\mathrm{op}}`$ gives the ring back: a unique product of $`M_{n_i}(D_i)`$. Over $`\mathbb{C}`$ a group algebra splits into one matrix block per irreducible representation, so $`\mathbb{C}[S_3] = \mathbb{C} \times \mathbb{C} \times M_2(\mathbb{C})`$. Over smaller fields blocks merge and quaternions can appear, as in $`\mathbb{R}[Q_8] = \mathbb{R}^4 \times \mathbb{H}`$.

---

## What this builds on

- [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md): $`M_n(D)`$ is simple, and Schur's lemma makes the maps of a simple module a division ring.
- [Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md): left modules, and columns $`\mathbb{Q}^2`$ as a module over $`M_2(\mathbb{Q})`$.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): Maschke's theorem, which makes $`\mathbb{C}[G]`$ semisimple.
- [Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md): maps between irreducible pieces, and characters as traces.
- [Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md): the degrees 1, 1, 2 of $`S_3`$, and the shared table of $`Q_8`$ and $`D_4`$.
- [Composition series](../../03-Algebra/08-Groups/14-composition-series-and-jordan-holder.md): Jordan-Holder for groups, whose proof carries over to modules and fixes the pieces and their counts.

## Where this goes next

- [Division rings](04-division-rings-wedderburn-and-frobenius.md): the next card. Which $`D_i`$ can occur: every finite division ring is a field, and over $`\mathbb{R}`$ only $`\mathbb{R}`$, $`\mathbb{C}`$ and $`\mathbb{H}`$.
- [Morita equivalence](05-morita-equivalence.md): $`M_n(D)`$ and $`D`$ have the same modules, so a semisimple ring's modules depend only on its list of $`D_i`$.
- [Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md): the simple blocks over a field, grouped by their division ring, with $`\mathbb{H}`$ as the non-trivial class over $`\mathbb{R}`$.
- [The Jacobson radical](07-jacobson-radical.md): the part of a ring, like $`J`$ in T, that stops it being semisimple; an Artinian ring with radical 0 is semisimple.
- [Semiperfect rings and projective covers](10-semiperfect-rings-and-projective-covers.md): rings like T whose modules do not split but whose two columns still serve as building blocks.
- [Quivers and path algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/01-quivers-and-path-algebras.md): the start of representations of algebras, modules over finite-dimensional algebras that are not semisimple.
- [Rings with a polynomial identity](14-polynomial-identity-rings-and-amitsur-levitzki.md): every commutative ring satisfies xy - yx = 0, and the n by n matrices over a commutative ring satisfy the standard identity of degree 2n (Amitsur-Levitzki).
- [Von Neumann regular rings](17-von-neumann-regular-rings.md): every element a has a weak inverse y with aya = a, as in a matrix ring over a field, and these are exactly the rings over which every module is flat.
- [Skew group rings and crossed products](../13-Ring%20Constructions/03-skew-group-rings-and-crossed-products.md): let a group act on a ring and multiply g r = g(r) g, so that a Galois extension L/K with group G gives the full matrix ring M_n(K).
- [Global dimension](../13-Ring%20Constructions/08-global-dimension-of-rings.md): the longest projective resolution a module over a ring needs, 0 exactly for semisimple rings, 1 for hereditary rings such as Z, n for polynomials in n variables over a field, and infinite for Z/4.
- [Hochschild cohomology](../13-Ring%20Constructions/09-hochschild-cohomology.md): Ext over A tensor A^op measures an algebra against itself, with HH^0 the centre, HH^1 the outer derivations and HH^2 the first-order deformations.
- [Hopf algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/07-hopf-algebras-from-groups.md): algebras with a coproduct, a counit and an antipode, so that their modules can be tensored and dualised, as for a group algebra k[G] and the functions on a finite group.
- [Modules, comodules and integrals](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/09-modules-comodules-and-integrals-of-hopf-algebras.md): over a Hopf algebra, modules can be tensored and dualised, comodules are representations of the dual group, and a finite-dimensional Hopf algebra is semisimple exactly when an integral has nonzero counit (Maschke for Hopf algebras).

The question this card leaves open: when a ring is not semisimple, as T is not, how much of it is lost by dividing out its radical, and what structure is left?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Wedderburn, J. H. Maclagan. "On Hypercomplex Numbers." *Proceedings of the London Mathematical Society* s2-6 (1908): 77–118. [doi:10.1112/plms/s2-6.1.77](https://doi.org/10.1112/plms/s2-6.1.77). The structure theorem for finite-dimensional algebras over a field.
- Artin, Emil. "Zur Theorie der hyperkomplexen Zahlen." *Abhandlungen aus dem Mathematischen Seminar der Universität Hamburg* 5 (1927): 251–260. [doi:10.1007/BF02952526](https://doi.org/10.1007/BF02952526). The extension to rings with the chain condition.
- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Springer, 2001. [doi:10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Chapter 1: semisimple modules and rings, the theorem with uniqueness, and group algebras.
- Anderson, Frank W., and Kent R. Fuller. *Rings and Categories of Modules*, 2nd ed. Springer, 1992. [doi:10.1007/978-1-4612-4418-9](https://doi.org/10.1007/978-1-4612-4418-9). Sections 9 and 13: the equivalent forms of semisimple module, and the structure of semisimple rings.
- Serre, Jean-Pierre. *Linear Representations of Finite Groups*. Springer, 1977. [doi:10.1007/978-1-4684-9458-7](https://doi.org/10.1007/978-1-4684-9458-7). The decomposition of $`\mathbb{C}[G]`$ into matrix algebras, and representations over the real numbers.
