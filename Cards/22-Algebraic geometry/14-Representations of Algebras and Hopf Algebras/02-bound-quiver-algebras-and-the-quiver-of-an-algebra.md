# Bound quiver algebras: every basic finite-dimensional algebra over an algebraically closed field is a path algebra divided by relations, with one arrow from i to j for each independent extension between the simple modules

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → Bound quiver algebras

---

## General Overview

Take the group with two members, $`\{1, g\}`$ with $`g^2 = 1`$, and allow sums of them with coefficients in $`\mathbb{F}_2`$, the field with two elements 0 and 1, where $`1 + 1 = 0`$. The result is the **group algebra** $`\mathbb{F}_2[\mathbb{Z}/2]`$: four elements, $`0, 1, g, 1 + g`$, multiplied by expanding brackets. Put $`y = 1 + g`$. Then $`y^2 = 1 + 2g + g^2 = 1 + 0 + 1 = 0`$. A nonzero element squares to zero, so this algebra is not a product of fields, and Maschke's theorem fails, as it must when the field's characteristic 2 divides the group's size 2 ([Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md)).

Draw it as a picture. The algebra has one simple module (a module with no submodules except 0 and itself): $`\mathbb{F}_2`$ with $`g`$ acting as 1. Draw one dot for it. It has one independent element, $`y`$, that is "one layer deep" inside the part that kills the simple module. Draw one loop for it. Then record the one rule the loop obeys: going round twice gives zero. One dot, one loop, one relation. The **dual numbers** $`\mathbb{F}_2[x]/(x^2)`$ give exactly the same picture, and indeed $`x \mapsto y`$ is an isomorphism.

The same recipe works for the line $`1 \to 2 \to 3`$ with arrows $`a`$ and $`b`$, under the rule "$`b`$ after $`a`$ is zero". It describes a 5-dimensional algebra whose three building blocks, the indecomposable projective modules (the pieces the algebra splits into when it acts on itself), have dimensions 2, 2 and 1. This card shows that the recipe always works.

**Every basic finite-dimensional algebra over an algebraically closed field (basic: no building block repeated) is the path algebra of a quiver divided by relations made of paths of length two or more; the quiver is read off the algebra itself, with one dot for each simple module and, from dot i to dot j, one arrow for each independent way to glue the simple module at j underneath the simple module at i.**

**What kind of fact this is:** a definition (the quiver of an algebra, admissible ideal) and a theorem, Gabriel's structure theorem, proved on this card in Why it works. The arrow count by $`\mathrm{Ext}^1`$ is also proved here. The checks rebuild the quiver of six algebras from their multiplication tables alone, over $`\mathbb{F}_2`$ and $`\mathbb{F}_3`$, by exact arithmetic.

### The picture: three bound quivers

```mermaid
flowchart LR
    subgraph D["dual numbers, and F_2[Z/2]"]
        d1(("1")) -->|"α, with α² = 0"| d1
    end
    subgraph T["truncated F_2[x]/(x³)"]
        t1(("1")) -->|"α, with α³ = 0"| t1
    end
    subgraph H["bound A_3, dimension 5"]
        h1(("1")) -->|"a"| h2(("2")) -->|"b"| h3(("3"))
    end
```

The third quiver carries the relation $`ba = 0`$: travelling $`a`$ and then $`b`$ gives zero. Drop that relation and the same quiver gives the 6-dimensional algebra of lower triangular 3 by 3 matrices.

---

## The formula

Carried over, each in one line:

- A **finite-dimensional algebra** $`A`$ over a field $`k`$ is a ring that is also a finite-dimensional vector space over $`k`$, with the multiplication bilinear. Modules are left modules.
- A **quiver** $`Q`$ is a directed graph, loops and repeated arrows allowed. Its **path algebra** $`kQ`$ has the paths as a basis, the trivial path $`e_i`$ at each vertex included, and multiplies by joining paths. Paths are written right to left, as maps compose: $`ba`$ means $`a`$ first, then $`b`$ ([Quivers and path algebras](01-quivers-and-path-algebras.md)).
- The **arrow ideal** $`R`$ of $`kQ`$ is spanned by the paths of length at least 1, and $`R^\ell`$ by the paths of length at least $`\ell`$.
- $`J = J(A)`$ is the **Jacobson radical**: the elements that act as zero on every simple module. For a finite-dimensional algebra some power $`J^m`$ is 0, and $`A/J`$ is semisimple ([The Jacobson radical](../12-Noncommutative%20Rings/07-jacobson-radical.md)).
- An **idempotent** is an element with $`e^2 = e`$. Writing $`1 = e_1 + \dots + e_n`$ with orthogonal primitive idempotents splits $`A = Ae_1 \oplus \dots \oplus Ae_n`$ into indecomposable projective modules $`P_i = Ae_i`$, each the projective cover of the simple module $`S_i = Ae_i / Je_i`$ ([Semiperfect rings and projective covers](../12-Noncommutative%20Rings/10-semiperfect-rings-and-projective-covers.md)).
- $`A`$ is **basic** when no two of the $`P_i`$ are isomorphic. Every finite-dimensional algebra is Morita equivalent (has the same module category) to a basic one ([Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md)).
- $`\mathrm{Ext}^1_A(M, N)`$ is the space of extensions $`0 \to N \to E \to M \to 0`$, the ways to glue N underneath M ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md)).

New on this card, in words first. The **quiver of A**, written $`Q_A`$, has one vertex for each simple module and counts arrows by the radical's first layer. An ideal $`I`$ of $`kQ`$ is **admissible** when it contains every long enough path and each of its elements is a combination of paths of length 2 or more. A **bound quiver** is a pair $`(Q, I)`$, and $`kQ/I`$ is its **bound quiver algebra**.

```math
\#\{\text{arrows } i \to j \text{ in } Q_A\} \;=\; \dim_k e_j \,(J/J^2)\, e_i \;=\; \dim_k \mathrm{Ext}^1_A(S_i, S_j)
```

**Read it aloud:** the number of arrows from vertex i to vertex j is the dimension of the part of the radical's top layer that starts at i and ends at j, and that is also the number of independent ways to glue the simple at j underneath the simple at i.

```math
R^m \subseteq I \subseteq R^2 \ \text{ for some } m \ge 2 \qquad \text{(I is admissible)}
```

**Read it aloud:** the ideal of relations contains every path of length m or more, and every relation it contains is built from paths of length 2 or more.

```math
A \;\cong\; kQ_A / I, \qquad e_i \mapsto e_i, \quad \alpha \mapsto x_\alpha
```

**Read it aloud:** Gabriel's theorem. A basic finite-dimensional algebra over an algebraically closed field is the path algebra of its own quiver modulo an admissible ideal, by the map that sends each vertex to its idempotent and each arrow $`\alpha`$ to a chosen radical element $`x_\alpha`$.

In the example: $`\mathbb{F}_2[\mathbb{Z}/2]`$ has $`J = \{0, y\}`$, $`J^2 = 0`$, one vertex, one loop $`\alpha \mapsto y`$, and $`I = (\alpha^2) = R^2`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`\mathbb{F}_p`$, $`\mathbb{F}_4`$ | the field; the integers mod a prime p; the field with 4 elements | $`\mathbb{F}_2`$, and $`\mathbb{F}_3`$ for contrast | — |
| $`A`$, $`\dim A`$, $`M_2(k)`$ | the algebra; its dimension over $`k`$; the 2 by 2 matrices | $`\mathbb{F}_2[\mathbb{Z}/2]`$, 2; bound $`A_3`$, 5 | more paths survive the relations |
| $`J`$, $`J^\ell`$, $`R^\ell`$, $`m`$ | the radical; its powers; paths of length at least $`\ell`$; the first power of $`J`$ that is 0 | $`J = \{0, y\}`$, $`m = 2`$ | more radical layers, longer nonzero paths |
| $`A/J`$, $`M_{n_i}(D_i)`$ | the top layer; its pieces, matrix rings over division algebras | $`\mathbb{F}_2`$; $`\mathbb{F}_2^3`$ for bound $`A_3`$ | bigger $`n_i`$: not basic |
| $`e_i`$, $`n`$, $`E_{rc}`$ | orthogonal primitive idempotents adding to 1; their number; a matrix unit | $`e_1 = 1`$; $`e_i = E_{ii}`$ for bound $`A_3`$ | more vertices |
| $`S_i`$, $`P_i`$, $`c_l`$ | the simple module at i; its projective cover $`Ae_i`$; copies of $`S_l`$ in a layer | $`\dim P_i`$ = 2, 2, 1 for bound $`A_3`$ | longer projectives |
| $`Q`$, $`Q_A`$, $`kQ`$, $`R`$ | a quiver; the quiver read off A; its path algebra; the arrow ideal | one dot and one loop; $`kQ = k[\alpha]`$ | — |
| $`\alpha`$, $`a`$, $`b`$, $`x_\alpha`$ | arrows; the radical element chosen for $`\alpha`$ | $`x_\alpha = y`$; $`a\colon 1 \to 2`$, $`b\colon 2 \to 3`$ | more arrows, a bigger algebra |
| $`I`$ | the admissible ideal of relations | $`(\alpha^2)`$; $`(ba)`$ | more relations, a smaller algebra |
| $`\mathrm{Ext}^1(S_i, S_j)`$, $`\mathrm{Hom}`$, $`\chi_i`$, $`D`$ | gluings of $`S_j`$ under $`S_i`$; module maps; the number by which an element acts on $`S_i`$; the corner of a gluing | dimension 1 from $`S_1`$ to itself | each gluing is an arrow |
| $`\varphi`$ | Gabriel's map $`kQ_A \to A`$ | $`\alpha \mapsto y`$ | — |
| $`\mathbb{Z}/2`$, $`g`$, $`y`$, $`x`$ | the group with two members; its non-identity member; $`y = 1 + g`$; the variable of $`k[x]/(x^2)`$ | $`y^2 = 0`$ in characteristic 2; $`x \mapsto y`$ | — |

