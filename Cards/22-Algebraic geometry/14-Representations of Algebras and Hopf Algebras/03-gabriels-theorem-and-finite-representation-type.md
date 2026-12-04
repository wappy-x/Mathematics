# Gabriel's theorem: a connected quiver has only finitely many indecomposable representations exactly when its underlying graph is one of the simply laced Dynkin diagrams A_n, D_n, E_6, E_7, E_8, and then they match the positive roots

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → Gabriel's theorem

---

## General Overview

Take the quiver $`1 \to 2 \to 3`$: three dots and two arrows. A **representation** of it puts a vector space on each dot and a linear map on each arrow: $`V_1 \to V_2 \to V_3`$ ([Quivers and path algebras](01-quivers-and-path-algebras.md)). The spaces can be as big as you like, and the maps can be any matrices.

Yet every such representation splits into copies of just six building blocks. Each block is named by its **dimension vector**, the three dimensions written side by side: `100`, `010`, `001`, `110`, `011`, `111`. In `110` the space is one line at dots 1 and 2, nothing at dot 3, and the map from dot 1 to dot 2 is an isomorphism. A block that cannot be split further is **indecomposable**.

Now draw three arrows into one centre dot. A representation with a plane at the centre and a line at each outer dot is three lines in the plane. Three lines in general position (no two the same) can all be moved to the same picture by a change of basis, so there is no hidden parameter: this quiver, called $`D_4`$, has 12 indecomposables. Add a fourth line and it breaks. Four lines through the origin carry a cross-ratio, a number no change of basis can alter, so there are infinitely many indecomposables. Two dots joined by two parallel arrows, the **Kronecker quiver**, fail the same way.

Gabriel's theorem says exactly which quivers behave like the first two. A quadratic form read off the graph, the **Tits form** $`q`$, decides it. The same form lists the blocks: they are the vectors $`d \geq 0`$ where the form equals 1.

**A connected quiver has finitely many indecomposable representations exactly when its graph is one of the Dynkin diagrams A_n, D_n, E_6, E_7, E_8, the connected graphs whose Tits form is positive definite (above 0 at every nonzero vector); then the indecomposables match the positive roots, the vectors d ≥ 0 with q(d) = 1, one to one by dimension vector, whatever the directions of the arrows.**

**What kind of fact this is:** a theorem. The direction "finite type forces positive definite" is proved on this card in Why it works, over $`\mathbb{C}`$. The list of positive definite graphs is proved here. The converse and the match with roots are proved in full for $`A_n`$ and in outline for $`D_n`$ and $`E`$, with the key steps and a named source. The theorem holds over every field; the checks confirm instances over $`\mathbb{F}_2`$, $`\mathbb{F}_3`$ and $`\mathbb{F}_5`$ by brute force.

### The picture: which graphs pass

```mermaid
flowchart TD
    G["a connected graph"] --> C{"a cycle, a loop<br/>or a double edge?"}
    C -->|yes| X1["contains an extended cycle<br/>q = 0 at all 1s: infinite"]
    C -->|"no: a tree"| V{"a vertex with<br/>4 neighbours?"}
    V -->|yes| X2["contains four lines<br/>q(12111) = 0: infinite"]
    V -->|no| B{"how many<br/>branch vertices?"}
    B -->|none| A["A_n: a path"]
    B -->|two or more| X3["contains an extended D<br/>q = 0: infinite"]
    B -->|one| S{"arm lengths,<br/>shortest first"}
    S -->|"1, 1, any"| D["D_n"]
    S -->|"1, 2, 2 / 3 / 4"| E["E_6, E_7, E_8"]
    S -->|"1, 2, 5+ / 1, 3+, 3+ / 2+, 2+, 2+"| X4["contains extended E<br/>q = 0: infinite"]
```

Every graph ends in a passing box (A, D, E) or in a box holding an extended diagram. An extended diagram has a vector $`\delta`$, all entries positive, with $`q(\delta) = 0`$. The arm length of a branch vertex counts the dots out along that arm.

```
positive roots = indecomposable representations
A_3   ##                                          6
D_4   ####                                       12
E_6   ############                               36
E_7   #####################                      63
E_8   ########################################  120
```

---

## The formula

Notation first, in words. The field is $`k`$, the number system of the vector spaces: $`\mathbb{C}`$ unless a line names another. A quiver $`Q`$ has dots $`1, \dots, n`$ and arrows, written $`i \to j`$. A dimension vector $`d = (d_1, \dots, d_n)`$ lists whole numbers, one per dot. The vector $`e_i`$ has 1 at dot $`i`$ and 0 elsewhere.

The **Tits form** of $`Q`$ is a quadratic form ([Quadratic forms](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/05-quadratic-forms-and-positive-definite.md)):

```math
q(d) = \sum_{i=1}^{n} d_i^{2} \;-\; \sum_{\text{arrows } i \to j} d_i\, d_j
```

**Read it aloud:** add the square of every dimension, then subtract the product of the two dimensions at the ends of every arrow.

On $`1 \to 2 \to 3`$, $`q(1, 1, 1) = 1 + 1 + 1 - 1 - 1 = 1`$. The form ignores which way each arrow points.

Gabriel's theorem, for a connected quiver $`Q`$:

```math
Q \text{ has finitely many indecomposables} \iff q \text{ is positive definite} \iff \text{its graph is } A_n,\ D_n,\ E_6,\ E_7 \text{ or } E_8
```

and then the dimension vector is a one-to-one match:

```math
\{\text{indecomposable representations, up to isomorphism}\} \;\longleftrightarrow\; \{\, d \geq 0 : q(d) = 1 \,\}
```

**Read it aloud:** finitely many blocks happens exactly when the form is positive at every nonzero vector, and then each block is pinned down by its dimension vector, which is a vector where the form equals 1.

Those vectors are the **positive roots**. Their counts are $`n(n+1)/2`$ for $`A_n`$, $`n(n-1)`$ for $`D_n`$, and 36, 63, 120 for $`E_6`$, $`E_7`$, $`E_8`$.

The form has a matrix. The **Cartan matrix** $`C`$ has 2 on the diagonal and $`-1`$ at row $`i`$, column $`j`$ for each edge between $`i`$ and $`j`$. Then $`q(d) = \tfrac{1}{2} d^{\mathsf T} C d`$. The symmetric form $`(d, f) = d^{\mathsf T} C f`$ defines the **reflection** at dot $`i`$:

```math
s_i(d) = d - (d, e_i)\, e_i, \qquad \text{so the } i\text{th entry becomes } \Big(\sum_{j \text{ next to } i} d_j\Big) - d_i
```

**Read it aloud:** to reflect at dot $`i`$, replace its dimension by the sum of its neighbours' dimensions minus itself, and leave the rest alone.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`Q`$ | the quiver: dots and arrows | $`1 \to 2 \to 3`$ | more dots, more roots: $`A_n`$ has $`n(n+1)/2`$ |
| $`k`$ | the field of the vector spaces | $`\mathbb{C}`$; checks use $`\mathbb{F}_2`$, $`\mathbb{F}_3`$, $`\mathbb{F}_5`$ | the root list does not change |
| $`V = (V_i, V_a)`$ | a representation: a space per dot, a map per arrow | $`\mathbb{C} \to \mathbb{C} \to 0`$, dimension `110` | — |
| $`d`$, $`e_i`$ | dimension vector; the one with a single 1 at dot $`i`$ | `111`; $`e_3`$ = `001` | bigger $`d`$, more ways to split |
| $`q(d)`$ | the Tits form | $`q(111) = 1`$, $`q(101) = 2`$ | 1 marks a root; 0 marks a free parameter |
| $`C`$ | Cartan matrix, $`q = \tfrac12 d^{\mathsf T} C d`$ | leading minors 2, 3, 4 | a zero minor ends positive definiteness |
| $`(d, f)`$ | the symmetric form $`d^{\mathsf T} C f`$ | used inside $`s_i`$ | — |
| $`s_i`$, $`c`$ | reflection at dot $`i`$; the Coxeter element, one reflection at every dot in turn | $`s_3(011) = 010`$ | keeps $`q`$; sends $`e_i`$ to $`-e_i`$ |
| $`S_i`$; $`S_i^{+}`$, $`S_i^{-}`$ | the simple at dot $`i`$ ($`k`$ there, 0 elsewhere); reflection functors at a sink or a source | $`S_3`$ = `001`; $`S_3^{+}`$ turns $`1 \to 2 \to 3`$ into $`1 \to 2 \leftarrow 3`$ | changes $`d`$ by $`s_i`$ |
| $`\mathrm{Rep}(Q, d)`$ | every representation of dimension $`d`$: one matrix per arrow | 2 numbers for `111` | its dimension is the subtracted sum |
| $`\mathrm{GL}(d)`$ | changes of basis, one invertible matrix per dot | dimension 3 for `111` | its dimension is the sum of squares |
| $`\delta`$ | a null vector of an extended diagram: $`q(\delta) = 0`$ | Kronecker `11`; four lines `12111` | a one-parameter family appears |

### When it holds

- **The quiver is connected.** A disconnected quiver is two quivers side by side: apply the theorem to each piece.
- **Representations are finite-dimensional, with no relations.** These are modules over the path algebra itself. A bound quiver algebra ([Bound quiver algebras](02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md)) imposes relations, and it can have finite type on a non-Dynkin graph; the Tits form then needs a correction term for the relations.
- **The graph is simply laced: single edges only.** A double edge is the Kronecker quiver, with $`q(1, 1) = 0`$ and infinitely many indecomposables. The Dynkin types $`B`$, $`C`$, $`F_4`$, $`G_2`$ appear only for valued graphs, where the spaces may live over different fields.
- **The field is any field, but Step 1's proof needs $`\mathbb{C}`$.** The dimension count below uses an algebraically closed field. The theorem itself holds over $`\mathbb{F}_2`$ too, and the checks count classes there directly.
- **Orientation is free.** Any choice of arrow directions on an ADE graph gives the same dimension vectors. What changes is which block is projective and how the blocks map to each other.

---

## Why it works

### Step 0: count parameters against symmetries

A representation of dimension $`d`$ is a list of matrices, one $`d_j \times d_i`$ matrix per arrow $`i \to j`$. So the space $`\mathrm{Rep}(Q, d)`$ of all of them has dimension $`\sum_{i \to j} d_i d_j`$, the subtracted sum in $`q`$.

Changing basis at every dot is the group $`\mathrm{GL}(d) = \prod_i \mathrm{GL}(d_i)`$, of dimension $`\sum_i d_i^2`$, the added sum. It acts on $`\mathrm{Rep}(Q, d)`$ ([Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md)), and two representations are isomorphic exactly when they lie in one orbit.

So the Tits form is a dimension count:

```math
q(d) = \dim \mathrm{GL}(d) - \dim \mathrm{Rep}(Q, d)
```

**Read it aloud:** the form is the number of symmetries minus the number of parameters.

If $`q(d) \leq 0`$, there are at least as many parameters as symmetries. Then the symmetries cannot reach everything, and a continuous family of different representations is left over.

### Step 1: finite type forces q(d) ≥ 1

Suppose $`Q`$ has finitely many indecomposables. By Krull–Schmidt, every representation is a direct sum of indecomposables, unique up to order ([Local rings and Krull-Schmidt](../12-Noncommutative%20Rings/09-noncommutative-local-rings-and-krull-schmidt.md)). So each $`d`$ has finitely many isomorphism classes, and $`\mathrm{Rep}(Q, d)`$ is a finite union of orbits.

$`\mathrm{Rep}(Q, d)`$ is an affine space, so it is irreducible. A finite union of orbits fills it only if one orbit is dense, of full dimension ([Dimension and tangent space](../02-Affine%20and%20Projective%20Varieties/07-dimension-and-tangent-spaces.md)). But the scalars $`\lambda \cdot \mathrm{id}`$ at every dot fix every representation. They form a 1-dimensional part of every stabiliser, so every orbit has dimension at most $`\dim \mathrm{GL}(d) - 1`$.

