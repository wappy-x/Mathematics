# The Weyl group and the Bruhat decomposition: GL_n over a field is the disjoint union of the double cosets B w B, one for each permutation matrix w

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → The Weyl group and the Bruhat decomposition

---

## General Overview

Take the 48 invertible 2 × 2 matrices over $`\mathbb{F}_3`$, the field with three elements 0, 1, 2, where arithmetic wraps at 3. Inside them sit the 12 invertible upper triangular matrices: two choices for each diagonal entry, three for the corner. They form the Borel subgroup $`B`$ ([Borel subgroups](07-borel-subgroups-and-the-flag-variety.md)).

Now multiply $`B`$ on both sides by the swap matrix `s = [[0, 1], [1, 0]]`. The products $`b_1 s b_2`$ fill 36 more matrices, exactly those with a nonzero lower-left entry. And 12 + 36 = 48: the whole group, with no overlap. The swap $`s`$ and the do-nothing matrix label the only two pieces.

The same happens for every $`n`$ and every field. The invertible $`n \times n`$ matrices split into pieces $`BwB`$, one per permutation matrix $`w`$. Over $`\mathbb{F}_2`$ with $`n = 3`$ the six permutations give pieces of 8, 16, 16, 32, 32 and 64 matrices, 168 in all. The pieces are the **Bruhat cells**, and their labels form the **Weyl group**, the group of permutations hiding inside the matrix group.

Why care? The split turns questions about a big matrix group into questions about permutations. It counts the group's members, it lists the subgroups that contain $`B`$, one for each set of adjacent swaps, and it is the frame on which the finite simple groups of Lie type are built ([Finite simple groups in outline](../../21-Algebraic%20and%20analytic%20number%20theory/10-Finite%20and%20Abelian%20Groups%20in%20Depth/06-finite-simple-groups-in-outline.md)).

**Row reduction with upper triangular moves on both sides brings every invertible matrix to exactly one permutation matrix, so $`\mathrm{GL}_n(k)`$ is the disjoint union of the double cosets $`BwB`$ over the $`n!`$ permutations, the permutations are the Weyl group $`N(T)/T`$, and over $`\mathbb{F}_q`$ the piece of $`w`$ holds $`\lvert B\rvert q^{\ell(w)}`$ matrices.**

**What kind of fact this is:** three theorems, proved on this card in Why it works: the Weyl group of $`\mathrm{GL}_n`$ is the symmetric group $`S_n`$; the Bruhat decomposition; and the count by length. The BN-pair (Tits system) is a definition, and Tits's theorem that every BN-pair has a Bruhat decomposition is stated with its key step and a source.

### The picture: the six Bruhat cells of GL_3 over F_2

Each bar counts the flags in one cell: the cell's matrices divided by $`\lvert B\rvert = 8`$. A flag in $`\mathbb{F}_2^3`$ is a line through the origin lying inside a plane through the origin (defined in The formula).

```
w = 123  length 0  #          1 flag
w = 132  length 1  ##         2 flags
w = 213  length 1  ##         2 flags
w = 231  length 2  ####       4 flags
w = 312  length 2  ####       4 flags
w = 321  length 3  ########   8 flags
                   total     21 flags = 168 / 8
```

The name $`w = 231`$ lists, column by column, the row that holds the 1: column 1 has its 1 in row 2, column 2 in row 3, column 3 in row 1. Each bar is $`2^{\text{length}}`$, so the cell sizes are read off the permutations alone.

---

## The formula

Notation first. $`k`$ is a field, and $`\mathbb{F}_q`$ the finite field with $`q`$ elements. $`\mathrm{GL}_n(k)`$ is the group of invertible $`n \times n`$ matrices over $`k`$. $`B`$ is its invertible upper triangular matrices. $`T`$ is the diagonal torus: the invertible diagonal matrices ([Tori](06-tori-characters-and-cocharacters.md)).

The **normaliser** $`N(T)`$ is the set of $`g`$ with $`gTg^{-1} = T`$: the matrices that conjugate diagonal matrices to diagonal matrices. The **Weyl group** is the quotient

```math
W = N(T)/T \;\cong\; S_n
```

**Read it aloud:** the matrices that preserve the diagonal torus, taken up to diagonal factors, are the permutations of $`n`$ things.

A **double coset** $`BwB`$ is the set of all products $`b_1 w b_2`$ with $`b_1, b_2`$ in $`B`$. The Bruhat decomposition:

```math
\mathrm{GL}_n(k) \;=\; \bigsqcup_{w \in S_n} B\,w\,B
```

**Read it aloud:** every invertible matrix is $`b_1 w b_2`$ for exactly one permutation matrix $`w`$; the $`n!`$ pieces cover the group and never overlap.

The **length** $`\ell(w)`$ of a permutation counts its inversions: the pairs of columns $`i < j`$ whose 1s sit in rows $`w(i) > w(j)`$. Over $`\mathbb{F}_q`$ each cell's size and the total follow:

```math
\lvert BwB\rvert = \lvert B\rvert\, q^{\ell(w)}, \qquad \frac{\lvert \mathrm{GL}_n(\mathbb{F}_q)\rvert}{\lvert B\rvert} = \sum_{w \in S_n} q^{\ell(w)} = (1)(1 + q)(1 + q + q^2)\cdots(1 + q + \dots + q^{n-1})
```

**Read it aloud:** a cell is $`q`$ to the length copies of $`B`$, so the number of copies of $`B`$ in the whole group is a sum of powers of $`q`$, one per permutation, and that sum factors as a product of short geometric sums.

On the house example, $`\ell(s) = 1`$, so $`\lvert BsB\rvert = 12 \times 3 = 36`$ and $`48/12 = 1 + 3 = 4`$.

**Flags.** The cosets $`gB`$ match the full flags of $`k^n`$, chains of subspaces of dimensions $`1, \dots, n - 1`$, since $`B`$ fixes the standard flag ([Borel subgroups](07-borel-subgroups-and-the-flag-variety.md)). So $`\lvert G/B\rvert`$ counts flags: 4 lines in $`\mathbb{F}_3^2`$, and 21 line-inside-plane pairs in $`\mathbb{F}_2^3`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`\mathbb{F}_q`$, $`q`$ | the field; the finite field and its size | $`\mathbb{F}_3`$ and $`\mathbb{F}_2`$; $`q = 3, 2`$ | each cell grows as $`q^{\ell(w)}`$ |
| $`n`$ | matrix size | 2 and 3 | $`n!`$ cells |
| $`\mathrm{GL}_n`$, $`G`$; $`G/B`$ | invertible matrices; the cosets $`gB`$, which are the flags | 48, 168; 4, 21 | — |
| $`B`$, $`b_1`$, $`b_2`$ | invertible upper triangular matrices, and two members | 12; 8 | — |
| $`T`$, $`t`$ | invertible diagonal matrices, and one member | 4; 1 | — |
| $`N(T)`$ | matrices conjugating $`T`$ to itself | 8 over $`\mathbb{F}_3`$ | — |
| $`W`$, $`w`$, $`s`$ | the Weyl group, a member, the swap | $`\{1, s\}`$; $`s`$ = `[[0, 1], [1, 0]]` | — |
| $`\ell(w)`$ | length: inversions of $`w`$ | $`\ell(s) = 1`$, $`\ell(321) = 3`$ | bigger cell |
| $`BwB`$ | double coset: all $`b_1 w b_2`$ | 36 for $`s`$ | — |
| $`r_{ij}(g)`$ | rank of the lower-left block of $`g`$: rows $`i`$ to $`n`$, columns 1 to $`j`$ | the same for every matrix in one cell | — |
| $`\chi`$, $`a`$ | a character of $`T`$, and its exponent list | $`t_1^2 t_2`$, $`a = (2, 1, 0)`$ | — |
| $`S`$ | the adjacent swaps that generate $`W`$ | $`s_1 = 213`$, $`s_2 = 132`$ | — |

### When it holds

- **A field.** Row reduction divides by a pivot. Over the integers it cannot: `[[5, 2], [2, 1]]` has determinant 1 and lower-left entry 2. Every member of $`BsB`$ over the integers has lower-left entry a product of two diagonal units, $`\pm 1`$, so this matrix lies in neither piece. The code checks this for every $`b_1, b_2`$ with corner entries from −3 to 3.
- **The Weyl group needs a torus with enough points.** Over $`\mathbb{F}_2`$ the only invertible diagonal matrix is the identity, so $`N(T)/T`$ computed inside $`\mathrm{GL}_3(\mathbb{F}_2)`$ is all 168 matrices, not 6. With at least 3 elements in the field, or for the algebraic group over $`k`$, it is $`S_n`$. The Bruhat decomposition itself holds over every field, $`\mathbb{F}_2`$ included.
- **$`T`$ inside $`B`$.** A permutation matrix $`w`$ represents a coset $`wT`$ of $`N(T)`$. Since $`T`$ lies in $`B`$, $`BwtB = BwB`$, so the cell depends on the permutation only.
- **Both sides.** The one-sided cosets $`wB`$ are only $`n!`$ copies of $`B`$, far too few to fill the group. It takes $`B`$ on the left as well to reach the rest.

---

## Why it works

### Step 0: row reduction already proves it

[Gaussian elimination](../../03-Algebra/05-Solving%20Systems/02-gaussian-elimination.md) clears a matrix by legal moves. Here the legal moves are restricted to those of $`B`$:

- Multiplying by $`b`$ on the left adds a multiple of a **lower** row to a **higher** row, or scales a row.
- Multiplying by $`b`$ on the right adds a multiple of a **left** column to a **right** column, or scales a column.

No row may move up past another and no column may move left. So the moves can clear entries but never rearrange them. What remains at the end is a permutation pattern, and the moves cannot change which one.

### Step 1: the Weyl group of GL_n is S_n

Take $`g`$ in $`N(T)`$ and a coordinate vector $`e_j`$. Every $`t`$ in $`T`$ satisfies $`t\,(g e_j) = g\,(g^{-1} t g)\, e_j`$. Since $`g^{-1} t g`$ is diagonal, the right side is a multiple of $`g e_j`$. So $`g e_j`$ is an eigenvector of every diagonal matrix at once.

With at least 3 field elements, for each pair $`i \ne j`$ some $`t`$ has $`t_i \ne t_j`$. Then the only common eigenvectors are multiples of the axes. So $`g e_j = c_j e_{w(j)}`$: $`g`$ has one nonzero entry in each row and column. Such a **monomial matrix** is a permutation matrix times a diagonal one. Dividing by $`T`$ leaves the permutation, so $`N(T)/T \cong S_n`$.

Over $`\mathbb{F}_3`$ with $`n = 2`$: 4 diagonal matrices, 8 monomial ones, $`W = \{1, s\}`$. Over $`\mathbb{F}_3`$ with $`n = 3`$ the code finds 48 matrices in $`N(T)`$, all monomial, and $`48/8 = 6`$.

**How $`W`$ acts on characters.** A **character** of $`T`$ is a homomorphism $`T \to k^{\times}`$; for $`\mathrm{GL}_n`$ it is $`t \mapsto t_1^{a_1} \cdots t_n^{a_n}`$, so characters are lists of integers $`a`$ ([Tori](06-tori-characters-and-cocharacters.md)). The Weyl group acts by $`(w \cdot \chi)(t) = \chi(w^{-1} t w)`$. Conjugating by $`w`$ shuffles the diagonal entries, so $`w`$ shuffles the exponents. The code checks this for $`\chi = t_1^2 t_2`$ over $`\mathbb{F}_7`$ on every diagonal matrix: the six images are $`(2, 1, 0), (2, 0, 1), (1, 2, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2)`$.

The **roots** are the characters $`t_i / t_j`$, exponent list $`e_i - e_j`$. They record how $`t`$ scales the $`(i, j)`$ entry under conjugation. The **positive roots** are those with $`i < j`$, the entries above the diagonal that $`B`$ may fill. The length $`\ell(w)`$ is the number of positive roots that $`w`$ turns negative. That is the inversion count, and also the least number of adjacent swaps that sort $`w`$. The code computes all three and they agree.

### Step 2: every matrix lands in some cell

Work column by column, from the left.

1. In column $`j`$, find the **lowest** nonzero entry, in row $`r_j`$.
2. Clear every entry above it: subtract multiples of row $`r_j`$ from higher rows. These are left moves by $`B`$.
3. Clear every entry to its right: subtract multiples of column $`j`$ from later columns. These are right moves by $`B`$.

Row $`r_j`$ now has one nonzero entry, so it never serves as a pivot again. Rows below $`r_j`$ were already zero in column $`j`$, so nothing is missed. After $`n`$ columns one nonzero entry is left in each row and column. Scaling them to 1 is a diagonal move, inside $`B`$. The result is the permutation matrix $`w`$ with $`w(j) = r_j`$, so $`g`$ lies in $`BwB`$.

On `[[2, 1], [1, 1]]` over $`\mathbb{F}_3`$: column 1's lowest nonzero entry is in row 2. Row 1 minus 2 × row 2 gives `[0, 2]`. Column 2 minus column 1 clears row 2 to `[1, 0]`. The result is `[[0, 2], [1, 0]]`, the swap times a diagonal matrix, so the matrix lies in $`BsB`$.

### Step 3: no matrix lands in two cells

For a matrix $`g`$, let $`r_{ij}(g)`$ be the rank of its lower-left block: rows $`i`$ to $`n`$, columns 1 to $`j`$. Left moves by $`B`$ mix those rows only with rows below them, which lie in the block too. Right moves mix those columns only with columns to their left, also in the block. So every $`r_{ij}`$ is the same across a whole double coset.

For a permutation matrix the block's rank counts the 1s inside it. Those counts pin down where every 1 sits. So two different permutations have different rank lists, and their cells share no matrix.