### When it holds

- **The field is algebraically closed, or at least A is split.** For a basic algebra, split means $`A/J`$ is a product of copies of $`k`$, so each simple module is one-dimensional and its only self-maps are scalars. The checks work over $`\mathbb{F}_2`$ and $`\mathbb{F}_3`$, which are not algebraically closed, with algebras that are split. Without it, the field with four elements $`\mathbb{F}_4`$, viewed as an algebra over $`\mathbb{F}_2`$, has one vertex and no arrows, so $`kQ = \mathbb{F}_2`$, of dimension 1, cannot map onto a 2-dimensional algebra.
- **A is basic.** The 2 by 2 matrices $`M_2(k)`$ have one simple module and $`J = 0`$, so the quiver is one dot, and $`kQ = k`$ has dimension 1 against 4. The theorem then describes the basic algebra Morita equivalent to A, which has the same modules.
- **A is finite-dimensional.** Then $`J`$ is nilpotent, which is what puts $`R^m`$ inside $`I`$. The polynomial ring $`k[x]`$ is the path algebra of one loop with no relations, yet its radical is 0, so reading its quiver from $`J/J^2`$ gives no loop at all.
- **The relations lie in $`R^2`$.** A relation with a vertex or arrow term rewrites the quiver: $`\mathbb{F}_2[x]/(x^2 - x)`$ looks like a loop, but the relation contains $`x`$ itself, and the true quiver has two vertices and no arrows.

---

## Why it works

### Step 0: read the algebra in layers

The radical $`J`$ is the part of A that every simple module ignores. It is nilpotent, so A is built in layers: the top $`A/J`$, then $`J/J^2`$, then $`J^2/J^3`$, down to $`J^{m-1}`$. The top gives the vertices. The second layer gives the arrows: its elements are the radical elements that are not products of shorter radical elements. Every deeper layer consists of products of second-layer elements, so it adds nothing new to the generators, only to the relations. A path algebra is the freest algebra with given vertices and arrows. So A is a quotient of it, and the kernel is the relations.

### Step 1: vertices from the top

Since A is finite-dimensional, $`A/J`$ is semisimple, and by Artin–Wedderburn it is a product of matrix rings $`M_{n_i}(D_i)`$ over division algebras $`D_i`$ ([Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md)). Over an algebraically closed field the only finite-dimensional division algebra is $`k`$ itself. Basic means every $`n_i = 1`$. So $`A/J = k \times \dots \times k`$, n copies, and each simple $`S_i`$ is one-dimensional.

The n idempotents of $`A/J`$ lift to orthogonal primitive idempotents $`e_1, \dots, e_n`$ of A adding to 1. These are the vertices. The checks find them by brute force: every idempotent of A, then the primitive ones, then a set of orthogonal ones adding up to 1.

### Step 2: arrows from the second layer, and why they count extensions

Split the second layer by the idempotents on both sides:

```math
J/J^2 = \bigoplus_{i, j} e_j \,(J/J^2)\, e_i
```

An element of $`e_j J e_i`$ starts at i, because $`e_i`$ multiplies first, and ends at j. Draw $`\dim e_j (J/J^2) e_i`$ arrows from i to j. For bound $`A_3`$ these spaces are spanned by $`a`$ (from 1 to 2) and $`b`$ (from 2 to 3).

Why this also counts $`\mathrm{Ext}^1(S_i, S_j)`$: the extensions come from maps into $`S_j`$ from the kernel $`Je_i`$ of $`P_i \to S_i`$, and such a map only sees the top layer $`Je_i / J^2 e_i`$ (proof in the fold).

<details>
<summary>Detailed proof: the arrow count equals the dimension of Ext¹</summary>

Start from the short exact sequence of the projective cover:

$`\displaystyle 0 \to Je_i \to Ae_i \to S_i \to 0`$

Apply $`\mathrm{Hom}_A(-, S_j)`$. Since $`Ae_i`$ is projective, the long exact sequence stops after one Ext term:

$`\displaystyle 0 \to \mathrm{Hom}(S_i, S_j) \to \mathrm{Hom}(Ae_i, S_j) \to \mathrm{Hom}(Je_i, S_j) \to \mathrm{Ext}^1(S_i, S_j) \to 0`$

A map out of $`Ae_i`$ is fixed by where it sends $`e_i`$, so $`\mathrm{Hom}(Ae_i, S_j) = e_i S_j`$, which is $`k`$ when $`i = j`$ and 0 otherwise. $`\mathrm{Hom}(S_i, S_j)`$ is the same, since the simples are one-dimensional and pairwise non-isomorphic. The first map is injective between spaces of equal dimension, so it is an isomorphism, and therefore $`\mathrm{Hom}(Je_i, S_j) \cong \mathrm{Ext}^1(S_i, S_j)`$.

$`J`$ kills $`S_j`$, so every map $`Je_i \to S_j`$ kills $`J^2 e_i`$ and factors through $`Je_i/J^2e_i`$. That module is killed by $`J`$, so it is a module over the semisimple $`A/J`$, a sum of simples $`\bigoplus_l S_l^{c_l}`$. Multiplying by $`e_l`$ picks out $`S_l`$'s copies: $`c_l = \dim e_l (Je_i/J^2e_i)`$. Each copy of $`S_j`$ gives one independent map. So

$`\displaystyle \dim \mathrm{Ext}^1(S_i, S_j) = \dim \mathrm{Hom}(Je_i/J^2e_i, S_j) = c_j = \dim e_j (J/J^2) e_i`$

The orientation is the one fixed on [Quivers and path algebras](01-quivers-and-path-algebras.md): an arrow $`i \to j`$ is a gluing with $`S_i`$ on top and $`S_j`$ underneath. On bound $`A_3`$, $`P_1`$ has top $`S_1`$ and, one layer down, $`S_2`$: that is the arrow $`a\colon 1 \to 2`$.

</details>

### Step 3: Gabriel's map from paths to the algebra

For each pair $`(i, j)`$, choose elements $`x_\alpha`$ in $`e_j J e_i`$ whose classes form a basis of $`e_j (J/J^2) e_i`$, one per arrow $`\alpha\colon i \to j`$. A path algebra is free: an algebra map out of $`kQ`$ is fixed by sending the $`e_i`$ to orthogonal idempotents adding to 1 and each arrow $`\alpha\colon i \to j`$ to an element sandwiched as $`e_j x e_i`$. Our choices meet those conditions, so there is one algebra map

```math
\varphi\colon kQ_A \to A, \qquad e_i \mapsto e_i, \quad \alpha \mapsto x_\alpha
```

**Read it aloud:** send each vertex to its idempotent and each arrow to its chosen radical element; a path goes to the product of its arrows' elements, in the same order.

### Step 4: the map is onto

By construction, $`J`$ equals the span of the $`x_\alpha`$ plus $`J^2`$. Multiply both sides by $`J`$: $`J^2`$ equals the span of the products $`x_\beta x_\alpha`$ plus $`J^3`$. Keep going. Each layer $`J^\ell / J^{\ell+1}`$ is spanned by images of paths of length $`\ell`$. Since $`J^m = 0`$, the chain stops, and $`J`$ is spanned by images of paths of length 1 to $`m - 1`$. Add the $`e_i`$, which span A modulo J. So $`\varphi`$ hits all of A.

The checks build $`\varphi`$ from the table and confirm that the images of all paths of length at most m span A: "onto: yes" for all six algebras.

### Step 5: the kernel is admissible

Let $`I = \ker \varphi`$.

- **$`R^m \subseteq I`$.** A path of length m goes to a product of m radical elements, which lies in $`J^m = 0`$.
- **$`I \subseteq R^2`$.** Take an element of I and split it as $`\sum c_i e_i + \sum d_\alpha \alpha + (\text{paths of length} \ge 2)`$. Apply $`\varphi`$ and read the result modulo $`J^2`$. The long paths vanish there. The $`e_i`$ are independent modulo J, and the $`x_\alpha`$ are independent in $`J/J^2`$. So every $`c_i`$ and $`d_\alpha`$ is 0, and the element lies in $`R^2`$.

So $`A \cong kQ_A/I`$ with I admissible. That is the theorem. The checks test both inclusions: paths of length m all go to 0, and the images of vertices and arrows stay independent modulo $`J^2`$.

### Step 6: the quiver is unique, the relations are not

Conversely, take any quiver Q and any admissible I. In $`kQ/I`$ the radical is $`R/I`$: it is nilpotent because $`R^m \subseteq I`$, and the quotient by it is $`k^n`$. Its square is $`(R^2 + I)/I = R^2/I`$, because $`I \subseteq R^2`$. So the second layer is $`R/R^2`$, spanned by the arrows. The quiver of $`kQ/I`$ is Q again. That is why the checks can compare: the quiver read from the table must equal the quiver the algebra was built from.

The ideal I depends on the choice of the $`x_\alpha`$. For $`\mathbb{F}_2[\mathbb{Z}/2]`$ there is no choice: the only nonzero element of J is $`y = 1 + g`$, and the check finds the loop sent to exactly that element, with $`y \cdot y = 0`$.

### Step 7: Nakayama algebras, the first family

A module is **uniserial** when its submodules form a single chain. A basic connected algebra whose indecomposable projective and injective modules are all uniserial is a **Nakayama algebra**. Their quivers are as simple as quivers get: in a split basic connected algebra, the projectives and injectives are uniserial exactly when at most one arrow leaves and at most one arrow enters each vertex. The connected quivers with that property are the line $`1 \to 2 \to \dots \to n`$ and the oriented cycle. Each projective $`P_i`$ is then a single path walking forward from i, cut off where a relation kills it, so the list of their dimensions describes the whole algebra (Assem, Simson and Skowroński, chapter V).

Four of the card's examples are Nakayama algebras:

