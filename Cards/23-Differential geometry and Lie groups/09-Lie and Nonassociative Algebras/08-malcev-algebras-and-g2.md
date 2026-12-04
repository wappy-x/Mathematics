# Malcev algebras and G2: the octonions' commutator fails Jacobi but obeys Malcev's identity, and the derivations of the octonions form the 14-dimensional exceptional Lie algebra g2

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Malcev algebras and G2

---

## General Overview

Take two 3 by 3 matrices X and Y. Their **commutator** $`[X, Y] = XY - YX`$ measures how far the order of multiplication matters. Commutators of matrices always obey the **Jacobi identity**, the rule that makes a Lie algebra; the traceless ones form sl(3), 8 dimensions. The reason is that matrix multiplication is **associative**: $`(XY)Z = X(YZ)`$.

The octonions are the 8-dimensional number system built on the [Octonions](06-octonions-and-alternative-algebras.md) card. They have the real unit 1 and seven imaginary units $`e_1, \dots, e_7`$, multiplied by the table that card builds: each unit squares to $`-1`$, swapping two units flips the sign, and one rule, $`e_i e_{i+1} = e_{i+3}`$ with indices counted mod 7, read round each of its seven triples ($`ab = c`$ also gives $`bc = a`$ and $`ca = b`$), fills in the rest. So $`e_1 e_2 = e_4`$ and $`e_2 e_1 = -e_4`$. Their product is not associative, so their commutator need not obey Jacobi.

It does not. On $`e_1, e_2, e_3`$ the Jacobi sum, which must be 0 in a Lie algebra, comes out at $`12 e_6`$. It fails on 168 of the 343 triples of imaginary units. Yet a weaker law, **Malcev's identity**, holds on all 343. A space with a bracket that obeys it is a **Malcev algebra**: the first step away from Lie algebras.

The octonions also have symmetries. A **derivation** is a linear map D that obeys the product rule of calculus: $`D(xy) = D(x)\,y + x\,D(y)`$. Derivations are the infinitesimal symmetries of the multiplication table. Finding them is a linear system: 64 unknowns, 512 equations. Its solutions form a 14-dimensional space.

Those 14 derivations form a genuine Lie algebra. Its roots, the arrows of [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md), come out as 12 arrows in two lengths. The long ones are $`\sqrt{3}`$ times the short ones. That is the exceptional root system G2, the three-line diagram of [Root systems and Dynkin diagrams](../08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md).

**The commutator of the imaginary octonions breaks the Jacobi identity but keeps Malcev's weaker identity, and the derivations of the octonions form a 14-dimensional Lie algebra whose 12 roots come in two lengths with ratio $`\sqrt{3}`$: the smallest exceptional Lie algebra, g2.**

**What kind of fact this is:** Malcev algebra and derivation are definitions. That the octonion commutator fails Jacobi and obeys Malcev's identity is a theorem, proved on this card by a finite exact check that covers every octonion. That the derivations have dimension 14 and the G2 root system is a theorem, proved here by exact linear algebra. That this algebra is simple and is the Lie algebra of the compact group of all symmetries of the octonions is stated with named sources, not proved.

### The picture: two roads out of the octonion table

```mermaid
flowchart LR
    O["octonions 1, e1, ..., e7<br/>e_i e_(i+1) = e_(i+3)"]
    O -->|"commutator xy - yx"| M["Malcev algebra on e1..e7<br/>Jacobi sum 12 e6<br/>Malcev holds on all 343 triples"]
    O -->|"derivations D(xy) = D(x)y + xD(y)"| G["g2: 14 = 21 - 7<br/>inside so(7)"]
    G -->|"2 commuting derivations"| R["12 roots: 6 short, 6 long<br/>squared-length ratio 3<br/>Cartan matrix [[2, -1], [-3, 2]]"]
```

The top road loses the Lie algebra and keeps a weaker one. The bottom road builds a true Lie algebra out of the octonions' symmetries.

---

## The formula

Notation first, in words. $`\mathbb{O}`$ is the octonions. $`\mathrm{Im}\,\mathbb{O}`$ is the 7-dimensional space of **imaginary octonions**, the combinations of $`e_1, \dots, e_7`$ alone. The bracket is the commutator, $`[x, y] = xy - yx`$. The **Jacobi sum** of three elements is

```math
J(x, y, z) = [x, [y, z]] + [y, [z, x]] + [z, [x, y]], \qquad J(e_1, e_2, e_3) = 12\,e_6
```

**Read it aloud:** bracket each element with the bracket of the other two, in cyclic order, and add; a Lie algebra makes this 0, and the octonions give 12 e six.

**Malcev's identity** keeps a weaker version. It says how the Jacobi sum behaves when one input is bracketed with the first:

```math
J(x, y, [x, z]) = [J(x, y, z), x], \qquad J(e_1, e_2, [e_1, e_3]) = 24\,e_5 = [12\,e_6, e_1]
```

**Read it aloud:** the Jacobi sum of x, y and the bracket of x with z equals the Jacobi sum of x, y, z, bracketed with x.

A Lie algebra passes trivially: both sides are 0. A **Malcev algebra** is a vector space with a bracket that is **anticommutative** ($`[x, y] = -[y, x]`$) and obeys Malcev's identity.

The second road uses **derivations**, linear maps $`D`$ of $`\mathbb{O}`$ to itself with

```math
D(xy) = D(x)\,y + x\,D(y), \qquad \dim \mathrm{Der}(\mathbb{O}) = 21 - 7 = 14, \qquad \frac{\lvert \alpha_{\mathrm{long}} \rvert^2}{\lvert \alpha_{\mathrm{short}} \rvert^2} = \frac{1/4}{1/12} = 3
```