Together: $`\dim \mathrm{Rep}(Q, d) \leq \dim \mathrm{GL}(d) - 1`$, that is $`q(d) \geq 1`$ for every nonzero $`d \geq 0`$.

<details>
<summary>Detailed proof: the dense orbit and the stabiliser</summary>

Orbits of a linear algebraic group acting on a variety are locally closed, and the orbit of $`x`$ has dimension $`\dim \mathrm{GL}(d) - \dim \mathrm{Stab}(x)`$ ([Linear algebraic groups](../11-Algebraic%20Groups/01-linear-algebraic-groups.md)).

An affine space over $`\mathbb{C}`$ is not a finite union of closed sets of smaller dimension. So if $`\mathrm{Rep}(Q, d)`$ is a finite union of orbits, the closure of one orbit is all of it, and that orbit has dimension $`\sum_{i \to j} d_i d_j`$.

The stabiliser of any $`x`$ contains the scalar subgroup $`\{(\lambda I_{d_1}, \dots, \lambda I_{d_n}) : \lambda \neq 0\}`$, which has dimension 1 when $`d \neq 0`$. Hence

$`\displaystyle \sum_{i \to j} d_i d_j \;\leq\; \sum_i d_i^2 - 1, \qquad\text{so}\qquad q(d) \geq 1.`$

The argument is Tits's; Gabriel used it in the 1972 paper cited below.

</details>

On the examples:

| Dimension vector | $`\dim \mathrm{Rep}`$ | $`\dim \mathrm{GL}`$ | $`q`$ | What happens |
| --- | ---: | ---: | ---: | --- |
| $`A_3`$, `111` | 2 | 3 | 1 | an open orbit: both maps nonzero |
| $`D_4`$, `1211` | 6 | 7 | 1 | an open orbit: three lines in general position |
| Kronecker, `11` | 2 | 2 | 0 | the ratio of the two maps is a free parameter |
| four lines, `12111` | 8 | 8 | 0 | the cross-ratio is a free parameter |

### Step 2: q(d) ≥ 1 rules out every graph but A, D, E

Each **extended Dynkin diagram** carries a vector $`\delta`$ with all entries positive and $`q(\delta) = 0`$. The list:

- a cycle of any length, a loop, or a double edge (the Kronecker quiver): $`\delta`$ is 1 everywhere;
- extended $`D_n`$, including four lines `12111`: 1 at the four ends, 2 along the middle;
- extended $`E_6`$: `1232121`; extended $`E_7`$: `12343212`; extended $`E_8`$: `246543213`, each listed along the longest chain, then the dots of the remaining arm.

A connected graph that is not A, D or E contains one of these, by the decision chart above ([Trees](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/01-trees.md): no cycle means a tree). Put $`\delta`$ on that subgraph and 0 elsewhere. Any extra edges between its dots only subtract more, so $`q \leq 0`$ at a nonzero vector $`\geq 0`$. Step 1 then says the quiver has infinite type.

### Step 3: the A, D, E forms are positive definite

Sylvester's criterion says a symmetric matrix is positive definite when all its leading minors are positive. The checks compute them for the Cartan matrices exactly. Each minor is the determinant of a smaller A, D or E diagram, and the full determinants are $`n + 1`$ for $`A_n`$, 4 for $`D_n`$, and 3, 2, 1 for $`E_6`$, $`E_7`$, $`E_8`$. For every $`n`$, expanding along the end dot of the long arm of $`D_n`$ gives $`\det D_n = 2 \det D_{n-1} - \det D_{n-2}`$, so the determinant stays 4 from $`\det D_4 = \det D_5 = 4`$ on. For the extended diagrams the last minor is 0.

For $`A_n`$ a direct identity shows it:

```math
2\,q(d) = d_1^{2} + (d_1 - d_2)^{2} + \cdots + (d_{n-1} - d_n)^{2} + d_n^{2}
```

**Read it aloud:** twice the form is the square of the first entry, plus the square of each step between neighbours, plus the square of the last entry.

The right side is zero only when every entry is zero. It also lists the roots. If $`q(d) = 1`$, exactly two of these $`n + 1`$ squares are 1 and the rest 0. So $`d`$ steps up by 1 once and down by 1 once: it is 1 on an interval of dots and 0 elsewhere. There are $`n(n+1)/2`$ intervals.

A positive definite form has finitely many integer vectors with $`q(d) = 1`$: they lie on a bounded ellipsoid. So for A, D, E the root list is finite.

### Step 4: reflection functors change one dot

A **sink** is a dot that no arrow leaves; dot 3 is a sink in $`1 \to 2 \to 3`$. The reflection functor $`S_3^{+}`$ keeps $`V_1`$ and $`V_2`$, replaces $`V_3`$ by the kernel of the map into it, and turns the arrow at 3 around.

In general, at a sink $`i`$, $`S_i^{+}`$ puts at dot $`i`$ the kernel of $`\bigoplus_{j \to i} V_j \to V_i`$ and reverses the arrows at $`i`$. With no sign, $`S_i`$ is the simple representation, the space $`k`$ at dot $`i`$ alone; with a sign, $`S_i^{+}`$ or $`S_i^{-}`$, it is a functor. Bernstein, Gelfand and Ponomarev proved three facts:

- If $`V`$ is indecomposable and not the simple $`S_i`$, the map into $`V_i`$ is onto. The kernel then has dimension $`\sum_{j \to i} d_j - d_i`$: the dimension vector changes by $`s_i`$.
- $`S_i^{+}`$ is a bijection from the indecomposables of $`Q`$ other than $`S_i`$ to those of the reversed quiver other than $`S_i`$. Its inverse $`S_i^{-}`$ uses a cokernel at a source.
- $`S_i^{+}`$ kills $`S_i`$, and $`s_i`$ sends $`e_i`$ to $`-e_i`$, which is not a dimension vector.

On $`1 \to 2 \to 3`$, at the sink 3: `100` stays `100`, `010` becomes `011`, `110` becomes `111`, `011` becomes `010`, `111` becomes `110`, and `001` is killed. The five survivors plus the new simple `001` are again six blocks, now for $`1 \to 2 \leftarrow 3`$.

### Step 5: every indecomposable is a root, and every root is one

Number the dots so that each is a sink once the earlier ones have been reflected. A tree always allows this. One round of reflections at dots $`1, \dots, n`$ returns the original quiver. On dimension vectors it acts by the **Coxeter element** $`c = s_n \cdots s_1`$.

Follow an indecomposable $`V`$ round after round. Its dimension vector stays a positive integer vector with the same value of $`q`$, until the step where $`V`$ has become a simple $`S_i`$. That step must come, because for a positive definite form no vector $`d > 0`$ stays positive under every power of $`c`$ (fold below).

Run backwards: $`V`$ is $`S_{\ldots}^{-} \cdots S_{\ldots}^{-}(S_i)`$. So its dimension vector is a chain of reflections of $`e_i`$, and $`q(d) = q(e_i) = 1`$: it is a root. The chain of steps depends only on $`d`$, so $`d`$ determines $`V`$. Running the same chain on any root builds an indecomposable with that dimension vector. That is the bijection.

<details>
<summary>Detailed proof: the Coxeter element pushes every positive vector out</summary>

Each $`s_i`$ keeps $`q`$, so $`c`$ permutes the integer vectors with the same value of $`q`$ as $`d`$, positive and negative. There are finitely many, because $`q`$ is positive definite: they lie on a bounded ellipsoid (Step 3). Hence some power $`c^m`$ fixes a given $`d > 0`$.

Suppose $`d, cd, \dots, c^{m-1}d`$ were all positive. Their sum $`u`$ is a nonzero vector with $`u \geq 0`$ and $`cu = u`$. Since each $`s_j`$ undoes itself, $`s_n \cdots s_1 u = u`$ gives $`s_1 u = s_2 \cdots s_n u`$. The left side differs from $`u`$ only at entry 1, the right side only at entries 2 to $`n`$, so both equal $`u`$. Then $`s_1 u = u`$ means $`(u, e_1) = 0`$, and the same argument on $`s_n \cdots s_2 u = u`$ gives $`(u, e_2) = 0`$, and so on. So $`(u, e_i) = 0`$ for every $`i`$, which gives

$`\displaystyle (u, u) = \sum_i u_i\,(u, e_i) = 0.`$

A positive definite form has $`(u, u) = 2q(u) > 0`$ for $`u \neq 0`$. This contradiction shows some $`c^{r}d`$ fails to be positive. On representations, that is the round where $`V`$ became a simple and was killed.

</details>

<details>
<summary>Detailed proof for A_n: every representation of 1 → 2 → ⋯ → n splits into intervals</summary>

Let $`V`$ be a nonzero representation of $`1 \to 2 \to \cdots \to n`$, with maps $`f_i : V_i \to V_{i+1}`$. Let $`a`$ be the first dot with $`V_a \neq 0`$. Let $`b`$ be the last dot where the composite $`f_{b-1} \cdots f_a`$ is not zero, and pick $`v`$ in $`V_a`$ with a nonzero image at $`b`$.

The images of $`v`$ at dots $`a, \dots, b`$ span a subrepresentation $`U`$ with dimension vector 1 on the interval $`[a, b]`$.

For a complement, pick a linear functional $`\varphi_b`$ on $`V_b`$ that is 1 on the image of $`v`$. Pull it back: $`\varphi_i = \varphi_b \circ f_{b-1} \cdots f_i`$ for $`a \leq i \leq b`$. Let $`W_i`$ be the kernel of $`\varphi_i`$ on $`[a, b]`$ and all of $`V_i`$ elsewhere. Each $`f_i`$ sends $`W_i`$ into $`W_{i+1}`$, because $`\varphi_{i+1} \circ f_i = \varphi_i`$. The dot $`a - 1`$ carries 0, and beyond $`b`$ there is no condition.

Each $`\varphi_i`$ is 1 on the image of $`v`$, so $`U \cap W = 0`$, and the dimensions add up. So $`V = U \oplus W`$. Induction on the total dimension splits $`W`$ into intervals too.

An interval module has endomorphisms $`k`$ only, so it is indecomposable. The indecomposables are exactly the $`n(n+1)/2`$ intervals, which Step 3 showed are the roots. Other orientations of $`A_n`$ follow by reflection functors.

</details>

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`q(111)`$ on $`1 \to 2 \to 3`$ | $`1 + 1 + 1 - 1 - 1`$ | 1, a root |
| $`q(101)`$ | $`1 + 0 + 1 - 0 - 0`$ | 2, not a root |
| $`q(121)`$ | $`1 + 4 + 1 - 2 - 2`$ | 2, not a root |
| intervals on 3 dots | $`3 \times 4 / 2`$ | **6** blocks: `100 010 001 110 011 111` |
| path algebra | paths $`e_1, e_2, e_3, a, b, ba`$ | 6 dimensions: triangular $`3 \times 3`$ matrices |
| $`q(1211)`$ on $`D_4`$, centre second | $`1 + 4 + 1 + 1 - 2 - 2 - 2`$ | 1: three lines in a plane |
| $`D_4`$ roots | $`4 \times 3`$ | **12**, the largest `1211` |
| Kronecker $`q(11)`$ | $`1 + 1 - 1 - 1`$ | 0: infinite type |

The six blocks of $`1 \to 2 \to 3`$ also satisfy three almost split sequences ([Auslander-Reiten theory](05-auslander-reiten-sequences-and-the-ar-quiver.md)): the end terms add to the middle, `001 + 010 = 011`, `011 + 110 = 111 + 010`, `010 + 100 = 110`.

