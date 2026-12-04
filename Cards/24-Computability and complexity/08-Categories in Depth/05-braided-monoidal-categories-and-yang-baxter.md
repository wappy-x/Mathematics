# Braided monoidal categories: a swap whose over and under crossings differ, and the Yang-Baxter equation it must satisfy

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Braided monoidal categories

---

## General Overview

Twist two cables round each other once, then once more in the same direction. They do not come apart. To straighten them, one cable must pass back the other way. A crossing has a direction, over or under, and two crossings of the same kind do not cancel.

The parcel depot of [Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md) ignored this. Two parcels swap lanes, swap back, and nothing has happened. A category where swapping twice is "do nothing" is **symmetric**. A **braided** category keeps a swap, called a **braiding**, but lets two crossings of the same kind add up to a real twist.

The example on this card is a 4 × 4 matrix $`R`$ that acts on two-letter words in the letters 1 and 2. A number $`q`$ sets its entries, and here $`q = 2`$:

- $`R`$ swaps the two letters of a word;
- a word with equal letters, 11 or 22, is also multiplied by 2;
- the rising word 12 also keeps 3/2 copies of itself behind.

Applied twice to 11, $`R`$ gives 4 times 11, not 11: the twist does not undo.

Yet on three-letter words, crossing letters 1–2, then 2–3, then 1–2 gives the same 8 × 8 matrix as 2–3, 1–2, 2–3, on all 64 entries. That equality is the **Yang–Baxter equation**, also called the **braid relation**. Set $`q = 1`$ and $`R`$ becomes the plain swap: then crossing twice is "do nothing", and the category is symmetric.

This is what a braiding is for. Close the three-crossing braid of the trefoil knot into a loop with this $`R`$, weighting the letters as Where you meet it in real life explains, and out comes 67/256: the trefoil's Jones polynomial, a knot invariant in one variable $`t`$, at $`t = 1/4`$.

**A braided monoidal category has a natural swap of $`A \otimes B`$ into $`B \otimes A`$ that obeys two hexagon laws; the hexagons force the Yang–Baxter equation, and the category is symmetric exactly when crossing twice is the identity.**

**What kind of fact this is:** definitions plus a theorem. The braid relation is derived from the hexagons and naturality on this card, in Why it works. The matrix facts are exact computations on every entry, and seven values of $`q`$ make the braid relation a proof for every nonzero $`q`$. That the hexagons are the only laws a braiding needs is a theorem of Joyal and Street (1993), stated with its source, not proved here; so are Artin's presentation of the braid group and Markov's theorem on closing braids.

### The picture: three strands, two ways, one braid

<p align="center"><img src="../figures/braided-monoidal-categories-and-yang-baxter.svg" alt="Schematic braids. Left: three strands crossed in the order sigma1, sigma2, sigma1, labelled R12 R23 R12. Middle: an equals sign. Right of it: the same three strands crossed sigma2, sigma1, sigma2, labelled R23 R12 R23, ending in the same order. Far right: two strands crossed twice the same way, the full twist, labelled not the identity." width="420"></p>

Schematic: time runs top to bottom, and only the order of crossings and which strand is on top matter. In the two braids of the relation the red strand passes over the other two and the blue passes over the green, so they are one braid drawn two ways. The full twist on the right cannot be pulled straight.

---

## The formula

Notation first, in words. From [Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md): $`\otimes`$ puts objects or arrows side by side, $`\mathrm{id}`$ is the arrow that does nothing, and $`\alpha`$ moves brackets. That card wrote $`\sigma`$ for a symmetric swap. Here a braiding is written $`c`$, and $`\sigma_i`$ names one crossing inside a braid.

A **braiding** on a monoidal category is an arrow for every pair of objects,

```math
c_{A,B} : A \otimes B \to B \otimes A,
```

drawn as strand $`A`$ crossing over strand $`B`$. It must have an undo, $`c^{-1}_{A,B}`$, drawn as the under-crossing. It must be **natural** ([Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md)): boxes slide through a crossing, $`c_{A',B'} \circ (f \otimes g) = (g \otimes f) \circ c_{A,B}`$ for any arrows $`f : A \to A'`$ and $`g : B \to B'`$. And it must obey the two **hexagon laws**:

```math
\alpha_{B,C,A} \circ c_{A,B \otimes C} \circ \alpha_{A,B,C} = (\mathrm{id}_B \otimes c_{A,C}) \circ \alpha_{B,A,C} \circ (c_{A,B} \otimes \mathrm{id}_C)
```

```math
\alpha^{-1}_{C,A,B} \circ c_{A \otimes B,C} \circ \alpha^{-1}_{A,B,C} = (c_{A,C} \otimes \mathrm{id}_B) \circ \alpha^{-1}_{A,C,B} \circ (\mathrm{id}_A \otimes c_{B,C})
```

The two sides of each law are two routes between opposite corners of a hexagon of six objects, hence the name. In vector spaces $`\alpha`$ only regroups brackets, so with brackets dropped the laws read:

```math
c_{A,B \otimes C} = (\mathrm{id}_B \otimes c_{A,C}) \circ (c_{A,B} \otimes \mathrm{id}_C), \qquad c_{A \otimes B,C} = (c_{A,C} \otimes \mathrm{id}_B) \circ (\mathrm{id}_A \otimes c_{B,C})
```

**Read it aloud:** crossing one strand over a pair of strands is the same as crossing it over each of them in turn, and the same holds for a pair crossing over one.

The braiding is **symmetric** when crossing twice is nothing: $`c_{B,A} \circ c_{A,B} = \mathrm{id}_{A \otimes B}`$. Then over and under are the same crossing, and the two hexagons say the same thing.

From these laws comes the equation this card is named for. For one object $`V`$, write $`R = c_{V,V}`$, $`R_{12} = R \otimes \mathrm{id}`$ (cross strands 1 and 2 of three) and $`R_{23} = \mathrm{id} \otimes R`$ (cross strands 2 and 3):

```math
R_{12}\,R_{23}\,R_{12} = R_{23}\,R_{12}\,R_{23}
```

**Read it aloud:** cross strands 1–2, then 2–3, then 1–2, and you get the same as crossing 2–3, then 1–2, then 2–3.

### The example: a 4 × 4 matrix

$`V = \mathbb{C}^2`$, pairs of complex numbers, with basis vectors $`e_1`$ and $`e_2`$, written as the letters 1 and 2. A basis vector of $`V \otimes V`$ is a two-letter word: 11, 12, 21, 22, in that order ([Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md)). The braid-form R-matrix of the quantum group $`U_q(\mathfrak{sl}_2)`$ is

```math
R = \begin{pmatrix} q & 0 & 0 & 0 \\ 0 & q - 1/q & 1 & 0 \\ 0 & 1 & 0 & 0 \\ 0 & 0 & 0 & q \end{pmatrix}
```

**Read it aloud:** column by column, $`R`$ sends 11 to $`q`$ times 11, 12 to 21 plus $`q - 1/q`$ times 12, 21 to 12, and 22 to $`q`$ times 22.

At $`q = 2`$ the middle entry is $`2 - 1/2 = 3/2`$. The **quantum group** $`U_q(\mathfrak{sl}_2)`$ is an algebra whose representations (vector spaces it acts on by matrices) form a braided category; this matrix is its braiding on $`V \otimes V`$, up to a scalar factor (Kassel and Jimbo, in Sources). This card needs only the matrix.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`c_{A,B}`$, $`c^{-1}_{A,B}`$ | the braiding: strand $`A`$ crosses over strand $`B`$; its undo, the under-crossing | $`R`$ and $`R^{-1} = R - \tfrac32\,\mathrm{id}`$ | — |
| $`A`$, $`B`$, $`C`$, $`A'`$, $`B'`$; $`f`$, $`g`$ | objects, what a strand carries; arrows, boxes on strands | all three objects are $`V`$ | — |
| $`\otimes`$, $`\mathrm{id}`$, $`\alpha`$ | side by side; do nothing; the bracket mover | words of 2 or 3 letters | — |
| $`V = \mathbb{C}^2`$; $`e_1`$, $`e_2`$ | pairs of complex numbers; its basis vectors, the letters 1 and 2 | the word 112 is $`e_1 \otimes e_1 \otimes e_2`$ | — |
| $`q`$ | the number that sets the entries of $`R`$, never 0 | 2 | the eigenvalues of $`R^2`$, $`q^2`$ and $`1/q^2`$, move further from 1 |
| $`R`$; $`U_q(\mathfrak{sl}_2)`$ | the braid-form R-matrix, 4 × 4; the quantum group whose braiding it is | rows (2, 0, 0, 0), (0, 3/2, 1, 0), (0, 1, 0, 0), (0, 0, 0, 2) | — |
| $`R_{12}`$, $`R_{23}`$, $`R_{13}`$ | $`R`$ on letters 1–2, 2–3 or 1–3 of a three-letter word; 8 × 8 | both sides agree on 64 of 64 entries | — |
| $`P`$; $`\mathbb{F}_2`$ | the plain swap: 12 and 21 change places; the two-element field, where $`1 + 1 = 0`$ | $`R`$ at $`q = 1`$; the house example's braiding | — |
| $`R'`$ | the unflipped R-matrix, $`R' = P R`$ | rows (2, 0, 0, 0), (0, 1, 0, 0), (0, 3/2, 1, 0), (0, 0, 0, 2) | — |
| $`S`$ | the super swap: the plain swap with a minus sign on 22 | $`S^2 = \mathrm{id}`$, $`S \ne P`$ | — |
| $`B_n`$, $`\sigma_i`$, $`V^{\otimes n}`$ | the braid group on $`n`$ strands; its generator, strand $`i`$ over strand $`i + 1`$; words of $`n`$ letters | $`B_3`$ acts on words of 3 letters | — |
| $`t`$ | the letter of the Jones polynomial, set to $`1/q^2`$ | 1/4 | — |

