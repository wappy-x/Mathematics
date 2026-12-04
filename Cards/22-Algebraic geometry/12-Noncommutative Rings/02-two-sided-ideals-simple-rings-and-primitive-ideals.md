# Two-sided ideals and simple rings: a matrix ring over a field has no ideals but 0 and itself, and primitive ideals are the annihilators of simple modules

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Two-sided ideals and simple rings

---

## General Overview

Take the 2 by 2 matrices with rational entries, written $`M_2(\mathbb{Q})`$. Each one is a move of the plane: it sends a column vector (x, y) to a new one. Multiplying two matrices does one move after the other, so the order matters.

Collect the matrices that send the vector $`e_2 = (0, 1)`$ to zero. These are the matrices whose second column is 0. Doing any move *after* one of them still sends $`e_2`$ to zero, so the set absorbs multiplication from the left. It is a **left ideal**: closed under adding, and under multiplying on the left by anything.

It does not absorb multiplication from the right. The matrix `[[1, 0], [0, 0]]` is in the set. Multiply it on the right by `[[0, 1], [0, 0]]` and the product is `[[0, 1], [0, 0]]`, whose second column is (1, 0): it has left the set. A set that absorbs from both sides is a **two-sided ideal**. Two-sided ideals are exactly the sets a ring can collapse to zero and keep a working multiplication ([Ideals and quotient rings](../../03-Algebra/09-Rings%20and%20Fields/04-ideals-and-quotient-rings.md)).

Two-sided ideals of $`M_2(\mathbb{Q})`$ are scarce. The matrix $`N`$ = `[[0, 1], [0, 0]]` squares to zero, yet two products with it add up to the identity matrix. Any two-sided ideal containing $`N`$ therefore contains every matrix. The same happens for every nonzero matrix, so $`M_2(\mathbb{Q})`$ is a **simple ring**: its only two-sided ideals are 0 and the whole ring. Over the whole numbers the two-sided ideals of $`M_2(\mathbb{Z})`$ are exactly the matrices with entries in $`n\mathbb{Z}`$, one for each n.

The upper triangular matrices `[[a, b], [0, c]]`, written $`T_2(\mathbb{Q})`$, are not simple. They keep the x-axis in place and act on it by multiplying by a. The matrices that act on the x-axis as zero, those with a = 0, form a two-sided ideal. A **module** is a set of vectors that the ring acts on. The set of ring elements that act on a module as zero is its **annihilator**. The annihilator of a **simple module** (a module with no submodules except 0 and itself) is a **primitive ideal**. Primitive ideals are the noncommutative replacement for maximal ideals.

**A two-sided ideal of a matrix ring is a matrix of ideals, so matrices over a field have no ideals but 0 and themselves; primitive ideals are the annihilators of simple modules, and a primitive ring acts on its simple module as freely as a full matrix ring acts on its vectors.**

**What kind of fact this is:** simple, prime, semiprime and primitive are definitions; the ideal correspondence for matrix rings, primitive implies prime, and Jacobson's density theorem are theorems, proved on this card in Why it works.

### The picture: four conditions, each weaker than the last

```mermaid
flowchart LR
    S["simple<br/>example: M_2(Q)"] --> P["primitive<br/>has a faithful simple module"]
    P --> PR["prime<br/>aRb = 0 forces a = 0 or b = 0"]
    PR --> SP["semiprime<br/>aRa = 0 forces a = 0"]
    T["T_2(Q)<br/>N r N = 0 for every r"] -.->|"fails"| SP
```

Each arrow is an implication that always holds; the dotted arrow marks a ring that fails the weakest condition. The linear maps of an infinite-dimensional vector space form a primitive ring that is not simple: the maps with finite-dimensional image form a proper ideal. The integers $`\mathbb{Z}`$ are prime but not primitive, and the product ring $`\mathbb{Q} \times \mathbb{Q}`$ is semiprime but not prime. So no arrow reverses.

---

## The formula

Notation first, in words.

- $`R`$ is a ring with a 1, where $`ab`$ and $`ba`$ may differ ([Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md)). $`I`$ is a two-sided ideal of $`R`$.
- $`M_n(R)`$ is the ring of n by n matrices with entries in $`R`$. $`M_n(I)`$ is the matrices with every entry in $`I`$.
- The **matrix unit** $`E_{ij}`$ has a 1 in row i, column j, and 0 elsewhere. So $`N = E_{12}`$. For a matrix $`A`$, $`a_{jk}`$ is its entry in row j, column k.
- A **division ring** $`D`$ is a ring in which every nonzero element has an inverse on both sides. A field is a division ring where order does not matter.

The engine of the whole card is one identity. Multiplying on both sides by matrix units picks out one entry and moves it to any slot:

```math
E_{ij}\, A\, E_{kl} = a_{jk}\, E_{il}
```

**Read it aloud:** the unit on the left chooses the row the entry lands in, the unit on the right chooses the column, and the entry chosen is the one in row j, column k of A.

From it follows the ideal correspondence:

```math
\text{two-sided ideals of } M_n(R) \;=\; \{\, M_n(I) : I \text{ a two-sided ideal of } R \,\}
```

**Read it aloud:** every two-sided ideal of a matrix ring is the set of matrices whose entries all lie in one ideal of the entry ring.

Over a division ring the only ideals are 0 and $`D`$, so $`M_n(D)`$ is simple. The definitions that weaken simplicity are these, with $`aRb`$ meaning all products $`arb`$ for $`r`$ in $`R`$:

```math
\text{prime: } aRb = 0 \Rightarrow a = 0 \text{ or } b = 0 \qquad \text{semiprime: } aRa = 0 \Rightarrow a = 0 \qquad \mathrm{ann}(M) = \{\, r \in R : rm = 0 \text{ for all } m \in M \,\}
```

**Read it aloud:** a ring is prime when two nonzero elements can always be joined by a third into a nonzero product, semiprime when this holds for an element with itself, and the annihilator of a module is everything that acts on it as zero.

An ideal $`P`$ is **prime**, **semiprime** or **primitive** when the quotient $`R/P`$ is a prime, semiprime or primitive ring. A ring is **primitive** when it has a **faithful** simple module $`M`$: one whose annihilator is 0. So the primitive ideals are exactly the annihilators of simple modules. This card uses left modules throughout; a few rings are primitive on one side only.

Jacobson's density theorem says how a primitive ring acts. Let $`D = \mathrm{End}_R(M)`$, the maps of $`M`$ to itself that respect the action of $`R`$; Step 5 shows it is a division ring, so $`M`$ is a vector space over $`D`$. Then for every list $`x_1, \dots, x_n`$ that is independent over $`D`$ and every list of targets $`y_1, \dots, y_n`$ in $`M`$:

```math
\text{there is an } r \in R \text{ with } r x_1 = y_1, \; r x_2 = y_2, \; \dots, \; r x_n = y_n
```

**Read it aloud:** one ring element can send any finite independent list of vectors to any targets at all.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`I`$, $`I_1`$, $`I_2`$ | a ring with 1; a two-sided ideal of it, or two of them (Step 3) | $`\mathbb{Z}`$ and $`2\mathbb{Z}`$ | a bigger $`I`$ gives a bigger $`M_n(I)`$ |
| $`M_n(R)`$, $`M_n(I)`$ | n by n matrices over $`R`$; those with entries in $`I`$ | $`M_2(\mathbb{Z})`$, $`M_2(2\mathbb{Z})`$ | larger n, more one-sided ideals, same two-sided ones |
| $`E_{ij}`$, $`N`$ | matrix unit: 1 in row i, column j; $`N = E_{12}`$ squares to zero | $`N`$ = `[[0, 1], [0, 0]]` | — |
| $`A`$, $`a_{jk}`$, g | a matrix; its entry in row j, column k; the greatest common divisor of its entries | `[[6, 10], [0, 15]]`, $`a_{12} = 10`$, g = 1 | a bigger g, a smaller ideal $`M_2(g\mathbb{Z})`$ |
| $`K`$, $`P`$, $`L`$, $`L_W`$ | a two-sided ideal of $`M_n(R)`$; a prime or primitive ideal; a maximal left ideal; in the lemma, the left ideal of elements that kill W | $`M_2(2\mathbb{Z})`$; $`\mathrm{ann}(S_1)`$ | — |
| $`T_2(\mathbb{Q})`$ | upper triangular 2 by 2 rational matrices | `[[a, b], [0, c]]` | — |
| $`M`$, $`e_1`$, $`e_2`$ | a module; simple if its only submodules are 0 and itself; the vectors (1, 0) and (0, 1) | $`\mathbb{Q}^2`$ for $`M_2(\mathbb{Q})`$ | — |
| $`S_1`$, $`S_2`$ | the two simple modules of $`T_2(\mathbb{Q})`$: $`\mathbb{Q}`$, acted on by a, or by c | the x-axis; the plane modulo the x-axis | — |
| $`\mathrm{ann}(M)`$ | annihilator: elements acting on $`M`$ as zero | $`\mathrm{ann}(S_1)`$: all matrices with a = 0 | a bigger module, a smaller annihilator |
| $`D`$, $`\mathrm{End}_R(M)`$, $`\varphi`$ | a division ring; the maps $`\varphi`$ of $`M`$ that respect the action of $`R`$, a division ring by Schur's lemma | $`\mathbb{Q}`$; the scalars | — |
| $`J`$ | the intersection of the primitive ideals of $`T_2(\mathbb{Q})`$ | `[[0, b], [0, 0]]` | — |
| $`x_i`$, $`y_i`$, $`r`$, $`r_i`$, $`s_i`$ | vectors, targets, the element found; the proof's kill and steer steps | (1, 2), (3, 4) to (5, 6), (7, 8); $`r`$ = `[[-3, 4], [-4, 5]]` | — |

