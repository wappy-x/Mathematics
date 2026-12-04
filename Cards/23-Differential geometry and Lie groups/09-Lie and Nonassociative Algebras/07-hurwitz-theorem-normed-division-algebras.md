# Hurwitz's theorem: a real algebra with a unit and a positive-definite norm satisfying |xy| = |x| |y| has dimension 1, 2, 4 or 8

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Hurwitz's theorem

---

## General Overview

Take two sums of four squares: 1 + 1 + 1 + 1 = 4, and 1 + 4 + 9 + 16 = 30. Their product, 120, is again a sum of four squares: 64 + 16 + 4 + 36. The four new numbers, −8, 4, 2 and 6, are not found by search. A fixed recipe of products of the inputs gives them, for any inputs at all. This recipe is Euler's four-square identity (1748).

The recipe is the product of two quaternions (numbers $`a + bi + cj + dk`$ with $`i^2 = j^2 = k^2 = -1`$ and $`ij = k`$, met in [Rotation group](../06-Lie%20Groups/04-rotations-so3-and-quaternions.md)). Multiply $`1 + i + j + k`$ by $`1 + 2i + 3j + 4k`$ and the answer is $`-8 + 4i + 2j + 6k`$. The sum of squares of a quaternion is its length squared, and lengths multiply. That is the whole identity.

So the question becomes: in which dimensions can a product of vectors multiply lengths? Hurwitz answered it in 1898. Only in dimensions 1, 2, 4 and 8: the real numbers, the complex numbers, the quaternions and the octonions. Three squares fail already. 3 = 1 + 1 + 1 and 5 = 4 + 1 + 0 are sums of three squares, but 15 = 3 × 5 is not, so no three-square recipe with whole-number coefficients exists.

**A real algebra with a unit and a positive-definite norm that multiplies, N(xy) = N(x) N(y), has dimension 1, 2, 4 or 8, because every such algebra is built from the real numbers by doubling, and a doubled algebra keeps the norm only when the half it came from was associative.**

**What kind of fact this is:** a theorem, proved on this card in Why it works; the code checks every step it can on whole numbers.