### When it holds

- **The crossing must be invertible.** The under-crossing is $`R^{-1}`$. Step 4 finds it, $`R - (q - 1/q)\,\mathrm{id}`$, for every nonzero $`q`$. At $`q = 0`$ the entry $`1/q`$ does not exist.
- **The hexagons tie crossings of pairs to crossings of single strands.** Keep $`R`$ for one strand past one, but take the plain block swap for one strand past two: the hexagon then agrees on only 54 of 64 entries.
- **The braid relation needs the braid form.** The unflipped matrix $`R' = PR`$ satisfies a different equation, $`R'_{12}R'_{13}R'_{23} = R'_{23}R'_{13}R'_{12}`$. Put $`R'`$ into the braid relation and only 56 of 64 entries agree.
- **The coefficient must be exactly $`q - 1/q`$.** Write $`q - 1`$ instead and 62 of 64 entries agree: close, and wrong.
- **Symmetric only if $`R^2 = \mathrm{id}`$.** At $`q = 2`$, 5 of the 16 entries of $`R^2`$ differ from the identity. At $`q = 1`$ and $`q = -1`$, $`R^2 = \mathrm{id}`$.

---

## Why it works

### Step 0: a crossing is itself a box, so it can slide through another crossing

Naturality says any box slides through a crossing. The hexagon says a crossing past a pair is two crossings. Now take the crossing of strands $`B`$ and $`C`$ as the box, and slide it through the crossing of strand $`A`$ over the pair. Expand both sides with the hexagon, and three crossings equal three crossings: the braid relation.

### Step 1: the hexagons say how one strand crosses a pair

Think of $`B \otimes C`$ as a ribbon of two strands. The first hexagon says strand $`A`$ crossing over the ribbon is $`A`$ crossing over $`B`$, then over $`C`$. The second says the same for a ribbon crossing over one strand. Two laws are needed because a braiding is not its own undo; in a symmetric category the second follows from the first.

Given only $`R`$ on $`V \otimes V`$, the hexagons *define* every longer crossing. On three letters, $`c_{V, V \otimes V} = R_{23}R_{12}`$: move the first letter past the second, then past the third. Naturality is then a condition, and Step 2 shows what it demands.

### Step 2: the braid relation from naturality and one hexagon

The arrow $`c_{B,C} : B \otimes C \to C \otimes B`$ is a box on the ribbon. Naturality of the crossing of $`A`$ over a ribbon lets it slide through:

```math
(c_{B,C} \otimes \mathrm{id}_A) \circ c_{A,B \otimes C} = c_{A,C \otimes B} \circ (\mathrm{id}_A \otimes c_{B,C})
```

Expand $`c_{A,B \otimes C}`$ and $`c_{A,C \otimes B}`$ with the first hexagon:

```math
(c_{B,C} \otimes \mathrm{id}_A) \circ (\mathrm{id}_B \otimes c_{A,C}) \circ (c_{A,B} \otimes \mathrm{id}_C) = (\mathrm{id}_C \otimes c_{A,B}) \circ (c_{A,C} \otimes \mathrm{id}_B) \circ (\mathrm{id}_A \otimes c_{B,C})
```

This is the Yang–Baxter equation for three objects. Put $`A = B = C = V`$: each "$`c \otimes \mathrm{id}`$" is $`R_{12}`$ and each "$`\mathrm{id} \otimes c`$" is $`R_{23}`$, so $`R_{12}R_{23}R_{12} = R_{23}R_{12}R_{23}`$.

<details>
<summary>Detailed proof: the same derivation with every bracket kept</summary>

Naturality of $`c_{A,-}`$ applied to $`c_{B,C}`$ gives, with brackets,

$`\displaystyle (c_{B,C} \otimes \mathrm{id}_A) \circ c_{A,B \otimes C} = c_{A,C \otimes B} \circ (\mathrm{id}_A \otimes c_{B,C})`$

as arrows from $`A \otimes (B \otimes C)`$ to $`(C \otimes B) \otimes A`$. The first hexagon, solved for the crossing of $`A`$ past the ribbon, reads

$`\displaystyle c_{A,B \otimes C} = \alpha^{-1}_{B,C,A} \circ (\mathrm{id}_B \otimes c_{A,C}) \circ \alpha_{B,A,C} \circ (c_{A,B} \otimes \mathrm{id}_C) \circ \alpha^{-1}_{A,B,C}`$

and the same with $`B`$ and $`C`$ exchanged. Substitute both. The $`\alpha`$'s at the two ends match on both sides. Naturality of $`\alpha`$ moves $`c_{B,C} \otimes \mathrm{id}_A`$ and $`\mathrm{id}_A \otimes c_{B,C}`$ through them, and Mac Lane's coherence theorem identifies the remaining bracket moves on each side. What is left is the bracket-free equation of Step 2.

</details>

### Step 3: checking the example, word by word

The rule for $`R`$ acts on letters, so the braid relation can be checked on words by hand. Start from 112 and cross letters 1–2, then 2–3, then 1–2:

- 112: letters 1–2 are 11, so multiply by 2: 2·112.
- letters 2–3 of 112 are 12: 2·(3/2·112 + 121) = 3·112 + 2·121.
- letters 1–2 again: 112 gives 2·112, and 121 gives 3/2·121 + 211, so the total is 6·112 + 3·121 + 2·211.

The other side, 2–3, 1–2, 2–3, passes through 3/2·112 + 121 and 3·112 + 3/2·121 + 211, and ends at the same 6·112 + 3·121 + 2·211. The code does this for all 8 words, and separately multiplies the 8 × 8 matrices: 64 of 64 entries agree.

Why every nonzero $`q`$, not just 2? Multiply each side by $`q^3`$. Every entry of $`qR`$ is a polynomial in $`q`$ of degree at most 2 ($`q^2`$, $`q^2 - 1`$, $`q`$ or 0), so each entry of either side becomes a polynomial of degree at most 6. A nonzero polynomial of degree 6 has at most 6 roots. The two sides agree at seven values, $`q = 2, 3, 1/2, -1, 1, 4, -2`$, so they agree as polynomials, for every nonzero $`q`$.

### Step 4: braided, not symmetric

Symmetric would need $`R^2 = \mathrm{id}`$. Find what $`R`$ does to four vectors:

- 11 and 22 are multiplied by $`q = 2`$;
- $`2 \cdot 12 + 21`$ goes to $`2 \cdot 12 + 21`$ times 2;
- $`-12 + 2 \cdot 21`$ goes to itself times $`-1/q = -1/2`$.

These four vectors are **eigenvectors**: vectors $`R`$ only rescales, by a factor called the **eigenvalue**. So $`R^2`$ rescales them by 4, 4, 4 and 1/4. It is not the identity: crossing twice is a real twist.

Two cross-checks need no eigenvectors. The trace of $`R^2`$ (the sum of its diagonal) is $`3 \times 4 + 1/4 = 49/4`$, and its determinant is $`4 \times 4 \times 4 \times 1/4 = 16`$. The code gets both straight from the matrix.

The eigenvalues also give the under-crossing. The four eigenvectors form a basis, and each has eigenvalue $`q`$ or $`-1/q`$. So $`(R - q)(R + 1/q) = 0`$ on every vector, which rearranges to

```math
R^{-1} = R - (q - 1/q)\,\mathrm{id}
```

At $`q = 2`$ the over-crossing multiplies 11 by 2 and the under-crossing multiplies it by 1/2. At $`q = 1`$, $`R`$ is the plain swap $`P`$, its own undo, and the category is symmetric.

### Step 5: braid groups act on words

The **braid group** $`B_n`$ is all braids on $`n`$ strands, combined by stacking one below another. It is generated by the crossings $`\sigma_1, \dots, \sigma_{n-1}`$, with two kinds of relation:

- $`\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}`$, the braid relation;
- $`\sigma_i \sigma_j = \sigma_j \sigma_i`$ when strands $`i`$ and $`j`$ are not neighbours.

Send $`\sigma_i`$ to $`R`$ acting on letters $`i`$ and $`i + 1`$ of an $`n`$-letter word. The far relation is the interchange law of the monoidal card. The near one is Yang–Baxter. So every braid becomes a matrix on $`V^{\otimes n}`$. On 4 strands the code checks both relations: 256 of 256 entries each.

The converse is Artin's theorem: these two kinds of relation are all the relations among the $`\sigma_i`$ (Kassel, in Sources, treats braid groups in chapter X). So an invertible $`R`$ that meets the braid relation makes every braid act on $`V^{\otimes n}`$: the braid relation is the only condition $`R`$ must meet. Joyal and Street proved the same for categories: braids form the **free** braided monoidal category on one object, so any object of any braided category receives braids, and braids obey no laws beyond the ones that the hexagons and naturality give.

### Step 6: symmetric with a sign

Symmetric does not mean the plain swap. A **super vector space** splits into an even part and an odd part. Its symmetric braiding swaps two vectors and puts a minus sign when both are odd. With $`e_1`$ even and $`e_2`$ odd it is

