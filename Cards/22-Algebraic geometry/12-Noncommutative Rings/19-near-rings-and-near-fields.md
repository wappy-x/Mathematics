# Near-rings: the maps of a group to itself under pointwise addition and composition keep only one distributive law, and the near-field of order 9 has the quaternion group Q8 as its group of units

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Near-rings

---

## General Overview

Take the 3-hour clock: the numbers 0, 1 and 2, added with wrap-round at 3. A map from the clock to itself is a list of three outputs, one for each input. Each output has 3 choices, so there are $`3^3 = 27`$ maps.

Two maps can be added: add their outputs, point by point. Two maps can also be chained: feed the output of one into the other. These two operations look like the sum and product of a ring. One law breaks.

- **Add first, then chain.** Let $`f`$ and $`g`$ both be the identity map, and let $`h`$ be squaring. At the input 1, $`f + g`$ gives $`1 + 1 = 2`$, and squaring 2 gives 4, which wraps to **1**.
- **Chain first, then add.** Squaring each 1 gives 1 and 1, and their sum is **2**.

Feeding a sum into a curved map is not the same as adding the fed results. The other order always agrees: when a map runs first and the sum is taken last, the sum splits. A ring needs both laws. A structure that keeps only one is a **near-ring**.

Near-rings have their own version of a field. In 1905 Leonard Dickson took the field of 9 elements and twisted its multiplication. The result has a reciprocal for every nonzero element, yet its 8 nonzero elements multiply like the quaternion units $`\pm 1, \pm i, \pm j, \pm k`$, where order matters. [Division rings](04-division-rings-wedderburn-and-frobenius.md) proves that a finite division ring must be a field. Dickson's system escapes that theorem only because it lacks the second distributive law.

That escape has a visible cost in geometry. Coordinates from Dickson's system build a finite plane with 81 points in which Desargues' theorem about two triangles fails.

**Maps of a group to itself, added point by point and chained, obey $`(f + g)h = fh + gh`$ but not $`h(f + g) = hf + hg`$; a near-field keeps that one law and a group of nonzero elements, and Dickson's near-field of order 9 shows that the theorem making every finite division ring a field cannot do without the second law.**

**What kind of fact this is:** definitions (near-ring, near-field, ideal), and theorems proved on this card in Why it works: the maps form a near-ring, the left law holds exactly for additive maps, and Dickson's product gives a near-field whose units are Q8. Two results are stated with sources and not proved: Zassenhaus's list of all finite near-fields, and the count of four planes of order 9. The code checks every finite claim by exhaustive count.

### The picture: one law kept, one law lost

```mermaid
flowchart TD
    A["the 27 maps of the 3-hour clock<br/>add point by point, chain"] --> B["(f + g)h = fh + gh<br/>holds for all 19,683 triples"]
    A --> C["h(f + g) = hf + hg<br/>holds for only 3,033"]
    B --> D["a near-ring"]
    D --> E["add: every nonzero element divides"]
    E --> F["a near-field"]
    F --> G["Dickson, order 9: twist F_9 by a to a^3<br/>units = Q8, not commutative"]
    G --> H["not a division ring:<br/>Wedderburn does not apply"]
    G --> I["a plane of order 9<br/>where Desargues fails"]
```

---

## The formula

Notation first, in words.

- $`G`$ is a group written with $`+`$, here the clock $`\mathbb{Z}/3`$. It need not be commutative.
- $`M(G)`$ is the set of all maps from $`G`$ to itself. For maps $`f`$, $`g`$, the sum $`f + g`$ sends $`x`$ to $`f(x) + g(x)`$, and the product $`fg`$ means "apply $`g`$, then $`f`$": $`(fg)(x) = f(g(x))`$.
- A **right near-ring** is a set $`N`$ with an addition that makes it a group, a multiplication that is associative, $`(ab)c = a(bc)`$, and one distributive law, on the right.

```math
(f + g)\,h = fh + gh \quad\text{always}, \qquad h\,(f + g) = hf + hg \quad\text{for all } f, g \text{ only when } h(x + y) = h(x) + h(y)
```

**Read it aloud:** a sum followed by a map is the sum of the separate results, always; a map applied to a sum splits for every f and g only when the map itself respects sums.

Every map splits into two parts. Its **constant part** $`f_c`$ is the map that sends every input to $`f(0)`$. Its **zero-symmetric part** is $`f_0 = f - f_c`$, which sends 0 to 0. Write $`M_0(G)`$ for the maps with $`f(0) = 0`$ and $`M_c(G)`$ for the constant maps.

```math
f = f_0 + f_c, \qquad |M(\mathbb{Z}/3)| = 27 = |M_0(\mathbb{Z}/3)| \times |M_c(\mathbb{Z}/3)| = 9 \times 3
```

**Read it aloud:** every map is a map fixing zero plus a constant, in exactly one way, so 27 maps are 9 zero-fixing maps times 3 constants.

A **near-field** is a near-ring with an element 1 such that $`1a = a1 = a`$, in which the nonzero elements form a group under multiplication.

Dickson's near-field lives on the field $`\mathbb{F}_9`$, the 9 numbers $`a + bi`$ with $`a`$, $`b`$ in $`\{0, 1, 2\}`$ and $`i^2 = -1 = 2`$ ([Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md)). Its nonzero squares are 1, 2, $`i`$ and $`2i`$. Its new product, written $`a \circ b`$, is:

```math
a \circ b = \begin{cases} ab & b \text{ a nonzero square} \\ a^3\, b & b \text{ not a square} \\ 0 & b = 0 \end{cases}
```

**Read it aloud:** multiply as usual when the right factor is a square; when it is not, first replace the left factor by its cube.

The cube $`a \mapsto a^3`$ is the **Frobenius map** of $`\mathbb{F}_9`$ ([Finite fields](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/09-finite-fields-and-frobenius.md)). It respects sums, $`(a + b)^3 = a^3 + b^3`$, and it sends $`i`$ to $`-i = 2i`$. The whole result is:

```math
(\mathbb{F}_9 \setminus \{0\}, \circ) \;\cong\; Q_8 = \{\pm 1, \pm i, \pm j, \pm k\}
```

**Read it aloud:** the 8 nonzero elements under Dickson's product form a group with the same table as the 8 quaternion units.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`\mathbb{Z}/3`$ | a group written with $`+`$; the 3-hour clock | 0, 1, 2 | a group of size $`n`$ has $`n^n`$ maps |
| $`M(G)`$ | all maps from $`G`$ to itself | 27 maps | — |
| $`f`$, $`g`$, $`h`$; $`x`$, $`y`$ | maps; inputs | $`f = g`$ = identity, $`h`$ = squaring; $`x = 1`$ | — |
| $`f + g`$; $`fg`$ | point-by-point sum; "apply $`g`$, then $`f`$" | $`(f + g)(1) = 2`$ | — |
| $`f_0`$, $`f_c`$; $`M_0(G)`$, $`M_c(G)`$ | zero-symmetric part and constant part; the sets of each kind | 9 and 3 maps | — |
| $`N`$; $`I`$; $`n`$, $`m`$, $`u`$ | a near-ring; an ideal in it; elements used in the ideal tests, $`u`$ from $`I`$ | the 9 maps $`x \mapsto sx + t`$; the 3 constants | — |
| $`s`$, $`t`$ | slope and shift of an affine map $`x \mapsto sx + t`$ | slope map onto $`\mathbb{Z}/3`$ | — |
| $`\mathbb{F}_9`$, $`i`$ | the field of 9 elements $`a + bi`$; a square root of $`-1 = 2`$ | squares 1, 2, $`i`$, $`2i`$ | — |
| $`a`$, $`b`$, $`c`$; $`a \circ b`$; $`\tau(b)`$; $`a^3`$ | elements of $`\mathbb{F}_9`$; Dickson's product; its exponent, 1 if $`b`$ is a nonzero square and 3 if not; the Frobenius map, which respects sums | $`i \circ (1 + i) = 1 + 2i`$, $`\tau(1 + i) = 3`$; $`i^3 = 2i`$ | — |
| $`q`$, $`d`$ | size of a finite field; the power in Dickson's order $`q^d`$ | $`q = 3`$, $`d = 2`$: order 9 | more pairs pass the test: orders 9, 25, 49, 64, 81 below 100 |
| $`Q_8`$; $`j`$, $`k`$ | the quaternion group; quaternion units with $`ij = k = -ji`$ | $`i \mapsto i`$, $`1 + i \mapsto j`$, $`1 + 2i \mapsto k`$ | — |
| $`O`$, $`A`$, $`B`$, $`C`$, $`A'`$, $`B'`$, $`C'`$ | points of the plane in the Desargues test | $`O = (0, 0)`$, $`A = (1, 0)`$, $`C' = (1, 2 + 2i)`$ | — |

### When it holds

