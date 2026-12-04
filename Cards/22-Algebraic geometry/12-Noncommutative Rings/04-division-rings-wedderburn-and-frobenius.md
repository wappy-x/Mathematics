# Division rings: Wedderburn's little theorem that every finite one is a field, and Frobenius's theorem that over the reals only R, C and the quaternions occur

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Division rings

---

## General Overview

A flight computer or a 3D game stores a turn in space as four numbers, a **quaternion** $`a + bi + cj + dk`$. The three symbols $`i`$, $`j`$, $`k`$ obey $`i^2 = j^2 = k^2 = -1`$ and $`ij = k`$. Swap the order and the sign flips: $`ji = -k`$.

Order matters, yet division still works. Take $`p = 1 + 2i + 3j + 4k`$. Its reciprocal is $`(1 - 2i - 3j - 4k)/30`$, and 30 is $`1 + 4 + 9 + 16`$. Every nonzero quaternion has a reciprocal like this.

A ring (a set with addition and multiplication obeying the usual laws, [Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md)) is a **division ring** when $`1 \ne 0`$ and every nonzero element has a reciprocal on both sides. Multiplication may depend on order. A division ring whose multiplication does not depend on order is a field ([Fields](../../03-Algebra/09-Rings%20and%20Fields/02-fields.md)).

Two questions follow, and this card answers both.

- **Is there a finite division ring where order matters?** No. Wedderburn's little theorem: every finite division ring is a field.
- **Which division rings sit over the real numbers with finitely many real coordinates?** Only three: the reals $`\mathbb{R}`$, the complex numbers $`\mathbb{C}`$ and the quaternions $`\mathbb{H}`$. That is Frobenius's theorem.

On this shelf the answers matter at once. [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md) splits a semisimple ring into blocks of square matrices over division rings; the house example $`M_2(\mathbb{Q})`$ is one block over the field $`\mathbb{Q}`$. That card already met $`\mathbb{H}`$ as a block of the real group algebra of the 8-member quaternion group, and showed that it divides; here it is computed in. These two theorems list what can fill a block: over a finite field only finite fields, over the reals only $`\mathbb{R}`$, $`\mathbb{C}`$ and $`\mathbb{H}`$.

**A finite division ring must commute, because counting its nonzero elements by look-alike classes clashes with the size of a cyclotomic number; and a division ring of finite dimension over the reals is $`\mathbb{R}`$, $`\mathbb{C}`$ or $`\mathbb{H}`$, because its pure elements (those whose square is a real number at most 0) form a space with a dot product that stops at three directions.**

**What kind of fact this is:** two theorems, both proved on this card in Why it works. Division ring and the quaternions are definitions.

### The picture: two theorems, two counts

```mermaid
flowchart TD
    A["a division ring D"] --> B{"finite?"}
    B -->|"yes"| C["centre has q elements, D has q^n<br/>count nonzero elements by look-alike classes"]
    C --> D["Phi_n(q) must divide q - 1<br/>but Phi_n(q) > q - 1 when n > 1"]
    D --> E["n = 1: D is a field"]
    A --> F{"finite dimension over R?"}
    F -->|"yes"| G["every element = real part + pure part<br/>pure parts square to a real number at most 0"]
    G --> H["pure parts carry a dot product<br/>orthogonal means anticommuting"]
    H --> I["0 pure directions: R<br/>1: C<br/>3: H<br/>2 or 4 and up: impossible"]
```

---

## The formula

Notation first, in words.

- $`D`$ is a division ring. Its **centre** $`Z(D)`$ is the set of elements that commute with every element. The centre is a field.
- When $`D`$ is finite, its centre is a finite field with some number $`q`$ of elements, written $`\mathbb{F}_q`$ (the field GF(q) of [Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md)).
- $`D`$ is a vector space over its centre of some dimension $`n`$, so $`D`$ has $`q^n`$ elements.
- $`D^\times`$ is the set of nonzero elements, a group under multiplication with $`q^n - 1`$ members.
- The **centraliser** $`C(x)`$ of an element $`x`$ is everything that commutes with $`x`$. It has $`q^d`$ elements for some $`d`$ that divides $`n`$ (Step 2).
- $`\Phi_n(x)`$ is the $`n`$th **cyclotomic polynomial**: the product of $`x - \zeta`$ over the primitive $`n`$th roots of unity $`\zeta`$ ([Cyclotomic fields](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/08-cyclotomic-extensions-and-roots-of-unity.md)). For example $`\Phi_2(x) = x + 1`$ and $`\Phi_6(x) = x^2 - x + 1`$.

**Wedderburn's class equation.** If $`D`$ is finite and not a field, then $`n > 1`$ and

```math
q^n - 1 = (q - 1) + \sum_{\text{classes outside the centre}} \frac{q^n - 1}{q^{d} - 1}, \qquad d \mid n,\ d < n
```

**Read it aloud:** the nonzero elements number the centre's nonzero elements plus, for each class of look-alikes outside the centre, that class's size, which is q to the n minus 1 over q to some smaller divisor minus 1.

The contradiction it leads to:

```math
\Phi_n(q) \mid q - 1 \quad\text{and}\quad \Phi_n(q) > q - 1 \;\Longrightarrow\; n = 1
```

**Read it aloud:** Phi n of q divides q minus 1, yet it is bigger than q minus 1, so n must be 1 and D equals its centre, a field.

**Frobenius's theorem and the quaternions.**

```math
\dim_{\mathbb{R}} D < \infty \;\Longrightarrow\; D \cong \mathbb{R},\ \mathbb{C} \text{ or } \mathbb{H}, \qquad i^2 = j^2 = k^2 = ijk = -1, \qquad p\,\bar p = a^2 + b^2 + c^2 + d^2 = N(p)
```

**Read it aloud:** a division ring holding the reals at its centre, with finitely many real coordinates, is the reals, the complex numbers or the quaternions; in the quaternions, a number times its conjugate is the sum of its four squared coordinates, the norm.

So $`p^{-1} = \bar p / N(p)`$. For $`p = 1 + 2i + 3j + 4k`$: $`N(p) = 30`$ and $`p^{-1} = (1 - 2i - 3j - 4k)/30`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`D`$, $`Z(D)`$, $`D^\times`$ | a division ring; its centre, the elements commuting with all; its nonzero elements as a group | a would-be finite one with $`2^2 - 1 = 3`$ nonzero elements; $`\mathbb{H}`$ has centre $`\mathbb{R}`$ | — |
| $`q`$, $`\mathbb{F}_q`$ | the centre's size, and the centre as a finite field | $`q = 2`$ | $`q - 1`$ grows, but $`\Phi_n(q)`$ grows faster |
| $`n`$ | dimension of $`D`$ over its centre | 2 | $`\Phi_n(q)`$ grows, the clash sharpens |
| $`x`$, $`C(x)`$, $`d`$ | an element; its centraliser; $`C(x)`$ has $`q^d`$ elements | $`d = 1`$, a class of 3 | bigger $`d`$, smaller class |
| $`\Phi_n`$, $`\zeta`$, $`h`$ | the $`n`$th cyclotomic polynomial; a primitive $`n`$th root of unity; in Step 4, a divisor of $`n`$ | $`\Phi_2(2) = 3`$; for n = 2, h is 1 or 2 | — |
| $`\mathbb{H}`$; $`i`$, $`j`$, $`k`$ | the quaternions; their three square roots of −1 | $`ij = k`$, $`ji = -k`$ | — |
| $`p`$, $`r`$; $`a, b, c, d`$ | two quaternions; the four coordinates of one | $`p = 1 + 2i + 3j + 4k`$, $`r = 1 - i + j + k`$ | — |
| $`\bar p`$, $`N(p)`$ | the conjugate (flip the signs of $`i`$, $`j`$, $`k`$); the norm | $`1 - 2i - 3j - 4k`$; 30 | the reciprocal shrinks |
| $`u`$ | the quaternion $`(1 + i + j + k)/2`$ | norm 1, order 6 | — |
| $`V`$; $`v`$, $`w`$, $`e`$; $`B(v, w)`$ | the pure elements (square is a real number at most 0); members of $`V`$; the dot product $`-(vw + wv)/2`$ | $`V`$ spanned by $`i`$, $`j`$, $`k`$; $`B(i, i) = 1`$ | — |
| $`s`$, $`t`$; $`m`$, $`\ell`$; $`\alpha`$, $`\beta`$, $`\lambda`$, $`\mu`$ | proof helpers: a minimal polynomial $`x^2 - 2sx + t`$, and $`f`$, $`g`$ its would-be factors; a count of classes, and the dimension of D over C(x); real coefficients in the fold | for $`p`$: $`s = 1`$, $`t = 30`$; $`3 = 1 + 3m`$ has no whole $`m`$ | — |
| $`\dim_{\mathbb{R}}`$ | dimension over the reals | 1, 2 or 4 | above 4: impossible |

### When it holds

- **Finite, for Wedderburn.** Drop it and $`\mathbb{H}`$ is an infinite division ring in which $`ij = k`$ but $`ji = -k`$.
- **Every nonzero element divides.** Drop it and the 2 × 2 matrices with entries mod 2 make a finite ring with 168 ordered pairs that do not commute; only 6 of its 16 elements have reciprocals.
- **Finite dimension over $`\mathbb{R}`$, for Frobenius.** Drop it and fractions of real polynomials, $`\mathbb{R}(x)`$, form a field of infinite dimension that is none of the three.
- **Associative: $`(xy)z = x(yz)`$.** Steps 6 to 9 use it; Step 9's $`e(ij) = (ei)j`$ is where it bites. Drop it and a larger real algebra, the octonions (a later card), still divides.
- **The reals as the centre's base field.** Replace $`\mathbb{R}`$ by $`\mathbb{Q}`$ and the list never ends: infinitely many different division rings of dimension 4 exist, each built from its own quaternion rules; [Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md) sorts them.

---

## Why it works

### Step 0: the two ideas in words

