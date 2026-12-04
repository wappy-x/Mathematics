# Orders in quaternion algebras: the Hurwitz integers, with 24 units and a division algorithm, form a maximal order in Hamilton's quaternions over Q, and the Lipschitz quaternions with 8 units do not

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Orders in quaternion algebras

---

## General Overview

Divide 7 + 3i by 1 + i + j + k in Hamilton's quaternions. The exact answer is 2.5 − i − j − 2.5k, with two halves in it. Round it to the whole quaternion 2 − i − j − 2k, and 1 + i is left over. That remainder has size 2, measured by the norm (the sum of the squares of the four coordinates). The divisor has norm 4. The remainder is smaller, as in long division of whole numbers.

That step does not always work with whole coordinates alone. Divide 1 + i + j + k by 2. The exact answer is (1 + i + j + k)/2, and no whole quaternion lies closer to it than 0 does. The best remainder has norm 4, no smaller than the divisor's norm 4. Hurwitz's repair, from 1896, is to admit the quaternions whose four coordinates are all halves of odd numbers. With them, 2 divides 1 + i + j + k exactly.

The whole quaternions are the **Lipschitz quaternions** L. The enlarged set is the **Hurwitz quaternions** H. H has 24 elements of norm 1 where L has 8. It has a division algorithm. It also gives a short proof that every whole number is a sum of four squares. For 7, Euclid's algorithm in H produces 7 = 4 + 1 + 1 + 1.

The same thing happens one dimension down. In [Rings of integers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/03-rings-of-integers-and-integral-bases.md), the whole numbers of $`\mathbb{Q}(\sqrt{-3})`$ need the half-integer $`(1 + \sqrt{-3})/2`$. H is the quaternion version of that surprise. The general word for such a ring is an **order**.

**An order is a subring of a quaternion algebra that is also a lattice of rank 4; the Hurwitz order, of reduced discriminant 2, contains the Lipschitz order, of reduced discriminant 4, with index 2, is maximal, and has a division algorithm, which makes every prime a sum of four squares.**

**What kind of fact this is:** definitions (order, discriminant, maximal order, Eichler order) and theorems. The discriminants, the index, maximality, the 24 units, the division algorithm and Hurwitz's four-square proof are proved on this card in Why it works. The isomorphism of the unit group with SL(2, 3), the local-global principle for orders and the Eichler mass formula are stated with sources. The checks compare element orders with SL(2, 3) and print the mass 1/24.

### The picture: two orders, one inside the other

```mermaid
flowchart LR
    L["Lipschitz order L<br/>whole coordinates<br/>8 units, reduced discriminant 4"] -->|"add omega = (1+i+j+k)/2<br/>index 2"| H["Hurwitz order H<br/>all whole or all halves<br/>24 units, reduced discriminant 2"]
    H -->|"dual lattice: 4 classes,<br/>only 1 with whole norm"| M["no larger order:<br/>H is maximal"]
    H -->|"every point within<br/>distance squared 1/2"| E["division with remainder"]
    E --> P["every left ideal is principal"]
    P --> F["every prime is a norm:<br/>7 = 4 + 1 + 1 + 1"]
```

---

## The formula

B is Hamilton's quaternion algebra over Q. Its elements are $`x_0 + x_1 i + x_2 j + x_3 k`$ with $`x_0, \ldots, x_3`$ rational, where $`i^2 = j^2 = -1`$ and $`ij = -ji = k`$. Its sibling card, [Quaternion algebras over Q](10-quaternion-algebras-over-the-rationals.md), writes it $`(-1, -1)_{\mathbb{Q}}`$.

The **conjugate** $`\bar{x}`$ flips the signs of the i, j and k parts; the sibling card writes it $`x^*`$. Two numbers come from it:

```math
\mathrm{nrd}(x) = x\bar{x} = x_0^2 + x_1^2 + x_2^2 + x_3^2, \qquad \mathrm{trd}(x) = x + \bar{x} = 2x_0
```

**Read it aloud:** the reduced norm is x times its conjugate, the sum of the four squares; the reduced trace is x plus its conjugate, twice the first coordinate.

An **order** O is a subring of B that contains 1 and is a lattice of rank 4. That means it is the set of whole-number combinations of four elements $`e_1, e_2, e_3, e_4`$ that span B over Q. Its **discriminant** is a determinant of traces:

```math
\mathrm{disc}(O) = \det\big[\mathrm{trd}(e_m e_n)\big]_{m,n=1}^{4}, \qquad \mathrm{discrd}(O) = \sqrt{\lvert \mathrm{disc}(O)\rvert}
```

**Read it aloud:** take the reduced trace of every product of two basis elements, and take the determinant of that 4 by 4 table. The reduced discriminant is the square root of its size.

If an order O sits inside a larger order O′ with index $`[O' : O]`$ (the number of copies of O that tile O′), then

```math
\mathrm{discrd}(O) = [O' : O] \cdot \mathrm{discrd}(O')
```

**Read it aloud:** shrinking an order by an index multiplies its reduced discriminant by that index.

The two orders of the card are

```math
L = \mathbb{Z} + \mathbb{Z}i + \mathbb{Z}j + \mathbb{Z}k, \qquad H = \mathbb{Z} + \mathbb{Z}i + \mathbb{Z}j + \mathbb{Z}\omega, \quad \omega = \tfrac{1}{2}(1 + i + j + k)
```

**Read it aloud:** L is the quaternions with four whole coordinates; H adds ω, so its elements have four whole coordinates or four halves of odd numbers.

Their reduced discriminants are 4 and 2, and the index is 2. The division property of H reads

```math
\text{for } a, b \in H,\ b \neq 0: \quad a = qb + r \ \text{ with } q, r \in H \text{ and } \mathrm{nrd}(r) < \mathrm{nrd}(b)
```

**Read it aloud:** any Hurwitz quaternion can be divided by any nonzero one, leaving a remainder of smaller norm.

On the example, a = 7 + 3i, b = 1 + i + j + k, q = 2 − i − j − 2k and r = 1 + i, with norms 2 < 4.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`B`$ | Hamilton's quaternions with rational coordinates | $`(-1, -1)_{\mathbb{Q}}`$ | — |
| $`i, j, k`$ | the three square roots of −1 that define B | $`ij = k`$, $`ji = -k`$ | — |
| $`x_0, \ldots, x_3`$, $`\bar{x}`$ | the coordinates of x; its conjugate, with the i, j, k signs flipped | $`\overline{1+i+j+k} = 1-i-j-k`$ | — |
| $`\mathrm{nrd}(x)`$ | reduced norm: the sum of the four squares | $`\mathrm{nrd}(1+i) = 2`$, $`\mathrm{nrd}(1+i+j+k) = 4`$ | a bigger divisor allows a bigger remainder |
| $`\mathrm{trd}(x)`$ | reduced trace: twice the first coordinate | $`\mathrm{trd}(\omega) = 1`$ | — |
| $`O`$, $`O'`$, $`e_1, \ldots, e_4`$ | an order, a larger order, and a basis as a lattice | $`H`$ with basis $`1, i, j, \omega`$ | — |
| $`\mathrm{disc}`$, $`\mathrm{discrd}`$ | the trace determinant, and the square root of its size | −16 and 4 for L; −4 and 2 for H | a bigger order has a smaller discriminant |
| $`[O' : O]`$ | the index: how many copies of O tile O′ | $`[H : L] = 2`$ | the discriminant grows by this factor |
| $`L`$, $`H`$, $`\omega`$, $`H^\sharp`$ | the Lipschitz order, the Hurwitz order, $`(1+i+j+k)/2`$, and H's dual lattice | 8 and 24 units; 4 dual classes | — |
| $`a, b, q, r`$ | dividend, divisor, quotient, remainder | $`7+3i`$, $`1+i+j+k`$, $`2-i-j-2k`$, $`1+i`$ | — |
| $`p`$, $`u`$, $`v`$, $`\pi`$ | a prime, whole numbers with $`p`$ dividing $`1 + u^2 + v^2`$, and the gcd of norm p | 7, 2, 3, $`2+i+j+k`$ | Euclid may take more steps: 3 for 47 |
| $`N`$, $`D`$, $`h`$, $`w`$ | an Eichler order's level; a maximal order's reduced discriminant, class number and unit count | level 6; $`D = 2`$, $`h = 1`$, $`w = 24`$ | discriminant grows with N |

### When it holds

- **A definite algebra.** In B the norm is a sum of squares, so it is positive and only finitely many order elements have norm 1. In the split algebra $`M_2(\mathbb{Q})`$ of 2 by 2 matrices, the norm is the determinant, which can be negative, and the order $`M_2(\mathbb{Z})`$ has infinitely many units.
- **The half-integers.** Division needs every point of B within norm distance less than 1 of the order. For L the worst point is ω, at distance exactly 1, and the remainder ties with the divisor: norm 4 against 4.
- **The quotient on the correct side.** For $`a = qb + r`$, round $`ab^{-1}`$, not $`b^{-1}a`$. The two differ because quaternions do not commute. Rounding $`b^{-1}a`$ on the example leaves a remainder of norm 14, bigger than 4.
- **Hamilton's algebra, not every quaternion algebra.** Most other definite algebras have maximal orders whose lattice is too coarse for rounding, and many have left ideals that are not principal. Euclid's algorithm is a rare gift, and H has it.

---

## Why it works

### Step 0: the norm is a squared length, so division is rounding

The reduced norm is the squared length of x's coordinate vector, and it multiplies: $`\mathrm{nrd}(xy) = \mathrm{nrd}(x)\,\mathrm{nrd}(y)`$. Euler's four-square identity is this rule written out ([Four squares and beyond](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/03-four-squares-and-warings-problem.md)).

So $`r = a - qb = (ab^{-1} - q)\,b`$ has norm $`\mathrm{nrd}(ab^{-1} - q)\cdot\mathrm{nrd}(b)`$. The remainder is smaller than the divisor exactly when q lies within squared distance less than 1 of the exact quotient $`ab^{-1}`$. Division is a question about how close a lattice comes to every point of space.

### Step 1: an order, and its discriminant from the trace form

An order must be closed under multiplication, not just addition. For L that is clear. For H it needs $`\omega^2`$. Since $`\mathrm{trd}(\omega) = 1`$ and $`\mathrm{nrd}(\omega) = 1`$, ω satisfies $`\omega^2 - \omega + 1 = 0`$, so $`\omega^2 = \omega - 1 = (-1 + i + j + k)/2`$, which is in H. The check multiplies all 16 pairs of basis elements and finds every product in H.

Every element x of an order is **integral**: $`\mathrm{trd}(x)`$ and $`\mathrm{nrd}(x)`$ are whole numbers. The reason: the powers of x stay in a lattice of rank 4, so x is a root of a monic polynomial with whole coefficients. Its smallest such polynomial over Q is $`x^2 - \mathrm{trd}(x)\,x + \mathrm{nrd}(x)`$, or $`x - x_0`$ when x is the rational number $`x_0`$. So the trace table $`\mathrm{trd}(e_m e_n)`$ has whole entries.

For L, with basis 1, i, j, k, the products of different basis elements are ±i, ±j or ±k, with trace 0. The squares are 1, −1, −1, −1, with traces 2, −2, −2, −2. The table is diagonal:

```math
\mathrm{disc}(L) = \det \mathrm{diag}(2, -2, -2, -2) = -16, \qquad \mathrm{discrd}(L) = 4
```

For H, with basis 1, i, j, ω, the table has rows (2, 0, 0, 1), (0, −2, 0, −1), (0, 0, −2, −1) and (1, −1, −1, −1). Its determinant is −4, so $`\mathrm{discrd}(H) = 2`$.

### Step 2: the index squares into the determinant

Write H's basis in L's coordinates. The rows are (1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0) and (1/2, 1/2, 1/2, 1/2), with determinant 1/2. A lattice basis with determinant 1/2 against L's spans a lattice twice as dense, so $`[H : L] = 2`$.

Let P be the matrix that writes one basis in terms of another. The old trace table T then becomes $`P\,T\,P^{\mathsf{T}}`$, where $`P^{\mathsf{T}}`$ is P flipped across its diagonal. Its determinant gains a factor $`(\det P)^2`$. That gives $`-16 = 2^2 \times (-4)`$. Taking square roots, the reduced discriminant gains one factor of the index: 4 = 2 × 2.

### Step 3: the Hurwitz order is maximal

A **maximal order** is one contained in no larger order. Suppose an order O′ contains H, and take x in O′.

1. **x lies in the dual lattice.** For each y in H, $`\bar{y} = \mathrm{trd}(y) - y`$ is in O′, so $`x\bar{y}`$ is in O′ and $`\mathrm{trd}(x\bar{y})`$ is whole. The **dual lattice** $`H^\sharp`$ is the set of all x with that property.
2. **The dual is only 4 times bigger.** The index $`[H^\sharp : H]`$ equals the size of the trace determinant, 4. The check lists the 4 classes of $`H^\sharp`$ beside H.
3. **Only one class has whole norms.** Of the 4 classes, only H itself has $`\mathrm{nrd}(x)`$ whole. Elements of O′ are integral, so O′ = H.

The same proof works by hand, with parities. Pairing x against 1, i, j and k as in item 1 gives the traces $`2x_0, \ldots, 2x_3`$. So each coordinate is half of a whole number, $`x = (A + Bi + Cj + Dk)/2`$. A whole norm needs $`A^2 + B^2 + C^2 + D^2`$ divisible by 4. An odd square leaves remainder 1 on division by 4, an even square 0, so the count of odd ones must be 0 or 4. Then x has four whole coordinates or four halves of odd numbers: x is in H.

L is not maximal: ω has trace 1 and norm 1, so it is integral, and $`L + \mathbb{Z}\omega = H`$ is a larger order.

<details>
<summary>Why "maximal order" and not "the ring of integers"</summary>

In a number field, the integral elements form a ring, the ring of integers. In B they do not. The element $`x = \tfrac35 i + \tfrac45 j`$ has trace 0 and norm 1, so it is integral, and so is i. Their sum has norm 16/5, which is not whole.

So B has no single largest order, only maximal ones: rings that no order contains. In Hamilton's algebra every maximal order is a conjugate $`\alpha H \alpha^{-1}`$ of H, for some nonzero α in B. That is a theorem stated with a source (Voight).

</details>

### Step 4: local-global, and why 2 is the right discriminant

Orders can be studied one prime at a time. Write $`\mathbb{Z}_{(p)}`$ for the fractions whose denominator has no factor p. The **local-global principle for orders** says:

- a lattice O is an order exactly when $`O \otimes \mathbb{Z}_{(p)}`$ (O with denominators prime to p allowed) is one for every prime p;
- O is maximal exactly when each of these local orders is maximal;
- the reduced discriminant of a maximal order is the product of the primes where the algebra is ramified (does not split as 2 by 2 matrices).