| Algebra | Quiver | $`\dim P_i`$ |
| --- | --- | --- |
| dual numbers, $`\mathbb{F}_2[\mathbb{Z}/2]`$ | cycle of length 1 | 2 |
| $`\mathbb{F}_2[x]/(x^3)`$ | cycle of length 1 | 3 |
| lower triangular 3 by 3 | line of 3 | 3, 2, 1 |
| bound $`A_3`$, $`ba = 0`$ | line of 3 | 2, 2, 1 |

For bound $`A_3`$: $`P_1`$ is spanned by the paths leaving 1, namely $`e_1`$ and $`a`$ (since $`ba = 0`$). $`P_2`$ by $`e_2`$ and $`b`$. $`P_3`$ by $`e_3`$. Dimensions 2, 2 and 1, total 5.

---

## Worked numbers, by hand

On bound $`A_3`$: the lower triangular 3 by 3 matrices over $`\mathbb{F}_2`$, with every product that lands in the bottom-left corner set to 0. Basis: the matrix units $`E_{11}, E_{22}, E_{33}, E_{21}, E_{32}`$, where $`E_{rc}`$ has a single 1 in row r, column c.

| Step | Arithmetic | Value |
| --- | --- | --- |
| dimension | 3 diagonal units + 2 below the diagonal | 5 |
| radical J | units off the diagonal: $`E_{21}, E_{32}`$ | $`\dim J = 2`$ |
| $`J^2`$ | $`E_{32}E_{21} = E_{31}`$, which is forced to 0 | $`\dim J^2 = 0`$, so $`m = 2`$ |
| vertices | $`e_i = E_{ii}`$, $`A/J = \mathbb{F}_2^3`$ | 3 |
| arrows | $`E_{21} = e_2 E_{21} e_1`$: 1 to 2; $`E_{32}`$: 2 to 3 | $`a\colon 1 \to 2`$, $`b\colon 2 \to 3`$ |
| paths of $`1 \to 2 \to 3`$ | $`e_1, e_2, e_3, a, b, ba`$ | 6 |
| Gabriel's map | $`ba \mapsto E_{32}E_{21} = 0`$ | kernel dimension 1, $`I = (ba) = R^2`$ |
| projectives | paths leaving 1, 2, 3 that survive | $`\dim P_i`$ = 2, 2, 1 |
| check the sum | 2 + 2 + 1 | **5 = dim A** |

**Bound $`A_3`$ is $`k(1 \to 2 \to 3)/(ba)`$: three vertices, two arrows, one relation, dimension 5.** Allow the corner $`E_{31}`$ back and the relation disappears: dimension 6, projectives 3, 2, 1, the full path algebra.

The other examples, read the same way:

| Algebra over its field | $`\dim J^\ell`$, $`\ell = 1, 2, \dots`$ | Quiver | Relations |
| --- | --- | --- | --- |
| dual numbers $`\mathbb{F}_2[x]/(x^2)`$ | 1, 0 | one loop | $`\alpha^2`$ |
| $`\mathbb{F}_2[\mathbb{Z}/2]`$ | 1, 0 | one loop, $`\alpha \mapsto 1 + g`$ | $`\alpha^2`$ |
| $`\mathbb{F}_3[\mathbb{Z}/2]`$ | 0 | two vertices, no arrows | none: semisimple |
| truncated $`\mathbb{F}_2[x]/(x^3)`$ | 2, 1, 0 | one loop | $`\alpha^3`$ |

In characteristic 3 the group algebra splits into two copies of the field, as Maschke's theorem predicts once 3 does not divide 2.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Non-split: $`\mathbb{F}_4 = \mathbb{F}_2[t]/(t^2 + t + 1)`$ over $`\mathbb{F}_2`$ | 1 vertex, no arrows, $`kQ`$ of dimension 1; $`\varphi`$ onto: no | the simple module is 2-dimensional; its self-maps are $`\mathbb{F}_4`$, not $`\mathbb{F}_2`$ |
| A relation outside $`R^2`$: $`\mathbb{F}_2[x]/(x^2 - x)`$ read as a loop | $`J = 0`$: 2 vertices, no arrows, $`\dim P_i`$ = 1, 1 | $`x`$ is an idempotent, not a radical element; the algebra is $`\mathbb{F}_2 \times \mathbb{F}_2`$ |
| Forgetting the relations: one loop, $`I = 0`$ | 10 paths of length at most 9, and one more each step | $`k[\alpha]`$ is infinite-dimensional; $`R^m \subseteq I`$ fails |
| Arrows read from J, not $`J/J^2`$, on the triangular algebra | 3 arrows, path algebra of dimension 7, not 6 | $`E_{31} = E_{32}E_{21}`$ is a product, so it is a path, not an arrow |

---

## Code, from first principles, and it actually runs

The code knows nothing about quivers in advance. An algebra is given only by its multiplication table on a basis over $`\mathbb{F}_p`$: either a polynomial ring modulo one polynomial, or a span of matrix units. Four independent roads must agree. Road 1 lists the paths of the stated bound quiver that avoid its zero relations and counts them by starting vertex. Road 2 reads the quiver from the table alone: the radical by the units test of [The Jacobson radical](../12-Noncommutative%20Rings/07-jacobson-radical.md) (an element is in J exactly when 1 minus any multiple of it is invertible), its powers, the primitive idempotents by search, and the arrow counts $`\dim e_j J e_i - \dim e_j J^2 e_i`$. Road 2 must match road 1's quiver and projective dimensions under some relabelling of the vertices. Road 3 is Gabriel's map itself, built from road 2's chosen radical elements: it must be onto, its kernel must lie in $`R^2`$, and it must kill $`R^m`$. Road 4 counts $`\mathrm{Ext}^1(S_i, S_j)`$ without $`J^2`$: each element u acts on $`S_i`$ as a number $`\chi_i(u)`$, a gluing's corner is a linear map D from A to k with $`D(uv) = \chi_j(u) D(v) + D(u) \chi_i(v)`$, and the multiples of $`\chi_j - \chi_i`$ are split. The count must equal road 2's arrows.

### Python

