# Duals in a monoidal category: wires that bend back, and the trace and dimension they define

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Duals in a monoidal category

---

## General Overview

Take the matrix with rows (2, 1) and (0, 3). It acts on the plane, the 2-dimensional real vector space $`\mathbb{R}^2`$. Its trace, the sum of the diagonal entries, is 2 + 3 = 5.

That sum looks like a rule about how numbers are laid out in a grid. It is not. Change the basis to the vectors (1, 2) and (0, 1). The grid changes: its diagonal entries become 4 and 1. Their sum is still 5, and every basis gives 5. So the trace belongs to the map, not to the grid.

A picture explains why. In a string diagram ([Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md)), a map is a box on a wire. Some wires can bend back: a **cup** starts a wire and its mirror image out of nothing, and a **cap** joins them again. Close the matrix's wire into a loop with a cup and a cap, and the loop is a single number: 5. Close a bare wire and the loop is 2, the dimension.

The same loop gives strange answers elsewhere. In super vector spaces, used for fermions in physics, take 2 even and 3 odd basis vectors. The loop is 2 − 3 = −1, because two odd wires that cross pick up a minus sign. A "dimension" of −1 is not a count. It is a loop.

**An object has a dual when its wire can bend back, by a cup and a cap that cancel in an S-shaped zigzag; closing a box into a loop then gives one number, the trace, and closing a bare wire gives the dimension, which in vector spaces is the matrix trace and the usual dimension, and in super vector spaces can be negative.**

**What kind of fact this is:** definitions (dual, trace, dimension) and four theorems, each proved on this card in Why it works: vector spaces of finite dimension have duals, a dual is unique up to one isomorphism, the loop equals the matrix trace, and the trace is cyclic. That sets with pairs have no duals beyond a one-point set is also proved here. Kelly and Laplaza's coherence theorem for compact closed categories (1980) is stated with its source, not proved.

### The picture: a bent wire, and a closed loop

<p align="center"><img src="../figures/duals-and-traces-in-monoidal-categories.svg" alt="Schematic string diagrams. Left: a wire bent by a cup at the bottom and a cap at the top equals a straight wire. Right: a box f on a wire, closed into a loop by a cup at the bottom, a crossing in the middle and a cap at the top." width="420"></p>

Schematic: lengths mean nothing. Read each drawing from bottom to top (the braided card draws time running downwards instead). On the left, the S-bend equals a straight wire. On the right, the wire carrying $`A`$ leaves the cup, passes the box $`f`$, crosses the returning wire $`A^*`$, and meets it at the cap.

---

## The formula

Notation from earlier in this wing: $`\otimes`$ puts objects or arrows side by side, $`I`$ is the unit object (the "nothing" beside a thing), $`\circ`$ runs arrows in turn, and $`\mathrm{id}_A`$ does nothing to $`A`$ ([Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md)). The swap $`\sigma_{A,B} : A \otimes B \to B \otimes A`$ crosses two wires: it is the symmetric swap of that card, which [Braided monoidal categories](05-braided-monoidal-categories-and-yang-baxter.md) generalises to a braiding.

This card introduces four things, in words first:

- $`A^*`$, read "A dual": an object whose wire runs the other way to $`A`$'s.
- $`\mathrm{coev}`$, the **cup** (coevaluation): an arrow $`I \to A \otimes A^*`$ that starts the pair from nothing.
- $`\mathrm{ev}`$, the **cap** (evaluation): an arrow $`A^* \otimes A \to I`$ that joins the pair and leaves nothing.
- $`\mathrm{tr}(f)`$ and $`\dim A`$: the closed loops, defined below.

$`A^*`$ is a **dual** of $`A`$ when the cup and cap obey the two **zigzag identities** (also called the snake identities):

```math
(\mathrm{id}_A \otimes \mathrm{ev}) \circ (\mathrm{coev} \otimes \mathrm{id}_A) = \mathrm{id}_A, \qquad (\mathrm{ev} \otimes \mathrm{id}_{A^*}) \circ (\mathrm{id}_{A^*} \otimes \mathrm{coev}) = \mathrm{id}_{A^*}
```

**Read it aloud:** start a pair beside the wire, then join the new $`A^*`$ to the old $`A`$; what is left is the wire, unchanged. The same holds for the $`A^*`$ wire.

Brackets and unit-removing arrows are left out, as the coherence theorem allows. The first identity is the left drawing of the picture.

In a category with a swap, the **trace** of an arrow $`f : A \to A`$ closes its wire:

```math
\mathrm{tr}(f) = \mathrm{ev} \circ \sigma_{A,A^*} \circ (f \otimes \mathrm{id}_{A^*}) \circ \mathrm{coev} \;:\; I \to I, \qquad \dim A = \mathrm{tr}(\mathrm{id}_A)
```

**Read it aloud:** start a pair, run $`f`$ on the $`A`$ wire, cross the wires, and join them; the result is an arrow from nothing to nothing. The dimension is the loop with no box on it.

An arrow from $`I`$ to $`I`$ is a **scalar** of the category. In real vector spaces $`I`$ is the real line, and a linear map from it to itself multiplies by one number. So the loop is a number.

In finite-dimensional vector spaces, with a basis $`e_1, \dots, e_n`$ of $`A`$ and its dual basis $`e^1, \dots, e^n`$ of $`A^*`$ ([Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md)):

```math
\mathrm{ev}(\varphi \otimes v) = \varphi(v), \qquad \mathrm{coev}(1) = \sum_{i=1}^{n} e_i \otimes e^i, \qquad \mathrm{tr}(f) = \sum_{i=1}^{n} e^i(f e_i) = \sum_{i=1}^{n} f_{ii}
```

**Read it aloud:** the cap applies a reading to a vector; the cup is the sum of each basis vector beside its own reading; the loop reads each basis vector's image by its own reading and adds.

For our matrix that is 2 + 3 = 5, and for the identity it is 1 + 1 = 2.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A`$, $`A^*`$, $`A'`$ | an object; its dual, whose wire runs back; a second candidate dual | $`\mathbb{R}^2`$; readings (row vectors) on $`\mathbb{R}^2`$ | a bigger space, a longer sum in the cup |
| $`I`$; $`\mathrm{Hom}(X, Y)`$, $`\cong`$ | the unit object, whose arrows to itself are scalars; the arrows from $`X`$ to $`Y`$; a one-for-one match | the real line; the number 5 | — |
| $`\otimes`$, $`\circ`$, $`\mathrm{id}_A`$ | side by side; in turn; the bare wire | $`\mathbb{R}^2 \otimes \mathbb{R}^2`$, 4 coordinates | — |
| $`\mathrm{ev}`$ | the cap: apply a reading to a vector | $`(1, -1)`$ reads $`(5, 3)`$ as 2 | — |
| $`\mathrm{coev}`$ | the cup: each basis vector beside its reading | the table `[[1, 0], [0, 1]]` in any basis | — |
| $`\sigma`$; $`\lvert v \rvert`$ | the swap: two wires crossing; the parity of a basis vector, 0 even or 1 odd | the plain swap; in super spaces, −1 when both wires are odd | — |
| $`f`$, $`g`$, $`P`$, $`Q`$; $`f_{ii}`$ | arrows ($`P`$ from $`\mathbb{R}^2`$ to $`\mathbb{R}^3`$, $`Q`$ back); a diagonal entry | $`f`$ rows (2, 1), (0, 3); $`g`$ rows (1, 1), (1, 0); $`P`$ rows (1, 0), (2, 1), (0, 1); $`Q`$ rows (1, 1, 0), (0, 1, 2) | raise a diagonal entry of $`f`$ by 1 and its loop rises by 1 |
| $`g^*`$; $`u`$, $`w`$ | the dual arrow, $`g`$ with both ends bent; the comparison arrows between two duals | in vector spaces $`g^*`$ is the transpose | — |
| $`\mathrm{tr}(f)`$; $`\det`$, $`t`$ | the trace: the closed loop around $`f`$; the determinant, and the number variable in $`\det(tI - f)`$ | 5; $`\det f = 6`$, $`\det(I - f) = 2`$ | — |
| $`\dim A`$; $`n`$ | the dimension: the loop of a bare wire; the number of basis vectors | 2; −1 in super spaces; 0 over $`\mathbb{F}_2`$; $`n = 2`$ | +1 per even basis vector, −1 per odd one |
| $`e_i`$, $`e^i`$; $`b_i`$, $`\beta^i`$, $`B_{ij}`$; $`c_i`$, $`\gamma^i`$; $`v`$, $`\varphi`$ | a basis and its dual basis; a second basis, its dual readings and its matrix; a third basis and its readings; a vector and a reading | standard; bundles (2, 1), (1, 1) with readings (1, −1), (−1, 2); (1, 2), (0, 1) with readings (1, 0), (−2, 1); $`v = (4, 7)`$ | — |
| $`(p \mid q)`$; $`\mathbb{F}_2`$; $`a_0`$, $`x_0`$; $`x`$ | a super space with $`p`$ even and $`q`$ odd basis vectors; the field {0, 1} with 1 + 1 = 0; the pair a cup picks in sets; the Kauffman bracket's variable | (2 \| 3); the shelf's house example; (0, 0) | — |