So a $`1 \to 2 \to 3`$ representation of any size is described completely by six whole numbers, the multiplicity of each block.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Allowing negative vectors with $`q(d) = 1`$ | 12 solutions for $`A_3`$, not 6 | the negatives $`-d`$ are roots but not dimension vectors |
| Kronecker quiver read as finite: only `10 + 01` at `11` | 1 predicted; 4 classes over $`\mathbb{F}_2`$, 5 over $`\mathbb{F}_3`$, 7 over $`\mathbb{F}_5`$ | $`q(11) = 0`$: the ratio of the two maps is a free parameter |
| Four lines `12111` split into $`q = 1`$ vectors | 45 predicted; 51 classes over $`\mathbb{F}_2`$, 52 over $`\mathbb{F}_3`$ | $`q(12111) = 0`$: extended $`D_4`$. The extra classes are four lines with exactly one pair equal, and four different lines with a free cross-ratio, impossible over $`\mathbb{F}_2`$, whose plane has only three lines |

In the last two rows the count grows with the field: the sign of a family, not of finitely many blocks.

---

## Code, from first principles, and it actually runs

The code checks the theorem's claims on 13 Dynkin diagrams and 5 extended ones, by three independent roads. Road one searches a box of integer vectors for $`d \geq 0`$ with $`q(d) = 1`$. Road two starts from the simple vectors $`e_i`$ and applies reflections until nothing new appears, which is the reflection-functor road on dimension vectors. Road three never mentions $`q`$: it counts isomorphism classes of representations over $`\mathbb{F}_p`$ by Burnside's lemma (the number of orbits is the average number of fixed points), and compares the count with the number of ways to write $`d`$ as a sum of roots. Exact integer minors give positive definiteness, and the $`A_n`$ roots are matched with intervals.

### Python

