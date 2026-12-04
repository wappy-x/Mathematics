# Octonions: doubling the quaternions gives an 8-dimensional real algebra with division that is alternative but not associative

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Octonions

---

## General Overview

Take seven new square roots of −1 and call them $`e_1, \dots, e_7`$. Multiply them by one rule: $`e_1 e_2 = e_4`$, and shift every label by one, so $`e_2 e_3 = e_5`$, $`e_3 e_4 = e_6`$, and so on, counting past 7 back to 1. Within each such triple, $`ab = c`$ also gives $`bc = a`$ and $`ca = b`$, and swapping two units flips the sign, so $`e_2 e_1 = -e_4`$. Add the ordinary number 1, and every number of the form $`x = x_0 + x_1 e_1 + \dots + x_7 e_7`$ is an **octonion**: eight real coefficients, multiplied term by term with that rule. They are the entries of the shelf's house example at its largest: 3-by-3 Hermitian matrices (each equal to its own conjugate transpose) with octonion entries make the 27-dimensional Albert algebra.

Now multiply three units two ways. $`(e_1 e_2) e_3 = e_4 e_3 = -e_6`$, but $`e_1 (e_2 e_3) = e_1 e_5 = +e_6`$. The brackets change the answer. Octonions are **not associative**: the grouping of a product matters.

Yet a weaker rule survives. Take $`x = 1 + e_1 + 2e_2`$ and $`y = e_3`$. Both $`x(xy)`$ and $`(xx)y`$ come out at exactly $`-4e_3 + 4e_5 + 2e_7`$. Any product that uses only two letters can be regrouped freely. That is enough to divide: the equation $`x z = e_3`$ has the single answer $`z = (e_3 - 2e_5 - e_7)/6`$, and the 6 is the squared length of $`x`$.

The octonions are the last number system with that property: lengths multiply, and every nonzero number can be divided by. They are built by one recipe, the **Cayley-Dickson doubling**, which makes the complex numbers from the reals, the quaternions from the complex numbers, and the octonions from the quaternions.

**Doubling the quaternions gives the octonions, an 8-dimensional real algebra (eight real coordinates, with a multiplication) in which the length of a product is the product of the lengths and any two elements multiply associatively, so every nonzero octonion has an inverse, although three elements in general do not associate.**

**What kind of fact this is:** theorems. The length rule, the two alternative laws and the inverse formula are proved on this card in Why it works. The Moufang identities and Artin's theorem are stated with a named source and tested by the code on 100 random triples.

### The picture: the seven units on seven lines

<p align="center"><img src="../figures/octonions-and-alternative-algebras.svg" alt="The Fano plane: seven points e1 to e7 on a triangle, its three medians and its inscribed circle, with arrows giving the order of each multiplication" width="420"></p>

The diagram is the **Fano plane**: seven points and seven lines, each line holding three points. It is schematic, not to scale. Each line is one multiplication rule. Read along the arrows: if the line runs $`a \to b \to c`$, then $`ab = c`$, $`bc = a`$ and $`ca = b`$. Going against the arrows flips the sign, so $`ba = -c`$. The circle is the line $`e_1 \to e_2 \to e_4`$.

---

## The formula

An **algebra** here is a set of vectors with a multiplication that is linear in each factor (doubling one factor doubles the product). Start from an algebra $`A`$ with a **conjugate** $`\bar a`$: for a real number $`\bar a = a`$; for a complex number or a quaternion, the imaginary signs flip ([Rotation group](../06-Lie%20Groups/04-rotations-so3-and-quaternions.md)). The doubled algebra holds pairs $`(a, b)`$ of elements of $`A`$, multiplied by

```math
(a, b)\,(c, d) = \big(ac - \bar d\, b,\ \ da + b\,\bar c\big), \qquad \overline{(a, b)} = (\bar a, -b)
```

**Read it aloud:** the first part of the product is a c minus d-bar b; the second part is d a plus b c-bar; and the conjugate of a pair conjugates the first part and negates the second.

Three doublings of the real numbers $`\mathbb{R}`$ give the complex numbers $`\mathbb{C}`$, the quaternions $`\mathbb{H}`$ and the octonions $`\mathbb{O}`$, of dimensions 2, 4 and 8. In $`\mathbb{O}`$ the **squared length** is the sum of the squares of the eight coefficients, and three laws hold:

```math
x(xy) = (xx)y, \qquad (yx)x = y(xx), \qquad \lvert xy \rvert^2 = \lvert x \rvert^2\,\lvert y \rvert^2
```

**Read it aloud:** x times x-y equals x-x times y; y-x times x equals y times x-x; and the squared length of a product is the product of the squared lengths.

The first two are the **alternative laws**, and an algebra that obeys them is **alternative**. From them comes division:

```math
x^{-1} = \frac{\bar x}{\lvert x \rvert^2}, \qquad x z = y \iff z = \frac{\bar x\, y}{\lvert x \rvert^2}
```