- **The sum is taken last.** $`(f + g)h = fh + gh`$ holds for every one of the 19,683 triples of maps. Put the sum first and $`h(f + g) = hf + hg`$ holds for only 3,033.
- **The map respects sums, for the left law.** Exactly 3 of the 27 maps distribute from the left: $`x \mapsto 0`$, $`x \mapsto x`$ and $`x \mapsto 2x`$. They are the additive maps, and alone they form the ring $`\mathbb{Z}/3`$.
- **The twist respects sums.** Dickson's twist is the cube, which respects sums because $`3 = 0`$ in $`\mathbb{F}_9`$. Twist by $`a^5`$ instead and the right law holds in only 537 of the 729 triples.
- **The twist follows the squares the right way round.** Twist when the right factor is a square, instead of when it is not, and the product is associative in only 345 of 729 triples.
- **The plane needs only the right law.** Lines $`y = x \circ m + b`$ work because $`x_1 \circ m - x_2 \circ m = (x_1 - x_2) \circ m`$. Desargues' theorem needs more: it holds in the field's plane and fails in this one.

---

## Why it works

### Step 0: the idea in words

In $`fh`$ the map $`h`$ runs first and the outer maps run on its output. A point-by-point sum then sees one input per point, so it splits. In $`h(f + g)`$ the map $`h`$ meets a sum as its input. Only a map that respects sums can split it.

A near-field keeps the law that comes free and gives up the other. Dickson's twist is built to keep the free law: it changes the left factor only by the Frobenius map, which respects sums.

### Step 1: the maps form a right near-ring

Point-by-point addition makes $`M(G)`$ a group, because $`G`$ is one: the zero map does nothing, and $`-f`$ undoes $`f`$. Chaining maps is associative. For the right law, evaluate both sides at any $`x`$:

```math
((f + g)h)(x) = f(h(x)) + g(h(x)) = (fh + gh)(x)
```

Nothing about $`h`$ was used, and $`G`$ never had to be commutative.

### Step 2: the left law holds exactly for additive maps

If $`h`$ respects sums, $`h(f(x) + g(x)) = h(f(x)) + h(g(x))`$, which is the left law at $`x`$.

Conversely, suppose $`h(f + g) = hf + hg`$ for all $`f`$, $`g`$. Take $`f`$ constant at $`x`$ and $`g`$ constant at $`y`$. The law at any input reads $`h(x + y) = h(x) + h(y)`$. So $`h`$ respects sums.

On the clock these are $`x \mapsto 0`$, $`x \mapsto x`$ and $`x \mapsto 2x`$, found by the code both ways.

### Step 3: the zero-symmetric and constant parts

Write the product with a dot where a bare $`f0`$ would be unclear. The right law forces $`0 \cdot f = 0`$: $`0 \cdot f = (0 + 0) \cdot f = 0 \cdot f + 0 \cdot f`$, and cancelling gives $`0 = 0 \cdot f`$. The other side is free. $`f \cdot 0`$ is the map "send everything to 0, then apply $`f`$", so it is the constant map with value $`f(0)`$.

That constant is $`f_c`$, and $`f_0 = f - f_c`$ fixes 0. The split is unique, because a constant map fixing 0 is the zero map. On the clock, 9 times 3 sums give all 27 maps once. 18 of them have $`f \cdot 0 \ne 0`$, which never happens in a ring.

### Step 4: ideals are kernels

A map between near-rings that keeps sums and products is a **homomorphism**. The elements it sends to 0 form its **kernel**. Kernels are exactly the **ideals**: subsets $`I`$ of a near-ring $`N`$ that pass three tests.

1. $`I`$ is a normal subgroup of the addition, so cosets of $`I`$ can be added (on the clock the addition is commutative, so any subgroup will do).
2. $`un`$ lies in $`I`$ for every $`u`$ in $`I`$ and $`n`$ in $`N`$.
3. $`n(m + u) - nm`$ lies in $`I`$ for all $`n`$, $`m`$ in $`N`$ and $`u`$ in $`I`$.

Test 3 replaces the ring rule "$`nu`$ lies in $`I`$", because $`n(m + u)`$ no longer splits.

Example: the **affine near-ring**, the 9 maps $`x \mapsto sx + t`$ on the clock. Reading off the slope $`s`$ is a homomorphism onto the ring $`\mathbb{Z}/3`$: slopes add and multiply. Its kernel is the 3 constant maps, which pass all three tests. The maps $`x \mapsto sx`$ fail test 2: chaining $`x \mapsto x`$ after $`x \mapsto x + 1`$ gives $`x \mapsto x + 1`$.

### Step 5: Dickson's twist gives a near-field

Write $`a \circ b = a^{\tau(b)} b`$, where the exponent $`\tau(b)`$ is 1 if $`b`$ is a nonzero square and 3 if not.

- **Right law.** $`(a + b) \circ c`$ is $`(a + b)c`$ or $`(a + b)^3 c`$. In $`\mathbb{F}_9`$, $`(a + b)^3 = a^3 + b^3`$, because the cross terms carry a factor 3, which is 0. Either way the product splits as $`a \circ c + b \circ c`$.
- **Associativity.** Cubing keeps squares square and non-squares non-square. So $`b \circ c`$ is a square exactly when $`b`$ and $`c`$ are both squares or both not, and two twists cancel because $`a^9 = a`$ in $`\mathbb{F}_9`$. The fold below finishes the algebra; the code also tests all 729 triples.
- **One and inverses.** $`1 \circ b = b`$ since $`1^3 = 1`$, and $`a \circ 1 = a`$ since 1 is a square. For $`b \ne 0`$ the map $`a \mapsto a \circ b`$ is one-to-one, because cubing is. On a finite set that makes every equation $`a \circ b = 1`$ solvable.

<details>
<summary>Detailed proof: the twisted product is associative</summary>

Write $`\tau(b)`$ for the exponent, 1 or 3. Then

$`\displaystyle (a \circ b) \circ c = \left(a^{\tau(b)}\, b\right)^{\tau(c)} c = a^{\tau(b)\tau(c)}\; b^{\tau(c)} c`$

because raising to the power 1 or 3 is multiplicative in a field. On the other side,

$`\displaystyle a \circ (b \circ c) = a^{\tau(b \circ c)}\; b^{\tau(c)} c.`$

So associativity needs $`a^{\tau(b)\tau(c)} = a^{\tau(b \circ c)}`$. The element $`b \circ c = b^{\tau(c)} c`$ is a square exactly when $`b^{\tau(c)}`$ and $`c`$ are alike, and $`b^{\tau(c)}`$ is a square exactly when $`b`$ is, since 3 is odd. Check the three cases.

- Both $`b`$ and $`c`$ squares: $`b \circ c`$ is a square, and both exponents are $`1 \cdot 1 = 1`$.
- Exactly one a non-square: $`b \circ c`$ is a non-square, and both exponents are $`1 \cdot 3 = 3`$.
- Both non-squares: $`b \circ c`$ is a square, so the right side has exponent 1 and the left $`3 \cdot 3 = 9`$. They agree because $`a^9 = a`$ in $`\mathbb{F}_9`$.

If any of $`a`$, $`b`$, $`c`$ is 0, both sides are 0. The two sides agree.

</details>

### Step 6: the units are the quaternion group

Order means the number of times an element must be multiplied by itself to reach 1.

- A square $`b`$ has $`b \circ b = b^2`$: the element 1 has order 1, $`-1 = 2`$ has order 2, and $`i`$, $`2i`$ square to $`-1`$, so they have order 4.
- A non-square $`x`$ generates the field's 8 nonzero elements, which form a cycle of length 8 under ordinary multiplication. So $`x \circ x = x^3 x = x^4 = -1`$, and $`x`$ has order 4.

The orders are 1, 2 and six 4s. Two elements do not commute: $`i \circ (1 + i) = 1 + 2i`$ but $`(1 + i) \circ i = 2 + i = -(1 + 2i)`$. A known fact points the way: of the five groups with 8 elements, only the cycle of 8 and $`Q_8`$ have a single element of order 2, and the cycle commutes.

The proof is a matching that keeps every product: $`i \mapsto i`$, $`1 + i \mapsto j`$, $`1 + 2i \mapsto k`$. The code tries every one-to-one matching with the quaternion units and finds 24 that keep every product, the number of symmetries of $`Q_8`$. One is enough to make the two groups the same. The field's own units match none.

### Step 7: why this is not a division ring

A division ring has both distributive laws, and [Division rings](04-division-rings-wedderburn-and-frobenius.md) proves that a finite one is a field. A finite field's 8 nonzero elements would form one commuting cycle with an element of order 8. Dickson's units have neither.

Wedderburn's proof needs the left law at its centraliser step. If $`y`$ and $`z`$ both commute with $`x`$, then $`y + z`$ should too, and $`x(y + z) = xy + xz`$ is the left law. Without it the centraliser need not be closed under sums, so its size need not be a power of the centre's size, and the counting collapses. Here the left law holds in only 441 of the 729 triples.

### Step 8: every finite near-field, stated

Dickson's recipe works more widely. Take a field of $`q`$ elements and a whole number $`d \ge 2`$. A twisted near-field of order $`q^d`$ exists when every prime factor of $`d`$ divides $`q - 1`$, and $`4`$ divides $`q - 1`$ whenever $`4`$ divides $`d`$. Order 9 is $`q = 3`$, $`d = 2`$: 2 divides $`3 - 1`$. Below 100 that allows the orders 9, 25, 49, 64 and 81.

Zassenhaus proved in 1935 that every finite near-field is either a field, one of Dickson's, or one of seven exceptions, of orders $`5^2`$, $`11^2`$, $`7^2`$, $`23^2`$, $`11^2`$, $`29^2`$ and $`59^2`$. The proof uses the theory of groups acting without fixed points and is not given here.