### When it holds

- **The ring has a 1.** The matrix-unit trick needs entries equal to 1. In a ring where every product is zero, every additive subgroup is an ideal and nothing above applies.
- **The ideal of $`R`$ is two-sided.** For a left ideal $`L`$ of $`R`$, the set $`M_n(L)`$ absorbs from the left only. Over $`\mathbb{Z}`$ the two notions agree, which hides the point.
- **One side at a time for modules.** Primitive means "has a faithful simple left module" on this card. Some rings have one on the left and none on the right.
- **The module in density is simple.** $`T_2(\mathbb{Q})`$ acts faithfully on $`\mathbb{Q}^2`$, which is not simple: the x-axis is a submodule. No upper triangular matrix sends $`e_1 = (1, 0)`$ to $`e_2`$.
- **The vectors in density are independent over $`D`$.** With $`x_2 = 2x_1`$, every $`r`$ sends $`x_2`$ to $`2 r x_1`$, and the target cannot be chosen freely.

---

## Why it works

### Step 0: matrix units move one entry anywhere

The identity $`E_{ij} A E_{kl} = a_{jk} E_{il}`$ is two row-and-column selections. $`A E_{kl}`$ keeps only column k of A and moves it to column l. $`E_{ij}`$ on the left keeps only row j of that and moves it to row i. One entry survives, $`a_{jk}`$, in slot (i, l).

So a two-sided ideal that holds a matrix also holds each of its entries, placed alone in any slot. That one fact decides everything about ideals of matrix rings.

For A = `[[6, 10], [0, 15]]` in $`M_2(\mathbb{Z})`$: $`E_{11}AE_{11} = 6E_{11}`$, $`E_{11}AE_{21} = 10E_{11}`$ and $`E_{12}AE_{21} = 15E_{11}`$.

### Step 1: every two-sided ideal of a matrix ring is $`M_n(I)`$

Let $`K`$ be a two-sided ideal of $`M_n(R)`$. Let $`I`$ be the set of all entries of all members of $`K`$. Step 0 puts each such entry x into $`K`$ as $`xE_{11}`$, and back again into any slot.

<details>
<summary>Detailed proof: K equals M_n(I), and I is an ideal of R</summary>

By Step 0, x is an entry of a member of $`K`$ exactly when $`xE_{11}`$ lies in $`K`$. So $`I = \{\, x \in R : xE_{11} \in K \,\}`$.

$`I`$ is an ideal of $`R`$. It is closed under subtraction because $`K`$ is. For r in R, $`(rx)E_{11} = (rE_{11})(xE_{11})`$ and $`(xr)E_{11} = (xE_{11})(rE_{11})`$, both in $`K`$.

$`K \subseteq M_n(I)`$, since every entry of a member of $`K`$ is in $`I`$ by definition.

$`M_n(I) \subseteq K`$. For x in I, $`xE_{il} = E_{i1}(xE_{11})E_{1l}`$ lies in $`K`$. A matrix in $`M_n(I)`$ is a sum of such pieces, one per slot.

Conversely $`M_n(I)`$ is a two-sided ideal for every two-sided ideal $`I`$: each entry of a product $`BC`$ with C in $`M_n(I)`$ is a sum of terms $`b\,c`$ with c in I, which stay in I, and likewise on the other side.

</details>

In $`M_2(\mathbb{Z})`$ the ideals of $`\mathbb{Z}`$ are the $`n\mathbb{Z}`$, so the two-sided ideals are the $`M_2(n\mathbb{Z})`$, and the one generated by a matrix is $`M_2(g\mathbb{Z})`$ with g the greatest common divisor of its entries. For A above, g = 1: since 6 + 10 − 15 = 1, adding the three products of Step 0 gives $`E_{11}`$, and $`E_{11} + E_{21}E_{11}E_{12}`$ is the identity. A matrix of determinant 90 generates the whole ring.

### Step 2: over a division ring, simple, yet full of one-sided ideals

A division ring $`D`$ has only the ideals 0 and $`D`$: a nonzero element times its inverse is 1, and an ideal holding 1 holds everything. By Step 1, $`M_n(D)`$ has only 0 and the whole ring. It is simple.

The left ideals are many. For each subspace V of $`D^n`$, the matrices sending all of V to zero form a left ideal, and every left ideal of $`M_n(D)`$ arises this way. In $`M_2(\mathbb{Q})`$ there is one for each line through the origin: infinitely many. The check counts them over the three-element field $`\mathbb{F}_3`$, where the plane has four lines: 6 left ideals (0, four of them, the whole ring), and 2 two-sided ones.

### Step 3: prime and semiprime, the noncommutative domain conditions

For a commutative ring, prime means "no zero divisors", a domain. In a matrix ring, zero divisors are everywhere: $`N \cdot N = 0`$. The definition that survives inserts a third element: $`aRb = 0`$ must force a = 0 or b = 0.

$`M_2(\mathbb{Q})`$ is prime even though $`N^2 = 0`$: the product $`N E_{21} N`$ is $`N`$, not zero. In $`T_2(\mathbb{Q})`$, the product $`N r N`$ is zero for every upper triangular r, because r has no lower-left entry to carry the 1 back. So $`T_2(\mathbb{Q})`$ is not even semiprime.

For ideals, $`P`$ is prime when $`I_1 I_2 \subseteq P`$ forces $`I_1 \subseteq P`$ or $`I_2 \subseteq P`$, for two-sided ideals $`I_1`$ and $`I_2`$. This is the same as $`R/P`$ being a prime ring.

### Step 4: simple implies primitive implies prime

**Simple implies primitive.** A ring with 1 has a maximal left ideal $`L`$, so $`R/L`$ is a simple module. Its annihilator is a two-sided ideal that misses 1, so in a simple ring it is 0. The module is faithful. For $`M_2(\mathbb{Q})`$ it is the column vectors $`\mathbb{Q}^2`$.

**Primitive implies prime.** Let $`M`$ be faithful and simple, and $`aRb = 0`$ with $`b \neq 0`$. Faithful means $`bM \neq 0`$. The set $`RbM`$ is a nonzero submodule, so it is all of $`M`$. Then $`aM = aRbM = 0`$, and faithful forces a = 0.

**Prime does not imply primitive.** $`\mathbb{Z}`$ is prime. Its simple modules are the $`\mathbb{Z}/p`$ for primes p, and each has annihilator $`p\mathbb{Z} \neq 0`$. No simple module is faithful. For a commutative ring, the primitive ideals are exactly the maximal ideals.

**The primitive ideals of $`T_2(\mathbb{Q})`$.** The x-axis is a simple module $`S_1`$, on which `[[a, b], [0, c]]` acts as a. The plane modulo the x-axis is $`S_2`$, acted on by c. Their annihilators are the matrices with a = 0 and those with c = 0. These are the two primitive ideals, and both are prime. Their intersection is $`J`$ = `[[0, b], [0, 0]]`, with $`J^2 = 0`$. The intersection of all primitive ideals is the **Jacobson radical** ([The Jacobson radical](07-jacobson-radical.md)), so $`J`$ is the radical of the shelf's house example.

The check finds the same picture over $`\mathbb{F}_3`$ by brute force. Of the 28 subspaces of the three-coordinate space, 5 are two-sided ideals of $`T_2(\mathbb{F}_3)`$, with sizes 1, 3, 9, 9 and 27. Testing every pair of ideals, the prime ones are exactly the two annihilators.

### Step 5: Schur's lemma makes the scalars a division ring