```math
S = \begin{pmatrix} 1 & 0 & 0 & 0 \\ 0 & 0 & 1 & 0 \\ 0 & 1 & 0 & 0 \\ 0 & 0 & 0 & -1 \end{pmatrix}
```

$`S`$ satisfies the braid relation on 64 of 64 entries and $`S^2 = \mathrm{id}`$, yet $`S \ne P`$. Over the two-element field $`\mathbb{F}_2`$, the shelf's house example, $`-1 = 1`$, so the sign vanishes and $`S`$ is the plain swap.

---

## Worked numbers, by hand

$`q = 2`$, so $`q - 1/q = 3/2`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`R`$ on 12 | swap, plus $`3/2`$ of 12 left behind | 3/2·12 + 21 |
| $`R_{12}`$ on 112 | letters 11, times 2 | 2·112 |
| then $`R_{23}`$ | letters 12: 2·(3/2·112 + 121) | 3·112 + 2·121 |
| then $`R_{12}`$ | 112 gives 6·112; 121 gives 2·(3/2·121 + 211) | 6·112 + 3·121 + 2·211 |
| other side, $`R_{23}R_{12}R_{23}`$ | 3/2·112 + 121, then 3·112 + 3/2·121 + 211 | 6·112 + 3·121 + 2·211 |
| all 8 words, as 8 × 8 matrices | count equal entries | **64 of 64** |
| $`R^2`$ on 11 | 2 × 2 | 4·11, not 11 |
| eigenvalues of $`R^2`$ | $`q^2`$ three times, $`1/q^2`$ once | 4, 4, 4, 1/4 |
| trace and determinant of $`R^2`$ | $`12 + 1/4`$; $`64 \times 1/4`$ | 49/4; 16 |
| under-crossing on 11 | $`2 - 3/2`$ | 1/2·11 |

The braid relation holds, so $`R`$ makes every braid group $`B_n`$ act on words of $`n`$ letters; it is the braiding of the representations of $`U_q(\mathfrak{sl}_2)`$ on $`V \otimes V`$. $`R^2 \ne \mathrm{id}`$, so that braiding is not symmetric.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Use the unflipped $`R' = PR`$ in the braid relation | 56 of 64 entries agree | $`R'`$ solves the other form of the equation; the braid form is $`P`$ times it |
| Write $`q - 1`$ for $`q - 1/q`$ | 62 of 64 entries agree | the coefficient is fixed by the equation, not by taste |
| Cross one strand past two by the plain block swap, keep $`R`$ for one past one | the hexagon agrees on 54 of 64 entries | the hexagon forces $`c_{V,V \otimes V} = R_{23}R_{12}`$ |
| Treat over and under as the same | $`R^2`$ sends 11 to 4·11, not 11 | at $`q = 2`$ the under-crossing is $`R - \tfrac32\,\mathrm{id}`$, not $`R`$ |

---

## Code, from first principles, and it actually runs

The code writes out the letter rule, matrix products and Kronecker products (the matrix of two maps side by side, such as $`R \otimes \mathrm{id}`$) in exact fractions, so no rounding can hide a wrong entry. It reaches the braid relation **three independent ways**: multiplying the 8 × 8 matrices, pushing each of the 8 words through the letter rule, and checking the unflipped form $`R'_{12}R'_{13}R'_{23} = R'_{23}R'_{13}R'_{12}`$. Seven values of $`q`$ make the matrix check a proof for every nonzero $`q`$. The eigenvalues of $`R^2`$ come from eigenvectors and are checked against the trace and a determinant by elimination. The code also checks the super swap and 4-strand braids, closes the trefoil on 2 strands and again on 3, shows why the closing needs weights, and prints every "what breaks" number and the figure's crossing points. Rust has no fractions, so it carries a small exact rational type.

### Python