### When it holds

- **The space is finite-dimensional.** Any cup is a vector of $`A \otimes A^*`$, so a finite sum of vectors beside readings, and the first zigzag rebuilds every vector of $`A`$ from those finitely many vectors. Polynomials of every degree need endlessly many, so no cup exists, and the identity has no trace.
- **The category allows the bend.** Sets with pairs as $`\otimes`$ form a monoidal category in which only a one-point set has a dual. The code tries 12 cups for a two-point set; the S-bend gives a constant map every time.
- **Closing needs a crossing.** The cup makes $`A \otimes A^*`$ but the cap eats $`A^* \otimes A`$. Without a swap (or a second, mirror-image cup and cap) the loop does not close. With only a braiding, over- and under-crossings can give different loops, and the plain loop stops being a knot invariant: [Braided monoidal categories](05-braided-monoidal-categories-and-yang-baxter.md) weights its loop, the quantum trace, to close its trefoil.
- **The swap decides the number.** Super vector spaces can use the plain swap or the signed one. The plain swap gives the loop 5; the signed swap gives −1.
- **The answer lives in the scalars.** Over $`\mathbb{F}_2`$ the loop of a bare wire on a 2-dimensional space is 1 + 1 = 0. A loop is a scalar, never a count, unless the scalars happen to count.

---

## Why it works

### Step 0: a wire that can turn round

In a plain string diagram every wire runs one way, from inputs to outputs. A dual lets a wire make a U-turn: the cup at the bottom creates a wire and its return wire, and the cap at the top absorbs them.

The zigzag identities say that two U-turns in opposite directions cancel. That one rule makes the bent wire safe to straighten. Once a wire can turn, it can also close on itself, and a closed wire carries no input and no output. It is an arrow from $`I`$ to $`I`$: a number.

This answers the question [Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md) leaves open: drawings with bent wires still mean arrows, provided the bends obey the zigzag.

### Step 1: finite-dimensional vector spaces have duals

Take $`A = \mathbb{R}^2`$ and $`A^*`$ its dual space of readings. The cap applies a reading; the cup is $`e_1 \otimes e^1 + e_2 \otimes e^2`$.

Follow $`v = (4, 7)`$ through the S-bend. The cup, set beside $`v`$, gives $`e_1 \otimes e^1 \otimes v + e_2 \otimes e^2 \otimes v`$. The cap then reads $`v`$ with $`e^1`$ and $`e^2`$, giving 4 and 7. What is left is $`4 e_1 + 7 e_2 = v`$. The first zigzag holds.

The cup does not depend on the basis. With the bundles $`b_1 = (2, 1)`$, $`b_2 = (1, 1)`$ and their dual readings $`\beta^1 = (1, -1)`$, $`\beta^2 = (-1, 2)`$, the sum $`b_1 \otimes \beta^1 + b_2 \otimes \beta^2`$ has the same coordinate table, `[[1, 0], [0, 1]]`. The code builds both and compares. Through the bundle cup, the cap reads (4, 7) as −3 and 10, and $`-3 b_1 + 10 b_2 = (4, 7)`$: the S-bend still returns the vector.

<details>
<summary>Detailed proof: both zigzags hold for any finite basis</summary>

Let $`e_1, \dots, e_n`$ be a basis of $`A`$ and $`e^1, \dots, e^n`$ the dual basis, so $`e^i(e_j)`$ is 1 when $`i = j`$ and 0 otherwise. For $`v`$ in $`A`$:

$`\displaystyle (\mathrm{id} \otimes \mathrm{ev})\Big(\sum_i e_i \otimes e^i \otimes v\Big) = \sum_i e^i(v)\, e_i = v,`$

because $`e^i(v)`$ is the $`i`$-th coordinate of $`v`$. For a reading $`\varphi`$ in $`A^*`$:

$`\displaystyle (\mathrm{ev} \otimes \mathrm{id})\Big(\sum_i \varphi \otimes e_i \otimes e^i\Big) = \sum_i \varphi(e_i)\, e^i = \varphi,`$

because a reading is fixed by its values on a basis. For a second basis $`b_j = \sum_i B_{ij} e_i`$, the dual readings are the rows of $`B^{-1}`$, so $`\sum_j b_j \otimes \beta^j = \sum_{i,k} (B B^{-1})_{ik}\, e_i \otimes e^k = \sum_i e_i \otimes e^i`$.

</details>

### Step 2: a dual is unique, up to one isomorphism

Suppose $`A^*`$ and $`A'`$ are both duals of $`A`$. Bend a wire with one pair's cap and the other pair's cup. The result is an arrow $`A^* \to A'`$, and the same bend the other way gives its inverse, by the zigzags. So "the" dual is well defined, the way a product is ([Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md)).

The shelf's house example tests this by brute force. Over $`\mathbb{F}_2`$, the field {0, 1} where 1 + 1 = 0, take $`A = A^* = \mathbb{F}_2^2`$. A cup is a 2 × 2 table of 0s and 1s, and so is a cap. Of all 256 pairs, both zigzags hold for exactly 6. Counted separately, 6 of the 16 tables are invertible: one solution per way of matching $`A^*`$ to the standard readings.

<details>
<summary>Detailed proof: the comparison arrow is invertible</summary>

Let $`(A^*, \mathrm{ev}, \mathrm{coev})`$ and $`(A', \mathrm{ev}', \mathrm{coev}')`$ both satisfy the zigzags. Define

$`\displaystyle u = (\mathrm{ev} \otimes \mathrm{id}_{A'}) \circ (\mathrm{id}_{A^*} \otimes \mathrm{coev}') : A^* \to A', \qquad w = (\mathrm{ev}' \otimes \mathrm{id}_{A^*}) \circ (\mathrm{id}_{A'} \otimes \mathrm{coev}) : A' \to A^*.`$

In a drawing, $`w \circ u`$ is the $`A^*`$ wire with an S-bend through $`A'`$ and then an S-bend through $`A`$. Slide the boxes past each other (interchange) so the primed cap meets the primed cup. The first zigzag for the primed pair removes that S-bend. The zigzag for $`A^*`$ removes the other. So $`w \circ u = \mathrm{id}_{A^*}`$, and $`u \circ w = \mathrm{id}_{A'}`$ the same way. The full argument with brackets is in Etingof and co-authors, Chapter 2.

</details>

### Step 3: closing a box gives its trace

Run the trace formula on $`f`$, with rows (2, 1) and (0, 3). The cup gives $`\sum_i e_i \otimes e^i`$. The box gives $`\sum_i f e_i \otimes e^i`$. The swap gives $`\sum_i e^i \otimes f e_i`$. The cap gives $`\sum_i e^i(f e_i)`$: the first coordinate of $`f e_1`$ plus the second of $`f e_2`$, so 2 + 3 = 5.

The loop names no basis, so every basis gives the same number, though the diagonal entries change. Take the basis $`c_1 = (1, 2)`$, $`c_2 = (0, 1)`$, whose dual readings are $`\gamma^1 = (1, 0)`$ and $`\gamma^2 = (-2, 1)`$. Then $`f c_1 = (4, 6)`$, and $`\gamma^1`$ reads it as 4. $`f c_2 = (1, 3)`$, and $`\gamma^2`$ reads it as −2 + 3 = 1. The new diagonal is 4 and 1, and the total is again 5.

A fourth road uses no cup or cap. For a 2 × 2 matrix and any number $`t`$, $`\det(tI - f) = t^2 - \mathrm{tr}(f)\, t + \det f`$. At $`t = 1`$ this reads $`\det(I - f) = 1 - \mathrm{tr}(f) + \det f`$. With $`\det f = 6`$ and $`\det(I - f) = 2`$, the trace is 1 + 6 − 2 = 5.

The bare wire closes to $`\dim A = 1 + 1 = 2`$.

### Step 4: a box slides round the loop

The trace is **cyclic**: for $`f : A \to B`$ and $`g : B \to A`$, $`\mathrm{tr}(g \circ f) = \mathrm{tr}(f \circ g)`$. In the drawing, the box $`g`$ slides along the closed wire, past the cap and cup, until it sits on the other side of $`f`$.

The two loops can live on different objects. With $`P : \mathbb{R}^2 \to \mathbb{R}^3`$ and $`Q : \mathbb{R}^3 \to \mathbb{R}^2`$, the loop of $`QP`$ on $`\mathbb{R}^2`$ and the loop of $`PQ`$ on $`\mathbb{R}^3`$ are both 6.

Two loops side by side make one loop around $`f \otimes g`$, so $`\mathrm{tr}(f \otimes g) = \mathrm{tr}(f)\, \mathrm{tr}(g)`$ and $`\dim(A \otimes B) = \dim A \cdot \dim B`$. With $`g`$ having rows (1, 1), (1, 0): 5 × 1 = 5, and $`\dim(\mathbb{R}^2 \otimes \mathbb{R}^2) = 4`$.

<details>
<summary>Detailed proof: cyclicity, in matrices and in pictures</summary>

In matrices, with $`f`$ of size $`m \times n`$ and $`g`$ of size $`n \times m`$:

$`\displaystyle \mathrm{tr}(g f) = \sum_{j=1}^{n} \sum_{i=1}^{m} g_{ji} f_{ij} = \sum_{i=1}^{m} \sum_{j=1}^{n} f_{ij} g_{ji} = \mathrm{tr}(f g).`$