This is stated, with Reiner's book and Voight as sources. Hamilton's algebra is ramified at 2 only, among the primes ([Quaternion algebras over Q](10-quaternion-algebras-over-the-rationals.md)). So every maximal order of B has reduced discriminant 2, and Step 3's computation agrees.

### Step 5: the 24 units

A **unit** is an element with an inverse inside the order. Since $`x^{-1} = \bar{x}/\mathrm{nrd}(x)`$ and the norm multiplies, x is a unit exactly when $`\mathrm{nrd}(x) = 1`$.

- **Whole coordinates:** four squares adding to 1 means one coordinate is ±1 and the rest 0. That gives ±1, ±i, ±j, ±k: 8 units, all of L's.
- **Halves:** $`(A^2 + B^2 + C^2 + D^2)/4 = 1`$ with A to D odd forces each to be ±1. That gives the 16 elements $`(\pm 1 \pm i \pm j \pm k)/2`$.

So H has 24 units. They form a group, the **binary tetrahedral group**, and i and ω already generate all 24 of them. This group is isomorphic to SL(2, 3), the 2 by 2 matrices with entries mod 3 and determinant 1. That is stated, with Conway and Smith as the source. The checks build both groups and find the same orders: one element of order 1, one of order 2, eight of order 3, six of order 4 and eight of order 6.

### Step 6: H is Euclidean

Take a point x in B. Let $`d_1, \ldots, d_4`$ be the distances of its coordinates to the nearest whole numbers, each between 0 and 1/2. The nearest point of L is at squared distance $`\sum d_m^2`$. The nearest all-halves point is at squared distance $`\sum (1/2 - d_m)^2`$.

Each $`d_m^2 \le d_m/2`$ and each $`(1/2 - d_m)^2 \le (1/2 - d_m)/2`$, since both numbers lie between 0 and 1/2. Adding the two sums gives at most $`4 \times 1/4 = 1`$. So the smaller one is at most 1/2.

Every point of B lies within squared distance 1/2 of H. By Step 0, the remainder has at most half the divisor's norm. For L alone the bound is 1, reached at ω, and division fails there. The checks confirm both bounds on a grid of quarter-steps: 1/2 for H, 1 for L.

### Step 7: left ideals are principal, so the class number is 1

A **left ideal** I of H is a lattice closed under addition and under multiplying on the left by elements of H. Pick a nonzero b in I with the smallest norm. For any a in I, divide: $`a = qb + r`$. Then r is in I and has smaller norm than b, so r = 0. Every element of I is a left multiple of b: $`I = Hb`$.

So every left ideal is **principal** (generated by one element). Call two left ideals I and J equivalent when $`J = I\alpha`$ for some nonzero α in B. The number of classes, the **class number**, is 1.

The **Eichler mass formula** gives a count to check against. For a maximal order in a definite algebra over Q of reduced discriminant D, with left-ideal classes $`I_1, \ldots, I_h`$ whose right orders (the elements that multiply the ideal into itself from the right) have $`w_1, \ldots, w_h`$ units,

```math
\sum_{m=1}^{h} \frac{1}{w_m} = \frac{1}{24} \prod_{p \mid D} (p - 1)
```

**Read it aloud:** the reciprocals of the unit counts, one per ideal class, add to one twenty-fourth of the product of p minus 1 over the primes dividing D.

For D = 2 the right side is 1/24. H alone contributes 1/24, so there is no room for a second class. This formula is stated (Eichler, 1955).

### Step 8: Hurwitz's proof of the four-square theorem

[Four squares and beyond](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/03-four-squares-and-warings-problem.md) proves Lagrange's theorem by descent. Hurwitz's proof replaces the descent with Euclid's algorithm in H.

1. **Start the same way.** For an odd prime p, pigeonhole gives whole numbers u and v with p dividing $`1 + u^2 + v^2`$. Set $`x = 1 + ui + vj`$, so p divides $`\mathrm{nrd}(x)`$.
2. **Take a greatest common divisor.** The left ideal $`Hp + Hx`$ is principal: it equals $`H\pi`$ for some π, found by Euclid's algorithm.
3. **π has norm p.** Since $`p = \gamma\pi`$ for some γ in H, $`\mathrm{nrd}(\pi)`$ divides $`p^2`$. The fold below rules out 1 and $`p^2`$.
4. **Clear the halves.** If π has half coordinates, some unit ε among the 16 halves makes $`\varepsilon\pi`$ whole (see the fold). Its norm is still p, so p is a sum of four squares.
5. **Multiply.** 2 = 1 + 1 + 0 + 0, and the norm multiplies, so every product of primes is a sum of four squares.

For p = 7: u = 2, v = 3 and $`x = 1 + 2i + 3j`$, of norm 14. Euclid's algorithm on 7 and x leaves remainders of norm 7, then 0, and the last nonzero one is $`\pi = 2 + i + j + k`$. Its four squares give 7 = 4 + 1 + 1 + 1.

<details>
<summary>Detailed proof: why the norm of π is neither 1 nor p²</summary>

If $`\mathrm{nrd}(\pi) = 1`$, then π is a unit and $`Hp + Hx = H`$, so $`1 = \alpha p + \beta x`$ for some α and β in H. Multiply on the right by $`\bar{x}`$. Since $`x\bar{x} = \mathrm{nrd}(x) = mp`$ for a whole number m, and p commutes with everything:

$`\displaystyle \bar{x} = \alpha \bar{x} p + \beta m p = (\alpha\bar{x} + \beta m)\, p.`$

So $`\bar{x}/p = (1 - ui - vj)/p`$ is in H. Its first coordinate 1/p is neither whole nor half of an odd number when p is an odd prime. Contradiction.

If $`\mathrm{nrd}(\pi) = p^2`$, then γ has norm 1, so γ is a unit and $`H\pi = Hp`$. Then x is in Hp, so $`x/p`$ is in H, and the same first coordinate 1/p gives the contradiction.

So $`\mathrm{nrd}(\pi) = p`$.

For step 4: twice each coordinate of π is odd, so 1 or −1 plus a multiple of 4. Signs can be chosen for a unit $`\eta = (\pm 1 \pm i \pm j \pm k)/2`$ with $`\pi - \eta = 2\lambda`$, λ in L. Then

$`\displaystyle \bar{\eta}\,\pi = \bar{\eta}\eta + \bar{\eta} \cdot 2\lambda = 1 + (2\bar{\eta})\,\lambda.`$

Both $`2\bar{\eta}`$ and λ are whole, so $`\varepsilon = \bar{\eta}`$ works. The check finds such a unit for $`(1 + i + j + 5k)/2`$, of norm 7, which becomes $`-1 - 2i + j - k`$.

</details>

### Step 9: Eichler orders in the matrix algebra

In the split algebra $`M_2(\mathbb{Q})`$, reduced trace and norm are the matrix trace and determinant. The order $`M_2(\mathbb{Z})`$ of whole-number matrices has reduced discriminant 1, so it is maximal.

For a whole number N, the **Eichler order of level N** is

```math
O_0(N) = \left\{ \begin{pmatrix} a & b \\ Nc & d \end{pmatrix} : a, b, c, d \in \mathbb{Z} \right\}
```

**Read it aloud:** the whole-number matrices whose bottom-left entry is a multiple of N.

It is the intersection of $`M_2(\mathbb{Z})`$ with one conjugate of it, it sits in $`M_2(\mathbb{Z})`$ with index N, and its reduced discriminant is N. With basis the four matrices with a single 1 (the bottom-left one replaced by N), the trace table has determinant $`-N^2`$: −36 for level 6. The same definition, applied one prime at a time, gives Eichler orders inside B too, for N with no factor 2. They carry the level N into the arithmetic of modular forms.

---

## Worked numbers, by hand

Divide a = 7 + 3i by b = 1 + i + j + k in H, then use the same machinery on the prime 7.

| Step | Arithmetic | Value |
| --- | --- | --- |
| norm of the divisor | $`1 + 1 + 1 + 1`$ | 4 |
| $`a\bar{b}`$ | $`(7 + 3i)(1 - i - j - k)`$ | $`10 - 4i - 4j - 10k`$ |
| exact quotient $`ab^{-1}`$ | divide by the norm 4 | $`2.5 - i - j - 2.5k`$ |
| round to H | 2.5 to 2, −2.5 to −2 | $`q = 2 - i - j - 2k`$ |
| distance squared | $`0.5^2 + 0 + 0 + 0.5^2`$ | 1/2 |
| remainder | $`a - qb`$ | $`r = 1 + i`$ |
| its norm, two ways | $`1 + 1`$, and $`4 \times 1/2`$ | **2 < 4** |
| prime 7: $`u, v`$ | 7 divides $`1 + 4 + 9 = 14`$ | 2, 3 |
| Euclid on 7 and $`1 + 2i + 3j`$ | remainder norms | 7, then 0 |
| gcd and its squares | $`\pi = 2 + i + j + k`$ | **7 = 4 + 1 + 1 + 1** |

The remainder 1 + i has half the divisor's norm. Distance squared 1/2 is the most Step 6 allows, so this example sits exactly at the bound.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Divide 1 + i + j + k by 2 in L, without halves | remainder norm 4, not below 4 | the exact quotient ω is at distance 1 from L |
| Round $`b^{-1}a`$ instead of $`ab^{-1}`$ | $`q = 2 - i - 2j - k`$, remainder norm 14 | quaternions do not commute; $`a = qb + r`$ needs $`ab^{-1}`$ |
| Treat integral elements as a ring | $`\tfrac35 i + \tfrac45 j`$ plus i has norm 16/5 | sums of integral elements need not be integral |
| Read the index off the determinants, 16/4 | index 4, true index 2 | the determinant scales by the index squared |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code builds exact quaternion arithmetic on fractions and settles each claim by two roads. The units are counted by enumeration and by growing the group from i and ω, and their order profile is matched against SL(2, 3) built as matrices mod 3. The index comes from the basis-change determinant and from the ratio of trace determinants. Maximality is checked on the dual lattice's classes and on the 16 parity patterns. The division remainder is computed and matched against norm multiplicativity. Hurwitz's gcd writes every prime below 100 as four squares, and an independent search agrees.

### Python

