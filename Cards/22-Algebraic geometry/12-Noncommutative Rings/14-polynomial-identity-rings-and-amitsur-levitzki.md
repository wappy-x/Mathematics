# Rings with a polynomial identity: every commutative ring satisfies xy - yx = 0, and the n by n matrices over a commutative ring satisfy the standard identity of degree 2n (Amitsur-Levitzki)

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Rings with a polynomial identity

---

## General Overview

Take two 2 by 2 rational matrices, x = `[[1, 2], [3, 4]]` and y = `[[0, 1], [1, 0]]`. They do not commute: xy = `[[2, 1], [4, 3]]` but yx = `[[3, 4], [1, 2]]`. Their difference c = xy − yx is `[[-1, -3], [3, 1]]`.

Now square c. The answer is `[[-8, 0], [0, -8]]`, minus 8 times the identity matrix. For every pair of 2 by 2 matrices, the square of xy − yx is a number times the identity. So it commutes with every third matrix z: $`(xy - yx)^2 z - z (xy - yx)^2 = 0`$ for all x, y, z.

A commutative ring obeys the law xy − yx = 0. Matrices break it, but obey weaker laws like this one. Such a law is a **polynomial identity**: a fixed expression in noncommuting letters that is zero for every input from the ring. A ring with one is a **PI ring**.

The n by n matrices obey a law in 2n letters, the standard polynomial $`s_{2n}`$, and none shorter (Amitsur and Levitzki, 1950). For 2 by 2 matrices that is $`s_4`$, a signed sum over the 24 orderings of four letters.

The shelf's second ring, the upper triangular matrices $`T_2(\mathbb{Q})`$, obeys a law of the same length, 4, but a different one: the product of any two commutators is zero.

**A polynomial identity is a nonzero noncommutative polynomial that vanishes on every input from a ring; the n by n matrices over a commutative ring satisfy the standard polynomial of degree 2n and no identity of lower degree, and every finite-dimensional or commutative-by-finite algebra is PI.**

**What kind of fact this is:** a definition with theorems. The dimension bound, the staircase lower bound, the 2 by 2 laws and the closure rules are proved on this card in Why it works. Amitsur-Levitzki is stated with an outline of Rosset's proof; the code proves the case n = 2 exactly.

### The picture: a product of matrix units is a walk

```mermaid
flowchart LR
    R1(("index 1")) -->|"e11"| R1
    R1 -->|"e12"| R2(("index 2"))
    R2 -->|"e22"| R2
```

The matrix unit $`e_{ij}`$ (1 in row i, column j, zeros elsewhere) is a step from index i to index j. A product of units is nonzero only when each step starts where the last ended. The staircase $`e_{11}, e_{12}, e_{22}`$ walks 1 → 1 → 2 → 2 in exactly one order, so no law of degree 3 holds for 2 by 2 matrices.

---

## The formula

Notation in use. $`R`$ is a commutative ring of coefficients, here mostly $`\mathbb{Q}`$. An **algebra** $`A`$ over $`R`$ is a ring that is also an $`R`$-module, with $`R`$ commuting with all of $`A`$. $`M_n(R)`$ is the n by n matrices over $`R`$, with matrix units $`e_{ij}`$ ([Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md)).

- A **noncommutative polynomial** in letters $`x_1, \dots, x_m`$ is a sum of words in the letters with coefficients in $`R`$; $`x_1 x_2`$ and $`x_2 x_1`$ are different words. They form the **free algebra** $`R\langle x_1, \dots, x_m \rangle`$.
- A polynomial f is a **polynomial identity** of $`A`$ when $`f(a_1, \dots, a_m) = 0`$ for every choice of $`a_1, \dots, a_m`$ in $`A`$, and one of f's longest words has coefficient 1. Its **degree** d is the length of its longest word.
- The **commutator** is $`[x, y] = xy - yx`$. A ring is commutative exactly when $`[x, y]`$ is an identity.
- A polynomial is **multilinear** when every word uses each letter exactly once. $`[x_1, x_2]`$ is multilinear; $`[x, y]^2`$ is not, since x appears twice.

The **standard polynomial** of degree k is the signed sum of all orderings of k letters:

```math
s_k(x_1, \dots, x_k) = \sum_{\sigma \in S_k} \mathrm{sgn}(\sigma)\, x_{\sigma(1)} x_{\sigma(2)} \cdots x_{\sigma(k)}
```

**Read it aloud:** s sub k is the sum, over every way of ordering k letters, of the product in that order, with a plus sign for an even ordering and a minus sign for an odd one.

Here $`S_k`$ is the set of k! orderings (permutations) of the letters, and $`\mathrm{sgn}(\sigma)`$ is +1 or −1 as the ordering needs an even or odd number of swaps ([Permutations](../../03-Algebra/08-Groups/03-permutations-and-the-symmetric-group.md)). So $`s_2 = x_1 x_2 - x_2 x_1 = [x_1, x_2]`$, and

```math
s_3 = x_1 x_2 x_3 - x_1 x_3 x_2 - x_2 x_1 x_3 + x_2 x_3 x_1 + x_3 x_1 x_2 - x_3 x_2 x_1
```

The main theorem:

```math
s_{2n}(a_1, \dots, a_{2n}) = 0 \ \text{ for all } a_i \in M_n(R), \qquad \text{and } M_n(R) \text{ has no identity of degree below } 2n
```

**Read it aloud:** for n by n matrices over a commutative ring, the standard polynomial in 2n letters is always zero, and no shorter law holds.

For n = 2: $`s_4`$ vanishes on all 2 by 2 matrices, while $`s_3(e_{11}, e_{12}, e_{22}) = e_{12} \ne 0`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$; $`A`$ | commutative ring of coefficients; an algebra over $`R`$, the ring being tested | $`\mathbb{Q}`$; $`M_2(\mathbb{Q})`$, $`T_2(\mathbb{Q})`$ | a bigger algebra obeys fewer laws |
| $`x_i`$; $`R\langle x_1, \dots, x_m\rangle`$ | letters; the free algebra of noncommutative polynomials in them | x, y, z, w | — |
| $`f`$; $`d`$ | a polynomial; its degree, the length of its longest word | $`[[x, y]^2, z]`$, degree 5 | higher degree: more laws available |
| $`[x, y]`$ | the commutator $`xy - yx`$ | c = `[[-1, -3], [3, 1]]` | — |
| $`s_k`$ | the standard polynomial in k letters | $`s_3(e_{11}, e_{12}, e_{22}) = e_{12}`$ | from k = 2n on, it vanishes on $`M_n(R)`$ |
| $`S_k`$, $`\sigma`$, $`\mathrm{sgn}(\sigma)`$ | all orderings of k letters; one ordering; its sign | 6 orderings for k = 3 | k! terms |
| $`M_n(R)`$; $`n`$ | n by n matrices over $`R`$; the size | n = 2 | the shortest law, 2n, grows |
| $`e_{ij}`$; $`I`$; $`u_i`$ | matrix unit, 1 in row i and column j; the identity matrix; the i-th staircase unit | $`e_{12}`$ = `[[0, 1], [0, 0]]` | — |
| $`T_2(\mathbb{Q})`$; $`\mathbb{H}`$ | upper triangular 2 by 2 rational matrices; the quaternions, with $`ij = -ji = k`$ (here i, j, k are quaternion units, not indices) | spanned by $`e_{11}, e_{12}, e_{22}`$ | — |
| $`\mathrm{tr}`$, $`\det`$ | trace (sum of the diagonal) and determinant | tr c = 0, det c = 8 | — |
| $`m`$; $`C`$ | number of elements that span $`A`$ (over $`C`$ in Step 7); a commutative subalgebra | m = 4 for $`M_2`$, 3 for $`T_2`$ | $`s_{m+1}`$ vanishes |
| $`v_i`$; $`X`$, $`Y`$ | Grassmann letters, $`v_i v_j = -v_j v_i`$; Rosset's matrix $`X = a_1 v_1 + \dots + a_{2n} v_{2n}`$ and its square $`Y`$ | used only in the Step 4 fold | $`X^{2n} = 0`$ forces $`s_{2n} = 0`$ |

### When it holds

- **The coefficients commute.** Amitsur-Levitzki needs $`R`$ commutative. Over the quaternions, $`M_1(\mathbb{H}) = \mathbb{H}`$ fails even $`s_2`$: $`ij - ji = 2k`$.
- **A basis test needs a multilinear polynomial.** $`x^3 - x^2`$ is zero on all four matrix units of $`M_2(\mathbb{Q})`$, yet at x = 2I it is 4I. Only a multilinear polynomial is settled by its values on a spanning set.
- **The leading coefficient is 1.** Over the integers, 2x is zero on every ring where 1 + 1 = 0, including free algebras that obey no real law. Requiring a coefficient 1 rules this out.
- **2n is the least degree, not the only one.** $`M_2(\mathbb{Q})`$ also obeys the degree-5 law $`[[x, y]^2, z] = 0`$. Multiplying a law by any polynomial gives another law, so above 2n many laws exist; below 2n none.

---

## Why it works

### Step 0: linear in each slot means a finite check