<details>
<summary>Detailed proof: the rank lists are constant on BwB and tell permutations apart</summary>

Write $`g' = b_1 g b_2`$. Rows $`i`$ to $`n`$ of $`b_1 g`$ are the lower-right block of $`b_1`$, an invertible upper triangular matrix, times rows $`i`$ to $`n`$ of $`g`$, because $`b_1`$ has zeros below its diagonal. Columns 1 to $`j`$ of $`g b_2`$ are columns 1 to $`j`$ of $`g`$ times the upper-left block of $`b_2`$, again invertible. Multiplying by invertible matrices keeps rank, so $`r_{ij}(g') = r_{ij}(g)`$.

For a permutation matrix $`w`$,

$`\displaystyle r_{ij}(w) = \#\{\, c \le j : w(c) \ge i \,\}`$

and $`w(j) \ge i`$ holds exactly when $`r_{ij}(w) - r_{i,j-1}(w) = 1`$. So the numbers $`r_{ij}`$ recover $`w(j)`$ for every $`j`$. If $`BwB`$ and $`Bw'B`$ met, the shared matrix would give $`w`$ and $`w'`$ the same rank lists, and so $`w = w'`$.

</details>

### Step 4: count each cell

The cell $`BwB`$ is a union of left cosets $`bwB`$. By orbit counting it holds $`\lvert B\rvert / \lvert B \cap wBw^{-1}\rvert`$ of them ([Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md) gives the rule: orbit size is group size over stabiliser size).

A matrix $`x`$ of $`B`$ lies in $`wBw^{-1}`$ when $`w^{-1} x w`$ is still upper triangular. Conjugating moves entry $`(a, b)`$ to $`(w^{-1}(a), w^{-1}(b))`$. So the entries above the diagonal that $`x`$ may keep are those whose root $`w^{-1}`$ keeps positive. There are $`\tfrac{n(n-1)}{2} - \ell(w)`$ of them. Hence

```math
\lvert B \cap wBw^{-1}\rvert = (q-1)^n q^{n(n-1)/2 - \ell(w)}, \qquad \lvert BwB\rvert = \lvert B\rvert \cdot \frac{\lvert B\rvert}{\lvert B \cap wBw^{-1}\rvert} = \lvert B\rvert\, q^{\ell(w)}
```

**Read it aloud:** each inversion of $`w`$ frees one entry of $`B`$, worth $`q`$ choices, so a cell is $`q^{\ell(w)}`$ copies of $`B`$.

For the swap in $`\mathrm{GL}_2(\mathbb{F}_3)`$: $`B \cap sBs = T`$, 4 matrices, so $`\lvert BsB\rvert = 12 \times 12 / 4 = 36`$. A direct count agrees. The lower-left entry $`c`$ is nonzero (2 ways), $`a`$ and $`d`$ are free (9 ways), and $`b`$ must avoid the one value $`ad/c`$ that kills the determinant (2 ways): $`2 \times 9 \times 2 = 36`$.

Over $`\mathbb{C}`$ the same count becomes geometry. The cell $`BwB/B`$ is a copy of affine space of dimension $`\ell(w)`$. These **Schubert cells** cut the flag variety into pieces of complex dimensions 0, 1, 1, 2, 2, 3 for $`n = 3`$.

### Step 5: the sum factors

Add the cell sizes and divide by $`\lvert B\rvert`$: $`\lvert G/B\rvert = \sum_w q^{\ell(w)}`$. Build each permutation of $`1, \dots, n`$ from one of $`1, \dots, n-1`$ by inserting $`n`$. Inserting $`n`$ at the end adds no inversion; each place further left adds one more, up to $`n - 1`$. So passing from $`n - 1`$ to $`n`$ multiplies the sum by $`1 + q + \dots + q^{n-1}`$.

Counting flags directly, a line then a plane through it and so on, gives the same factors in reverse order. Another road divides the group sizes: $`\lvert \mathrm{GL}_n(\mathbb{F}_q)\rvert = (q^n - 1)(q^n - q)\cdots(q^n - q^{n-1})`$ and $`\lvert B\rvert = (q-1)^n q^{n(n-1)/2}`$. All three give 21 for $`n = 3, q = 2`$, and 2080 for $`n = 4, q = 3`$.

### Step 6: the abstraction, BN-pairs

Tits isolated four properties that make Steps 2 and 3 work. A **BN-pair**, or **Tits system**, is a group $`G`$ with subgroups $`B`$ and $`N`$ and a set $`S`$ such that:

1. $`B`$ and $`N`$ generate $`G`$, and $`T = B \cap N`$ is normal in $`N`$.
2. $`W = N/T`$ is generated by $`S`$, a set of elements of order 2.
3. For $`s`$ in $`S`$ and $`w`$ in $`W`$: $`sBw \subseteq BwB \cup BswB`$.
4. For $`s`$ in $`S`$: $`sBs \ne B`$.

For $`\mathrm{GL}_n`$, $`N`$ is the monomial matrices and $`S`$ the adjacent swaps. The code checks axiom 3 in $`\mathrm{GL}_3(\mathbb{F}_2)`$ for both swaps, all six $`w`$ and all eight $`b`$, and finds axiom 4 holds for both swaps.

**Tits's theorem:** every BN-pair satisfies $`G = \bigsqcup_{w \in W} BwB`$. The key step is axiom 3: it shows that a product of cells is a union of cells, so the union of all cells is closed under multiplication. That union contains $`B`$ and $`N`$, which generate $`G`$ by axiom 1, so it is all of $`G`$. The same axiom, with an induction on length, shows that different $`w`$ give different cells. Axiom 4 is not needed for the decomposition itself: it makes $`BsB \cdot BsB = B \cup BsB`$, which the finer theory (parabolic subgroups, simplicity) uses. Every connected reductive group over an algebraically closed field has a BN-pair, with a Borel subgroup as $`B`$ and the normaliser of a maximal torus as $`N`$. So the Bruhat decomposition reaches well past $`\mathrm{GL}_n`$ (Humphreys, section 29, in Sources).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`\lvert \mathrm{GL}_2(\mathbb{F}_3)\rvert`$ | $`(9 - 1)(9 - 3)`$ | 48 |
| $`\lvert B\rvert`$ | 2 diagonal choices × 2 × 3 for the corner | 12 |
| $`\lvert T\rvert`$, $`\lvert N(T)\rvert`$, $`W`$ | 2 × 2; twice that for the swapped pattern | 4, 8, $`8/4 = 2`$ |
| $`\ell(s)`$ | one pair of columns out of order | 1 |
| $`\lvert BsB\rvert`$ | $`12 \times 3^{1}`$ | 36 |
| the whole group | $`12 + 36`$ | **48** |
| flags in $`\mathbb{F}_3^2`$ | $`48 / 12 = 1 + 3`$ | **4** |
| $`\mathrm{GL}_3(\mathbb{F}_2)`$ cells | $`8 \times 2^{\ell}`$ for $`\ell = 0, 1, 1, 2, 2, 3`$ | 8, 16, 16, 32, 32, 64 |
| the whole group | sum of the cells; $`7 \times 6 \times 4`$ | **168** |
| flags in $`\mathbb{F}_2^3`$ | $`1 + 2 + 2 + 4 + 4 + 8`$; $`(1)(1 + 2)(1 + 2 + 4)`$ | **21** |

The four lines of $`\mathbb{F}_3^2`$ are the points of the projective line, split 1 + 3 by the cells. The 21 flags of $`\mathbb{F}_2^3`$ split 1 + 2 + 2 + 4 + 4 + 8.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Weyl group taken inside $`\mathrm{GL}_3(\mathbb{F}_2)`$ | $`168/1 = 168`$, not 6 | $`T(\mathbb{F}_2)`$ is trivial, so every matrix normalises it |
| Every cell taken as $`\lvert B\rvert^2`$ | $`6 \times 64 = 384`$, not 168 | most products $`b_1 w b_2`$ repeat; here only the longest cell reaches $`\lvert B\rvert^2 = 64`$ |
| The swap 321 given length 1, as one transposition | 15 flags, not 21 | length counts inversions, 3 here, not swaps of any kind |
| Bruhat over the integers | `[[5, 2], [2, 1]]`: determinant 1, lower-left 2 | no field: 2 is not a unit, so the matrix is in no cell |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code builds $`\mathrm{GL}_2(\mathbb{F}_3)`$, $`\mathrm{GL}_3(\mathbb{F}_2)`$ and $`\mathrm{GL}_3(\mathbb{F}_3)`$ by listing every matrix and keeping the invertible ones. It takes three independent roads to the cells. Road one runs the row reduction of Step 2 on every matrix and tallies the permutation it ends on. Road two never row-reduces: it forms every product $`b_1 w b_2`$ and counts the distinct results. Road three counts flags as $`\lvert G\rvert/\lvert B\rvert`$, against the sum of $`q^{\ell(w)}`$ and against the product of geometric sums. Length is found three ways: inversions, the positive roots $`e_i - e_j`$ whose image under $`w`$ is negative, and bubble-sort swaps. The Weyl group is found by brute force over all of $`\mathrm{GL}_3(\mathbb{F}_3)`$, and its action on characters by testing every diagonal matrix over $`\mathbb{F}_7`$.

### Python