```python
# Orders in quaternion algebras -- the check behind the card.  Standard library
# only.  Hamilton's quaternions over Q: i^2 = j^2 = -1, ij = k.  A quaternion is
# a tuple (a, b, c, d) of exact fractions, meaning a + bi + cj + dk.
from fractions import Fraction as F
from math import ceil, isqrt

def mul(x, y):
    a, b, c, d = x; e, f, g, h = y
    return (a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g,
            a*g - b*h + c*e + d*f, a*h + b*g - c*f + d*e)
def sub(x, y): return tuple(s - t for s, t in zip(x, y))
def bar(x): return (x[0], -x[1], -x[2], -x[3])
def nrd(x): return sum(t * t for t in x)                    # reduced norm
def trd(x): return 2 * x[0]                                  # reduced trace
def Q(*v): return tuple(F(t) for t in v)
def show(x): return "(" + ", ".join(str(t) for t in x) + ")"
def whole(t): return t.denominator == 1
def in_hur(x): return all(whole(t) for t in x) or all(whole(t - F(1, 2)) for t in x)
def comb(v, basis): return tuple(sum(c * e[n] for c, e in zip(v, basis)) for n in range(4))
ONE, I, J, K = Q(1, 0, 0, 0), Q(0, 1, 0, 0), Q(0, 0, 1, 0), Q(0, 0, 0, 1)
W = Q(F(1, 2), F(1, 2), F(1, 2), F(1, 2))                     # omega = (1+i+j+k)/2
LIP, HUR = [ONE, I, J, K], [ONE, I, J, W]                    # lattice bases

def det(m):                                                  # exact Gaussian elimination
    m, n, s = [row[:] for row in m], len(m), F(1)
    for c in range(n):
        p = next(r for r in range(c, n) if m[r][c] != 0)
        if p != c: m[c], m[p], s = m[p], m[c], -s
        s *= m[c][c]
        for r in range(c + 1, n):
            f = m[r][c] / m[c][c]
            m[r] = [u - f * v for u, v in zip(m[r], m[c])]
    return s
def rnd(t): return -rnd(-t) if t < 0 else ceil(t - F(1, 2))  # nearest integer, halves toward 0
def near_lip(x): return tuple(F(rnd(t)) for t in x)
def near_hur(x):                                             # best of the two cosets of Z^4
    a, h = near_lip(x), tuple(F(rnd(t - F(1, 2))) + F(1, 2) for t in x)
    return a if nrd(sub(x, a)) <= nrd(sub(x, h)) else h
def divide(a, b, near):                                      # a = q b + r, q near a b^-1
    exact = tuple(t / nrd(b) for t in mul(a, bar(b)))
    q = near(exact)
    return exact, q, sub(a, mul(q, b))
def order(u, one, times):
    n, p = 1, u
    while p != one and n < 100: p, n = times(p, u), n + 1
    return n
def profile(os): return sorted((o, os.count(o)) for o in set(os))
def mmul(x, y): return tuple((x[r] * y[c] + x[r + 1] * y[c + 2]) % 3 for r in (0, 2) for c in (0, 1))

# 1. units: by enumeration, and as the group that i and omega generate
cands = [Q(*[F(v, 2) for v in t]) for t in ((A, B, C, D) for A in range(-2, 3) for B in range(-2, 3)
         for C in range(-2, 3) for D in range(-2, 3)) if len({v % 2 for v in t}) == 1]
units = [u for u in cands if nrd(u) == 1]
lip_units = [u for u in units if all(whole(t) for t in u)]
group, edge = {ONE}, [ONE]
while edge and len(group) < 100:
    edge = list({mul(g, s) for g in edge for s in (I, W)} - group); group |= set(edge)
sl23 = [m for m in ((a, b, c, d) for a in range(3) for b in range(3) for c in range(3) for d in range(3))
        if (m[0] * m[3] - m[1] * m[2]) % 3 == 1]
print(f"Hurwitz units by enumeration: {len(units)}; Lipschitz units: {len(lip_units)}")
print(f"group generated by i and omega: {len(group)} elements")
print(f"unit orders (order, count): {profile([order(u, ONE, mul) for u in units])}")
print(f"SL(2,3) as 2x2 matrices mod 3: {len(sl23)} elements, "
      f"orders {profile([order(m, (1, 0, 0, 1), mmul) for m in sl23])}")
# 2. discriminants from the trace form trd(e_m e_n)
gl, gh = ([[trd(mul(x, y)) for y in B] for x in B] for B in (LIP, HUR))
dl, dh, change = det(gl), det(gh), det([list(e) for e in HUR])
print(f"Lipschitz trace matrix {[[int(t) for t in r] for r in gl]}: det {dl}, reduced disc {isqrt(-int(dl))}")
print(f"Hurwitz trace matrix {[[int(t) for t in r] for r in gh]}: det {dh}, reduced disc {isqrt(-int(dh))}")
closed = sum(in_hur(mul(x, y)) for x in HUR for y in HUR)
print(f"products of two Hurwitz basis elements that stay in Hurwitz: {closed} of 16; omega^2 = {show(mul(W, W))}")
print(f"basis-change det {change}; index {1 / change}; det ratio {dl / dh} = index squared")
# 3. maximality: a bigger order lies in the dual lattice; one dual class has whole norms
quarter = [F(t, 4) for t in range(4)]
vecs = [(p, q, r, s) for p in quarter for q in quarter for r in quarter for s in quarter]
dual = [comb(v, HUR) for v in vecs if all(whole(trd(mul(comb(v, HUR), bar(y)))) for y in HUR)]
print(f"classes of the dual lattice mod Hurwitz: {len(dual)}; with whole norm: {sum(whole(nrd(x)) for x in dual)}")
par = [t for t in ((A, B, C, D) for A in (0, 1) for B in (0, 1) for C in (0, 1) for D in (0, 1))
       if sum(v * v for v in t) % 4 == 0]
print(f"halves (A,B,C,D)/2 mod 1 with whole norm: {par}")
print(f"omega {show(W)}: trace {trd(W)}, norm {nrd(W)}, outside Lipschitz")
# 4. the division example and the covering radius
a, b = Q(7, 3, 0, 0), Q(1, 1, 1, 1)
exact, q, r = divide(a, b, near_hur)
print(f"(7+3i)(1-i-j-k) = {show(mul(a, bar(b)))}; exact quotient {show(exact)}")
print(f"rounded q {show(q)}; distance^2 {nrd(sub(exact, q))}; r = {show(r)}; nrd(r) {nrd(r)} < {nrd(b)}")
pts = [comb(v, [ONE, I, J, K]) for v in vecs]
cov_h = max(nrd(sub(x, near_hur(x))) for x in pts)
cov_l = max(nrd(sub(x, near_lip(x))) for x in pts)
print(f"farthest a quarter-grid point lies: from Hurwitz {cov_h}, from Lipschitz {cov_l}")
_, ql, rl = divide(Q(1, 1, 1, 1), Q(2, 0, 0, 0), near_lip)
_, qh, rh = divide(Q(1, 1, 1, 1), Q(2, 0, 0, 0), near_hur)
print(f"(1+i+j+k) by 2: Lipschitz q {show(ql)} leaves nrd {nrd(rl)}; Hurwitz q {show(qh)} leaves {nrd(rh)}")
qs = near_hur(tuple(t / nrd(b) for t in mul(bar(b), a)))      # wrong side: b^-1 a
print(f"wrong side, q from b^-1 a = {show(qs)}: remainder norm {nrd(sub(a, mul(qs, b)))}")
# 5. Hurwitz's four squares: gcd of p and 1 + u i + v j in the Euclidean order
def gcd(x, y, chain):
    while nrd(y) != 0 and len(chain) < 40: x, y = y, divide(x, y, near_hur)[2]; chain.append(int(nrd(y)))
    return x
def four(p):
    if p == 2: return Q(1, 1, 0, 0), None
    u, v = next((u, v) for u in range(p) for v in range(p) if (u * u + v * v + 1) % p == 0)
    g = gcd(Q(p, 0, 0, 0), Q(1, u, v, 0), chain := [])
    return next(e for e in [mul(w, g) for w in [ONE] + units] if all(whole(t) for t in e)), (u, v, g, chain)
for p in (7, 47):
    xp, (u, v, gp, chain) = four(p)
    print(f"p = {p}: x = 1 + {u}i + {v}j, norm {1 + u*u + v*v}; remainder norms {chain}; gcd {show(gp)}")
    print(f"  integer associate {show(xp)}: {p} = {' + '.join(str(int(t * t)) for t in xp)}")
primes = [p for p in range(2, 100) if all(p % d for d in range(2, p))]
brute = [p for p in primes if any(p - a*a - b*b - c*c >= 0 and isqrt(p - a*a - b*b - c*c) ** 2 == p - a*a - b*b - c*c
         for a in range(10) for b in range(10) for c in range(10))]
hur = [p for p in primes if nrd(four(p)[0]) == p]
h7 = Q(F(1, 2), F(1, 2), F(1, 2), F(5, 2))
w7 = next(w for w in units if all(whole(t) for t in mul(w, h7)))
print(f"primes below 100: {len(primes)}; four squares by the Hurwitz gcd: {len(hur)}; by search: {len(brute)}")
print(f"halves {show(h7)}, norm {nrd(h7)}: unit {show(w7)} times it = {show(mul(w7, h7))}")
# 6. Eichler orders, the mass, and integral elements that are not a ring
for N in (1, 6):
    E = [((1, 0), (0, 0)), ((0, 1), (0, 0)), ((0, 0), (N, 0)), ((0, 0), (0, 1))]
    tr = [[F(sum(x[r][s] * y[s][r] for r in (0, 1) for s in (0, 1))) for y in E] for x in E]
    print(f"Eichler order of level {N} in M_2(Z): det {det(tr)}, reduced disc {isqrt(-int(det(tr)))}")
print(f"Eichler mass for discriminant 2: (2 - 1)/24 = {F(1, 24)}; Hurwitz alone gives 1/{len(units)}")
x, y = Q(0, F(3, 5), F(4, 5), 0), I
print(f"x = {show(x)}: trace {trd(x)}, norm {nrd(x)}; x + i has norm {nrd(sub(x, (0, -1, 0, 0)))}")
assert len(units) == len(group) == len(sl23) == 24 and len(lip_units) == 8      # enumeration = closure
assert profile([order(u, ONE, mul) for u in units]) == profile([order(m, (1, 0, 0, 1), mmul) for m in sl23])
assert (dl, dh) == (-16, -4) and dl / dh == (1 / change) ** 2               # det ratio = index^2
assert closed == 16 and len(dual) == 4 and sum(whole(nrd(x)) for x in dual) == 1 and len(par) == 2
assert q == Q(2, -1, -1, -2) and r == Q(1, 1, 0, 0)                         # the hand division
assert nrd(r) == nrd(b) * nrd(sub(exact, q)) and nrd(r) < nrd(b)            # norm is multiplicative
assert cov_h == F(1, 2) and cov_l == 1 and nrd(rl) == 4 and nrd(rh) == 0
assert hur == brute == primes and sum(t * t for t in xp) == 47 and nrd(mul(w7, h7)) == 7
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Hurwitz units by enumeration: 24; Lipschitz units: 8
group generated by i and omega: 24 elements
unit orders (order, count): [(1, 1), (2, 1), (3, 8), (4, 6), (6, 8)]
SL(2,3) as 2x2 matrices mod 3: 24 elements, orders [(1, 1), (2, 1), (3, 8), (4, 6), (6, 8)]
Lipschitz trace matrix [[2, 0, 0, 0], [0, -2, 0, 0], [0, 0, -2, 0], [0, 0, 0, -2]]: det -16, reduced disc 4
Hurwitz trace matrix [[2, 0, 0, 1], [0, -2, 0, -1], [0, 0, -2, -1], [1, -1, -1, -1]]: det -4, reduced disc 2
products of two Hurwitz basis elements that stay in Hurwitz: 16 of 16; omega^2 = (-1/2, 1/2, 1/2, 1/2)
basis-change det 1/2; index 2; det ratio 4 = index squared
classes of the dual lattice mod Hurwitz: 4; with whole norm: 1
halves (A,B,C,D)/2 mod 1 with whole norm: [(0, 0, 0, 0), (1, 1, 1, 1)]
omega (1/2, 1/2, 1/2, 1/2): trace 1, norm 1, outside Lipschitz
(7+3i)(1-i-j-k) = (10, -4, -4, -10); exact quotient (5/2, -1, -1, -5/2)
rounded q (2, -1, -1, -2); distance^2 1/2; r = (1, 1, 0, 0); nrd(r) 2 < 4
farthest a quarter-grid point lies: from Hurwitz 1/2, from Lipschitz 1
(1+i+j+k) by 2: Lipschitz q (0, 0, 0, 0) leaves nrd 4; Hurwitz q (1/2, 1/2, 1/2, 1/2) leaves 0
wrong side, q from b^-1 a = (2, -1, -2, -1): remainder norm 14
p = 7: x = 1 + 2i + 3j, norm 14; remainder norms [7, 0]; gcd (2, 1, 1, 1)
  integer associate (2, 1, 1, 1): 7 = 4 + 1 + 1 + 1
p = 47: x = 1 + 2i + 18j, norm 329; remainder norms [94, 47, 0]; gcd (-2, 3, 5, -3)
  integer associate (-2, 3, 5, -3): 47 = 4 + 9 + 25 + 9
primes below 100: 25; four squares by the Hurwitz gcd: 25; by search: 25
halves (1/2, 1/2, 1/2, 5/2), norm 7: unit (-1/2, -1/2, -1/2, 1/2) times it = (-1, -2, 1, -1)
Eichler order of level 1 in M_2(Z): det -1, reduced disc 1
Eichler order of level 6 in M_2(Z): det -36, reduced disc 6
Eichler mass for discriminant 2: (2 - 1)/24 = 1/24; Hurwitz alone gives 1/24
x = (0, 3/5, 4/5, 0): trace 0, norm 1; x + i has norm 16/5
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Orders in quaternion algebras -- the same check as the Python, in Rust.  No
// crates.  Hamilton's quaternions over Q: i^2 = j^2 = -1, ij = k.  A quaternion
// is [a, b, c, d] of exact fractions (i128, checked_mul), meaning a + bi + cj + dk.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
struct Fr { n: i128, d: i128 }
fn g(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { g(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let s = if d < 0 { -1 } else { 1 }; let k = g(n, d); Fr { n: s * n / k, d: s * d / k } }
fn m(a: i128, b: i128) -> i128 { a.checked_mul(b).expect("overflow") }
impl std::ops::Add for Fr { type Output = Fr; fn add(self, o: Fr) -> Fr { fr(m(self.n, o.d) + m(o.n, self.d), m(self.d, o.d)) } }
impl std::ops::Sub for Fr { type Output = Fr; fn sub(self, o: Fr) -> Fr { fr(m(self.n, o.d) - m(o.n, self.d), m(self.d, o.d)) } }
impl std::ops::Mul for Fr { type Output = Fr; fn mul(self, o: Fr) -> Fr { fr(m(self.n, o.n), m(self.d, o.d)) } }
impl std::ops::Div for Fr { type Output = Fr; fn div(self, o: Fr) -> Fr { fr(m(self.n, o.d), m(self.d, o.n)) } }
impl std::ops::Neg for Fr { type Output = Fr; fn neg(self) -> Fr { fr(-self.n, self.d) } }
impl PartialOrd for Fr { fn partial_cmp(&self, o: &Fr) -> Option<std::cmp::Ordering> { m(self.n, o.d).partial_cmp(&m(o.n, self.d)) } }
impl std::fmt::Display for Fr { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
    if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }
type Qt = [Fr; 4];
fn z(n: i128) -> Fr { fr(n, 1) }
fn q(v: [i128; 4]) -> Qt { v.map(z) }
fn mul(x: Qt, y: Qt) -> Qt {
    let ([a, b, c, d], [e, f, g, h]) = (x, y);
    [a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g, a*g - b*h + c*e + d*f, a*h + b*g - c*f + d*e]
}
fn sub(x: Qt, y: Qt) -> Qt { [x[0] - y[0], x[1] - y[1], x[2] - y[2], x[3] - y[3]] }
fn bar(x: Qt) -> Qt { [x[0], -x[1], -x[2], -x[3]] }
fn nrd(x: Qt) -> Fr { x.iter().fold(z(0), |s, &t| s + t * t) }      // reduced norm
fn trd(x: Qt) -> Fr { z(2) * x[0] }                                 // reduced trace
fn whole(t: Fr) -> bool { t.d == 1 }
fn allw(x: Qt) -> bool { x.iter().all(|&t| whole(t)) }
fn in_hur(x: Qt) -> bool { allw(x) || x.iter().all(|&t| whole(t - fr(1, 2))) }
fn show(x: Qt) -> String { format!("({}, {}, {}, {})", x[0], x[1], x[2], x[3]) }
fn comb(v: &[Fr], b: &[Qt]) -> Qt { let mut o = q([0; 4]); for k in 0..4 { for n in 0..4 { o[n] = o[n] + v[k] * b[k][n] } } o }
fn det(mut a: Vec<Vec<Fr>>) -> Fr {                                  // exact Gaussian elimination
    let n = a.len(); let mut s = z(1);
    for c in 0..n {
        let p = (c..n).find(|&r| a[r][c] != z(0)).unwrap();
        if p != c { a.swap(c, p); s = -s }
        s = s * a[c][c];
        for r in c + 1..n { let f = a[r][c] / a[c][c]; for k in 0..n { let t = a[c][k]; a[r][k] = a[r][k] - f * t } }
    }
    s
}
fn ceil(t: Fr) -> i128 { -((-t.n).div_euclid(t.d)) }
fn rnd(t: Fr) -> Fr { if t < z(0) { -rnd(-t) } else { z(ceil(t - fr(1, 2))) } }   // halves toward 0
fn near_lip(x: Qt) -> Qt { x.map(rnd) }
fn near_hur(x: Qt) -> Qt {                                           // best of the two cosets of Z^4
    let (a, h) = (near_lip(x), x.map(|t| rnd(t - fr(1, 2)) + fr(1, 2)));
    if nrd(sub(x, a)) <= nrd(sub(x, h)) { a } else { h }
}
fn divide(a: Qt, b: Qt, near: fn(Qt) -> Qt) -> (Qt, Qt, Qt) {      // a = q b + r, q near a b^-1
    let exact = mul(a, bar(b)).map(|t| t / nrd(b));
    let qq = near(exact); (exact, qq, sub(a, mul(qq, b)))
}
fn order<T: PartialEq + Copy>(u: T, one: T, times: fn(T, T) -> T) -> i64 {
    let (mut n, mut p) = (1, u); while p != one && n < 100 { p = times(p, u); n += 1 } n
}
fn profile(os: Vec<i64>) -> Vec<(i64, i64)> {
    let mut d: Vec<i64> = os.clone(); d.sort(); d.dedup();
    d.iter().map(|&o| (o, os.iter().filter(|&&x| x == o).count() as i64)).collect()
}
fn mmul(x: [i64; 4], y: [i64; 4]) -> [i64; 4] {
    let e = |r: usize, c: usize| (x[r] * y[c] + x[r + 1] * y[c + 2]) % 3;
    [e(0, 0), e(0, 1), e(2, 0), e(2, 1)]
}
fn isqrt(n: i128) -> i128 { let mut r = 0; while (r + 1) * (r + 1) <= n { r += 1 } r }
fn gcd(mut x: Qt, mut y: Qt, chain: &mut Vec<i128>) -> Qt {
    while nrd(y) != z(0) && chain.len() < 40 { let r = divide(x, y, near_hur).2; x = y; y = r; chain.push(nrd(y).n) } x
}
fn four(p: i128, units: &[Qt]) -> (Qt, i128, i128, Qt, Vec<i128>) {
    if p == 2 { return (q([1, 1, 0, 0]), 0, 0, q([1, 1, 0, 0]), vec![]) }
    let (u, v) = (0..p).flat_map(|u| (0..p).map(move |v| (u, v))).find(|&(u, v)| (u * u + v * v + 1) % p == 0).unwrap();
    let mut chain = vec![]; let gg = gcd(q([p, 0, 0, 0]), q([1, u, v, 0]), &mut chain);
    let e = std::iter::once(q([1, 0, 0, 0])).chain(units.iter().copied()).map(|w| mul(w, gg)).find(|&e| allw(e)).unwrap();
    (e, u, v, gg, chain)
}
fn ints(m: &Vec<Vec<Fr>>) -> Vec<Vec<i128>> { m.iter().map(|r| r.iter().map(|t| t.n).collect()).collect() }
fn main() {
    let (one, i, j, k) = (q([1, 0, 0, 0]), q([0, 1, 0, 0]), q([0, 0, 1, 0]), q([0, 0, 0, 1]));
    let w = [fr(1, 2); 4];
    let (lip, hur) = ([one, i, j, k], [one, i, j, w]);
    // 1. units: by enumeration, and as the group that i and omega generate
    let mut units: Vec<Qt> = vec![];
    for a in -2..3i128 { for b in -2..3 { for c in -2..3 { for d in -2..3 {
        let par: Vec<i128> = vec![a, b, c, d].iter().map(|t| t.rem_euclid(2)).collect();
        let u = [fr(a, 2), fr(b, 2), fr(c, 2), fr(d, 2)];
        if par.iter().all(|&t| t == par[0]) && nrd(u) == z(1) { units.push(u) }
    } } } }
    let lip_units = units.iter().filter(|&&u| allw(u)).count();
    let (mut group, mut edge) = (vec![one], vec![one]);
    while !edge.is_empty() && group.len() < 100 {
        let mut nxt: Vec<Qt> = vec![];
        for &e in &edge { for s in [i, w] { let p = mul(e, s); if !group.contains(&p) && !nxt.contains(&p) { nxt.push(p) } } }
        group.extend(nxt.iter().copied()); edge = nxt;
    }
    let mut sl23: Vec<[i64; 4]> = vec![];
    for a in 0..3 { for b in 0..3 { for c in 0..3 { for d in 0..3 { if (a * d - b * c as i64).rem_euclid(3) == 1 { sl23.push([a, b, c, d]) } } } } }
    let up = profile(units.iter().map(|&u| order(u, one, mul)).collect());
    let sp = profile(sl23.iter().map(|&s| order(s, [1, 0, 0, 1], mmul)).collect());
    println!("Hurwitz units by enumeration: {}; Lipschitz units: {}", units.len(), lip_units);
    println!("group generated by i and omega: {} elements", group.len());
    println!("unit orders (order, count): {:?}", up);
    println!("SL(2,3) as 2x2 matrices mod 3: {} elements, orders {:?}", sl23.len(), sp);
    // 2. discriminants from the trace form trd(e_m e_n)
    let gram = |b: &[Qt; 4]| -> Vec<Vec<Fr>> { b.iter().map(|&x| b.iter().map(|&y| trd(mul(x, y))).collect()).collect() };
    let (gl, gh) = (gram(&lip), gram(&hur));
    let (dl, dh, change) = (det(gl.clone()), det(gh.clone()), det(hur.iter().map(|e| e.to_vec()).collect()));
    println!("Lipschitz trace matrix {:?}: det {}, reduced disc {}", ints(&gl), dl, isqrt(-dl.n));
    println!("Hurwitz trace matrix {:?}: det {}, reduced disc {}", ints(&gh), dh, isqrt(-dh.n));
    let closed = hur.iter().map(|&x| hur.iter().filter(|&&y| in_hur(mul(x, y))).count()).sum::<usize>();
    println!("products of two Hurwitz basis elements that stay in Hurwitz: {} of 16; omega^2 = {}", closed, show(mul(w, w)));
    println!("basis-change det {}; index {}; det ratio {} = index squared", change, z(1) / change, dl / dh);
    // 3. maximality: a bigger order lies in the dual lattice; one dual class has whole norms
    let mut vecs: Vec<[Fr; 4]> = vec![];
    for p in 0..4 { for r in 0..4 { for s in 0..4 { for t in 0..4 { vecs.push([fr(p, 4), fr(r, 4), fr(s, 4), fr(t, 4)]) } } } }
    let dual: Vec<Qt> = vecs.iter().map(|v| comb(v, &hur)).filter(|&x| hur.iter().all(|&y| whole(trd(mul(x, bar(y)))))).collect();
    let dw = dual.iter().filter(|&&x| whole(nrd(x))).count();
    println!("classes of the dual lattice mod Hurwitz: {}; with whole norm: {}", dual.len(), dw);
    let mut par: Vec<(i32, i32, i32, i32)> = vec![];
    for a in 0..2 { for b in 0..2 { for c in 0..2 { for d in 0..2 { if (a * a + b * b + c * c + d * d) % 4 == 0 { par.push((a, b, c, d)) } } } } }
    println!("halves (A,B,C,D)/2 mod 1 with whole norm: {:?}", par);
    println!("omega {}: trace {}, norm {}, outside Lipschitz", show(w), trd(w), nrd(w));
    // 4. the division example and the covering radius
    let (a, b) = (q([7, 3, 0, 0]), q([1, 1, 1, 1]));
    let (exact, qq, r) = divide(a, b, near_hur);
    println!("(7+3i)(1-i-j-k) = {}; exact quotient {}", show(mul(a, bar(b))), show(exact));
    println!("rounded q {}; distance^2 {}; r = {}; nrd(r) {} < {}", show(qq), nrd(sub(exact, qq)), show(r), nrd(r), nrd(b));
    let far = |near: fn(Qt) -> Qt| vecs.iter().map(|&x| nrd(sub(x, near(x)))).fold(z(0), |m, t| if t > m { t } else { m });
    let (cov_h, cov_l) = (far(near_hur), far(near_lip));
    println!("farthest a quarter-grid point lies: from Hurwitz {}, from Lipschitz {}", cov_h, cov_l);
    let (_, ql, rl) = divide(q([1, 1, 1, 1]), q([2, 0, 0, 0]), near_lip);
    let (_, qh, rh) = divide(q([1, 1, 1, 1]), q([2, 0, 0, 0]), near_hur);
    println!("(1+i+j+k) by 2: Lipschitz q {} leaves nrd {}; Hurwitz q {} leaves {}", show(ql), nrd(rl), show(qh), nrd(rh));
    let qs = near_hur(mul(bar(b), a).map(|t| t / nrd(b)));               // wrong side: b^-1 a
    println!("wrong side, q from b^-1 a = {}: remainder norm {}", show(qs), nrd(sub(a, mul(qs, b))));
    // 5. Hurwitz's four squares: gcd of p and 1 + u i + v j in the Euclidean order
    let mut xp = one;
    for p in [7, 47] {
        let (e, u, v, gp, chain) = four(p, &units);
        println!("p = {}: x = 1 + {}i + {}j, norm {}; remainder norms {:?}; gcd {}", p, u, v, 1 + u * u + v * v, chain, show(gp));
        let sq: Vec<String> = e.iter().map(|&t| (t * t).to_string()).collect();
        println!("  integer associate {}: {} = {}", show(e), p, sq.join(" + "));
        xp = e;
    }
    let primes: Vec<i128> = (2..100).filter(|&p| (2..p).all(|d| p % d != 0)).collect();
    let brute: Vec<i128> = primes.iter().copied().filter(|&p| (0..10).any(|a: i128| (0..10).any(|b: i128| (0..10).any(|c: i128| {
        let r = p - a * a - b * b - c * c; r >= 0 && isqrt(r) * isqrt(r) == r })))).collect();
    let hu: Vec<i128> = primes.iter().copied().filter(|&p| nrd(four(p, &units).0) == z(p)).collect();
    println!("primes below 100: {}; four squares by the Hurwitz gcd: {}; by search: {}", primes.len(), hu.len(), brute.len());
    let h7 = [fr(1, 2), fr(1, 2), fr(1, 2), fr(5, 2)]; let w7 = *units.iter().find(|&&u| allw(mul(u, h7))).unwrap();
    println!("halves {}, norm {}: unit {} times it = {}", show(h7), nrd(h7), show(w7), show(mul(w7, h7)));
    // 6. Eichler orders, the mass, and integral elements that are not a ring
    for n in [1, 6] {
        let e = [[[1, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [n, 0]], [[0, 0], [0, 1]]];
        let tr: Vec<Vec<Fr>> = e.iter().map(|x| e.iter().map(|y| z((0..2).map(|r| (0..2).map(|s| x[r][s] * y[s][r]).sum::<i128>()).sum())).collect()).collect();
        let dt = det(tr); println!("Eichler order of level {} in M_2(Z): det {}, reduced disc {}", n, dt, isqrt(-dt.n));
    }
    println!("Eichler mass for discriminant 2: (2 - 1)/24 = {}; Hurwitz alone gives 1/{}", fr(1, 24), units.len());
    let x = [z(0), fr(3, 5), fr(4, 5), z(0)];
    println!("x = {}: trace {}, norm {}; x + i has norm {}", show(x), trd(x), nrd(x), nrd(sub(x, q([0, -1, 0, 0]))));
    assert!(units.len() == 24 && group.len() == 24 && sl23.len() == 24 && lip_units == 8);   // enumeration = closure
    assert!(up == sp);
    assert!(dl == z(-16) && dh == z(-4) && dl / dh == (z(1) / change) * (z(1) / change)); // det ratio = index^2
    assert!(closed == 16 && dual.len() == 4 && dw == 1 && par.len() == 2);
    assert!(qq == q([2, -1, -1, -2]) && r == q([1, 1, 0, 0]));                           // the hand division
    assert!(nrd(r) == nrd(b) * nrd(sub(exact, qq)) && nrd(r) < nrd(b));                  // norm is multiplicative
    assert!(cov_h == fr(1, 2) && cov_l == z(1) && nrd(rl) == z(4) && nrd(rh) == z(0));
    assert!(hu == brute && brute == primes && nrd(xp) == z(47) && nrd(mul(w7, h7)) == z(7));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Hurwitz units by enumeration: 24; Lipschitz units: 8
group generated by i and omega: 24 elements
unit orders (order, count): [(1, 1), (2, 1), (3, 8), (4, 6), (6, 8)]
SL(2,3) as 2x2 matrices mod 3: 24 elements, orders [(1, 1), (2, 1), (3, 8), (4, 6), (6, 8)]
Lipschitz trace matrix [[2, 0, 0, 0], [0, -2, 0, 0], [0, 0, -2, 0], [0, 0, 0, -2]]: det -16, reduced disc 4
Hurwitz trace matrix [[2, 0, 0, 1], [0, -2, 0, -1], [0, 0, -2, -1], [1, -1, -1, -1]]: det -4, reduced disc 2
products of two Hurwitz basis elements that stay in Hurwitz: 16 of 16; omega^2 = (-1/2, 1/2, 1/2, 1/2)
basis-change det 1/2; index 2; det ratio 4 = index squared
classes of the dual lattice mod Hurwitz: 4; with whole norm: 1
halves (A,B,C,D)/2 mod 1 with whole norm: [(0, 0, 0, 0), (1, 1, 1, 1)]
omega (1/2, 1/2, 1/2, 1/2): trace 1, norm 1, outside Lipschitz
(7+3i)(1-i-j-k) = (10, -4, -4, -10); exact quotient (5/2, -1, -1, -5/2)
rounded q (2, -1, -1, -2); distance^2 1/2; r = (1, 1, 0, 0); nrd(r) 2 < 4
farthest a quarter-grid point lies: from Hurwitz 1/2, from Lipschitz 1
(1+i+j+k) by 2: Lipschitz q (0, 0, 0, 0) leaves nrd 4; Hurwitz q (1/2, 1/2, 1/2, 1/2) leaves 0
wrong side, q from b^-1 a = (2, -1, -2, -1): remainder norm 14
p = 7: x = 1 + 2i + 3j, norm 14; remainder norms [7, 0]; gcd (2, 1, 1, 1)
  integer associate (2, 1, 1, 1): 7 = 4 + 1 + 1 + 1
p = 47: x = 1 + 2i + 18j, norm 329; remainder norms [94, 47, 0]; gcd (-2, 3, 5, -3)
  integer associate (-2, 3, 5, -3): 47 = 4 + 9 + 25 + 9
primes below 100: 25; four squares by the Hurwitz gcd: 25; by search: 25
halves (1/2, 1/2, 1/2, 5/2), norm 7: unit (-1/2, -1/2, -1/2, 1/2) times it = (-1, -2, 1, -1)
Eichler order of level 1 in M_2(Z): det -1, reduced disc 1
Eichler order of level 6 in M_2(Z): det -36, reduced disc 6
Eichler mass for discriminant 2: (2 - 1)/24 = 1/24; Hurwitz alone gives 1/24
x = (0, 3/5, 4/5, 0): trace 0, norm 1; x + i has norm 16/5
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's main facts about L and H for every element of Hamilton's quaternions over Q, and checks the worked numbers.

- L is the quaternions with four whole coordinates. H is those with four whole coordinates or four halves of odd numbers.
- L is an order: a subring that is a lattice of rank 4.
- L sits strictly inside H, with index 2.
- H is a maximal order: no larger order contains it. L is not maximal.
- Take $`a`$ and $`b`$ in H, with $`b \neq 0`$. Then $`a = qb + r`$ for some $`q`$ and $`r`$ in H with $`\mathrm{nrd}(r) < \mathrm{nrd}(b)`$.
- In that division, $`\mathrm{nrd}(r)`$ is even at most half of $`\mathrm{nrd}(b)`$.
- L has no such division. Take $`a = 1 + i + j + k`$ and $`b = 2`$. Then every remainder $`a - qb`$ with $`q`$ in L has norm at least 4.
- H has 24 units, and L has only 8.
- $`\omega^2 = \omega - 1`$, with $`\mathrm{trd}(\omega) = 1`$ and $`\mathrm{nrd}(\omega) = 1`$.
- The trace tables give $`\mathrm{disc}(L) = -16`$ and $`\mathrm{disc}(H) = -4`$.
- For the worked division, $`(7 + 3i)(1 - i - j - k) = 10 - 4i - 4j - 10k`$.
- The quotient $`2 - i - j - 2k`$ leaves remainder $`1 + i`$, of norm 2 against 4.
- The wrong-side quotient $`2 - i - 2j - k`$ leaves a remainder of norm 14.
- $`\mathrm{nrd}(2 + i + j + k) = 7 = 4 + 1 + 1 + 1`$, and $`47 = 4 + 9 + 25 + 9`$.
- 7 divides $`1 + 2^2 + 3^2`$, and 47 divides $`1 + 2^2 + 18^2`$.
- A unit times $`(1 + i + j + 5k)/2`$ gives the whole quaternion $`-1 - 2i + j - k`$.
- $`\tfrac35 i + \tfrac45 j`$ has norm 1, and adding i gives norm 16/5.
- The Eichler order of level 6 has trace determinant −36.

The four-square proof, SL(2, 3), the dual lattice and the mass formula are left to the Python and Rust checks.

```lean
-- Orders in quaternion algebras: in Hamilton's quaternions over Q, the Hurwitz quaternions form a maximal order with 24 units and a division algorithm, containing with index 2 the Lipschitz order, which has 8 units, is not maximal and has no division algorithm.
import Mathlib.Algebra.Quaternion
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Finiteness
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic

open Quaternion

namespace HurwitzOrder

/-- The quaternion i in Hamilton's algebra over Q. -/
def qi : ℍ[ℚ] := ⟨0, 1, 0, 0⟩
/-- The quaternion j. -/
def qj : ℍ[ℚ] := ⟨0, 0, 1, 0⟩
/-- The quaternion k = ij. -/
def qk : ℍ[ℚ] := ⟨0, 0, 0, 1⟩
/-- ω = (1 + i + j + k)/2. -/
def ω : ℍ[ℚ] := ⟨1/2, 1/2, 1/2, 1/2⟩

/-- An order in B = ℍ[ℚ]: a subring (containing 1) that is a lattice of rank 4, that is,
a finitely generated additive group whose rational span is all of B. -/
def IsOrder (O : Subring ℍ[ℚ]) : Prop :=
  O.toAddSubgroup.FG ∧ Submodule.span ℚ (O : Set ℍ[ℚ]) = ⊤

/-- A maximal order: an order contained in no strictly larger order. -/
def IsMaximalOrder (O : Subring ℍ[ℚ]) : Prop :=
  IsOrder O ∧ ∀ O' : Subring ℍ[ℚ], IsOrder O' → O ≤ O' → O' = O

/-- The Lipschitz quaternions L = Z⟨i, j⟩ = Z + Zi + Zj + Zk. -/
def lipschitz : Subring ℍ[ℚ] := Subring.closure {qi, qj}