```python
# Gabriel's theorem -- the check behind the card.  Nothing is imported.
# A quiver is (vertex count, list of arrows (tail, head)).  Three roads to the
# indecomposables: search the box for d >= 0 with q(d) = 1; close the simple
# roots under reflections; count representations over F_p by Burnside's lemma.
def q(Q, d):                                     # the Tits form
    return sum(x * x for x in d) - sum(d[a] * d[b] for a, b in Q[1])
def chain(n): return (n, [(i, i + 1) for i in range(n - 1)])
def dn(n): return (n, [(i, i + 1) for i in range(n - 2)] + [(n - 1, n - 3)])
def en(n): return (n, [(i, i + 1) for i in range(n - 2)] + [(2, n - 1)])
def s(d): return "-" + s([-x for x in d]) if min(d) < 0 else "".join(map(str, d))
def height(d): return (sum(d), [-x for x in d])
def yn(claim): return "yes" if claim else "no"

def box(n, top):                                 # every d with entries 0..top
    out = [()]
    for _ in range(n):
        out = [d + (v,) for d in out for v in range(top + 1)]
    return out
def roots_search(Q, top):                        # road 1: d >= 0 with q(d) = 1
    return sorted((d for d in box(Q[0], top) if q(Q, d) == 1), key=height)
def reflect(Q, d, i):                            # s_i: d_i -> neighbours - d_i
    nb = sum(d[b] for a, b in Q[1] if a == i) + sum(d[a] for a, b in Q[1] if b == i)
    return d[:i] + (nb - d[i],) + d[i + 1:]

def roots_reflect(Q):                            # road 2: reflect the simple roots
    found = {tuple(int(j == i) for j in range(Q[0])) for i in range(Q[0])}
    todo = list(found)
    while todo:
        d = todo.pop()
        for i in range(Q[0]):
            e = reflect(Q, d, i)
            if min(e) >= 0 and e not in found:
                found.add(e)
                todo.append(e)
    return sorted(found, key=height)

def minors(Q):                                   # leading minors of 2I - A - A^T
    n = Q[0]
    M = [[2 * (i == j) for j in range(n)] for i in range(n)]
    for a, b in Q[1] + [(b, a) for a, b in Q[1]]:
        M[a][b] -= 1
    prev, out = 1, []
    for k in range(n):                           # Bareiss: exact integer steps
        out.append(M[k][k])
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
    return out

def mul(A, B, r, k, c, p):                       # (r x k)(k x c) over F_p
    return tuple(sum(A[i * k + l] * B[l * c + j] for l in range(k)) % p for i in range(r) for j in range(c))

def invertible(A, m, p):                         # Gaussian elimination over F_p
    M = [list(A[i * m:(i + 1) * m]) for i in range(m)]
    for c in range(m):
        piv = next((r for r in range(c, m) if M[r][c]), None)
        if piv is None:
            return False
        M[c], M[piv] = M[piv], M[c]
        for r in range(c + 1, m):
            f = M[r][c] * pow(M[c][c], p - 2, p) % p
            M[r] = [(x - f * y) % p for x, y in zip(M[r], M[c])]
    return True

def classes(Q, d, p):                            # road 3: orbits of GL(d) on Rep(Q, d)
    mats = {(a, b): box(d[a] * d[b], p - 1) for a, b in Q[1]}
    tuples, total = [()], 0
    for x in d:
        tuples = [t + (g,) for t in tuples for g in box(x * x, p - 1) if invertible(g, x, p)]
    for g in tuples:                             # Burnside: average the fixed points
        fix = 1
        for a, b in Q[1]:
            fix *= sum(1 for M in mats[(a, b)] if mul(g[b], M, d[b], d[b], d[a], p)
                       == mul(M, g[a], d[b], d[a], d[a], p))
        total += fix
    return total // len(tuples)

def splittings(d, roots, i=0):                   # multisets of roots adding to d
    if not any(d) or i == len(roots):
        return int(not any(d))
    rest = tuple(x - y for x, y in zip(d, roots[i]))
    return splittings(d, roots, i + 1) + (splittings(rest, roots, i) if min(rest) >= 0 else 0)

A3, A3b, D4 = chain(3), (3, [(0, 1), (2, 1)]), (4, [(0, 1), (2, 1), (3, 1)])
KRON, D4X = (2, [(0, 1), (0, 1)]), (5, [(0, 1), (2, 1), (3, 1), (4, 1)])
r3, r4 = roots_search(A3, 2), roots_search(D4, 3)
print(f"house quiver 1 -> 2 -> 3: paths e1 e2 e3 a b ba = {3 + 2 + 1}, the triangular 3 x 3 matrices")
print(f"A_3 roots by search: {' '.join(map(s, r3))} -> {len(r3)}")
print(f"A_3 q at 111, 101, 121: {q(A3, (1, 1, 1))}, {q(A3, (1, 0, 1))}, {q(A3, (1, 2, 1))}")
print("s_3 at the sink 3: " + ", ".join(f"{s(d)}->{s(reflect(A3, d, 2))}" for d in r3))
for ends, mid in [([(0, 0, 1), (0, 1, 0)], [(0, 1, 1)]), ([(0, 1, 1), (1, 1, 0)], [(1, 1, 1), (0, 1, 0)]),
                  ([(0, 1, 0), (1, 0, 0)], [(1, 1, 0)])]:
    add = [tuple(sum(c) for c in zip(*ds)) for ds in (ends, mid)]
    print(f"almost split sequence: ends {' + '.join(map(s, ends))}, middle {' + '.join(map(s, mid))}: "
          f"equal sums {yn(add[0] == add[1])}")
print(f"D_4 roots (centre second): {' '.join(map(s, r4))} -> {len(r4)}, q({s(r4[-1])}) = {q(D4, r4[-1])}")
counts = []
for name, Q, top in [("A_1", chain(1), 2), ("A_2", chain(2), 2), ("A_3", A3, 2), ("A_4", chain(4), 2),
                     ("A_5", chain(5), 2), ("A_6", chain(6), 2), ("D_4", dn(4), 2), ("D_5", dn(5), 2),
                     ("D_6", dn(6), 2), ("D_7", dn(7), 2), ("E_6", en(6), 6), ("E_7", en(7), 6),
                     ("E_8", en(8), 6)]:
    a, b, m, n = roots_search(Q, top), roots_reflect(Q), minors(Q), Q[0]
    formula = n * (n + 1) // 2 if name[0] == "A" else n * (n - 1) if name[0] == "D" else "-"
    print(f"{name}: search {len(a)}, reflection {len(b)}, formula {formula}, top {s(b[-1])}, minors {m}")
    intervals = {tuple(int(i <= j < k) for j in range(n)) for i in range(n) for k in range(i + 1, n + 1)}
    assert a == b and min(m) > 0 and formula in (len(a), "-") and (name[0] != "A" or set(a) == intervals)
    counts.append(len(a))
for name, Q, dl in [("Kronecker", KRON, (1, 1)), ("four lines", D4X, (1, 2, 1, 1, 1)),
                    ("E~_6", (7, [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5), (5, 6)]), (1, 2, 3, 2, 1, 2, 1)),
                    ("E~_7", (8, [(i, i + 1) for i in range(6)] + [(3, 7)]), (1, 2, 3, 4, 3, 2, 1, 2)),
                    ("E~_8", (9, [(i, i + 1) for i in range(7)] + [(2, 8)]), (2, 4, 6, 5, 4, 3, 2, 1, 3))]:
    m = minors(Q)
    print(f"{name}: q({s(dl)}) = {q(Q, dl)}, minors {m}")
    assert q(Q, dl) == 0 and m[-1] == 0 and min(m[:-1]) > 0
print("Tits count dim Rep, dim GL, q:")
for name, Q, d in [("A_3 111", A3, (1, 1, 1)), ("D_4 1211", D4, (1, 2, 1, 1)),
                   ("Kronecker 11", KRON, (1, 1)), ("four lines 12111", D4X, (1, 2, 1, 1, 1))]:
    rep, gl = sum(d[a] * d[b] for a, b in Q[1]), sum(x * x for x in d)
    print(f"  {name}: {rep}, {gl}, {gl - rep}")
print("iso classes over F_p by Burnside against splittings into roots:")
for name, Q, d, p in [("A_3", A3, (1, 1, 1), 2), ("A_3", A3, (1, 2, 1), 2), ("A_3", A3, (2, 2, 2), 2),
                      ("1->2<-3", A3b, (1, 1, 1), 2), ("1->2<-3", A3b, (1, 2, 1), 3),
                      ("D_4", D4, (1, 2, 1, 1), 2), ("D_4", D4, (1, 2, 1, 1), 3), ("D_4", D4, (1, 2, 2, 1), 2)]:
    c, sp = classes(Q, d, p), splittings(d, roots_search(Q, max(d)))
    print(f"  {name} {s(d)} over F_{p}: {c} classes, {sp} splittings")
    assert c == sp                               # Gabriel plus Krull-Schmidt, by brute force
k2, k3, k5 = (classes(KRON, (1, 1), p) for p in (2, 3, 5))
f2, f3 = classes(D4X, (1, 2, 1, 1, 1), 2), classes(D4X, (1, 2, 1, 1, 1), 3)
neg = [d for d in box(3, 2) if q(A3, tuple(x - 1 for x in d)) == 1]
print(f"mistake 1, negative vectors allowed: {len(neg)} solutions of q = 1 for A_3, not 6")
print(f"mistake 2, Kronecker 11 over F_2, F_3, F_5: {k2}, {k3}, {k5} classes, "
      f"splittings {splittings((1, 1), [(1, 0), (0, 1)])}")
print(f"mistake 3, four lines 12111 over F_2 and F_3: {f2} and {f3} classes, "
      f"splittings {splittings((1, 2, 1, 1, 1), roots_search(D4X, 2))}")
assert r3 == [(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 0), (0, 1, 1), (1, 1, 1)]
assert counts[-3:] == [36, 63, 120] and len(r4) == 12 and r4[-1] == (1, 2, 1, 1)
assert len(neg) == 12 and (k2, k3, k5) == (4, 5, 7) and f3 > f2
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
house quiver 1 -> 2 -> 3: paths e1 e2 e3 a b ba = 6, the triangular 3 x 3 matrices
A_3 roots by search: 100 010 001 110 011 111 -> 6
A_3 q at 111, 101, 121: 1, 2, 2
s_3 at the sink 3: 100->100, 010->011, 001->-001, 110->111, 011->010, 111->110
almost split sequence: ends 001 + 010, middle 011: equal sums yes
almost split sequence: ends 011 + 110, middle 111 + 010: equal sums yes
almost split sequence: ends 010 + 100, middle 110: equal sums yes
D_4 roots (centre second): 1000 0100 0010 0001 1100 0110 0101 1110 1101 0111 1111 1211 -> 12, q(1211) = 1
A_1: search 1, reflection 1, formula 1, top 1, minors [2]
A_2: search 3, reflection 3, formula 3, top 11, minors [2, 3]
A_3: search 6, reflection 6, formula 6, top 111, minors [2, 3, 4]
A_4: search 10, reflection 10, formula 10, top 1111, minors [2, 3, 4, 5]
A_5: search 15, reflection 15, formula 15, top 11111, minors [2, 3, 4, 5, 6]
A_6: search 21, reflection 21, formula 21, top 111111, minors [2, 3, 4, 5, 6, 7]
D_4: search 12, reflection 12, formula 12, top 1211, minors [2, 3, 4, 4]
D_5: search 20, reflection 20, formula 20, top 12211, minors [2, 3, 4, 5, 4]
D_6: search 30, reflection 30, formula 30, top 122211, minors [2, 3, 4, 5, 6, 4]
D_7: search 42, reflection 42, formula 42, top 1222211, minors [2, 3, 4, 5, 6, 7, 4]
E_6: search 36, reflection 36, formula -, top 123212, minors [2, 3, 4, 5, 6, 3]
E_7: search 63, reflection 63, formula -, top 2343212, minors [2, 3, 4, 5, 6, 7, 2]
E_8: search 120, reflection 120, formula -, top 24654323, minors [2, 3, 4, 5, 6, 7, 8, 1]
Kronecker: q(11) = 0, minors [2, 0]
four lines: q(12111) = 0, minors [2, 3, 4, 4, 0]
E~_6: q(1232121) = 0, minors [2, 3, 4, 5, 6, 3, 0]
E~_7: q(12343212) = 0, minors [2, 3, 4, 5, 6, 7, 8, 0]
E~_8: q(246543213) = 0, minors [2, 3, 4, 5, 6, 7, 8, 9, 0]
Tits count dim Rep, dim GL, q:
  A_3 111: 2, 3, 1
  D_4 1211: 6, 7, 1
  Kronecker 11: 2, 2, 0
  four lines 12111: 8, 8, 0
iso classes over F_p by Burnside against splittings into roots:
  A_3 111 over F_2: 4 classes, 4 splittings
  A_3 121 over F_2: 5 classes, 5 splittings
  A_3 222 over F_2: 10 classes, 10 splittings
  1->2<-3 111 over F_2: 4 classes, 4 splittings
  1->2<-3 121 over F_3: 5 classes, 5 splittings
  D_4 1211 over F_2: 15 classes, 15 splittings
  D_4 1211 over F_3: 15 classes, 15 splittings
  D_4 1221 over F_2: 20 classes, 20 splittings
mistake 1, negative vectors allowed: 12 solutions of q = 1 for A_3, not 6
mistake 2, Kronecker 11 over F_2, F_3, F_5: 4, 5, 7 classes, splittings 1
mistake 3, four lines 12111 over F_2 and F_3: 51 and 52 classes, splittings 45
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Gabriel's theorem -- the same check as the Python, in Rust.  No crates.
// A quiver is (vertex count, list of arrows (tail, head)).  Three roads to the
// indecomposables: search the box for d >= 0 with q(d) = 1; close the simple
// roots under reflections; count representations over F_p by Burnside's lemma.
use std::collections::HashSet;
type Quiver = (usize, Vec<(usize, usize)>);
type V = Vec<i64>;

fn q(qv: &Quiver, d: &[i64]) -> i64 {                 // the Tits form
    d.iter().map(|x| x * x).sum::<i64>() - qv.1.iter().map(|&(a, b)| d[a] * d[b]).sum::<i64>()
}
fn chain(n: usize) -> Quiver { (n, (0..n - 1).map(|i| (i, i + 1)).collect()) }
fn dn(n: usize) -> Quiver { let mut a: Vec<_> = (0..n - 2).map(|i| (i, i + 1)).collect(); a.push((n - 1, n - 3)); (n, a) }
fn en(n: usize) -> Quiver { let mut a: Vec<_> = (0..n - 2).map(|i| (i, i + 1)).collect(); a.push((2, n - 1)); (n, a) }
fn s(d: &[i64]) -> String {
    if d.iter().any(|&x| x < 0) { return format!("-{}", s(&d.iter().map(|x| -x).collect::<V>())); }
    d.iter().map(|x| x.to_string()).collect()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn join(ds: &[V], sep: &str) -> String { ds.iter().map(|d| s(d)).collect::<Vec<_>>().join(sep) }
fn by_height(v: &mut Vec<V>) { v.sort_by(|x, y| x.iter().sum::<i64>().cmp(&y.iter().sum::<i64>()).then(y.cmp(x))) }
fn boxx(n: usize, top: i64) -> Vec<V> {               // every d with entries 0..top
    let mut out: Vec<V> = vec![vec![]];
    for _ in 0..n {
        out = out.iter().flat_map(|d| (0..=top).map(move |v| { let mut e = d.clone(); e.push(v); e })).collect();
    }
    out
}
fn roots_search(qv: &Quiver, top: i64) -> Vec<V> {    // road 1: d >= 0 with q(d) = 1
    let mut r: Vec<V> = boxx(qv.0, top).into_iter().filter(|d| q(qv, d) == 1).collect();
    by_height(&mut r); r
}
fn reflect(qv: &Quiver, d: &[i64], i: usize) -> V {   // s_i: d_i -> neighbours - d_i
    let nb: i64 = qv.1.iter().map(|&(a, b)| if a == i { d[b] } else if b == i { d[a] } else { 0 }).sum();
    let mut e = d.to_vec(); e[i] = nb - d[i]; e
}
fn roots_reflect(qv: &Quiver) -> Vec<V> {             // road 2: reflect the simple roots
    let n = qv.0;
    let mut found: HashSet<V> = (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect();
    let mut todo: Vec<V> = found.iter().cloned().collect();
    while let Some(d) = todo.pop() {
        for i in 0..n {
            let e = reflect(qv, &d, i);
            if e.iter().all(|&x| x >= 0) && found.insert(e.clone()) { todo.push(e) }
        }
    }
    let mut r: Vec<V> = found.into_iter().collect();
    by_height(&mut r); r
}
fn minors(qv: &Quiver) -> V {                         // leading minors of 2I - A - A^T
    let n = qv.0;
    let mut m: Vec<V> = (0..n).map(|i| (0..n).map(|j| 2 * (i == j) as i64).collect()).collect();
    for &(a, b) in &qv.1 { m[a][b] -= 1; m[b][a] -= 1; }
    let (mut prev, mut out) = (1i64, vec![]);
    for k in 0..n {                                   // Bareiss: exact integer steps
        out.push(m[k][k]);
        for i in k + 1..n {
            for j in k + 1..n { m[i][j] = (m[i][j] * m[k][k] - m[i][k] * m[k][j]) / prev; }
        }
        prev = m[k][k];
    }
    out
}
fn mul(a: &[i64], b: &[i64], r: usize, k: usize, c: usize, p: i64) -> V {
    (0..r * c).map(|x| (0..k).map(|l| a[(x / c) * k + l] * b[l * c + x % c]).sum::<i64>() % p).collect()
}
fn invertible(a: &[i64], m: usize, p: i64) -> bool {  // Gaussian elimination over F_p
    let mut mm: Vec<V> = (0..m).map(|i| a[i * m..(i + 1) * m].to_vec()).collect();
    for c in 0..m {
        let piv = match (c..m).find(|&r| mm[r][c] != 0) { Some(r) => r, None => return false };
        mm.swap(c, piv);
        let mut inv = 1;
        for _ in 0..p - 2 { inv = inv * mm[c][c] % p }
        for r in c + 1..m {
            let f = mm[r][c] * inv % p;
            for j in 0..m { mm[r][j] = ((mm[r][j] - f * mm[c][j]) % p + p) % p }
        }
    }
    true
}
fn classes(qv: &Quiver, d: &[i64], p: i64) -> i64 {   // road 3: orbits of GL(d) on Rep(Q, d)
    let du: Vec<usize> = d.iter().map(|&x| x as usize).collect();
    let mats: Vec<Vec<V>> = qv.1.iter().map(|&(a, b)| boxx(du[a] * du[b], p - 1)).collect();
    let mut tuples: Vec<Vec<V>> = vec![vec![]];
    for &x in &du {
        let gl: Vec<V> = boxx(x * x, p - 1).into_iter().filter(|g| invertible(g, x, p)).collect();
        tuples = tuples.iter().flat_map(|t| gl.iter().map(move |g| { let mut u = t.clone(); u.push(g.clone()); u })).collect();
    }
    let mut total = 0;
    for g in &tuples {                                // Burnside: average the fixed points
        let mut fix = 1;
        for (k, &(a, b)) in qv.1.iter().enumerate() {
            fix *= mats[k].iter().filter(|m| mul(&g[b], m, du[b], du[b], du[a], p) == mul(m, &g[a], du[b], du[a], du[a], p)).count() as i64;
        }
        total += fix;
    }
    total / tuples.len() as i64
}
fn splittings(d: &[i64], roots: &[V], i: usize) -> i64 {  // multisets of roots adding to d
    if d.iter().all(|&x| x == 0) || i == roots.len() { return d.iter().all(|&x| x == 0) as i64; }
    let rest: V = d.iter().zip(&roots[i]).map(|(x, y)| x - y).collect();
    splittings(d, roots, i + 1) + if rest.iter().all(|&x| x >= 0) { splittings(&rest, roots, i) } else { 0 }
}
fn main() {
    let (a3, a3b, d4): (Quiver, Quiver, Quiver) = (chain(3), (3, vec![(0, 1), (2, 1)]), (4, vec![(0, 1), (2, 1), (3, 1)]));
    let (kron, d4x): (Quiver, Quiver) = ((2, vec![(0, 1), (0, 1)]), (5, vec![(0, 1), (2, 1), (3, 1), (4, 1)]));
    let (r3, r4) = (roots_search(&a3, 2), roots_search(&d4, 3));
    println!("house quiver 1 -> 2 -> 3: paths e1 e2 e3 a b ba = {}, the triangular 3 x 3 matrices", 3 + 2 + 1);
    println!("A_3 roots by search: {} -> {}", join(&r3, " "), r3.len());
    println!("A_3 q at 111, 101, 121: {}, {}, {}", q(&a3, &[1, 1, 1]), q(&a3, &[1, 0, 1]), q(&a3, &[1, 2, 1]));
    let refl: Vec<String> = r3.iter().map(|d| format!("{}->{}", s(d), s(&reflect(&a3, d, 2)))).collect();
    println!("s_3 at the sink 3: {}", refl.join(", "));
    let ar: Vec<(Vec<V>, Vec<V>)> = vec![(vec![vec![0, 0, 1], vec![0, 1, 0]], vec![vec![0, 1, 1]]),
        (vec![vec![0, 1, 1], vec![1, 1, 0]], vec![vec![1, 1, 1], vec![0, 1, 0]]), (vec![vec![0, 1, 0], vec![1, 0, 0]], vec![vec![1, 1, 0]])];
    for (ends, mid) in &ar {
        let add = |ds: &Vec<V>| -> V { (0..3).map(|j| ds.iter().map(|d| d[j]).sum()).collect() };
        println!("almost split sequence: ends {}, middle {}: equal sums {}", join(ends, " + "), join(mid, " + "), yn(add(ends) == add(mid)));
    }
    println!("D_4 roots (centre second): {} -> {}, q({}) = {}", join(&r4, " "), r4.len(), s(&r4[11]), q(&d4, &r4[11]));
    let mut counts = vec![];
    let fam: Vec<(&str, Quiver, i64)> = vec![("A_1", chain(1), 2), ("A_2", chain(2), 2), ("A_3", chain(3), 2), ("A_4", chain(4), 2),
        ("A_5", chain(5), 2), ("A_6", chain(6), 2), ("D_4", dn(4), 2), ("D_5", dn(5), 2), ("D_6", dn(6), 2), ("D_7", dn(7), 2),
        ("E_6", en(6), 6), ("E_7", en(7), 6), ("E_8", en(8), 6)];
    for (name, qv, top) in &fam {
        let (a, b, m, n) = (roots_search(qv, *top), roots_reflect(qv), minors(qv), qv.0 as i64);
        let formula = if name.starts_with('A') { (n * (n + 1) / 2).to_string() } else if name.starts_with('D') { (n * (n - 1)).to_string() } else { "-".to_string() };
        println!("{}: search {}, reflection {}, formula {}, top {}, minors {:?}", name, a.len(), b.len(), formula, s(&b[b.len() - 1]), m);
        let mut intervals: Vec<V> = vec![];
        for i in 0..n { for k in i + 1..=n { intervals.push((0..n).map(|j| (i <= j && j < k) as i64).collect()) } }
        by_height(&mut intervals);
        assert!(a == b && m.iter().all(|&x| x > 0) && (formula == "-" || formula == a.len().to_string()) && (!name.starts_with('A') || a == intervals));
        counts.push(a.len());
    }
    let ext: Vec<(&str, Quiver, V)> = vec![("Kronecker", kron.clone(), vec![1, 1]), ("four lines", d4x.clone(), vec![1, 2, 1, 1, 1]),
        ("E~_6", (7, vec![(0, 1), (1, 2), (2, 3), (3, 4), (2, 5), (5, 6)]), vec![1, 2, 3, 2, 1, 2, 1]),
        ("E~_7", (8, { let mut a: Vec<_> = (0..6).map(|i| (i, i + 1)).collect(); a.push((3, 7)); a }), vec![1, 2, 3, 4, 3, 2, 1, 2]),
        ("E~_8", (9, { let mut a: Vec<_> = (0..7).map(|i| (i, i + 1)).collect(); a.push((2, 8)); a }), vec![2, 4, 6, 5, 4, 3, 2, 1, 3])];
    for (name, qv, dl) in &ext {
        let m = minors(qv);
        println!("{}: q({}) = {}, minors {:?}", name, s(dl), q(qv, dl), m);
        assert!(q(qv, dl) == 0 && m[m.len() - 1] == 0 && m[..m.len() - 1].iter().all(|&x| x > 0));
    }
    println!("Tits count dim Rep, dim GL, q:");
    for (name, qv, d) in [("A_3 111", &a3, vec![1, 1, 1]), ("D_4 1211", &d4, vec![1, 2, 1, 1]),
                          ("Kronecker 11", &kron, vec![1, 1]), ("four lines 12111", &d4x, vec![1, 2, 1, 1, 1])] {
        let (rep, gl): (i64, i64) = (qv.1.iter().map(|&(a, b)| d[a] * d[b]).sum(), d.iter().map(|x| x * x).sum());
        println!("  {}: {}, {}, {}", name, rep, gl, gl - rep);
    }
    println!("iso classes over F_p by Burnside against splittings into roots:");
    for (name, qv, d, p) in [("A_3", &a3, vec![1, 1, 1], 2), ("A_3", &a3, vec![1, 2, 1], 2), ("A_3", &a3, vec![2, 2, 2], 2),
        ("1->2<-3", &a3b, vec![1, 1, 1], 2), ("1->2<-3", &a3b, vec![1, 2, 1], 3), ("D_4", &d4, vec![1, 2, 1, 1], 2),
        ("D_4", &d4, vec![1, 2, 1, 1], 3), ("D_4", &d4, vec![1, 2, 2, 1], 2)] {
        let (c, sp) = (classes(qv, &d, p), splittings(&d, &roots_search(qv, *d.iter().max().unwrap()), 0));
        println!("  {} {} over F_{}: {} classes, {} splittings", name, s(&d), p, c, sp);
        assert!(c == sp);                             // Gabriel plus Krull-Schmidt, by brute force
    }
    let (k2, k3, k5) = (classes(&kron, &[1, 1], 2), classes(&kron, &[1, 1], 3), classes(&kron, &[1, 1], 5));
    let (f2, f3) = (classes(&d4x, &[1, 2, 1, 1, 1], 2), classes(&d4x, &[1, 2, 1, 1, 1], 3));
    let neg = boxx(3, 2).iter().filter(|d| q(&a3, &d.iter().map(|x| x - 1).collect::<V>()) == 1).count();
    println!("mistake 1, negative vectors allowed: {} solutions of q = 1 for A_3, not 6", neg);
    println!("mistake 2, Kronecker 11 over F_2, F_3, F_5: {}, {}, {} classes, splittings {}", k2, k3, k5,
             splittings(&[1, 1], &[vec![1, 0], vec![0, 1]], 0));
    println!("mistake 3, four lines 12111 over F_2 and F_3: {} and {} classes, splittings {}", f2, f3,
             splittings(&[1, 2, 1, 1, 1], &roots_search(&d4x, 2), 0));
    assert!(r3 == vec![vec![1, 0, 0], vec![0, 1, 0], vec![0, 0, 1], vec![1, 1, 0], vec![0, 1, 1], vec![1, 1, 1]]);
    assert!(counts[10..] == [36, 63, 120] && r4.len() == 12 && r4[11] == vec![1, 2, 1, 1]);
    assert!(neg == 12 && (k2, k3, k5) == (4, 5, 7) && f3 > f2);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
house quiver 1 -> 2 -> 3: paths e1 e2 e3 a b ba = 6, the triangular 3 x 3 matrices
A_3 roots by search: 100 010 001 110 011 111 -> 6
A_3 q at 111, 101, 121: 1, 2, 2
s_3 at the sink 3: 100->100, 010->011, 001->-001, 110->111, 011->010, 111->110
almost split sequence: ends 001 + 010, middle 011: equal sums yes
almost split sequence: ends 011 + 110, middle 111 + 010: equal sums yes
almost split sequence: ends 010 + 100, middle 110: equal sums yes
D_4 roots (centre second): 1000 0100 0010 0001 1100 0110 0101 1110 1101 0111 1111 1211 -> 12, q(1211) = 1
A_1: search 1, reflection 1, formula 1, top 1, minors [2]
A_2: search 3, reflection 3, formula 3, top 11, minors [2, 3]
A_3: search 6, reflection 6, formula 6, top 111, minors [2, 3, 4]
A_4: search 10, reflection 10, formula 10, top 1111, minors [2, 3, 4, 5]
A_5: search 15, reflection 15, formula 15, top 11111, minors [2, 3, 4, 5, 6]
A_6: search 21, reflection 21, formula 21, top 111111, minors [2, 3, 4, 5, 6, 7]
D_4: search 12, reflection 12, formula 12, top 1211, minors [2, 3, 4, 4]
D_5: search 20, reflection 20, formula 20, top 12211, minors [2, 3, 4, 5, 4]
D_6: search 30, reflection 30, formula 30, top 122211, minors [2, 3, 4, 5, 6, 4]
D_7: search 42, reflection 42, formula 42, top 1222211, minors [2, 3, 4, 5, 6, 7, 4]
E_6: search 36, reflection 36, formula -, top 123212, minors [2, 3, 4, 5, 6, 3]
E_7: search 63, reflection 63, formula -, top 2343212, minors [2, 3, 4, 5, 6, 7, 2]
E_8: search 120, reflection 120, formula -, top 24654323, minors [2, 3, 4, 5, 6, 7, 8, 1]
Kronecker: q(11) = 0, minors [2, 0]
four lines: q(12111) = 0, minors [2, 3, 4, 4, 0]
E~_6: q(1232121) = 0, minors [2, 3, 4, 5, 6, 3, 0]
E~_7: q(12343212) = 0, minors [2, 3, 4, 5, 6, 7, 8, 0]
E~_8: q(246543213) = 0, minors [2, 3, 4, 5, 6, 7, 8, 9, 0]
Tits count dim Rep, dim GL, q:
  A_3 111: 2, 3, 1
  D_4 1211: 6, 7, 1
  Kronecker 11: 2, 2, 0
  four lines 12111: 8, 8, 0
iso classes over F_p by Burnside against splittings into roots:
  A_3 111 over F_2: 4 classes, 4 splittings
  A_3 121 over F_2: 5 classes, 5 splittings
  A_3 222 over F_2: 10 classes, 10 splittings
  1->2<-3 111 over F_2: 4 classes, 4 splittings
  1->2<-3 121 over F_3: 5 classes, 5 splittings
  D_4 1211 over F_2: 15 classes, 15 splittings
  D_4 1211 over F_3: 15 classes, 15 splittings
  D_4 1221 over F_2: 20 classes, 20 splittings
mistake 1, negative vectors allowed: 12 solutions of q = 1 for A_3, not 6
mistake 2, Kronecker 11 over F_2, F_3, F_5: 4, 5, 7 classes, splittings 1
mistake 3, four lines 12111 over F_2 and F_3: 51 and 52 classes, splittings 45
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the Tits form facts for $`A_n`$, at every size and orientation, and checks the worked numbers exactly.

- Take any $`n`$ and any orientation of the path $`A_n`$. Then the vectors $`d \geq 0`$ with $`q(d) = 1`$ are exactly those 1 on an interval of dots, 0 elsewhere.
- Keep that quiver. Then there are $`n(n+1)/2`$ such vectors.
- Keep that quiver. Then $`2q(d) = d^{\mathsf T} C d`$, with $`C`$ the Cartan matrix of the path.
- Keep that quiver. Then $`q(d) > 0`$ at every nonzero integer vector $`d`$: the form is positive definite.
- Take any quiver with no arrow from dot $`i`$ back to itself. Then $`q(s_i(d)) = q(d)`$ for every $`d`$, and $`s_i(e_i) = -e_i`$.
- Take $`1 \to 2 \to 3`$. Then $`q(111) = 1`$, and $`q(101) = q(121) = 2`$.
- Keep $`1 \to 2 \to 3`$. Then `100`, `010`, `001`, `110`, `011`, `111` have $`q = 1`$, and no other vector with entries 0, 1, 2 does.
- Take $`1 \to 2 \leftarrow 3`$. Then the same six vectors with entries 0, 1, 2 have $`q = 1`$.
- Take $`1 \to 2 \to 3`$ with entries −1, 0 or 1. Then 12 vectors have $`q = 1`$, not 6.
- Take the sink 3 of $`1 \to 2 \to 3`$. Then $`s_3`$ sends `010` to `011`, `111` to `110`, and `001` to `-001`.
- Take $`D_4`$ with three arrows into the second dot. Then $`q(1211) = 1`$, and 12 vectors with entries 0, 1, 2 have $`q = 1`$.
- Take the Kronecker quiver and the four lines. Then $`q(11) = 0`$ and $`q(12111) = 0`$.
- Take the extended $`E_6`$, $`E_7`$ and $`E_8`$. Then $`q`$ is 0 at `1232121`, `12343212` and `246543213`.
- The last leading minor of $`C`$ is 4 for $`A_3`$ and $`D_4`$, and 3, 2, 1 for $`E_6`$, $`E_7`$, $`E_8`$.

Representations, reflection functors, the full $`D`$ and $`E`$ root lists and the class counts are left to the Python and Rust checks.

```lean
-- Gabriel's theorem: for every orientation of the path A_n the Tits form is positive definite, its positive roots are the n(n+1)/2 interval vectors, and reflections keep the form.
import Mathlib.LinearAlgebra.Matrix.Cartan.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Set.Card