A related family, the **planar near-rings**, asks that $`x \circ a = x \circ b + c`$ have exactly one solution $`x`$ whenever $`a`$ and $`b`$ act differently. Ferrero used them to build balanced incomplete block designs, in which every pair of points lies in the same number of blocks.

### Step 9: a plane where Desargues fails

Points are pairs $`(x, y)`$ of near-field elements: 81 of them. Lines are $`y = x \circ m + b`$ for each slope $`m`$ and shift $`b`$, plus the vertical lines $`x = c`$: $`81 + 9 = 90`$ lines.

Two points with different $`x`$ share one line, since $`y_1 - y_2 = (x_1 - x_2) \circ m`$ by the right law, and the units give exactly one $`m`$. The code checks all 3,240 pairs. This is an affine plane of order 9; a line at infinity makes it projective ([Finite planes and orthogonal Latin squares](../../04-Combinatorics%20and%20graphs/16-Designs/03-projective-planes-and-orthogonal-latin-squares.md)).

**Desargues' theorem** in this affine form: two triangles $`ABC`$ and $`A'B'C'`$ whose corners pair off along three lines through a point $`O`$, with $`AB`$ parallel to $`A'B'`$ and $`AC`$ parallel to $`A'C'`$, must also have $`BC`$ parallel to $`B'C'`$. Over a field it holds because $`A'B'C'`$ is $`ABC`$ scaled from $`O`$.

Here it fails. Take $`O = (0, 0)`$, $`A = (1, 0)`$, $`B = (0, 1)`$, $`C = (1 + i, 1)`$ and $`A' = (i, 0)`$. The parallels force $`B' = (0, i)`$ and $`C' = (1, 2 + 2i)`$. $`BC`$ is level, but $`B'C'`$ is not. Over the field, $`C'`$ would be $`(2 + i, i)`$, which is $`i`$ times $`C`$, and the theorem would hold. Of all 430,080 such configurations at $`O`$, 241,920 fail here and none fail over the field.

Lam, Kolesova and Thiel showed by computer search that there are exactly four projective planes of order 9: the field's plane, the Hall plane, its dual and the Hughes plane. The near-field plane is a translation plane (a plane whose shifts $`(x, y) \mapsto (x + c, y + e)`$ all keep lines as lines), and the only one of order 9 besides the field's is the Hall plane, so this is the Hall plane.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| maps of the clock | $`3^3`$ | 27 |
| sum first: $`h(f + g)(1)`$ | square $`1 + 1 = 2`$, $`4 \bmod 3`$ | 1 |
| chain first: $`(hf + hg)(1)`$ | $`1^2 + 1^2`$ | 2 |
| triples obeying each law | $`27^3 = 19{,}683`$ tested | right: 19,683; left: 3,033 |
| the split $`f = f_0 + f_c`$ | $`9 \times 3`$ | 27 |
| nonzero squares in $`\mathbb{F}_9`$ | $`(1 + i)^2 = 2i`$, $`i^2 = 2`$, $`2^2 = 1`$ | 1, 2, $`i`$, $`2i`$ |
| $`i \circ (1 + i)`$, right factor not a square | $`i^3 (1 + i) = 2i(1 + i) = 2i + 2i^2 = 1 + 2i`$ | $`1 + 2i`$ |
| $`i \circ 1 + i \circ i`$, both squares | $`i + i^2 = i + 2`$ | $`2 + i`$ |
| $`(1 + i) \circ i`$, right factor a square | $`(1 + i)i = i + i^2`$ | $`2 + i = -(1 + 2i)`$ |
| $`(1 + i) \circ (1 + i)`$ | $`(1 + i)^4 = (2i)^2 = 4i^2`$ | $`-1 = 2`$ |
| orders of the 8 units | as in Step 6 | 1, 2, six of order 4 |
| matchings with $`Q_8`$ keeping products | every matching tried | **24** |

Dickson's 8 nonzero elements form $`Q_8`$, so the near-field of order 9 is not commutative and cannot be a division ring.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Expecting $`h(f + g) = hf + hg`$ in $`M(\mathbb{Z}/3)`$ | holds in 3,033 of 19,683 triples | only the 3 additive maps distribute from the left |
| Twisting when the right factor is a square | associative in 345 of 729 triples | the exponents no longer multiply like the squares |
| Twisting by $`a^5`$ instead of $`a^3`$ | right law in 537 of 729 triples | $`a^5`$ respects products but not sums |
| Taking the maps $`x \mapsto sx`$ as an ideal of the affine near-ring | fails test 2 | chaining after a shift moves 0 |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code builds every map of the clock and every product of $`\mathbb{F}_9`$, then counts. It takes four pairs of independent roads:

- **The left-distributive maps:** testing the left law on all pairs, against testing $`h(x + y) = h(x) + h(y)`$ on the clock.
- **The ideal:** the kernel of the slope map, against the constant maps found among all 27.
- **Associativity:** brute force over 729 triples, against the square-class rule that the proof uses.
- **$`Q_8`$:** element orders and non-commuting pairs, against a search over every matching with the quaternion units, which finds 24.

The Desargues test runs on the near-field and on the field as a control.

### Python