Wedderburn counts. Sort the nonzero elements of a finite division ring into classes of look-alikes, as [Conjugacy and the class equation](../../03-Algebra/08-Groups/10-conjugacy-and-the-class-equation.md) does for any finite group. Outside the centre, every class size is a multiple of one number, $`\Phi_n(q)`$. So $`\Phi_n(q)`$ must divide the centre's count, $`q - 1`$, and it is too big to.

Frobenius measures. Over the reals every element splits into a real part and a pure part, whose square is a negative real number. The pure parts behave like arrows with a dot product, and arrows at right angles anticommute: $`ij = -ji`$. Three such arrows fit, a fourth does not.

### Step 1: the centre is a finite field, and D is a vector space over it

Elements of the centre commute with everything, so with each other. The reciprocal of a central element is central too. So $`Z(D)`$ is a field, and finite, so it is $`\mathbb{F}_q`$ with $`q`$ a prime power.

Multiplying elements of $`D`$ by central scalars makes $`D`$ a vector space over $`\mathbb{F}_q`$. A basis of $`n`$ vectors gives $`q`$ choices per coordinate, so $`D`$ has $`q^n`$ elements.

### Step 2: each centraliser is a division ring between the centre and D

$`C(x)`$ contains the centre, is closed under sums and products, and contains the reciprocal of each nonzero member: if $`xy = yx`$, then $`y^{-1}x = xy^{-1}`$. So $`C(x)`$ is a division ring, and a vector space over $`\mathbb{F}_q`$ of some dimension $`d`$, with $`q^d`$ elements.

$`D`$ is in turn a vector space over $`C(x)`$, of some dimension $`\ell`$. Counting gives $`q^n = (q^d)^\ell`$, so $`n = d\ell`$ and $`d`$ divides $`n`$. If $`x`$ is outside the centre, $`C(x)`$ is not all of $`D`$, so $`d < n`$.

### Step 3: the class equation of the nonzero elements

The class equation for the group $`D^\times`$ reads: group size equals centre size plus, for each bigger class, the index of its centraliser. Here the centre of the group is the centre's nonzero elements, $`q - 1`$ of them. The centraliser of $`x`$ in the group is the nonzero part of $`C(x)`$, with $`q^d - 1`$ members, so a class outside the centre has $`(q^n - 1)/(q^d - 1)`$ members.

That is the class equation shown in The formula. In the smallest case, $`q = 2`$ and $`n = 2`$, it reads $`3 = 1 + 3m`$ for some count $`m`$ of bigger classes. No whole number $`m`$ works, since 2 is not a multiple of 3.

### Step 4: Phi_n(q) divides every term but one

The identity $`x^n - 1 = \prod_{h \mid n} \Phi_h(x)`$ multiplies one cyclotomic polynomial for each divisor $`h`$ of $`n`$. For $`d < n`$ dividing $`n`$, the factors of $`x^d - 1`$ are the $`\Phi_h`$ with $`h \mid d`$, and $`\Phi_n`$ is not among them. So

```math
\frac{x^n - 1}{x^d - 1} = \Phi_n(x) \cdot \prod_{h \mid n,\ h \nmid d,\ h < n} \Phi_h(x)
```

Every factor has whole-number coefficients. Put $`x = q`$: $`\Phi_n(q)`$ divides $`q^n - 1`$ and every class size. Subtract them all from the left side of the class equation, and $`\Phi_n(q)`$ divides what is left, $`q - 1`$.

### Step 5: Phi_n(q) is too big

$`\Phi_n(q)`$ is the product of $`q - \zeta`$ over the primitive $`n`$th roots $`\zeta`$. Each $`\zeta`$ lies on the unit circle, and for $`n > 1`$ none equals 1. The point 1 is the closest point of the circle to $`q`$; any other point is strictly farther. So each factor has size above $`q - 1`$, and the product exceeds $`q - 1`$ too.

A whole number bigger than $`q - 1 \ge 1`$ cannot divide $`q - 1`$. So $`n = 1`$: $`D`$ equals its centre and is a field. For $`q = 2`$, $`n = 2`$: $`\Phi_2(2) = 3`$ does not divide 1.

### Step 6: over the reals, every element solves a real quadratic

Now let $`D`$ contain $`\mathbb{R}`$ in its centre, with finite dimension over $`\mathbb{R}`$. The powers $`1, x, x^2, \ldots`$ of an element cannot all be independent. So some nonzero real polynomial sends $`x`$ to 0. Take one of lowest degree: the minimal polynomial.

It cannot factor. If it were $`f g`$ with both of lower degree, then $`f(x)\,g(x) = 0`$ with both factors nonzero, impossible in a division ring. Real polynomials factor into pieces of degree 1 and 2 ([The fundamental theorem of algebra](../../03-Algebra/10-For%20the%20Curious/01-fundamental-theorem-of-algebra.md)). So the minimal polynomial has degree 1 or 2.

For $`p = 1 + 2i + 3j + 4k`$ it is $`x^2 - 2x + 30`$: the code finds $`p^2 - 2p + 30 = 0`$.

### Step 7: real part plus pure part

Take $`x`$ not real, with minimal polynomial $`x^2 - 2sx + t`$. Complete the square: $`(x - s)^2 = s^2 - t`$. That number is negative, since the quadratic has no real root. For $`p`$: $`(p - 1)^2 = -29`$.

Call an element **pure** when its square is a real number at most 0, and let $`V`$ be the set of pure elements. Every element is a real number plus a pure one, $`x = s + (x - s)`$, in exactly one way. The fold shows that $`V`$ is closed under addition, so $`D = \mathbb{R} \oplus V`$ (every element a real part plus a pure part).

### Step 8: a dot product on the pure part

For pure $`v`$ and $`w`$, $`vw + wv = (v + w)^2 - v^2 - w^2`$, a real number. Define

```math
B(v, w) = -\tfrac12\,(vw + wv)
```

Then $`B(v, v) = -v^2 > 0`$ for $`v \ne 0`$: a dot product. Two pure elements at right angles, $`B(v, w) = 0`$, **anticommute**: $`vw = -wv`$. A pure element of length 1 squares to −1.

### Step 9: build C and H, and stop at three directions

- **No pure directions.** $`D = \mathbb{R}`$.
- **One.** A unit pure $`i`$ has $`i^2 = -1`$, and $`D = \mathbb{R} + \mathbb{R}i = \mathbb{C}`$.
- **Two or more.** Take $`i`$ and $`j`$ of length 1 at right angles. Then $`ij = -ji`$. Set $`k = ij`$: $`k^2 = ijij = -iijj = -1`$, and $`k`$ is at right angles to $`i`$ and $`j`$. The four elements $`1, i, j, k`$ span a copy of $`\mathbb{H}`$. So two pure directions force a third.
- **Four or more.** A fourth unit $`e`$ at right angles to $`i`$, $`j`$, $`k`$ anticommutes with all three. Then $`ek = e(ij) = -iej = ije = ke`$. But also $`ek = -ke`$. So $`2ke = 0`$, a product of nonzero elements equal to 0. Impossible.

So the pure part has dimension 0, 1 or 3, and $`D`$ is $`\mathbb{R}`$, $`\mathbb{C}`$ or $`\mathbb{H}`$. The step $`e(ij) = (ei)j`$ is where associativity enters.

<details>
<summary>Detailed proof: the pure elements are closed under addition</summary>

Take pure $`v`$ and $`w`$. If $`1, v, w`$ are dependent, $`w = \alpha v + \beta`$ with real $`\alpha`$, $`\beta`$. Then $`w^2 = \alpha^2 v^2 + 2\alpha\beta v + \beta^2`$ must be real, so $`\alpha\beta = 0`$ when $`v \ne 0`$. Either $`w = \alpha v`$, and $`v + w`$ is a real multiple of $`v`$, pure; or $`w = \beta`$ is real and pure, so $`w = 0`$.

If $`1, v, w`$ are independent, $`v + w`$ and $`v - w`$ are not real, so each solves a real quadratic (Step 6):

$`\displaystyle (v + w)^2 = \lambda (v + w) + \mu, \qquad (v - w)^2 = \lambda' (v - w) + \mu'`$

Adding gives $`2v^2 + 2w^2`$, a real number, on the left. On the right the coefficient of $`v`$ is $`\lambda + \lambda'`$ and of $`w`$ is $`\lambda - \lambda'`$. Independence forces both to be 0, so $`\lambda = 0`$ and $`(v + w)^2 = \mu`$ is real.

If $`\mu > 0`$, then $`(v + w - \sqrt\mu)(v + w + \sqrt\mu) = 0`$ with both factors nonzero, impossible. So $`\mu \le 0`$ and $`v + w`$ is pure. Real multiples of pure elements are pure, so $`V`$ is a vector space.

</details>

### Step 10: computing in H

Multiplication follows from $`i^2 = j^2 = k^2 = ijk = -1`$. Norms multiply, $`N(pr) = N(p)\,N(r)`$, so a product of nonzero quaternions is never zero. Reciprocals reverse order: $`(pr)^{-1} = r^{-1}p^{-1}`$.

The quaternion $`u = (1 + i + j + k)/2`$ has norm $`(1 + 1 + 1 + 1)/4 = 1`$. Its powers run

```math
u^2 = \tfrac12(-1 + i + j + k), \quad u^3 = -1, \quad u^4 = -u, \quad u^5 = -u^2, \quad u^6 = 1
```