**Read it aloud:** the inverse of x is its conjugate divided by its squared length, and the equation x z = y is solved by z equals x-bar y over the squared length of x.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathbb{R}, \mathbb{C}, \mathbb{H}, \mathbb{O}`$ | real numbers, complex numbers, quaternions, octonions; each the double of the one before | $`\mathbb{O}`$, dimension 8 | one more doubling gives dimension 16 and loses the alternative laws |
| $`A`$; $`(a, b)`$; $`a, b, c, d`$ | the algebra being doubled ($`\mathbb{R}`$, $`\mathbb{C}`$ or $`\mathbb{H}`$); an element of the doubled algebra as a pair of old elements; the four old elements in one product | an octonion is a pair of quaternions | — |
| $`\bar x`$ | conjugate: the real part kept, every imaginary sign flipped | $`\bar x = 1 - e_1 - 2e_2`$ | — |
| $`e_0 = 1`$; $`e_1, \dots, e_7`$; label $`i`$ | the real unit; the seven imaginary units; a label from 1 to 7, counted round (here $`i`$ is not $`\sqrt{-1}`$) | $`e_i e_{i+1} = e_{i+3}`$: $`e_1 e_2 = e_4`$ | — |
| $`u_0, \dots, u_{15}`$ | the doubling's own units, numbered by position in the list of coefficients | $`e_3 = u_4`$, $`e_6 = -u_7`$ | — |
| $`x, y`$ | the two octonions of the example | $`x = 1 + e_1 + 2e_2`$, $`y = e_3`$ | — |
| $`\lvert x \rvert^2`$ | squared length: the sum of the squares of the eight coefficients | $`1 + 1 + 4 = 6`$ | the inverse shrinks by the same factor |
| $`\mathrm{Re}(x)`$ | real part: the coefficient of 1 | 1 | — |
| $`[x, y, z]`$ | the **associator** $`(xy)z - x(yz)`$: how far a grouping matters | $`[e_1, e_2, e_3] = -e_6 - e_6 = -2e_6`$ | zero for every triple means associative |
| $`x^{-1}`$, $`z`$ | the inverse of $`x`$; the solution of $`x z = y`$ | $`z = (e_3 - 2e_5 - e_7)/6`$ | — |
| $`w`$ | the product $`u_1 u_2`$ when the doubling drops its conjugates | $`w w = +1`$ | — |

### When it holds

- **The algebra being doubled must be associative.** Doubling $`\mathbb{H}`$ keeps the length rule, because $`\mathbb{H}`$ is associative. Doubling $`\mathbb{O}`$ gives the 16-dimensional **sedenions**, where $`x = u_1 + u_{10}`$ and $`y = u_4`$ give $`x(xy) - (xx)y = -2u_{15}`$.
- **The conjugates must sit where the rule puts them.** Without them, $`w = u_1 u_2`$ has $`ww = +1`$, and $`(1 + w)(1 - w) = 0`$: two elements of squared length 2 multiply to zero, so nothing can be divided.
- **Division keeps its side.** $`z = \bar x y / 6`$ solves $`xz = e_3`$. The mirror choice $`y\bar x/6`$ gives $`x(6z) = -4e_3 + 4e_5 + 2e_7`$, not $`6e_3`$.
- **Free regrouping needs at most two letters.** With $`x`$, $`e_3`$ and $`e_4`$, cancelling $`x`$ fails: $`\bar x((x e_3)e_4) = 2e_5 - 4e_6 - 4e_7`$, while $`6\,e_3 e_4 = 6e_6`$.

---

## Why it works

### Step 0: each doubling spends one property

The recipe makes a new number out of two old ones, and places the conjugates so that the length survives. Each step pays for its new dimensions by giving something up.

| Doubling | Dimension | Lost at this step | Still true |
| --- | ---: | --- | --- |
| $`\mathbb{R} \to \mathbb{C}`$ | 2 | every number equal to its conjugate | commutative, associative |
| $`\mathbb{C} \to \mathbb{H}`$ | 4 | commutative: $`ab = ba`$ | associative |
| $`\mathbb{H} \to \mathbb{O}`$ | 8 | associative | alternative, length rule, division |
| $`\mathbb{O} \to`$ sedenions | 16 | alternative, length rule, division | — |

One mechanism runs through the table. The length rule and the alternative laws for the double need the old algebra to be associative. Quaternions are, so octonions keep both. Octonions are not, so the next doubling loses both.

### Step 1: the recipe rebuilds what is known

For real $`a, b, c, d`$ the rule gives $`(a, b)(c, d) = (ac - db, da + bc)`$. That is $`(a + b\sqrt{-1})(c + d\sqrt{-1})`$, so one doubling of $`\mathbb{R}`$ is $`\mathbb{C}`$.

One more doubling gives $`\mathbb{H}`$. Its units multiply as the quaternion units $`i, j, k`$, with $`u_1 u_2 = u_3`$. The code then tests each level on 100 random triples of whole-number elements, with coefficients from −3 to 3. It counts how often each law fails:

| Algebra | Dimension | Commutative fails | Associative fails | Alternative fails | Length rule fails | Moufang fails | Artin fails |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $`\mathbb{C}`$ | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| $`\mathbb{H}`$ | 4 | 99 | 0 | 0 | 0 | 0 | 0 |
| $`\mathbb{O}`$ | 8 | 100 | 100 | 0 | 0 | 0 | 0 |
| sedenions | 16 | 100 | 100 | 100 | 100 | 100 | 100 |

The zeros in the octonion row are exact: every product is computed in whole numbers, with no rounding. The sedenion row is why this card stops at 8. [Hurwitz's theorem](07-hurwitz-theorem-normed-division-algebras.md) proves that only dimensions 1, 2, 4 and 8 keep the length rule.

### Step 2: every element times its conjugate is its squared length

For a pair, $`(a, b)\,\overline{(a, b)} = (a, b)(\bar a, -b)`$. The rule gives a first part $`a\bar a + \bar b b = \lvert a \rvert^2 + \lvert b \rvert^2`$ and a second part $`-ba + ba = 0`$. So

```math
x\,\bar x = \lvert x \rvert^2, \qquad x + \bar x = 2\,\mathrm{Re}(x)
```

Both are real numbers, and a real number commutes and associates with everything. For the example, $`x\bar x = 6`$. This works at every level, sedenions included.

### Step 3: the length rule survives one doubling of an associative algebra

Expand $`\lvert (a,b)(c,d) \rvert^2 = \lvert ac - \bar d b \rvert^2 + \lvert da + b\bar c \rvert^2`$. Four squared terms give $`(\lvert a\rvert^2 + \lvert b\rvert^2)(\lvert c\rvert^2 + \lvert d\rvert^2)`$, the answer wanted. Two cross terms are left, and they cancel exactly when the old algebra is associative.

<details>
<summary>Detailed proof: the cross terms cancel</summary>

Suppose $`A`$ is associative, its length rule holds, and its conjugate reverses products: $`\overline{pq} = \bar q\,\bar p`$. All three hold in $`\mathbb{R}`$, $`\mathbb{C}`$ and $`\mathbb{H}`$. Write $`\langle p, q\rangle = \mathrm{Re}(p\,\bar q)`$ for the dot product of coefficients, so $`\lvert p \pm q\rvert^2 = \lvert p\rvert^2 + \lvert q\rvert^2 \pm 2\langle p, q\rangle`$.

$`\displaystyle \lvert ac - \bar d b\rvert^2 = \lvert a\rvert^2\lvert c\rvert^2 + \lvert d\rvert^2\lvert b\rvert^2 - 2\,\mathrm{Re}\big(ac\,\bar b\, d\big)`$

$`\displaystyle \lvert da + b\bar c\rvert^2 = \lvert d\rvert^2\lvert a\rvert^2 + \lvert b\rvert^2\lvert c\rvert^2 + 2\,\mathrm{Re}\big(d\,ac\,\bar b\big)`$

Here $`\overline{\bar d b} = \bar b d`$ and $`\overline{b\bar c} = c\bar b`$. Put $`p = ac\bar b`$, one element because $`A`$ is associative. The real part of a product does not depend on the order, $`\mathrm{Re}(pd) = \mathrm{Re}(dp)`$, so the two cross terms cancel. The sum is

$`\displaystyle \big(\lvert a\rvert^2 + \lvert b\rvert^2\big)\big(\lvert c\rvert^2 + \lvert d\rvert^2\big) = \lvert (a,b)\rvert^2\,\lvert (c,d)\rvert^2`$

If $`A`$ is the octonions, $`ac\bar b`$ has two different groupings, the cross terms no longer match, and the length rule fails, as the sedenion row shows.

</details>

### Step 4: the alternative laws, from the associativity one level down

Write $`x = (a, b)`$ and $`y = (c, d)`$ with $`a, b, c, d`$ quaternions. Expand both $`x(xy)`$ and $`(xx)y`$ with the doubling rule. Every quaternion product can be regrouped, and $`a + \bar a`$ and $`\lvert b\rvert^2`$ are real. The two sides then agree term by term.

<details>
<summary>Detailed proof: the left alternative law for the double of an associative algebra</summary>

Put $`t = a + \bar a`$ and $`n = \lvert b\rvert^2 = \bar b b`$, both real. First square $`x`$:

$`\displaystyle xx = (aa - \bar b b,\ ba + b\bar a) = (a^2 - n,\ t\,b)`$

Then multiply by $`y = (c, d)`$:

$`\displaystyle (xx)y = \big((a^2 - n)c - t\,\bar d b,\ \ d(a^2 - n) + t\,b\bar c\big)`$

Now the other grouping. First $`xy = (ac - \bar d b,\ da + b\bar c)`$. Then $`a`$ times its first part, minus the conjugate of its second part times $`b`$, gives

$`\displaystyle a(ac - \bar d b) - (\bar a\bar d + c\bar b)\,b = a^2 c - (a + \bar a)\,\bar d b - c\,\bar b b = (a^2 - n)c - t\,\bar d b`$

The second part of $`x(xy)`$ is

$`\displaystyle (da + b\bar c)\,a + b\,(\bar c\bar a - \bar b d) = d a^2 + b\bar c\,(a + \bar a) - \bar b b\, d = d(a^2 - n) + t\,b\bar c`$

Both parts match $`(xx)y`$. Each equality regrouped a product of three quaternions, which is where associativity of $`\mathbb{H}`$ is used. The right law $`(yx)x = y(xx)`$ follows the same way, and the code checks both.

</details>

The worked example shows it: $`x(xy) = (xx)y = -4e_3 + 4e_5 + 2e_7`$, and $`(yx)x = y(xx) = -4e_3 - 4e_5 - 2e_7`$.

### Step 5: the Fano rule is the same algebra, relabelled

The doubling numbers its units by position, $`u_0`$ to $`u_7`$. Its own table reads $`u_1 u_2 = u_3`$. The Fano rule reads $`e_1 e_2 = e_4`$. Both describe one algebra, with different names.

To match them, send $`e_1, e_2, e_3`$ to $`u_1, u_2, u_4`$. The rule then fixes the rest: $`e_4 = e_1 e_2`$, $`e_5 = e_2 e_3`$, $`e_6 = e_3 e_4`$, $`e_7 = e_4 e_5`$. The code finds

```math
e_4 = u_3, \quad e_5 = u_6, \quad e_6 = -u_7, \quad e_7 = u_5
```

and then checks all 64 products of two units in both tables: 64 of 64 agree. So every fact proved for the doubling holds for the Fano rule, which this card uses from here on. It is the same rule as the card on the six-sphere, named under Where this goes next.

### Step 6: how badly associativity fails, and Artin's theorem

Among the $`7^3 = 343`$ ordered triples of imaginary units, 175 associate and 168 regroup with a sign flip. A count from the Fano plane predicts this.

- **Repeated units:** $`343 - 7 \cdot 6 \cdot 5 = 133`$ triples repeat a unit, and the alternative laws make each one associate.
- **One line:** $`7 \cdot 6 = 42`$ triples of distinct units lie on one line. Those three units form a copy of $`\mathbb{H}`$, which is associative.
- **The rest:** 168 triples span more than one quaternion copy, and each gives $`(ab)c = -a(bc)`$.

The code counts all 343 triples one by one and gets 175, the same as $`133 + 42`$ from the lines.

The alternative laws say the associator $`[x, y, z] = (xy)z - x(yz)`$ is zero when two of its entries are equal. Since it is linear in each entry, it then changes sign when any two entries swap. **Artin's theorem** goes further: any two octonions generate an associative subalgebra (the smallest set holding them that is closed under sums, products and real multiples). Its proof is longer and is not given here; the first source below states it and points to the full proof. This card uses the statement. The code tests it on the associator $`[xy,\ yx,\ x]`$, whose three entries are all built from $`x`$ and $`y`$: it is zero in all 100 random octonion samples and nonzero in all 100 sedenion ones.

The **Moufang identities** are three four-fold laws that every alternative algebra obeys:

```math
z(x(zy)) = ((zx)z)y, \qquad x(z(yz)) = ((xz)y)z, \qquad (zx)(yz) = (z(xy))z
```

**Read it aloud:** in each, z appears twice, and the two groupings agree although three different octonions are involved. They are the weak associativity that survives in $`\mathbb{O}`$; the code finds 0 failures in 100 random triples, and 100 in the sedenions.

### Step 7: division

Use Step 2 to write $`\bar x = 2\,\mathrm{Re}(x) - x`$. Real numbers pass through any bracket, so the left alternative law gives

```math
x(\bar x\, y) = 2\,\mathrm{Re}(x)\, xy - x(xy) = \big(2\,\mathrm{Re}(x)\,x - xx\big)\,y = (x\bar x)\,y = \lvert x\rvert^2\, y
```

**Read it aloud:** x times x-bar y is the squared length of x times y.

So $`z = \bar x y / \lvert x\rvert^2`$ solves $`xz = y`$. It is the only solution: if $`xz = 0`$ then $`\lvert x\rvert^2\lvert z\rvert^2 = 0`$ by the length rule, so $`z = 0`$ whenever $`x \ne 0`$.

The code reaches $`z`$ a second way, with no conjugates. It writes $`xz = e_3`$ as eight linear equations in the eight coefficients of $`z`$ and solves them by elimination. Both roads give $`6z = e_3 - 2e_5 - e_7`$.

---

## Worked numbers, by hand

The example $`x = 1 + e_1 + 2e_2`$, $`y = e_3`$. The unit products used, read off the picture: $`e_1 e_3 = e_7`$, $`e_2 e_3 = e_5`$, $`e_1 e_5 = e_6`$, $`e_1 e_7 = -e_3`$, $`e_2 e_5 = -e_3`$, $`e_2 e_7 = -e_6`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`xy`$ | $`e_3 + e_1e_3 + 2e_2e_3`$ | $`e_3 + 2e_5 + e_7`$ |
| $`xx`$ | $`1 + 2e_1 + 4e_2 + e_1e_1 + 4e_2e_2 + 2(e_1e_2 + e_2e_1)`$ $`= 1 - 1 - 4 + 2e_1 + 4e_2 + 0`$ | $`-4 + 2e_1 + 4e_2`$ |
| $`1 \cdot xy`$ | copy | $`e_3 + 2e_5 + e_7`$ |
| $`e_1 \cdot xy`$ | $`e_1e_3 + 2e_1e_5 + e_1e_7`$ | $`e_7 + 2e_6 - e_3`$ |
| $`2e_2 \cdot xy`$ | $`2e_2e_3 + 4e_2e_5 + 2e_2e_7`$ | $`2e_5 - 4e_3 - 2e_6`$ |
| $`x(xy)`$ | sum of the three rows above | $`-4e_3 + 4e_5 + 2e_7`$ |
| $`(xx)y`$ | $`-4e_3 + 2e_1e_3 + 4e_2e_3`$ | $`-4e_3 + 4e_5 + 2e_7`$ |
| $`\lvert x\rvert^2`$ | $`1^2 + 1^2 + 2^2`$ | 6 |
| $`6z = \bar x y`$ | $`e_3 - e_1e_3 - 2e_2e_3`$ | $`e_3 - 2e_5 - e_7`$ |
| check $`x(6z)`$ | by Step 7 | $`6e_3`$ |
| answer | divide by 6 | $`\mathbf{z = (e_3 - 2e_5 - e_7)/6}`$ |

The two groupings agree to the last coefficient, and the inverse undoes $`x`$ exactly, although the same units regroup with a sign flip in $`(e_1e_2)e_3`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Regroup three different units | $`(e_1e_2)e_3 = -e_6`$ against $`e_1(e_2e_3) = e_6`$ | $`e_1, e_2, e_3`$ do not lie on one line, so they span more than one quaternion copy |
| Divide on the wrong side: $`6z = y\bar x`$ | $`6z = e_3 + 2e_5 + e_7`$, and $`x(6z) = -4e_3 + 4e_5 + 2e_7`$, not $`6e_3`$ | octonions do not commute; the inverse must sit next to $`x`$ |
| Cancel $`x`$ past a third element | $`\bar x((xe_3)e_4) = 2e_5 - 4e_6 - 4e_7`$, not $`6\,e_3e_4 = 6e_6`$ | Artin's theorem covers two elements; $`x, e_3, e_4`$ are three |
| Double without the conjugates | $`ww = +1`$ and $`(1 + w)(1 - w) = 0`$; squared lengths $`2 \cdot 2 = 4`$ become 0 | the length rule is lost already at dimension 4, and nonzero elements multiply to zero |
| Double the octonions once more | $`x = u_1 + u_{10}`$, $`y = u_4`$: $`x(xy) - (xx)y = -2u_{15}`$ | the doubled algebra was not associative, so Step 4 fails |

---

## Code, from first principles, and it actually runs

The code writes the doubling as a recursive function on lists of whole numbers, so every result is exact. It builds the four algebras and counts law failures on random triples from a written-out generator, SplitMix64 with seed 20261130. Then it takes **three independent roads**. The Fano table is checked against the doubling on all 64 unit products and on the example. The solution of $`xz = e_3`$ comes from the conjugate formula and, separately, from Gauss-Jordan elimination on the eight linear equations. The 175 associating unit triples are counted one by one and against the Fano-line count. Last, it prints every row of What breaks and the figure's coordinates.

### Python

```python
# Octonions: doubling the quaternions gives an 8-dimensional real algebra with division that is
# alternative but not associative -- the check behind the card.  Standard library only, integers only.
# An element of the n-th doubling is a list of 2^n integers, on the doubling's own units u0..u(2^n - 1).
# Doubling rule: (a, b)(c, d) = (ac - d'b, da + bc'), where ' is the conjugate.  The octonion units e1..e7
# follow the Fano rule e_i e_(i+1) = e_(i+3), indices mod 7.  Roads: the doubling against the Fano table;
# the inverse from the conjugate against Gauss-Jordan elimination; associating unit triples counted one
# by one against a count from the seven Fano lines.
import math
def add(x, y): return [p + q for p, q in zip(x, y)]
def sub(x, y): return [p - q for p, q in zip(x, y)]
def conj(x): return [x[0]] + [-v for v in x[1:]]
def norm(x): return sum(v * v for v in x)
def mul(x, y, naive=False):                 # the Cayley-Dickson doubling, applied recursively
    if len(x) == 1: return [x[0] * y[0]]
    h = len(x) // 2
    a, b, c, d = x[:h], x[h:], y[:h], y[h:]
    if naive: return sub(mul(a, c, True), mul(d, b, True)) + add(mul(d, a, True), mul(b, c, True))
    return sub(mul(a, c), mul(conj(d), b)) + add(mul(d, a), mul(b, conj(c)))