```python
# The Weyl group and the Bruhat decomposition -- the check behind the card.
# Nothing is imported.  Matrices over F_p (p prime) are tuples of rows.  Road one
# puts every invertible matrix in its cell by row reduction with B on both sides;
# road two builds each double coset B w B as the set of products b1 w b2; road
# three counts flags from |G|/|B| and from the q-count sum over permutations.
def mul(X, Y, p):
    n = len(X)
    return tuple(tuple(sum(X[i][k] * Y[k][j] for k in range(n)) % p for j in range(n)) for i in range(n))

def inv(X, p):                              # Gauss-Jordan mod p; None if singular
    n = len(X); M = [list(X[i]) + [int(i == j) for j in range(n)] for i in range(n)]
    for c in range(n):
        r = next((r for r in range(c, n) if M[r][c]), None)
        if r is None: return None
        M[c], M[r] = M[r], M[c]; f = pow(M[c][c], p - 2, p)
        M[c] = [x * f % p for x in M[c]]
        for i in range(n):
            if i != c and M[i][c]: M[i] = [(a - M[i][c] * b) % p for a, b in zip(M[i], M[c])]
    return tuple(tuple(row[n:]) for row in M)

def mats(n, p):                             # every n x n matrix over F_p
    out = [()]
    for _ in range(n * n): out = [m + (x,) for m in out for x in range(p)]
    return [tuple(m[i * n:(i + 1) * n] for i in range(n)) for m in out]

def perms(n):                               # permutations of 0..n-1 in lexicographic order
    if n == 0: return [()]
    return [(a,) + tuple(b if b < a else b + 1 for b in r) for a in range(n) for r in perms(n - 1)]

def pmat(w):                                # permutation matrix: column j has its 1 in row w[j]
    return tuple(tuple(int(w[j] == i) for j in range(len(w))) for i in range(len(w)))

def yn(c): return "yes" if c else "no"
def name(w): return "".join(str(x + 1) for x in w)  # 1-based: the row of the 1 in each column

def inversions(w): return sum(w[j] > w[k] for j in range(len(w)) for k in range(j + 1, len(w)))

def roots_flipped(w):                       # positive roots e_j - e_k (j < k) that w makes negative
    n = len(w)                              # w sends e_j - e_k to the vector e_w(j) - e_w(k)
    img = [[int(i == w[j]) - int(i == w[k]) for i in range(n)] for j in range(n) for k in range(j + 1, n)]
    return sum(next(x for x in v if x) < 0 for v in img)   # negative: first nonzero coordinate is -1

def bubble(w):                              # adjacent swaps needed to sort w: a second road to length
    w, s = list(w), 0
    for _ in w:
        for i in range(len(w) - 1):
            if w[i] > w[i + 1]: w[i], w[i + 1] = w[i + 1], w[i]; s += 1
    return s

def cell(g, p):                             # road one: row ops from B on the left, column ops on the right
    M, n, w = [list(r) for r in g], len(g), []
    for j in range(n):
        r = max(i for i in range(n) if M[i][j])          # lowest nonzero entry in column j
        for i in range(r):                               # clear above it: add a lower row to a higher one
            f = M[i][j] * pow(M[r][j], p - 2, p) % p
            M[i] = [(a - f * b) % p for a, b in zip(M[i], M[r])]
        for c in range(j + 1, n):                        # clear right of it: add a left column to a right one
            f = M[r][c] * pow(M[r][j], p - 2, p) % p
            for i in range(n): M[i][c] = (M[i][c] - f * M[i][j]) % p
        w.append(r)
    assert sum(x != 0 for row in M for x in row) == n    # what is left is monomial
    return tuple(w), tuple(tuple(r) for r in M)

def study(n, p):
    G = [g for g in mats(n, p) if inv(g, p)]
    B = [g for g in G if all(g[i][j] == 0 for i in range(n) for j in range(i))]
    T = [g for g in B if all(g[i][j] == 0 for i in range(n) for j in range(n) if i != j)]
    NT = [g for g in G if all(all(h[i][j] == 0 for i in range(n) for j in range(n) if i != j)
                              for h in (mul(mul(g, t, p), inv(g, p), p) for t in T))]
    by_rows = {}
    for g in G: by_rows[cell(g, p)[0]] = by_rows.get(cell(g, p)[0], 0) + 1
    by_sets = {w: len({mul(mul(b1, pmat(w), p), b2, p) for b1 in B for b2 in B}) for w in perms(n)}
    return G, B, T, NT, by_rows, by_sets

for n, p in [(2, 3), (3, 2)]:
    G, B, T, NT, by_rows, by_sets = study(n, p)
    print(f"GL_{n}(F_{p}): |G| = {len(G)}, |B| = {len(B)}, |T| = {len(T)}, |N(T)| = {len(NT)}")
    print("  w    length  |BwB| by rows  |BwB| by sets  flags |BwB|/|B|  q^length")
    for w in perms(n):
        l = inversions(w)
        print(f"  {name(w):4} {l:6}  {by_rows[w]:13}  {by_sets[w]:13}  {by_rows[w] // len(B):15}  {p ** l:8}")
        assert by_rows[w] == by_sets[w] == len(B) * p ** l and l == roots_flipped(w) == bubble(w)
    assert sum(by_sets.values()) == len(G)              # the cells cover G, no overlap
    print(f"  cells add up: {' + '.join(str(by_sets[w]) for w in perms(n))} = {len(G)}; flags |G|/|B| = {len(G) // len(B)}")
    if (n, p) == (2, 3):
        print(f"  lower-left entry nonzero: {sum(g[1][0] != 0 for g in G)} matrices; "
              f"row reduction of [[2, 1], [1, 1]] -> {[list(r) for r in cell(((2, 1), (1, 1)), 3)[1]]}")
    if (n, p) == (3, 2): T32, B32, NT32, cells32 = T, B, NT, {g: cell(g, 2)[0] for g in G}

G, B, T, NT, _, _ = study(3, 3)
print(f"Weyl group: GL_3(F_3) |N(T)|/|T| = {len(NT)}/{len(T)} = {len(NT) // len(T)}; every member of N(T) monomial: "
      f"{yn(all(sum(x != 0 for r in g for x in r) == 3 for g in NT))}")
assert len(NT) // len(T) == 6 and all(sum(x != 0 for r in g for x in r) == 3 for g in NT)
T7 = [(a, b, c) for a in range(1, 7) for b in range(1, 7) for c in range(1, 7)]
a = (2, 1, 0)
orbit = []
for w in perms(3):                          # (w.chi)(t) = chi(w^-1 t w): find the exponents that match
    wa = tuple(a[w.index(i)] for i in range(3))
    assert all(pow(t[w[0]], a[0], 7) * pow(t[w[1]], a[1], 7) * pow(t[w[2]], a[2], 7) % 7 ==
               pow(t[0], wa[0], 7) * pow(t[1], wa[1], 7) * pow(t[2], wa[2], 7) % 7 for t in T7)
    orbit.append(wa)
print(f"W on characters of T, chi = t1^2 t2 over F_7: orbit {orbit}")
print("q-count: n  q  sum q^length  product of (1 + ... + q^(i-1))  |GL_n|/|B|")
for n in [2, 3, 4]:
    for q in [2, 3, 7]:
        s = sum(q ** inversions(w) for w in perms(n))
        prod = 1
        for i in range(1, n + 1): prod *= sum(q ** k for k in range(i))
        gl = 1
        for i in range(n): gl *= q ** n - q ** i
        ratio = gl // ((q - 1) ** n * q ** (n * (n - 1) // 2))
        print(f"         {n}  {q}  {s:12}  {prod:31}  {ratio:10}")
        assert s == prod == ratio
print(f"cells of GL_3 by length 0, 1, 2, 3: {[sum(inversions(w) == l for w in perms(3)) for l in range(4)]}")
S = [(1, 0, 2), (0, 2, 1)]                  # the simple swaps s1, s2
inB = lambda g: all(g[i][j] == 0 for i in range(3) for j in range(i))
ok = all(cells32[mul(mul(pmat(s), b, 2), pmat(w), 2)] in (w, tuple(s[x] for x in w))
         for s in S for w in perms(3) for b in B32)
print(f"BN axiom sBw inside BwB or BswB, GL_3(F_2), 2 x 6 pairs x 8 b: {yn(ok)}; "
      f"s1 B s1 = B: {yn(all(inB(mul(mul(pmat(S[0]), b, 2), pmat(S[0]), 2)) for b in B32))}, "
      f"s2 B s2 = B: {yn(all(inB(mul(mul(pmat(S[1]), b, 2), pmat(S[1]), 2)) for b in B32))}")
assert ok and not any(all(inB(mul(mul(pmat(s), b, 2), pmat(s), 2)) for b in B32) for s in S)
print(f"mistake 1, Weyl group read in GL_3(F_2): |N(T)|/|T| = {len(NT32)}/{len(T32)} = {len(NT32) // len(T32)}, not 6")
print(f"mistake 2, every cell taken as |B|^2 = {len(B32) ** 2}: {len(perms(3))} x {len(B32) ** 2} = "
      f"{len(perms(3)) * len(B32) ** 2}, not {len(cells32)}")
wrong = sum(2 ** (1 if w == (2, 1, 0) else inversions(w)) for w in perms(3))
print(f"mistake 3, the swap (1 3) given length 1: flags {wrong}, not 21")
mz = lambda X, Y: tuple(tuple(sum(X[i][k] * Y[k][j] for k in range(2)) for j in range(2)) for i in range(2))
BZ = [((a, x), (0, d)) for a in (1, -1) for d in (1, -1) for x in range(-3, 4)]   # B over Z, corner -3..3
low = sorted({mz(mz(b1, pmat((1, 0))), b2)[1][0] for b1 in BZ for b2 in BZ} | {b[1][0] for b in BZ})
g = ((5, 2), (2, 1))
print(f"mistake 4, over the integers [[5, 2], [2, 1]]: det {g[0][0] * g[1][1] - g[0][1] * g[1][0]}, lower-left {g[1][0]}; "
      f"B and BsB over Z, corners -3..3: lower-left entries {low}")
assert g[1][0] not in low and low == [-1, 0, 1]   # 2 is no product of two units +-1
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
GL_2(F_3): |G| = 48, |B| = 12, |T| = 4, |N(T)| = 8
  w    length  |BwB| by rows  |BwB| by sets  flags |BwB|/|B|  q^length
  12        0             12             12                1         1
  21        1             36             36                3         3
  cells add up: 12 + 36 = 48; flags |G|/|B| = 4
  lower-left entry nonzero: 36 matrices; row reduction of [[2, 1], [1, 1]] -> [[0, 2], [1, 0]]
GL_3(F_2): |G| = 168, |B| = 8, |T| = 1, |N(T)| = 168
  w    length  |BwB| by rows  |BwB| by sets  flags |BwB|/|B|  q^length
  123       0              8              8                1         1
  132       1             16             16                2         2
  213       1             16             16                2         2
  231       2             32             32                4         4
  312       2             32             32                4         4
  321       3             64             64                8         8
  cells add up: 8 + 16 + 16 + 32 + 32 + 64 = 168; flags |G|/|B| = 21
Weyl group: GL_3(F_3) |N(T)|/|T| = 48/8 = 6; every member of N(T) monomial: yes
W on characters of T, chi = t1^2 t2 over F_7: orbit [(2, 1, 0), (2, 0, 1), (1, 2, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2)]
q-count: n  q  sum q^length  product of (1 + ... + q^(i-1))  |GL_n|/|B|
         2  2             3                                3           3
         2  3             4                                4           4
         2  7             8                                8           8
         3  2            21                               21          21
         3  3            52                               52          52
         3  7           456                              456         456
         4  2           315                              315         315
         4  3          2080                             2080        2080
         4  7        182400                           182400      182400
cells of GL_3 by length 0, 1, 2, 3: [1, 2, 2, 1]
BN axiom sBw inside BwB or BswB, GL_3(F_2), 2 x 6 pairs x 8 b: yes; s1 B s1 = B: no, s2 B s2 = B: no
mistake 1, Weyl group read in GL_3(F_2): |N(T)|/|T| = 168/1 = 168, not 6
mistake 2, every cell taken as |B|^2 = 64: 6 x 64 = 384, not 168
mistake 3, the swap (1 3) given length 1: flags 15, not 21
mistake 4, over the integers [[5, 2], [2, 1]]: det 1, lower-left 2; B and BsB over Z, corners -3..3: lower-left entries [-1, 0, 1]
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// The Weyl group and the Bruhat decomposition -- the same check as the Python,
// in Rust.  No crates.  Matrices over F_p (p prime) are vectors of rows.  Road
// one puts every invertible matrix in its cell by row reduction with B on both
// sides; road two builds each double coset B w B as the set of products b1 w b2;
// road three counts flags from |G|/|B| and from the q-count sum over permutations.
use std::collections::{HashMap, HashSet};
type M = Vec<Vec<i64>>;

fn mul(x: &M, y: &M, p: i64) -> M {
    let n = x.len();
    (0..n).map(|i| (0..n).map(|j| (0..n).map(|k| x[i][k] * y[k][j]).sum::<i64>() % p).collect()).collect()
}
fn pw(b: i64, e: i64, p: i64) -> i64 { let mut r = 1; for _ in 0..e { r = r * b % p } r }
fn inv(x: &M, p: i64) -> Option<M> {                // Gauss-Jordan mod p; None if singular
    let n = x.len();
    let mut m: M = (0..n).map(|i| { let mut r = x[i].clone(); r.extend((0..n).map(|j| (i == j) as i64)); r }).collect();
    for c in 0..n {
        let r = (c..n).find(|&r| m[r][c] != 0)?;
        m.swap(c, r);
        let f = pw(m[c][c], p - 2, p);
        m[c] = m[c].iter().map(|v| v * f % p).collect();
        for i in 0..n {
            if i != c && m[i][c] != 0 {
                let g = m[i][c];
                m[i] = (0..2 * n).map(|k| (m[i][k] - g * m[c][k]).rem_euclid(p)).collect();
            }
        }
    }
    Some(m.iter().map(|r| r[n..].to_vec()).collect())
}
fn mats(n: usize, p: i64) -> Vec<M> {               // every n x n matrix over F_p
    let mut out: Vec<Vec<i64>> = vec![vec![]];
    for _ in 0..n * n {
        out = out.iter().flat_map(|m| (0..p).map(move |x| { let mut v = m.clone(); v.push(x); v })).collect();
    }
    out.iter().map(|m| m.chunks(n).map(|c| c.to_vec()).collect()).collect()
}
fn perms(n: usize) -> Vec<Vec<usize>> {             // permutations of 0..n-1 in lexicographic order
    if n == 0 { return vec![vec![]] }
    let mut out = vec![];
    for a in 0..n { for r in perms(n - 1) {
        let mut v = vec![a]; v.extend(r.iter().map(|&b| if b < a { b } else { b + 1 })); out.push(v);
    } }
    out
}
fn pmat(w: &[usize]) -> M {                         // permutation matrix: column j has its 1 in row w[j]
    (0..w.len()).map(|i| (0..w.len()).map(|j| (w[j] == i) as i64).collect()).collect()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn name(w: &[usize]) -> String { w.iter().map(|x| (x + 1).to_string()).collect() }
fn inversions(w: &[usize]) -> u32 {
    let mut s = 0; for j in 0..w.len() { for k in j + 1..w.len() { if w[j] > w[k] { s += 1 } } } s
}
fn roots_flipped(w: &[usize]) -> u32 {              // positive roots e_j - e_k (j < k) that w makes negative
    let n = w.len();                                // w sends e_j - e_k to the vector e_w(j) - e_w(k)
    let img: Vec<Vec<i64>> = (0..n).flat_map(|j| (j + 1..n).map(move |k|
        (0..n).map(|i| (i == w[j]) as i64 - (i == w[k]) as i64).collect())).collect();
    img.iter().filter(|v| *v.iter().find(|&&x| x != 0).unwrap() < 0).count() as u32   // first nonzero is -1
}
fn bubble(w: &[usize]) -> u32 {                     // adjacent swaps needed to sort w
    let (mut w, mut s) = (w.to_vec(), 0);
    for _ in 0..w.len() { for i in 0..w.len() - 1 { if w[i] > w[i + 1] { w.swap(i, i + 1); s += 1 } } }
    s
}
fn cell(g: &M, p: i64) -> (Vec<usize>, M) {         // road one: row ops from B on the left, column ops on the right
    let (mut m, n, mut w) = (g.clone(), g.len(), vec![]);
    for j in 0..n {
        let r = (0..n).filter(|&i| m[i][j] != 0).max().unwrap();   // lowest nonzero entry in column j
        for i in 0..r {                                             // clear above it
            let f = m[i][j] * pw(m[r][j], p - 2, p) % p;
            m[i] = (0..n).map(|k| (m[i][k] - f * m[r][k]).rem_euclid(p)).collect();
        }
        for c in j + 1..n {                                         // clear right of it
            let f = m[r][c] * pw(m[r][j], p - 2, p) % p;
            for i in 0..n { m[i][c] = (m[i][c] - f * m[i][j]).rem_euclid(p) }
        }
        w.push(r);
    }
    assert!(m.iter().flatten().filter(|&&x| x != 0).count() == n); // what is left is monomial
    (w, m)
}
fn upper(g: &M) -> bool { (0..g.len()).all(|i| (0..i).all(|j| g[i][j] == 0)) }
fn diag(g: &M) -> bool { (0..g.len()).all(|i| (0..g.len()).all(|j| i == j || g[i][j] == 0)) }
fn study(n: usize, p: i64) -> (Vec<M>, Vec<M>, Vec<M>, Vec<M>, HashMap<Vec<usize>, usize>, HashMap<Vec<usize>, usize>) {
    let g: Vec<M> = mats(n, p).into_iter().filter(|m| inv(m, p).is_some()).collect();
    let b: Vec<M> = g.iter().filter(|m| upper(m)).cloned().collect();
    let t: Vec<M> = b.iter().filter(|m| diag(m)).cloned().collect();
    let nt: Vec<M> = g.iter().filter(|m| { let mi = inv(m, p).unwrap();
        t.iter().all(|x| diag(&mul(&mul(m, x, p), &mi, p))) }).cloned().collect();
    let mut by_rows = HashMap::new();
    for m in &g { *by_rows.entry(cell(m, p).0).or_insert(0) += 1 }
    let mut by_sets = HashMap::new();
    for w in perms(n) {
        let set: HashSet<M> = b.iter().flat_map(|b1| b.iter().map(|b2| mul(&mul(b1, &pmat(&w), p), b2, p))).collect();
        by_sets.insert(w, set.len());
    }
    (g, b, t, nt, by_rows, by_sets)
}
fn monomial(g: &M) -> bool { g.iter().flatten().filter(|&&x| x != 0).count() == g.len() }

fn main() {
    let mut keep: Option<(Vec<M>, Vec<M>, Vec<M>, HashMap<M, Vec<usize>>)> = None;
    for (n, p) in [(2usize, 3i64), (3, 2)] {
        let (g, b, t, nt, by_rows, by_sets) = study(n, p);
        println!("GL_{}(F_{}): |G| = {}, |B| = {}, |T| = {}, |N(T)| = {}", n, p, g.len(), b.len(), t.len(), nt.len());
        println!("  w    length  |BwB| by rows  |BwB| by sets  flags |BwB|/|B|  q^length");
        for w in perms(n) {
            let l = inversions(&w);
            println!("  {:4} {:6}  {:13}  {:13}  {:15}  {:8}", name(&w), l, by_rows[&w], by_sets[&w], by_rows[&w] / b.len(), p.pow(l));
            assert!(by_rows[&w] == by_sets[&w] && by_sets[&w] == b.len() * p.pow(l) as usize);
            assert!(l == roots_flipped(&w) && l == bubble(&w));
        }
        let total: usize = perms(n).iter().map(|w| by_sets[w]).sum();
        assert!(total == g.len());                                  // the cells cover G, no overlap
        let parts: Vec<String> = perms(n).iter().map(|w| by_sets[w].to_string()).collect();
        println!("  cells add up: {} = {}; flags |G|/|B| = {}", parts.join(" + "), g.len(), g.len() / b.len());
        if (n, p) == (2, 3) {
            println!("  lower-left entry nonzero: {} matrices; row reduction of [[2, 1], [1, 1]] -> {:?}",
                     g.iter().filter(|m| m[1][0] != 0).count(), cell(&vec![vec![2, 1], vec![1, 1]], 3).1);
        }
        if (n, p) == (3, 2) { let c = g.iter().map(|m| (m.clone(), cell(m, 2).0)).collect(); keep = Some((t, b, nt, c)) }
    }
    let (t32, b32, nt32, cells32) = keep.unwrap();
    let (_, _, t, nt, _, _) = study(3, 3);
    let allmono = nt.iter().all(monomial);
    println!("Weyl group: GL_3(F_3) |N(T)|/|T| = {}/{} = {}; every member of N(T) monomial: {}", nt.len(), t.len(), nt.len() / t.len(), yn(allmono));
    assert!(nt.len() / t.len() == 6 && allmono);
    let a = [2i64, 1, 0];
    let mut orbit = vec![];
    for w in perms(3) {                                             // (w.chi)(t) = chi(w^-1 t w)
        let pos = |i: usize| w.iter().position(|&x| x == i).unwrap();
        let wa = [a[pos(0)], a[pos(1)], a[pos(2)]];
        for t0 in 1..7 { for t1 in 1..7 { for t2 in 1..7 {
            let t = [t0, t1, t2];
            assert!(pw(t[w[0]], a[0], 7) * pw(t[w[1]], a[1], 7) * pw(t[w[2]], a[2], 7) % 7
                    == pw(t[0], wa[0], 7) * pw(t[1], wa[1], 7) * pw(t[2], wa[2], 7) % 7);
        } } }
        orbit.push((wa[0], wa[1], wa[2]));
    }
    println!("W on characters of T, chi = t1^2 t2 over F_7: orbit {:?}", orbit);
    println!("q-count: n  q  sum q^length  product of (1 + ... + q^(i-1))  |GL_n|/|B|");
    for n in [2u32, 3, 4] { for q in [2i64, 3, 7] {
        let s: i64 = perms(n as usize).iter().map(|w| q.pow(inversions(w))).sum();
        let prod: i64 = (1..=n).map(|i| (0..i).map(|k| q.pow(k)).sum::<i64>()).product();
        let gl: i64 = (0..n).map(|i| q.pow(n) - q.pow(i)).product();
        let ratio = gl / ((q - 1).pow(n) * q.pow(n * (n - 1) / 2));
        println!("         {}  {}  {:12}  {:31}  {:10}", n, q, s, prod, ratio);
        assert!(s == prod && prod == ratio);
    } }
    let bylen: Vec<usize> = (0..4).map(|l| perms(3).iter().filter(|w| inversions(w) == l).count()).collect();
    println!("cells of GL_3 by length 0, 1, 2, 3: {:?}", bylen);
    let ss = [vec![1usize, 0, 2], vec![0, 2, 1]];                  // the simple swaps s1, s2
    let ok = ss.iter().all(|s| perms(3).iter().all(|w| b32.iter().all(|b| {
        let c = &cells32[&mul(&mul(&pmat(s), b, 2), &pmat(w), 2)];
        let sw: Vec<usize> = w.iter().map(|&x| s[x]).collect();
        *c == *w || *c == sw })));
    let fix = |s: &Vec<usize>| b32.iter().all(|b| upper(&mul(&mul(&pmat(s), b, 2), &pmat(s), 2)));
    println!("BN axiom sBw inside BwB or BswB, GL_3(F_2), 2 x 6 pairs x 8 b: {}; s1 B s1 = B: {}, s2 B s2 = B: {}", yn(ok), yn(fix(&ss[0])), yn(fix(&ss[1])));
    assert!(ok && !fix(&ss[0]) && !fix(&ss[1]));
    println!("mistake 1, Weyl group read in GL_3(F_2): |N(T)|/|T| = {}/{} = {}, not 6", nt32.len(), t32.len(), nt32.len() / t32.len());
    println!("mistake 2, every cell taken as |B|^2 = {}: {} x {} = {}, not {}", b32.len().pow(2), perms(3).len(), b32.len().pow(2), perms(3).len() * b32.len().pow(2), cells32.len());
    let wrong: i64 = perms(3).iter().map(|w| 2i64.pow(if *w == vec![2, 1, 0] { 1 } else { inversions(w) })).sum();
    println!("mistake 3, the swap (1 3) given length 1: flags {}, not 21", wrong);
    let (bz, z): (Vec<M>, i64) = ([1i64, -1].iter().flat_map(|&a| [1i64, -1].iter().flat_map(move |&d| (-3..4).map(move |x| vec![vec![a, x], vec![0, d]]))).collect(), i64::MAX);
    let mut low: Vec<i64> = bz.iter().flat_map(|b1| bz.iter().map(|b2| mul(&mul(b1, &pmat(&[1, 0]), z), b2, z)[1][0]).collect::<Vec<i64>>()).chain(bz.iter().map(|b| b[1][0])).collect();
    low.sort(); low.dedup(); let g = [[5i64, 2], [2, 1]];        // B and BsB over Z, corner -3..3; % i64::MAX leaves small integers alone
    println!("mistake 4, over the integers [[5, 2], [2, 1]]: det {}, lower-left {}; B and BsB over Z, corners -3..3: lower-left entries {:?}", g[0][0] * g[1][1] - g[0][1] * g[1][0], g[1][0], low);
    assert!(!low.contains(&g[1][0]) && low == vec![-1, 0, 1]);                    // 2 is no product of two units +-1
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
GL_2(F_3): |G| = 48, |B| = 12, |T| = 4, |N(T)| = 8
  w    length  |BwB| by rows  |BwB| by sets  flags |BwB|/|B|  q^length
  12        0             12             12                1         1
  21        1             36             36                3         3
  cells add up: 12 + 36 = 48; flags |G|/|B| = 4
  lower-left entry nonzero: 36 matrices; row reduction of [[2, 1], [1, 1]] -> [[0, 2], [1, 0]]
GL_3(F_2): |G| = 168, |B| = 8, |T| = 1, |N(T)| = 168
  w    length  |BwB| by rows  |BwB| by sets  flags |BwB|/|B|  q^length
  123       0              8              8                1         1
  132       1             16             16                2         2
  213       1             16             16                2         2
  231       2             32             32                4         4
  312       2             32             32                4         4
  321       3             64             64                8         8
  cells add up: 8 + 16 + 16 + 32 + 32 + 64 = 168; flags |G|/|B| = 21
Weyl group: GL_3(F_3) |N(T)|/|T| = 48/8 = 6; every member of N(T) monomial: yes
W on characters of T, chi = t1^2 t2 over F_7: orbit [(2, 1, 0), (2, 0, 1), (1, 2, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2)]
q-count: n  q  sum q^length  product of (1 + ... + q^(i-1))  |GL_n|/|B|
         2  2             3                                3           3
         2  3             4                                4           4
         2  7             8                                8           8
         3  2            21                               21          21
         3  3            52                               52          52
         3  7           456                              456         456
         4  2           315                              315         315
         4  3          2080                             2080        2080
         4  7        182400                           182400      182400
cells of GL_3 by length 0, 1, 2, 3: [1, 2, 2, 1]
BN axiom sBw inside BwB or BswB, GL_3(F_2), 2 x 6 pairs x 8 b: yes; s1 B s1 = B: no, s2 B s2 = B: no
mistake 1, Weyl group read in GL_3(F_2): |N(T)|/|T| = 168/1 = 168, not 6
mistake 2, every cell taken as |B|^2 = 64: 6 x 64 = 384, not 168
mistake 3, the swap (1 3) given length 1: flags 15, not 21
mistake 4, over the integers [[5, 2], [2, 1]]: det 1, lower-left 2; B and BsB over Z, corners -3..3: lower-left entries [-1, 0, 1]
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the three theorems, each under its own condition, and checks the worked numbers.

- Take any field k and any invertible n × n matrix g. Then g = $`b_1 w b_2`$ for exactly one permutation matrix w, with $`b_1`$ and $`b_2`$ in B.
- Take a field with at least 3 elements. Then the Weyl group $`N(T)/T`$ is isomorphic to $`S_n`$.
- Take the finite field $`\mathbb{F}_q`$ and any permutation w. Then $`\lvert BwB\rvert = \lvert B\rvert\, q^{\ell(w)}`$.
- Over $`\mathbb{F}_3`$, 12 invertible 2 × 2 matrices are upper triangular and 36 have a nonzero lower-left entry.
- The swap s has length 1, and the six permutations of 3 things have lengths 0, 1, 1, 2, 2, 3.
- Summing $`q^{\ell(w)}`$ over all permutations gives 21 for n = 3, q = 2, and 2080 for n = 4, q = 3.
- Each of those sums matches its product of short geometric sums.

The general product formula, the action on characters, the BN-pair axioms and the four mistakes are left to the Python and Rust checks.

```lean
-- The Weyl group and the Bruhat decomposition: every invertible matrix over a field is b₁ w b₂ with b₁, b₂ invertible upper triangular for exactly one permutation matrix w, the diagonal torus has Weyl group S_n when the field has at least 3 elements, and over F_q the cell of w holds |B| q^ℓ(w) matrices.
import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.Algebra.Group.Pi.Units
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.SetTheory.Cardinal.Basic
import Mathlib.Data.Set.Card
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.NormNum