Let $`M`$ be simple and $`\varphi`$ a nonzero map of $`M`$ that respects the action of R. Its kernel and image are submodules. The kernel is not M, so it is 0; the image is not 0, so it is M. So $`\varphi`$ is invertible, and $`D = \mathrm{End}_R(M)`$ is a division ring.

For $`\mathbb{Q}^2`$ under $`M_2(\mathbb{Q})`$, $`D`$ is the scalars: a matrix commuting with every matrix is a multiple of the identity. Over $`\mathbb{F}_3`$ the check finds exactly 3 such matrices, the scalars 0, 1 and 2.

### Step 6: the density theorem

The proof rests on one lemma. If V is a finite-dimensional D-subspace of $`M`$ and x is outside V, some r kills all of V but not x.

Given the lemma, density is assembly. For each i, find $`r_i`$ that kills every $`x_j`$ with j ≠ i but not $`x_i`$. Then $`r_i x_i \neq 0`$ generates the simple module M, so some $`s_i`$ sends it to $`y_i`$. The sum $`r = s_1 r_1 + \dots + s_n r_n`$ does every job at once.

On $`\mathbb{Q}^2`$ with $`x_1 = (1, 2)`$ and $`x_2 = (3, 4)`$: $`r_1`$ = `[[4, -3], [0, 0]]` kills $`x_2`$ and sends $`x_1`$ to (−2, 0). Then $`s_1`$ = `[[-5/2, 0], [-3, 0]]` sends (−2, 0) to (5, 6). Likewise $`r_2`$ = `[[2, -1], [0, 0]]` and $`s_2`$ = `[[7/2, 0], [4, 0]]` handle $`x_2`$. The sum is `[[-3, 4], [-4, 5]]`.

<details>
<summary>Detailed proof of the lemma, by induction on the dimension of V</summary>

If V = 0, take r = 1, since x ≠ 0.

Otherwise write V = W + Dy, with W of one dimension less and y outside W. Let $`L_W`$ be the set of r that kill W; it is a left ideal. By induction, for any z outside W some member of $`L_W`$ does not kill z, so $`L_W z`$ is a nonzero submodule, hence all of M. In particular $`L_W y = M`$.

Suppose, against the claim, that every member of $`L_W`$ killing y also kills x. Define $`\varphi(ay) = ax`$ for a in $`L_W`$. It is well defined: if ay = 0, then a kills W and y, so it kills x. It is defined on all of $`L_W y = M`$, and it respects the action of R, since $`L_W`$ is a left ideal. So $`\varphi`$ lies in D.

Now for every a in $`L_W`$,

$`\displaystyle a\,(x - \varphi(y)) = ax - \varphi(ay) = 0.`$

So all of $`L_W`$ kills $`x - \varphi(y)`$, and by induction $`x - \varphi(y)`$ lies in W. Then $`x \in W + Dy = V`$, a contradiction.

</details>

### Step 7: what density gives