```python
# Near-rings and near-fields -- the check behind the card.  Standard library only.
# Part 1: the 27 maps of the 3-hour clock Z/3, added pointwise and composed.
# Part 2: Dickson's near-field on the 9 elements a + bi of F_9, with i^2 = -1 = 2.
# Part 3: its 8 units against the quaternion group Q8, and its plane of order 9.
from itertools import permutations
P = range(3)
MAPS = [(a, b, c) for a in P for b in P for c in P]       # f = (f(0), f(1), f(2))
def add(f, g): return tuple((f[x] + g[x]) % 3 for x in P)
def comp(f, g): return tuple(f[g[x]] for x in P)           # fg: apply g, then f
def yn(claim): return "yes" if claim else "no"
ID, SQ = (0, 1, 2), (0, 1, 1)                              # x and x^2, wrapped at 3
two = add(ID, ID)
print(f"maps of Z/3: {len(MAPS)}; h = squaring, f = g = identity, at x = 1:")
print(f"  h(f + g)(1) = h({two[1]}) = {comp(SQ, two)[1]};  (hf + hg)(1) = 1 + 1 = {add(SQ, SQ)[1]}")
T = [(f, g, h) for f in MAPS for g in MAPS for h in MAPS]
right = sum(comp(add(f, g), h) == add(comp(f, h), comp(g, h)) for f, g, h in T)
left = sum(comp(h, add(f, g)) == add(comp(h, f), comp(h, g)) for f, g, h in T)
left_maps = [h for h in MAPS if all(comp(h, add(f, g)) == add(comp(h, f), comp(h, g))
                                    for f in MAPS for g in MAPS)]
additive = [h for h in MAPS if all(h[(x + y) % 3] == (h[x] + h[y]) % 3 for x in P for y in P)]
print(f"triples (f, g, h): {len(T)}; (f + g)h = fh + gh holds in {right}; h(f + g) = hf + hg in {left}")
print(f"maps h with h(f + g) = hf + hg always: {left_maps}; the additive maps: {additive}")
zero_sym = [f for f in MAPS if f[0] == 0]
consts = [f for f in MAPS if f[0] == f[1] == f[2]]
split = {add(f0, fc) for f0 in zero_sym for fc in consts}
moved = [f for f in MAPS if comp(f, (0, 0, 0)) != (0, 0, 0)]
print(f"zero-symmetric part M0: {len(zero_sym)} maps; constant part Mc: {len(consts)} maps; "
      f"distinct sums f0 + fc: {len(split)}")
print(f"maps with f.0 = 0 (the constant f(0)): {len(MAPS) - len(moved)}; with f.0 != 0: {len(moved)}")
AFF = sorted({(b, (a + b) % 3, (2 * a + b) % 3) for a in P for b in P})   # x -> sx + t
def slope(f): return (f[1] - f[0]) % 3
closed = all(add(f, g) in AFF and comp(f, g) in AFF for f in AFF for g in AFF)
hom = all(slope(add(f, g)) == (slope(f) + slope(g)) % 3 and
          slope(comp(f, g)) == slope(f) * slope(g) % 3 for f in AFF for g in AFF)
kernel = [f for f in AFF if slope(f) == 0]
lin = [f for f in AFF if f[0] == 0]
def is_ideal(I):
    return (all(add(i, j) in I for i in I for j in I) and all(comp(i, n) in I for i in I for n in AFF)
            and all(add(comp(n, add(m, i)), tuple(-v % 3 for v in comp(n, m))) in I
                    for n in AFF for m in AFF for i in I))
print(f"affine maps x -> sx + t: {len(AFF)}; closed under + and composition: {yn(closed)}")
print(f"slope s is a homomorphism onto the ring Z/3: {yn(hom)}; its kernel: {kernel}")
print(f"kernel passes the ideal tests: {yn(is_ideal(kernel))}; the maps x -> sx pass: {yn(is_ideal(lin))}")
def fmul(u, v):                                            # u = a + 3b stands for a + bi
    a, b, c, d = u % 3, u // 3, v % 3, v // 3
    return (a * c - b * d) % 3 + 3 * ((a * d + b * c) % 3)
def fadd(u, v): return (u % 3 + v % 3) % 3 + 3 * ((u // 3 + v // 3) % 3)
def name(u):
    a, b = u % 3, u // 3
    s = ["", "i", "2i"][b]
    return str(a) if b == 0 else s if a == 0 else f"{a}+{s}"
F, NZ = range(9), range(1, 9)
SQUARES = sorted({fmul(x, x) for x in NZ})
def frob(u): return fmul(u, fmul(u, u))                    # u^3, the Frobenius map
def pow5(u): return fmul(frob(u), fmul(u, u))              # u^5: multiplicative, not additive
def dick(u, v, twist=frob, on_square=False):               # Dickson's product u o v
    if v == 0: return 0
    return fmul(twist(u), v) if (v in SQUARES) == on_square else fmul(u, v)
def counts(mul):
    T9 = [(a, b, c) for a in F for b in F for c in F]
    asc = sum(mul(mul(a, b), c) == mul(a, mul(b, c)) for a, b, c in T9)
    rd = sum(mul(fadd(a, b), c) == fadd(mul(a, c), mul(b, c)) for a, b, c in T9)
    ld = sum(mul(a, fadd(b, c)) == fadd(mul(a, b), mul(a, c)) for a, b, c in T9)
    return asc, rd, ld
print(f"F_9: nonzero squares {[name(s) for s in SQUARES]}; Frobenius a^3 sends i to {name(frob(3))}")
print(f"i o (1 + i) = {name(dick(3, 4))};  i o 1 + i o i = {name(fadd(dick(3, 1), dick(3, 3)))}")
asc, rd, ld = counts(dick)
coupled = all((dick(b, c) in SQUARES) == ((b in SQUARES) == (c in SQUARES)) for b in NZ for c in NZ)
print(f"of 729 triples: associative {asc}, right distributive {rd}, left distributive {ld}")
print(f"a o b is a square exactly when a, b are both squares or both not: {yn(coupled)}")
print(f"F_9's own product: associative, right, left = {counts(fmul)}")
def order(x, mul):
    k, y = 1, x
    while y != 1 and k < 9: y, k = mul(y, x), k + 1    # 9 marks no return to 1
    return k
ords = [order(x, dick) for x in NZ]
noncomm = sum(dick(x, y) != dick(y, x) for x in NZ for y in NZ)
inv_ok = all(any(dick(x, y) == 1 == dick(y, x) for y in NZ) for x in NZ)
print(f"units {[name(x) for x in NZ]}")
print(f"  orders in the near-field {ords}; in the field F_9 {[order(x, fmul) for x in NZ]}")
print(f"every unit has a two-sided inverse: {yn(inv_ok)}; ordered pairs that do not commute: {noncomm}")
print(f"(1+i) o i = {name(dick(4, 3))}, i o (1+i) = {name(dick(3, 4))}, 2 o (1+2i) = {name(dick(2, 7))}")
Q = [(1, 0, 0, 0), (-1, 0, 0, 0), (0, 1, 0, 0), (0, -1, 0, 0),
     (0, 0, 1, 0), (0, 0, -1, 0), (0, 0, 0, 1), (0, 0, 0, -1)]
def qmul(p, q):
    a, b, c, d = p; e, f, g, h = q
    return (a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g, a*g - b*h + c*e + d*f, a*h + b*g - c*f + d*e)
def table(xs, mul): return [[xs.index(mul(x, y)) for y in xs] for x in xs]
tU, tQ, tF = table(list(NZ), dick), table(Q, qmul), table(list(NZ), fmul)
def isos(t1, t2): return sum(all(p[t1[x][y]] == t2[p[x]][p[y]] for x in range(8) for y in range(8))
                             for p in permutations(range(8)))
print(f"bijections onto Q8 = 1, -1, i, -i, j, -j, k, -k keeping products: near-field {isos(tU, tQ)}, "
      f"field F_9 {isos(tF, tQ)}")
wrong_side, fifth = counts(lambda u, v: dick(u, v, on_square=True)), counts(lambda u, v: dick(u, v, pow5))
print(f"twist on the squares instead: {wrong_side}; twist a^5 instead of a^3: {fifth}")
def plane(mul):                                            # point x + 9y; lines y = x o m + b, x = c
    lines = [frozenset(x + 9 * fadd(mul(x, m), b) for x in F) for m in F for b in F]
    lines += [frozenset(c + 9 * y for y in F) for c in F]
    cls = {L: k // 9 for k, L in enumerate(lines)}         # slope m = 0..8, or 9 for vertical
    pairs = {}
    for L in lines:
        for p in L:
            for q in L:
                if p != q: pairs[p, q] = pairs.get((p, q), 0) + 1
    line = {pq: L for L in lines for pq in [(p, q) for p in L for q in L if p != q]}
    thru = {(p, cls[L]): L for L in lines for p in L}
    def desargues(A, B, C, A2):                            # centre O = (0, 0); returns B', C', ok
        B2, = thru[A2, cls[line[A, B]]] & line[0, B]
        C2, = thru[A2, cls[line[A, C]]] & line[0, C]
        return B2, C2, cls[line[B, C]] == cls[line[B2, C2]]
    star = [L for L in lines if 0 in L]                    # the 10 lines through O
    tests = [desargues(A, B, C, A2)[2] for s in range(10) for t in range(s + 1, 10)
             for u in range(t + 1, 10) for A in star[s] - {0} for B in star[t] - {0}
             for C in star[u] - {0} for A2 in star[s] - {0, A}]
    return len(lines), len(pairs) // 2, set(pairs.values()), len(tests), tests.count(False), desargues
nL, nP, mult, nT, bad, des = plane(dick)
fL, fP, fmult, fT, fbad, fdes = plane(fmul)
def pt(p): return f"({name(p % 9)}, {name(p // 9)})"
B2, C2, ok = des(1, 9, 4 + 9, 3)                           # A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0)
print(f"near-field plane: 81 points, {nL} lines, {nP} pairs of points, each on {mult} line(s)")
print(f"Desargues at O = (0, 0): {nT} configurations, {bad} fail; over the field F_9: {fbad} of {fT} fail")
print(f"A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0) -> B' = {pt(B2)}, C' = {pt(C2)}; "
      f"BC parallel to B'C': {yn(ok)}; over F_9 C' = {pt(fdes(1, 9, 13, 3)[1])}")
def primes(n): return [p for p in range(2, n + 1) if n % p == 0 and all(p % d for d in range(2, p))]
dickson = sorted(q ** n for q in range(2, 11) if len(primes(q)) == 1 for n in range(2, 7)
                 if q ** n < 100 and all((q - 1) % p == 0 for p in primes(n)) and (n % 4 or (q - 1) % 4 == 0))
print(f"orders below 100 of Dickson near-fields that are not fields: {dickson}")
print("the seven exceptional near-fields (Zassenhaus 1935), orders: 5^2, 11^2, 7^2, 23^2, 11^2, 29^2, 59^2")
assert right == len(T) and left < right and left_maps == additive        # two roads to the 3 maps
assert len(split) == len(zero_sym) * len(consts) == len(MAPS) and len(moved) == 18
assert closed and hom and kernel == consts and is_ideal(kernel) and not is_ideal(lin)
assert (asc, rd) == (729, 729) and ld < 729 and coupled and counts(fmul) == (729, 729, 729)
assert inv_ok and sorted(ords) == [1, 2, 4, 4, 4, 4, 4, 4] and 8 in [order(x, fmul) for x in NZ]
assert isos(tU, tQ) == 24 and isos(tF, tQ) == 0 and noncomm == 24      # Q8, against |Aut Q8| = 24
assert wrong_side[0] < 729 and fifth[1] < 729
assert (nL, nP, mult) == (90, 3240, {1}) and fbad == 0 < bad and not ok
assert dickson == [9, 25, 49, 64, 81]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
maps of Z/3: 27; h = squaring, f = g = identity, at x = 1:
  h(f + g)(1) = h(2) = 1;  (hf + hg)(1) = 1 + 1 = 2
triples (f, g, h): 19683; (f + g)h = fh + gh holds in 19683; h(f + g) = hf + hg in 3033
maps h with h(f + g) = hf + hg always: [(0, 0, 0), (0, 1, 2), (0, 2, 1)]; the additive maps: [(0, 0, 0), (0, 1, 2), (0, 2, 1)]
zero-symmetric part M0: 9 maps; constant part Mc: 3 maps; distinct sums f0 + fc: 27
maps with f.0 = 0 (the constant f(0)): 9; with f.0 != 0: 18
affine maps x -> sx + t: 9; closed under + and composition: yes
slope s is a homomorphism onto the ring Z/3: yes; its kernel: [(0, 0, 0), (1, 1, 1), (2, 2, 2)]
kernel passes the ideal tests: yes; the maps x -> sx pass: no
F_9: nonzero squares ['1', '2', 'i', '2i']; Frobenius a^3 sends i to 2i
i o (1 + i) = 1+2i;  i o 1 + i o i = 2+i
of 729 triples: associative 729, right distributive 729, left distributive 441
a o b is a square exactly when a, b are both squares or both not: yes
F_9's own product: associative, right, left = (729, 729, 729)
units ['1', '2', 'i', '1+i', '2+i', '2i', '1+2i', '2+2i']
  orders in the near-field [1, 2, 4, 4, 4, 4, 4, 4]; in the field F_9 [1, 2, 4, 8, 8, 4, 8, 8]
every unit has a two-sided inverse: yes; ordered pairs that do not commute: 24
(1+i) o i = 2+i, i o (1+i) = 1+2i, 2 o (1+2i) = 2+i
bijections onto Q8 = 1, -1, i, -i, j, -j, k, -k keeping products: near-field 24, field F_9 0
twist on the squares instead: (345, 729, 441); twist a^5 instead of a^3: (729, 537, 537)
near-field plane: 81 points, 90 lines, 3240 pairs of points, each on {1} line(s)
Desargues at O = (0, 0): 430080 configurations, 241920 fail; over the field F_9: 0 of 430080 fail
A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0) -> B' = (0, i), C' = (1, 2+2i); BC parallel to B'C': no; over F_9 C' = (2+i, i)
orders below 100 of Dickson near-fields that are not fields: [9, 25, 49, 64, 81]
the seven exceptional near-fields (Zassenhaus 1935), orders: 5^2, 11^2, 7^2, 23^2, 11^2, 29^2, 59^2
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Near-rings and near-fields -- the same check as the Python, in Rust.  No crates.
// Part 1: the 27 maps of the 3-hour clock Z/3, added pointwise and composed.
// Part 2: Dickson's near-field on the 9 elements a + bi of F_9, with i^2 = -1 = 2.
// Part 3: its 8 units against the quaternion group Q8, and its plane of order 9.
type Map = [usize; 3]; // f = (f(0), f(1), f(2))
fn add(f: Map, g: Map) -> Map { [0, 1, 2].map(|x| (f[x] + g[x]) % 3) }
fn comp(f: Map, g: Map) -> Map { [0, 1, 2].map(|x| f[g[x]]) } // fg: apply g, then f
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn fm(f: &Map) -> String { format!("({}, {}, {})", f[0], f[1], f[2]) }
fn fl(v: &[Map]) -> String { format!("[{}]", v.iter().map(fm).collect::<Vec<_>>().join(", ")) }
fn fmul(u: usize, v: usize) -> usize { // u = a + 3b stands for a + bi
    let (a, b, c, d) = (u % 3, u / 3, v % 3, v / 3);
    (a * c + 2 * b * d) % 3 + 3 * ((a * d + b * c) % 3)
}
fn fadd(u: usize, v: usize) -> usize { (u % 3 + v % 3) % 3 + 3 * ((u / 3 + v / 3) % 3) }
fn name(u: usize) -> String {
    let (a, b) = (u % 3, u / 3);
    let s = ["", "i", "2i"][b];
    if b == 0 { a.to_string() } else if a == 0 { s.to_string() } else { format!("{}+{}", a, s) }
}
fn names(v: &[usize]) -> String { format!("[{}]", v.iter().map(|&u| format!("'{}'", name(u))).collect::<Vec<_>>().join(", ")) }
fn nums(v: &[usize]) -> String { format!("[{}]", v.iter().map(|u| u.to_string()).collect::<Vec<_>>().join(", ")) }
fn is_sq(u: usize) -> bool { [1, 2, 3, 6].contains(&u) } // the nonzero squares, checked in main
fn frob(u: usize) -> usize { fmul(u, fmul(u, u)) } // u^3, the Frobenius map
fn pow5(u: usize) -> usize { fmul(frob(u), fmul(u, u)) } // u^5: multiplicative, not additive
fn dickt(u: usize, v: usize, tw: fn(usize) -> usize, on_sq: bool) -> usize { // Dickson's product u o v
    if v == 0 { 0 } else if is_sq(v) == on_sq { fmul(tw(u), v) } else { fmul(u, v) }
}
fn dick(u: usize, v: usize) -> usize { dickt(u, v, frob, false) }
fn counts(m: &dyn Fn(usize, usize) -> usize) -> (usize, usize, usize) {
    let (mut a, mut r, mut l) = (0, 0, 0);
    for x in 0..9 { for y in 0..9 { for z in 0..9 {
        if m(m(x, y), z) == m(x, m(y, z)) { a += 1 }
        if m(fadd(x, y), z) == fadd(m(x, z), m(y, z)) { r += 1 }
        if m(x, fadd(y, z)) == fadd(m(x, y), m(x, z)) { l += 1 }
    } } }
    (a, r, l)
}
fn order(x: usize, m: fn(usize, usize) -> usize) -> usize { let (mut k, mut y) = (1, x); while y != 1 && k < 9 { y = m(y, x); k += 1 } k } // 9: never back to 1
fn qmul(p: [i32; 4], q: [i32; 4]) -> [i32; 4] {
    let ([a, b, c, d], [e, f, g, h]) = (p, q);
    [a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g, a*g - b*h + c*e + d*f, a*h + b*g - c*f + d*e]
}
fn isos(t1: &[[usize; 8]; 8], t2: &[[usize; 8]; 8], p: &mut Vec<usize>) -> usize { // try every bijection
    if p.len() == 8 { return ((0..64).all(|k| p[t1[k / 8][k % 8]] == t2[p[k / 8]][p[k % 8]])) as usize }
    let mut n = 0;
    for v in 0..8 { if !p.contains(&v) { p.push(v); n += isos(t1, t2, p); p.pop(); } }
    n
}
struct Plane { lines: Vec<u128>, cls: Vec<usize>, line: Vec<Vec<usize>>, thru: Vec<[usize; 10]> }
fn plane(m: fn(usize, usize) -> usize) -> (Plane, usize, Vec<usize>) { // point x + 9y; lines y = x o m + b, x = c
    let mut lines = vec![];
    for s in 0..9 { for b in 0..9 { lines.push((0..9).fold(0u128, |a, x| a | 1 << (x + 9 * fadd(m(x, s), b)))) } }
    for c in 0..9 { lines.push((0..9).fold(0u128, |a, y| a | 1 << (c + 9 * y))) }
    let cls: Vec<usize> = (0..90).map(|k| k / 9).collect(); // slope 0..8, or 9 for vertical
    let (mut line, mut thru, mut cnt) = (vec![vec![0; 81]; 81], vec![[0; 10]; 81], vec![vec![0; 81]; 81]);
    for (k, &l) in lines.iter().enumerate() { for p in 0..81 { if l >> p & 1 == 1 {
        thru[p][cls[k]] = k;
        for q in 0..81 { if q != p && l >> q & 1 == 1 { line[p][q] = k; cnt[p][q] += 1 } }
    } } }
    let mut mults: Vec<usize> = (0..81).flat_map(|p| (0..81).filter(move |&q| q != p).map(move |q| (p, q))).map(|(p, q)| cnt[p][q]).collect();
    mults.sort(); mults.dedup();
    (Plane { lines, cls, line, thru }, 81 * 80 / 2, mults)
}
fn meet(pl: &Plane, a: usize, b: usize) -> usize { (pl.lines[a] & pl.lines[b]).trailing_zeros() as usize }
fn desargues(pl: &Plane, a: usize, b: usize, c: usize, a2: usize) -> (usize, usize, bool) { // centre O = (0, 0)
    let b2 = meet(pl, pl.thru[a2][pl.cls[pl.line[a][b]]], pl.line[0][b]);
    let c2 = meet(pl, pl.thru[a2][pl.cls[pl.line[a][c]]], pl.line[0][c]);
    (b2, c2, pl.cls[pl.line[b][c]] == pl.cls[pl.line[b2][c2]])
}
fn sweep(pl: &Plane) -> (usize, usize) {
    let star: Vec<u128> = pl.lines.iter().copied().filter(|l| l & 1 == 1).collect(); // the 10 lines through O
    let pts = |l: u128| (1..81).filter(move |&p| l >> p & 1 == 1);
    let (mut n, mut bad) = (0, 0);
    for s in 0..10 { for t in s + 1..10 { for u in t + 1..10 {
        for a in pts(star[s]) { for b in pts(star[t]) { for c in pts(star[u]) { for a2 in pts(star[s]) { if a2 != a {
            n += 1; if !desargues(pl, a, b, c, a2).2 { bad += 1 }
        } } } } }
    } } }
    (n, bad)
}
fn pt(p: usize) -> String { format!("({}, {})", name(p % 9), name(p / 9)) }
fn primes(n: usize) -> Vec<usize> { (2..=n).filter(|&p| n % p == 0 && (2..p).all(|d| p % d != 0)).collect() }
fn main() {
    let maps: Vec<Map> = (0..27).map(|k| [k / 9, k / 3 % 3, k % 3]).collect();
    let (id, sq): (Map, Map) = ([0, 1, 2], [0, 1, 1]); // x and x^2, wrapped at 3
    let two = add(id, id);
    println!("maps of Z/3: {}; h = squaring, f = g = identity, at x = 1:", maps.len());
    println!("  h(f + g)(1) = h({}) = {};  (hf + hg)(1) = 1 + 1 = {}", two[1], comp(sq, two)[1], add(sq, sq)[1]);
    let (mut right, mut left, mut nt) = (0, 0, 0);
    for &f in &maps { for &g in &maps { for &h in &maps {
        nt += 1;
        if comp(add(f, g), h) == add(comp(f, h), comp(g, h)) { right += 1 }
        if comp(h, add(f, g)) == add(comp(h, f), comp(h, g)) { left += 1 }
    } } }
    let left_maps: Vec<Map> = maps.iter().copied().filter(|&h| maps.iter().all(|&f| maps.iter().all(|&g| comp(h, add(f, g)) == add(comp(h, f), comp(h, g))))).collect();
    let additive: Vec<Map> = maps.iter().copied().filter(|h| (0..3).all(|x| (0..3).all(|y| h[(x + y) % 3] == (h[x] + h[y]) % 3))).collect();
    println!("triples (f, g, h): {}; (f + g)h = fh + gh holds in {}; h(f + g) = hf + hg in {}", nt, right, left);
    println!("maps h with h(f + g) = hf + hg always: {}; the additive maps: {}", fl(&left_maps), fl(&additive));
    let zero_sym: Vec<Map> = maps.iter().copied().filter(|f| f[0] == 0).collect();
    let consts: Vec<Map> = maps.iter().copied().filter(|f| f[0] == f[1] && f[1] == f[2]).collect();
    let mut split: Vec<Map> = zero_sym.iter().flat_map(|&a| consts.iter().map(move |&c| add(a, c))).collect(); split.sort(); split.dedup();
    let moved = maps.iter().filter(|&&f| comp(f, [0, 0, 0]) != [0, 0, 0]).count();
    println!("zero-symmetric part M0: {} maps; constant part Mc: {} maps; distinct sums f0 + fc: {}", zero_sym.len(), consts.len(), split.len());
    println!("maps with f.0 = 0 (the constant f(0)): {}; with f.0 != 0: {}", maps.len() - moved, moved);
    let mut aff: Vec<Map> = (0..9).map(|k| { let (a, b) = (k / 3, k % 3); [b, (a + b) % 3, (2 * a + b) % 3] }).collect(); aff.sort(); // x -> sx + t
    let slope = |f: Map| (f[1] + 3 - f[0]) % 3;
    let closed = aff.iter().all(|&f| aff.iter().all(|&g| aff.contains(&add(f, g)) && aff.contains(&comp(f, g))));
    let hom = aff.iter().all(|&f| aff.iter().all(|&g| slope(add(f, g)) == (slope(f) + slope(g)) % 3 && slope(comp(f, g)) == slope(f) * slope(g) % 3));
    let kernel: Vec<Map> = aff.iter().copied().filter(|&f| slope(f) == 0).collect();
    let lin: Vec<Map> = aff.iter().copied().filter(|f| f[0] == 0).collect();
    let is_ideal = |id: &Vec<Map>| id.iter().all(|&i| id.iter().all(|&j| id.contains(&add(i, j))))
        && id.iter().all(|&i| aff.iter().all(|&n| id.contains(&comp(i, n))))
        && aff.iter().all(|&n| aff.iter().all(|&m| id.iter().all(|&i| id.contains(&add(comp(n, add(m, i)), comp(n, m).map(|v| (3 - v) % 3))))));
    println!("affine maps x -> sx + t: {}; closed under + and composition: {}", aff.len(), yn(closed));
    println!("slope s is a homomorphism onto the ring Z/3: {}; its kernel: {}", yn(hom), fl(&kernel));
    println!("kernel passes the ideal tests: {}; the maps x -> sx pass: {}", yn(is_ideal(&kernel)), yn(is_ideal(&lin)));
    let nz: Vec<usize> = (1..9).collect();
    let mut squares: Vec<usize> = nz.iter().map(|&x| fmul(x, x)).collect(); squares.sort(); squares.dedup();
    println!("F_9: nonzero squares {}; Frobenius a^3 sends i to {}", names(&squares), name(frob(3)));
    println!("i o (1 + i) = {};  i o 1 + i o i = {}", name(dick(3, 4)), name(fadd(dick(3, 1), dick(3, 3))));
    let (asc, rd, ld) = counts(&dick);
    let coupled = nz.iter().all(|&b| nz.iter().all(|&c| is_sq(dick(b, c)) == (is_sq(b) == is_sq(c))));
    println!("of 729 triples: associative {}, right distributive {}, left distributive {}", asc, rd, ld);
    println!("a o b is a square exactly when a, b are both squares or both not: {}", yn(coupled));
    println!("F_9's own product: associative, right, left = {:?}", counts(&fmul));
    let ords: Vec<usize> = nz.iter().map(|&x| order(x, dick)).collect();
    let ford: Vec<usize> = nz.iter().map(|&x| order(x, fmul)).collect();
    let noncomm = nz.iter().map(|&x| nz.iter().filter(|&&y| dick(x, y) != dick(y, x)).count()).sum::<usize>();
    let inv_ok = nz.iter().all(|&x| nz.iter().any(|&y| dick(x, y) == 1 && dick(y, x) == 1));
    println!("units {}", names(&nz));
    println!("  orders in the near-field {}; in the field F_9 {}", nums(&ords), nums(&ford));
    println!("every unit has a two-sided inverse: {}; ordered pairs that do not commute: {}", yn(inv_ok), noncomm);
    println!("(1+i) o i = {}, i o (1+i) = {}, 2 o (1+2i) = {}", name(dick(4, 3)), name(dick(3, 4)), name(dick(2, 7)));
    let q: Vec<[i32; 4]> = vec![[1, 0, 0, 0], [-1, 0, 0, 0], [0, 1, 0, 0], [0, -1, 0, 0], [0, 0, 1, 0], [0, 0, -1, 0], [0, 0, 0, 1], [0, 0, 0, -1]];
    let tab = |m: &dyn Fn(usize, usize) -> usize| { let mut t = [[0; 8]; 8]; for x in 0..8 { for y in 0..8 { t[x][y] = m(x, y) } } t };
    let (tu, tf) = (tab(&|x, y| dick(x + 1, y + 1) - 1), tab(&|x, y| fmul(x + 1, y + 1) - 1));
    let tq = tab(&|x, y| q.iter().position(|&r| r == qmul(q[x], q[y])).unwrap());
    let (iu, iff) = (isos(&tu, &tq, &mut vec![]), isos(&tf, &tq, &mut vec![]));
    println!("bijections onto Q8 = 1, -1, i, -i, j, -j, k, -k keeping products: near-field {}, field F_9 {}", iu, iff);
    let (wrong_side, fifth) = (counts(&|u, v| dickt(u, v, frob, true)), counts(&|u, v| dickt(u, v, pow5, false)));
    println!("twist on the squares instead: {:?}; twist a^5 instead of a^3: {:?}", wrong_side, fifth);
    let ((pl, np, mults), (fpl, _, _)) = (plane(dick), plane(fmul));
    let ((nt9, bad), (ft, fbad)) = (sweep(&pl), sweep(&fpl));
    let (b2, c2, ok) = desargues(&pl, 1, 9, 13, 3); // A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0)
    let mstr = format!("{{{}}}", mults.iter().map(|m| m.to_string()).collect::<Vec<_>>().join(", "));
    println!("near-field plane: 81 points, {} lines, {} pairs of points, each on {} line(s)", pl.lines.len(), np, mstr);
    println!("Desargues at O = (0, 0): {} configurations, {} fail; over the field F_9: {} of {} fail", nt9, bad, fbad, ft);
    println!("A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0) -> B' = {}, C' = {}; BC parallel to B'C': {}; over F_9 C' = {}",
             pt(b2), pt(c2), yn(ok), pt(desargues(&fpl, 1, 9, 13, 3).1));
    let mut dickson = vec![];
    for qq in 2..11usize { if primes(qq).len() == 1 { for n in 2..7u32 {
        let qn = qq.pow(n);
        if qn < 100 && primes(n as usize).iter().all(|p| (qq - 1) % p == 0) && (n % 4 != 0 || (qq - 1) % 4 == 0) { dickson.push(qn) }
    } } }
    dickson.sort(); println!("orders below 100 of Dickson near-fields that are not fields: {}", nums(&dickson));
    println!("the seven exceptional near-fields (Zassenhaus 1935), orders: 5^2, 11^2, 7^2, 23^2, 11^2, 29^2, 59^2");
    assert!(right == nt && left < right && left_maps == additive); // two roads to the 3 maps
    assert!(split.len() == zero_sym.len() * consts.len() && split.len() == maps.len() && moved == 18);
    assert!(closed && hom && kernel == consts && is_ideal(&kernel) && !is_ideal(&lin));
    assert!(squares == vec![1, 2, 3, 6] && (asc, rd) == (729, 729) && ld < 729 && coupled && counts(&fmul) == (729, 729, 729));
    assert!(inv_ok && { let mut so = ords.clone(); so.sort(); so } == vec![1, 2, 4, 4, 4, 4, 4, 4] && ford.contains(&8));
    assert!(iu == 24 && iff == 0 && noncomm == 24); // Q8, against |Aut Q8| = 24
    assert!(wrong_side.0 < 729 && fifth.1 < 729);
    assert!(pl.lines.len() == 90 && np == 3240 && mults == vec![1] && fbad == 0 && bad > 0 && !ok);
    assert!(dickson == vec![9, 25, 49, 64, 81]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
maps of Z/3: 27; h = squaring, f = g = identity, at x = 1:
  h(f + g)(1) = h(2) = 1;  (hf + hg)(1) = 1 + 1 = 2
triples (f, g, h): 19683; (f + g)h = fh + gh holds in 19683; h(f + g) = hf + hg in 3033
maps h with h(f + g) = hf + hg always: [(0, 0, 0), (0, 1, 2), (0, 2, 1)]; the additive maps: [(0, 0, 0), (0, 1, 2), (0, 2, 1)]
zero-symmetric part M0: 9 maps; constant part Mc: 3 maps; distinct sums f0 + fc: 27
maps with f.0 = 0 (the constant f(0)): 9; with f.0 != 0: 18
affine maps x -> sx + t: 9; closed under + and composition: yes
slope s is a homomorphism onto the ring Z/3: yes; its kernel: [(0, 0, 0), (1, 1, 1), (2, 2, 2)]
kernel passes the ideal tests: yes; the maps x -> sx pass: no
F_9: nonzero squares ['1', '2', 'i', '2i']; Frobenius a^3 sends i to 2i
i o (1 + i) = 1+2i;  i o 1 + i o i = 2+i
of 729 triples: associative 729, right distributive 729, left distributive 441
a o b is a square exactly when a, b are both squares or both not: yes
F_9's own product: associative, right, left = (729, 729, 729)
units ['1', '2', 'i', '1+i', '2+i', '2i', '1+2i', '2+2i']
  orders in the near-field [1, 2, 4, 4, 4, 4, 4, 4]; in the field F_9 [1, 2, 4, 8, 8, 4, 8, 8]
every unit has a two-sided inverse: yes; ordered pairs that do not commute: 24
(1+i) o i = 2+i, i o (1+i) = 1+2i, 2 o (1+2i) = 2+i
bijections onto Q8 = 1, -1, i, -i, j, -j, k, -k keeping products: near-field 24, field F_9 0
twist on the squares instead: (345, 729, 441); twist a^5 instead of a^3: (729, 537, 537)
near-field plane: 81 points, 90 lines, 3240 pairs of points, each on {1} line(s)
Desargues at O = (0, 0): 430080 configurations, 241920 fail; over the field F_9: 0 of 430080 fail
A = (1, 0), B = (0, 1), C = (1+i, 1), A' = (i, 0) -> B' = (0, i), C' = (1, 2+2i); BC parallel to B'C': no; over F_9 C' = (2+i, i)
orders below 100 of Dickson near-fields that are not fields: [9, 25, 49, 64, 81]
the seven exceptional near-fields (Zassenhaus 1935), orders: 5^2, 11^2, 7^2, 23^2, 11^2, 29^2, 59^2
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the distributive laws for the maps of every group, and settles Dickson's near-field of order 9 by checking every case.

- Take any group $`G`$ written with $`+`$, not necessarily commutative. Then $`(f + g)h = fh + gh`$ for all maps $`f`$, $`g`$, $`h`$ from $`G`$ to itself.
- Take a map $`h`$ of the same group. Then $`h(f + g) = hf + hg`$ for all $`f`$, $`g`$ exactly when $`h(x + y) = h(x) + h(y)`$.
- Take Dickson's product on $`\mathbb{F}_9`$. Then it is associative, and $`(a + b) \circ c = a \circ c + b \circ c`$ for all $`a`$, $`b`$, $`c`$.
- Take any element $`a`$ of $`\mathbb{F}_9`$. Then $`1 \circ a = a \circ 1 = a`$, and if $`a \ne 0`$ some $`b`$ has $`a \circ b = b \circ a = 1`$.
- Take $`a = i`$, $`b = 1`$ and $`c = i`$. Then $`a \circ (b + c) = 1 + 2i`$ but $`a \circ b + a \circ c = 2 + i`$, so the left law fails.
- Take the 8 nonzero elements under $`\circ`$. Then a one-to-one matching with $`Q_8`$ turns every quaternion product into a Dickson product.
- The 27 maps of the clock, the squaring example, the squares 1, 2, $`i`$, $`2i`$ and the 441 left-law triples also check.
- So do $`(1 + i) \circ i = 2 + i`$ and $`(1 + i) \circ (1 + i) = 2`$.

The clock's counts, the zero-symmetric and constant parts, the ideals, the 24 matchings and the plane are left to the Python and Rust checks.

```lean
-- Near-rings: maps of any group to itself, added point by point and chained, always obey the right distributive law and obey the left one for a map h exactly when h respects sums, and Dickson's twisted product on F_9 is a near-field whose 8 nonzero elements form the quaternion group Q8 while the left law fails.
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.GroupTheory.SpecificGroups.Quaternion