so $`u`$ has order 6. The reason is cyclotomic: $`u^2 - u + 1 = 0`$, which is $`\Phi_6(u) = 0`$. Inside $`\mathbb{H}`$, $`u`$ is a primitive sixth root of unity, as $`\tfrac12 + \tfrac{\sqrt3}{2}\,i`$ is in $`\mathbb{C}`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| would-be $`D`$: $`q = 2`$, $`n = 2`$ | nonzero elements, $`2^2 - 1`$ | 3 |
| the centre's share | $`q - 1`$ | 1 |
| each class outside the centre | $`(2^2 - 1)/(2^1 - 1)`$ | 3 |
| the class equation | $`3 = 1 + 3m`$ | **no whole m** |
| the cyclotomic test | $`\Phi_2(2) = 2 + 1`$, against $`q - 1 = 1`$ | 3 does not divide 1 |
| in $`\mathbb{H}`$: $`ij`$ and $`ji`$ | the rules | $`k`$ and $`-k`$ |
| norm of $`p`$ | $`1 + 4 + 9 + 16`$ | 30 |
| reciprocal of $`p`$ | $`\bar p / 30`$ | $`(1 - 2i - 3j - 4k)/30`$ |
| the same, by Cramer's rule | determinant of the 4 × 4 matrix of $`p`$ | $`900 = 30^2`$ |
| $`pr`$ against $`rp`$ | expand, using $`ij = k`$, $`ji = -k`$ | $`-4 - 2j + 10k`$ against $`-4 + 2i + 10j`$ |
| norm of $`pr`$ | $`16 + 4 + 100`$ | $`120 = 30 \times 4`$ |
| order of $`u`$ | $`u^3 = -1`$, so $`u^6 = 1`$ | **6** |

A finite division ring with $`q = 2`$ and $`n = 2`$ would need $`3 = 1 + 3m`$, which no count of classes meets; meanwhile $`\mathbb{H}`$ divides, does not commute, and holds a sixth root of unity.

The same test, run by the code for every $`n`$ from 2 to 6:

| $`q`$ | $`\Phi_2(q)`$ to $`\Phi_6(q)`$ | $`q - 1`$ |
| ---: | --- | ---: |
| 2 | 3, 7, 5, 31, 3 | 1 |
| 3 | 4, 13, 10, 121, 7 | 2 |
| 4 | 5, 21, 17, 341, 13 | 3 |
| 5 | 6, 31, 26, 781, 21 | 4 |
| 7 | 8, 57, 50, 2801, 43 | 6 |
| 8 | 9, 73, 65, 4681, 57 | 7 |
| 9 | 10, 91, 82, 7381, 73 | 8 |

Every $`\Phi_n(q)`$ beats $`q - 1`$, none divides it, and a brute-force search finds no way to write $`q^n - q`$ as a sum of class sizes.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop "finite" | $`\mathbb{H}`$: $`ij = k`$, $`ji = -k`$ | an infinite division ring need not commute |
| Drop "division": 2 × 2 matrices mod 2 | 168 ordered pairs that do not commute; 6 of 16 have reciprocals | finite and noncommutative, but with zero divisors |
| Quaternion rules mod 3 | 32 nonzero elements of norm 0; $`(1 + i + j)(1 - i - j) = 0`$ | $`1 + 1 + 1 = 3 = 0`$ mod 3, so the norm can vanish |
| Over $`\mathbb{R}`$, $`j^2 = +1`$ instead of −1 | $`(1 + j)(1 - j) = 0`$ | the split quaternions: a ring of dimension 4 with zero divisors |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. A quaternion is four whole numbers, and products come from one formula. The code reaches each answer by at least two independent roads:

- **The reciprocal of $`p`$:** conjugate over norm, against Cramer's rule on the 4 × 4 matrix that multiplies by $`p`$.
- **The order of $`u`$:** repeated multiplication, against the cyclotomic identity $`u^2 - u + 1 = 0`$.
- **Wedderburn:** $`\Phi_n`$ by dividing $`x^n - 1`$ by smaller $`\Phi_d`$, against the Möbius product $`\Phi_n(q) = \prod_{d \mid n} (q^d - 1)^{\mu(n/d)}`$ (here $`\mu`$ is 1, −1 or 0 according to the prime factors of $`n/d`$). A third road brute-forces the class equation with no cyclotomic polynomial at all.
- **The finite rings:** units found by searching for a partner, against the norm or determinant test.

### Python

