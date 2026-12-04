# Nil and prime radicals: ideals made of nilpotent elements, the lower and upper nilradicals, and Kothe's question whether a sum of nil one-sided ideals is nil

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Nil and prime radicals

---

## General Overview

Count hours on a clock with 8 marks, 0 to 7, so 8 o'clock reads 0. This is the ring $`\mathbb{Z}/8`$: whole numbers added and multiplied, then reduced mod 8. In it, 2 × 2 × 2 = 8 reads 0. The number 2 is **nilpotent**: some power of it is 0. So are 4 and 6, and of course 0. The odd numbers never reach 0.

The four nilpotent numbers 0, 2, 4, 6 form the ideal $`(2)`$: the multiples of 2. Multiply any three of them and the answer is a multiple of 8, so 0. This ideal is the "fuzz" of the ring: the part that dies under repeated multiplication. Remove it and $`\mathbb{Z}/8`$ becomes $`\mathbb{Z}/2`$, a field.

In a commutative ring the nilpotent elements always form an ideal, the nilradical ([The spectrum of a ring](../06-Schemes%20and%20Modern%20Language/02-spectrum-of-a-ring-and-schemes.md)). In a noncommutative ring they do not. In the 2 by 2 matrices, `[[0, 1], [0, 0]]` and `[[0, 0], [1, 0]]` both square to 0, yet their sum squares to the identity. So "the fuzz" splits into two candidates:

- the **prime radical**, or lower nilradical: the overlap of all prime ideals;
- the **upper nilradical**: the largest ideal whose elements are all nilpotent.

Both sit inside the Jacobson radical $`J`$ of the previous card. In $`\mathbb{Z}/8`$ all three are $`(2)`$. This card shows why the chain holds, where its links can be strict, and states Köthe's question, posed in 1930; its status is on [Two algebra questions](../../25-Frontier/05-Analysis%20and%20Dynamics/05-sofic-groups-and-kothe.md).

**The prime radical (the overlap of the prime ideals) sits inside the upper nilradical (the largest ideal made only of nilpotent elements), which sits inside the Jacobson radical; a nil ideal need not be nilpotent, the Jacobson radical need not be nil, and Köthe asked whether two nil one-sided ideals always add up to a nil one.**

**What kind of fact this is:** definitions (nil, nilpotent, the two nilradicals) and theorems proved on this card in Why it works (the chain, and the three examples). Amitsur's theorem is stated with its key step and a source. Köthe's question is a question; its status is recorded on the Frontier card, not here.

### The picture: the chain, and rings that test its links

```mermaid
flowchart LR
    Z["0"] -->|"equal in Z/30"| L["prime radical<br/>overlap of the primes"]
    L -->|"equal in commutative<br/>and left Noetherian rings"| U["upper nilradical<br/>largest nil ideal"]
    U -->|"strict in Z_(2):<br/>J = 2Z_(2), radicals 0"| J["Jacobson radical J"]
```

Each arrow is an inclusion, labelled with a ring or a class of rings where it is an equality, or a ring where it is strict. In $`\mathbb{Z}/8`$ the three radicals coincide, all equal to $`(2)`$; only the first link, $`0 \subseteq (2)`$, is strict. The rings $`\mathbb{Z}/30`$ and $`\mathbb{Z}_{(2)}`$ are defined below.

---

## The formula

Notation first, in words. A **ring** $`R`$ adds, subtracts and multiplies, with a 1 ([Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md)); here $`ab`$ and $`ba`$ may differ. An **ideal** means a two-sided ideal: closed under subtraction and under multiplying by any ring element on either side ([Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md)). A **left ideal** only needs multiplying on the left.

- An element $`x`$ is **nilpotent** when $`x^k = 0`$ for some whole number $`k`$.
- A set is **nil** when every element is nilpotent. Each element may need its own $`k`$.
- $`I^k`$ is the set of sums of products of $`k`$ elements of the ideal $`I`$. The ideal is **nilpotent** when $`I^k = 0`$ for one $`k`$ that serves every product at once.
- An ideal $`P \neq R`$ is **prime** when $`aRb \subseteq P`$ forces $`a \in P`$ or $`b \in P`$. Here $`aRb`$ is the set of all products $`arb`$ with $`r`$ in $`R`$.

The chain:

```math
0 \;\subseteq\; \mathrm{Nil}_*(R) = \bigcap_{P \text{ prime}} P \;\subseteq\; \mathrm{Nil}^*(R) = \sum_{N \text{ nil ideal}} N \;\subseteq\; J(R)
```

**Read it aloud:** the overlap of all prime ideals lies inside the sum of all nil ideals, and that lies inside the Jacobson radical.

Amitsur's theorem, for polynomials $`R[x]`$ in a letter $`x`$ that commutes with $`R`$:

```math
J(R[x]) = N[x], \qquad N = J(R[x]) \cap R \ \text{ is a nil ideal of } R
```

**Read it aloud:** the Jacobson radical of the polynomial ring is exactly the polynomials whose coefficients all lie in one nil ideal $`N`$ of $`R`$.

Köthe's question, for left ideals $`L_0`$ and $`L_1`$ of any ring:

```math
L_0,\ L_1 \ \text{nil left ideals} \ \overset{?}{\Longrightarrow}\ L_0 + L_1 = \{a + b : a \in L_0,\ b \in L_1\} \ \text{nil}
```

**Read it aloud:** if every element of each of two left ideals has a power equal to 0, must every sum of one element from each also have a power equal to 0?

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$ | a ring with 1, multiplication possibly noncommutative | $`\mathbb{Z}/8`$; the house ring $`T`$ | — |
| $`x^k`$ | $`x`$ multiplied by itself $`k`$ times | $`2^3 = 0`$ in $`\mathbb{Z}/8`$ | a larger $`k`$ kills more elements |
| $`I`$, $`I^k`$ | an ideal; sums of products of $`k`$ of its elements | $`(2)`$; $`(2)^3 = 0`$ | each higher power is smaller or equal |
| $`P`$ | a prime ideal | $`(2)`$, the only one in $`\mathbb{Z}/8`$ | more primes, smaller overlap |
| $`\mathrm{Nil}_*(R)`$ | prime radical (lower nilradical): overlap of all primes | $`(2)`$ | — |
| $`\mathrm{Nil}^*(R)`$ | upper nilradical: sum of all nil ideals, the largest nil ideal | $`(2)`$ | — |
| $`J(R)`$ | Jacobson radical: all $`a`$ with $`1 - ra`$ invertible for every $`r`$ | $`(2)`$; $`2\mathbb{Z}_{(2)}`$ | — |
| $`N`$ | a nil ideal; in Step 8 also a nil ring, with no 1 | $`(2)`$ in $`\mathbb{Z}/8`$ | — |
| $`R[x]`$, $`N[x]`$ | polynomials over $`R`$; those with every coefficient in $`N`$ | $`(\mathbb{Z}/8)[x]`$; even coefficients | — |
| $`L_0`$, $`L_1`$ | left ideals | the nil left ideals of $`T_2(\mathbb{F}_3)`$ | — |
| $`T`$, $`M_2`$ | upper triangular 2 by 2 matrices; all 2 by 2 matrices | over $`\mathbb{Q}`$; over $`\mathbb{F}_3`$ in the code, written $`T_2(\mathbb{F}_3)`$, $`M_2(\mathbb{F}_3)`$ | — |
| $`E_{ij}`$ | the matrix with a single 1 in row $`i`$, column $`j`$ | $`E_{12}`$ = `[[0, 1], [0, 0]]` | — |

Here $`\mathbb{F}_3`$ is arithmetic on 0, 1, 2 mod 3, and $`\mathbb{Q}`$ is the rational numbers. $`\mathbb{Z}_{(2)}`$ is the ring of fractions $`a/b`$ with $`b`$ odd ([Localisation](../06-Schemes%20and%20Modern%20Language/03-localisation-and-local-rings.md)).

### When it holds

- **The ideals are two-sided.** The proof that two nil ideals add to a nil ideal divides out by one of them. A left ideal gives no quotient ring, so the proof stops; that gap is Köthe's question.
- **Prime is tested on ideals, not on elements.** Test "$`ab \in P`$ forces $`a`$ or $`b`$ in $`P`$" instead and $`M_2(\mathbb{F}_3)`$ has no prime ideal at all, since $`E_{12}E_{12} = 0`$. The overlap of no primes is the whole ring of 81 elements, not a radical.
- **The ring has a 1.** The step "nil ideals lie in $`J`$" inverts $`1 - a`$ by a finite geometric series. Without a 1 the same step needs the quasi-inverse (a stand-in for the inverse of $`1 - a`$ that never mentions 1), as in Lam's book.
- **Nil is not nilpotent without a finiteness condition.** In a finite ring, or any left Artinian ring, $`J`$ is nilpotent ([The Jacobson radical](07-jacobson-radical.md)), so all three radicals agree. With infinitely many generators, as in Step 6, a nil ideal can have $`I^k \neq 0`$ for every $`k`$.
- **The two nilradicals agree in commutative rings and in left Noetherian rings.** In general they can differ; Lam's chapter 4 treats such rings.

---

## Why it works

### Step 0: a product that falls into a prime drags a factor in with it

The definition of prime says: if $`aRb`$ lands in $`P`$, then $`a`$ or $`b`$ is already in $`P`$. For ideals $`A`$ and $`B`$ this reads: $`AB \subseteq P`$ forces $`A \subseteq P`$ or $`B \subseteq P`$ (the two forms are equivalent, [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md)). Zero lies in every ideal. So any ideal whose square is 0 gets dragged into every prime. A single element with $`x^2 = 0`$ need not be: in $`M_2(\mathbb{F}_3)`$, $`E_{12}E_{12} = 0`$, yet the only prime is $`(0)`$. That one remark builds the whole chain.

### Step 1: every nilpotent ideal lies in every prime

Let $`I^k = 0`$. Then $`I \cdot I^{k-1} = 0 \subseteq P`$. By Step 0, $`I \subseteq P`$ or $`I^{k-1} \subseteq P`$. Repeat on the second case until the power is 1. Either way $`I \subseteq P`$.