/-- The field F_9 = F_3[i]: the pair (a, b) stands for a + b i, with a, b in ZMod 3 and
i^2 = -1. Addition and 0 are those of the pairs; the field's one is the pair (1, 0), written out below because Lean's 1 on a pair is (1, 1). -/
abbrev F9 := ZMod 3 × ZMod 3

/-- The field product of F_9: (a + b i)(c + d i) = (ac - bd) + (ad + bc) i. -/
def F9.mul (x y : F9) : F9 := (x.1 * y.1 - x.2 * y.2, x.1 * y.2 + x.2 * y.1)

/-- Dickson's product a o b on F_9: ab when b is a nonzero square, a^3 b (the Frobenius map
a ↦ a^3 applied to the left factor) when b is not a square, and 0 when b = 0. -/
def dickson (a b : F9) : F9 :=
  if b = 0 then 0
  else if ∃ c : F9, F9.mul c c = b then F9.mul a b
  else F9.mul (F9.mul (F9.mul a a) a) b

/-- The matching of Q8 with the nonzero elements of F_9: a^k goes to the k-th power of i,
and x a^k goes to (1 + i) o i^k. -/
def qToF9Val : QuaternionGroup 2 → F9
  | .a k => if k = 0 then (1, 0) else if k = 1 then (0, 1) else if k = 2 then (2, 0) else (0, 2)
  | .xa k => if k = 0 then (1, 1) else if k = 1 then (2, 1) else if k = 2 then (2, 2) else (1, 2)