/-- The Hurwitz quaternions H = Z⟨i, j, ω⟩ = Z + Zi + Zj + Zω. -/
def hurwitz : Subring ℍ[ℚ] := Subring.closure {qi, qj, ω}

/-- The discriminant of a lattice basis e₁, …, e₄: the determinant of the table of reduced
traces trd(e_m e_n) = 2 · re(e_m e_n). -/
noncomputable def disc (e : Fin 4 → ℍ[ℚ]) : ℚ :=
  Matrix.det (Matrix.of fun m n => 2 * (e m * e n).re)

lemma lipschitz_mem_iff (x : ℍ[ℚ]) :
    x ∈ lipschitz ↔ ∃ a b c d : ℤ, x = ⟨a, b, c, d⟩ := by
  let S : Subring ℍ[ℚ] :=
    { carrier := {x | ∃ a b c d : ℤ, x = ⟨a, b, c, d⟩}
      mul_mem' := by
        rintro x y ⟨a, b, c, d, rfl⟩ ⟨e, f, g, h, rfl⟩
        exact ⟨a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g, a*g - b*h + c*e + d*f,
          a*h + b*g - c*f + d*e, by ext <;> simp <;> ring⟩
      one_mem' := ⟨1, 0, 0, 0, by ext <;> simp⟩
      add_mem' := by
        rintro x y ⟨a, b, c, d, rfl⟩ ⟨e, f, g, h, rfl⟩
        exact ⟨a + e, b + f, c + g, d + h, by ext <;> simp⟩
      zero_mem' := ⟨0, 0, 0, 0, by ext <;> simp⟩
      neg_mem' := by
        rintro x ⟨a, b, c, d, rfl⟩
        exact ⟨-a, -b, -c, -d, by ext <;> simp⟩ }
  constructor
  · intro hx
    have hle : lipschitz ≤ S := by
      apply Subring.closure_le.2
      intro y hy
      rcases hy with rfl | rfl
      · exact ⟨0, 1, 0, 0, by ext <;> simp [qi]⟩
      · exact ⟨0, 0, 1, 0, by ext <;> simp [qj]⟩
    exact hle hx
  · rintro ⟨a, b, c, d, rfl⟩
    have hi : qi ∈ lipschitz := Subring.subset_closure (by simp)
    have hj : qj ∈ lipschitz := Subring.subset_closure (by simp)
    have e : (⟨a, b, c, d⟩ : ℍ[ℚ]) = (a : ℍ[ℚ]) + (b : ℍ[ℚ]) * qi + (c : ℍ[ℚ]) * qj
        + (d : ℍ[ℚ]) * (qi * qj) := by
      ext <;> simp [qi, qj]
    rw [e]
    exact add_mem (add_mem (add_mem (intCast_mem lipschitz a)
      (mul_mem (intCast_mem lipschitz b) hi)) (mul_mem (intCast_mem lipschitz c) hj))
      (mul_mem (intCast_mem lipschitz d) (mul_mem hi hj))

lemma hurwitz_mem_iff' (x : ℍ[ℚ]) :
    x ∈ hurwitz ↔ ∃ n b c d : ℤ, x = ⟨n/2, n/2 + b, n/2 + c, n/2 + d⟩ := by
  let S : Subring ℍ[ℚ] :=
    { carrier := {x | ∃ n b c d : ℤ, x = ⟨n/2, n/2 + b, n/2 + c, n/2 + d⟩}
      mul_mem' := by
        rintro x y ⟨n, b, c, d, rfl⟩ ⟨m, e, f, g, rfl⟩
        exact ⟨-n*m - n*(e+f+g) - m*(b+c+d) - 2*(b*e+c*f+d*g),
          n*m + n*(e+g) + m*(b+c) + c*g - d*f + b*e + c*f + d*g,
          n*m + n*(e+f) + m*(c+d) - b*g + d*e + b*e + c*f + d*g,
          n*m + n*(f+g) + m*(b+d) + b*f - c*e + b*e + c*f + d*g,
          by ext <;> simp <;> ring⟩
      one_mem' := ⟨2, -1, -1, -1, by ext <;> simp⟩
      add_mem' := by
        rintro x y ⟨a, b, c, d, rfl⟩ ⟨e, f, g, h, rfl⟩
        exact ⟨a + e, b + f, c + g, d + h, by ext <;> simp <;> ring⟩
      zero_mem' := ⟨0, 0, 0, 0, by ext <;> simp⟩
      neg_mem' := by
        rintro x ⟨a, b, c, d, rfl⟩
        exact ⟨-a, -b, -c, -d, by ext <;> simp <;> ring⟩ }
  constructor
  · intro hx
    have hle : hurwitz ≤ S := by
      apply Subring.closure_le.2
      intro y hy
      rcases hy with rfl | rfl | rfl
      · exact ⟨0, 1, 0, 0, by ext <;> simp [qi]⟩
      · exact ⟨0, 0, 1, 0, by ext <;> simp [qj]⟩
      · exact ⟨1, 0, 0, 0, by ext <;> simp [ω]⟩
    exact hle hx
  · rintro ⟨n, b, c, d, rfl⟩
    have hi : qi ∈ hurwitz := Subring.subset_closure (by simp)
    have hj : qj ∈ hurwitz := Subring.subset_closure (by simp)
    have hw : ω ∈ hurwitz := Subring.subset_closure (by simp)
    have e : (⟨n/2, n/2 + b, n/2 + c, n/2 + d⟩ : ℍ[ℚ]) = (n : ℍ[ℚ]) * ω + (b : ℍ[ℚ]) * qi
        + (c : ℍ[ℚ]) * qj + (d : ℍ[ℚ]) * (qi * qj) := by
      ext <;> simp [qi, qj, ω] <;> ring
    rw [e]
    exact add_mem (add_mem (add_mem (mul_mem (intCast_mem hurwitz n) hw)
      (mul_mem (intCast_mem hurwitz b) hi)) (mul_mem (intCast_mem hurwitz c) hj))
      (mul_mem (intCast_mem hurwitz d) (mul_mem hi hj))