If $`M`$ has finite dimension n over $`D`$, take a basis as the $`x_i`$. Density says R reaches every D-linear map of M, and faithful says it reaches each one once. So R is the full ring of D-linear maps of M: an n by n matrix ring over a division ring. That is the step from "primitive" to the matrix rings of [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| left ideal leaks | `[[1, 0], [0, 0]]` times `[[0, 1], [0, 0]]` | `[[0, 1], [0, 0]]`, second column (1, 0) |
| nilpotent generator | $`E_{21}N + NE_{21}`$ with $`N^2 = 0`$ | **identity** |
| entries of A = `[[6, 10], [0, 15]]` | $`E_{11}AE_{11}`$, $`E_{11}AE_{21}`$, $`E_{12}AE_{21}`$ | 6, 10, 15 times $`E_{11}`$ |
| combine | 6 + 10 − 15 | 1, so $`E_{11}`$, then the identity |
| index of the ideals of A | two-sided; left $`M_2(\mathbb{Z})A`$ | **1**; 8100 = $`90^2`$ |
| B = `[[4, 6], [10, 0]]` | gcd of entries 2, index $`2^4`$ | 16: the ideal $`M_2(2\mathbb{Z})`$ |
| ideals over $`\mathbb{F}_3`$ | test all 212 subspaces of $`M_2`$, all 28 of $`T_2`$ | 6 left (sizes 1, 9, 9, 9, 9, 81) and 2 two-sided; 5 two-sided |
| prime ideals of $`T_2(\mathbb{F}_3)`$ | test every pair of ideals | the two annihilators, size 9 each |
| proof's recipe | $`r_1`$ sends (1, 2) to (−2, 0), $`r_2`$ sends (3, 4) to (2, 0); steer each | $`s_1 r_1 + s_2 r_2`$ |
| density target | $`Y X^{-1}`$ with det X = −2; X has columns $`x_i`$, Y has columns $`y_i`$ | **`[[-3, 4], [-4, 5]]`** |
| check | $`r(1, 2)`$ and $`r(3, 4)`$ | (5, 6) and (7, 8) |

A determinant of 90 does not stop A from generating every matrix as a two-sided ideal, while as a left ideal it fills only one part in 8100. And the single matrix `[[-3, 4], [-4, 5]]` steers two independent vectors to two chosen targets, as density promises.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Left ideal taken as two-sided | `[[1, 0], [0, 0]]` times `[[0, 1], [0, 0]]` leaves the set | Right multiplication can move the zero column |
| Determinant used as an ideal test | det 90, yet the two-sided ideal has index 1; the left ideal has 8100 | Two-sided ideals see entries, not determinants |
| Density with $`x_2 = 2x_1`$ | $`r x_2`$ forced to (10, 12); 0 integer matrices with entries −5 to 5 hit (7, 8) | The vectors must be independent over $`D`$ |
| Density on a module that is not simple | 0 upper triangular r (entries −5 to 5) with $`r e_1 = e_2`$; none exists, since $`r e_1 = (a, 0)`$ | $`\mathbb{Q}^2`$ is faithful for $`T_2(\mathbb{Q})`$ but not simple |

The code prints all four.

---

## Code, from first principles, and it actually runs

The script uses exact integers and fractions only. Each result is reached by at least two roads that share no arithmetic. The ideal generated by A is found by the explicit matrix-unit combination and, separately, by Hermite reduction (row reduction that keeps integer entries) of all 16 products $`E_{ij} A E_{kl}`$ as a lattice in $`\mathbb{Z}^4`$. Simplicity, the left ideals, the five ideals of $`T_2`$ and its prime ideals are found by brute force over $`\mathbb{F}_3`$, testing every subspace. The density element is found three ways: by inverting a matrix, by the proof's recipe, and by searching all integer matrices with entries from −5 to 5.

### Python

```python
# Two-sided ideals, simple rings and primitive ideals -- the check behind the card.
# Standard library only; Fraction is exact rational arithmetic, nothing more.
# Matrices are 2 by 2 lists of rows.  Exact over Q and Z, brute force over F_3.
from fractions import Fraction as Fr
from itertools import product

def mul(A, B, p=0):
    C = [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
    return [[x % p for x in row] for row in C] if p else C

def add(*Ms):
    return [[sum(M[i][j] for M in Ms) for j in range(2)] for i in range(2)]

def sc(c, A):
    return [[c * x for x in row] for row in A]

def E(i, j):                                     # matrix unit: 1 in row i, column j
    return [[int((r, s) == (i, j)) for s in (1, 2)] for r in (1, 2)]

def app(A, v):
    return tuple(A[i][0] * v[0] + A[i][1] * v[1] for i in range(2))

def yn(claim):
    return "yes" if claim else "no"

def lattice_index(vecs):                         # Hermite reduction over Z: index of the span in Z^4
    rows, idx = [list(v) for v in vecs], 1
    for c in range(4):
        while True:
            nz = [r for r in rows if r[c] != 0]
            if not nz:
                return 0
            piv = min(nz, key=lambda r: abs(r[c]))
            others = [r for r in nz if r is not piv]
            if not others:
                break
            for r in others:
                q = r[c] // piv[c]
                for k in range(4):
                    r[k] -= q * piv[k]
        idx *= abs(piv[c])
        rows = [r for r in rows if r is not piv]
    return idx

flat = lambda A: A[0] + A[1]
I2, N = [[1, 0], [0, 1]], E(1, 2)
print("1. A left ideal of M_2(Q) that is not two-sided")
P = mul(E(1, 1), E(1, 2))
print(f"   E11 has second column 0; E11 * E12 = {P}, second column {[P[0][1], P[1][1]]}: outside")
print(f"   N = E12 squares to {mul(N, N)}, yet E21*N + N*E21 = {add(mul(E(2, 1), N), mul(N, E(2, 1)))}")
A, B = [[6, 10], [0, 15]], [[4, 6], [10, 0]]
print("2. Two-sided ideals of M_2(Z)")
e11 = add(mul(mul(E(1, 1), A), E(1, 1)), mul(mul(E(1, 1), A), E(2, 1)), sc(-1, mul(mul(E(1, 2), A), E(2, 1))))
one = add(e11, mul(mul(E(2, 1), e11), E(1, 2)))
print(f"   A = {A}, det {A[0][0]*A[1][1]-A[0][1]*A[1][0]}; E11AE11 = {mul(mul(E(1,1),A),E(1,1))[0][0]}E11, "
      f"E11AE21 = {mul(mul(E(1,1),A),E(2,1))[0][0]}E11, E12AE21 = {mul(mul(E(1,2),A),E(2,1))[0][0]}E11")
print(f"   6 + 10 - 15 gives {e11}; adding E21(that)E12 gives {one}")
units = [E(i, j) for i in (1, 2) for j in (1, 2)]
two_A = lattice_index([flat(mul(mul(X, A), Y)) for X in units for Y in units])
left_A = lattice_index([flat(mul(X, A)) for X in units])
two_B = lattice_index([flat(mul(mul(X, B), Y)) for X in units for Y in units])
print(f"   index in M_2(Z) of the two-sided ideal of A: {two_A}; of the left ideal M_2(Z)A: {left_A}")
print(f"   B = {B}: entries' gcd 2, two-sided ideal index {two_B} = 2^4, so it is M_2(2Z)")
print("3. Brute force over F_3: every subspace tested")
def subspaces(d, p=3):          # every subspace of F_p^d for d <= 4: the spans of at most two
    allv = list(product(range(p), repeat=d))    # vectors, and the vectors at right angles to each
    small = {frozenset(tuple(sum(c * g[t] for c, g in zip(cs, gens)) % p for t in range(d))
                       for cs in product(range(p), repeat=k))
             for k in range(3) for gens in product(allv, repeat=k)}
    dot = lambda u, v: sum(a * b for a, b in zip(u, v)) % p
    return small | {frozenset(v for v in allv if all(dot(v, w) == 0 for w in s)) for s in small}
def to_mat(v, tri):
    return [[v[0], v[1]], [0, v[2]]] if tri else [[v[0], v[1]], [v[2], v[3]]]
def ideals(tri):
    d = 3 if tri else 4
    ring = [to_mat(v, tri) for v in product(range(3), repeat=d)]
    key = lambda M: tuple(M[0][:]) + ((M[1][1],) if tri else tuple(M[1]))
    res = {"left": [], "two-sided": []}
    S_all = subspaces(d)
    for S in S_all:
        Ms = [to_mat(v, tri) for v in S]
        lft = all(key(mul(r, m, 3)) in S for r in ring for m in Ms)
        rgt = all(key(mul(m, r, 3)) in S for r in ring for m in Ms)
        res["left"] += [S] * lft
        res["two-sided"] += [S] * (lft and rgt)
    return res, ring, len(S_all)
M2, ringM, nM = ideals(False)
T2, ringT, nT = ideals(True)
print(f"   M_2(F_3): {nM} subspaces, {len(M2['left'])} left ideals, sizes {sorted(len(s) for s in M2['left'])}, "
      f"{len(M2['two-sided'])} two-sided, sizes {sorted(len(s) for s in M2['two-sided'])}")
print(f"   T_2(F_3): {nT} subspaces, {len(T2['two-sided'])} two-sided ideals, sizes {sorted(len(s) for s in T2['two-sided'])}")
nz = [r for r in ringM if r != [[0, 0], [0, 0]]]
comm = [r for r in ringM if all(mul(r, u, 3) == mul(u, r, 3) for u in ringM)]
prime_M = all(any(mul(mul(a, r, 3), b, 3) != [[0, 0], [0, 0]] for r in ringM) for a in nz for b in nz)
semi_T = all(mul(mul(N, r, 3), N, 3) == [[0, 0], [0, 0]] for r in ringT)
print(f"   matrices commuting with all of M_2(F_3): {len(comm)}, the scalars {[c[0][0] for c in comm]}")
print(f"   M_2(F_3) prime (aRb = 0 forces a or b = 0): {yn(prime_M)}; in T_2, N r N = 0 for all r: {yn(semi_T)}")
ann1 = frozenset((0, b, c) for b in range(3) for c in range(3))    # T acts on S1 = Q by a
ann2 = frozenset((a, b, 0) for a in range(3) for b in range(3))    # T acts on S2 = Q by c
def prod_in(X, Y, P):
    return all((lambda m: (m[0][0], m[0][1], m[1][1]))(mul(to_mat(x, 1), to_mat(y, 1), 3)) in P for x in X for y in Y)
TI = T2["two-sided"]
primes = [P for P in TI if len(P) < 27 and all(X <= P or Y <= P for X in TI for Y in TI if prod_in(X, Y, P))]
print(f"   prime ideals of T_2(F_3): sizes {sorted(len(P) for P in primes)}; "
      f"they are ann(S1), ann(S2): {yn(set(primes) == {ann1, ann2})}")
print(f"   ann(S1) meet ann(S2) = {sorted(ann1 & ann2)}, the radical J of matrices [[0, b], [0, 0]]")
print("4. Density in M_2(Q) acting on Q^2")
x1, x2, y1, y2 = (1, 2), (3, 4), (5, 6), (7, 8)
det = Fr(x1[0] * x2[1] - x2[0] * x1[1])
Xinv = [[x2[1] / det, -x2[0] / det], [-x1[1] / det, x1[0] / det]]
r_inv = mul([[y1[0], y2[0]], [y1[1], y2[1]]], Xinv)
show = lambda M: "[[{}, {}], [{}, {}]]".format(*M[0], *M[1])
r_rec = [[0, 0], [0, 0]]
for i, (xs, ys) in enumerate([([x1, x2], [y1, y2]), ([x2, x1], [y2, y1])]):
    ri = [[xs[1][1], -xs[1][0]], [0, 0]]         # the proof: kill the other vector, then steer
    si = [[ys[0][0] / Fr(app(ri, xs[0])[0]), 0], [ys[0][1] / Fr(app(ri, xs[0])[0]), 0]]
    r_rec = add(r_rec, mul(si, ri))
    print(f"   recipe {i + 1}: r{i + 1} = {show(ri)} kills {xs[1]}, sends {xs[0]} to {app(ri, xs[0])}; "
          f"s{i + 1} = {show(si)} sends that to {ys[0]}")
rng = range(-5, 6)
hits = [M for M in ([[a, b], [c, d]] for a, b, c, d in product(rng, repeat=4)) if app(M, x1) == y1 and app(M, x2) == y2]
print(f"   det X = {det}; Y X^-1 = {show(r_inv)}; the proof's recipe = {show(r_rec)}; integer search finds {len(hits)}: {show(hits[0])}")
print(f"   check: r(1,2) = {app(hits[0], x1)}, r(3,4) = {app(hits[0], x2)}")
dep = [M for M in ([[a, b], [c, d]] for a, b, c, d in product(rng, repeat=4)) if app(M, x1) == y1 and app(M, (2, 4)) == y2]
tri = [M for M in ([[a, b], [0, d]] for a, b, d in product(rng, repeat=3)) if app(M, (1, 0)) == (0, 1)]
print(f"   x2 = (2,4) = 2 x1: r x2 is forced to {tuple(2 * v for v in y1)}; matrices hitting (7, 8): {len(dep)}")
print(f"   T_2(Q) on Q^2 (faithful, not simple): upper triangular r with r e1 = e2: {len(tri)}")
assert one == I2 and two_A == 1 and left_A == 8100 and two_B == 16
assert len(M2["left"]) == 6 and len(M2["two-sided"]) == 2 and len(TI) == 5
assert nM == 212 and nT == 28 and len(comm) == 3 and prime_M and semi_T and set(primes) == {ann1, ann2}
assert r_inv == r_rec and hits == [[[-3, 4], [-4, 5]]] and r_inv == hits[0]
assert dep == [] and tri == []
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
1. A left ideal of M_2(Q) that is not two-sided
   E11 has second column 0; E11 * E12 = [[0, 1], [0, 0]], second column [1, 0]: outside
   N = E12 squares to [[0, 0], [0, 0]], yet E21*N + N*E21 = [[1, 0], [0, 1]]
2. Two-sided ideals of M_2(Z)
   A = [[6, 10], [0, 15]], det 90; E11AE11 = 6E11, E11AE21 = 10E11, E12AE21 = 15E11
   6 + 10 - 15 gives [[1, 0], [0, 0]]; adding E21(that)E12 gives [[1, 0], [0, 1]]
   index in M_2(Z) of the two-sided ideal of A: 1; of the left ideal M_2(Z)A: 8100
   B = [[4, 6], [10, 0]]: entries' gcd 2, two-sided ideal index 16 = 2^4, so it is M_2(2Z)
3. Brute force over F_3: every subspace tested
   M_2(F_3): 212 subspaces, 6 left ideals, sizes [1, 9, 9, 9, 9, 81], 2 two-sided, sizes [1, 81]
   T_2(F_3): 28 subspaces, 5 two-sided ideals, sizes [1, 3, 9, 9, 27]
   matrices commuting with all of M_2(F_3): 3, the scalars [0, 1, 2]
   M_2(F_3) prime (aRb = 0 forces a or b = 0): yes; in T_2, N r N = 0 for all r: yes
   prime ideals of T_2(F_3): sizes [9, 9]; they are ann(S1), ann(S2): yes
   ann(S1) meet ann(S2) = [(0, 0, 0), (0, 1, 0), (0, 2, 0)], the radical J of matrices [[0, b], [0, 0]]
4. Density in M_2(Q) acting on Q^2
   recipe 1: r1 = [[4, -3], [0, 0]] kills (3, 4), sends (1, 2) to (-2, 0); s1 = [[-5/2, 0], [-3, 0]] sends that to (5, 6)
   recipe 2: r2 = [[2, -1], [0, 0]] kills (1, 2), sends (3, 4) to (2, 0); s2 = [[7/2, 0], [4, 0]] sends that to (7, 8)
   det X = -2; Y X^-1 = [[-3, 4], [-4, 5]]; the proof's recipe = [[-3, 4], [-4, 5]]; integer search finds 1: [[-3, 4], [-4, 5]]
   check: r(1,2) = (5, 6), r(3,4) = (7, 8)
   x2 = (2,4) = 2 x1: r x2 is forced to (10, 12); matrices hitting (7, 8): 0
   T_2(Q) on Q^2 (faithful, not simple): upper triangular r with r e1 = e2: 0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Two-sided ideals, simple rings and primitive ideals -- the same check as the Python,
// in Rust.  No crates.  Matrices are 2 by 2 arrays of rows.  Exact over Q and Z, brute
// force over F_3, where a subspace is a 128-bit mask of its members' base-3 codes.
type M = [[i64; 2]; 2];

#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr { n: i128, d: i128 }                   // a fraction in lowest terms, d > 0
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr { n: n / g, d: d / g } }
fn fadd(a: Fr, b: Fr) -> Fr {
    fr(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap())
}
fn fmul(a: Fr, b: Fr) -> Fr { fr(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
type Q = [[Fr; 2]; 2];
fn qmul(a: &Q, b: &Q) -> Q {
    let mut c = [[fr(0, 1); 2]; 2]; for i in 0..2 { for j in 0..2 { for k in 0..2 { c[i][j] = fadd(c[i][j], fmul(a[i][k], b[k][j])) } } }
    c
}
fn show(m: &Q) -> String {
    let s = |x: Fr| if x.d == 1 { format!("{}", x.n) } else { format!("{}/{}", x.n, x.d) };
    format!("[[{}, {}], [{}, {}]]", s(m[0][0]), s(m[0][1]), s(m[1][0]), s(m[1][1]))
}

fn mul(a: &M, b: &M, p: i64) -> M {
    let mut c = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j];
        if p > 0 { c[i][j] = c[i][j].rem_euclid(p) } } }
    c
}
fn add(ms: &[M]) -> M {
    let mut c = [[0; 2]; 2]; for m in ms { for i in 0..2 { for j in 0..2 { c[i][j] += m[i][j] } } }; c
}
fn e(i: usize, j: usize) -> M { let mut m = [[0; 2]; 2]; m[i - 1][j - 1] = 1; m }   // matrix unit
fn app(a: &M, v: (i64, i64)) -> (i64, i64) { (a[0][0] * v.0 + a[0][1] * v.1, a[1][0] * v.0 + a[1][1] * v.1) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn flat(a: &M) -> Vec<i64> { vec![a[0][0], a[0][1], a[1][0], a[1][1]] }

fn lattice_index(vecs: Vec<Vec<i64>>) -> i64 {   // Hermite reduction over Z: index of the span in Z^4
    let (mut rows, mut idx) = (vecs, 1);
    for c in 0..4 {
        loop {
            let nz: Vec<usize> = (0..rows.len()).filter(|&r| rows[r][c] != 0).collect();
            if nz.is_empty() { return 0 }
            let piv = *nz.iter().min_by_key(|&&r| rows[r][c].abs()).unwrap();
            if nz.len() == 1 { idx *= rows[piv][c].abs(); rows.remove(piv); break }
            for &r in &nz { if r != piv {
                let q = rows[r][c] / rows[piv][c];
                for k in 0..4 { rows[r][k] -= q * rows[piv][k] } } }
        }
    }
    idx
}

fn vec_of(code: usize, d: usize) -> Vec<i64> { (0..d).map(|t| ((code / 3usize.pow((d - 1 - t) as u32)) % 3) as i64).collect() }
fn code_of(v: &[i64]) -> usize { v.iter().fold(0, |acc, &x| acc * 3 + x as usize) }
fn subspaces(d: usize) -> Vec<u128> {            // spans of at most two vectors, and their right-angle sets
    let n = 3usize.pow(d as u32);
    let mut small: Vec<u128> = vec![1];
    for g in 0..n { for h in 0..n {
        let (a, b) = (vec_of(g, d), vec_of(h, d));
        let mut s = 0u128;
        for c1 in 0..3 { for c2 in 0..3 {
            let v: Vec<i64> = (0..d).map(|t| (c1 * a[t] + c2 * b[t]) % 3).collect();
            s |= 1u128 << code_of(&v) } }
        if !small.contains(&s) { small.push(s) } } }
    let mut all = small.clone();
    for &s in &small {
        let mut perp = 0u128;
        for v in 0..n { if (0..n).all(|w| s >> w & 1 == 0 ||
            (0..d).map(|t| vec_of(v, d)[t] * vec_of(w, d)[t]).sum::<i64>() % 3 == 0) { perp |= 1u128 << v } }
        if !all.contains(&perp) { all.push(perp) } }
    all
}
fn to_mat(v: &[i64], tri: bool) -> M { if tri { [[v[0], v[1]], [0, v[2]]] } else { [[v[0], v[1]], [v[2], v[3]]] } }
fn key(m: &M, tri: bool) -> usize { if tri { code_of(&[m[0][0], m[0][1], m[1][1]]) } else { code_of(&flat(m)) } }
fn ideals(tri: bool) -> (Vec<u128>, Vec<u128>, Vec<M>, usize) {
    let d = if tri { 3 } else { 4 };
    let ring: Vec<M> = (0..3usize.pow(d as u32)).map(|c| to_mat(&vec_of(c, d), tri)).collect();
    let all = subspaces(d);
    let (mut left, mut two) = (vec![], vec![]);
    for &s in &all {
        let ms: Vec<&M> = (0..ring.len()).filter(|&c| s >> c & 1 == 1).map(|c| &ring[c]).collect();
        let lft = ring.iter().all(|r| ms.iter().all(|m| s >> key(&mul(r, m, 3), tri) & 1 == 1));
        let rgt = ring.iter().all(|r| ms.iter().all(|m| s >> key(&mul(m, r, 3), tri) & 1 == 1));
        if lft { left.push(s) }
        if lft && rgt { two.push(s) }
    }
    (left, two, ring, all.len())
}
fn sizes(v: &[u128]) -> Vec<u32> { let mut s: Vec<u32> = v.iter().map(|x| x.count_ones()).collect(); s.sort(); s }

fn main() {
    let (i2, n, z) = ([[1, 0], [0, 1]], e(1, 2), [[0i64; 2]; 2]);
    println!("1. A left ideal of M_2(Q) that is not two-sided");
    let p = mul(&e(1, 1), &e(1, 2), 0);
    println!("   E11 has second column 0; E11 * E12 = {:?}, second column {:?}: outside", p, [p[0][1], p[1][1]]);
    println!("   N = E12 squares to {:?}, yet E21*N + N*E21 = {:?}", mul(&n, &n, 0), add(&[mul(&e(2, 1), &n, 0), mul(&n, &e(2, 1), 0)]));
    let (a, b): (M, M) = ([[6, 10], [0, 15]], [[4, 6], [10, 0]]);
    println!("2. Two-sided ideals of M_2(Z)");
    let xay = |x: M, y: M| mul(&mul(&x, &a, 0), &y, 0);
    let neg = |m: M| [[-m[0][0], -m[0][1]], [-m[1][0], -m[1][1]]];
    let e11 = add(&[xay(e(1, 1), e(1, 1)), xay(e(1, 1), e(2, 1)), neg(xay(e(1, 2), e(2, 1)))]);
    let one = add(&[e11, mul(&mul(&e(2, 1), &e11, 0), &e(1, 2), 0)]);
    println!("   A = {:?}, det {}; E11AE11 = {}E11, E11AE21 = {}E11, E12AE21 = {}E11", a, a[0][0] * a[1][1] - a[0][1] * a[1][0],
             xay(e(1, 1), e(1, 1))[0][0], xay(e(1, 1), e(2, 1))[0][0], xay(e(1, 2), e(2, 1))[0][0]);
    println!("   6 + 10 - 15 gives {:?}; adding E21(that)E12 gives {:?}", e11, one);
    let units: Vec<M> = vec![e(1, 1), e(1, 2), e(2, 1), e(2, 2)];
    let two_sided = |c: &M| { let mut v = vec![]; for x in &units { for y in &units { v.push(flat(&mul(&mul(x, c, 0), y, 0))) } }; lattice_index(v) };
    let (two_a, two_b) = (two_sided(&a), two_sided(&b));
    let left_a = lattice_index(units.iter().map(|x| flat(&mul(x, &a, 0))).collect());
    println!("   index in M_2(Z) of the two-sided ideal of A: {}; of the left ideal M_2(Z)A: {}", two_a, left_a);
    println!("   B = {:?}: entries' gcd 2, two-sided ideal index {} = 2^4, so it is M_2(2Z)", b, two_b);
    println!("3. Brute force over F_3: every subspace tested");
    let (m2_left, m2_two, ring_m, n_m) = ideals(false);
    let (_, t2_two, ring_t, n_t) = ideals(true);
    println!("   M_2(F_3): {} subspaces, {} left ideals, sizes {:?}, {} two-sided, sizes {:?}", n_m, m2_left.len(),
             sizes(&m2_left), m2_two.len(), sizes(&m2_two));
    println!("   T_2(F_3): {} subspaces, {} two-sided ideals, sizes {:?}", n_t, t2_two.len(), sizes(&t2_two));
    let comm: Vec<&M> = ring_m.iter().filter(|r| ring_m.iter().all(|u| mul(r, u, 3) == mul(u, r, 3))).collect();
    let nz: Vec<&M> = ring_m.iter().filter(|r| **r != z).collect();
    let prime_m = nz.iter().all(|x| nz.iter().all(|y| ring_m.iter().any(|r| mul(&mul(x, r, 3), y, 3) != z)));
    let semi_t = ring_t.iter().all(|r| mul(&mul(&n, r, 3), &n, 3) == z);
    println!("   matrices commuting with all of M_2(F_3): {}, the scalars {:?}", comm.len(), comm.iter().map(|c| c[0][0]).collect::<Vec<i64>>());
    println!("   M_2(F_3) prime (aRb = 0 forces a or b = 0): {}; in T_2, N r N = 0 for all r: {}", yn(prime_m), yn(semi_t));
    let (mut ann1, mut ann2) = (0u128, 0u128);       // T acts on S1 = Q by a, on S2 = Q by c
    for c in 0..27 { let v = vec_of(c, 3); if v[0] == 0 { ann1 |= 1 << c } if v[2] == 0 { ann2 |= 1 << c } }
    let prod_in = |x: u128, y: u128, p: u128| (0..27).all(|i| x >> i & 1 == 0 || (0..27).all(|j| y >> j & 1 == 0 ||
        p >> key(&mul(&ring_t[i], &ring_t[j], 3), true) & 1 == 1));
    let sub = |x: u128, p: u128| x & !p == 0;
    let primes: Vec<u128> = t2_two.iter().copied().filter(|&p| p.count_ones() < 27 && t2_two.iter().all(|&x|
        t2_two.iter().all(|&y| !prod_in(x, y, p) || sub(x, p) || sub(y, p)))).collect();
    let same = primes.len() == 2 && primes.contains(&ann1) && primes.contains(&ann2);
    println!("   prime ideals of T_2(F_3): sizes {:?}; they are ann(S1), ann(S2): {}", sizes(&primes), yn(same));
    let j: Vec<(i64, i64, i64)> = (0..27).filter(|&c| (ann1 & ann2) >> c & 1 == 1).map(|c| { let v = vec_of(c, 3); (v[0], v[1], v[2]) }).collect();
    println!("   ann(S1) meet ann(S2) = {:?}, the radical J of matrices [[0, b], [0, 0]]", j);
    println!("4. Density in M_2(Q) acting on Q^2");
    let (x1, x2, y1, y2) = ((1i64, 2i64), (3i64, 4i64), (5i64, 6i64), (7i64, 8i64));
    let q = |v: i64| fr(v as i128, 1);
    let det = (x1.0 * x2.1 - x2.0 * x1.1) as i128;
    let xinv: Q = [[fr(x2.1 as i128, det), fr(-x2.0 as i128, det)], [fr(-x1.1 as i128, det), fr(x1.0 as i128, det)]];
    let r_inv = qmul(&[[q(y1.0), q(y2.0)], [q(y1.1), q(y2.1)]], &xinv);
    let mut r_rec = [[fr(0, 1); 2]; 2];
    for (i, (xs, ys)) in [([x1, x2], [y1, y2]), ([x2, x1], [y2, y1])].iter().enumerate() {
        let ri: M = [[xs[1].1, -xs[1].0], [0, 0]];   // the proof: kill the other vector, then steer
        let t = app(&ri, xs[0]).0 as i128;
        let si: Q = [[fr(ys[0].0 as i128, t), fr(0, 1)], [fr(ys[0].1 as i128, t), fr(0, 1)]];
        let part = qmul(&si, &[[q(ri[0][0]), q(ri[0][1])], [q(0), q(0)]]);
        for a in 0..2 { for b in 0..2 { r_rec[a][b] = fadd(r_rec[a][b], part[a][b]) } }
        println!("   recipe {}: r{} = {} kills {:?}, sends {:?} to {:?}; s{} = {} sends that to {:?}", i + 1, i + 1,
                 show(&[[q(ri[0][0]), q(ri[0][1])], [q(0), q(0)]]), xs[1], xs[0], app(&ri, xs[0]), i + 1, show(&si), ys[0]);
    }
    let (mut hits, mut dep, mut tri): (Vec<M>, i32, i32) = (vec![], 0, 0);
    for a in -5..6 { for b in -5..6 { for c in -5..6 { for d in -5..6 {
        let m = [[a, b], [c, d]];
        if app(&m, x1) == y1 && app(&m, x2) == y2 { hits.push(m) }
        if app(&m, x1) == y1 && app(&m, (2, 4)) == y2 { dep += 1 }
        if c == 0 && app(&m, (1, 0)) == (0, 1) { tri += 1 } } } } }
    let hq: Q = [[q(hits[0][0][0]), q(hits[0][0][1])], [q(hits[0][1][0]), q(hits[0][1][1])]];
    println!("   det X = {}; Y X^-1 = {}; the proof's recipe = {}; integer search finds {}: {}", det, show(&r_inv), show(&r_rec), hits.len(), show(&hq));
    println!("   check: r(1,2) = {:?}, r(3,4) = {:?}", app(&hits[0], x1), app(&hits[0], x2));
    println!("   x2 = (2,4) = 2 x1: r x2 is forced to {:?}; matrices hitting (7, 8): {}", (2 * y1.0, 2 * y1.1), dep);
    println!("   T_2(Q) on Q^2 (faithful, not simple): upper triangular r with r e1 = e2: {}", tri);
    assert!(one == i2 && two_a == 1 && left_a == 8100 && two_b == 16);
    assert!(m2_left.len() == 6 && m2_two.len() == 2 && t2_two.len() == 5);
    assert!(n_m == 212 && n_t == 28 && comm.len() == 3 && prime_m && semi_t && same);
    assert!(r_inv == r_rec && hits == vec![[[-3, 4], [-4, 5]]] && r_inv == hq);
    assert!(dep == 0 && tri == 0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
1. A left ideal of M_2(Q) that is not two-sided
   E11 has second column 0; E11 * E12 = [[0, 1], [0, 0]], second column [1, 0]: outside
   N = E12 squares to [[0, 0], [0, 0]], yet E21*N + N*E21 = [[1, 0], [0, 1]]
2. Two-sided ideals of M_2(Z)
   A = [[6, 10], [0, 15]], det 90; E11AE11 = 6E11, E11AE21 = 10E11, E12AE21 = 15E11
   6 + 10 - 15 gives [[1, 0], [0, 0]]; adding E21(that)E12 gives [[1, 0], [0, 1]]
   index in M_2(Z) of the two-sided ideal of A: 1; of the left ideal M_2(Z)A: 8100
   B = [[4, 6], [10, 0]]: entries' gcd 2, two-sided ideal index 16 = 2^4, so it is M_2(2Z)
3. Brute force over F_3: every subspace tested
   M_2(F_3): 212 subspaces, 6 left ideals, sizes [1, 9, 9, 9, 9, 81], 2 two-sided, sizes [1, 81]
   T_2(F_3): 28 subspaces, 5 two-sided ideals, sizes [1, 3, 9, 9, 27]
   matrices commuting with all of M_2(F_3): 3, the scalars [0, 1, 2]
   M_2(F_3) prime (aRb = 0 forces a or b = 0): yes; in T_2, N r N = 0 for all r: yes
   prime ideals of T_2(F_3): sizes [9, 9]; they are ann(S1), ann(S2): yes
   ann(S1) meet ann(S2) = [(0, 0, 0), (0, 1, 0), (0, 2, 0)], the radical J of matrices [[0, b], [0, 0]]
4. Density in M_2(Q) acting on Q^2
   recipe 1: r1 = [[4, -3], [0, 0]] kills (3, 4), sends (1, 2) to (-2, 0); s1 = [[-5/2, 0], [-3, 0]] sends that to (5, 6)
   recipe 2: r2 = [[2, -1], [0, 0]] kills (1, 2), sends (3, 4) to (2, 0); s2 = [[7/2, 0], [4, 0]] sends that to (7, 8)
   det X = -2; Y X^-1 = [[-3, 4], [-4, 5]]; the proof's recipe = [[-3, 4], [-4, 5]]; integer search finds 1: [[-3, 4], [-4, 5]]
   check: r(1,2) = (5, 6), r(3,4) = (7, 8)
   x2 = (2,4) = 2 x1: r x2 is forced to (10, 12); matrices hitting (7, 8): 0
   T_2(Q) on Q^2 (faithful, not simple): upper triangular r with r e1 = e2: 0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three theorems for every n, every ring with 1, every division ring and every simple module.

- Take a ring $`R`$ with a 1 and a two-sided ideal $`K`$ of $`M_n(R)`$. Then $`K = M_n(I)`$ for some two-sided ideal $`I`$ of $`R`$.
- Take a division ring $`D`$ and n ≥ 1. Then $`M_n(D)`$ is simple: its only two-sided ideals are 0 and the whole ring.
- Suppose $`M`$ is a simple module and $`x_1, \dots, x_n`$ are independent over $`D = \mathrm{End}_R(M)`$. Then for any $`y_1, \dots, y_n`$ in $`M`$, some $`r`$ in $`R`$ has $`r x_i = y_i`$ for all i.
- The hand computations hold: the leaking left ideal, the products with A, A having determinant 90, and the density recipe.

The Python and Rust checks keep the brute-force counts, the index 8100, and that each $`M_n(I)`$ is an ideal.

```lean
-- Two-sided ideals and simple rings: every two-sided ideal of a matrix ring is the matrices over one ideal, matrices over a division ring form a simple ring, and Jacobson's density theorem holds on every simple module.
import Mathlib.LinearAlgebra.Matrix.Ideal
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.NormNum
import Mathlib.LinearAlgebra.Basis.VectorSpace

open Matrix

/-- Every two-sided ideal `K` of the n by n matrix ring over a ring `R` with 1 is `M_n(I)`
for a two-sided ideal `I` of `R`: a matrix lies in `K` exactly when all its entries lie in `I`. -/
theorem two_sided_ideal_of_matrix_ring_is_matrices_over_an_ideal {R : Type*} [Ring R] (n : ℕ)
    (K : TwoSidedIdeal (Matrix (Fin n) (Fin n) R)) :
    ∃ I : TwoSidedIdeal R, ∀ A : Matrix (Fin n) (Fin n) R, A ∈ K ↔ ∀ i j, A i j ∈ I := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · refine ⟨⊥, fun A => ?_⟩
    have hA : A = 0 := Subsingleton.elim _ _
    subst hA
    simp only [K.zero_mem, true_iff]
    intro i; exact i.elim0
  · have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    refine ⟨TwoSidedIdeal.equivMatrix.symm K, fun A => ?_⟩
    conv_lhs => rw [← TwoSidedIdeal.equivMatrix.apply_symm_apply K]
    rfl

/-- Over a division ring `D`, the n by n matrix ring with n ≥ 1 is simple: its only two-sided
ideals are 0 and the whole ring, and these differ. -/
theorem matrix_ring_over_division_ring_is_simple (D : Type*) [DivisionRing D] (n : ℕ)
    (hn : 0 < n) : IsSimpleRing (Matrix (Fin n) (Fin n) D) := by
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  infer_instance

/-- Jacobson's density theorem: let `M` be a simple left `R`-module and `D = End_R(M)`.
For every list `x₁, …, xₙ` in `M` that is independent over `D` and every list of targets
`y₁, …, yₙ` in `M`, some `r` in `R` has `r xᵢ = yᵢ` for every i. -/
theorem jacobson_density_on_simple_module {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    [IsSimpleModule R M] {n : ℕ} (x : Fin n → M) (hx : LinearIndependent (Module.End R M) x)
    (y : Fin n → M) : ∃ r : R, ∀ i, r • x i = y i := by
  classical
  let f₀ : Submodule.span (Module.End R M) (Set.range x) →ₗ[Module.End R M] M :=
    (Finsupp.linearCombination (Module.End R M) y) ∘ₗ hx.repr
  obtain ⟨g, hg⟩ := LinearMap.exists_extend f₀
  have hgx : ∀ i, g (x i) = y i := by
    intro i
    have h1 := congrArg (fun h => h ⟨x i, Submodule.subset_span ⟨i, rfl⟩⟩) hg
    simp only [LinearMap.comp_apply, Submodule.subtype_apply, f₀] at h1
    rw [h1, hx.repr_eq_single i _ rfl, Finsupp.linearCombination_single, one_smul]
  obtain ⟨r, hr⟩ := jacobson_density g (Finset.univ.image x)
  exact ⟨r, fun i => by rw [← hgx i, hr _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))]⟩