In a symmetric monoidal category with duals, the argument is pictorial. Every arrow $`g : B \to A`$ has a **dual arrow** $`g^* : A^* \to B^*`$, made by bending both ends of $`g`$'s wire. By the zigzags, $`g`$ on the outgoing wire of a cup equals $`g^*`$ on the returning wire. Move $`g`$ from below $`f`$ to the return wire as $`g^*`$, carry it through the swap (boxes pass through crossings), and bend it back above $`f`$ at the cap. Selinger's survey gives the general statement.

</details>

### Step 5: super vector spaces, where the loop is negative

A **super vector space** is a vector space whose basis vectors are each labelled even or odd (the label is the **parity**, 0 or 1). Arrows are linear maps that keep parity. The tensor product is the usual one, and $`e_i \otimes e_j`$ is odd when exactly one of the two is odd.

The swap carries a sign: $`\sigma(v \otimes w) = (-1)^{\lvert v \rvert \lvert w \rvert}\, w \otimes v`$, where $`\lvert v \rvert`$ is the parity. Two odd wires crossing pick up −1. Every other crossing is the plain swap.

The cup and cap are the ones from Step 1; each term pairs two wires of one parity. The S-bend has no crossing, so no sign enters it, and the zigzags still hold. The code checks this on all 5 basis vectors, through a parity-keeping cup. The loop does have a crossing. Each basis vector of $`(2 \mid 3)`$ sends one term round the loop:

- an even $`e_i`$ crosses its even reading and contributes +1;
- an odd $`e_i`$ crosses its odd reading and contributes −1.

So $`\dim(2 \mid 3) = 2 - 3 = -1`$. Read with the plain swap, the same space has loop 5.

The trace of a parity-keeping map becomes the **supertrace**: the even block's trace minus the odd block's. For $`f`$ on the even part and the odd block with diagonal 1, 1, 2, the loop is 5 − 4 = 1.

Dimensions still multiply. The 25 basis pairs of $`(2 \mid 3) \otimes (2 \mid 3)`$ split into 13 even and 12 odd, so the loop is 13 − 12 = 1 = (−1) × (−1).

Over the house example's field $`\mathbb{F}_2`$, −1 equals +1. The sign disappears, the signed and plain swaps agree, and the loop of $`(2 \mid 3)`$ is 1, which is 5 reduced mod 2.

### Step 6: where duals fail, and what having them all buys

In sets with pairs as $`\otimes`$, the unit $`I`$ is a one-point set. A cup $`I \to A \times A^*`$ picks one pair $`(a_0, x_0)`$. The S-bend then sends every $`a`$ to $`(a_0, x_0, a)`$, and the cap throws away $`x_0`$ and $`a`$. Every $`a`$ comes out as $`a_0`$.

So the S-bend is the constant map at $`a_0`$, and it equals $`\mathrm{id}_A`$ only if $`A`$ has one point. The code builds the S-bend for all 12 cups for $`A = \{0, 1\}`$ with $`A^*`$ of size 1, 2 or 3: none passes.

A monoidal category in which every object has a dual on both sides (a cup and cap, and a mirror-image pair) is **rigid**; that needs no swap. A symmetric monoidal category in which every object has a dual is **compact closed**. Finite-dimensional vector spaces and super vector spaces are compact closed. Sets with pairs are not.

A compact closed category is also closed, as in [Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md): arrows out of a side-by-side pair match arrows into a function object.

```math
\mathrm{Hom}(A \otimes B,\ C) \;\cong\; \mathrm{Hom}(A,\ B^* \otimes C)
```

**Read it aloud:** an arrow with inputs $`A`$ and $`B`$ is the same as an arrow from $`A`$ whose $`B`$ input is bent round into an output $`B^*`$.

In vector spaces this says a matrix is a sum of column-times-row pieces ([Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md)). Sets are closed without being compact: currying works there, but no wire bends.

Kelly and Laplaza (1980) proved the coherence theorem for compact closed categories: which equations between composites of structure arrows hold in all of them. Unlike in Mac Lane's theorem, closed loops can appear, and the theorem tracks them.

---

## Worked numbers, by hand

The matrix $`f`$ with rows (2, 1) and (0, 3), on $`\mathbb{R}^2`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| the cup | $`e_1 \otimes e^1 + e_2 \otimes e^2`$, as a table | `[[1, 0], [0, 1]]` |
| the S-bend on (4, 7), bundle cup | read with $`\beta^1`$, $`\beta^2`$: −3 and 10; rebuild $`-3 b_1 + 10 b_2`$ | (4, 7) |
| loop, standard basis | 2 + 3 | 5 |
| loop, basis $`c_1`$, $`c_2`$ | 4 + (−2 + 3) | 4 + 1 = 5 |
| loop, by determinants | 1 + 6 − 2 | 5 |
| dimension of $`\mathbb{R}^2`$ | 1 + 1 | 2 |
| dimension of $`\mathbb{F}_2^2`$ | 1 + 1 in $`\mathbb{F}_2`$ | 0 |
| dimension of $`(2 \mid 3)`$ | 1 + 1 − 1 − 1 − 1 | **−1** |

**The loop around $`f`$ is 5 by every road, the bare loop on the plane is 2, and the bare loop on 2 even and 3 odd basis vectors is −1.** A loop is a scalar of the category: in real vector spaces it agrees with the count, in super spaces it subtracts, and over $`\mathbb{F}_2`$ it is the count mod 2.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Plain swap at the crossing in super spaces | 5, not −1 | the signed swap gives −1 for every odd wire crossing its reading |
| Bending wires in sets with pairs | 0 of 12 cups give a dual | the S-bend is a constant map, not the bare wire |
| Reading the $`\mathbb{F}_2`$ loop as a count | 0, not 2 | the loop is a scalar, and 1 + 1 = 0 in $`\mathbb{F}_2`$ |
| Trace taken as multiplicative over $`\circ`$ | $`\mathrm{tr} f \times \mathrm{tr}\, g = 5`$, but $`\mathrm{tr}(fg) = 3`$ | the trace multiplies over $`\otimes`$, not over $`\circ`$ |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code imports nothing. It stores a vector of $`A \otimes A^*`$ as a table of coefficients, and the cup, swap and cap act on those tables. It runs both S-bends through the bundle cup, term by term. It reaches the trace 5 by four independent roads: the diagonal sum, the closed loop, a second basis whose diagonal is 4 and 1, and determinants. It checks cyclicity on matrices of two sizes and multiplicativity through the Kronecker product. In super vector spaces it bends every basis vector through a parity-keeping cup and closes the loop with the signed and the plain swap. Over $`\mathbb{F}_2`$ it searches all 256 cup and cap pairs and counts the 6 invertible tables separately. In sets it tries every cup. The figure's positions are printed on the `figure,` line.

### Python