**Read it aloud:** a derivation obeys the product rule; the octonions have 14 independent ones, which is the 21 rotation generators of seven dimensions minus 7; and the long roots of their Lie algebra are root three times as long as the short ones.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathbb{O}`$; $`e_0 = 1, e_1, \dots, e_7`$; $`\mathrm{Im}\,\mathbb{O}`$ | the octonions; their basis units; the imaginary octonions, spanned by $`e_1, \dots, e_7`$ | $`e_1 e_2 = e_4`$, $`e_i^2 = -1`$; $`\mathrm{Im}\,\mathbb{O}`$ has 7 dimensions | one more doubling gives the sedenions, where Malcev fails |
| $`[x, y]`$; $`x \times y`$ | the commutator $`xy - yx`$; the 7-dimensional cross product, the imaginary part of $`xy`$ | $`[e_1, e_2] = 2 e_4`$; $`e_1 \times e_2 = e_4`$ | — |
| $`J(x, y, z)`$ | the Jacobi sum | $`12 e_6`$ on $`e_1, e_2, e_3`$ | 0 means this triple behaves like a Lie algebra |
| $`(x, y, z)`$ | the **associator** $`(xy)z - x(yz)`$, how far a product is from associative | $`-2 e_6`$ | 0 on all triples: associative, and then Jacobi holds |
| $`\sigma`$; $`M`$, $`P`$; $`a`$, $`b`$, $`c_i`$; $`\theta`$ | in the proofs only: an ordering of three inputs; the Malcev difference and its two-input version; octonions and coefficients; the angle between two roots | — | — |
| $`B`$; $`\mathrm{ad}\,X`$; $`\mathrm{tr}`$ | the Killing form; the map $`Y \mapsto [X, Y]`$; the trace, the sum of the diagonal | $`-B`$ on the torus is `[[16, 8], [8, 16]]` | — |
| $`D`$; $`\mathrm{Der}(\mathbb{O})`$ | a derivation; the space of all of them | 14 dimensions | — |
| $`\mathfrak{so}(7)`$ | the rotation generators of 7 dimensions: antisymmetric 7 by 7 matrices | 21 dimensions | — |
| $`\mathfrak{g}_2`$ | the Lie algebra $`\mathrm{Der}(\mathbb{O})`$ under the commutator of maps | 14 dimensions | — |
| $`H_1`$, $`H_2`$ | two commuting derivations that turn three planes; the **torus** | turning angles $`(1, 0, -1)`$ and $`(0, 1, -1)`$ | — |
| $`\alpha`$ | a root, written by its two values $`(\alpha(H_1), \alpha(H_2))`$ | short $`(0, 1)`$, long $`(1, -1)`$ | — |
| $`\lvert \alpha \rvert^2`$ | squared root length, from minus the Killing form | $`1/12`$ short, $`1/4`$ long | ratio 3 is what makes the diagram G2 |

The Killing form is $`B(X, Y) = \mathrm{tr}(\mathrm{ad}\,X\,\mathrm{ad}\,Y)`$, where $`\mathrm{ad}\,X`$ sends $`Y`$ to $`[X, Y]`$. Here it is negative on the torus, because these derivations turn things rather than stretch them, so the card measures lengths with $`-B`$.

### When it holds

- **An alternative product.** The octonions are **alternative**: $`x(xy) = (xx)y`$ and $`(yx)x = y(xx)`$. That is what Malcev's identity needs. One more doubling gives the sedenions, which are not alternative, and their commutator fails Malcev on 672 of 3375 basis triples.
- **The commutator, or any fixed multiple of it.** Both sides of Malcev's identity contain three brackets. Halving the bracket to the cross product scales both sides by the same factor, so the identity survives. The Jacobi sum drops from $`12 e_6`$ to $`3 e_6`$ but stays non-zero.
- **The product rule on every pair of basis units.** Every derivation is a rotation of $`\mathrm{Im}\,\mathbb{O}`$, but not every rotation is a derivation. Drop the product rule and all 21 rotation generators of $`\mathfrak{so}(7)`$ come back, not 14.
- **Two commuting derivations, not one.** The roots are read from a torus of the largest size, 2 here. With fewer, different roots share the same value and the pattern blurs.

---

## Why it works

### Step 0: the Jacobi sum measures associativity, and derivations never need it

Two different facts carry the card.

First, the Jacobi sum is a sum of associators. A product that is fully associative makes every associator 0, and Jacobi follows. The octonions keep part of associativity: any two of them generate an associative piece. That partial associativity is exactly enough for Malcev's identity.

Second, derivations are linear maps, and linear maps compose associatively. So their commutator obeys Jacobi, whatever product they preserve. The symmetries of a nonassociative product therefore always form a true Lie algebra.

### Step 1: Jacobi fails by six associators

Expand each double bracket into four products. The twelve products pair up into six associators, one for each ordering of $`x, y, z`$, with the sign of that ordering. In an alternative algebra the associator changes sign when two inputs swap. So all six terms are equal, and

```math
J(x, y, z) = -6\,(x, y, z)
```

**Read it aloud:** in an alternative algebra the Jacobi sum is minus six times the associator.

For $`e_1, e_2, e_3`$: $`(e_1 e_2) e_3 = e_4 e_3 = -e_6`$ and $`e_1 (e_2 e_3) = e_1 e_5 = e_6`$. The associator is $`-2 e_6`$, and $`-6 \times (-2 e_6) = 12 e_6`$.

<details>
<summary>Detailed proof: the twelve products regroup into six associators</summary>

Write $`(x, y, z) = (xy)z - x(yz)`$. Expanding,

$`\displaystyle [[x, y], z] = (xy)z - (yx)z - z(xy) + z(yx).`$

Add the three cyclic versions, $`[[x, y], z] + [[y, z], x] + [[z, x], y]`$. The term $`(xy)z`$ from the first meets $`-x(yz)`$ from the second: together, $`(x, y, z)`$. The term $`-(yx)z`$ from the first meets $`+y(xz)`$ from the third: together, $`-(y, x, z)`$. The other eight terms pair the same way, giving

$`\displaystyle [[x, y], z] + [[y, z], x] + [[z, x], y] = \sum_{\sigma} \mathrm{sign}(\sigma)\,(x_{\sigma 1}, x_{\sigma 2}, x_{\sigma 3}),`$

a sum over the six orderings $`\sigma`$ of $`x_1 = x`$, $`x_2 = y`$, $`x_3 = z`$. The card's $`J`$ is minus this sum, since $`[x, [y, z]] = -[[y, z], x]`$.

In an alternative algebra the associator is **alternating**: it is 0 when two inputs are equal, so by expanding $`(x + y, x + y, z) = 0`$ it changes sign when two inputs swap. Then every signed term equals $`(x, y, z)`$, the sum is $`6(x, y, z)`$, and $`J = -6(x, y, z)`$.

</details>

The same identity explains the count of failures. Of the $`7 \times 6 \times 5 = 210`$ triples of different units, 42 lie on one of the seven lines of the multiplication rule, such as $`e_1, e_2, e_4`$. Each line spans a copy of the quaternions, which are associative, so the Jacobi sum is 0 there. A triple with a repeated unit has associator 0. That leaves $`210 - 42 = 168`$ failures.

The 7-dimensional cross product $`x \times y`$ is the imaginary part of the product. For imaginary $`x`$ and $`y`$, $`xy = -x \cdot y + x \times y`$, so $`[x, y] = 2\,x \times y`$. Each Jacobi term has two brackets, so the commutator's sum is $`2 \times 2 = 4`$ times the cross product's $`3 e_6`$: again $`12 e_6`$.

### Step 2: Malcev's identity holds, checked on every octonion

Malcev's identity holds for the commutator of every alternative algebra; Sagle's paper in Sources develops the theory. The proof rewrites both sides with associators and uses the alternative laws and the Moufang identities (three-term rules such as $`z(x(zy)) = ((zx)z)y`$) of the [Octonions](06-octonions-and-alternative-algebras.md) card.

For the octonions the card proves it outright, by a finite exact check. The identity is linear in $`y`$ and in $`z`$, and **quadratic** in $`x`$: $`x`$ appears twice. A quadratic expression is 0 everywhere once it is 0 on each basis unit and on each sum of two units. So 343 basis triples plus 2401 basis quadruples settle every octonion.

<details>
<summary>Detailed proof: why basis checks cover every octonion</summary>

Fix $`y`$ and $`z`$, and write $`M(x) = J(x, y, [x, z]) - [J(x, y, z), x]`$. Each term contains $`x`$ exactly twice, so $`M(cx) = c^2 M(x)`$, and $`P(a, b) = M(a + b) - M(a) - M(b)`$ is linear in $`a`$ and in $`b`$. For $`x = \sum c_i e_i`$,

$`\displaystyle M(x) = \sum_i c_i^2\, M(e_i) + \sum_{i < j} c_i c_j\, P(e_i, e_j).`$

Every piece on the right is linear in $`y`$ and $`z`$, so it suffices to take $`y`$ and $`z`$ among the units. The checks find $`M(e_i) = 0`$ on all $`7^3 = 343`$ triples and $`P(e_a, e_b) = 0`$ on all $`7^4 = 2401`$ quadruples. So $`M = 0`$ for every imaginary octonion. The real unit is central (it commutes with everything), so the full octonions pass too.

</details>

On $`e_1, e_2, e_3`$: $`[e_1, e_3] = 2 e_7`$, and the left side $`J(e_1, e_2, 2 e_7)`$ comes out at $`24 e_5`$. On the right, $`[12 e_6, e_1] = 24\, e_6 e_1 = 24 e_5`$. The two sides agree, though neither is 0.

**Where Malcev algebras come from.** The unit octonions form the seven-sphere, closed under multiplication and inverses. It is a smooth **Moufang loop**: a group in every respect except associativity, with the Moufang identities in its place. Lie groups have Lie algebras as tangent spaces at the identity. In the same way, Malcev showed that a smooth Moufang loop has a Malcev algebra there. For the seven-sphere it is $`\mathrm{Im}\,\mathbb{O}`$ with this commutator, up to a factor.

### Step 3: derivations are the solutions of a linear system

Write $`D`$ as an 8 by 8 table of unknowns: entry $`(k, i)`$ is the coefficient of $`e_k`$ in $`D(e_i)`$. That is 64 unknowns. Each of the 64 basis products $`e_i e_j`$ gives the product rule as one vector equation, which is 8 number equations. So there are 512 equations, all linear.

Exact row reduction finds rank 50. That leaves $`64 - 50 = 14`$ free unknowns: a 14-dimensional space of derivations.

### Step 4: the derivations sit inside so(7), and lose 7

The product rule forces two facts before any heavy computation.

- **$`D(1) = 0`$.** From $`1 \cdot 1 = 1`$: $`D(1) = D(1) + D(1)`$.
- **$`D`$ is a rotation generator of $`\mathrm{Im}\,\mathbb{O}`$.** From $`e_i e_i = -1`$ and $`e_i e_j = -e_j e_i`$, the product rule forces the coefficient of $`e_k`$ in $`D(e_i)`$ to be minus the coefficient of $`e_i`$ in $`D(e_k)`$: the matrix of $`D`$ is antisymmetric.

So every derivation lies in $`\mathfrak{so}(7)`$, which has $`7 \times 6 / 2 = 21`$ dimensions. The checks confirm this for all 14 solutions. They then re-solve with only those 21 unknowns: the product rule now has rank 7, leaving $`21 - 7 = 14`$ again.

A third road builds derivations directly. For any two octonions $`a`$ and $`b`$, the map

```math
D_{a, b}(x) = [[a, b], x] - 3\,(a, b, x)
```

is a derivation of any alternative algebra. **Read it aloud:** bracket x with the bracket of a and b, then subtract three associators. The 21 pairs of units give 21 such maps. All pass the product rule, and they span 14 dimensions.

The 7 rotation generators that fail form a copy of $`\mathrm{Im}\,\mathbb{O}`$ itself: $`\mathfrak{so}(7) = \mathfrak{g}_2 \oplus \mathrm{Im}\,\mathbb{O}`$ as spaces, $`21 = 14 + 7`$.

### Step 5: a torus of two commuting derivations

Left multiplication by $`e_7`$ turns three planes: $`e_7 e_4 = e_5`$, $`e_7 e_2 = e_6`$ and $`e_7 e_1 = e_3`$. Look for derivations that fix $`e_7`$ and only turn those three planes, by angles $`(a, b, c)`$. The product rule allows exactly a 2-dimensional family, with $`a + b + c = 0`$. A basis is $`H_1 = (1, 0, -1)`$ and $`H_2 = (0, 1, -1)`$.

The rule $`a + b + c = 0`$ is the rule for the diagonal of a traceless 3 by 3 matrix, and for a reason: the derivations that fix $`e_7`$ form su(3), the traceless skew-Hermitian 3 by 3 complex matrices (the turning version of the house example's sl(3)), with $`3 \times 3 - 1 = 8`$ dimensions. So g2 holds a copy of su(3), plus 6 more directions.

$`H_1`$ and $`H_2`$ commute, and no third derivation commutes with both. They play the part of the diagonal matrices of sl(3) on [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md) card.

### Step 6: the roots are G2's

Bracketing with $`H_1`$ and $`H_2`$ turns each remaining direction of g2 in a plane, at rates $`\alpha(H_1)`$ and $`\alpha(H_2)`$. That pair of rates is the root $`\alpha`$. The checks find each plane exactly: it is where $`\mathrm{ad}\,H_1`$ squares to $`-\alpha(H_1)^2`$, $`\mathrm{ad}\,H_2`$ to $`-\alpha(H_2)^2`$, and $`\alpha(H_2)\,\mathrm{ad}\,H_1 = \alpha(H_1)\,\mathrm{ad}\,H_2`$, so both turn the plane the same way.

They find 12 roots, $`\pm(1, 0)`$, $`\pm(0, 1)`$, $`\pm(1, 1)`$, $`\pm(1, -1)`$, $`\pm(1, 2)`$ and $`\pm(2, 1)`$. With the 2 torus directions, $`12 + 2 = 14`$: every derivation is accounted for.

Lengths come from minus the Killing form on the torus, `[[16, 8], [8, 16]]`. It is exactly 4 times minus the trace of $`H_i H_j`$ on the octonions, `[[4, 2], [2, 4]]`. A simple Lie algebra has only one invariant form up to scale, and the two agree.

| Roots | Squared length | Also |
| --- | --- | --- |
| $`\pm(1, 0)`$, $`\pm(0, 1)`$, $`\pm(1, 1)`$ | $`1/12`$ | the turning rates of the octonions themselves |
| $`\pm(1, -1)`$, $`\pm(1, 2)`$, $`\pm(2, 1)`$ | $`1/4`$ | differences of two short roots |

The ratio is $`(1/4)/(1/12) = 3`$, so long roots are $`\sqrt{3}`$ times the short ones. The values of $`4\cos^2\theta`$ between roots are 0, 1, 3 and 4, G2's set. Choosing a positive side, the simple roots are $`(0, 1)`$, short, and $`(1, -1)`$, long. Their Cartan matrix is `[[2, -1], [-3, 2]]`: three lines, an arrow to the short root, the G2 diagram.

The Cartan–Killing classification says one simple Lie algebra has this diagram, so $`\mathrm{Der}(\mathbb{O})`$ is g2. Jacobson's 1939 paper, in Sources, gave this description of g2.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| two products | $`e_1 e_2`$ and $`e_2 e_3`$ by the rule $`e_i e_{i+1} = e_{i+3}`$ | $`e_4`$ and $`e_5`$ |
| associator | $`(e_1 e_2) e_3 - e_1 (e_2 e_3) = e_4 e_3 - e_1 e_5 = -e_6 - e_6`$ | $`-2 e_6`$ |
| Jacobi sum | $`-6 \times (-2 e_6)`$ | $`12 e_6`$ |
| same, from the cross product | $`[x, y] = 2\,x \times y`$, so $`4 \times 3 e_6`$ | $`12 e_6`$ |
| Malcev, right side | $`[12 e_6, e_1] = 2 \times 12\, e_6 e_1`$ | $`24 e_5`$ |
| Malcev, left side | $`J(e_1, e_2, [e_1, e_3]) = J(e_1, e_2, 2 e_7)`$ | $`24 e_5`$ |
| Jacobi failures | $`210`$ triples of different units, minus $`42`$ on a line | 168 of 343 |
| derivation unknowns | one per entry of an 8 by 8 table | 64 |
| equations | 64 basis products, 8 components each | 512 |
| derivations | $`64 - 50`$, and again $`21 - 7`$ | **14** |
| roots | 6 short of squared length $`1/12`$, 6 long of $`1/4`$ | ratio 3, lengths $`\sqrt{3}`$ apart |

The octonions have exactly 14 independent infinitesimal symmetries, and they form g2, the exceptional Lie algebra with the three-line diagram.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Testing octonions with the Jacobi identity | $`J(e_1, e_2, e_3) = 12 e_6`$; fails on 168 of 343 triples | the octonions are not associative, so their commutator is no Lie bracket |
| Dropping alternativity: the sedenions | Malcev fails on 672 of 3375 basis triples | one more doubling loses the alternative laws, and Malcev's identity with them |
| Counting rotations instead of derivations | 21, not 14 | 7 rotation generators of $`\mathrm{Im}\,\mathbb{O}`$ break the product rule |
| Using the cross product's Jacobi sum for the commutator's | $`3 e_6`$, not $`12 e_6`$ | $`[x, y] = 2\,x \times y`$, and each term has two brackets: a factor of 4 |

The code prints every row.

---

## Code, from first principles, and it actually runs

The checks build the octonion table from the rule $`e_i e_{i+1} = e_{i+3}`$ and work in exact fractions throughout. They take four independent roads. The Jacobi sum is computed from the commutator and compared with 4 times the cross-product sum and with $`-6`$ times the associator. Malcev's identity is checked on all basis triples and, polarised, on all quadruples, which covers every octonion. The derivations come from the 64-unknown system, from the 21-unknown system inside so(7), and from the span of the maps $`D_{a, b}`$. The roots come from a torus found inside the derivations, and their Cartan matrix is compared with G2's. Nothing imported knows an octonion or a root: `fractions` does exact arithmetic and `itertools` lists index tuples.

### Python

```python
# Malcev algebras and G2 -- the check behind the card.  Standard library only, exact fractions.
# Roads: the Jacobi sum against 4 x the cross product and -6 x the associator; Malcev on basis
# triples against its polarised form on all quadruples; the derivations from the 64-unknown
# Leibniz system against the 21-unknown so(7) system and the span of Schafer's D(a, b);
# root lengths from a torus inside the derivations against G2's Cartan matrix.
from fractions import Fraction as Fr
from itertools import product

TAB = {(i, i): (-1, 0) for i in range(1, 8)}   # TAB[(i, j)] = (sign, k): e_i e_j = sign e_k, e_0 = 1
TAB.update({k: (1, i) for i in range(8) for k in ((0, i), (i, 0))})
for t in range(7):                          # Fano lines (i, i+1, i+3) mod 7: e_i e_(i+1) = e_(i+3)
    a, b, c = t % 7 + 1, (t + 1) % 7 + 1, (t + 3) % 7 + 1
    for x, y, z in ((a, b, c), (b, c, a), (c, a, b)):
        TAB[(x, y)], TAB[(y, x)] = (1, z), (-1, z)

def double(tab, n):                         # Cayley-Dickson: (a, b)(c, d) = (ac - d*b, da + bc*)
    cj, t = (lambda j: 1 if j == 0 else -1), {}
    for i, j in product(range(n), repeat=2):
        s, k = tab[(i, j)]; t[(i, j)] = (s, k); t[(i + n, j)] = (s * cj(j), k + n)
        s, k = tab[(j, i)]; t[(i, j + n)] = (s, k + n); t[(i + n, j + n)] = (-s * cj(j), k)
    return t
def mul(u, v, tab=TAB):
    w = [0] * len(u)
    for i, j in product(range(len(u)), repeat=2):
        if u[i] and v[j]:
            s, k = tab[(i, j)]; w[k] += s * u[i] * v[j]
    return w