```python
# Bound quiver algebras -- the check behind the card.  Standard library only.  An algebra is a multiplication
# table on a basis over F_p.  Road 1 counts the paths of a quiver that avoid the zero relations.  Road 2 reads
# the quiver off the table alone: the radical J by the units test, J^2, primitive idempotents e_i, arrows
# i -> j = dim e_j J e_i - dim e_j J^2 e_i.  Road 3 is Gabriel's map from paths to the algebra: onto, with
# kernel inside R^2.  Road 4 counts Ext^1(S_i, S_j) as derivations modulo inner ones, never using J^2.
from itertools import product, permutations

def echelon(vs, p):                       # independent rows spanning vs, mod p
    rows = []
    for v in vs:
        v = [x % p for x in v]
        for r in rows:
            k = next(i for i, x in enumerate(r) if x)
            v = [(a - v[k] * b) % p for a, b in zip(v, r)]
        if any(v):
            k = next(i for i, x in enumerate(v) if x)
            rows.append([x * pow(v[k], p - 2, p) % p for x in v])
    return rows

dim = lambda vs, p: len(echelon(vs, p))
def mul(A, u, v):                         # product of two elements, by the table
    p, n, T, _ = A
    return [sum(a * b * T[i][j][k] for (i, a), (j, b) in product(enumerate(u), enumerate(v)) if a and b) % p for k in range(n)]

def poly(p, f):                           # F_p[x]/(f), f monic, constant term first
    d = len(f) - 1
    def red(k):                           # remainder of x^k, as d coefficients
        c = [int(i == k) for i in range(max(k + 1, d))]
        for top in range(len(c) - 1, d - 1, -1):
            a = c[top]
            for i in range(d + 1):
                c[top - d + i] -= a * f[i]
        return [x % p for x in c[:d]]
    return (p, d, [[red(i + j) for j in range(d)] for i in range(d)], red(0))

def units(p, us):                         # span of matrix units E_ab, (a, b) in us
    prod = lambda u, v: [int(u[1] == v[0] and w == (u[0], v[1])) for w in us]   # E_ab E_cd = E_ad if b = c, or dropped
    return (p, len(us), [[prod(u, v) for v in us] for u in us], [int(a == b) for a, b in us])

def paths(nv, arrows, rels, top):         # road 1: paths of length <= top, no relation inside
    bad = lambda w: any(w[k:k + len(r)] == r for r in rels for k in range(len(w) - len(r) + 1))
    out, front = [], [(i, i, ()) for i in range(nv)]
    while front:
        out += front
        front = [(s, arrows[a][1], w + (a,)) for s, t, w in front for a in range(len(arrows))
                 if arrows[a][0] == t and len(w) < top and not bad(w + (a,))]
    return out

def read(A):                              # roads 2 and 3, from the table alone
    p, n, T, one = A
    els = [list(x) for x in product(range(p), repeat=n)]
    basis = [[int(i == k) for i in range(n)] for k in range(n)]
    seen = {}
    unit = lambda x: seen.setdefault(tuple(x), dim([mul(A, x, b) for b in basis], p) == n)
    J = echelon([x for x in els if all(unit([(o - y) % p for o, y in zip(one, mul(A, r, x))])
                                       for r in els)], p)
    pw = [J]
    while pw[-1]:
        pw.append(echelon([mul(A, a, b) for a in J for b in pw[-1]], p))
    J2, m = (pw[1] if len(pw) > 1 else []), len(pw)
    idem = [e for e in els if any(e) and mul(A, e, e) == e]
    prim = [e for e in idem if not any(f != e and mul(A, e, f) == f == mul(A, f, e) for f in idem)]
    def complete(ch):                     # orthogonal primitive idempotents adding up to 1
        if [sum(c) % p for c in zip(*ch)] == one:
            return ch
        for f in prim:
            r = all(not any(mul(A, f, c) + mul(A, c, f)) for c in ch) and complete(ch + [f])
            if r:
                return r
    E = complete([])
    side, nv = (lambda X, i, j: [mul(A, mul(A, E[j], x), E[i]) for x in X]), len(E)
    Q = [[dim(side(J, i, j), p) - dim(side(J2, i, j), p) for j in range(nv)] for i in range(nv)]
    P = [dim([mul(A, b, e) for b in basis], p) for e in E]
    chi = [[next((c for c in range(p) if dim(J + [[(x - c * y) % p for x, y in zip(mul(A, u, e), e)]], p) == len(J)), None)
            for u in basis] for e in E]               # road 4: u acts on S_i as the number chi_i(u), if split
    ext = None if None in sum(chi, []) else [[n - dim([[T[a][b][w] - chi[j][a] * (w == b) - chi[i][b] * (w == a) for w in range(n)]
          for a, b in product(range(n), repeat=2)], p) - (chi[i] != chi[j]) for j in range(nv)] for i in range(nv)]
    arr = []                              # Gabriel: lift a basis of each e_j (J/J^2) e_i
    for i, j in product(range(nv), repeat=2):
        base = side(J2, i, j)
        for c in side(J, i, j):
            if dim(base + [c], p) > dim(base, p):
                base, arr = base + [c], arr + [(i, j, c)]
    walks, front = [], [(i, E[i], 0) for i in range(nv)]
    while front:
        walks += front
        front = [(j, mul(A, c, v), L + 1) for t, v, L in front for i, j, c in arr if i == t and L < m]
    vals, low = [v for _, v, _ in walks], [v for _, v, L in walks if L <= 1]
    return dict(n=n, pw=[len(x) for x in pw], Q=Q, P=P, arr=arr, m=m, walks=len(walks), ext=ext,
                onto=dim(vals, p) == n, ker=len(vals) - dim(vals, p), inR2=dim(low + J2, p) == len(low) + len(J2),
                top=all(not any(v) for _, v, L in walks if L == m))

yn = lambda b: "yes" if b else "no"
fmt = lambda Q: " ".join(f"{i + 1}->{j + 1}" for i, j in product(range(len(Q)), repeat=2) for _ in range(Q[i][j])) or "none"
def report(name, A, given=None):
    r = read(A)
    Q, P, sig, d1 = r["Q"], r["P"], None, None
    if given:
        nv, arrows, rels = given
        ps = paths(nv, arrows, rels, 9)
        d1, P1 = len(ps), [sum(1 for s, _, _ in ps if s == i) for i in range(nv)]
        adj = [[arrows.count((i, j)) for j in range(nv)] for i in range(nv)]
        sig = next((s for s in permutations(range(nv)) if nv == len(P)
                    and all(Q[s[i]][s[j]] == adj[i][j] and P[s[i]] == P1[i]
                            for i in range(nv) for j in range(nv))), None)
        Q, P = (adj, P1) if sig else (Q, P)
    o = sig or range(len(P))                  # road 2 vertex sig[i] is road 1 vertex i
    print(f"{name}: dim {r['n']}, dim J^k for k = 1, 2, ...: {r['pw']}, vertices {len(P)}, arrows {fmt(Q)}, dim P_i {P}")
    if given: print(f"  road 1, paths of the bound quiver: {d1}, by start {P1}; same quiver: {yn(sig)}")
    if r["ext"]: print(f"  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: {fmt([[r['ext'][s][t] for t in o] for s in o])}; "
                       f"same as road 2: {yn(r['ext'] == r['Q'])}")
    print(f"  Gabriel map on paths of length <= {r['m']}: paths {r['walks']}, onto: {yn(r['onto'])}, "
          f"kernel dim {r['ker']}, kernel inside R^2: {yn(r['inR2'])}, R^{r['m']} sent to 0: {yn(r['top'])}")
    return r, sig, d1

LOOP, A3, U = [(0, 0)], [(0, 1), (1, 2)], [(1, 1), (2, 2), (3, 3), (2, 1), (3, 2)]
ex = [("dual numbers F_2[x]/(x^2)", poly(2, [0, 0, 1]), (1, LOOP, [(0, 0)])),
      ("group algebra F_2[Z/2]", poly(2, [1, 0, 1]), (1, LOOP, [(0, 0)])),
      ("group algebra F_3[Z/2]", poly(3, [2, 0, 1]), (2, [], [])),
      ("truncated F_2[x]/(x^3)", poly(2, [0, 0, 0, 1]), (1, LOOP, [(0, 0, 0)])),
      ("triangular 3 by 3, F_2", units(2, U + [(3, 1)]), (3, A3, [])),
      ("bound A_3, ba = 0, F_2", units(2, U), (3, A3, [(0, 1)]))]
res = [report(*e) for e in ex]
y = res[1][0]["arr"][0][2]
print(f"F_2[Z/2]: the loop goes to y = {y} (1 + g), and y*y = {mul(ex[1][1], y, y)}")
f4 = report("mistake 1, F_4 = F_2[t]/(t^2 + t + 1) over F_2", poly(2, [1, 1, 1]), (1, [], []))[0]
sp = report("mistake 2, F_2[x]/(x^2 - x)", poly(2, [0, 1, 1]))[0]
loop, wide = len(paths(1, LOOP, [], 9)), len(paths(3, A3 + [(0, 2)], [], 9))
print(f"mistake 3, one loop with I = 0: paths of length <= 9: {loop}, and one more each step")
print(f"mistake 4, arrows read from J, not J/J^2: {res[4][0]['pw'][0]} arrows, "
      f"path algebra dim {wide}, not {res[4][0]['n']}")
assert all(sig and d1 == r["n"] for r, sig, d1 in res)         # road 1 against road 2
assert all(r["ext"] == r["Q"] for r, _, _ in res) and sp["ext"] == sp["Q"]   # road 4 against road 2
assert all(r["onto"] and r["inR2"] and r["top"] for r, _, _ in res)   # road 3: Gabriel's map
assert [r[0]["ker"] for r in res] == [1, 1, 0, 1, 0, 1]        # one relation, or none
assert res[5][0]["P"] in ([2, 2, 1], [1, 2, 2]) and res[2][0]["pw"] == [0] and y == [1, 1]
assert len(f4["P"]) == 1 and f4["n"] == 2 and not f4["onto"]  # not split: theorem fails
assert len(sp["P"]) == 2 and sp["Q"] == [[0, 0], [0, 0]] and loop == 10 and wide == 7
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
dual numbers F_2[x]/(x^2): dim 2, dim J^k for k = 1, 2, ...: [1, 0], vertices 1, arrows 1->1, dim P_i [2]
  road 1, paths of the bound quiver: 2, by start [2]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->1; same as road 2: yes
  Gabriel map on paths of length <= 2: paths 3, onto: yes, kernel dim 1, kernel inside R^2: yes, R^2 sent to 0: yes
group algebra F_2[Z/2]: dim 2, dim J^k for k = 1, 2, ...: [1, 0], vertices 1, arrows 1->1, dim P_i [2]
  road 1, paths of the bound quiver: 2, by start [2]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->1; same as road 2: yes
  Gabriel map on paths of length <= 2: paths 3, onto: yes, kernel dim 1, kernel inside R^2: yes, R^2 sent to 0: yes
group algebra F_3[Z/2]: dim 2, dim J^k for k = 1, 2, ...: [0], vertices 2, arrows none, dim P_i [1, 1]
  road 1, paths of the bound quiver: 2, by start [1, 1]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: none; same as road 2: yes
  Gabriel map on paths of length <= 1: paths 2, onto: yes, kernel dim 0, kernel inside R^2: yes, R^1 sent to 0: yes
truncated F_2[x]/(x^3): dim 3, dim J^k for k = 1, 2, ...: [2, 1, 0], vertices 1, arrows 1->1, dim P_i [3]
  road 1, paths of the bound quiver: 3, by start [3]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->1; same as road 2: yes
  Gabriel map on paths of length <= 3: paths 4, onto: yes, kernel dim 1, kernel inside R^2: yes, R^3 sent to 0: yes
triangular 3 by 3, F_2: dim 6, dim J^k for k = 1, 2, ...: [3, 1, 0], vertices 3, arrows 1->2 2->3, dim P_i [3, 2, 1]
  road 1, paths of the bound quiver: 6, by start [3, 2, 1]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->2 2->3; same as road 2: yes
  Gabriel map on paths of length <= 3: paths 6, onto: yes, kernel dim 0, kernel inside R^2: yes, R^3 sent to 0: yes
bound A_3, ba = 0, F_2: dim 5, dim J^k for k = 1, 2, ...: [2, 0], vertices 3, arrows 1->2 2->3, dim P_i [2, 2, 1]
  road 1, paths of the bound quiver: 5, by start [2, 2, 1]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->2 2->3; same as road 2: yes
  Gabriel map on paths of length <= 2: paths 6, onto: yes, kernel dim 1, kernel inside R^2: yes, R^2 sent to 0: yes
F_2[Z/2]: the loop goes to y = [1, 1] (1 + g), and y*y = [0, 0]
mistake 1, F_4 = F_2[t]/(t^2 + t + 1) over F_2: dim 2, dim J^k for k = 1, 2, ...: [0], vertices 1, arrows none, dim P_i [2]
  road 1, paths of the bound quiver: 1, by start [1]; same quiver: no
  Gabriel map on paths of length <= 1: paths 1, onto: no, kernel dim 0, kernel inside R^2: yes, R^1 sent to 0: yes
mistake 2, F_2[x]/(x^2 - x): dim 2, dim J^k for k = 1, 2, ...: [0], vertices 2, arrows none, dim P_i [1, 1]
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: none; same as road 2: yes
  Gabriel map on paths of length <= 1: paths 2, onto: yes, kernel dim 0, kernel inside R^2: yes, R^1 sent to 0: yes
mistake 3, one loop with I = 0: paths of length <= 9: 10, and one more each step
mistake 4, arrows read from J, not J/J^2: 3 arrows, path algebra dim 7, not 6
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Bound quiver algebras -- the same check as the Python, in Rust.  No crates.  Road 1 counts
// paths; road 2 reads the quiver off the multiplication table alone (J by the units test, J^2,
// primitive idempotents); road 3 is Gabriel's map from paths onto the algebra; road 4 counts
// Ext^1(S_i, S_j) as derivations modulo inner ones, never using J^2.
use std::collections::HashMap;
type V = Vec<i64>;
struct Alg { p: i64, n: usize, t: Vec<Vec<V>>, one: V }
struct Read { n: usize, pw: Vec<usize>, q: Vec<Vec<usize>>, pd: Vec<usize>, arr: Vec<(usize, usize, V)>,
              m: usize, walks: usize, onto: bool, ker: usize, inr2: bool, top: bool, ext: Option<Vec<Vec<usize>>> }
fn inv(a: i64, p: i64) -> i64 { let mut r = 1; for _ in 0..p - 2 { r = r * a % p } r }
fn echelon(vs: &[V], p: i64) -> Vec<V> {           // independent rows spanning vs, mod p
    let mut rows: Vec<V> = Vec::new();
    for v0 in vs {
        let mut v: V = v0.iter().map(|x| x.rem_euclid(p)).collect();
        for r in &rows {
            let c = v[r.iter().position(|&x| x != 0).unwrap()];
            v = v.iter().zip(r).map(|(a, b)| (a - c * b).rem_euclid(p)).collect();
        }
        if let Some(k) = v.iter().position(|&x| x != 0) { let i = inv(v[k], p); rows.push(v.iter().map(|x| x * i % p).collect()) }
    }
    rows
}
fn dim(vs: &[V], p: i64) -> usize { echelon(vs, p).len() }
fn mul(a: &Alg, u: &V, v: &V) -> V {               // product of two elements, by the table
    let mut out = vec![0i64; a.n];
    for (i, x) in u.iter().enumerate() { for (j, y) in v.iter().enumerate() {
        if *x != 0 && *y != 0 { for (k, c) in a.t[i][j].iter().enumerate() { out[k] += x * y * c } }
    } }
    out.iter().map(|x| x.rem_euclid(a.p)).collect()
}
fn poly(p: i64, f: &[i64]) -> Alg {                 // F_p[x]/(f), f monic, constant term first
    let d = f.len() - 1;
    let red = |k: usize| -> V {
        let mut c: V = (0..(k + 1).max(d)).map(|i| (i == k) as i64).collect();
        for top in (d..c.len()).rev() { let a = c[top]; for i in 0..=d { c[top - d + i] -= a * f[i] } }
        c[..d].iter().map(|x| x.rem_euclid(p)).collect()
    };
    let t = (0..d).map(|i| (0..d).map(|j| red(i + j)).collect()).collect();
    Alg { p, n: d, t, one: red(0) }
}
fn units(p: i64, us: &[(i32, i32)]) -> Alg {         // span of matrix units E_ab, (a, b) in us
    let prod = |u: (i32, i32), v: (i32, i32)| -> V { us.iter().map(|&w| (u.1 == v.0 && w == (u.0, v.1)) as i64).collect() };
    let t = us.iter().map(|&u| us.iter().map(|&v| prod(u, v)).collect()).collect();
    Alg { p, n: us.len(), t, one: us.iter().map(|&(a, b)| (a == b) as i64).collect() }
}
fn paths(nv: usize, arrows: &[(usize, usize)], rels: &[Vec<usize>], top: usize) -> Vec<(usize, usize, Vec<usize>)> {
    let bad = |w: &Vec<usize>| rels.iter().any(|r| r.len() <= w.len() && w.windows(r.len()).any(|x| x == &r[..]));
    let (mut out, mut front): (Vec<(usize, usize, Vec<usize>)>, Vec<_>) = (vec![], (0..nv).map(|i| (i, i, vec![])).collect());
    while !front.is_empty() {
        let mut next = vec![]; for (s, t, w) in &front { for (a, &(sa, ta)) in arrows.iter().enumerate() {
            let mut nw = w.clone(); nw.push(a);
            if sa == *t && w.len() < top && !bad(&nw) { next.push((*s, ta, nw)) }
        } }
        out.extend(front); front = next;
    }
    out
}
fn complete(a: &Alg, prim: &[V], ch: Vec<V>) -> Option<Vec<V>> {   // orthogonal, adding up to 1
    if !ch.is_empty() && (0..a.n).map(|k| ch.iter().map(|c| c[k]).sum::<i64>() % a.p).collect::<V>() == a.one { return Some(ch) }
    for f in prim {
        if ch.iter().all(|c| mul(a, f, c).iter().chain(mul(a, c, f).iter()).all(|&x| x == 0)) {
            let mut nc = ch.clone(); nc.push(f.clone());
            if let Some(r) = complete(a, prim, nc) { return Some(r) }
        }
    }
    None
}
fn read(a: &Alg) -> Read {                          // roads 2 and 3, from the table alone
    let (p, n) = (a.p, a.n);
    let els: Vec<V> = (0..p.pow(n as u32)).map(|x| (0..n).map(|k| x / p.pow((n - 1 - k) as u32) % p).collect()).collect();
    let basis: Vec<V> = (0..n).map(|k| (0..n).map(|i| (i == k) as i64).collect()).collect();
    let mut seen: HashMap<V, bool> = HashMap::new();
    let mut unit = |x: V| -> bool { let d = dim(&basis.iter().map(|b| mul(a, &x, b)).collect::<Vec<V>>(), p) == n;
                                    *seen.entry(x).or_insert(d) };
    let jall: Vec<V> = els.iter().filter(|x| els.iter().all(|r| {
        let rx = mul(a, r, x); unit(a.one.iter().zip(&rx).map(|(o, y)| (o - y).rem_euclid(p)).collect()) }))
        .cloned().collect();
    let j = echelon(&jall, p);
    let mut pw = vec![j.clone()];
    while !pw.last().unwrap().is_empty() { let last = pw.last().unwrap(); pw.push(echelon(&j.iter().flat_map(|x| last.iter().map(move |y| mul(a, x, y))).collect::<Vec<V>>(), p)) }
    let (j2, m) = (if pw.len() > 1 { pw[1].clone() } else { vec![] }, pw.len());
    let idem: Vec<V> = els.iter().filter(|e| e.iter().any(|&x| x != 0) && mul(a, e, e) == **e).cloned().collect();
    let prim: Vec<V> = idem.iter().filter(|e| !idem.iter().any(|f| f != *e && mul(a, e, f) == *f && mul(a, f, e) == *f))
        .cloned().collect();
    let e = complete(a, &prim, vec![]).unwrap();
    let (side, nv) = (|x: &[V], i: usize, jj: usize| -> Vec<V> { x.iter().map(|y| mul(a, &mul(a, &e[jj], y), &e[i])).collect() }, e.len());
    let q: Vec<Vec<usize>> = (0..nv).map(|i| (0..nv).map(|jj| dim(&side(&j, i, jj), p) - dim(&side(&j2, i, jj), p)).collect()).collect();
    let pd: Vec<usize> = e.iter().map(|ei| dim(&basis.iter().map(|b| mul(a, b, ei)).collect::<Vec<V>>(), p)).collect();
    let chi: Vec<Vec<Option<i64>>> = e.iter().map(|ei| basis.iter().map(|u| (0..p).find(|&c| {   // road 4: u acts on S_i as chi_i(u)
        let mut w = j.clone(); w.push(mul(a, u, ei).iter().zip(ei).map(|(x, y)| x - c * y).collect()); dim(&w, p) == j.len() })).collect()).collect();
    let ext = if chi.iter().flatten().any(|c| c.is_none()) { None } else { Some((0..nv).map(|i| (0..nv).map(|jj| n + (chi[i] == chi[jj]) as usize - 1
        - dim(&(0..n * n).map(|ab| (0..n).map(|w| a.t[ab / n][ab % n][w] - chi[jj][ab / n].unwrap() * (w == ab % n) as i64
        - chi[i][ab % n].unwrap() * (w == ab / n) as i64).collect()).collect::<Vec<V>>(), p)).collect()).collect()) };
    let mut arr: Vec<(usize, usize, V)> = vec![];    // Gabriel: lift a basis of each e_j (J/J^2) e_i
    for i in 0..nv { for jj in 0..nv {
        let mut base = side(&j2, i, jj);
        for c in side(&j, i, jj) {
            let mut nb = base.clone(); nb.push(c.clone());
            if dim(&nb, p) > dim(&base, p) { base = nb; arr.push((i, jj, c)) }
        }
    } }
    let (mut walks, mut front): (Vec<(usize, V, usize)>, Vec<(usize, V, usize)>) = (vec![], (0..nv).map(|i| (i, e[i].clone(), 0)).collect());
    while !front.is_empty() {
        let mut next = vec![];
        for (t, v, l) in &front { for (i, jj, c) in &arr { if i == t && *l < m { next.push((*jj, mul(a, c, v), l + 1)) } } }
        walks.extend(front); front = next;
    }
    let (vals, low): (Vec<V>, Vec<V>) = (walks.iter().map(|w| w.1.clone()).collect(), walks.iter().filter(|w| w.2 <= 1).map(|w| w.1.clone()).collect());
    let dv = dim(&vals, p);
    Read { n, pw: pw.iter().map(|x| x.len()).collect(), q, pd, arr, m, walks: walks.len(), onto: dv == n,
           ker: vals.len() - dv, inr2: dim(&[low.clone(), j2.clone()].concat(), p) == low.len() + j2.len(), top: walks.iter().filter(|w| w.2 == m).all(|w| w.1.iter().all(|&x| x == 0)), ext }
}
fn perms(k: usize) -> Vec<Vec<usize>> {
    if k == 0 { return vec![vec![]] }
    let mut out = vec![];
    for s in perms(k - 1) { for pos in 0..k { let mut t = s.clone(); t.insert(pos, k - 1); out.push(t) } }
    out
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn fmt(q: &Vec<Vec<usize>>) -> String { let nv = q.len(); let s: Vec<String> = (0..nv * nv).flat_map(|k| (0..q[k / nv][k % nv]).map(move |_| format!("{}->{}", k / nv + 1, k % nv + 1))).collect();
    if s.is_empty() { "none".to_string() } else { s.join(" ") } }
fn report(name: &str, a: &Alg, given: Option<(usize, Vec<(usize, usize)>, Vec<Vec<usize>>)>) -> (Read, bool, usize) {
    let r = read(a);
    let (mut q, mut pd, mut sig, mut d1, mut p1, mut o) = (r.q.clone(), r.pd.clone(), false, 0, vec![], (0..r.pd.len()).collect::<Vec<usize>>());
    if let Some((nv, arrows, rels)) = &given {
        let ps = paths(*nv, arrows, rels, 9); d1 = ps.len();
        p1 = (0..*nv).map(|i| ps.iter().filter(|x| x.0 == i).count()).collect::<Vec<usize>>();
        let adj: Vec<Vec<usize>> = (0..*nv).map(|i| (0..*nv).map(|j| arrows.iter().filter(|&&x| x == (i, j)).count()).collect()).collect();
        let found = perms(*nv).into_iter().find(|s| *nv == pd.len() && (0..*nv).all(|i| pd[s[i]] == p1[i] && (0..*nv).all(|j| q[s[i]][s[j]] == adj[i][j])));
        sig = found.is_some(); if let Some(s) = found { q = adj; pd = p1.clone(); o = s }   // road 2 vertex o[i] is road 1 vertex i
    }
    println!("{}: dim {}, dim J^k for k = 1, 2, ...: {:?}, vertices {}, arrows {}, dim P_i {:?}", name, r.n, r.pw, pd.len(), fmt(&q), pd);
    if given.is_some() { println!("  road 1, paths of the bound quiver: {}, by start {:?}; same quiver: {}", d1, p1, yn(sig)) }
    if let Some(x) = &r.ext { println!("  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: {}; same as road 2: {}",
        fmt(&o.iter().map(|&s| o.iter().map(|&t| x[s][t]).collect()).collect()), yn(*x == r.q)) }
    println!("  Gabriel map on paths of length <= {}: paths {}, onto: {}, kernel dim {}, kernel inside R^2: {}, R^{} sent to 0: {}",
             r.m, r.walks, yn(r.onto), r.ker, yn(r.inr2), r.m, yn(r.top));
    (r, sig, d1)
}

fn main() {
    let (lp, a3) = (vec![(0, 0)], vec![(0usize, 1usize), (1, 2)]);
    let (u, u6) = (vec![(1, 1), (2, 2), (3, 3), (2, 1), (3, 2)], vec![(1, 1), (2, 2), (3, 3), (2, 1), (3, 2), (3, 1)]);
    let ex: Vec<(&str, Alg, (usize, Vec<(usize, usize)>, Vec<Vec<usize>>))> = vec![
        ("dual numbers F_2[x]/(x^2)", poly(2, &[0, 0, 1]), (1, lp.clone(), vec![vec![0, 0]])),
        ("group algebra F_2[Z/2]", poly(2, &[1, 0, 1]), (1, lp.clone(), vec![vec![0, 0]])),
        ("group algebra F_3[Z/2]", poly(3, &[2, 0, 1]), (2, vec![], vec![])),
        ("truncated F_2[x]/(x^3)", poly(2, &[0, 0, 0, 1]), (1, lp.clone(), vec![vec![0, 0, 0]])),
        ("triangular 3 by 3, F_2", units(2, &u6), (3, a3.clone(), vec![])),
        ("bound A_3, ba = 0, F_2", units(2, &u), (3, a3.clone(), vec![vec![0, 1]]))];
    let res: Vec<(Read, bool, usize)> = ex.iter().map(|(nm, a, g)| report(nm, a, Some(g.clone()))).collect();
    let y = res[1].0.arr[0].2.clone();
    println!("F_2[Z/2]: the loop goes to y = {:?} (1 + g), and y*y = {:?}", y, mul(&ex[1].1, &y, &y));
    let f4 = report("mistake 1, F_4 = F_2[t]/(t^2 + t + 1) over F_2", &poly(2, &[1, 1, 1]), Some((1, vec![], vec![]))).0;
    let sp = report("mistake 2, F_2[x]/(x^2 - x)", &poly(2, &[0, 1, 1]), None).0;
    let (lop, wide) = (paths(1, &lp, &[], 9).len(), paths(3, &[(0, 1), (1, 2), (0, 2)], &[], 9).len());
    println!("mistake 3, one loop with I = 0: paths of length <= 9: {}, and one more each step", lop);
    println!("mistake 4, arrows read from J, not J/J^2: {} arrows, path algebra dim {}, not {}", res[4].0.pw[0], wide, res[4].0.n);
    assert!(res.iter().all(|(r, s, d1)| *s && *d1 == r.n));                    // road 1 against road 2
    assert!(res.iter().all(|(r, _, _)| r.ext == Some(r.q.clone())) && sp.ext == Some(sp.q.clone()));   // road 4 against road 2
    assert!(res.iter().all(|(r, _, _)| r.onto && r.inr2 && r.top));           // road 3: Gabriel's map
    assert!(res.iter().map(|x| x.0.ker).collect::<Vec<usize>>() == vec![1, 1, 0, 1, 0, 1]);
    assert!((res[5].0.pd == vec![2, 2, 1] || res[5].0.pd == vec![1, 2, 2]) && res[2].0.pw == vec![0] && y == vec![1, 1]);
    assert!(f4.pd.len() == 1 && f4.n == 2 && !f4.onto);                          // not split: theorem fails
    assert!(sp.pd.len() == 2 && sp.q == vec![vec![0, 0], vec![0, 0]] && lop == 10 && wide == 7);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
dual numbers F_2[x]/(x^2): dim 2, dim J^k for k = 1, 2, ...: [1, 0], vertices 1, arrows 1->1, dim P_i [2]
  road 1, paths of the bound quiver: 2, by start [2]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->1; same as road 2: yes
  Gabriel map on paths of length <= 2: paths 3, onto: yes, kernel dim 1, kernel inside R^2: yes, R^2 sent to 0: yes
group algebra F_2[Z/2]: dim 2, dim J^k for k = 1, 2, ...: [1, 0], vertices 1, arrows 1->1, dim P_i [2]
  road 1, paths of the bound quiver: 2, by start [2]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->1; same as road 2: yes
  Gabriel map on paths of length <= 2: paths 3, onto: yes, kernel dim 1, kernel inside R^2: yes, R^2 sent to 0: yes
group algebra F_3[Z/2]: dim 2, dim J^k for k = 1, 2, ...: [0], vertices 2, arrows none, dim P_i [1, 1]
  road 1, paths of the bound quiver: 2, by start [1, 1]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: none; same as road 2: yes
  Gabriel map on paths of length <= 1: paths 2, onto: yes, kernel dim 0, kernel inside R^2: yes, R^1 sent to 0: yes
truncated F_2[x]/(x^3): dim 3, dim J^k for k = 1, 2, ...: [2, 1, 0], vertices 1, arrows 1->1, dim P_i [3]
  road 1, paths of the bound quiver: 3, by start [3]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->1; same as road 2: yes
  Gabriel map on paths of length <= 3: paths 4, onto: yes, kernel dim 1, kernel inside R^2: yes, R^3 sent to 0: yes
triangular 3 by 3, F_2: dim 6, dim J^k for k = 1, 2, ...: [3, 1, 0], vertices 3, arrows 1->2 2->3, dim P_i [3, 2, 1]
  road 1, paths of the bound quiver: 6, by start [3, 2, 1]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->2 2->3; same as road 2: yes
  Gabriel map on paths of length <= 3: paths 6, onto: yes, kernel dim 0, kernel inside R^2: yes, R^3 sent to 0: yes
bound A_3, ba = 0, F_2: dim 5, dim J^k for k = 1, 2, ...: [2, 0], vertices 3, arrows 1->2 2->3, dim P_i [2, 2, 1]
  road 1, paths of the bound quiver: 5, by start [2, 2, 1]; same quiver: yes
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: 1->2 2->3; same as road 2: yes
  Gabriel map on paths of length <= 2: paths 6, onto: yes, kernel dim 1, kernel inside R^2: yes, R^2 sent to 0: yes
F_2[Z/2]: the loop goes to y = [1, 1] (1 + g), and y*y = [0, 0]
mistake 1, F_4 = F_2[t]/(t^2 + t + 1) over F_2: dim 2, dim J^k for k = 1, 2, ...: [0], vertices 1, arrows none, dim P_i [2]
  road 1, paths of the bound quiver: 1, by start [1]; same quiver: no
  Gabriel map on paths of length <= 1: paths 1, onto: no, kernel dim 0, kernel inside R^2: yes, R^1 sent to 0: yes
mistake 2, F_2[x]/(x^2 - x): dim 2, dim J^k for k = 1, 2, ...: [0], vertices 2, arrows none, dim P_i [1, 1]
  road 4, Ext^1(S_i, S_j) by derivations, one arrow i->j per dimension: none; same as road 2: yes
  Gabriel map on paths of length <= 1: paths 2, onto: yes, kernel dim 0, kernel inside R^2: yes, R^1 sent to 0: yes
mistake 3, one loop with I = 0: paths of length <= 9: 10, and one more each step
mistake 4, arrows read from J, not J/J^2: 3 arrows, path algebra dim 7, not 6
ALL CHECKS PASS
```