```python
# Duals and traces in a monoidal category -- the check behind the card.  Nothing
# is imported.  A vector of A (x) A* is a table T[k][l], the coefficient of
# e_k (x) e^l.  The cup (coev), the swap and the cap (ev) act on these tables.

def mat(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))]
            for i in range(len(a))]

def eye(n):
    return [[1 if i == j else 0 for j in range(n)] for i in range(n)]

def cup(basis, dual):          # coev: 1 -> A (x) A*, the sum of b_i (x) beta^i
    n = len(basis[0])
    return [[sum(b[k] * d[l] for b, d in zip(basis, dual)) for l in range(n)] for k in range(n)]

def snake(basis, dual, x, on_a=True):   # S-bend through the cup sum b_i (x) beta^i, term by term
    c = [sum(r[k] * x[k] for k in range(len(x))) for r in (dual if on_a else basis)]   # what the cap reads
    return c, [sum(c[i] * w[k] for i, w in enumerate(basis if on_a else dual)) for k in range(len(x))]

def loop(f, par=None, signed=True):   # cap . swap . (f (x) id) . cup, a number
    n = len(f)
    par = par or [0] * n
    t = mat(f, cup(eye(n), eye(n)))   # the cup, then f on the A wire
    s = [[t[k][l] * (-1 if signed and par[k] and par[l] else 1) for k in range(n)]
         for l in range(n)]           # the swap: e_k (x) e^l -> sign e^l (x) e_k
    return sum(s[l][k] for l in range(n) for k in range(n) if l == k)   # cap: e^l(e_k)

def kron(a, b):
    return [[a[i // len(b)][j // len(b)] * b[i % len(b)][j % len(b)]
             for j in range(len(a) * len(b))] for i in range(len(a) * len(b))]

def set_snake(A, a0, x0):           # sets with pairs, I = {*}: the S-bend on A
    out = []
    for a in A:
        t = (a0, x0, a)                # coev x id: the cup's pair (a0, x0) beside a
        u = (t[0], "*")                # id x ev: the cap, the only map to {*}, eats (x0, a)
        out.append(u[0])               # drop the unit point
    return out

def det2(m):
    return m[0][0] * m[1][1] - m[0][1] * m[1][0]

def dI(m):                          # det(I - m)
    return det2([[1 - m[0][0], -m[0][1]], [-m[1][0], 1 - m[1][1]]])

def road3(m):                       # m on the basis Cb, each image read by its own dual reading in E
    mb = [[sum(m[i][k] * c[k] for k in range(2)) for i in range(2)] for c in Cb]
    return mb, [[e[i] * x[i] for i in range(2)] for e, x in zip(E, mb)]

f, g = [[2, 1], [0, 3]], [[1, 1], [1, 0]]
P, Q = [[1, 0], [2, 1], [0, 1]], [[1, 1, 0], [0, 1, 2]]
B, D = [[2, 1], [1, 1]], [[1, -1], [-1, 2]]       # bundle basis and its dual basis
Cb, E = [[1, 2], [0, 1]], [[1, 0], [-2, 1]]       # a basis whose diagonal moves, and its dual basis
print("A = R^2, f =", f)
T = cup(eye(2), eye(2))
print("cup from the standard basis:", T)
print("cup from the bundle basis (2, 1), (1, 1), dual (1, -1), (-1, 2):", cup(B, D))
cv, v = snake(B, D, [4, 7])                      # (id x ev)(coev x id) on the vector (4, 7)
cp, ph = snake(B, D, [3, 5], on_a=False)         # (ev x id)(id x coev) on the reading (3, 5)
print(f"snake on A, bundle cup: (4, 7) read as {cv}, rebuilt as {v}; snake on A*: (3, 5) reads the bundles as {cp}, rebuilt as {ph}")
r1, r2 = f[0][0] + f[1][1], loop(f)
fb, t3 = road3(f)
r3 = [sum(t) for t in t3]
d0, d1 = det2(f), dI(f)
print(f"road 1, diagonal sum: {f[0][0]} + {f[1][1]} = {r1}")
print(f"road 2, closed loop cap . swap . (f x id) . cup: {r2}")
print(f"road 3, basis (1, 2), (0, 1): f c1 = ({fb[0][0]}, {fb[0][1]}), f c2 = ({fb[1][0]}, {fb[1][1]}); "
      f"terms {t3[0]} and {t3[1]}")
print(f"road 3, new diagonal gamma1(f c1), gamma2(f c2) = {r3[0]}, {r3[1]}; sum {r3[0]} + {r3[1]} = {sum(r3)}")
print(f"road 4, determinants: 1 + det f - det(I - f) = 1 + {d0} - {d1} = {1 + d0 - d1}")
dim2 = loop(eye(2))
print("dimension, the loop of id:", dim2)
print(f"cyclic: g = {g}; loop(f g) = {loop(mat(f, g))}, loop(g f) = {loop(mat(g, f))}, "
      f"tr f x tr g = {r2 * loop(g)}")
print(f"cyclic across sizes: loop(Q P) on R^2 = {loop(mat(Q, P))}, loop(P Q) on R^3 = {loop(mat(P, Q))}")
print(f"side by side: loop(f x g) = {loop(kron(f, g))} = {r2} x {loop(g)}; "
      f"dim(A x A) = {loop(eye(4))}")
assert r1 == r2 == sum(r3) == 1 + d0 - d1 == 5 and r3[0] != f[0][0]
assert loop(mat(f, g)) == loop(mat(g, f)) == 3 and loop(mat(Q, P)) == loop(mat(P, Q)) == 6
assert loop(kron(f, g)) == r2 * loop(g) and cup(B, D) == T and dim2 == 2 and v == [4, 7] and ph == [3, 5]

par = [0, 0, 1, 1, 1]                              # 2 even, 3 odd basis vectors
sdim, plain = loop(eye(5), par), loop(eye(5), par, signed=False)
fs = [[2, 1, 0, 0, 0], [0, 3, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, 0, 1, 0], [0, 0, 0, 0, 2]]
print("super (2|3): parities", par)
SB = [[2, 1, 0, 0, 0], [1, 1, 0, 0, 0], [0, 0, 1, 1, 0], [0, 0, 0, 1, 1], [0, 0, 0, 0, 1]]   # a basis keeping
SD = [[1, -1, 0, 0, 0], [-1, 2, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, -1, 1, 0], [0, 0, 1, -1, 1]]  # parity, and its dual
even = all(par[k] == par[l] for b, d in zip(SB, SD) for k in range(5) for l in range(5) if b[k] and d[l])
back = sum(snake(SB, SD, e)[1] == e and snake(SB, SD, e, on_a=False)[1] == e for e in eye(5))
print(f"super snake: each cup term pairs equal parities: {'yes' if even else 'no'}; no swap used; "
      f"{back} of 5 basis vectors and readings come back")
print(f"super loop of id, signed swap: {par.count(0)} - {par.count(1)} = {sdim}")
print("super loop of id, plain swap:", plain)
odd_tr = fs[2][2] + fs[3][3] + fs[4][4]
print(f"supertrace of f_even + f_odd: loop {loop(fs, par)}; {r1} - {odd_tr} = {r1 - odd_tr}")
par2 = [(a + b) % 2 for a in par for b in par]     # parities of the 25 basis pairs
sd2 = loop(eye(25), par2)
print(f"super (2|3) x (2|3): {len(par2)} basis pairs, {par2.count(0)} even, {par2.count(1)} odd; loop of id {sd2} = (-1) x (-1)")
assert sdim == -1 == par.count(0) - par.count(1) and plain == 5 and sd2 == sdim * sdim
assert loop(fs, par) == r1 - odd_tr == 1 and par2.count(0) == 13 and even and back == 5

vecs = [[a, b, c, d] for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1)]
sq = lambda w: [[w[0], w[1]], [w[2], w[3]]]
mod2 = lambda m: [[x % 2 for x in r] for r in m]
good = sum(1 for t in vecs for e in vecs          # t: the cup, e: the cap's pairing table
           if mod2(mat(sq(t), sq(e))) == eye(2) and mod2(mat(sq(e), sq(t))) == eye(2))
inv = sum(1 for w in vecs if det2(sq(w)) % 2 == 1)
print(f"F2: (cap, cup) pairs on F2^2 searched {len(vecs) ** 2}, both snakes hold for {good}")
print("F2: invertible 2 x 2 matrices over F2 counted directly:", inv, "of", len(vecs))
print(f"F2: loop of id on F2^2 = {dim2 % 2}; on F2^3 = {loop(eye(3)) % 2}; loop of f mod 2 = {loop(mod2(f)) % 2}")
print(f"F2: super signs vanish, loop of id on (2|3) over F2 = {sdim % 2} = {plain} mod 2")
assert good == inv == 6 and dim2 % 2 == 0 and loop(mod2(f)) % 2 == r2 % 2 and sdim % 2 == plain % 2

cups, passed, seen = 0, 0, []                      # sets, with pairs as the side by side
for m in (1, 2, 3):                                # A = {0, 1}, A* = {0, .., m-1}, I = {*}
    for a0 in (0, 1):
        for x0 in range(m):                        # the cup picks the pair (a0, x0)
            cups += 1                              # the cap is the only map to {*}
            snake = set_snake([0, 1], a0, x0)
            passed += snake == [0, 1]
            seen += [snake] if snake not in seen else []
one = sum(1 for a0 in (0,) for x0 in (0,) if set_snake([0], a0, x0) == [0])   # A = {0}
print(f"sets with pairs: A = {{0, 1}}, A* of size 1, 2, 3: {cups} cups, {passed} pass the snake")
print(f"sets with pairs: the snake sends 0, 1 to {seen[0]} or {seen[1]}, never to [0, 1]")
print(f"sets with pairs: A = {{0}}: {one} cup of 1 passes")
assert cups == 12 and passed == 0 and one == 1 and len(seen) == 2
print(f"mistake 1, plain swap in super: {plain}, not {sdim}")
print(f"mistake 2, sets with pairs: {passed} of {cups} cups give a dual")
print(f"mistake 3, the F2 loop read as a count: {dim2 % 2}, not {dim2}")
print(f"mistake 4, trace taken as multiplicative: tr f x tr g = {r2 * loop(g)}, tr(f g) = {loop(mat(f, g))}")
f2, par3, g2 = [[2, 1], [0, 4]], [0, 0, 0, 1, 1], [[0, 1], [1, 0]]
c2 = [sum(t) for t in road3(f2)[1]]
print(f"try f = {f2}: diagonal {f2[0][0]} + {f2[1][1]} = {f2[0][0] + f2[1][1]}, loop {loop(f2)}; basis (1, 2), (0, 1): "
      f"{c2[0]} + {c2[1]}; determinants 1 + {det2(f2)} - {dI(f2)} = {1 + det2(f2) - dI(f2)}")
print(f"try par = {par3}: super loop {par3.count(0)} - {par3.count(1)} = {loop(eye(5), par3)}; plain loop {loop(eye(5), par3, signed=False)}")
print(f"try g = {g2}: loop(f g) = {loop(mat(f, g2))}, loop(g f) = {loop(mat(g2, f))}, tr f x tr g = {r2 * loop(g2)}")
print("figure, schematic: snake wires x [60, 140, 220], cap top y 60, cup bottom y 220; "
      "loop wires x [440, 520], box f y 130 to 170, crossing y 80 to 120")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
A = R^2, f = [[2, 1], [0, 3]]
cup from the standard basis: [[1, 0], [0, 1]]
cup from the bundle basis (2, 1), (1, 1), dual (1, -1), (-1, 2): [[1, 0], [0, 1]]
snake on A, bundle cup: (4, 7) read as [-3, 10], rebuilt as [4, 7]; snake on A*: (3, 5) reads the bundles as [11, 8], rebuilt as [3, 5]
road 1, diagonal sum: 2 + 3 = 5
road 2, closed loop cap . swap . (f x id) . cup: 5
road 3, basis (1, 2), (0, 1): f c1 = (4, 6), f c2 = (1, 3); terms [4, 0] and [-2, 3]
road 3, new diagonal gamma1(f c1), gamma2(f c2) = 4, 1; sum 4 + 1 = 5
road 4, determinants: 1 + det f - det(I - f) = 1 + 6 - 2 = 5
dimension, the loop of id: 2
cyclic: g = [[1, 1], [1, 0]]; loop(f g) = 3, loop(g f) = 3, tr f x tr g = 5
cyclic across sizes: loop(Q P) on R^2 = 6, loop(P Q) on R^3 = 6
side by side: loop(f x g) = 5 = 5 x 1; dim(A x A) = 4
super (2|3): parities [0, 0, 1, 1, 1]
super snake: each cup term pairs equal parities: yes; no swap used; 5 of 5 basis vectors and readings come back
super loop of id, signed swap: 2 - 3 = -1
super loop of id, plain swap: 5
supertrace of f_even + f_odd: loop 1; 5 - 4 = 1
super (2|3) x (2|3): 25 basis pairs, 13 even, 12 odd; loop of id 1 = (-1) x (-1)
F2: (cap, cup) pairs on F2^2 searched 256, both snakes hold for 6
F2: invertible 2 x 2 matrices over F2 counted directly: 6 of 16
F2: loop of id on F2^2 = 0; on F2^3 = 1; loop of f mod 2 = 1
F2: super signs vanish, loop of id on (2|3) over F2 = 1 = 5 mod 2
sets with pairs: A = {0, 1}, A* of size 1, 2, 3: 12 cups, 0 pass the snake
sets with pairs: the snake sends 0, 1 to [0, 0] or [1, 1], never to [0, 1]
sets with pairs: A = {0}: 1 cup of 1 passes
mistake 1, plain swap in super: 5, not -1
mistake 2, sets with pairs: 0 of 12 cups give a dual
mistake 3, the F2 loop read as a count: 0, not 2
mistake 4, trace taken as multiplicative: tr f x tr g = 5, tr(f g) = 3
try f = [[2, 1], [0, 4]]: diagonal 2 + 4 = 6, loop 6; basis (1, 2), (0, 1): 4 + 2; determinants 1 + 8 - 3 = 6
try par = [0, 0, 0, 1, 1]: super loop 3 - 2 = 1; plain loop 5
try g = [[0, 1], [1, 0]]: loop(f g) = 1, loop(g f) = 1, tr f x tr g = 0
figure, schematic: snake wires x [60, 140, 220], cap top y 60, cup bottom y 220; loop wires x [440, 520], box f y 130 to 170, crossing y 80 to 120
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Duals and traces in a monoidal category -- the same check as the Python, in
// Rust.  No crates.  A vector of A (x) A* is a table T[k][l], the coefficient of
// e_k (x) e^l.  The cup (coev), the swap and the cap (ev) act on these tables.
type M = Vec<Vec<i64>>;

fn mat(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len())
        .map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect()
}
fn eye(n: usize) -> M {
    (0..n).map(|i| (0..n).map(|j| if i == j { 1 } else { 0 }).collect()).collect()
}
// coev: 1 -> A (x) A*, the sum of b_i (x) beta^i
fn cup(basis: &M, dual: &M) -> M {
    let n = basis[0].len();
    (0..n).map(|k| (0..n).map(|l| basis.iter().zip(dual.iter())
        .map(|(b, d)| b[k] * d[l]).sum()).collect()).collect()
}
// S-bend through the cup sum b_i (x) beta^i, term by term: what the cap reads, and what is rebuilt
fn snake(basis: &M, dual: &M, x: &[i64], on_a: bool) -> (Vec<i64>, Vec<i64>) {
    let (rd, bl) = if on_a { (dual, basis) } else { (basis, dual) };
    let c: Vec<i64> = rd.iter().map(|r| (0..x.len()).map(|k| r[k] * x[k]).sum()).collect();
    let out = (0..x.len()).map(|k| c.iter().zip(bl.iter()).map(|(ci, w)| ci * w[k]).sum()).collect();
    (c, out)
}
// cap . swap . (f (x) id) . cup, a number
fn lp(f: &M, par: &[i64], signed: bool) -> i64 {
    let n = f.len();
    let t = mat(f, &cup(&eye(n), &eye(n)));           // the cup, then f on the A wire
    let s: M = (0..n).map(|l| (0..n).map(|k| t[k][l]  // the swap: e_k (x) e^l -> sign e^l (x) e_k
        * if signed && par[k] == 1 && par[l] == 1 { -1 } else { 1 }).collect()).collect();
    (0..n).map(|l| s[l][l]).sum()                      // cap: e^l(e_k) is 1 when l = k
}
fn lp0(f: &M) -> i64 { lp(f, &vec![0; f.len()], true) }
fn kron(a: &M, b: &M) -> M {
    let (p, q) = (a.len(), b.len());
    (0..p * q).map(|i| (0..p * q).map(|j| a[i / q][j / q] * b[i % q][j % q]).collect()).collect()
}
// sets with pairs, I = {*}: a -> (a0, x0, a) by the cup, the cap eats (x0, a), drop *
fn set_snake(a: &[i64], a0: i64, x0: i64) -> Vec<i64> {
    a.iter().map(|&x| { let t = (a0, x0, x); let u = (t.0, '*'); u.0 }).collect()
}
fn det2(m: &M) -> i64 { m[0][0] * m[1][1] - m[0][1] * m[1][0] }
fn d_i(m: &M) -> i64 { det2(&vec![vec![1 - m[0][0], -m[0][1]], vec![-m[1][0], 1 - m[1][1]]]) }   // det(I - m)
// m on the basis cb, each image read by its own dual reading in e
fn road3(m: &M, cb: &M, e: &M) -> (M, M) {
    let mb: M = cb.iter().map(|c| (0..2).map(|i| (0..2).map(|k| m[i][k] * c[k]).sum()).collect()).collect();
    let t: M = e.iter().zip(mb.iter()).map(|(d, x)| (0..2).map(|i| d[i] * x[i]).collect()).collect();
    (mb, t)
}
fn mod2(m: &M) -> M { m.iter().map(|r| r.iter().map(|x| x.rem_euclid(2)).collect()).collect() }

fn main() {
    let f: M = vec![vec![2, 1], vec![0, 3]];
    let g: M = vec![vec![1, 1], vec![1, 0]];
    let p: M = vec![vec![1, 0], vec![2, 1], vec![0, 1]];
    let q: M = vec![vec![1, 1, 0], vec![0, 1, 2]];
    let bb: M = vec![vec![2, 1], vec![1, 1]];          // bundle basis
    let dd: M = vec![vec![1, -1], vec![-1, 2]];        // and its dual basis
    let (cb, ee): (M, M) = (vec![vec![1, 2], vec![0, 1]], vec![vec![1, 0], vec![-2, 1]]); // a basis whose diagonal moves, its dual
    println!("A = R^2, f = {:?}", f);
    let t = cup(&eye(2), &eye(2));
    println!("cup from the standard basis: {:?}", t);
    println!("cup from the bundle basis (2, 1), (1, 1), dual (1, -1), (-1, 2): {:?}", cup(&bb, &dd));
    let (cv, v) = snake(&bb, &dd, &[4, 7], true);       // (id x ev)(coev x id) on the vector (4, 7)
    let (cp, ph) = snake(&bb, &dd, &[3, 5], false);     // (ev x id)(id x coev) on the reading (3, 5)
    println!("snake on A, bundle cup: (4, 7) read as {:?}, rebuilt as {:?}; snake on A*: (3, 5) reads the bundles as {:?}, rebuilt as {:?}", cv, v, cp, ph);
    let (r1, r2) = (f[0][0] + f[1][1], lp0(&f));
    let (fb, t3) = road3(&f, &cb, &ee);
    let r3: Vec<i64> = t3.iter().map(|t| t.iter().sum()).collect();
    let (d0, d1) = (det2(&f), d_i(&f));
    println!("road 1, diagonal sum: {} + {} = {}", f[0][0], f[1][1], r1);
    println!("road 2, closed loop cap . swap . (f x id) . cup: {}", r2);
    println!("road 3, basis (1, 2), (0, 1): f c1 = ({}, {}), f c2 = ({}, {}); terms {:?} and {:?}",
             fb[0][0], fb[0][1], fb[1][0], fb[1][1], t3[0], t3[1]);
    println!("road 3, new diagonal gamma1(f c1), gamma2(f c2) = {}, {}; sum {} + {} = {}", r3[0], r3[1], r3[0], r3[1], r3[0] + r3[1]);
    println!("road 4, determinants: 1 + det f - det(I - f) = 1 + {} - {} = {}", d0, d1, 1 + d0 - d1);
    let dim2 = lp0(&eye(2));
    println!("dimension, the loop of id: {}", dim2);
    let (fg, gf) = (lp0(&mat(&f, &g)), lp0(&mat(&g, &f)));
    println!("cyclic: g = {:?}; loop(f g) = {}, loop(g f) = {}, tr f x tr g = {}", g, fg, gf, r2 * lp0(&g));
    let (qp, pq) = (lp0(&mat(&q, &p)), lp0(&mat(&p, &q)));
    println!("cyclic across sizes: loop(Q P) on R^2 = {}, loop(P Q) on R^3 = {}", qp, pq);
    println!("side by side: loop(f x g) = {} = {} x {}; dim(A x A) = {}",
             lp0(&kron(&f, &g)), r2, lp0(&g), lp0(&eye(4)));
    assert!(r1 == r2 && r2 == r3[0] + r3[1] && r2 == 1 + d0 - d1 && r2 == 5 && r3[0] != f[0][0]);
    assert!(fg == gf && fg == 3 && qp == pq && qp == 6);
    assert!(lp0(&kron(&f, &g)) == r2 * lp0(&g) && cup(&bb, &dd) == t && dim2 == 2 && v == vec![4, 7] && ph == vec![3, 5]);

    let par: Vec<i64> = vec![0, 0, 1, 1, 1];            // 2 even, 3 odd basis vectors
    let (sdim, plain) = (lp(&eye(5), &par, true), lp(&eye(5), &par, false));
    let mut fs = eye(5);
    fs[0][0] = 2; fs[0][1] = 1; fs[1][1] = 3; fs[4][4] = 2;
    let (ne, no) = (par.iter().filter(|&&x| x == 0).count(), par.iter().filter(|&&x| x == 1).count());
    println!("super (2|3): parities {:?}", par);
    let sb: M = vec![vec![2, 1, 0, 0, 0], vec![1, 1, 0, 0, 0], vec![0, 0, 1, 1, 0], vec![0, 0, 0, 1, 1], vec![0, 0, 0, 0, 1]]; // a basis keeping
    let sd: M = vec![vec![1, -1, 0, 0, 0], vec![-1, 2, 0, 0, 0], vec![0, 0, 1, 0, 0], vec![0, 0, -1, 1, 0], vec![0, 0, 1, -1, 1]]; // parity, its dual
    let even = sb.iter().zip(sd.iter()).all(|(b, d)| (0..5).all(|k| (0..5).all(|l| b[k] == 0 || d[l] == 0 || par[k] == par[l])));
    let back = eye(5).iter().filter(|e| snake(&sb, &sd, e, true).1 == **e && snake(&sb, &sd, e, false).1 == **e).count();
    println!("super snake: each cup term pairs equal parities: {}; no swap used; {} of 5 basis vectors and readings come back",
             if even { "yes" } else { "no" }, back);
    println!("super loop of id, signed swap: {} - {} = {}", ne, no, sdim);
    println!("super loop of id, plain swap: {}", plain);
    let odd_tr = fs[2][2] + fs[3][3] + fs[4][4];
    println!("supertrace of f_even + f_odd: loop {}; {} - {} = {}", lp(&fs, &par, true), r1, odd_tr, r1 - odd_tr);
    let par2: Vec<i64> = par.iter().flat_map(|a| par.iter().map(move |b| (a + b) % 2)).collect();
    let sd2 = lp(&eye(25), &par2, true);
    let e2 = par2.iter().filter(|&&x| x == 0).count();
    println!("super (2|3) x (2|3): {} basis pairs, {} even, {} odd; loop of id {} = (-1) x (-1)", par2.len(), e2, 25 - e2, sd2);
    assert!(sdim == -1 && sdim == ne as i64 - no as i64 && plain == 5 && sd2 == sdim * sdim);
    assert!(lp(&fs, &par, true) == r1 - odd_tr && r1 - odd_tr == 1 && e2 == 13 && even && back == 5);

    let mut vecs: Vec<M> = vec![];
    for w in 0..16i64 { vecs.push(vec![vec![(w >> 3) & 1, (w >> 2) & 1], vec![(w >> 1) & 1, w & 1]]); }
    let mut good = 0;                                    // t: the cup, e: the cap's pairing table
    for tt in &vecs { for e in &vecs {
        if mod2(&mat(tt, e)) == eye(2) && mod2(&mat(e, tt)) == eye(2) { good += 1; }
    } }
    let inv = vecs.iter().filter(|w| det2(w).rem_euclid(2) == 1).count();
    println!("F2: (cap, cup) pairs on F2^2 searched {}, both snakes hold for {}", vecs.len() * vecs.len(), good);
    println!("F2: invertible 2 x 2 matrices over F2 counted directly: {} of {}", inv, vecs.len());
    println!("F2: loop of id on F2^2 = {}; on F2^3 = {}; loop of f mod 2 = {}",
             dim2.rem_euclid(2), lp0(&eye(3)).rem_euclid(2), lp0(&mod2(&f)).rem_euclid(2));
    println!("F2: super signs vanish, loop of id on (2|3) over F2 = {} = {} mod 2", sdim.rem_euclid(2), plain);
    assert!(good == inv && inv == 6 && dim2 % 2 == 0 && lp0(&mod2(&f)) % 2 == r2 % 2 && sdim.rem_euclid(2) == plain % 2);

    let (mut cups, mut passed, mut seen) = (0, 0, Vec::<Vec<i64>>::new()); // sets, pairs side by side
    for m in 1..=3 {                                     // A = {0, 1}, A* = {0, .., m-1}, I = {*}
        for a0 in 0..2i64 {
            for x0 in 0..m {                            // the cup picks the pair (a0, x0)
                cups += 1;                               // the cap is the only map to {*}
                let snake = set_snake(&[0, 1], a0, x0);
                if snake == vec![0, 1] { passed += 1; }
                if !seen.contains(&snake) { seen.push(snake); }
            }
        }
    }
    let one = if set_snake(&[0], 0, 0) == vec![0] { 1 } else { 0 }; // A = {0}, cup (0, 0)
    println!("sets with pairs: A = {{0, 1}}, A* of size 1, 2, 3: {} cups, {} pass the snake", cups, passed);
    println!("sets with pairs: the snake sends 0, 1 to {:?} or {:?}, never to [0, 1]", seen[0], seen[1]);
    println!("sets with pairs: A = {{0}}: {} cup of 1 passes", one);
    assert!(cups == 12 && passed == 0 && one == 1 && seen.len() == 2);
    println!("mistake 1, plain swap in super: {}, not {}", plain, sdim);
    println!("mistake 2, sets with pairs: {} of {} cups give a dual", passed, cups);
    println!("mistake 3, the F2 loop read as a count: {}, not {}", dim2 % 2, dim2);
    println!("mistake 4, trace taken as multiplicative: tr f x tr g = {}, tr(f g) = {}", r2 * lp0(&g), fg);
    let (f2, par3, g2): (M, Vec<i64>, M) = (vec![vec![2, 1], vec![0, 4]], vec![0, 0, 0, 1, 1], vec![vec![0, 1], vec![1, 0]]);
    let c2: Vec<i64> = road3(&f2, &cb, &ee).1.iter().map(|t| t.iter().sum()).collect();
    println!("try f = {:?}: diagonal {} + {} = {}, loop {}; basis (1, 2), (0, 1): {} + {}; determinants 1 + {} - {} = {}",
             f2, f2[0][0], f2[1][1], f2[0][0] + f2[1][1], lp0(&f2), c2[0], c2[1], det2(&f2), d_i(&f2), 1 + det2(&f2) - d_i(&f2));
    println!("try par = {:?}: super loop {} - {} = {}; plain loop {}", par3, par3.iter().filter(|&&x| x == 0).count(),
             par3.iter().filter(|&&x| x == 1).count(), lp(&eye(5), &par3, true), lp(&eye(5), &par3, false));
    println!("try g = {:?}: loop(f g) = {}, loop(g f) = {}, tr f x tr g = {}", g2, lp0(&mat(&f, &g2)), lp0(&mat(&g2, &f)), r2 * lp0(&g2));
    println!("figure, schematic: snake wires x [60, 140, 220], cap top y 60, cup bottom y 220; \
              loop wires x [440, 520], box f y 130 to 170, crossing y 80 to 120");
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
A = R^2, f = [[2, 1], [0, 3]]
cup from the standard basis: [[1, 0], [0, 1]]
cup from the bundle basis (2, 1), (1, 1), dual (1, -1), (-1, 2): [[1, 0], [0, 1]]
snake on A, bundle cup: (4, 7) read as [-3, 10], rebuilt as [4, 7]; snake on A*: (3, 5) reads the bundles as [11, 8], rebuilt as [3, 5]
road 1, diagonal sum: 2 + 3 = 5
road 2, closed loop cap . swap . (f x id) . cup: 5
road 3, basis (1, 2), (0, 1): f c1 = (4, 6), f c2 = (1, 3); terms [4, 0] and [-2, 3]
road 3, new diagonal gamma1(f c1), gamma2(f c2) = 4, 1; sum 4 + 1 = 5
road 4, determinants: 1 + det f - det(I - f) = 1 + 6 - 2 = 5
dimension, the loop of id: 2
cyclic: g = [[1, 1], [1, 0]]; loop(f g) = 3, loop(g f) = 3, tr f x tr g = 5
cyclic across sizes: loop(Q P) on R^2 = 6, loop(P Q) on R^3 = 6
side by side: loop(f x g) = 5 = 5 x 1; dim(A x A) = 4
super (2|3): parities [0, 0, 1, 1, 1]
super snake: each cup term pairs equal parities: yes; no swap used; 5 of 5 basis vectors and readings come back
super loop of id, signed swap: 2 - 3 = -1
super loop of id, plain swap: 5
supertrace of f_even + f_odd: loop 1; 5 - 4 = 1
super (2|3) x (2|3): 25 basis pairs, 13 even, 12 odd; loop of id 1 = (-1) x (-1)
F2: (cap, cup) pairs on F2^2 searched 256, both snakes hold for 6
F2: invertible 2 x 2 matrices over F2 counted directly: 6 of 16
F2: loop of id on F2^2 = 0; on F2^3 = 1; loop of f mod 2 = 1
F2: super signs vanish, loop of id on (2|3) over F2 = 1 = 5 mod 2
sets with pairs: A = {0, 1}, A* of size 1, 2, 3: 12 cups, 0 pass the snake
sets with pairs: the snake sends 0, 1 to [0, 0] or [1, 1], never to [0, 1]
sets with pairs: A = {0}: 1 cup of 1 passes
mistake 1, plain swap in super: 5, not -1
mistake 2, sets with pairs: 0 of 12 cups give a dual
mistake 3, the F2 loop read as a count: 0, not 2
mistake 4, trace taken as multiplicative: tr f x tr g = 5, tr(f g) = 3
try f = [[2, 1], [0, 4]]: diagonal 2 + 4 = 6, loop 6; basis (1, 2), (0, 1): 4 + 2; determinants 1 + 8 - 3 = 6
try par = [0, 0, 0, 1, 1]: super loop 3 - 2 = 1; plain loop 5
try g = [[0, 1], [1, 0]]: loop(f g) = 1, loop(g f) = 1, tr f x tr g = 0
figure, schematic: snake wires x [60, 140, 220], cap top y 60, cup bottom y 220; loop wires x [440, 520], box f y 130 to 170, crossing y 80 to 120
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three general facts about loops and duals, and checks its worked numbers.

- Take a finite-dimensional vector space over any field, with its dual space of readings. Then the loop around $`f`$ is $`\mathrm{tr}(f)`$, and the bare loop is the number of basis vectors.
- Take a symmetric monoidal category, $`f : A \to B`$ and $`g : B \to A`$, with $`A`$ and $`B`$ having duals. Then the loop of $`g \circ f`$ on $`A`$ equals the loop of $`f \circ g`$ on $`B`$.
- In sets with pairs, a set has a dual exactly when it has one point.
- The loop around $`f`$ is 5 by the diagonal 2 + 3, and by determinants as 1 + 6 − 2.
- In the basis $`c_1`$, $`c_2`$, with its dual readings, the diagonal of $`f`$ is 4 and 1.
- The bare loop on the plane is 2, and on $`\mathbb{F}_2^2`$ it is 0.
- The loops of $`fg`$ and $`gf`$ are both 3. Across sizes, the loops of $`QP`$ and $`PQ`$ are both 6.
- Side by side, the loop around $`f \otimes g`$ is 5.
- For $`(2 \mid 3)`$, +1 per even and −1 per odd basis vector sums to −1. Over its 25 basis pairs, the sum is 1.
- Over $`\mathbb{F}_2`$, 6 of the 16 tables 2 × 2 are invertible.

The signed-swap super loop and the searches over cups are left to the Python and Rust checks.

```lean
-- Duals in a monoidal category: closing a wire into a loop with a cup, a swap and a cap gives the matrix trace and the dimension in finite-dimensional vector spaces, the loop is cyclic in any symmetric monoidal category with duals, and in sets with pairs only a one-point set has a dual.
import Mathlib.Algebra.Category.FGModuleCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.ZMod.Basic