```python
# Braided monoidal categories and the Yang-Baxter equation -- the check behind
# the card.  Only exact fractions are imported.  V has basis e1, e2, and a basis
# vector of V (x) V (x) V is written as a word such as "121".  The braid-form
# R-matrix acts on two neighbouring letters: it swaps them, multiplies a pair
# of equal letters by q, and leaves (q - 1/q) copies of a rising pair "12" behind.
from fractions import Fraction as Fr

def rmat(q): return [[q, 0, 0, 0], [0, q - 1 / q, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]]
def eye(n): return [[Fr(int(i == j)) for j in range(n)] for i in range(n)]
def mul(a, b): return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def kron(a, b):
    m = len(b)
    return [[a[i // m][j // m] * b[i % m][j % m] for j in range(len(a) * m)] for i in range(len(a) * m)]
def chain(ms):
    out = ms[0]
    for m in ms[1:]: out = mul(out, m)
    return out
def agree(a, b): return sum(x == y for ra, rb in zip(a, b) for x, y in zip(ra, rb))
def braid(r):                                    # entries where R12 R23 R12 = R23 R12 R23
    r12, r23 = kron(r, eye(2)), kron(eye(2), r)
    return agree(chain([r12, r23, r12]), chain([r23, r12, r23]))
def yn(c): return "yes" if c else "no"
def apply(m, v): return [sum(m[i][j] * v[j] for j in range(len(v))) for i in range(len(m))]
def step(vec, pos, q):                           # R on letters pos, pos + 1 of every word
    out = {}
    for w, c in vec.items():
        a, b = w[pos], w[pos + 1]
        terms = [(w[:pos] + b + a + w[pos + 2:], q if a == b else 1)]
        if a < b: terms.append((w, q - 1 / q))
        for t, k in terms: out[t] = out.get(t, 0) + c * k
    return {w: c for w, c in out.items() if c != 0}
def det(m):                                      # determinant by elimination
    m, d = [row[:] for row in m], Fr(1)
    for c in range(len(m)):
        p = next(r for r in range(c, len(m)) if m[r][c] != 0)
        if p != c: m[c], m[p], d = m[p], m[c], -d
        d *= m[c][c]
        for r in range(c + 1, len(m)):
            f = m[r][c] / m[c][c]
            m[r] = [x - f * y for x, y in zip(m[r], m[c])]
    return d

q = Fr(2)
R = rmat(q)
print(f"q = {q}; q - 1/q = {q - 1 / q}")
def rows(m): return " ".join("[" + ", ".join(str(x) for x in row) + "]" for row in m)
print("R at q = 2, rows: " + rows(R))
words2 = ["11", "12", "21", "22"]
def fmtv(v): return " + ".join(f"{c}*{w}" for w, c in sorted(v.items()))
print("R on words: " + "; ".join(w + " -> " + fmtv(step({w: Fr(1)}, 0, q)) for w in words2))
n1 = braid(R)
print(f"road 1, 8 x 8 matrices: R12 R23 R12 and R23 R12 R23 agree on {n1} of 64 entries")
pts = [Fr(2), Fr(3), Fr(1, 2), Fr(-1), Fr(1), Fr(4), Fr(-2)]   # q^3 times an entry: degree <= 6
n7 = sum(braid(rmat(x)) == 64 for x in pts)
print(f"braid relation at q = {', '.join(str(x) for x in pts)}: all 64 entries at {n7} of 7")
words3 = [a + b + c for a in "12" for b in "12" for c in "12"]
left = chain([kron(R, eye(2)), kron(eye(2), R), kron(R, eye(2))])
same = match = 0
for j, w in enumerate(words3):
    lhs = step(step(step({w: Fr(1)}, 0, q), 1, q), 0, q)
    rhs = step(step(step({w: Fr(1)}, 1, q), 0, q), 1, q)
    same += lhs == rhs
    match += lhs == {words3[i]: left[i][j] for i in range(8) if left[i][j] != 0}
print(f"road 2, words: both sides agree on {same} of 8 basis words; {match} of 8 match road 1")
for name, order in (("R12 R23 R12", (0, 1, 0)), ("R23 R12 R23", (1, 0, 1))):
    v, trail = {"112": Fr(1)}, []
    for pos in order:
        v = step(v, pos, q)
        trail.append(fmtv(v))
    print(f"word 112 through {name}: " + " | ".join(trail))
P = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]
Rf = mul(P, R)                                   # the unflipped R-matrix
f12, f23, p23 = kron(Rf, eye(2)), kron(eye(2), Rf), kron(eye(2), P)
f13 = chain([p23, f12, p23])
n3 = agree(chain([f12, f13, f23]), chain([f23, f13, f12]))
print(f"road 3, unflipped R' = P R: R'12 R'13 R'23 = R'23 R'13 R'12 on {n3} of 64 entries")
vecs = [([1, 0, 0, 0], "11"), ([0, 0, 0, 1], "22"), ([0, q, 1, 0], "2*12 + 21"), ([0, -1, q, 0], "-12 + 2*21")]
lams = []
for v, name in vecs:
    Rv = apply(R, v)
    k = next(i for i in range(4) if v[i] != 0)
    lam = Rv[k] / v[k]
    assert Rv == [lam * x for x in v], "not an eigenvector"
    lams.append(lam)
print("eigenvectors of R: " + ", ".join(f"{n} -> {l}" for (v, n), l in zip(vecs, lams)))
R2 = mul(R, R)
sq = [l * l for l in lams]
print(f"R^2 eigenvalues: {sq[0]} (three times), {sq[3]}")
tr2, ev_tr = sum(R2[i][i] for i in range(4)), sum(sq)
d2, ev_d = det(R2), sq[0] * sq[1] * sq[2] * sq[3]
print(f"trace of R^2: matrix {tr2}, eigenvalues {ev_tr}; determinant: elimination {d2}, eigenvalues {ev_d}")
print(f"R^2 equals the identity: {yn(R2 == eye(4))} (entries differing: {16 - agree(R2, eye(4))})")
Rinv = [[R[i][j] - (q - 1 / q) * (i == j) for j in range(4)] for i in range(4)]
print(f"under-crossing R^-1 = R - ({q - 1 / q}) id; R R^-1 = id: {yn(mul(R, Rinv) == eye(4))}")
print(f"over and under on 11: R gives {R[0][0]}*11, R^-1 gives {Rinv[0][0]}*11")
R1 = rmat(Fr(1))
print(f"q = 1: R equals the plain swap P: {yn(R1 == P)}; R^2 = id: {yn(mul(R1, R1) == eye(4))}")
S = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, -1]]  # e1 even, e2 odd
print(f"super swap S: braid relation {braid(S)} of 64; S^2 = id: {yn(mul(S, S) == eye(4))}; "
      f"S = P: {yn(S == P)}; S = P mod 2: {yn(all((x - y) % 2 == 0 for rs, rp in zip(S, P) for x, y in zip(rs, rp)))}")
s1, s2, s3 = kron(kron(R, eye(2)), eye(2)), kron(kron(eye(2), R), eye(2)), kron(eye(4), R)
print(f"B_4 on 16 dimensions: s1 s3 = s3 s1 on {agree(mul(s1, s3), mul(s3, s1))} of 256 entries; "
      f"s1 s2 s1 = s2 s1 s2 on {agree(chain([s1, s2, s1]), chain([s2, s1, s2]))} of 256")
mu = kron([[1 / q, 0], [0, q]], [[1 / q, 0], [0, q]])  # weights 1/q, q: the quantum trace
def closure(m, w): return sum(mul(mu, m)[i][i] for i in range(4)) / (q * q) ** w / (q + 1 / q)
t = 1 / (q * q)
tref, mirror = closure(chain([R, R, R]), 3), closure(chain([Rinv, Rinv, Rinv]), -3)
print(f"closing: weights {1 / q} and {q}, divide by {q * q} per crossing and by the loop {q + 1 / q}")
print(f"trefoil, closure of s1^3: {tref}; t + t^3 - t^4 at t = 1/4: {t + t ** 3 - t ** 4}")
print(f"mirror trefoil, from R^-1: {mirror}; at t = 4: {1 / t + 1 / t ** 3 - 1 / t ** 4}; unknot, closure of s1: {closure(R, 1)}")
def part(m, w): return [[sum(w[b] * m[2 * a + b][2 * c + b] for b in range(2)) for c in range(2)] for a in range(2)]   # close strand 2
wq, wi, wu = part(R, [1 / q, q]), part(Rinv, [1 / q, q]), part(R, [1, 1])
st = mul(kron(mu, [[1 / q, 0], [0, q]]), chain([kron(R, eye(2))] * 3 + [kron(eye(2), R)]))   # weighted s1^3 s2, 3 strands
stab = sum(st[i][i] for i in range(8)) / (q * q) ** 4 / (q + 1 / q)
print(f"closing strand 2: with weights R gives {rows(wq)}, R^-1 gives {rows(wi)}; without, R gives {rows(wu)}")
print(f"unweighted unknot {sum(R[i][i] for i in range(4)) / (q * q) / 2}, not 1; weights commute with R: {yn(mul(mu, R) == mul(R, mu))}; s1^3 s2 on 3 strands closes to {stab}")
nf, nt = braid(Rf), braid([[q, 0, 0, 0], [0, q - 1, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]])
block = [[Fr(int(i == (j % 4) * 2 + j // 4)) for j in range(8)] for i in range(8)]   # abc -> bca
hexa = mul(kron(eye(2), R), kron(R, eye(2)))      # move a past b, then past c
print(f"mistake, unflipped R' in the braid relation: agree on {nf} of 64")
print(f"mistake, q - 1 in place of q - 1/q: agree on {nt} of 64")
print(f"mistake, plain block swap for V past V (x) V: hexagon agrees on {agree(block, hexa)} of 64")
print(f"mistake, over = under: R^2 sends 11 to {R2[0][0]}*11, not 1*11")
for qq in (Fr(3), Fr(1, 2), Fr(-1)):
    r = rmat(qq)
    print(f"try q = {qq}: q - 1/q = {qq - 1 / qq}; braid {braid(r)} of 64; R^2 eigenvalues {qq * qq} and {1 / (qq * qq)}; "
          f"R^2 = id: {yn(mul(r, r) == eye(4))}")
cross = lambda i, row: (40 + 40 * (i - 1) + 20, 40 + 40 * row + 20)
print("figure, crossings left " + " ".join(str(cross(i, r)) for r, i in enumerate((1, 2, 1)))
      + "; right " + " ".join(str((x + 200, y)) for x, y in (cross(i, r) for r, i in enumerate((2, 1, 2))))
      + "; twist " + " ".join(str((x + 380, y + 20)) for x, y in (cross(1, r) for r in (0, 1))))

assert n1 == 64 and same == 8 and match == 8 and n7 == 7, "braid relation, two roads, and for every q"
assert n3 == 64, "unflipped R satisfies the quantum Yang-Baxter equation"
assert tr2 == ev_tr == Fr(49, 4) and d2 == ev_d == 16, "eigenvalues of R^2 against trace and determinant"
assert R2 != eye(4) and mul(R1, R1) == eye(4), "braided at q = 2, symmetric at q = 1"
assert tref == t + t ** 3 - t ** 4 == stab and mirror == -188, "trefoil against the Jones polynomial, on 2 strands and on 3"
assert wq == [[q * q, 0], [0, q * q]] and wi == [[t, 0], [0, t]] and wu != wq, "weights close a strand of R to q^2 id"
assert nf < 64 and nt < 64 and agree(block, hexa) < 64, "each mistake must break something"
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
q = 2; q - 1/q = 3/2
R at q = 2, rows: [2, 0, 0, 0] [0, 3/2, 1, 0] [0, 1, 0, 0] [0, 0, 0, 2]
R on words: 11 -> 2*11; 12 -> 3/2*12 + 1*21; 21 -> 1*12; 22 -> 2*22
road 1, 8 x 8 matrices: R12 R23 R12 and R23 R12 R23 agree on 64 of 64 entries
braid relation at q = 2, 3, 1/2, -1, 1, 4, -2: all 64 entries at 7 of 7
road 2, words: both sides agree on 8 of 8 basis words; 8 of 8 match road 1
word 112 through R12 R23 R12: 2*112 | 3*112 + 2*121 | 6*112 + 3*121 + 2*211
word 112 through R23 R12 R23: 3/2*112 + 1*121 | 3*112 + 3/2*121 + 1*211 | 6*112 + 3*121 + 2*211
road 3, unflipped R' = P R: R'12 R'13 R'23 = R'23 R'13 R'12 on 64 of 64 entries
eigenvectors of R: 11 -> 2, 22 -> 2, 2*12 + 21 -> 2, -12 + 2*21 -> -1/2
R^2 eigenvalues: 4 (three times), 1/4
trace of R^2: matrix 49/4, eigenvalues 49/4; determinant: elimination 16, eigenvalues 16
R^2 equals the identity: no (entries differing: 5)
under-crossing R^-1 = R - (3/2) id; R R^-1 = id: yes
over and under on 11: R gives 2*11, R^-1 gives 1/2*11
q = 1: R equals the plain swap P: yes; R^2 = id: yes
super swap S: braid relation 64 of 64; S^2 = id: yes; S = P: no; S = P mod 2: yes
B_4 on 16 dimensions: s1 s3 = s3 s1 on 256 of 256 entries; s1 s2 s1 = s2 s1 s2 on 256 of 256
closing: weights 1/2 and 2, divide by 4 per crossing and by the loop 5/2
trefoil, closure of s1^3: 67/256; t + t^3 - t^4 at t = 1/4: 67/256
mirror trefoil, from R^-1: -188; at t = 4: -188; unknot, closure of s1: 1
closing strand 2: with weights R gives [4, 0] [0, 4], R^-1 gives [1/4, 0] [0, 1/4]; without, R gives [7/2, 0] [0, 2]
unweighted unknot 11/16, not 1; weights commute with R: yes; s1^3 s2 on 3 strands closes to 67/256
mistake, unflipped R' in the braid relation: agree on 56 of 64
mistake, q - 1 in place of q - 1/q: agree on 62 of 64
mistake, plain block swap for V past V (x) V: hexagon agrees on 54 of 64
mistake, over = under: R^2 sends 11 to 4*11, not 1*11
try q = 3: q - 1/q = 8/3; braid 64 of 64; R^2 eigenvalues 9 and 1/9; R^2 = id: no
try q = 1/2: q - 1/q = -3/2; braid 64 of 64; R^2 eigenvalues 1/4 and 4; R^2 = id: no
try q = -1: q - 1/q = 0; braid 64 of 64; R^2 eigenvalues 1 and 1; R^2 = id: yes
figure, crossings left (60, 60) (100, 100) (60, 140); right (300, 60) (260, 100) (300, 140); twist (440, 80) (440, 120)
ALL CHECKS PASS
```

### Rust