open Matrix

/-- The length ℓ(w) of a permutation: its number of inversions, the pairs i < j with
w(j) < w(i). -/
def inversions {n : ℕ} (w : Equiv.Perm (Fin n)) : ℕ :=
  ((Finset.univ : Finset (Fin n × Fin n)).filter (fun p => p.1 < p.2 ∧ w p.2 < w p.1)).card

/-- The diagonal torus T of GL_n(k): the invertible diagonal matrices diag(t₁, ..., tₙ),
each tᵢ a nonzero element of k. -/
def diagonalTorus (n : ℕ) (k : Type*) [Field k] : Subgroup (GL (Fin n) k) :=
  ((Units.map (Matrix.diagonalRingHom (Fin n) k : (Fin n → k) →* Matrix (Fin n) (Fin n) k)).comp
    (MulEquiv.piUnits.symm : (Fin n → kˣ) ≃* (Fin n → k)ˣ).toMonoidHom).range

/-! ### Helper lemmas -/
lemma permMatrix_apply' {n : ℕ} {k : Type*} [Field k] (w : Equiv.Perm (Fin n)) (i j : Fin n) :
    w.permMatrix k i j = if w i = j then 1 else 0 := by
  simp [PEquiv.toMatrix_apply, Equiv.toPEquiv_apply]
#print axioms permMatrix_apply'

lemma mul_permMatrix_apply' {n : ℕ} {k : Type*} [Field k] (M : Matrix (Fin n) (Fin n) k)
    (w : Equiv.Perm (Fin n)) (i j : Fin n) : (M * w.permMatrix k) i j = M i (w.symm j) := by
  rw [Equiv.Perm.permMatrix, PEquiv.mul_toMatrix_toPEquiv]; rfl
#print axioms mul_permMatrix_apply'

lemma permMatrix_mul_apply' {n : ℕ} {k : Type*} [Field k] (M : Matrix (Fin n) (Fin n) k)
    (w : Equiv.Perm (Fin n)) (i j : Fin n) : (w.permMatrix k * M) i j = M (w i) j := by
  rw [Equiv.Perm.permMatrix, PEquiv.toMatrix_toPEquiv_mul]; rfl
#print axioms permMatrix_mul_apply'

/-- The permutation matrix of `w` as an element of `GL_n(k)`. -/
def permGL {n : ℕ} (k : Type*) [Field k] (w : Equiv.Perm (Fin n)) : GL (Fin n) k :=
  ⟨w.permMatrix k, w⁻¹.permMatrix k, by rw [← permMatrix_mul]; simp,
    by rw [← permMatrix_mul]; simp⟩
