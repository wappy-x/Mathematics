# Quaternion algebras over Q: each one is told apart by the finite, even set of places where it stays a division algebra, read off from Hilbert symbols

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Quaternion algebras over Q

---

## General Overview

Take Hamilton's rule for quaternions, $`i^2 = j^2 = -1`$ and $`ij = -ji`$, and keep only rational coordinates. The element $`x = 1 + 2i + 3j + 4k`$ times its mirror image $`1 - 2i - 3j - 4k`$ gives the plain number $`1 + 4 + 9 + 16 = 30`$.

Now change one rule: $`j^2 = -3`$ instead of $`-1`$. The same element times its mirror gives $`1 + 4 + 27 + 48 = 80`$. Is this a new number system, or the old one in a new basis? Writing down bases and hunting for a change of variables could take a long time.

There is a short answer. Test the system at every **place**, meaning every prime $`p`$ and the real numbers. At each place it either stays a **division algebra** (every nonzero element has an inverse) or becomes the 2 by 2 matrices. The first system stays a division algebra exactly at 2 and at the reals. The second does so exactly at 3 and at the reals. The lists differ, so the systems differ.

That list is the whole fingerprint. Two quaternion algebras over the rationals are the same exactly when their lists agree. The list always has an even number of places, and every finite list of even size occurs.

**A quaternion algebra over Q is fixed, up to isomorphism, by the finite set of places where it stays a division algebra; one Hilbert symbol per place decides membership, reciprocity makes the set even, and every even set occurs.**

**What kind of fact this is:** quaternion algebra, reduced trace, reduced norm, ramified place and discriminant are definitions. The trace and norm identities, the place-by-place test, finiteness and evenness are theorems, proved on this card in Why it works. The classification is a theorem. One direction is proved in its key steps from stated results (Hasse-Minkowski, Brauer-Hasse-Noether). The existence direction is stated with its source (Voight, chapter 14), with printed evidence.

### The picture: one algebra, tested at every place

```mermaid
flowchart LR
    A["(-1, -3) over Q<br/>i² = -1, j² = -3, ij = -ji"] --> R["reals: symbol -1<br/>division algebra"]
    A --> T["prime 2: symbol +1<br/>2 by 2 matrices"]
    A --> H["prime 3: symbol -1<br/>division algebra"]
    A --> O["every other prime: +1<br/>2 by 2 matrices"]
    R --> S["ramified set {3, reals}<br/>size 2, even"]
    H --> S
    S --> D["discriminant 3, definite"]
```

Each arrow enlarges the rationals to one **completion**: the reals, or the $`p`$-adic numbers $`\mathbb{Q}_p`$. Only the reals and the primes dividing $`2ab`$ can give $`-1`$, so the test is finite.

---

## The formula

Carried over, each in one line:

- A **quaternion algebra** $`(a, b)_{\mathbb{Q}}`$, for nonzero rationals $`a, b`$, has basis $`1, i, j, k`$ with $`i^2 = a`$, $`j^2 = b`$ and $`k = ij = -ji`$. It is **central simple** (its centre is $`\mathbb{Q}`$ and its only two-sided ideals are 0 and itself) of dimension 4, so it is either a division algebra or $`M_2(\mathbb{Q})`$, the 2 by 2 rational matrices ([Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md)).
- An **involution** reverses products, $`(xy)^* = y^* x^*`$, and undoes itself ([Rings with involution](05-rings-with-involution.md)).
- The **Hilbert symbol** $`(a, b)_v`$ is $`+1`$ when $`z^2 = au^2 + bw^2`$ has a solution other than zero over the completion $`\mathbb{Q}_v`$, and $`-1`$ when it has none. The product of all the symbols is 1 ([Hasse-Minkowski](../../21-Algebraic%20and%20analytic%20number%20theory/09-Local%20Fields%20and%20Class%20Field%20Theory/01-hasse-minkowski-and-the-hilbert-symbol.md)).

New on this card. For an element $`x = x_0 + x_1 i + x_2 j + x_3 k`$, the **conjugate** $`x^*`$, the **reduced trace** $`\mathrm{trd}`$ and the **reduced norm** $`\mathrm{nrd}`$ are:

```math
x^* = x_0 - x_1 i - x_2 j - x_3 k, \qquad \mathrm{trd}(x) = x + x^* = 2x_0, \qquad \mathrm{nrd}(x) = x x^* = x_0^2 - a x_1^2 - b x_2^2 + ab\, x_3^2, \qquad x^2 - \mathrm{trd}(x)\, x + \mathrm{nrd}(x) = 0
```

**Read it aloud:** the conjugate flips the signs of the three imaginary parts. The element plus its conjugate is twice the rational part, and the element times its conjugate is a rational number given by a four-term quadratic form. Every element is a root of the quadratic built from those two numbers.

At a place $`v`$, the algebra $`B = (a, b)_{\mathbb{Q}}`$ is **ramified** when it stays a division algebra over $`\mathbb{Q}_v`$, and **split** when it becomes $`M_2(\mathbb{Q}_v)`$:

```math
B \text{ ramified at } v \iff (a, b)_v = -1, \qquad \mathrm{Ram}(B) = \{v : (a, b)_v = -1\}, \qquad \lvert \mathrm{Ram}(B) \rvert \text{ is finite and even}, \qquad \mathrm{disc}(B) = \prod_{p \in \mathrm{Ram}(B),\ p \ne \infty} p
```

**Read it aloud:** the algebra is ramified at a place exactly when the Hilbert symbol there is minus one. The ramified places form a finite set of even size. The discriminant multiplies together the ramified primes, leaving out the reals.

The classification:

```math
\{\text{quaternion algebras over } \mathbb{Q}\}/\cong \;\longleftrightarrow\; \{\text{finite sets of places of even size}\}, \qquad B \mapsto \mathrm{Ram}(B)
```

**Read it aloud:** send each quaternion algebra to its ramified set. This matches the algebras, up to isomorphism, one for one with the finite sets of places of even size.