add = lambda *vs: [sum(c) for c in zip(*vs)]
sc = lambda a, v: [a * x for x in v]
br = lambda u, v, tab=TAB: add(mul(u, v, tab), sc(-1, mul(v, u, tab)))
jac = lambda x, y, z, t=TAB: add(br(x, br(y, z, t), t), br(y, br(z, x, t), t), br(z, br(x, y, t), t))
malcev = lambda x, y, z, t=TAB: add(jac(x, y, br(x, z, t), t), sc(-1, br(jac(x, y, z, t), x, t)))  # J(x,y,[x,z]) - [J(x,y,z),x]
e = lambda i, n=8: [1 if k == i else 0 for k in range(n)]
show = lambda v: " + ".join(f"{c} e{k}" for k, c in enumerate(v) if c) or "0"
print("e1 e2 =", show(mul(e(1), e(2))), "; e2 e3 =", show(mul(e(2), e(3))), "; e3 e4 =", show(mul(e(3), e(4))))
J = jac(e(1), e(2), e(3)); A = add(mul(mul(e(1), e(2)), e(3)), sc(-1, mul(e(1), mul(e(2), e(3)))))
cross = lambda u, v: [0] + mul(u, v)[1:]
X = add(cross(e(1), cross(e(2), e(3))), cross(e(2), cross(e(3), e(1))), cross(e(3), cross(e(1), e(2))))
print("[e1, e2] =", show(br(e(1), e(2))), "; [e1, e2] / (e1 x e2) =", br(e(1), e(2))[4] // cross(e(1), e(2))[4])
print("Jacobi sum J(e1, e2, e3) =", show(J), "; cross-product sum =", show(X), "; associator =", show(A))
assert J == sc(4, X) == sc(-6, A) and J != [0] * 8
print("Malcev at (e1, e2, e3): J(e1, e2, [e1, e3]) =", show(jac(e(1), e(2), br(e(1), e(3)))), "; [J(e1, e2, e3), e1] =", show(br(J, e(1))))
im = range(1, 8)
badJ = sum(1 for i, j, k in product(im, repeat=3) if any(jac(e(i), e(j), e(k))))
onl = sum(1 for i, j, k in product(im, repeat=3) if len({i, j, k}) == 3 and TAB[(i, j)][1] == k)  # on a Fano line
badM = sum(1 for i, j, k in product(im, repeat=3) if any(malcev(e(i), e(j), e(k))))
pol = sum(1 for a, b, j, k in product(im, repeat=4) if any(add(malcev(add(e(a), e(b)), e(j), e(k)),
          sc(-1, malcev(e(a), e(j), e(k))), sc(-1, malcev(e(b), e(j), e(k))))))
print(f"basis triples: {7 ** 3}; Jacobi fails on {badJ} = {7 * 6 * 5} - {onl}; Malcev fails on {badM}; polarised Malcev fails on {pol} of {7 ** 4}")
assert badJ == 7 * 6 * 5 - onl and badM == 0 and pol == 0
S = double(TAB, 8)
badS = sum(1 for i, j, k in product(range(1, 16), repeat=3) if any(malcev(e(i, 16), e(j, 16), e(k, 16), S)))
print(f"sedenions, one more doubling: Malcev fails on {badS} of {15 ** 3} basis triples")
assert badS > 0
def nullspace(rows, n):                     # exact Gauss-Jordan; returns (basis, free columns)
    rows, piv, r = [[Fr(x) for x in row] for row in rows if any(row)], [], 0
    for c in range(n):
        p = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if p is None: continue
        rows[r], rows[p] = rows[p], rows[r]; rows[r] = [x / rows[r][c] for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c]: rows[i] = [x - rows[i][c] * y for x, y in zip(rows[i], rows[r])]
        piv.append(c); r += 1
    free = [c for c in range(n) if c not in piv]
    basis = []
    for f in free:
        v = [Fr(0)] * n; v[f] = Fr(1)
        for i, c in enumerate(piv): v[c] = -rows[i][f]
        basis.append(v)
    return basis, free
def leibniz():                              # unknown D[k][i] = coefficient of e_k in D(e_i), index 8k + i
    rows = []
    for i, j in product(range(8), repeat=2):
        s, m = TAB[(i, j)]; eq = [[0] * 64 for _ in range(8)]
        for k in range(8):
            eq[k][8 * k + m] += s
            s2, r2 = TAB[(k, j)]; eq[r2][8 * k + i] -= s2
            s3, r3 = TAB[(i, k)]; eq[r3][8 * k + j] -= s3
        rows += eq
    return rows
L = leibniz()
der, free = nullspace(L, 64)
print(f"Leibniz system: {len(L)} equations, 64 unknowns, rank {64 - len(der)}, derivations {len(der)}")
inso7 = all(D[8 * k] == 0 and D[k] == 0 and D[8 * k + i] == -D[8 * i + k] for D in der for k in range(8) for i in range(8))
pairs = [(p, q) for p in range(1, 8) for q in range(p + 1, 8)]
L21 = [[row[8 * p + q] - row[8 * q + p] for p, q in pairs] for row in L]
der21, _ = nullspace(L21, 21)
print(f"inside so(7): {inso7}; so(7) has {len(pairs)} maps, Leibniz leaves {len(der21)} = {len(pairs)} - {len(pairs) - len(der21)}")
mat = lambda f: [f(e(i))[k] for k in range(8) for i in range(8)]   # matrix of a map, as 64 entries
schafer = [mat(lambda x, a=a, b=b: add(br(br(e(a), e(b)), x), sc(-3, add(mul(mul(e(a), e(b)), x),
           sc(-1, mul(e(a), mul(e(b), x))))))) for a, b in pairs]
okS = all(sum(r * d for r, d in zip(row, D)) == 0 for D in schafer for row in L)
spanS = 21 - len(nullspace(list(map(list, zip(*schafer))), 21)[0])
print(f"Schafer derivations D(e_a, e_b) = [[e_a, e_b], x] - 3 (e_a, e_b, x): Leibniz {okS}, span {spanS}")
assert len(der) == len(der21) == spanS == 14 and inso7 and okS
blocks = {(4, 5), (5, 4), (2, 6), (6, 2), (1, 3), (3, 1)}  # planes that e7 turns: e7 e4 = e5, e7 e2 = e6, e7 e1 = e3
pin = [[1 if v == 8 * k + i else 0 for v in range(64)] for k in range(8) for i in range(8) if (k, i) not in blocks]
tor, _ = nullspace(L + pin, 64)
fix7 = nullspace(L + [[int(v == 8 * k + 7) for v in range(64)] for k in range(8)], 64)[0]
H = [[[D[8 * k + i] for i in range(8)] for k in range(8)] for D in tor]
print(f"torus: {len(tor)} commuting derivations; angles on (e4,e5), (e2,e6), (e1,e3):",
      "; ".join(f"H{n + 1} = ({h[5][4]}, {h[6][2]}, {h[3][1]})" for n, h in enumerate(H)))
print(f"derivations that fix e7: {len(fix7)}, the dimension of sl(3), 3 x 3 - 1 = {3 * 3 - 1}")
assert len(fix7) == 3 * 3 - 1 and len(tor) == 2 and all(h[5][4] + h[6][2] + h[3][1] == 0 for h in H)
mm = lambda P, Q: [[sum(P[i][k] * Q[k][j] for k in range(len(Q))) for j in range(len(Q[0]))] for i in range(len(P))]
G = [[[D[8 * k + i] for i in range(8)] for k in range(8)] for D in der]
def ad(h):                                  # ad h on g2, in the coordinates given by the free unknowns
    cols = [[x - y for a, b in zip(mm(h, g), mm(g, h)) for x, y in zip(a, b)] for g in G]
    return [[c[f] for c in cols] for f in free]
def roots(A1, A2, d):                       # real planes where A1 = p J and A2 = q J with J^2 = -1
    found, I = {}, [[int(i == j) for j in range(d)] for i in range(d)]
    for p, q in product(range(-4, 5), repeat=2):
        if (p, q) > (0, 0):
            rows = [[q * x - p * y for x, y in zip(r1, r2)] for r1, r2 in zip(A1, A2)]
            for M, s in ((A1, p), (A2, q)):
                rows += [[x + s * s * y for x, y in zip(r, i)] for r, i in zip(mm(M, M), I)]
            k = len(nullspace(rows, d)[0])
            if k: found[(p, q)] = found[(-p, -q)] = k // 2
    return found
A1, A2 = ad(H[0]), ad(H[1])
R = roots(A1, A2, 14); zero = len(nullspace(A1 + A2, 14)[0])
W7 = roots(H[0], H[1], 8)
K = [[-int(sum(mm(P, Q)[i][i] for i in range(14))) for Q in (A1, A2)] for P in (A1, A2)]   # minus the Killing
T = [[-int(sum(mm(P, Q)[i][i] for i in range(8))) for Q in H] for P in H]            # form: positive here
det = K[0][0] * K[1][1] - K[0][1] * K[1][0]
ip = lambda a, b: Fr(a[0] * K[1][1] * b[0] - a[0] * K[0][1] * b[1] - a[1] * K[1][0] * b[0] + a[1] * K[0][0] * b[1], det)
lens = sorted({ip(r, r) for r in R})
print(f"roots of g2 (alpha(H1), alpha(H2)): {sorted(R)}; zero weight {zero}; {len(R)} + {zero} = {len(R) + zero}")
print(f"minus Killing form on the torus {K}; minus trace on the octonions {T}; ratio {Fr(K[0][0], T[0][0])}")
short = sorted(r for r in R if ip(r, r) == lens[0])
print(f"squared lengths {lens[0]} and {lens[1]}, long / short = {lens[1] / lens[0]}; short roots = weights of e1..e7: {short == sorted(W7)}")
assert len(R) == 12 and zero == 2 and short == sorted(W7) and K == [[4 * x for x in r] for r in T] and lens[1] / lens[0] == 3
c4 = sorted({4 * ip(a, b) ** 2 / (ip(a, a) * ip(b, b)) for a in R for b in R})
pos = [r for r in R if 10 * r[0] + r[1] > 0]
simple = [r for r in pos if not any((r[0] - a[0], r[1] - a[1]) in pos for a in pos)]
simple.sort(key=lambda r: ip(r, r))
C = [[int(2 * ip(a, b) / ip(b, b)) for b in simple] for a in simple]
print(f"4 cos^2 between roots: {', '.join(map(str, c4))}; simple roots {simple}; Cartan matrix {C}")
assert C == [[2, -1], [-3, 2]] and len(pos) == 6
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
e1 e2 = 1 e4 ; e2 e3 = 1 e5 ; e3 e4 = 1 e6
[e1, e2] = 2 e4 ; [e1, e2] / (e1 x e2) = 2
Jacobi sum J(e1, e2, e3) = 12 e6 ; cross-product sum = 3 e6 ; associator = -2 e6
Malcev at (e1, e2, e3): J(e1, e2, [e1, e3]) = 24 e5 ; [J(e1, e2, e3), e1] = 24 e5
basis triples: 343; Jacobi fails on 168 = 210 - 42; Malcev fails on 0; polarised Malcev fails on 0 of 2401
sedenions, one more doubling: Malcev fails on 672 of 3375 basis triples
Leibniz system: 512 equations, 64 unknowns, rank 50, derivations 14
inside so(7): True; so(7) has 21 maps, Leibniz leaves 14 = 21 - 7
Schafer derivations D(e_a, e_b) = [[e_a, e_b], x] - 3 (e_a, e_b, x): Leibniz True, span 14
torus: 2 commuting derivations; angles on (e4,e5), (e2,e6), (e1,e3): H1 = (1, 0, -1); H2 = (0, 1, -1)
derivations that fix e7: 8, the dimension of sl(3), 3 x 3 - 1 = 8
roots of g2 (alpha(H1), alpha(H2)): [(-2, -1), (-1, -2), (-1, -1), (-1, 0), (-1, 1), (0, -1), (0, 1), (1, -1), (1, 0), (1, 1), (1, 2), (2, 1)]; zero weight 2; 12 + 2 = 14
minus Killing form on the torus [[16, 8], [8, 16]]; minus trace on the octonions [[4, 2], [2, 4]]; ratio 4
squared lengths 1/12 and 1/4, long / short = 3; short roots = weights of e1..e7: True
4 cos^2 between roots: 0, 1, 3, 4; simple roots [(0, 1), (1, -1)]; Cartan matrix [[2, -1], [-3, 2]]
ALL CHECKS PASS
```

### Rust

```rust
// Malcev algebras and G2 -- the check behind the card.  std only, exact fractions.
// Same roads as the Python check: the Jacobi sum against 4 x the cross product and -6 x the
// associator; Malcev on basis triples against its polarised form; the derivations from the
// 64-unknown Leibniz system against the 21-unknown so(7) system and Schafer's D(a, b);
// root lengths from a torus inside the derivations against G2's Cartan matrix.
use std::collections::BTreeMap;
use std::ops::{Add, Div, Mul, Neg, Sub};

#[derive(Clone, Copy, PartialEq, Debug)]
struct Q(i64, i64);
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i64, d: i64) -> Q { let g = gcd(n, d) * d.signum(); Q(n / g, d / g) }
impl Add for Q { type Output = Q; fn add(self, o: Q) -> Q { q(self.0 * o.1 + o.0 * self.1, self.1 * o.1) } }
impl Sub for Q { type Output = Q; fn sub(self, o: Q) -> Q { self + (-o) } }
impl Neg for Q { type Output = Q; fn neg(self) -> Q { Q(-self.0, self.1) } }
impl Mul for Q { type Output = Q; fn mul(self, o: Q) -> Q { q(self.0 * o.0, self.1 * o.1) } }
impl Div for Q { type Output = Q; fn div(self, o: Q) -> Q { q(self.0 * o.1, self.1 * o.0) } }
impl std::fmt::Display for Q { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
    if self.1 == 1 { write!(f, "{}", self.0) } else { write!(f, "{}/{}", self.0, self.1) } } }