A multilinear polynomial is linear in each letter separately, like a determinant in each row ([Determinants](../../03-Algebra/05-Solving%20Systems/04-determinants.md)). So its value on any inputs is a combination of its values on basis elements. If it vanishes on every tuple of basis elements, it vanishes everywhere.

For $`M_2(\mathbb{Q})`$, with basis $`e_{11}, e_{12}, e_{21}, e_{22}`$, a multilinear law in four letters needs only $`4^4 = 256`$ tests. An infinite question becomes a finite computation.

### Step 1: multilinearisation, any law gives a multilinear one

Take a law in which a letter x appears twice. Replace x by a sum of two new letters, $`x_1 + x_2`$, expand, and subtract the parts with only $`x_1`$ and only $`x_2`$. What is left is still a law, of the same degree. In each surviving word, x is now shared between two new letters, each used fewer times than x was. Repeat until every letter appears once in every word.

The shelf's triangular ring shows it. In $`T_2(\mathbb{Q})`$ every commutator squares to zero (Step 6), so $`[x, y]^2 = 0`$ is a law of degree 4. Splitting x and then y gives the multilinear law

```math
f = [x_1, y_1][x_2, y_2] + [x_1, y_2][x_2, y_1] + [x_2, y_1][x_1, y_2] + [x_2, y_2][x_1, y_1]
```

The code checks f = 0 on all 81 tuples of basis elements of $`T_2(\mathbb{Q})`$. Setting the copies equal again gives back $`f(x, x, y, y) = 4[x, y]^2`$: in $`M_2(\mathbb{Q})`$ at $`x = e_{12}`$, $`y = e_{21}`$ that is 4I against $`[e_{12}, e_{21}]^2 = I`$. The factor $`4 = 2! \cdot 2!`$ counts the ways to relabel the copies, so over $`\mathbb{Q}`$ the two laws say the same thing.

<details>
<summary>Detailed proof: multilinearisation keeps the degree and never gives zero</summary>

Let f be a law of degree d, and fix a word w of length d with coefficient 1.

1. **Split a repeated letter.** If a letter x appears at least twice in w, form

$`\displaystyle f'(x_1, x_2, \dots) = f(x_1 + x_2, \dots) - f(x_1, \dots) - f(x_2, \dots)`$

It vanishes on A because each of the three terms does. A word with x in r places expands into the $`2^r`$ words got by choosing $`x_1`$ or $`x_2`$ at each place; the subtraction removes the two choices "all $`x_1`$" and "all $`x_2`$". A word with no x survives with sign −1, but it lacks $`x_1`$ and $`x_2`$, so item 3 removes it. Since w has r ≥ 2, its mixed choices survive. Distinct words of f give distinct new words, because erasing the labels recovers the old word. So each mixed descendant of w keeps coefficient 1, and its length is still d.

2. **Repeat** on one mixed descendant of w. Each round adds a letter to it without changing its length, so after fewer than d rounds it uses d different letters once each.

3. **Drop words that miss a letter.** If some word lacks the letter y, substituting y = 0 gives the law g made of exactly those words, and f − g is a law in which every word contains y. The tracked word contains every letter, so it survives. Once every word contains all d letters, no word is longer than d, so every word uses each letter exactly once.

The result is a multilinear law of degree d with a coefficient 1.

</details>

### Step 2: the dimension bound, an algebra spanned by m elements obeys s of m + 1

The standard polynomial is **alternating**: if two inputs are equal, it is zero. Swapping the positions of the two equal inputs pairs each ordering with one of opposite sign that spells the same product, so the terms cancel in pairs.

Suppose $`A`$ is spanned over $`R`$ by m elements. Any m + 1 of them must repeat one, so $`s_{m+1}`$ is zero on every tuple of spanning elements. By Step 0 it vanishes on all of $`A`$.

- $`M_n(R)`$ has $`n^2`$ matrix units, so it obeys $`s_{n^2 + 1}`$: $`s_5`$, $`s_{10}`$, $`s_{17}`$ for n = 2, 3, 4.
- $`T_2(\mathbb{Q})`$ has 3 units, so it obeys $`s_4`$: all 81 of its basis 4-tuples have a repeat.
- Every finite-dimensional algebra is PI.

The bound is one too many at n = 2 and far off later: $`s_{10}`$ against the true $`s_6`$ at n = 3. Amitsur-Levitzki closes that gap.

### Step 3: the staircase, no law of degree below 2n

The 2n − 1 matrix units $`e_{11}, e_{12}, e_{22}, e_{23}, e_{33}, \dots, e_{nn}`$ climb a staircase: stay, step right, stay, step right. Their product in this order is a walk from 1 to n, so it equals $`e_{1n}`$. In any other order the product is 0, because some unit starts where the previous one did not end.

Now suppose $`M_n(R)`$ had a law of degree d ≤ 2n − 1. By Step 1 it has a multilinear law of degree d with some word's coefficient equal to 1. Rename the letters so that word is $`x_1 x_2 \cdots x_d`$. Put the first d staircase units in for $`x_1, \dots, x_d`$. Every other word becomes 0, and this one becomes a single matrix unit. The "law" evaluates to that unit, which is not zero. So no law of degree below 2n exists.

For n = 2 the staircase gives $`s_3 = e_{12}`$. The code also checks n = 3 (1 of 120 orderings survives, $`s_5 = e_{13}`$) and n = 4 (1 of 5,040, $`s_7 = e_{14}`$). The n = 2 staircase lies inside $`T_2(\mathbb{Q})`$, so the triangular ring has no law of degree 3 either.

<details>
<summary>Detailed proof: only the staircase order makes a walk</summary>

Number the staircase units $`u_1, \dots, u_{2n-1}`$, so $`u_{2i-1} = e_{ii}`$ and $`u_{2i} = e_{i,i+1}`$. Each unit's column index is at least its row index, and the product $`e_{ab} e_{cd}`$ is $`e_{ad}`$ when b = c and 0 otherwise.

In a nonzero product, each unit starts at the index where the previous one ended, so the indices visited never decrease. A step $`e_{i,i+1}`$ leaves index i for good. So every unit that stays at index i, namely $`e_{ii}`$, must come before $`e_{i,i+1}`$, and every unit at index i + 1 must come after it. That fixes the order to be the staircase order. The surviving product is $`e_{1j}`$, where j is the last index reached.

</details>

### Step 4: the Amitsur-Levitzki theorem, s of 2n is a law

**Theorem (Amitsur and Levitzki, 1950).** For every commutative ring $`R`$ and every n ≥ 1, $`s_{2n}`$ vanishes on $`M_n(R)`$. With Step 3, 2n is the least degree of any identity of $`M_n(R)`$.

For n = 1 it says a commutative ring obeys $`s_2 = [x, y]`$. For n = 2 the code proves it. By Step 0 only the 256 basis tuples matter; 232 repeat an input and vanish by Step 2, and the other 24 give 0 exactly. Products of matrix units have entries 0 and 1, so this holds over every commutative ring.

By rank, the code also finds that the degree-4 multilinear laws of $`M_2(\mathbb{Q})`$ form a space of dimension 1: only $`s_4`$ and its multiples. The original proof was long; Rosset (1976) found one of two pages.

<details>
<summary>Outline of Rosset's proof</summary>

Work over $`\mathbb{Q}`$; the result over every commutative ring follows, because $`s_{2n}`$ has integer coefficients and Step 0 reduces it to matrix units, whose products are the same in every ring.