open Matrix

/-- A quiver on the dots `0, …, n-1`, given by its arrows `(tail, head)`: `ofEdges n l i j` is the
number of arrows from `i` to `j`, so a double arrow is listed twice. -/
def ofEdges (n : ℕ) (l : List (ℕ × ℕ)) : Fin n → Fin n → ℕ :=
  fun i j => l.count (i.val, j.val)

/-- The path quiver `1 → 2 → ⋯ → n` (type `A_n`), as arrow counts: one arrow from `i` to `i + 1`. -/
def pathQuiver (n : ℕ) : Fin n → Fin n → ℕ :=
  fun i j => if i.val + 1 = j.val then 1 else 0

/-- The Tits form of a quiver `Q` (with `Q i j` arrows from `i` to `j`):
`q(d) = ∑ dᵢ² - ∑_{arrows i → j} dᵢ dⱼ`. -/
def titsForm {n : ℕ} (Q : Fin n → Fin n → ℕ) (d : Fin n → ℤ) : ℤ :=
  ∑ i, d i ^ 2 - ∑ i, ∑ j, (Q i j : ℤ) * d i * d j

/-- The reflection `sᵢ` at dot `i`: the `i`th entry becomes the sum of its neighbours' entries
(counted with the number of arrows, either way) minus itself; the other entries stay. -/
def reflect {n : ℕ} (Q : Fin n → Fin n → ℕ) (i : Fin n) (d : Fin n → ℤ) : Fin n → ℤ :=
  Function.update d i ((∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d j) - d i)