fn less(a: &Q, b: &Q) -> std::cmp::Ordering { (a.0 * b.1).cmp(&(b.0 * a.1)) }
fn z(n: i64) -> Q { Q(n, 1) }
type Tab = Vec<Vec<(i64, usize)>>;
type M = Vec<Vec<Q>>;
fn octonions() -> Tab { // t[i][j] = (sign, k): e_i e_j = sign e_k, e_0 = 1; Fano lines e_i e_(i+1) = e_(i+3)
    let mut t = vec![vec![(0i64, 0usize); 8]; 8];
    for i in 0..8 { t[0][i] = (1, i); t[i][0] = (1, i); if i > 0 { t[i][i] = (-1, 0); } }
    for s in 0..7 { let (a, b, c) = (s % 7 + 1, (s + 1) % 7 + 1, (s + 3) % 7 + 1);
        for (x, y, w) in [(a, b, c), (b, c, a), (c, a, b)] { t[x][y] = (1, w); t[y][x] = (-1, w); } }
    t
}
fn double(tab: &Tab) -> Tab { // Cayley-Dickson: (a, b)(c, d) = (ac - d*b, da + bc*)
    let n = tab.len(); let mut t = vec![vec![(0i64, 0usize); 2 * n]; 2 * n];
    for i in 0..n { for j in 0..n { let cj = if j == 0 { 1 } else { -1 };
        let (s, k) = tab[i][j]; t[i][j] = (s, k); t[i + n][j] = (s * cj, k + n);
        let (s, k) = tab[j][i]; t[i][j + n] = (s, k + n); t[i + n][j + n] = (-s * cj, k); } }
    t
}
fn mul(u: &[i64], v: &[i64], t: &Tab) -> Vec<i64> {
    let mut w = vec![0; u.len()];
    for i in 0..u.len() { for j in 0..u.len() { if u[i] != 0 && v[j] != 0 { let (s, k) = t[i][j]; w[k] += s * u[i] * v[j]; } } }
    w
}
fn add(a: &[i64], b: &[i64], c: i64) -> Vec<i64> { a.iter().zip(b).map(|(x, y)| x + c * y).collect() }
fn br(u: &[i64], v: &[i64], t: &Tab) -> Vec<i64> { add(&mul(u, v, t), &mul(v, u, t), -1) }
fn jac(x: &[i64], y: &[i64], w: &[i64], t: &Tab) -> Vec<i64> { add(&add(&br(x, &br(y, w, t), t), &br(y, &br(w, x, t), t), 1), &br(w, &br(x, y, t), t), 1) }
fn malcev(x: &[i64], y: &[i64], w: &[i64], t: &Tab) -> Vec<i64> { add(&jac(x, y, &br(x, w, t), t), &br(&jac(x, y, w, t), x, t), -1) } // J(x,y,[x,z]) - [J(x,y,z),x]
fn e(i: usize, n: usize) -> Vec<i64> { (0..n).map(|k| if k == i { 1 } else { 0 }).collect() }
fn nz(v: &[i64]) -> bool { v.iter().any(|&c| c != 0) }
fn show(v: &[i64]) -> String {
    let s: Vec<String> = v.iter().enumerate().filter(|p| *p.1 != 0).map(|(k, c)| format!("{} e{}", c, k)).collect();
    if s.is_empty() { "0".to_string() } else { s.join(" + ") }
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn nullspace(rows: &[Vec<Q>], n: usize) -> (M, Vec<usize>) { // exact Gauss-Jordan
    let mut m: M = rows.iter().filter(|r| r.iter().any(|x| x.0 != 0)).cloned().collect();
    let (mut piv, mut r) = (vec![], 0);
    for c in 0..n {
        let p = match (r..m.len()).find(|&i| m[i][c].0 != 0) { Some(p) => p, None => continue };
        m.swap(r, p); let lead = m[r][c]; m[r] = m[r].iter().map(|&x| x / lead).collect();
        for i in 0..m.len() { if i != r && m[i][c].0 != 0 { let f = m[i][c]; m[i] = (0..n).map(|k| m[i][k] - f * m[r][k]).collect(); } }
        piv.push(c); r += 1;
    }
    let free: Vec<usize> = (0..n).filter(|c| !piv.contains(c)).collect();
    let basis = free.iter().map(|&f| { let mut v = vec![z(0); n]; v[f] = z(1);
        for (i, &c) in piv.iter().enumerate() { v[c] = -m[i][f]; } v }).collect();
    (basis, free)
}
fn qs(rows: &[Vec<i64>]) -> M { rows.iter().map(|r| r.iter().map(|&x| z(x)).collect()).collect() }
fn leibniz(t: &Tab) -> Vec<Vec<i64>> { // unknown D[k][i] = coefficient of e_k in D(e_i), index 8k + i
    let mut rows = vec![];
    for i in 0..8 { for j in 0..8 { let (s, m) = t[i][j]; let mut eq = vec![vec![0i64; 64]; 8];
        for k in 0..8 { eq[k][8 * k + m] += s;
            let (s2, r2) = t[k][j]; eq[r2][8 * k + i] -= s2;
            let (s3, r3) = t[i][k]; eq[r3][8 * k + j] -= s3; }
        rows.extend(eq); } }
    rows
}
fn mm(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(z(0), |s, k| s + a[i][k] * b[k][j])).collect()).collect() }
fn tr(a: &M) -> i64 { let t = (0..a.len()).fold(z(0), |s, i| s + a[i][i]); assert!(t.1 == 1); t.0 }
fn as_mat(d: &[Q]) -> M { (0..8).map(|k| (0..8).map(|i| d[8 * k + i]).collect()).collect() }
fn roots(a1: &M, a2: &M) -> BTreeMap<(i64, i64), usize> { // planes where A1 = p J, A2 = q J, J^2 = -1
    let (d, s1, s2, mut found) = (a1.len(), mm(a1, a1), mm(a2, a2), BTreeMap::new());
    for p in -4i64..5 { for qq in -4i64..5 { if !(p > 0 || (p == 0 && qq > 0)) { continue; }
        let mut rows: M = (0..d).map(|i| (0..d).map(|j| z(qq) * a1[i][j] - z(p) * a2[i][j]).collect()).collect();
        for (s, sq) in [(p, &s1), (qq, &s2)] { for i in 0..d { rows.push((0..d).map(|j| sq[i][j] + z(s * s * (i == j) as i64)).collect()); } }
        let k = nullspace(&rows, d).0.len();
        if k > 0 { found.insert((p, qq), k / 2); found.insert((-p, -qq), k / 2); } } }
    found
}
fn main() {
    let (t, o) = (octonions(), |i: usize| e(i, 8));
    println!("e1 e2 = {} ; e2 e3 = {} ; e3 e4 = {}", show(&mul(&o(1), &o(2), &t)), show(&mul(&o(2), &o(3), &t)), show(&mul(&o(3), &o(4), &t)));
    let j = jac(&o(1), &o(2), &o(3), &t);
    let a = add(&mul(&mul(&o(1), &o(2), &t), &o(3), &t), &mul(&o(1), &mul(&o(2), &o(3), &t), &t), -1);
    let cross = |u: &[i64], v: &[i64]| { let mut w = mul(u, v, &t); w[0] = 0; w };
    let x = add(&add(&cross(&o(1), &cross(&o(2), &o(3))), &cross(&o(2), &cross(&o(3), &o(1))), 1), &cross(&o(3), &cross(&o(1), &o(2))), 1);
    println!("[e1, e2] = {} ; [e1, e2] / (e1 x e2) = {}", show(&br(&o(1), &o(2), &t)), br(&o(1), &o(2), &t)[4] / cross(&o(1), &o(2))[4]);
    println!("Jacobi sum J(e1, e2, e3) = {} ; cross-product sum = {} ; associator = {}", show(&j), show(&x), show(&a));
    assert!(j == add(&vec![0; 8], &x, 4) && j == add(&vec![0; 8], &a, -6) && nz(&j));
    println!("Malcev at (e1, e2, e3): J(e1, e2, [e1, e3]) = {} ; [J(e1, e2, e3), e1] = {}", show(&jac(&o(1), &o(2), &br(&o(1), &o(3), &t), &t)), show(&br(&j, &o(1), &t)));
    let (mut bad_j, mut bad_m, mut pol, mut onl) = (0i64, 0i64, 0i64, 0i64);
    for i in 1..8 { for k in 1..8 { for l in 1..8 {
        bad_j += nz(&jac(&o(i), &o(k), &o(l), &t)) as i64; bad_m += nz(&malcev(&o(i), &o(k), &o(l), &t)) as i64;
        onl += (i != k && k != l && l != i && t[i][k].1 == l) as i64; // on a Fano line
        for b in 1..8 { let s = add(&malcev(&add(&o(i), &o(b), 1), &o(k), &o(l), &t), &malcev(&o(i), &o(k), &o(l), &t), -1);
            pol += nz(&add(&s, &malcev(&o(b), &o(k), &o(l), &t), -1)) as i64; } } } }
    println!("basis triples: 343; Jacobi fails on {} = 210 - {}; Malcev fails on {}; polarised Malcev fails on {} of 2401", bad_j, onl, bad_m, pol);
    assert!(bad_j == 7 * 6 * 5 - onl && bad_m == 0 && pol == 0);
    let (s16, mut bad_s) = (double(&t), 0);
    for i in 1..16 { for k in 1..16 { for l in 1..16 { bad_s += nz(&malcev(&e(i, 16), &e(k, 16), &e(l, 16), &s16)) as i64; } } }
    println!("sedenions, one more doubling: Malcev fails on {} of 3375 basis triples", bad_s);
    assert!(bad_s > 0);
    let l = leibniz(&t);
    let (der, free) = nullspace(&qs(&l), 64);
    println!("Leibniz system: {} equations, 64 unknowns, rank {}, derivations {}", l.len(), 64 - der.len(), der.len());
    let inso7 = der.iter().all(|d| (0..8).all(|k| d[8 * k].0 == 0 && d[k].0 == 0 && (0..8).all(|i| d[8 * k + i] == -d[8 * i + k])));
    let pairs: Vec<(usize, usize)> = (1..8).flat_map(|p| (p + 1..8).map(move |r| (p, r))).collect();
    let l21: Vec<Vec<i64>> = l.iter().map(|row| pairs.iter().map(|&(p, r)| row[8 * p + r] - row[8 * r + p]).collect()).collect();
    let der21 = nullspace(&qs(&l21), 21).0;
    println!("inside so(7): {}; so(7) has 21 maps, Leibniz leaves {} = 21 - {}", tf(inso7), der21.len(), 21 - der21.len());
    let schafer: Vec<Vec<i64>> = pairs.iter().map(|&(p, r)| {
        let f = |xx: &[i64]| add(&br(&br(&o(p), &o(r), &t), xx, &t), &add(&mul(&mul(&o(p), &o(r), &t), xx, &t), &mul(&o(p), &mul(&o(r), xx, &t), &t), -1), -3);
        let cols: Vec<Vec<i64>> = (0..8).map(|i| f(&o(i))).collect(); (0..64).map(|v| cols[v % 8][v / 8]).collect() }).collect();
    let ok_s = schafer.iter().all(|d| l.iter().all(|row| row.iter().zip(d).map(|(a, b)| a * b).sum::<i64>() == 0));
    let st: Vec<Vec<i64>> = (0..64).map(|v| schafer.iter().map(|d| d[v]).collect()).collect();
    let span_s = 21 - nullspace(&qs(&st), 21).0.len();
    println!("Schafer derivations D(e_a, e_b) = [[e_a, e_b], x] - 3 (e_a, e_b, x): Leibniz {}, span {}", tf(ok_s), span_s);
    assert!(der.len() == 14 && der21.len() == 14 && span_s == 14 && inso7 && ok_s);
    let blocks = [(4, 5), (5, 4), (2, 6), (6, 2), (1, 3), (3, 1)]; // planes that e7 turns: e7 e4 = e5, e7 e2 = e6, e7 e1 = e3
    let mut lp = qs(&l); for k in 0..8 { for i in 0..8 { if !blocks.contains(&(k, i)) { lp.push((0..64).map(|v| z((v == 8 * k + i) as i64)).collect()); } } }
    let h: Vec<M> = nullspace(&lp, 64).0.iter().map(|d| as_mat(d)).collect();
    let ang: Vec<String> = h.iter().enumerate().map(|(n, m)| format!("H{} = ({}, {}, {})", n + 1, m[5][4], m[6][2], m[3][1])).collect();
    println!("torus: {} commuting derivations; angles on (e4,e5), (e2,e6), (e1,e3): {}", h.len(), ang.join("; "));
    let mut l7 = qs(&l); for k in 0..8 { l7.push((0..64).map(|v| z((v == 8 * k + 7) as i64)).collect()); }
    let fix7 = nullspace(&l7, 64).0.len();
    println!("derivations that fix e7: {}, the dimension of sl(3), 3 x 3 - 1 = {}", fix7, 3 * 3 - 1);
    assert!(fix7 == 3 * 3 - 1 && h.len() == 2 && h.iter().all(|m| m[5][4] + m[6][2] + m[3][1] == z(0)));
    let g: Vec<M> = der.iter().map(|d| as_mat(d)).collect();
    let ad = |hm: &M| -> M { // ad h on g2, in the coordinates given by the free unknowns
        let cols: Vec<Vec<Q>> = g.iter().map(|gm| { let (p, r) = (mm(hm, gm), mm(gm, hm)); (0..64).map(|v| p[v / 8][v % 8] - r[v / 8][v % 8]).collect() }).collect();
        free.iter().map(|&f| cols.iter().map(|c| c[f]).collect()).collect() };
    let (a1, a2) = (ad(&h[0]), ad(&h[1]));
    let rt = roots(&a1, &a2);
    let zero = nullspace(&[a1.clone(), a2.clone()].concat(), 14).0.len();
    let w7 = roots(&h[0], &h[1]);
    let kf: Vec<Vec<i64>> = [&a1, &a2].iter().map(|p| [&a1, &a2].iter().map(|r| -tr(&mm(p, r))).collect()).collect();
    let tf7: Vec<Vec<i64>> = h.iter().map(|p| h.iter().map(|r| -tr(&mm(p, r))).collect()).collect();
    let det = kf[0][0] * kf[1][1] - kf[0][1] * kf[1][0];
    let ip = |a: &(i64, i64), b: &(i64, i64)| q(a.0 * kf[1][1] * b.0 - a.0 * kf[0][1] * b.1 - a.1 * kf[1][0] * b.0 + a.1 * kf[0][0] * b.1, det);
    let keys: Vec<(i64, i64)> = rt.keys().cloned().collect();
    let mut lens: Vec<Q> = keys.iter().map(|r| ip(r, r)).collect();
    lens.sort_by(less); lens.dedup();
    println!("roots of g2 (alpha(H1), alpha(H2)): {:?}; zero weight {}; {} + {} = {}", keys, zero, keys.len(), zero, keys.len() + zero);
    println!("minus Killing form on the torus {:?}; minus trace on the octonions {:?}; ratio {}", kf, tf7, q(kf[0][0], tf7[0][0]));
    let short: Vec<(i64, i64)> = keys.iter().filter(|r| ip(r, r) == lens[0]).cloned().collect();
    let w7k: Vec<(i64, i64)> = w7.keys().cloned().collect();
    println!("squared lengths {} and {}, long / short = {}; short roots = weights of e1..e7: {}", lens[0], lens[1], lens[1] / lens[0], tf(short == w7k));
    let k4: Vec<Vec<i64>> = tf7.iter().map(|r| r.iter().map(|x| 4 * x).collect()).collect();
    assert!(keys.len() == 12 && zero == 2 && short == w7k && kf == k4 && lens[1] / lens[0] == z(3));
    let mut c4: Vec<Q> = keys.iter().flat_map(|a| keys.iter().map(move |b| (a, b))).map(|(a, b)| z(4) * ip(a, b) * ip(a, b) / (ip(a, a) * ip(b, b))).collect();
    c4.sort_by(less); c4.dedup();
    let pos: Vec<(i64, i64)> = keys.iter().filter(|r| 10 * r.0 + r.1 > 0).cloned().collect();
    let mut simple: Vec<(i64, i64)> = pos.iter().filter(|r| !pos.iter().any(|a| pos.contains(&(r.0 - a.0, r.1 - a.1)))).cloned().collect();
    simple.sort_by(|a, b| less(&ip(a, a), &ip(b, b)));
    let c: Vec<Vec<i64>> = simple.iter().map(|a| simple.iter().map(|b| { let v = z(2) * ip(a, b) / ip(b, b); v.0 / v.1 }).collect()).collect();
    let c4s: Vec<String> = c4.iter().map(|x| x.to_string()).collect();
    println!("4 cos^2 between roots: {}; simple roots {:?}; Cartan matrix {:?}", c4s.join(", "), simple, c);
    assert!(c == vec![vec![2, -1], vec![-3, 2]] && pos.len() == 6);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
e1 e2 = 1 e4 ; e2 e3 = 1 e5 ; e3 e4 = 1 e6
[e1, e2] = 2 e4 ; [e1, e2] / (e1 x e2) = 2
Jacobi sum J(e1, e2, e3) = 12 e6 ; cross-product sum = 3 e6 ; associator = -2 e6
Malcev at (e1, e2, e3): J(e1, e2, [e1, e3]) = 24 e5 ; [J(e1, e2, e3), e1] = 24 e5
basis triples: 343; Jacobi fails on 168 = 210 - 42; Malcev fails on 0; polarised Malcev fails on 0 of 2401
sedenions, one more doubling: Malcev fails on 672 of 3375 basis triples
Leibniz system: 512 equations, 64 unknowns, rank 50, derivations 14
inside so(7): True; so(7) has 21 maps, Leibniz leaves 14 = 21 - 7
Schafer derivations D(e_a, e_b) = [[e_a, e_b], x] - 3 (e_a, e_b, x): Leibniz True, span 14
torus: 2 commuting derivations; angles on (e4,e5), (e2,e6), (e1,e3): H1 = (1, 0, -1); H2 = (0, 1, -1)
derivations that fix e7: 8, the dimension of sl(3), 3 x 3 - 1 = 8
roots of g2 (alpha(H1), alpha(H2)): [(-2, -1), (-1, -2), (-1, -1), (-1, 0), (-1, 1), (0, -1), (0, 1), (1, -1), (1, 0), (1, 1), (1, 2), (2, 1)]; zero weight 2; 12 + 2 = 14
minus Killing form on the torus [[16, 8], [8, 16]]; minus trace on the octonions [[4, 2], [2, 4]]; ratio 4
squared lengths 1/12 and 1/4, long / short = 3; short roots = weights of e1..e7: True
4 cos^2 between roots: 0, 1, 3, 4; simple roots [(0, 1), (1, -1)]; Cartan matrix [[2, -1], [-3, 2]]
ALL CHECKS PASS
```

### Lean

Lean writes out the card's octonion table and proves the identities for all imaginary octonions and all derivations.

- Take any imaginary octonions $`x, y, z`$. Then $`J(x, y, [x, z]) = [J(x, y, z), x]`$, Malcev's identity.
- The Jacobi identity fails: $`J(e_1, e_2, e_3) = 12 e_6`$, not 0.
- The derivations of the octonions form a 14-dimensional space.
- Take two derivations $`D_1, D_2`$. Then $`D_1 D_2 - D_2 D_1`$ is again a derivation, so they form a Lie algebra.
- Take any derivation $`D`$. Then $`D(1) = 0`$ and the matrix of $`D`$ is antisymmetric, so $`D`$ lies in $`\mathfrak{so}(7)`$.
- The rule $`e_i e_{i+1} = e_{i+3}`$ holds on all seven lines of the table.
- The bracket $`[e_1, e_2]`$ is $`2 e_4`$, twice the cross product $`e_1 \times e_2 = e_4`$.
- On $`e_1, e_2, e_3`$ the associator is $`-2 e_6`$, and the cross product's Jacobi sum is $`3 e_6`$.
- On $`e_1, e_2, e_3`$ both sides of Malcev's identity are $`24 e_5`$, with $`[e_1, e_3] = 2 e_7`$.
- On the line $`e_1, e_2, e_4`$ the associator and the Jacobi sum are both 0.

The 168 Jacobi failures, the sedenions, the maps $`D_{a, b}`$ and the G2 roots are left to the Python and Rust checks.

```lean
-- Malcev algebras and G2: the commutator of the imaginary octonions fails the Jacobi identity but obeys Malcev's identity, and the derivations of the octonions form a 14-dimensional Lie algebra of rotation generators.
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.Submodule.Lattice
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Data.Fin.VecNotation
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Fin.Tuple
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

open Finset

namespace MalcevG2

/-- Index of the product of two basis units: `e_i e_j = sgn i j • e_(idx i j)`, with `e_0 = 1`.
This is the card's table, built from `e_i e_(i+1) = e_(i+3)` (indices mod 7) read round each
of the seven lines, with `e_i² = -1` and swapping two imaginary units flipping the sign. -/
def idx : Fin 8 → Fin 8 → Fin 8 :=
  ![![0, 1, 2, 3, 4, 5, 6, 7],
    ![1, 0, 4, 7, 2, 6, 5, 3],
    ![2, 4, 0, 5, 1, 3, 7, 6],
    ![3, 7, 5, 0, 6, 2, 4, 1],
    ![4, 2, 1, 6, 0, 7, 3, 5],
    ![5, 6, 3, 2, 7, 0, 1, 4],
    ![6, 5, 7, 4, 3, 1, 0, 2],
    ![7, 3, 6, 1, 5, 4, 2, 0]]

/-- Sign of the product of two basis units: `e_i e_j = sgn i j • e_(idx i j)`. -/
def sgn : Fin 8 → Fin 8 → ℤ :=
  ![![1, 1, 1, 1, 1, 1, 1, 1],
    ![1, -1, 1, 1, -1, 1, -1, -1],
    ![1, -1, -1, 1, 1, -1, 1, -1],
    ![1, -1, -1, -1, 1, 1, -1, 1],
    ![1, 1, -1, -1, -1, 1, 1, -1],
    ![1, -1, 1, -1, -1, -1, 1, 1],
    ![1, 1, -1, 1, -1, -1, -1, 1],
    ![1, 1, 1, -1, 1, -1, -1, -1]]

variable {R : Type*} [CommRing R]

/-- The octonion product of two elements written in coordinates on `e_0 = 1, e_1, …, e_7`,
extended bilinearly from the table. Mathlib has no octonions, so the table is written out. -/
def omul (x y : Fin 8 → R) : Fin 8 → R :=
  fun k => ∑ i, ∑ j, if idx i j = k then (sgn i j : R) * x i * y j else 0

/-- The basis unit `e_i`. -/
def e (i : Fin 8) : Fin 8 → R := Pi.single i 1

/-- The commutator `[x, y] = xy - yx`. -/
def obr (x y : Fin 8 → R) : Fin 8 → R := omul x y - omul y x

/-- The Jacobi sum `J(x, y, z) = [x, [y, z]] + [y, [z, x]] + [z, [x, y]]`. -/
def jac (x y z : Fin 8 → R) : Fin 8 → R :=
  obr x (obr y z) + obr y (obr z x) + obr z (obr x y)

/-- The associator `(x, y, z) = (xy)z - x(yz)`. -/
def assoc (x y z : Fin 8 → R) : Fin 8 → R := omul (omul x y) z - omul x (omul y z)

/-- The 7-dimensional cross product: the imaginary part of the product. -/
def cross (x y : Fin 8 → R) : Fin 8 → R := Function.update (omul x y) 0 0

/-- The derivations of the real octonions: the linear maps `D` with the product rule
`D(xy) = D(x) y + x D(y)` for all octonions `x`, `y`. -/
def octDer : Submodule ℝ (Module.End ℝ (Fin 8 → ℝ)) where
  carrier := {D | ∀ x y, D (omul x y) = omul (D x) y + omul x (D y)}
  zero_mem' := by
    intro x y
    ext k
    simp [omul]
  add_mem' := by
    intro D₁ D₂ h₁ h₂ x y
    simp only [Set.mem_ofPred_eq] at h₁ h₂
    ext k
    simp only [LinearMap.add_apply, Pi.add_apply, h₁, h₂, omul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    split_ifs <;> ring
  smul_mem' := by
    intro c D h x y
    simp only [Set.mem_ofPred_eq] at h
    ext k
    simp only [LinearMap.smul_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul, h, omul,
      Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    split_ifs <;> ring

theorem omul_apply (x y : Fin 8 → R) : omul x y =
    ![x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3 - x 4 * y 4 - x 5 * y 5 - x 6 * y 6 - x 7 * y 7,
      x 0 * y 1 + x 1 * y 0 + x 2 * y 4 + x 3 * y 7 - x 4 * y 2 + x 5 * y 6 - x 6 * y 5 - x 7 * y 3,
      x 0 * y 2 - x 1 * y 4 + x 2 * y 0 + x 3 * y 5 + x 4 * y 1 - x 5 * y 3 + x 6 * y 7 - x 7 * y 6,
      x 0 * y 3 - x 1 * y 7 - x 2 * y 5 + x 3 * y 0 + x 4 * y 6 + x 5 * y 2 - x 6 * y 4 + x 7 * y 1,
      x 0 * y 4 + x 1 * y 2 - x 2 * y 1 - x 3 * y 6 + x 4 * y 0 + x 5 * y 7 + x 6 * y 3 - x 7 * y 5,
      x 0 * y 5 - x 1 * y 6 + x 2 * y 3 - x 3 * y 2 - x 4 * y 7 + x 5 * y 0 + x 6 * y 1 + x 7 * y 4,
      x 0 * y 6 + x 1 * y 5 - x 2 * y 7 + x 3 * y 4 - x 4 * y 3 - x 5 * y 1 + x 6 * y 0 + x 7 * y 2,
      x 0 * y 7 + x 1 * y 3 + x 2 * y 6 - x 3 * y 1 + x 4 * y 5 - x 5 * y 4 - x 6 * y 2 + x 7 * y 0] := by
  ext k
  fin_cases k <;> simp [omul, Fin.sum_univ_eight, idx, sgn] <;> ring

theorem obr_vec (a1 a2 a3 a4 a5 a6 a7 b1 b2 b3 b4 b5 b6 b7 : R) :
    obr ![0, a1, a2, a3, a4, a5, a6, a7] ![0, b1, b2, b3, b4, b5, b6, b7] =
      ![0,
        2 * (a2 * b4 - a4 * b2) + 2 * (a3 * b7 - a7 * b3) + 2 * (a5 * b6 - a6 * b5),
        -2 * (a1 * b4 - a4 * b1) + 2 * (a3 * b5 - a5 * b3) + 2 * (a6 * b7 - a7 * b6),
        -2 * (a1 * b7 - a7 * b1) - 2 * (a2 * b5 - a5 * b2) + 2 * (a4 * b6 - a6 * b4),
        2 * (a1 * b2 - a2 * b1) - 2 * (a3 * b6 - a6 * b3) + 2 * (a5 * b7 - a7 * b5),
        -2 * (a1 * b6 - a6 * b1) + 2 * (a2 * b3 - a3 * b2) - 2 * (a4 * b7 - a7 * b4),
        2 * (a1 * b5 - a5 * b1) - 2 * (a2 * b7 - a7 * b2) + 2 * (a3 * b4 - a4 * b3),
        2 * (a1 * b3 - a3 * b1) + 2 * (a2 * b6 - a6 * b2) + 2 * (a4 * b5 - a5 * b4)] := by
  rw [obr, omul_apply, omul_apply]
  ext k
  fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Pi.sub_apply,
    Matrix.cons_val, Fin.isValue] <;> ring

theorem malcev_vec (a1 a2 a3 a4 a5 a6 a7 b1 b2 b3 b4 b5 b6 b7 c1 c2 c3 c4 c5 c6 c7 : R) :
    jac ![0, a1, a2, a3, a4, a5, a6, a7] ![0, b1, b2, b3, b4, b5, b6, b7]
        (obr ![0, a1, a2, a3, a4, a5, a6, a7] ![0, c1, c2, c3, c4, c5, c6, c7]) =
      obr (jac ![0, a1, a2, a3, a4, a5, a6, a7] ![0, b1, b2, b3, b4, b5, b6, b7]
        ![0, c1, c2, c3, c4, c5, c6, c7]) ![0, a1, a2, a3, a4, a5, a6, a7] := by
  simp only [jac, obr_vec, Matrix.cons_add_cons, add_zero, Matrix.empty_add_empty]
  ext k
  fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val,
    Fin.isValue] <;> ring

theorem omul_sub_left (a b y : Fin 8 → R) : omul (a - b) y = omul a y - omul b y := by
  simp only [omul_apply]
  ext k
  fin_cases k <;> simp <;> ring

theorem omul_sub_right (x a b : Fin 8 → R) : omul x (a - b) = omul x a - omul x b := by
  simp only [omul_apply]
  ext k
  fin_cases k <;> simp <;> ring

theorem omul_e_right (x : Fin 8 → R) (j k : Fin 8) :
    omul x (e j) k = ∑ a, if idx a j = k then (sgn a j : R) * x a else 0 := by
  unfold omul
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_eq_single j]
  · simp [e]
  · intro b _ hb
    simp [e, hb]
  · simp