def unit(k, n=8): return [int(i == k) for i in range(n)]
LINES = [(i, i % 7 + 1, (i + 2) % 7 + 1) for i in range(1, 8)]   # (1,2,4), (2,3,5), ..., (7,1,3)
T = {}
for i in range(8):
    T[(0, i)] = T[(i, 0)] = (1, i)
    if i: T[(i, i)] = (-1, 0)
for a, b, c in LINES:
    for p, q, r in ((a, b, c), (b, c, a), (c, a, b)):
        T[(p, q)], T[(q, p)] = (1, r), (-1, r)
def fmul(x, y):                             # product straight from the Fano table
    z = [0] * 8
    for i in range(8):
        for j in range(8):
            s, k = T[(i, j)]
            z[k] += s * x[i] * y[j]
    return z
def fmt(v, e="e"):
    out = ""
    for k, c in enumerate(v):
        if c == 0: continue
        mag = str(abs(c)) if abs(c) != 1 or k == 0 else ""
        out += (" - " if c < 0 else " + ") if out else ("-" if c < 0 else "")
        out += mag + ("" if k == 0 else e + str(k))
    return out or "0"
def assoc(x, y, z, m=mul): return sub(m(m(x, y), z), m(x, m(y, z)))
seed = 20261130
def rnd():                                  # SplitMix64, mapped to an integer from -3 to 3
    global seed
    seed = (seed + 0x9E3779B97F4A7C15) % 2**64
    z = seed
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) % 2**64
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) % 2**64
    return (z ^ (z >> 31)) % 7 - 3
print("1. The doubling, level by level: failures in 100 random triples")
print("algebra,dim,commutative,associative,alternative,norm,moufang,artin")
fails = {}
for name, n in (("C", 2), ("H", 4), ("O", 8), ("S", 16)):
    f = [0, 0, 0, 0, 0, 0]
    for t in range(100):
        x, y, z = [rnd() for _ in range(n)], [rnd() for _ in range(n)], [rnd() for _ in range(n)]
        f[0] += mul(x, y) != mul(y, x)
        f[1] += any(assoc(x, y, z))
        f[2] += any(assoc(x, x, y)) or any(assoc(y, x, x))
        f[3] += norm(mul(x, y)) != norm(x) * norm(y)
        f[4] += (mul(z, mul(x, mul(z, y))) != mul(mul(mul(z, x), z), y) or mul(x, mul(z, mul(y, z))) !=
                 mul(mul(mul(x, z), y), z) or mul(mul(z, x), mul(y, z)) != mul(mul(z, mul(x, y)), z))
        f[5] += any(assoc(mul(x, y), mul(y, x), x))   # Artin: words in x and y alone associate
    fails[name] = f
    print("%s,%d,%d,%d,%d,%d,%d,%d" % (name, n, *f))