open CategoryTheory MonoidalCategory

universe u

/-- Helper: the closed loop around `f` evaluated at `1` is the trace of `f`. -/
theorem closed_loop_eq_trace_aux (K : Type u) [Field K] (V : FGModuleCat.{u} K) (f : V ⟶ V) :
    (η_ V Vᘁ ≫ f ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ).hom.hom (1 : K) =
        LinearMap.trace K V f.hom.hom := by
  change contractLeft K V (TensorProduct.comm K V (Module.Dual K V)
    ((f.hom.hom.rTensor (Module.Dual K V)) (coevaluation K V 1))) = _
  rw [coevaluation_apply_one]
  simp [map_sum]
  classical
  rw [LinearMap.trace_eq_matrix_trace K (Module.Basis.ofVectorSpace K V), Matrix.trace]
  simp [LinearMap.toMatrix_apply]

/-- In finite-dimensional vector spaces over a field, with the dual space as the dual object
(the cap applies a reading to a vector, the cup is the sum of each basis vector beside its own
reading), closing the wire of `f : V → V` by the cup, the box `f`, the swap and the cap gives the
number `tr f`, the trace of `f`; closing the bare wire gives the dimension of `V`. -/
theorem closed_loop_eq_trace_and_dim (K : Type u) [Field K] (V : FGModuleCat.{u} K) (f : V ⟶ V) :
    (η_ V Vᘁ ≫ f ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ).hom.hom (1 : K) =
        LinearMap.trace K V f.hom.hom ∧
      (η_ V Vᘁ ≫ 𝟙 V ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ).hom.hom (1 : K) =
        (Module.finrank K V : K) := by
  refine ⟨closed_loop_eq_trace_aux K V f, ?_⟩
  rw [closed_loop_eq_trace_aux K V (𝟙 V)]
  exact LinearMap.trace_id K V