This is a different result from the [Hurwitz's theorem](../../02-Number%20theory/08-Quadratic%20Forms%20and%20Approximation/05-hurwitz-approximation-theorem.md) on approximating irrationals by fractions: same mathematician, different subject.

### The picture: the doubling ladder

```mermaid
flowchart LR
    R["ℝ, dimension 1<br/>real numbers"] -->|"double"| C["ℂ, dimension 2<br/>loses: x̄ = x"]
    C -->|"double"| H["ℍ, dimension 4<br/>loses: xy = yx"]
    H -->|"double"| O["𝕆, dimension 8<br/>loses: (xy)z = x(yz)"]
    O -->|"double"| S["𝕊, dimension 16<br/>loses: N(xy) = N(x)N(y)"]
```

Each step pairs up two copies of the step before. Each step gives up one property. The first four rungs keep the norm rule. The fifth, the sedenions, loses it: the code finds two nonzero sedenions whose product is 0.

---

## The formula

Notation first, in words. An **algebra** $`A`$ here is a real vector space with a product that is bilinear (linear in each input when the other is held fixed). A **unit** $`1`$ is an element with $`1x = x1 = x`$. A **norm** $`N(x)`$ is a quadratic form (a degree-2 polynomial in the coordinates, see [Bilinear forms](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/12-bilinear-forms-and-sylvesters-law.md)) that is **positive-definite**: $`N(x) > 0`$ whenever $`x \ne 0`$. Its length is $`|x| = \sqrt{N(x)}`$.

An algebra with all three, where the norm multiplies, is a **composition algebra**:

```math
N(xy) = N(x)\, N(y) \quad \text{for all } x, y \text{ in } A
```

**Read it aloud:** the norm of a product is the product of the norms; equivalently, lengths multiply.

Hurwitz's theorem:

```math
A \text{ is a composition algebra} \;\Longrightarrow\; A \cong \mathbb{R}, \ \mathbb{C}, \ \mathbb{H} \text{ or } \mathbb{O}, \text{ so } n = \dim A \in \{1, 2, 4, 8\}
```

**Read it aloud:** a composition algebra is, after a change of basis, the reals, the complex numbers, the quaternions or the octonions, so its dimension is 1, 2, 4 or 8.

In coordinates, the norm rule is a sums-of-squares identity. Pick a basis in which $`N`$ is the sum of squares. Then

```math
(x_1^2 + \cdots + x_n^2)(y_1^2 + \cdots + y_n^2) = z_1^2 + \cdots + z_n^2
```

where each $`z_k`$ is a bilinear expression in the $`x`$s and $`y`$s. For $`n = 4`$ this is Euler's identity; for $`n = 8`$ it is Degen's (1818). Hurwitz's theorem says no such identity exists for any other $`n`$.

The engine of the proof is **Cayley-Dickson doubling**. Write a new element as a pair $`(a, b)`$ of old ones, meaning $`a + b\ell`$ for a new unit $`\ell`$, and multiply by

```math
(a, b)(c, d) = (ac - \bar{d} b, \; da + b \bar{c})
```

**Read it aloud:** the first part is a times c, minus d-bar times b; the second is d times a plus b times c-bar.

Here $`\bar{x}`$ is the **conjugate**: keep the real part, flip the sign of the rest. For a quaternion, $`\overline{1 + i + j + k} = 1 - i - j - k`$. The conjugate of a pair is $`(\bar{a}, -b)`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A`$ | the algebra: vectors with a product | the quaternions $`\mathbb{H}`$ | bigger than 8 dimensions: no norm rule |
| $`x, y, z, w`$, $`x', y'`$, $`s, t`$ | elements of $`A`$; $`s, t`$ are the unit-length pair of Step 1 | $`1 + i + j + k`$, $`1 + 2i + 3j + 4k`$ | — |
| $`xy`$ | their product | $`-8 + 4i + 2j + 6k`$ | — |
| $`N(x)`$ | the norm: sum of squares of the coordinates | 4 and 30; the product's is 120 | scales the product's norm by the same factor |
| $`\lvert x\rvert`$ | length, $`\sqrt{N(x)}`$ | 2 for $`1 + i + j + k`$ | — |
| $`\langle x, y\rangle`$ | inner product: $`(N(x + y) - N(x) - N(y))/2`$ | $`\langle 1 + i + j + k, 1 + 2i + 3j + 4k\rangle = 10`$ | — |
| $`1`$; $`\bar{x}`$ | the unit; conjugate: $`2\langle x, 1\rangle 1 - x`$ | the real number 1; $`1 - i - j - k`$ | — |
| $`n`$ | dimension of $`A`$ | 4 | past 8, impossible |
| $`x_1, \ldots, x_n`$; $`y_k`$; $`z_k`$ | coordinates of $`x`$, $`y`$ and $`xy`$ in a basis where $`N`$ is the sum of squares | $`(1, 1, 1, 1)`$, $`(1, 2, 3, 4)`$, $`(-8, 4, 2, 6)`$ | — |
| $`B`$, $`\ell`$ | a smaller algebra inside $`A`$, and a unit-length element perpendicular to it | $`\mathbb{C}`$ inside $`\mathbb{H}`$, with $`\ell = j`$ | — |
| $`a, b, c, d`$ | elements of $`B`$: halves of the pairs $`(a, b)`$, $`(c, d)`$ | $`1 + i`$ and $`1 + i`$ for $`1 + i + j + k`$ | — |
| $`\mathbb{R}, \mathbb{C}, \mathbb{H}, \mathbb{O}, \mathbb{S}`$; $`i, j, k, u_m`$ | the doubling ladder; basis units, with $`u_m`$ the sedenion unit in position $`m`$ of the doubling, as on [Octonions](06-octonions-and-alternative-algebras.md) | $`\mathbb{H}`$; $`i, j, k`$ | — |

The inner product value 10 is $`1 + 2 + 3 + 4`$. From the norms: the sum $`2 + 3i + 4j + 5k`$ has $`N = 54`$, and (54 − 4 − 30) / 2 = 10.

### When it holds

- **A unit.** Without one, the conjugate has nothing to be built from. The product can be repaired (Step 1 below shows how) as long as some nonzero element exists: the dimension list is the same.
- **A positive-definite norm.** Allow $`N`$ to be negative somewhere and split versions appear, such as the split-complex numbers with $`\ell^2 = +1`$. They satisfy the norm rule for their own indefinite norm, still only in dimensions 1, 2, 4, 8, but they have zero products: $`(1 + \ell)(1 - \ell) = 0`$. The positive sum of squares then fails, giving 0 instead of 2 × 2 = 4.
- **Real numbers underneath.** Over the rational numbers, or any field where 2 ≠ 0, the same doubling argument gives the same dimensions. Where 1 + 1 = 0, the inner product $`(N(x + y) - N(x) - N(y))/2`$ cannot be formed and the proof breaks.
- **Bilinear $`z`$s.** Hurwitz's list is about $`z_k`$ that are linear in each set of inputs. Allow $`z_k`$ to be fractions of polynomials and 16-square identities exist (Pfister, 1965); the 1, 2, 4, 8 limit is about bilinear ones.

---

## Why it works

### Step 0: the idea, in words

Every composition algebra contains the real numbers, as multiples of $`1`$. Inside it, take any smaller algebra $`B`$ that is closed under conjugation. If $`B`$ is not everything, pick a unit vector $`\ell`$ perpendicular to $`B`$. Then $`B + B\ell`$ is again closed under the product, has twice the dimension, and multiplies by the doubling rule.

So the algebra climbs a ladder: $`\mathbb{R}`$, then a copy of $`\mathbb{C}`$, then $`\mathbb{H}`$, then $`\mathbb{O}`$. The ladder must stop at $`\mathbb{O}`$. A doubled algebra keeps the norm rule only if the half was associative, and the octonions are not.

### Step 1: identities and algebras are the same question

An $`n`$-square identity with bilinear $`z_k`$ defines a product on $`\mathbb{R}^n`$: let $`xy`$ be the vector $`(z_1, \ldots, z_n)`$. The identity says $`N(xy) = N(x) N(y)`$. Conversely, an orthonormal basis of a composition algebra turns its norm rule into an identity. Euler's is the quaternion product written out.

The product need not have a unit. Repair it: pick unit-length $`s`$ and $`t`$. Left multiplication by $`s`$ keeps lengths, so it can be undone, and so can right multiplication by $`t`$. Define a new product $`x \circ y = x' y'`$, where $`x'`$ is the element with $`x' t = x`$ and $`y'`$ the element with $`s y' = y`$.

The new product still multiplies lengths, since $`\lvert x'\rvert = \lvert x\rvert`$ and $`\lvert y'\rvert = \lvert y\rvert`$. Its unit is $`st`$: for $`(st) \circ y`$ the first factor is $`s`$, and $`s y' = y`$. So a unit costs nothing, and the question is only about composition algebras.

### Step 2: the norm rule forces a conjugate

Polarising (expanding $`N`$ of a sum and keeping the cross terms) turns the norm rule into rules for $`\langle x, y\rangle`$. The key ones:

- **Moving a factor across.** $`\langle xy, z\rangle = \langle y, \bar{x} z\rangle = \langle x, z \bar{y}\rangle`$: a factor moves to the other side of the inner product as its conjugate.
- **Cancelling.** $`\bar{x}(xy) = N(x)\, y`$ and $`(yx)\bar{x} = N(x)\, y`$. With $`y = 1`$: $`x \bar{x} = N(x)`$, so every nonzero $`x`$ has the inverse $`\bar{x}/N(x)`$.
- **Reversing.** $`\overline{xy} = \bar{y}\, \bar{x}`$: conjugation reverses the order of a product.

For our quaternion: $`(1 + i + j + k)(1 - i - j - k) = 4`$, its norm.

<details>
<summary>Detailed proof: the rules for the conjugate</summary>

Write the norm rule as $`\langle xy, xy\rangle = \langle x, x\rangle \langle y, y\rangle`$. Replace $`y`$ by $`y + z`$ and keep the part linear in $`z`$:

$`\displaystyle \langle xy, xz\rangle = N(x) \langle y, z\rangle.`$

Now replace $`x`$ by $`x + w`$ and keep the part linear in $`w`$. This is the exchange rule:

$`\displaystyle \langle xy, wz\rangle + \langle wy, xz\rangle = 2\langle x, w\rangle \langle y, z\rangle.`$

Put $`w = 1`$: $`\langle xy, z\rangle + \langle y, xz\rangle = 2\langle x, 1\rangle\langle y, z\rangle`$. Move the second term right. Since $`\bar{x} = 2\langle x, 1\rangle 1 - x`$, this reads $`\langle xy, z\rangle = \langle y, \bar{x} z\rangle`$. The mirror image, with $`z = 1`$ in the exchange rule, gives $`\langle xy, z\rangle = \langle x, z\bar{y}\rangle`$.

Cancelling: for every $`z`$, $`\langle \bar{x}(xy), z\rangle = \langle xy, xz\rangle = N(x)\langle y, z\rangle`$. The inner product is positive-definite, so an element is fixed by its inner products with everything, and $`\bar{x}(xy) = N(x)\, y`$. The right-hand version is the same argument on the other side.

Replacing $`x`$ by $`x + w`$ in the cancelling rule gives its linear form:

$`\displaystyle \bar{x}(wy) + \bar{w}(xy) = 2\langle x, w\rangle\, y, \qquad (yx)\bar{w} + (yw)\bar{x} = 2\langle x, w\rangle\, y.`$

Reversing: conjugation is a reflection in the line through $`1`$, so it keeps inner products. Move factors across twice, for every $`z`$:

$`\displaystyle \langle \bar{y}\bar{x}, z\rangle = \langle \bar{x}, yz\rangle = \langle y, \bar{x}\bar{z}\rangle = \langle xy, \bar{z}\rangle = \langle \overline{xy}, z\rangle.`$

So $`\bar{y}\bar{x} = \overline{xy}`$.

</details>

### Step 3: a perpendicular unit doubles any piece

Let $`B`$ be a smaller algebra inside $`A`$, containing $`1`$ and closed under conjugation. Let $`\ell`$ have $`N(\ell) = 1`$ and be perpendicular to all of $`B`$. Four rules follow for $`a, b, c, d`$ in $`B`$:

| Rule | In words | Inside the quaternions, $`B = \mathbb{C}`$, $`\ell = j`$ |
| --- | --- | --- |
| $`\ell a = \bar{a}\,\ell`$ | passing $`\ell`$ conjugates | $`j i = -i j = -k`$ |
| $`a(d\ell) = (da)\ell`$ | a left factor slides in and swaps order | $`i(1 \cdot j) = k`$ |
| $`(b\ell)c = (b\bar{c})\ell`$ | a right factor slides in, conjugated | $`j i = (\bar{i}) j = -k`$ |
| $`(b\ell)(d\ell) = -\bar{d} b`$ | two $`\ell`$s meet: $`\ell^2 = -1`$ | $`j j = -1`$ |

Expanding $`(a + b\ell)(c + d\ell)`$ with these four rules gives exactly the doubling rule. The elements $`b\ell`$ are perpendicular to $`B`$, since $`\langle a, b\ell\rangle = \langle \bar{b} a, \ell\rangle = 0`$. So $`B + B\ell`$ has twice the dimension of $`B`$. It is closed under the product and under conjugation, and it is again a composition algebra inside $`A`$.

<details>
<summary>Detailed proof: the four rules</summary>

$`\ell`$ is perpendicular to $`1`$, so $`\bar{\ell} = -\ell`$, and cancelling gives $`\ell\ell = -\ell\bar{\ell} = -1`$.

Rule 1: the linear cancelling rule with $`y = 1`$ reads $`\bar{x} w + \bar{w} x = 2\langle x, w\rangle`$. Take $`x = a`$ and $`w = \ell`$: $`\bar{a}\ell - \ell a = 2\langle a, \ell\rangle = 0`$.

Rule 2: by Rule 1, $`d\ell = \ell\bar{d}`$. The left linear rule with $`x = \bar{a}`$, $`w = \ell`$, $`y = \bar{d}`$ gives $`a(\ell\bar{d}) + \bar{\ell}(\bar{a}\bar{d}) = 2\langle \bar{a}, \ell\rangle \bar{d} = 0`$. So $`a(d\ell) = \ell(\bar{a}\bar{d}) = \ell\,\overline{da} = (da)\ell`$, using reversing and then Rule 1.

Rule 3: the right linear rule with $`y = b`$, $`x = \ell`$, $`w = \bar{c}`$ gives $`(b\ell)c + (b\bar{c})\bar{\ell} = 2\langle \ell, \bar{c}\rangle b = 0`$. So $`(b\ell)c = (b\bar{c})\ell`$.

Rule 4: $`d\ell`$ is perpendicular to $`1`$, so its conjugate is $`-d\ell`$. The right linear rule with $`y = b`$, $`x = \ell`$, $`w = -d\ell`$ gives $`(b\ell)(d\ell) + (b(d\ell))\ell = -2\langle \ell, d\ell\rangle b = -2\langle 1, d\rangle b`$. By Rule 2 and right cancelling, $`(b(d\ell))\ell = ((db)\ell)\ell = -db`$. So $`(b\ell)(d\ell) = db - 2\langle d, 1\rangle b = -\bar{d}\, b`$.

</details>

### Step 4: the double keeps the norm only if the half is associative

Take $`x = (a, b)`$ and $`y = (c, d)`$ built over $`B`$. The norm of a pair is $`N(a) + N(b)`$, since the halves are perpendicular. Expand $`N(xy)`$ from the doubling rule. The four square terms give exactly $`N(x)N(y)`$, because $`B`$ itself has the norm rule. Two cross terms are left over, and moving factors across (Step 2) turns them into one:

```math
N(xy) - N(x)\,N(y) = 2\,\langle (da)c - d(ac),\; b\rangle
```

**Read it aloud:** the norm fails by twice the inner product of $`b`$ with the associator of $`d`$, $`a`$, $`c`$: the amount by which regrouping the product changes it.

The gap is zero for every $`b`$ exactly when $`(da)c = d(ac)`$ for all $`a, c, d`$: when $`B`$ is associative.

The check tests this identity on 200 random sedenion pairs, with $`B = \mathbb{O}`$. In the first pair the gap is 2564 and twice the inner product is 2564. All 200 agree.

<details>
<summary>Detailed proof: the norm gap</summary>

The doubling rule gives $`xy = (ac - \bar{d}b,\ da + b\bar{c})`$. Expand each norm:

$`\displaystyle N(ac - \bar{d}b) = N(a)N(c) + N(d)N(b) - 2\langle ac, \bar{d}b\rangle,`$

$`\displaystyle N(da + b\bar{c}) = N(d)N(a) + N(b)N(c) + 2\langle da, b\bar{c}\rangle.`$

The four square terms add to $`(N(a) + N(b))(N(c) + N(d)) = N(x)N(y)`$. Move the factors across: $`\langle ac, \bar{d}b\rangle = \langle d(ac), b\rangle`$ and $`\langle da, b\bar{c}\rangle = \langle (da)c, b\rangle`$. The gap is $`2\langle (da)c - d(ac), b\rangle`$.

</details>

### Step 5: climb the ladder, and stop at 8

Two short facts say what each doubling loses:

- **The double is commutative only if $`B`$ has $`\bar{a} = a`$.** In the double, $`a\ell = \ell a`$ would need $`a = \bar{a}`$ by Rule 1. Only $`\mathbb{R}`$ has that. So $`\mathbb{C}`$ is commutative but its double $`\mathbb{H}`$ is not.
- **The double is associative only if $`B`$ is commutative.** By Rule 2, $`a(c\ell) = (ca)\ell`$, while $`(ac)\ell`$ is the other grouping. Associativity would force $`ca = ac`$. The quaternions are not commutative, so the octonions are not associative.

Now climb. Let $`A`$ be any composition algebra.

1. $`A`$ contains $`\mathbb{R}`$. If $`A \ne \mathbb{R}`$, Step 3 doubles it to a copy of $`\mathbb{C}`$ inside $`A`$.
2. $`\mathbb{C}`$ is associative, so its double keeps the norm. If $`A`$ is bigger, it contains a copy of $`\mathbb{H}`$.
3. $`\mathbb{H}`$ is associative too. If $`A`$ is bigger still, it contains a copy of $`\mathbb{O}`$.
4. If $`A`$ were bigger than $`\mathbb{O}`$, Step 3 would put the double of $`\mathbb{O}`$ inside $`A`$, with the norm rule. Step 4 then makes $`\mathbb{O}`$ associative, which it is not.

So $`A`$ is $`\mathbb{R}`$, $`\mathbb{C}`$, $`\mathbb{H}`$ or $`\mathbb{O}`$, of dimension 1, 2, 4 or 8. The four algebras are unique, too: the doubling rule fixed every product.

### Step 6: the sums-of-squares identities

Read the norm rule in each algebra's basis:

| Dimension | Algebra | Identity | Our numbers |
| --- | --- | --- | --- |
| 1 | $`\mathbb{R}`$ | $`x^2 y^2 = (xy)^2`$ | — |
| 2 | $`\mathbb{C}`$ | the two-square identity | — |
| 4 | $`\mathbb{H}`$ | Euler's four-square identity | 4 × 30 = 120 |
| 8 | $`\mathbb{O}`$ | Degen's eight-square identity | 8 × 204 = 1632 |

For eight squares, multiply $`(1, 1, 1, 1, 1, 1, 1, 1)`$ by $`(1, 2, \ldots, 8)`$ in the octonions. The product is $`(-34, 4, 6, 8, -6, 8, 14, 8)`$, and its squares add to 1632 = 8 × 204.

Whole numbers show part of the reason no three-square identity exists. If one had whole-number coefficients, the product of two sums of three whole squares would again be one. But 3 × 5 = 15, and 15 mod 8 = 7, the remainder that no sum of three squares can have ([Four squares and beyond](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/03-four-squares-and-warings-problem.md)). The check confirms 15 is the smallest such product.

This rules out whole-number coefficients only. An identity with irrational coefficients would make 15 a sum of three real squares, which it is. Ruling out every real identity takes the full proof above.

---

## Worked numbers, by hand

The quaternion product $`(1 + i + j + k)(1 + 2i + 3j + 4k)`$ by Hamilton's rules, then by doubling.

| Step | Arithmetic | Value |
| --- | --- | --- |
| real part | $`1 \cdot 1 - 1 \cdot 2 - 1 \cdot 3 - 1 \cdot 4`$ | −8 |
| $`i`$ part | $`1 \cdot 2 + 1 \cdot 1 + 1 \cdot 4 - 1 \cdot 3`$ | 4 |
| $`j`$ part | $`1 \cdot 3 - 1 \cdot 4 + 1 \cdot 1 + 1 \cdot 2`$ | 2 |
| $`k`$ part | $`1 \cdot 4 + 1 \cdot 3 - 1 \cdot 2 + 1 \cdot 1`$ | 6 |
| as pairs over $`\mathbb{C}`$ | $`a = b = 1 + i`$, $`c = 1 + 2i`$, $`d = 3 + 4i`$ | — |
| first half | $`ac - \bar{d}b = (-1 + 3i) - (7 - i)`$ | $`-8 + 4i`$: real part −8, $`i`$ part 4 |
| second half | $`da + b\bar{c} = (-1 + 7i) + (3 - i)`$ | $`2 + 6i`$: $`j`$ part 2, $`k`$ part 6 |
| norms | $`N(x) N(y) = 4 \times 30`$ | 120 |
| product's norm | 64 + 16 + 4 + 36 | **120** |

The second half multiplies $`\ell = j`$, and $`(p + qi)j = pj + qk`$, so its parts are the $`j`$ and $`k`$ coefficients. Both roads give $`-8 + 4i + 2j + 6k`$, and its length squared equals the product of the lengths squared, 120.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Three squares, $`n = 3`$ | 3 × 5 = 15, which is no sum of three squares | No whole-number bilinear rule exists in dimension 3; Steps 1 to 5 rule out real ones too |
| Doubling once more, to the sedenions | $`(u_1 + u_{10})(u_4 - u_{15}) = 0`$ though both have $`N = 2`$ | The octonions are not associative, so the norm gap of Step 4 is nonzero |
| $`\ell^2 = +1`$ in the doubling | $`(1 + \ell)(1 - \ell) = 0`$: norm 0, not 2 × 2 = 4 | The sign makes the norm indefinite, the split-complex numbers |
| Conjugates dropped from the rule | $`(i + \ell)^2 = -2 + 2i\ell`$: norm 8, not 2 × 2 = 4 | The cross terms no longer cancel |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code builds every algebra by the doubling rule, on whole-number coordinates, so each norm comparison is exact. It takes five roads. Road 1 is the doubling product. Road 2 is Hamilton's written-out quaternion formula, compared with doubling on Euler's example and on 200 random pairs. Road 3 samples 200 random pairs in each dimension 1, 2, 4, 8, 16 (from a written-out SplitMix64 generator, seed 2026) and counts where the norm, associativity and commutativity fail. Road 4 tests Step 4's gap formula against the direct norm gap in the sedenions. Road 5 searches: for the smallest failing product of sums of three squares, and for sedenion zero products among pairs of basis units.

### Python

```python
# Hurwitz's theorem -- the check behind the card.  Nothing is imported.  Every
# algebra is built by Cayley-Dickson doubling from the real numbers: a pair
# (a, b) times (c, d) is (ac - conj(d) b, d a + b conj(c)).  Entries are whole
# numbers, so every norm comparison below is exact.

def conj(x):                             # (a, b) -> (conj a, -b), written flat
    return [x[0]] + [-t for t in x[1:]]

def mul(x, y, sign=-1, bar=True):        # the doubling rule, applied all the way down
    if len(x) == 1:
        return [x[0] * y[0]]
    h = len(x) // 2
    a, b, c, d = x[:h], x[h:], y[:h], y[h:]
    db, cc = (conj(d), conj(c)) if bar else (d, c)
    first = [p + sign * q for p, q in zip(mul(a, c), mul(db, b))]
    return first + [p + q for p, q in zip(mul(d, a), mul(b, cc))]

def norm(x):                             # N(x): the sum of the squares
    return sum(t * t for t in x)

def dot(x, y):                           # <x, y>: the matching inner product
    return sum(p * q for p, q in zip(x, y))

def hamilton(p, q):                      # road two: i^2 = j^2 = k^2 = -1, ij = k
    return [p[0]*q[0] - p[1]*q[1] - p[2]*q[2] - p[3]*q[3],
            p[0]*q[1] + p[1]*q[0] + p[2]*q[3] - p[3]*q[2],
            p[0]*q[2] - p[1]*q[3] + p[2]*q[0] + p[3]*q[1],
            p[0]*q[3] + p[1]*q[2] - p[2]*q[1] + p[3]*q[0]]

state = 2026                             # SplitMix64, seed 2026, written out
def rand_entry():
    global state
    state = (state + 0x9E3779B97F4A7C15) % 2**64
    z = state
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) % 2**64
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) % 2**64
    return (z ^ (z >> 31)) % 7 - 3

def rand_vec(n):
    return [rand_entry() for _ in range(n)]

x, y = [1, 1, 1, 1], [1, 2, 3, 4]
q1, q2 = mul(x, y), hamilton(x, y)
print(f"Euler: N(x) = {norm(x)}, N(y) = {norm(y)}, N(x) N(y) = {norm(x) * norm(y)}")
print(f"(1 + i + j + k)(1 + 2i + 3j + 4k) by doubling: {q1}")
print(f"the same product by Hamilton's rules:           {q2}")
print(f"squares of the product: {' + '.join(str(t * t) for t in q1)} = {norm(q1)}")
s4 = [p + q for p, q in zip(x, y)]
print(f"<x, y> = (N(x + y) - N(x) - N(y)) / 2 = ({norm(s4)} - {norm(x)} - {norm(y)}) / 2 = {dot(x, y)}")
a, b, c, d = x[:2], x[2:], y[:2], y[2:]
print(f"halves over C: ac = {mul(a, c)}, conj(d) b = {mul(conj(d), b)}, "
      f"da = {mul(d, a)}, b conj(c) = {mul(b, conj(c))}")
X, Y = [1] * 8, list(range(1, 9))
o = mul(X, Y)
print(f"Degen: N(x) = {norm(X)}, N(y) = {norm(Y)}, N(x) N(y) = {norm(X) * norm(Y)}")
print(f"octonion product of (1,...,1) and (1,...,8): {o}")
print(f"squares of the product: {' + '.join(str(t * t) for t in o)} = {norm(o)}")
three = {a*a + b*b + c*c for a in range(13) for b in range(13) for c in range(13)}
pairs = [(m * n, m, n) for m in range(1, 41) for n in range(m, 41)
         if m in three and n in three and m * n <= 150 and m * n not in three]
p3, m3, n3 = min(pairs)
print(f"three squares: smallest product of two sums of three squares that is not one: {m3} x {n3} = {p3}, "
      f"and {p3} mod 8 = {p3 % 8}")
mism = 0
rows, holds, assoc = [], {}, {}
for n in (1, 2, 4, 8, 16):
    bad_n = bad_a = bad_c = 0
    for _ in range(200):
        u, v, w = rand_vec(n), rand_vec(n), rand_vec(n)
        bad_n += norm(mul(u, v)) != norm(u) * norm(v)
        bad_a += mul(mul(u, v), w) != mul(u, mul(v, w))
        bad_c += mul(u, v) != mul(v, u)
        if n == 4:
            mism += mul(u, v) != hamilton(u, v)
    holds[n], assoc[n] = bad_n == 0, bad_a == 0
    print(f"dimension {n:2}: of 200 random pairs, norm fails {bad_n:3}, "
          f"associativity fails {bad_a:3}, commutativity fails {bad_c:3}")
print(f"doubling and Hamilton's rules disagree on {mism} of 200 quaternion pairs")
works = [n for n in holds if holds[n]]
rule = all(holds[2 * n] == assoc[n] for n in (1, 2, 4, 8))
print(f"dimensions where the norm multiplies: {works}")
print(f"the double keeps the norm exactly when the half is associative: {'yes' if rule else 'no'}")
fails, first = 0, None
for _ in range(200):
    a, b, c, d = rand_vec(8), rand_vec(8), rand_vec(8), rand_vec(8)
    gap = norm(mul(a + b, c + d)) - norm(a + b) * norm(c + d)
    ass = [p - q for p, q in zip(mul(mul(d, a), c), mul(d, mul(a, c)))]
    fails += gap != 2 * dot(ass, b)
    first = first or (gap, 2 * dot(ass, b))
print(f"sedenion norm gap N(xy) - N(x)N(y) against 2<(da)c - d(ac), b>: first pair {first[0]} and {first[1]}, "
      f"failures in 200: {fails}")
def unit(k, s=1):
    e = [0] * 16
    e[k] = s
    return e
zd = [(a, b, c, d, s) for a in range(1, 16) for b in range(a + 1, 16) for c in range(1, 16)
      for d in range(c + 1, 16) for s in (1, -1)
      if mul([p + q for p, q in zip(unit(a), unit(b))],
             [p + q for p, q in zip(unit(c), unit(d, s))]) == [0] * 16]
a, b, c, d, s = zd[0]
print(f"sedenion zero products (u_a + u_b)(u_c +- u_d) = 0: {len(zd)} found; first "
      f"(u{a} + u{b})(u{c} {'+' if s > 0 else '-'} u{d}) = 0, though each side has N = 2")
split = mul([1, 1], [1, -1], sign=1)
nobar = mul([0, 1, 1, 0], [0, 1, 1, 0], bar=False)
print(f"mistake, l^2 = +1 in the doubling: (1 + l)(1 - l) = {split}, N = {norm(split)}, not 2 x 2 = 4")
print(f"mistake, conjugates dropped: (i + l)(i + l) = {nobar}, N = {norm(nobar)}, not 2 x 2 = 4")
assert q1 == q2 == [-8, 4, 2, 6] and norm(q1) == norm(x) * norm(y) == 120   # two roads, Euler
assert norm(o) == norm(X) * norm(Y) == 1632 and mism == 0                    # Degen; table road
assert works == [1, 2, 4, 8] and rule and (p3, m3, n3) == (15, 3, 5)          # Hurwitz's list
assert fails == 0 and first[0] != 0 and len(zd) > 0                           # the proof's identity
assert norm(split) == 0 and norm(nobar) == 8
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Euler: N(x) = 4, N(y) = 30, N(x) N(y) = 120
(1 + i + j + k)(1 + 2i + 3j + 4k) by doubling: [-8, 4, 2, 6]
the same product by Hamilton's rules:           [-8, 4, 2, 6]
squares of the product: 64 + 16 + 4 + 36 = 120
<x, y> = (N(x + y) - N(x) - N(y)) / 2 = (54 - 4 - 30) / 2 = 10
halves over C: ac = [-1, 3], conj(d) b = [7, -1], da = [-1, 7], b conj(c) = [3, -1]
Degen: N(x) = 8, N(y) = 204, N(x) N(y) = 1632
octonion product of (1,...,1) and (1,...,8): [-34, 4, 6, 8, -6, 8, 14, 8]
squares of the product: 1156 + 16 + 36 + 64 + 36 + 64 + 196 + 64 = 1632
three squares: smallest product of two sums of three squares that is not one: 3 x 5 = 15, and 15 mod 8 = 7
dimension  1: of 200 random pairs, norm fails   0, associativity fails   0, commutativity fails   0
dimension  2: of 200 random pairs, norm fails   0, associativity fails   0, commutativity fails   0
dimension  4: of 200 random pairs, norm fails   0, associativity fails   0, commutativity fails 197
dimension  8: of 200 random pairs, norm fails   0, associativity fails 200, commutativity fails 200
dimension 16: of 200 random pairs, norm fails 200, associativity fails 200, commutativity fails 200
doubling and Hamilton's rules disagree on 0 of 200 quaternion pairs
dimensions where the norm multiplies: [1, 2, 4, 8]
the double keeps the norm exactly when the half is associative: yes
sedenion norm gap N(xy) - N(x)N(y) against 2<(da)c - d(ac), b>: first pair 2564 and 2564, failures in 200: 0
sedenion zero products (u_a + u_b)(u_c +- u_d) = 0: 168 found; first (u1 + u10)(u4 - u15) = 0, though each side has N = 2
mistake, l^2 = +1 in the doubling: (1 + l)(1 - l) = [0, 0], N = 0, not 2 x 2 = 4
mistake, conjugates dropped: (i + l)(i + l) = [-2, 0, 0, 2], N = 8, not 2 x 2 = 4
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Hurwitz's theorem -- the same check as the Python, in Rust.  No crates.
// Every algebra is built by Cayley-Dickson doubling from the real numbers: a
// pair (a, b) times (c, d) is (ac - conj(d) b, d a + b conj(c)).  Entries are
// whole numbers, so every norm comparison below is exact.

fn conj(x: &[i64]) -> Vec<i64> {             // (a, b) -> (conj a, -b), written flat
    let mut out = vec![x[0]];
    out.extend(x[1..].iter().map(|t| -t));
    out
}

fn mul_with(x: &[i64], y: &[i64], sign: i64, bar: bool) -> Vec<i64> { // the doubling rule
    if x.len() == 1 { return vec![x[0] * y[0]]; }
    let h = x.len() / 2;
    let (a, b, c, d) = (&x[..h], &x[h..], &y[..h], &y[h..]);
    let (db, cc) = if bar { (conj(d), conj(c)) } else { (d.to_vec(), c.to_vec()) };
    let (ac, dbb) = (mul(a, c), mul(&db, b));
    let (da, bcc) = (mul(d, a), mul(b, &cc));
    let mut out: Vec<i64> = ac.iter().zip(&dbb).map(|(p, q)| p + sign * q).collect();
    out.extend(da.iter().zip(&bcc).map(|(p, q)| p + q));
    out
}

fn mul(x: &[i64], y: &[i64]) -> Vec<i64> { mul_with(x, y, -1, true) }
fn norm(x: &[i64]) -> i64 { x.iter().map(|t| t * t).sum() }     // N(x): the sum of the squares
fn dot(x: &[i64], y: &[i64]) -> i64 { x.iter().zip(y).map(|(p, q)| p * q).sum() }

fn hamilton(p: &[i64], q: &[i64]) -> Vec<i64> { // road two: i^2 = j^2 = k^2 = -1, ij = k
    vec![p[0]*q[0] - p[1]*q[1] - p[2]*q[2] - p[3]*q[3],
         p[0]*q[1] + p[1]*q[0] + p[2]*q[3] - p[3]*q[2],
         p[0]*q[2] - p[1]*q[3] + p[2]*q[0] + p[3]*q[1],
         p[0]*q[3] + p[1]*q[2] - p[2]*q[1] + p[3]*q[0]]
}

struct Rng(u64);                                // SplitMix64, seed 2026, written out
impl Rng {
    fn entry(&mut self) -> i64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % 7) as i64 - 3
    }
    fn vec(&mut self, n: usize) -> Vec<i64> { (0..n).map(|_| self.entry()).collect() }
}

fn show(v: &[i64]) -> String {
    format!("[{}]", v.iter().map(|t| t.to_string()).collect::<Vec<_>>().join(", "))
}
fn squares(v: &[i64]) -> String { v.iter().map(|t| (t * t).to_string()).collect::<Vec<_>>().join(" + ") }
fn cat(a: &[i64], b: &[i64]) -> Vec<i64> { [a, b].concat() }
fn unit2(i: usize, j: usize, s: i64) -> Vec<i64> {
    let mut e = vec![0; 16];
    e[i] = 1;
    e[j] = s;
    e
}

fn main() {
    let (x, y) = (vec![1, 1, 1, 1], vec![1, 2, 3, 4]);
    let (q1, q2) = (mul(&x, &y), hamilton(&x, &y));
    println!("Euler: N(x) = {}, N(y) = {}, N(x) N(y) = {}", norm(&x), norm(&y), norm(&x) * norm(&y));
    println!("(1 + i + j + k)(1 + 2i + 3j + 4k) by doubling: {}", show(&q1));
    println!("the same product by Hamilton's rules:           {}", show(&q2));
    println!("squares of the product: {} = {}", squares(&q1), norm(&q1));
    let s4: Vec<i64> = x.iter().zip(&y).map(|(p, q)| p + q).collect();
    println!("<x, y> = (N(x + y) - N(x) - N(y)) / 2 = ({} - {} - {}) / 2 = {}", norm(&s4), norm(&x), norm(&y), dot(&x, &y));
    let (a, b, c, d) = (&x[..2], &x[2..], &y[..2], &y[2..]);
    println!("halves over C: ac = {}, conj(d) b = {}, da = {}, b conj(c) = {}",
             show(&mul(a, c)), show(&mul(&conj(d), b)), show(&mul(d, a)), show(&mul(b, &conj(c))));
    let (bx, by): (Vec<i64>, Vec<i64>) = (vec![1; 8], (1..9).collect());
    let o = mul(&bx, &by);
    println!("Degen: N(x) = {}, N(y) = {}, N(x) N(y) = {}", norm(&bx), norm(&by), norm(&bx) * norm(&by));
    println!("octonion product of (1,...,1) and (1,...,8): {}", show(&o));
    println!("squares of the product: {} = {}", squares(&o), norm(&o));
    let mut three = vec![false; 433];
    for a in 0..13 { for b in 0..13 { for c in 0..13 { three[a * a + b * b + c * c] = true; } } }
    let mut p3 = (i64::MAX, 0, 0);
    for m in 1..41usize { for n in m..41usize {
        if three[m] && three[n] && m * n <= 150 && !three[m * n] && ((m * n) as i64, m, n) < p3 {
            p3 = ((m * n) as i64, m, n);
        }
    } }
    println!("three squares: smallest product of two sums of three squares that is not one: {} x {} = {}, and {} mod 8 = {}",
             p3.1, p3.2, p3.0, p3.0, p3.0 % 8);
    let mut rng = Rng(2026);
    let (mut mism, mut holds, mut assoc) = (0, Vec::new(), Vec::new());
    for n in [1usize, 2, 4, 8, 16] {
        let (mut bn, mut ba, mut bc) = (0, 0, 0);
        for _ in 0..200 {
            let (u, v, w) = (rng.vec(n), rng.vec(n), rng.vec(n));
            if norm(&mul(&u, &v)) != norm(&u) * norm(&v) { bn += 1; }
            if mul(&mul(&u, &v), &w) != mul(&u, &mul(&v, &w)) { ba += 1; }
            if mul(&u, &v) != mul(&v, &u) { bc += 1; }
            if n == 4 && mul(&u, &v) != hamilton(&u, &v) { mism += 1; }
        }
        holds.push((n, bn == 0));
        assoc.push((n, ba == 0));
        println!("dimension {:2}: of 200 random pairs, norm fails {:3}, associativity fails {:3}, commutativity fails {:3}", n, bn, ba, bc);
    }
    println!("doubling and Hamilton's rules disagree on {} of 200 quaternion pairs", mism);
    let works: Vec<i64> = holds.iter().filter(|h| h.1).map(|h| h.0 as i64).collect();
    let rule = (0..4).all(|i| holds[i + 1].1 == assoc[i].1);
    println!("dimensions where the norm multiplies: {}", show(&works));
    println!("the double keeps the norm exactly when the half is associative: {}", if rule { "yes" } else { "no" });
    let (mut fails, mut first) = (0, None);
    for _ in 0..200 {
        let (a, b, c, d) = (rng.vec(8), rng.vec(8), rng.vec(8), rng.vec(8));
        let gap = norm(&mul(&cat(&a, &b), &cat(&c, &d))) - norm(&cat(&a, &b)) * norm(&cat(&c, &d));
        let (l, r) = (mul(&mul(&d, &a), &c), mul(&d, &mul(&a, &c)));
        let ass: Vec<i64> = l.iter().zip(&r).map(|(p, q)| p - q).collect();
        if gap != 2 * dot(&ass, &b) { fails += 1; }
        if first.is_none() { first = Some((gap, 2 * dot(&ass, &b))); }
    }
    let first = first.unwrap();
    println!("sedenion norm gap N(xy) - N(x)N(y) against 2<(da)c - d(ac), b>: first pair {} and {}, failures in 200: {}", first.0, first.1, fails);
    let mut zd = Vec::new();
    for a in 1..16 { for b in a + 1..16 { for c in 1..16 { for d in c + 1..16 { for s in [1, -1] {
        if mul(&unit2(a, b, 1), &unit2(c, d, s)) == vec![0; 16] { zd.push((a, b, c, d, s)); }
    } } } } }
    let (a, b, c, d, s) = zd[0];
    println!("sedenion zero products (u_a + u_b)(u_c +- u_d) = 0: {} found; first (u{} + u{})(u{} {} u{}) = 0, though each side has N = 2",
             zd.len(), a, b, c, if s > 0 { "+" } else { "-" }, d);
    let split = mul_with(&[1, 1], &[1, -1], 1, true);
    let nobar = mul_with(&[0, 1, 1, 0], &[0, 1, 1, 0], -1, false);
    println!("mistake, l^2 = +1 in the doubling: (1 + l)(1 - l) = {}, N = {}, not 2 x 2 = 4", show(&split), norm(&split));
    println!("mistake, conjugates dropped: (i + l)(i + l) = {}, N = {}, not 2 x 2 = 4", show(&nobar), norm(&nobar));
    assert!(q1 == q2 && q1 == vec![-8, 4, 2, 6] && norm(&q1) == 120 && norm(&x) * norm(&y) == 120);
    assert!(norm(&o) == 1632 && norm(&bx) * norm(&by) == 1632 && mism == 0);
    assert!(works == vec![1, 2, 4, 8] && rule && p3 == (15, 3, 5));
    assert!(fails == 0 && first.0 != 0 && !zd.is_empty());
    assert!(norm(&split) == 0 && norm(&nobar) == 8);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Euler: N(x) = 4, N(y) = 30, N(x) N(y) = 120
(1 + i + j + k)(1 + 2i + 3j + 4k) by doubling: [-8, 4, 2, 6]
the same product by Hamilton's rules:           [-8, 4, 2, 6]
squares of the product: 64 + 16 + 4 + 36 = 120
<x, y> = (N(x + y) - N(x) - N(y)) / 2 = (54 - 4 - 30) / 2 = 10
halves over C: ac = [-1, 3], conj(d) b = [7, -1], da = [-1, 7], b conj(c) = [3, -1]
Degen: N(x) = 8, N(y) = 204, N(x) N(y) = 1632
octonion product of (1,...,1) and (1,...,8): [-34, 4, 6, 8, -6, 8, 14, 8]
squares of the product: 1156 + 16 + 36 + 64 + 36 + 64 + 196 + 64 = 1632
three squares: smallest product of two sums of three squares that is not one: 3 x 5 = 15, and 15 mod 8 = 7
dimension  1: of 200 random pairs, norm fails   0, associativity fails   0, commutativity fails   0
dimension  2: of 200 random pairs, norm fails   0, associativity fails   0, commutativity fails   0
dimension  4: of 200 random pairs, norm fails   0, associativity fails   0, commutativity fails 197
dimension  8: of 200 random pairs, norm fails   0, associativity fails 200, commutativity fails 200
dimension 16: of 200 random pairs, norm fails 200, associativity fails 200, commutativity fails 200
doubling and Hamilton's rules disagree on 0 of 200 quaternion pairs
dimensions where the norm multiplies: [1, 2, 4, 8]
the double keeps the norm exactly when the half is associative: yes
sedenion norm gap N(xy) - N(x)N(y) against 2<(da)c - d(ac), b>: first pair 2564 and 2564, failures in 200: 0
sedenion zero products (u_a + u_b)(u_c +- u_d) = 0: 168 found; first (u1 + u10)(u4 - u15) = 0, though each side has N = 2
mistake, l^2 = +1 in the doubling: (1 + l)(1 - l) = [0, 0], N = 0, not 2 x 2 = 4
mistake, conjugates dropped: (i + l)(i + l) = [-2, 0, 0, 2], N = 8, not 2 x 2 = 4
ALL CHECKS PASS
```

### Lean

Lean proves Hurwitz's dimension count for every composition algebra, then Euler's and Degen's identities and the card's worked numbers.

- Take a composition algebra; its product need not be associative or commutative. Then its dimension is finite, and it is 1, 2, 4 or 8.
- Take any numbers $`x_1, \ldots, x_4`$ and $`y_1, \ldots, y_4`$. Then Euler's four-square identity holds, with the coordinates of the quaternion product.
- Take any numbers $`x_1, \ldots, x_8`$ and $`y_1, \ldots, y_8`$. Then Degen's eight-square identity holds, with the coordinates of the octonion product.
- Take $`1 + i + j + k`$ and $`1 + 2i + 3j + 4k`$. Then their product is $`-8 + 4i + 2j + 6k`$, with norms 4, 30 and 120.
- By doubling over $`\mathbb{C}`$, the two halves of that product are $`-8 + 4i`$ and $`2 + 6i`$. The inner product $`\langle x, y\rangle`$ is 10.
- Take $`(1, \ldots, 1)`$ and $`(1, \ldots, 8)`$ in Degen's identity. Then the coordinates are $`(-34, 4, 6, 8, -6, 8, 14, 8)`$, with squares adding to 1632.
- 3 and 5 are sums of three squares, but 15 is not, and 15 mod 8 = 7.

The random-pair counts, the sedenion zero products and Step 4's norm gap are left to the Python and Rust checks.

```lean
-- Hurwitz's theorem: a real algebra with a unit and a positive-definite quadratic norm that multiplies, N(xy) = N(x) N(y), is finite-dimensional of dimension 1, 2, 4 or 8, and the quaternion and octonion products give Euler's four-square and Degen's eight-square identities.
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Algebra.Ring.Identities
import Mathlib.Algebra.Quaternion
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.NormNum
import Mathlib

open Quaternion

section Hurwitz

open QuadraticMap

set_option linter.unusedSectionVars false


variable {A : Type*} [NonAssocRing A] [Module ℝ A] [IsScalarTower ℝ A A] [SMulCommClass ℝ A A]

/-- The trace `t(x) = polar N x 1` (twice the real part). -/
noncomputable def hzTr (N : QuadraticForm ℝ A) (x : A) : ℝ := polar N x 1

/-- The conjugate `x̄ = t(x) 1 - x`. -/
noncomputable def hzConj (N : QuadraticForm ℝ A) (x : A) : A := hzTr N x • (1 : A) - x

theorem hz_N_one [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) : N 1 = 1 := by
  have h := hmul 1 1
  rw [one_mul] at h
  have hp := hpos 1 one_ne_zero
  exact mul_left_cancel₀ hp.ne' (by rw [mul_one]; exact h.symm)

theorem hz_polar_one_one [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) : polar N 1 1 = 2 := by
  rw [polar_self, hz_N_one N hpos hmul]
  norm_num

theorem hz_N_add (N : QuadraticForm ℝ A) (x y : A) : N (x + y) = N x + N y + polar N x y := by
  simp only [polar]; ring

theorem hz_lin1 (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y z : A) :
    polar N (x * y) (x * z) = N x * polar N y z := by
  simp only [polar]; rw [← mul_add, hmul, hmul, hmul]; ring

theorem hz_lin1r (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y) (x w y : A) :
    polar N (x * y) (w * y) = polar N x w * N y := by
  simp only [polar]; rw [← add_mul, hmul, hmul, hmul]; ring

theorem hz_exch (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y)
    (x w y z : A) :
    polar N (x * y) (w * z) + polar N (w * y) (x * z) = polar N x w * polar N y z := by
  have h := hz_lin1 N hmul (x + w) y z
  have h1 := hz_lin1 N hmul x y z
  have h2 := hz_lin1 N hmul w y z
  simp only [add_mul, polar_add_left, polar_add_right, hz_N_add] at h
  linear_combination h - h1 - h2

theorem hz_L1 (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y z : A) :
    polar N (x * y) z = polar N y (hzConj N x * z) := by
  have h := hz_exch N hmul x 1 y z
  simp only [one_mul] at h
  simp only [hzConj, hzTr, sub_mul, smul_mul_assoc, one_mul, polar_sub_right, polar_smul_right,
    smul_eq_mul]
  linear_combination h

theorem hz_L1r (N : QuadraticForm ℝ A) (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y z : A) :
    polar N (x * y) z = polar N x (z * hzConj N y) := by
  have h := hz_exch N hmul x z y 1
  simp only [mul_one] at h
  simp only [hzConj, hzTr, mul_sub, mul_smul_comm, mul_one, polar_sub_right, polar_smul_right,
    smul_eq_mul]
  linear_combination h + polar_comm N x (z * y)

theorem hz_nondeg (N : QuadraticForm ℝ A) (hpos : N.PosDef) {u v : A}
    (h : ∀ z, polar N u z = polar N v z) : u = v := by
  by_contra hne
  have hp := hpos (u - v) (sub_ne_zero.mpr hne)
  have e : polar N (u - v) (u - v) = 0 := by rw [polar_sub_left, h, sub_self]
  rw [polar_self] at e
  norm_num at e
  linarith

theorem hz_tr_conj [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x : A) : hzTr N (hzConj N x) = hzTr N x := by
  simp only [hzConj, hzTr, polar_sub_left, polar_smul_left, smul_eq_mul,
    hz_polar_one_one N hpos hmul]
  ring

theorem hz_conj_conj [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x : A) : hzConj N (hzConj N x) = x := by
  rw [hzConj, hz_tr_conj N hpos hmul, hzConj, sub_sub_cancel]

theorem hz_L2 [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y : A) :
    hzConj N x * (x * y) = N x • y := by
  apply hz_nondeg N hpos
  intro z
  rw [hz_L1 N hmul, hz_conj_conj N hpos hmul, hz_lin1 N hmul, polar_smul_left, smul_eq_mul]

theorem hz_L2r [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y : A) :
    (y * x) * hzConj N x = N x • y := by
  apply hz_nondeg N hpos
  intro z
  rw [hz_L1r N hmul, hz_conj_conj N hpos hmul, hz_lin1r N hmul, polar_smul_left, smul_eq_mul,
    mul_comm]

theorem hz_conj_add (N : QuadraticForm ℝ A) (x y : A) :
    hzConj N (x + y) = hzConj N x + hzConj N y := by
  simp only [hzConj, hzTr, polar_add_left, add_smul]; abel

theorem hz_linL [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (p q r : A) :
    hzConj N p * (q * r) + hzConj N q * (p * r) = polar N p q • r := by
  have h := hz_L2 N hpos hmul (p + q) r
  simp only [hz_conj_add, add_mul, mul_add, hz_N_add, add_smul, hz_L2 N hpos hmul] at h
  linear_combination (norm := module) h

theorem hz_linR [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (p q r : A) :
    (r * p) * hzConj N q + (r * q) * hzConj N p = polar N p q • r := by
  have h := hz_L2r N hpos hmul (p + q) r
  simp only [hz_conj_add, add_mul, mul_add, hz_N_add, add_smul, hz_L2r N hpos hmul] at h
  linear_combination (norm := module) h

theorem hz_conj_mul [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (x y : A) :
    hzConj N (x * y) = hzConj N y * hzConj N x := by
  have h8 := hz_linL N hpos hmul y x 1
  simp only [mul_one] at h8
  have ht : hzTr N (x * y) = hzTr N y * hzTr N x - polar N x y := by
    simp only [hzTr]
    rw [hz_L1r N hmul, one_mul, hzConj, hzTr, polar_sub_right, polar_smul_right, smul_eq_mul]
  rw [hzConj, ht]
  simp only [hzConj, sub_mul, smul_mul_assoc, one_mul, mul_sub, mul_smul_comm, mul_one] at h8 ⊢
  linear_combination (norm := module) h8 - (polar_comm N x y) • (1 : A)

theorem hz_conj_mem (N : QuadraticForm ℝ A) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {x : A}
    (hx : x ∈ D) : hzConj N x ∈ D :=
  D.sub_mem (D.smul_mem _ h1) hx

theorem hz_conj_orth (N : QuadraticForm ℝ A) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) : hzConj N a = -a := by
  rw [hzConj, hzTr, polar_comm, ha 1 h1, zero_smul, zero_sub]

theorem hz_cancel_right [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) {a p q : A} (ha0 : a ≠ 0) (h : p * a = q * a) :
    p = q := by
  have e1 := hz_L2r N hpos hmul a p
  have e2 := hz_L2r N hpos hmul a q
  rw [h, e2] at e1
  exact smul_right_injective A (hpos a ha0).ne' e1.symm

theorem hz_cancel_left [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) {a p q : A} (ha0 : a ≠ 0) (h : a * p = a * q) :
    p = q := by
  have e1 := hz_L2 N hpos hmul a p
  have e2 := hz_L2 N hpos hmul a q
  rw [h, e2] at e1
  exact smul_right_injective A (hpos a ha0).ne' e1.symm

theorem hz_ra_y [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {y : A} (hy : y ∈ D) (r : A) :
    (r * a) * y = (r * hzConj N y) * a := by
  have h := hz_linR N hpos hmul a (hzConj N y) r
  rw [hz_conj_conj N hpos hmul, hz_conj_orth N D h1 ha, polar_comm,
    ha _ (hz_conj_mem N D h1 hy), zero_smul, mul_neg, ← sub_eq_add_neg, sub_eq_zero] at h
  exact h

theorem hz_a_y [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {y : A} (hy : y ∈ D) :
    a * y = hzConj N y * a := by
  have h := hz_ra_y N hpos hmul D h1 ha hy 1
  simpa only [one_mul] using h

theorem hz_q_ar [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {q : A} (hq : q ∈ D) (r : A) :
    hzConj N q * (a * r) = a * (q * r) := by
  have h := hz_linL N hpos hmul a q r
  rw [hz_conj_orth N D h1 ha, polar_comm, ha _ hq, zero_smul, neg_mul, neg_add_eq_sub,
    sub_eq_zero] at h
  exact h

theorem hz_x_ya [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D)
    (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {x y : A} (hx : x ∈ D) (hy : y ∈ D) :
    x * (y * a) = (y * x) * a := by
  have e1 : y * a = a * hzConj N y := by
    rw [hz_a_y N hpos hmul D h1 ha (hz_conj_mem N D h1 hy), hz_conj_conj N hpos hmul]
  have e2 := hz_q_ar N hpos hmul D h1 ha (hz_conj_mem N D h1 hx) (hzConj N y)
  rw [hz_conj_conj N hpos hmul] at e2
  rw [e1, e2, ← hz_conj_mul N hpos hmul,
    hz_a_y N hpos hmul D h1 ha (hz_conj_mem N D h1 (hm _ hy _ hx)), hz_conj_conj N hpos hmul]

theorem hz_conj_va [Nontrivial A] (N : QuadraticForm ℝ A)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {v : A} (hv : v ∈ D) :
    hzConj N (v * a) = -(v * a) := by
  rw [hzConj, hzTr, hz_L1 N hmul, polar_comm, mul_one, ha _ (hz_conj_mem N D h1 hv), zero_smul,
    zero_sub]

theorem hz_polar_u_va (N : QuadraticForm ℝ A)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D)
    (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {u v : A} (hu : u ∈ D) (hv : v ∈ D) :
    polar N u (v * a) = 0 := by
  rw [polar_comm, hz_L1 N hmul, polar_comm, ha _ (hm _ (hz_conj_mem N D h1 hv) _ hu)]

theorem hz_assoc [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D)
    (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A} (ha0 : a ≠ 0)
    (ha : ∀ x ∈ D, polar N x a = 0) {x y z : A} (hx : x ∈ D) (hy : y ∈ D) (hz : z ∈ D) :
    (x * y) * z = x * (y * z) := by
  have key : ∀ u ∈ D, ∀ v ∈ D, ∀ w ∈ D,
      (v * hzConj N w) * hzConj N u = v * (hzConj N w * hzConj N u) := by
    intro u hu v hv w hw
    have h := hz_linL N hpos hmul u (v * a) w
    rw [hz_conj_va N hmul D h1 ha hv, hz_polar_u_va N hmul D h1 hm ha hu hv, zero_smul,
      neg_mul, add_neg_eq_zero] at h
    rw [hz_ra_y N hpos hmul D h1 ha hw v, hz_ra_y N hpos hmul D h1 ha (hm _ hu _ hw) v,
      hz_x_ya N hpos hmul D h1 hm ha (hz_conj_mem N D h1 hu) (hm _ hv _ (hz_conj_mem N D h1 hw)),
      hz_conj_mul N hpos hmul] at h
    exact hz_cancel_right N hpos hmul ha0 h
  have := key (hzConj N z) (hz_conj_mem N D h1 hz) x hx (hzConj N y) (hz_conj_mem N D h1 hy)
  simpa only [hz_conj_conj N hpos hmul] using this

theorem hz_aa_mem [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) (h1 : (1 : A) ∈ D)
    (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A}
    (ha : ∀ x ∈ D, polar N x a = 0) {y v : A} (hy : y ∈ D) (hv : v ∈ D) :
    (y * a) * (v * a) ∈ D := by
  have h := hz_linL N hpos hmul (y * a) a (hzConj N v)
  have e1 : a * hzConj N v = v * a := by
    rw [hz_a_y N hpos hmul D h1 ha (hz_conj_mem N D h1 hv), hz_conj_conj N hpos hmul]
  have e2 : (y * a) * hzConj N v = a * hzConj N (y * v) := by
    rw [hz_ra_y N hpos hmul D h1 ha (hz_conj_mem N D h1 hv), hz_conj_conj N hpos hmul,
      hz_a_y N hpos hmul D h1 ha (hz_conj_mem N D h1 (hm _ hy _ hv)), hz_conj_conj N hpos hmul]
  have e3 : a * (a * hzConj N (y * v)) = -(N a • hzConj N (y * v)) := by
    rw [← hz_L2 N hpos hmul a, hz_conj_orth N D h1 ha, neg_mul, neg_neg]
  rw [hz_conj_va N hmul D h1 ha hy, hz_conj_orth N D h1 ha, e1, e2, neg_mul, neg_mul, e3]
    at h
  have e4 : (y * a) * (v * a) =
      N a • hzConj N (y * v) - polar N (y * a) a • hzConj N v := by
    rw [← h]; abel
  rw [e4]
  exact D.sub_mem (D.smul_mem _ (hz_conj_mem N D h1 (hm _ hy _ hv)))
    (D.smul_mem _ (hz_conj_mem N D h1 hv))

theorem hz_exists_orth (N : QuadraticForm ℝ A) (hpos : N.PosDef) (D : Submodule ℝ A)
    [FiniteDimensional ℝ D] (hD : D ≠ ⊤) : ∃ a : A, a ≠ 0 ∧ ∀ x ∈ D, polar N x a = 0 := by
  obtain ⟨u, hu⟩ : ∃ u, u ∉ D := by
    by_contra h
    push Not at h
    exact hD (eq_top_iff.mpr fun x _ => h x)
  let φ : D →ₗ[ℝ] Module.Dual ℝ D := (polarBilin N).compl₁₂ D.subtype D.subtype
  have hinj : Function.Injective φ := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro w hw
    rw [LinearMap.mem_ker] at hw
    have e : polar N (w : A) w = 0 := by
      have := LinearMap.congr_fun hw w
      simpa [φ] using this
    by_contra hne
    have hw0 : (w : A) ≠ 0 := fun h => hne (Subtype.ext h)
    have hp := hpos _ hw0
    rw [polar_self] at e
    norm_num at e
    linarith
  have hsurj : Function.Surjective φ :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq).symm).mp hinj
  obtain ⟨w, hw⟩ := hsurj ((polarBilin N u).comp D.subtype)
  refine ⟨u - w, fun h => hu (by rw [sub_eq_zero] at h; rw [h]; exact w.2), fun x hx => ?_⟩
  have := LinearMap.congr_fun hw ⟨x, hx⟩
  simp only [φ, LinearMap.compl₁₂_apply, Submodule.subtype_apply, polarBilin_apply_apply,
    LinearMap.coe_comp, Function.comp_apply] at this
  rw [polar_sub_right, polar_comm N x u, polar_comm N x w, this, sub_self]

theorem hz_double [Nontrivial A] (N : QuadraticForm ℝ A) (hpos : N.PosDef)
    (hmul : ∀ x y : A, N (x * y) = N x * N y) (D : Submodule ℝ A) [FiniteDimensional ℝ D]
    (h1 : (1 : A) ∈ D) (hm : ∀ x ∈ D, ∀ y ∈ D, x * y ∈ D) {a : A} (ha0 : a ≠ 0)
    (ha : ∀ x ∈ D, polar N x a = 0) :
    ∃ D' : Submodule ℝ A, FiniteDimensional ℝ D' ∧ (1 : A) ∈ D' ∧
      (∀ x ∈ D', ∀ y ∈ D', x * y ∈ D') ∧ Module.finrank ℝ D' = 2 * Module.finrank ℝ D ∧
      D ≤ D' ∧ a ∈ D' := by
  let f : A →ₗ[ℝ] A := LinearMap.mulRight ℝ a
  have hf : Function.Injective f := fun p q h => hz_cancel_right N hpos hmul ha0 h
  let E := D.map f
  have hmem : ∀ z, z ∈ D ⊔ E ↔ ∃ x ∈ D, ∃ y ∈ D, x + y * a = z := by
    intro z
    rw [Submodule.mem_sup]
    constructor
    · rintro ⟨x, hx, e, he, rfl⟩
      obtain ⟨y, hy, rfl⟩ := (Submodule.mem_map).mp he
      exact ⟨x, hx, y, hy, rfl⟩
    · rintro ⟨x, hx, y, hy, rfl⟩
      exact ⟨x, hx, y * a, Submodule.mem_map_of_mem (f := f) hy, rfl⟩
  have hdisj : D ⊓ E = ⊥ := by
    rw [Submodule.eq_bot_iff]
    rintro z ⟨hzD, hzE⟩
    obtain ⟨y, hy, rfl⟩ := (Submodule.mem_map).mp hzE
    by_contra hne
    have hp : 0 < N (y * a) := hpos _ hne
    have e := hz_polar_u_va N hmul D h1 hm ha hzD hy
    change polar N (y * a) (y * a) = 0 at e
    rw [polar_self] at e
    norm_num at e
    linarith
  have hE : Module.finrank ℝ E = Module.finrank ℝ D :=
    (Submodule.equivMapOfInjective f hf D).finrank_eq.symm
  refine ⟨D ⊔ E, inferInstance, ?_, ?_, ?_, le_sup_left, ?_⟩
  · exact (hmem 1).mpr ⟨1, h1, 0, D.zero_mem, by simp⟩
  · intro p hp q hq
    obtain ⟨x, hx, y, hy, rfl⟩ := (hmem p).mp hp
    obtain ⟨u, hu, v, hv, rfl⟩ := (hmem q).mp hq
    refine (hmem _).mpr ⟨x * u + (y * a) * (v * a), D.add_mem (hm _ hx _ hu)
      (hz_aa_mem N hpos hmul D h1 hm ha hy hv), v * x + y * hzConj N u,
      D.add_mem (hm _ hv _ hx) (hm _ hy _ (hz_conj_mem N D h1 hu)), ?_⟩
    simp only [mul_add, add_mul]
    rw [hz_x_ya N hpos hmul D h1 hm ha hx hv, hz_ra_y N hpos hmul D h1 ha hu y]
    abel
  · have := Submodule.finrank_sup_add_finrank_inf_eq D E
    rw [hdisj, finrank_bot, add_zero, hE] at this
    rw [this]; ring
  · exact (hmem a).mpr ⟨0, D.zero_mem, 1, h1, by simp⟩

theorem hz_finish (D : Submodule ℝ A) [FiniteDimensional ℝ D] (hD : D = ⊤)
    (hk : Module.finrank ℝ D ∈ ({1, 2, 4, 8} : Set ℕ)) :
    FiniteDimensional ℝ A ∧ Module.finrank ℝ A ∈ ({1, 2, 4, 8} : Set ℕ) := by
  subst hD
  exact ⟨Module.Finite.equiv Submodule.topEquiv, by rwa [finrank_top] at hk⟩

end Hurwitz

#print axioms hz_N_one
#print axioms hz_polar_one_one
#print axioms hz_N_add
#print axioms hz_lin1
#print axioms hz_lin1r
#print axioms hz_exch
#print axioms hz_L1
#print axioms hz_L1r
#print axioms hz_nondeg
#print axioms hz_tr_conj
#print axioms hz_conj_conj
#print axioms hz_L2
#print axioms hz_L2r
#print axioms hz_conj_add
#print axioms hz_linL
#print axioms hz_linR
#print axioms hz_conj_mul
#print axioms hz_conj_mem
#print axioms hz_conj_orth
#print axioms hz_cancel_right
#print axioms hz_cancel_left
#print axioms hz_ra_y
#print axioms hz_a_y
#print axioms hz_q_ar
#print axioms hz_x_ya
#print axioms hz_conj_va
#print axioms hz_polar_u_va
#print axioms hz_assoc
#print axioms hz_aa_mem
#print axioms hz_exists_orth
#print axioms hz_double
#print axioms hz_finish

/-- **Hurwitz's theorem.** Let `A` be a real algebra: a real vector space with a product that
is bilinear (`(r • x) * y = r • (x * y) = x * (r • y)`), not assumed associative or
commutative, with a unit `1` (so `A` is not the zero space). Let `N` be a positive-definite
quadratic form on `A` (`N x > 0` whenever `x ≠ 0`) that multiplies: `N (x * y) = N x * N y`
for all `x, y`. Then `A` is finite-dimensional and its dimension is 1, 2, 4 or 8. -/
theorem composition_algebra_dimension_is_one_two_four_or_eight
    {A : Type*} [NonAssocRing A] [Nontrivial A] [Module ℝ A]
    [IsScalarTower ℝ A A] [SMulCommClass ℝ A A]
    (N : QuadraticForm ℝ A) (hpos : N.PosDef) (hmul : ∀ x y : A, N (x * y) = N x * N y) :
    FiniteDimensional ℝ A ∧ Module.finrank ℝ A ∈ ({1, 2, 4, 8} : Set ℕ) := by
  let D0 : Submodule ℝ A := Submodule.span ℝ {(1 : A)}
  have h10 : (1 : A) ∈ D0 := Submodule.mem_span_singleton_self 1
  have hm0 : ∀ x ∈ D0, ∀ y ∈ D0, x * y ∈ D0 := by
    intro x hx y hy
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hx
    obtain ⟨d, rfl⟩ := Submodule.mem_span_singleton.mp hy
    rw [smul_mul_assoc, one_mul, smul_smul]
    exact Submodule.smul_mem _ _ h10
  have hr0 : Module.finrank ℝ D0 = 1 := finrank_span_singleton one_ne_zero
  by_cases hD0 : D0 = ⊤
  · exact hz_finish D0 hD0 (by rw [hr0]; simp)
  obtain ⟨a1, ha1, ho1⟩ := hz_exists_orth N hpos D0 hD0
  obtain ⟨D1, hf1, h11, hm1, hr1, hle1, ha1m⟩ := hz_double N hpos hmul D0 h10 hm0 ha1 ho1
  rw [hr0] at hr1
  by_cases hD1 : D1 = ⊤
  · exact hz_finish D1 hD1 (by rw [hr1]; simp)
  obtain ⟨a2, ha2, ho2⟩ := hz_exists_orth N hpos D1 hD1
  obtain ⟨D2, hf2, h12, hm2, hr2, hle2, ha2m⟩ := hz_double N hpos hmul D1 h11 hm1 ha2 ho2
  rw [hr1] at hr2
  by_cases hD2 : D2 = ⊤
  · exact hz_finish D2 hD2 (by rw [hr2]; simp)
  obtain ⟨a3, ha3, ho3⟩ := hz_exists_orth N hpos D2 hD2
  obtain ⟨D3, hf3, h13, hm3, hr3, hle3, ha3m⟩ := hz_double N hpos hmul D2 h12 hm2 ha3 ho3
  rw [hr2] at hr3
  by_cases hD3 : D3 = ⊤
  · exact hz_finish D3 hD3 (by rw [hr3]; simp)
  exfalso
  obtain ⟨a4, ha4, ho4⟩ := hz_exists_orth N hpos D3 hD3
  -- D3 is associative, so D2 is commutative.
  have hcomm : ∀ x ∈ D2, ∀ y ∈ D2, x * y = y * x := by
    intro x hx y hy
    apply hz_cancel_right N hpos hmul ha3
    rw [hz_assoc N hpos hmul D3 h13 hm3 ha4 ho4 (hle3 hx) (hle3 hy) ha3m,
      hz_x_ya N hpos hmul D2 h12 hm2 ho3 hx hy]
  have e1 := hcomm a1 (hle2 ha1m) a2 ha2m
  have e2 := hz_a_y N hpos hmul D1 h11 ho2 ha1m
  rw [hz_conj_orth N D0 h10 ho1, neg_mul] at e2
  rw [e2] at e1
  have hz : a1 * a2 = 0 := by
    have : (2 : ℝ) • (a1 * a2) = 0 := by rw [two_smul]; nth_rewrite 1 [e1]; simp
    exact (smul_eq_zero.mp this).resolve_left two_ne_zero
  have := congrArg N hz
  rw [hmul, QuadraticMap.map_zero] at this
  exact (mul_pos (hpos a1 ha1) (hpos a2 ha2)).ne' this

/-- **Euler's four-square identity**, the quaternion norm rule `N(xy) = N(x) N(y)` written in
coordinates: for `x = x₁ + x₂ i + x₃ j + x₄ k` and `y = y₁ + y₂ i + y₃ j + y₄ k`, the four
coordinates of the quaternion product `xy` (with `ij = k`) have squares adding to
`(x₁² + x₂² + x₃² + x₄²)(y₁² + y₂² + y₃² + y₄²)`. -/
theorem euler_four_square_identity {R : Type*} [CommRing R] (x₁ x₂ x₃ x₄ y₁ y₂ y₃ y₄ : R) :
    (x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2) * (y₁ ^ 2 + y₂ ^ 2 + y₃ ^ 2 + y₄ ^ 2) =
      (x₁ * y₁ - x₂ * y₂ - x₃ * y₃ - x₄ * y₄) ^ 2 + (x₁ * y₂ + x₂ * y₁ + x₃ * y₄ - x₄ * y₃) ^ 2 +
        (x₁ * y₃ - x₂ * y₄ + x₃ * y₁ + x₄ * y₂) ^ 2 +
        (x₁ * y₄ + x₂ * y₃ - x₃ * y₂ + x₄ * y₁) ^ 2 := by
  ring

/-- **Degen's eight-square identity**, the octonion norm rule `N(xy) = N(x) N(y)` written in
coordinates: the eight coordinates of the octonion product of `(x₁, …, x₈)` and
`(y₁, …, y₈)`, built by Cayley-Dickson doubling, have squares adding to
`(x₁² + ⋯ + x₈²)(y₁² + ⋯ + y₈²)`. -/
theorem degen_eight_square_identity {R : Type*} [CommRing R]
    (x₁ x₂ x₃ x₄ x₅ x₆ x₇ x₈ y₁ y₂ y₃ y₄ y₅ y₆ y₇ y₈ : R) :
    (x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 + x₅ ^ 2 + x₆ ^ 2 + x₇ ^ 2 + x₈ ^ 2) *
      (y₁ ^ 2 + y₂ ^ 2 + y₃ ^ 2 + y₄ ^ 2 + y₅ ^ 2 + y₆ ^ 2 + y₇ ^ 2 + y₈ ^ 2) =
    (x₁ * y₁ - x₂ * y₂ - x₃ * y₃ - x₄ * y₄ - x₅ * y₅ - x₆ * y₆ - x₇ * y₇ - x₈ * y₈) ^ 2 +
      (x₁ * y₂ + x₂ * y₁ + x₃ * y₄ - x₄ * y₃ + x₅ * y₆ - x₆ * y₅ - x₇ * y₈ + x₈ * y₇) ^ 2 +
      (x₁ * y₃ - x₂ * y₄ + x₃ * y₁ + x₄ * y₂ + x₅ * y₇ + x₆ * y₈ - x₇ * y₅ - x₈ * y₆) ^ 2 +
      (x₁ * y₄ + x₂ * y₃ - x₃ * y₂ + x₄ * y₁ + x₅ * y₈ - x₆ * y₇ + x₇ * y₆ - x₈ * y₅) ^ 2 +
      (x₁ * y₅ - x₂ * y₆ - x₃ * y₇ - x₄ * y₈ + x₅ * y₁ + x₆ * y₂ + x₇ * y₃ + x₈ * y₄) ^ 2 +
      (x₁ * y₆ + x₂ * y₅ - x₃ * y₈ + x₄ * y₇ - x₅ * y₂ + x₆ * y₁ - x₇ * y₄ + x₈ * y₃) ^ 2 +
      (x₁ * y₇ + x₂ * y₈ + x₃ * y₅ - x₄ * y₆ - x₅ * y₃ + x₆ * y₄ + x₇ * y₁ - x₈ * y₂) ^ 2 +
      (x₁ * y₈ - x₂ * y₇ + x₃ * y₆ + x₄ * y₅ - x₅ * y₄ - x₆ * y₃ + x₇ * y₂ + x₈ * y₁) ^ 2 := by
  ring

-- Euler: (1 + i + j + k)(1 + 2i + 3j + 4k) = -8 + 4i + 2j + 6k in the integer quaternions.
example : (⟨1, 1, 1, 1⟩ : ℍ[ℤ]) * ⟨1, 2, 3, 4⟩ = ⟨-8, 4, 2, 6⟩ := by
  ext <;> norm_num

-- Their norms are 4 and 30, and the product's norm is 120 = 64 + 16 + 4 + 36.
example : Quaternion.normSq (⟨1, 1, 1, 1⟩ : ℍ[ℤ]) = 4 ∧
    Quaternion.normSq (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) = 30 ∧
    Quaternion.normSq (⟨-8, 4, 2, 6⟩ : ℍ[ℤ]) = 120 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Quaternion.normSq_def']

example : (1 ^ 2 + 1 ^ 2 + 1 ^ 2 + 1 ^ 2) * (1 ^ 2 + 2 ^ 2 + 3 ^ 2 + 4 ^ 2) = 120 ∧
    (8 : ℕ) ^ 2 + 4 ^ 2 + 2 ^ 2 + 6 ^ 2 = 120 := by
  norm_num

-- <x, y> = (N(x + y) - N(x) - N(y)) / 2 = (54 - 4 - 30) / 2 = 10 = 1 + 2 + 3 + 4.
example : ((2 ^ 2 + 3 ^ 2 + 4 ^ 2 + 5 ^ 2 : ℤ) - 4 - 30) / 2 = 10 ∧ (1 + 2 + 3 + 4 : ℤ) = 10 := by
  norm_num

-- The same product by doubling over C, with a = b = 1 + i, c = 1 + 2i, d = 3 + 4i:
-- ac - conj(d) b = -8 + 4i and d a + b conj(c) = 2 + 6i.
example : (1 + Complex.I) * (1 + 2 * Complex.I) - (3 - 4 * Complex.I) * (1 + Complex.I) =
      -8 + 4 * Complex.I ∧
    (3 + 4 * Complex.I) * (1 + Complex.I) + (1 + Complex.I) * (1 - 2 * Complex.I) =
      2 + 6 * Complex.I := by
  constructor <;> apply Complex.ext <;> norm_num

-- Degen: (1, ..., 1) times (1, ..., 8) in the octonions is (-34, 4, 6, 8, -6, 8, 14, 8),
-- read off the coordinates of the eight-square identity.
example :
    (1 * 1 - 1 * 2 - 1 * 3 - 1 * 4 - 1 * 5 - 1 * 6 - 1 * 7 - 1 * 8 : ℤ) = -34 ∧
    (1 * 2 + 1 * 1 + 1 * 4 - 1 * 3 + 1 * 6 - 1 * 5 - 1 * 8 + 1 * 7 : ℤ) = 4 ∧
    (1 * 3 - 1 * 4 + 1 * 1 + 1 * 2 + 1 * 7 + 1 * 8 - 1 * 5 - 1 * 6 : ℤ) = 6 ∧
    (1 * 4 + 1 * 3 - 1 * 2 + 1 * 1 + 1 * 8 - 1 * 7 + 1 * 6 - 1 * 5 : ℤ) = 8 ∧
    (1 * 5 - 1 * 6 - 1 * 7 - 1 * 8 + 1 * 1 + 1 * 2 + 1 * 3 + 1 * 4 : ℤ) = -6 ∧
    (1 * 6 + 1 * 5 - 1 * 8 + 1 * 7 - 1 * 2 + 1 * 1 - 1 * 4 + 1 * 3 : ℤ) = 8 ∧
    (1 * 7 + 1 * 8 + 1 * 5 - 1 * 6 - 1 * 3 + 1 * 4 + 1 * 1 - 1 * 2 : ℤ) = 14 ∧
    (1 * 8 - 1 * 7 + 1 * 6 + 1 * 5 - 1 * 4 - 1 * 3 + 1 * 2 + 1 * 1 : ℤ) = 8 := by
  norm_num

-- 8 × 204 = 1632 = 1156 + 16 + 36 + 64 + 36 + 64 + 196 + 64.
example : (8 : ℤ) * (1 + 4 + 9 + 16 + 25 + 36 + 49 + 64) = 1632 ∧
    (-34 : ℤ) ^ 2 + 4 ^ 2 + 6 ^ 2 + 8 ^ 2 + (-6) ^ 2 + 8 ^ 2 + 14 ^ 2 + 8 ^ 2 = 1632 := by
  norm_num

-- Three squares: 3 = 1 + 1 + 1 and 5 = 4 + 1 + 0, but 15 = 3 × 5 is no sum of three squares
-- (each square is at most 15, so each of a, b, c is at most 3), and 15 mod 8 = 7.
example : (3 : ℕ) = 1 ^ 2 + 1 ^ 2 + 1 ^ 2 ∧ (5 : ℕ) = 2 ^ 2 + 1 ^ 2 + 0 ^ 2 ∧ 3 * 5 = 15 ∧
    15 % 8 = 7 := by
  decide

example : ∀ a < 4, ∀ b < 4, ∀ c < 4, a ^ 2 + b ^ 2 + c ^ 2 ≠ 15 := by
  decide

#print axioms composition_algebra_dimension_is_one_two_four_or_eight
#print axioms euler_four_square_identity
#print axioms degen_eight_square_identity
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'hz_N_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_polar_one_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_N_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_lin1' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_lin1r' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_exch' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_L1' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_L1r' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_nondeg' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_tr_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_conj_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_L2' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_L2r' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_conj_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_linL' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_linR' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_conj_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_conj_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_conj_orth' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_cancel_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_cancel_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_ra_y' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_a_y' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_q_ar' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_x_ya' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_conj_va' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_polar_u_va' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_assoc' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_aa_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_exists_orth' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_double' depends on axioms: [propext, Classical.choice, Quot.sound]
'hz_finish' depends on axioms: [propext, Classical.choice, Quot.sound]
'composition_algebra_dimension_is_one_two_four_or_eight' depends on axioms: [propext, Classical.choice, Quot.sound]
'euler_four_square_identity' depends on axioms: [propext, Quot.sound]
'degen_eight_square_identity' depends on axioms: [propext, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the card's numbers, so expect some to stop the program.
> - **Swap the order in the second half.** Change `mul(d, a)` to `mul(a, d)`. Guess first: which dimension breaks first? Not 4: complex numbers commute, so the quaternions are untouched. Dimension 8 loses the norm in 192 of 200 pairs, and the eight-square assert stops it.
> - **Flip the sign.** Change the default `sign=-1` to `sign=1`. Guess first: does any dimension above 1 survive? None does: the norm fails in 103 of 200 pairs in dimension 2, and Euler's product becomes `[2, 2, 6, 6]`.
> - **Change the seed.** Set `state = 7`. Guess first: will dimension 8 show a norm failure now? It still shows 0; only the commutativity count in dimension 4 moves, to 193.
> - **Search wider in three squares.** Raise the 150 cap to 1000. Guess first: does the smallest failing product change? It stays 3 × 5 = 15.

---

## The usual mistake

> [!warning]
> **Thinking the ladder goes on.** Doubling can be repeated forever, so it is tempting to expect 16- and 32-square identities. The sedenions exist, but the norm rule fails in them: the code finds 168 zero products of the form $`(u_a + u_b)(u_c \pm u_d)`$. Step 4 shows why: the norm survives a doubling only if the half was associative, and the octonions are not.
>
> - **Expecting a three-square identity.** 3 and 5 are sums of three squares; 15 is not. Hurwitz's list skips 3 for a reason, not by oversight.
> - **Treating the octonions like the quaternions.** In dimension 8, 200 of 200 random triples fail associativity. Rearranging brackets in an octonion product changes the answer.
> - **Dropping a conjugate in the doubling rule.** $`(i + \ell)^2`$ then has norm 8, not 4. The conjugates are what make the cross terms cancel.
> - **Confusing the two Hurwitz theorems.** The other one is about approximating irrationals; it has nothing to do with algebras.

---

## Where you meet it in real life

- **Spacecraft and robot orientation.** An orientation is stored as a unit quaternion, four numbers whose squares add to 1. Composing two turns multiplies quaternions, and Euler's identity keeps the result at length 1, so it is again a pure turn with no stretch ([Rotation group](../06-Lie%20Groups/04-rotations-so3-and-quaternions.md)).
- **Wireless with several antennas.** Space-time block codes send rearranged, sign-flipped copies of the signal from each antenna so the receiver can separate them. Square codes of this kind with real entries and full rate exist only for 2, 4 and 8 antennas (Tarokh, Jafarkhani and Calderbank, 1999): such a code is a real identity of the Hurwitz kind, so his list caps it.
- **Topology of spheres.** Bott and Milnor, and separately Kervaire, proved in 1958 that $`\mathbb{R}^n`$ carries a bilinear product with no zero products, norm or not, only for $`n = 1, 2, 4, 8`$. Adams reached the same list in 1960 by a stronger route, the Hopf invariant one theorem. The same family of results shows the spheres $`S^1`$, $`S^3`$, $`S^7`$ are the only ones (besides two points, $`S^0`$) that are parallelisable: $`S^n`$ carries $`n`$ tangent vector fields that are independent at every point. They are the unit spheres of $`\mathbb{C}`$, $`\mathbb{H}`$, $`\mathbb{O}`$. These are stated here, not proved.
- **Associative division algebras.** Frobenius proved in 1878 that the only finite-dimensional associative real algebras where every nonzero element has an inverse are $`\mathbb{R}`$, $`\mathbb{C}`$ and $`\mathbb{H}`$. Hurwitz's theorem adds $`\mathbb{O}`$ once a multiplying norm replaces associativity.

> **Say it back**
> A composition algebra is a real algebra with a unit and a positive sum-of-squares norm that multiplies. Its norm rule forces a conjugate, and any piece closed under conjugation doubles inside it by the Cayley-Dickson rule. The double keeps the norm only when the piece is associative. So the algebra climbs from the reals to the complex numbers, quaternions and octonions, and must stop there: dimension 1, 2, 4 or 8. Read in coordinates, this is why sums of 1, 2, 4 and 8 squares multiply by a bilinear rule, as in 4 × 30 = 120 = 64 + 16 + 4 + 36, and no other count does.

---

## What this builds on

- [Octonions](06-octonions-and-alternative-algebras.md): the 8-dimensional algebra at the top of the ladder, and the weaker rule (alternativity) it keeps after losing associativity.
- [Four squares and beyond](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/03-four-squares-and-warings-problem.md): Euler's identity used to prove every whole number is four squares, and why 15 is not three.
- [Bilinear forms](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/12-bilinear-forms-and-sylvesters-law.md): polarising a quadratic form into an inner product, and what positive-definite means.
- [Rotation group](../06-Lie%20Groups/04-rotations-so3-and-quaternions.md): the quaternions, the convention $`ij = k`$, and their use for turns.

## Where this goes next

- [Malcev algebras and G2](08-malcev-algebras-and-g2.md): the imaginary octonions under the commutator form a Malcev algebra, and the octonions' symmetries form the exceptional group G2.
- [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md): Hermitian 3-by-3 matrices over the composition algebras, with the octonion case giving the Albert algebra.
- [Symmetric cones](10-euclidean-jordan-algebras-and-symmetric-cones.md): cones of positive elements, among them positive-definite matrices over $`\mathbb{R}`$, $`\mathbb{C}`$, $`\mathbb{H}`$ and an exceptional octonion case.

Hurwitz's theorem settles equal sizes. Which mixed sizes allow a bilinear identity, a sum of r squares times a sum of s squares equal to a sum of n squares, is still open in general as of 2026-11-30.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Conway, John H., and Derek A. Smith. *On Quaternions and Octonions*. A K Peters/CRC Press, 2003. [doi:10.1201/9781439864180](https://doi.org/10.1201/9781439864180). Chapter 6 proves Hurwitz's theorem by the doubling argument used here.
- Ebbinghaus, H.-D., et al. *Numbers*. Graduate Texts in Mathematics 123, Springer, 1991. [doi:10.1007/978-1-4612-1005-4](https://doi.org/10.1007/978-1-4612-1005-4). The chapters on Frobenius's theorem, the Cayley numbers (octonions) and composition algebras with Hurwitz's theorem.
- Baez, John C. "The octonions." *Bulletin of the American Mathematical Society* 39 (2002), 145–205. [doi:10.1090/S0273-0979-01-00934-X](https://doi.org/10.1090/S0273-0979-01-00934-X). The Cayley-Dickson ladder, the history from Euler and Degen to Hurwitz, and the links to topology.
- Adams, J. F. "On the non-existence of elements of Hopf invariant one." *Annals of Mathematics* 72 (1960), 20–104. [doi:10.2307/1970147](https://doi.org/10.2307/1970147). The Hopf invariant one theorem, which gives real division algebras only in dimensions 1, 2, 4, 8 as a corollary.
- Tarokh, V., H. Jafarkhani, and A. R. Calderbank. "Space-time block codes from orthogonal designs." *IEEE Transactions on Information Theory* 45 (1999), 1456–1467. [doi:10.1109/18.771146](https://doi.org/10.1109/18.771146). Real full-rate orthogonal designs exist only for 2, 4 and 8 antennas.