### Lean

Lean proves the three group algebra facts of the examples, over any field $`k`$, not only $`\mathbb{F}_2`$ and $`\mathbb{F}_3`$.

- Take a field $`k`$ of characteristic 2. Then the group algebra $`k[\mathbb{Z}/2]`$ is isomorphic to the dual numbers $`k[x]/(x^2)`$, with $`y = 1 + g`$ sent to $`x`$.
- Take the same field. Then $`k[\mathbb{Z}/2]`$ is not semisimple, so Maschke's theorem fails.
- Take a field $`k`$ in which $`2 \ne 0`$, such as $`\mathbb{F}_3`$. Then $`k[\mathbb{Z}/2]`$ is isomorphic to $`k \times k`$: two vertices, no arrows.
- Take $`g`$ in $`\mathbb{F}_2`$ with $`g^2 = 1`$. Then $`(1 + g)^2 = 0`$.
- In $`\mathbb{F}_3`$, $`2 \cdot 2 = 1`$, so 2 is invertible there.
- For bound $`A_3`$, $`E_{32}E_{21} = E_{31}`$, so $`E_{31}`$ is a path of length 2, not an arrow.
- The polynomial $`t^2 + t + 1`$ has no root in $`\mathbb{F}_2`$, as the non-split mistake needs.