assert fails["H"][1] == 0 and fails["H"][0] > 0, "quaternions must be associative, not commutative"
assert fails["O"][1] > 0 and fails["O"][2:] == [0, 0, 0, 0], "octonions: not associative, but alternative"
assert fails["S"][2] > 0 and fails["S"][3] > 0 and fails["S"][5] > 0, "one more doubling loses the alternative law"
print("2. The Fano table against the doubling")
f = [unit(0), unit(1), unit(2), unit(4)]    # e1, e2, e3 sent to the doubling's u1, u2, u4
f.append(mul(f[1], f[2])); f.append(mul(f[2], f[3])); f.append(mul(f[3], f[4])); f.append(mul(f[4], f[5]))
def phi(v): return [sum(v[k] * f[k][i] for k in range(8)) for i in range(8)]
def back(w): return [sum(w[i] * f[k][i] for i in range(8)) for k in range(8)]   # f is a signed permutation
agree = sum(phi(fmul(unit(i), unit(j))) == mul(f[i], f[j]) for i in range(8) for j in range(8))
print("Fano units on the doubling's units:", ", ".join("e%d=%s" % (k, fmt(f[k], "u")) for k in range(1, 8)))
print("unit products agreeing: %d of 64" % agree)
assert agree == 64, "the Fano table is the doubled quaternions, relabelled"
print("doubling's own labels: u1 u2 =", fmt(mul(unit(1), unit(2)), "u"))
e = [unit(k) for k in range(8)]
L, R = fmul(fmul(e[1], e[2]), e[3]), fmul(e[1], fmul(e[2], e[3]))
print("(e1 e2) e3 =", fmt(L), "; e1 (e2 e3) =", fmt(R))
assert L == [0, 0, 0, 0, 0, 0, -1, 0] and R == [-v for v in L]
same = sum(not any(assoc(e[i], e[j], e[k], fmul)) for i in range(1, 8) for j in range(1, 8) for k in range(1, 8))
print("unit triples that associate: %d of 343; regroup with a sign flip: %d" % (same, 343 - same))
print("by the Fano lines: %d with a repeated unit + %d on one line = %d" % (343 - 210, 6 * len(LINES), 133 + 6 * len(LINES)))
assert same == 343 - 7 * 6 * 5 + 6 * len(LINES), "repeats, plus distinct triples on one Fano line"
print("3. The example x = 1 + e1 + 2e2, y = e3")
x, y = [1, 1, 2, 0, 0, 0, 0, 0], e[3]
xy, xx = fmul(x, y), fmul(x, x)
print("x y =", fmt(xy), "; x x =", fmt(xx))
print("x (x y) =", fmt(fmul(x, xy)), "; (x x) y =", fmt(fmul(xx, y)))
print("(y x) x =", fmt(fmul(fmul(y, x), x)), "; y (x x) =", fmt(fmul(y, xx)))
assert fmul(x, xy) == fmul(xx, y) and fmul(fmul(y, x), x) == fmul(y, xx)
print("x (x y) through the doubling =", fmt(back(mul(phi(x), mul(phi(x), phi(y))))))
assert back(mul(phi(x), mul(phi(x), phi(y)))) == fmul(x, xy)
print("|x|^2 = %d ; x xbar = %s" % (norm(x), fmt(fmul(x, conj(x)))))
z6 = fmul(conj(x), y)                        # z = x^-1 y = xbar y / |x|^2, held as 6 z
print("6 z = xbar y =", fmt(z6), "; x (6 z) =", fmt(fmul(x, z6)))
assert fmul(x, z6) == [norm(x) * v for v in y]
M = [[fmul(x, e[j])[i] for j in range(8)] + [y[i]] for i in range(8)]   # solve x z = y by elimination
for c in range(8):
    p = next(r for r in range(c, 8) if M[r][c]); M[c], M[p] = M[p], M[c]
    for r in range(8):
        if r != c and M[r][c]:
            M[r] = [M[c][c] * a - M[r][c] * b for a, b in zip(M[r], M[c])]
            g = 0
            for a in M[r]: g = math.gcd(g, abs(a))
            M[r] = [a // g for a in M[r]]
assert all(6 * M[i][8] % M[i][i] == 0 for i in range(8))
ge = [6 * M[i][8] // M[i][i] for i in range(8)]
print("6 z by Gauss-Jordan =", fmt(ge))
assert ge == z6, "elimination agrees with the conjugate formula"
print("4. What breaks")
w6 = fmul(y, conj(x))
print("wrong side, 6 z = y xbar:", fmt(w6), "; x (6 z) =", fmt(fmul(x, w6)))
t = fmul(conj(x), fmul(fmul(x, y), e[4]))
print("cancel x past a third unit: xbar((x e3) e4) = %s ; 6 e3 e4 = %s" % (fmt(t), fmt([6 * v for v in fmul(y, e[4])])))
assert t != [6 * v for v in fmul(y, e[4])]
w = mul(unit(1, 4), unit(2, 4), True)
p, q = add(unit(0, 4), w), sub(unit(0, 4), w)
print("no conjugates: w = u1 u2 =", fmt(w, "u"), "; w w =", fmt(mul(w, w, True), "u"),
      "; (1 + w)(1 - w) =", fmt(mul(p, q, True), "u"), "; norms", norm(p) * norm(q), "vs", norm(mul(p, q, True)))
hit = next((a, b, c) for a in range(1, 16) for b in range(a + 1, 16) for c in range(1, 16)
           if any(assoc(add(unit(a, 16), unit(b, 16)), add(unit(a, 16), unit(b, 16)), unit(c, 16))))
xs = add(unit(hit[0], 16), unit(hit[1], 16))
print("sedenions: x = u%d + u%d, y = u%d: x(xy) - (xx)y =" % hit, fmt([-v for v in assoc(xs, xs, unit(hit[2], 16))], "u"))
s3 = math.sqrt(3)
print("figure,top,210.00,50.00,left,60.00,%.2f,right,360.00,%.2f,centre,210.00,%.2f,radius,%.2f"
      % (50 + 150 * s3, 50 + 150 * s3, 50 + 100 * s3, 50 * s3))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
1. The doubling, level by level: failures in 100 random triples
algebra,dim,commutative,associative,alternative,norm,moufang,artin
C,2,0,0,0,0,0,0
H,4,99,0,0,0,0,0
O,8,100,100,0,0,0,0
S,16,100,100,100,100,100,100
2. The Fano table against the doubling
Fano units on the doubling's units: e1=u1, e2=u2, e3=u4, e4=u3, e5=u6, e6=-u7, e7=u5
unit products agreeing: 64 of 64
doubling's own labels: u1 u2 = u3
(e1 e2) e3 = -e6 ; e1 (e2 e3) = e6
unit triples that associate: 175 of 343; regroup with a sign flip: 168
by the Fano lines: 133 with a repeated unit + 42 on one line = 175
3. The example x = 1 + e1 + 2e2, y = e3
x y = e3 + 2e5 + e7 ; x x = -4 + 2e1 + 4e2
x (x y) = -4e3 + 4e5 + 2e7 ; (x x) y = -4e3 + 4e5 + 2e7
(y x) x = -4e3 - 4e5 - 2e7 ; y (x x) = -4e3 - 4e5 - 2e7
x (x y) through the doubling = -4e3 + 4e5 + 2e7
|x|^2 = 6 ; x xbar = 6
6 z = xbar y = e3 - 2e5 - e7 ; x (6 z) = 6e3
6 z by Gauss-Jordan = e3 - 2e5 - e7
4. What breaks
wrong side, 6 z = y xbar: e3 + 2e5 + e7 ; x (6 z) = -4e3 + 4e5 + 2e7
cancel x past a third unit: xbar((x e3) e4) = 2e5 - 4e6 - 4e7 ; 6 e3 e4 = 6e6
no conjugates: w = u1 u2 = u3 ; w w = 1 ; (1 + w)(1 - w) = 0 ; norms 4 vs 0
sedenions: x = u1 + u10, y = u4: x(xy) - (xx)y = -2u15
figure,top,210.00,50.00,left,60.00,309.81,right,360.00,309.81,centre,210.00,223.21,radius,86.60
ALL CHECKS PASS
```

### Rust

```rust
// Octonions: doubling the quaternions gives an 8-dimensional real algebra with division that is
// alternative but not associative -- the check behind the card.  Standard library only, integers only.
// An element of the n-th doubling is a list of 2^n integers, on the doubling's own units u0..u(2^n - 1).
// Doubling rule: (a, b)(c, d) = (ac - d'b, da + bc'), where ' is the conjugate.  The octonion units e1..e7
// follow the Fano rule e_i e_(i+1) = e_(i+3), indices mod 7.  Roads: the doubling against the Fano table;
// the inverse from the conjugate against Gauss-Jordan elimination; associating unit triples counted one
// by one against a count from the seven Fano lines.
type V = Vec<i64>;
fn add(x: &V, y: &V) -> V { x.iter().zip(y).map(|(p, q)| p + q).collect() }
fn sub(x: &V, y: &V) -> V { x.iter().zip(y).map(|(p, q)| p - q).collect() }
fn conj(x: &V) -> V { let mut z: V = x.iter().map(|v| -v).collect(); z[0] = x[0]; z }
fn norm(x: &V) -> i64 { x.iter().map(|v| v * v).sum() }
fn scale(k: i64, x: &V) -> V { x.iter().map(|v| k * v).collect() }
fn neg(x: &V) -> V { scale(-1, x) }
fn nz(x: &V) -> bool { x.iter().any(|&v| v != 0) }
fn mulg(x: &V, y: &V, naive: bool) -> V {   // the Cayley-Dickson doubling, applied recursively
    if x.len() == 1 { return vec![x[0] * y[0]]; }
    let h = x.len() / 2;
    let (a, b, c, d) = (x[..h].to_vec(), x[h..].to_vec(), y[..h].to_vec(), y[h..].to_vec());
    let (dc, cc) = if naive { (d.clone(), c.clone()) } else { (conj(&d), conj(&c)) };
    let mut lo = sub(&mulg(&a, &c, naive), &mulg(&dc, &b, naive));
    lo.extend(add(&mulg(&d, &a, naive), &mulg(&b, &cc, naive)));
    lo
}
fn mul(x: &V, y: &V) -> V { mulg(x, y, false) }
fn unit(k: usize, n: usize) -> V { (0..n).map(|i| (i == k) as i64).collect() }
fn table() -> [[(i64, usize); 8]; 8] {
    let mut t = [[(0i64, 0usize); 8]; 8];
    for i in 0..8 { t[0][i] = (1, i); t[i][0] = (1, i); if i > 0 { t[i][i] = (-1, 0); } }
    for i in 1..8usize {
        let (a, b, c) = (i, i % 7 + 1, (i + 2) % 7 + 1);   // (1,2,4), (2,3,5), ..., (7,1,3)
        for (p, q, r) in [(a, b, c), (b, c, a), (c, a, b)] { t[p][q] = (1, r); t[q][p] = (-1, r); }
    }
    t
}
fn fmul(t: &[[(i64, usize); 8]; 8], x: &V, y: &V) -> V {   // product straight from the Fano table
    let mut z = vec![0i64; 8];
    for i in 0..8 { for j in 0..8 { let (s, k) = t[i][j]; z[k] += s * x[i] * y[j]; } }
    z
}
fn fmt(v: &V, e: &str) -> String {
    let mut out = String::new();
    for (k, &c) in v.iter().enumerate() {
        if c == 0 { continue; }
        let mag = if c.abs() != 1 || k == 0 { c.abs().to_string() } else { String::new() };
        out += if out.is_empty() { if c < 0 { "-" } else { "" } } else if c < 0 { " - " } else { " + " };
        out += &mag;
        if k > 0 { out += &format!("{}{}", e, k); }
    }
    if out.is_empty() { "0".to_string() } else { out }
}
fn assoc(x: &V, y: &V, z: &V) -> V { sub(&mul(&mul(x, y), z), &mul(x, &mul(y, z))) }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a } else { gcd(b, a % b) } }
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> i64 {   // SplitMix64, mapped to an integer from -3 to 3
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % 7) as i64 - 3
    }
}
fn main() {
    let mut rng = Rng(20261130);
    println!("1. The doubling, level by level: failures in 100 random triples");
    println!("algebra,dim,commutative,associative,alternative,norm,moufang,artin");
    let mut fails = Vec::new();
    for (name, n) in [("C", 2usize), ("H", 4), ("O", 8), ("S", 16)] {
        let mut f = [0i64; 6];
        for _ in 0..100 {
            let mut v: Vec<V> = (0..3).map(|_| (0..n).map(|_| rng.next()).collect()).collect();
            let (z, y, x) = (v.pop().unwrap(), v.pop().unwrap(), v.pop().unwrap());
            f[0] += (mul(&x, &y) != mul(&y, &x)) as i64;
            f[1] += nz(&assoc(&x, &y, &z)) as i64;
            f[2] += (nz(&assoc(&x, &x, &y)) || nz(&assoc(&y, &x, &x))) as i64;
            f[3] += (norm(&mul(&x, &y)) != norm(&x) * norm(&y)) as i64;
            f[4] += (mul(&z, &mul(&x, &mul(&z, &y))) != mul(&mul(&mul(&z, &x), &z), &y)
                || mul(&x, &mul(&z, &mul(&y, &z))) != mul(&mul(&mul(&x, &z), &y), &z)
                || mul(&mul(&z, &x), &mul(&y, &z)) != mul(&mul(&z, &mul(&x, &y)), &z)) as i64;
            f[5] += nz(&assoc(&mul(&x, &y), &mul(&y, &x), &x)) as i64;   // Artin: words in x and y alone
        }
        println!("{},{},{},{},{},{},{},{}", name, n, f[0], f[1], f[2], f[3], f[4], f[5]);
        fails.push(f);
    }
    assert!(fails[1][1] == 0 && fails[1][0] > 0, "quaternions must be associative, not commutative");
    assert!(fails[2][1] > 0 && fails[2][2..] == [0, 0, 0, 0], "octonions: not associative, but alternative");
    assert!(fails[3][2] > 0 && fails[3][3] > 0 && fails[3][5] > 0, "one more doubling loses the alternative law");
    println!("2. The Fano table against the doubling");
    let t = table();
    let mut f = vec![unit(0, 8), unit(1, 8), unit(2, 8), unit(4, 8)];   // e1, e2, e3 sent to u1, u2, u4
    for (p, q) in [(1, 2), (2, 3), (3, 4), (4, 5)] { let w = mul(&f[p], &f[q]); f.push(w); }
    let phi = |v: &V| -> V { (0..8).map(|i| (0..8).map(|k| v[k] * f[k][i]).sum()).collect() };
    let back = |w: &V| -> V { (0..8).map(|k| (0..8).map(|i| w[i] * f[k][i]).sum()).collect() };
    let mut agree = 0;
    for i in 0..8 { for j in 0..8 { agree += (phi(&fmul(&t, &unit(i, 8), &unit(j, 8))) == mul(&f[i], &f[j])) as i64; } }
    let names: Vec<String> = (1..8).map(|k| format!("e{}={}", k, fmt(&f[k], "u"))).collect();
    println!("Fano units on the doubling's units: {}", names.join(", "));
    println!("unit products agreeing: {} of 64", agree);
    assert!(agree == 64, "the Fano table is the doubled quaternions, relabelled");
    println!("doubling's own labels: u1 u2 = {}", fmt(&mul(&unit(1, 8), &unit(2, 8)), "u"));
    let e: Vec<V> = (0..8).map(|k| unit(k, 8)).collect();
    let l = fmul(&t, &fmul(&t, &e[1], &e[2]), &e[3]);
    let r = fmul(&t, &e[1], &fmul(&t, &e[2], &e[3]));
    println!("(e1 e2) e3 = {} ; e1 (e2 e3) = {}", fmt(&l, "e"), fmt(&r, "e"));
    assert!(l == vec![0, 0, 0, 0, 0, 0, -1, 0] && r == neg(&l));
    let mut same = 0;
    for i in 1..8 { for j in 1..8 { for k in 1..8 {
        same += (fmul(&t, &fmul(&t, &e[i], &e[j]), &e[k]) == fmul(&t, &e[i], &fmul(&t, &e[j], &e[k]))) as i64;
    } } }
    println!("unit triples that associate: {} of 343; regroup with a sign flip: {}", same, 343 - same);
    println!("by the Fano lines: {} with a repeated unit + {} on one line = {}", 343 - 210, 6 * 7, 133 + 6 * 7);
    assert!(same == 343 - 7 * 6 * 5 + 6 * 7, "repeats, plus distinct triples on one Fano line");
    println!("3. The example x = 1 + e1 + 2e2, y = e3");
    let (x, y): (V, V) = (vec![1, 1, 2, 0, 0, 0, 0, 0], e[3].clone());
    let (xy, xx) = (fmul(&t, &x, &y), fmul(&t, &x, &x));
    println!("x y = {} ; x x = {}", fmt(&xy, "e"), fmt(&xx, "e"));
    println!("x (x y) = {} ; (x x) y = {}", fmt(&fmul(&t, &x, &xy), "e"), fmt(&fmul(&t, &xx, &y), "e"));
    let yx = fmul(&t, &y, &x);
    println!("(y x) x = {} ; y (x x) = {}", fmt(&fmul(&t, &yx, &x), "e"), fmt(&fmul(&t, &y, &xx), "e"));
    assert!(fmul(&t, &x, &xy) == fmul(&t, &xx, &y) && fmul(&t, &yx, &x) == fmul(&t, &y, &xx));
    let via = back(&mul(&phi(&x), &mul(&phi(&x), &phi(&y))));
    println!("x (x y) through the doubling = {}", fmt(&via, "e"));
    assert!(via == fmul(&t, &x, &xy));
    println!("|x|^2 = {} ; x xbar = {}", norm(&x), fmt(&fmul(&t, &x, &conj(&x)), "e"));
    let z6 = fmul(&t, &conj(&x), &y);   // z = x^-1 y = xbar y / |x|^2, held as 6 z
    println!("6 z = xbar y = {} ; x (6 z) = {}", fmt(&z6, "e"), fmt(&fmul(&t, &x, &z6), "e"));
    assert!(fmul(&t, &x, &z6) == scale(norm(&x), &y));
    // solve x z = y by elimination
    let mut m: Vec<V> = (0..8).map(|i| (0..9).map(|j| if j < 8 { fmul(&t, &x, &e[j])[i] } else { y[i] }).collect()).collect();
    for c in 0..8 {
        let p = (c..8).find(|&r| m[r][c] != 0).unwrap(); m.swap(c, p);
        for r in 0..8 {
            if r != c && m[r][c] != 0 {
                let (g0, f0) = (m[c][c], m[r][c]);
                m[r] = (0..9).map(|k| g0 * m[r][k] - f0 * m[c][k]).collect();
                let g = m[r].iter().fold(0, |g, &a| gcd(g, a.abs()));
                m[r] = m[r].iter().map(|a| a / g).collect();
            }
        }
    }
    assert!((0..8).all(|i| 6 * m[i][8] % m[i][i] == 0));
    let ge: V = (0..8).map(|i| 6 * m[i][8] / m[i][i]).collect();
    println!("6 z by Gauss-Jordan = {}", fmt(&ge, "e"));
    assert!(ge == z6, "elimination agrees with the conjugate formula");
    println!("4. What breaks");
    let w6 = fmul(&t, &y, &conj(&x));
    println!("wrong side, 6 z = y xbar: {} ; x (6 z) = {}", fmt(&w6, "e"), fmt(&fmul(&t, &x, &w6), "e"));
    let tt = fmul(&t, &conj(&x), &fmul(&t, &xy, &e[4]));
    let six = scale(6, &fmul(&t, &y, &e[4]));
    println!("cancel x past a third unit: xbar((x e3) e4) = {} ; 6 e3 e4 = {}", fmt(&tt, "e"), fmt(&six, "e"));
    assert!(tt != six);
    let w = mulg(&unit(1, 4), &unit(2, 4), true);
    let (p, q) = (add(&unit(0, 4), &w), sub(&unit(0, 4), &w));
    let pq = mulg(&p, &q, true);
    println!("no conjugates: w = u1 u2 = {} ; w w = {} ; (1 + w)(1 - w) = {} ; norms {} vs {}",
        fmt(&w, "u"), fmt(&mulg(&w, &w, true), "u"), fmt(&pq, "u"), norm(&p) * norm(&q), norm(&pq));
    let mut hit = (0, 0, 0);
    'search: for a in 1..16 { for b in a + 1..16 { for c in 1..16 {
        let xs = add(&unit(a, 16), &unit(b, 16));
        if nz(&assoc(&xs, &xs, &unit(c, 16))) { hit = (a, b, c); break 'search; }
    } } }
    let xs = add(&unit(hit.0, 16), &unit(hit.1, 16));
    println!("sedenions: x = u{} + u{}, y = u{}: x(xy) - (xx)y = {}", hit.0, hit.1, hit.2,
        fmt(&neg(&assoc(&xs, &xs, &unit(hit.2, 16))), "u"));
    let s3 = 3f64.sqrt();
    println!("figure,top,210.00,50.00,left,60.00,{:.2},right,360.00,{:.2},centre,210.00,{:.2},radius,{:.2}",
        50.0 + 150.0 * s3, 50.0 + 150.0 * s3, 50.0 + 100.0 * s3, 50.0 * s3);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