/-- Extension by zero of `d` to all natural numbers. -/
def extN {n : ℕ} (d : Fin n → ℤ) (k : ℕ) : ℤ := if h : k < n then d ⟨k, h⟩ else 0

/-- Shift a sequence one step right, putting `0` in front. -/
def shiftN (e : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | k + 1 => e k

lemma extN_val {n : ℕ} (d : Fin n → ℤ) (i : Fin n) : extN d i.val = d i := by
  simp [extN, i.isLt]

lemma extN_ge {n : ℕ} (d : Fin n → ℤ) (k : ℕ) (h : n ≤ k) : extN d k = 0 := by
  simp [extN]; omega

lemma sym_sum {n : ℕ} (Q : Fin n → Fin n → ℕ) (d : Fin n → ℤ) :
    2 * ∑ i, ∑ j, (Q i j : ℤ) * d i * d j = ∑ i, ∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d i * d j := by
  rw [two_mul]
  nth_rewrite 2 [Finset.sum_comm]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  push_cast; ring

lemma path_sum {n : ℕ} (d : Fin n → ℤ) :
    ∑ i : Fin n, ∑ j : Fin n, (if i.val + 1 = j.val then d i * d j else 0) =
      ∑ k ∈ Finset.range n, extN d k * extN d (k + 1) := by
  rw [← Fin.sum_univ_eq_sum_range (fun k => extN d k * extN d (k + 1)) n]
  refine Finset.sum_congr rfl fun i _ => ?_
  have : ∀ j : Fin n, (if i.val + 1 = j.val then d i * d j else 0) =
      (fun k : ℕ => if i.val + 1 = k then extN d i.val * extN d k else 0) j.val := by
    intro j; simp [extN_val]
  simp_rw [this]
  rw [Fin.sum_univ_eq_sum_range (fun k : ℕ => if i.val + 1 = k then extN d i.val * extN d k else 0) n,
    Finset.sum_ite_eq]
  split_ifs with h
  · rfl
  · rw [extN_ge d (i.val + 1) (by simp at h; omega)]; simp

lemma adj_sum {n : ℕ} (Q : Fin n → Fin n → ℕ)
    (hQ : ∀ i j : Fin n, Q i j + Q j i = if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0)
    (d : Fin n → ℤ) :
    ∑ i, ∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d i * d j =
      2 * ∑ k ∈ Finset.range n, extN d k * extN d (k + 1) := by
  have h : ∀ i j : Fin n, ((Q i j + Q j i : ℕ) : ℤ) * d i * d j =
      (if i.val + 1 = j.val then d i * d j else 0) + (if j.val + 1 = i.val then d j * d i else 0) := by
    intro i j
    rw [hQ i j]
    split_ifs <;> first | omega | push_cast; ring
  simp_rw [h, Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun i j => if j.val + 1 = i.val then d j * d i else 0), path_sum]
  ring