theorem omul_e_left (i : Fin 8) (y : Fin 8 → R) (k : Fin 8) :
    omul (e i) y k = ∑ b, if idx i b = k then (sgn i b : R) * y b else 0 := by
  unfold omul
  rw [Finset.sum_eq_single i]
  · simp [e]
  · intro a _ ha
    simp [e, ha]
  · simp

theorem omul_e_e (i j : Fin 8) : omul (e i) (e j) = (sgn i j : R) • (e (idx i j) : Fin 8 → R) := by
  ext k
  rw [omul_e_left, Finset.sum_eq_single j]
  · by_cases h : idx i j = k
    · subst h
      simp [e]
    · simp [e, h, Ne.symm h]
  · intro b _ hb
    simp [e, hb]
  · simp

theorem key (D : Module.End ℝ (Fin 8 → ℝ)) (hD : D ∈ octDer) (i j k : Fin 8) :
    (sgn i j : ℝ) * D (e (idx i j)) k =
      (∑ a, if idx a j = k then (sgn a j : ℝ) * D (e i) a else 0) +
        ∑ b, if idx i b = k then (sgn i b : ℝ) * D (e j) b else 0 := by
  have hD' : ∀ x y, D (omul x y) = omul (D x) y + omul x (D y) := hD
  have h := congrFun (hD' (e i) (e j)) k
  rw [omul_e_e, map_smul, Pi.add_apply, omul_e_right, omul_e_left] at h
  simpa using h

def gMat (c : Fin 14 → ℝ) : Matrix (Fin 8) (Fin 8) ℝ :=
  Matrix.of ![![0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, -c 5 + c 12, c 2 + c 4, -c 1 - c 13, -c 0, -c 3, -c 8],
    ![0, c 5 - c 12, 0, -c 3 - c 11, c 7 + c 10, -c 6 + c 8, -c 4, -c 9],
    ![0, -c 2 - c 4, c 3 + c 11, 0, c 0 - c 9, -c 1, -c 5, -c 10],
    ![0, c 1 + c 13, -c 7 - c 10, -c 0 + c 9, 0, -c 2, -c 6, -c 11],
    ![0, c 0, c 6 - c 8, c 1, c 2, 0, -c 7, -c 12],
    ![0, c 3, c 4, c 5, c 6, c 7, 0, -c 13],
    ![0, c 8, c 9, c 10, c 11, c 12, c 13, 0]]

set_option maxHeartbeats 4000000 in
theorem der_eq (D : Module.End ℝ (Fin 8 → ℝ)) (hD : D ∈ octDer) (k i : Fin 8) :
    D (e i) k = gMat ![D (e 1) 5, D (e 3) 5, D (e 4) 5, D (e 1) 6, D (e 2) 6, D (e 3) 6, D (e 4) 6, D (e 5) 6, D (e 1) 7, D (e 2) 7, D (e 3) 7, D (e 4) 7, D (e 5) 7, D (e 6) 7] k i := by
  have q0 : -D (e 0) 0 = 0 := by
    have := key D hD 0 0 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q1 : -D (e 0) 1 = 0 := by
    have := key D hD 0 0 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q2 : -D (e 0) 2 = 0 := by
    have := key D hD 0 0 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q3 : -D (e 0) 3 = 0 := by
    have := key D hD 0 0 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q4 : -D (e 0) 4 = 0 := by
    have := key D hD 0 0 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q5 : -D (e 0) 5 = 0 := by
    have := key D hD 0 0 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q6 : -D (e 0) 6 = 0 := by
    have := key D hD 0 0 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q7 : -D (e 0) 7 = 0 := by
    have := key D hD 0 0 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q8 : -D (e 0) 0 + 2 * D (e 1) 1 = 0 := by
    have := key D hD 1 1 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q9 : -2 * D (e 1) 0 - D (e 0) 1 = 0 := by
    have := key D hD 1 1 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q10 : D (e 4) 0 + D (e 2) 1 + D (e 1) 2 = 0 := by
    have := key D hD 1 2 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q11 : -D (e 2) 0 + D (e 4) 1 + D (e 1) 4 = 0 := by
    have := key D hD 1 2 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q12 : -D (e 1) 0 + D (e 4) 2 + D (e 2) 4 = 0 := by
    have := key D hD 1 2 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q13 : D (e 4) 3 - D (e 1) 5 + D (e 2) 7 = 0 := by
    have := key D hD 1 2 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q14 : -D (e 1) 1 - D (e 2) 2 + D (e 4) 4 = 0 := by
    have := key D hD 1 2 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q15 : D (e 1) 3 + D (e 4) 5 + D (e 2) 6 = 0 := by
    have := key D hD 1 2 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q16 : -D (e 2) 5 + D (e 4) 6 - D (e 1) 7 = 0 := by
    have := key D hD 1 2 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q17 : -D (e 2) 3 + D (e 1) 6 + D (e 4) 7 = 0 := by
    have := key D hD 1 2 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q18 : D (e 7) 0 + D (e 3) 1 + D (e 1) 3 = 0 := by
    have := key D hD 1 3 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q19 : -D (e 3) 0 + D (e 7) 1 + D (e 1) 7 = 0 := by
    have := key D hD 1 3 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q20 : D (e 7) 2 + D (e 3) 4 + D (e 1) 5 = 0 := by
    have := key D hD 1 3 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q21 : -D (e 1) 0 + D (e 7) 3 + D (e 3) 7 = 0 := by
    have := key D hD 1 3 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q22 : -D (e 3) 2 + D (e 7) 4 - D (e 1) 6 = 0 := by
    have := key D hD 1 3 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q23 : -D (e 1) 2 + D (e 7) 5 + D (e 3) 6 = 0 := by
    have := key D hD 1 3 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q24 : D (e 1) 4 - D (e 3) 5 + D (e 7) 6 = 0 := by
    have := key D hD 1 3 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q25 : -D (e 1) 1 - D (e 3) 3 + D (e 7) 7 = 0 := by
    have := key D hD 1 3 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q26 : D (e 6) 0 + D (e 5) 1 + D (e 1) 5 = 0 := by
    have := key D hD 1 5 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q27 : -D (e 5) 0 + D (e 6) 1 + D (e 1) 6 = 0 := by
    have := key D hD 1 5 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q28 : D (e 6) 2 - D (e 1) 3 + D (e 5) 4 = 0 := by
    have := key D hD 1 5 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q29 : D (e 1) 2 + D (e 6) 3 + D (e 5) 7 = 0 := by
    have := key D hD 1 5 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q30 : -D (e 5) 2 + D (e 6) 4 + D (e 1) 7 = 0 := by
    have := key D hD 1 5 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q31 : -D (e 1) 0 + D (e 6) 5 + D (e 5) 6 = 0 := by
    have := key D hD 1 5 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q32 : -D (e 1) 1 - D (e 5) 5 + D (e 6) 6 = 0 := by
    have := key D hD 1 5 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q33 : -D (e 5) 3 - D (e 1) 4 + D (e 6) 7 = 0 := by
    have := key D hD 1 5 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q34 : -D (e 4) 0 + D (e 2) 1 + D (e 1) 2 = 0 := by
    have := key D hD 2 1 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q35 : -D (e 2) 0 - D (e 4) 1 - D (e 1) 4 = 0 := by
    have := key D hD 2 1 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q36 : -D (e 0) 0 + 2 * D (e 2) 2 = 0 := by
    have := key D hD 2 2 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q37 : D (e 5) 0 + D (e 3) 2 + D (e 2) 3 = 0 := by
    have := key D hD 2 3 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q38 : D (e 5) 1 - D (e 3) 4 + D (e 2) 7 = 0 := by
    have := key D hD 2 3 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q39 : -D (e 3) 0 + D (e 5) 2 + D (e 2) 5 = 0 := by
    have := key D hD 2 3 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q40 : -D (e 2) 0 + D (e 5) 3 + D (e 3) 5 = 0 := by
    have := key D hD 2 3 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q41 : D (e 3) 1 + D (e 5) 4 - D (e 2) 6 = 0 := by
    have := key D hD 2 3 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q42 : -D (e 2) 2 - D (e 3) 3 + D (e 5) 5 = 0 := by
    have := key D hD 2 3 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q43 : D (e 2) 4 + D (e 5) 6 + D (e 3) 7 = 0 := by
    have := key D hD 2 3 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q44 : -D (e 2) 1 - D (e 3) 6 + D (e 5) 7 = 0 := by
    have := key D hD 2 3 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q45 : -D (e 7) 0 + D (e 3) 1 + D (e 1) 3 = 0 := by
    have := key D hD 3 1 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q46 : -D (e 3) 0 - D (e 7) 1 - D (e 1) 7 = 0 := by
    have := key D hD 3 1 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q47 : -D (e 5) 0 + D (e 3) 2 + D (e 2) 3 = 0 := by
    have := key D hD 3 2 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q48 : -D (e 0) 0 + 2 * D (e 3) 3 = 0 := by
    have := key D hD 3 3 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q49 : -D (e 6) 0 + D (e 4) 3 + D (e 3) 4 = 0 := by
    have := key D hD 4 3 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have p0_0 : D (e 0) 0 = 0 := by
    linear_combination -1 * q0
  have p0_1 : D (e 1) 0 = 0 := by
    linear_combination (1/2) * q1 + (-1/2) * q9
  have p0_2 : D (e 2) 0 = 0 := by
    linear_combination (-1/2) * q11 + (-1/2) * q35
  have p0_3 : D (e 3) 0 = 0 := by
    linear_combination (-1/2) * q19 + (-1/2) * q46
  have p0_4 : D (e 4) 0 = 0 := by
    linear_combination (1/2) * q10 + (-1/2) * q34
  have p0_5 : D (e 5) 0 = 0 := by
    linear_combination (1/2) * q37 + (-1/2) * q47
  have p0_6 : D (e 6) 0 = 0 := by
    linear_combination (1/2) * q13 + (1/2) * q26 + (-1/2) * q38 + (-1/2) * q49
  have p0_7 : D (e 7) 0 = 0 := by
    linear_combination (1/2) * q18 + (-1/2) * q45
  have p1_0 : D (e 0) 1 = 0 := by
    linear_combination -1 * q1
  have p1_1 : D (e 1) 1 = 0 := by
    linear_combination (-1/2) * q0 + (1/2) * q8
  have p1_2 : D (e 2) 1 = -D (e 3) 6 + D (e 5) 7 := by
    linear_combination -1 * q44
  have p1_3 : D (e 3) 1 = D (e 4) 5 + D (e 2) 6 := by
    linear_combination -1 * q15 + (1/2) * q18 + (1/2) * q45
  have p1_4 : D (e 4) 1 = -D (e 3) 5 - D (e 6) 7 := by
    linear_combination 1 * q33 + -1 * q35 + 1 * q40
  have p1_5 : D (e 5) 1 = -D (e 1) 5 := by
    linear_combination (-1/2) * q13 + (1/2) * q26 + (1/2) * q38 + (1/2) * q49
  have p1_6 : D (e 6) 1 = -D (e 1) 6 := by
    linear_combination 1 * q27 + (1/2) * q37 + (-1/2) * q47
  have p1_7 : D (e 7) 1 = -D (e 1) 7 := by
    linear_combination (1/2) * q19 + (-1/2) * q46
  have p2_0 : D (e 0) 2 = 0 := by
    linear_combination -1 * q2
  have p2_1 : D (e 1) 2 = D (e 3) 6 - D (e 5) 7 := by
    linear_combination (1/2) * q10 + (1/2) * q34 + 1 * q44
  have p2_2 : D (e 2) 2 = 0 := by
    linear_combination (-1/2) * q0 + (1/2) * q36
  have p2_3 : D (e 3) 2 = -D (e 1) 6 - D (e 4) 7 := by
    linear_combination 1 * q17 + (1/2) * q37 + (1/2) * q47
  have p2_4 : D (e 4) 2 = D (e 5) 6 + D (e 3) 7 := by
    linear_combination (1/2) * q1 + (-1/2) * q9 + 1 * q12 + -1 * q43
  have p2_5 : D (e 5) 2 = -D (e 4) 6 + D (e 1) 7 := by
    linear_combination 1 * q16 + (-1/2) * q19 + 1 * q39 + (-1/2) * q46
  have p2_6 : D (e 6) 2 = -D (e 2) 6 := by
    linear_combination (1/2) * q18 + 1 * q28 + -1 * q41 + (1/2) * q45
  have p2_7 : D (e 7) 2 = -D (e 2) 7 := by
    linear_combination (1/2) * q13 + 1 * q20 + (-1/2) * q26 + (1/2) * q38 + (-1/2) * q49
  have p3_0 : D (e 0) 3 = 0 := by
    linear_combination -1 * q3
  have p3_1 : D (e 1) 3 = -D (e 4) 5 - D (e 2) 6 := by
    linear_combination 1 * q15
  have p3_2 : D (e 2) 3 = D (e 1) 6 + D (e 4) 7 := by
    linear_combination -1 * q17
  have p3_3 : D (e 3) 3 = 0 := by
    linear_combination (-1/2) * q0 + (1/2) * q48
  have p3_4 : D (e 4) 3 = D (e 1) 5 - D (e 2) 7 := by
    linear_combination 1 * q13
  have p3_5 : D (e 5) 3 = -D (e 3) 5 := by
    linear_combination (-1/2) * q11 + (-1/2) * q35 + 1 * q40
  have p3_6 : D (e 6) 3 = -D (e 3) 6 := by
    linear_combination (-1/2) * q10 + 1 * q29 + (-1/2) * q34 + -1 * q44
  have p3_7 : D (e 7) 3 = -D (e 3) 7 := by
    linear_combination (1/2) * q1 + (-1/2) * q9 + 1 * q21
  have p4_0 : D (e 0) 4 = 0 := by
    linear_combination -1 * q4
  have p4_1 : D (e 1) 4 = D (e 3) 5 + D (e 6) 7 := by
    linear_combination (1/2) * q11 + -1 * q33 + (1/2) * q35 + -1 * q40
  have p4_2 : D (e 2) 4 = -D (e 5) 6 - D (e 3) 7 := by
    linear_combination 1 * q43
  have p4_3 : D (e 3) 4 = -D (e 1) 5 + D (e 2) 7 := by
    linear_combination (-1/2) * q13 + (1/2) * q26 + (-1/2) * q38 + (1/2) * q49
  have p4_4 : D (e 4) 4 = 0 := by
    linear_combination -1 * q0 + (1/2) * q8 + 1 * q14 + (1/2) * q36
  have p4_5 : D (e 5) 4 = -D (e 4) 5 := by
    linear_combination 1 * q15 + (-1/2) * q18 + 1 * q41 + (-1/2) * q45
  have p4_6 : D (e 6) 4 = -D (e 4) 6 := by
    linear_combination 1 * q16 + (-1/2) * q19 + 1 * q30 + 1 * q39 + (-1/2) * q46
  have p4_7 : D (e 7) 4 = -D (e 4) 7 := by
    linear_combination 1 * q17 + 1 * q22 + (1/2) * q37 + (1/2) * q47
  have p5_0 : D (e 0) 5 = 0 := by
    linear_combination -1 * q5
  have p5_2 : D (e 2) 5 = D (e 4) 6 - D (e 1) 7 := by
    linear_combination -1 * q16
  have p5_5 : D (e 5) 5 = 0 := by
    linear_combination -1 * q0 + (1/2) * q36 + 1 * q42 + (1/2) * q48
  have p5_6 : D (e 6) 5 = -D (e 5) 6 := by
    linear_combination (1/2) * q1 + (-1/2) * q9 + 1 * q31
  have p5_7 : D (e 7) 5 = -D (e 5) 7 := by
    linear_combination (1/2) * q10 + 1 * q23 + (1/2) * q34 + 1 * q44
  have p6_0 : D (e 0) 6 = 0 := by
    linear_combination -1 * q6
  have p6_6 : D (e 6) 6 = 0 := by
    linear_combination (-3/2) * q0 + (1/2) * q8 + 1 * q32 + (1/2) * q36 + 1 * q42 + (1/2) * q48
  have p6_7 : D (e 7) 6 = -D (e 6) 7 := by
    linear_combination (-1/2) * q11 + 1 * q24 + 1 * q33 + (-1/2) * q35 + 1 * q40
  have p7_0 : D (e 0) 7 = 0 := by
    linear_combination -1 * q7
  have p7_7 : D (e 7) 7 = 0 := by
    linear_combination -1 * q0 + (1/2) * q8 + 1 * q25 + (1/2) * q48
  fin_cases k <;> fin_cases i <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, gMat, Matrix.of_apply, Matrix.cons_val,
      Fin.isValue] <;>
    simp only [p0_0, p0_1, p0_2, p0_3, p0_4, p0_5, p0_6, p0_7, p1_0, p1_1, p1_2, p1_3, p1_4, p1_5, p1_6, p1_7, p2_0, p2_1, p2_2, p2_3, p2_4, p2_5, p2_6, p2_7, p3_0, p3_1, p3_2, p3_3, p3_4, p3_5, p3_6, p3_7, p4_0, p4_1, p4_2, p4_3, p4_4, p4_5, p4_6, p4_7, p5_0, p5_2, p5_5, p5_6, p5_7, p6_0, p6_6, p6_7, p7_0, p7_7]