-- The left ideal of matrices with second column 0 leaks on the right.
example : !![(1 : ℚ), 0; 0, 0] * !![0, 1; 0, 0] = !![0, 1; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

-- N = E12 squares to zero, yet E21 N + N E21 is the identity.
example : !![(0 : ℚ), 1; 0, 0] * !![0, 1; 0, 0] = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : !![(0 : ℚ), 0; 1, 0] * !![0, 1; 0, 0] + !![0, 1; 0, 0] * !![0, 0; 1, 0] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

-- A = [[6, 10], [0, 15]] in M_2(Z): E11 A E11 = 6 E11, E11 A E21 = 10 E11, E12 A E21 = 15 E11.
example : !![(1 : ℤ), 0; 0, 0] * !![6, 10; 0, 15] * !![1, 0; 0, 0] = !![6, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : !![(1 : ℤ), 0; 0, 0] * !![6, 10; 0, 15] * !![0, 0; 1, 0] = !![10, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : !![(0 : ℤ), 1; 0, 0] * !![6, 10; 0, 15] * !![0, 0; 1, 0] = !![15, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

-- 6 + 10 - 15 = 1 gives E11, and E11 + E21 E11 E12 is the identity; det A = 90.
example : !![(6 : ℤ), 0; 0, 0] + !![10, 0; 0, 0] - !![15, 0; 0, 0] = !![1, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num

example : !![(1 : ℤ), 0; 0, 0] + !![0, 0; 1, 0] * !![1, 0; 0, 0] * !![0, 1; 0, 0] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : Matrix.det !![(6 : ℤ), 10; 0, 15] = 90 := by
  norm_num [Matrix.det_fin_two]

-- In T_2(Q), N r N = 0 for every upper triangular r, so T_2(Q) is not semiprime.
example (a b c : ℚ) : !![(0 : ℚ), 1; 0, 0] * !![a, b; 0, c] * !![0, 1; 0, 0] = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

-- Density by hand: r1 = [[4, -3], [0, 0]] kills (3, 4) and sends (1, 2) to (-2, 0);
-- r2 = [[2, -1], [0, 0]] kills (1, 2) and sends (3, 4) to (2, 0).
example : !![(4 : ℚ), -3; 0, 0] *ᵥ ![3, 4] = ![0, 0] ∧ !![(4 : ℚ), -3; 0, 0] *ᵥ ![1, 2] = ![-2, 0] := by
  constructor <;> ext i <;> fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

example : !![(2 : ℚ), -1; 0, 0] *ᵥ ![1, 2] = ![0, 0] ∧ !![(2 : ℚ), -1; 0, 0] *ᵥ ![3, 4] = ![2, 0] := by
  constructor <;> ext i <;> fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

-- s1 r1 + s2 r2 = [[-3, 4], [-4, 5]], which sends (1, 2) to (5, 6) and (3, 4) to (7, 8).
example : !![(-5 / 2 : ℚ), 0; -3, 0] * !![4, -3; 0, 0] + !![7 / 2, 0; 4, 0] * !![2, -1; 0, 0]
    = !![-3, 4; -4, 5] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : !![(-3 : ℚ), 4; -4, 5] *ᵥ ![1, 2] = ![5, 6] ∧ !![(-3 : ℚ), 4; -4, 5] *ᵥ ![3, 4] = ![7, 8] := by
  constructor <;> ext i <;> fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

#print axioms two_sided_ideal_of_matrix_ring_is_matrices_over_an_ideal
#print axioms matrix_ring_over_division_ring_is_simple
#print axioms jacobson_density_on_simple_module
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'two_sided_ideal_of_matrix_ring_is_matrices_over_an_ideal' depends on axioms: [propext, Classical.choice, Quot.sound]
'matrix_ring_over_division_ring_is_simple' depends on axioms: [propext, Classical.choice, Quot.sound]
'jacobson_density_on_simple_module' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run the Python.
> - **A gcd of 2.** Set A to `[[6, 10], [0, 14]]`. Guess first: what does 6 + 10 − 14 build? Answer: $`2E_{11}`$, then twice the identity; the two-sided ideal has index 16, it is $`M_2(2\mathbb{Z})`$, and the first assert stops the run.
> - **New targets.** Set the second target to (7, 10). Guess first: do the three roads still agree? Answer: yes, all three give `[[-3, 4], [-2, 4]]`; only the assert pinned to `[[-3, 4], [-4, 5]]` fails.
> - **Forget the right side.** In `ideals`, count a subspace as two-sided when it is only a left ideal. Guess first: how many "two-sided" ideals does $`M_2(\mathbb{F}_3)`$ now have? Answer: 6, sizes 1, 9, 9, 9, 9 and 81, and $`T_2`$ shows 8; the second assert stops the run.

---

## The usual mistake

> [!warning]
> **Treating a one-sided ideal as an ideal.** In a commutative ring the two are the same, so the habit is to check closure on one side. In $`M_2(\mathbb{Q})`$ the matrices with second column 0 absorb from the left, yet `[[1, 0], [0, 0]]` times `[[0, 1], [0, 0]]` lands outside. Only two-sided ideals give quotient rings, and $`M_2(\mathbb{Q})`$ has none except 0 and itself.
>
> - **Reading "simple" as "few ideals of any kind".** $`M_2(\mathbb{F}_3)`$ has 6 left ideals but 2 two-sided ones; $`M_2(\mathbb{Q})`$ has infinitely many left ideals.
> - **Trusting the determinant.** A = `[[6, 10], [0, 15]]` has determinant 90, yet its two-sided ideal has index 1, the whole ring. Its left ideal has index 8100.
> - **Taking zero divisors to mean "not prime".** $`N^2 = 0`$ in $`M_2(\mathbb{Q})`$, which is still prime; the test is $`aRb = 0`$, with a third element in the middle.
> - **Applying density to a faithful module that is not simple.** For $`T_2(\mathbb{Q})`$ on $`\mathbb{Q}^2`$, 0 matrices send $`e_1`$ to $`e_2`$.

---

## Where you meet it in real life

- **Quantum computing.** The operators on one qubit form $`M_2(\mathbb{C})`$, a simple ring. Any one nonzero operator, multiplied on both sides by other operators and summed, builds every operator. So no nonzero proper part of the algebra can be collapsed to zero.
- **Group representations.** A representation of a group is a module over its group algebra. The kernel of an irreducible representation is a primitive ideal, and [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md) splits the algebra into simple matrix blocks.
- **Lie theory.** The primitive ideals of the enveloping algebra of a Lie algebra (the ring whose modules are that Lie algebra's representations) are annihilators of simple modules, and classifying them is a central problem of representation theory.
- **Operator algebras.** For an algebra of operators on a Hilbert space, the primitive ideals form a space with its own topology, and that space plays the role of the spectrum $`\mathrm{Spec}\, R`$ in the commutative case.

> **Say it back**
> A two-sided ideal absorbs multiplication from both sides, and only these give quotient rings. Matrix units pull any entry of a matrix into any slot, so every two-sided ideal of a matrix ring is the matrices over one ideal, and matrices over a field form a simple ring. Prime means aRb = 0 forces a or b to be 0, and semiprime is the same test with a = b. A primitive ideal is the annihilator of a simple module, and primitive implies prime. Jacobson's density theorem says a primitive ring can send any finite independent list in its simple module to any targets.

---

## What this builds on

- [Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md): left and right modules, and why the side matters.
- [Ideals and quotient rings](../../03-Algebra/09-Rings%20and%20Fields/04-ideals-and-quotient-rings.md): the two-sided absorbing test and the quotient it allows.
- [Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md): matrix rings as rings where the order of multiplying matters.
- [Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md): modules, submodules and quotients, here over a commutative ring.

## Where this goes next

- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): a ring that is a finite sum of simple modules is a product of matrix rings over division rings, which density reaches in Step 7.
- [The Jacobson radical](07-jacobson-radical.md): the intersection of all primitive ideals, like $`J`$ = `[[0, b], [0, 0]]` in $`T_2(\mathbb{Q})`$.
- [Nil and prime radicals](08-nil-and-prime-radicals.md): the intersection of the prime ideals, and when it agrees with the Jacobson radical.
- [Division rings](04-division-rings-wedderburn-and-frobenius.md): the rings $`D`$ that Schur's lemma produces, and which ones exist.
- [Rings with a polynomial identity](14-polynomial-identity-rings-and-amitsur-levitzki.md): every commutative ring satisfies xy - yx = 0, and the n by n matrices over a commutative ring satisfy the standard identity of degree 2n (Amitsur-Levitzki).
- [Kaplansky's and Posner's theorems](15-kaplansky-and-posner-theorems-for-pi-rings.md): a primitive ring with a polynomial identity of degree d is a central simple algebra of dimension at most (d/2)^2 over its centre, and a prime PI ring has one as its ring of fractions.
- [Units and idempotents](16-units-idempotents-and-dedekind-finite-rings.md): a one-sided inverse need not be two-sided, as for the shift on infinite sequences, and an idempotent splits a ring into four Peirce corners.
- [The Weyl algebra](../13-Ring%20Constructions/02-weyl-algebras-and-differential-operators.md): polynomial differential operators, with d x - x d = 1, form a simple Noetherian domain that has no finite-dimensional representations over a field of characteristic 0.
- [Noncommutative Groebner bases and Bergman's diamond lemma](../13-Ring%20Constructions/06-noncommutative-groebner-bases-and-the-diamond-lemma.md): rewrite words by rules, and if every overlap of two rules resolves, the irreducible words form a basis of the algebra.

Density becomes equality when the faithful simple module has finite dimension over $`D`$ (Step 7); which rings have such a module?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Graduate Texts in Mathematics 131, Springer, 2001. [doi:10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Simple rings (section 3), prime and semiprime rings (section 10), primitive rings and the density theorem (section 11).
- Herstein, I. N. *Noncommutative Rings*. Carus Mathematical Monographs 15, Mathematical Association of America, 1968; reissued 1994. [doi:10.5948/UPO9781614440154](https://doi.org/10.5948/UPO9781614440154). A short route through the Jacobson radical, primitive rings and density.
- Anderson, Frank W., and Kent R. Fuller. *Rings and Categories of Modules*, 2nd ed. Graduate Texts in Mathematics 13, Springer, 1992. [doi:10.1007/978-1-4612-4418-9](https://doi.org/10.1007/978-1-4612-4418-9). Density and the module view of primitive rings.
- Jacobson, N. "Structure theory of simple rings without finiteness assumptions." *Transactions of the American Mathematical Society* 57 (1945), 228–245. [doi:10.1090/S0002-9947-1945-0011680-8](https://doi.org/10.1090/S0002-9947-1945-0011680-8). The original density theorem and primitive rings.