So every nilpotent ideal lies in the prime radical. In $`\mathbb{Z}/8`$ the ideal $`(2)`$ has $`(2)^3 = 0`$, so it lies in every prime. The only prime is $`(2)`$ itself, so $`\mathrm{Nil}_*(\mathbb{Z}/8) = (2)`$.

### Step 2: the prime radical is nil

Take an element $`a`$ that is not nilpotent. Its powers $`a, a^2, a^3, \dots`$ never reach 0. Choose an ideal $`P`$ as large as possible among the ideals that contain no power of $`a`$. That $`P`$ turns out to be prime, and $`a`$ is outside it. So $`a`$ is not in the overlap of the primes. Turned round: every element of the prime radical is nilpotent.

<details>
<summary>Detailed proof: the ideal that avoids every power of a is prime</summary>

The set $`S = \{a, a^2, a^3, \dots\}`$ does not contain 0. It has one property that matters: for $`s = a^i`$ and $`t = a^j`$ in $`S`$, the product $`s \cdot 1 \cdot t = a^{i+j}`$ is in $`S`$. So $`sRt`$ always meets $`S`$.

The ideals missing $`S`$ include $`0`$. A union of a growing chain of them still misses $`S`$. Zorn's lemma (if every chain has an upper bound, a maximal member exists) gives a maximal one, $`P`$.

Suppose ideals $`A`$ and $`B`$ both stick out of $`P`$. Then $`P + A`$ and $`P + B`$ are larger than $`P`$, so each meets $`S`$: say $`s \in P + A`$ and $`t \in P + B`$. Some $`srt`$ lies in $`S`$. Expand:

$`\displaystyle srt \in (P + A)\,R\,(P + B) \subseteq P + AB.`$

If $`AB \subseteq P`$, then $`srt \in P`$, which misses $`S`$. That is a contradiction, so $`AB \not\subseteq P`$. Hence $`P`$ is prime, and $`a \notin P`$.

</details>

Levitzki sharpened this: the prime radical is exactly the set of **strongly nilpotent** elements, those $`a`$ where every sequence $`a_0 = a`$, $`a_{i+1} \in a_i R a_i`$ reaches 0 (Lam, chapter 4).

### Step 3: the upper nilradical is the largest nil ideal

Let $`I`$ and $`K`$ be nil ideals, with $`a \in I`$ and $`b \in K`$. Work in the quotient ring $`R/K`$, where $`b`$ reads 0. There $`(a + b)^m`$ reads $`a^m`$, which is 0 once $`m`$ is large. So $`(a + b)^m`$ lies in $`K`$. Every element of $`K`$ is nilpotent, so a further power of $`a + b`$ is 0.

So the sum of two nil ideals is nil. Every element of the sum of all nil ideals lies in a sum of finitely many of them, so that big sum is nil too. It contains every nil ideal, so it is the largest one, $`\mathrm{Nil}^*(R)`$. By Step 2 the prime radical is one of the nil ideals, so $`\mathrm{Nil}_*(R) \subseteq \mathrm{Nil}^*(R)`$.

### Step 4: every nil ideal lies in the Jacobson radical

The previous card describes $`J(R)`$ as the elements $`a`$ for which $`1 - ra`$ is invertible for every $`r`$ ([The Jacobson radical](07-jacobson-radical.md)). Let $`a`$ lie in a nil ideal $`N`$. Then $`ra`$ also lies in $`N`$, so $`(ra)^k = 0`$ for some $`k`$. The geometric series stops:

```math
(1 - ra)(1 + ra + (ra)^2 + \dots + (ra)^{k-1}) = 1 - (ra)^k = 1
```

So $`1 - ra`$ is invertible, and $`a \in J(R)`$. This closes the chain. In $`\mathbb{Z}/8`$, $`1 - 2r`$ is odd, so it is a unit, and $`J = (2)`$.

### Step 5: where the links are equal, and what fails without commuting

- **Commutative rings.** If $`a^j = 0`$, $`b^k = 0`$ and $`ab = ba`$, every term of $`(a + b)^{j + k - 1}`$ holds $`a^j`$ or $`b^k`$. So the nilpotent elements form an ideal, and both nilradicals equal it, as on [The spectrum of a ring](../06-Schemes%20and%20Modern%20Language/02-spectrum-of-a-ring-and-schemes.md). In $`\mathbb{Z}/12`$ the primes are $`(2)`$ and $`(3)`$ and the radical is $`(6)`$; in $`\mathbb{Z}/30`$ it is $`(0)`$.
- **Finite rings.** $`J`$ is nilpotent ([The Jacobson radical](07-jacobson-radical.md)), so by Step 1 it lies in the prime radical. All three radicals agree.
- **The house example.** In $`T`$, the upper triangular 2 by 2 matrices over $`\mathbb{Q}`$, the prime ideals are the matrices with top-left entry 0 and those with bottom-right entry 0. Their overlap is $`J`$ = `[[0, *], [0, 0]]`, with $`J^2 = 0`$ and $`T/J = \mathbb{Q} \times \mathbb{Q}`$. The code confirms the same picture over $`\mathbb{F}_3`$ by testing every ideal.
- **No commuting.** In $`M_2(\mathbb{F}_3)`$, 9 of the 81 matrices are nilpotent, yet $`(E_{12} + E_{21})^2`$ is the identity. The ring is simple (its only ideals are 0 and itself), and every radical is 0. The nilpotent elements are real, but no nil ideal holds them.

### Step 6: a nil ideal that is not nilpotent

Take polynomials over $`\mathbb{Q}`$ in infinitely many letters $`x_2, x_3, x_4, \dots`$, and impose $`x_n^n = 0`$ for each $`n`$. Let $`I`$ be the ideal generated by all the letters: the polynomials with no constant term.

**$`I`$ is nil.** An element uses finitely many letters, say $`x_2`$ to $`x_m`$. A monomial of degree at least $`\sum (n - 1) + 1`$ must give some $`x_n`$ an exponent of at least $`n`$, by pigeonhole, so it is 0. For $`f = x_2 + x_3 + x_4`$ the bound is $`1 + 2 + 3 + 1 = 7`$. One step earlier, only $`x_2 x_3^2 x_4^3`$ survives:

```math
f^6 = \frac{6!}{1!\,2!\,3!}\; x_2\, x_3^2\, x_4^3 = 60\, x_2 x_3^2 x_4^3, \qquad f^7 = 0
```

**$`I`$ is not nilpotent.** The product $`x_n^{n-1}`$ of $`n - 1`$ elements of $`I`$ is not 0. So $`I^{n-1} \neq 0`$ for every $`n`$: for instance $`I^9`$ holds $`x_{10}^9`$.

The quotient by $`I`$ is $`\mathbb{Q}`$, a field, so $`I`$ is maximal. Every prime contains the nilpotent letters, hence $`I`$, so $`I`$ is the only prime. Here the prime radical, the upper nilradical and $`J`$ are all $`I`$: nil, and not nilpotent.

### Step 7: a Jacobson radical that is not nil

In $`\mathbb{Z}_{(2)}`$, the fractions with odd denominator, a fraction is a unit exactly when its numerator is odd too. For any $`r = a/b`$, the numerator of $`1 - 2r = (b - 2a)/b`$ is odd. So $`2 \in J`$, and $`J = 2\mathbb{Z}_{(2)}`$. But $`\mathbb{Z}_{(2)}`$ has no zero divisors, so $`2^{10} = 1024`$ and every other power is nonzero. Both nilradicals are 0. The last link of the chain is strict.

### Step 8: Köthe's question and Amitsur's theorem

Step 3 used the quotient $`R/K`$. For a left ideal $`L`$ there is no quotient ring, and nobody has found a substitute. Köthe asked in 1930 whether the sum of two nil left ideals is always nil. Three equivalent forms are known (Krempa, 1972). In them a **nil ring** is a ring without a 1 in which every element is nilpotent, and its Jacobson radical is defined through the quasi-inverse of When it holds:

- every nil left ideal lies in $`\mathrm{Nil}^*(R)`$;
- for every nil ring $`N`$, the 2 by 2 matrices $`M_2(N)`$ are nil;
- for every nil ring $`N`$, the polynomial ring $`N[x]`$ equals its own Jacobson radical.

Finite rings pass at once. The code checks all nil left ideals of $`\mathbb{Z}/8`$, $`T_2(\mathbb{F}_3)`$ and $`M_2(\mathbb{F}_3)`$: each lies inside $`J`$, and every sum of two is nil. Left Noetherian rings also pass, by Levitzki's theorem ([Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md)).

The third form sits beside Amitsur's earlier theorem (1956): $`J(R[x]) = N[x]`$ with $`N`$ nil. Its hard half shows that $`J(R[x])`$ is graded: with each polynomial it holds every single term $`c x^i`$ separately. Amitsur's paper gives that proof. The easy half shows why $`N`$ is nil. If $`a x`$ lies in $`J(R[x])`$, then $`1 - ax`$ has a polynomial inverse. As a power series the inverse is forced:

```math
(1 - ax)^{-1} = 1 + ax + a^2x^2 + a^3x^3 + \cdots
```

A polynomial has finitely many terms, so $`a^k = 0`$ for large $`k`$.

Two readings with the card's rings:

- **$`(\mathbb{Z}/8)[x]`$.** The series for $`1 - 2x`$ is 1, 2, 4, then zeros. Indeed $`(1 - 2x)(1 + 2x + 4x^2) = 1`$. Here $`N = (2)`$, and $`J`$ is the polynomials with even coefficients.
- **$`\mathbb{Z}_{(2)}[x]`$.** The series is 1, 2, 4, 8, 16, … and never stops, so $`1 - 2x`$ is not a unit. Cut it anywhere and a remainder is left: $`(1 - 2x)(1 + 2x + \dots + 128x^7) = 1 - 256x^8`$. The only nil ideal is 0, so $`J(\mathbb{Z}_{(2)}[x]) = 0`$, although $`J(\mathbb{Z}_{(2)}) = 2\mathbb{Z}_{(2)}`$.

One stronger hope failed. Amitsur asked whether polynomials over a nil ring are themselves nil. Smoktunowicz built a nil ring whose polynomial ring is not nil (2000). Köthe's question survived that example. Its present status is on the Frontier card [Two algebra questions](../../25-Frontier/05-Analysis%20and%20Dynamics/05-sofic-groups-and-kothe.md).