1. The doubling, level by level: failures in 100 random triples
algebra,dim,commutative,associative,alternative,norm,moufang,artin
C,2,0,0,0,0,0,0
H,4,99,0,0,0,0,0
O,8,100,100,0,0,0,0
S,16,100,100,100,100,100,100
2. The Fano table against the doubling
Fano units on the doubling's units: e1=u1, e2=u2, e3=u4, e4=u3, e5=u6, e6=-u7, e7=u5
unit products agreeing: 64 of 64
doubling's own labels: u1 u2 = u3
(e1 e2) e3 = -e6 ; e1 (e2 e3) = e6
unit triples that associate: 175 of 343; regroup with a sign flip: 168
by the Fano lines: 133 with a repeated unit + 42 on one line = 175
3. The example x = 1 + e1 + 2e2, y = e3
x y = e3 + 2e5 + e7 ; x x = -4 + 2e1 + 4e2
x (x y) = -4e3 + 4e5 + 2e7 ; (x x) y = -4e3 + 4e5 + 2e7
(y x) x = -4e3 - 4e5 - 2e7 ; y (x x) = -4e3 - 4e5 - 2e7
x (x y) through the doubling = -4e3 + 4e5 + 2e7
|x|^2 = 6 ; x xbar = 6
6 z = xbar y = e3 - 2e5 - e7 ; x (6 z) = 6e3
6 z by Gauss-Jordan = e3 - 2e5 - e7
4. What breaks
wrong side, 6 z = y xbar: e3 + 2e5 + e7 ; x (6 z) = -4e3 + 4e5 + 2e7
cancel x past a third unit: xbar((x e3) e4) = 2e5 - 4e6 - 4e7 ; 6 e3 e4 = 6e6
no conjugates: w = u1 u2 = u3 ; w w = 1 ; (1 + w)(1 - w) = 0 ; norms 4 vs 0
sedenions: x = u1 + u10, y = u4: x(xy) - (xx)y = -2u15
figure,top,210.00,50.00,left,60.00,309.81,right,360.00,309.81,centre,210.00,223.21,radius,86.60
ALL CHECKS PASS
```

### Lean

Lean builds octonions as pairs of quaternions by the doubling rule, and proves the laws for all octonions and the example exactly.

- Take any octonions $`x, y`$. Then $`x(xy) = (xx)y`$ and $`(yx)x = y(xx)`$, the two alternative laws.
- Take any octonions $`x, y`$. Then $`\lvert xy\rvert^2 = \lvert x\rvert^2\,\lvert y\rvert^2`$, the length rule.
- Take any octonion $`x`$. Then $`x\bar x = \lvert x\rvert^2`$, its squared length.
- Suppose $`x \ne 0`$. Then $`xz = y`$ holds exactly when $`z = \bar x y / \lvert x\rvert^2`$, so the solution is unique.
- Take any octonions $`x, y, z`$. Then all three Moufang identities hold.
- The Fano rule $`e_i e_{i+1} = e_{i+3}`$ holds on all seven lines, with the units placed as in Step 5.
- Associativity fails: $`(e_1e_2)e_3 = -e_6`$, while $`e_1(e_2e_3) = e_6`$.
- Take $`x = 1 + e_1 + 2e_2`$ and $`y = e_3`$. Then $`x(xy) = (xx)y = -4e_3 + 4e_5 + 2e_7`$.
- Take the same $`x`$ and $`y`$. Then $`(yx)x = y(xx) = -4e_3 - 4e_5 - 2e_7`$.
- Take the same $`x`$. Then $`xx = -4 + 2e_1 + 4e_2`$ and $`\lvert x\rvert^2 = 6`$.
- Take the same $`x`$ and $`y`$. Then $`6z = \bar x y = e_3 - 2e_5 - e_7`$, and $`x(6z) = 6e_3`$.
- Take the wrong side instead, $`6z = e_3\bar x`$. Then $`6z = e_3 + 2e_5 + e_7`$, and $`x(6z) = -4e_3 + 4e_5 + 2e_7`$.
- Take the same $`x`$. Then $`\bar x((xe_3)e_4) = 2e_5 - 4e_6 - 4e_7`$, while $`6\,e_3e_4 = 6e_6`$.

The sedenions, the doubling without conjugates, the random counts, the 343 unit triples and Artin's theorem are left to the Python and Rust checks.

```lean
-- Octonions: doubling Mathlib's real quaternions by (a, b)(c, d) = (ac - d̄b, da + bc̄) gives an algebra that obeys both alternative laws and the length rule |xy|² = |x|²|y|², divides by every nonzero element by z = x̄y/|x|², obeys the Moufang identities, and is not associative.
import Mathlib.Algebra.Quaternion
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