```python
# Division rings -- the check behind the card.  Nothing is imported.
# A quaternion a + bi + cj + dk is the tuple (a, b, c, d) of whole numbers.
# Part 1 computes in H.  Part 2 tests Wedderburn's class equation for a would-be
# finite division ring: centre of q elements, q^n elements, n > 1.  Part 3
# counts finite rings that break a hypothesis.

def mul(p, q, s=-1):             # i*i = -1, j*j = s (s = -1 is H), k = ij
    a, b, c, d = p
    e, f, g, h = q
    return (a*e - b*f + s*c*g + s*d*h, a*f + b*e - s*c*h + s*d*g,
            a*g + c*e - b*h + d*f, a*h + d*e + b*g - c*f)

def yn(b): return "yes" if b else "no"
def add(*qs): return tuple(sum(t) for t in zip(*qs))
def sc(t, q): return tuple(t * x for x in q)
def norm(q): return sum(x * x for x in q)
def conj(q): return (q[0], -q[1], -q[2], -q[3])

def det(m):                      # determinant by expansion along the top row
    if len(m) == 1: return m[0][0]
    return sum((-1) ** c * m[0][c] * det([r[:c] + r[c + 1:] for r in m[1:]])
               for c in range(len(m)))

def cramer(m, rhs):              # numerators of m x = rhs; x = numerator / det
    return [det([r[:c] + [rhs[i]] + r[c + 1:] for i, r in enumerate(m)])
            for c in range(len(m))]

one, i, j, k = (1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)
print("Part 1: the quaternions H, (a, b, c, d) = a + bi + cj + dk")
print("i*j =", mul(i, j), " j*i =", mul(j, i))
print("i*i, j*j, k*k, i*j*k:", mul(i, i), mul(j, j), mul(k, k), mul(mul(i, j), k))
p, r = (1, 2, 3, 4), (1, -1, 1, 1)
pr, rp = mul(p, r), mul(r, p)
print("p =", p, " r =", r, " p*r =", pr, " r*p =", rp)
print("N(p), N(r), N(pr):", norm(p), norm(r), norm(pr))
print("p * conj(p) =", mul(p, conj(p)), " so p^-1 = conj(p)/30 =", conj(p), "/ 30")
print("120 (pr)^-1 = conj(pr) =", conj(pr), " conj(r)*conj(p) =", mul(conj(r), conj(p)),
      " conj(p)*conj(r) =", mul(conj(p), conj(r)))
cols = [mul(p, e) for e in (one, i, j, k)]           # left-multiplication matrix
L = [[cols[c][r] for c in range(4)] for r in range(4)]
D, num = det(L), cramer(L, [1, 0, 0, 0])
print("Cramer on the 4 x 4 matrix of p: det =", D, " numerators =", num)
print("p^2 - 2p + 30 =", add(mul(p, p), sc(-2, p), (30, 0, 0, 0)),
      " (p - 1)^2 =", mul(add(p, (-1, 0, 0, 0)), add(p, (-1, 0, 0, 0))))
w, pw, twos = (1, 1, 1, 1), (1, 0, 0, 0), []        # u = w/2 = (1 + i + j + k)/2
for m in range(1, 7):
    pw = mul(pw, w)                                   # w^m = 2^m u^m
    assert all(x % 2 ** (m - 1) == 0 for x in pw)
    twos.append(tuple(x // 2 ** (m - 1) for x in pw))
order = next(m for m in range(1, 13) if twos[m - 1] == (2, 0, 0, 0))
print("2u^m for m = 1..6:", *twos)
print("N(2u) =", norm(w), "so N(u) = 1;  order of u =", order)
print("4(u^2 - u + 1) = w^2 - 2w + 4 =", add(mul(w, w), sc(-2, w), (4, 0, 0, 0)))
roots = [(i, 1), (j, 1), (k, 1), ((0, 2, 2, 1), 3), ((0, 3, 0, 4), 5)]
print("x^2 = -1 for x = i, j, k, (2i + 2j + k)/3, (3i + 4k)/5:",
      yn(all(mul(v, v) == (-t * t, 0, 0, 0) for v, t in roots)))
split = mul((1, 0, 1, 0), (1, 0, -1, 0), s=1)
print("split rule j*j = +1: (1 + j)(1 - j) =", split)

print("Part 2: Wedderburn, n > 1")
phi = {1: [-1, 1]}                                    # coefficients, constant first
def divide(num, den):                                 # exact division by a monic den
    num, out = num[:], [0] * (len(num) - len(den) + 1)
    for t in range(len(out) - 1, -1, -1):
        out[t] = num[t + len(den) - 1]
        for s, c in enumerate(den): num[t + s] -= out[t] * c
    assert not any(num)
    return out
for n in range(2, 7):
    f = [-1] + [0] * (n - 1) + [1]                    # x^n - 1
    for d in range(1, n):
        if n % d == 0: f = divide(f, phi[d])
    phi[n] = f
for n in range(2, 7): print(f"Phi_{n} coefficients, constant first:", phi[n])
def ev(f, x): return sum(c * x ** t for t, c in enumerate(f))
def mobius(m):
    r, p_ = 1, 2
    while p_ * p_ <= m:
        if m % p_ == 0:
            m //= p_
            if m % p_ == 0: return 0
            r = -r
        p_ += 1
    return -r if m > 1 else r
def phi_mobius(n, x):                                 # road 2: product over d | n
    top = bot = 1
    for d in range(1, n + 1):
        if n % d == 0:
            mu = mobius(n // d)
            if mu == 1: top *= x ** d - 1
            if mu == -1: bot *= x ** d - 1
    assert top % bot == 0
    return top // bot
def solvable(q, n):                                   # road 3: brute-force the class equation
    sizes = [(q**n - 1) // (q**d - 1) for d in range(1, n) if n % d == 0]
    goal, reach = q**n - q, bytearray(q**n - q + 1)
    reach[0] = 1
    for s in sizes:
        for t in range(s, goal + 1):
            if reach[t - s]: reach[t] = 1
    return bool(reach[goal])
for q in (2, 3, 4, 5, 7, 8, 9):
    vals = [ev(phi[n], q) for n in range(2, 7)]
    assert vals == [phi_mobius(n, q) for n in range(2, 7)]
    divs = [n for n, v in zip(range(2, 7), vals) if (q - 1) % v == 0]
    found = [n for n in range(2, 7) if solvable(q, n)]
    assert all(v > q - 1 for v in vals) and divs == found == []
    print(f"q = {q}: Phi_2..Phi_6 at q = {vals}; q - 1 = {q - 1}; "
          f"Phi_n(q) divides q - 1 for n = {divs}; class equation solvable for n = {found}")
print(f"q = 2, n = 2: {2**2 - 1} = {2 - 1} + {(2**2 - 1) // (2 - 1)}m leaves "
      f"{2**2 - 2} for classes of {(2**2 - 1) // (2 - 1)}; solvable: {yn(solvable(2, 2))}")

print("Part 3: finite rings that are not division rings")
F3 = [(a, b, c, d) for a in range(3) for b in range(3) for c in range(3) for d in range(3)]
z = [x for x in F3 if any(x) and norm(x) % 3 == 0]
units = [x for x in F3 if any(tuple(t % 3 for t in mul(x, y)) == one for y in F3)]
print("H mod 3:", len(F3), "elements; nonzero elements of norm 0:", len(z), " units by search:", len(units),
      " (1 + i + j)(1 - i - j) mod 3 =", tuple(t % 3 for t in mul((1, 1, 1, 0), (1, 2, 2, 0))))
M = [(a, b, c, d) for a in range(2) for b in range(2) for c in range(2) for d in range(2)]
def mm(x, y): return ((x[0]*y[0] + x[1]*y[2]) % 2, (x[0]*y[1] + x[1]*y[3]) % 2,
                      (x[2]*y[0] + x[3]*y[2]) % 2, (x[2]*y[1] + x[3]*y[3]) % 2)
inv = [x for x in M if any(mm(x, y) == (1, 0, 0, 1) for y in M)]
odd = [x for x in M if (x[0] * x[3] - x[1] * x[2]) % 2 == 1]
clash = sum(1 for x in M for y in M if mm(x, y) != mm(y, x))
print("2 x 2 matrices mod 2: 16 elements, units by search:", len(inv),
      " det 1:", len(odd), " ordered pairs that do not commute:", clash)

assert mul(i, j) == k and mul(j, i) == sc(-1, k) and pr != rp
assert mul(conj(r), conj(p)) == conj(pr) != mul(conj(p), conj(r))
assert norm(pr) == norm(p) * norm(r) and mul(p, conj(p)) == (norm(p), 0, 0, 0)
assert D == norm(p) ** 2 and num == [30 * x for x in conj(p)]   # Cramer = conj/N
assert order == 6 and add(mul(w, w), sc(-2, w), (4, 0, 0, 0)) == (0, 0, 0, 0)
assert all(mul(v, v) == (-t * t, 0, 0, 0) for v, t in roots)
assert split == (0, 0, 0, 0) and len(units) == 81 - 1 - len(z) == 48
assert len(inv) == len(odd) == 6 and clash > 0
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Part 1: the quaternions H, (a, b, c, d) = a + bi + cj + dk
i*j = (0, 0, 0, 1)  j*i = (0, 0, 0, -1)
i*i, j*j, k*k, i*j*k: (-1, 0, 0, 0) (-1, 0, 0, 0) (-1, 0, 0, 0) (-1, 0, 0, 0)
p = (1, 2, 3, 4)  r = (1, -1, 1, 1)  p*r = (-4, 0, -2, 10)  r*p = (-4, 2, 10, 0)
N(p), N(r), N(pr): 30 4 120
p * conj(p) = (30, 0, 0, 0)  so p^-1 = conj(p)/30 = (1, -2, -3, -4) / 30
120 (pr)^-1 = conj(pr) = (-4, 0, 2, -10)  conj(r)*conj(p) = (-4, 0, 2, -10)  conj(p)*conj(r) = (-4, -2, -10, 0)
Cramer on the 4 x 4 matrix of p: det = 900  numerators = [30, -60, -90, -120]
p^2 - 2p + 30 = (0, 0, 0, 0)  (p - 1)^2 = (-29, 0, 0, 0)
2u^m for m = 1..6: (1, 1, 1, 1) (-1, 1, 1, 1) (-2, 0, 0, 0) (-1, -1, -1, -1) (1, -1, -1, -1) (2, 0, 0, 0)
N(2u) = 4 so N(u) = 1;  order of u = 6
4(u^2 - u + 1) = w^2 - 2w + 4 = (0, 0, 0, 0)
x^2 = -1 for x = i, j, k, (2i + 2j + k)/3, (3i + 4k)/5: yes
split rule j*j = +1: (1 + j)(1 - j) = (0, 0, 0, 0)
Part 2: Wedderburn, n > 1
Phi_2 coefficients, constant first: [1, 1]
Phi_3 coefficients, constant first: [1, 1, 1]
Phi_4 coefficients, constant first: [1, 0, 1]
Phi_5 coefficients, constant first: [1, 1, 1, 1, 1]
Phi_6 coefficients, constant first: [1, -1, 1]
q = 2: Phi_2..Phi_6 at q = [3, 7, 5, 31, 3]; q - 1 = 1; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 3: Phi_2..Phi_6 at q = [4, 13, 10, 121, 7]; q - 1 = 2; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 4: Phi_2..Phi_6 at q = [5, 21, 17, 341, 13]; q - 1 = 3; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 5: Phi_2..Phi_6 at q = [6, 31, 26, 781, 21]; q - 1 = 4; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 7: Phi_2..Phi_6 at q = [8, 57, 50, 2801, 43]; q - 1 = 6; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 8: Phi_2..Phi_6 at q = [9, 73, 65, 4681, 57]; q - 1 = 7; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 9: Phi_2..Phi_6 at q = [10, 91, 82, 7381, 73]; q - 1 = 8; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 2, n = 2: 3 = 1 + 3m leaves 2 for classes of 3; solvable: no
Part 3: finite rings that are not division rings
H mod 3: 81 elements; nonzero elements of norm 0: 32  units by search: 48  (1 + i + j)(1 - i - j) mod 3 = (0, 0, 0, 0)
2 x 2 matrices mod 2: 16 elements, units by search: 6  det 1: 6  ordered pairs that do not commute: 168
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Division rings -- the same check as the Python, in Rust.  No crates.
// A quaternion a + bi + cj + dk is the array [a, b, c, d] of whole numbers.
// Part 1 computes in H.  Part 2 tests Wedderburn's class equation for a would-be
// finite division ring: centre of q elements, q^n elements, n > 1.  Part 3
// counts finite rings that break a hypothesis.
type Q = [i64; 4];

fn mul(x: Q, y: Q, s: i64) -> Q {      // i*i = -1, j*j = s (s = -1 is H), k = ij
    let ([a, b, c, d], [e, f, g, h]) = (x, y);
    [a*e - b*f + s*c*g + s*d*h, a*f + b*e - s*c*h + s*d*g,
     a*g + c*e - b*h + d*f, a*h + d*e + b*g - c*f]
}
fn m(x: Q, y: Q) -> Q { mul(x, y, -1) }
fn add(x: Q, y: Q) -> Q { [x[0] + y[0], x[1] + y[1], x[2] + y[2], x[3] + y[3]] }
fn sc(t: i64, x: Q) -> Q { x.map(|v| t * v) }
fn norm(x: Q) -> i64 { x.iter().map(|v| v * v).sum() }
fn conj(x: Q) -> Q { [x[0], -x[1], -x[2], -x[3]] }
fn f(x: Q) -> String { format!("({}, {}, {}, {})", x[0], x[1], x[2], x[3]) }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }

fn det(mx: &Vec<Vec<i64>>) -> i64 {      // determinant by expansion along the top row
    if mx.len() == 1 { return mx[0][0]; }
    (0..mx.len()).map(|c| {
        let minor: Vec<Vec<i64>> = mx[1..].iter()
            .map(|r| r.iter().enumerate().filter(|(t, _)| *t != c).map(|(_, v)| *v).collect()).collect();
        (if c % 2 == 0 { 1 } else { -1 }) * mx[0][c] * det(&minor)
    }).sum()
}
fn cramer(mx: &Vec<Vec<i64>>, rhs: &[i64]) -> Vec<i64> {   // numerators of m x = rhs
    (0..mx.len()).map(|c| {
        let mut b = mx.clone();
        for r in 0..mx.len() { b[r][c] = rhs[r]; }
        det(&b)
    }).collect()
}
fn divide(num: &Vec<i64>, den: &Vec<i64>) -> Vec<i64> {    // exact division by a monic den
    let mut n = num.clone();
    let mut out = vec![0; num.len() - den.len() + 1];
    for t in (0..out.len()).rev() {
        out[t] = n[t + den.len() - 1];
        for (s, c) in den.iter().enumerate() { n[t + s] -= out[t] * c; }
    }
    assert!(n.iter().all(|&v| v == 0));
    out
}
fn ev(p: &Vec<i64>, x: i64) -> i64 { p.iter().enumerate().map(|(t, c)| c * x.pow(t as u32)).sum() }
fn mobius(mut n: i64) -> i64 {
    let (mut r, mut p) = (1, 2);
    while p * p <= n {
        if n % p == 0 { n /= p; if n % p == 0 { return 0; } r = -r; }
        p += 1;
    }
    if n > 1 { -r } else { r }
}
fn phi_mobius(n: i64, x: i64) -> i64 {                     // road 2: product over d | n
    let (mut top, mut bot) = (1i64, 1i64);
    for d in 1..=n {
        if n % d == 0 {
            let mu = mobius(n / d);
            if mu == 1 { top *= x.pow(d as u32) - 1; }
            if mu == -1 { bot *= x.pow(d as u32) - 1; }
        }
    }
    assert!(top % bot == 0);
    top / bot
}
fn solvable(q: i64, n: u32) -> bool {                       // road 3: brute-force the class equation
    let sizes: Vec<i64> = (1..n).filter(|d| n % d == 0).map(|d| (q.pow(n) - 1) / (q.pow(d) - 1)).collect();
    let goal = (q.pow(n) - q) as usize;
    let mut reach = vec![false; goal + 1];
    reach[0] = true;
    for &s in &sizes { for t in s as usize..=goal { if reach[t - s as usize] { reach[t] = true; } } }
    reach[goal]
}
fn mm(x: Q, y: Q) -> Q {
    [(x[0]*y[0] + x[1]*y[2]) % 2, (x[0]*y[1] + x[1]*y[3]) % 2, (x[2]*y[0] + x[3]*y[2]) % 2, (x[2]*y[1] + x[3]*y[3]) % 2]
}
fn main() {
    let (one, i, j, k): (Q, Q, Q, Q) = ([1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]);
    println!("Part 1: the quaternions H, (a, b, c, d) = a + bi + cj + dk");
    println!("i*j = {}  j*i = {}", f(m(i, j)), f(m(j, i)));
    println!("i*i, j*j, k*k, i*j*k: {} {} {} {}", f(m(i, i)), f(m(j, j)), f(m(k, k)), f(m(m(i, j), k)));
    let (p, r): (Q, Q) = ([1, 2, 3, 4], [1, -1, 1, 1]);
    let (pr, rp) = (m(p, r), m(r, p));
    println!("p = {}  r = {}  p*r = {}  r*p = {}", f(p), f(r), f(pr), f(rp));
    println!("N(p), N(r), N(pr): {} {} {}", norm(p), norm(r), norm(pr));
    println!("p * conj(p) = {}  so p^-1 = conj(p)/30 = {} / 30", f(m(p, conj(p))), f(conj(p)));
    println!("120 (pr)^-1 = conj(pr) = {}  conj(r)*conj(p) = {}  conj(p)*conj(r) = {}",
             f(conj(pr)), f(m(conj(r), conj(p))), f(m(conj(p), conj(r))));
    let cols: Vec<Q> = [one, i, j, k].iter().map(|&e| m(p, e)).collect();   // left-multiplication matrix
    let lm: Vec<Vec<i64>> = (0..4).map(|row| (0..4).map(|c| cols[c][row]).collect()).collect();
    let (dd, num) = (det(&lm), cramer(&lm, &[1, 0, 0, 0]));
    println!("Cramer on the 4 x 4 matrix of p: det = {}  numerators = {:?}", dd, num);
    let pm1 = add(p, [-1, 0, 0, 0]);
    println!("p^2 - 2p + 30 = {}  (p - 1)^2 = {}", f(add(add(m(p, p), sc(-2, p)), [30, 0, 0, 0])), f(m(pm1, pm1)));
    let (w, mut pw, mut twos): (Q, Q, Vec<Q>) = ([1, 1, 1, 1], [1, 0, 0, 0], vec![]);   // u = w/2
    for e in 1..=6u32 {
        pw = m(pw, w);                                       // w^e = 2^e u^e
        let h = 2i64.pow(e - 1);
        assert!(pw.iter().all(|v| v % h == 0));
        twos.push(pw.map(|v| v / h));
    }
    let order = (1..=6).find(|&e| twos[e - 1] == [2, 0, 0, 0]).unwrap();
    println!("2u^m for m = 1..6: {}", twos.iter().map(|&t| f(t)).collect::<Vec<_>>().join(" "));
    println!("N(2u) = {} so N(u) = 1;  order of u = {}", norm(w), order);
    let cyc = add(add(m(w, w), sc(-2, w)), [4, 0, 0, 0]);
    println!("4(u^2 - u + 1) = w^2 - 2w + 4 = {}", f(cyc));
    let roots: [(Q, i64); 5] = [(i, 1), (j, 1), (k, 1), ([0, 2, 2, 1], 3), ([0, 3, 0, 4], 5)];
    let rootok = roots.iter().all(|&(v, t)| m(v, v) == [-t * t, 0, 0, 0]);
    println!("x^2 = -1 for x = i, j, k, (2i + 2j + k)/3, (3i + 4k)/5: {}", yn(rootok));
    let split = mul([1, 0, 1, 0], [1, 0, -1, 0], 1);
    println!("split rule j*j = +1: (1 + j)(1 - j) = {}", f(split));

    println!("Part 2: Wedderburn, n > 1");
    let mut phi: Vec<Vec<i64>> = vec![vec![], vec![-1, 1]];   // coefficients, constant first
    for n in 2..=6usize {
        let mut g = vec![0i64; n + 1];
        g[0] = -1; g[n] = 1;                                  // x^n - 1
        for d in 1..n { if n % d == 0 { g = divide(&g, &phi[d]); } }
        phi.push(g);
    }
    for n in 2..=6 { println!("Phi_{} coefficients, constant first: {:?}", n, phi[n]); }
    for q in [2i64, 3, 4, 5, 7, 8, 9] {
        let vals: Vec<i64> = (2..=6).map(|n| ev(&phi[n], q)).collect();
        assert!(vals == (2..=6).map(|n| phi_mobius(n, q)).collect::<Vec<i64>>());
        let divs: Vec<usize> = (2..=6).filter(|&n| (q - 1) % vals[n - 2] == 0).collect();
        let found: Vec<usize> = (2..=6).filter(|&n| solvable(q, n as u32)).collect();
        assert!(vals.iter().all(|&v| v > q - 1) && divs.is_empty() && found.is_empty());
        println!("q = {}: Phi_2..Phi_6 at q = {:?}; q - 1 = {}; Phi_n(q) divides q - 1 for n = {:?}; class equation solvable for n = {:?}",
                 q, vals, q - 1, divs, found);
    }
    println!("q = 2, n = 2: {} = {} + {}m leaves {} for classes of {}; solvable: {}",
             2i64.pow(2) - 1, 2 - 1, (2i64.pow(2) - 1) / (2 - 1), 2i64.pow(2) - 2,
             (2i64.pow(2) - 1) / (2 - 1), yn(solvable(2, 2)));

    println!("Part 3: finite rings that are not division rings");
    let all = |b: i64| -> Vec<Q> {
        let mut v = vec![];
        for a in 0..b { for c in 0..b { for d in 0..b { for e in 0..b { v.push([a, c, d, e]); } } } }
        v
    };
    let f3 = all(3);
    let md3 = |x: Q| x.map(|v| v.rem_euclid(3));
    let z = f3.iter().filter(|&&x| x != [0; 4] && norm(x) % 3 == 0).count();
    let units = f3.iter().filter(|&&x| f3.iter().any(|&y| md3(m(x, y)) == one)).count();
    println!("H mod 3: {} elements; nonzero elements of norm 0: {}  units by search: {}  (1 + i + j)(1 - i - j) mod 3 = {}",
             f3.len(), z, units, f(md3(m([1, 1, 1, 0], [1, 2, 2, 0]))));
    let mt = all(2);
    let inv = mt.iter().filter(|&&x| mt.iter().any(|&y| mm(x, y) == [1, 0, 0, 1])).count();
    let odd = mt.iter().filter(|&&x| (x[0] * x[3] - x[1] * x[2]).rem_euclid(2) == 1).count();
    let clash = mt.iter().map(|&x| mt.iter().filter(|&&y| mm(x, y) != mm(y, x)).count()).sum::<usize>();
    println!("2 x 2 matrices mod 2: 16 elements, units by search: {}  det 1: {}  ordered pairs that do not commute: {}",
             inv, odd, clash);

    assert!(m(i, j) == k && m(j, i) == sc(-1, k) && pr != rp);
    assert!(m(conj(r), conj(p)) == conj(pr) && conj(pr) != m(conj(p), conj(r)));
    assert!(norm(pr) == norm(p) * norm(r) && m(p, conj(p)) == [norm(p), 0, 0, 0]);
    assert!(dd == norm(p).pow(2) && num == conj(p).iter().map(|v| 30 * v).collect::<Vec<i64>>());
    assert!(order == 6 && cyc == [0, 0, 0, 0]);
    assert!(rootok);
    assert!(split == [0, 0, 0, 0] && units == 81 - 1 - z && units == 48);
    assert!(inv == odd && odd == 6 && clash > 0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Part 1: the quaternions H, (a, b, c, d) = a + bi + cj + dk
i*j = (0, 0, 0, 1)  j*i = (0, 0, 0, -1)
i*i, j*j, k*k, i*j*k: (-1, 0, 0, 0) (-1, 0, 0, 0) (-1, 0, 0, 0) (-1, 0, 0, 0)
p = (1, 2, 3, 4)  r = (1, -1, 1, 1)  p*r = (-4, 0, -2, 10)  r*p = (-4, 2, 10, 0)
N(p), N(r), N(pr): 30 4 120
p * conj(p) = (30, 0, 0, 0)  so p^-1 = conj(p)/30 = (1, -2, -3, -4) / 30
120 (pr)^-1 = conj(pr) = (-4, 0, 2, -10)  conj(r)*conj(p) = (-4, 0, 2, -10)  conj(p)*conj(r) = (-4, -2, -10, 0)
Cramer on the 4 x 4 matrix of p: det = 900  numerators = [30, -60, -90, -120]
p^2 - 2p + 30 = (0, 0, 0, 0)  (p - 1)^2 = (-29, 0, 0, 0)
2u^m for m = 1..6: (1, 1, 1, 1) (-1, 1, 1, 1) (-2, 0, 0, 0) (-1, -1, -1, -1) (1, -1, -1, -1) (2, 0, 0, 0)
N(2u) = 4 so N(u) = 1;  order of u = 6
4(u^2 - u + 1) = w^2 - 2w + 4 = (0, 0, 0, 0)
x^2 = -1 for x = i, j, k, (2i + 2j + k)/3, (3i + 4k)/5: yes
split rule j*j = +1: (1 + j)(1 - j) = (0, 0, 0, 0)
Part 2: Wedderburn, n > 1
Phi_2 coefficients, constant first: [1, 1]
Phi_3 coefficients, constant first: [1, 1, 1]
Phi_4 coefficients, constant first: [1, 0, 1]
Phi_5 coefficients, constant first: [1, 1, 1, 1, 1]
Phi_6 coefficients, constant first: [1, -1, 1]
q = 2: Phi_2..Phi_6 at q = [3, 7, 5, 31, 3]; q - 1 = 1; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 3: Phi_2..Phi_6 at q = [4, 13, 10, 121, 7]; q - 1 = 2; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 4: Phi_2..Phi_6 at q = [5, 21, 17, 341, 13]; q - 1 = 3; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 5: Phi_2..Phi_6 at q = [6, 31, 26, 781, 21]; q - 1 = 4; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 7: Phi_2..Phi_6 at q = [8, 57, 50, 2801, 43]; q - 1 = 6; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 8: Phi_2..Phi_6 at q = [9, 73, 65, 4681, 57]; q - 1 = 7; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 9: Phi_2..Phi_6 at q = [10, 91, 82, 7381, 73]; q - 1 = 8; Phi_n(q) divides q - 1 for n = []; class equation solvable for n = []
q = 2, n = 2: 3 = 1 + 3m leaves 2 for classes of 3; solvable: no
Part 3: finite rings that are not division rings
H mod 3: 81 elements; nonzero elements of norm 0: 32  units by search: 48  (1 + i + j)(1 - i - j) mod 3 = (0, 0, 0, 0)
2 x 2 matrices mod 2: 16 elements, units by search: 6  det 1: 6  ordered pairs that do not commute: 168
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves both theorems in full: every finite division ring, and every division ring of finite dimension over the reals.

- Take a finite division ring. Then any two of its elements commute, so it is a field.
- Take a division ring with $`\mathbb{R}`$ in its centre and finite dimension over $`\mathbb{R}`$. Then it is $`\mathbb{R}`$, $`\mathbb{C}`$ or $`\mathbb{H}`$, with sums, products and real multiples all matching.
- Suppose $`n > 1`$ and $`q \ge 2`$. Then $`\Phi_n(q)`$ does not divide $`q - 1`$.
- Take $`q = 2`$ and $`n = 2`$. Then $`\Phi_2(2) = 3`$, and $`3 = 1 + 3m`$ has no whole-number solution $`m`$.
- In $`\mathbb{H}`$, $`ij = k`$ and $`ji = -k`$.
- Take $`p = 1 + 2i + 3j + 4k`$ and $`r = 1 - i + j + k`$. Then $`pr = -4 - 2j + 10k`$ and $`rp = -4 + 2i + 10j`$.
- Take the same $`p`$ and $`r`$. Then $`N(p) = 30`$, $`N(pr) = 120`$ and $`p \bar p = 30`$.
- The same $`p`$ solves $`p^2 - 2p + 30 = 0`$.
- Take $`u = (1 + i + j + k)/2`$. Then $`u^3 = -1`$ and $`u^6 = 1`$ but $`u^2 \ne 1`$, so $`u`$ has order 6.
- Use the quaternion rules mod 3. Then $`(1 + i + j)(1 - i - j) = 0`$, a product of nonzero elements.

The Python and Rust checks keep the cyclotomic tables, the brute-force class equation, Cramer's rule and the counts of 48 units and 168 pairs.

```lean
-- Division rings: every finite division ring is commutative, every finite-dimensional real division algebra is R, C or the quaternions, and Phi_n(q) never divides q - 1 when n > 1.
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.SmallDegreeVieta
import Mathlib.Algebra.QuaternionBasis