lemma hurwitz_mem_iff (x : ℍ[ℚ]) : x ∈ hurwitz ↔
      (∃ a b c d : ℤ, x = ⟨a, b, c, d⟩) ∨
      (∃ a b c d : ℤ, x = ⟨a + 1/2, b + 1/2, c + 1/2, d + 1/2⟩) := by
  rw [hurwitz_mem_iff']
  constructor
  · rintro ⟨n, b, c, d, rfl⟩
    obtain ⟨t, rfl | rfl⟩ := Int.even_or_odd' n
    · left; exact ⟨t, t + b, t + c, t + d, by ext <;> simp⟩
    · right; exact ⟨t, t + b, t + c, t + d, by ext <;> simp <;> ring⟩
  · rintro (⟨a, b, c, d, rfl⟩ | ⟨a, b, c, d, rfl⟩)
    · exact ⟨2 * a, b - a, c - a, d - a, by ext <;> simp⟩
    · exact ⟨2 * a + 1, b - a, c - a, d - a, by ext <;> simp <;> ring⟩

lemma hurwitz_mem_of_parity (A B C D : ℤ) (h1 : A % 2 = B % 2) (h2 : B % 2 = C % 2)
    (h3 : C % 2 = D % 2) : (⟨A/2, B/2, C/2, D/2⟩ : ℍ[ℚ]) ∈ hurwitz := by
  rw [hurwitz_mem_iff']
  obtain ⟨b, rfl⟩ : ∃ b, B = A + 2 * b := ⟨(B - A) / 2, by omega⟩
  obtain ⟨c, rfl⟩ : ∃ c, C = A + 2 * c := ⟨(C - A) / 2, by omega⟩
  obtain ⟨d, rfl⟩ : ∃ d, D = A + 2 * d := ⟨(D - A) / 2, by omega⟩
  exact ⟨A, b, c, d, by ext <;> simp <;> ring⟩

lemma parity_of_hurwitz (x : ℍ[ℚ]) (hx : x ∈ hurwitz) : ∃ A B C D : ℤ,
    x = ⟨A/2, B/2, C/2, D/2⟩ ∧ A % 2 = B % 2 ∧ B % 2 = C % 2 ∧ C % 2 = D % 2 := by
  obtain ⟨n, b, c, d, rfl⟩ := (hurwitz_mem_iff' x).1 hx
  exact ⟨n, n + 2 * b, n + 2 * c, n + 2 * d, by ext <;> simp <;> ring, by omega, by omega,
    by omega⟩

lemma normSq_hurwitz (x : ℍ[ℚ]) (hx : x ∈ hurwitz) : ∃ N : ℤ, normSq x = N := by
  obtain ⟨n, b, c, d, rfl⟩ := (hurwitz_mem_iff' x).1 hx
  exact ⟨n^2 + n*(b+c+d) + b^2 + c^2 + d^2, by rw [normSq_def']; push_cast; ring⟩

lemma star_hurwitz (x : ℍ[ℚ]) (hx : x ∈ hurwitz) : star x ∈ hurwitz := by
  obtain ⟨n, b, c, d, rfl⟩ := (hurwitz_mem_iff' x).1 hx
  rw [hurwitz_mem_iff']
  exact ⟨n, -n - b, -n - c, -n - d, by ext <;> simp <;> ring⟩

lemma normSq_lipschitz (x : ℍ[ℚ]) (hx : x ∈ lipschitz) : ∃ N : ℤ, normSq x = N := by
  obtain ⟨a, b, c, d, rfl⟩ := (lipschitz_mem_iff x).1 hx
  exact ⟨a^2 + b^2 + c^2 + d^2, by rw [normSq_def']; push_cast; ring⟩

lemma star_lipschitz (x : ℍ[ℚ]) (hx : x ∈ lipschitz) : star x ∈ lipschitz := by
  obtain ⟨a, b, c, d, rfl⟩ := (lipschitz_mem_iff x).1 hx
  rw [lipschitz_mem_iff]
  exact ⟨a, -b, -c, -d, by ext <;> simp⟩

lemma not_mem_lipschitz_of_half (x : ℍ[ℚ]) (a : ℤ) (h : x.re = a + 1/2) : x ∉ lipschitz := by
  rw [lipschitz_mem_iff]
  rintro ⟨a', b', c', d', rfl⟩
  simp only at h
  have h2 : ((2 * a' : ℤ) : ℚ) = ((2 * a + 1 : ℤ) : ℚ) := by push_cast; linarith
  have := Int.cast_injective h2
  omega

lemma qi_mem_lipschitz : qi ∈ lipschitz := Subring.subset_closure (by simp)
lemma qj_mem_lipschitz : qj ∈ lipschitz := Subring.subset_closure (by simp)
lemma qi_mem_hurwitz : qi ∈ hurwitz := Subring.subset_closure (by simp)
lemma qj_mem_hurwitz : qj ∈ hurwitz := Subring.subset_closure (by simp)
lemma ω_mem_hurwitz : ω ∈ hurwitz := Subring.subset_closure (by simp)
lemma qk_eq : qk = qi * qj := by ext <;> simp [qi, qj, qk]

lemma lipschitz_le_hurwitz : lipschitz ≤ hurwitz := by
  apply Subring.closure_le.2
  intro y hy
  rcases hy with rfl | rfl
  · exact qi_mem_hurwitz
  · exact qj_mem_hurwitz

lemma span_top_of (O : Subring ℍ[ℚ]) (hi : qi ∈ O) (hj : qj ∈ O) :
    Submodule.span ℚ (O : Set ℍ[ℚ]) = ⊤ := by
  have hk : qk ∈ O := by rw [qk_eq]; exact mul_mem hi hj
  rw [eq_top_iff]
  intro x _
  have e : x = x.re • (1 : ℍ[ℚ]) + x.imI • qi + x.imJ • qj + x.imK • qk := by
    ext <;> simp [qi, qj, qk]
  rw [e]
  have m : ∀ y ∈ O, y ∈ Submodule.span ℚ (O : Set ℍ[ℚ]) := fun y hy => Submodule.subset_span hy
  exact add_mem (add_mem (add_mem (Submodule.smul_mem _ _ (m _ (one_mem O)))
    (Submodule.smul_mem _ _ (m _ hi))) (Submodule.smul_mem _ _ (m _ hj)))
    (Submodule.smul_mem _ _ (m _ hk))

lemma lipschitz_isOrder : IsOrder lipschitz := by
  have hi := qi_mem_lipschitz
  have hj := qj_mem_lipschitz
  have hk : qk ∈ lipschitz := by rw [qk_eq]; exact mul_mem hi hj
  refine ⟨?_, span_top_of _ hi hj⟩
  rw [AddSubgroup.fg_iff]
  refine ⟨{1, qi, qj, qk}, le_antisymm ?_ ?_, by simp⟩
  · rw [AddSubgroup.closure_le]
    intro y hy
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact one_mem lipschitz
    · exact hi
    · exact hj
    · exact hk
  · intro x hx
    obtain ⟨a, b, c, d, rfl⟩ := (lipschitz_mem_iff x).1 (Subring.mem_toAddSubgroup.1 hx)
    have e : (⟨a, b, c, d⟩ : ℍ[ℚ]) = a • (1 : ℍ[ℚ]) + b • qi + c • qj + d • qk := by
      ext <;> simp [qi, qj, qk]
    rw [e]
    have m : ∀ y ∈ ({1, qi, qj, qk} : Set ℍ[ℚ]),
        y ∈ AddSubgroup.closure ({1, qi, qj, qk} : Set ℍ[ℚ]) :=
      fun y hy => AddSubgroup.subset_closure hy
    exact add_mem (add_mem (add_mem (zsmul_mem (m _ (by simp)) _) (zsmul_mem (m _ (by simp)) _))
      (zsmul_mem (m _ (by simp)) _)) (zsmul_mem (m _ (by simp)) _)

lemma hurwitz_isOrder : IsOrder hurwitz := by
  have hi := qi_mem_hurwitz
  have hj := qj_mem_hurwitz
  have hw := ω_mem_hurwitz
  have hk : qk ∈ hurwitz := by rw [qk_eq]; exact mul_mem hi hj
  refine ⟨?_, span_top_of _ hi hj⟩
  rw [AddSubgroup.fg_iff]
  refine ⟨{ω, qi, qj, qk}, le_antisymm ?_ ?_, by simp⟩
  · rw [AddSubgroup.closure_le]
    intro y hy
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact hw
    · exact hi
    · exact hj
    · exact hk
  · intro x hx
    obtain ⟨n, b, c, d, rfl⟩ := (hurwitz_mem_iff' x).1 (Subring.mem_toAddSubgroup.1 hx)
    have e : (⟨n/2, n/2 + b, n/2 + c, n/2 + d⟩ : ℍ[ℚ]) = n • ω + b • qi + c • qj + d • qk := by
      ext <;> simp [qi, qj, qk, ω] <;> ring
    rw [e]
    have m : ∀ y ∈ ({ω, qi, qj, qk} : Set ℍ[ℚ]),
        y ∈ AddSubgroup.closure ({ω, qi, qj, qk} : Set ℍ[ℚ]) :=
      fun y hy => AddSubgroup.subset_closure hy
    exact add_mem (add_mem (add_mem (zsmul_mem (m _ (by simp)) _) (zsmul_mem (m _ (by simp)) _))
      (zsmul_mem (m _ (by simp)) _)) (zsmul_mem (m _ (by simp)) _)

lemma lipschitz_relIndex :
    lipschitz.toAddSubgroup.relIndex hurwitz.toAddSubgroup = 2 := by
  rw [AddSubgroup.relIndex_eq_two_iff]
  refine ⟨ω, ω_mem_hurwitz, ?_⟩
  intro y hy
  simp only [Subring.mem_toAddSubgroup] at hy ⊢
  rcases (hurwitz_mem_iff y).1 hy with ⟨a, b, c, d, rfl⟩ | ⟨a, b, c, d, rfl⟩
  · right
    refine ⟨(lipschitz_mem_iff _).2 ⟨a, b, c, d, rfl⟩, ?_⟩
    exact not_mem_lipschitz_of_half _ a (by simp [ω])
  · left
    refine ⟨?_, not_mem_lipschitz_of_half _ a (by simp)⟩
    rw [lipschitz_mem_iff]
    exact ⟨a + 1, b + 1, c + 1, d + 1, by ext <;> norm_num [ω] <;> ring⟩


lemma den_bound (O : Subring ℍ[ℚ]) (hO : O.toAddSubgroup.FG) :
    ∃ D : ℕ, 0 < D ∧ ∀ y ∈ O, ∃ z : ℤ, y.re * D = z := by
  obtain ⟨S, hS, hfin⟩ := (AddSubgroup.fg_iff _).1 hO
  refine ⟨∏ s ∈ hfin.toFinset, s.re.den, Finset.prod_pos (fun s _ => s.re.den_pos), ?_⟩
  intro y hy
  have hy' : y ∈ AddSubgroup.closure S := by rw [hS]; exact hy
  clear hy
  induction hy' using AddSubgroup.closure_induction with
  | mem s hs =>
    obtain ⟨k, hk⟩ := Finset.dvd_prod_of_mem (fun s : ℍ[ℚ] => s.re.den)
      (hfin.mem_toFinset.2 hs)
    refine ⟨s.re.num * k, ?_⟩
    rw [hk]; push_cast
    rw [← mul_assoc, Rat.mul_den_eq_num]
  | zero => exact ⟨0, by simp⟩
  | add a b _ _ ha hb =>
    obtain ⟨z1, h1⟩ := ha
    obtain ⟨z2, h2⟩ := hb
    exact ⟨z1 + z2, by show (a.re + b.re) * _ = _; rw [add_mul, h1, h2]; push_cast; ring⟩
  | neg a _ ha =>
    obtain ⟨z, h⟩ := ha
    exact ⟨-z, by show (-a.re) * _ = _; rw [neg_mul, h]; push_cast; ring⟩

lemma int_of_mem (O : Subring ℍ[ℚ]) (hO : O.toAddSubgroup.FG) (r : ℚ)
    (hr : (r : ℍ[ℚ]) ∈ O) : ∃ z : ℤ, r = z := by
  obtain ⟨D, hD, hb⟩ := den_bound O hO
  have key : ∀ n : ℕ, (r ^ n).den ∣ D := by
    intro n
    obtain ⟨z, hz⟩ := hb _ (pow_mem hr n)
    have hpow : ((r : ℍ[ℚ]) ^ n).re = r ^ n := by rw [← Rat.cast_pow]; rfl
    rw [hpow] at hz
    have hq : r ^ n = Rat.divInt z D := by
      rw [Rat.divInt_eq_div, ← hz]
      have : (D : ℚ) ≠ 0 := by exact_mod_cast hD.ne'
      push_cast
      field_simp
    have := Rat.den_dvd z D
    rw [← hq] at this
    exact_mod_cast this
  have hden : ∀ n : ℕ, r.den ^ n ≤ D := fun n =>
    Nat.le_of_dvd hD (by rw [← Rat.den_pow]; exact key n)
  have h1 : r.den = 1 := by
    by_contra hne
    have h2 : 2 ≤ r.den := by have := r.den_pos; omega
    have := hden D
    have : 2 ^ D ≤ r.den ^ D := Nat.pow_le_pow_left h2 D
    have := Nat.lt_two_pow_self (n := D)
    omega
  exact ⟨r.num, ((Rat.den_eq_one_iff r).1 h1).symm⟩

lemma sq_mod_four (A : ℤ) : (A % 2 = 0 ∧ A ^ 2 % 4 = 0) ∨ (A % 2 = 1 ∧ A ^ 2 % 4 = 1) := by
  obtain ⟨k, rfl | rfl⟩ := Int.even_or_odd' A
  · left
    have : (2 * k) ^ 2 = 4 * k ^ 2 := by ring
    rw [this]; omega
  · right
    have : (2 * k + 1) ^ 2 = 4 * (k ^ 2 + k) + 1 := by ring
    rw [this]; omega

lemma two_re_int (O : Subring ℍ[ℚ]) (hO : O.toAddSubgroup.FG) (hH : hurwitz ≤ O)
    (y : ℍ[ℚ]) (hy : y ∈ O) : ∃ n : ℤ, 2 * y.re = n := by
  have hi : qi ∈ O := hH qi_mem_hurwitz
  have hj : qj ∈ O := hH qj_mem_hurwitz
  have hni : -qi ∈ O := neg_mem hi
  have hnj : -qj ∈ O := neg_mem hj
  have four : ∀ w ∈ O, (∃ z : ℤ, 4 * w.re = z) ∧ ∃ z' : ℤ, 4 * (w.re ^ 2 + w.imI ^ 2) = z' := by
    intro w hw
    have hz : w + qi * w * (-qi) ∈ O := add_mem hw (mul_mem (mul_mem hi hw) hni)
    have hz' : qj * (w + qi * w * (-qi)) * (-qj) ∈ O := mul_mem (mul_mem hj hz) hnj
    have e1 : (w + qi * w * (-qi)) + qj * (w + qi * w * (-qi)) * (-qj) =
        ((4 * w.re : ℚ) : ℍ[ℚ]) := by
      ext <;> simp [qi, qj]; ring
    have e2 : (w + qi * w * (-qi)) * (qj * (w + qi * w * (-qi)) * (-qj)) =
        ((4 * (w.re ^ 2 + w.imI ^ 2) : ℚ) : ℍ[ℚ]) := by
      ext <;> simp [qi, qj] <;> ring
    obtain ⟨z, hz1⟩ := int_of_mem O hO _ (e1 ▸ add_mem hz hz')
    obtain ⟨z', hz2⟩ := int_of_mem O hO _ (e2 ▸ mul_mem hz hz')
    exact ⟨⟨z, hz1⟩, z', hz2⟩
  obtain ⟨⟨α, hα⟩, γ, hγ⟩ := four y hy
  obtain ⟨⟨β, hβ⟩, -⟩ := four (y * (-qi)) (mul_mem hy hni)
  have hre : (y * (-qi)).re = y.imI := by simp [qi]
  rw [hre] at hβ
  have hsum : α ^ 2 + β ^ 2 = 4 * γ := by
    have : ((α ^ 2 + β ^ 2 : ℤ) : ℚ) = ((4 * γ : ℤ) : ℚ) := by
      push_cast; rw [← hα, ← hβ, ← hγ]; ring
    exact_mod_cast this
  have hev : α % 2 = 0 := by
    rcases sq_mod_four α with h | h <;> rcases sq_mod_four β with h' | h' <;> omega
  obtain ⟨k, hk⟩ : ∃ k, α = 2 * k := ⟨α / 2, by omega⟩
  refine ⟨k, ?_⟩
  have : (α : ℚ) = 2 * k := by exact_mod_cast hk
  linarith

lemma le_hurwitz_of_order (O : Subring ℍ[ℚ]) (hO : O.toAddSubgroup.FG) (hH : hurwitz ≤ O) :
    O ≤ hurwitz := by
  intro y hy
  have hi : qi ∈ O := hH qi_mem_hurwitz
  have hj : qj ∈ O := hH qj_mem_hurwitz
  have hk : qk ∈ O := by rw [qk_eq]; exact mul_mem hi hj
  obtain ⟨A, hA⟩ := two_re_int O hO hH y hy
  obtain ⟨B, hB⟩ := two_re_int O hO hH _ (mul_mem hy (neg_mem hi))
  obtain ⟨C, hC⟩ := two_re_int O hO hH _ (mul_mem hy (neg_mem hj))
  obtain ⟨D, hD⟩ := two_re_int O hO hH _ (mul_mem hy (neg_mem hk))
  have eB : (y * -qi).re = y.imI := by simp [qi]
  have eC : (y * -qj).re = y.imJ := by simp [qj]
  have eD : (y * -qk).re = y.imK := by simp [qk]
  rw [eB] at hB; rw [eC] at hC; rw [eD] at hD
  have hstar : star y = (A : ℍ[ℚ]) - y := by
    ext <;> simp; linarith
  have hst : star y ∈ O := by rw [hstar]; exact sub_mem (intCast_mem O A) hy
  have hn : ((normSq y : ℚ) : ℍ[ℚ]) ∈ O := by
    have := mul_mem hy hst
    rw [self_mul_star] at this
    exact this
  obtain ⟨N, hN⟩ := int_of_mem O hO _ hn
  rw [normSq_def'] at hN
  have hsum : A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 = 4 * N := by
    have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = ((4 * N : ℤ) : ℚ) := by
      push_cast; rw [← hA, ← hB, ← hC, ← hD, ← hN]; ring
    exact_mod_cast this
  have hpar : A % 2 = B % 2 ∧ B % 2 = C % 2 ∧ C % 2 = D % 2 := by
    rcases sq_mod_four A with h1 | h1 <;> rcases sq_mod_four B with h2 | h2 <;>
      rcases sq_mod_four C with h3 | h3 <;> rcases sq_mod_four D with h4 | h4 <;> omega
  have hy' : y = ⟨A/2, B/2, C/2, D/2⟩ := by
    ext <;> simp <;> linarith
  rw [hy']
  exact hurwitz_mem_of_parity A B C D hpar.1 hpar.2.1 hpar.2.2


lemma round_close (x : ℚ) :
    (x - round x) ^ 2 + (x - (round (x - 1/2) + 1/2)) ^ 2 ≤ 1/4 := by
  have h1 := abs_sub_round x
  have h2 := abs_sub_round (x - 1/2)
  rw [abs_le] at h1 h2
  have hkm : round (x - 1/2) = round x ∨ round (x - 1/2) = round x - 1 := by
    have a1 : ((round (x - 1/2) - round x : ℤ) : ℚ) < 1 := by push_cast; linarith
    have a2 : ((round (x - 1/2) - round x : ℤ) : ℚ) > -2 := by push_cast; linarith
    have b1 : round (x - 1/2) - round x < 1 := by exact_mod_cast a1
    have b2 : round (x - 1/2) - round x > -2 := by exact_mod_cast a2
    omega
  rcases hkm with h | h
  · rw [h] at h2 ⊢
    nlinarith
  · rw [h] at h2 ⊢
    push_cast at h2 ⊢
    nlinarith

lemma exists_near (x : ℍ[ℚ]) : ∃ q ∈ hurwitz, 2 * normSq (x - q) ≤ 1 := by
  have h1 : (⟨round x.re, round x.imI, round x.imJ, round x.imK⟩ : ℍ[ℚ]) ∈ hurwitz :=
    (hurwitz_mem_iff _).2 (Or.inl ⟨_, _, _, _, rfl⟩)
  have h2 : (⟨round (x.re - 1/2) + 1/2, round (x.imI - 1/2) + 1/2, round (x.imJ - 1/2) + 1/2,
      round (x.imK - 1/2) + 1/2⟩ : ℍ[ℚ]) ∈ hurwitz :=
    (hurwitz_mem_iff _).2 (Or.inr ⟨_, _, _, _, rfl⟩)
  have hs : normSq (x - ⟨round x.re, round x.imI, round x.imJ, round x.imK⟩) +
      normSq (x - ⟨round (x.re - 1/2) + 1/2, round (x.imI - 1/2) + 1/2,
        round (x.imJ - 1/2) + 1/2, round (x.imK - 1/2) + 1/2⟩) ≤ 1 := by
    rw [normSq_def', normSq_def']
    simp only [QuaternionAlgebra.re_sub, QuaternionAlgebra.imI_sub, QuaternionAlgebra.imJ_sub,
      QuaternionAlgebra.imK_sub]
    linarith [round_close x.re, round_close x.imI, round_close x.imJ, round_close x.imK]
  rcases le_total (normSq (x - ⟨round x.re, round x.imI, round x.imJ, round x.imK⟩))
    (normSq (x - ⟨round (x.re - 1/2) + 1/2, round (x.imI - 1/2) + 1/2,
        round (x.imJ - 1/2) + 1/2, round (x.imK - 1/2) + 1/2⟩)) with h | h
  · exact ⟨_, h1, by linarith⟩
  · exact ⟨_, h2, by linarith⟩

lemma one_le_odd_sq (n : ℤ) : 1 ≤ (1 - 2 * n) ^ 2 := by
  rcases le_or_gt n 0 with h | h <;> nlinarith

lemma card_units (O : Subring ℍ[ℚ]) (T : Finset (ℤ × ℤ × ℤ × ℤ))
    (g : ℤ × ℤ × ℤ × ℤ → ℍ[ℚ]) (hg : Function.Injective g)
    (h : ∀ x, (x ∈ O ∧ ∃ y ∈ O, x * y = 1) ↔ ∃ t ∈ T, g t = x) :
    Nat.card Oˣ = T.card := by
  let f : Oˣ → ℍ[ℚ] := fun u => ((u : O) : ℍ[ℚ])
  have hf : Function.Injective f := by
    intro u v huv
    exact Units.ext (Subtype.ext huv)
  have hr : Set.range f = g '' (T : Set (ℤ × ℤ × ℤ × ℤ)) := by
    ext x
    simp only [Set.mem_range, Set.mem_image, Finset.mem_coe]
    rw [← h]
    constructor
    · rintro ⟨u, rfl⟩
      refine ⟨(u : O).2, ((u⁻¹ : Oˣ) : O), ((u⁻¹ : Oˣ) : O).2, ?_⟩
      have := congrArg Subtype.val u.mul_inv
      exact this
    · rintro ⟨hx, y, hy, hxy⟩
      have hx0 : x ≠ 0 := left_ne_zero_of_mul_eq_one hxy
      have hyx : y * x = 1 := by
        have : y = x⁻¹ := eq_inv_of_mul_eq_one_right hxy
        rw [this, inv_mul_cancel₀ hx0]
      exact ⟨⟨⟨x, hx⟩, ⟨y, hy⟩, Subtype.ext hxy, Subtype.ext hyx⟩, rfl⟩
  rw [← Nat.card_range_of_injective hf, hr, Nat.card_image_of_injective hg]
  exact Nat.card_eq_finsetCard T

lemma normSq_eq_one_of_unit (O : Subring ℍ[ℚ]) (hN : ∀ x ∈ O, ∃ N : ℤ, normSq x = N)
    (x y : ℍ[ℚ]) (hx : x ∈ O) (hy : y ∈ O) (hxy : x * y = 1) : normSq x = 1 := by
  obtain ⟨N, hN1⟩ := hN x hx
  obtain ⟨M, hM⟩ := hN y hy
  have h1 : normSq x * normSq y = 1 := by rw [← map_mul, hxy, map_one]
  rw [hN1, hM] at h1
  have h2 : N * M = 1 := by exact_mod_cast h1
  have h3 : 0 ≤ N := by
    have : (0 : ℚ) ≤ N := hN1 ▸ normSq_nonneg
    exact_mod_cast this
  have : N = 1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one h2 with h | h <;> omega
  rw [hN1, this]; simp

lemma hurwitz_units_iff (x : ℍ[ℚ]) : (x ∈ hurwitz ∧ ∃ y ∈ hurwitz, x * y = 1) ↔
    ∃ t ∈ ((Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ
      Finset.Icc (-2 : ℤ) 2).filter (fun t : ℤ × ℤ × ℤ × ℤ =>
        t.1 ^ 2 + t.2.1 ^ 2 + t.2.2.1 ^ 2 + t.2.2.2 ^ 2 = 4 ∧ t.1 % 2 = t.2.1 % 2 ∧
        t.2.1 % 2 = t.2.2.1 % 2 ∧ t.2.2.1 % 2 = t.2.2.2 % 2)),
      (⟨t.1 / 2, t.2.1 / 2, t.2.2.1 / 2, t.2.2.2 / 2⟩ : ℍ[ℚ]) = x := by
  constructor
  · rintro ⟨hx, y, hy, hxy⟩
    have hn := normSq_eq_one_of_unit hurwitz normSq_hurwitz x y hx hy hxy
    obtain ⟨A, B, C, D, rfl, p1, p2, p3⟩ := parity_of_hurwitz x hx
    rw [normSq_def'] at hn
    have hs : A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 = 4 := by
      have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = ((4 : ℤ) : ℚ) := by
        push_cast; simp only at hn; linarith
      exact_mod_cast this
    refine ⟨(A, B, C, D), ?_, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    refine ⟨⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩, hs, p1, p2, p3⟩ <;> nlinarith [sq_nonneg A,
      sq_nonneg B, sq_nonneg C, sq_nonneg D]
  · rintro ⟨⟨A, B, C, D⟩, ht, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at ht
    obtain ⟨-, hs, p1, p2, p3⟩ := ht
    have hx := hurwitz_mem_of_parity A B C D p1 p2 p3
    refine ⟨hx, _, star_hurwitz _ hx, ?_⟩
    rw [self_mul_star]
    have : normSq (⟨A / 2, B / 2, C / 2, D / 2⟩ : ℍ[ℚ]) = 1 := by
      rw [normSq_def']
      have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = 4 := by rw [hs]; norm_num
      push_cast at this
      simp only
      linarith
    rw [this]; rfl

lemma lipschitz_units_iff (x : ℍ[ℚ]) : (x ∈ lipschitz ∧ ∃ y ∈ lipschitz, x * y = 1) ↔
    ∃ t ∈ ((Finset.Icc (-1 : ℤ) 1 ×ˢ Finset.Icc (-1 : ℤ) 1 ×ˢ Finset.Icc (-1 : ℤ) 1 ×ˢ
      Finset.Icc (-1 : ℤ) 1).filter (fun t : ℤ × ℤ × ℤ × ℤ =>
        t.1 ^ 2 + t.2.1 ^ 2 + t.2.2.1 ^ 2 + t.2.2.2 ^ 2 = 1)),
      (⟨t.1, t.2.1, t.2.2.1, t.2.2.2⟩ : ℍ[ℚ]) = x := by
  constructor
  · rintro ⟨hx, y, hy, hxy⟩
    have hn := normSq_eq_one_of_unit lipschitz normSq_lipschitz x y hx hy hxy
    obtain ⟨A, B, C, D, rfl⟩ := (lipschitz_mem_iff x).1 hx
    rw [normSq_def'] at hn
    have hs : A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 = 1 := by
      have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = ((1 : ℤ) : ℚ) := by
        push_cast; simp only at hn; linarith
      exact_mod_cast this
    refine ⟨(A, B, C, D), ?_, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    refine ⟨⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩, hs⟩ <;> nlinarith [sq_nonneg A,
      sq_nonneg B, sq_nonneg C, sq_nonneg D]
  · rintro ⟨⟨A, B, C, D⟩, ht, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at ht
    obtain ⟨-, hs⟩ := ht
    have hx : (⟨A, B, C, D⟩ : ℍ[ℚ]) ∈ lipschitz := (lipschitz_mem_iff _).2 ⟨A, B, C, D, rfl⟩
    refine ⟨hx, _, star_lipschitz _ hx, ?_⟩
    rw [self_mul_star]
    have : normSq (⟨A, B, C, D⟩ : ℍ[ℚ]) = 1 := by
      rw [normSq_def']
      have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = 1 := by rw [hs]; norm_num
      push_cast at this
      simpa using this
    rw [this]; rfl

#print axioms lipschitz_mem_iff
#print axioms hurwitz_mem_iff'
#print axioms hurwitz_mem_iff
#print axioms hurwitz_mem_of_parity
#print axioms parity_of_hurwitz
#print axioms normSq_hurwitz
#print axioms star_hurwitz
#print axioms normSq_lipschitz
#print axioms star_lipschitz
#print axioms not_mem_lipschitz_of_half
#print axioms qi_mem_lipschitz
#print axioms qj_mem_lipschitz
#print axioms qi_mem_hurwitz
#print axioms qj_mem_hurwitz
#print axioms ω_mem_hurwitz
#print axioms qk_eq
#print axioms lipschitz_le_hurwitz
#print axioms span_top_of
#print axioms lipschitz_isOrder
#print axioms hurwitz_isOrder
#print axioms lipschitz_relIndex
#print axioms den_bound
#print axioms int_of_mem
#print axioms sq_mod_four
#print axioms two_re_int
#print axioms le_hurwitz_of_order
#print axioms round_close
#print axioms exists_near
#print axioms one_le_odd_sq
#print axioms card_units
#print axioms normSq_eq_one_of_unit
#print axioms hurwitz_units_iff
#print axioms lipschitz_units_iff

/-- The Hurwitz order is a maximal order and the Lipschitz order is not. L is the quaternions
with four whole coordinates and H those with four whole coordinates or four halves of odd
numbers; both are orders (subrings that are lattices of rank 4); L sits inside H with index 2;
H is contained in no larger order, while L is strictly contained in the order H. -/
theorem hurwitz_maximal_order_lipschitz_not :
    (∀ x : ℍ[ℚ], x ∈ lipschitz ↔
      ∃ a b c d : ℤ, x = ⟨a, b, c, d⟩) ∧
    (∀ x : ℍ[ℚ], x ∈ hurwitz ↔
      (∃ a b c d : ℤ, x = ⟨a, b, c, d⟩) ∨
      (∃ a b c d : ℤ, x = ⟨a + 1/2, b + 1/2, c + 1/2, d + 1/2⟩)) ∧
    IsOrder lipschitz ∧
    lipschitz < hurwitz ∧
    lipschitz.toAddSubgroup.relIndex hurwitz.toAddSubgroup = 2 ∧
    IsMaximalOrder hurwitz ∧
    ¬ IsMaximalOrder lipschitz := by
  refine ⟨lipschitz_mem_iff, hurwitz_mem_iff, lipschitz_isOrder, ?_, lipschitz_relIndex, ?_, ?_⟩
  · refine lt_of_le_of_ne lipschitz_le_hurwitz ?_
    intro h
    have hw : ω ∈ lipschitz := h ▸ ω_mem_hurwitz
    exact not_mem_lipschitz_of_half ω 0 (by norm_num [ω]) hw
  · exact ⟨hurwitz_isOrder, fun O' hO' hle => le_antisymm (le_hurwitz_of_order O' hO'.1 hle) hle⟩
  · rintro ⟨-, hmax⟩
    have h := hmax hurwitz hurwitz_isOrder lipschitz_le_hurwitz
    have hw : ω ∈ lipschitz := h ▸ ω_mem_hurwitz
    exact not_mem_lipschitz_of_half ω 0 (by norm_num [ω]) hw

/-- The Hurwitz order is left Euclidean for the reduced norm: any a in H can be divided by
any nonzero b in H, a = q b + r with q, r in H and nrd(r) < nrd(b) (indeed nrd(r) is at most
half of nrd(b)). The Lipschitz order has no such division: some a, b in L with b ≠ 0 leave
every remainder a − q b, q in L, of norm at least nrd(b). -/
theorem hurwitz_left_euclidean :
    (∀ a b : ℍ[ℚ], a ∈ hurwitz → b ∈ hurwitz → b ≠ 0 →
      ∃ q ∈ hurwitz, ∃ r ∈ hurwitz, a = q * b + r ∧
        normSq r < normSq b ∧ 2 * normSq r ≤ normSq b) ∧
    (∃ a b : ℍ[ℚ], a ∈ lipschitz ∧ b ∈ lipschitz ∧ b ≠ 0 ∧
      ∀ q ∈ lipschitz, normSq b ≤ normSq (a - q * b)) := by
  constructor
  · intro a b ha hb hb0
    obtain ⟨q, hq, hd⟩ := exists_near (a * b⁻¹)
    have e : a - q * b = (a * b⁻¹ - q) * b := by rw [sub_mul, inv_mul_cancel_right₀ hb0]
    have hpos : 0 < normSq b :=
      lt_of_le_of_ne normSq_nonneg (fun h => hb0 (normSq_eq_zero.1 h.symm))
    have hr : normSq (a - q * b) = normSq (a * b⁻¹ - q) * normSq b := by rw [e, map_mul]
    have h2 : 2 * normSq (a - q * b) ≤ normSq b := by rw [hr]; nlinarith
    exact ⟨q, hq, a - q * b, sub_mem ha (mul_mem hq hb), by abel, by linarith, h2⟩
  · refine ⟨⟨1, 1, 1, 1⟩, ⟨2, 0, 0, 0⟩, (lipschitz_mem_iff _).2 ⟨1, 1, 1, 1, by ext <;> simp⟩,
      (lipschitz_mem_iff _).2 ⟨2, 0, 0, 0, by ext <;> simp⟩, ?_, ?_⟩
    · intro h
      have := congrArg QuaternionAlgebra.re h
      norm_num at this
    · intro q hq
      obtain ⟨a, b, c, d, rfl⟩ := (lipschitz_mem_iff q).1 hq
      have e : (⟨1, 1, 1, 1⟩ : ℍ[ℚ]) - ⟨a, b, c, d⟩ * ⟨2, 0, 0, 0⟩ =
          ⟨((1 - 2 * a : ℤ) : ℚ), ((1 - 2 * b : ℤ) : ℚ), ((1 - 2 * c : ℤ) : ℚ),
            ((1 - 2 * d : ℤ) : ℚ)⟩ := by
        ext <;> simp <;> ring
      rw [e, normSq_def', normSq_def']
      have h := fun n : ℤ =>
        (by exact_mod_cast one_le_odd_sq n : (1 : ℚ) ≤ ((1 - 2 * n : ℤ) : ℚ) ^ 2)
      show (2 : ℚ) ^ 2 + 0 ^ 2 + 0 ^ 2 + 0 ^ 2 ≤ ((1 - 2 * a : ℤ) : ℚ) ^ 2 +
        ((1 - 2 * b : ℤ) : ℚ) ^ 2 + ((1 - 2 * c : ℤ) : ℚ) ^ 2 + ((1 - 2 * d : ℤ) : ℚ) ^ 2
      linarith [h a, h b, h c, h d]

/-- The Hurwitz order has 24 units (±1, ±i, ±j, ±k and the 16 elements (±1 ± i ± j ± k)/2),
the Lipschitz order only 8. -/
theorem hurwitz_units_card :
    Nat.card hurwitzˣ = 24 ∧ Nat.card lipschitzˣ = 8 := by
  constructor
  · rw [card_units hurwitz _
      (fun t => (⟨t.1 / 2, t.2.1 / 2, t.2.2.1 / 2, t.2.2.2 / 2⟩ : ℍ[ℚ])) ?_ hurwitz_units_iff]
    · decide
    · rintro ⟨A, B, C, D⟩ ⟨A', B', C', D'⟩ h
      simp only [QuaternionAlgebra.mk.injEq] at h
      obtain ⟨h1, h2, h3, h4⟩ := h
      have e1 : A = A' := by exact_mod_cast (by linarith : (A : ℚ) = A')
      have e2 : B = B' := by exact_mod_cast (by linarith : (B : ℚ) = B')
      have e3 : C = C' := by exact_mod_cast (by linarith : (C : ℚ) = C')
      have e4 : D = D' := by exact_mod_cast (by linarith : (D : ℚ) = D')
      rw [e1, e2, e3, e4]
  · rw [card_units lipschitz _
      (fun t => (⟨t.1, t.2.1, t.2.2.1, t.2.2.2⟩ : ℍ[ℚ])) ?_ lipschitz_units_iff]
    · decide
    · rintro ⟨A, B, C, D⟩ ⟨A', B', C', D'⟩ h
      simp only [QuaternionAlgebra.mk.injEq, Int.cast_inj] at h
      obtain ⟨rfl, rfl, rfl, rfl⟩ := h
      rfl

/- The card's worked numbers, checked exactly. -/

-- ω satisfies ω² = ω − 1, with trace 1 and norm 1.
example : ω * ω = ω - 1 := by
  ext <;> simp [ω] <;> norm_num
example : 2 * ω.re = 1 ∧ normSq ω = 1 := by
  refine ⟨by simp [ω], ?_⟩
  rw [normSq_def']; simp [ω]; norm_num

-- Discriminants from the trace form: −16 for L (reduced 4), −4 for H (reduced 2).
example : disc ![1, qi, qj, qk] = -16 := by
  simp [disc, qi, qj, qk, Matrix.det_succ_row_zero, Fin.sum_univ_succ]; norm_num
example : disc ![1, qi, qj, ω] = -4 := by
  have h : (Matrix.of fun m n => 2 * ((![1, qi, qj, ω] : Fin 4 → ℍ[ℚ]) m *
      (![1, qi, qj, ω] : Fin 4 → ℍ[ℚ]) n).re) =
      !![2, 0, 0, 1; 0, -2, 0, -1; 0, 0, -2, -1; 1, -1, -1, -1] := by
    ext m n; fin_cases m <;> fin_cases n <;> norm_num [qi, qj, ω]
  have h32 : Fin.succAbove (3 : Fin 4) 2 = 2 := by decide
  rw [disc, h]; simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, h32]; norm_num

-- The division example: (7 + 3i)(1 − i − j − k) = 10 − 4i − 4j − 10k, and
-- 7 + 3i = (2 − i − j − 2k)(1 + i + j + k) + (1 + i) with nrd(1 + i) = 2 < 4.
example : (⟨7, 3, 0, 0⟩ : ℍ[ℚ]) * star ⟨1, 1, 1, 1⟩ = ⟨10, -4, -4, -10⟩ := by
  ext <;> simp <;> norm_num
example : (⟨7, 3, 0, 0⟩ : ℍ[ℚ]) = ⟨2, -1, -1, -2⟩ * ⟨1, 1, 1, 1⟩ + ⟨1, 1, 0, 0⟩ := by
  ext <;> simp <;> norm_num
example : normSq (⟨1, 1, 0, 0⟩ : ℍ[ℚ]) = 2 ∧ normSq (⟨1, 1, 1, 1⟩ : ℍ[ℚ]) = 4 := by
  constructor <;> rw [normSq_def'] <;> norm_num

-- Rounding on the wrong side, q = 2 − i − 2j − k, leaves a remainder of norm 14.
example : normSq ((⟨7, 3, 0, 0⟩ : ℍ[ℚ]) - ⟨2, -1, -2, -1⟩ * ⟨1, 1, 1, 1⟩) = 14 := by
  rw [normSq_def']; simp; norm_num

-- Four squares: 7 = nrd(2 + i + j + k) = 4 + 1 + 1 + 1 and 47 = 4 + 9 + 25 + 9.
example : normSq (⟨2, 1, 1, 1⟩ : ℍ[ℚ]) = 7 := by rw [normSq_def']; norm_num
example : (7 : ℕ) = 4 + 1 + 1 + 1 ∧ (47 : ℕ) = 4 + 9 + 25 + 9 := by decide
example : (1 + 2 ^ 2 + 3 ^ 2 : ℕ) = 2 * 7 ∧ (1 + 2 ^ 2 + 18 ^ 2 : ℕ) = 7 * 47 := by decide

-- A unit clears the halves: ((−1 − i − j + k)/2)((1 + i + j + 5k)/2) = −1 − 2i + j − k.
example : (⟨-1/2, -1/2, -1/2, 1/2⟩ : ℍ[ℚ]) * ⟨1/2, 1/2, 1/2, 5/2⟩ = ⟨-1, -2, 1, -1⟩ := by
  ext <;> simp <;> norm_num

-- Integral elements do not add: (3/5)i + (4/5)j has norm 1, and adding i gives norm 16/5.
example : normSq (⟨0, 3/5, 4/5, 0⟩ : ℍ[ℚ]) = 1 ∧
    normSq ((⟨0, 3/5, 4/5, 0⟩ : ℍ[ℚ]) + qi) = 16/5 := by
  constructor <;> rw [normSq_def'] <;> simp [qi] <;> norm_num

-- Eichler order of level 6 in M₂(Z), basis E11, E12, 6E21, E22: trace-form determinant −36.
example : Matrix.det !![(1 : ℤ), 0, 0, 0; 0, 0, 6, 0; 0, 6, 0, 0; 0, 0, 0, 1] = -36 := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ]

#print axioms hurwitz_maximal_order_lipschitz_not
#print axioms hurwitz_left_euclidean
#print axioms hurwitz_units_card

end HurwitzOrder
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'HurwitzOrder.lipschitz_mem_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.hurwitz_mem_iff'' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.hurwitz_mem_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.hurwitz_mem_of_parity' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.parity_of_hurwitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.normSq_hurwitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.star_hurwitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.normSq_lipschitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.star_lipschitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.not_mem_lipschitz_of_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.qi_mem_lipschitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.qj_mem_lipschitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.qi_mem_hurwitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.qj_mem_hurwitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.ω_mem_hurwitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.qk_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.lipschitz_le_hurwitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.span_top_of' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.lipschitz_isOrder' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.hurwitz_isOrder' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.lipschitz_relIndex' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.den_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.int_of_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.sq_mod_four' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.two_re_int' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.le_hurwitz_of_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.round_close' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.exists_near' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.one_le_odd_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.card_units' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.normSq_eq_one_of_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.hurwitz_units_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.lipschitz_units_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.hurwitz_maximal_order_lipschitz_not' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.hurwitz_left_euclidean' depends on axioms: [propext, Classical.choice, Quot.sound]
'HurwitzOrder.hurwitz_units_card' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does the division of 7 + 3i by 1 + i + j + k need the halves? In the Python, replace `divide(a, b, near_hur)` by `divide(a, b, near_lip)`. Answer: no. The same q = 2 − i − j − 2k and remainder 1 + i come out, because this quotient sits close to a whole point. Only quotients near ω need the halves.
> - Guess first: what is the reduced discriminant of the Eichler order of level 10? Change `(1, 6)` to `(1, 10)`. Answer: the determinant is −100 and the reduced discriminant 10.
> - Guess first: which four squares does Euclid's algorithm give for 31? Change `(7, 47)` to `(7, 31)`. Answer: u = 4, v = 13, remainder norms 31 then 0, and 31 = 1 + 1 + 4 + 25. The last assert, written for 47, then fails.
> - Guess first: can a half-coordinate element of norm 9 be made whole by a unit? Change `h7` to the coordinates 1/2, 1/2, 3/2, 5/2. Answer: yes, the unit $`(-1 - i - j - k)/2`$ turns it into 2 − i − 2k, and 9 = 4 + 1 + 0 + 4. The assert written for norm 7 then fails.

---

## The usual mistake

> [!warning]
> **The quaternions with whole coordinates are not "the integers" of the quaternions.** The Lipschitz order L looks like the natural choice, but it is not maximal: ω = (1 + i + j + k)/2 has whole trace and norm and still lies outside it. Without ω there is no division algorithm, since dividing 1 + i + j + k by 2 leaves a remainder of norm 4. Every argument that needs Euclid or Hurwitz's four-square proof must use H.
>
> - **Dividing on the wrong side.** For $`a = qb + r`$ the quotient is near $`ab^{-1}`$. Rounding $`b^{-1}a`$ on the example gives a remainder of norm 14.
> - **Counting 8 units.** H has 24: the 16 half-coordinate units are as much units as ±1, ±i, ±j, ±k.
> - **Expecting a ring of integers.** The integral elements of B do not add: $`\tfrac35 i + \tfrac45 j`$ and i are integral, and their sum has norm 16/5.

---

## Where you meet it in real life

- **Sphere packing.** The points of H, scaled, form the densest lattice packing of balls in four dimensions. Each ball touches 24 others, one for each unit.
- **Rotations in graphics and robotics.** A unit quaternion u rotates space by $`x \mapsto u x \bar{u}`$. The 24 Hurwitz units give exactly the rotations that carry a regular tetrahedron onto itself, each one twice, as u and −u.
- **Expander graphs.** Lubotzky, Phillips and Sarnak built graphs that mix fast from quaternions of norm p in such orders. Their factorisation theory is the one Step 7 starts.
- **Isogeny-based cryptography.** Maximal orders in the quaternion algebra ramified at a prime p and at infinity match the supersingular elliptic curves over a finite field. Attacks and signatures in this area compute with such orders and their ideals directly.
- **Modular forms.** Left ideal classes of Eichler orders give Brandt matrices, whose eigenvalues match coefficients of weight-2 [Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md).

> **Say it back**
> An order is a subring of a quaternion algebra that is also a lattice of rank 4, and its trace table's determinant measures how big it is. The Lipschitz quaternions have reduced discriminant 4 and sit with index 2 inside the Hurwitz quaternions, which have reduced discriminant 2. No order contains H, because a bigger one would lie in a dual lattice whose only class with whole norms is H itself. Every point of the algebra is within squared distance 1/2 of H, so division leaves a smaller remainder. Then every left ideal is principal, and Euclid's algorithm writes each prime as a sum of four squares. H has 24 units, a group isomorphic to SL(2, 3), where L has only 8.

---

## What this builds on

- [Quaternion algebras over Q](10-quaternion-algebras-over-the-rationals.md): the algebra B, its reduced norm and trace, and the primes where it ramifies, which fix the discriminant of a maximal order.
- [Local rings and Krull-Schmidt](../12-Noncommutative%20Rings/09-noncommutative-local-rings-and-krull-schmidt.md): noncommutative local rings, where the non-units form an ideal. H with odd denominators allowed is one: its non-units are the elements of even norm.
- [Rings of integers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/03-rings-of-integers-and-integral-bases.md): integral bases and the half-integer surprise in $`\mathbb{Q}(\sqrt{-3})`$, which orders generalise.
- [Norm, trace and discriminant](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/02-norms-traces-and-discriminants.md): the discriminant as a determinant of traces, and how it scales by the index squared.
- [Four squares and beyond](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/03-four-squares-and-warings-problem.md): Lagrange's theorem by descent, Euler's identity, and the pigeonhole step reused in Step 8.
- [Ideals factor uniquely even where numbers do not](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/04-ideals-and-unique-factorisation-in-dedekind-domains.md): ideals in place of numbers, and the class number, here equal to 1.
- [Rings with involution](05-rings-with-involution.md): the conjugate as an involution, which supplies the reduced norm $`x\bar{x}`$.

---

## Where this goes next

- [Hurwitz's theorem](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/07-hurwitz-theorem-normed-division-algebras.md): why norms that multiply exist only in dimensions 1, 2, 4 and 8, the reason Euler's identity has a four-square form.
- [Octonions](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/06-octonions-and-alternative-algebras.md): the eight-dimensional algebra, whose integral version extends the Hurwitz order.
- Brandt matrices and modular forms of weight 2 are named here only: they count ideal classes of Eichler orders with weights.

The question this card leaves open: for which other quaternion algebras over Q does a maximal order have class number 1, and how does the mass formula decide it?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Voight, John. *Quaternion Algebras*. Graduate Texts in Mathematics 288, Springer, 2021. [doi:10.1007/978-3-030-56694-4](https://doi.org/10.1007/978-3-030-56694-4). Orders, discriminants, the Hurwitz order, maximal and Eichler orders, the local-global principle and the mass formula.
- Conway, John H., and Derek A. Smith. *On Quaternions and Octonions*. A K Peters/CRC Press, 2003. [doi:10.1201/9781439864180](https://doi.org/10.1201/9781439864180). The Hurwitz integers, their 24 units as the binary tetrahedral group, and factorisation.
- Hurwitz, Adolf. *Vorlesungen über die Zahlentheorie der Quaternionen*. Springer, 1919. [doi:10.1007/978-3-642-47536-8](https://doi.org/10.1007/978-3-642-47536-8). The original treatment of the half-integer quaternions, the division algorithm and the four-square proof.
- Reiner, Irving. *Maximal Orders*. LMS Monographs, Oxford University Press, 2003 reprint. [doi:10.1093/oso/9780198526735.001.0001](https://doi.org/10.1093/oso/9780198526735.001.0001). Orders over Dedekind domains, maximal orders and their local study.
- Eichler, Martin. "Zur Zahlentheorie der Quaternionen-Algebren." *Journal für die reine und angewandte Mathematik* 195 (1955): 127–151. [doi:10.1515/crll.1955.195.127](https://doi.org/10.1515/crll.1955.195.127). Eichler orders and the mass formula.