```rust
// Braided monoidal categories and Yang-Baxter -- the same check as the Python
// file, in Rust, std only.  Rust has no fractions, so an exact rational type Q
// is written out; every entry has a small denominator, so i64 never overflows.
use std::{collections::BTreeMap, fmt, ops::{Add, Div, Mul, Neg, Sub}};
#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Debug)]
struct Q(i64, i64);
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i64, d: i64) -> Q { let g = gcd(n, d).max(1); let s = if d < 0 { -1 } else { 1 }; Q(s * n / g, s * d / g) }
fn z(n: i64) -> Q { Q(n, 1) }
impl Add for Q { type Output = Q; fn add(self, o: Q) -> Q { q(self.0 * o.1 + o.0 * self.1, self.1 * o.1) } }
impl Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { q(self.0 * o.1 - o.0 * self.1, self.1 * o.1) } }
impl Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q { q(self.0 * o.0, self.1 * o.1) } }
impl Div for Q { type Output = Q; fn div(self, o: Q) -> Q { q(self.0 * o.1, self.1 * o.0) } }
impl Neg for Q { type Output = Q; fn neg(self) -> Q { Q(-self.0, self.1) } }
impl fmt::Display for Q { fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result { if self.1 == 1 { write!(f, "{}", self.0) } else { write!(f, "{}/{}", self.0, self.1) } } }
fn pw(x: Q, e: i32) -> Q { let mut r = z(1); for _ in 0..e.abs() { r = r * x; } if e < 0 { z(1) / r } else { r } }
type M = Vec<Vec<Q>>;
fn rmat(x: Q) -> M { let o = z(0); vec![vec![x, o, o, o], vec![o, x - z(1) / x, z(1), o], vec![o, z(1), o, o], vec![o, o, o, x]] }
fn from(rows: &[[i64; 4]]) -> M { rows.iter().map(|r| r.iter().map(|&v| z(v)).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| z((i == j) as i64)).collect()).collect() }
fn dot(a: &[Q], b: &[Q]) -> Q { let mut s = z(0); for k in 0..b.len() { s = s + a[k] * b[k]; } s }
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| dot(&a[i], &b.iter().map(|r| r[j]).collect::<Vec<_>>())).collect()).collect() }
fn kron(a: &M, b: &M) -> M { let (n, m) = (a.len(), b.len()); (0..n * m).map(|i| (0..n * m).map(|j| a[i / m][j / m] * b[i % m][j % m]).collect()).collect() }
fn chain(ms: &[&M]) -> M { let mut out = ms[0].clone(); for m in &ms[1..] { out = mul(&out, m); } out }
fn agree(a: &M, b: &M) -> usize { a.iter().zip(b).map(|(ra, rb)| ra.iter().zip(rb).filter(|(x, y)| x == y).count()).sum() }
fn braid(r: &M) -> usize {
    let (r12, r23) = (kron(r, &eye(2)), kron(&eye(2), r));
    agree(&chain(&[&r12, &r23, &r12]), &chain(&[&r23, &r12, &r23]))
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn apply(m: &M, v: &[Q]) -> Vec<Q> { m.iter().map(|row| dot(row, v)).collect() }
type V = BTreeMap<String, Q>;
fn step(vec: &V, pos: usize, x: Q) -> V {                    // R on letters pos, pos + 1 of every word
    let mut out: V = BTreeMap::new();
    for (w, &c) in vec {
        let b: Vec<char> = w.chars().collect();
        let (a, bb) = (b[pos], b[pos + 1]);
        let mut sw = b.clone(); sw.swap(pos, pos + 1);
        let mut terms = vec![(sw.iter().collect::<String>(), if a == bb { x } else { z(1) })];
        if a < bb { terms.push((w.clone(), x - z(1) / x)); }
        for (t, k) in terms { let e = out.entry(t).or_insert(z(0)); *e = *e + c * k; }
    }
    out.into_iter().filter(|(_, c)| *c != z(0)).collect()
}
fn fmtv(v: &V) -> String { v.iter().map(|(t, c)| format!("{}*{}", c, t)).collect::<Vec<_>>().join(" + ") }
fn unit(w: &str) -> V { let mut v = BTreeMap::new(); v.insert(w.to_string(), z(1)); v }
fn det(m: &M) -> Q {                                         // determinant by elimination
    let (mut m, mut d) = (m.clone(), z(1));
    for c in 0..m.len() {
        let p = (c..m.len()).find(|&r| m[r][c] != z(0)).unwrap();
        if p != c { m.swap(c, p); d = -d; }
        d = d * m[c][c];
        for r in c + 1..m.len() {
            let f = m[r][c] / m[c][c];
            let rc = m[c].clone();
            for k in 0..rc.len() { m[r][k] = m[r][k] - f * rc[k]; }
        }
    }
    d
}
fn rows_str(m: &M) -> String { m.iter().map(|r| format!("[{}]", r.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(" ") }

fn main() {
    let (qq, e2, o) = (z(2), eye(2), z(0));
    let r = rmat(qq);
    println!("q = {}; q - 1/q = {}", qq, qq - z(1) / qq);
    println!("R at q = 2, rows: {}", rows_str(&r));
    let on: Vec<String> = ["11", "12", "21", "22"].iter().map(|w| format!("{} -> {}", w, fmtv(&step(&unit(w), 0, qq)))).collect();
    println!("R on words: {}", on.join("; "));
    let n1 = braid(&r);
    println!("road 1, 8 x 8 matrices: R12 R23 R12 and R23 R12 R23 agree on {} of 64 entries", n1);
    let pts = [z(2), z(3), q(1, 2), z(-1), z(1), z(4), z(-2)];
    let n7 = pts.iter().filter(|&&x| braid(&rmat(x)) == 64).count();
    println!("braid relation at q = {}: all 64 entries at {} of 7", pts.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "), n7);
    let words3: Vec<String> = (0..8).map(|i| format!("{}{}{}", 1 + i / 4, 1 + (i / 2) % 2, 1 + i % 2)).collect();
    let left = chain(&[&kron(&r, &e2), &kron(&e2, &r), &kron(&r, &e2)]);
    let (mut same, mut matched) = (0, 0);
    for (j, w) in words3.iter().enumerate() {
        let lhs = step(&step(&step(&unit(w), 0, qq), 1, qq), 0, qq);
        let rhs = step(&step(&step(&unit(w), 1, qq), 0, qq), 1, qq);
        if lhs == rhs { same += 1; }
        let col: V = (0..8).filter(|&i| left[i][j] != z(0)).map(|i| (words3[i].clone(), left[i][j])).collect();
        if lhs == col { matched += 1; }
    }
    println!("road 2, words: both sides agree on {} of 8 basis words; {} of 8 match road 1", same, matched);
    for (name, order) in [("R12 R23 R12", [0, 1, 0]), ("R23 R12 R23", [1, 0, 1])] {
        let (mut v, mut trail) = (unit("112"), vec![]);
        for pos in order { v = step(&v, pos, qq); trail.push(fmtv(&v)); }
        println!("word 112 through {}: {}", name, trail.join(" | "));
    }
    let p = from(&[[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]);
    let rf = mul(&p, &r);                                    // the unflipped R-matrix
    let (f12, f23, p23) = (kron(&rf, &e2), kron(&e2, &rf), kron(&e2, &p));
    let f13 = chain(&[&p23, &f12, &p23]);
    let n3 = agree(&chain(&[&f12, &f13, &f23]), &chain(&[&f23, &f13, &f12]));
    println!("road 3, unflipped R' = P R: R'12 R'13 R'23 = R'23 R'13 R'12 on {} of 64 entries", n3);
    let vecs = [(vec![z(1), o, o, o], "11"), (vec![o, o, o, z(1)], "22"), (vec![o, qq, z(1), o], "2*12 + 21"), (vec![o, z(-1), qq, o], "-12 + 2*21")];
    let mut lams = vec![];
    for (v, _) in &vecs {
        let rv = apply(&r, v);
        let k = (0..4).find(|&i| v[i] != z(0)).unwrap();
        let lam = rv[k] / v[k];
        assert!(rv == v.iter().map(|&x| lam * x).collect::<Vec<_>>(), "not an eigenvector");
        lams.push(lam);
    }
    println!("eigenvectors of R: {}", vecs.iter().zip(&lams).map(|((_, n), l)| format!("{} -> {}", n, l)).collect::<Vec<_>>().join(", "));
    let r2 = mul(&r, &r);
    let sq: Vec<Q> = lams.iter().map(|&l| l * l).collect();
    println!("R^2 eigenvalues: {} (three times), {}", sq[0], sq[3]);
    let tr2 = (0..4).fold(z(0), |s, i| s + r2[i][i]);
    let ev_tr = sq.iter().fold(z(0), |s, &x| s + x);
    let (d2, ev_d) = (det(&r2), sq[0] * sq[1] * sq[2] * sq[3]);
    println!("trace of R^2: matrix {}, eigenvalues {}; determinant: elimination {}, eigenvalues {}", tr2, ev_tr, d2, ev_d);
    println!("R^2 equals the identity: {} (entries differing: {})", yn(r2 == eye(4)), 16 - agree(&r2, &eye(4)));
    let h = qq - z(1) / qq;
    let rinv: M = (0..4).map(|i| (0..4).map(|j| r[i][j] - if i == j { h } else { z(0) }).collect()).collect();
    println!("under-crossing R^-1 = R - ({}) id; R R^-1 = id: {}", h, yn(mul(&r, &rinv) == eye(4)));
    println!("over and under on 11: R gives {}*11, R^-1 gives {}*11", r[0][0], rinv[0][0]);
    let r1 = rmat(z(1));
    println!("q = 1: R equals the plain swap P: {}; R^2 = id: {}", yn(r1 == p), yn(mul(&r1, &r1) == eye(4)));
    let (si, pi) = ([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, -1]], [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]);
    let s = from(&si);                                       // e1 even, e2 odd
    let mod2 = (0..4).all(|i| (0..4).all(|j| (si[i][j] - pi[i][j]) % 2 == 0));
    println!("super swap S: braid relation {} of 64; S^2 = id: {}; S = P: {}; S = P mod 2: {}", braid(&s), yn(mul(&s, &s) == eye(4)), yn(s == p), yn(mod2));
    let (s1, s2, s3) = (kron(&kron(&r, &e2), &e2), kron(&kron(&e2, &r), &e2), kron(&eye(4), &r));
    println!("B_4 on 16 dimensions: s1 s3 = s3 s1 on {} of 256 entries; s1 s2 s1 = s2 s1 s2 on {} of 256",
        agree(&mul(&s1, &s3), &mul(&s3, &s1)), agree(&chain(&[&s1, &s2, &s1]), &chain(&[&s2, &s1, &s2])));
    let w1 = vec![vec![z(1) / qq, o], vec![o, qq]];
    let mu = kron(&w1, &w1);                                 // weights 1/q, q: the quantum trace
    let closure = |m: &M, w: i32| -> Q { let x = mul(&mu, m); (0..4).fold(z(0), |s, i| s + x[i][i]) / pw(qq * qq, w) / (qq + z(1) / qq) };
    let (t, tref, mirror) = (z(1) / (qq * qq), closure(&chain(&[&r, &r, &r]), 3), closure(&chain(&[&rinv, &rinv, &rinv]), -3));
    let jones = t + pw(t, 3) - pw(t, 4);
    println!("closing: weights {} and {}, divide by {} per crossing and by the loop {}", z(1) / qq, qq, qq * qq, qq + z(1) / qq);
    println!("trefoil, closure of s1^3: {}; t + t^3 - t^4 at t = 1/4: {}", tref, jones);
    println!("mirror trefoil, from R^-1: {}; at t = 4: {}; unknot, closure of s1: {}", mirror, pw(t, -1) + pw(t, -3) - pw(t, -4), closure(&r, 1));
    let part = |m: &M, w: [Q; 2]| -> M { (0..2).map(|a| (0..2).map(|c| (0..2).fold(z(0), |s, b| s + w[b] * m[2 * a + b][2 * c + b])).collect()).collect() }; // close strand 2
    let (wq, wi, wu) = (part(&r, [z(1) / qq, qq]), part(&rinv, [z(1) / qq, qq]), part(&r, [z(1), z(1)]));
    let st = mul(&kron(&mu, &w1), &chain(&[&kron(&r, &e2), &kron(&r, &e2), &kron(&r, &e2), &kron(&e2, &r)])); // weighted s1^3 s2, 3 strands
    let stab = (0..8).fold(z(0), |s, i| s + st[i][i]) / pw(qq * qq, 4) / (qq + z(1) / qq);
    println!("closing strand 2: with weights R gives {}, R^-1 gives {}; without, R gives {}", rows_str(&wq), rows_str(&wi), rows_str(&wu));
    println!("unweighted unknot {}, not 1; weights commute with R: {}; s1^3 s2 on 3 strands closes to {}",
        (0..4).fold(z(0), |s, i| s + r[i][i]) / (qq * qq) / z(2), yn(mul(&mu, &r) == mul(&r, &mu)), stab);
    let (nf, mut typo) = (braid(&rf), rmat(qq));
    typo[1][1] = qq - z(1);
    let nt = braid(&typo);
    let block: M = (0..8).map(|i| (0..8).map(|j| z((i == (j % 4) * 2 + j / 4) as i64)).collect()).collect();   // abc -> bca
    let hexa = mul(&kron(&e2, &r), &kron(&r, &e2));          // move a past b, then past c
    println!("mistake, unflipped R' in the braid relation: agree on {} of 64", nf);
    println!("mistake, q - 1 in place of q - 1/q: agree on {} of 64", nt);
    println!("mistake, plain block swap for V past V (x) V: hexagon agrees on {} of 64", agree(&block, &hexa));
    println!("mistake, over = under: R^2 sends 11 to {}*11, not 1*11", r2[0][0]);
    for (x, rr) in [z(3), q(1, 2), z(-1)].map(|x| (x, rmat(x))) {
        println!("try q = {}: q - 1/q = {}; braid {} of 64; R^2 eigenvalues {} and {}; R^2 = id: {}", x, x - z(1) / x, braid(&rr), x * x, z(1) / (x * x), yn(mul(&rr, &rr) == eye(4)));
    }
    let cross = |i: i64, row: i64| (40 + 40 * (i - 1) + 20, 40 + 40 * row + 20);
    let f = |v: Vec<(i64, i64)>| v.iter().map(|(x, y)| format!("({}, {})", x, y)).collect::<Vec<_>>().join(" ");
    println!("figure, crossings left {}; right {}; twist {}",
        f([1, 2, 1].iter().enumerate().map(|(r, &i)| cross(i, r as i64)).collect()),
        f([2, 1, 2].iter().enumerate().map(|(r, &i)| { let (x, y) = cross(i, r as i64); (x + 200, y) }).collect()),
        f([0, 1].iter().map(|&r| { let (x, y) = cross(1, r); (x + 380, y + 20) }).collect()));

    assert!(n1 == 64 && same == 8 && matched == 8 && n7 == 7, "braid relation, two roads, and for every q");
    assert!(n3 == 64, "unflipped R satisfies the quantum Yang-Baxter equation");
    assert!(tr2 == ev_tr && ev_tr == q(49, 4) && d2 == ev_d && d2 == z(16), "eigenvalues of R^2 against trace and determinant");
    assert!(r2 != eye(4) && mul(&r1, &r1) == eye(4), "braided at q = 2, symmetric at q = 1");
    assert!(tref == jones && jones == stab && mirror == z(-188), "trefoil against the Jones polynomial, on 2 strands and on 3");
    assert!(wq == vec![vec![qq * qq, o], vec![o, qq * qq]] && wi == vec![vec![t, o], vec![o, t]] && wu != wq, "weights close a strand of R to q^2 id");
    assert!(nf < 64 && nt < 64 && agree(&block, &hexa) < 64, "each mistake must break something");
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
q = 2; q - 1/q = 3/2
R at q = 2, rows: [2, 0, 0, 0] [0, 3/2, 1, 0] [0, 1, 0, 0] [0, 0, 0, 2]
R on words: 11 -> 2*11; 12 -> 3/2*12 + 1*21; 21 -> 1*12; 22 -> 2*22
road 1, 8 x 8 matrices: R12 R23 R12 and R23 R12 R23 agree on 64 of 64 entries
braid relation at q = 2, 3, 1/2, -1, 1, 4, -2: all 64 entries at 7 of 7
road 2, words: both sides agree on 8 of 8 basis words; 8 of 8 match road 1
word 112 through R12 R23 R12: 2*112 | 3*112 + 2*121 | 6*112 + 3*121 + 2*211
word 112 through R23 R12 R23: 3/2*112 + 1*121 | 3*112 + 3/2*121 + 1*211 | 6*112 + 3*121 + 2*211
road 3, unflipped R' = P R: R'12 R'13 R'23 = R'23 R'13 R'12 on 64 of 64 entries
eigenvectors of R: 11 -> 2, 22 -> 2, 2*12 + 21 -> 2, -12 + 2*21 -> -1/2
R^2 eigenvalues: 4 (three times), 1/4
trace of R^2: matrix 49/4, eigenvalues 49/4; determinant: elimination 16, eigenvalues 16
R^2 equals the identity: no (entries differing: 5)
under-crossing R^-1 = R - (3/2) id; R R^-1 = id: yes
over and under on 11: R gives 2*11, R^-1 gives 1/2*11
q = 1: R equals the plain swap P: yes; R^2 = id: yes
super swap S: braid relation 64 of 64; S^2 = id: yes; S = P: no; S = P mod 2: yes
B_4 on 16 dimensions: s1 s3 = s3 s1 on 256 of 256 entries; s1 s2 s1 = s2 s1 s2 on 256 of 256
closing: weights 1/2 and 2, divide by 4 per crossing and by the loop 5/2
trefoil, closure of s1^3: 67/256; t + t^3 - t^4 at t = 1/4: 67/256
mirror trefoil, from R^-1: -188; at t = 4: -188; unknot, closure of s1: 1
closing strand 2: with weights R gives [4, 0] [0, 4], R^-1 gives [1/4, 0] [0, 1/4]; without, R gives [7/2, 0] [0, 2]
unweighted unknot 11/16, not 1; weights commute with R: yes; s1^3 s2 on 3 strands closes to 67/256
mistake, unflipped R' in the braid relation: agree on 56 of 64
mistake, q - 1 in place of q - 1/q: agree on 62 of 64
mistake, plain block swap for V past V (x) V: hexagon agrees on 54 of 64
mistake, over = under: R^2 sends 11 to 4*11, not 1*11
try q = 3: q - 1/q = 8/3; braid 64 of 64; R^2 eigenvalues 9 and 1/9; R^2 = id: no
try q = 1/2: q - 1/q = -3/2; braid 64 of 64; R^2 eigenvalues 1/4 and 4; R^2 = id: no
try q = -1: q - 1/q = 0; braid 64 of 64; R^2 eigenvalues 1 and 1; R^2 = id: yes
figure, crossings left (60, 60) (100, 100) (60, 140); right (300, 60) (260, 100) (300, 140); twist (440, 80) (440, 120)
ALL CHECKS PASS
```