open Quaternion Polynomial

section Frob
variable {D : Type*} [DivisionRing D] [Algebra ℝ D] [FiniteDimensional ℝ D]

theorem frob_quad (y : D) : ∃ a b : ℝ, y * y = a • y + b • (1 : D) := by
  have hint : IsIntegral ℝ y := Algebra.IsIntegral.isIntegral y
  have hirr := minpoly.irreducible hint
  have hq := Polynomial.eq_quadratic_of_degree_le_two hirr.degree_le_two
  have hpos := minpoly.natDegree_pos hint
  have h0 := minpoly.aeval ℝ y
  set p := minpoly ℝ y
  rw [hq] at h0
  simp only [map_add, map_mul, aeval_C, aeval_X, aeval_X_pow, Algebra.algebraMap_eq_smul_one,
    smul_mul_assoc, one_mul] at h0
  by_cases h2 : p.coeff 2 = 0
  · have h1 : p.coeff 1 ≠ 0 := by
      intro h1
      rw [hq, h1, h2] at hpos
      simp at hpos
    rw [h2, zero_smul, zero_add] at h0
    have hy : y = (-(p.coeff 0 / p.coeff 1)) • (1 : D) := by
      have : y = (p.coeff 1)⁻¹ • ((p.coeff 1) • y) := by rw [smul_smul, inv_mul_cancel₀ h1, one_smul]
      rw [this, eq_neg_of_add_eq_zero_left h0, smul_neg, smul_smul, neg_smul, div_eq_inv_mul]
    refine ⟨-(p.coeff 0 / p.coeff 1), 0, ?_⟩
    conv_lhs => rw [hy]
    rw [smul_mul_assoc, one_mul, zero_smul, add_zero, ← hy]
  · refine ⟨-(p.coeff 1 / p.coeff 2), -(p.coeff 0 / p.coeff 2), ?_⟩
    have : y * y = (p.coeff 2)⁻¹ • ((p.coeff 2) • y ^ 2) := by
      rw [smul_smul, inv_mul_cancel₀ h2, one_smul, pow_two]
    rw [this]
    linear_combination (norm := module) (p.coeff 2)⁻¹ • h0