---

## Worked numbers, by hand

The ring $`\mathbb{Z}/8`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| nilpotent elements | $`2^3`$, $`4^2`$ and $`6^3`$ are multiples of 8; odd powers stay odd | 0, 2, 4, 6 |
| the ideals | one for each divisor of 8 | $`(0)`$, $`(4)`$, $`(2)`$, $`(1)`$: sizes 1, 2, 4, 8 |
| is $`(2)`$ prime? | for $`a`$, $`b`$ odd, $`a \cdot 1 \cdot b`$ is odd, so outside $`(2)`$ | yes |
| is $`(4)`$ prime? | $`2 \cdot r \cdot 2 = 4r \in (4)`$ for every $`r`$, yet $`2 \notin (4)`$ | no |
| is $`(0)`$ prime? | $`4 \cdot r \cdot 2 = 8r = 0`$ with 4 and 2 nonzero | no |
| prime radical | overlap of the one prime | $`(2)`$ |
| upper nilradical | $`(2)`$ is nil; $`(1)`$ holds 1, not nilpotent | $`(2)`$ |
| $`J`$ | $`1 - 2r`$ is odd, so a unit; $`1 - 1 \cdot 1 = 0`$ is not | $`(2)`$ |
| powers | $`(2)^2 = (4)`$, $`(2)^3 = (0)`$ | **all three radicals are $`(2)`$, and $`(2)^3 = 0`$** |

So the nilpotent fuzz of $`\mathbb{Z}/8`$ is $`\{0, 2, 4, 6\}`$, and dividing it out leaves the field $`\mathbb{Z}/2`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Test primes element by element in $`M_2(\mathbb{F}_3)`$ | 0 prime ideals; "radical" = all 81 elements | $`E_{12}E_{12} = 0`$ with $`E_{12} \neq 0`$; the ideal test $`aRb`$ makes 0 prime and the radical 0 |
| Take all nilpotent elements as the radical of $`M_2(\mathbb{F}_3)`$ | 9 elements, and $`(E_{12} + E_{21})^2`$ = identity | without commuting, nilpotents are not closed under addition; the true radical is 0 |
| Treat nil as nilpotent in $`\mathbb{Q}[x_2, x_3, \dots]/(x_n^n)`$ | expect $`I^k = 0`$ for some $`k`$; yet $`I^9`$ holds $`x_{10}^9 \neq 0`$ | each element has its own power ($`f`$ needs 7), but no power serves all |
| Treat $`J`$ as nil in $`\mathbb{Z}_{(2)}`$ | 2 is in $`J`$, yet $`2^{10} = 1024 \neq 0`$ | $`J`$ is about units, not about powers reaching 0 |

---

## Code, from first principles, and it actually runs

The code tests every ideal of five finite rings: $`\mathbb{Z}/8`$, $`T_2(\mathbb{F}_3)`$, $`M_2(\mathbb{F}_3)`$, $`\mathbb{Z}/12`$ and $`\mathbb{Z}/30`$. It reaches each radical by three independent roads: the overlap of the primes found by the $`aRb`$ test, the sum of the nil ideals, and the unit test for $`J`$. It then checks every sum of two nil left ideals. For the infinite examples it multiplies polynomials exactly against the multinomial count, tests units of $`\mathbb{Z}_{(2)}`$ with fractions, and checks the power-series inverse against a direct product.

### Python

```python
# Nil and prime radicals -- the check behind the card.  Standard library only.
# Finite rings are searched exhaustively; the infinite examples use exact
# integers and fractions.  Nothing imported knows any radical.
from fractions import Fraction as Fr
from itertools import product
from math import factorial

class Ring:
    def __init__(s, els, add, neg, mul, one):
        s.els, s.add, s.neg, s.mul, s.one = els, add, neg, mul, one
        s.zero = add(one, neg(one))

def span(R, gens):                                # additive subgroup generated by gens
    S = {R.zero}
    while True:
        new = {R.add(s, g) for s in S for g in gens} - S
        if not new:
            return frozenset(S)
        S |= new

def ideals(R, two_sided=True):                    # every ideal is a sum of principal ones
    found = {span(R, {R.mul(R.mul(r, a), s) for r in R.els
                      for s in (R.els if two_sided else [R.one])}) for a in R.els}
    while True:
        more = {span(R, I | K) for I in found for K in found} - found
        if not more:
            return sorted(found, key=lambda I: (len(I), sorted(I)))
        found |= more

def nilpotent(R, x):
    y = x
    for _ in range(len(R.els)):
        if y == R.zero:
            return True
        y = R.mul(y, x)
    return False

def is_prime(R, P):                               # aRb inside P forces a or b in P
    out = [a for a in R.els if a not in P]
    return bool(out) and all(any(R.mul(R.mul(a, r), b) not in P for r in R.els)
                             for a in out for b in out)

def completely_prime(R, P):                       # the wrong, elementwise test
    out = [a for a in R.els if a not in P]
    return bool(out) and all(R.mul(a, b) not in P for a in out for b in out)

def nil(R, I): return all(nilpotent(R, x) for x in I)

def radicals(R):
    ids = ideals(R)
    primes = [P for P in ids if is_prime(R, P)]
    lower = frozenset(R.els).intersection(*primes)                    # road 1: meet of the primes
    upper = span(R, set().union(*[I for I in ids if nil(R, I)]))     # road 2: sum of nil ideals
    units = {x for x in R.els if any(R.mul(x, y) == R.one for y in R.els)}
    J = frozenset(a for a in R.els                                    # road 3: 1 - ra always a unit
                  if all(R.add(R.one, R.neg(R.mul(r, a))) in units for r in R.els))
    k, Ik = 1, lower
    while Ik != {R.zero} and k <= len(R.els):
        Ik, k = span(R, {R.mul(x, y) for x in Ik for y in lower}), k + 1
    return ids, primes, lower, upper, J, k

Zn = lambda n: Ring(list(range(n)), lambda a, b: (a + b) % n, lambda a: -a % n, lambda a, b: a * b % n, 1)
mm = lambda a, b: tuple((a[i] * b[j] + a[i + 1] * b[j + 2]) % 3 for i in (0, 2) for j in (0, 1))
M2 = Ring(list(product(range(3), repeat=4)), lambda a, b: tuple((x + y) % 3 for x, y in zip(a, b)),
          lambda a: tuple(-x % 3 for x in a), mm, (1, 0, 0, 1))
T2 = Ring([m for m in M2.els if m[2] == 0], M2.add, M2.neg, mm, (1, 0, 0, 1))
J_T = frozenset((0, b, 0, 0) for b in range(3))                       # strictly upper triangular
NAMES = {frozenset({(0, 0, 0, 0)}): "(0)",
         J_T: "[[0, *], [0, 0]]", frozenset(m for m in T2.els if m[0] == 0): "[[0, *], [0, *]]",
         frozenset(m for m in T2.els if m[3] == 0): "[[*, *], [0, 0]]"}

show = lambda I: NAMES[I] if (0, 0, 0, 0) in I else f"({min(I - {0}, default=0)})"  # Z/n: generator
for name, R in (("Z/8", Zn(8)), ("T_2(F_3)", T2), ("M_2(F_3)", M2), ("Z/12", Zn(12)), ("Z/30", Zn(30))):
    ids, primes, lower, upper, J, k = radicals(R)
    lefts = ideals(R, False)
    nil_left, nils = [L for L in lefts if nil(R, L)], [x for x in R.els if nilpotent(R, x)]
    assert lower == upper == J and all(L <= J for L in nil_left)
    assert all(nil(R, span(R, A | B)) for A in nil_left for B in nil_left)
    print(f"{name}: {len(R.els)} elements, two-sided ideals of sizes {[len(I) for I in ids]}")
    print(f"   nilpotent elements {len(nils)}; prime ideals "
          + ", ".join(show(P) for P in primes))
    print(f"   prime radical = largest nil ideal = J = {show(lower)}; its power {k} is 0")
    print(f"   left ideals {len(lefts)}; nil left ideals {len(nil_left)}, all inside J, sums nil")
    if name[0] == "Z":
        assert lower == {"Z/8": {0, 2, 4, 6}, "Z/12": {0, 6}, "Z/30": {0}}[name] and (name != "Z/8" or k == 3)
    if R is T2:
        assert lower == J_T and len(primes) == 2 and k == 2
    if R is M2:
        cp = [P for P in ids if completely_prime(R, P)]
        s = M2.add((0, 1, 0, 0), (0, 0, 1, 0))
        assert lower == {R.zero} and cp == [] and mm(s, s) == R.one and len(nils) == 9
        print(f"   elementwise-prime ideals {len(cp)}, so their meet would be all "
              f"{len(frozenset(R.els).intersection(*cp))} elements")
        print(f"   E12, E21 square to 0; (E12 + E21)^2 = {list(mm(s, s))}, the identity")

# Q[x2, x3, x4, ...]/(x_n^n): polynomials as {exponents (e2, e3, ...): integer}
def pmul(f, g):
    h = {}
    for (a, c), (b, d) in product(f.items(), g.items()):
        e = tuple(x + y for x, y in zip(a, b))
        if all(x < n + 2 for n, x in enumerate(e)):                   # x_n^n = 0
            h[e] = h.get(e, 0) + c * d
    return {e: c for e, c in h.items() if c}

def var(n, m=9):                                   # x_n among x_2 .. x_10
    return {tuple(int(i + 2 == n) for i in range(m)): 1}

print("Q[x2, x3, ...]/(x_n^n): the ideal I of all x_n")
for gens in ((2, 3, 4), (2, 5)):
    f = {e: 1 for n in gens for e in var(n)}
    p, k = dict(f), 1
    while p:
        last, p, k = p, pmul(p, f), k + 1
    bound, lead = sum(n - 1 for n in gens) + 1, factorial(sum(n - 1 for n in gens))
    for n in gens:
        lead //= factorial(n - 1)
    print(f"   f = {' + '.join(f'x{n}' for n in gens)}: f^{k} = 0; f^{k - 1} = {list(last.values())[0]} "
          f"times one monomial; bound {bound}, multinomial {lead}")
    assert k == bound and list(last.values()) == [lead] and len(last) == 1
for n in range(2, 11):
    xp = var(n)
    for _ in range(n - 2):
        xp = pmul(xp, var(n))
    assert xp and not pmul(xp, var(n))
print("   x_n^(n-1) != 0 and x_n^n = 0 for n = 2..10, so I^9 != 0 (it holds x10^9)")

print("Z_(2): fractions a/b with b odd; a unit has an odd numerator too")
unit = lambda q: q.numerator % 2 == 1
rs = [Fr(a, b) for a in range(-10, 11) for b in (1, 3, 5, 7, 9)]
assert all(unit(1 - 2 * r) for r in rs) and not unit(1 - Fr(1))
print(f"   1 - 2r is a unit for all {len(rs)} sample r; 1 - 1 = 0 is not, so 1 is not in J")
print(f"   2 is in J but not nilpotent: 2^10 = {2 ** 10}; both nilradicals are 0 (a domain)")
s8, s0 = [2 ** k % 8 for k in range(8)], [2 ** k for k in range(8)]  # (1 - 2x)^-1 = 1 + 2x + ...
pm = lambda f, g: [sum(c * g[t - i] for i, c in enumerate(f) if 0 <= t - i < len(g)) for t in range(len(f) + len(g) - 1)]
prod8, prod0 = [c % 8 for c in pm([1, -2], s8[:3])], pm([1, -2], s0)          # polynomial products
print(f"   inverse of 1 - 2x over Z/8: {s8}; (1 - 2x)(1 + 2x + 4x^2) = {prod8}")
print(f"   inverse of 1 - 2x over Z_(2): {s0}, never stops: no unit in Z_(2)[x]")
print(f"   cut after 128x^7: (1 - 2x)(1 + 2x + ... + 128x^7) = {prod0}, remainder {prod0[-1]}x^8, not 0")
assert prod8 == [1, 0, 0, 0] and prod0 == [1] + [0] * 7 + [-2 ** 8] and s8[3:] == [0] * 5
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Z/8: 8 elements, two-sided ideals of sizes [1, 2, 4, 8]
   nilpotent elements 4; prime ideals (2)
   prime radical = largest nil ideal = J = (2); its power 3 is 0
   left ideals 4; nil left ideals 3, all inside J, sums nil
T_2(F_3): 27 elements, two-sided ideals of sizes [1, 3, 9, 9, 27]
   nilpotent elements 3; prime ideals [[0, *], [0, *]], [[*, *], [0, 0]]
   prime radical = largest nil ideal = J = [[0, *], [0, 0]]; its power 2 is 0
   left ideals 8; nil left ideals 2, all inside J, sums nil
M_2(F_3): 81 elements, two-sided ideals of sizes [1, 81]
   nilpotent elements 9; prime ideals (0)
   prime radical = largest nil ideal = J = (0); its power 1 is 0
   left ideals 6; nil left ideals 1, all inside J, sums nil
   elementwise-prime ideals 0, so their meet would be all 81 elements
   E12, E21 square to 0; (E12 + E21)^2 = [1, 0, 0, 1], the identity
Z/12: 12 elements, two-sided ideals of sizes [1, 2, 3, 4, 6, 12]
   nilpotent elements 2; prime ideals (3), (2)
   prime radical = largest nil ideal = J = (6); its power 2 is 0
   left ideals 6; nil left ideals 2, all inside J, sums nil
Z/30: 30 elements, two-sided ideals of sizes [1, 2, 3, 5, 6, 10, 15, 30]
   nilpotent elements 1; prime ideals (5), (3), (2)
   prime radical = largest nil ideal = J = (0); its power 1 is 0
   left ideals 8; nil left ideals 1, all inside J, sums nil
Q[x2, x3, ...]/(x_n^n): the ideal I of all x_n
   f = x2 + x3 + x4: f^7 = 0; f^6 = 60 times one monomial; bound 7, multinomial 60
   f = x2 + x5: f^6 = 0; f^5 = 5 times one monomial; bound 6, multinomial 5
   x_n^(n-1) != 0 and x_n^n = 0 for n = 2..10, so I^9 != 0 (it holds x10^9)
Z_(2): fractions a/b with b odd; a unit has an odd numerator too
   1 - 2r is a unit for all 105 sample r; 1 - 1 = 0 is not, so 1 is not in J
   2 is in J but not nilpotent: 2^10 = 1024; both nilradicals are 0 (a domain)
   inverse of 1 - 2x over Z/8: [1, 2, 4, 0, 0, 0, 0, 0]; (1 - 2x)(1 + 2x + 4x^2) = [1, 0, 0, 0]
   inverse of 1 - 2x over Z_(2): [1, 2, 4, 8, 16, 32, 64, 128], never stops: no unit in Z_(2)[x]
   cut after 128x^7: (1 - 2x)(1 + 2x + ... + 128x^7) = [1, 0, 0, 0, 0, 0, 0, 0, -256], remainder -256x^8, not 0
ALL CHECKS PASS
```