### Lean

Lean derives Yang–Baxter from the hexagons in any braided category, proves the facts about $`R`$ for every nonzero $`q`$, and checks the worked numbers.

- Take any braided category and any three objects $`A`$, $`B`$, $`C`$. Then the two sides of Step 2's equation agree, with every bracket move $`\alpha`$ kept.
- Take any nonzero $`q`$. Then $`R_{12}R_{23}R_{12} = R_{23}R_{12}R_{23}`$ on all 64 entries.
- Take any nonzero $`q`$. Then the under-crossing is $`R^{-1} = R - (q - 1/q)\,\mathrm{id}`$.
- Take any nonzero $`q`$. Then $`R^2 = \mathrm{id}`$ exactly when $`q^2 = 1`$, that is at $`q = 1`$ or $`q = -1`$.
- Take $`q = 2`$. Then $`R^2`$ sends 11 to 4·11, has trace 49/4 and determinant 16, and is not $`\mathrm{id}`$.
- Take $`q = 1`$. Then $`R`$ is the plain swap $`P`$, and $`P^2 = \mathrm{id}`$.
- Take the super swap $`S`$. Then it meets the braid relation on all 64 entries, and $`S^2 = \mathrm{id}`$, yet $`S \ne P`$.

The eigenvectors, the 4-strand checks, the trefoil's 67/256 and the mistake counts are left to the Python and Rust checks.

