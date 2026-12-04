# Ore extensions: polynomials whose variable moves past coefficients by a twist, x r = sigma(r) x + delta(r), which keep degree, domains and the Noetherian property

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Ore extensions

---

## General Overview

Flight software on a spacecraft stores its orientation as a **quaternion**: a number $`a + bi + cj + dk`$ with four rational or real parts. Quaternions multiply by the rules $`i^2 = j^2 = k^2 = ijk = -1`$, and the order matters: $`ij = k`$ but $`ji = -k`$. A quarter turn about the vertical axis sends the direction $`(2, 1, 5)`$ to $`(-1, 2, 5)`$, and the software does it with two quaternion products and one division.

That whole multiplication table comes from one rule. Start with the complex numbers $`\mathbb{C}`$ and add a new letter $`x`$. Let $`x`$ commute with real numbers, but let it flip $`i`$ as it passes: $`x i = -i x`$. Every product of complex numbers and $`x`$ then tidies into a polynomial $`a_0 + a_1 x + a_2 x^2 + \cdots`$ with complex coefficients on the left. Finally declare $`x^2 = -1`$. What remains is the quaternions, with $`j = x`$ and $`k = ix`$.

A polynomial ring whose variable passes coefficients by a fixed twist is an **Ore extension**. The twist has two parts: a ring map $`\sigma`$ (sigma) that changes the coefficient, and a correction $`\delta`$ (delta) that adds a lower term. The same recipe builds the **quantum plane**, where $`xy = 2yx`$, and the **Weyl algebra** of differential operators, where $`dx = xd + 1`$. In each case the new ring keeps three good habits of ordinary polynomials: unique normal form, degrees that add, and finitely generated left ideals.

**An Ore extension is a polynomial ring in which the variable moves past each coefficient by the rule $`x r = \sigma(r) x + \delta(r)`$; this rule is consistent exactly when $`\sigma`$ is a ring map and $`\delta`$ obeys a twisted product rule, degrees then add when the coefficients form a domain and $`\sigma`$ is one-to-one, and the ring is left Noetherian when the coefficients are and $`\sigma`$ is invertible.**

**What kind of fact this is:** the Ore extension is a definition; its existence, the degree formula and the skew Hilbert basis theorem are theorems, proved on this card in Why it works.

### The picture: one rule, three rings

```mermaid
flowchart LR
    R["coefficient ring R<br/>with a twist sigma, delta"] --> S["Ore extension R[x; sigma, delta]<br/>rule: x r = sigma(r) x + delta(r)"]
    S --> C["C[x; conj]<br/>x i = -i x"]
    C -->|"set x^2 = -1"| H["quaternions<br/>j = x, k = ix"]
    S --> QP["quantum plane Q[y][x; sigma]<br/>x y = 2 y x"]
    S --> W["Weyl algebra Q[x][d; id, d/dx]<br/>d x = x d + 1"]
    S --> P["kept: normal form, degree,<br/>domain, left Noetherian"]
```

Each arrow from the Ore extension is one choice of the twist. The quaternions are a quotient of the first choice, not an Ore extension themselves.

---

## The formula

Notation first, in words.

- $`R`$ is a ring with 1, in which $`ab`$ and $`ba`$ may differ ([Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md)).
- $`\sigma : R \to R`$ is a **ring endomorphism**: a map that respects sums and products and sends 1 to 1.
- $`\delta : R \to R`$ is a **$`\sigma`$-derivation**: it respects sums and obeys the twisted product rule below.
- $`R[x; \sigma, \delta]`$ is the Ore extension. Its elements are polynomials $`f = a_m x^m + \cdots + a_1 x + a_0`$ with the coefficients $`a_k`$ written on the left. When $`\delta = 0`$ it is written $`R[x; \sigma]`$ and called a **skew polynomial ring**.

The one rule:

```math
x\, r = \sigma(r)\, x + \delta(r) \qquad \text{for every } r \in R
```

**Read it aloud:** moving x to the right of a coefficient r changes r into sigma of r and leaves behind one extra term, delta of r, with no x at all.

The rule is only consistent when $`\delta`$ satisfies the twisted product rule:

```math
\delta(rs) = \sigma(r)\, \delta(s) + \delta(r)\, s
```

**Read it aloud:** delta of a product is sigma of the first factor times delta of the second, plus delta of the first times the second unchanged.

With $`\sigma`$ the identity this is the ordinary product rule of calculus. With $`\delta = 0`$ it holds for free.

Two theorems say which properties survive. The **degree** of $`f`$, written $`\deg f`$, is its highest power of $`x`$ with a nonzero coefficient, and that coefficient is the **leading coefficient**.

```math
(a_m x^m + \cdots)(b_n x^n + \cdots) = a_m\, \sigma^m(b_n)\, x^{m+n} + (\text{lower powers of } x)
```

**Read it aloud:** the top term of a product is the first leading coefficient times sigma applied m times to the second, on x to the power m plus n.

If $`R`$ is a **domain** (no two nonzero elements multiply to 0) and $`\sigma`$ is one-to-one, that top coefficient is never 0. So $`\deg(fg) = \deg f + \deg g`$, and $`R[x; \sigma, \delta]`$ is again a domain.

The **skew Hilbert basis theorem**:

```math
R \text{ left Noetherian and } \sigma \text{ an automorphism} \;\Longrightarrow\; R[x; \sigma, \delta] \text{ left Noetherian}
```

**Read it aloud:** if every left ideal of R has a finite list of generators and sigma can be undone, then every left ideal of the Ore extension has a finite list of generators too.

A **left ideal** is a set closed under sums and under multiplication on the left by any ring element. **Left Noetherian** means every left ideal is finitely generated, or equivalently every growing chain of left ideals stops ([Noetherian rings without commutativity](../12-Noncommutative%20Rings/11-noetherian-rings-and-hopkins-levitzki.md)). An **automorphism** is a ring endomorphism with an inverse.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$ | the coefficient ring | $`\mathbb{C}`$; later $`\mathbb{Q}[y]`$, $`\mathbb{Q}[x]`$ and $`\mathbb{Q}[t]`$ | — |
| $`x`$; $`y`$, $`d`$ | the new variable; in the quantum plane $`y`$ is the coefficient letter, in the Weyl algebra $`d`$ is the new variable | $`x`$ is the quaternion $`j`$ | — |
| $`\sigma`$, $`\sigma^m`$, $`\sigma^{-1}`$ | how a coefficient changes when x passes it; that change m times; its undoing | complex conjugation, $`\sigma(i) = -i`$; $`y \mapsto 2y`$ | a bigger scaling, bigger factors on reordering |
| $`\delta`$ | the lower term left behind | 0; in the Weyl algebra, $`d/dx`$ | more debris at each pass of x |
| $`S = R[x; \sigma, \delta]`$ | the Ore extension | $`\mathbb{C}[x; \sigma]`$ | — |
| $`\deg f`$, $`a_m`$, $`b_n`$ | the highest power of x in f; the leading coefficients | degree 1; $`3 + 4i`$ and $`1 - 3i`$ | the product's degree is the sum |
| $`p`$, $`q`$ | two quaternions as degree-1 polynomials | $`1 + 2i + 3j + 4k`$, $`2 - i + j - 3k`$ | — |
| $`u`$, $`\bar u`$, $`v`$; $`\bar z`$ | the turn, its conjugate, the direction turned; the complex conjugate of z | $`1 + k`$, $`1 - k`$, $`2i + j + 5k`$ | — |
| $`\mathbb{H}`$, $`i, j, k`$ | the quaternions and their three units | $`j = x`$, $`k = ix`$ | — |
| $`I`$, $`J_n(I)`$, $`N`$ | a left ideal; its right leading coefficients in degree n; where that chain stops | used in Step 4 | a longer chain before it stops |
| $`T`$, $`\varphi`$, $`M`$, $`e_k`$, $`L_r`$, $`X`$ | in Step 2: a target ring and ring map; the model of formal sums, its slots and the maps acting on it | $`T = \mathbb{H}`$, $`x \mapsto j`$ | — |
| $`q_{ij}`$, $`t`$ | the constants of a quantum affine space; the letter of $`\mathbb{Q}[t]`$ in What breaks | all $`q_{ij} = 1`$ gives ordinary polynomials | — |

### When it holds

- **$`\sigma`$ a ring map and $`\delta`$ a $`\sigma`$-derivation.** Take $`\sigma`$ the identity and $`\delta(r) = r`$, which breaks the product rule. Then $`x(t \cdot t) = t^2 x + t^2`$ but $`(xt)t = t^2 x + 2t^2`$: multiplication is no longer associative.
- **$`R`$ a domain and $`\sigma`$ one-to-one, for degrees to add.** With $`\sigma(t) = 0`$ on $`\mathbb{Q}[t]`$, the product $`x t`$ is 0 although neither factor is.
- **$`\sigma`$ an automorphism, for the Noetherian property.** With $`\sigma(t) = t^2`$, which is one-to-one but misses $`t`$, the right ideals (closed under sums and under multiplication on the right) $`x S`$ and $`t x S`$ meet only in 0, and the ring is not right Noetherian: some growing chain of right ideals never stops.
- **Two-sided ideals for quotients.** $`\mathbb{C}[x; \sigma]/(x^2 + 1)`$ is a ring only because $`x^2 + 1`$ commutes with everything, so its multiples form a **two-sided ideal** (closed under multiplication on both sides).

---

## Why it works

### Step 0: the rule pushes every x to the right, and associativity decides the twist

Any word made of coefficients and copies of $`x`$ can be tidied. Find an $`x`$ standing to the left of a coefficient and replace $`x r`$ by $`\sigma(r) x + \delta(r)`$. Each replacement moves one $`x`$ right or deletes it, so the process stops. What is left is $`\sum a_k x^k`$, the **normal form**.

The rule is not free to choose. The product $`x \cdot (rs)`$ can be tidied in two ways, and a ring needs both to agree. That single demand produces both conditions on $`\sigma`$ and $`\delta`$.

### Step 1: associativity forces a ring map and a twisted product rule

Tidy $`x(rs)`$ in one move: $`\sigma(rs) x + \delta(rs)`$.

Tidy $`(xr)s`$ in two moves:

```math
(xr)s = \sigma(r)\, x s + \delta(r)\, s = \sigma(r)\sigma(s)\, x + \sigma(r)\delta(s) + \delta(r)\, s
```

**Read it aloud:** move x past r, then past s, and collect what each move left behind.

Compare the coefficients of $`x`$: $`\sigma(rs) = \sigma(r)\sigma(s)`$. Compare the terms without $`x`$: $`\delta(rs) = \sigma(r)\delta(s) + \delta(r)s`$. Tidying $`x(r + s)`$ the same way forces both maps to respect sums, and $`x \cdot 1 = x`$ forces $`\sigma(1) = 1`$ and $`\delta(1) = 0`$.

So the conditions are **necessary**. The check prints a ring that ignores them: with $`\delta(r) = r`$, the two tidyings of $`x t^2`$ differ by $`t^2`$.

### Step 2: the conditions are enough, by building the ring out of maps

Necessary is half. The other half is that the normal forms, multiplied by the rule, really form a ring. Checking associativity on all triples by hand is long. A model makes it automatic: composition of maps is always associative.

<details>
<summary>Detailed proof: the Ore extension exists, and normal forms are unique</summary>

Let $`M`$ be the set of finite formal sums $`\sum a_k e_k`$ with $`a_k`$ in $`R`$: one slot $`e_k`$ for each power of $`x`$. Define two kinds of additive map on $`M`$.

$`\displaystyle L_r\Big(\sum a_k e_k\Big) = \sum r a_k\, e_k, \qquad X\Big(\sum a_k e_k\Big) = \sum \big(\sigma(a_k)\, e_{k+1} + \delta(a_k)\, e_k\big)`$

The first multiplies every slot by $`r`$ on the left. The second applies the rule to every slot.

Using that $`\sigma`$ is multiplicative and $`\delta`$ obeys the twisted product rule, one line of algebra gives $`X L_r = L_{\sigma(r)} X + L_{\delta(r)}`$. That is the defining rule, now between maps.

The maps $`\sum L_{a_k} X^k`$ are closed under composition, by tidying with this rule, and composition is associative. So they form a ring, and $`r \mapsto L_r`$ is a ring map into it.

Uniqueness: $`X e_0 = e_1`$ because $`\sigma(1) = 1`$ and $`\delta(1) = 0`$, so $`X^k e_0 = e_k`$. Applying $`\sum L_{a_k} X^k`$ to $`e_0`$ gives back $`\sum a_k e_k`$. Two different coefficient lists give two different maps. This ring is $`R[x; \sigma, \delta]`$. The construction follows McConnell and Robson, section 1.2.

</details>

The same model gives the **universal property**. Suppose $`T`$ is any ring, $`\varphi : R \to T`$ is a ring map, and $`y`$ in $`T`$ satisfies $`y\, \varphi(r) = \varphi(\sigma(r))\, y + \varphi(\delta(r))`$ for all $`r`$. Then exactly one ring map $`R[x; \sigma, \delta] \to T`$ extends $`\varphi`$ and sends $`x`$ to $`y`$: send $`\sum a_k x^k`$ to $`\sum \varphi(a_k) y^k`$.

The quaternions are the example. In them $`j z = \bar z j`$ for every complex $`z`$, where $`\bar z`$ is the complex conjugate. So $`x \mapsto j`$ gives a ring map from $`\mathbb{C}[x; \sigma]`$ onto the quaternions $`\mathbb{H}`$. It sends $`x^2 + 1`$ to 0. The quotient by the two-sided ideal generated by $`x^2 + 1`$ has the four basis elements $`1, i, x, ix`$ over the reals, and so does $`\mathbb{H}`$, so a count of dimensions shows the kernel is exactly that ideal. The third unit squares correctly too: $`(ix)(ix) = i(xi)x = i(-i)x^2 = x^2 = -1`$. That proves the overview's claim.