lemma two_tits {n : ℕ} (Q : Fin n → Fin n → ℕ)
    (hQ : ∀ i j : Fin n, Q i j + Q j i = if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0)
    (d : Fin n → ℤ) :
    2 * titsForm Q d = ∑ k ∈ Finset.range (n + 1),
      (shiftN (extN d) k - shiftN (extN d) (k + 1)) ^ 2 := by
  have h1 : 2 * titsForm Q d = 2 * ∑ k ∈ Finset.range n, extN d k ^ 2
      - 2 * ∑ k ∈ Finset.range n, extN d k * extN d (k + 1) := by
    rw [titsForm, mul_sub, sym_sum, adj_sum Q hQ,
      ← Fin.sum_univ_eq_sum_range (fun k => extN d k ^ 2) n]
    simp [extN_val]
  have h2 : ∑ k ∈ Finset.range n, extN d (k + 1) ^ 2 + extN d 0 ^ 2 =
      ∑ k ∈ Finset.range n, extN d k ^ 2 + extN d n ^ 2 := by
    rw [← Finset.sum_range_succ' (fun k => extN d k ^ 2), Finset.sum_range_succ]
  rw [extN_ge d n le_rfl] at h2
  rw [h1, Finset.sum_range_succ']
  simp only [shiftN]
  simp only [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  have h3 : ∑ k ∈ Finset.range n, 2 * extN d k * extN d (k + 1) =
      2 * ∑ k ∈ Finset.range n, extN d k * extN d (k + 1) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => by ring
  rw [h3]
  linarith


lemma const_of_sum_sq_zero (N : ℕ) (z : ℕ → ℤ)
    (h : ∑ k ∈ Finset.range N, (z k - z (k + 1)) ^ 2 = 0) : ∀ k ≤ N, z k = z 0 := by
  have h' := (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => sq_nonneg (z k - z (k + 1)))).1 h
  intro k hk
  induction k with
  | zero => rfl
  | succ k ih =>
    have := h' k (Finset.mem_range.2 (by omega))
    have : z k = z (k + 1) := by nlinarith [sq_eq_zero_iff.1 this]
    rw [← this, ih (by omega)]

lemma step_lemma (N : ℕ) : ∀ y : ℕ → ℤ, y 0 = 1 → y N = 0 →
    ∑ k ∈ Finset.range N, (y k - y (k + 1)) ^ 2 = 1 →
    ∃ b < N, ∀ k ≤ N, y k = if k ≤ b then 1 else 0 := by
  induction N with
  | zero => intro y h0 hN _; simp_all
  | succ N ih =>
    intro y h0 hN hs
    rw [Finset.sum_range_succ'] at hs
    have hrest : 0 ≤ ∑ k ∈ Finset.range N, (y (k + 1) - y (k + 1 + 1)) ^ 2 :=
      Finset.sum_nonneg fun k _ => sq_nonneg _
    by_cases h1 : y 1 = 1
    · obtain ⟨b, hb, hk⟩ := ih (fun k => y (k + 1)) h1 hN (by rw [h0, h1] at hs; simpa using hs)
      refine ⟨b + 1, by omega, fun k hk' => ?_⟩
      rcases k with _ | k
      · rw [h0]; simp
      · rw [hk k (by omega)]; split_ifs <;> omega
    · have hsq : 1 ≤ (y 0 - y 1) ^ 2 := by
        rw [h0]
        have : 1 - y 1 ≠ 0 := by omega
        nlinarith [Int.one_le_abs this, sq_abs (1 - y 1)]
      have hz : ∑ k ∈ Finset.range N, (y (k + 1) - y (k + 1 + 1)) ^ 2 = 0 := by linarith
      have hc := const_of_sum_sq_zero N (fun k => y (k + 1)) hz
      have hy1 : y 1 = 0 := by have := hc N le_rfl; simp only [zero_add] at this; omega
      refine ⟨0, by omega, fun k hk => ?_⟩
      rcases k with _ | k
      · rw [h0]; simp
      · have := hc k (by omega); simp only [zero_add] at this; rw [this, hy1]; simp

lemma root_lemma (N : ℕ) : ∀ x : ℕ → ℤ, x 0 = 0 → x N = 0 → (∀ k, 0 ≤ x k) →
    ∑ k ∈ Finset.range N, (x k - x (k + 1)) ^ 2 = 2 →
    ∃ a b, 0 < a ∧ a ≤ b ∧ b < N ∧ ∀ k ≤ N, x k = if a ≤ k ∧ k ≤ b then 1 else 0 := by
  induction N with
  | zero => intro x _ _ _ hs; simp at hs
  | succ N ih =>
    intro x h0 hN hpos hs
    rw [Finset.sum_range_succ'] at hs
    have hrest : 0 ≤ ∑ k ∈ Finset.range N, (x (k + 1) - x (k + 1 + 1)) ^ 2 :=
      Finset.sum_nonneg fun k _ => sq_nonneg _
    by_cases h1 : x 1 = 0
    · obtain ⟨a, b, ha, hab, hb, hk⟩ :=
        ih (fun k => x (k + 1)) h1 hN (fun k => hpos _) (by rw [h0, h1] at hs; simpa using hs)
      refine ⟨a + 1, b + 1, by omega, by omega, by omega, fun k hk' => ?_⟩
      rcases k with _ | k
      · rw [h0]; simp
      · rw [hk k (by omega)]; split_ifs <;> omega
    · have hx1 : 1 ≤ x 1 := by have := hpos 1; omega
      have hx1' : x 1 = 1 := by rw [h0] at hs; nlinarith
      obtain ⟨b, hb, hk⟩ := step_lemma N (fun k => x (k + 1)) hx1' hN
        (by rw [h0, hx1'] at hs; linarith)
      refine ⟨1, b + 1, by omega, by omega, by omega, fun k hk' => ?_⟩
      rcases k with _ | k
      · rw [h0]; simp
      · rw [hk k (by omega)]; split_ifs <;> omega

lemma interval_sum (n : ℕ) (a b : Fin n) (hab : a ≤ b) :
    ∑ k ∈ Finset.range (n + 1),
      (shiftN (extN (fun i : Fin n => if a ≤ i ∧ i ≤ b then (1 : ℤ) else 0)) k -
        shiftN (extN (fun i : Fin n => if a ≤ i ∧ i ≤ b then (1 : ℤ) else 0)) (k + 1)) ^ 2 = 2 := by
  have hab' : a.val ≤ b.val := hab
  have hterm : ∀ k ∈ Finset.range (n + 1),
      (shiftN (extN (fun i : Fin n => if a ≤ i ∧ i ≤ b then (1 : ℤ) else 0)) k -
        shiftN (extN (fun i : Fin n => if a ≤ i ∧ i ≤ b then (1 : ℤ) else 0)) (k + 1)) ^ 2 =
      (if a.val = k then 1 else 0) + (if b.val + 1 = k then 1 else 0) := by
    intro k hk
    rw [Finset.mem_range] at hk
    have ha := a.isLt; have hb := b.isLt
    rcases k with _ | k
    · simp only [shiftN, extN]
      simp only [Fin.le_iff_val_le_val]
      split_ifs <;> (try norm_num) <;> (try simp_all)
    · simp only [shiftN, extN]
      simp only [Fin.le_iff_val_le_val]
      split_ifs <;> (try norm_num) <;> (try simp_all) <;> omega
  rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.sum_ite_eq]
  have ha := a.isLt; have hb := b.isLt
  simp [Finset.mem_range]

lemma card_pairs (n : ℕ) :
    (Finset.univ.filter (fun p : Fin n × Fin n => p.1 ≤ p.2)).card = n * (n + 1) / 2 := by
  rw [Finset.card_filter, Fintype.sum_prod_type, Finset.sum_comm]
  have h : ∀ b : Fin n, (∑ a : Fin n, if a ≤ b then 1 else 0) = b.val + 1 := by
    intro b
    rw [← Finset.card_filter]
    have : Finset.univ.filter (fun a : Fin n => a ≤ b) = Finset.Iic b := by ext; simp
    rw [this, Fin.card_Iic]
  simp_rw [h]
  rw [Fin.sum_univ_eq_sum_range (fun k => k + 1) n]
  have hs : ∑ i ∈ Finset.range n, (i + 1) = ∑ i ∈ Finset.range (n + 1), i := by
    rw [Finset.sum_range_succ']; simp
  rw [hs]
  have := Finset.sum_range_id_mul_two (n + 1)
  simp only [Nat.add_sub_cancel] at this
  rw [show n * (n + 1) = (∑ i ∈ Finset.range (n + 1), i) * 2 by rw [this]; ring]
  simp


lemma tits_add_single {n : ℕ} (Q : Fin n → Fin n → ℕ) (d : Fin n → ℤ) (i : Fin n) (μ : ℤ)
    (hi : Q i i = 0) :
    titsForm Q (fun j => d j + if j = i then μ else 0) =
      titsForm Q d + μ * (2 * d i - ∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d j) + μ ^ 2 := by
  unfold titsForm
  have e1 : ∑ j, (d j + if j = i then μ else 0) ^ 2 = ∑ j, d j ^ 2 + 2 * d i * μ + μ ^ 2 := by
    simp only [add_sq, Finset.sum_add_distrib, mul_ite, mul_zero, ite_pow,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    simp
  have e2 : ∑ a, ∑ b, (Q a b : ℤ) * (d a + if a = i then μ else 0) * (d b + if b = i then μ else 0) =
      ∑ a, ∑ b, (Q a b : ℤ) * d a * d b + μ * ∑ b, (Q i b : ℤ) * d b +
        μ * ∑ a, (Q a i : ℤ) * d a + μ ^ 2 * (Q i i : ℤ) := by
    simp only [mul_add, add_mul, Finset.sum_add_distrib, mul_ite, ite_mul, mul_zero, zero_mul,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true, Finset.sum_ite_irrel, Finset.sum_const_zero]
    rw [Finset.mul_sum, Finset.mul_sum]
    ring_nf
    simp only [mul_comm, mul_left_comm, add_comm, add_left_comm]
  rw [e1, e2, hi]
  push_cast
  simp only [add_mul, Finset.sum_add_distrib]
  rw [mul_sub, mul_add, Finset.mul_sum, Finset.mul_sum]
  ring

#print axioms extN_val
#print axioms extN_ge
#print axioms sym_sum
#print axioms path_sum
#print axioms adj_sum
#print axioms two_tits
#print axioms const_of_sum_sq_zero
#print axioms step_lemma
#print axioms root_lemma
#print axioms interval_sum
#print axioms card_pairs
#print axioms tits_add_single

/-- Gabriel's theorem for type `A_n`, whatever the directions of the arrows: if the underlying graph
of the quiver `Q` is the path `1 - 2 - ⋯ - n` with single edges, then the dimension vectors `d ≥ 0`
with Tits form `q(d) = 1` (the positive roots, which match the indecomposable representations) are
exactly the vectors equal to 1 on an interval of dots `[a, b]` and 0 elsewhere, and there are
`n(n+1)/2` of them. -/
theorem positive_roots_of_A_n_are_intervals (n : ℕ) (Q : Fin n → Fin n → ℕ)
    (hQ : ∀ i j : Fin n, Q i j + Q j i = if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0) :
    (∀ d : Fin n → ℤ, (0 ≤ d ∧ titsForm Q d = 1 ↔
      ∃ a b : Fin n, a ≤ b ∧ d = fun i => if a ≤ i ∧ i ≤ b then 1 else 0)) ∧
    {d : Fin n → ℤ | 0 ≤ d ∧ titsForm Q d = 1}.ncard = n * (n + 1) / 2 := by
  have hroot : ∀ d : Fin n → ℤ, (0 ≤ d ∧ titsForm Q d = 1 ↔
      ∃ a b : Fin n, a ≤ b ∧ d = fun i => if a ≤ i ∧ i ≤ b then 1 else 0) := by
    intro d
    constructor
    · rintro ⟨hd, hq⟩
      have h2 := two_tits Q hQ d
      rw [hq] at h2
      have hpos : ∀ k, 0 ≤ shiftN (extN d) k := by
        intro k
        rcases k with _ | k
        · simp [shiftN]
        · simp only [shiftN, extN]
          split_ifs
          · exact hd _
          · exact le_rfl
      obtain ⟨a, b, ha, hab, hb, hk⟩ := root_lemma (n + 1) (shiftN (extN d)) rfl
        (by simp [shiftN, extN]) hpos (by rw [← h2]; ring)
      refine ⟨⟨a - 1, by omega⟩, ⟨b - 1, by omega⟩, Fin.le_iff_val_le_val.2 (by simp; omega), ?_⟩
      funext i
      have := hk (i.val + 1) (by omega)
      simp only [shiftN, extN_val] at this
      rw [this]
      simp only [Fin.le_iff_val_le_val]
      split_ifs <;> omega
    · rintro ⟨a, b, hab, rfl⟩
      refine ⟨fun i => by dsimp; split_ifs <;> norm_num, ?_⟩
      have h2 := two_tits Q hQ (fun i => if a ≤ i ∧ i ≤ b then 1 else 0)
      rw [interval_sum n a b hab] at h2
      linarith
  refine ⟨hroot, ?_⟩
  have hset : {d : Fin n → ℤ | 0 ≤ d ∧ titsForm Q d = 1} = Set.range
      (fun p : {p : Fin n × Fin n // p.1 ≤ p.2} => fun i : Fin n =>
        if p.1.1 ≤ i ∧ i ≤ p.1.2 then (1 : ℤ) else 0) := by
    ext d
    rw [Set.mem_ofPred_eq, hroot d, Set.mem_range]
    constructor
    · rintro ⟨a, b, hab, rfl⟩
      exact ⟨⟨(a, b), hab⟩, rfl⟩
    · rintro ⟨⟨⟨a, b⟩, hab⟩, rfl⟩
      exact ⟨a, b, hab, rfl⟩
  have hinj : Function.Injective (fun p : {p : Fin n × Fin n // p.1 ≤ p.2} => fun i : Fin n =>
      if p.1.1 ≤ i ∧ i ≤ p.1.2 then (1 : ℤ) else 0) := by
    rintro ⟨⟨a, b⟩, hab⟩ ⟨⟨a', b'⟩, hab'⟩ h
    have h1 := congrFun h a
    have h2 := congrFun h a'
    have h3 := congrFun h b
    have h4 := congrFun h b'
    simp only [Fin.le_iff_val_le_val] at h1 h2 h3 h4 hab hab'
    have ha : a = a' := by
      apply Fin.ext
      split_ifs at h1 h2 h3 h4 <;> omega
    have hb : b = b' := by
      apply Fin.ext
      split_ifs at h1 h2 h3 h4 <;> omega
    subst ha hb
    rfl
  rw [hset, Set.ncard_range_of_injective hinj, Nat.card_eq_fintype_card, Fintype.card_subtype,
    card_pairs]

/-- For any orientation of the path `A_n`, the Tits form is half the Cartan form,
`q(d) = ½ dᵀ C d` with `C` Mathlib's Cartan matrix of the path, and it is positive definite:
`q(d) > 0` at every nonzero integer vector `d`. -/
theorem tits_form_of_A_n_positive_definite (n : ℕ) (Q : Fin n → Fin n → ℕ)
    (hQ : ∀ i j : Fin n, Q i j + Q j i = if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0) :
    (∀ d : Fin n → ℤ, 2 * titsForm Q d = d ⬝ᵥ (CartanMatrix.A n *ᵥ d)) ∧
    (∀ d : Fin n → ℤ, d ≠ 0 → 0 < titsForm Q d) := by
  refine ⟨fun d => ?_, fun d hd => ?_⟩
  · have hA : ∀ i j : Fin n, d i * (CartanMatrix.A n i j * d j) =
        (if i = j then 2 * d i ^ 2 else 0) -
          ((if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0 : ℕ) : ℤ) * d i * d j := by
      intro i j
      by_cases h : i = j
      · subst h
        simp [CartanMatrix.A]
        ring
      · simp only [CartanMatrix.A, Matrix.of_apply, h, ite_false]
        split_ifs <;> push_cast <;> ring
    rw [titsForm, mul_sub, sym_sum]
    simp only [hQ]
    simp only [dotProduct, mulVec, Finset.mul_sum, hA, Finset.sum_sub_distrib, Finset.sum_ite_eq,
      Finset.mem_univ, ite_true]
  · have h2 := two_tits Q hQ d
    have hnn : 0 ≤ ∑ k ∈ Finset.range (n + 1),
        (shiftN (extN d) k - shiftN (extN d) (k + 1)) ^ 2 :=
      Finset.sum_nonneg fun k _ => sq_nonneg _
    by_contra hneg
    have hneg := not_lt.mp hneg
    have hz : ∑ k ∈ Finset.range (n + 1),
        (shiftN (extN d) k - shiftN (extN d) (k + 1)) ^ 2 = 0 := by linarith
    have hc := const_of_sum_sq_zero (n + 1) _ hz
    apply hd
    funext i
    have := hc (i.val + 1) (by omega)
    simp only [shiftN, extN_val] at this
    simpa using this

/-- For any quiver with no loop at dot `i`, the reflection `sᵢ` keeps the Tits form,
`q(sᵢ d) = q(d)`, and it sends the simple vector `eᵢ` to `-eᵢ`. -/
theorem reflection_keeps_tits_form {n : ℕ} (Q : Fin n → Fin n → ℕ) (i : Fin n) (hi : Q i i = 0) :
    (∀ d : Fin n → ℤ, titsForm Q (reflect Q i d) = titsForm Q d) ∧
    reflect Q i (Pi.single i 1) = -Pi.single i 1 := by
  refine ⟨fun d => ?_, ?_⟩
  · have hr : reflect Q i d = fun j => d j +
        if j = i then ((∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d j) - 2 * d i) else 0 := by
      funext j
      by_cases h : j = i
      · subst h
        simp [reflect]
        ring
      · simp [reflect, h]
    rw [hr, tits_add_single Q d i _ hi]
    ring
  · funext j
    by_cases h : j = i
    · subst h
      simp [reflect, hi, Pi.single_apply]
    · simp [reflect, h, Pi.single_apply]

-- The house quiver 1 → 2 → 3: q(111) = 1, q(101) = 2, q(121) = 2.
example : titsForm (pathQuiver 3) ![1, 1, 1] = 1 := by decide
example : titsForm (pathQuiver 3) ![1, 0, 1] = 2 := by decide
example : titsForm (pathQuiver 3) ![1, 2, 1] = 2 := by decide

-- Its six positive roots 100, 010, 001, 110, 011, 111 all have q = 1 ...
example : ∀ d ∈ [![1, 0, 0], ![0, 1, 0], ![0, 0, 1], ![1, 1, 0], ![0, 1, 1], ![1, 1, 1]],
    titsForm (pathQuiver 3) d = 1 := by decide
-- ... and they are the only vectors with entries 0, 1, 2 and q = 1.
example : (Finset.univ.filter
    (fun d : Fin 3 → Fin 3 => titsForm (pathQuiver 3) (fun i => (d i : ℤ)) = 1)).card = 6 := by
  decide +kernel
-- The other orientation 1 → 2 ← 3 has the same six.
example : (Finset.univ.filter
    (fun d : Fin 3 → Fin 3 => titsForm (ofEdges 3 [(0, 1), (2, 1)]) (fun i => (d i : ℤ)) = 1)).card
    = 6 := by
  decide +kernel
-- Allowing negative entries (here each entry in -1, 0, 1) gives 12 solutions of q = 1, not 6.
example : (Finset.univ.filter
    (fun d : Fin 3 → Fin 3 => titsForm (pathQuiver 3) (fun i => (d i : ℤ) - 1) = 1)).card = 12 := by
  decide +kernel

-- The reflection s_3 at the sink 3: 010 ↦ 011, 111 ↦ 110, 001 ↦ -001.
example : reflect (pathQuiver 3) 2 ![0, 1, 0] = ![0, 1, 1] := by decide
example : reflect (pathQuiver 3) 2 ![1, 1, 1] = ![1, 1, 0] := by decide
example : reflect (pathQuiver 3) 2 ![0, 0, 1] = ![0, 0, -1] := by decide

-- D_4, three arrows into the centre (dot 2): q(1211) = 1, and 12 positive roots with entries ≤ 2.
example : titsForm (ofEdges 4 [(0, 1), (2, 1), (3, 1)]) ![1, 2, 1, 1] = 1 := by decide
example : (Finset.univ.filter (fun d : Fin 4 → Fin 3 =>
    titsForm (ofEdges 4 [(0, 1), (2, 1), (3, 1)]) (fun i => (d i : ℤ)) = 1)).card = 12 := by
  decide +kernel

-- Extended diagrams carry a null vector: Kronecker q(11) = 0, four lines q(12111) = 0,
-- and the extended E_6, E_7, E_8 vectors 1232121, 12343212, 246543213.
example : titsForm (ofEdges 2 [(0, 1), (0, 1)]) ![1, 1] = 0 := by decide
example : titsForm (ofEdges 5 [(0, 1), (2, 1), (3, 1), (4, 1)]) ![1, 2, 1, 1, 1] = 0 := by decide
example : titsForm (ofEdges 7 [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5), (5, 6)])
    ![1, 2, 3, 2, 1, 2, 1] = 0 := by decide
example : titsForm (ofEdges 8 [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (3, 7)])
    ![1, 2, 3, 4, 3, 2, 1, 2] = 0 := by decide
example : titsForm (ofEdges 9 [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (2, 8)])
    ![2, 4, 6, 5, 4, 3, 2, 1, 3] = 0 := by decide

-- Cartan determinants: 4 for A_3 and D_4, 3, 2, 1 for E_6, E_7, E_8.
example : (CartanMatrix.A 3).det = 4 := by decide
example : (CartanMatrix.D 4).det = 4 := by decide
example : (CartanMatrix.E 6).det = 3 := by exact CartanMatrix.E₆_det
example : (CartanMatrix.E 7).det = 2 := by exact CartanMatrix.E₇_det
example : (CartanMatrix.E 8).det = 1 := by exact CartanMatrix.E₈_det

#print axioms positive_roots_of_A_n_are_intervals
#print axioms tits_form_of_A_n_positive_definite
#print axioms reflection_keeps_tits_form
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'extN_val' depends on axioms: [propext]
'extN_ge' depends on axioms: [propext, Quot.sound]
'sym_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'path_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'adj_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'two_tits' depends on axioms: [propext, Classical.choice, Quot.sound]
'const_of_sum_sq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'step_lemma' depends on axioms: [propext, Classical.choice, Quot.sound]
'root_lemma' depends on axioms: [propext, Classical.choice, Quot.sound]
'interval_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_pairs' depends on axioms: [propext, Classical.choice, Quot.sound]
'tits_add_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'positive_roots_of_A_n_are_intervals' depends on axioms: [propext, Classical.choice, Quot.sound]
'tits_form_of_A_n_positive_definite' depends on axioms: [propext, Classical.choice, Quot.sound]
'reflection_keeps_tits_form' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does a bigger field add classes for the Kronecker quiver at `11`? Change `p` to 5 in `classes(KRON, (1, 1), p)`. It gives 7, against 4 over $`\mathbb{F}_2`$ and 5 over $`\mathbb{F}_3`$: one class per point of the projective line, plus the split one.
> - Guess first: does the field matter for $`D_4`$ at `1211`? Compare $`\mathbb{F}_2`$ and $`\mathbb{F}_3`$ in the Burnside list. Both give 15 classes, the 15 ways to write `1211` as a sum of roots.
> - Guess first: how many roots does $`D_7`$ have? The family list prints 42, which is $`7 \times 6`$.
> - Guess first: how many classes has `222` on $`1 \to 2 \to 3`$ over $`\mathbb{F}_2`$? The list prints 10, and so do the splittings into the six interval blocks.

---

## The usual mistake

> [!warning]
> **Reading "finitely many indecomposables" as "finitely many representations".** Every quiver has infinitely many representations, since dimensions are unbounded. Finite type means finitely many building blocks. On $`1 \to 2 \to 3`$, the dimension vector `121` alone has 5 isomorphism classes over $`\mathbb{F}_2`$, all of them sums of the six blocks; `222` has 10.
>
> - **Counting negative roots.** $`q(d) = 1`$ has 12 solutions for $`A_3`$; only the 6 with $`d \geq 0`$ are representations.
> - **Taking $`q(d) = 2`$ as a near-root.** $`q(101) = 2`$: dots 1 and 3 are not joined, so `101` is `100 + 001`, never one block.
> - **Calling the Kronecker quiver Dynkin because it has two dots.** The double edge gives $`q(11) = 0`$ and 4, 5, 7 classes at `11` over $`\mathbb{F}_2`$, $`\mathbb{F}_3`$, $`\mathbb{F}_5`$, against the 1 that root counting would predict.
> - **Thinking the orientation changes the count.** $`1 \to 2 \leftarrow 3`$ has the same six roots; at `111` both orientations have 4 classes over $`\mathbb{F}_2`$.

---

## Where you meet it in real life

- **Persistence barcodes in data analysis.** A persistence module records features of a data set at a sequence of scales: a representation of $`1 \to 2 \to \cdots \to n`$. Its splitting into intervals (the $`A_n`$ case of this card) is the barcode, with one bar per interval block.
- **Several subspaces of one space.** Three subspaces of a vector space are a representation of $`D_4`$ with arrows into the centre, so in each dimension they have finitely many normal forms. Four subspaces carry a cross-ratio, and their classification is the four-subspace problem of Gelfand and Ponomarev.
- **Lie theory.** The positive roots on this card are those of the simple Lie algebras: $`A_n`$ for $`\mathfrak{sl}_{n+1}`$, $`D_n`$ for $`\mathfrak{so}_{2n}`$, and the 120 of $`E_8`$.
- **Surface singularities and cluster algebras.** The same A, D, E list classifies the simple surface singularities through the McKay correspondence. The cluster algebras with finitely many cluster variables are classified by Dynkin diagrams too, with B, C, F and G added.

> **Say it back**
> A representation of a quiver is a vector space at each dot and a linear map along each arrow. The Tits form $`q(d)`$ is the number of symmetries minus the number of parameters for dimension vector $`d`$. Finitely many indecomposables forces $`q(d) \geq 1`$, because one orbit must be dense and scalars fix everything. That rules out every graph containing an extended diagram, which leaves exactly A, D and E, whose forms are positive definite. Reflection functors then walk every indecomposable down to a simple, so the indecomposables are the positive roots, the $`d \geq 0`$ with $`q(d) = 1`$: 6 for $`1 \to 2 \to 3`$, 12 for $`D_4`$, 120 for $`E_8`$.

---

## What this builds on

- [Quivers and path algebras](01-quivers-and-path-algebras.md): quivers, representations, the path algebra and why representations are its modules.
- [Local rings and Krull-Schmidt](../12-Noncommutative%20Rings/09-noncommutative-local-rings-and-krull-schmidt.md): unique splitting into indecomposables, which turns "finitely many blocks" into "finitely many classes per dimension".
- [Dimension and tangent space](../02-Affine%20and%20Projective%20Varieties/07-dimension-and-tangent-spaces.md): the dimension of a variety, used to compare an orbit with $`\mathrm{Rep}(Q, d)`$.
- [Linear algebraic groups](../11-Algebraic%20Groups/01-linear-algebraic-groups.md): $`\mathrm{GL}(d)`$ as an algebraic group, and the dimension of an orbit.
- [Quadratic forms](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/05-quadratic-forms-and-positive-definite.md): positive definite forms and Sylvester's test by leading minors.
- [Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md): orbits, stabilisers and the orbit counting used by the checks.
- [Trees](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/01-trees.md): a connected graph without cycles is a tree, the first branch of the classification.

---

## Where this goes next

- [The Kronecker quiver](04-kronecker-quiver-and-tame-representation-type.md): the first extended diagram, where indecomposables come in one-parameter families and $`q(\delta) = 0`$ marks them.
- [Auslander-Reiten theory](05-auslander-reiten-sequences-and-the-ar-quiver.md): the almost split sequences that link the six blocks of $`1 \to 2 \to 3`$, and the quiver they form.
- [Tilting in outline](06-tilting-modules-and-derived-equivalences-in-outline.md): reflection functors seen as the simplest tilting modules, and why reversing arrows keeps the derived category.
- [Root systems and Dynkin diagrams](../../23-Differential%20geometry%20and%20Lie%20groups/08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md): the same diagrams classified through Cartan matrices, with the non-simply-laced types.
- [Affine Kac-Moody algebras](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/05-kac-moody-and-affine-lie-algebras.md): real and imaginary roots of a Cartan matrix with determinant 0; Kac's theorem (in Sources) matches them with the indecomposables of every quiver, the imaginary roots carrying the families.

The question this card leaves open: for a quiver of infinite type, which dimension vectors carry indecomposables, and how many parameters do they need?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Gabriel, [Unzerlegbare Darstellungen I](https://doi.org/10.1007/BF01298413), Manuscripta Mathematica 6 (1972) 71–103: the theorem, the Tits form and the dimension count of Step 1.
- Bernstein, Gelfand and Ponomarev, [Coxeter functors and Gabriel's theorem](https://doi.org/10.1070/RM1973v028n02ABEH001526), Russian Mathematical Surveys 28:2 (1973) 17–32: reflection functors, the Coxeter element and the proof of Steps 4 and 5 over any field.
- Etingof, Golberg, Hensel, Liu, Schwendner, Vaintrob and Yudovina, [*Introduction to Representation Theory*](https://doi.org/10.1090/stml/059), Student Mathematical Library 59 (AMS, 2011): chapter 6, a complete student-level proof, including the classification of positive definite graphs.
- Assem, Simson and Skowroński, [*Elements of the Representation Theory of Associative Algebras*, Vol. 1](https://doi.org/10.1017/CBO9780511614309) (Cambridge, 2006): chapter VII on representation-finite hereditary algebras and the Tits form.
- Kac, [Infinite root systems, representations of graphs and invariant theory](https://doi.org/10.1007/BF01403155), Inventiones Mathematicae 56 (1980) 57–92: the extension to every quiver, named under Where this goes next.