Gabriel's theorem, the quivers read from the multiplication tables and the Ext counts are left to the Python and Rust checks.

```lean
-- Bound quiver algebras: in characteristic 2 the group algebra of Z/2 is the dual numbers k[y]/(y^2) with y = 1 + g, so it is not semisimple, while when 2 is invertible it splits into two copies of the field.
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Data.Matrix.Basis
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Jacobson.Semiprimary
import Mathlib.Tactic.LinearCombination

/-- The group algebra of the two-element group {1, g}, g^2 = 1, over a field k of
characteristic 2 is the algebra of dual numbers k[y]/(y^2): there is a k-algebra isomorphism
sending y = 1 + g to the dual number ε, whose square is 0. So k[Z/2] has the bound quiver of
one vertex with one loop α, bound by α^2 = 0. -/
theorem group_algebra_char_two_equiv_dual_numbers (k : Type*) [Field k] [CharP k 2] :
    ∃ φ : MonoidAlgebra k (Multiplicative (ZMod 2)) ≃ₐ[k] DualNumber k,
      φ (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) (Multiplicative.ofAdd 1)) =
        DualNumber.eps := by
  have h2 : (2 : k) = 0 := CharTwo.two_eq_zero
  have hsq : (DualNumber.eps - 1 : DualNumber k) * (DualNumber.eps - 1) = 1 := by
    have : (DualNumber.eps - 1 : DualNumber k) * (DualNumber.eps - 1)
        = DualNumber.eps * DualNumber.eps - (2 : k) • DualNumber.eps + 1 := by
      rw [two_smul]; ring
    rw [this, DualNumber.eps_mul_eps, h2]; simp
  let M : Multiplicative (ZMod 2) →* DualNumber k :=
    { toFun := fun x => (DualNumber.eps - 1) ^ (Multiplicative.toAdd x).val
      map_one' := by simp
      map_mul' := by
        intro x y
        induction x using Multiplicative.rec with | ofAdd a => ?_
        induction y using Multiplicative.rec with | ofAdd b => ?_
        simp only [toAdd_mul, toAdd_ofAdd]
        have h01 : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
        have v1 : (1 : ZMod 2).val = 1 := rfl
        have e11 : (1 : ZMod 2) + 1 = 0 := rfl
        rcases h01 a with rfl | rfl <;> rcases h01 b with rfl | rfl
        · simp
        · simp [v1]
        · simp [v1]
        · rw [e11, v1]; simp [hsq] }
  set g : Multiplicative (ZMod 2) := Multiplicative.ofAdd 1 with hg
  have hMg : M g = DualNumber.eps - 1 := by
    show (DualNumber.eps - 1 : DualNumber k) ^ (1 : ZMod 2).val = _
    rw [show (1 : ZMod 2).val = 1 from rfl, pow_one]
  let F : MonoidAlgebra k (Multiplicative (ZMod 2)) →ₐ[k] DualNumber k :=
    MonoidAlgebra.lift k (DualNumber k) (Multiplicative (ZMod 2)) M
  have hy : (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g) *
      (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g) = 0 := by
    have hgg : MonoidAlgebra.of k (Multiplicative (ZMod 2)) g *
        MonoidAlgebra.of k (Multiplicative (ZMod 2)) g = 1 := by
      rw [← map_mul, show g * g = 1 by rw [hg, ← ofAdd_add]; rfl, map_one]
    have h2' : (2 : MonoidAlgebra k (Multiplicative (ZMod 2))) = 0 := by
      rw [← map_ofNat (algebraMap k (MonoidAlgebra k (Multiplicative (ZMod 2)))) 2, h2, map_zero]
    linear_combination hgg + (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g) * h2'
  let G : DualNumber k →ₐ[k] MonoidAlgebra k (Multiplicative (ZMod 2)) :=
    DualNumber.lift ⟨(Algebra.ofId k _, 1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g),
      hy, fun _ => Algebra.commute_algebraMap_right _ _⟩
  have hF : F (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g) = DualNumber.eps := by
    simp only [F, map_add, map_one, MonoidAlgebra.lift_of, hMg]; abel
  refine ⟨AlgEquiv.ofAlgHom F G ?_ ?_, hF⟩
  · apply DualNumber.algHom_ext
    simp only [AlgHom.comp_apply, G, DualNumber.lift_apply_eps, AlgHom.id_apply]
    exact hF
  · apply (MonoidAlgebra.lift k _ (Multiplicative (ZMod 2))).symm.injective
    refine MonoidHom.ext fun m => ?_
    simp only [MonoidAlgebra.lift_symm_apply, AlgHom.comp_apply, AlgHom.id_apply]
    have h01 : ∀ m : Multiplicative (ZMod 2), m = 1 ∨ m = g := by
      intro m
      induction m using Multiplicative.rec with | ofAdd a => ?_
      rcases (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) a with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
    rcases h01 m with rfl | rfl
    · rw [← MonoidAlgebra.one_def, map_one, map_one]
    · rw [← MonoidAlgebra.of_apply]
      simp only [F, MonoidAlgebra.lift_of, hMg, map_sub, map_one, G, DualNumber.lift_apply_eps]
      abel

/-- Maschke's theorem fails when the characteristic 2 divides the group's size 2: the group
algebra of Z/2 over a field of characteristic 2 is not semisimple. -/
theorem group_algebra_char_two_not_semisimple (k : Type*) [Field k] [CharP k 2] :
    ¬ IsSemisimpleRing (MonoidAlgebra k (Multiplicative (ZMod 2))) := by
  intro hss
  obtain ⟨φ, -⟩ := group_algebra_char_two_equiv_dual_numbers k
  have hy : (φ.symm DualNumber.eps) ^ 2 = 0 := by
    rw [← map_pow, pow_two, DualNumber.eps_mul_eps, map_zero]
  have h0 : φ.symm DualNumber.eps = 0 := IsReduced.eq_zero _ ⟨2, hy⟩
  rw [map_eq_zero_iff _ φ.symm.injective] at h0
  exact absurd (congrArg TrivSqZeroExt.snd h0) (by simp)

/-- When 2 is invertible in the field (for example over F_3), the group algebra of Z/2 splits
into two copies of the field: two vertices and no arrows. -/
theorem group_algebra_Z2_equiv_prod_of_two_ne_zero (k : Type*) [Field k] (h2 : (2 : k) ≠ 0) :
    Nonempty (MonoidAlgebra k (Multiplicative (ZMod 2)) ≃ₐ[k] k × k) := by
  have hsq : ((1, -1) : k × k) * (1, -1) = 1 := by ext <;> simp
  let M : Multiplicative (ZMod 2) →* k × k :=
    { toFun := fun x => ((1, -1) : k × k) ^ (Multiplicative.toAdd x).val
      map_one' := by simp
      map_mul' := by
        intro x y
        induction x using Multiplicative.rec with | ofAdd a => ?_
        induction y using Multiplicative.rec with | ofAdd b => ?_
        simp only [toAdd_mul, toAdd_ofAdd]
        have h01 : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
        have v1 : (1 : ZMod 2).val = 1 := rfl
        have e11 : (1 : ZMod 2) + 1 = 0 := rfl
        rcases h01 a with rfl | rfl <;> rcases h01 b with rfl | rfl
        · simp
        · simp [v1]
        · simp [v1]
        · rw [e11, v1]; simp only [pow_one, hsq]; simp }
  let g : Multiplicative (ZMod 2) := Multiplicative.ofAdd 1
  have hMg : M g = (1, -1) := by
    show ((1, -1) : k × k) ^ (1 : ZMod 2).val = _
    rw [show (1 : ZMod 2).val = 1 from rfl, pow_one]
  let F : MonoidAlgebra k (Multiplicative (ZMod 2)) →ₐ[k] k × k :=
    MonoidAlgebra.lift k (k × k) (Multiplicative (ZMod 2)) M
  have hF : ∀ c d : k, F (algebraMap k _ c + d • MonoidAlgebra.of k _ g) = (c + d, c - d) := by
    intro c d
    simp only [F, map_add, AlgHom.commutes, map_smul, MonoidAlgebra.lift_of, hMg]
    ext <;> simp [sub_eq_add_neg]
  have hdec : ∀ x : MonoidAlgebra k (Multiplicative (ZMod 2)),
      ∃ c d : k, x = algebraMap k _ c + d • MonoidAlgebra.of k _ g := by
    intro x
    induction x using MonoidAlgebra.induction_linear with
    | zero => exact ⟨0, 0, by simp⟩
    | add x y hx hy =>
      obtain ⟨c, d, rfl⟩ := hx
      obtain ⟨c', d', rfl⟩ := hy
      refine ⟨c + c', d + d', ?_⟩
      rw [map_add, add_smul]; abel
    | single m a =>
      have h01 : m = 1 ∨ m = g := by
        induction m using Multiplicative.rec with | ofAdd a => ?_
        rcases (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) a with rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
      rcases h01 with rfl | rfl
      · refine ⟨a, 0, ?_⟩
        rw [zero_smul, add_zero, MonoidAlgebra.coe_algebraMap]
        rfl
      · refine ⟨0, a, ?_⟩
        rw [map_zero, zero_add, MonoidAlgebra.of_apply, MonoidAlgebra.smul_single, smul_eq_mul,
          mul_one]
  refine ⟨AlgEquiv.ofBijective F ⟨?_, ?_⟩⟩
  · rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨c, d, rfl⟩ := hdec x
    rw [hF, Prod.mk_eq_zero] at hx
    obtain ⟨h1, h2'⟩ := hx
    have hc : (2 : k) * c = 0 := by linear_combination h1 + h2'
    have hd : (2 : k) * d = 0 := by linear_combination h1 - h2'
    rw [(mul_eq_zero.mp hc).resolve_left h2, (mul_eq_zero.mp hd).resolve_left h2]
    simp
  · rintro ⟨a, b⟩
    refine ⟨algebraMap k _ ((a + b) / 2) + ((a - b) / 2) • MonoidAlgebra.of k _ g, ?_⟩
    rw [hF]
    have hinv : (2 : k) * 2⁻¹ = 1 := mul_inv_cancel₀ h2
    ext
    · show (a + b) / 2 + (a - b) / 2 = a
      linear_combination a * hinv
    · show (a + b) / 2 - (a - b) / 2 = b
      linear_combination b * hinv

-- y = 1 + g squares to 1 + 2g + g^2 = 1 + 0 + 1 = 0 in F_2.
example : ∀ g : ZMod 2, g ^ 2 = 1 → (1 + g) ^ 2 = 0 := by decide
-- Over F_3, 2 is invertible, so F_3[Z/2] is semisimple: 2 · 2 = 1 in F_3.
example : (2 : ZMod 3) * 2 = 1 := by decide
-- Bound A_3 over F_2: E_32 E_21 = E_31, the product that the relation ba = 0 sets to zero,
-- so E_31 is a path of length 2, not an arrow.
example : Matrix.single (2 : Fin 3) (1 : Fin 3) (1 : ZMod 2) * Matrix.single 1 0 1 =
    Matrix.single 2 0 1 := by decide
-- The projectives of bound A_3 have dimensions 2, 2 and 1, adding up to dim A = 5;
-- without the relation they are 3, 2 and 1, adding up to 6.
example : 2 + 2 + 1 = 5 ∧ 3 + 2 + 1 = 6 := by norm_num
-- Not split: t^2 + t + 1 has no root in F_2, so F_4 = F_2[t]/(t^2 + t + 1) is a field of
-- dimension 2 over F_2.
example : ∀ t : ZMod 2, t ^ 2 + t + 1 ≠ 0 := by decide

#print axioms group_algebra_char_two_equiv_dual_numbers
#print axioms group_algebra_char_two_not_semisimple
#print axioms group_algebra_Z2_equiv_prod_of_two_ne_zero
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'group_algebra_char_two_equiv_dual_numbers' depends on axioms: [propext, Classical.choice, Quot.sound]
'group_algebra_char_two_not_semisimple' depends on axioms: [propext, Classical.choice, Quot.sound]
'group_algebra_Z2_equiv_prod_of_two_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: the group algebra of a 4-element cyclic group in characteristic 2.** Add `report("F_2[Z/4]", poly(2, [1, 0, 0, 0, 1]), (1, LOOP, [(0, 0, 0, 0)]))` before the asserts. One loop, $`\dim J^\ell`$ = 3, 2, 1, 0, relation $`\alpha^4`$: it is $`\mathbb{F}_2[x]/(x^4)`$, since $`g^4 - 1 = (g + 1)^4`$ mod 2.
> - **Guess first: $`\mathbb{F}_3[\mathbb{Z}/3]`$.** Add `report("F_3[Z/3]", poly(3, [2, 0, 0, 1]), (1, LOOP, [(0, 0, 0)]))`. One loop, relation $`\alpha^3`$, dimension 3: the characteristic divides the group size again.
> - **Guess first: $`\mathbb{F}_2[\mathbb{Z}/3]`$.** Add `report("F_2[Z/3]", poly(2, [1, 0, 0, 1]))`. $`J = 0`$, two vertices with $`\dim P_i`$ = 2, 1, and onto: no. The group algebra is semisimple, but $`g^3 - 1 = (g - 1)(g^2 + g + 1)`$ and the second factor gives $`\mathbb{F}_4`$: not split.
> - **Guess first: an oriented 3-cycle with every path of length 2 zero.** Add `report("cycle", units(2, U + [(1, 3)]))`. Three vertices, three arrows round a cycle, $`\dim J^\ell`$ = 3, 0, every $`\dim P_i`$ = 2, kernel dimension 3: a Nakayama algebra on a cycle.

---

## The usual mistake

> [!warning]
> **Counting arrows from the whole radical instead of its top layer.** An arrow is a radical element that is not a product of other radical elements. On the lower triangular 3 by 3 matrices, $`J`$ has dimension 3, but $`E_{31} = E_{32}E_{21}`$ is a product. Counting it as an arrow gives a quiver with 3 arrows whose path algebra has dimension 7, not 6. Always count $`\dim e_j (J/J^2) e_i`$.
>
> Smaller traps:
> - **Taking a presentation's generators as arrows.** $`\mathbb{F}_2[x]/(x^2 - x)`$ has one generator, but $`x`$ is an idempotent and $`J = 0`$: two vertices, no arrows, $`\dim P_i`$ = 1, 1. The ideal $`(\alpha^2 - \alpha)`$ is not admissible.
> - **Dropping the split hypothesis.** $`\mathbb{F}_4`$ over $`\mathbb{F}_2`$ has one vertex and no arrows, so $`kQ`$ has dimension 1 against 2, and Gabriel's map is not onto. Non-split algebras need arrows weighted by division algebras, called species.
> - **Forgetting the relations.** The loop with no relation has path algebra $`k[\alpha]`$: 10 paths of length at most 9, and no end. Admissibility's $`R^m \subseteq I`$ is what keeps a bound quiver algebra finite-dimensional.
> - **Reversing the arrows.** With paths written right to left, an arrow $`i \to j`$ lives in $`e_j J e_i`$. Reading it from $`e_i J e_j`$ reverses every arrow and gives the opposite algebra, whose left modules are the original's right modules.

---

## Where you meet it in real life

- **Modular representations of finite groups.** A group algebra in characteristic p dividing the group's order is not semisimple, and its blocks (its indecomposable two-sided pieces) are described by bound quivers. $`\mathbb{F}_2[\mathbb{Z}/2]`$ is the smallest case. Blocks with a cyclic defect group (a cyclic p-subgroup measuring how far the block is from semisimple) are Brauer tree algebras (fixed by a tree whose edges are the simple modules), given by explicit quivers and relations.
- **Algebraic geometry.** Beilinson's theorem describes coherent sheaves (sheaves built locally from finitely many generators and relations) on projective space $`\mathbb{P}^n`$ through the algebra of maps between $`\mathcal{O}, \mathcal{O}(1), \dots, \mathcal{O}(n)`$. That algebra is a bound quiver algebra: $`n + 1`$ arrows between consecutive vertices, with commutativity relations.
- **Computer algebra.** Software for finite-dimensional algebras stores an algebra as a bound quiver, because a quiver and a short list of relations is far smaller than a multiplication table.

> **Say it back**
> A basic finite-dimensional algebra over an algebraically closed field is built in radical layers. Its simple modules are the vertices. The second layer $`J/J^2`$, split by idempotents, gives the arrows, and the arrows from i to j count the extensions of $`S_i`$ by $`S_j`$. Sending vertices to idempotents and arrows to second-layer elements maps the path algebra onto A, with a kernel that contains all long paths and no vertex or arrow terms. So A is $`kQ/I`$ with I admissible, and the quiver is unique.

---

## What this builds on

- [Quivers and path algebras](01-quivers-and-path-algebras.md): quivers, path algebras, the right-to-left convention for paths, and the bound algebra $`k(1 \to 2 \to 3)/(ba)`$.
- [The Jacobson radical](../12-Noncommutative%20Rings/07-jacobson-radical.md): the radical, the units test the checks use, and nilpotency for a finite-dimensional algebra.
- [Semiperfect rings and projective covers](../12-Noncommutative%20Rings/10-semiperfect-rings-and-projective-covers.md): lifting idempotents, the projectives $`Ae_i`$, and the basic algebra.
- [Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md): why passing to the basic algebra loses no modules, so every finite-dimensional algebra over $`k`$ has a bound quiver up to Morita equivalence.
- [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md): extensions and the long exact sequence behind the arrow count.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): group algebras and Maschke's theorem, which says when $`\mathbb{F}_p[G]`$ has no arrows at all.

---

## Where this goes next

- [Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md): which quivers without relations have finitely many indecomposable representations: the ADE diagrams.
- [The Kronecker quiver](04-kronecker-quiver-and-tame-representation-type.md): two arrows between two vertices, the first quiver with infinitely many indecomposables that can still be listed.
- [Auslander-Reiten theory](05-auslander-reiten-sequences-and-the-ar-quiver.md): the almost split sequences, which draw a second quiver whose vertices are the indecomposable modules of a bound quiver algebra.
- [Tilting in outline](06-tilting-modules-and-derived-equivalences-in-outline.md): a way to change the bound quiver while keeping the derived category.

The question this card leaves open: given a bound quiver, does its algebra have finitely many indecomposable modules, and if not, can they still be classified?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Assem, Simson and Skowroński, [*Elements of the Representation Theory of Associative Algebras*, Vol. 1](https://doi.org/10.1017/CBO9780511614309) (Cambridge, 2006): the chapter "Quivers and algebras" for the quiver of an algebra, admissible ideals and the structure theorem; the chapter "Nakayama algebras and representation-finite group algebras" for Nakayama algebras.
- Auslander, Reiten and Smalø, [*Representation Theory of Artin Algebras*](https://doi.org/10.1017/CBO9780511623608) (Cambridge, 1995): the chapter "Examples of algebras" for path algebras with relations and the link between arrows and extensions of simple modules.
- Gabriel, [Unzerlegbare Darstellungen I](https://doi.org/10.1007/BF01298413), Manuscripta Math. 6 (1972) 71–103: the paper that introduced representations of quivers as a subject.