theorem hlin (D : Module.End ℝ (Fin 8 → ℝ)) (x : Fin 8 → ℝ) (k : Fin 8) :
    D x k = ∑ i, x i * D (e i) k := by
  have hx : x = ∑ i, x i • (e i : Fin 8 → ℝ) := by
    ext j
    simp [e, Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hx]
  simp [map_sum, Finset.sum_apply]

theorem gMat_mem (c : Fin 14 → ℝ) : Matrix.toLin' (gMat c) ∈ octDer := by
  intro x y
  simp only [Matrix.toLin'_apply]
  rw [omul_apply, omul_apply, omul_apply]
  ext k
  fin_cases k <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_eight, gMat] <;> ring

/-- **Malcev but not Lie.** For all imaginary octonions `x`, `y`, `z` (those with no real
part), the commutator obeys Malcev's identity `J(x, y, [x, z]) = [J(x, y, z), x]`, yet it is
not a Lie bracket: the Jacobi sum of `e_1, e_2, e_3` is `12 e_6`, not `0`. -/
theorem octonion_commutator_malcev_not_jacobi :
    (∀ x y z : Fin 8 → ℝ, x 0 = 0 → y 0 = 0 → z 0 = 0 →
      jac x y (obr x z) = obr (jac x y z) x) ∧
    jac (e 1) (e 2) (e 3) = (12 : ℝ) • (e 6 : Fin 8 → ℝ) := by
  refine ⟨fun x y z hx hy hz => ?_, ?_⟩
  · have hv : ∀ w : Fin 8 → ℝ, w 0 = 0 → w = ![0, w 1, w 2, w 3, w 4, w 5, w 6, w 7] := by
      intro w hw
      ext k
      fin_cases k <;> simp [hw]
    rw [hv x hx, hv y hy, hv z hz]
    exact malcev_vec _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  · ext k
    fin_cases k <;> norm_num [jac, obr, omul_apply, e]