The code's second road is a cheaper model of the same kind. $`R`$ itself becomes a module: coefficients act by multiplication and $`x`$ acts by $`\delta`$, or by $`\sigma`$ when $`\delta = 0`$. Then $`(fg)`$ applied to a test element must equal $`f`$ applied after $`g`$, and it does.

### Step 3: degrees add, so the ring is a domain

By induction on $`m`$, $`x^m b = \sigma^m(b) x^m + (\text{lower powers})`$: each pass of $`x`$ applies $`\sigma`$ once to the top term, and $`\delta`$ only adds lower ones. Multiply leading terms and the product formula above follows.

If $`R`$ is a domain and $`\sigma`$ is one-to-one, then $`\sigma^m(b_n) \neq 0`$ and $`a_m \sigma^m(b_n) \neq 0`$. So the top term survives, degrees add, and two nonzero elements never multiply to 0.

Two consequences come at once.

- The units (invertible elements) of $`R[x; \sigma, \delta]`$ are the units of $`R`$: an inverse would need degree $`-\deg f`$.
- In $`\mathbb{C}[x; \sigma]`$, $`p q`$ has degree $`1 + 1 = 2`$ and leading coefficient $`(3 + 4i)\,\overline{(1 - 3i)} = -9 + 13i`$.

### Step 4: the skew Hilbert basis theorem