### Rust

```rust
// Nil and prime radicals -- the check behind the card.  std only.
// Finite rings are searched exhaustively; the infinite examples use exact
// integers and fractions.  Nothing used here knows any radical.
use std::collections::{BTreeMap, BTreeSet};
type Set = BTreeSet<u32>;

// kind 0: Z/n.  kind 1: 2 by 2 matrices over F_3, coded a*27 + b*9 + c*3 + d for [[a, b], [c, d]].
struct Ring { kind: u8, n: u32, els: Vec<u32> }
fn dec(x: u32) -> [u32; 4] { [x / 27, x / 9 % 3, x / 3 % 3, x % 3] }
fn enc(m: [u32; 4]) -> u32 { m[0] * 27 + m[1] * 9 + m[2] * 3 + m[3] }
impl Ring {
    fn add(&self, a: u32, b: u32) -> u32 {
        if self.kind == 0 { return (a + b) % self.n; }
        let (x, y) = (dec(a), dec(b));
        enc([0, 1, 2, 3].map(|i| (x[i] + y[i]) % 3))
    }
    fn neg(&self, a: u32) -> u32 {
        if self.kind == 0 { return (self.n - a) % self.n; }
        enc(dec(a).map(|v| (3 - v) % 3))
    }
    fn mul(&self, a: u32, b: u32) -> u32 {
        if self.kind == 0 { return a * b % self.n; }
        let (x, y) = (dec(a), dec(b));
        enc([(0, 0), (0, 1), (2, 0), (2, 1)].map(|(i, j)| (x[i] * y[j] + x[i + 1] * y[j + 2]) % 3))
    }
    fn one(&self) -> u32 { if self.kind == 0 { 1 } else { enc([1, 0, 0, 1]) } }
}
fn span(r: &Ring, gens: &Set) -> Set {
    let mut s: Set = [0].into();
    loop {
        let new: Vec<u32> = s.iter().flat_map(|&x| gens.iter().map(move |&g| (x, g)))
            .map(|(x, g)| r.add(x, g)).filter(|y| !s.contains(y)).collect();
        if new.is_empty() { return s; }
        s.extend(new);
    }
}
fn ideals(r: &Ring, two: bool) -> Vec<Set> {
    let rights: Vec<u32> = if two { r.els.clone() } else { vec![r.one()] };
    let mut found: BTreeSet<Set> = r.els.iter().map(|&a| span(r, &r.els.iter()
        .flat_map(|&x| rights.iter().map(move |&s| (x, s))).map(|(x, s)| r.mul(r.mul(x, a), s)).collect())).collect();
    loop {
        let mut more = vec![];
        for i in &found { for k in &found {
            let u = span(r, &i.union(k).cloned().collect());
            if !found.contains(&u) { more.push(u); }
        } }
        if more.is_empty() { break; }
        found.extend(more);
    }
    let mut v: Vec<Set> = found.into_iter().collect();
    v.sort_by(|a, b| (a.len(), a).cmp(&(b.len(), b)));
    v
}
fn nilpotent(r: &Ring, x: u32) -> bool {
    let mut y = x;
    for _ in 0..r.els.len() { if y == 0 { return true; } y = r.mul(y, x); }
    false
}
fn nil(r: &Ring, i: &Set) -> bool { i.iter().all(|&x| nilpotent(r, x)) }
fn is_prime(r: &Ring, p: &Set) -> bool { // aRb inside P forces a or b in P
    let out: Vec<u32> = r.els.iter().cloned().filter(|a| !p.contains(a)).collect();
    !out.is_empty() && out.iter().all(|&a| out.iter().all(|&b|
        r.els.iter().any(|&t| !p.contains(&r.mul(r.mul(a, t), b)))))
}
fn completely_prime(r: &Ring, p: &Set) -> bool { // the wrong, elementwise test
    let out: Vec<u32> = r.els.iter().cloned().filter(|a| !p.contains(a)).collect();
    !out.is_empty() && out.iter().all(|&a| out.iter().all(|&b| !p.contains(&r.mul(a, b))))
}
fn meet(r: &Ring, sets: &[Set]) -> Set {
    r.els.iter().cloned().filter(|x| sets.iter().all(|s| s.contains(x))).collect()
}
fn name(r: &Ring, s: &Set) -> String { // Z/n: an ideal by its generator
    if r.kind == 0 { return format!("({})", s.iter().cloned().find(|&x| x > 0).unwrap_or(0)); }
    let t2 = |f: &dyn Fn([u32; 4]) -> bool| -> Set { (0..81).filter(|&x| dec(x)[2] == 0 && f(dec(x))).collect() };
    if *s == [0].into() { return "(0)".into(); }
    if *s == t2(&|m| m[0] == 0 && m[3] == 0) { return "[[0, *], [0, 0]]".into(); }
    if *s == t2(&|m| m[0] == 0) { return "[[0, *], [0, *]]".into(); }
    if *s == t2(&|m| m[3] == 0) { return "[[*, *], [0, 0]]".into(); }
    format!("{} elements", s.len())
}
fn list<T: std::fmt::Display>(v: &[T]) -> String {
    format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))
}
type Poly = BTreeMap<Vec<u32>, i128>; // Q[x2, x3, ...]/(x_n^n): exponents (e2, e3, ...) -> integer
fn pmul(f: &Poly, g: &Poly) -> Poly {
    let mut h = Poly::new();
    for (a, c) in f { for (b, d) in g {
        let e: Vec<u32> = a.iter().zip(b).map(|(x, y)| x + y).collect();
        if e.iter().enumerate().all(|(n, &x)| x < n as u32 + 2) { *h.entry(e).or_insert(0) += c * d; }
    } }
    h.into_iter().filter(|(_, c)| *c != 0).collect()
}
fn var(n: u32) -> Poly { [((0..9).map(|i| (i + 2 == n) as u32).collect(), 1)].into() }
fn fact(n: u32) -> i128 { (1..=n as i128).product() }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }

fn main() {
    let zn = |n: u32| Ring { kind: 0, n, els: (0..n).collect() };
    let t2 = Ring { kind: 1, n: 3, els: (0..81).filter(|&x| dec(x)[2] == 0).collect() };
    let m2 = Ring { kind: 1, n: 3, els: (0..81).collect() };
    for (nm, r) in [("Z/8", &zn(8)), ("T_2(F_3)", &t2), ("M_2(F_3)", &m2), ("Z/12", &zn(12)), ("Z/30", &zn(30))] {
        let ids = ideals(r, true);
        let primes: Vec<Set> = ids.iter().filter(|p| is_prime(r, p)).cloned().collect();
        let lower = meet(r, &primes); // road 1: meet of the primes
        let upper = span(r, &ids.iter().filter(|i| nil(r, i)).flatten().cloned().collect()); // road 2
        let units: Set = r.els.iter().cloned().filter(|&x| r.els.iter().any(|&y| r.mul(x, y) == r.one())).collect();
        let j: Set = r.els.iter().cloned().filter(|&a| r.els.iter() // road 3: 1 - ra always a unit
            .all(|&t| units.contains(&r.add(r.one(), r.neg(r.mul(t, a)))))).collect();
        let (mut k, mut ik) = (1, lower.clone());
        while ik != [0].into() && k <= r.els.len() {
            ik = span(r, &ik.iter().flat_map(|&x| lower.iter().map(move |&y| (x, y))).map(|(x, y)| r.mul(x, y)).collect());
            k += 1;
        }
        let lefts = ideals(r, false);
        let nil_left: Vec<&Set> = lefts.iter().filter(|l| nil(r, l)).collect();
        let nils = r.els.iter().filter(|&&x| nilpotent(r, x)).count();
        assert!(lower == upper && upper == j && nil_left.iter().all(|l| l.is_subset(&j)));
        assert!(nil_left.iter().all(|a| nil_left.iter().all(|b| nil(r, &span(r, &a.union(b).cloned().collect())))));
        println!("{}: {} elements, two-sided ideals of sizes {}", nm, r.els.len(), list(&ids.iter().map(|i| i.len()).collect::<Vec<_>>()));
        println!("   nilpotent elements {}; prime ideals {}", nils, primes.iter().map(|p| name(r, p)).collect::<Vec<_>>().join(", "));
        println!("   prime radical = largest nil ideal = J = {}; its power {} is 0", name(r, &lower), k);
        println!("   left ideals {}; nil left ideals {}, all inside J, sums nil", lefts.len(), nil_left.len());
        if r.n == 8 { assert!(lower == [0, 2, 4, 6].into() && nils == 4 && k == 3); }
        if r.n == 12 { assert!(lower == [0, 6].into()); }
        if r.n == 30 { assert!(lower == [0].into()); }
        if r.els.len() == 27 { assert!(name(r, &lower) == "[[0, *], [0, 0]]" && primes.len() == 2 && k == 2); }
        if r.els.len() == 81 {
            let cp: Vec<Set> = ids.iter().filter(|p| completely_prime(r, p)).cloned().collect();
            let s = r.add(enc([0, 1, 0, 0]), enc([0, 0, 1, 0]));
            assert!(lower == [0].into() && cp.is_empty() && r.mul(s, s) == r.one() && nils == 9);
            println!("   elementwise-prime ideals {}, so their meet would be all {} elements", cp.len(), meet(r, &cp).len());
            println!("   E12, E21 square to 0; (E12 + E21)^2 = {}, the identity", list(&dec(r.mul(s, s))));
        }
    }
    println!("Q[x2, x3, ...]/(x_n^n): the ideal I of all x_n");
    for gens in [vec![2u32, 3, 4], vec![2, 5]] {
        let f: Poly = gens.iter().flat_map(|&n| var(n)).collect();
        let (mut p, mut k, mut last) = (f.clone(), 1, Poly::new());
        while !p.is_empty() { last = p.clone(); p = pmul(&p, &f); k += 1; }
        let bound = gens.iter().map(|n| n - 1).sum::<u32>() + 1;
        let lead = gens.iter().fold(fact(bound - 1), |acc, &n| acc / fact(n - 1));
        let names: Vec<String> = gens.iter().map(|n| format!("x{}", n)).collect();
        println!("   f = {}: f^{} = 0; f^{} = {} times one monomial; bound {}, multinomial {}",
                 names.join(" + "), k, k - 1, last.values().next().unwrap(), bound, lead);
        assert!(k == bound && last.len() == 1 && *last.values().next().unwrap() == lead);
    }
    for n in 2..11 {
        let mut xp = var(n);
        for _ in 0..n - 2 { xp = pmul(&xp, &var(n)); }
        assert!(!xp.is_empty() && pmul(&xp, &var(n)).is_empty());
    }
    println!("   x_n^(n-1) != 0 and x_n^n = 0 for n = 2..10, so I^9 != 0 (it holds x10^9)");
    println!("Z_(2): fractions a/b with b odd; a unit has an odd numerator too");
    let unit = |p: i64, q: i64| (p / gcd(p, q)) % 2 != 0; // the fraction p/q in lowest terms
    let rs: Vec<(i64, i64)> = (-10..11).flat_map(|a| [1, 3, 5, 7, 9].map(|b| (a, b))).collect();
    assert!(rs.iter().all(|&(a, b)| unit(b - 2 * a, b)) && !unit(0, 1));
    println!("   1 - 2r is a unit for all {} sample r; 1 - 1 = 0 is not, so 1 is not in J", rs.len());
    println!("   2 is in J but not nilpotent: 2^10 = {}; both nilradicals are 0 (a domain)", 2i64.pow(10));
    let s8: Vec<i64> = (0..8).map(|k| 2i64.pow(k) % 8).collect(); // (1 - 2x)^-1 = 1 + 2x + ...
    let s0: Vec<i64> = (0..8).map(|k| 2i64.pow(k)).collect();
    let pm = |f: &[i64], g: &[i64]| -> Vec<i64> { (0..f.len() + g.len() - 1).map(|t| (0..f.len())
        .filter(|&i| i <= t && t - i < g.len()).map(|i| f[i] * g[t - i]).sum()).collect() }; // polynomial product
    let prod8: Vec<i64> = pm(&[1, -2], &s8[..3]).iter().map(|c| c.rem_euclid(8)).collect();
    let prod0 = pm(&[1, -2], &s0);
    println!("   inverse of 1 - 2x over Z/8: {}; (1 - 2x)(1 + 2x + 4x^2) = {}", list(&s8), list(&prod8));
    println!("   inverse of 1 - 2x over Z_(2): {}, never stops: no unit in Z_(2)[x]", list(&s0));
    println!("   cut after 128x^7: (1 - 2x)(1 + 2x + ... + 128x^7) = {}, remainder {}x^8, not 0", list(&prod0), prod0[8]);
    assert!(prod8 == vec![1, 0, 0, 0] && prod0 == [vec![1], vec![0; 7], vec![-(2i64.pow(8))]].concat() && s8[3..].iter().all(|&c| c == 0));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Z/8: 8 elements, two-sided ideals of sizes [1, 2, 4, 8]
   nilpotent elements 4; prime ideals (2)
   prime radical = largest nil ideal = J = (2); its power 3 is 0
   left ideals 4; nil left ideals 3, all inside J, sums nil
T_2(F_3): 27 elements, two-sided ideals of sizes [1, 3, 9, 9, 27]
   nilpotent elements 3; prime ideals [[0, *], [0, *]], [[*, *], [0, 0]]
   prime radical = largest nil ideal = J = [[0, *], [0, 0]]; its power 2 is 0
   left ideals 8; nil left ideals 2, all inside J, sums nil
M_2(F_3): 81 elements, two-sided ideals of sizes [1, 81]
   nilpotent elements 9; prime ideals (0)
   prime radical = largest nil ideal = J = (0); its power 1 is 0
   left ideals 6; nil left ideals 1, all inside J, sums nil
   elementwise-prime ideals 0, so their meet would be all 81 elements
   E12, E21 square to 0; (E12 + E21)^2 = [1, 0, 0, 1], the identity
Z/12: 12 elements, two-sided ideals of sizes [1, 2, 3, 4, 6, 12]
   nilpotent elements 2; prime ideals (3), (2)
   prime radical = largest nil ideal = J = (6); its power 2 is 0
   left ideals 6; nil left ideals 2, all inside J, sums nil
Z/30: 30 elements, two-sided ideals of sizes [1, 2, 3, 5, 6, 10, 15, 30]
   nilpotent elements 1; prime ideals (5), (3), (2)
   prime radical = largest nil ideal = J = (0); its power 1 is 0
   left ideals 8; nil left ideals 1, all inside J, sums nil
Q[x2, x3, ...]/(x_n^n): the ideal I of all x_n
   f = x2 + x3 + x4: f^7 = 0; f^6 = 60 times one monomial; bound 7, multinomial 60
   f = x2 + x5: f^6 = 0; f^5 = 5 times one monomial; bound 6, multinomial 5
   x_n^(n-1) != 0 and x_n^n = 0 for n = 2..10, so I^9 != 0 (it holds x10^9)
Z_(2): fractions a/b with b odd; a unit has an odd numerator too
   1 - 2r is a unit for all 105 sample r; 1 - 1 = 0 is not, so 1 is not in J
   2 is in J but not nilpotent: 2^10 = 1024; both nilradicals are 0 (a domain)
   inverse of 1 - 2x over Z/8: [1, 2, 4, 0, 0, 0, 0, 0]; (1 - 2x)(1 + 2x + 4x^2) = [1, 0, 0, 0]
   inverse of 1 - 2x over Z_(2): [1, 2, 4, 8, 16, 32, 64, 128], never stops: no unit in Z_(2)[x]
   cut after 128x^7: (1 - 2x)(1 + 2x + ... + 128x^7) = [1, 0, 0, 0, 0, 0, 0, 0, -256], remainder -256x^8, not 0
ALL CHECKS PASS
```