/-- The matching as a map into the nonzero elements. -/
def qToF9 (p : QuaternionGroup 2) : {x : F9 // x ≠ 0} :=
  ⟨qToF9Val p, by revert p; decide⟩

/-- The inverse matching. -/
def f9ToQ (x : {x : F9 // x ≠ 0}) : QuaternionGroup 2 :=
  if x.1 = (1, 0) then .a 0 else if x.1 = (0, 1) then .a 1
  else if x.1 = (2, 0) then .a 2 else if x.1 = (0, 2) then .a 3
  else if x.1 = (1, 1) then .xa 0 else if x.1 = (2, 1) then .xa 1
  else if x.1 = (2, 2) then .xa 2 else .xa 3

/-- In the maps of any group G (written with +, not necessarily commutative) to itself, with
point-by-point sum and the product fg meaning "apply g, then f", the right distributive law
(f + g)h = fh + gh holds for all maps, while the left law h(f + g) = hf + hg holds for all f, g
exactly when h respects sums, h(x + y) = h(x) + h(y). -/
theorem maps_right_distributive_and_left_distributive_iff_additive (G : Type*) [AddGroup G] :
    (∀ f g h : G → G, (f + g) ∘ h = f ∘ h + g ∘ h) ∧
      ∀ h : G → G,
        (∀ f g : G → G, h ∘ (f + g) = h ∘ f + h ∘ g) ↔ ∀ x y : G, h (x + y) = h x + h y := by
  refine ⟨fun f g h => rfl, fun h => ⟨fun H x y => ?_, fun H f g => ?_⟩⟩
  · have := congrFun (H (fun _ => x) (fun _ => y)) x
    simpa using this
  · funext x
    simp [H]

/-- Dickson's product on F_9 makes a near-field that is not a division ring: it is associative,
it obeys the right distributive law (a + b) o c = a o c + b o c, the field's one (1, 0) is a two-sided identity,
every nonzero element has a two-sided inverse, but the left distributive law
a o (b + c) = a o b + a o c fails. -/
theorem dickson_near_field_of_order_nine :
    (∀ a b c : F9, dickson (dickson a b) c = dickson a (dickson b c)) ∧
      (∀ a b c : F9, dickson (a + b) c = dickson a c + dickson b c) ∧
      (∀ a : F9, dickson (1, 0) a = a ∧ dickson a (1, 0) = a) ∧
      (∀ a : F9, a ≠ 0 → ∃ b : F9, dickson a b = (1, 0) ∧ dickson b a = (1, 0)) ∧
      ¬ ∀ a b c : F9, dickson a (b + c) = dickson a b + dickson a c := by
  exact ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- The 8 nonzero elements of Dickson's near-field of order 9, under its product, form a group
isomorphic to the quaternion group Q8 = {±1, ±i, ±j, ±k}: there is a one-to-one matching of
Q8 with the nonzero elements that turns quaternion products into Dickson products. -/
theorem dickson_units_isomorphic_to_quaternion_group :
    ∃ e : QuaternionGroup 2 ≃ {x : F9 // x ≠ 0},
      ∀ p q : QuaternionGroup 2, (e (p * q) : F9) = dickson (e p : F9) (e q : F9) := by
  refine ⟨⟨qToF9, f9ToQ, by decide, by decide⟩, ?_⟩
  decide

-- The 3-hour clock Z/3 has 3^3 = 27 maps to itself.
example : Fintype.card (ZMod 3 → ZMod 3) = 27 := by decide

-- h = squaring, f = g = identity: h(f + g)(1) = 1 but (hf + hg)(1) = 2.
example : ((fun x : ZMod 3 => x ^ 2) ∘ (id + id)) 1 = 1 := by decide
example : ((fun x : ZMod 3 => x ^ 2) ∘ id + (fun x : ZMod 3 => x ^ 2) ∘ id) 1 = 2 := by decide

-- The nonzero squares of F_9 are 1, 2, i and 2i.
example : (Finset.univ.filter fun b : F9 => b ≠ 0 ∧ ∃ c : F9, F9.mul c c = b) =
    {(1, 0), (2, 0), (0, 1), (0, 2)} := by decide

-- i o (1 + i) = 1 + 2i, while i o 1 + i o i = 2 + i.
example : dickson (0, 1) (1, 1) = (1, 2) := by decide
example : dickson (0, 1) (1, 0) + dickson (0, 1) (0, 1) = (2, 1) := by decide

-- (1 + i) o i = 2 + i = -(1 + 2i), and (1 + i) o (1 + i) = -1 = 2.
example : dickson (1, 1) (0, 1) = (2, 1) := by decide
example : dickson (1, 1) (1, 1) = (2, 0) := by decide

-- Of the 729 triples, the left distributive law holds in only 441.
set_option maxRecDepth 100000 in
example : (Finset.univ.filter fun t : F9 × F9 × F9 =>
    dickson t.1 (t.2.1 + t.2.2) = dickson t.1 t.2.1 + dickson t.1 t.2.2).card = 441 := by decide

#print axioms maps_right_distributive_and_left_distributive_iff_additive
#print axioms dickson_near_field_of_order_nine
#print axioms dickson_units_isomorphic_to_quaternion_group
#print axioms qToF9Val
#print axioms qToF9
#print axioms f9ToQ
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'maps_right_distributive_and_left_distributive_iff_additive' depends on axioms: [propext, Quot.sound]
'dickson_near_field_of_order_nine' depends on axioms: [propext, Classical.choice, Quot.sound]
'dickson_units_isomorphic_to_quaternion_group' depends on axioms: [propext, Classical.choice, Quot.sound]
'qToF9Val' depends on axioms: [propext, Quot.sound]
'qToF9' depends on axioms: [propext, Classical.choice, Quot.sound]
'f9ToQ' depends on axioms: [propext, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to Dickson's near-field, so expect one to stop the program.
> - **Remove the twist.** Change `frob` to `return u`. Guess first: the product is now the field's, all 729 triples obey the left law, the units form a cycle of 8, and the assert on `ld < 729` stops it.
> - **Chain in the other order.** Change `comp` to `g[f[x]]`, so that `fg` means "apply `f`, then `g`". Guess first: the free law is now on the left, the right law fails, and the first assert stops it.
> - **Give the cube's job to $`a^5`$.** In the line `def dick`, change the default `twist=frob` to `twist=pow5`. Guess first: associativity survives at 729, the right law drops to 537, and no matching with $`Q_8`$ survives. The run stops inside `plane` with a `KeyError`: without the right law, two points no longer always share a line.

---

## The usual mistake

> [!warning]
> **Reading Wedderburn as "every finite system with division commutes".** Wedderburn's little theorem needs both distributive laws. Dickson's near-field of order 9 has an inverse for every nonzero element and an associative product, yet $`i \circ (1 + i) = 1 + 2i`$ while $`(1 + i) \circ i = 2 + i`$. Its units are $`Q_8`$, with 24 ordered pairs that do not commute.
>
> - **Mixing the two conventions.** With $`fg`$ meaning "apply $`g`$, then $`f`$", the free law is $`(f + g)h = fh + gh`$. Some books chain the other way and get left near-rings; switching mid-argument makes every left-law count look like the right one.
> - **Assuming $`f \cdot 0 = 0`$.** Only $`0 \cdot f = 0`$ is forced. In $`M(\mathbb{Z}/3)`$, 18 of the 27 maps send the zero map to a nonzero constant.
> - **Twisting by any power.** $`a^5`$ respects products, so associativity survives, but the right law holds in only 537 of 729 triples. Only a twist that respects sums, the Frobenius map, keeps it.
> - **Testing an ideal by the ring rule "$`nu`$ lies in $`I`$".** Without the left law, the test is $`n(m + u) - nm`$ in $`I`$, and it is what makes the kernel of a homomorphism an ideal.

---

## Where you meet it in real life

- **Substituting polynomials.** Polynomials under addition and substitution form a near-ring: $`(f + g)(h(x)) = f(h(x)) + g(h(x))`$, but substituting a sum into $`x^2`$ creates a cross term. The clock's squaring map shows the same failure.
- **Experimental design and finite geometry.** A plane of order 9 gives 8 Latin squares of order 9 that pair perfectly, the layouts of [Finite planes and orthogonal Latin squares](../../04-Combinatorics%20and%20graphs/16-Designs/03-projective-planes-and-orthogonal-latin-squares.md). Dickson's near-field gives such a set that no field produces, because its plane fails Desargues.
- **Block designs.** Planar near-rings build balanced incomplete block designs, the designs behind fair tournament schedules and some error-correcting codes.
- **The quaternion group.** The same 8-element group $`Q_8`$ appears as $`\pm 1, \pm i, \pm j, \pm k`$ in [Division rings](04-division-rings-wedderburn-and-frobenius.md), where it sits inside the quaternions used for rotations.

> **Say it back**
> The maps of a group to itself, added point by point and chained, keep one distributive law: a sum taken last always splits. A sum fed into a map splits only when the map respects sums, and on the 3-hour clock only 3 of the 27 maps do. A structure with one law is a near-ring, and a near-ring whose nonzero elements form a group is a near-field. Dickson twisted the field of 9 elements by cubing the left factor when the right one is not a square; the cube respects sums, so the one law survives. The result has division but its units are the quaternion group $`Q_8`$, so it is no division ring, and its plane of order 9 breaks Desargues' theorem.

---

## What this builds on

- [Semirings](18-semirings-and-max-plus-algebra.md): the other way to weaken a ring, by dropping subtraction instead of a distributive law.
- [Division rings](04-division-rings-wedderburn-and-frobenius.md): Wedderburn's little theorem, which Dickson's near-field escapes, and the quaternion units.
- [Groups](../../03-Algebra/08-Groups/01-groups.md): the four group rules that the nonzero elements of a near-field obey under its product.
- [Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md): building $`\mathbb{F}_9`$ from $`i^2 = -1`$ over the 3-hour clock.
- [Finite fields](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/09-finite-fields-and-frobenius.md): the Frobenius map, which respects sums and is the twist.
- [Finite planes and orthogonal Latin squares](../../04-Combinatorics%20and%20graphs/16-Designs/03-projective-planes-and-orthogonal-latin-squares.md): planes built from a field, and why a plane of order 9 means 8 Latin squares.

## Where this goes next

- [Quaternion algebras over Q](../13-Ring%20Constructions/10-quaternion-algebras-over-the-rationals.md): Hamilton's quaternions with rational coordinates and their relatives, where the units $`\pm 1, \pm i, \pm j, \pm k`$ of $`Q_8`$ live in a division algebra with both distributive laws.
- [Orders in quaternion algebras](../13-Ring%20Constructions/11-quaternion-orders-and-the-hurwitz-integers.md): the Lipschitz quaternions, whose 8 units are exactly $`Q_8`$, and the Hurwitz integers, which have 24.

The question this card leaves open: does every projective plane of prime order come from a field, as every known one does? It is unproved as of 2026-11-30.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Dickson, L. E. "Definitions of a group and a field by independent postulates." *Transactions of the American Mathematical Society* 6, no. 2 (1905): 198–204. [doi:10.1090/S0002-9947-1905-1500706-2](https://doi.org/10.1090/S0002-9947-1905-1500706-2). The first near-field, built by twisting a finite field's product.
- Zassenhaus, H. "Über endliche Fastkörper." *Abhandlungen aus dem Mathematischen Seminar der Universität Hamburg* 11 (1935): 187–220. [doi:10.1007/BF02940723](https://doi.org/10.1007/BF02940723). The classification of finite near-fields, with the seven exceptions.
- Pilz, G. *Near-Rings: The Theory and its Applications*. North-Holland Mathematics Studies 23. Elsevier, 1977. [§1, The elementary theory of near-rings](https://doi.org/10.1016/S0304-0208(08)72595-7) and [§8, Near-fields and planar near-rings](https://doi.org/10.1016/S0304-0208(08)72602-1). Right near-rings, $`M(G)`$, the zero-symmetric and constant parts, ideals as kernels, near-fields and planar near-rings.
- Lam, C. W. H., G. Kolesova and L. Thiel. "A computer search for finite projective planes of order 9." *Discrete Mathematics* 92 (1991): 187–195. [doi:10.1016/0012-365X(91)90280-F](https://doi.org/10.1016/0012-365X(91)90280-F). The count of exactly four planes of order 9.