The commutative proof reads leading coefficients ([Hilbert's basis theorem](../01-Polynomial%20Systems/08-hilbert-basis-theorem.md)). The twist moves a leading coefficient each time $`x`$ passes it, so the proof first puts coefficients where $`x`$ cannot touch them: on the right.

Because $`\sigma`$ is an automorphism, every element can be rewritten with right coefficients. From Step 3, $`x^n \sigma^{-n}(r) = r x^n + (\text{lower powers})`$, so

```math
r\, x^n = x^n\, \sigma^{-n}(r) + (\text{lower powers of } x)
```

**Read it aloud:** a coefficient on the left of x to the n can be moved to the right, changed by sigma inverse n times, at the cost of lower terms.

Repeat on the lower terms and every $`f`$ of degree $`n`$ becomes $`x^n b + \cdots`$. Call $`b`$ its **right leading coefficient**. For a left ideal $`I`$, let $`J_n(I)`$ be the right leading coefficients of its members of degree $`n`$, together with 0.

1. **Each $`J_n(I)`$ is a left ideal of $`R`$.** Sums are clear. For $`r`$ in $`R`$, the element $`\sigma^n(r) f`$ lies in $`I`$ and equals $`x^n\, r b + \cdots`$, so $`rb`$ is in $`J_n(I)`$.
2. **The chain grows.** $`x f = x^{n+1} b + \cdots`$ lies in $`I`$, so $`J_n(I) \subseteq J_{n+1}(I)`$.
3. **It stops.** $`R`$ is left Noetherian, so $`J_N(I) = J_{N+1}(I) = \cdots`$ for some $`N`$, and each of $`J_0(I), \dots, J_N(I)`$ has finitely many generators.
4. **Finitely many members generate $`I`$.** For each generator choose a member of $`I`$ with that right leading coefficient. Any $`f`$ in $`I`$ has its top term cancelled by a left combination of the chosen members, multiplied by powers of $`x`$ when $`\deg f > N`$. The degree drops, and induction finishes.

The automorphism is used once, to rewrite every element with right coefficients. With left coefficients each $`J_n(I)`$ would still be a left ideal, but if $`f`$ has left leading coefficient $`a`$, then $`x f`$ has $`\sigma(a)`$, not $`a`$. So $`J_n(I)`$ need not lie inside $`J_{n+1}(I)`$, and point 2 fails.

<details>
<summary>Detailed proof of point 4</summary>

For $`n \le N`$ let $`g_{n,1}, \dots, g_{n,s_n}`$ be members of $`I`$ of degree $`n`$ whose right leading coefficients $`c_{n,i}`$ generate $`J_n(I)`$. The list of all of them is finite. Let $`I'`$ be the left ideal it generates, so $`I' \subseteq I`$.

Suppose some $`f`$ in $`I`$ is not in $`I'`$, and take one of least degree $`n`$, with right leading coefficient $`b`$. Set $`m = \min(n, N)`$. Then $`b`$ is in $`J_m(I)`$, so $`b = \sum r_i c_{m,i}`$.

Consider the element

$`\displaystyle h = \sum_i x^{n-m}\, \sigma^m(r_i)\, g_{m,i}`$

It lies in $`I'`$. By point 1 each $`\sigma^m(r_i) g_{m,i}`$ is $`x^m r_i c_{m,i} + \cdots`$, so $`h = x^n b + \cdots`$. Then $`f - h`$ lies in $`I`$, has lower degree, and is not in $`I'`$. That contradicts the choice of $`f`$. So $`I = I'`$ is finitely generated. The theorem is in chapter 2 of Goodearl and Warfield.

</details>

The mirror theorem holds on the right with the same proof, using left coefficients. Both proofs use that $`\sigma`$ is invertible. Drop it and the right side can genuinely fail: with $`\sigma(t) = t^2`$ on $`\mathbb{Q}[t]`$, as "What breaks" shows.

### Step 5: Ore domains and a division ring of fractions

When $`R`$ is a left Noetherian domain and $`\sigma`$ is an automorphism, $`S = R[x; \sigma, \delta]`$ is a left Noetherian domain (Steps 3 and 4). A left Noetherian domain satisfies the **left Ore condition**: any two nonzero left ideals meet. If $`Sa \cap Sb = 0`$, the left ideals $`Sb, Sba, Sba^2, \dots`$ would sum directly, an infinite growing chain.

So $`S`$ has a **division ring of fractions** $`\{s^{-1}a\}`$, a ring in which every nonzero element has an inverse ([Ore localisation and Goldie's theorem](../12-Noncommutative%20Rings/12-ore-localisation-and-goldies-theorem.md), [Division rings](../12-Noncommutative%20Rings/04-division-rings-wedderburn-and-frobenius.md)). In the Weyl algebra the check confirms one Ore rewrite for $`a = d`$ and $`s = x`$:

```math
x^2 \cdot d = (x d - 1) \cdot x
```

**Read it aloud:** x squared times d equals x d minus 1, times x; so the right fraction d times x inverse equals the left fraction x squared inverse times x d minus 1.

### Step 6: the three examples, and towers of them

| Ring | $`R`$ | $`\sigma`$ | $`\delta`$ | Rule |
| --- | --- | --- | --- | --- |
| skew polynomials over $`\mathbb{C}`$ | $`\mathbb{C}`$ | conjugation | 0 | $`x i = -i x`$ |
| quantum plane | $`\mathbb{Q}[y]`$ | $`y \mapsto 2y`$ | 0 | $`x y = 2 y x`$ |
| Weyl algebra $`A_1`$ | $`\mathbb{Q}[x]`$ | identity | $`d/dx`$ | $`d x = x d + 1`$ |

All three twists are automorphisms over domains, so all three rings are left and right Noetherian domains. In $`\mathbb{C}[x; \sigma]`$, $`\sigma^2`$ is the identity, so $`x^2`$ commutes with every complex number: $`x^2 (2 + 3i) = (2 + 3i) x^2`$.

Ore extensions can be stacked. Adjoin $`x_1`$, then $`x_2`$ over the result, and so on, each new letter scaling the earlier ones: $`x_j x_i = q_{ij} x_i x_j`$ with nonzero constants $`q_{ij}`$. Each step is an automorphism over a domain, so induction gives a Noetherian domain at every stage. These **quantum affine spaces** include ordinary polynomials in $`n`$ letters, all $`q_{ij} = 1`$, so the skew theorem reproves the commutative Hilbert basis theorem.

---

## Worked numbers, by hand

The product of two quaternions, done in $`\mathbb{C}[x; \sigma]`$ with only the rule $`x z = \bar z x`$. Write $`p = (1 + 2i) + (3 + 4i)x`$ for $`1 + 2i + 3j + 4k`$, and $`q = (2 - i) + (1 - 3i)x`$ for $`2 - i + j - 3k`$.

The **size** of a quaternion is the sum of the squares of its four parts; the last row checks that sizes multiply.

| Step | Arithmetic | Value |
| --- | --- | --- |
| constant times constant | $`(1 + 2i)(2 - i)`$ | $`4 + 3i`$ |
| constant times $`x`$ term | $`(1 + 2i)(1 - 3i)x`$ | $`(7 - i)x`$ |
| $`x`$ term times constant | $`(3 + 4i)\, x (2 - i) = (3 + 4i)(2 + i)\, x`$ | $`(2 + 11i)x`$ |
| $`x`$ term times $`x`$ term | $`(3 + 4i)\, x (1 - 3i)\, x = (3 + 4i)(1 + 3i)\, x^2`$ | $`(-9 + 13i)x^2`$ |
| collect | degree $`1 + 1 = 2`$ | $`(-9 + 13i)x^2 + (9 + 10i)x + (4 + 3i)`$ |
| set $`x^2 = -1`$ | $`(4 + 3i) - (-9 + 13i) + (9 + 10i)x`$ | $`13 - 10i + (9 + 10i)x`$ |
| read with $`j = x`$, $`k = ix`$ | | **$`pq = 13 - 10i + 9j + 10k`$** |
| Hamilton's table, directly | 16 products of $`1, i, j, k`$ | $`13 - 10i + 9j + 10k`$ |
| sizes multiply | $`30 \times 15`$ | 450, the size of $`pq`$ |

One twist rule reproduces all sixteen entries of the quaternion table.

The quarter turn uses the same arithmetic. With $`u = 1 + k = 1 + ix`$ and $`\bar u = 1 - ix`$, the product $`u v \bar u`$ for $`v = 2i + j + 5k`$ is $`-2i + 4j + 10k`$. Dividing by the size of $`u`$, which is 2, gives $`-i + 2j + 5k`$: the direction $`(2, 1, 5)`$ turned to $`(-1, 2, 5)`$.

The other two examples, by the rule alone:

- **Quantum plane.** $`(yx)(yx) = y(xy)x = y(2yx)x = 2y^2x^2`$. Moving one $`x`$ past one $`y`$ costs one factor 2.
- **Weyl algebra.** $`d x^3 = x^3 d + 3x^2`$: each time $`d`$ passes one $`x`$ it leaves one copy of $`x^2`$ behind. Acting on $`f = x^5 + 2`$, both sides give $`8x^7 + 6x^2`$, the derivative of $`x^3 f`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Let $`x`$ commute with $`i`$ (no twist) | $`u \bar u = 0`$, and the turned $`v`$ is 0 | Without the twist, $`\mathbb{C}[x]/(x^2 + 1)`$ has zero divisors: it is two copies of $`\mathbb{C}`$, not the quaternions |
| $`\delta(r) = r`$, not a $`\sigma`$-derivation | $`x(tt) = t^2x + t^2`$ but $`(xt)t = t^2x + 2t^2`$ | Associativity fails by $`t^2`$ (Step 1) |
| $`\sigma(t) = 0`$, not one-to-one | $`x t = 0`$ | Degrees $`1 + 0`$ but the product is 0: no longer a domain |
| $`\sigma(t) = t^2`$, not onto | $`xS \cap txS = 0`$ | Not right Noetherian, and no right fractions |

The last row needs a sentence of proof. Every element of $`xS`$ is $`x g = \sum \sigma(g_k) x^{k+1}`$, and $`\sigma(g_k) = g_k(t^2)`$ has only even powers of $`t`$. Every element of $`txS`$ has only odd powers. Only 0 is both.

<details>
<summary>Why two right ideals meeting in 0 rule out right Noetherian</summary>

In a domain $`S`$, suppose $`aS \cap bS = 0`$ with $`a, b \neq 0`$. Then the right ideals $`bS, abS, a^2bS, \dots`$ sum directly. If $`b s_0 + a b s_1 + \cdots + a^n b s_n = 0`$, then $`b s_0 = -a(\cdots)`$ lies in $`aS \cap bS = 0`$, so $`s_0 = 0`$. Cancel one $`a`$ on the left, which a domain allows, and repeat.

So $`bS \subset bS + abS \subset \cdots`$ grows for ever. Here $`a = x`$ and $`b = tx`$.

</details>

---

## Code, from first principles, and it actually runs

The code builds $`R[x; \sigma, \delta]`$ for coefficient rings of polynomials in $`t`$ over $`\mathbb{Q}(i)`$, the complex numbers with rational parts, in exact fractions. It takes **three independent roads**. Road 1 multiplies by rewriting with the rule $`x b = \sigma(b) x + \delta(b)`$. Road 2 lets each element act on the coefficient ring, with $`x`$ acting by $`\delta`$ or $`\sigma`$, and checks that a product acts as one map after the other. Road 3 checks against outside facts: Hamilton's quaternion table written out, the calculus derivative of $`x^3 f`$, and associativity on three elements. Then it prints each "What breaks" ring.

### Python

```python
# Ore extensions -- the check behind the card.  Standard library only, exact fractions.
# Base ring: polynomials in t over Q(i).  A twist R = (conjugate?, sigma(t), delta mode),
# delta mode 0 = zero, 1 = d/dt, 2 = the identity map (not a sigma-derivation).
# An element of R[x; sigma, delta] is a list: entry k is the left coefficient of x^k.
from fractions import Fraction as F
Z = (F(0), F(0))
def g(a, b=0): return (F(a), F(b))
def cad(a, b): return (a[0] + b[0], a[1] + b[1])
def cmu(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def trim(p):
    while p and p[-1] in (Z, []): p.pop()
    return p
def add(p, q, op, z):
    at = lambda v, i: v[i] if i < len(v) else z
    return trim([op(at(p, i), at(q, i)) for i in range(max(len(p), len(q)))])
def padd(p, q): return add(p, q, cad, Z)
def oadd(f, h): return add(f, h, padd, [])
def pmul(p, q):
    r = [Z] * (len(p) + len(q))
    for i, a in enumerate(p):
        for j, b in enumerate(q): r[i + j] = cad(r[i + j], cmu(a, b))
    return trim(r)
def sig(p, R):  # sigma(p): conjugate the coefficients if asked, then put sigma(t) for t
    r = []
    for c in reversed(p): r = padd(pmul(r, R[1]), [(c[0], -c[1]) if R[0] else c])
    return r
def dlt(p, R):
    return [] if R[2] == 0 else p[:] if R[2] == 2 else trim([cmu(g(k), p[k]) for k in range(1, len(p))])
def xtimes(h, R):  # x * h, by the one rule  x b = sigma(b) x + delta(b)
    out = [[] for _ in range(len(h) + 1)]
    for n, b in enumerate(h):
        out[n + 1] = padd(out[n + 1], sig(b, R)); out[n] = padd(out[n], dlt(b, R))
    return trim(out)
def omul(f, h, R):  # road 1: rewrite every word into the normal form sum a_k x^k
    res = []
    for a in f:
        res = oadd(res, [pmul(a, c) for c in h]); h = xtimes(h, R)
    return res
def act(f, m, R):  # road 2: x acts on R itself by T = delta (or sigma when delta = 0)
    out = []
    for a in f:
        out = padd(out, pmul(a, m)); m = dlt(m, R) if R[2] else sig(m, R)
    return out
def E(*ts):  # E((coef, j, k), ...) = sum coef t^j x^k
    f = []
    for c, j, k in ts: f = oadd(f, [[] for _ in range(k)] + [[Z] * j + [c]])
    return f
def cs(c):
    a, b = c
    if b == 0: return str(a)
    bi = ("" if abs(b) == 1 else str(abs(b))) + "i"
    if a == 0: return ("-" if b < 0 else "") + bi
    return "(" + str(a) + ("-" if b < 0 else "+") + bi + ")"
def show(f, tn, xn):
    pw = lambda n, e: "" if e == 0 else n if e == 1 else f"{n}^{e}"
    ts = []
    for k in range(len(f) - 1, -1, -1):
        for j in range(len(f[k]) - 1, -1, -1):
            if f[k][j] == Z: continue
            m = " ".join(s for s in (pw(tn, j), pw(xn, k)) if s); c = cs(f[k][j])
            ts.append((c[:-1] if c in ("1", "-1") and m else c) + m)
    s = ts[0] if ts else "0"
    for t in ts[1:]: s += " - " + t[1:] if t[0] == "-" else " + " + t
    return s
def quat(f):  # C[x; conj] modulo x^2 + 1, read as a + bi + cj + dk with j = x, k = ix
    q = [F(0)] * 4
    for k, p in enumerate(f):
        c = p[0] if p else Z; s = -1 if k % 4 >= 2 else 1; o = 2 * (k % 2)
        q[o] += s * c[0]; q[o + 1] += s * c[1]
    return tuple(q)
def ham(p, q):  # the quaternion product, written out from i^2 = j^2 = k^2 = ijk = -1
    a, b, c, d = p; e, f, h, k = q
    return (a*e - b*f - c*h - d*k, a*f + b*e + c*k - d*h, a*h - b*k + c*e + d*f, a*k + b*h - c*f + d*e)
def qel(a, b, c, d): return E((g(a, b), 0, 0), (g(c, d), 0, 1))
def qs(q): return " ".join(str(v) for v in q)
X = E((g(1), 0, 1)); T = E((g(1), 1, 0)); T2 = E((g(1), 2, 0))

print("== C[x; conj]: x z = conj(z) x =="); CJ = (True, [Z, g(1)], 0)
IX = E((g(0, 1), 0, 1)); print("x i =", show(omul(X, E((g(0, 1), 0, 0)), CJ), "", "x"), "; (i x)(i x) =", show(omul(IX, IX, CJ), "", "x"))
z = E((g(2, 3), 0, 0)); xx = omul(X, X, CJ)
print("x^2 (2+3i) =", show(omul(xx, z, CJ), "", "x"), "; (2+3i) x^2 =", show(omul(z, xx, CJ), "", "x"))
assert omul(xx, z, CJ) == omul(z, xx, CJ)
p, q = qel(1, 2, 3, 4), qel(2, -1, 1, -3); pq = omul(p, q, CJ)
print("p =", show(p, "", "x"), "; q =", show(q, "", "x"))
print("p q in C[x; conj] =", show(pq, "", "x"))
print("the four pieces:", " | ".join(show(omul(E((a, 0, i)), E((b, 0, k)), CJ), "", "x") for a, i in ((g(1, 2), 0), (g(3, 4), 1)) for b, k in ((g(2, -1), 0), (g(1, -3), 1))))
print("degree", len(pq) - 1, "= 1 + 1; leading coefficient", cs(pq[-1][0]), "= (3+4i) conj(1-3i) =", cs(cmu(g(3, 4), g(1, 3))))
assert len(pq) - 1 == 2 and pq[-1][0] == cmu(g(3, 4), g(1, 3))
print("p q mod x^2 + 1 =", qs(quat(pq)), "; Hamilton's table:", qs(ham(quat(p), quat(q))))
assert quat(pq) == ham(quat(p), quat(q))
nrm = lambda u: sum(v * v for v in u)
print("norms:", nrm(quat(p)), "*", nrm(quat(q)), "=", nrm(quat(pq)))
assert nrm(quat(p)) * nrm(quat(q)) == nrm(quat(pq))
r3, m0 = qel(0, 5, -2, 1), [g(2, 3), g(1, -1)]
ok = omul(omul(p, q, CJ), r3, CJ) == omul(p, omul(q, r3, CJ), CJ) and act(pq, m0, CJ) == act(p, act(q, m0, CJ), CJ)
print("(p q) r = p (q r), and the operator road agrees:", ok); assert ok

print("== a quarter turn about the k axis: v -> u v conj(u) / |u|^2, u = 1 + k = 1 + ix =="); u, v, ub = qel(1, 0, 0, 1), qel(0, 2, 1, 5), qel(1, 0, 0, -1)
rot = quat(omul(omul(u, v, CJ), ub, CJ))
w = tuple(c / nrm(quat(u)) for c in rot)
print("v = 2i + j + 5k -> u v conj(u) =", qs(rot), "-> divided by 2:", qs(w))
assert w == tuple(c / 2 for c in ham(ham(quat(u), quat(v)), quat(ub))) and w == (0, -1, 2, 5)
ID = (False, [Z, g(1)], 0); print("no twist (x commutes): u conj(u) =", qs(quat(omul(u, ub, ID))), "; image of v:", qs(quat(omul(omul(u, v, ID), ub, ID))))

print("== quantum plane Q[y][x; sigma], sigma(y) = 2y =="); QP, Y = (False, [Z, g(2)], 0), T
yx, xy = omul(Y, X, QP), omul(X, Y, QP)
for name, f in (("x y", xy), ("(y x)(y x)", omul(yx, yx, QP)), ("(x y)(x y)", omul(xy, xy, QP)),
                ("x^2 y^2", omul(omul(X, X, QP), omul(Y, Y, QP), QP))):
    print(name, "=", show(f, "y", "x"))
assert omul(yx, yx, QP) == E((g(2), 2, 2)) and omul(xy, xy, QP) == E((g(8), 2, 2))
print("so (x y)(x y) =", omul(xy, xy, QP)[2][2][0] / omul(omul(X, X, QP), omul(Y, Y, QP), QP)[2][2][0], "x^2 y^2")
m1 = [g(1), g(1), Z, g(1)]; assert act(omul(yx, yx, QP), m1, QP) == act(yx, act(yx, m1, QP), QP)
print("on f(y) = 1 + y + y^3, (y x)(y x) gives", show([act(omul(yx, yx, QP), m1, QP)], "y", ""))

print("== Weyl algebra Q[x][d; id, d/dx]: d x = x d + 1 =="); WA, D = (False, [Z, g(1)], 1), X
d3 = omul(D, E((g(1), 3, 0)), WA)
print("d x^3 =", show(d3, "x", "d")); assert d3 == E((g(1), 3, 1), (g(3), 2, 0))
m2 = [g(2), Z, Z, Z, Z, g(1)]; print("on f = x^5 + 2: (d x^3) f =", show([act(d3, m2, WA)], "x", ""), "; (x^3 f)' by hand = 8x^7 + 6x^2")
assert act(d3, m2, WA) == [Z, Z, g(6), Z, Z, Z, Z, g(8)]
lhs, rhs = omul(T2, D, WA), omul(E((g(1), 1, 1), (g(-1), 0, 0)), T, WA)
print("left Ore witness: x^2 d =", show(lhs, "x", "d"), "; (x d - 1) x =", show(rhs, "x", "d"))
assert lhs == rhs

print("== what breaks =="); BD = (False, [Z, g(1)], 2)
a1, a2 = omul(X, T2, BD), omul(omul(X, T, BD), T, BD)
print("delta(r) = r: x (t t) =", show(a1, "t", "x"), "; (x t) t =", show(a2, "t", "x"), "; gap", show(oadd(a2, [[cmu(g(-1), c) for c in pc] for pc in a1]), "t", "x"))
assert a1 != a2
S0 = (False, [], 0); print("sigma(t) = 0: x t =", show(omul(X, T, S0), "t", "x"), "; degrees 1 + 0 but the product is 0")
assert omul(X, T, S0) == []
SQ = (False, [Z, Z, g(1)], 0); print("sigma(t) = t^2: x t =", show(omul(X, T, SQ), "t", "x"), "; t x =", show(omul(T, X, SQ), "t", "x"))
odd = lambda f: [j for pc in f for j, c in enumerate(pc) if c != Z and j % 2 == 1]
smp = [E((g(1), 1, 0), (g(3), 0, 1)), E((g(2), 3, 0), (g(-1), 1, 2), (g(5), 0, 0))]
xs, txs = [omul(X, s, SQ) for s in smp], [omul(omul(T, X, SQ), s, SQ) for s in smp]
print("x g:  ", " | ".join(show(f, "t", "x") for f in xs))
print("t x g:", " | ".join(show(f, "t", "x") for f in txs))
assert all(odd(f) == [] for f in xs) and all(len(odd(f)) == sum(len([c for c in pc if c != Z]) for pc in f) for f in txs)
print("x S has only even powers of t, t x S only odd ones, so they meet only in 0")
QP3, x3 = (False, [Z, g(3)], 0), omul(xx, X, CJ); yx3 = omul(Y, X, QP3); vk = quat(omul(omul(u, qel(0, 0, 0, 1), CJ), ub, CJ))
print("try: sigma(y) = 3y: (y x)(y x) =", show(omul(yx3, yx3, QP3), "y", "x"), "; x^3 (2+3i) =", show(omul(x3, z, CJ), "", "x"), "; k turns to", qs(tuple(c / 2 for c in vk)), "; (d x^3) 1 =", show([act(d3, [g(1)], WA)], "x", ""))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
== C[x; conj]: x z = conj(z) x ==
x i = -ix ; (i x)(i x) = x^2
x^2 (2+3i) = (2+3i)x^2 ; (2+3i) x^2 = (2+3i)x^2
p = (3+4i)x + (1+2i) ; q = (1-3i)x + (2-i)
p q in C[x; conj] = (-9+13i)x^2 + (9+10i)x + (4+3i)
the four pieces: (4+3i) | (7-i)x | (2+11i)x | (-9+13i)x^2
degree 2 = 1 + 1; leading coefficient (-9+13i) = (3+4i) conj(1-3i) = (-9+13i)
p q mod x^2 + 1 = 13 -10 9 10 ; Hamilton's table: 13 -10 9 10
norms: 30 * 15 = 450
(p q) r = p (q r), and the operator road agrees: True
== a quarter turn about the k axis: v -> u v conj(u) / |u|^2, u = 1 + k = 1 + ix ==
v = 2i + j + 5k -> u v conj(u) = 0 -2 4 10 -> divided by 2: 0 -1 2 5
no twist (x commutes): u conj(u) = 0 0 0 0 ; image of v: 0 0 0 0
== quantum plane Q[y][x; sigma], sigma(y) = 2y ==
x y = 2y x
(y x)(y x) = 2y^2 x^2
(x y)(x y) = 8y^2 x^2
x^2 y^2 = 16y^2 x^2
so (x y)(x y) = 1/2 x^2 y^2
on f(y) = 1 + y + y^3, (y x)(y x) gives 128y^5 + 8y^3 + 2y^2
== Weyl algebra Q[x][d; id, d/dx]: d x = x d + 1 ==
d x^3 = x^3 d + 3x^2
on f = x^5 + 2: (d x^3) f = 8x^7 + 6x^2 ; (x^3 f)' by hand = 8x^7 + 6x^2
left Ore witness: x^2 d = x^2 d ; (x d - 1) x = x^2 d
== what breaks ==
delta(r) = r: x (t t) = t^2 x + t^2 ; (x t) t = t^2 x + 2t^2 ; gap t^2
sigma(t) = 0: x t = 0 ; degrees 1 + 0 but the product is 0
sigma(t) = t^2: x t = t^2 x ; t x = t x
x g:   3x^2 + t^2 x | -t^2 x^3 + 2t^6 x + 5x
t x g: 3t x^2 + t^3 x | -t^3 x^3 + 2t^7 x + 5t x
x S has only even powers of t, t x S only odd ones, so they meet only in 0
try: sigma(y) = 3y: (y x)(y x) = 3y^2 x^2 ; x^3 (2+3i) = (2-3i)x^3 ; k turns to 0 0 0 1 ; (d x^3) 1 = 3x^2
ALL CHECKS PASS
```

### Rust

```rust
// Ore extensions -- the same check as the Python, in Rust.  No crates.
// Fr is an exact fraction on i128 with checked arithmetic, so overflow stops the run.
// Base ring: polynomials in t over Q(i).  A twist Tw = (conjugate?, sigma(t), delta mode),
// delta mode 0 = zero, 1 = d/dt, 2 = the identity map (not a sigma-derivation).
// An element of R[x; sigma, delta] is a Vec: entry k is the left coefficient of x^k.
#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
impl Fr {
    fn new(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr { n: n / g, d: d / g } }
    fn i(n: i128) -> Fr { Fr { n, d: 1 } }
    fn add(self, o: Fr) -> Fr { Fr::new(self.n.checked_mul(o.d).unwrap() + o.n.checked_mul(self.d).unwrap(), self.d.checked_mul(o.d).unwrap()) }
    fn mul(self, o: Fr) -> Fr { Fr::new(self.n.checked_mul(o.n).unwrap(), self.d.checked_mul(o.d).unwrap()) }
    fn neg(self) -> Fr { Fr { n: -self.n, d: self.d } }
}
fn fs(x: Fr) -> String { if x.d == 1 { format!("{}", x.n) } else { format!("{}/{}", x.n, x.d) } }
type C = (Fr, Fr); type P = Vec<C>; type O = Vec<P>;
struct Tw { conj: bool, s: P, dm: u8 }
const Z: C = (Fr { n: 0, d: 1 }, Fr { n: 0, d: 1 });
fn g(a: i128, b: i128) -> C { (Fr::i(a), Fr::i(b)) }
fn cad(a: C, b: C) -> C { (a.0.add(b.0), a.1.add(b.1)) }
fn cmu(a: C, b: C) -> C { (a.0.mul(b.0).add(a.1.mul(b.1).neg()), a.0.mul(b.1).add(a.1.mul(b.0))) }
fn ptrim(mut p: P) -> P { while p.last() == Some(&Z) { p.pop(); } p }
fn otrim(mut f: O) -> O { while f.last().map_or(false, |p| p.is_empty()) { f.pop(); } f }
fn padd(p: &P, q: &P) -> P {
    ptrim((0..p.len().max(q.len())).map(|i| cad(*p.get(i).unwrap_or(&Z), *q.get(i).unwrap_or(&Z))).collect())
}
fn oadd(f: &O, h: &O) -> O {
    let e = vec![];
    otrim((0..f.len().max(h.len())).map(|i| padd(f.get(i).unwrap_or(&e), h.get(i).unwrap_or(&e))).collect())
}
fn pmul(p: &P, q: &P) -> P {
    let mut r = vec![Z; p.len() + q.len()];
    for (i, a) in p.iter().enumerate() { for (j, b) in q.iter().enumerate() { r[i + j] = cad(r[i + j], cmu(*a, *b)); } }
    ptrim(r)
}
fn sig(p: &P, r: &Tw) -> P {   // sigma(p): conjugate the coefficients if asked, then put sigma(t) for t
    let mut out: P = vec![];
    for c in p.iter().rev() { out = padd(&pmul(&out, &r.s), &vec![if r.conj { (c.0, c.1.neg()) } else { *c }]); }
    out
}
fn dlt(p: &P, r: &Tw) -> P {
    match r.dm { 0 => vec![], 2 => p.clone(), _ => ptrim((1..p.len()).map(|k| cmu(g(k as i128, 0), p[k])).collect()) }
}
fn xtimes(h: &O, r: &Tw) -> O {   // x * h, by the one rule  x b = sigma(b) x + delta(b)
    let mut out: O = vec![vec![]; h.len() + 1];
    for (n, b) in h.iter().enumerate() { out[n + 1] = padd(&out[n + 1], &sig(b, r)); out[n] = padd(&out[n], &dlt(b, r)); }
    otrim(out)
}
fn omul(f: &O, h: &O, r: &Tw) -> O {   // road 1: rewrite every word into the normal form
    let (mut res, mut h): (O, O) = (vec![], h.clone());
    for a in f { res = oadd(&res, &h.iter().map(|c| pmul(a, c)).collect()); h = xtimes(&h, r); }
    res
}
fn act(f: &O, m: &P, r: &Tw) -> P {   // road 2: x acts on R by T = delta (or sigma when delta = 0)
    let (mut out, mut m): (P, P) = (vec![], m.clone());
    for a in f { out = padd(&out, &pmul(a, &m)); m = if r.dm > 0 { dlt(&m, r) } else { sig(&m, r) }; }
    out
}
fn e(ts: &[(C, usize, usize)]) -> O {
    let mut f: O = vec![];
    for &(c, j, k) in ts { let mut t: O = vec![vec![]; k]; let mut p = vec![Z; j]; p.push(c); t.push(p); f = oadd(&f, &t); }
    f
}
fn cs(c: C) -> String {
    let (a, b) = c;
    if b.n == 0 { return fs(a); }
    let bi = format!("{}i", if b.n.abs() == 1 && b.d == 1 { String::new() } else { fs(Fr { n: b.n.abs(), d: b.d }) });
    if a.n == 0 { return format!("{}{}", if b.n < 0 { "-" } else { "" }, bi); }
    format!("({}{}{})", fs(a), if b.n < 0 { "-" } else { "+" }, bi)
}
fn pw(n: &str, e: usize) -> String { if e == 0 { String::new() } else if e == 1 { n.to_string() } else { format!("{}^{}", n, e) } }
fn show(f: &O, tn: &str, xn: &str) -> String {
    let mut ts: Vec<String> = vec![];
    for k in (0..f.len()).rev() {
        for j in (0..f[k].len()).rev() {
            if f[k][j] == Z { continue; }
            let m = [pw(tn, j), pw(xn, k)].iter().filter(|s| !s.is_empty()).cloned().collect::<Vec<_>>().join(" ");
            let c = cs(f[k][j]);
            ts.push(format!("{}{}", if (c == "1" || c == "-1") && !m.is_empty() { c[..c.len() - 1].to_string() } else { c }, m));
        }
    }
    let mut s = if ts.is_empty() { "0".to_string() } else { ts[0].clone() };
    for t in ts.iter().skip(1) { if t.starts_with('-') { s += &format!(" - {}", &t[1..]); } else { s += &format!(" + {}", t); } }
    s
}
type Q = [Fr; 4];
fn quat(f: &O) -> Q {   // C[x; conj] modulo x^2 + 1, read as a + bi + cj + dk with j = x, k = ix
    let mut q = [Fr::i(0); 4];
    for (k, p) in f.iter().enumerate() {
        let c = *p.first().unwrap_or(&Z); let s = Fr::i(if k % 4 >= 2 { -1 } else { 1 }); let o = 2 * (k % 2);
        q[o] = q[o].add(s.mul(c.0)); q[o + 1] = q[o + 1].add(s.mul(c.1));
    }
    q
}
fn ham(p: Q, q: Q) -> Q {   // the quaternion product, written out from i^2 = j^2 = k^2 = ijk = -1
    let [a, b, c, d] = p; let [e, f, h, k] = q;
    let s = |t: &[(Fr, Fr, i128)]| t.iter().fold(Fr::i(0), |acc, &(x, y, sg)| acc.add(x.mul(y).mul(Fr::i(sg))));
    [s(&[(a, e, 1), (b, f, -1), (c, h, -1), (d, k, -1)]), s(&[(a, f, 1), (b, e, 1), (c, k, 1), (d, h, -1)]),
     s(&[(a, h, 1), (b, k, -1), (c, e, 1), (d, f, 1)]), s(&[(a, k, 1), (b, h, 1), (c, f, -1), (d, e, 1)])]
}
fn qel(a: i128, b: i128, c: i128, d: i128) -> O { e(&[(g(a, b), 0, 0), (g(c, d), 0, 1)]) }
fn qs(q: &Q) -> String { q.iter().map(|&v| fs(v)).collect::<Vec<_>>().join(" ") } fn nrm(q: &Q) -> Fr { q.iter().fold(Fr::i(0), |a, &v| a.add(v.mul(v))) }
fn odd(f: &O) -> usize { f.iter().map(|p| p.iter().enumerate().filter(|(j, c)| **c != Z && j % 2 == 1).count()).sum() } fn nz(f: &O) -> usize { f.iter().map(|p| p.iter().filter(|c| **c != Z).count()).sum() }
fn main() {
    let (x, t, t2) = (e(&[(g(1, 0), 0, 1)]), e(&[(g(1, 0), 1, 0)]), e(&[(g(1, 0), 2, 0)]));
    let tw = |conj: bool, s: P, dm: u8| Tw { conj, s, dm };
    println!("== C[x; conj]: x z = conj(z) x =="); let cj = tw(true, vec![Z, g(1, 0)], 0);
    let ix = e(&[(g(0, 1), 0, 1)]); println!("x i = {} ; (i x)(i x) = {}", show(&omul(&x, &e(&[(g(0, 1), 0, 0)]), &cj), "", "x"), show(&omul(&ix, &ix, &cj), "", "x"));
    let z = e(&[(g(2, 3), 0, 0)]); let xx = omul(&x, &x, &cj);
    println!("x^2 (2+3i) = {} ; (2+3i) x^2 = {}", show(&omul(&xx, &z, &cj), "", "x"), show(&omul(&z, &xx, &cj), "", "x"));
    assert!(omul(&xx, &z, &cj) == omul(&z, &xx, &cj));
    let (p, q) = (qel(1, 2, 3, 4), qel(2, -1, 1, -3)); let pq = omul(&p, &q, &cj);
    println!("p = {} ; q = {}", show(&p, "", "x"), show(&q, "", "x"));
    println!("p q in C[x; conj] = {}", show(&pq, "", "x")); let lc = cmu(g(3, 4), g(1, 3));
    let pc = |a: C, i: usize, b: C, k: usize| show(&omul(&e(&[(a, 0, i)]), &e(&[(b, 0, k)]), &cj), "", "x");
    println!("the four pieces: {}", [pc(g(1, 2), 0, g(2, -1), 0), pc(g(1, 2), 0, g(1, -3), 1), pc(g(3, 4), 1, g(2, -1), 0), pc(g(3, 4), 1, g(1, -3), 1)].join(" | "));
    println!("degree {} = 1 + 1; leading coefficient {} = (3+4i) conj(1-3i) = {}", pq.len() - 1, cs(pq[pq.len() - 1][0]), cs(lc));
    assert!(pq.len() - 1 == 2 && pq[pq.len() - 1][0] == lc);
    println!("p q mod x^2 + 1 = {} ; Hamilton's table: {}", qs(&quat(&pq)), qs(&ham(quat(&p), quat(&q))));
    assert!(quat(&pq) == ham(quat(&p), quat(&q)));
    println!("norms: {} * {} = {}", fs(nrm(&quat(&p))), fs(nrm(&quat(&q))), fs(nrm(&quat(&pq))));
    assert!(nrm(&quat(&p)).mul(nrm(&quat(&q))) == nrm(&quat(&pq)));
    let (r3, m0) = (qel(0, 5, -2, 1), vec![g(2, 3), g(1, -1)]);
    let ok = omul(&omul(&p, &q, &cj), &r3, &cj) == omul(&p, &omul(&q, &r3, &cj), &cj) && act(&pq, &m0, &cj) == act(&p, &act(&q, &m0, &cj), &cj);
    println!("(p q) r = p (q r), and the operator road agrees: {}", if ok { "True" } else { "False" }); assert!(ok);
    println!("== a quarter turn about the k axis: v -> u v conj(u) / |u|^2, u = 1 + k = 1 + ix ==");
    let (u, v, ub) = (qel(1, 0, 0, 1), qel(0, 2, 1, 5), qel(1, 0, 0, -1));
    let rot = quat(&omul(&omul(&u, &v, &cj), &ub, &cj));
    let nu = nrm(&quat(&u)); let w: Q = rot.map(|c| c.mul(Fr::new(nu.d, nu.n)));
    println!("v = 2i + j + 5k -> u v conj(u) = {} -> divided by 2: {}", qs(&rot), qs(&w));
    assert!(w == ham(ham(quat(&u), quat(&v)), quat(&ub)).map(|c| c.mul(Fr::new(1, 2))) && w == [0, -1, 2, 5].map(Fr::i));
    let id = tw(false, vec![Z, g(1, 0)], 0);
    println!("no twist (x commutes): u conj(u) = {} ; image of v: {}", qs(&quat(&omul(&u, &ub, &id))), qs(&quat(&omul(&omul(&u, &v, &id), &ub, &id))));
    println!("== quantum plane Q[y][x; sigma], sigma(y) = 2y =="); let (qp, y) = (tw(false, vec![Z, g(2, 0)], 0), t.clone());
    let (yx, xy) = (omul(&y, &x, &qp), omul(&x, &y, &qp));
    let yxyx = omul(&yx, &yx, &qp); let xyxy = omul(&xy, &xy, &qp);
    let x2y2 = omul(&omul(&x, &x, &qp), &omul(&y, &y, &qp), &qp);
    for (name, f) in [("x y", &xy), ("(y x)(y x)", &yxyx), ("(x y)(x y)", &xyxy), ("x^2 y^2", &x2y2)] { println!("{} = {}", name, show(f, "y", "x")); }
    assert!(yxyx == e(&[(g(2, 0), 2, 2)]) && xyxy == e(&[(g(8, 0), 2, 2)]));
    println!("so (x y)(x y) = {} x^2 y^2", fs(xyxy[2][2].0.mul(Fr::new(x2y2[2][2].0.d, x2y2[2][2].0.n))));
    let m1 = vec![g(1, 0), g(1, 0), Z, g(1, 0)]; assert!(act(&yxyx, &m1, &qp) == act(&yx, &act(&yx, &m1, &qp), &qp));
    println!("on f(y) = 1 + y + y^3, (y x)(y x) gives {}", show(&vec![act(&yxyx, &m1, &qp)], "y", ""));
    println!("== Weyl algebra Q[x][d; id, d/dx]: d x = x d + 1 =="); let wa = tw(false, vec![Z, g(1, 0)], 1);
    let d3 = omul(&x, &e(&[(g(1, 0), 3, 0)]), &wa);
    println!("d x^3 = {}", show(&d3, "x", "d")); assert!(d3 == e(&[(g(1, 0), 3, 1), (g(3, 0), 2, 0)]));
    let m2 = vec![g(2, 0), Z, Z, Z, Z, g(1, 0)];
    println!("on f = x^5 + 2: (d x^3) f = {} ; (x^3 f)' by hand = 8x^7 + 6x^2", show(&vec![act(&d3, &m2, &wa)], "x", ""));
    assert!(act(&d3, &m2, &wa) == vec![Z, Z, g(6, 0), Z, Z, Z, Z, g(8, 0)]);
    let (lhs, rhs) = (omul(&t2, &x, &wa), omul(&e(&[(g(1, 0), 1, 1), (g(-1, 0), 0, 0)]), &t, &wa));
    println!("left Ore witness: x^2 d = {} ; (x d - 1) x = {}", show(&lhs, "x", "d"), show(&rhs, "x", "d")); assert!(lhs == rhs);
    println!("== what breaks =="); let bd = tw(false, vec![Z, g(1, 0)], 2);
    let (a1, a2) = (omul(&x, &t2, &bd), omul(&omul(&x, &t, &bd), &t, &bd));
    let gap = oadd(&a2, &a1.iter().map(|p| p.iter().map(|&c| cmu(g(-1, 0), c)).collect()).collect());
    println!("delta(r) = r: x (t t) = {} ; (x t) t = {} ; gap {}", show(&a1, "t", "x"), show(&a2, "t", "x"), show(&gap, "t", "x")); assert!(a1 != a2);
    let s0 = tw(false, vec![], 0); println!("sigma(t) = 0: x t = {} ; degrees 1 + 0 but the product is 0", show(&omul(&x, &t, &s0), "t", "x"));
    assert!(omul(&x, &t, &s0).is_empty());
    let sq = tw(false, vec![Z, Z, g(1, 0)], 0);
    println!("sigma(t) = t^2: x t = {} ; t x = {}", show(&omul(&x, &t, &sq), "t", "x"), show(&omul(&t, &x, &sq), "t", "x"));
    let smp = [e(&[(g(1, 0), 1, 0), (g(3, 0), 0, 1)]), e(&[(g(2, 0), 3, 0), (g(-1, 0), 1, 2), (g(5, 0), 0, 0)])];
    let xs: Vec<O> = smp.iter().map(|s| omul(&x, s, &sq)).collect();
    let txs: Vec<O> = smp.iter().map(|s| omul(&omul(&t, &x, &sq), s, &sq)).collect();
    println!("x g:   {}", xs.iter().map(|f| show(f, "t", "x")).collect::<Vec<_>>().join(" | "));
    println!("t x g: {}", txs.iter().map(|f| show(f, "t", "x")).collect::<Vec<_>>().join(" | "));
    assert!(xs.iter().all(|f| odd(f) == 0) && txs.iter().all(|f| odd(f) == nz(f)));
    println!("x S has only even powers of t, t x S only odd ones, so they meet only in 0");
    let (qp3, x3) = (tw(false, vec![Z, g(3, 0)], 0), omul(&xx, &x, &cj)); let yx3 = omul(&y, &x, &qp3); let vk = quat(&omul(&omul(&u, &qel(0, 0, 0, 1), &cj), &ub, &cj));
    println!("try: sigma(y) = 3y: (y x)(y x) = {} ; x^3 (2+3i) = {} ; k turns to {} ; (d x^3) 1 = {}", show(&omul(&yx3, &yx3, &qp3), "y", "x"), show(&omul(&x3, &z, &cj), "", "x"), qs(&vk.map(|c| c.mul(Fr::new(1, 2)))), show(&vec![act(&d3, &vec![g(1, 0)], &wa)], "x", ""));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
== C[x; conj]: x z = conj(z) x ==
x i = -ix ; (i x)(i x) = x^2
x^2 (2+3i) = (2+3i)x^2 ; (2+3i) x^2 = (2+3i)x^2
p = (3+4i)x + (1+2i) ; q = (1-3i)x + (2-i)
p q in C[x; conj] = (-9+13i)x^2 + (9+10i)x + (4+3i)
the four pieces: (4+3i) | (7-i)x | (2+11i)x | (-9+13i)x^2
degree 2 = 1 + 1; leading coefficient (-9+13i) = (3+4i) conj(1-3i) = (-9+13i)
p q mod x^2 + 1 = 13 -10 9 10 ; Hamilton's table: 13 -10 9 10
norms: 30 * 15 = 450
(p q) r = p (q r), and the operator road agrees: True
== a quarter turn about the k axis: v -> u v conj(u) / |u|^2, u = 1 + k = 1 + ix ==
v = 2i + j + 5k -> u v conj(u) = 0 -2 4 10 -> divided by 2: 0 -1 2 5
no twist (x commutes): u conj(u) = 0 0 0 0 ; image of v: 0 0 0 0
== quantum plane Q[y][x; sigma], sigma(y) = 2y ==
x y = 2y x
(y x)(y x) = 2y^2 x^2
(x y)(x y) = 8y^2 x^2
x^2 y^2 = 16y^2 x^2
so (x y)(x y) = 1/2 x^2 y^2
on f(y) = 1 + y + y^3, (y x)(y x) gives 128y^5 + 8y^3 + 2y^2
== Weyl algebra Q[x][d; id, d/dx]: d x = x d + 1 ==
d x^3 = x^3 d + 3x^2
on f = x^5 + 2: (d x^3) f = 8x^7 + 6x^2 ; (x^3 f)' by hand = 8x^7 + 6x^2
left Ore witness: x^2 d = x^2 d ; (x d - 1) x = x^2 d
== what breaks ==
delta(r) = r: x (t t) = t^2 x + t^2 ; (x t) t = t^2 x + 2t^2 ; gap t^2
sigma(t) = 0: x t = 0 ; degrees 1 + 0 but the product is 0
sigma(t) = t^2: x t = t^2 x ; t x = t x
x g:   3x^2 + t^2 x | -t^2 x^3 + 2t^6 x + 5x
t x g: 3t x^2 + t^3 x | -t^3 x^3 + 2t^7 x + 5t x
x S has only even powers of t, t x S only odd ones, so they meet only in 0
try: sigma(y) = 3y: (y x)(y x) = 3y^2 x^2 ; x^3 (2+3i) = (2-3i)x^3 ; k turns to 0 0 0 1 ; (d x^3) 1 = 3x^2
ALL CHECKS PASS
```

### Lean

Lean proves the three theorems for every coefficient ring, and checks the worked numbers.

- Take any maps $`\sigma`$ and $`\delta`$ from $`R`$ to itself. Then a ring with the rule and unique normal forms exists exactly when $`\sigma`$ is a ring map and $`\delta`$ a $`\sigma`$-derivation.
- Suppose $`R`$ is a domain and $`\sigma`$ is one-to-one. Then a product's top term is $`a_m \sigma^m(b_n) x^{m+n}`$, with that coefficient not 0.
- Under the same conditions, degrees add and $`R[x; \sigma, \delta]`$ is again a domain.
- Suppose $`R`$ is left Noetherian and $`\sigma`$ is an automorphism. Then $`R[x; \sigma, \delta]`$ is left Noetherian.
- The worked table's first two pieces are $`4 + 3i`$ and $`7 - i`$.
- The last two, after $`x`$ conjugates its coefficient, are $`2 + 11i`$ and $`-9 + 13i`$.
- In the quaternions, $`pq = 13 - 10i + 9j + 10k`$.
- The sizes of $`p`$ and $`q`$ are 30 and 15, and the size of $`pq`$ is 450.
- The quarter turn gives $`u v \bar u = -2i + 4j + 10k`$.
- Take $`f = x^5 + 2`$, as in the Weyl algebra example. Then the derivative of $`x^3 f`$ is $`8x^7 + 6x^2`$.
- Let $`y`$ act on $`\mathbb{Q}[y]`$ by multiplication and $`x`$ by $`f(y) \mapsto f(2y)`$. Then $`(yx)(yx)`$ sends $`1 + y + y^3`$ to $`128y^5 + 8y^3 + 2y^2`$.

The quaternion quotient, the Weyl algebra's Ore rewrite and the What breaks rings are left to the Python and Rust checks.

```lean
-- Ore extensions: the rule x r = σ(r) x + δ(r) gives a ring with unique left normal forms exactly when σ is a ring map and δ a σ-derivation, degrees then add and the ring is a domain when R is a domain and σ is one-to-one, and it is left Noetherian when R is and σ is an automorphism.
import Mathlib.RingTheory.Noetherian.Defs
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.Ring.Equiv
import Mathlib.Algebra.Quaternion
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Algebra.Polynomial.Derivative

universe u v

/-- `S` is the Ore extension `R[x; σ, δ]`: the ring map `ι` puts the coefficients `R` inside `S`,
the variable `x` moves past every coefficient by the one rule `x r = σ(r) x + δ(r)`, and every
element of `S` is `∑ a_k x^k`, coefficients on the left, for exactly one finite list `a`
(the normal form). Mathlib has only the case `δ = 0` (`SkewPolynomial`, with `σ` given as an
action), so the card's ring is described by these properties. -/
def IsOreExtension {R : Type u} {S : Type v} [Ring R] [Ring S]
    (σ δ : R → R) (ι : R →+* S) (x : S) : Prop :=
  (∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) ∧
    Function.Bijective (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k)

namespace OreHelp

variable {R : Type u} {S : Type v} [Ring R] [Ring S]

/-- Elements `∑_{k<d} ι(c_k) x^k`: normal forms of degree below `d`. -/
def low (ι : R →+* S) (x : S) (d : ℕ) : AddSubgroup S where
  carrier := {s | ∃ c : ℕ → R, s = ∑ k ∈ Finset.range d, ι (c k) * x ^ k}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro _ _ ⟨c, rfl⟩ ⟨c', rfl⟩
    exact ⟨c + c', by simp [add_mul, Finset.sum_add_distrib]⟩
  neg_mem' := by
    rintro _ ⟨c, rfl⟩
    exact ⟨-c, by simp [neg_mul, Finset.sum_neg_distrib]⟩

theorem mem_low {ι : R →+* S} {x : S} {d : ℕ} {s : S} :
    s ∈ low ι x d ↔ ∃ c : ℕ → R, s = ∑ k ∈ Finset.range d, ι (c k) * x ^ k := Iff.rfl

theorem eq_zero_of_mem_low_zero {ι : R →+* S} {x : S} {s : S} (h : s ∈ low ι x 0) : s = 0 := by
  obtain ⟨c, rfl⟩ := h
  simp

theorem monomial_mem_low (ι : R →+* S) (x : S) {k d : ℕ} (hk : k < d) (r : R) :
    ι r * x ^ k ∈ low ι x d := by
  refine ⟨fun i => if i = k then r else 0, ?_⟩
  rw [Finset.sum_eq_single k]
  · simp
  · intro b _ hb; simp [hb]
  · intro h; exact absurd (Finset.mem_range.2 hk) h

theorem low_mono (ι : R →+* S) (x : S) {d d' : ℕ} (h : d ≤ d') : low ι x d ≤ low ι x d' := by
  rintro _ ⟨c, rfl⟩
  exact AddSubgroup.sum_mem _ fun k hk =>
    monomial_mem_low ι x (lt_of_lt_of_le (Finset.mem_range.1 hk) h) _

theorem sub_top_mem_low {ι : R →+* S} {x : S} {d : ℕ} {s : S} (h : s ∈ low ι x (d + 1)) :
    ∃ a : R, s - ι a * x ^ d ∈ low ι x d := by
  obtain ⟨c, rfl⟩ := h
  exact ⟨c d, ⟨c, by rw [Finset.sum_range_succ]; abel⟩⟩

theorem ι_mul_mem_low (ι : R →+* S) (x : S) {d : ℕ} (r : R) {s : S} (h : s ∈ low ι x d) :
    ι r * s ∈ low ι x d := by
  obtain ⟨c, rfl⟩ := h
  rw [Finset.mul_sum]
  exact AddSubgroup.sum_mem _ fun k hk => by
    rw [← mul_assoc, ← map_mul]; exact monomial_mem_low ι x (Finset.mem_range.1 hk) _

theorem mul_pow_mem_low (ι : R →+* S) (x : S) {d : ℕ} (l : ℕ) {s : S} (h : s ∈ low ι x d) :
    s * x ^ l ∈ low ι x (d + l) := by
  obtain ⟨c, rfl⟩ := h
  rw [Finset.sum_mul]
  exact AddSubgroup.sum_mem _ fun k hk => by
    rw [mul_assoc, ← pow_add]
    exact monomial_mem_low ι x (by have := Finset.mem_range.1 hk; omega) _

theorem x_mul_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) {d : ℕ} {s : S} (h : s ∈ low ι x d) :
    x * s ∈ low ι x (d + 1) := by
  obtain ⟨c, rfl⟩ := h
  rw [Finset.mul_sum]
  refine AddSubgroup.sum_mem _ fun k hk => ?_
  have hk := Finset.mem_range.1 hk
  rw [← mul_assoc, hx, add_mul, mul_assoc, ← pow_succ']
  exact add_mem (monomial_mem_low ι x (by omega) _) (monomial_mem_low ι x (by omega) _)

theorem x_pow_mul_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) {d : ℕ} (j : ℕ) {s : S}
    (h : s ∈ low ι x d) : x ^ j * s ∈ low ι x (d + j) := by
  induction j with
  | zero => simpa using h
  | succ j ih =>
    rw [pow_succ', mul_assoc, ← add_assoc]
    exact x_mul_mem_low hx ih

theorem x_pow_mul_ι_sub_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) (j : ℕ) (b : R) :
    x ^ j * ι b - ι (σ^[j] b) * x ^ j ∈ low ι x j := by
  induction j with
  | zero => simp
  | succ j ih =>
    have e : x ^ (j + 1) * ι b - ι (σ^[j + 1] b) * x ^ (j + 1) =
        x * (x ^ j * ι b - ι (σ^[j] b) * x ^ j) + ι (δ (σ^[j] b)) * x ^ j := by
      rw [Function.iterate_succ_apply', mul_sub, ← mul_assoc x (ι _), hx, pow_succ']
      noncomm_ring
    rw [e]
    exact add_mem (x_mul_mem_low hx ih) (monomial_mem_low ι x (by omega) _)


theorem term_sub_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) (i l : ℕ) (a b : R) :
    ι a * x ^ i * (ι b * x ^ l) - ι (a * σ^[i] b) * x ^ (i + l) ∈ low ι x (i + l) := by
  have e : ι a * x ^ i * (ι b * x ^ l) - ι (a * σ^[i] b) * x ^ (i + l) =
      (ι a * (x ^ i * ι b - ι (σ^[i] b) * x ^ i)) * x ^ l := by
    rw [map_mul, pow_add]; noncomm_ring
  rw [e]
  exact mul_pow_mem_low ι x l (ι_mul_mem_low ι x a (x_pow_mul_ι_sub_mem_low hx i b))

theorem term_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) {i l d : ℕ} (h : i + l < d) (a b : R) :
    ι a * x ^ i * (ι b * x ^ l) ∈ low ι x d := by
  have := add_mem (low_mono ι x h.le (term_sub_mem_low hx i l a b))
    (monomial_mem_low ι x h (a * σ^[i] b))
  simpa using this

theorem mul_sub_top_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) (m n : ℕ) (a b : ℕ → R) :
    (∑ k ∈ Finset.range (m + 1), ι (a k) * x ^ k) *
        (∑ k ∈ Finset.range (n + 1), ι (b k) * x ^ k) -
      ι (a m * σ^[m] (b n)) * x ^ (m + n) ∈ low ι x (m + n) := by
  rw [Finset.sum_mul_sum, Finset.sum_range_succ, Finset.sum_range_succ (fun j => _ * _)]
  have h1 : ∑ i ∈ Finset.range m, ∑ j ∈ Finset.range (n + 1),
      ι (a i) * x ^ i * (ι (b j) * x ^ j) ∈ low ι x (m + n) :=
    AddSubgroup.sum_mem _ fun i hi => AddSubgroup.sum_mem _ fun j hj =>
      term_mem_low hx (by have := Finset.mem_range.1 hi; have := Finset.mem_range.1 hj; omega) _ _
  have h2 : ∑ j ∈ Finset.range n, ι (a m) * x ^ m * (ι (b j) * x ^ j) ∈ low ι x (m + n) :=
    AddSubgroup.sum_mem _ fun j hj =>
      term_mem_low hx (by have := Finset.mem_range.1 hj; omega) _ _
  have h3 := term_sub_mem_low hx m n (a m) (b n)
  have := add_mem (add_mem h1 h2) h3
  convert this using 1
  abel

/-- The normal-form map as an additive map. -/
noncomputable def nf (ι : R →+* S) (x : S) : (ℕ →₀ R) →+ S :=
  Finsupp.liftAddHom fun k => (AddMonoidHom.mulRight (x ^ k)).comp (ι : R →+ S)

theorem nf_apply (ι : R →+* S) (x : S) (a : ℕ →₀ R) :
    nf ι x a = a.sum fun k c => ι c * x ^ k := by
  simp [nf, Finsupp.liftAddHom_apply]; rfl

theorem nf_range_sum (ι : R →+* S) (x : S) (d : ℕ) (c : ℕ → R) :
    ∑ k ∈ Finset.range d, ι (c k) * x ^ k =
      nf ι x (∑ k ∈ Finset.range d, Finsupp.single k (c k)) := by
  simp [map_sum, nf]

theorem nf_eq_range_sum (ι : R →+* S) (x : S) (a : ℕ →₀ R) (ha : a ≠ 0) :
    ∃ m, a m ≠ 0 ∧ (a.sum fun k c => ι c * x ^ k) =
      ∑ k ∈ Finset.range (m + 1), ι (a k) * x ^ k := by
  have hne : a.support.Nonempty := Finsupp.support_nonempty_iff.2 ha
  refine ⟨a.support.max' hne, Finsupp.mem_support_iff.1 (a.support.max'_mem hne), ?_⟩
  apply Finsupp.sum_of_support_subset
  · intro k hk
    exact Finset.mem_range.2 (Nat.lt_succ_of_le (a.support.le_max' k hk))
  · intro i _; simp

theorem mem_low_of_nf (ι : R →+* S) (x : S) (a : ℕ →₀ R) :
    ∃ d, (a.sum fun k c => ι c * x ^ k) ∈ low ι x d := by
  by_cases ha : a = 0
  · exact ⟨0, by simp [ha]⟩
  obtain ⟨m, -, h⟩ := nf_eq_range_sum ι x a ha
  exact ⟨m + 1, ⟨a, h⟩⟩


theorem coeff_unique {ι : R →+* S} {x : S}
    (hinj : Function.Injective (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k))
    {a b a' b' : R} (h : ι a * x + ι b = ι a' * x + ι b') : a = a' ∧ b = b' := by
  have e : ∀ p q : R, ι p * x + ι q =
      (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k) (Finsupp.single 1 p + Finsupp.single 0 q) := by
    intro p q
    simp only
    rw [← nf_apply, map_add]
    simp [nf]
  rw [e, e] at h
  have h' := hinj h
  have h1 := congrArg (fun f => f 1) h'
  have h0 := congrArg (fun f => f 0) h'
  simp at h1 h0
  exact ⟨h1, h0⟩

theorem end_mul_apply {M : Type*} [AddCommGroup M] (f g : AddMonoid.End M) (v : M) :
    (f * g) v = f (g v) := rfl

/-- Evaluation at a vector, as an additive map on endomorphisms. -/
def evalAt {M : Type*} [AddCommGroup M] (v : M) : AddMonoid.End M →+ M where
  toFun f := f v
  map_zero' := rfl
  map_add' _ _ := rfl

theorem end_sum_apply {M : Type*} [AddCommGroup M] {α : Type*} (s : Finset α)
    (f : α → AddMonoid.End M) (v : M) : (∑ i ∈ s, f i) v = ∑ i ∈ s, f i v :=
  map_sum (evalAt v) f s

/-- Left multiplication by `r`, coefficientwise, on `ℕ →₀ R`. -/
noncomputable def lmul0 (r : R) : AddMonoid.End (ℕ →₀ R) :=
  Finsupp.mapRange.addMonoidHom (AddMonoidHom.mulLeft r)

theorem lmul0_apply (r : R) (f : ℕ →₀ R) (k : ℕ) : lmul0 r f k = r * f k := rfl

/-- Left multiplication as a ring map into the endomorphisms of `ℕ →₀ R`. -/
noncomputable def lmul : R →+* AddMonoid.End (ℕ →₀ R) where
  toFun := lmul0
  map_one' := by ext; simp [lmul0_apply]
  map_mul' r s := by ext; simp [lmul0_apply, mul_assoc]
  map_zero' := by ext; simp [lmul0_apply]
  map_add' r s := by ext; simp [lmul0_apply, add_mul]; rfl

theorem lmul_single (r : R) (k : ℕ) (c : R) :
    lmul r (Finsupp.single k c) = Finsupp.single k (r * c) := by
  ext i
  show r * Finsupp.single k c i = _
  simp [Finsupp.single_apply]

/-- The action of the variable: `c t^k ↦ σ(c) t^(k+1) + δ(c) t^k`. -/
noncomputable def xop (σa δa : R →+ R) : AddMonoid.End (ℕ →₀ R) :=
  Finsupp.liftAddHom fun k => (Finsupp.singleAddHom (k + 1)).comp σa + (Finsupp.singleAddHom k).comp δa

theorem xop_single (σa δa : R →+ R) (k : ℕ) (c : R) :
    xop σa δa (Finsupp.single k c) = Finsupp.single (k + 1) (σa c) + Finsupp.single k (δa c) := by
  show (Finsupp.liftAddHom fun k => (Finsupp.singleAddHom (k + 1)).comp σa +
    (Finsupp.singleAddHom k).comp δa : (ℕ →₀ R) →+ (ℕ →₀ R)) (Finsupp.single k c) = _
  rw [Finsupp.liftAddHom_apply_single]
  rfl

theorem xop_mul_lmul (σa δa : R →+ R) (hσmul : ∀ r s, σa (r * s) = σa r * σa s)
    (hδmul : ∀ r s, δa (r * s) = σa r * δa s + δa r * s) (r : R) :
    xop σa δa * lmul r = lmul (σa r) * xop σa δa + lmul (δa r) := by
  refine Finsupp.addHom_ext fun k c => ?_
  show xop σa δa (lmul r (Finsupp.single k c)) =
    lmul (σa r) (xop σa δa (Finsupp.single k c)) + lmul (δa r) (Finsupp.single k c)
  simp only [lmul_single, xop_single, map_add, hσmul, hδmul, Finsupp.single_add]
  abel

/-- The subring generated by the coefficients and the variable. -/
noncomputable def oreSub (σa δa : R →+ R) : Subring (AddMonoid.End (ℕ →₀ R)) :=
  Subring.closure (Set.range lmul ∪ {xop σa δa})

theorem closure_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) :
    ∀ p ∈ Subring.closure (Set.range ι ∪ {x}), ∃ d, p ∈ low ι x d := by
  have hmul : ∀ p ∈ Subring.closure (Set.range ι ∪ {x}), ∀ s : S,
      (∃ d, s ∈ low ι x d) → ∃ d, p * s ∈ low ι x d := by
    intro p hp
    induction hp using Subring.closure_induction with
    | mem p hp =>
      rintro s ⟨d, hd⟩
      rcases hp with ⟨r, rfl⟩ | hp
      · exact ⟨d, ι_mul_mem_low ι x r hd⟩
      · rw [Set.mem_singleton_iff.1 hp]; exact ⟨d + 1, x_mul_mem_low hx hd⟩
    | zero => intro s _; exact ⟨0, by rw [zero_mul]; exact zero_mem _⟩
    | one => intro s hs; simpa only [one_mul] using hs
    | add p q _ _ hp hq =>
      intro s hs
      obtain ⟨d1, h1⟩ := hp s hs
      obtain ⟨d2, h2⟩ := hq s hs
      exact ⟨max d1 d2, by
        rw [add_mul]
        exact add_mem (low_mono ι x (le_max_left _ _) h1) (low_mono ι x (le_max_right _ _) h2)⟩
    | neg p _ hp =>
      intro s hs
      obtain ⟨d, h⟩ := hp s hs
      exact ⟨d, by rw [neg_mul]; exact neg_mem h⟩
    | mul p q _ _ hp hq =>
      intro s hs
      obtain ⟨d, h⟩ := hp (q * s) (hq s hs)
      exact ⟨d, by rw [mul_assoc]; exact h⟩
  intro p hp
  have h1 : (1 : S) ∈ low ι x 1 := by
    have := monomial_mem_low ι x Nat.zero_lt_one 1
    rwa [map_one, pow_zero, one_mul] at this
  obtain ⟨d, h⟩ := hmul p hp 1 ⟨1, h1⟩
  exact ⟨d, by rwa [mul_one] at h⟩

theorem nf_of_mem_low {ι : R →+* S} {x : S} {d : ℕ} {s : S} (h : s ∈ low ι x d) :
    ∃ a : ℕ →₀ R, nf ι x a = s := by
  obtain ⟨c, rfl⟩ := h
  exact ⟨_, (nf_range_sum ι x d c).symm⟩

theorem exists_ore (σa δa : R →+ R) (hσmul : ∀ r s, σa (r * s) = σa r * σa s) (hσone : σa 1 = 1)
    (hδmul : ∀ r s, δa (r * s) = σa r * δa s + δa r * s) :
    ∃ (S : Type u) (_ : Ring S) (ι : R →+* S) (x : S), IsOreExtension σa δa ι x := by
  have hrel := xop_mul_lmul σa δa hσmul hδmul
  have hδ1 : δa 1 = 0 := by
    have := hδmul 1 1
    rw [hσone, one_mul, mul_one] at this
    simpa using this
  have hXpow : ∀ k : ℕ, (xop σa δa ^ k) (Finsupp.single 0 1) = Finsupp.single k 1 := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [pow_succ', end_mul_apply, ih, xop_single, hσone, hδ1, Finsupp.single_zero, add_zero]
  have hF : ∀ a : ℕ →₀ R, (nf lmul (xop σa δa) a) (Finsupp.single 0 1) = a := by
    intro a
    conv_rhs => rw [← Finsupp.sum_single a]
    rw [nf_apply]
    simp only [Finsupp.sum]
    rw [end_sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [end_mul_apply, hXpow, lmul_single, mul_one]
  have hL : ∀ r, lmul r ∈ oreSub σa δa := fun r => Subring.subset_closure (Or.inl ⟨r, rfl⟩)
  have hX : xop σa δa ∈ oreSub σa δa := Subring.subset_closure (Or.inr rfl)
  let ι : R →+* oreSub σa δa := lmul.codRestrict (oreSub σa δa) hL
  let x : oreSub σa δa := ⟨xop σa δa, hX⟩
  have hcoe : ∀ a : ℕ →₀ R, ((a.sum fun k c => ι c * x ^ k : oreSub σa δa) :
      AddMonoid.End (ℕ →₀ R)) = nf lmul (xop σa δa) a := by
    intro a
    rw [nf_apply, ← (oreSub σa δa).subtype_apply, map_finsuppSum]
    rfl
  refine ⟨oreSub σa δa, inferInstance, ι, x, fun r => Subtype.ext (hrel r), fun a b h => ?_,
    fun s => ?_⟩
  · have := congrArg (fun s : oreSub σa δa => (s : AddMonoid.End (ℕ →₀ R)) (Finsupp.single 0 1)) h
    simpa only [hcoe, hF] using this
  · obtain ⟨d, hd⟩ := closure_mem_low hrel s.1 s.2
    obtain ⟨a, ha⟩ := nf_of_mem_low hd
    exact ⟨a, Subtype.ext ((hcoe a).trans ha)⟩

/-- Leading coefficients in degree `n` of the elements of a left ideal `I` (with `0`). -/
def lc (ι : R →+* S) (x : S) (I : Ideal S) (n : ℕ) : Ideal R where
  carrier := {a | ∃ s ∈ I, s - ι a * x ^ n ∈ low ι x n}
  add_mem' := by
    rintro a b ⟨s, hs, hs'⟩ ⟨t, ht, ht'⟩
    refine ⟨s + t, add_mem hs ht, ?_⟩
    convert add_mem hs' ht' using 1
    rw [map_add, add_mul]; abel
  zero_mem' := ⟨0, zero_mem _, by simp⟩
  smul_mem' c a := by
    rintro ⟨s, hs, hs'⟩
    refine ⟨ι c * s, I.mul_mem_left _ hs, ?_⟩
    convert ι_mul_mem_low ι x c hs' using 1
    rw [smul_eq_mul, map_mul, mul_sub, mul_assoc]

theorem mem_lc {ι : R →+* S} {x : S} {I : Ideal S} {n : ℕ} {a : R} :
    a ∈ lc ι x I n ↔ ∃ s ∈ I, s - ι a * x ^ n ∈ low ι x n := Iff.rfl

theorem lc_mono {ι : R →+* S} {x : S} {I J : Ideal S} (h : I ≤ J) (n : ℕ) :
    lc ι x I n ≤ lc ι x J n := by
  rintro a ⟨s, hs, hs'⟩
  exact ⟨s, h hs, hs'⟩

theorem lc_succ {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) {I : Ideal S} {n : ℕ} {a : R}
    (h : a ∈ lc ι x I n) : σ a ∈ lc ι x I (n + 1) := by
  obtain ⟨s, hs, hs'⟩ := h
  refine ⟨x * s, I.mul_mem_left _ hs, ?_⟩
  have e : x * s - ι (σ a) * x ^ (n + 1) =
      x * (s - ι a * x ^ n) + ι (δ a) * x ^ n := by
    rw [pow_succ', mul_sub, ← mul_assoc x (ι a), hx]
    noncomm_ring
  rw [e]
  exact add_mem (x_mul_mem_low hx hs') (monomial_mem_low ι x (Nat.lt_succ_self n) _)

theorem le_of_lc_le {ι : R →+* S} {x : S} (hall : ∀ s : S, ∃ d, s ∈ low ι x d)
    {I J : Ideal S} (hIJ : I ≤ J) (h : ∀ n, lc ι x J n ≤ lc ι x I n) : J ≤ I := by
  have key : ∀ d, ∀ s ∈ J, s ∈ low ι x d → s ∈ I := by
    intro d
    induction d with
    | zero =>
      intro s _ hs
      rw [eq_zero_of_mem_low_zero hs]
      exact zero_mem _
    | succ d ih =>
      intro s hsJ hs
      obtain ⟨a, ha⟩ := sub_top_mem_low hs
      obtain ⟨t, htI, ht⟩ := h d ⟨s, hsJ, ha⟩
      have hst : s - t ∈ I := by
        refine ih _ (sub_mem hsJ (hIJ htI)) ?_
        have := sub_mem ha ht
        rwa [sub_sub_sub_cancel_right] at this
      have := add_mem hst htI
      rwa [sub_add_cancel] at this
  intro s hs
  obtain ⟨d, hd⟩ := hall s
  exact key d s hs hd

#print axioms mem_low
#print axioms eq_zero_of_mem_low_zero
#print axioms monomial_mem_low
#print axioms low_mono
#print axioms sub_top_mem_low
#print axioms ι_mul_mem_low
#print axioms mul_pow_mem_low
#print axioms x_mul_mem_low
#print axioms x_pow_mul_mem_low
#print axioms x_pow_mul_ι_sub_mem_low
#print axioms term_sub_mem_low
#print axioms term_mem_low
#print axioms mul_sub_top_mem_low
#print axioms nf_apply
#print axioms nf_range_sum
#print axioms nf_eq_range_sum
#print axioms mem_low_of_nf
#print axioms coeff_unique
#print axioms end_mul_apply
#print axioms end_sum_apply
#print axioms lmul0_apply
#print axioms lmul_single
#print axioms xop_single
#print axioms xop_mul_lmul
#print axioms closure_mem_low
#print axioms nf_of_mem_low
#print axioms exists_ore
#print axioms mem_lc
#print axioms lc_mono
#print axioms lc_succ
#print axioms le_of_lc_le

end OreHelp

/-- **Skew Hilbert basis theorem.** If every left ideal of `R` is finitely generated (`R` is left
Noetherian) and `σ` is an automorphism of `R` (a ring map with an inverse), then every left ideal
of the Ore extension `R[x; σ, δ]` is finitely generated: it is left Noetherian too.
(Mathlib's `IsNoetherianRing` is the left version: `R` as a left module over itself.) -/
theorem ore_extension_isNoetherianRing_of_automorphism
    {R : Type u} {S : Type v} [Ring R] [Ring S] [IsNoetherianRing R]
    (σ : R ≃+* R) (δ : R →+ R) (hδ : ∀ r s : R, δ (r * s) = σ r * δ s + δ r * s)
    (ι : R →+* S) (x : S) (hS : IsOreExtension σ δ ι x) :
    IsNoetherianRing S := by
  have hx := hS.1
  have hall : ∀ s : S, ∃ d, s ∈ OreHelp.low ι x d := by
    intro s
    obtain ⟨a, rfl⟩ := hS.2.2 s
    exact OreHelp.mem_low_of_nf ι x a
  -- the twisted leading-coefficient ideals
  let Φ : Ideal S → ℕ → Ideal R := fun I n => Ideal.comap ((σ : R →+* R) ^ n) (OreHelp.lc ι x I n)
  have memΦ : ∀ I n b, b ∈ Φ I n ↔ (⇑σ)^[n] b ∈ OreHelp.lc ι x I n := by
    intro I n b
    simp [Φ, RingHom.coe_pow]
  have Φ_succ : ∀ I n, Φ I n ≤ Φ I (n + 1) := by
    intro I n b hb
    rw [memΦ] at hb ⊢
    rw [Function.iterate_succ_apply']
    exact OreHelp.lc_succ hx hb
  have Φ_mono : ∀ I, Monotone (Φ I) := fun I => monotone_nat_of_le_succ (Φ_succ I)
  have Φ_monoI : ∀ {I J : Ideal S}, I ≤ J → ∀ n, Φ I n ≤ Φ J n := by
    intro I J h n b hb
    rw [memΦ] at hb ⊢
    exact OreHelp.lc_mono h n hb
  have lc_of_Φ : ∀ {I J : Ideal S} n, Φ I n ≤ Φ J n → OreHelp.lc ι x I n ≤ OreHelp.lc ι x J n := by
    intro I J n h a ha
    obtain ⟨b, rfl⟩ := σ.surjective.iterate n a
    exact (memΦ J n b).1 (h ((memΦ I n b).2 ha))
  have hR := (monotone_stabilizes_iff_noetherian (R := R) (M := R)).2 inferInstance
  refine (monotone_stabilizes_iff_noetherian (R := S) (M := S)).1 fun f => ?_
  let G : ℕ →o Ideal R := ⟨fun n => ⨆ k, Φ (f k) n, fun n n' h => iSup_mono fun k => Φ_mono _ h⟩
  obtain ⟨N, hN⟩ := hR G
  choose K hK using fun n => hR ⟨fun k => Φ (f k) n, fun k k' h => Φ_monoI (f.mono h) n⟩
  let K0 := (Finset.range (N + 1)).sup K
  have hKle : ∀ n, n ≤ N → K n ≤ K0 := fun n hn =>
    Finset.le_sup (f := K) (Finset.mem_range.2 (Nat.lt_succ_of_le hn))
  refine ⟨K0, fun m hm => le_antisymm (f.mono hm) ?_⟩
  refine OreHelp.le_of_lc_le hall (f.mono hm) fun n => lc_of_Φ n ?_
  rcases le_or_gt n N with hn | hn
  · have e1 : Φ (f (K n)) n = Φ (f K0) n := hK n K0 (hKle n hn)
    have e2 : Φ (f (K n)) n = Φ (f m) n := hK n m ((hKle n hn).trans hm)
    rw [← e2, e1]
  · have hGN : G N ≤ Φ (f K0) N := by
      refine iSup_le fun k => ?_
      rcases le_total k K0 with hk | hk
      · exact Φ_monoI (f.mono hk) N
      · have e1 : Φ (f (K N)) N = Φ (f K0) N := hK N K0 (hKle N le_rfl)
        have e2 : Φ (f (K N)) N = Φ (f k) N := hK N k ((hKle N le_rfl).trans hk)
        rw [← e2, e1]
    calc Φ (f m) n ≤ G n := le_iSup (fun k => Φ (f k) n) m
      _ = G N := (hN n hn.le).symm
      _ ≤ Φ (f K0) N := hGN
      _ ≤ Φ (f K0) n := Φ_mono _ hn.le

/-- **The rule is consistent exactly when the twist is.** For maps `σ, δ : R → R`, some ring
`R[x; σ, δ]` with the rule `x r = σ(r) x + δ(r)` and unique left normal forms exists exactly when
`σ` is a ring endomorphism (it respects sums and products and sends 1 to 1) and `δ` is a
`σ`-derivation (it respects sums and obeys `δ(r s) = σ(r) δ(s) + δ(r) s`). -/
theorem ore_extension_exists_iff_sigma_ring_map_and_delta_sigma_derivation
    {R : Type u} [Ring R] (σ δ : R → R) :
    (∃ (S : Type u) (_ : Ring S) (ι : R →+* S) (x : S), IsOreExtension σ δ ι x) ↔
      ((∀ r s : R, σ (r + s) = σ r + σ s) ∧ (∀ r s : R, σ (r * s) = σ r * σ s) ∧ σ 1 = 1 ∧
        (∀ r s : R, δ (r + s) = δ r + δ s) ∧ (∀ r s : R, δ (r * s) = σ r * δ s + δ r * s)) := by
  constructor
  · rintro ⟨S, _, ι, x, hx, hinj, -⟩
    have hadd : ∀ r s : R, σ (r + s) = σ r + σ s ∧ δ (r + s) = δ r + δ s := by
      intro r s
      apply OreHelp.coeff_unique hinj
      rw [← hx, map_add, mul_add, hx, hx, map_add, map_add]
      noncomm_ring
    have hmul : ∀ r s : R, σ (r * s) = σ r * σ s ∧ δ (r * s) = σ r * δ s + δ r * s := by
      intro r s
      apply OreHelp.coeff_unique hinj
      rw [← hx, map_mul, ← mul_assoc, hx, add_mul, mul_assoc, hx, map_mul, map_add, map_mul,
        map_mul]
      noncomm_ring
    have hone : σ 1 = 1 ∧ δ 1 = 0 := by
      apply OreHelp.coeff_unique hinj
      rw [← hx]
      simp
    exact ⟨fun r s => (hadd r s).1, fun r s => (hmul r s).1, hone.1, fun r s => (hadd r s).2,
      fun r s => (hmul r s).2⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    exact OreHelp.exists_ore (AddMonoidHom.mk' σ h1) (AddMonoidHom.mk' δ h4) h2 h3 h5

/-- **Degrees add, so the Ore extension is a domain.** If `R` is a domain and `σ` is one-to-one,
then for `f = a_m x^m + ⋯ + a_0` and `g = b_n x^n + ⋯ + b_0` with `a_m ≠ 0` and `b_n ≠ 0`, the
product `f g` is `a_m σ^m(b_n) x^(m+n)` plus lower powers of `x`, and that top coefficient is not
0; so `deg (f g) = deg f + deg g`, and `R[x; σ, δ]` has no zero divisors. -/
theorem ore_extension_degrees_add_and_isDomain
    {R : Type u} {S : Type v} [Ring R] [IsDomain R] [Ring S]
    (σ : R →+* R) (hσ : Function.Injective σ)
    (δ : R →+ R) (hδ : ∀ r s : R, δ (r * s) = σ r * δ s + δ r * s)
    (ι : R →+* S) (x : S) (hS : IsOreExtension σ δ ι x) :
    (∀ (m n : ℕ) (a b : ℕ → R), a m ≠ 0 → b n ≠ 0 →
      a m * σ^[m] (b n) ≠ 0 ∧
      ∃ c : ℕ → R,
        (∑ k ∈ Finset.range (m + 1), ι (a k) * x ^ k) *
            (∑ k ∈ Finset.range (n + 1), ι (b k) * x ^ k) =
          ι (a m * σ^[m] (b n)) * x ^ (m + n) + ∑ k ∈ Finset.range (m + n), ι (c k) * x ^ k) ∧
    IsDomain S := by
  have hx := hS.1
  have hdeg : ∀ (m n : ℕ) (a b : ℕ → R), a m ≠ 0 → b n ≠ 0 →
      a m * σ^[m] (b n) ≠ 0 ∧
      ∃ c : ℕ → R,
        (∑ k ∈ Finset.range (m + 1), ι (a k) * x ^ k) *
            (∑ k ∈ Finset.range (n + 1), ι (b k) * x ^ k) =
          ι (a m * σ^[m] (b n)) * x ^ (m + n) + ∑ k ∈ Finset.range (m + n), ι (c k) * x ^ k := by
    intro m n a b ha hb
    refine ⟨mul_ne_zero ha ?_, ?_⟩
    · intro h0
      apply hb
      apply hσ.iterate m
      rw [h0, Function.iterate_fixed (map_zero σ)]
    · obtain ⟨c, hc⟩ := OreHelp.mul_sub_top_mem_low hx m n a b
      exact ⟨c, by rw [← hc]; abel⟩
  refine ⟨hdeg, ?_⟩
  have hinj := hS.2.1
  have hsurj := hS.2.2
  have hnf : ∀ a : ℕ →₀ R, (a.sum fun k c => ι c * x ^ k) = OreHelp.nf ι x a :=
    fun a => (OreHelp.nf_apply ι x a).symm
  have : Nontrivial S := by
    refine ⟨⟨1, 0, fun h => ?_⟩⟩
    have h1 : (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k) (Finsupp.single 0 1) =
        (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k) 0 := by
      simp [Finsupp.sum_single_index, h]
    have := hinj h1
    simpa using congrArg (fun f => f 0) this
  have : NoZeroDivisors S := by
    refine ⟨fun {f g} hfg => ?_⟩
    by_contra hne
    push Not at hne
    obtain ⟨a, rfl⟩ := hsurj f
    obtain ⟨b, rfl⟩ := hsurj g
    have ha : a ≠ 0 := by rintro rfl; exact hne.1 (by simp)
    have hb : b ≠ 0 := by rintro rfl; exact hne.2 (by simp)
    obtain ⟨m, ham, hma⟩ := OreHelp.nf_eq_range_sum ι x a ha
    obtain ⟨n, hbn, hnb⟩ := OreHelp.nf_eq_range_sum ι x b hb
    obtain ⟨htop, c, hc⟩ := hdeg m n a b ham hbn
    simp only at hfg
    rw [hma, hnb, hc] at hfg
    set t := a m * σ^[m] (b n)
    have key : OreHelp.nf ι x (Finsupp.single (m + n) t +
        ∑ k ∈ Finset.range (m + n), Finsupp.single k (c k)) = OreHelp.nf ι x 0 := by
      rw [map_add, ← OreHelp.nf_range_sum, map_zero, ← hfg]
      simp [OreHelp.nf]
    rw [← hnf, ← hnf] at key
    have := congrArg (fun f => f (m + n)) (hinj key)
    simp only [Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.finsetSum_apply,
      Finsupp.coe_zero, Pi.zero_apply] at this
    rw [Finset.sum_eq_zero (fun k hk => by
      rw [Finsupp.single_apply, if_neg (by have := Finset.mem_range.1 hk; omega)]),
      add_zero] at this
    exact htop this
  exact NoZeroDivisors.to_isDomain S

-- Worked numbers. In ℂ[x; conj] the four pieces of p q, with x z = conj(z) x:
-- (1+2i)(2-i) = 4+3i, (1+2i)(1-3i) = 7-i, (3+4i)(2+i) = 2+11i, (3+4i)(1+3i) = -9+13i.
example : (⟨1, 2⟩ * ⟨2, -1⟩ : GaussianInt) = ⟨4, 3⟩ ∧ (⟨1, 2⟩ * ⟨1, -3⟩ : GaussianInt) = ⟨7, -1⟩ ∧
    (⟨3, 4⟩ * star ⟨2, -1⟩ : GaussianInt) = ⟨2, 11⟩ ∧
    (⟨3, 4⟩ * star ⟨1, -3⟩ : GaussianInt) = ⟨-9, 13⟩ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [Zsqrtd.star_mk]

-- Setting x^2 = -1: (4+3i) - (-9+13i) = 13-10i, so p q = 13 - 10i + 9j + 10k, as Hamilton's table says.
example : (⟨1, 2, 3, 4⟩ * ⟨2, -1, 1, -3⟩ : Quaternion ℤ) = ⟨13, -10, 9, 10⟩ := by
  ext <;> simp

-- Sizes multiply: 30 × 15 = 450.
example : Quaternion.normSq (⟨1, 2, 3, 4⟩ : Quaternion ℤ) = 30 ∧
    Quaternion.normSq (⟨2, -1, 1, -3⟩ : Quaternion ℤ) = 15 ∧
    Quaternion.normSq (⟨13, -10, 9, 10⟩ : Quaternion ℤ) = 450 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [Quaternion.normSq_def'] <;> norm_num

-- The quarter turn: u = 1 + k, v = 2i + j + 5k, u v conj(u) = -2i + 4j + 10k = 2 (-i + 2j + 5k).
example : (⟨1, 0, 0, 1⟩ * ⟨0, 2, 1, 5⟩ * ⟨1, 0, 0, -1⟩ : Quaternion ℤ) = ⟨0, -2, 4, 10⟩ := by
  ext <;> simp

-- The Weyl algebra on f = x^5 + 2: (d x^3) f = (x^3 f)' = 8x^7 + 6x^2.
open Polynomial in
example : derivative ((X ^ 3 : ℚ[X]) * (X ^ 5 + 2)) = 8 * X ^ 7 + 6 * X ^ 2 := by
  have : (X ^ 3 : ℚ[X]) * (X ^ 5 + 2) = X ^ 8 + C 2 * X ^ 3 := by
    rw [C_ofNat]; ring
  rw [this, derivative_add, derivative_X_pow, derivative_C_mul_X_pow]
  simp only [Nat.cast_ofNat, C_ofNat, map_mul]
  norm_num

-- The quantum plane acting on ℚ[y], x by f(y) ↦ f(2y): (y x)(y x) sends 1 + y + y^3 to
-- 128y^5 + 8y^3 + 2y^2.
open Polynomial in
example :
    let T : ℚ[X] → ℚ[X] := fun f => X * f.comp (C 2 * X)
    T (T (1 + X + X ^ 3)) = 128 * X ^ 5 + 8 * X ^ 3 + 2 * X ^ 2 := by
  intro T
  simp only [T, mul_comp, add_comp, one_comp, X_comp, pow_comp, C_comp]
  simp only [C_ofNat]
  ring

#print axioms ore_extension_isNoetherianRing_of_automorphism
#print axioms ore_extension_exists_iff_sigma_ring_map_and_delta_sigma_derivation
#print axioms ore_extension_degrees_add_and_isDomain
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'OreHelp.mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.eq_zero_of_mem_low_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.monomial_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.low_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.sub_top_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.ι_mul_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.mul_pow_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.x_mul_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.x_pow_mul_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.x_pow_mul_ι_sub_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.term_sub_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.term_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.mul_sub_top_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.nf_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.nf_range_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.nf_eq_range_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.mem_low_of_nf' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.coeff_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.end_mul_apply' depends on axioms: [propext, Quot.sound]
'OreHelp.end_sum_apply' depends on axioms: [propext, Quot.sound]
'OreHelp.lmul0_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.lmul_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.xop_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.xop_mul_lmul' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.closure_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.nf_of_mem_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.exists_ore' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.mem_lc' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.lc_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.lc_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'OreHelp.le_of_lc_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'ore_extension_isNoetherianRing_of_automorphism' depends on axioms: [propext, Classical.choice, Quot.sound]
'ore_extension_exists_iff_sigma_ring_map_and_delta_sigma_derivation' depends on axioms: [propext, Classical.choice, Quot.sound]
'ore_extension_degrees_add_and_isDomain' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Each edit prints its answer, then the assert after it stops the run. The `try:` line prints all four answers, as a key.
> - Guess first: what is $`(yx)(yx)`$ in the quantum plane when $`\sigma(y) = 3y`$? In the line that sets `QP`, change `g(2)` to `g(3)`. Answer: $`3y^2x^2`$, one factor of the twist for each crossing.
> - Guess first: is $`x^3`$ central in $`\mathbb{C}[x; \sigma]`$, like $`x^2`$? Change `xx = omul(X, X, CJ)` to `xx = omul(omul(X, X, CJ), X, CJ)`. Answer: no, $`x^3 (2 + 3i) = (2 - 3i)x^3`$, because $`\sigma^3`$ is conjugation again.
> - Guess first: where does the quarter turn send $`v = k`$, pointing along its own axis? In the quarter-turn line, change `qel(0, 2, 1, 5)` to `qel(0, 0, 0, 1)`. Answer: `0 0 0 1`, so $`k`$ stays put.
> - Guess first: what does $`d x^3`$ do to the constant polynomial 1? Change `m2` to `[g(1)]`. Answer: $`3x^2`$, the derivative of $`x^3`$, which is the $`\delta`$ debris on its own.

---

## The usual mistake

> [!warning]
> **Reading the twist in the wrong direction.** The rule $`x y = 2 y x`$ says that moving $`x`$ to the right past $`y`$ multiplies by 2. Moving it back to the left divides by 2. So $`(yx)(yx) = 2y^2x^2`$, but $`(xy)(xy) = 8y^2x^2`$, which is $`\tfrac{1}{2} x^2y^2`$, not $`2x^2y^2`$. Books differ on which side the coefficients sit, and some write the rule as $`r x = x \sigma(r) + \delta(r)`$. Fix one convention and translate every quoted formula into it. Later cards swap the letters' roles and make $`x`$ the coefficient letter: there this card's ring reads $`yx = \tfrac{1}{2} xy`$, the Ore extension $`\mathbb{Q}[x][y; x \mapsto \tfrac{1}{2} x]`$.
>
> Smaller traps:
> - **Dropping the $`\delta`$ term.** In the Weyl algebra $`d x^3`$ is $`x^3 d + 3x^2`$, not $`x^3 d`$. The lost $`3x^2`$ is the product rule.
> - **Assuming degrees always add.** With $`\sigma(t) = 0`$, $`x t = 0`$. Degree arithmetic needs a domain and a one-to-one $`\sigma`$.
> - **Quotienting by a one-sided ideal.** $`x^2 + 1`$ works because it is central. A non-central element generates a left ideal that is not two-sided, and the quotient is not a ring.
> - **Forgetting the twist altogether.** Commuting $`x`$ with $`i`$ turns the quaternions into a ring with zero divisors, and the quarter turn sends $`v`$ to 0.

---

## Where you meet it in real life

- **Spacecraft and game engines.** Orientations are stored as quaternions, and the turn $`v \mapsto u v \bar u / |u|^2`$ is two products and a division. Each product is the twist rule $`x z = \bar z x`$ followed by $`x^2 = -1`$.
- **Computer algebra for differential equations.** Linear differential operators with polynomial coefficients form the Weyl algebra, an Ore extension. Common left multiples, found by the Ore condition, give operators that kill sums of solutions ([The Weyl algebra](02-weyl-algebras-and-differential-operators.md)).
- **Difference and $`q`$-difference equations.** The shift $`f(t) \mapsto f(t + 1)`$ or the scaling $`f(y) \mapsto f(2y)`$ is a $`\sigma`$, and recurrences become skew polynomials. The quantum plane's action $`x f(y) = f(2y)`$ is the code's road 2.
- **Codes for storage and networks.** Skew polynomial rings over finite fields, with $`\sigma`$ the Frobenius map, give rank-metric codes used for error correction in network coding.
- **Quantum groups.** The quantum plane and quantum affine spaces are the simplest coordinate rings of noncommutative geometry; their Noetherian property comes straight from this card.

> **Say it back**
> An Ore extension adds a variable x to a ring R with one rule: x r = sigma(r) x + delta(r). Associativity forces sigma to be a ring map and delta to obey a twisted product rule, and these are also enough. If R is a domain and sigma is one-to-one, the top coefficients multiply with a sigma twist and degrees add. If R is left Noetherian and sigma is invertible, the right leading coefficients of a left ideal form a stopping chain, so the new ring is left Noetherian. The quaternions, the quantum plane and the Weyl algebra all come from this one recipe.

---

## What this builds on

- [Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md): rings, ring maps and ideals, the language of every step here.
- [Polynomials behave like integers](../../03-Algebra/09-Rings%20and%20Fields/03-polynomials-behave-like-integers.md): degree, leading coefficients and why degrees add over a field. This card twists that arithmetic.
- [Hilbert's basis theorem](../01-Polynomial%20Systems/08-hilbert-basis-theorem.md): the commutative proof by leading terms, which Step 4 generalises.
- [Noetherian rings without commutativity](../12-Noncommutative%20Rings/11-noetherian-rings-and-hopkins-levitzki.md): left Noetherian rings and the basis theorem for $`R[x]`$, the case $`\sigma = \mathrm{id}`$, $`\delta = 0`$.
- [Division rings](../12-Noncommutative%20Rings/04-division-rings-wedderburn-and-frobenius.md): the quaternions and Frobenius's theorem, which this card rebuilds from $`\mathbb{C}[x; \sigma]`$.
- [Ore localisation and Goldie's theorem](../12-Noncommutative%20Rings/12-ore-localisation-and-goldies-theorem.md): the Ore condition and rings of fractions, which Step 5 applies to Ore extensions.

## Where this goes next

- [The Weyl algebra](02-weyl-algebras-and-differential-operators.md): the house example in full, $`dx = xd + 1`$ acting on polynomials, and why no pair of matrices obeys it.
- [Skew group rings and crossed products](03-skew-group-rings-and-crossed-products.md): twisting by a whole group of automorphisms instead of one $`\sigma`$.
- [Graded and filtered rings](04-graded-and-filtered-rings.md): filtering an Ore extension by degree, so its leading terms form a commutative ring.
- [Noncommutative Groebner bases and Bergman's diamond lemma](06-noncommutative-groebner-bases-and-the-diamond-lemma.md): when a set of rewriting rules, like the twist rule, gives unique normal forms.
- [Global dimension](08-global-dimension-of-rings.md): how adding one Ore variable raises the global dimension by at most one.
- [Quaternion algebras over Q](10-quaternion-algebras-over-the-rationals.md): the quaternion construction of this card, done over the rationals with other constants than $`-1`$.
- [The quantum plane](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/10-quantum-plane-and-q-binomial-coefficients.md): this card's quantum plane with the letters' roles swapped, where powers of $`x + y`$ expand with q-binomial coefficients.

The question this card leaves open: which twists $`(\sigma, \delta)`$ give rings that are really new, and which can be undone by a change of variable?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Ore, Oystein. "Theory of Non-Commutative Polynomials." *Annals of Mathematics* 34, no. 3 (1933): 480–508. [doi:10.2307/1968173](https://doi.org/10.2307/1968173). The original paper: polynomials with the rule $`x r = \sigma(r) x + \delta(r)`$, their degree and division.
- Goodearl, K. R., and R. B. Warfield, Jr. *An Introduction to Noncommutative Noetherian Rings*, 2nd ed. London Mathematical Society Student Texts 61, Cambridge University Press, 2004. [doi:10.1017/CBO9780511841699](https://doi.org/10.1017/CBO9780511841699). Chapters 1 and 2: skew polynomial rings, the Weyl algebra, quantum planes and the skew Hilbert basis theorem with right coefficients.
- McConnell, J. C., and J. C. Robson. *Noncommutative Noetherian Rings*. Graduate Studies in Mathematics 30, American Mathematical Society, 2001. [doi:10.1090/gsm/030](https://doi.org/10.1090/gsm/030). Chapter 1, section 2: the construction of Ore extensions, the universal property and their Noetherian and domain properties.