/-- The trace is cyclic: in a symmetric monoidal category in which `A` and `B` have duals, for
`f : A → B` and `g : B → A` the closed loop around `g ∘ f` on `A` equals the closed loop around
`f ∘ g` on `B`, as arrows from the unit object to itself. -/
theorem closed_loop_cyclic {C : Type*} [Category C] [MonoidalCategory C] [SymmetricCategory C]
    {A B : C} [HasRightDual A] [HasRightDual B] (f : A ⟶ B) (g : B ⟶ A) :
    η_ A Aᘁ ≫ (f ≫ g) ▷ Aᘁ ≫ (β_ A Aᘁ).hom ≫ ε_ A Aᘁ =
      η_ B Bᘁ ≫ (g ≫ f) ▷ Bᘁ ≫ (β_ B Bᘁ).hom ≫ ε_ B Bᘁ := by
  rw [comp_whiskerRight, comp_whiskerRight, Category.assoc, ← Category.assoc (η_ A Aᘁ),
    ← coevaluation_comp_rightAdjointMate, Category.assoc, whisker_exchange_assoc,
    BraidedCategory.braiding_naturality_right_assoc, rightAdjointMate_comp_evaluation,
    ← BraidedCategory.braiding_naturality_left_assoc, Category.assoc]

/-- In sets with pairs as the side-by-side product and a one-point set as the unit, a set `A`
has a dual (some set `A*` with a cup and a cap obeying the zigzag identities) exactly when `A`
has one point. -/
theorem sets_have_dual_iff_one_point (A : Type u) :
    (∃ B : Type u, Nonempty (ExactPairing A B)) ↔ Nonempty (Unique A) := by
  constructor
  · rintro ⟨B, ⟨P⟩⟩
    have h : ∀ a : A, (ConcreteCategory.hom (η_ A B) PUnit.unit).1 = a := by
      intro a
      have e := ConcreteCategory.congr_hom (ExactPairing.evaluation_coevaluation A B)
        ((PUnit.unit, a) : PUnit.{u + 1} × A)
      exact congrArg (fun p : A × PUnit.{u + 1} => p.1) e
    exact ⟨⟨⟨_⟩, fun a => (h a).symm⟩⟩
  · rintro ⟨hA⟩
    refine ⟨A, ⟨{ coevaluation' := TypeCat.ofHom (fun _ => (default, default)),
                  evaluation' := TypeCat.ofHom (fun _ => PUnit.unit)
                  coevaluation_evaluation' := ?_, evaluation_coevaluation' := ?_ }⟩⟩
    all_goals (ext ⟨x, y⟩; exact Subsingleton.elim (α := A) _ _)