### Lean

Lean proves the chain of radicals for every ring with 1, the examples of Steps 6 and 7, and some worked numbers.

- Take any ring R with 1. Then the prime radical lies inside the upper nilradical, and that lies inside $`J(R)`$.
- In any ring with 1, the sum of all nil ideals is itself nil, so it is the largest nil ideal.
- Take $`\mathbb{Q}[x_2, x_3, \dots]`$ with $`x_n^n = 0`$, and let I be the ideal of all the letters. Then I is nil, yet $`I^k \neq 0`$ for every k.
- Take the ring $`\mathbb{Z}_{(2)}`$. Then $`J = 2\mathbb{Z}_{(2)}`$, 2 is not nilpotent, and the upper nilradical is 0.
- Take the ring $`\mathbb{Z}/8`$. Then its nilpotent elements are 0, 2, 4 and 6, and any product of three multiples of 2 is 0.
- Take r in $`\mathbb{Z}/8`$. Then $`1 - 2r`$ is a unit.
- In $`\mathbb{Z}/12`$ the nilpotent elements are 0 and 6. In $`\mathbb{Z}/30`$ only 0 is nilpotent.
- Take $`E_{12} + E_{21}`$ in $`M_2(\mathbb{F}_3)`$. Then its square is the identity.
- The numbers of Step 6 hold: $`1 + 2 + 3 + 1 = 7`$ and $`6!/(1!\,2!\,3!) = 60`$.
- Take $`(\mathbb{Z}/8)[x]`$. Then $`(1 - 2x)(1 + 2x + 4x^2) = 1`$.
- Take polynomials with integer coefficients. Then $`(1 - 2x)(1 + 2x + \dots + 128x^7) = 1 - 256x^8`$.