omit [FiniteDimensional ℝ D] in
theorem frob_sqrt (w : D) (c : ℝ) (h : w * w = c • (1 : D)) (hc : 0 ≤ c) :
    ∃ t : ℝ, w = t • (1 : D) := by
  have hs : Real.sqrt c * Real.sqrt c = c := Real.mul_self_sqrt hc
  have : (w - Real.sqrt c • (1 : D)) * (w + Real.sqrt c • (1 : D)) = 0 := by
    simp only [mul_add, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    linear_combination (norm := module) h - hs • (1 : D)
  rcases mul_eq_zero.1 this with h1 | h1
  · exact ⟨Real.sqrt c, sub_eq_zero.1 h1⟩
  · exact ⟨-Real.sqrt c, by rw [neg_smul]; exact eq_neg_of_add_eq_zero_left h1⟩

omit [FiniteDimensional ℝ D] in
theorem frob_neg (w : D) (c : ℝ) (h : w * w = c • (1 : D)) (hc : c < 0) :
    ((Real.sqrt (-c))⁻¹ • w) * ((Real.sqrt (-c))⁻¹ • w) = -1 := by
  have hs : Real.sqrt (-c) * Real.sqrt (-c) = -c := Real.mul_self_sqrt (by linarith)
  have hs0 : Real.sqrt (-c) ≠ 0 := by
    intro h0; rw [h0] at hs; linarith
  rw [smul_mul_assoc, mul_smul_comm, smul_smul, h, smul_smul]
  have : (Real.sqrt (-c))⁻¹ * (Real.sqrt (-c))⁻¹ * c = -1 := by
    rw [← mul_inv, hs]; field_simp [hc.ne]
  rw [this, neg_one_smul]


theorem frob_quad' (y : D) : (∃ t : ℝ, y = t • (1 : D)) ∨
    ∃ r s : ℝ, s ≠ 0 ∧ (s • (y - r • (1 : D))) * (s • (y - r • (1 : D))) = -1 := by
  obtain ⟨a, b, h⟩ := frob_quad y
  have hw : (y - (a / 2) • (1 : D)) * (y - (a / 2) • (1 : D)) = (b + a ^ 2 / 4) • (1 : D) := by
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    linear_combination (norm := module) h
  rcases le_or_gt 0 (b + a ^ 2 / 4) with hc | hc
  · obtain ⟨t, ht⟩ := frob_sqrt _ _ hw hc
    left
    exact ⟨t + a / 2, by rw [add_smul, ← ht]; abel⟩
  · right
    refine ⟨a / 2, (Real.sqrt (-(b + a ^ 2 / 4)))⁻¹, ?_, frob_neg _ _ hw hc⟩
    have : 0 < Real.sqrt (-(b + a ^ 2 / 4)) := Real.sqrt_pos.2 (by linarith)
    exact inv_ne_zero this.ne'

theorem frob_comm (i : D) (hi : i * i = -1) (y : D) (hy : y * i = i * y) :
    ∃ p q : ℝ, y = p • (1 : D) + q • i := by
  rcases frob_quad' y with ⟨t, ht⟩ | ⟨r, s, hs, hj⟩
  · exact ⟨t, 0, by rw [ht, zero_smul, add_zero]⟩
  · set j := s • (y - r • (1 : D)) with hjdef
    have hji : j * i = i * j := by
      simp only [hjdef, smul_mul_assoc, mul_smul_comm, sub_mul, mul_sub, one_mul, mul_one, hy]
    have h0 : (j - i) * (j + i) = 0 := by
      simp only [mul_add, sub_mul, hj, hi, hji]
      abel
    have hyj : y = r • (1 : D) + s⁻¹ • j := by
      rw [hjdef, smul_smul, inv_mul_cancel₀ hs, one_smul]; abel
    rcases mul_eq_zero.1 h0 with h1 | h1
    · exact ⟨r, s⁻¹, by rw [hyj, sub_eq_zero.1 h1]⟩
    · exact ⟨r, -s⁻¹, by rw [hyj, eq_neg_of_add_eq_zero_left h1, smul_neg, neg_smul]⟩

theorem frob_anti (i : D) (hi : i * i = -1) (z : D) (hz : z ≠ 0) (hiz : i * z = -(z * i)) :
    ∃ α : ℝ, α < 0 ∧ z * z = α • (1 : D) := by
  have hi0 : i ≠ 0 := by
    rintro rfl; simp at hi
  have hzi : z * i ≠ 0 := mul_ne_zero hz hi0
  have hc : (z * z) * i = i * (z * z) := by
    calc (z * z) * i = z * (z * i) := mul_assoc _ _ _
      _ = z * (-(i * z)) := by rw [hiz, neg_neg]
      _ = -(z * i) * z := by rw [mul_neg, neg_mul, mul_assoc]
      _ = (i * z) * z := by rw [hiz]
      _ = i * (z * z) := mul_assoc _ _ _
  obtain ⟨p, q, hpq⟩ := frob_comm i hi _ hc
  have hq : q = 0 := by
    have e : z * (z * z) = (z * z) * z := by rw [mul_assoc]
    rw [hpq] at e
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hiz] at e
    have e2 : (2 * q) • (z * i) = 0 := by
      linear_combination (norm := module) e
    rcases smul_eq_zero.1 e2 with h | h
    · linarith
    · exact absurd h hzi
  rw [hq, zero_smul, add_zero] at hpq
  refine ⟨p, ?_, hpq⟩
  by_contra hp
  push Not at hp
  obtain ⟨t, ht⟩ := frob_sqrt z p hpq hp
  apply hzi
  have e : z * i = i * z := by
    rw [ht, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  have e2 : (2 : ℝ) • (z * i) = 0 := by
    linear_combination (norm := module) e + hiz
  rcases smul_eq_zero.1 e2 with h | h
  · norm_num at h
  · exact h

end Frob

#print axioms frob_quad
#print axioms frob_sqrt
#print axioms frob_neg
#print axioms frob_quad'
#print axioms frob_comm
#print axioms frob_anti

/-- Wedderburn's little theorem: in a finite division ring multiplication does not depend on
order, so every finite division ring is a field. -/
theorem finite_division_ring_is_commutative (D : Type*) [DivisionRing D] [Finite D] (a b : D) :
    a * b = b * a := by
  letI := littleWedderburn D
  exact mul_comm a b

/-- Frobenius's theorem: an associative division ring that holds the reals in its centre and has
finite dimension over them is, as a real algebra, the reals, the complex numbers or the
quaternions. -/
theorem real_division_algebra_is_real_complex_or_quaternion (D : Type*) [DivisionRing D]
    [Algebra ℝ D] [FiniteDimensional ℝ D] :
    Nonempty (D ≃ₐ[ℝ] ℝ) ∨ Nonempty (D ≃ₐ[ℝ] ℂ) ∨ Nonempty (D ≃ₐ[ℝ] ℍ[ℝ]) := by
  by_cases hA : ∀ x : D, ∃ t : ℝ, x = t • (1 : D)
  · left
    refine ⟨(AlgEquiv.ofBijective (Algebra.ofId ℝ D) ⟨(algebraMap ℝ D).injective, ?_⟩).symm⟩
    intro x
    obtain ⟨t, ht⟩ := hA x
    exact ⟨t, by rw [ht, Algebra.ofId_apply, Algebra.algebraMap_eq_smul_one]⟩
  push Not at hA
  obtain ⟨x, hx⟩ := hA
  rcases frob_quad' x with ⟨t, ht⟩ | ⟨r, s, -, hi⟩
  · exact absurd ht (hx t)
  obtain ⟨i, hi⟩ : ∃ i : D, i * i = -1 := ⟨_, hi⟩
  clear hx
  right
  by_cases hB : ∀ y : D, y * i = i * y
  · left
    let f := Complex.liftAux i hi
    refine ⟨(AlgEquiv.ofBijective f ⟨f.toRingHom.injective, ?_⟩).symm⟩
    intro y
    obtain ⟨p, q, hpq⟩ := frob_comm i hi y (hB y)
    refine ⟨⟨p, q⟩, ?_⟩
    rw [hpq]
    show Complex.liftAux i hi ⟨p, q⟩ = _
    rw [Complex.liftAux_apply, Algebra.algebraMap_eq_smul_one]
  · right
    push Not at hB
    obtain ⟨y, hy⟩ := hB
    obtain ⟨z, hzdef⟩ : ∃ z : D, z = y + i * y * i := ⟨_, rfl⟩
    have hiz : i * z = -(z * i) := by
      have e1 : i * z = i * y + (i * i) * y * i := by rw [hzdef]; noncomm_ring
      have e2 : z * i = y * i + i * y * (i * i) := by rw [hzdef]; noncomm_ring
      rw [e1, e2, hi]; noncomm_ring
    have hz : z ≠ 0 := by
      intro h0
      apply hy
      have e1 : i * z = i * y + (i * i) * y * i := by rw [hzdef]; noncomm_ring
      rw [h0, hi] at e1
      have : i * y + -1 * y * i = 0 := by rw [← e1, mul_zero]
      rw [neg_one_mul, neg_mul, ← sub_eq_add_neg, sub_eq_zero] at this
      exact this.symm
    obtain ⟨α, hα, hzz⟩ := frob_anti i hi z hz hiz
    obtain ⟨j, hjdef⟩ : ∃ j : D, j = (Real.sqrt (-α))⁻¹ • z := ⟨_, rfl⟩
    have hj : j * j = -1 := by rw [hjdef]; exact frob_neg z α hzz hα
    have hij : i * j = -(j * i) := by
      rw [hjdef, mul_smul_comm, smul_mul_assoc, hiz, smul_neg]
    let B : QuaternionAlgebra.Basis D (-1 : ℝ) 0 (-1) :=
      { i := i, j := j, k := i * j
        i_mul_i := by rw [hi, zero_smul, add_zero, neg_one_smul]
        j_mul_j := by rw [hj, neg_one_smul]
        i_mul_j := rfl
        j_mul_i := by rw [zero_smul, zero_sub, hij, neg_neg] }
    let f : ℍ[ℝ] →ₐ[ℝ] D := B.liftHom
    refine ⟨(AlgEquiv.ofBijective f ⟨f.toRingHom.injective, ?_⟩).symm⟩
    intro w
    have hu : (w - i * w * i) * i = i * (w - i * w * i) := by
      have e1 : (w - i * w * i) * i = w * i - i * w * (i * i) := by noncomm_ring
      have e2 : i * (w - i * w * i) = i * w - (i * i) * w * i := by noncomm_ring
      rw [e1, e2, hi]; noncomm_ring
    obtain ⟨p, q, hpq⟩ := frob_comm i hi _ hu
    have hv : ((w + i * w * i) * j) * i = i * ((w + i * w * i) * j) := by
      have hiv : i * (w + i * w * i) = -((w + i * w * i) * i) := by
        have e1 : (w + i * w * i) * i = w * i + i * w * (i * i) := by noncomm_ring
        have e2 : i * (w + i * w * i) = i * w + (i * i) * w * i := by noncomm_ring
        rw [e1, e2, hi]; noncomm_ring
      have hji : j * i = -(i * j) := by rw [hij, neg_neg]
      rw [mul_assoc, hji, mul_neg, ← mul_assoc, ← neg_mul, ← hiv, mul_assoc]
    obtain ⟨m, n, hmn⟩ := frob_comm i hi _ hv
    have hv' : w + i * w * i = -(m • j + n • (i * j)) := by
      have : (w + i * w * i) * j * j = (m • (1 : D) + n • i) * j := by rw [hmn]
      rw [mul_assoc, hj, mul_neg_one, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul] at this
      rw [← this, neg_neg]
    refine ⟨⟨p / 2, q / 2, -m / 2, -n / 2⟩, ?_⟩
    show B.lift _ = w
    simp only [QuaternionAlgebra.Basis.lift, Algebra.algebraMap_eq_smul_one]
    show (p / 2) • (1 : D) + (q / 2) • i + (-m / 2) • j + (-n / 2) • (i * j) = w
    linear_combination (norm := module) (-(1 / 2) : ℝ) • hpq + (-(1 / 2) : ℝ) • hv'

/-- The cyclotomic estimate behind Wedderburn: for n > 1 and a centre of q ≥ 2 elements, the
whole number Phi_n(q) does not divide q - 1. -/
theorem cyclotomic_eval_not_dvd_sub_one (n q : ℕ) (hn : 1 < n) (hq : 2 ≤ q) :
    ¬ ((cyclotomic n ℤ).eval (q : ℤ) ∣ (q : ℤ) - 1) := by
  intro h
  have hlt := sub_one_lt_natAbs_cyclotomic_eval hn (by omega : q ≠ 1)
  have h2 := Int.natAbs_dvd_natAbs.2 h
  have h3 : ((q : ℤ) - 1).natAbs = q - 1 := by omega
  rw [h3] at h2
  have := Nat.le_of_dvd (by omega) h2
  omega

-- q = 2, n = 2: Phi_2(2) = 3, which does not divide q - 1 = 1.
example : (cyclotomic 2 ℤ).eval 2 = 3 := by norm_num [cyclotomic_two]
example : ¬ ((3 : ℤ) ∣ 1) := by decide
-- The class equation 3 = 1 + 3m has no whole-number solution m: 3 - 1 = 2 is not a multiple of 3.
example : ¬ ((3 : ℕ) ∣ (2 ^ 2 - 1) - (2 - 1)) := by decide
-- In H: ij = k and ji = -k.
example : (⟨0, 1, 0, 0⟩ : ℍ[ℤ]) * ⟨0, 0, 1, 0⟩ = ⟨0, 0, 0, 1⟩ := by ext <;> norm_num
example : (⟨0, 0, 1, 0⟩ : ℍ[ℤ]) * ⟨0, 1, 0, 0⟩ = ⟨0, 0, 0, -1⟩ := by ext <;> norm_num
-- p = 1 + 2i + 3j + 4k and r = 1 - i + j + k: pr = -4 - 2j + 10k, rp = -4 + 2i + 10j.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) * ⟨1, -1, 1, 1⟩ = ⟨-4, 0, -2, 10⟩ := by ext <;> norm_num
example : (⟨1, -1, 1, 1⟩ : ℍ[ℤ]) * ⟨1, 2, 3, 4⟩ = ⟨-4, 2, 10, 0⟩ := by ext <;> norm_num
-- N(p) = 30, N(r) = 4, N(pr) = 120.
example : normSq (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) = 30 := by norm_num [normSq_def']
example : normSq (⟨-4, 0, -2, 10⟩ : ℍ[ℤ]) = 120 := by norm_num [normSq_def']
-- p times its conjugate is 30, so p⁻¹ = (1 - 2i - 3j - 4k)/30.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) * star ⟨1, 2, 3, 4⟩ = 30 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat,
    QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
-- p solves x^2 - 2x + 30 = 0.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) ^ 2 - 2 * ⟨1, 2, 3, 4⟩ + 30 = 0 := by
  ext <;> norm_num [pow_two, QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat,
    QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
-- u = (1 + i + j + k)/2: u^3 = -1 and u^6 = 1, while u^2 ≠ 1, so u has order 6.
example : (⟨1/2, 1/2, 1/2, 1/2⟩ : ℍ[ℚ]) ^ 3 = -1 := by ext <;> norm_num [pow_succ]
example : (⟨1/2, 1/2, 1/2, 1/2⟩ : ℍ[ℚ]) ^ 6 = 1 := by ext <;> norm_num [pow_succ]
example : (⟨1/2, 1/2, 1/2, 1/2⟩ : ℍ[ℚ]) ^ 2 ≠ 1 := by
  intro h; have := congrArg QuaternionAlgebra.re h; norm_num [pow_succ] at this
-- What breaks: mod 3, (1 + i + j)(1 - i - j) = 0.
example : (⟨1, 1, 1, 0⟩ : ℍ[ZMod 3]) * ⟨1, -1, -1, 0⟩ = 0 := by ext <;> decide

#print axioms finite_division_ring_is_commutative
#print axioms real_division_algebra_is_real_complex_or_quaternion
#print axioms cyclotomic_eval_not_dvd_sub_one
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'frob_quad' depends on axioms: [propext, Classical.choice, Quot.sound]
'frob_sqrt' depends on axioms: [propext, Classical.choice, Quot.sound]
'frob_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'frob_quad'' depends on axioms: [propext, Classical.choice, Quot.sound]
'frob_comm' depends on axioms: [propext, Classical.choice, Quot.sound]
'frob_anti' depends on axioms: [propext, Classical.choice, Quot.sound]
'finite_division_ring_is_commutative' depends on axioms: [propext, Classical.choice, Quot.sound]
'real_division_algebra_is_real_complex_or_quaternion' depends on axioms: [propext, Classical.choice, Quot.sound]
'cyclotomic_eval_not_dvd_sub_one' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the card's numbers, so expect one to stop the program.
> - **A different p.** Set `p` to `(1, 1, 1, 0)`. Guess first: the norm is 3 and the Cramer determinant is 9. The reciprocal is still conjugate over norm, but the assert pinned to 30 stops the run.
> - **Square j to +1 everywhere.** Change the default `s=-1` in `mul` to `s=1`. Guess first: $`i j`$ is still $`k`$, but $`k^2`$ turns to +1 and many asserts fail; the ring now has zero divisors.
> - **Let a class sit inside the centre.** In `solvable`, change `range(1, n)` to `range(1, n + 1)`, allowing classes of size 1 outside the centre. Guess first: every class equation becomes solvable, and the assert stops it.

---

## The usual mistake

> [!warning]
> **Reading Wedderburn as "every finite ring commutes".** The theorem needs every nonzero element to have a reciprocal. The 2 × 2 matrices mod 2 are a finite ring with 168 ordered pairs that do not commute; only 6 of the 16 matrices have reciprocals.
>
> - **A quadratic has at most two roots.** True in a field, false here: $`i`$, $`j`$, $`k`$, $`(2i + 2j + k)/3`$ and $`(3i + 4k)/5`$ all square to −1, and so does every pure quaternion of norm 1.
> - **$`(pr)^{-1} = p^{-1} r^{-1}`$.** The order reverses. The wrong order gives $`120\,p^{-1}r^{-1} = -4 - 2i - 10j`$; the right one gives $`-4 + 2j - 10k`$.
> - **Quaternions mod a prime are a finite division ring.** Mod 3, 32 nonzero elements have norm 0, and $`(1 + i + j)(1 - i - j) = 0`$. Only 48 of the 81 have reciprocals, as Wedderburn demands.
> - **Frobenius forbids every larger real number system.** It forbids associative ones only; the octonions divide but are not associative.

---

## Where you meet it in real life

- **Rotations in graphics, robotics and spacecraft.** A turn in space is stored as a quaternion of norm 1; its conjugate undoes it. A later card, Rotation group, builds the turns.
- **Finite geometry.** A finite plane in which Desargues' theorem holds takes coordinates from a finite division ring ([Desargues and Pappus](../../05-Geometry%20and%20trig/05-Vectors%20in%20Space/06-desargues-and-pappus.md)). Wedderburn makes that ring a field, so Pappus' theorem holds in every such plane.
- **Algebra over finite fields.** With Artin-Wedderburn, every finite semisimple ring is a product of matrix rings over finite fields, with no noncommutative division ring among the blocks. Group algebras over a finite field, used to build group codes, split this way when the field's prime does not divide the group's size.
- **Quantum physics.** The symmetries of a quantum system come in three kinds, real, complex and quaternionic, because Frobenius's list has three entries.

> **Say it back**
> A division ring is a ring where every nonzero element has a reciprocal, though multiplication may depend on order. In a finite one, sorting the nonzero elements into look-alike classes makes the cyclotomic number $`\Phi_n(q)`$ divide $`q - 1`$, which it is too big to do, so the ring is a field. Over the reals, each element is a real part plus a pure part, and the pure parts carry a dot product in which right angles mean anticommuting. Three such directions fit and a fourth does not, so only $`\mathbb{R}`$, $`\mathbb{C}`$ and $`\mathbb{H}`$ occur. In $`\mathbb{H}`$, $`ij = k = -ji`$, and $`(1 + i + j + k)/2`$ has norm 1 and order 6.

---

## What this builds on

- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): the blocks of matrices over division rings whose possible entries this card lists.
- [Conjugacy and the class equation](../../03-Algebra/08-Groups/10-conjugacy-and-the-class-equation.md): the count of a finite group by its centre and its classes of look-alikes.
- [Fields](../../03-Algebra/09-Rings%20and%20Fields/02-fields.md): the commutative case, and the name for what Wedderburn proves.
- [Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md): why the centre has a prime-power number of elements.
- [Cyclotomic fields](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/08-cyclotomic-extensions-and-roots-of-unity.md): $`\Phi_n`$ and the factorisation of $`x^n - 1`$ that Step 4 uses.