-- The loop around f with rows (2, 1), (0, 3) on R^2: the diagonal sum is 2 + 3 = 5.
example : Matrix.trace !![(2 : ℤ), 1; 0, 3] = 5 := by decide

-- In the basis (1, 2), (0, 1), with readings (1, 0), (-2, 1), the diagonal is 4 and 1.
example : !![(1 : ℤ), 0; -2, 1] * !![1, 0; 2, 1] = 1 ∧
    !![(1 : ℤ), 0; -2, 1] * !![2, 1; 0, 3] * !![1, 0; 2, 1] = !![4, 1; -2, 1] := by decide

-- By determinants: 1 + det f - det(I - f) = 1 + 6 - 2 = 5.
example : (1 : ℤ) + (!![(2 : ℤ), 1; 0, 3]).det - (1 - !![(2 : ℤ), 1; 0, 3]).det = 5 := by decide

-- The bare wire on R^2 closes to 2.
example : Matrix.trace (1 : Matrix (Fin 2) (Fin 2) ℤ) = 2 := by decide

-- Cyclic: with g rows (1, 1), (1, 0), tr(f g) = tr(g f) = 3, though tr f * tr g = 5.
example : Matrix.trace (!![(2 : ℤ), 1; 0, 3] * !![1, 1; 1, 0]) = 3 ∧
    Matrix.trace (!![(1 : ℤ), 1; 1, 0] * !![2, 1; 0, 3]) = 3 := by decide