Amitsur's theorem, Köthe's three forms, where the links are equal, and the searches over finite rings are left to the Python and Rust checks.

```lean
-- Nil and prime radicals: in any ring with 1 the prime radical lies in the largest nil ideal, which lies in the Jacobson radical, while a nil ideal need not be nilpotent and the Jacobson radical need not be nil.
import Mathlib.RingTheory.TwoSidedIdeal.Lattice
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.RingTheory.Jacobson.Radical
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.RingTheory.MvPolynomial.Ideal
import Mathlib.RingTheory.Localization.AtPrime.Basic
import Mathlib.RingTheory.Ideal.Int
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.RingTheory.Nilpotent.Lemmas
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.Order.Zorn
import Mathlib.Tactic.NoncommRing

/-- If `a` is nilpotent and `b` lies in a nil two-sided ideal, then `a + b` is nilpotent. -/
theorem nilRadHelper_add_isNilpotent {R : Type*} [Ring R] {N : TwoSidedIdeal R} {a b : R}
    (ha : IsNilpotent a) (hb : b ∈ N) (hN : ∀ x ∈ N, IsNilpotent x) :
    IsNilpotent (a + b) := by
  obtain ⟨n, hn⟩ := ha
  have key : ∀ m : ℕ, (a + b) ^ m - a ^ m ∈ N := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      have e : (a + b) ^ (m + 1) - a ^ (m + 1) = ((a + b) ^ m - a ^ m) * (a + b) + a ^ m * b := by
        rw [pow_succ, pow_succ]; noncomm_ring
      rw [e]
      exact N.add_mem (N.mul_mem_right _ _ ih) (N.mul_mem_left _ _ hb)
  have h := key n
  rw [hn, sub_zero] at h
  obtain ⟨k, hk⟩ := hN _ h
  exact ⟨n * k, by rw [pow_mul, hk]⟩

/-- The sum of all nil two-sided ideals is nil. -/
theorem nilRadHelper_sSup_nil {R : Type*} [Ring R] :
    ∀ x ∈ sSup {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x}, IsNilpotent x := by
  set S := {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x} with hS
  have hsup : ∀ N₁ ∈ S, ∀ N₂ ∈ S, N₁ ⊔ N₂ ∈ S := by
    intro N₁ h1 N₂ h2 x hx
    obtain ⟨y, hy, z, hz, rfl⟩ := TwoSidedIdeal.mem_sup.mp hx
    exact nilRadHelper_add_isNilpotent (h1 y hy) hz h2
  have hbot : (⊥ : TwoSidedIdeal R) ∈ S := by
    intro x hx
    rw [TwoSidedIdeal.mem_bot] at hx
    exact ⟨1, by simp [hx]⟩
  let M : TwoSidedIdeal R := TwoSidedIdeal.mk' {x | ∃ N ∈ S, x ∈ N}
    ⟨⊥, hbot, TwoSidedIdeal.zero_mem _⟩
    (by
      rintro x y ⟨N₁, h1, hx⟩ ⟨N₂, h2, hy⟩
      exact ⟨N₁ ⊔ N₂, hsup _ h1 _ h2,
        TwoSidedIdeal.add_mem _ (TwoSidedIdeal.mem_sup_left hx) (TwoSidedIdeal.mem_sup_right hy)⟩)
    (by rintro x ⟨N, h, hx⟩; exact ⟨N, h, TwoSidedIdeal.neg_mem _ hx⟩)
    (by rintro x y ⟨N, h, hy⟩; exact ⟨N, h, TwoSidedIdeal.mul_mem_left _ _ _ hy⟩)
    (by rintro x y ⟨N, h, hx⟩; exact ⟨N, h, TwoSidedIdeal.mul_mem_right _ _ _ hx⟩)
  have hle : sSup S ≤ M := sSup_le fun N hN x hx =>
    (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ x).mpr ⟨N, hN, hx⟩
  intro x hx
  obtain ⟨N, hN, hxN⟩ := (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ x).mp (hle hx)
  exact hN x hxN

/-- A nil two-sided ideal lies in the Jacobson radical. -/
theorem nilRadHelper_nil_le_jacobson {R : Type*} [Ring R] (N : TwoSidedIdeal R)
    (hN : ∀ x ∈ N, IsNilpotent x) : N.asIdeal ≤ Ring.jacobson R := by
  intro x hx
  rw [TwoSidedIdeal.mem_asIdeal] at hx
  rw [← Ideal.jacobson_bot, Ideal.mem_jacobson_iff]
  intro y
  obtain ⟨u, hu⟩ := (hN _ (N.mul_mem_left y x hx)).isUnit_add_one
  refine ⟨↑u⁻¹, ?_⟩
  rw [Ideal.mem_bot]
  calc (↑u⁻¹ : R) * y * x + ↑u⁻¹ - 1 = ↑u⁻¹ * (y * x + 1) - 1 := by noncomm_ring
    _ = 0 := by rw [← hu, Units.inv_mul, sub_self]

/-- A non-nilpotent element avoids some prime two-sided ideal. -/
theorem nilRadHelper_exists_prime {R : Type*} [Ring R] (x : R) (hx : ¬ IsNilpotent x) :
    ∃ P : TwoSidedIdeal R,
      (P ≠ ⊤ ∧ ∀ a b : R, (∀ r : R, a * r * b ∈ P) → a ∈ P ∨ b ∈ P) ∧ x ∉ P := by
  set T := {Q : TwoSidedIdeal R | ∀ n : ℕ, x ^ (n + 1) ∉ Q} with hT
  have hbot : (⊥ : TwoSidedIdeal R) ∈ T := fun n h => hx ⟨n + 1, (TwoSidedIdeal.mem_bot _).mp h⟩
  have hchain : ∀ c ⊆ T, IsChain (· ≤ ·) c → ∀ y ∈ c, ∃ ub ∈ T, ∀ z ∈ c, z ≤ ub := by
    intro c hcT hc y hy
    have dir : ∀ Q₁ ∈ c, ∀ Q₂ ∈ c, ∃ Q ∈ c, Q₁ ≤ Q ∧ Q₂ ≤ Q := by
      intro Q₁ h1 Q₂ h2
      rcases hc.total h1 h2 with h | h
      · exact ⟨Q₂, h2, h, le_rfl⟩
      · exact ⟨Q₁, h1, le_rfl, h⟩
    let U : TwoSidedIdeal R := TwoSidedIdeal.mk' {a | ∃ Q ∈ c, a ∈ Q}
      ⟨y, hy, TwoSidedIdeal.zero_mem _⟩
      (by
        rintro a b ⟨Q₁, h1, ha⟩ ⟨Q₂, h2, hb⟩
        obtain ⟨Q, hQ, l1, l2⟩ := dir Q₁ h1 Q₂ h2
        exact ⟨Q, hQ, TwoSidedIdeal.add_mem _ (l1 ha) (l2 hb)⟩)
      (by rintro a ⟨Q, h, ha⟩; exact ⟨Q, h, TwoSidedIdeal.neg_mem _ ha⟩)
      (by rintro a b ⟨Q, h, hb⟩; exact ⟨Q, h, TwoSidedIdeal.mul_mem_left _ _ _ hb⟩)
      (by rintro a b ⟨Q, h, ha⟩; exact ⟨Q, h, TwoSidedIdeal.mul_mem_right _ _ _ ha⟩)
    refine ⟨U, ?_, fun z hz a ha => (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ a).mpr ⟨z, hz, ha⟩⟩
    intro n hn
    obtain ⟨Q, hQ, h⟩ := (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _).mp hn
    exact hcT hQ n h
  obtain ⟨P, -, hPT, hPmax⟩ := zorn_le_nonempty₀ T hchain ⊥ hbot
  have meet : ∀ Q : TwoSidedIdeal R, P ≤ Q → ∀ z ∈ Q, z ∉ P → ∃ n : ℕ, x ^ (n + 1) ∈ Q := by
    intro Q hPQ z hzQ hzP
    by_contra h
    simp only [not_exists] at h
    exact hzP (hPmax h hPQ hzQ)
  refine ⟨P, ⟨?_, ?_⟩, ?_⟩
  · intro h
    apply hPT 0
    rw [h]
    exact TwoSidedIdeal.mem_top _
  · intro a b hab
    by_contra hcon
    rw [not_or] at hcon
    obtain ⟨haP, hbP⟩ := hcon
    let I₂ : TwoSidedIdeal R := TwoSidedIdeal.mk' {z | ∀ r, a * r * z ∈ P}
      (fun r => by rw [mul_zero]; exact P.zero_mem)
      (fun hz hz' r => by rw [mul_add]; exact P.add_mem (hz r) (hz' r))
      (fun hz r => by rw [mul_neg]; exact P.neg_mem (hz r))
      (fun {s z} hz r => by simpa [mul_assoc] using hz (r * s))
      (fun {z s} hz r => by rw [← mul_assoc]; exact P.mul_mem_right _ _ (hz r))
    obtain ⟨n, hn⟩ := meet I₂
      (fun z hz => (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ z).mpr fun r => P.mul_mem_left _ _ hz)
      b ((TwoSidedIdeal.mem_mk' _ _ _ _ _ _ b).mpr hab) hbP
    rw [TwoSidedIdeal.mem_mk'] at hn
    let c := x ^ (n + 1)
    let I₁ : TwoSidedIdeal R := TwoSidedIdeal.mk' {y | ∀ r, y * r * c ∈ P}
      (fun r => by rw [zero_mul, zero_mul]; exact P.zero_mem)
      (fun hy hy' r => by rw [add_mul, add_mul]; exact P.add_mem (hy r) (hy' r))
      (fun hy r => by rw [neg_mul, neg_mul]; exact P.neg_mem (hy r))
      (fun {s y} hy r => by simpa [mul_assoc] using P.mul_mem_left s _ (hy r))
      (fun {y s} hy r => by simpa [mul_assoc] using hy (s * r))
    obtain ⟨m, hm⟩ := meet I₁
      (fun y hy => (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ y).mpr fun r =>
        P.mul_mem_right _ _ (P.mul_mem_right _ _ hy))
      a ((TwoSidedIdeal.mem_mk' _ _ _ _ _ _ a).mpr hn) haP
    rw [TwoSidedIdeal.mem_mk'] at hm
    have h1 := hm 1
    rw [mul_one, ← pow_add] at h1
    exact hPT (m + 1 + n) (by rw [show m + 1 + n + 1 = m + 1 + (n + 1) by omega]; exact h1)
  · intro h
    exact hPT 0 (by rw [zero_add, pow_one]; exact h)

#print axioms nilRadHelper_add_isNilpotent
#print axioms nilRadHelper_sSup_nil
#print axioms nilRadHelper_nil_le_jacobson
#print axioms nilRadHelper_exists_prime

/-- The chain of radicals. In a ring `R` with 1, where `ab` and `ba` may differ, take the prime
radical to be the overlap of all prime two-sided ideals, prime tested on ideals (`aRb ⊆ P` forces
`a ∈ P` or `b ∈ P`), and the upper nilradical to be the sum of all nil two-sided ideals. Then the
prime radical lies inside the upper nilradical, the upper nilradical is itself nil (so it is the
largest nil ideal), and it lies inside the Jacobson radical `J(R)`. -/
theorem prime_radical_le_upper_nilradical_le_jacobson {R : Type*} [Ring R] :
    sInf {P : TwoSidedIdeal R | P ≠ ⊤ ∧ ∀ a b : R, (∀ r : R, a * r * b ∈ P) → a ∈ P ∨ b ∈ P}
        ≤ sSup {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x} ∧
    (∀ x ∈ sSup {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x}, IsNilpotent x) ∧
    (sSup {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x}).asIdeal ≤ Ring.jacobson R := by
  refine ⟨le_sSup ?_, nilRadHelper_sSup_nil, nilRadHelper_nil_le_jacobson _ nilRadHelper_sSup_nil⟩
  intro x hx
  by_contra hn
  obtain ⟨P, hP, hxP⟩ := nilRadHelper_exists_prime x hn
  rw [TwoSidedIdeal.mem_sInf] at hx
  exact hxP (hx P hP)

/-- The rational polynomials in letters `x_2, x_3, x_4, ...` subject to `x_n ^ n = 0`. -/
local notation "Aₓ" => MvPolynomial {n : ℕ // 2 ≤ n} ℚ ⧸
  Ideal.span (Set.range fun n : {n : ℕ // 2 ≤ n} => (MvPolynomial.X n : MvPolynomial _ ℚ) ^ (n : ℕ))

/-- A nil ideal need not be nilpotent. In `ℚ[x_2, x_3, x_4, ...]/(x_2^2, x_3^3, x_4^4, ...)` the
ideal `I` generated by all the letters `x_n` is nil (every element has some power equal to 0), but
no power `I ^ k` is the zero ideal. -/
theorem nil_ideal_not_nilpotent :
    let I : Ideal Aₓ := Ideal.span (Set.range fun n => Ideal.Quotient.mk _ (MvPolynomial.X n))
    (∀ f ∈ I, IsNilpotent f) ∧ ∀ k : ℕ, I ^ k ≠ ⊥ := by
  intro I
  constructor
  · intro f hf
    have hle : I ≤ nilradical Aₓ := by
      rw [Ideal.span_le]
      rintro _ ⟨n, rfl⟩
      rw [SetLike.mem_coe, mem_nilradical]
      exact ⟨(n : ℕ), by
        rw [← map_pow, Ideal.Quotient.eq_zero_iff_mem]; exact Ideal.subset_span ⟨n, rfl⟩⟩
    exact mem_nilradical.mp (hle hf)
  · intro k hk
    let N : {n : ℕ // 2 ≤ n} := ⟨k + 2, by omega⟩
    have hX : Ideal.Quotient.mk (Ideal.span (Set.range fun n : {n : ℕ // 2 ≤ n} =>
        (MvPolynomial.X n : MvPolynomial {n : ℕ // 2 ≤ n} ℚ) ^ (n : ℕ))) (MvPolynomial.X N) ∈ I :=
      Ideal.subset_span (Set.mem_range_self N)
    have hmem := Ideal.pow_mem_pow hX k
    rw [← map_pow] at hmem
    rw [hk, Ideal.mem_bot, Ideal.Quotient.eq_zero_iff_mem] at hmem
    have hspan : Set.range (fun n : {n : ℕ // 2 ≤ n} =>
        (MvPolynomial.X n : MvPolynomial {n : ℕ // 2 ≤ n} ℚ) ^ (n : ℕ)) =
        (fun s => MvPolynomial.monomial s (1 : ℚ)) ''
          Set.range (fun n : {n : ℕ // 2 ≤ n} => Finsupp.single n (n : ℕ)) := by
      rw [← Set.range_comp]
      congr 1
      funext n
      simp [MvPolynomial.X_pow_eq_monomial]
    rw [hspan, MvPolynomial.mem_ideal_span_monomial_image, MvPolynomial.X_pow_eq_monomial] at hmem
    obtain ⟨_, ⟨n, rfl⟩, hle⟩ := hmem (Finsupp.single N k) (by
      simp [MvPolynomial.support_monomial])
    have h1 := hle n
    simp only [Finsupp.single_eq_same] at h1
    by_cases hn : n = N
    · subst hn
      rw [Finsupp.single_eq_same] at h1
      simp [N] at h1
    · simp only [Finsupp.single_apply, Ne.symm hn, ite_false] at h1
      have := n.2
      omega

/-- The Jacobson radical need not be nil. In `ℤ_(2)`, the fractions with odd denominator, the
Jacobson radical is `2ℤ_(2)`, yet `2` is not nilpotent and the only nil ideal is `0`, so the upper
nilradical is `0`. -/
theorem jacobson_not_nil_in_Z_localized_at_two :
    Ring.jacobson (Localization.AtPrime (Ideal.span {((2 : ℕ) : ℤ)})) = Ideal.span {2} ∧
    ¬ IsNilpotent (2 : Localization.AtPrime (Ideal.span {((2 : ℕ) : ℤ)})) ∧
    sSup {N : TwoSidedIdeal (Localization.AtPrime (Ideal.span {((2 : ℕ) : ℤ)})) |
      ∀ x ∈ N, IsNilpotent x} = ⊥ := by
  set L := Localization.AtPrime (Ideal.span {((2 : ℕ) : ℤ)})
  have hinj : Function.Injective (algebraMap ℤ L) :=
    IsLocalization.injective L (Ideal.primeCompl_le_nonZeroDivisors (Ideal.span {((2 : ℕ) : ℤ)}))
  have h2 : (2 : L) ≠ 0 := by
    intro h
    have : algebraMap ℤ L 2 = algebraMap ℤ L 0 := by simpa using h
    exact two_ne_zero (hinj this)
  refine ⟨?_, fun h => h2 h.eq_zero, ?_⟩
  · rw [← Ideal.jacobson_bot, IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top,
      ← IsLocalization.AtPrime.map_eq_maximalIdeal (Ideal.span {((2 : ℕ) : ℤ)}) L,
      Ideal.map_span, Set.image_singleton]
    congr 2
    simp
  · rw [eq_bot_iff]
    intro x hx
    exact (TwoSidedIdeal.mem_bot _).mpr (nilRadHelper_sSup_nil x hx).eq_zero

-- Z/8: the nilpotent elements are 0, 2, 4, 6 (each has cube 0; odd numbers stay odd).
example : ∀ x : ZMod 8, x ^ 8 = 0 ↔ x ∈ ({0, 2, 4, 6} : Finset (ZMod 8)) := by decide
example : (2 : ZMod 8) ^ 3 = 0 ∧ (4 : ZMod 8) ^ 2 = 0 ∧ (6 : ZMod 8) ^ 3 = 0 := by decide
-- Z/8: (2)^3 = 0, any product of three multiples of 2 is 0; (2)^2 = (4) is not 0.
example : ∀ a b c : ZMod 8, (2 * a) * (2 * b) * (2 * c) = 0 := by decide
example : (2 : ZMod 8) * 2 ≠ 0 := by decide
-- Z/8: 1 - 2r is always a unit, and 1 - 1 * 1 = 0 is not.
example : ∀ r : ZMod 8, IsUnit (1 - 2 * r) := by decide
-- Z/12 has nilradical (6); Z/30 has nilradical 0.
example : ∀ x : ZMod 12, x ^ 12 = 0 ↔ x = 0 ∨ x = 6 := by decide
example : ∀ x : ZMod 30, x ^ 30 = 0 ↔ x = 0 := by decide
-- M_2(F_3): E12 + E21 squares to the identity.
example : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 3)) * !![0, 1; 1, 0] = 1 := by decide
-- Step 6: f = x2 + x3 + x4 has f^7 = 0, with f^6 = 6!/(1! 2! 3!) x2 x3^2 x4^3 = 60 x2 x3^2 x4^3.
example : (1 + 2 + 3) + 1 = 7 ∧
    Nat.factorial 6 / (Nat.factorial 1 * Nat.factorial 2 * Nat.factorial 3) = 60 := by decide
-- Step 7: 2^10 = 1024 in Z_(2), not 0.
example : (2 : ℤ) ^ 10 = 1024 := by norm_num
-- Step 8: (1 - 2x)(1 + 2x + 4x^2) = 1 in (Z/8)[x], so 1 - 2x is a unit there.
example : ((1 - 2 * Polynomial.X) * (1 + 2 * Polynomial.X + 4 * Polynomial.X ^ 2) :
    Polynomial (ZMod 8)) = 1 := by
  have h : ((8 : ℕ) : Polynomial (ZMod 8)) = 0 := by
    rw [← map_natCast Polynomial.C, ZMod.natCast_self, map_zero]
  linear_combination (-Polynomial.X ^ 3) * h
-- Step 8: over Z_(2) the series never stops; cut after 128x^7 and -256x^8 is left over.
example : ((1 - 2 * Polynomial.X) * (1 + 2 * Polynomial.X + 4 * Polynomial.X ^ 2
    + 8 * Polynomial.X ^ 3 + 16 * Polynomial.X ^ 4 + 32 * Polynomial.X ^ 5 + 64 * Polynomial.X ^ 6
    + 128 * Polynomial.X ^ 7) : Polynomial ℤ) = 1 - 256 * Polynomial.X ^ 8 := by ring

#print axioms prime_radical_le_upper_nilradical_le_jacobson
#print axioms nil_ideal_not_nilpotent
#print axioms jacobson_not_nil_in_Z_localized_at_two
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'nilRadHelper_add_isNilpotent' depends on axioms: [propext, Quot.sound]
'nilRadHelper_sSup_nil' depends on axioms: [propext, Quot.sound]
'nilRadHelper_nil_le_jacobson' depends on axioms: [propext, Classical.choice, Quot.sound]
'nilRadHelper_exists_prime' depends on axioms: [propext, Classical.choice, Quot.sound]
'prime_radical_le_upper_nilradical_le_jacobson' depends on axioms: [propext, Classical.choice, Quot.sound]
'nil_ideal_not_nilpotent' depends on axioms: [propext, Classical.choice, Quot.sound]
'jacobson_not_nil_in_Z_localized_at_two' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: what is the prime radical of $`\mathbb{Z}/12`$, and what power of it is 0? The loop already runs `Zn(12)`. Answer: primes $`(3)`$ and $`(2)`$, radical $`(6)`$, and its square is 0.
> - Guess first: does $`\mathbb{Z}/30`$, with 30 = 2 × 3 × 5, have any nonzero nilpotent? Answer: no. Three primes, radical $`(0)`$, and 1 nilpotent element, the 0.
> - Guess first: how many times must $`x_2 + x_5`$ be multiplied by itself to reach 0? Answer: 6. The bound is $`1 + 4 + 1 = 6`$, and $`f^5 = 5\, x_2 x_5^4`$.
> - Guess first: in `radicals`, replace the $`aRb`$ test by the elementwise one. Answer: $`M_2(\mathbb{F}_3)`$ loses its only prime, the "radical" becomes all 81 elements, and an assert fails.

---

## The usual mistake

> [!warning]
> **Calling a nil ideal nilpotent.** Nil lets each element of the ideal have its own power that reaches 0; nilpotent asks for one power of the ideal that kills every product at once. In $`\mathbb{Q}[x_2, x_3, \dots]/(x_n^n)`$ every element of $`I`$ dies ($`x_2 + x_3 + x_4`$ at its 7th power), but $`I^9`$ still holds $`x_{10}^9`$, and no power of $`I`$ is 0.
>
> - **Taking the nilpotent elements as the radical**, the trap of [The Jacobson radical](07-jacobson-radical.md). In $`M_2(\mathbb{F}_3)`$ the 9 nilpotent matrices are not closed under addition: $`E_{12} + E_{21}`$ squares to the identity. The radical is 0.
> - **Calling the Jacobson radical nil.** In $`\mathbb{Z}_{(2)}`$, 2 is in $`J`$ and $`2^{10} = 1024`$.
> - **Testing primeness on elements.** $`M_2(\mathbb{F}_3)`$ then has 0 prime ideals, and the "overlap" is all 81 elements.
> - **Proving Köthe's statement with the two-sided argument.** Step 3 divides by an ideal. A left ideal gives no quotient ring, so the argument does not apply.

---

## Where you meet it in real life

- **Finite rings in coding theory.** Codes over $`\mathbb{Z}/8`$ use the chain $`R \supset (2) \supset (4) \supset 0`$: the radical $`(2)`$ and its powers sort a code into layers, and each layer is a vector space over $`\mathbb{Z}/2`$.
- **Algebras of upper triangular matrices.** Path algebras (algebras built from the arrows of a directed graph) and the house ring $`T`$ split as "semisimple part plus nilpotent radical", $`T/J = \mathbb{Q} \times \mathbb{Q}`$; this is how their modules are classified ([Semiperfect rings and projective covers](10-semiperfect-rings-and-projective-covers.md)).
- **Computer algebra.** Systems such as Singular and Macaulay2 compute the radical of a polynomial ideal, the commutative case of this card. Dividing it out removes the nilpotents, so each solution of a system is counted once.
- **Research on nil rings.** Köthe's question, posed in 1930, shapes the study of nil rings; its status is on [Two algebra questions](../../25-Frontier/05-Analysis%20and%20Dynamics/05-sofic-groups-and-kothe.md).

> **Say it back**
>
> A nil ideal has every element nilpotent; a nilpotent ideal has one power that kills every product. The prime radical is the overlap of the prime ideals, the upper nilradical is the largest nil ideal, and both lie inside the Jacobson radical. In $`\mathbb{Z}/8`$ all three are $`(2)`$, with $`(2)^3 = 0`$. In infinitely many letters with $`x_n^n = 0`$ a nil ideal is not nilpotent, and in $`\mathbb{Z}_{(2)}`$ the Jacobson radical is not nil. Köthe asked whether two nil left ideals add up to a nil one; Amitsur showed $`J(R[x]) = N[x]`$ for a nil ideal $`N`$.

---

## What this builds on

- [The Jacobson radical](07-jacobson-radical.md): $`J(R)`$ and its unit test, the ceiling of this card's chain, and the fact that $`J`$ is nilpotent in an Artinian ring.
- [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md): prime ideals of a noncommutative ring by the $`aRb`$ test, and the ideals of $`T`$ and $`M_2`$.
- [The spectrum of a ring](../06-Schemes%20and%20Modern%20Language/02-spectrum-of-a-ring-and-schemes.md): the commutative nilradical as the overlap of the primes, which this card splits in two.

## Where this goes next

- [Local rings and Krull-Schmidt](09-noncommutative-local-rings-and-krull-schmidt.md): the next card, where $`R/J(R)`$ is a division ring, as $`\mathbb{Z}_{(2)}`$ shows with $`J = 2\mathbb{Z}_{(2)}`$.
- [Semiperfect rings and projective covers](10-semiperfect-rings-and-projective-covers.md): lifting idempotents modulo $`J`$, which works modulo any nil ideal.
- [Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md): Levitzki's theorem that nil one-sided ideals of a left Noetherian ring are nilpotent, so the two nilradicals agree there.
- [Ore localisation and Goldie's theorem](12-ore-localisation-and-goldies-theorem.md): semiprime rings, those with prime radical 0, and their rings of fractions.
- [Two algebra questions](../../25-Frontier/05-Analysis%20and%20Dynamics/05-sofic-groups-and-kothe.md): Köthe's question in its matrix form, with its status as of 2026.
- [Kaplansky's and Posner's theorems](15-kaplansky-and-posner-theorems-for-pi-rings.md): a primitive ring with a polynomial identity of degree d is a central simple algebra of dimension at most (d/2)^2 over its centre, and a prime PI ring has one as its ring of fractions.

The question this card leaves open: is every nil left ideal inside the largest nil two-sided ideal, so that the upper nilradical sees all nil one-sided ideals?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Graduate Texts in Mathematics 131. Springer, 2001. [doi:10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Chapter 4, "Prime and Primitive Rings": the prime radical, Levitzki's strongly nilpotent elements, the upper nilradical and Köthe's conjecture; chapter 2 for Amitsur's theorem on $`J(R[x])`$.
- Köthe, Gottfried. "Die Struktur der Ringe, deren Restklassenring nach dem Radikal vollständig reduzibel ist." *Mathematische Zeitschrift* 32 (1930), 161–186. [doi:10.1007/BF01194626](https://doi.org/10.1007/BF01194626). The paper that raises the question.
- Amitsur, S. A. "Radicals of polynomial rings." *Canadian Journal of Mathematics* 8 (1956), 355–361. [doi:10.4153/CJM-1956-040-9](https://doi.org/10.4153/CJM-1956-040-9). The theorem $`J(R[x]) = N[x]`$ with $`N`$ nil.
- Krempa, Jan. "Logical connections between some open problems concerning nil rings." *Fundamenta Mathematicae* 76 (1972), 121–130. [doi:10.4064/fm-76-2-121-130](https://doi.org/10.4064/fm-76-2-121-130). The equivalent forms of Köthe's question, including $`M_2(N)`$ and $`N[x]`$.
- Smoktunowicz, Agata. "Polynomial rings over nil rings need not be nil." *Journal of Algebra* 233 (2000), 427–436. [doi:10.1006/jabr.2000.8451](https://doi.org/10.1006/jabr.2000.8451). The nil ring whose polynomial ring is not nil.