open Quaternion

/-- An octonion as the card builds it: a pair `(a, b)` of real quaternions (eight real
coefficients). Mathlib has quaternions but no octonions, so the doubling is written out. -/
@[ext]
structure Octonion where
  fst : ℍ[ℝ]
  snd : ℍ[ℝ]

namespace Octonion

instance : Zero Octonion := ⟨⟨0, 0⟩⟩
instance : One Octonion := ⟨⟨1, 0⟩⟩
instance : Add Octonion := ⟨fun x y => ⟨x.fst + y.fst, x.snd + y.snd⟩⟩
instance : Sub Octonion := ⟨fun x y => ⟨x.fst - y.fst, x.snd - y.snd⟩⟩
instance : Neg Octonion := ⟨fun x => ⟨-x.fst, -x.snd⟩⟩
instance : SMul ℝ Octonion := ⟨fun r x => ⟨r • x.fst, r • x.snd⟩⟩

/-- The Cayley-Dickson doubling rule: `(a, b)(c, d) = (ac - d̄b, da + bc̄)`. -/
instance : Mul Octonion :=
  ⟨fun x y => ⟨x.fst * y.fst - star y.snd * x.snd, y.snd * x.fst + x.snd * star y.fst⟩⟩

/-- The conjugate of a pair: `conj (a, b) = (ā, -b)`. -/
def conj (x : Octonion) : Octonion := ⟨star x.fst, -x.snd⟩

/-- The squared length: the sum of the squares of the eight real coefficients. -/
def normSq (x : Octonion) : ℝ := Quaternion.normSq x.fst + Quaternion.normSq x.snd

/-- The real unit `e₀ = 1` and the seven imaginary units `e₁, …, e₇` of the card's Fano rule
`e_i e_(i+1) = e_(i+3)` (indices mod 7), placed on the doubling as in the card's Step 5:
`e₁, e₂, e₄ = i, j, k` in the first quaternion, and `e₃ = (0, 1)`, `e₅ = (0, j)`,
`e₆ = (0, -k)`, `e₇ = (0, i)`. -/
def e : Fin 8 → Octonion :=
  ![⟨1, 0⟩, ⟨⟨0, 1, 0, 0⟩, 0⟩, ⟨⟨0, 0, 1, 0⟩, 0⟩, ⟨0, 1⟩, ⟨⟨0, 0, 0, 1⟩, 0⟩,
    ⟨0, ⟨0, 0, 1, 0⟩⟩, ⟨0, ⟨0, 0, 0, -1⟩⟩, ⟨0, ⟨0, 1, 0, 0⟩⟩]

/-! Helper lemmas: how each operation acts on the two quaternion halves, and the identities
behind the card's claims, checked on the eight real coordinates. -/

@[simp] lemma fst_add (x y : Octonion) : (x + y).fst = x.fst + y.fst := rfl
@[simp] lemma snd_add (x y : Octonion) : (x + y).snd = x.snd + y.snd := rfl
@[simp] lemma fst_sub (x y : Octonion) : (x - y).fst = x.fst - y.fst := rfl
@[simp] lemma snd_sub (x y : Octonion) : (x - y).snd = x.snd - y.snd := rfl
@[simp] lemma fst_neg (x : Octonion) : (-x).fst = -x.fst := rfl
@[simp] lemma snd_neg (x : Octonion) : (-x).snd = -x.snd := rfl
@[simp] lemma fst_smul (r : ℝ) (x : Octonion) : (r • x).fst = r • x.fst := rfl
@[simp] lemma snd_smul (r : ℝ) (x : Octonion) : (r • x).snd = r • x.snd := rfl
@[simp] lemma fst_mul (x y : Octonion) :
    (x * y).fst = x.fst * y.fst - star y.snd * x.snd := rfl
@[simp] lemma snd_mul (x y : Octonion) :
    (x * y).snd = y.snd * x.fst + x.snd * star y.fst := rfl
@[simp] lemma fst_zero : (0 : Octonion).fst = 0 := rfl
@[simp] lemma snd_zero : (0 : Octonion).snd = 0 := rfl
@[simp] lemma fst_conj (x : Octonion) : (conj x).fst = star x.fst := rfl
@[simp] lemma snd_conj (x : Octonion) : (conj x).snd = -x.snd := rfl