/-- **g2 has dimension 14.** The derivations of the octonions form a 14-dimensional real
vector space, and it is a Lie algebra: the commutator `D₁D₂ - D₂D₁` of two derivations is
again a derivation. -/
theorem octonion_derivations_finrank_fourteen_lie :
    Module.finrank ℝ octDer = 14 ∧
    ∀ D₁ ∈ octDer, ∀ D₂ ∈ octDer, D₁ * D₂ - D₂ * D₁ ∈ octDer := by
  refine ⟨?_, ?_⟩
  · let Ψ : octDer →ₗ[ℝ] (Fin 14 → ℝ) :=
      { toFun := fun D => (fun (D : Module.End ℝ (Fin 8 → ℝ)) => ![D (e 1) 5, D (e 3) 5, D (e 4) 5, D (e 1) 6, D (e 2) 6, D (e 3) 6, D (e 4) 6, D (e 5) 6, D (e 1) 7, D (e 2) 7, D (e 3) 7, D (e 4) 7, D (e 5) 7, D (e 6) 7]) D.1
        map_add' := by
          intro D₁ D₂
          ext t
          fin_cases t <;> rfl
        map_smul' := by
          intro c D
          ext t
          fin_cases t <;> rfl }
    have hinj : Function.Injective Ψ := by
      intro D₁ D₂ h
      have h' : ![D₁.1 (e 1) 5, D₁.1 (e 3) 5, D₁.1 (e 4) 5, D₁.1 (e 1) 6, D₁.1 (e 2) 6, D₁.1 (e 3) 6, D₁.1 (e 4) 6, D₁.1 (e 5) 6, D₁.1 (e 1) 7, D₁.1 (e 2) 7, D₁.1 (e 3) 7, D₁.1 (e 4) 7, D₁.1 (e 5) 7, D₁.1 (e 6) 7] = ![D₂.1 (e 1) 5, D₂.1 (e 3) 5, D₂.1 (e 4) 5, D₂.1 (e 1) 6, D₂.1 (e 2) 6, D₂.1 (e 3) 6, D₂.1 (e 4) 6, D₂.1 (e 5) 6, D₂.1 (e 1) 7, D₂.1 (e 2) 7, D₂.1 (e 3) 7, D₂.1 (e 4) 7, D₂.1 (e 5) 7, D₂.1 (e 6) 7] := h
      apply Subtype.ext
      apply LinearMap.ext
      intro x
      ext k
      rw [hlin, hlin]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [der_eq D₁.1 D₁.2 k i, der_eq D₂.1 D₂.2 k i, h']
    have hsurj : Function.Surjective Ψ := by
      intro c
      refine ⟨⟨Matrix.toLin' (gMat c), gMat_mem c⟩, ?_⟩
      ext t
      fin_cases t <;> simp [Ψ, Matrix.toLin'_apply, e, gMat]
    rw [(LinearEquiv.ofBijective Ψ ⟨hinj, hsurj⟩).finrank_eq, Module.finrank_fin_fun]
  · intro D₁ h₁ D₂ h₂
    have h₁' : ∀ x y, D₁ (omul x y) = omul (D₁ x) y + omul x (D₁ y) := h₁
    have h₂' : ∀ x y, D₂ (omul x y) = omul (D₂ x) y + omul x (D₂ y) := h₂
    show ∀ x y, (D₁ * D₂ - D₂ * D₁) (omul x y) =
      omul ((D₁ * D₂ - D₂ * D₁) x) y + omul x ((D₁ * D₂ - D₂ * D₁) y)
    intro x y
    simp only [LinearMap.sub_apply, Module.End.mul_apply, h₁', h₂', map_add, omul_sub_left,
      omul_sub_right]
    abel

/-- **The derivations sit inside so(7).** Every derivation kills the real unit, `D(1) = 0`, and
its matrix is antisymmetric: the coefficient of `e_k` in `D(e_i)` is minus the coefficient of
`e_i` in `D(e_k)`. So it is a rotation generator of the imaginary octonions. -/
theorem octonion_derivation_mem_so7 (D : Module.End ℝ (Fin 8 → ℝ)) (hD : D ∈ octDer) :
    D (e 0) = 0 ∧ ∀ i k : Fin 8, D (e i) k = -(D (e k) i) := by
  refine ⟨?_, ?_⟩
  · ext k
    rw [der_eq D hD k 0]
    fin_cases k <;> simp [gMat]
  · intro i k
    rw [der_eq D hD k i, der_eq D hD i k]
    fin_cases i <;> fin_cases k <;> simp [gMat] <;> ring

-- The rule e_i e_(i+1) = e_(i+3) on all seven lines: e₁e₂ = e₄, e₂e₃ = e₅, e₃e₄ = e₆, ….
example : omul (e 1) (e 2) = (e 4 : Fin 8 → ℤ) ∧ omul (e 2) (e 3) = (e 5 : Fin 8 → ℤ) ∧
    omul (e 3) (e 4) = (e 6 : Fin 8 → ℤ) ∧ omul (e 4) (e 5) = (e 7 : Fin 8 → ℤ) ∧
    omul (e 5) (e 6) = (e 1 : Fin 8 → ℤ) ∧ omul (e 6) (e 7) = (e 2 : Fin 8 → ℤ) ∧
    omul (e 7) (e 1) = (e 3 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [omul_apply, e]

-- [e₁, e₂] = 2e₄, twice the cross product e₁ × e₂ = e₄.
example : obr (e 1) (e 2) = (2 : ℤ) • (e 4 : Fin 8 → ℤ) ∧
    cross (e 1) (e 2) = (e 4 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [obr, cross, omul_apply, e]

-- The associator (e₁, e₂, e₃) = e₄e₃ - e₁e₅ = -e₆ - e₆ = -2e₆, and J = -6 × (-2e₆) = 12e₆;
-- the cross product's Jacobi sum is 3e₆, a quarter of it.
example : assoc (e 1) (e 2) (e 3) = (-2 : ℤ) • (e 6 : Fin 8 → ℤ) ∧
    jac (e 1) (e 2) (e 3) = (12 : ℤ) • (e 6 : Fin 8 → ℤ) ∧
    cross (e 1) (cross (e 2) (e 3)) + cross (e 2) (cross (e 3) (e 1)) +
      cross (e 3) (cross (e 1) (e 2)) = (3 : ℤ) • (e 6 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [assoc, jac, obr, cross, omul_apply, e]

-- Malcev at (e₁, e₂, e₃): [e₁, e₃] = 2e₇, and both sides come out at 24e₅.
example : obr (e 1) (e 3) = (2 : ℤ) • (e 7 : Fin 8 → ℤ) ∧
    jac (e 1) (e 2) (obr (e 1) (e 3)) = (24 : ℤ) • (e 5 : Fin 8 → ℤ) ∧
    obr (jac (e 1) (e 2) (e 3)) (e 1) = (24 : ℤ) • (e 5 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [jac, obr, omul_apply, e]

-- A triple on one line, e₁, e₂, e₄, spans a copy of the quaternions: its associator and
-- Jacobi sum are both 0.
example : assoc (e 1) (e 2) (e 4) = (0 : Fin 8 → ℤ) ∧
    jac (e 1) (e 2) (e 4) = (0 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [assoc, jac, obr, omul_apply, e]

#print axioms omul_apply
#print axioms obr_vec
#print axioms malcev_vec
#print axioms omul_sub_left
#print axioms omul_sub_right
#print axioms omul_e_right
#print axioms omul_e_left
#print axioms omul_e_e
#print axioms key
#print axioms der_eq
#print axioms hlin
#print axioms gMat_mem
#print axioms octonion_commutator_malcev_not_jacobi
#print axioms octonion_derivations_finrank_fourteen_lie
#print axioms octonion_derivation_mem_so7

end MalcevG2
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'MalcevG2.omul_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.obr_vec' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.malcev_vec' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.omul_sub_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.omul_sub_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.omul_e_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.omul_e_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.omul_e_e' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.key' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.der_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.hlin' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.gMat_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.octonion_commutator_malcev_not_jacobi' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.octonion_derivations_finrank_fourteen_lie' depends on axioms: [propext, Classical.choice, Quot.sound]
'MalcevG2.octonion_derivation_mem_so7' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **A triple on one line.** Guess first: what is the Jacobi sum of $`e_1, e_2, e_4`$? In the line starting `J = jac(e(1), e(2), e(3))`, change every `e(3)` to `e(4)`. Answer: 0, and the associator is 0 too. Those three units lie on one line of the rule and span a copy of the quaternions. The assert that the sum is non-zero stops the run.
> - **The wrong coefficient.** Guess first: does $`[[a, b], x] - 2\,(a, b, x)`$ still give derivations? Change `sc(-3,` to `sc(-2,`. Answer: no. The product rule fails, and the 21 maps now span all 21 dimensions of so(7).
> - **A narrow search.** Guess first: how many roots does a search over rates from $`-1`$ to $`1`$ find? Change `range(-4, 5)` to `range(-1, 2)`. Answer: 8, and $`8 + 2 = 10`$, not 14. The long roots $`\pm(1, 2)`$ and $`\pm(2, 1)`$ fall outside, and the assert on 12 roots stops the run.

---

## The usual mistake

> [!warning]
> **Expecting the symmetries of a nonassociative product to be nonassociative too.** The octonion commutator is only Malcev, but the derivations of the octonions form a true Lie algebra. Derivations are linear maps, and composing maps is always associative, so their commutator always obeys Jacobi. That is why g2 is a Lie algebra with an ordinary root system.
>
> - **Calling the octonions' bracket a Lie bracket.** It fails Jacobi on 168 of 343 basis triples, with $`J(e_1, e_2, e_3) = 12 e_6`$.
> - **Checking Malcev's identity on basis triples alone.** The identity is quadratic in $`x`$, so the 343 triples are not enough by themselves; the 2401 polarised quadruples finish the proof.
> - **Taking all of so(7).** 21 rotation generators, not 14: the product rule removes 7.
> - **Measuring lengths with the Killing form as it stands.** On these turning derivations it is negative, so every squared length comes out negative. Use minus the form, `[[16, 8], [8, 16]]` on the torus.

---

## Where you meet it in real life

- **A ball rolling on a ball.** Roll a ball without slipping or twisting on a fixed ball three times its radius. The constraints of that motion have the split real form of g2 as a hidden symmetry, and only when one radius is three times the other. That form is the derivations of the split octonions, a cousin of the octonions whose norm can be negative, not the compact g2 computed here. Baez and Huerta, in Sources, explain the link.
- **Special holonomy in string theory.** Seven-dimensional spaces whose holonomy (the turning that parallel transport around loops produces) stays inside the group G2 are candidate shapes for the hidden dimensions of M-theory, a candidate unified theory of physics. The group G2 there is the symmetry group of the octonions whose Lie algebra this card computes.
- **The six-sphere.** G2 acts on the unit imaginary octonions, the six-sphere, and keeps their octonion-built almost complex structure, a quarter-turn on every tangent plane.
- **Smooth nonassociative symmetry.** The unit octonions form a smooth Moufang loop, and its tangent algebra is a Malcev algebra. This is the first case beyond Lie theory of a geometric object read through its tangent space.

> **Say it back**
> The octonions are not associative, so their commutator breaks the Jacobi identity: on $`e_1, e_2, e_3`$ the sum is $`12 e_6`$, six times an associator. They are alternative, and that keeps Malcev's weaker identity, checked here on every octonion. Their derivations, the maps obeying the product rule, are found by solving 512 linear equations in 64 unknowns, which leaves 14. Those 14 sit inside the 21 rotation generators of seven dimensions and form a true Lie algebra, because maps compose associatively. A torus of two commuting derivations gives 12 roots in two lengths, squared ratio 3: the G2 diagram.

---

## What this builds on

- [Octonions](06-octonions-and-alternative-algebras.md): builds the octonion table with the rule $`e_i e_{i+1} = e_{i+3}`$ and proves the alternative and Moufang laws that this card leans on.
- [Root systems and Dynkin diagrams](../08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md): the G2 root system, its Cartan matrix `[[2, -1], [-3, 2]]` and the classification that names the derivation algebra.
- [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md): the Killing form, the torus and the split of a Lie algebra into root directions, used here on g2.
- [Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md): the bracket, the Jacobi identity and so(n), the rotation generators.

## Where this goes next

- [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md): the third way to multiply the house example's 3 by 3 matrices. Its 27-dimensional Albert algebra of octonion matrices has the exceptional group F4 as its symmetries, as the octonions have G2. Placing g2 and f4 side by side leads to the Freudenthal–Tits magic square, named there only.
- [The six-sphere](../../25-Frontier/04-Geometry%20and%20Combinatorics/08-complex-structures-on-the-six-sphere.md): G2 turns the unit imaginary octonions and keeps the almost complex structure built from octonion products, and the open question is whether the six-sphere has a true complex structure.

This card finds g2 inside the octonions but builds none of its representations beyond the 7 imaginary units: which other representations does g2 have?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Sagle, Arthur A. "Malcev algebras." *Transactions of the American Mathematical Society* 101 (1961), 426–458. [doi:10.1090/S0002-9947-1961-0143791-X](https://doi.org/10.1090/S0002-9947-1961-0143791-X). The basic theory of Malcev algebras, with the commutator algebra of an alternative algebra as the leading example.
- Baez, John C. "The octonions." *Bulletin of the American Mathematical Society* 39 (2002), 145–205. [doi:10.1090/S0273-0979-01-00934-X](https://doi.org/10.1090/S0273-0979-01-00934-X). Section 4.1: G2 as the symmetries of the octonions, and its 14 dimensions.
- Jacobson, Nathan. "Cayley numbers and normal simple Lie algebras of type G." *Duke Mathematical Journal* 5 (1939), 775–783. [doi:10.1215/S0012-7094-39-00562-4](https://doi.org/10.1215/S0012-7094-39-00562-4). The derivation algebra of the octonions as the Lie algebra of type G.
- Fulton, William, and Joe Harris. *Representation Theory: A First Course*. Graduate Texts in Mathematics 129, Springer, 1991 (reprinted 2004). [doi:10.1007/978-1-4612-0979-9](https://doi.org/10.1007/978-1-4612-0979-9). Lecture 22, "g2 and Other Exceptional Lie Algebras": g2 from its root system and from the octonions.
- Baez, John C., and John Huerta. "G2 and the rolling ball." *Transactions of the American Mathematical Society* 366 (2014), 5257–5293. [doi:10.1090/S0002-9947-2014-05977-1](https://doi.org/10.1090/S0002-9947-2014-05977-1). The ball rolling on a ball three times its radius, and its symmetry by the split real form of g2, through the split octonions.