## Where this goes next

- [Morita equivalence](05-morita-equivalence.md): rings with the same modules, such as $`M_2(\mathbb{Q})`$ and $`\mathbb{Q}`$, so a division ring stands for every matrix ring over it.
- [Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md): division rings over $`\mathbb{Q}`$ and other fields, sorted into a group; over $`\mathbb{R}`$ that group has two members, $`\mathbb{R}`$ and $`\mathbb{H}`$.
- [Rotation group](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/04-rotations-so3-and-quaternions.md): unit quaternions as turns in space.
- [Octonions](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/06-octonions-and-alternative-algebras.md): what division looks like once associativity is dropped.
- [Hurwitz's theorem](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/07-hurwitz-theorem-normed-division-algebras.md): the real algebras whose norm multiplies, associative or not.
- [Kaplansky's and Posner's theorems](15-kaplansky-and-posner-theorems-for-pi-rings.md): a primitive ring with a polynomial identity of degree d is a central simple algebra of dimension at most (d/2)^2 over its centre, and a prime PI ring has one as its ring of fractions.
- [Near-rings](19-near-rings-and-near-fields.md): the maps of a group to itself under pointwise addition and composition keep only one distributive law, and the near-field of order 9 has the quaternion group Q8 as its group of units.
- [Ore extensions](../13-Ring%20Constructions/01-ore-extensions-and-skew-polynomial-rings.md): polynomials whose variable moves past coefficients by a twist, x r = sigma(r) x + delta(r), which keep degree, domains and the Noetherian property.
- [Rings with involution](../13-Ring%20Constructions/05-rings-with-involution.md): an order-reversing map with (ab)* = b* a* and a** = a, as transpose on matrices and conjugation on quaternions, and the two kinds of involution on a central simple algebra.
- [Quaternion algebras over Q](../13-Ring%20Constructions/10-quaternion-algebras-over-the-rationals.md): each one is told apart by the finite, even set of places where it stays a division algebra, read off from Hilbert symbols.

Left open: over $`\mathbb{Q}`$, where neither theorem applies, which division rings exist and how are they told apart?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Maclagan-Wedderburn, J. H. "A theorem on finite algebras." *Transactions of the American Mathematical Society* 6, no. 3 (1905): 349–352. [doi:10.1090/S0002-9947-1905-1500717-7](https://doi.org/10.1090/S0002-9947-1905-1500717-7). The original statement that a finite division ring is a field.
- Witt, E. "Über die Kommutativität endlicher Schiefkörper." *Abhandlungen aus dem Mathematischen Seminar der Universität Hamburg* 8 (1931): 413. [doi:10.1007/BF02941019](https://doi.org/10.1007/BF02941019). The one-page proof by the class equation and cyclotomic polynomials used here.
- Palais, R. S. "The Classification of Real Division Algebras." *The American Mathematical Monthly* 75, no. 4 (1968): 366–368. [doi:10.2307/2313414](https://doi.org/10.2307/2313414). The proof of Frobenius's theorem through pure elements and a dot product.
- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Graduate Texts in Mathematics 131. Springer, 2001. [Publisher page](https://doi.org/10.1007/978-1-4419-8616-0). Division rings in chapter 5, with both theorems.
- Ebbinghaus, H.-D., et al. *Numbers*. Graduate Texts in Mathematics 123. Springer, 1991. [Publisher page](https://doi.org/10.1007/978-1-4612-1005-4). The quaternions and the place of Frobenius's theorem among the number systems.