The algebra is **definite** when the reals are in $`\mathrm{Ram}(B)`$, which happens exactly when $`a`$ and $`b`$ are both negative. Then $`\mathrm{nrd}`$ is positive on every nonzero element. Otherwise it is **indefinite**.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`a`$, $`b`$ | the squares of $`i`$ and $`j`$ | $`-1, -1`$ and $`-1, -3`$ | only their square classes matter |
| $`i`$, $`j`$, $`k`$ | basis units; $`k = ij`$, so $`k^2 = -ab`$ | $`k^2 = -1`$ and $`-3`$ | — |
| $`B`$, $`(a, b)_{\mathbb{Q}}`$, $`\mathbb{H}`$ | the quaternion algebra; Hamilton's real quaternions | $`(-1, -1)_{\mathbb{Q}}`$, Hamilton's rules over $`\mathbb{Q}`$ | — |
| $`x`$, $`x_0, \dots, x_3`$; $`y`$ | an element and its coordinates; a second element | $`x = 1 + 2i + 3j + 4k`$, $`y = 2 - i + j`$ | — |
| $`x^*`$ | the conjugate: imaginary signs flipped | $`1 - 2i - 3j - 4k`$ | — |
| $`\mathrm{trd}(x)`$ | reduced trace, $`x + x^* = 2x_0`$ | 2 | grows with $`x_0`$ |
| $`\mathrm{nrd}(x)`$ | reduced norm, $`x x^*`$ | 30 in $`(-1, -1)`$, 80 in $`(-1, -3)`$ | grows as a quadratic in the coordinates |
| $`v`$, $`p`$, $`\mathbb{Q}_v`$, $`B_v`$, $`\infty`$ | a place, a prime, the completion, the algebra over it, the real place | $`\infty, 2, 3`$ | — |
| $`(a, b)_v`$; $`u, w, z`$ | Hilbert symbol; the unknowns of $`z^2 = au^2 + bw^2`$ (in Step 4's symbol rules and the code, $`u`$ and $`w`$ are $`a`$ and $`b`$ with the powers of $`p`$ removed) | $`(-1, -3)_3 = -1`$ | — |
| $`\mathrm{Ram}(B)`$, $`S`$ | the ramified places; any finite set of places | $`\{2, \infty\}`$ and $`\{3, \infty\}`$ | always an even count |
| $`\mathrm{disc}(B)`$ | product of the ramified primes | 2 and 3 | 1 means $`M_2(\mathbb{Q})`$ |
| $`L_x`$, $`M_2(F)`$, $`M_r(D)`$ | the 4 by 4 matrix of $`q \mapsto xq`$; 2 by 2 matrices over a field $`F`$; r by r matrices over a division algebra $`D`$ | trace 4, determinant 900 | — |

On this card $`k`$ is always the quaternion $`ij`$, never a field, although the Brauer-group, involution and Hochschild cards also use $`k`$ for the base field.

### When it holds

- **The field is $`\mathbb{Q}`$, or another number field.** The product formula and the local-global theorems used here are theorems about number fields. Over a field like $`\mathbb{Q}(t)`$ they are not available in this form.
- **Characteristic not 2.** The presentation $`i^2 = a`$, $`j^2 = b`$ needs to divide by 2. Over $`\mathbb{Q}`$ this is automatic.
- **The prime 2 and the reals are always tested.** $`(-1, -1)`$ has $`ab = 1`$, so no prime divides $`ab`$, yet it ramifies at 2 and at the reals. Testing only primes dividing $`ab`$ gives the empty set and the false verdict $`M_2(\mathbb{Q})`$.
- **The rule at 2 is its own formula.** The odd-prime rule used at 2 gives $`(-1, -1)_2 = +1`$ and the set $`\{\infty\}`$, of odd size, which the theorem forbids.
- **"Reduced" means the 2 by 2 answer.** The plain trace and determinant of $`L_x`$ are 4 and 900, not 2 and 30.

---

## Why it works

### Step 0: one bit per place, and reciprocity ties the bits together

Every element is a root of a quadratic with rational coefficients. That gives each element a trace and a norm, as for a 2 by 2 matrix.

Over each completion $`\mathbb{Q}_v`$ there are only two quaternion algebras: the matrices $`M_2(\mathbb{Q}_v)`$ and one division algebra. So each place contributes one bit, split or ramified, and the Hilbert symbol reads it.

The bits are not free. Quadratic reciprocity, in the form of the product formula, forces an even number of them to be "ramified". Hasse's local-global principle then says the bits determine the algebra.

### Step 1: the multiplication table

From $`i^2 = a`$, $`j^2 = b`$ and $`k = ij = -ji`$, every product of two units follows. For example $`ik = i \cdot ij = aj`$ and $`kj = ij \cdot j = bi`$, while $`k^2 = ij\,ij = -i\,i\,j\,j = -ab`$.

The code multiplies with this table and confirms associativity on every triple of basis units, here for $`(-2, -5)`$. For $`x = 1 + 2i + 3j + 4k`$ and $`y = 2 - i + j`$ the products $`xy`$ and $`yx`$ differ, so the algebra does not commute.

### Step 2: conjugation gives the reduced trace and norm

The conjugate flips the signs of $`i`$, $`j`$ and $`k`$. On the units, $`(ij)^* = k^* = -k`$ and $`j^* i^* = (-j)(-i) = ji = -k`$. So conjugation reverses products: it is the **symplectic** involution (the one whose fixed elements are only the rationals) of [Rings with involution](05-rings-with-involution.md).

The sum $`x + x^*`$ is $`2x_0`$, a rational number. The product $`x x^*`$ multiplies out to $`x_0^2 - a x_1^2 - b x_2^2 + ab\, x_3^2`$: the cross terms cancel in pairs because $`ij = -ji`$. For $`x = 1 + 2i + 3j + 4k`$:

- in $`(-1, -1)`$: $`\mathrm{trd}(x) = 2`$ and $`\mathrm{nrd}(x) = 1 + 4 + 9 + 16 = 30`$;
- in $`(-1, -3)`$: $`\mathrm{trd}(x) = 2`$ and $`\mathrm{nrd}(x) = 1 + 4 + 27 + 48 = 80`$.

Since $`x^* = \mathrm{trd}(x) - x`$, the identity $`x x^* = \mathrm{nrd}(x)`$ reads $`x(\mathrm{trd}(x) - x) = \mathrm{nrd}(x)`$. That is the quadratic $`x^2 - 2x + 30 = 0`$ for the first algebra. The code checks it coordinate by coordinate.

The norm multiplies: $`\mathrm{nrd}(xy) = xy\,y^* x^* = x\,\mathrm{nrd}(y)\,x^* = \mathrm{nrd}(x)\mathrm{nrd}(y)`$, since $`\mathrm{nrd}(y)`$ is rational and commutes. With $`\mathrm{nrd}(y) = 6`$, the code finds $`\mathrm{nrd}(xy) = 180 = 30 \times 6`$.

**Why "reduced".** Left multiplication $`q \mapsto xq`$ is a 4 by 4 matrix $`L_x`$. Over a field that splits $`B`$, the algebra is $`M_2`$, and left multiplication acts on each of the two columns of a 2 by 2 matrix separately. So $`L_x`$ is two copies of the 2 by 2 matrix of $`x`$. Its trace is $`2\,\mathrm{trd}(x)`$ and its determinant is $`\mathrm{nrd}(x)^2`$. The code finds trace 4 and determinant $`900 = 30^2`$. The reduced versions are the 2 by 2 trace and determinant.

**A link to the house example.** The trace of a commutator is zero: $`\mathrm{trd}(xy - yx) = 0`$, and the code prints 0. But $`\mathrm{trd}(1) = 2`$. So no two elements of a quaternion algebra satisfy $`xy - yx = 1`$. That is the same trace argument that keeps the rule of [The Weyl algebra](02-weyl-algebras-and-differential-operators.md) out of every matrix ring.

### Step 3: the norm form decides division

The reduced norm is a quadratic form in four unknowns, the **norm form** $`x_0^2 - a x_1^2 - b x_2^2 + ab\, x_3^2`$. If $`\mathrm{nrd}(x) \ne 0`$, then $`x^* / \mathrm{nrd}(x)`$ inverts $`x`$. If $`\mathrm{nrd}(x) = 0`$ for some $`x \ne 0`$, then $`x x^* = 0`$ and $`x`$ is a zero divisor.

So over any field $`F`$ of characteristic not 2, $`(a, b)_F`$ is a division algebra exactly when the norm form has no zero except 0. The Brauer-group card shows this happens exactly when $`z^2 = au^2 + bw^2`$ has no solution except zero ([Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md), Step 2).

Over the reals with $`a, b < 0`$, every term of the norm form is positive, so the algebra is a division algebra. That is "definite". For $`(-1, -3)`$ the form is $`x_0^2 + x_1^2 + 3x_2^2 + 3x_3^2`$. For the indefinite $`(-1, 3)`$, the element $`1 + i + j + k`$ has norm $`1 + 1 - 3 - 3 = -4`$.

### Step 4: the test at each place is one Hilbert symbol

Take $`F = \mathbb{Q}_v`$ in Step 3. The algebra $`B \otimes \mathbb{Q}_v`$, called $`B_v`$, is a division algebra exactly when $`z^2 = au^2 + bw^2`$ has no nonzero solution in $`\mathbb{Q}_v`$. By definition, that is $`(a, b)_v = -1`$. So:

```math
B_v \text{ is a division algebra} \iff (a, b)_v = -1
```

**Read it aloud:** the algebra stays a division algebra over the completion at v exactly when the Hilbert symbol at v is minus one.

The Hilbert symbol formulas come from [Hasse-Minkowski](../../21-Algebraic%20and%20analytic%20number%20theory/09-Local%20Fields%20and%20Class%20Field%20Theory/01-hasse-minkowski-and-the-hilbert-symbol.md) and are not derived again. Two facts from that card do most of the work:

- **At the reals**, the symbol is $`-1`$ exactly when $`a`$ and $`b`$ are both negative.
- **At an odd prime dividing neither $`a`$ nor $`b`$**, the symbol is $`+1`$. A solution mod $`p`$ always exists by counting, and Hensel's lemma lifts it to $`\mathbb{Q}_p`$ ([The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md)).

So only $`\infty`$ and the primes dividing $`2ab`$ can ramify. That proves $`\mathrm{Ram}(B)`$ is finite.

In the symbol formulas, as on the Hasse-Minkowski card, $`u`$ and $`w`$ are no longer the unknowns: they are $`a`$ and $`b`$ with the powers of $`p`$ removed. At an odd prime the symbol uses the Legendre symbol $`(u/p)`$, which is $`+1`$ when $`u`$ is a square mod $`p`$ ([Quadratic residues](../../21-Algebraic%20and%20analytic%20number%20theory/03-Characters%20and%20L-functions/02-quadratic-residues-and-the-legendre-symbol.md)). At 2 it uses $`u`$ and $`w`$ mod 4 and mod 8.

The code computes each symbol twice. One road is the formula. The other is a search for a primitive solution of $`z^2 = au^2 + bw^2`$ modulo $`p^3`$, or $`2^5`$ at the prime 2. A **primitive** solution has $`u, w, z`$ not all divisible by $`p`$. The Hasse-Minkowski card's fold shows that these powers are enough. Every searched symbol agrees with its formula.

### Step 5: the ramified set has even size

The product formula says $`\prod_v (a, b)_v = 1`$ over all places. Every unramified place contributes $`+1`$. Every ramified place contributes $`-1`$. So:

```math
\prod_v (a, b)_v = (-1)^{\lvert \mathrm{Ram}(B) \rvert} = 1, \qquad \text{so } \lvert \mathrm{Ram}(B) \rvert \text{ is even}
```

**Read it aloud:** the product of all the Hilbert symbols is minus one raised to the number of ramified places, and it equals one, so that number is even.

The product formula is quadratic reciprocity with its two supplements, proved on the Hasse-Minkowski card. This is **Hilbert reciprocity**.

Two consequences follow. A definite algebra has an odd number of ramified primes, since the reals use up one slot. An indefinite algebra has an even number, possibly none.

The code counts every pair of squarefree $`a, b`$ from $`-30`$ to $`30`$: 1,444 pairs. It finds 340 with no ramified place, 1,033 with two, 71 with four, and none with an odd count.

### Step 6: the set fixes the algebra

**Same set, same algebra (key steps).**

1. Over each $`\mathbb{Q}_v`$ there is exactly one quaternion division algebra up to isomorphism. Over the reals it is Hamilton's $`\mathbb{H}`$, by Frobenius's theorem ([Division rings](../12-Noncommutative%20Rings/04-division-rings-wedderburn-and-frobenius.md)). Over $`\mathbb{Q}_p`$ the Brauer group is $`\mathbb{Q}/\mathbb{Z}`$, with one element of order 2 (stated on the Brauer-group card, from Serre's *Local Fields*).
2. So if $`\mathrm{Ram}(B) = \mathrm{Ram}(B')`$, then $`B_v \cong B'_v`$ at every place $`v`$.
3. The **Brauer group** collects algebras into classes, counting $`D`$ and $`M_r(D)`$ as one class, with the tensor product as its operation. The Brauer-Hasse-Noether theorem, stated on the Brauer-group card, says an algebra over $`\mathbb{Q}`$ that splits at every place splits over $`\mathbb{Q}`$. Applied to the class $`[B] - [B']`$, it gives $`[B] = [B']`$ in the Brauer group.
4. Both have dimension 4. One Brauer class holds one division algebra $`D`$, and $`B \cong M_r(D)`$ with $`r^2 \dim D = 4`$ fixes $`r`$. So $`B \cong B'`$.

A second route uses Hasse-Minkowski directly. Two quaternion algebras are isomorphic exactly when their norm forms are equivalent, and forms over $`\mathbb{Q}`$ are equivalent when they are equivalent at every place (Serre, chapter IV; Voight).

**An example of step 4.** The algebras $`(-1, -2)`$ and $`(-1, -1)`$ both have the set $`\{2, \infty\}`$. Inside $`(-1, -1)`$, the element $`j + k`$ has $`(j + k)^2 = -1 + (jk + kj) - 1 = -2`$, since $`j`$ and $`k`$ anticommute. It also anticommutes with $`i`$. So $`i \mapsto i`$, $`j \mapsto j + k`$ builds $`(-1, -2)`$ inside $`(-1, -1)`$. The map is injective because $`(-1, -2)`$ is simple, and equal dimensions make it an isomorphism. The code checks both facts.

**Every even set occurs (stated).** For each finite set $`S`$ of places with even size, some $`(a, b)_{\mathbb{Q}}`$ has $`\mathrm{Ram} = S`$ (Voight, chapter 14). The proof chooses $`b`$ as a prime in a suitable arithmetic progression, using Dirichlet's theorem (an arithmetic progression $`c, c + m, c + 2m, \dots`$ with $`c`$ and $`m`$ coprime holds infinitely many primes). The code finds 70 different sets among its 1,444 pairs. For eight target sets it prints the first algebra found:

| Set | First $`(a, b)`$ found | Discriminant | Type |
| --- | --- | --- | --- |
| $`\{2, \infty\}`$ | $`(-1, -1)`$ | 2 | definite |
| $`\{3, \infty\}`$ | $`(-1, -3)`$ | 3 | definite |
| $`\{5, \infty\}`$ | $`(-2, -5)`$ | 5 | definite |
| $`\{7, \infty\}`$ | $`(-1, -7)`$ | 7 | definite |
| $`\{2, 3\}`$ | $`(-1, 3)`$ | 6 | indefinite |
| $`\{2, 5\}`$ | $`(-2, 5)`$ | 10 | indefinite |
| $`\{3, 5\}`$ | $`(2, -15)`$ | 15 | indefinite |
| $`\{2, 3, 5, \infty\}`$ | $`(-3, -10)`$ | 30 | definite |

The discriminant determines the set. Its prime factors are the finite ramified places. The parity of their count says whether $`\infty`$ joins them. So **a quaternion algebra over $`\mathbb{Q}`$ is fixed by one squarefree number**, its discriminant.

**The empty set.** $`(1, b)_{\mathbb{Q}}`$ is $`M_2(\mathbb{Q})`$ for every $`b`$: in $`(1, 3)`$, $`(1 + i)(1 - i) = 1 - i^2 = 0`$. Over the 1,444 pairs, the code finds a rational zero of $`z^2 = au^2 + bw^2`$ (with $`u, w \le 30`$) for each of the 340 pairs with an empty set, and for none of the others.

---

## Worked numbers, by hand

The example is $`B = (-1, -3)_{\mathbb{Q}}`$ and the element $`x = 1 + 2i + 3j + 4k`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| reduced trace | $`2 \times 1`$ | 2 |
| reduced norm | $`1^2 + 2^2 + 3 \cdot 3^2 + 3 \cdot 4^2 = 1 + 4 + 27 + 48`$ | 80 |
| quadratic | $`x^2 - 2x + 80 = 0`$ | holds in every coordinate |
| places that can ramify | $`\infty`$ and the primes dividing $`2ab = 6`$ | $`\infty, 2, 3`$ |
| at $`\infty`$ | $`-1`$ and $`-3`$ both negative | $`(-1, -3)_\infty = -1`$: ramified |
| at 2 | both units, so the symbol is $`(-1)^{\frac{u-1}{2} \cdot \frac{w-1}{2}}`$ with $`u = -1`$, $`w = -3`$: exponent $`(-1)(-2) = 2`$, even | $`(-1, -3)_2 = +1`$: split |
| at 3 | $`-3 = 3 \cdot (-1)`$, so the symbol is $`(-1/3)`$; the only nonzero square mod 3 is 1 | $`(-1, -3)_3 = -1`$: ramified |
| every other prime | $`-1`$ and $`-3`$ are units there | $`+1`$: split |
| ramified set | $`\{3, \infty\}`$, size 2 | even, as Step 5 demands |
| discriminant | product of ramified primes | **3, definite** |

So $`(-1, -3)_{\mathbb{Q}}`$ is the one quaternion algebra over $`\mathbb{Q}`$ with discriminant 3. It differs from Hamilton's $`(-1, -1)_{\mathbb{Q}}`$, whose set is $`\{2, \infty\}`$ and discriminant 2.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Use the odd-prime rule at 2 for $`(-1, -1)`$ | $`\mathrm{Ram} = \{\infty\}`$, an odd set | 2 has its own formula; the true set is $`\{2, \infty\}`$ |
| Test only primes dividing $`ab`$ for $`(-1, -1)`$ | $`\mathrm{Ram} = \{\}`$: "$`M_2(\mathbb{Q})`$" | 2 and $`\infty`$ must always be tested |
| Take the discriminant as $`\lvert ab \rvert`$ for $`(-2, -5)`$ | 10 | 2 divides $`ab`$ but does not ramify; the true discriminant is 5 |
| Take the norm of $`x`$ as $`\det L_x`$ in $`(-1, -1)`$ | 900 | that is $`\mathrm{nrd}(x)^2`$; the reduced norm is 30 |

---

## Code, from first principles, and it actually runs

The code multiplies integer quaternions in $`(a, b)_{\mathbb{Q}}`$ from the multiplication table. It reaches each answer by **four independent roads**. The norm comes from the formula, from $`x x^*`$, and from the determinant of left multiplication. Each Hilbert symbol comes from its formula and from a brute-force search modulo $`p^3`$ or $`2^5`$. Each empty ramified set is matched by a rational zero found by search. The isomorphism $`(-1, -2) \cong (-1, -1)`$ is built by hand and compared with equal ramified sets. Every "what breaks" number is printed.

### Python

```python
# Quaternion algebras over Q -- the check behind the card.  Standard library only.
# Integer quaternions in (a, b)_Q; reduced trace and norm three ways; Hilbert symbols
# by formula against a search mod p^N; ramification sets, evenness and the classification.
from math import isqrt

def mul(x, y, a, b):                      # i^2 = a, j^2 = b, k = ij = -ji
    x0, x1, x2, x3 = x; y0, y1, y2, y3 = y
    return (x0*y0 + a*x1*y1 + b*x2*y2 - a*b*x3*y3, x0*y1 + x1*y0 - b*x2*y3 + b*x3*y2,
            x0*y2 + x2*y0 + a*x1*y3 - a*x3*y1, x0*y3 + x3*y0 + x1*y2 - x2*y1)
def conj(x): return (x[0], -x[1], -x[2], -x[3])
def nrd(x, a, b): return x[0]**2 - a*x[1]**2 - b*x[2]**2 + a*b*x[3]**2
def det(m):                               # cofactor expansion along the top row
    if len(m) == 1: return m[0][0]
    return sum((-1)**c * m[0][c] * det([r[:c] + r[c+1:] for r in m[1:]]) for c in range(len(m)))
E = [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]
def left(x, a, b):                        # 4 by 4 matrix of q -> x q
    cols = [mul(x, e, a, b) for e in E]
    return [[cols[c][r] for c in range(4)] for r in range(4)]

def strip(n, p):
    e = 0
    while n % p == 0: n //= p; e += 1
    return e, n
def leg(u, p): return 1 if pow(u % p, (p - 1) // 2, p) == 1 else -1     # Euler's criterion
def hilbert(a, b, v, odd_rule_at_2=False):                            # v = 0 means the real place
    if v == 0: return -1 if a < 0 and b < 0 else 1
    al, u = strip(a, v); be, w = strip(b, v)
    if v == 2 and not odd_rule_at_2:
        e = ((u - 1)//2) * ((w - 1)//2) + al * ((w*w - 1)//8) + be * ((u*u - 1)//8)
        return -1 if e % 2 else 1
    s = -1 if (al * be * ((v - 1)//2)) % 2 else 1
    return s * (leg(u, v) if be % 2 else 1) * (leg(w, v) if al % 2 else 1)
def search(a, b, p):                      # primitive z^2 = a x^2 + b y^2 mod p^N (a, b squarefree)
    M = p**(5 if p == 2 else 3)
    anyz = {z*z % M for z in range(M)}; unitz = {z*z % M for z in range(M) if z % p}
    return 1 if any((a*x*x + b*y*y) % M in (anyz if (x % p or y % p) else unitz)
                    for x in range(M) for y in range(M)) else -1
def primes(n): return [p for p in range(2, abs(n) + 1) if n % p == 0 and all(p % q for q in range(2, p))]
def places(a, b): return [0] + primes(2 * a * b)
def ram(a, b, **kw): return [v for v in places(a, b) if hilbert(a, b, v, **kw) == -1]
def name(S): return '{' + ', '.join('inf' if v == 0 else str(v) for v in S) + '}'
def disc(S):
    d = 1
    for v in S: d *= v if v else 1
    return d

print('norm and trace of x = 1 + 2i + 3j + 4k')
x, y = (1, 2, 3, 4), (2, -1, 1, 0)
for a, b in [(-1, -1), (-1, -3)]:
    n, xc, L = nrd(x, a, b), mul(x, conj(x), a, b), left(x, a, b)
    q = mul(x, x, a, b); quad = tuple(q[i] - 2*x[i] + (n if i == 0 else 0) for i in range(4))
    print(f'  ({a}, {b}): trd {x[0] + conj(x)[0]}, nrd {n}, x x* {xc}, trace L {sum(L[i][i] for i in range(4))}, det L {det(L)}')
    xy, yx = mul(x, y, a, b), mul(y, x, a, b)
    print(f'    x^2 - trd x + nrd = {quad}, nrd(y) {nrd(y, a, b)}, nrd(xy) {nrd(xy, a, b)}, trd(xy - yx) {2*(xy[0] - yx[0])}')
    assert xc == (n, 0, 0, 0) and det(L) == n * n and quad == (0, 0, 0, 0)
    assert nrd(xy, a, b) == n * nrd(y, a, b) and xy[0] == yx[0] and xy != yx
assert all(mul(mul(E[r], E[s], -2, -5), E[t], -2, -5) == mul(E[r], mul(E[s], E[t], -2, -5), -2, -5)
           for r in range(4) for s in range(4) for t in range(4)), 'associative on the basis'

print('Hilbert symbols, formula / search, at each place that can ramify')
for a, b in [(-1, -1), (-1, -3), (-1, 3), (-2, -5), (-1, -2), (1, 7)]:
    row = []
    for v in places(a, b):
        f = hilbert(a, b, v); s = (-1 if a < 0 and b < 0 else 1) if v == 0 else search(a, b, v)
        assert f == s, (a, b, v); row.append(f"{'inf' if v == 0 else v}: {f:+d}/{s:+d}")
    S = ram(a, b); kind = 'definite' if 0 in S else 'indefinite'
    print(f'  ({a}, {b})  ' + '  '.join(row) + f'  -> ram {name(S)}, disc {disc(S)}, {kind}')
J = (0, 0, 1, 1)                          # j + k inside (-1, -1)
print('(-1, -2) inside (-1, -1): (j + k)^2 =', mul(J, J, -1, -1), ' i(j+k) + (j+k)i =',
      tuple(p + q for p, q in zip(mul(E[1], J, -1, -1), mul(J, E[1], -1, -1))))
assert mul(J, J, -1, -1) == (-2, 0, 0, 0) and ram(-1, -2) == ram(-1, -1) == [0, 2] and ram(-1, -3) == [0, 3]
print('(1, 3): (1 + i)(1 - i) =', mul((1, 1, 0, 0), (1, -1, 0, 0), 1, 3))

SF = sorted((n for n in range(-30, 31) if n and all(n % (p*p) for p in range(2, 6))), key=lambda n: (abs(n), n))
count, sets, first, split_ok, odd = {}, set(), {}, 0, 0
for a in SF:
    for b in SF:
        S = tuple(ram(a, b)); count[len(S)] = count.get(len(S), 0) + 1; sets.add(S)
        first.setdefault(S, (a, b)); odd += len(S) % 2
        sol = any(isqrt(a*u*u + b*w*w)**2 == a*u*u + b*w*w for u in range(31) for w in range(31)
                  if (u or w) and a*u*u + b*w*w >= 0)
        split_ok += (sol == (len(S) == 0))
print(f'pairs a, b squarefree in [-30, 30]: {len(SF)**2}; ramified places 0/2/4: '
      f'{count.get(0, 0)}/{count.get(2, 0)}/{count.get(4, 0)}; odd: {odd}')
print(f'  empty set <-> rational zero of z^2 = a u^2 + b w^2 found: {split_ok} of {len(SF)**2}')
print(f'  distinct ramification sets: {len(sets)}')
assert odd == 0 and split_ok == len(SF)**2 and sum(count.values()) == len(SF)**2
print('first algebra found for each set')
for S in [(0, 2), (0, 3), (0, 5), (0, 7), (2, 3), (2, 5), (3, 5), (0, 2, 3, 5)]:
    a, b = first[S]; print(f'  {name(S):18} ({a}, {b})  disc {disc(S)}')

print('what breaks')
print('  odd-prime rule at 2 for (-1, -1): ram', name(ram(-1, -1, odd_rule_at_2=True)))
print('  only primes dividing ab for (-1, -1): ram', name([v for v in primes(-1 * -1) if hilbert(-1, -1, v) == -1]))
print('  disc as |ab| for (-2, -5):', abs(-2 * -5), ' true disc', disc(ram(-2, -5)))
print('  det of left multiplication as the norm of x:', det(left(x, -1, -1)), ' nrd', nrd(x, -1, -1))
assert len(ram(-1, -1, odd_rule_at_2=True)) == 1
print('try')
for a, b in [(-1, -7), (2, 5), (-3, -3)]: print(f'  ({a}, {b}): ram {name(ram(a, b))}, disc {disc(ram(a, b))}')
print('  nrd(1 + i + j + k) in (-1, -1):', nrd((1, 1, 1, 1), -1, -1), ' in (-1, 3):', nrd((1, 1, 1, 1), -1, 3))
print('ALL CHECKS PASS')
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
norm and trace of x = 1 + 2i + 3j + 4k
  (-1, -1): trd 2, nrd 30, x x* (30, 0, 0, 0), trace L 4, det L 900
    x^2 - trd x + nrd = (0, 0, 0, 0), nrd(y) 6, nrd(xy) 180, trd(xy - yx) 0
  (-1, -3): trd 2, nrd 80, x x* (80, 0, 0, 0), trace L 4, det L 6400
    x^2 - trd x + nrd = (0, 0, 0, 0), nrd(y) 8, nrd(xy) 640, trd(xy - yx) 0
Hilbert symbols, formula / search, at each place that can ramify
  (-1, -1)  inf: -1/-1  2: -1/-1  -> ram {inf, 2}, disc 2, definite
  (-1, -3)  inf: -1/-1  2: +1/+1  3: -1/-1  -> ram {inf, 3}, disc 3, definite
  (-1, 3)  inf: +1/+1  2: -1/-1  3: -1/-1  -> ram {2, 3}, disc 6, indefinite
  (-2, -5)  inf: -1/-1  2: +1/+1  5: -1/-1  -> ram {inf, 5}, disc 5, definite
  (-1, -2)  inf: -1/-1  2: -1/-1  -> ram {inf, 2}, disc 2, definite
  (1, 7)  inf: +1/+1  2: +1/+1  7: +1/+1  -> ram {}, disc 1, indefinite
(-1, -2) inside (-1, -1): (j + k)^2 = (-2, 0, 0, 0)  i(j+k) + (j+k)i = (0, 0, 0, 0)
(1, 3): (1 + i)(1 - i) = (0, 0, 0, 0)
pairs a, b squarefree in [-30, 30]: 1444; ramified places 0/2/4: 340/1033/71; odd: 0
  empty set <-> rational zero of z^2 = a u^2 + b w^2 found: 1444 of 1444
  distinct ramification sets: 70
first algebra found for each set
  {inf, 2}           (-1, -1)  disc 2
  {inf, 3}           (-1, -3)  disc 3
  {inf, 5}           (-2, -5)  disc 5
  {inf, 7}           (-1, -7)  disc 7
  {2, 3}             (-1, 3)  disc 6
  {2, 5}             (-2, 5)  disc 10
  {3, 5}             (2, -15)  disc 15
  {inf, 2, 3, 5}     (-3, -10)  disc 30
what breaks
  odd-prime rule at 2 for (-1, -1): ram {inf}
  only primes dividing ab for (-1, -1): ram {}
  disc as |ab| for (-2, -5): 10  true disc 5
  det of left multiplication as the norm of x: 900  nrd 30
try
  (-1, -7): ram {inf, 7}, disc 7
  (2, 5): ram {2, 5}, disc 10
  (-3, -3): ram {inf, 3}, disc 3
  nrd(1 + i + j + k) in (-1, -1): 4  in (-1, 3): -4
ALL CHECKS PASS
```

In each symbol row, the number before the slash is the formula and the number after it is the search. The real place has no search: its rule is the sign test.

### Rust

The same checks, the same inputs and the same printed lines. Integers are `i64`; no value comes near overflow.

```rust
// Quaternion algebras over Q -- the same check as quaternion_algebras_over_the_rationals_check.py.
// Standard library only, no crates.  Integer quaternions in (a, b)_Q; reduced trace and norm
// three ways; Hilbert symbols by formula against a search mod p^N; ramification sets.
use std::collections::{BTreeMap, BTreeSet, HashSet};
type Q = [i64; 4];
const E: [Q; 4] = [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]];

fn mul(x: Q, y: Q, a: i64, b: i64) -> Q {          // i^2 = a, j^2 = b, k = ij = -ji
    [x[0]*y[0] + a*x[1]*y[1] + b*x[2]*y[2] - a*b*x[3]*y[3], x[0]*y[1] + x[1]*y[0] - b*x[2]*y[3] + b*x[3]*y[2],
     x[0]*y[2] + x[2]*y[0] + a*x[1]*y[3] - a*x[3]*y[1], x[0]*y[3] + x[3]*y[0] + x[1]*y[2] - x[2]*y[1]]
}
fn conj(x: Q) -> Q { [x[0], -x[1], -x[2], -x[3]] }
fn nrd(x: Q, a: i64, b: i64) -> i64 { x[0]*x[0] - a*x[1]*x[1] - b*x[2]*x[2] + a*b*x[3]*x[3] }
fn det(m: &Vec<Vec<i64>>) -> i64 {                  // cofactor expansion along the top row
    if m.len() == 1 { return m[0][0]; }
    (0..m.len()).map(|c| {
        let minor: Vec<Vec<i64>> = m[1..].iter().map(|r| [&r[..c], &r[c + 1..]].concat()).collect();
        (if c % 2 == 0 { 1 } else { -1 }) * m[0][c] * det(&minor)
    }).sum()
}
fn left(x: Q, a: i64, b: i64) -> Vec<Vec<i64>> {    // 4 by 4 matrix of q -> x q
    let cols: Vec<Q> = E.iter().map(|&e| mul(x, e, a, b)).collect();
    (0..4).map(|r| (0..4).map(|c| cols[c][r]).collect()).collect()
}
fn tup(x: Q) -> String { format!("({}, {}, {}, {})", x[0], x[1], x[2], x[3]) }
fn strip(mut n: i64, p: i64) -> (i64, i64) { let mut e = 0; while n % p == 0 { n /= p; e += 1; } (e, n) }
fn powmod(mut b: i64, mut e: i64, m: i64) -> i64 {
    let mut r = 1; b = b.rem_euclid(m);
    while e > 0 { if e & 1 == 1 { r = r * b % m; } b = b * b % m; e >>= 1; }
    r
}
fn leg(u: i64, p: i64) -> i64 { if powmod(u, (p - 1) / 2, p) == 1 { 1 } else { -1 } }   // Euler's criterion
fn hilbert(a: i64, b: i64, v: i64, odd_rule_at_2: bool) -> i64 {   // v = 0 means the real place
    if v == 0 { return if a < 0 && b < 0 { -1 } else { 1 }; }
    let (al, u) = strip(a, v); let (be, w) = strip(b, v);
    if v == 2 && !odd_rule_at_2 {
        let e = (u - 1).div_euclid(2) * (w - 1).div_euclid(2) + al * ((w*w - 1) / 8) + be * ((u*u - 1) / 8);
        return if e.rem_euclid(2) == 1 { -1 } else { 1 };
    }
    let s = if (al * be * ((v - 1) / 2)) % 2 == 1 { -1 } else { 1 };
    s * (if be % 2 == 1 { leg(u, v) } else { 1 }) * (if al % 2 == 1 { leg(w, v) } else { 1 })
}
fn search(a: i64, b: i64, p: i64) -> i64 {         // primitive z^2 = a x^2 + b y^2 mod p^N (a, b squarefree)
    let m = p.pow(if p == 2 { 5 } else { 3 });
    let anyz: HashSet<i64> = (0..m).map(|z| z * z % m).collect();
    let unitz: HashSet<i64> = (0..m).filter(|z| z % p != 0).map(|z| z * z % m).collect();
    for x in 0..m { for y in 0..m {
        let r = (a*x*x + b*y*y).rem_euclid(m);
        if (if x % p != 0 || y % p != 0 { &anyz } else { &unitz }).contains(&r) { return 1; }
    } }
    -1
}
fn primes(n: i64) -> Vec<i64> { (2..=n.abs()).filter(|&p| n % p == 0 && (2..p).all(|q| p % q != 0)).collect() }
fn places(a: i64, b: i64) -> Vec<i64> { let mut v = vec![0]; v.extend(primes(2 * a * b)); v }
fn ram_r(a: i64, b: i64, odd2: bool) -> Vec<i64> { places(a, b).into_iter().filter(|&v| hilbert(a, b, v, odd2) == -1).collect() }
fn ram(a: i64, b: i64) -> Vec<i64> { ram_r(a, b, false) }
fn name(s: &[i64]) -> String {
    let parts: Vec<String> = s.iter().map(|&v| if v == 0 { "inf".to_string() } else { v.to_string() }).collect();
    format!("{{{}}}", parts.join(", "))
}
fn disc(s: &[i64]) -> i64 { s.iter().map(|&v| if v == 0 { 1 } else { v }).product() }
fn isq(n: i64) -> bool { let r = (n as f64).sqrt() as i64; (r - 1..=r + 1).any(|t| t >= 0 && t * t == n) }

fn main() {
    println!("norm and trace of x = 1 + 2i + 3j + 4k");
    let (x, y): (Q, Q) = ([1, 2, 3, 4], [2, -1, 1, 0]);
    for (a, b) in [(-1, -1), (-1, -3)] {
        let (n, xc, l) = (nrd(x, a, b), mul(x, conj(x), a, b), left(x, a, b));
        let q = mul(x, x, a, b);
        let quad: Q = [q[0] - 2*x[0] + n, q[1] - 2*x[1], q[2] - 2*x[2], q[3] - 2*x[3]];
        println!("  ({}, {}): trd {}, nrd {}, x x* {}, trace L {}, det L {}", a, b, x[0] + conj(x)[0], n, tup(xc),
                 (0..4).map(|i| l[i][i]).sum::<i64>(), det(&l));
        let (xy, yx) = (mul(x, y, a, b), mul(y, x, a, b));
        println!("    x^2 - trd x + nrd = {}, nrd(y) {}, nrd(xy) {}, trd(xy - yx) {}", tup(quad), nrd(y, a, b), nrd(xy, a, b), 2 * (xy[0] - yx[0]));
        assert!(xc == [n, 0, 0, 0] && det(&l) == n * n && quad == [0, 0, 0, 0]);
        assert!(nrd(xy, a, b) == n * nrd(y, a, b) && xy[0] == yx[0] && xy != yx);
    }
    for r in 0..4 { for s in 0..4 { for t in 0..4 {
        assert!(mul(mul(E[r], E[s], -2, -5), E[t], -2, -5) == mul(E[r], mul(E[s], E[t], -2, -5), -2, -5), "associative on the basis");
    } } }

    println!("Hilbert symbols, formula / search, at each place that can ramify");
    for (a, b) in [(-1, -1), (-1, -3), (-1, 3), (-2, -5), (-1, -2), (1, 7)] {
        let mut row: Vec<String> = vec![];
        for v in places(a, b) {
            let f = hilbert(a, b, v, false);
            let s = if v == 0 { if a < 0 && b < 0 { -1 } else { 1 } } else { search(a, b, v) };
            assert!(f == s, "{} {} {}", a, b, v);
            row.push(format!("{}: {:+}/{:+}", if v == 0 { "inf".to_string() } else { v.to_string() }, f, s));
        }
        let s = ram(a, b); let kind = if s.contains(&0) { "definite" } else { "indefinite" };
        println!("  ({}, {})  {}  -> ram {}, disc {}, {}", a, b, row.join("  "), name(&s), disc(&s), kind);
    }
    let jk: Q = [0, 0, 1, 1];                       // j + k inside (-1, -1)
    let (p1, p2) = (mul(E[1], jk, -1, -1), mul(jk, E[1], -1, -1));
    println!("(-1, -2) inside (-1, -1): (j + k)^2 = {}  i(j+k) + (j+k)i = {}", tup(mul(jk, jk, -1, -1)),
             tup([p1[0] + p2[0], p1[1] + p2[1], p1[2] + p2[2], p1[3] + p2[3]]));
    assert!(mul(jk, jk, -1, -1) == [-2, 0, 0, 0] && ram(-1, -2) == ram(-1, -1) && ram(-1, -1) == vec![0, 2] && ram(-1, -3) == vec![0, 3]);
    println!("(1, 3): (1 + i)(1 - i) = {}", tup(mul([1, 1, 0, 0], [1, -1, 0, 0], 1, 3)));

    let mut sf: Vec<i64> = (-30..=30).filter(|&n| n != 0 && (2..6).all(|p| n % (p * p) != 0)).collect();
    sf.sort_by_key(|&n| (n.abs(), n));
    let (mut count, mut sets, mut first) = (BTreeMap::new(), BTreeSet::new(), BTreeMap::new());
    let (mut split_ok, mut odd) = (0, 0);
    for &a in &sf { for &b in &sf {
        let s = ram(a, b);
        *count.entry(s.len()).or_insert(0) += 1; sets.insert(s.clone());
        first.entry(s.clone()).or_insert((a, b)); odd += s.len() % 2;
        let sol = (0..31i64).any(|u| (0..31i64).any(|w| (u != 0 || w != 0) && a*u*u + b*w*w >= 0 && isq(a*u*u + b*w*w)));
        if sol == s.is_empty() { split_ok += 1; }
    } }
    let n2 = sf.len() * sf.len(); let g = |k: usize| *count.get(&k).unwrap_or(&0);
    println!("pairs a, b squarefree in [-30, 30]: {}; ramified places 0/2/4: {}/{}/{}; odd: {}", n2, g(0), g(2), g(4), odd);
    println!("  empty set <-> rational zero of z^2 = a u^2 + b w^2 found: {} of {}", split_ok, n2);
    println!("  distinct ramification sets: {}", sets.len());
    assert!(odd == 0 && split_ok == n2 && count.values().sum::<usize>() == n2);
    println!("first algebra found for each set");
    for s in [vec![0, 2], vec![0, 3], vec![0, 5], vec![0, 7], vec![2, 3], vec![2, 5], vec![3, 5], vec![0, 2, 3, 5]] {
        let (a, b) = first[&s];
        println!("  {:18} ({}, {})  disc {}", name(&s), a, b, disc(&s));
    }

    println!("what breaks");
    println!("  odd-prime rule at 2 for (-1, -1): ram {}", name(&ram_r(-1, -1, true)));
    let only_ab: Vec<i64> = primes(-1 * -1).into_iter().filter(|&v| hilbert(-1, -1, v, false) == -1).collect();
    println!("  only primes dividing ab for (-1, -1): ram {}", name(&only_ab));
    println!("  disc as |ab| for (-2, -5): {}  true disc {}", (-2i64 * -5).abs(), disc(&ram(-2, -5)));
    println!("  det of left multiplication as the norm of x: {}  nrd {}", det(&left(x, -1, -1)), nrd(x, -1, -1));
    assert!(ram_r(-1, -1, true).len() == 1);
    println!("try");
    for (a, b) in [(-1, -7), (2, 5), (-3, -3)] { println!("  ({}, {}): ram {}, disc {}", a, b, name(&ram(a, b)), disc(&ram(a, b))); }
    println!("  nrd(1 + i + j + k) in (-1, -1): {}  in (-1, 3): {}", nrd([1, 1, 1, 1], -1, -1), nrd([1, 1, 1, 1], -1, 3));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
norm and trace of x = 1 + 2i + 3j + 4k
  (-1, -1): trd 2, nrd 30, x x* (30, 0, 0, 0), trace L 4, det L 900
    x^2 - trd x + nrd = (0, 0, 0, 0), nrd(y) 6, nrd(xy) 180, trd(xy - yx) 0
  (-1, -3): trd 2, nrd 80, x x* (80, 0, 0, 0), trace L 4, det L 6400
    x^2 - trd x + nrd = (0, 0, 0, 0), nrd(y) 8, nrd(xy) 640, trd(xy - yx) 0
Hilbert symbols, formula / search, at each place that can ramify
  (-1, -1)  inf: -1/-1  2: -1/-1  -> ram {inf, 2}, disc 2, definite
  (-1, -3)  inf: -1/-1  2: +1/+1  3: -1/-1  -> ram {inf, 3}, disc 3, definite
  (-1, 3)  inf: +1/+1  2: -1/-1  3: -1/-1  -> ram {2, 3}, disc 6, indefinite
  (-2, -5)  inf: -1/-1  2: +1/+1  5: -1/-1  -> ram {inf, 5}, disc 5, definite
  (-1, -2)  inf: -1/-1  2: -1/-1  -> ram {inf, 2}, disc 2, definite
  (1, 7)  inf: +1/+1  2: +1/+1  7: +1/+1  -> ram {}, disc 1, indefinite
(-1, -2) inside (-1, -1): (j + k)^2 = (-2, 0, 0, 0)  i(j+k) + (j+k)i = (0, 0, 0, 0)
(1, 3): (1 + i)(1 - i) = (0, 0, 0, 0)
pairs a, b squarefree in [-30, 30]: 1444; ramified places 0/2/4: 340/1033/71; odd: 0
  empty set <-> rational zero of z^2 = a u^2 + b w^2 found: 1444 of 1444
  distinct ramification sets: 70
first algebra found for each set
  {inf, 2}           (-1, -1)  disc 2
  {inf, 3}           (-1, -3)  disc 3
  {inf, 5}           (-2, -5)  disc 5
  {inf, 7}           (-1, -7)  disc 7
  {2, 3}             (-1, 3)  disc 6
  {2, 5}             (-2, 5)  disc 10
  {3, 5}             (2, -15)  disc 15
  {inf, 2, 3, 5}     (-3, -10)  disc 30
what breaks
  odd-prime rule at 2 for (-1, -1): ram {inf}
  only primes dividing ab for (-1, -1): ram {}
  disc as |ab| for (-2, -5): 10  true disc 5
  det of left multiplication as the norm of x: 900  nrd 30
try
  (-1, -7): ram {inf, 7}, disc 7
  (2, 5): ram {2, 5}, disc 10
  (-3, -3): ram {inf, 3}, disc 3
  nrd(1 + i + j + k) in (-1, -1): 4  in (-1, 3): -4
ALL CHECKS PASS
```

### Lean

Lean proves the trace and norm identities, the division test over every field, the definite case and the worked numbers.

- Take elements $`x`$ and $`y`$ of any $`(a, b)_{\mathbb{Q}}`$. Then $`x + x^* = 2x_0`$ and $`x x^* = \mathrm{nrd}(x)`$, the norm form.
- Take any $`x`$ there. Then $`x^2 - \mathrm{trd}(x)\, x + \mathrm{nrd}(x) = 0`$.
- Take any $`x`$ and $`y`$ there. Then $`\mathrm{nrd}(xy) = \mathrm{nrd}(x)\, \mathrm{nrd}(y)`$.
- Take any $`x`$ and $`y`$ there. Then $`\mathrm{trd}(xy - yx) = 0`$, so $`xy - yx = 1`$ never holds.
- Take any field $`F`$ and any $`a`$, $`b`$ in it. Then $`(a, b)_F`$ is a division algebra exactly when the norm form has no zero except 0.
- Take $`a < 0`$ and $`b < 0`$. Then in $`(a, b)_{\mathbb{Q}}`$ every nonzero $`x`$ has $`\mathrm{nrd}(x) > 0`$ and an inverse.
- Take $`x = 1 + 2i + 3j + 4k`$. Then $`x x^* = 30`$ in $`(-1, -1)`$ and 80 in $`(-1, -3)`$.
- In $`(-1, -1)`$, $`x + x^* = 2`$ and $`x^2 - 2x + 30 = 0`$.
- Take $`y = 2 - i + j`$ in $`(-1, -1)`$. Then $`\mathrm{nrd}(y) = 6`$ and $`\mathrm{nrd}(xy) = 180`$. Also $`xy \ne yx`$, though $`xy - yx`$ has rational part 0.
- In $`(-1, -1)`$, $`(j + k)^2 = -2`$, and $`j + k`$ anticommutes with $`i`$.
- In $`(1, 3)`$, $`(1 + i)(1 - i) = 0`$, so $`1 + i`$ is a zero divisor.
- $`\mathrm{nrd}(1 + i + j + k)`$ is 4 in $`(-1, -1)`$ and $`-4`$ in $`(-1, 3)`$.
- $`-1`$ is not a square mod 3, nor mod 7.

Hilbert symbols, ramified sets, their even size, discriminants and the matrix $`L_x`$ are left to the Python and Rust checks.

```lean
-- Quaternion algebras over Q: in (a, b) with i^2 = a, j^2 = b, ij = -ji, the conjugate gives the reduced trace 2x_0 and reduced norm x_0^2 - a x_1^2 - b x_2^2 + ab x_3^2 (multiplicative, and a root of the quadratic), the algebra is a division algebra exactly when this norm form has no zero but 0, and for a, b < 0 the norm is positive on every nonzero element.
import Mathlib.Algebra.Quaternion
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped Quaternion

/-- The reduced norm of `x = x₀ + x₁ i + x₂ j + x₃ k` in `(a, b)_F` (Mathlib's `ℍ[F,a,b]`, with
`i² = a`, `j² = b`, `k = ij = -ji`): the norm form `x₀² - a x₁² - b x₂² + ab x₃²`. -/
def nrd {F : Type*} [CommRing F] {a b : F} (x : ℍ[F,a,b]) : F :=
  x.re ^ 2 - a * x.imI ^ 2 - b * x.imJ ^ 2 + a * b * x.imK ^ 2

theorem nrd_mul_star {F : Type*} [CommRing F] {a b : F} (x : ℍ[F,a,b]) :
    x * star x = ((nrd x : F) : ℍ[F,a,b]) := by
  apply QuaternionAlgebra.ext
  · rw [QuaternionAlgebra.re_coe]; simp [nrd]; ring
  · rw [QuaternionAlgebra.imI_coe]; simp; ring
  · rw [QuaternionAlgebra.imJ_coe]; simp; ring
  · rw [QuaternionAlgebra.imK_coe]; simp; ring

theorem nrd_star_mul {F : Type*} [CommRing F] {a b : F} (x : ℍ[F,a,b]) :
    star x * x = ((nrd x : F) : ℍ[F,a,b]) := by
  apply QuaternionAlgebra.ext
  · rw [QuaternionAlgebra.re_coe]; simp [nrd]; ring
  · rw [QuaternionAlgebra.imI_coe]; simp; ring
  · rw [QuaternionAlgebra.imJ_coe]; simp; ring
  · rw [QuaternionAlgebra.imK_coe]; simp; ring

theorem nrd_mul {F : Type*} [CommRing F] {a b : F} (x y : ℍ[F,a,b]) :
    nrd (x * y) = nrd x * nrd y := by
  simp [nrd]
  ring

theorem isUnit_of_nrd_ne_zero {F : Type*} [Field F] {a b : F} (x : ℍ[F,a,b]) (h : nrd x ≠ 0) :
    IsUnit x := by
  refine ⟨⟨x, ((nrd x)⁻¹ : F) • star x, ?_, ?_⟩, rfl⟩
  · rw [mul_smul_comm, nrd_mul_star, ← QuaternionAlgebra.coe_mul_eq_smul, ← QuaternionAlgebra.coe_mul,
      inv_mul_cancel₀ h, QuaternionAlgebra.coe_one]
  · rw [smul_mul_assoc, nrd_star_mul, ← QuaternionAlgebra.coe_mul_eq_smul, ← QuaternionAlgebra.coe_mul,
      inv_mul_cancel₀ h, QuaternionAlgebra.coe_one]

/-- Reduced trace and reduced norm in `(a, b)_ℚ`. For every element `x`, with conjugate `x*`
(the signs of `i`, `j`, `k` flipped): `x + x* = 2x₀` (the reduced trace),
`x x* = x₀² - a x₁² - b x₂² + ab x₃²` (the reduced norm), `x` is a root of
`t² - trd(x) t + nrd(x)`, the norm multiplies, `nrd(xy) = nrd(x) nrd(y)`, and every commutator
`xy - yx` has reduced trace 0, so no two elements satisfy `xy - yx = 1`. -/
theorem reduced_trace_and_norm_of_quaternion_algebra (a b : ℚ) (x y : ℍ[ℚ,a,b]) :
    x + star x = ((2 * x.re : ℚ) : ℍ[ℚ,a,b]) ∧
    x * star x = ((nrd x : ℚ) : ℍ[ℚ,a,b]) ∧
    x ^ 2 - ((2 * x.re : ℚ) : ℍ[ℚ,a,b]) * x + ((nrd x : ℚ) : ℍ[ℚ,a,b]) = 0 ∧
    nrd (x * y) = nrd x * nrd y ∧
    2 * (x * y - y * x).re = 0 ∧ x * y - y * x ≠ 1 := by
  have hre : (x * y - y * x).re = 0 := by
    simp; ring
  have htr : x + star x = ((2 * x.re : ℚ) : ℍ[ℚ,a,b]) := by
    apply QuaternionAlgebra.ext
    · rw [QuaternionAlgebra.re_coe]; simp; ring
    · rw [QuaternionAlgebra.imI_coe]; simp
    · rw [QuaternionAlgebra.imJ_coe]; simp
    · rw [QuaternionAlgebra.imK_coe]; simp
  refine ⟨htr, nrd_mul_star x, ?_, nrd_mul x y, by rw [hre]; ring, ?_⟩
  · rw [← htr, add_mul, nrd_star_mul, sq]
    abel
  · intro h
    have := congrArg QuaternionAlgebra.re h
    rw [hre] at this
    simp at this

/-- The norm form decides division. Over a field `F`, the quaternion algebra `(a, b)_F` is a
division algebra (every nonzero element has an inverse) exactly when its norm form
`x₀² - a x₁² - b x₂² + ab x₃²` has no zero except `x₀ = x₁ = x₂ = x₃ = 0`. -/
theorem division_iff_norm_form_anisotropic {F : Type*} [Field F] (a b : F) :
    (∀ x : ℍ[F,a,b], x ≠ 0 → IsUnit x) ↔
      ∀ x₀ x₁ x₂ x₃ : F, x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 = 0 →
        x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0 := by
  constructor
  · intro H x₀ x₁ x₂ x₃ h
    by_contra hne
    set x : ℍ[F,a,b] := ⟨x₀, x₁, x₂, x₃⟩
    have hx : x ≠ 0 := by
      intro h0
      apply hne
      refine ⟨?_, ?_, ?_, ?_⟩
      · exact congrArg QuaternionAlgebra.re h0
      · exact congrArg QuaternionAlgebra.imI h0
      · exact congrArg QuaternionAlgebra.imJ h0
      · exact congrArg QuaternionAlgebra.imK h0
    have hn : nrd x = 0 := h
    obtain ⟨u, hu⟩ := H x hx
    have h1 : x * star x = 0 := by rw [nrd_mul_star, hn, QuaternionAlgebra.coe_zero]
    have h2 : star x = 0 := by
      rw [← hu] at h1
      have := congrArg (fun z => (↑u⁻¹ : ℍ[F,a,b]) * z) h1
      simp [← mul_assoc] at this
    exact hx (star_eq_zero.mp h2)
  · intro H x hx
    apply isUnit_of_nrd_ne_zero
    intro hn
    apply hx
    obtain ⟨h0, h1, h2, h3⟩ := H x.re x.imI x.imJ x.imK hn
    ext <;> simp [h0, h1, h2, h3]

/-- Definite algebras. When `a` and `b` are both negative, the reduced norm of `(a, b)_ℚ` is
positive on every nonzero element, so every nonzero element is invertible. -/
theorem definite_norm_pos {a b : ℚ} (ha : a < 0) (hb : b < 0) (x : ℍ[ℚ,a,b]) (hx : x ≠ 0) :
    0 < nrd x ∧ IsUnit x := by
  have hpos : 0 < nrd x := by
    have e : nrd x = x.re ^ 2 + (-a) * x.imI ^ 2 + (-b) * x.imJ ^ 2 + (a * b) * x.imK ^ 2 := by
      unfold nrd; ring
    have hab : 0 < a * b := mul_pos_of_neg_of_neg ha hb
    have h0 := sq_nonneg x.re
    have h1 := sq_nonneg x.imI
    have h2 := sq_nonneg x.imJ
    have h3 := sq_nonneg x.imK
    rw [e]
    by_contra hle
    push Not at hle
    have t0 : x.re ^ 2 = 0 := by nlinarith
    have t1 : (-a) * x.imI ^ 2 = 0 := by nlinarith
    have t2 : (-b) * x.imJ ^ 2 = 0 := by nlinarith
    have t3 : (a * b) * x.imK ^ 2 = 0 := by nlinarith
    apply hx
    ext
    · simpa using t0
    · simpa [ha.ne] using t1
    · simpa [hb.ne] using t2
    · simpa [ha.ne, hb.ne] using t3
  exact ⟨hpos, isUnit_of_nrd_ne_zero x hpos.ne'⟩

-- x = 1 + 2i + 3j + 4k: x x* = 30 in (-1, -1) and 80 in (-1, -3); reduced trace 2 in both.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) * star ⟨1, 2, 3, 4⟩ = 30 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-3]) * star ⟨1, 2, 3, 4⟩ = 80 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) + star ⟨1, 2, 3, 4⟩ = 2 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]

-- In (-1, -1): x^2 - 2x + 30 = 0, and for y = 2 - i + j, nrd(y) = 6, nrd(xy) = 180 = 30 * 6,
-- xy ≠ yx, while xy - yx has real part 0.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) ^ 2 - 2 * ⟨1, 2, 3, 4⟩ + 30 = 0 := by
  ext <;> norm_num [sq, QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
example : nrd (⟨2, -1, 1, 0⟩ : ℍ[ℚ,-1,-1]) = 6 ∧
    nrd ((⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) * ⟨2, -1, 1, 0⟩) = 180 := by
  constructor <;> norm_num [nrd]
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) * ⟨2, -1, 1, 0⟩ ≠ ⟨2, -1, 1, 0⟩ * ⟨1, 2, 3, 4⟩ ∧
    ((⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) * ⟨2, -1, 1, 0⟩ - ⟨2, -1, 1, 0⟩ * ⟨1, 2, 3, 4⟩).re = 0 := by
  constructor
  · intro h
    have := congrArg QuaternionAlgebra.imI h
    norm_num at this
  · norm_num

-- (-1, -2) inside (-1, -1): (j + k)^2 = -2 and j + k anticommutes with i.
example : (⟨0, 0, 1, 1⟩ : ℍ[ℚ,-1,-1]) ^ 2 = -2 ∧
    (⟨0, 1, 0, 0⟩ : ℍ[ℚ,-1,-1]) * ⟨0, 0, 1, 1⟩ + ⟨0, 0, 1, 1⟩ * ⟨0, 1, 0, 0⟩ = 0 := by
  constructor <;> ext <;> norm_num [sq, QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]

-- (1, 3) is split: (1 + i)(1 - i) = 0, a zero divisor.
example : (⟨1, 1, 0, 0⟩ : ℍ[ℚ,1,3]) * ⟨1, -1, 0, 0⟩ = 0 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]

-- nrd(1 + i + j + k) is 4 in the definite (-1, -1) and -4 in the indefinite (-1, 3).
example : nrd (⟨1, 1, 1, 1⟩ : ℍ[ℚ,-1,-1]) = 4 ∧ nrd (⟨1, 1, 1, 1⟩ : ℍ[ℚ,-1,3]) = -4 := by
  constructor <;> norm_num [nrd]

-- (-1/3) = -1 and (-1/7) = -1: -1 is not a square mod 3 or mod 7 (ramification at 3 and 7).
example : ¬ ∃ y : ZMod 3, y ^ 2 = -1 := by
  decide
example : ¬ ∃ y : ZMod 7, y ^ 2 = -1 := by
  decide

#print axioms nrd_mul_star
#print axioms nrd_star_mul
#print axioms nrd_mul
#print axioms isUnit_of_nrd_ne_zero
#print axioms reduced_trace_and_norm_of_quaternion_algebra
#print axioms division_iff_norm_form_anisotropic
#print axioms definite_norm_pos
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'nrd_mul_star' depends on axioms: [propext]
'nrd_star_mul' depends on axioms: [propext]
'nrd_mul' depends on axioms: [propext, Quot.sound]
'isUnit_of_nrd_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'reduced_trace_and_norm_of_quaternion_algebra' depends on axioms: [propext, Classical.choice, Quot.sound]
'division_iff_norm_form_anisotropic' depends on axioms: [propext, Classical.choice, Quot.sound]
'definite_norm_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: where does $`(-1, -7)`$ ramify? Add `(-1, -7)` to the list on the line under `Hilbert symbols`, or read the `try` block of the output. Answer: $`\{7, \infty\}`$, discriminant 7, since 7 is 3 mod 4 and $`-1`$ is not a square mod 7.
> - Guess first: is $`(2, 5)`$ definite? Run it. Answer: no; the set is $`\{2, 5\}`$ and the discriminant is 10.
> - Guess first: is $`(-3, -3)`$ a new algebra? Run it. Answer: no; its set is $`\{3, \infty\}`$, the same as $`(-1, -3)`$, so the two are isomorphic.
> - Guess first: can a norm be negative? Compute $`\mathrm{nrd}(1 + i + j + k)`$ in $`(-1, -1)`$ and in $`(-1, 3)`$. Answer: 4 and $`-4`$; only the indefinite algebra allows a negative norm.

---

## The usual mistake

> [!warning]
> **Reading the ramified places off the primes in a and b.** The presentation hides the answer. $`(-2, -5)`$ has 2 and 5 in its coefficients but ramifies at 5 and $`\infty`$ only: discriminant 5, not 10. $`(-1, -1)`$ has no prime in its coefficients at all, yet ramifies at 2. Compute one Hilbert symbol per candidate place.
>
> Smaller traps:
> - **Forgetting the real place.** Without it, $`(-1, -3)`$ seems to ramify at 3 alone, an odd set that cannot occur.
> - **Using the odd-prime rule at 2.** For $`(-1, -1)`$ it gives the odd set $`\{\infty\}`$.
> - **Judging by the presentation.** $`(-1, -2)`$ and $`(-1, -1)`$ look different but are the same algebra, as are $`(-3, -3)`$ and $`(-1, -3)`$.
> - **Using the full 4 by 4 trace and determinant.** For $`x = 1 + 2i + 3j + 4k`$ in $`(-1, -1)`$ they are 4 and 900; the reduced ones are 2 and 30.

---

## Where you meet it in real life

- **Expander networks.** Lubotzky, Phillips and Sarnak built Ramanujan graphs, networks that are sparse yet very well connected, from integer quaternions of norm $`p`$ in $`(-1, -1)_{\mathbb{Q}}`$, the algebra with discriminant 2.
- **Supersingular elliptic curves.** For each prime $`p`$, the endomorphisms of a supersingular elliptic curve form a maximal order (a largest whole-number lattice closed under multiplication) in the algebra ramified exactly at $`\{p, \infty\}`$. The classification says that algebra exists and is unique. Isogeny-based cryptography computes inside it.
- **Hyperbolic surfaces.** An indefinite algebra embeds in $`M_2(\mathbb{R})`$. The units of norm 1 in an order of the discriminant-6 algebra, $`(-1, 3)`$, act on the hyperbolic plane with a compact quotient, a Shimura curve (Maclachlan and Reid).
- **Sums of four squares.** The norm form of $`(-1, -1)`$ is $`x_0^2 + x_1^2 + x_2^2 + x_3^2`$. Multiplicativity of the norm is Euler's four-square identity, the first step to Lagrange's theorem that every whole number is a sum of four squares.

> **Say it back**
> A quaternion algebra over Q has basis 1, i, j, k with i² = a, j² = b and ij = −ji. Conjugation flips the signs of i, j and k, and gives each element a reduced trace x + x* and a reduced norm x x*, the 2 by 2 trace and determinant. At each place the algebra is either the 2 by 2 matrices or a division algebra, and the Hilbert symbol (a, b)_v decides which. Hilbert reciprocity makes the number of ramified places even. The ramified set, or equally the discriminant, fixes the algebra, and every finite even set occurs.

---

## What this builds on

- [Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md): the quaternion algebra as a central simple algebra, the splitting test by $`z^2 = au^2 + bw^2`$, $`\mathrm{Br}(\mathbb{Q}_p) = \mathbb{Q}/\mathbb{Z}`$ and the Brauer-Hasse-Noether theorem.
- [Rings with involution](05-rings-with-involution.md): conjugation as an order-reversing involution, the source of the reduced trace and norm.
- [Division rings](../12-Noncommutative%20Rings/04-division-rings-wedderburn-and-frobenius.md): Frobenius's theorem, which makes $`\mathbb{H}`$ the only real quaternion division algebra.
- [Hasse-Minkowski](../../21-Algebraic%20and%20analytic%20number%20theory/09-Local%20Fields%20and%20Class%20Field%20Theory/01-hasse-minkowski-and-the-hilbert-symbol.md): the Hilbert symbol, its formulas and the product formula used in Steps 4 and 5.
- [The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md): the completions $`\mathbb{Q}_p`$ and Hensel's lemma, which makes the unit case split.
- [Quadratic residues](../../21-Algebraic%20and%20analytic%20number%20theory/03-Characters%20and%20L-functions/02-quadratic-residues-and-the-legendre-symbol.md): the Legendre symbol and Euler's criterion, computed for every odd prime.
- [Local fields](../../21-Algebraic%20and%20analytic%20number%20theory/09-Local%20Fields%20and%20Class%20Field%20Theory/03-local-fields-and-the-different.md): completions as fields in their own right, where the one local quaternion division algebra lives.

## Where this goes next

- [Orders in quaternion algebras](11-quaternion-orders-and-the-hurwitz-integers.md): the next card; whole-number lattices inside $`(a, b)_{\mathbb{Q}}`$, such as the Hurwitz integers in $`(-1, -1)_{\mathbb{Q}}`$, and how the discriminant reappears there.
- [Rotation group](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/04-rotations-so3-and-quaternions.md): the real quaternions of norm 1 as the double cover of rotations in space.
- [Arithmetic groups](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/15-arithmetic-groups-and-congruence-subgroups.md): unit groups of orders in indefinite quaternion algebras are arithmetic groups like $`\mathrm{SL}(2, \mathbb{Z})`$, with a compact quotient whenever the algebra is not $`M_2(\mathbb{Q})`$.

The question this card leaves open: the algebra is fixed by its discriminant, but how many essentially different whole-number structures does each algebra contain?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Voight, John. *Quaternion Algebras*. Graduate Texts in Mathematics 288, Springer, 2021. [doi:10.1007/978-3-030-56694-4](https://doi.org/10.1007/978-3-030-56694-4). Reduced trace and norm, ramification by Hilbert symbols, Hilbert reciprocity and the classification over number fields (chapters 2 to 5, 12 and 14).
- Vignéras, Marie-France. *Arithmétique des algèbres de quaternions*. Lecture Notes in Mathematics 800, Springer, 1980. [doi:10.1007/BFb0091027](https://doi.org/10.1007/BFb0091027). The local and global classification of quaternion algebras (chapters I to III).
- Maclachlan, Colin, and Alan W. Reid. *The Arithmetic of Hyperbolic 3-Manifolds*. Graduate Texts in Mathematics 219, Springer, 2003. [doi:10.1007/978-1-4757-6720-9](https://doi.org/10.1007/978-1-4757-6720-9). Chapter 2: quaternion algebras and their ramification; chapter 8: arithmetic Fuchsian and Kleinian groups built from orders.
- Serre, Jean-Pierre. *A Course in Arithmetic*. Graduate Texts in Mathematics 7, Springer, 1973. [doi:10.1007/978-1-4684-9884-4](https://doi.org/10.1007/978-1-4684-9884-4). The Hilbert symbol, the product formula and the local-global classification of quadratic forms.
- Lubotzky, Alexander, Ralph Phillips, and Peter Sarnak. "Ramanujan graphs." *Combinatorica* 8 (1988): 261–277. [doi:10.1007/BF02126799](https://doi.org/10.1007/BF02126799). Expander graphs built from integer quaternions in $`(-1, -1)_{\mathbb{Q}}`$.