-- Cyclic across sizes: tr(Q P) on R^2 = tr(P Q) on R^3 = 6.
example : Matrix.trace (!![(1 : ℤ), 1, 0; 0, 1, 2] * !![(1 : ℤ), 0; 2, 1; 0, 1]) = 6 ∧
    Matrix.trace (!![(1 : ℤ), 0; 2, 1; 0, 1] * !![(1 : ℤ), 1, 0; 0, 1, 2]) = 6 := by decide

-- Side by side: tr(f ⊗ g) = 5 = 5 * 1.
example : Matrix.trace (Matrix.kroneckerMap (· * ·) !![(2 : ℤ), 1; 0, 3] !![1, 1; 1, 0]) = 5 := by
  decide

-- Super (2 | 3): each even basis vector gives +1, each odd one -1, so the loop is 2 - 3 = -1.
example : ([0, 0, 1, 1, 1].map (fun p : ℕ => (-1 : ℤ) ^ p)).sum = -1 := by decide

-- Super (2 | 3) ⊗ (2 | 3): 25 basis pairs, 13 even and 12 odd, loop 1 = (-1) * (-1).
example : ((List.product [0, 0, 1, 1, 1] [0, 0, 1, 1, 1]).map
    (fun pq : ℕ × ℕ => (-1 : ℤ) ^ (pq.1 + pq.2))).sum = 1 := by decide

-- Over F2 the bare wire on F2^2 closes to 1 + 1 = 0.
example : Matrix.trace (1 : Matrix (Fin 2) (Fin 2) (ZMod 2)) = 0 := by decide

-- Over F2, 6 of the 16 tables 2 x 2 are invertible: one dual pairing for each.
example : (Finset.univ.filter (fun M : Matrix (Fin 2) (Fin 2) (ZMod 2) => M.det ≠ 0)).card = 6 := by
  decide

#print axioms closed_loop_eq_trace_aux
#print axioms closed_loop_eq_trace_and_dim
#print axioms closed_loop_cyclic
#print axioms sets_have_dual_iff_one_point
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'closed_loop_eq_trace_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'closed_loop_eq_trace_and_dim' depends on axioms: [propext, Classical.choice, Quot.sound]
'closed_loop_cyclic' depends on axioms: [propext, Classical.choice, Quot.sound]
'sets_have_dual_iff_one_point' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts hold the card's numbers, so a change stops the program at the first assert it breaks. The `try` lines of the output print each answer.
> - **Guess first: a bigger corner.** Set `f` to `[[2, 1], [0, 4]]`. All four roads move together to 6: 2 + 4 on the diagonal, 4 + 2 in the basis $`c_1`$, $`c_2`$, and 1 + 8 − 3 by determinants. The first assert stops it.
> - **Guess first: one odd vector becomes even.** Set `par` to `[0, 0, 0, 1, 1]`. The super loop becomes 3 − 2 = 1, the plain loop stays 5, and the super assert stops it.
> - **Guess first: a pure swap for g.** Set `g` to `[[0, 1], [1, 0]]`. Now $`\mathrm{tr}(fg) = \mathrm{tr}(gf) = 1`$ while $`\mathrm{tr} f \times \mathrm{tr}\, g = 0`$. Cyclicity survives; the pinned value 3 does not.

---

## The usual mistake

> [!warning]
> **Reading the dimension as a count of basis vectors.** The categorical dimension is a closed loop, an arrow from $`I`$ to $`I`$, so it is a scalar of the category, not a size. In real vector spaces the two agree: the plane gives 2. In super vector spaces with 2 even and 3 odd basis vectors the loop is −1. Over $`\mathbb{F}_2`$ the plane's loop is 0. Asking "how many?" of a loop gives a wrong answer in both cases.
>
> - **Forgetting the sign at the odd crossing.** The plain swap closes $`(2 \mid 3)`$ to 5, not −1.
> - **Expecting every monoidal category to have duals.** In sets with pairs, 0 of 12 cups pass the S-bend for a two-point set.
> - **Treating the trace like the determinant.** $`\mathrm{tr}(fg) = 3`$, not $`\mathrm{tr} f \times \mathrm{tr}\, g = 5`$. The trace multiplies only side by side.

---

## Where you meet it in real life

- **Quantum teleportation.** A shared entangled pair of qubits is a cup, and a joint measurement on two qubits that finds the matching outcome is a cap ([Qubits](../05-Algebraic%2C%20Interactive%20and%20Quantum/05-qubits-superposition-and-measurement.md)). The zigzag identity says the state arrives intact. The other three measurement outcomes need a correcting gate.
- **Tensor networks and index contraction.** In physics and in numerical libraries, a trace is "contract the upper index with the lower one". That contraction is the cap after the cup, and cyclicity is why a closed ring of matrices gives the same number wherever the ring is cut open.
- **Fermion loops in particle physics.** Each closed loop of a fermion in a Feynman diagram carries a factor −1. It is the same sign as the odd wire crossing its reading in Step 5.
- **Knot invariants.** In the Kauffman bracket, each closed unknotted loop contributes a fixed factor, $`-x^2 - x^{-2}`$ for the bracket's variable $`x`$. It plays the part of a dimension in a braided category ([Braided monoidal categories](05-braided-monoidal-categories-and-yang-baxter.md)), where over- and under-crossings differ.

> **Say it back**
> An object has a dual when a cup and a cap let its wire bend back, and an S-bend straightens to the bare wire. Finite-dimensional vector spaces have duals: the cap applies a reading, and the cup sums each basis vector beside its reading. Closing a box into a loop with a crossing gives the trace, a scalar: 5 for the matrix with rows (2, 1), (0, 3), in every basis. Closing a bare wire gives the dimension: 2 for the plane, −1 for 2 even and 3 odd basis vectors, because odd wires change sign when they cross. The trace is cyclic and multiplies side by side, and sets with pairs have no duals beyond a single point.

---

## What this builds on

- [Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md): side by side, string diagrams and the coherence theorem, and the open question about wires that bend back, answered here.
- [Braided monoidal categories](05-braided-monoidal-categories-and-yang-baxter.md): the crossing that the loop needs, and the difference between a braiding and a symmetry.
- [Cartesian closed categories](../07-Category%20Theory%20in%20Outline/11-cartesian-closed-categories-and-curry-howard.md): currying through a function object, which a compact closed category gets by bending a wire.
- [Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md): readings, the dual basis and the bundle example, used here as the cap and the cup.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): $`A \otimes A^*`$ as tables of coefficients, the space the cup lands in.

## Where this goes next

- [Operads](07-operads.md): operations with many inputs and one output, plugged into each other, where wires never bend back.
- [Enriched categories](08-enriched-categories.md): categories whose collections of arrows are objects of a monoidal category, such as vector spaces, so that $`B^* \otimes C`$ can serve as the space of arrows.
- [2-categories](09-two-categories-and-bicategories.md): there, the zigzag identities reappear as the triangle identities of an adjunction, one level up.

The question this card leaves open: without a swap, when only a braiding or no crossing at all is allowed, which closed loops still give a well-defined number?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Etingof, Pavel, Shlomo Gelaki, Dmitri Nikshych, and Victor Ostrik. *Tensor Categories*. Mathematical Surveys and Monographs 205. American Mathematical Society, 2015. [doi:10.1090/surv/205](https://doi.org/10.1090/surv/205). Dual objects, their uniqueness and rigid monoidal categories, with traces, dimensions and super vector spaces as examples.
- Selinger, Peter. "A survey of graphical languages for monoidal categories." In *New Structures for Physics*, Lecture Notes in Physics 813, 289–355. Springer, 2010. [doi:10.1007/978-3-642-12821-9_4](https://doi.org/10.1007/978-3-642-12821-9_4). The cup, cap and loop drawings, compact closed and traced categories, and which drawings are sound in each.
- Kelly, G. M., and M. L. Laplaza. "Coherence for compact closed categories." *Journal of Pure and Applied Algebra* 19 (1980): 193–213. [doi:10.1016/0022-4049(80)90101-2](https://doi.org/10.1016/0022-4049(80)90101-2). The coherence theorem for compact closed categories, closed loops included.
- Baez, John C., and Mike Stay. "Physics, topology, logic and computation: a Rosetta Stone." In *New Structures for Physics*, Lecture Notes in Physics 813, 95–172. Springer, 2010. [doi:10.1007/978-3-642-12821-9_2](https://doi.org/10.1007/978-3-642-12821-9_2). Compact closed categories beside closed ones, with teleportation and currying as bent wires.