1. Take the **Grassmann algebra** on letters $`v_1, \dots, v_{2n}`$: the rule is $`v_i v_j = -v_j v_i`$, so $`v_i^2 = 0`$. Products of an even number of letters commute with everything, so they form a commutative ring.
2. Given matrices $`a_1, \dots, a_{2n}`$, form $`X = a_1 v_1 + \dots + a_{2n} v_{2n}`$. Expanding the power and reordering the letters gives $`X^{2n} = s_{2n}(a_1, \dots, a_{2n})\, v_1 v_2 \cdots v_{2n}`$.
3. $`Y = X^2`$ has entries in the commutative even part. Its trace powers $`\mathrm{tr}(Y^k)`$ are combinations of traces $`\mathrm{tr}\, s_{2k}(\dots)`$, and each of those is 0: a cyclic shift of 2k letters is an odd ordering, and the trace does not see a cyclic shift.
4. A matrix over a commutative ring containing $`\mathbb{Q}`$ whose powers all have trace 0 has characteristic polynomial $`t^n`$ (Newton's identities). By Cayley-Hamilton, $`Y^n = 0`$ ([Cayley-Hamilton and the minimal polynomial](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/08-cayley-hamilton-and-minimal-polynomial.md)).
5. So $`X^{2n} = 0`$, and the coefficient of $`v_1 \cdots v_{2n}`$, which is $`s_{2n}(a_1, \dots, a_{2n})`$, is 0.

</details>

### Step 5: the 2 by 2 law of degree 5, by Cayley-Hamilton

For a 2 by 2 matrix c, Cayley-Hamilton says $`c^2 - (\mathrm{tr}\, c)\, c + (\det c)\, I = 0`$. A commutator has trace 0, because $`\mathrm{tr}(xy) = \mathrm{tr}(yx)`$ ([Matrix multiplication](../../03-Algebra/04-Matrices/03-matrix-multiplication.md)). So

```math
[x, y]^2 = -\det([x, y])\, I
```

**Read it aloud:** the square of a 2 by 2 commutator is minus its determinant times the identity.

A number times I commutes with everything, so $`[[x, y]^2, z] = 0`$ is a law of $`M_2(R)`$, of degree 5. Wagner found it in 1937 and Hall used it in 1943. In the opening example, det c = (−1)(1) − (−3)(3) = 8, and $`c^2`$ is −8I as computed.

It fails for 3 by 3 matrices. There $`c = [e_{12}, e_{21}] = e_{11} - e_{22}`$ squares to $`e_{11} + e_{22}`$, which is not a multiple of I, and its commutator with $`e_{13}`$ is $`e_{13}`$.

### Step 6: the triangular law, products of commutators vanish

In $`T_2(\mathbb{Q})`$ the diagonal of xy is the product of the diagonals of x and y, and so is the diagonal of yx. So $`[x, y]`$ has zero diagonal: it is a multiple of $`e_{12}`$. Two such matrices multiply to 0, since $`e_{12} e_{12} = 0`$. Hence

```math
[x, y]\,[z, w] = 0 \ \text{ for all } x, y, z, w \in T_2(\mathbb{Q})
```

By rank, the code finds that the degree-4 multilinear laws of $`T_2(\mathbb{Q})`$ form a space of dimension 6. The six relabellings $`[x_a, x_b][x_c, x_d]`$ span it, and $`s_4`$ lies inside it.

```
dimension of the degree-4 multilinear laws, out of 24 words

M_2(Q)   #           1    (s_4 only)
T_2(Q)   ######      6
```

The smaller ring obeys more laws, though both have least degree 4.

### Step 7: laws pass to subrings, quotients, products and beyond

A law of $`A`$ is a law of every subalgebra (fewer inputs) and of every quotient ring of $`A`$ (zero maps to zero). A law of both $`A`$ and $`B`$ is a law of $`A \times B`$, computed coordinate by coordinate. So $`T_2(\mathbb{Q})`$, inside $`M_2(\mathbb{Q})`$, obeys $`s_4`$ for a second reason. A **commutative-by-finite** algebra is PI:

- Let $`A`$ contain a commutative subalgebra $`C`$, and let $`A`$ be a free right $`C`$-module on m elements.
- Multiplying on the left by an element a of $`A`$ is a $`C`$-linear map of $`A`$, so it is an m by m matrix over $`C`$. This gives a one-to-one ring map from $`A`$ into $`M_m(C)`$.
- So $`A`$ obeys $`s_{2m}`$ by Amitsur-Levitzki, and $`s_{m^2+1}`$ by Step 2 alone.

If the m elements only generate $`A`$ over $`C`$, the matrices that respect their relations form a subring of $`M_m(C)`$ mapping onto the $`C`$-linear maps of $`A`$. So $`A`$ lies in a quotient of a subring of $`M_m(C)`$ and obeys the same laws.

For example, the group algebra of the infinite dihedral group (the symmetries of a row of equally spaced points) is infinite-dimensional over $`\mathbb{Q}`$. It is free of rank 2 over the commutative subalgebra of translations, so it obeys $`s_4`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`s_3`$ term, order 1 2 3 | $`+e_{11} e_{12} e_{22}`$: walk 1 → 1 → 2 → 2 | $`+e_{12}`$ |
| order 1 3 2 | $`-e_{11} e_{22} e_{12}`$: $`e_{11} e_{22} = 0`$ | 0 |
| order 2 1 3 | $`-e_{12} e_{11} e_{22}`$: $`e_{12} e_{11} = 0`$ | 0 |
| order 2 3 1 | $`+e_{12} e_{22} e_{11}`$: $`e_{12} e_{22} = e_{12}`$, then $`e_{12} e_{11} = 0`$ | 0 |
| order 3 1 2 | $`+e_{22} e_{11} e_{12}`$: $`e_{22} e_{11} = 0`$ | 0 |
| order 3 2 1 | $`-e_{22} e_{12} e_{11}`$: $`e_{22} e_{12} = 0`$ | 0 |
| $`s_3(e_{11}, e_{12}, e_{22})`$ | sum of the six | $`e_{12}`$ = `[[0, 1], [0, 0]]` |
| xy, yx | x = `[[1, 2], [3, 4]]`, y = `[[0, 1], [1, 0]]` | `[[2, 1], [4, 3]]`, `[[3, 4], [1, 2]]` |
| c = xy − yx | entry by entry | `[[-1, -3], [3, 1]]` |
| tr c; det c | −1 + 1; (−1)(1) − (−3)(3) | 0; 8 |
| $`c^2`$ | $`-\det(c)\, I`$ | `[[-8, 0], [0, -8]]` |
| Shortest law of $`M_2(\mathbb{Q})`$ | staircase rules out 3; dimension count gives 5; Amitsur-Levitzki | **degree 4, $`s_4`$** |

The 2 by 2 matrices are not commutative, but they are only one step away: the shortest law they obey has four letters, against two for a commutative ring.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Test $`x^3 - x^2`$ on the four matrix units only | 0 four times, "a law"; at x = 2I it is 4I | not multilinear, so a basis test proves nothing |
| Carry $`[[x, y]^2, z] = 0`$ to 3 by 3 matrices | $`e_{13}`$ at $`e_{12}, e_{21}, e_{13}`$ | the trace argument needs 2 by 2: a 3 by 3 commutator squared is not scalar |
| Let the coefficients fail to commute | $`ij - ji = 2k`$ in $`\mathbb{H} = M_1(\mathbb{H})`$ | Amitsur-Levitzki needs a commutative $`R`$; $`s_2`$ fails |
| Carry $`T_2`$'s $`[x, y][z, w] = 0`$ to $`M_2(\mathbb{Q})`$ | I at $`e_{12}, e_{21}, e_{12}, e_{21}`$ | full matrices have commutators that are not nilpotent |

---

## Code, from first principles, and it actually runs

The code multiplies small integer matrices exactly and evaluates polynomials by summing products over orderings. It reaches the answers by **three independent roads**. First, exact evaluation on spanning sets: the staircase for n = 2, 3, 4, and $`s_4`$ on all 256 basis tuples of $`M_2`$. Second, a rank count: for each degree up to 4 it writes down the values of all multilinear words on all basis tuples and finds the dimension of the laws by elimination modulo the prime 1,000,003. A rank found modulo a prime is never larger than over $`\mathbb{Q}`$, and each law found is exhibited, so the dimensions 1 and 6 are exact. Third, seeded random integer matrices, entries −9 to 9, from the same SplitMix64 generator (seed 2026) in both languages.

### Python

```python
# Polynomial identities -- the check behind the card.  Standard library only.
# Matrices are lists of integer rows.  Three roads: exact evaluation on a spanning set
# (enough for a multilinear polynomial), the rank of the evaluation map on all multilinear
# words of one degree, and seeded random integer matrices (SplitMix64, the same in Rust).
from functools import reduce
from itertools import permutations, product
P, M64 = 1_000_003, (1 << 64) - 1

def mul(a, b):
    n = len(a)
    return [[sum(a[i][k] * b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def lin(a, b, t=1): return [[x + t * y for x, y in zip(r, s)] for r, s in zip(a, b)]
def unit(i, j, n): return [[int((r, c) == (i, j)) for c in range(n)] for r in range(n)]
def word(ms): return reduce(mul, ms)
def sign(p): return (-1) ** sum(p[i] > p[j] for i in range(len(p)) for j in range(i + 1, len(p)))
def zero(a): return not any(any(r) for r in a)
def s(ms):                                             # standard polynomial s_k
    out = [[0] * len(ms[0]) for _ in ms[0]]
    for p in permutations(range(len(ms))):
        out = lin(out, word([ms[i] for i in p]), sign(p))
    return out
def br(a, b): return lin(mul(a, b), mul(b, a), -1)  # the commutator ab - ba

# Road 1: the staircase e11, e12, e22, e23, ... has exactly one ordering that multiplies to nonzero.
stair = lambda n: [unit(k // 2, (k + 1) // 2, n) for k in range(2 * n - 1)]
st = stair(2)
print("staircase in M_2: e11, e12, e22")
for p in permutations(range(3)):
    print(f"order {''.join(str(i + 1) for i in p)} sign {sign(p):+d} product {word([st[i] for i in p])}")
print(f"s_3(e11, e12, e22) = {s(st)}; dimension bound s_{2 * 2 + 1}, Amitsur-Levitzki s_4")
assert s(st) == unit(0, 1, 2)
for n in (3, 4):
    st = stair(n)
    perms = list(permutations(range(2 * n - 1)))
    nz = sum(not zero(word([st[i] for i in p])) for p in perms)
    print(f"staircase in M_{n}: {len(perms)} orderings, {nz} nonzero, s_{2 * n - 1} = e1{n}: {s(st) == unit(0, n - 1, n)}; dimension bound s_{n * n + 1}, Amitsur-Levitzki s_{2 * n}")
    assert nz == 1 and s(st) == unit(0, n - 1, n)

# Road 2: a multilinear polynomial vanishes on an algebra iff it vanishes on a basis.
E2 = [unit(i, j, 2) for i in range(2) for j in range(2)]
T2 = [unit(0, 0, 2), unit(0, 1, 2), unit(1, 1, 2)]
tup = list(product(range(4), repeat=4))
rep = sum(len(set(t)) < 4 for t in tup)
assert all(zero(s([E2[i] for i in t])) for t in tup)
print(f"s_4 on the M_2 basis: {len(tup)} tuples, {rep} with a repeat, {len(tup) - rep} without, all zero")

def insert(basis, v):                                  # echelon form mod P; True if v is new
    v = {k: c % P for k, c in v.items() if c % P}
    while v:
        k = min(v)
        if k not in basis:
            inv = pow(v[k], P - 2, P)
            basis[k] = {kk: c * inv % P for kk, c in v.items()}
            return True
        c = v[k]
        for kk, b in basis[k].items():
            v[kk] = (v.get(kk, 0) - c * b) % P
            if v[kk] == 0:
                del v[kk]
    return False
def rank(vs):
    basis = {}
    return sum(insert(basis, v) for v in vs)
def ident_dim(B, d):                                   # d! minus the rank of evaluation on basis tuples
    perms, n, rows = list(permutations(range(d))), len(B[0]), []
    for t in product(B, repeat=d):
        ws = [word([t[i] for i in p]) for p in perms]
        rows += [{j: w[r][c] for j, w in enumerate(ws) if w[r][c]} for r in range(n) for c in range(n)]
    return len(perms) - rank(rows)
dm = [ident_dim(E2, d) for d in (1, 2, 3, 4)]
dt = [ident_dim(T2, d) for d in (1, 2, 3, 4)]
print(f"multilinear identities, degree 1 to 4: M_2 {dm}, T_2 {dt}")
assert dm == [0, 0, 0, 1] and dt == [0, 0, 0, 6]
idx = {p: j for j, p in enumerate(permutations(range(4)))}
def pair_vec(a, b, c, d):                              # [x_a, x_b][x_c, x_d] over the 24 words
    v = {}
    for p, q, g in ((a, b, 1), (b, a, -1)):
        for r, t, h in ((c, d, 1), (d, c, -1)):
            v[idx[(p, q, r, t)]] = g * h
    return v
pairs = [(a, b) + tuple(x for x in range(4) if x not in (a, b)) for a in range(4) for b in range(a + 1, 4)]
vecs, s4 = [pair_vec(*q) for q in pairs], {j: sign(p) for p, j in idx.items()}
van = all(zero(mul(br(t[a], t[b]), br(t[c], t[d]))) for t in product(T2, repeat=4) for a, b, c, d in pairs)
print(f"T_2: {len(pairs)} products [x_a, x_b][x_c, x_d], rank {rank(vecs)}, rank with s_4 {rank(vecs + [s4])}, all zero on T_2: {van}")
assert rank(vecs) == 6 and rank(vecs + [s4]) == 6 and van

# Multilinearising [x, y]^2 = 0 on T_2, and setting the copies equal again.
f = lambda x1, x2, y1, y2: lin(lin(mul(br(x1, y1), br(x2, y2)), mul(br(x1, y2), br(x2, y1))),
                               lin(mul(br(x2, y1), br(x1, y2)), mul(br(x2, y2), br(x1, y1))))
lz = all(zero(f(*t)) for t in product(T2, repeat=4))
e12, e21 = E2[1], E2[2]
print(f"linearised [x, y]^2 zero on all 81 T_2 basis tuples: {lz}; on M_2 f(e12, e12, e21, e21) = {f(e12, e12, e21, e21)}, [e12, e21]^2 = {mul(br(e12, e21), br(e12, e21))}")
assert lz and f(e12, e12, e21, e21) == [[4, 0], [0, 4]]

# The Wagner-Hall identity: a 2 by 2 commutator squares to a scalar.
x, y = [[1, 2], [3, 4]], [[0, 1], [1, 0]]
c = br(x, y)
det = c[0][0] * c[1][1] - c[0][1] * c[1][0]
print(f"x = {x}, y = {y}, xy = {mul(x, y)}, yx = {mul(y, x)}, c = {c}, trace {c[0][0] + c[1][1]}, det {det}, c^2 = {mul(c, c)}")
assert mul(c, c) == [[-det, 0], [0, -det]]

# Road 3: seeded random integer matrices, entries -9 to 9.
state = 2026
def rnd():
    global state
    state = (state + 0x9E3779B97F4A7C15) & M64
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & M64
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & M64
    return z ^ (z >> 31)
def rmat(n, upper=False): return [[rnd() % 19 - 9 if c >= r or not upper else 0 for c in range(n)] for r in range(n)]
N, tally = 200, [0, 0, 0, 0]
for _ in range(N):
    a, b, cc, d = (rmat(2) for _ in range(4))
    tally[0] += zero(s([a, b, cc, d]))
    tally[1] += zero(s([a, b, cc]))
    tally[2] += zero(br(mul(br(a, b), br(a, b)), cc))
    u = [rmat(2, True) for _ in range(4)]
    tally[3] += zero(mul(br(u[0], u[1]), br(u[2], u[3])))
s6 = sum(zero(s([rmat(3) for _ in range(6)])) for _ in range(20))
print(f"random 2 by 2, {N} trials: s_4 zero {tally[0]}, s_3 zero {tally[1]}, [[x, y]^2, z] zero {tally[2]}")
print(f"random T_2, {N} trials: [x, y][z, w] zero {tally[3]}; random 3 by 3, 20 trials: s_6 zero {s6}")
assert tally == [N, 0, N, N] and s6 == 20

# What breaks.
g = lambda m: lin(word([m, m, m]), mul(m, m), -1)
print(f"mistake, x^3 - x^2 on the 4 units: zero {sum(zero(g(e)) for e in E2)} of 4; at 2I: {g([[2, 0], [0, 2]])}")
cc = br(unit(0, 1, 3), unit(1, 0, 3))
hall3 = br(mul(cc, cc), unit(0, 2, 3))
print(f"mistake, [[x, y]^2, z] on M_3 at e12, e21, e13: {hall3}")
assert sum(zero(g(e)) for e in E2) == 4 and g([[2, 0], [0, 2]]) == [[4, 0], [0, 4]] and hall3 == unit(0, 2, 3)
def qmul(a, b):                                        # quaternions as [1, i, j, k] parts
    (a1, a2, a3, a4), (b1, b2, b3, b4) = a, b
    return [a1*b1 - a2*b2 - a3*b3 - a4*b4, a1*b2 + a2*b1 + a3*b4 - a4*b3,
            a1*b3 - a2*b4 + a3*b1 + a4*b2, a1*b4 + a2*b3 - a3*b2 + a4*b1]
qi, qj = [0, 1, 0, 0], [0, 0, 1, 0]
qc = [p - q for p, q in zip(qmul(qi, qj), qmul(qj, qi))]
print(f"mistake, s_2 = xy - yx on the quaternions at i, j: {qc}")
print(f"mistake, [x, y][z, w] on M_2 at e12, e21, e12, e21: {mul(br(e12, e21), br(e12, e21))}")
assert qc == [0, 0, 0, 2] and mul(br(e12, e21), br(e12, e21)) == [[1, 0], [0, 1]]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
staircase in M_2: e11, e12, e22
order 123 sign +1 product [[0, 1], [0, 0]]
order 132 sign -1 product [[0, 0], [0, 0]]
order 213 sign -1 product [[0, 0], [0, 0]]
order 231 sign +1 product [[0, 0], [0, 0]]
order 312 sign +1 product [[0, 0], [0, 0]]
order 321 sign -1 product [[0, 0], [0, 0]]
s_3(e11, e12, e22) = [[0, 1], [0, 0]]; dimension bound s_5, Amitsur-Levitzki s_4
staircase in M_3: 120 orderings, 1 nonzero, s_5 = e13: True; dimension bound s_10, Amitsur-Levitzki s_6
staircase in M_4: 5040 orderings, 1 nonzero, s_7 = e14: True; dimension bound s_17, Amitsur-Levitzki s_8
s_4 on the M_2 basis: 256 tuples, 232 with a repeat, 24 without, all zero
multilinear identities, degree 1 to 4: M_2 [0, 0, 0, 1], T_2 [0, 0, 0, 6]
T_2: 6 products [x_a, x_b][x_c, x_d], rank 6, rank with s_4 6, all zero on T_2: True
linearised [x, y]^2 zero on all 81 T_2 basis tuples: True; on M_2 f(e12, e12, e21, e21) = [[4, 0], [0, 4]], [e12, e21]^2 = [[1, 0], [0, 1]]
x = [[1, 2], [3, 4]], y = [[0, 1], [1, 0]], xy = [[2, 1], [4, 3]], yx = [[3, 4], [1, 2]], c = [[-1, -3], [3, 1]], trace 0, det 8, c^2 = [[-8, 0], [0, -8]]
random 2 by 2, 200 trials: s_4 zero 200, s_3 zero 0, [[x, y]^2, z] zero 200
random T_2, 200 trials: [x, y][z, w] zero 200; random 3 by 3, 20 trials: s_6 zero 20
mistake, x^3 - x^2 on the 4 units: zero 4 of 4; at 2I: [[4, 0], [0, 4]]
mistake, [[x, y]^2, z] on M_3 at e12, e21, e13: [[0, 0, 1], [0, 0, 0], [0, 0, 0]]
mistake, s_2 = xy - yx on the quaternions at i, j: [0, 0, 0, 2]
mistake, [x, y][z, w] on M_2 at e12, e21, e12, e21: [[1, 0], [0, 1]]
ALL CHECKS PASS
```

### Rust

```rust
// Polynomial identities -- the check behind the card.  std only, no crates.
// Matrices are vectors of integer rows.  Three roads: exact evaluation on a spanning set
// (enough for a multilinear polynomial), the rank of the evaluation map on all multilinear
// words of one degree, and seeded random integer matrices (SplitMix64, the same in Python).
use std::collections::{BTreeMap, BTreeSet};
type M = Vec<Vec<i64>>;
type V = BTreeMap<usize, u64>;
const P: u64 = 1_000_003;

fn mul(a: &M, b: &M) -> M {
    let n = a.len();
    (0..n).map(|i| (0..n).map(|j| (0..n).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect()
}
fn lin(a: &M, b: &M, t: i64) -> M {
    a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| x + t * y).collect()).collect()
}
fn unit(i: usize, j: usize, n: usize) -> M {
    (0..n).map(|r| (0..n).map(|c| ((r, c) == (i, j)) as i64).collect()).collect()
}
fn word(ms: &[&M]) -> M { ms[1..].iter().fold(ms[0].clone(), |acc, m| mul(&acc, m)) }
fn sign(p: &[usize]) -> i64 {
    let inv: usize = (0..p.len()).map(|i| (i + 1..p.len()).filter(|&j| p[i] > p[j]).count()).sum();
    1 - 2 * (inv % 2) as i64
}
fn perms(n: usize) -> Vec<Vec<usize>> {                // lexicographic, as itertools gives them
    if n == 0 { return vec![vec![]]; }
    (0..n).flat_map(|f| perms(n - 1).into_iter().map(move |rest| {
        std::iter::once(f).chain(rest.into_iter().map(|r| if r >= f { r + 1 } else { r })).collect() })).collect()
}
fn tuples(m: usize, d: usize) -> Vec<Vec<usize>> {
    if d == 0 { return vec![vec![]]; }
    tuples(m, d - 1).into_iter().flat_map(|t| (0..m).map(move |i| { let mut u = t.clone(); u.push(i); u })).collect()
}
fn zero(a: &M) -> bool { a.iter().all(|r| r.iter().all(|&x| x == 0)) }
fn s(ms: &[M]) -> M {                                  // standard polynomial s_k
    perms(ms.len()).iter().fold(vec![vec![0; ms[0].len()]; ms[0].len()],
        |acc, p| lin(&acc, &word(&p.iter().map(|&i| &ms[i]).collect::<Vec<_>>()), sign(p)))
}
fn br(a: &M, b: &M) -> M { lin(&mul(a, b), &mul(b, a), -1) }
fn tb(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn pw(b: u64, e: u64) -> u64 { if e == 0 { 1 } else { pw(b * b % P, e / 2) * (if e % 2 == 1 { b } else { 1 }) % P } }
fn insert(basis: &mut BTreeMap<usize, V>, v: &BTreeMap<usize, i64>) -> bool {
    let mut v: V = v.iter().map(|(k, c)| (*k, c.rem_euclid(P as i64) as u64)).filter(|(_, c)| *c != 0).collect();
    while let Some((&k, &c)) = v.iter().next() {
        match basis.get(&k) {
            None => { let inv = pw(c, P - 2); basis.insert(k, v.iter().map(|(kk, x)| (*kk, x * inv % P)).collect()); return true; }
            Some(b) => for (kk, x) in b {
                let e = v.entry(*kk).or_insert(0);
                *e = (*e + P - c * x % P) % P;
                if *e == 0 { v.remove(kk); }
            },
        }
    }
    false
}
fn rank(vs: &[BTreeMap<usize, i64>]) -> usize { let mut b = BTreeMap::new(); vs.iter().filter(|v| insert(&mut b, v)).count() }
fn ident_dim(bs: &[M], d: usize) -> usize {           // d! minus the rank of evaluation on basis tuples
    let (ps, n) = (perms(d), bs[0].len());
    let mut rows = Vec::new();
    for t in tuples(bs.len(), d) {
        let ws: Vec<M> = ps.iter().map(|p| word(&p.iter().map(|&i| &bs[t[i]]).collect::<Vec<_>>())).collect();
        for (r, c) in (0..n * n).map(|k| (k / n, k % n)) {
            rows.push(ws.iter().enumerate().filter(|(_, w)| w[r][c] != 0).map(|(j, w)| (j, w[r][c])).collect()); }
    }
    ps.len() - rank(&rows)
}
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        z ^ (z >> 31)
    }
    fn mat(&mut self, n: usize, upper: bool) -> M {
        (0..n).map(|r| (0..n).map(|c| if c >= r || !upper { (self.next() % 19) as i64 - 9 } else { 0 }).collect()).collect()
    }
}

fn main() {
    // Road 1: the staircase e11, e12, e22, e23, ... has exactly one ordering that multiplies to nonzero.
    let stair = |n: usize| -> Vec<M> { (0..2 * n - 1).map(|k| unit(k / 2, (k + 1) / 2, n)).collect() };
    let st = stair(2);
    println!("staircase in M_2: e11, e12, e22");
    for p in perms(3) {
        println!("order {} sign {:+} product {:?}", p.iter().map(|i| (i + 1).to_string()).collect::<String>(),
                 sign(&p), word(&p.iter().map(|&i| &st[i]).collect::<Vec<_>>()));
    }
    println!("s_3(e11, e12, e22) = {:?}; dimension bound s_{}, Amitsur-Levitzki s_4", s(&st), 2 * 2 + 1);
    assert_eq!(s(&st), unit(0, 1, 2));
    for n in [3usize, 4] {
        let (st, ps) = (stair(n), perms(2 * n - 1));
        let nz = ps.iter().filter(|p| !zero(&word(&p.iter().map(|&i| &st[i]).collect::<Vec<_>>()))).count();
        println!("staircase in M_{}: {} orderings, {} nonzero, s_{} = e1{}: {}; dimension bound s_{}, Amitsur-Levitzki s_{}",
                 n, ps.len(), nz, 2 * n - 1, n, tb(s(&st) == unit(0, n - 1, n)), n * n + 1, 2 * n);
        assert!(nz == 1 && s(&st) == unit(0, n - 1, n));
    }
    // Road 2: a multilinear polynomial vanishes on an algebra iff it vanishes on a basis.
    let e2: Vec<M> = (0..4).map(|m| unit(m / 2, m % 2, 2)).collect();
    let t2: Vec<M> = vec![unit(0, 0, 2), unit(0, 1, 2), unit(1, 1, 2)];
    let tup = tuples(4, 4);
    let rep = tup.iter().filter(|t| t.iter().collect::<BTreeSet<_>>().len() < 4).count();
    assert!(tup.iter().all(|t| zero(&s(&t.iter().map(|&i| e2[i].clone()).collect::<Vec<_>>()))));
    println!("s_4 on the M_2 basis: {} tuples, {} with a repeat, {} without, all zero", tup.len(), rep, tup.len() - rep);
    let dm: Vec<usize> = (1..=4).map(|d| ident_dim(&e2, d)).collect();
    let dt: Vec<usize> = (1..=4).map(|d| ident_dim(&t2, d)).collect();
    println!("multilinear identities, degree 1 to 4: M_2 {:?}, T_2 {:?}", dm, dt);
    assert!(dm == vec![0, 0, 0, 1] && dt == vec![0, 0, 0, 6]);
    let p4 = perms(4);
    let idx = |q: [usize; 4]| p4.iter().position(|p| p[..] == q[..]).unwrap();
    let pairs: Vec<[usize; 4]> = (0..4).flat_map(|a| (a + 1..4).map(move |b| {
        let r: Vec<usize> = (0..4).filter(|x| *x != a && *x != b).collect(); [a, b, r[0], r[1]] })).collect();
    let vecs: Vec<BTreeMap<usize, i64>> = pairs.iter().map(|&[a, b, c, d]| [(a, b, 1), (b, a, -1)].iter().flat_map(|&(p, q, g)|
        [(c, d, 1), (d, c, -1)].map(|(r, t, h)| (idx([p, q, r, t]), g * h))).collect()).collect();
    let s4: BTreeMap<usize, i64> = p4.iter().enumerate().map(|(j, p)| (j, sign(p))).collect();
    let both: Vec<_> = vecs.iter().cloned().chain([s4]).collect();
    let van = tuples(3, 4).iter().all(|t| pairs.iter().all(|&[a, b, c, d]| zero(&mul(&br(&t2[t[a]], &t2[t[b]]), &br(&t2[t[c]], &t2[t[d]])))));
    println!("T_2: {} products [x_a, x_b][x_c, x_d], rank {}, rank with s_4 {}, all zero on T_2: {}", pairs.len(), rank(&vecs), rank(&both), tb(van));
    assert!(rank(&vecs) == 6 && rank(&both) == 6 && van);
    // Multilinearising [x, y]^2 = 0 on T_2, and setting the copies equal again.
    let f = |x1: &M, x2: &M, y1: &M, y2: &M| -> M {
        lin(&lin(&mul(&br(x1, y1), &br(x2, y2)), &mul(&br(x1, y2), &br(x2, y1)), 1),
            &lin(&mul(&br(x2, y1), &br(x1, y2)), &mul(&br(x2, y2), &br(x1, y1)), 1), 1)
    };
    let lz = tuples(3, 4).iter().all(|t| zero(&f(&t2[t[0]], &t2[t[1]], &t2[t[2]], &t2[t[3]])));
    let (e12, e21) = (&e2[1], &e2[2]);
    let sq = mul(&br(e12, e21), &br(e12, e21));
    println!("linearised [x, y]^2 zero on all 81 T_2 basis tuples: {}; on M_2 f(e12, e12, e21, e21) = {:?}, [e12, e21]^2 = {:?}", tb(lz), f(e12, e12, e21, e21), sq);
    assert!(lz && f(e12, e12, e21, e21) == vec![vec![4, 0], vec![0, 4]]);
    // The Wagner-Hall identity: a 2 by 2 commutator squares to a scalar.
    let (x, y): (M, M) = (vec![vec![1, 2], vec![3, 4]], vec![vec![0, 1], vec![1, 0]]);
    let c = br(&x, &y);
    let det = c[0][0] * c[1][1] - c[0][1] * c[1][0];
    println!("x = {:?}, y = {:?}, xy = {:?}, yx = {:?}, c = {:?}, trace {}, det {}, c^2 = {:?}", x, y, mul(&x, &y), mul(&y, &x), c, c[0][0] + c[1][1], det, mul(&c, &c));
    assert_eq!(mul(&c, &c), vec![vec![-det, 0], vec![0, -det]]);
    // Road 3: seeded random integer matrices, entries -9 to 9.
    let mut rng = Rng(2026);
    let (n, mut tally) = (200usize, [0usize; 4]);
    for _ in 0..n {
        let (a, b, cc, d) = (rng.mat(2, false), rng.mat(2, false), rng.mat(2, false), rng.mat(2, false));
        tally[0] += zero(&s(&[a.clone(), b.clone(), cc.clone(), d])) as usize;
        tally[1] += zero(&s(&[a.clone(), b.clone(), cc.clone()])) as usize;
        tally[2] += zero(&br(&mul(&br(&a, &b), &br(&a, &b)), &cc)) as usize;
        let u: Vec<M> = (0..4).map(|_| rng.mat(2, true)).collect();
        tally[3] += zero(&mul(&br(&u[0], &u[1]), &br(&u[2], &u[3]))) as usize;
    }
    let s6 = (0..20).filter(|_| zero(&s(&(0..6).map(|_| rng.mat(3, false)).collect::<Vec<_>>()))).count();
    println!("random 2 by 2, {} trials: s_4 zero {}, s_3 zero {}, [[x, y]^2, z] zero {}", n, tally[0], tally[1], tally[2]);
    println!("random T_2, {} trials: [x, y][z, w] zero {}; random 3 by 3, 20 trials: s_6 zero {}", n, tally[3], s6);
    assert!(tally == [n, 0, n, n] && s6 == 20);
    // What breaks.
    let g = |m: &M| lin(&word(&[m, m, m]), &mul(m, m), -1);
    let two: M = vec![vec![2, 0], vec![0, 2]];
    let gz = e2.iter().filter(|e| zero(&g(e))).count();
    println!("mistake, x^3 - x^2 on the 4 units: zero {} of 4; at 2I: {:?}", gz, g(&two));
    let hall3 = br(&mul(&br(&unit(0, 1, 3), &unit(1, 0, 3)), &br(&unit(0, 1, 3), &unit(1, 0, 3))), &unit(0, 2, 3));
    println!("mistake, [[x, y]^2, z] on M_3 at e12, e21, e13: {:?}", hall3);
    assert!(gz == 4 && g(&two) == vec![vec![4, 0], vec![0, 4]] && hall3 == unit(0, 2, 3));
    let qmul = |a: [i64; 4], b: [i64; 4]| -> [i64; 4] {
        [a[0] * b[0] - a[1] * b[1] - a[2] * b[2] - a[3] * b[3], a[0] * b[1] + a[1] * b[0] + a[2] * b[3] - a[3] * b[2],
         a[0] * b[2] - a[1] * b[3] + a[2] * b[0] + a[3] * b[1], a[0] * b[3] + a[1] * b[2] - a[2] * b[1] + a[3] * b[0]]
    };
    let (qi, qj) = ([0, 1, 0, 0], [0, 0, 1, 0]);
    let qc: Vec<i64> = (0..4).map(|k| qmul(qi, qj)[k] - qmul(qj, qi)[k]).collect();
    println!("mistake, s_2 = xy - yx on the quaternions at i, j: {:?}", qc);
    println!("mistake, [x, y][z, w] on M_2 at e12, e21, e12, e21: {:?}", sq);
    assert!(qc == vec![0, 0, 0, 2] && sq == vec![vec![1, 0], vec![0, 1]]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
staircase in M_2: e11, e12, e22
order 123 sign +1 product [[0, 1], [0, 0]]
order 132 sign -1 product [[0, 0], [0, 0]]
order 213 sign -1 product [[0, 0], [0, 0]]
order 231 sign +1 product [[0, 0], [0, 0]]
order 312 sign +1 product [[0, 0], [0, 0]]
order 321 sign -1 product [[0, 0], [0, 0]]
s_3(e11, e12, e22) = [[0, 1], [0, 0]]; dimension bound s_5, Amitsur-Levitzki s_4
staircase in M_3: 120 orderings, 1 nonzero, s_5 = e13: True; dimension bound s_10, Amitsur-Levitzki s_6
staircase in M_4: 5040 orderings, 1 nonzero, s_7 = e14: True; dimension bound s_17, Amitsur-Levitzki s_8
s_4 on the M_2 basis: 256 tuples, 232 with a repeat, 24 without, all zero
multilinear identities, degree 1 to 4: M_2 [0, 0, 0, 1], T_2 [0, 0, 0, 6]
T_2: 6 products [x_a, x_b][x_c, x_d], rank 6, rank with s_4 6, all zero on T_2: True
linearised [x, y]^2 zero on all 81 T_2 basis tuples: True; on M_2 f(e12, e12, e21, e21) = [[4, 0], [0, 4]], [e12, e21]^2 = [[1, 0], [0, 1]]
x = [[1, 2], [3, 4]], y = [[0, 1], [1, 0]], xy = [[2, 1], [4, 3]], yx = [[3, 4], [1, 2]], c = [[-1, -3], [3, 1]], trace 0, det 8, c^2 = [[-8, 0], [0, -8]]
random 2 by 2, 200 trials: s_4 zero 200, s_3 zero 0, [[x, y]^2, z] zero 200
random T_2, 200 trials: [x, y][z, w] zero 200; random 3 by 3, 20 trials: s_6 zero 20
mistake, x^3 - x^2 on the 4 units: zero 4 of 4; at 2I: [[4, 0], [0, 4]]
mistake, [[x, y]^2, z] on M_3 at e12, e21, e13: [[0, 0, 1], [0, 0, 0], [0, 0, 0]]
mistake, s_2 = xy - yx on the quaternions at i, j: [0, 0, 0, 2]
mistake, [x, y][z, w] on M_2 at e12, e21, e12, e21: [[1, 0], [0, 1]]
ALL CHECKS PASS
```

### Lean

Lean proves Amitsur-Levitzki and the Wagner-Hall law for 2 by 2 matrices, and the staircase bound for every n.

- Take a commutative ring $`R`$ and any four matrices in $`M_2(R)`$. Then $`s_4`$ of them is 0.
- Take a commutative ring $`R`$ and x, y, z in $`M_2(R)`$. Then $`[x, y]^2 z - z [x, y]^2 = 0`$.
- Take a nonzero commutative ring $`R`$ and a multilinear polynomial of degree d < 2n with a coefficient 1. Then some d matrices in $`M_n(R)`$ make it nonzero.
- Take the staircase $`e_{11}, e_{12}, e_{22}`$ in $`M_2(\mathbb{Q})`$. Then $`s_3`$ of it is $`e_{12}`$.
- The opening example's xy, yx, c, trace, determinant and $`c^2`$ hold as printed.
- The two matrix rows of What breaks hold: the triangular law gives I, and Wagner-Hall on 3 by 3 gives $`e_{13}`$.

The Python and Rust checks keep the rank counts 1 and 6, the $`T_2`$ laws, the random trials and the quaternion example.

```lean
-- Rings with a polynomial identity: the 2 by 2 matrices over any commutative ring satisfy the standard polynomial s_4 and the Wagner-Hall law, and no multilinear law of degree below 2n holds for n by n matrices.
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Matrix.Basis
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic

open Matrix

/-- The standard polynomial `s_k` evaluated at `a_1, ..., a_k` in a ring `A`: the signed sum,
over all orderings `σ` of the `k` inputs, of the product `a_{σ(1)} a_{σ(2)} ... a_{σ(k)}`. -/
def standardPoly {A : Type*} [Ring A] (k : ℕ) (a : Fin k → A) : A :=
  ∑ σ : Equiv.Perm (Fin k), ((Equiv.Perm.sign σ : ℤˣ) : ℤ) • (List.ofFn fun i => a (σ i)).prod

/-- Base case of the cofactor-style recursion for the standard polynomial. -/
theorem standardPoly_zero {A : Type*} [Ring A] (a : Fin 0 → A) : standardPoly 0 a = 1 := by
  simp [standardPoly]

/-- Expansion of `s_(k+1)` along the first slot: choose which input goes first. -/
theorem standardPoly_succ {A : Type*} [Ring A] (k : ℕ) (a : Fin (k + 1) → A) :
    standardPoly (k + 1) a = ∑ p : Fin (k + 1),
      ((if p = 0 then 1 else -1 : ℤ)) •
        (a p * standardPoly k (fun j => a (Equiv.swap 0 p j.succ))) := by
  unfold standardPoly
  rw [← Equiv.sum_comp Equiv.Perm.decomposeFin.symm, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Finset.mul_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [Equiv.Perm.decomposeFin.symm_sign, List.ofFn_succ, List.prod_cons]
  simp only [Equiv.Perm.decomposeFin_symm_apply_zero, Equiv.Perm.decomposeFin_symm_apply_succ]
  rw [mul_smul_comm, smul_smul]
  congr 1
  split_ifs <;> simp

/-- A product of matrix units `e_(r_i, c_i)` taken in order is `e_(r_first, c_last)` when the
units chain (`c_i = r_(i+1)` for each `i`), and `0` otherwise. -/
theorem prod_ofFn_single {n : ℕ} {R : Type*} [CommRing R] {ι : Type*} (r c : ι → Fin n) :
    ∀ (k : ℕ) (f : Fin (k + 1) → ι),
    (List.ofFn fun i => (single (r (f i)) (c (f i)) (1 : R))).prod =
      if (∀ i : Fin k, c (f i.castSucc) = r (f i.succ)) then
        single (r (f 0)) (c (f (Fin.last k))) 1 else 0
  | 0, f => by simp
  | k + 1, f => by
    rw [List.ofFn_succ, List.prod_cons, prod_ofFn_single r c k (fun i => f i.succ)]
    simp only [Fin.forall_fin_succ, Fin.castSucc_zero, Fin.succ_zero_eq_one, Fin.succ_last,
      Fin.succ_castSucc]
    by_cases h0 : c (f 0) = r (f 1)
    · by_cases h : ∀ i : Fin k, c (f i.succ.castSucc) = r (f i.succ.succ)
      · simp only [h, h0, implies_true, and_self, ↓reduceIte, single_mul_single_same, mul_one]
      · simp only [h, and_false, ↓reduceIte, mul_zero]
    · simp only [h0, false_and, ↓reduceIte]
      split_ifs
      · exact single_mul_single_of_ne (c := (1 : R)) _ _ _ h0 _
      · rw [mul_zero]

/-- Amitsur-Levitzki for n = 2: over every commutative ring `R`, the standard polynomial `s_4`
is a polynomial identity of the 2 by 2 matrices, `s_4(a_1, a_2, a_3, a_4) = 0` for all inputs. -/
theorem standard_four_vanishes_on_two_by_two_matrices (R : Type*) [CommRing R]
    (a : Fin 4 → Matrix (Fin 2) (Fin 2) R) : standardPoly 4 a = 0 := by
  simp only [standardPoly_succ, standardPoly_zero, Fin.sum_univ_succ, Fin.sum_univ_zero]
  simp [Equiv.swap_apply_def]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- The staircase lower bound: over a nonzero commutative ring `R`, the n by n matrices satisfy no
multilinear law of degree `d < 2n`. A multilinear polynomial of degree `d` is a combination of the
`d!` words `x_{σ(1)} ... x_{σ(d)}` with coefficients `c σ`; if some coefficient is 1, then some
choice of `d` matrices makes it nonzero. -/
theorem no_multilinear_identity_below_twice_size (R : Type*) [CommRing R] [Nontrivial R]
    (n d : ℕ) (hd : d < 2 * n) (c : Equiv.Perm (Fin d) → R) (hc : ∃ τ, c τ = 1) :
    ∃ a : Fin d → Matrix (Fin n) (Fin n) R,
      ∑ σ : Equiv.Perm (Fin d), c σ • (List.ofFn fun i => a (σ i)).prod ≠ 0 := by
  obtain ⟨τ, hτ⟩ := hc
  have : NeZero n := ⟨by omega⟩
  cases d with
  | zero =>
    refine ⟨fun _ => 0, ?_⟩
    have hτ1 : τ = 1 := Subsingleton.elim _ _
    subst hτ1
    rw [Fintype.sum_subsingleton _ 1, hτ]
    simp
  | succ k =>
    -- the staircase e_(0,0), e_(0,1), e_(1,1), e_(1,2), ..., placed in the order τ picks
    let row : Fin (k + 1) → Fin n := fun j => ⟨(j : ℕ) / 2, by omega⟩
    let col : Fin (k + 1) → Fin n := fun j => ⟨((j : ℕ) + 1) / 2, by omega⟩
    refine ⟨fun j => single (row (τ⁻¹ j)) (col (τ⁻¹ j)) 1, ?_⟩
    have key : ∀ σ : Equiv.Perm (Fin (k + 1)),
        (List.ofFn fun i => single (row (τ⁻¹ (σ i))) (col (τ⁻¹ (σ i))) (1 : R)).prod =
          if σ = τ then single (row 0) (col (Fin.last k)) 1 else 0 := by
      intro σ
      rw [prod_ofFn_single row col k (fun i => τ⁻¹ (σ i))]
      by_cases hσ : σ = τ
      · subst hσ
        simp [row, col]
      · simp only [hσ, ↓reduceIte, ite_eq_right_iff]
        intro h
        exfalso
        apply hσ
        have hmono : StrictMono (fun i => τ⁻¹ (σ i)) := by
          rw [Fin.strictMono_iff_lt_succ]
          intro i
          have h1 := h i
          have hne : τ⁻¹ (σ i.castSucc) ≠ τ⁻¹ (σ i.succ) := by
            intro he
            exact (Fin.castSucc_lt_succ (i := i)).ne (σ.injective ((τ⁻¹).injective he))
          simp only [row, col, Fin.ext_iff] at h1
          rw [Fin.lt_def]
          have := Fin.val_ne_of_ne hne
          omega
        have hid := hmono.eq_id
        ext i
        have := congrFun hid i
        simp only [id] at this
        rw [Equiv.Perm.inv_eq_iff_eq] at this
        rw [this]
    simp_rw [key]
    rw [Finset.sum_eq_single τ]
    · simp only [↓reduceIte, hτ, one_smul]
      intro h
      have := congrFun (congrFun h (row 0)) (col (Fin.last k))
      simp at this
    · intro b _ hb
      simp [hb]
    · simp

/-- The Wagner-Hall law: for 2 by 2 matrices over a commutative ring, the square of a commutator
`[x, y] = xy - yx` commutes with every matrix, so `[[x, y]^2, z] = 0`, a law of degree 5. -/
theorem commutator_square_commutes_two_by_two (R : Type*) [CommRing R]
    (x y z : Matrix (Fin 2) (Fin 2) R) :
    (x * y - y * x) ^ 2 * z - z * (x * y - y * x) ^ 2 = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

-- The staircase e11, e12, e22 in M_2(Q): s_3(e11, e12, e22) = e12, so M_2(Q) has no law of degree 3.
example : standardPoly 3 ![(single 0 0 1 : Matrix (Fin 2) (Fin 2) ℚ), single 0 1 1, single 1 1 1]
    = single 0 1 1 := by
  simp only [standardPoly_succ, standardPoly_zero, Fin.sum_univ_succ, Fin.sum_univ_zero]
  simp [Equiv.swap_apply_def]

-- The opening example: x = [[1, 2], [3, 4]], y = [[0, 1], [1, 0]].
example : !![(1 : ℚ), 2; 3, 4] * !![0, 1; 1, 0] = !![2, 1; 4, 3] := by
  simp
example : !![(0 : ℚ), 1; 1, 0] * !![1, 2; 3, 4] = !![3, 4; 1, 2] := by
  simp
example : !![(1 : ℚ), 2; 3, 4] * !![0, 1; 1, 0] - !![0, 1; 1, 0] * !![1, 2; 3, 4]
    = !![-1, -3; 3, 1] := by
  simp
  norm_num
example : trace !![(-1 : ℚ), -3; 3, 1] = 0 ∧ det !![(-1 : ℚ), -3; 3, 1] = 8 := by
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
  norm_num
example : !![(-1 : ℚ), -3; 3, 1] ^ 2 = !![-8, 0; 0, -8] := by
  simp [sq]
  norm_num

-- What breaks: the triangular law [x, y][z, w] = 0 fails in M_2(Q) at e12, e21, e12, e21.
example : ((single 0 1 1 : Matrix (Fin 2) (Fin 2) ℚ) * single 1 0 1 - single 1 0 1 * single 0 1 1) ^ 2
    = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_two, single]

-- What breaks: the Wagner-Hall law fails for 3 by 3 matrices at e12, e21, e13, giving e13.
example :
    let c : Matrix (Fin 3) (Fin 3) ℚ := single 0 1 1 * single 1 0 1 - single 1 0 1 * single 0 1 1
    c ^ 2 * single 0 2 1 - single 0 2 1 * c ^ 2 = single 0 2 1 := by
  intro c
  ext i j
  fin_cases i <;> fin_cases j <;> simp [c, sq, Matrix.mul_apply, Fin.sum_univ_three, single]

#print axioms standardPoly_zero
#print axioms standardPoly_succ
#print axioms prod_ofFn_single
#print axioms standard_four_vanishes_on_two_by_two_matrices
#print axioms no_multilinear_identity_below_twice_size
#print axioms commutator_square_commutes_two_by_two
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'standardPoly_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'standardPoly_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'prod_ofFn_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'standard_four_vanishes_on_two_by_two_matrices' depends on axioms: [propext, Classical.choice, Quot.sound]
'no_multilinear_identity_below_twice_size' depends on axioms: [propext, Classical.choice, Quot.sound]
'commutator_square_commutes_two_by_two' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many multilinear laws of degrees 1 to 4 does a commutative algebra obey? Call `ident_dim` on the diagonal matrices, `[unit(0, 0, 2), unit(1, 1, 2)]`. The answer is 0, 1, 5, 23: every multilinear polynomial whose coefficients add to 0.
> - Guess first: does $`s_5`$ vanish on 3 by 3 matrices? Change the `range(6)` in the `s6` line to `range(5)`. None of the 20 random trials gives 0, as the staircase predicts.
> - Guess first: in the Wagner-Hall example, put x = `[[0, 1], [0, 0]]` and y = `[[0, 0], [1, 0]]`. Then c = `[[1, 0], [0, -1]]`, det c = −1, and $`c^2`$ = I: again minus the determinant times I.
> - Guess first: does $`s_3`$ ever vanish on random 2 by 2 matrices? The `s_3 zero` count is 0 of 200: a non-law fails almost everywhere, not just at the staircase.

---

## The usual mistake

> [!warning]
> **Testing a law on a basis when it is not multilinear.** A polynomial such as $`x^3 - x^2`$ is zero on all four matrix units of $`M_2(\mathbb{Q})`$, yet it is 4I at x = 2I. Basis values fix the values on sums only when the polynomial is linear in each letter. Multilinearise first (Step 1), then test on a basis.
>
> Smaller traps:
> - **Taking the dimension bound for the answer.** Counting spanning elements gives $`s_{n^2+1}`$: $`s_{10}`$ for 3 by 3 matrices. The truth is $`s_6`$, and only Amitsur-Levitzki gets there.
> - **Forgetting that coefficients must commute.** Over the quaternions even a 1 by 1 matrix ring fails $`s_2`$: $`ij - ji = 2k`$.
> - **Reading least degree as "same laws".** $`M_2(\mathbb{Q})`$ and $`T_2(\mathbb{Q})`$ both have least degree 4, but $`[x, y][z, w]`$ is 0 on one and I on the other at $`e_{12}, e_{21}, e_{12}, e_{21}`$.

---

## Where you meet it in real life

- **Projective geometry.** A projective plane can be built from a division ring, and the plane's geometry reflects the ring's algebra. Hall used the law $`[[x, y]^2, z] = 0`$ in his 1943 work on projective planes: a division ring that obeys it is a field or a quaternion algebra over its centre.
- **Division algebras.** A division algebra of dimension $`n^2`$ over its centre becomes $`M_n`$ once the field is enlarged, so it obeys $`s_{2n}`$ ([Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md)). The quaternions, dimension 4 over $`\mathbb{R}`$, obey $`s_4`$ though they are not commutative.
- **Representation theory.** An algebra over the complex numbers that obeys a law of degree 2n has no irreducible representation by matrices larger than n by n. The image of such a representation is a full matrix ring, and Step 3 bounds its size. The next card grows this into Kaplansky's theorem.
- **Algebras in characteristic p.** Over the field with p elements, the differential operators on a line obey a polynomial identity, because the p-th powers of x and of d/dx are central. So every irreducible representation is finite-dimensional. Over $`\mathbb{Q}`$ they obey no law, and no irreducible representation is finite-dimensional.
- **Invariant theory.** The polynomial functions of several matrices that do not change under a common change of basis are built from traces of products. Procesi and Razmyslov showed in the 1970s that every relation among these traces follows from Cayley-Hamilton, the same source as the Wagner-Hall law.

> **Say it back**
> A polynomial identity is a fixed expression in noncommuting letters that is zero for every input from a ring. A commutative ring obeys xy − yx = 0; the n by n matrices obey the standard polynomial $`s_{2n}`$, the signed sum of all orderings of 2n letters, and nothing shorter. The staircase $`e_{11}, e_{12}, e_{22}`$ gives $`s_3 = e_{12}`$, which rules out degree 3 for 2 by 2 matrices. A multilinear law needs testing only on a basis, so an algebra spanned by m elements obeys $`s_{m+1}`$, and $`s_4`$ on 2 by 2 matrices is a finite check. So every finite-dimensional algebra is PI, and laws pass to subalgebras, quotients and products.

---

## What this builds on

- [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md): matrix units and their product rule $`e_{ij} e_{kl}`$, which drive the staircase.
- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): matrix rings over division rings as the building blocks, and the triangular ring $`T_2(\mathbb{Q})`$ as the one that does not split.
- [Permutations](../../03-Algebra/08-Groups/03-permutations-and-the-symmetric-group.md): orderings of letters and their signs, which define $`s_k`$.
- [Determinants](../../03-Algebra/05-Solving%20Systems/04-determinants.md): the model of an alternating function, linear in each slot and zero when two slots agree.
- [Cayley-Hamilton and the minimal polynomial](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/08-cayley-hamilton-and-minimal-polynomial.md): every matrix satisfies its characteristic polynomial, which gives the Wagner-Hall law and Rosset's proof.
- [Matrix multiplication](../../03-Algebra/04-Matrices/03-matrix-multiplication.md): row-by-column products and $`\mathrm{tr}(xy) = \mathrm{tr}(yx)`$.

## Where this goes next

- [Kaplansky's and Posner's theorems](15-kaplansky-and-posner-theorems-for-pi-rings.md): the next card. A primitive PI ring is finite-dimensional over its centre, and Posner's theorem extends this to prime PI rings through central polynomials.
- [The Weyl algebra](../13-Ring%20Constructions/02-weyl-algebras-and-differential-operators.md): differential operators, not PI over $`\mathbb{Q}`$ but PI over the field with p elements.
- [The quantum plane](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/10-quantum-plane-and-q-binomial-coefficients.md): $`yx = qxy`$, PI exactly when q is a root of unity.
- [Units and idempotents](16-units-idempotents-and-dedekind-finite-rings.md), [Von Neumann regular rings](17-von-neumann-regular-rings.md), [Semirings](18-semirings-and-max-plus-algebra.md) and [Near-rings](19-near-rings-and-near-fields.md): the shelf's other cards: special elements, regular rings, and structures with fewer axioms.

The question this card leaves open: once a ring obeys some law, how far is it from a matrix ring over a commutative ring, and what does its centre look like?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Amitsur, A. S., and J. Levitzki. "Minimal identities for algebras." *Proceedings of the American Mathematical Society* 1 (1950): 449–463. [doi:10.1090/S0002-9939-1950-0036751-9](https://doi.org/10.1090/S0002-9939-1950-0036751-9). The theorem that $`s_{2n}`$ is an identity of n by n matrices, with the staircase showing 2n is least.
- Rosset, Shmuel. "A new proof of the Amitsur-Levitski identity." *Israel Journal of Mathematics* 23 (1976): 187–188. [doi:10.1007/BF02756797](https://doi.org/10.1007/BF02756797). The two-page Grassmann-algebra proof outlined in Step 4.
- Drensky, Vesselin, and Edward Formanek. *Polynomial Identity Rings*. Advanced Courses in Mathematics CRM Barcelona, Birkhäuser, 2004. [doi:10.1007/978-3-0348-7934-7](https://doi.org/10.1007/978-3-0348-7934-7). Definitions, multilinearisation, standard polynomials, the Wagner-Hall identity and the identities of 2 by 2 matrices.
- McConnell, J. C., and J. C. Robson. *Noncommutative Noetherian Rings*. Graduate Studies in Mathematics 30, American Mathematical Society, 2001. [doi:10.1090/gsm/030](https://doi.org/10.1090/gsm/030). Chapter 13: PI rings, their closure properties and rings finite over a commutative subring.