```lean
-- Braided monoidal categories: in every braided monoidal category the hexagon laws force the Yang-Baxter equation, and the 4 x 4 braid-form R-matrix satisfies the braid relation for every nonzero q, has inverse R - (q - 1/q) id, and squares to the identity exactly when q^2 = 1.
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

open CategoryTheory MonoidalCategory BraidedCategory Matrix

universe v u

/-- **The hexagons force Yang-Baxter.** In any braided monoidal category (a monoidal category
with a natural invertible swap `β_ A B : A ⊗ B ≅ B ⊗ A` obeying the two hexagon laws), for any
three objects `A`, `B`, `C` the two ways of reversing `A ⊗ B ⊗ C` by three crossings agree, with
every bracket move `α` kept: cross `A, B`, then `A, C`, then `B, C` equals cross `B, C`, then
`A, C`, then `A, B`. With `A = B = C = V` and `R = β_ V V` this is
`R₁₂ R₂₃ R₁₂ = R₂₃ R₁₂ R₂₃`. -/
theorem hexagons_force_yang_baxter {𝒞 : Type u} [Category.{v} 𝒞] [MonoidalCategory 𝒞]
    [BraidedCategory 𝒞] (A B C : 𝒞) :
    (α_ A B C).inv ≫ (β_ A B).hom ▷ C ≫ (α_ B A C).hom ≫
      B ◁ (β_ A C).hom ≫ (α_ B C A).inv ≫ (β_ B C).hom ▷ A ≫ (α_ C B A).hom =
    A ◁ (β_ B C).hom ≫ (α_ A C B).inv ≫ (β_ A C).hom ▷ B ≫
      (α_ C A B).hom ≫ C ◁ (β_ A B).hom := by
  exact yang_baxter A B C

/-- The braid-form R-matrix of `U_q(sl₂)` on `V ⊗ V`, `V = K²`, with basis words
`11, 12, 21, 22` (the pair `(a, b)` is the word `ab`, letter `1` being index `0`):
rows `(q, 0, 0, 0)`, `(0, q - 1/q, 1, 0)`, `(0, 1, 0, 0)`, `(0, 0, 0, q)`. -/
def braidR {K : Type*} [Field K] (q : K) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K :=
  Matrix.reindex finProdFinEquiv.symm finProdFinEquiv.symm
    !![q, 0, 0, 0; 0, q - q⁻¹, 1, 0; 0, 1, 0, 0; 0, 0, 0, q]

/-- `R₁₂ = R ⊗ id`: `R` acting on letters 1 and 2 of a three-letter word `(a, b, c)`. -/
def r12 {α : Type*} [CommRing α] (R : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) α) :
    Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) α :=
  Matrix.reindex (Equiv.prodAssoc _ _ _) (Equiv.prodAssoc _ _ _)
    (Matrix.kronecker R (1 : Matrix (Fin 2) (Fin 2) α))

/-- `R₂₃ = id ⊗ R`: `R` acting on letters 2 and 3 of a three-letter word `(a, b, c)`. -/
def r23 {α : Type*} [CommRing α] (R : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) α) :
    Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) α :=
  Matrix.kronecker (1 : Matrix (Fin 2) (Fin 2) α) R

set_option maxHeartbeats 4000000 in
/-- Helper: the braid relation for `braidR q`, checked entry by entry on all 64 entries. -/
theorem braidR_braid_relation_aux {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    r12 (braidR q) * r23 (braidR q) * r12 (braidR q) =
      r23 (braidR q) * r12 (braidR q) * r23 (braidR q) := by
  ext ⟨a, b, c⟩ ⟨d, e, f⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> fin_cases e <;> fin_cases f <;>
    simp [r12, r23, braidR, finProdFinEquiv, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.one_apply, Matrix.kroneckerMap_apply] <;> field_simp <;> ring

/-- **The example satisfies the braid relation for every nonzero `q`.** For the 4 x 4
braid-form R-matrix with nonzero parameter `q`, the two 8 x 8 products agree:
`R₁₂ R₂₃ R₁₂ = R₂₃ R₁₂ R₂₃`. -/
theorem braidR_braid_relation {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    r12 (braidR q) * r23 (braidR q) * r12 (braidR q) =
      r23 (braidR q) * r12 (braidR q) * r23 (braidR q) := by
  exact braidR_braid_relation_aux q hq

/-- **Braided, not symmetric, unless `q² = 1`.** For nonzero `q`, the under-crossing is
`R⁻¹ = R - (q - 1/q) id`, and crossing twice is the identity, `R² = id`, exactly when
`q² = 1` (that is, `q = 1` or `q = -1`); at `q = 2` the eigenvalues of `R²` are 4 and 1/4. -/
theorem braidR_inverse_and_sq_eq_one_iff {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    braidR q * (braidR q - (q - q⁻¹) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K)) = 1 ∧
      (braidR q * braidR q = 1 ↔ q ^ 2 = 1) := by
  have h1 : braidR q *
      (braidR q - (q - q⁻¹) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K)) = 1 := by
    ext ⟨a, b⟩ ⟨c, d⟩
    fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
      simp [braidR, finProdFinEquiv, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
        Matrix.one_apply, hq]
  refine ⟨h1, ?_, ?_⟩
  · intro h
    have := congrFun (congrFun h (0, 0)) (0, 0)
    simpa [braidR, finProdFinEquiv, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      sq] using this
  · intro h
    have hinv : q⁻¹ = q := by
      field_simp
      exact h.symm
    rw [hinv, sub_self, zero_smul, sub_zero] at h1
    exact h1

/-- `2 R` at `q = 2`, which has whole-number entries: rows `(4, 0, 0, 0)`, `(0, 3, 2, 0)`,
`(0, 2, 0, 0)`, `(0, 0, 0, 4)`. -/
def twoR : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℤ :=
  Matrix.reindex finProdFinEquiv.symm finProdFinEquiv.symm
    !![4, 0, 0, 0; 0, 3, 2, 0; 0, 2, 0, 0; 0, 0, 0, 4]

/-- The super swap `S`: the plain swap with a minus sign on the word `22`. -/
def superSwap : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℤ :=
  Matrix.reindex finProdFinEquiv.symm finProdFinEquiv.symm
    !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, -1]

/-- The plain swap `P`: the words `12` and `21` change places. -/
def plainSwap : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℤ :=
  Matrix.reindex finProdFinEquiv.symm finProdFinEquiv.symm
    !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1]

-- At q = 2: q - 1/q = 3/2, and 2 R is the whole-number matrix twoR.
example : (2 : ℚ) - 2⁻¹ = 3 / 2 := by norm_num
example : (2 : ℚ) • braidR (2 : ℚ) = twoR.map (Int.cast) := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [braidR, twoR, finProdFinEquiv]
-- The braid relation at q = 2 on all 64 entries (both sides scaled by 2^3 = 8).
example : r12 twoR * r23 twoR * r12 twoR = r23 twoR * r12 twoR * r23 twoR := by decide
-- R^2 is not the identity: (2R)^2 = 4 R^2 is not 4 id, and R^2 sends 11 to 4 times 11.
example : twoR * twoR ≠ 4 := by decide
example : (twoR * twoR) (0, 0) (0, 0) = 4 * 4 := by decide
-- Trace and determinant of R^2: 49/4 and 16, so those of (2R)^2 = 4 R^2 are 4 * 49/4 and 4^4 * 16.
example : (twoR * twoR).trace = 49 := by decide
example : (twoR * twoR).det = 4 ^ 4 * 16 := by decide
example : (3 * 4 + 1 / 4 : ℚ) = 49 / 4 ∧ (4 * 4 * 4 * (1 / 4) : ℚ) = 16 := by norm_num
-- Under-crossing on 11 at q = 2: 2 - 3/2 = 1/2.
example : (2 : ℚ) - 3 / 2 = 1 / 2 := by norm_num
-- At q = 1, R is the plain swap, and the plain swap squares to the identity.
example : braidR (1 : ℚ) = plainSwap.map (Int.cast) := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [braidR, plainSwap, finProdFinEquiv]
example : plainSwap * plainSwap = 1 := by decide
-- The super swap: braid relation on all 64 entries, S^2 = id, yet S is not the plain swap.
example : r12 superSwap * r23 superSwap * r12 superSwap =
    r23 superSwap * r12 superSwap * r23 superSwap := by decide
example : superSwap * superSwap = 1 ∧ superSwap ≠ plainSwap := by decide

#print axioms braidR_braid_relation_aux
#print axioms hexagons_force_yang_baxter
#print axioms braidR_braid_relation
#print axioms braidR_inverse_and_sq_eq_one_iff
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'braidR_braid_relation_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'hexagons_force_yang_baxter' depends on axioms: [propext, Classical.choice, Quot.sound]
'braidR_braid_relation' depends on axioms: [propext, Classical.choice, Quot.sound]
'braidR_inverse_and_sq_eq_one_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does the braid relation survive $`q = 3`$? Read the `try q = 3` line, or set `q = Fr(3)` at the top. It does, 64 of 64, and the eigenvalues of $`R^2`$ become 9 and 1/9: a tighter twist. With `q = Fr(3)` the asserts pinned to $`q = 2`$, such as the trace 49/4, then fail, as they should.
> - Guess first: what does $`q = 1/2`$ do? The eigenvalues of $`R^2`$ become 1/4 three times and 4 once: those of the under-crossing done twice at $`q = 2`$. Turning $`q`$ into $`1/q`$ trades over for under, once the letters 1 and 2 are renamed, as the mirror trefoil trades $`R`$ for $`R^{-1}`$.
> - Guess first: is $`q = -1`$ braided or symmetric? There $`q - 1/q = 0`$ and $`R^2 = \mathrm{id}`$: symmetric again, but $`R`$ multiplies 11 and 22 by $`-1`$, so it is not the plain swap.
> - Guess first: how badly does a typo hurt? Replace `q - 1 / q` in `rmat` by `q - 1`. Only 62 of 64 entries agree, and the eigenvector assert fails first: $`2 \cdot 12 + 21`$ is no longer rescaled.

---

## The usual mistake

> [!warning]
> **Assuming a swap undoes itself.** In sets and in plain vector spaces it does, so the habit forms early. A braiding need not: at $`q = 2`$, $`R^2`$ multiplies 11 by 4, and its eigenvalues are 4, 4, 4 and 1/4. A proof that silently replaces a double crossing by "do nothing" works only in a symmetric category, and gives wrong numbers in a braided one.
>
> - **Feeding the unflipped R-matrix to the braid relation.** $`R' = PR`$ satisfies $`R'_{12}R'_{13}R'_{23} = R'_{23}R'_{13}R'_{12}`$, not the braid relation: there only 56 of 64 entries agree.
> - **Choosing longer crossings freely.** Once $`c_{V,V} = R`$, the hexagon fixes $`c_{V, V \otimes V} = R_{23}R_{12}`$. The plain block swap agrees on only 54 of 64 entries.
> - **Misreading the coefficient.** $`q - 1`$ in place of $`q - 1/q`$ leaves 62 of 64 entries right, which looks like a rounding problem and is not.
> - **Reading "symmetric" as "plain swap".** The super swap $`S`$ has $`S^2 = \mathrm{id}`$ and satisfies the braid relation, but carries a minus sign on 22.