lemma coe_permGL {n : ℕ} (k : Type*) [Field k] (w : Equiv.Perm (Fin n)) :
    ((permGL k w : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) = w.permMatrix k := rfl
#print axioms coe_permGL

lemma coe_permGL_inv {n : ℕ} (k : Type*) [Field k] (w : Equiv.Perm (Fin n)) :
    (((permGL k w)⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) = w⁻¹.permMatrix k := rfl
#print axioms coe_permGL_inv

lemma det_ne_zero_GL {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    (g : Matrix (Fin n) (Fin n) k).det ≠ 0 :=
  ((Matrix.isUnit_iff_isUnit_det _).mp g.isUnit).ne_zero
#print axioms det_ne_zero_GL

lemma upper_inv_GL {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k)
    (h : (g : Matrix (Fin n) (Fin n) k).IsUpperTriangular) :
    ((g⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k).IsUpperTriangular := by
  have := g.invertible
  rw [Matrix.coe_units_inv]
  exact Matrix.blockTriangular_inv_of_blockTriangular h
#print axioms upper_inv_GL

/-- The Borel subgroup: invertible upper triangular matrices. -/
def borel (n : ℕ) (k : Type*) [Field k] : Subgroup (GL (Fin n) k) where
  carrier := {b | (b : Matrix (Fin n) (Fin n) k).IsUpperTriangular}
  mul_mem' ha hb := by simpa using Matrix.BlockTriangular.mul ha hb
  one_mem' := by simpa using (Matrix.blockTriangular_one : (1 : Matrix (Fin n) (Fin n) k).BlockTriangular id)
  inv_mem' {g} h := upper_inv_GL g h
lemma mem_borel {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    g ∈ borel n k ↔ (g : Matrix (Fin n) (Fin n) k).IsUpperTriangular := Iff.rfl
#print axioms mem_borel

lemma diag_ne_zero_of_upper {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k)
    (h : (g : Matrix (Fin n) (Fin n) k).IsUpperTriangular) (i : Fin n) :
    (g : Matrix (Fin n) (Fin n) k) i i ≠ 0 :=
  (Matrix.IsUpperTriangular.det_ne_zero_iff h).mp (det_ne_zero_GL g) i
#print axioms diag_ne_zero_of_upper

/-- The row operation matrix: add `x i` times row `r` to each row `i < r`. -/
def rowOp {n : ℕ} {k : Type*} [Field k] (r : Fin n) (x : Fin n → k) : Matrix (Fin n) (Fin n) k :=
  1 + Matrix.of fun i s => if s = r ∧ i < r then x i else 0
/-- The column operation matrix: add `y d` times column `c` to each column `d > c`. -/
def colOp {n : ℕ} {k : Type*} [Field k] (c : Fin n) (y : Fin n → k) : Matrix (Fin n) (Fin n) k :=
  1 + Matrix.of fun e d => if e = c ∧ c < d then y d else 0
lemma rowOp_mul_apply {n : ℕ} {k : Type*} [Field k] (r : Fin n) (x : Fin n → k)
    (M : Matrix (Fin n) (Fin n) k) (i c : Fin n) :
    (rowOp r x * M) i c = M i c + if i < r then x i * M r c else 0 := by
  rw [rowOp, Matrix.add_mul, Matrix.one_mul, Matrix.add_apply, Matrix.mul_apply]
  congr 1
  rw [Finset.sum_eq_single r]
  · by_cases h : i < r <;> simp [h]
  · intro s _ hs; simp [hs]
  · simp
#print axioms rowOp_mul_apply

lemma mul_colOp_apply {n : ℕ} {k : Type*} [Field k] (c : Fin n) (y : Fin n → k)
    (M : Matrix (Fin n) (Fin n) k) (i d : Fin n) :
    (M * colOp c y) i d = M i d + if c < d then M i c * y d else 0 := by
  rw [colOp, Matrix.mul_add, Matrix.mul_one, Matrix.add_apply, Matrix.mul_apply]
  congr 1
  rw [Finset.sum_eq_single c]
  · by_cases h : c < d <;> simp [h]
  · intro s _ hs; simp [hs]
  · simp
#print axioms mul_colOp_apply

lemma rowOp_upper {n : ℕ} {k : Type*} [Field k] (r : Fin n) (x : Fin n → k) :
    (rowOp r x).IsUpperTriangular := by
  intro i s hsi
  have hne : i ≠ s := (ne_of_lt hsi).symm
  simp only [rowOp, Matrix.add_apply, Matrix.one_apply_ne hne, Matrix.of_apply, zero_add]
  rw [ite_eq_right_iff.mpr]
  rintro ⟨rfl, h⟩
  exact absurd (lt_trans hsi h) (lt_irrefl _)
#print axioms rowOp_upper

lemma colOp_upper {n : ℕ} {k : Type*} [Field k] (c : Fin n) (y : Fin n → k) :
    (colOp c y).IsUpperTriangular := by
  intro e d hde
  have hne : e ≠ d := (ne_of_lt hde).symm
  simp only [colOp, Matrix.add_apply, Matrix.one_apply_ne hne, Matrix.of_apply, zero_add]
  rw [ite_eq_right_iff.mpr]
  rintro ⟨rfl, h⟩
  exact absurd (lt_trans hde h) (lt_irrefl _)
#print axioms colOp_upper

lemma rowOp_det {n : ℕ} {k : Type*} [Field k] (r : Fin n) (x : Fin n → k) :
    (rowOp r x).det ≠ 0 := by
  rw [Matrix.det_of_isUpperTriangular (rowOp_upper r x)]
  have : ∀ i, ¬ (i = r ∧ i < r) := by rintro i ⟨rfl, h⟩; exact lt_irrefl _ h
  simp [rowOp, this]
#print axioms rowOp_det

lemma colOp_det {n : ℕ} {k : Type*} [Field k] (c : Fin n) (y : Fin n → k) :
    (colOp c y).det ≠ 0 := by
  rw [Matrix.det_of_isUpperTriangular (colOp_upper c y)]
  have : ∀ i, ¬ (i = c ∧ c < i) := by rintro i ⟨rfl, h⟩; exact lt_irrefl _ h
  simp [colOp, this]
#print axioms colOp_det

/-- The first `j` columns of `M` are cleared: each has a single nonzero entry, alone in its row. -/
def Reduced {n : ℕ} {k : Type*} [Field k] (j : ℕ) (M : Matrix (Fin n) (Fin n) k) : Prop :=
  ∀ c : Fin n, (c : ℕ) < j → ∃ r, M r c ≠ 0 ∧ (∀ i, i ≠ r → M i c = 0) ∧ ∀ d, d ≠ c → M r d = 0
lemma reduced_step {n : ℕ} {k : Type*} [Field k] (j : ℕ) (hj : j < n)
    (M : Matrix (Fin n) (Fin n) k) (hM : M.det ≠ 0) (hR : Reduced j M) :
    ∃ r : Fin n, ∃ x y : Fin n → k, Reduced (j + 1) (rowOp r x * M * colOp ⟨j, hj⟩ y) := by
  set jj : Fin n := ⟨j, hj⟩ with hjj
  have hcol : ∃ i, M i jj ≠ 0 := by
    by_contra h
    push Not at h
    exact hM (Matrix.det_eq_zero_of_column_eq_zero jj h)
  classical
  have hSne : (Finset.univ.filter fun i => M i jj ≠ 0).Nonempty := by
    obtain ⟨i, hi⟩ := hcol; exact ⟨i, by simp [hi]⟩
  set r := (Finset.univ.filter fun i => M i jj ≠ 0).max' hSne with hr
  have hrj : M r jj ≠ 0 := by
    have := Finset.max'_mem _ hSne
    rw [← hr] at this; simpa using this
  have hbelow : ∀ i, r < i → M i jj = 0 := by
    intro i hi
    by_contra h
    have : i ≤ r := Finset.le_max' _ i (by simp [h])
    exact absurd hi (not_lt.mpr this)
  -- the pivot rows of earlier columns
  have hrc : ∀ c : Fin n, (c : ℕ) < j → M r c = 0 := by
    intro c hc
    obtain ⟨rc, h1, h2, h3⟩ := hR c hc
    by_cases h : r = rc
    · subst h
      exact absurd (h3 jj (fun e => by rw [← e] at hc; simp [hjj] at hc)) hrj
    · exact h2 r h
  set x : Fin n → k := fun i => -(M i jj / M r jj) with hx
  set M' := rowOp r x * M with hM'
  have hM'apply : ∀ i c, M' i c = M i c + if i < r then x i * M r c else 0 :=
    fun i c => rowOp_mul_apply r x M i c
  set y : Fin n → k := fun d => -(M' r d / M' r jj) with hy
  refine ⟨r, x, y, ?_⟩
  have hM''apply : ∀ i d, (M' * colOp jj y) i d = M' i d + if jj < d then M' i jj * y d else 0 :=
    fun i d => mul_colOp_apply jj y M' i d
  have hM'r : ∀ c, M' r c = M r c := by intro c; simp [hM'apply]
  have hM'jj : ∀ i, M' i jj = if i = r then M r jj else 0 := by
    intro i
    rw [hM'apply]
    rcases lt_trichotomy i r with h | h | h
    · simp [h, ne_of_lt h, hx]; field_simp; ring
    · subst h; simp
    · simp [not_lt.mpr h.le, ne_of_gt h, hbelow i h]
  intro c hc
  rcases Nat.lt_succ_iff_lt_or_eq.mp hc with hc | hc
  · obtain ⟨rc, h1, h2, h3⟩ := hR c hc
    have hcjj : c < jj := hc
    have hrcjj : M rc jj = 0 := h3 jj (ne_of_gt hcjj)
    have hM'rc : ∀ d, M' rc d = M rc d := by
      intro d; rw [hM'apply]; simp [hx, hrcjj]
    have hM'c : ∀ i, M' i c = M i c := by
      intro i; rw [hM'apply]; simp [hrc c hc]
    refine ⟨rc, ?_, ?_, ?_⟩
    · rw [hM''apply]; simp [not_lt.mpr hcjj.le, hM'c, h1]
    · intro i hi; rw [hM''apply]; simp [not_lt.mpr hcjj.le, hM'c, h2 i hi]
    · intro d hd
      rw [hM''apply, hM'rc, h3 d hd, hM'rc, hrcjj]
      simp
  · have hcjj : c = jj := Fin.ext hc
    subst hcjj
    refine ⟨r, ?_, ?_, ?_⟩
    · rw [hM''apply]; simp [hM'jj, hrj]
    · intro i hi; rw [hM''apply]; simp [hM'jj, hi]
    · intro d hd
      rw [hM''apply]
      rcases lt_or_gt_of_ne hd with h | h
      · simp [not_lt.mpr h.le, hM'r, hrc d h]
      · simp [h, hy, hM'jj]
        field_simp
        ring
#print axioms reduced_step

lemma reduced_exists {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    ∀ j, j ≤ n → ∃ b b' : GL (Fin n) k, b ∈ borel n k ∧ b' ∈ borel n k ∧
      Reduced j ((b * g * b' : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) := by
  intro j
  induction j with
  | zero =>
    intro _
    exact ⟨1, 1, one_mem _, one_mem _, fun c hc => absurd hc (Nat.not_lt_zero _)⟩
  | succ j ih =>
    intro hj
    obtain ⟨b, b', hb, hb', hR⟩ := ih (Nat.le_of_succ_le hj)
    obtain ⟨r, x, y, hR'⟩ := reduced_step j hj _ (det_ne_zero_GL _) hR
    refine ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero _ (rowOp_det r x) * b,
      b' * Matrix.GeneralLinearGroup.mkOfDetNeZero _ (colOp_det ⟨j, hj⟩ y),
      mul_mem (rowOp_upper r x) hb, mul_mem hb' (colOp_upper _ y), ?_⟩
    simpa [Matrix.mul_assoc] using hR'
#print axioms reduced_exists

lemma monomial_of_reduced {n : ℕ} {k : Type*} [Field k] (M : Matrix (Fin n) (Fin n) k)
    (hR : Reduced n M) : ∃ w : Equiv.Perm (Fin n), (∀ i, M i (w i) ≠ 0) ∧
      M = Matrix.diagonal (fun i => M i (w i)) * w.permMatrix k := by
  have h : ∀ c : Fin n, ∃ r, M r c ≠ 0 ∧ (∀ i, i ≠ r → M i c = 0) ∧ ∀ d, d ≠ c → M r d = 0 :=
    fun c => hR c c.2
  choose f hf1 hf2 hf3 using h
  have hinj : Function.Injective f := by
    intro c c' hcc'
    by_contra hne
    exact hf1 c' (hcc' ▸ hf3 c c' (Ne.symm hne))
  set σ := Equiv.ofBijective f (Finite.injective_iff_bijective.mp hinj) with hσ
  refine ⟨σ.symm, ?_, ?_⟩
  · intro i
    have := hf1 (σ.symm i)
    have e : f (σ.symm i) = i := σ.apply_symm_apply i
    rwa [e] at this
  · ext i j
    rw [Matrix.diagonal_mul, permMatrix_apply']
    by_cases hij : σ.symm i = j
    · simp [hij]
    · simp only [hij, ↓reduceIte, mul_zero]
      have e : f (σ.symm i) = i := σ.apply_symm_apply i
      have := hf3 (σ.symm i) j (Ne.symm hij)
      rwa [e] at this
#print axioms monomial_of_reduced

lemma bruhat_exists {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    ∃ w : Equiv.Perm (Fin n), ∃ b₁ b₂ : GL (Fin n) k,
      (b₁ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
      (b₂ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
      (g : Matrix (Fin n) (Fin n) k) = (b₁ : Matrix (Fin n) (Fin n) k) * w.permMatrix k * b₂ := by
  obtain ⟨b, b', hb, hb', hR⟩ := reduced_exists g n le_rfl
  set M := ((b * g * b' : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) with hM
  obtain ⟨w, hw, hMw⟩ := monomial_of_reduced M hR
  have hD : (Matrix.diagonal (fun i => M i (w i))).det ≠ 0 := by
    rw [Matrix.det_diagonal]; exact Finset.prod_ne_zero_iff.mpr (fun i _ => hw i)
  set D := Matrix.GeneralLinearGroup.mkOfDetNeZero _ hD with hDdef
  have hDu : D ∈ borel n k := Matrix.blockTriangular_diagonal _
  refine ⟨w, b⁻¹ * D, b'⁻¹, mul_mem (inv_mem hb) hDu, inv_mem hb', ?_⟩
  have hg : g = b⁻¹ * (b * g * b') * b'⁻¹ := by group
  have hg' : (g : Matrix (Fin n) (Fin n) k) =
      ((b⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) * M *
        ((b'⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) := by
    conv_lhs => rw [hg]
    simp [hM]
  rw [hg', hMw]
  simp [D, Matrix.mul_assoc]
#print axioms bruhat_exists

lemma bruhat_le {n : ℕ} {k : Type*} [Field k] (w w' : Equiv.Perm (Fin n))
    (b₁ b₂ c₁ c₂ : GL (Fin n) k) (h1 : b₁ ∈ borel n k) (h2 : b₂ ∈ borel n k)
    (h3 : c₁ ∈ borel n k) (h4 : c₂ ∈ borel n k)
    (h : b₁ * permGL k w * b₂ = c₁ * permGL k w' * c₂) (i : Fin n) : w' i ≤ w i := by
  have e : (c₁⁻¹ * b₁) * permGL k w = permGL k w' * (c₂ * b₂⁻¹) := by
    calc (c₁⁻¹ * b₁) * permGL k w = c₁⁻¹ * (b₁ * permGL k w * b₂) * b₂⁻¹ := by group
      _ = c₁⁻¹ * (c₁ * permGL k w' * c₂) * b₂⁻¹ := by rw [h]
      _ = permGL k w' * (c₂ * b₂⁻¹) := by group
  have hx : c₁⁻¹ * b₁ ∈ borel n k := mul_mem (inv_mem h3) h1
  have hy : c₂ * b₂⁻¹ ∈ borel n k := mul_mem h4 (inv_mem h2)
  have e' := congrArg (fun z : GL (Fin n) k => (z : Matrix (Fin n) (Fin n) k) i (w i)) e
  simp only [Units.val_mul, coe_permGL, mul_permMatrix_apply', permMatrix_mul_apply',
    Equiv.symm_apply_apply] at e'
  by_contra hlt
  push Not at hlt
  have h0 : ((c₂ * b₂⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) (w' i) (w i) = 0 := hy hlt
  rw [Units.val_mul] at h0
  rw [h0] at e'
  exact diag_ne_zero_of_upper _ hx i (by simpa using e')
#print axioms bruhat_le

lemma mem_diagonalTorus_iff {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    g ∈ diagonalTorus n k ↔ ∀ i j, i ≠ j → (g : Matrix (Fin n) (Fin n) k) i j = 0 := by
  constructor
  · rintro ⟨u, rfl⟩ i j hij
    simp [Matrix.diagonal_apply_ne _ hij]
  · intro h
    have hu : (g : Matrix (Fin n) (Fin n) k).IsUpperTriangular :=
      fun i j hji => h i j (ne_of_lt hji).symm
    refine ⟨fun i => Units.mk0 _ (diag_ne_zero_of_upper g hu i), ?_⟩
    apply Units.ext
    ext i j
    by_cases hij : i = j
    · subst hij; simp
    · simp [Matrix.diagonal_apply_ne _ hij, h i j hij]
#print axioms mem_diagonalTorus_iff

lemma permGL_conj_apply {n : ℕ} {k : Type*} [Field k] (σ : Equiv.Perm (Fin n))
    (t : GL (Fin n) k) (i j : Fin n) :
    ((permGL k σ * t * (permGL k σ)⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) i j =
      (t : Matrix (Fin n) (Fin n) k) (σ i) (σ j) := by
  simp only [Units.val_mul, coe_permGL, coe_permGL_inv, mul_permMatrix_apply',
    permMatrix_mul_apply']
  simp [Equiv.Perm.inv_def]
#print axioms permGL_conj_apply

lemma permGL_mem_normalizer {n : ℕ} {k : Type*} [Field k] (σ : Equiv.Perm (Fin n)) :
    permGL k σ ∈ Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k)) := by
  rw [Subgroup.mem_normalizer_iff]
  intro t
  simp only [mem_diagonalTorus_iff, permGL_conj_apply]
  constructor
  · intro h i j hij
    exact h _ _ (σ.injective.ne hij)
  · intro h i j hij
    have := h (σ.symm i) (σ.symm j) (σ.symm.injective.ne hij)
    simpa using this
#print axioms permGL_mem_normalizer

lemma permGL_one {n : ℕ} {k : Type*} [Field k] : permGL k (1 : Equiv.Perm (Fin n)) = 1 := by
  apply Units.ext; simp [coe_permGL]
#print axioms permGL_one

lemma permGL_mul {n : ℕ} {k : Type*} [Field k] (σ τ : Equiv.Perm (Fin n)) :
    permGL k (σ * τ) = permGL k τ * permGL k σ := by
  apply Units.ext; simp [coe_permGL]
#print axioms permGL_mul

/-- `σ ↦ P(σ⁻¹)` as a homomorphism into the normaliser of the torus. -/
def permToNormalizer (n : ℕ) (k : Type*) [Field k] :
    Equiv.Perm (Fin n) →* Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k)) where
  toFun σ := ⟨permGL k σ⁻¹, permGL_mem_normalizer _⟩
  map_one' := by ext1; simp [permGL_one]
  map_mul' σ τ := by ext1; simp [permGL_mul]
universe u in
lemma exists_ne_zero_one {k : Type u} [Field k] (hk : 3 ≤ Cardinal.mk k) :
    ∃ t : k, t ≠ 0 ∧ t ≠ 1 := by
  by_contra h
  push Not at h
  have hs : Function.Surjective (fun b : ULift.{u} Bool => if b.down then (1 : k) else 0) := by
    intro t
    by_cases ht : t = 0
    · exact ⟨⟨false⟩, by simp [ht]⟩
    · exact ⟨⟨true⟩, by simp [h t ht]⟩
  have := Cardinal.mk_le_of_surjective hs
  rw [Cardinal.mk_fintype (ULift.{u} Bool)] at this
  simp only [Fintype.card_ulift, Fintype.card_bool, Nat.cast_ofNat] at this
  have h32 : (3 : Cardinal) ≤ 2 := hk.trans this
  exact absurd h32 (by exact_mod_cast (by norm_num : ¬ (3 : ℕ) ≤ 2))
#print axioms exists_ne_zero_one

lemma monomial_of_mem_normalizer {n : ℕ} {k : Type*} [Field k] (t : k) (ht0 : t ≠ 0)
    (ht1 : t ≠ 1) (g : GL (Fin n) k)
    (hg : g ∈ Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k))) :
    ∃ σ : Equiv.Perm (Fin n), ∀ r c, (g : Matrix (Fin n) (Fin n) k) r c ≠ 0 → c = σ r := by
  -- each row has at most one nonzero entry
  have huniq : ∀ r c₁ c₂, (g : Matrix (Fin n) (Fin n) k) r c₁ ≠ 0 →
      (g : Matrix (Fin n) (Fin n) k) r c₂ ≠ 0 → c₂ = c₁ := by
    intro r c₁ c₂ h1 h2
    by_contra hne
    set v : Fin n → k := Function.update 1 c₁ t with hv
    have hvdet : (Matrix.diagonal v).det ≠ 0 := by
      rw [Matrix.det_diagonal]
      refine Finset.prod_ne_zero_iff.mpr (fun i _ => ?_)
      by_cases hi : i = c₁
      · subst hi; simp [hv, ht0]
      · simp [hv, hi]
    set d := Matrix.GeneralLinearGroup.mkOfDetNeZero _ hvdet with hd
    have hdT : d ∈ diagonalTorus n k := by
      rw [mem_diagonalTorus_iff]
      intro i j hij
      simp [hd, Matrix.diagonal_apply_ne _ hij]
    have heT : g * d * g⁻¹ ∈ diagonalTorus n k := (Subgroup.mem_normalizer_iff.mp hg d).mp hdT
    set e := g * d * g⁻¹ with he
    have hed : e * g = g * d := by rw [he]; group
    have hmat : ∀ c, ((e : Matrix (Fin n) (Fin n) k) r r) * (g : Matrix (Fin n) (Fin n) k) r c =
        (g : Matrix (Fin n) (Fin n) k) r c * v c := by
      intro c
      have := congrArg (fun z : GL (Fin n) k => (z : Matrix (Fin n) (Fin n) k) r c) hed
      simp only [Units.val_mul] at this
      rw [Matrix.mul_apply, Finset.sum_eq_single r] at this
      · rw [this, hd]
        simp [Matrix.mul_diagonal]
      · intro s _ hs
        rw [(mem_diagonalTorus_iff e).mp heT r s (Ne.symm hs), zero_mul]
      · simp
    have e1 := hmat c₁
    have e2 := hmat c₂
    simp only [hv, Function.update_self] at e1
    rw [hv, Function.update_of_ne hne] at e2
    simp only [Pi.one_apply, mul_one] at e2
    have a1 : (e : Matrix (Fin n) (Fin n) k) r r = t := by
      rw [mul_comm] at e1; exact mul_left_cancel₀ h1 e1
    have a2 : (e : Matrix (Fin n) (Fin n) k) r r = 1 := by
      have : (e : Matrix (Fin n) (Fin n) k) r r * (g : Matrix (Fin n) (Fin n) k) r c₂ =
          1 * (g : Matrix (Fin n) (Fin n) k) r c₂ := by rw [e2, one_mul]
      exact mul_right_cancel₀ h2 this
    exact ht1 (a1.symm.trans a2)
  have hrow : ∀ r, ∃ c, (g : Matrix (Fin n) (Fin n) k) r c ≠ 0 := by
    intro r
    by_contra h
    push Not at h
    exact det_ne_zero_GL g (Matrix.det_eq_zero_of_row_eq_zero r h)
  choose f hf using hrow
  have hsurj : Function.Surjective f := by
    intro c
    have : ∃ r, (g : Matrix (Fin n) (Fin n) k) r c ≠ 0 := by
      by_contra h
      push Not at h
      exact det_ne_zero_GL g (Matrix.det_eq_zero_of_column_eq_zero c h)
    obtain ⟨r, hr⟩ := this
    exact ⟨r, huniq r c (f r) hr (hf r)⟩
  refine ⟨Equiv.ofBijective f (Finite.surjective_iff_bijective.mp hsurj), ?_⟩
  intro r c hrc
  exact huniq r (f r) c (hf r) hrc
#print axioms monomial_of_mem_normalizer

/-- The entries allowed at position `(i, j)` by a support pattern `Z`: a nonzero entry on the
diagonal, anything where `Z` holds, and zero elsewhere. -/
def patt {n : ℕ} (k : Type*) [Field k] [Fintype k] [DecidableEq k] (Z : Fin n → Fin n → Prop)
    [DecidableRel Z] (i j : Fin n) : Finset k :=
  if i = j then Finset.univ.filter (· ≠ 0) else if Z i j then Finset.univ else {0}
lemma ncard_pattern {n : ℕ} {k : Type*} [Field k] [Fintype k] [DecidableEq k]
    (Z : Fin n → Fin n → Prop) [DecidableRel Z] :
    {M : Matrix (Fin n) (Fin n) k | (∀ i j, i ≠ j → ¬ Z i j → M i j = 0) ∧ ∀ i, M i i ≠ 0}.ncard =
      ∏ i, ∏ j, (patt k Z i j).card := by
  have e : ({M : Matrix (Fin n) (Fin n) k |
      (∀ i j, i ≠ j → ¬ Z i j → M i j = 0) ∧ ∀ i, M i i ≠ 0} : Set (Fin n → Fin n → k)) =
      ((Fintype.piFinset fun i => Fintype.piFinset fun j => patt k Z i j :
        Finset (Fin n → Fin n → k)) : Set (Fin n → Fin n → k)) := by
    ext M
    simp only [Finset.mem_coe, Fintype.mem_piFinset, patt]
    constructor
    · rintro ⟨h1, h2⟩ i j
      split_ifs with hij hZ
      · subst hij; simp [h2]
      · simp
      · simp [h1 i j hij hZ]
    · intro h
      refine ⟨fun i j hij hZ => ?_, fun i => ?_⟩
      · have := h i j
        simpa [hij, hZ] using this
      · have := h i i
        simpa using this
  have e2 := congrArg Set.ncard e
  rw [Set.ncard_coe_finset, Fintype.card_piFinset] at e2
  simp only [Fintype.card_piFinset] at e2
  exact e2
#print axioms ncard_pattern

lemma ncard_GL_upper {n : ℕ} {k : Type*} [Field k] (Q : Matrix (Fin n) (Fin n) k → Prop) :
    {z : GL (Fin n) k | (z : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧ Q z}.ncard =
      {M : Matrix (Fin n) (Fin n) k | M.IsUpperTriangular ∧ Q M ∧ ∀ i, M i i ≠ 0}.ncard := by
  rw [← Set.ncard_image_of_injective _ (Units.val_injective (α := Matrix (Fin n) (Fin n) k))]
  congr 1
  ext M
  constructor
  · rintro ⟨z, ⟨hu, hQ⟩, rfl⟩
    exact ⟨hu, hQ, diag_ne_zero_of_upper z hu⟩
  · rintro ⟨hu, hQ, hd⟩
    have hdet : M.det ≠ 0 := (Matrix.IsUpperTriangular.det_ne_zero_iff hu).mpr hd
    exact ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero M hdet, ⟨hu, hQ⟩, rfl⟩
#print axioms ncard_GL_upper

lemma prod_patt_relation {n : ℕ} {k : Type*} [Field k] [Fintype k] [DecidableEq k]
    (w : Equiv.Perm (Fin n)) :
    ∏ i, ∏ j, (patt k (fun i j : Fin n => i < j) i j).card =
      (∏ i, ∏ j, (patt k (fun i j : Fin n => i < j ∧ w i < w j) i j).card) *
        Fintype.card k ^ inversions w := by
  have hterm : ∀ i j, (patt k (fun i j : Fin n => i < j) i j).card =
      (patt k (fun i j : Fin n => i < j ∧ w i < w j) i j).card *
        (if i < j ∧ w j < w i then Fintype.card k else 1) := by
    intro i j
    by_cases hij : i = j
    · subst hij; simp [patt]
    · by_cases h1 : i < j
      · by_cases h2 : w i < w j
        · simp [patt, hij, h1, h2, not_lt.mpr h2.le]
        · have h3 : w j < w i :=
            lt_of_le_of_ne (not_lt.mp h2) (w.injective.ne (Ne.symm hij))
          simp [patt, hij, h1, h2, h3]
      · simp [patt, hij, h1]
  simp_rw [hterm, Finset.prod_mul_distrib]
  congr 1
  rw [← Fintype.prod_prod_type' (fun i j : Fin n => if i < j ∧ w j < w i then Fintype.card k else 1),
    ← Finset.prod_filter, Finset.prod_const, inversions]
#print axioms prod_patt_relation

lemma card_cell_mul {n : ℕ} {k : Type*} [Field k] (w : Equiv.Perm (Fin n)) :
    (borel n k : Set (GL (Fin n) k)).ncard * (borel n k : Set (GL (Fin n) k)).ncard =
      {g : GL (Fin n) k | ∃ b₁ ∈ borel n k, ∃ b₂ ∈ borel n k, g = b₁ * permGL k w * b₂}.ncard *
      {z : GL (Fin n) k | z ∈ borel n k ∧ (permGL k w)⁻¹ * z * permGL k w ∈ borel n k}.ncard := by
  set W := permGL k w with hW
  set C := {g : GL (Fin n) k | ∃ b₁ ∈ borel n k, ∃ b₂ ∈ borel n k, g = b₁ * W * b₂} with hC
  set S := {z : GL (Fin n) k | z ∈ borel n k ∧ W⁻¹ * z * W ∈ borel n k} with hS
  set B := (borel n k : Set (GL (Fin n) k)) with hB
  have hβ : ∀ g : C, ∃ p : GL (Fin n) k × GL (Fin n) k,
      p.1 ∈ borel n k ∧ p.2 ∈ borel n k ∧ (g : GL (Fin n) k) = p.1 * W * p.2 := by
    rintro ⟨g, b₁, h1, b₂, h2, rfl⟩
    exact ⟨(b₁, b₂), h1, h2, rfl⟩
  choose β hβ1 hβ2 hβ3 using hβ
  let f : C × S → B × B := fun x =>
    (⟨(β x.1).1 * (x.2 : GL (Fin n) k)⁻¹, mul_mem (hβ1 x.1) (inv_mem x.2.2.1)⟩,
     ⟨W⁻¹ * x.2 * W * (β x.1).2, mul_mem x.2.2.2 (hβ2 x.1)⟩)
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨g, z⟩ ⟨g', z'⟩ h
      simp only [f, Prod.mk.injEq, Subtype.mk.injEq] at h
      obtain ⟨h1, h2⟩ := h
      have hg : (g : GL (Fin n) k) = (g' : GL (Fin n) k) := by
        rw [hβ3 g, hβ3 g']
        calc (β g).1 * W * (β g).2
            = ((β g).1 * (z : GL (Fin n) k)⁻¹) * W * (W⁻¹ * z * W * (β g).2) := by group
          _ = ((β g').1 * (z' : GL (Fin n) k)⁻¹) * W * (W⁻¹ * z' * W * (β g').2) := by
              rw [h1, h2]
          _ = (β g').1 * W * (β g').2 := by group
      have hg' : g = g' := Subtype.ext hg
      subst hg'
      have hz : (z : GL (Fin n) k) = z' := inv_injective (mul_left_cancel h1)
      exact Prod.ext rfl (Subtype.ext hz)
    · rintro ⟨⟨c₁, hc₁⟩, ⟨c₂, hc₂⟩⟩
      let g : C := ⟨c₁ * W * c₂, c₁, hc₁, c₂, hc₂, rfl⟩
      have h := hβ3 g
      have hgv : (g : GL (Fin n) k) = c₁ * W * c₂ := rfl
      rw [hgv] at h
      have hb : (β g).1 = c₁ * W * c₂ * ((β g).2)⁻¹ * W⁻¹ := by rw [h]; group
      have e : W⁻¹ * (c₁⁻¹ * (β g).1) * W = c₂ * ((β g).2)⁻¹ := by rw [hb]; group
      have hz : c₁⁻¹ * (β g).1 ∈ S := by
        refine ⟨mul_mem (inv_mem hc₁) (hβ1 g), ?_⟩
        rw [e]; exact mul_mem hc₂ (inv_mem (hβ2 g))
      refine ⟨(g, ⟨_, hz⟩), ?_⟩
      simp only [f, Prod.mk.injEq, Subtype.mk.injEq]
      constructor
      · group
      · rw [e]; group
  have := Nat.card_congr (Equiv.ofBijective f hf)
  rw [Nat.card_prod, Nat.card_prod, Nat.card_coe_set_eq, Nat.card_coe_set_eq,
    Nat.card_coe_set_eq] at this
  exact this.symm
#print axioms card_cell_mul

/-! ### The theorems -/

/-- The Bruhat decomposition. Over any field k, every invertible n × n matrix g can be written
as g = b₁ w b₂, with b₁ and b₂ invertible upper triangular matrices (members of the Borel
subgroup B) and w a permutation matrix, and the permutation w is unique. So GL_n(k) is the
disjoint union of the n! double cosets B w B, one for each permutation. -/
theorem bruhat_decomposition {k : Type*} [Field k] (n : ℕ) (g : GL (Fin n) k) :
    ∃! w : Equiv.Perm (Fin n), ∃ b₁ b₂ : GL (Fin n) k,
      (b₁ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
      (b₂ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
      (g : Matrix (Fin n) (Fin n) k) = (b₁ : Matrix (Fin n) (Fin n) k) * w.permMatrix k * b₂ := by
  obtain ⟨w, b₁, b₂, h1, h2, hg⟩ := bruhat_exists g
  refine ⟨w, ⟨b₁, b₂, h1, h2, hg⟩, ?_⟩
  rintro w' ⟨c₁, c₂, h3, h4, hg'⟩
  have e : b₁ * permGL k w * b₂ = c₁ * permGL k w' * c₂ := by
    apply Units.ext
    simp only [Units.val_mul, coe_permGL]
    rw [← hg, ← hg']
  have le1 := bruhat_le w w' b₁ b₂ c₁ c₂ h1 h2 h3 h4 e
  have le2 := bruhat_le w' w c₁ c₂ b₁ b₂ h3 h4 h1 h2 e.symm
  ext i
  exact congrArg Fin.val (le_antisymm (le1 i) (le2 i))

/-- The Weyl group of GL_n is the symmetric group. If the field k has at least 3 elements,
the normaliser N(T) of the diagonal torus T in GL_n(k), divided by T, is isomorphic to the
group S_n of permutations of n things. -/
theorem weyl_group_of_GL_is_symmetric_group {k : Type*} [Field k] (n : ℕ)
    (hk : 3 ≤ Cardinal.mk k) :
    Nonempty ((Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k))) ⧸
        (diagonalTorus n k).subgroupOf
          (Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k))) ≃*
      Equiv.Perm (Fin n)) := by
  obtain ⟨t, ht0, ht1⟩ := exists_ne_zero_one hk
  set N := Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k))
  let ψ : Equiv.Perm (Fin n) →* N ⧸ (diagonalTorus n k).subgroupOf N :=
    (QuotientGroup.mk' _).comp (permToNormalizer n k)
  have hinj : Function.Injective ψ := by
    rw [injective_iff_map_eq_one]
    intro σ hσ
    rw [MonoidHom.comp_apply, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff,
      Subgroup.mem_subgroupOf, mem_diagonalTorus_iff] at hσ
    have hfix : ∀ i, σ⁻¹ i = i := by
      intro i
      by_contra hne
      have := hσ i (σ⁻¹ i) (Ne.symm hne)
      simp [permToNormalizer, coe_permGL] at this
    exact inv_eq_one.mp (Equiv.ext hfix)
  have hsurj : Function.Surjective ψ := by
    intro q
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    obtain ⟨σ, hσ⟩ := monomial_of_mem_normalizer t ht0 ht1 (g : GL (Fin n) k) g.2
    refine ⟨σ⁻¹, ?_⟩
    rw [MonoidHom.comp_apply, QuotientGroup.mk'_apply, QuotientGroup.eq,
      Subgroup.mem_subgroupOf, mem_diagonalTorus_iff]
    intro i j hij
    simp only [Subgroup.coe_mul, Subgroup.coe_inv, permToNormalizer, MonoidHom.coe_mk,
      OneHom.coe_mk, inv_inv]
    rw [Units.val_mul, coe_permGL_inv, permMatrix_mul_apply']
    by_contra hne
    have := hσ _ _ hne
    simp at this
    exact hij this.symm
  exact ⟨(MulEquiv.ofBijective ψ ⟨hinj, hsurj⟩).symm⟩

/-- Counting a cell over a finite field. Over a field with q elements, the double coset B w B
holds |B| · q^ℓ(w) matrices, where B is the group of invertible upper triangular matrices and
ℓ(w) is the number of inversions of w. -/
theorem card_bruhat_cell {k : Type*} [Field k] [Fintype k] (n : ℕ) (w : Equiv.Perm (Fin n)) :
    {g : GL (Fin n) k | ∃ b₁ b₂ : GL (Fin n) k,
        (b₁ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
        (b₂ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
        (g : Matrix (Fin n) (Fin n) k) =
          (b₁ : Matrix (Fin n) (Fin n) k) * w.permMatrix k * b₂}.ncard =
      {b : GL (Fin n) k | (b : Matrix (Fin n) (Fin n) k).IsUpperTriangular}.ncard *
        Fintype.card k ^ inversions w := by
  classical
  have hcell : {g : GL (Fin n) k | ∃ b₁ b₂ : GL (Fin n) k,
        (b₁ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
        (b₂ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
        (g : Matrix (Fin n) (Fin n) k) =
          (b₁ : Matrix (Fin n) (Fin n) k) * w.permMatrix k * b₂} =
      {g : GL (Fin n) k | ∃ b₁ ∈ borel n k, ∃ b₂ ∈ borel n k, g = b₁ * permGL k w * b₂} := by
    ext g
    constructor
    · rintro ⟨b₁, b₂, h1, h2, h⟩
      exact ⟨b₁, h1, b₂, h2, Units.ext (by simpa [coe_permGL] using h)⟩
    · rintro ⟨b₁, h1, b₂, h2, rfl⟩
      exact ⟨b₁, b₂, h1, h2, by simp [coe_permGL]⟩
  have hB : {b : GL (Fin n) k | (b : Matrix (Fin n) (Fin n) k).IsUpperTriangular} =
      (borel n k : Set (GL (Fin n) k)) := rfl
  rw [hcell, hB]
  have hmul := card_cell_mul (k := k) w
  have hBc : (borel n k : Set (GL (Fin n) k)).ncard =
      ∏ i, ∏ j, (patt k (fun i j : Fin n => i < j) i j).card := by
    have e1 : (borel n k : Set (GL (Fin n) k)) =
        {z : GL (Fin n) k | (z : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧ True} := by
      ext z; simp [mem_borel]
    rw [e1]
    refine (ncard_GL_upper (Q := fun _ => True)).trans ?_
    rw [← ncard_pattern]
    congr 1
    ext M
    constructor
    · rintro ⟨hu, -, hd⟩
      exact ⟨fun i j hij hlt => hu (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hij)), hd⟩
    · rintro ⟨h, hd⟩
      exact ⟨fun i j hji => h i j (ne_of_gt hji) (not_lt.mpr hji.le), trivial, hd⟩
  have hSc : {z : GL (Fin n) k | z ∈ borel n k ∧ (permGL k w)⁻¹ * z * permGL k w ∈ borel n k}.ncard =
      ∏ i, ∏ j, (patt k (fun i j : Fin n => i < j ∧ w i < w j) i j).card := by
    have e1 : {z : GL (Fin n) k | z ∈ borel n k ∧ (permGL k w)⁻¹ * z * permGL k w ∈ borel n k} =
        {z : GL (Fin n) k | (z : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
          (w⁻¹.permMatrix k * (z : Matrix (Fin n) (Fin n) k) * w.permMatrix k).IsUpperTriangular} := by
      ext z
      simp only [Set.mem_ofPred_eq, mem_borel, Units.val_mul, coe_permGL_inv, coe_permGL]
    rw [e1]
    refine (ncard_GL_upper
      (Q := fun M => (w⁻¹.permMatrix k * M * w.permMatrix k).IsUpperTriangular)).trans ?_
    rw [← ncard_pattern]
    congr 1
    ext M
    have hQ : ∀ a b, (w⁻¹.permMatrix k * M * w.permMatrix k) a b = M (w⁻¹ a) (w.symm b) := by
      intro a b; rw [mul_permMatrix_apply', permMatrix_mul_apply']
    constructor
    · rintro ⟨hu, hq, hd⟩
      refine ⟨fun i j hij hZ => ?_, hd⟩
      by_cases hji : j < i
      · exact hu hji
      · have hij' : i < j := lt_of_le_of_ne (not_lt.mp hji) hij
        have hw : w j < w i :=
          lt_of_le_of_ne (not_lt.mp (fun h => hZ ⟨hij', h⟩)) (w.injective.ne (Ne.symm hij))
        have := hq hw
        rw [hQ] at this
        simpa using this
    · rintro ⟨h, hd⟩
      refine ⟨fun i j hji => h i j (ne_of_gt hji) (fun hZ => absurd hZ.1 (not_lt.mpr hji.le)),
        fun a b hba => ?_, hd⟩
      rw [hQ]
      have hi : w (w⁻¹ a) = a := by simp
      have hj : w (w.symm b) = b := Equiv.apply_symm_apply w b
      refine h _ _ ?_ ?_
      · intro e
        rw [e, hj] at hi
        exact absurd hi (ne_of_lt hba)
      · rintro ⟨-, hlt⟩
        rw [hi, hj] at hlt
        exact absurd hlt (not_lt.mpr hba.le)
  have hpos : 0 < {z : GL (Fin n) k |
      z ∈ borel n k ∧ (permGL k w)⁻¹ * z * permGL k w ∈ borel n k}.ncard := by
    rw [hSc]
    apply Finset.prod_pos
    intro i _
    apply Finset.prod_pos
    intro j _
    apply Finset.card_pos.mpr
    unfold patt
    split_ifs
    exacts [⟨1, by simp⟩, ⟨0, by simp⟩, ⟨0, by simp⟩]
  have hrel := prod_patt_relation (k := k) w
  rw [← hBc, ← hSc] at hrel
  apply Nat.eq_of_mul_eq_mul_left hpos
  rw [mul_comm, ← hmul, congrArg (_ * ·) hrel]
  ring

/-! ### The card's worked numbers -/

-- |GL_2(F_3)| = (9 - 1)(9 - 3) = 48, and the cells hold 12 and 12 × 3 = 36, adding to 48.
example : (9 - 1) * (9 - 3) = 48 := by norm_num
example : 2 * 2 * 3 = 12 ∧ 12 * 3 ^ 1 = 36 ∧ 12 + 36 = 48 := by norm_num

-- The swap s = [[0, 1], [1, 0]] has length 1.
example : inversions (Equiv.swap (0 : Fin 2) 1) = 1 := by decide

-- The six permutations of 3 things have lengths 0, 1, 1, 2, 2, 3.
example : (Finset.univ.val.map (fun w : Equiv.Perm (Fin 3) => inversions w)) =
    ({0, 1, 1, 2, 2, 3} : Multiset ℕ) := by decide

-- Over F_2 the flags of F_2^3 number 1 + 2 + 2 + 4 + 4 + 8 = 21 = (1)(1 + 2)(1 + 2 + 4),
-- and 21 × 8 = 168 = |GL_3(F_2)| = 7 × 6 × 4.
example : ∑ w : Equiv.Perm (Fin 3), 2 ^ inversions w = 21 := by decide
example : 1 * (1 + 2) * (1 + 2 + 4) = 21 ∧ 21 * 8 = 168 ∧ (8 - 1) * (8 - 2) * (8 - 4) = 168 := by
  norm_num

-- For n = 4 and q = 3: the sum of 3^ℓ(w) over the 24 permutations is 2080 = 1 · 4 · 13 · 40.
example : ∑ w : Equiv.Perm (Fin 4), 3 ^ inversions w = 2080 := by decide
example : 1 * (1 + 3) * (1 + 3 + 9) * (1 + 3 + 9 + 27) = 2080 := by norm_num

-- Over F_3, 36 of the 48 invertible 2 × 2 matrices have a nonzero lower-left entry,
-- and 12 are upper triangular.
example : (Finset.univ.filter (fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
    M.det ≠ 0 ∧ M 1 0 ≠ 0)).card = 36 := by decide
example : (Finset.univ.filter (fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
    M.det ≠ 0 ∧ M 1 0 = 0)).card = 12 := by decide

#print axioms bruhat_decomposition
#print axioms weyl_group_of_GL_is_symmetric_group
#print axioms card_bruhat_cell
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'permMatrix_apply'' depends on axioms: [propext, Classical.choice, Quot.sound]
'mul_permMatrix_apply'' depends on axioms: [propext, Classical.choice, Quot.sound]
'permMatrix_mul_apply'' depends on axioms: [propext, Classical.choice, Quot.sound]
'coe_permGL' depends on axioms: [propext, Classical.choice, Quot.sound]
'coe_permGL_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'det_ne_zero_GL' depends on axioms: [propext, Classical.choice, Quot.sound]
'upper_inv_GL' depends on axioms: [propext, Classical.choice, Quot.sound]
'mem_borel' depends on axioms: [propext, Classical.choice, Quot.sound]
'diag_ne_zero_of_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'rowOp_mul_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'mul_colOp_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'rowOp_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'colOp_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'rowOp_det' depends on axioms: [propext, Classical.choice, Quot.sound]
'colOp_det' depends on axioms: [propext, Classical.choice, Quot.sound]
'reduced_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'reduced_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'monomial_of_reduced' depends on axioms: [propext, Classical.choice, Quot.sound]
'bruhat_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'bruhat_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'mem_diagonalTorus_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'permGL_conj_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'permGL_mem_normalizer' depends on axioms: [propext, Classical.choice, Quot.sound]
'permGL_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'permGL_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'exists_ne_zero_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'monomial_of_mem_normalizer' depends on axioms: [propext, Classical.choice, Quot.sound]
'ncard_pattern' depends on axioms: [propext, Classical.choice, Quot.sound]
'ncard_GL_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'prod_patt_relation' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_cell_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'bruhat_decomposition' depends on axioms: [propext, Classical.choice, Quot.sound]
'weyl_group_of_GL_is_symmetric_group' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_bruhat_cell' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how big is the big cell of $`\mathrm{GL}_2(\mathbb{F}_5)`$? Change `(2, 3)` to `(2, 5)` in the first loop. Answer: $`\lvert B\rvert = 80`$, $`\lvert BsB\rvert = 400`$, total 480, and 6 flags.
> - Guess first: how many flags has $`\mathbb{F}_2^4`$, and how big is its largest cell? Add `(4, 2)` to the first loop. Answer: 24 cells adding to 20,160, the cell of 4321 has length 6 and 4,096 matrices, and there are 315 flags.
> - Guess first: how many different characters does the Weyl group make from $`t_1 t_2`$? Set `a = (1, 1, 0)`. Answer: the six images repeat in pairs, leaving 3 distinct lists, because the swap of the first two entries fixes this one.
> - Guess first: what happens if row reduction picks the **highest** nonzero entry? Change `max` to `min` in `cell`. Answer: the entries below the pivot are never cleared, because clearing them would add a higher row to a lower one, a move outside $`B`$; the leftover matrix is not a permutation pattern, and an assert stops the run.

---

## The usual mistake

> [!warning]
> **Reading $`BwB`$ as one copy of $`B`$, or as $`\lvert B\rvert^2`$ matrices.** A double coset is neither a group nor a single coset. In $`\mathrm{GL}_2(\mathbb{F}_3)`$ the cell $`BsB`$ holds 36 matrices, three copies of $`B`$, not 12. Many products $`b_1 s b_2`$ coincide: the cell is $`q^{\ell(w)}`$ copies of $`B`$, and taking every cell as $`\lvert B\rvert^2 = 64`$ in $`\mathrm{GL}_3(\mathbb{F}_2)`$ claims 384 matrices in a group of 168.
>
> - **Weyl group from too small a field.** Inside $`\mathrm{GL}_3(\mathbb{F}_2)`$ the torus is one matrix, so $`N(T)/T`$ comes out at 168, not 6. Read the Weyl group from the algebraic torus, or over a field with at least 3 elements.
> - **Length as any count of swaps.** 321 is one transposition, but it has 3 inversions. Giving it length 1 counts 15 flags instead of 21.
> - **Counting group members where flags are meant.** The q-count $`1 + 2 + 2 + 4 + 4 + 8 = 21`$ counts cosets of $`B`$; the matrices number $`21 \times 8 = 168`$.
> - **Forgetting the field.** Over the integers `[[5, 2], [2, 1]]` has determinant 1 and no cell, since its lower-left 2 is not $`\pm 1`$.

---

## Where you meet it in real life

- **Counting finite matrix groups.** $`\lvert \mathrm{GL}_n(\mathbb{F}_q)\rvert = \lvert B\rvert \sum_w q^{\ell(w)}`$. For $`n = 2`$ the $`q + 1`$ flags are the points of the projective line that PSL(2, q) shuffles in [Finite simple groups in outline](../../21-Algebraic%20and%20analytic%20number%20theory/10-Finite%20and%20Abelian%20Groups%20in%20Depth/06-finite-simple-groups-in-outline.md): 8 points for $`q = 7`$.
- **Finite groups of Lie type.** Every finite simple group of Lie type has a BN-pair, and its order, subgroups and characters are worked out cell by cell (Malle and Testerman, in Sources).
- **Numerical linear algebra.** Elimination writes every invertible matrix as lower triangular × permutation × upper triangular, with the permutation unique. That is the Bruhat decomposition with lower triangular matrices on the left. [LU with partial pivoting](../../16-Numerical%20analysis/03-Numerical%20Linear%20Algebra/02-lu-decomposition-and-pivoting.md) uses a close relative, $`PA = LU`$, to solve systems.
- **Schubert calculus.** Over $`\mathbb{C}`$ the cells $`BwB/B`$ are the Schubert cells of the flag variety. Their dimensions, the lengths, give its Betti numbers: 1, 2, 2, 1 in even degrees for $`n = 3`$. Intersections of their closures answer counting questions in enumerative geometry.
- **Representation theory.** The double cosets $`B\backslash G/B`$ index a basis of the Hecke algebra of $`\mathrm{GL}_n(\mathbb{F}_q)`$, which organises the representations that $`G/B`$ carries.

> **Say it back**
> The diagonal torus $`T`$ is kept in place by the monomial matrices, and dividing out $`T`$ leaves the permutations: the Weyl group of $`\mathrm{GL}_n`$ is $`S_n`$. Row reduction using only upper triangular moves on both sides clears any invertible matrix to one permutation matrix, and the ranks of lower-left blocks show the permutation is unique. So $`\mathrm{GL}_n(k)`$ is the disjoint union of the cells $`BwB`$. Over $`\mathbb{F}_q`$ a cell holds $`q^{\ell(w)}`$ copies of $`B`$, where $`\ell(w)`$ counts inversions. For $`\mathrm{GL}_2(\mathbb{F}_3)`$ that is 12 + 36 = 48, and for $`\mathrm{GL}_3(\mathbb{F}_2)`$ the 21 flags split 1 + 2 + 2 + 4 + 4 + 8.

---

## What this builds on

- [Borel subgroups](07-borel-subgroups-and-the-flag-variety.md): the subgroup $`B`$ and the flag variety $`G/B`$, which the cells cut into pieces.
- [Tori](06-tori-characters-and-cocharacters.md): the diagonal torus $`T`$ and its characters, on which the Weyl group acts.
- [Gaussian elimination](../../03-Algebra/05-Solving%20Systems/02-gaussian-elimination.md): the row moves that, restricted to $`B`$, prove the decomposition.
- [Permutations](../../03-Algebra/08-Groups/03-permutations-and-the-symmetric-group.md): the symmetric group $`S_n`$ and out-of-order pairs, here the length.
- [Finite simple groups in outline](../../21-Algebraic%20and%20analytic%20number%20theory/10-Finite%20and%20Abelian%20Groups%20in%20Depth/06-finite-simple-groups-in-outline.md): PSL(2, q) on the $`q + 1`$ points that are this card's flags for $`n = 2`$.

## Where this goes next

- [Root data](09-root-data-and-reductive-groups.md): the characters, the roots and the Weyl group's action, packaged into the data that classifies reductive groups.
- [Reductive groups and invariant theory](10-reductive-groups-and-invariant-theory.md): reductive groups acting on polynomials, the finitely generated ring of polynomials they leave fixed, and the invariants that tell closed orbits apart.
- [Root systems and Dynkin diagrams](../../23-Differential%20geometry%20and%20Lie%20groups/08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md): the Weyl group as a group of mirrors, for every root system.
- [Coxeter groups](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/11-coxeter-groups.md): groups generated by order-2 elements with given braid relations, of which $`S_n`$ with its adjacent swaps is the first example, and where length is defined in general.

How the closures of the cells fit together, which cell lies in the closure of which, is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Humphreys, James E. *Linear Algebraic Groups*. Graduate Texts in Mathematics 21, Springer, 1975. [doi:10.1007/978-1-4684-9443-3](https://doi.org/10.1007/978-1-4684-9443-3). Chapter X: the Bruhat decomposition (section 28) and Tits systems (section 29).
- Springer, T. A. *Linear Algebraic Groups*, 2nd ed. Birkhäuser, 1998. [doi:10.1007/978-0-8176-4840-4](https://doi.org/10.1007/978-0-8176-4840-4). Chapter 8: the Weyl group of a reductive group and Bruhat's lemma (section 8.3).
- Malle, Gunter, and Donna Testerman. *Linear Algebraic Groups and Finite Groups of Lie Type*. Cambridge University Press, 2011. [doi:10.1017/CBO9780511994777](https://doi.org/10.1017/CBO9780511994777). The chapter "BN-pairs and Bruhat decomposition": the axioms, Tits's theorem and the finite groups of Lie type.