lemma left_alternative (x y : Octonion) : x * (x * y) = (x * x) * y := by
  ext <;> simp <;> ring

lemma right_alternative (x y : Octonion) : (y * x) * x = y * (x * x) := by
  ext <;> simp <;> ring

lemma normSq_mul (x y : Octonion) : normSq (x * y) = normSq x * normSq y := by
  simp only [normSq, Quaternion.normSq_def', fst_mul, snd_mul, Quaternion.re_mul,
    Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_sub,
    Quaternion.imI_sub, Quaternion.imJ_sub, Quaternion.imK_sub, Quaternion.re_add,
    Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_star,
    Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]
  ring

lemma mul_conj (x : Octonion) : x * conj x = ⟨(normSq x : ℍ[ℝ]), 0⟩ := by
  ext <;> simp only [Quaternion.re_coe, Quaternion.imI_coe, Quaternion.imJ_coe,
    Quaternion.imK_coe] <;> simp [normSq, Quaternion.normSq_def'] <;> ring

lemma mul_conj_mul (x y : Octonion) : x * (conj x * y) = normSq x • y := by
  ext <;> simp [normSq, Quaternion.normSq_def'] <;> ring

lemma conj_mul_mul (x y : Octonion) : conj x * (x * y) = normSq x • y := by
  ext <;> simp [normSq, Quaternion.normSq_def'] <;> ring

lemma mul_smul_right (x y : Octonion) (r : ℝ) : x * (r • y) = r • (x * y) := by
  ext <;> simp <;> ring

lemma inv_smul_smul_of_ne (r : ℝ) (hr : r ≠ 0) (y : Octonion) : r⁻¹ • (r • y) = y := by
  ext <;> simp [hr]

lemma normSq_ne_zero (x : Octonion) (hx : x ≠ 0) : normSq x ≠ 0 := by
  intro h
  apply hx
  have h1 := Quaternion.normSq_nonneg (a := x.fst)
  have h2 := Quaternion.normSq_nonneg (a := x.snd)
  have ha : Quaternion.normSq x.fst = 0 := by unfold normSq at h; linarith
  have hb : Quaternion.normSq x.snd = 0 := by unfold normSq at h; linarith
  ext1
  · exact Quaternion.normSq_eq_zero.mp ha
  · exact Quaternion.normSq_eq_zero.mp hb

lemma conj_mul (x y : Octonion) : conj (x * y) = conj y * conj x := by
  ext <;> simp

lemma conj_conj (x : Octonion) : conj (conj x) = x := by
  ext <;> simp

set_option maxHeartbeats 2000000 in
lemma moufang_left (x y z : Octonion) : z * (x * (z * y)) = ((z * x) * z) * y := by
  obtain ⟨⟨a0, a1, a2, a3⟩, ⟨a4, a5, a6, a7⟩⟩ := x
  obtain ⟨⟨b0, b1, b2, b3⟩, ⟨b4, b5, b6, b7⟩⟩ := y
  obtain ⟨⟨c0, c1, c2, c3⟩, ⟨c4, c5, c6, c7⟩⟩ := z
  ext <;> simp <;> ring

lemma moufang_right (x y z : Octonion) : x * (z * (y * z)) = ((x * z) * y) * z := by
  have h := congrArg conj (moufang_left (conj y) (conj x) (conj z))
  simp only [conj_mul, conj_conj] at h
  exact h.symm

set_option maxHeartbeats 2000000 in
lemma moufang_middle (x y z : Octonion) : (z * x) * (y * z) = (z * (x * y)) * z := by
  obtain ⟨⟨a0, a1, a2, a3⟩, ⟨a4, a5, a6, a7⟩⟩ := x
  obtain ⟨⟨b0, b1, b2, b3⟩, ⟨b4, b5, b6, b7⟩⟩ := y
  obtain ⟨⟨c0, c1, c2, c3⟩, ⟨c4, c5, c6, c7⟩⟩ := z
  ext <;> simp <;> ring

/-- The card's main claim: the octonions, the doubling of the (associative) quaternions, obey
both alternative laws `x(xy) = (xx)y` and `(yx)x = y(xx)`; the squared length of a product is
the product of the squared lengths; every nonzero `x` can be divided by, since `xz = y` has
exactly one solution `z`; and yet three octonions need not associate. -/
theorem octonions_alternative_normed_division_not_associative :
    (∀ x y : Octonion, x * (x * y) = (x * x) * y ∧ (y * x) * x = y * (x * x)) ∧
    (∀ x y : Octonion, normSq (x * y) = normSq x * normSq y) ∧
    (∀ x y : Octonion, x ≠ 0 → ∃! z : Octonion, x * z = y) ∧
    (∃ x y z : Octonion, (x * y) * z ≠ x * (y * z)) := by
  refine ⟨fun x y => ⟨left_alternative x y, right_alternative x y⟩, normSq_mul, ?_, ?_⟩
  · intro x y hx
    refine ⟨(normSq x)⁻¹ • (conj x * y), ?_, ?_⟩
    · show x * ((normSq x)⁻¹ • (conj x * y)) = y
      rw [mul_smul_right, mul_conj_mul, inv_smul_smul_of_ne _ (normSq_ne_zero x hx)]
    · intro w hw
      have h := congrArg (fun v => conj x * v) hw
      simp only [conj_mul_mul] at h
      rw [← h, inv_smul_smul_of_ne _ (normSq_ne_zero x hx)]
  · refine ⟨e 1, e 2, e 3, ?_⟩
    intro h
    have h1 := congrArg (fun v => v.snd.imK) h
    simp [e] at h1
    norm_num at h1

/-- Division, with its formula (Steps 2 and 7): every octonion times its conjugate is its
squared length, `x x̄ = |x|²`, and for `x ≠ 0` the equation `xz = y` holds exactly when
`z = x̄y / |x|²`. -/
theorem octonion_mul_conj_and_division (x y z : Octonion) :
    x * conj x = ⟨(normSq x : ℍ[ℝ]), 0⟩ ∧
    (x ≠ 0 → (x * z = y ↔ z = (normSq x)⁻¹ • (conj x * y))) := by
  refine ⟨mul_conj x, fun hx => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [← h, conj_mul_mul, inv_smul_smul_of_ne _ (normSq_ne_zero x hx)]
  · rw [h, mul_smul_right, mul_conj_mul, inv_smul_smul_of_ne _ (normSq_ne_zero x hx)]

/-- The three Moufang identities hold in the octonions:
`z(x(zy)) = ((zx)z)y`, `x(z(yz)) = ((xz)y)z` and `(zx)(yz) = (z(xy))z`. -/
theorem octonion_moufang_identities (x y z : Octonion) :
    z * (x * (z * y)) = ((z * x) * z) * y ∧
    x * (z * (y * z)) = ((x * z) * y) * z ∧
    (z * x) * (y * z) = (z * (x * y)) * z := by
  exact ⟨moufang_left x y z, moufang_right x y z, moufang_middle x y z⟩

-- The Fano rule e_i e_(i+1) = e_(i+3), indices mod 7, holds on all seven lines.
example : e 1 * e 2 = e 4 ∧ e 2 * e 3 = e 5 ∧ e 3 * e 4 = e 6 ∧ e 4 * e 5 = e 7 ∧
    e 5 * e 6 = e 1 ∧ e 6 * e 7 = e 2 ∧ e 7 * e 1 = e 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext <;> simp [e]

-- Associativity fails by a sign: (e₁e₂)e₃ = e₄e₃ = -e₆, while e₁(e₂e₃) = e₁e₅ = e₆.
example : (e 1 * e 2) * e 3 = -e 6 ∧ e 1 * (e 2 * e 3) = e 6 := by
  refine ⟨?_, ?_⟩ <;> ext <;> simp [e]

-- For x = 1 + e₁ + 2e₂ and y = e₃: x(xy) = (xx)y = -4e₃ + 4e₅ + 2e₇, and
-- (yx)x = y(xx) = -4e₃ - 4e₅ - 2e₇; also xx = -4 + 2e₁ + 4e₂ and |x|² = 6.
example : (e 0 + e 1 + (2 : ℝ) • e 2) * ((e 0 + e 1 + (2 : ℝ) • e 2) * e 3)
      = (-4 : ℝ) • e 3 + (4 : ℝ) • e 5 + (2 : ℝ) • e 7 ∧
    ((e 0 + e 1 + (2 : ℝ) • e 2) * (e 0 + e 1 + (2 : ℝ) • e 2)) * e 3
      = (-4 : ℝ) • e 3 + (4 : ℝ) • e 5 + (2 : ℝ) • e 7 ∧
    (e 3 * (e 0 + e 1 + (2 : ℝ) • e 2)) * (e 0 + e 1 + (2 : ℝ) • e 2)
      = (-4 : ℝ) • e 3 - (4 : ℝ) • e 5 - (2 : ℝ) • e 7 ∧
    e 3 * ((e 0 + e 1 + (2 : ℝ) • e 2) * (e 0 + e 1 + (2 : ℝ) • e 2))
      = (-4 : ℝ) • e 3 - (4 : ℝ) • e 5 - (2 : ℝ) • e 7 ∧
    (e 0 + e 1 + (2 : ℝ) • e 2) * (e 0 + e 1 + (2 : ℝ) • e 2)
      = (-4 : ℝ) • e 0 + (2 : ℝ) • e 1 + (4 : ℝ) • e 2 ∧
    normSq (e 0 + e 1 + (2 : ℝ) • e 2) = 6 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | (ext <;> simp [e] <;> norm_num)
    | (simp [e, normSq, Quaternion.normSq_def']; norm_num)

-- Division: 6z = x̄e₃ = e₃ - 2e₅ - e₇, and x(6z) = 6e₃, so z = (e₃ - 2e₅ - e₇)/6 solves xz = e₃.
example : conj (e 0 + e 1 + (2 : ℝ) • e 2) * e 3 = e 3 - (2 : ℝ) • e 5 - e 7 ∧
    (e 0 + e 1 + (2 : ℝ) • e 2) * (e 3 - (2 : ℝ) • e 5 - e 7) = (6 : ℝ) • e 3 ∧
    (e 0 + e 1 + (2 : ℝ) • e 2) * ((1 / 6 : ℝ) • (e 3 - (2 : ℝ) • e 5 - e 7)) = e 3 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp [e] <;> norm_num

-- What breaks: dividing on the wrong side, 6z = e₃x̄ = e₃ + 2e₅ + e₇, gives
-- x(6z) = -4e₃ + 4e₅ + 2e₇, not 6e₃.
example : e 3 * conj (e 0 + e 1 + (2 : ℝ) • e 2) = e 3 + (2 : ℝ) • e 5 + e 7 ∧
    (e 0 + e 1 + (2 : ℝ) • e 2) * (e 3 + (2 : ℝ) • e 5 + e 7)
      = (-4 : ℝ) • e 3 + (4 : ℝ) • e 5 + (2 : ℝ) • e 7 := by
  refine ⟨?_, ?_⟩ <;> ext <;> simp [e] <;> norm_num

-- What breaks: cancelling x past a third element, x̄((xe₃)e₄) = 2e₅ - 4e₆ - 4e₇,
-- not 6 e₃e₄ = 6e₆.
example : conj (e 0 + e 1 + (2 : ℝ) • e 2) * (((e 0 + e 1 + (2 : ℝ) • e 2) * e 3) * e 4)
      = (2 : ℝ) • e 5 - (4 : ℝ) • e 6 - (4 : ℝ) • e 7 ∧
    (6 : ℝ) • (e 3 * e 4) = (6 : ℝ) • e 6 := by
  refine ⟨?_, ?_⟩ <;> ext <;> simp [e] <;> norm_num

#print axioms fst_add
#print axioms snd_add
#print axioms fst_sub
#print axioms snd_sub
#print axioms fst_neg
#print axioms snd_neg
#print axioms fst_smul
#print axioms snd_smul
#print axioms fst_mul
#print axioms snd_mul
#print axioms fst_zero
#print axioms snd_zero
#print axioms fst_conj
#print axioms snd_conj
#print axioms left_alternative
#print axioms right_alternative
#print axioms normSq_mul
#print axioms mul_conj
#print axioms mul_conj_mul
#print axioms conj_mul_mul
#print axioms mul_smul_right
#print axioms inv_smul_smul_of_ne
#print axioms normSq_ne_zero
#print axioms conj_mul
#print axioms conj_conj
#print axioms moufang_left
#print axioms moufang_right
#print axioms moufang_middle
#print axioms octonions_alternative_normed_division_not_associative
#print axioms octonion_mul_conj_and_division
#print axioms octonion_moufang_identities

end Octonion
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'Octonion.fst_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.snd_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.fst_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.snd_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.fst_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.snd_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.fst_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.snd_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.fst_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.snd_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.fst_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.snd_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.fst_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.snd_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.left_alternative' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.right_alternative' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.normSq_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.mul_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.mul_conj_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.conj_mul_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.mul_smul_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.inv_smul_smul_of_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.normSq_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.conj_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.conj_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.moufang_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.moufang_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.moufang_middle' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.octonions_alternative_normed_division_not_associative' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.octonion_mul_conj_and_division' depends on axioms: [propext, Classical.choice, Quot.sound]
'Octonion.octonion_moufang_identities' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: which zeros survive a new random sample?** Set `seed = 1`. The quaternions' commutative column falls from 99 to 98. Every 0 in the table stays 0, because those laws are theorems, not luck.
> - **Guess first: what if $`e_3`$ is sent inside the first quaternion copy?** Change `unit(4)` to `unit(3)` in the line that sets `f`. Then $`e_3`$ lands on $`u_3 = e_1e_2`$, the labels collide, and only 48 of 64 unit products agree.
> - **Guess first: does the place of the conjugate matter?** Replace `mul(conj(d), b)` by `mul(b, conj(d))`. The complex and quaternion rows do not change, because $`\mathbb{C}`$ is commutative. The octonion row becomes 100 alternative failures and 97 length failures.

---

## The usual mistake

> [!warning]
> **Writing a product of three octonions without brackets.** $`e_1e_2e_3`$ has no meaning: one grouping gives $`-e_6`$, the other $`+e_6`$. Only products built from two elements may drop their brackets, by Artin's theorem.
>
> - **Mixing conventions.** The doubling's own labels give $`u_1u_2 = u_3`$; this card's Fano rule gives $`e_1e_2 = e_4`$. Books use many different labellings of the same algebra. Reading $`e_6`$ as $`u_6`$ is wrong twice over: $`e_6 = -u_7`$.
> - **Dividing on the wrong side.** $`e_3\bar x/6`$ looks like $`\bar x e_3/6`$, but $`x\,(e_3\bar x) = -4e_3 + 4e_5 + 2e_7`$, not $`6e_3`$.
> - **Cancelling across a third element.** $`\bar x((xe_3)e_4)`$ is $`2e_5 - 4e_6 - 4e_7`$, not $`6e_6`$. The alternative laws only move brackets between two letters.

---

## Where you meet it in real life

Octonions rarely appear in engineering. They appear where mathematics or physics meets an exceptional structure that has no family of relatives.

- **Exceptional symmetry groups.** The symmetries of the octonions form the 14-dimensional group $`G_2`$, the smallest of the five exceptional Lie groups. The others are built from octonions too.
- **Hermitian matrices of octonions.** The 3 by 3 Hermitian matrices of octonions form the 27-dimensional Albert algebra, the shelf's house example. It exists only because 3 by 3 is small enough for alternativity to be enough.
- **Seven-dimensional cross products.** The imaginary part of the product of two imaginary octonions is a cross product in seven dimensions, the only dimension besides three, apart from trivial cases, where one exists with the usual length rule.
- **Error-correcting codes.** The seven lines of the Fano plane are the positions of the 1s in the seven codewords with exactly three 1s of the Hamming code that corrects one flipped bit in seven.
- **String theory and M-theory.** Seven-dimensional spaces whose holonomy (the turn a vector picks up when carried round a loop) lies in $`G_2`$ are candidate shapes for the hidden dimensions of these theories.

> **Say it back**
> The Cayley-Dickson doubling builds the complex numbers, quaternions and octonions as pairs of the previous numbers, with conjugates placed so that lengths multiply. Each doubling loses one property; the octonions lose associativity, so $`(e_1e_2)e_3 = -e_6`$ while $`e_1(e_2e_3) = e_6`$. Because the quaternions are associative, the octonions keep the alternative laws, the Moufang identities and the length rule. Any two octonions associate, so $`x(\bar x y) = \lvert x\rvert^2 y`$ and every nonzero octonion has an inverse. For $`x = 1 + e_1 + 2e_2`$, $`\lvert x\rvert^2 = 6`$ and $`xz = e_3`$ is solved by $`z = (e_3 - 2e_5 - e_7)/6`$.

---

## What this builds on

- [Rotation group](../06-Lie%20Groups/04-rotations-so3-and-quaternions.md): the quaternions, their conjugate and the length rule $`\lvert pq\rvert = \lvert p\rvert\lvert q\rvert`$; this card doubles them once more.
- [Groups](../../03-Algebra/08-Groups/01-groups.md): the rule that brackets can be moved; the octonions are the first number system on this path that drops it, and nonzero octonions under multiplication are not a group.

## Where this goes next

- [Hurwitz's theorem](07-hurwitz-theorem-normed-division-algebras.md): the next card proves that dimensions 1, 2, 4 and 8 are the only ones where lengths multiply, and shows the sedenions' zero divisors.
- [Malcev algebras and G2](08-malcev-algebras-and-g2.md): the commutator of octonions gives a Malcev algebra, and the symmetries of the octonions give the group $`G_2`$.
- [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md): the symmetrised product of 3 by 3 Hermitian octonion matrices gives the 27-dimensional Albert algebra.
- [The six-sphere](../../25-Frontier/04-Geometry%20and%20Combinatorics/08-complex-structures-on-the-six-sphere.md): the same Fano rule turns the unit imaginary octonions into a six-sphere with a quarter-turn on every tangent plane, and asks whether a true complex structure exists.

The question this card leaves open: the octonions stop at dimension 8 because the next doubling loses the length rule, but is there any other way, not by doubling, to build a larger number system where lengths still multiply?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Baez, John C. "The octonions." *Bulletin of the American Mathematical Society* 39, no. 2 (2002): 145–205. [doi:10.1090/S0273-0979-01-00934-X](https://doi.org/10.1090/S0273-0979-01-00934-X). The Fano-plane table, the Cayley-Dickson doubling, Artin's theorem and the links to exceptional groups, sections 1 and 2.
- Conway, John H., and Derek A. Smith. *On Quaternions and Octonions*. A K Peters/CRC Press, 2003. [doi:10.1201/9781439864180](https://doi.org/10.1201/9781439864180). The doubling and the composition algebras (chapter 6), and Moufang loops (chapter 7).
- Springer, Tonny A., and Ferdinand D. Veldkamp. *Octonions, Jordan Algebras and Exceptional Groups*. Springer, 2000. [doi:10.1007/978-3-662-12622-6](https://doi.org/10.1007/978-3-662-12622-6). Composition algebras, the doubling and the Moufang identities, with proofs, chapter 1.