---

## Where you meet it in real life

- **Knot invariants.** A knot is the closure of a braid: join the bottom ends to the top. The trefoil is the closure of $`\sigma_1^3`$ on 2 strands. Close $`R^3`$ with a weighted trace (weight 1/2 on letter 1 and 2 on letter 2), divide by 4 per crossing and by 5/2, the weighted value of a bare closed strand: the result is 67/256. That is $`t + t^3 - t^4`$ at $`t = 1/4`$: the trefoil's Jones polynomial, from [Knot polynomials in outline](../../17-Topology/03-Surfaces%20and%20Manifolds/08-knot-polynomials-in-outline.md). The mirror trefoil, from $`R^{-1}`$, multiplies by 4 per crossing instead and gives $`-188`$, its value at $`t = 4`$.

  Why the weights: by Markov's theorem, two braids close to the same knot exactly when sliding a crossing round the loop and adding a strand with one twist turn one into the other. The weights commute with $`R`$, so sliding is safe. Closing one strand of $`R`$ with them leaves exactly 4 times the bare wire, so an added twist multiplies the loop by 4, which the division by 4 per crossing (the writhe correction of the knot-polynomial card) cancels: $`\sigma_1^3\sigma_2`$ on 3 strands also closes to 67/256. Without weights, closing one strand of $`R`$ leaves rows (7/2, 0), (0, 2), no multiple of the wire, and the unknot comes out 11/16. The weighted loop is the quantum trace of $`U_q(\mathfrak{sl}_2)`$ (Turaev, in Sources); [Duals in a monoidal category](06-duals-and-traces-in-monoidal-categories.md) closes loops in symmetric categories, with no weights.
- **Exactly solvable physics.** The equation carries the names of C. N. Yang (1967), who met it for particles colliding on a line, and R. J. Baxter (1972), who met it in lattice models that generalise the ice model of a crystal. There it makes two-particle collisions consistent in any order, which is what lets those models be solved exactly.
- **Quantum groups.** The representations of $`U_q(\mathfrak{sl}_2)`$ ([The quantum group U_q(sl_2)](../../22-Algebraic%20geometry/14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/11-quantum-group-uq-sl2.md)) form a braided category, and this card's $`R`$ is its braiding on the 2-dimensional representation, up to a scalar factor and a choice of conventions. At $`q = 1`$ it returns to ordinary symmetry.
- **Fermions.** Swapping two identical fermions, such as electrons, multiplies their joint state by $`-1`$. Super vector spaces are the bookkeeping for that sign, and their braiding is symmetric with a sign, like $`S`$.
- **The house example.** Vector spaces over $`\mathbb{F}_2`$ have the plain swap as their braiding. They are symmetric, and over $`\mathbb{F}_2`$ even the super sign disappears.

> **Say it back**
> A braiding is a natural swap $`c_{A,B}`$ whose over- and under-crossings may differ. The hexagon laws say a strand crosses a pair by crossing each strand in turn. Sliding one crossing through another with naturality, and expanding with a hexagon, gives the Yang–Baxter equation $`R_{12}R_{23}R_{12} = R_{23}R_{12}R_{23}`$. The 4 × 4 matrix at $`q = 2`$ satisfies it on all 64 entries, but $`R^2`$ has eigenvalues 4 and 1/4, so it is braided, not symmetric. At $`q = 1`$ it is the plain swap, and the category is symmetric.

---

## What this builds on

- [Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md): $`\otimes`$, the bracket mover $`\alpha`$, coherence, string diagrams, and the symmetric swap that this card relaxes.
- [Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md): naturality, the rule that lets a box slide through a crossing, used in Step 2.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): $`V \otimes V`$ and its basis of two-letter words, and the Kronecker product behind $`R_{12}`$ and $`R_{23}`$.
- [Knots and links](../../17-Topology/03-Surfaces%20and%20Manifolds/06-knots-and-invariants-in-outline.md): knot diagrams with over and under marked, the trefoil, and what an invariant is.

Also used: [Knot polynomials in outline](../../17-Topology/03-Surfaces%20and%20Manifolds/08-knot-polynomials-in-outline.md), for the Jones polynomial and its writhe correction, met in Where you meet it in real life.

## Where this goes next

- [Duals in a monoidal category](06-duals-and-traces-in-monoidal-categories.md): duals let a strand bend back, which closes a braid into a loop. Its loop is the unweighted one of symmetric categories; a braided category needs the weighted version that turned $`R^3`$ into 67/256 here.
- Braid groups (planned, wing 23's Geometric Group Theory shelf): $`B_n`$ as a group in its own right, its word problem and its action on the plane.

The question this card leaves open: which braided categories give knot invariants strong enough to tell every pair of different knots apart?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Joyal, André, and Ross Street. "Braided Tensor Categories." *Advances in Mathematics* 102, no. 1 (1993): 20–78. [doi:10.1006/aima.1993.1055](https://doi.org/10.1006/aima.1993.1055). The definition with the two hexagons, and the theorem that braids form the free braided monoidal category.
- Kassel, Christian. *Quantum Groups*. Springer, Graduate Texts in Mathematics 155, 1995. [doi:10.1007/978-1-4612-0783-2](https://doi.org/10.1007/978-1-4612-0783-2). The Yang–Baxter equation, the R-matrix of $`U_q(\mathfrak{sl}_2)`$, braid groups (chapter X) and braided tensor categories, at textbook pace.
- Etingof, Pavel, Shlomo Gelaki, Dmitri Nikshych, and Victor Ostrik. *Tensor Categories*. American Mathematical Society, Mathematical Surveys and Monographs 205, 2015. [doi:10.1090/surv/205](https://doi.org/10.1090/surv/205). The modern reference for braided and symmetric categories, super vector spaces included.
- Jimbo, Michio. "A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation." *Letters in Mathematical Physics* 11 (1986): 247–252. [doi:10.1007/BF00400222](https://doi.org/10.1007/BF00400222). The R-matrix of this card and its two eigenvalues, the relation $`(R - q)(R + 1/q) = 0`$.
- Turaev, Vladimir G. "The Yang–Baxter equation and invariants of links." *Inventiones Mathematicae* 92 (1988): 527–553. [doi:10.1007/BF01393746](https://doi.org/10.1007/BF01393746). How a solution of the braid relation, closed with a weighted trace, gives a link invariant such as the Jones polynomial, through Markov's theorem.
