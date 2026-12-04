# Linear algebraic groups: groups cut out by polynomial equations in matrices, and why every affine one over a field sits inside some GL_n

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → Linear algebraic groups

---

## General Overview

Turn a wheel by the angle whose cosine is 3/5 and whose sine is 4/5. Record the turn as the point $`g = (3/5, 4/5)`$ on the circle $`x^2 + y^2 = 1`$. Two such turns make the point $`(-7/25,\ 24/25)`$, again on the circle.

The rule that combined them is $`(x, y)(x', y') = (xx' - yy',\ xy' + x'y)`$: only multiplication and addition, so a polynomial. Undoing a turn is polynomial too: $`(x, y) \mapsto (x, -y)`$, so $`g^{-1} = (3/5, -4/5)`$. The circle with this rule is the rotation group $`\mathrm{SO}(2)`$.

A **linear algebraic group** is a group of this kind: its members are the points of an affine variety (the solution set of polynomial equations), and its product and inverse are polynomial maps. Once a group is a variety, algebraic geometry works on it, and three facts follow:

- **The field matters.** Over $`\mathbb{C}`$ the circle is the nonzero numbers under multiplication. Over $`\mathbb{R}`$ and over the three-element field $`\mathbb{F}_3`$ it is not.
- **A group splits into equal pieces.** The piece through the identity is a normal subgroup of finite index. Rotations and reflections together make 2 pieces.
- **"Linear" is earned.** Every group of this kind is a group of matrices. The circle sits in the 2 × 2 matrices, with $`g \mapsto`$ `[[3/5, 4/5], [-4/5, 3/5]]`.

The field is $`\mathbb{C}`$ unless a line names another one.

**A linear algebraic group is a group whose members are the points of a variety and whose product and inverse are polynomial maps; its identity component is a normal subgroup of finite index, and the translates of any polynomial function span a finite-dimensional space, which makes every such group a closed group of invertible matrices.**

**What kind of fact this is:** definitions (linear algebraic group, closed subgroup, identity component) and three theorems. The identity component has finite index, and the embedding into some $`\mathrm{GL}_n`$ exists: both are proved on this card in Why it works, over an algebraically closed field such as $`\mathbb{C}`$; over other fields the embedding is stated, with its source. That the image of a homomorphism is closed is stated, with its key step and a named source.

### The picture: the circle group and the multiplicative group, over the real numbers

<p align="center"><img src="../figures/linear-algebraic-groups.svg" alt="Left: the unit circle with the points e = (1, 0), g = (3/5, 4/5), g squared = (-7/25, 24/25) and g inverse = (3/5, -4/5). Right: the hyperbola uv = 1 with its two branches and the points e = (1, 1), a = (2, 1/2), a squared = (4, 1/4), a inverse = (1/2, 2) and -e = (-1, -1)." width="420"></p>

Real points only, both panels to the same scale. The real circle group is bounded; the multiplicative group $`\mathrm{G}_m`$, drawn as $`uv = 1`$, has two unbounded branches. Over $`\mathbb{C}`$ the two are one group (Step 2); over $`\mathbb{R}`$ they cannot be.

---

## The formula

Notation from shelf 02: the field $`k`$; the space $`\mathbb{A}^N`$ of lists of $`N`$ numbers; the coordinate ring $`k[V]`$ of polynomial functions on a variety $`V`$ ([Affine varieties](../02-Affine%20and%20Projective%20Varieties/01-affine-varieties-and-coordinate-rings.md)); closed sets (solution sets) and irreducible ones (not a union of two smaller closed sets) ([The Zariski topology](../02-Affine%20and%20Projective%20Varieties/02-zariski-topology-and-irreducibility.md)); regular maps, which are lists of polynomials ([Maps between varieties](../02-Affine%20and%20Projective%20Varieties/05-regular-and-rational-maps.md)).

An **affine algebraic group** is a closed set $`G`$ in some $`\mathbb{A}^N`$ with an identity point $`e`$, that is a group under regular maps:

```math
m : G \times G \to G,\ \ (g, h) \mapsto gh \qquad \iota : G \to G,\ \ g \mapsto g^{-1} \qquad \text{both polynomial in the coordinates}
```

**Read it aloud:** the members are the solutions of polynomial equations, and products and inverses are computed by polynomials in the coordinates.

"Linear algebraic group" means the same thing, as the embedding below justifies. The six groups the card uses:

| Group | Points | Product | Inverse |
| --- | --- | --- | --- |
| $`\mathrm{GL}_n`$, invertible matrices | pairs $`(A, t)`$ with $`t \cdot \det A = 1`$ | $`AB`$ | $`t \cdot \mathrm{adj}\, A`$ |
| $`\mathrm{SL}_n`$, determinant 1 | $`\det A = 1`$ | $`AB`$ | $`\mathrm{adj}\, A`$ |
| $`\mathrm{O}_n`$, rotations and reflections | $`A^{T} A = I`$ | $`AB`$ | $`A^{T}`$ |
| $`B`$, invertible upper triangular | $`a_{21} = 0`$ in $`\mathrm{GL}_2`$ | $`AB`$ | as in $`\mathrm{GL}_2`$ |
| $`\mathrm{G}_a`$, the additive group | the line $`\mathbb{A}^1`$ | $`t + s`$ | $`-t`$ |
| $`\mathrm{G}_m`$, the multiplicative group | $`uv = 1`$ in $`\mathbb{A}^2`$ | $`(uu', vv')`$ | $`(v, u)`$ |

The adjugate $`\mathrm{adj}\, A`$ is the matrix of signed minors, with $`A \cdot \mathrm{adj}\, A = \det A \cdot I`$. The circle $`\mathrm{SO}(2)`$ is $`\mathrm{O}_2`$ with determinant 1.

**The embedding.** Right translation by $`g`$ sends a function $`f`$ in $`k[G]`$ to $`\rho_g f`$, the function $`x \mapsto f(xg)`$. Pick functions $`f_1, \dots, f_n`$ that generate $`k[G]`$ and span a space that translation keeps inside itself. Then:

```math
f_i(xg) = \sum_{j=1}^{n} f_j(x)\, a_{ji}(g) \quad \Longrightarrow \quad g \longmapsto \big(a_{ji}(g)\big) \ \text{ is a closed embedding } G \hookrightarrow \mathrm{GL}_n
```

**Read it aloud:** translating each chosen function by $`g`$ gives a combination of the chosen functions; the coefficients form an invertible matrix, and sending $`g`$ to it makes $`G`$ a closed subgroup of the invertible matrices.

On the circle, $`f_1 = x`$ and $`f_2 = y`$ work, and $`g`$ goes to `[[3/5, 4/5], [-4/5, 3/5]]`.

**The identity component** $`G^\circ`$ is the one irreducible piece of $`G`$ that contains $`e`$:

```math
G = G^\circ \sqcup g_2 G^\circ \sqcup \dots \sqcup g_r G^\circ, \qquad [G : G^\circ] = r < \infty
```

**Read it aloud:** the group is a union of finitely many non-overlapping slid copies of its identity piece; their number is the index.

For $`\mathrm{O}_2`$ the copies are the rotations and the reflections: $`r = 2`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`\mathbb{A}^N`$ | the field of the coordinates; lists of $`N`$ numbers from $`k`$ | $`\mathbb{C}`$, $`N = 2`$ for the circle; also $`\mathbb{R}`$, $`\mathbb{F}_3`$ | leave $`\mathbb{C}`$ and the circle stops being $`\mathrm{G}_m`$ |
| $`G`$, $`e`$, $`m`$, $`\iota`$ | the group, its identity, its product map and its inverse map | the circle; $`(1, 0)`$; the circle's rule; $`(x, -y)`$ | — |
| $`\mathrm{GL}_n`$, $`A`$, $`t`$, $`\mathrm{adj}\, A`$, $`I`$ | invertible $`n \times n`$ matrices $`A`$; $`t = 1/\det A`$; the adjugate; the identity matrix | 48 points for $`n = 2`$ over $`\mathbb{F}_3`$ | larger $`n`$ or field, more points |
| $`\mathrm{SL}_n`$, $`\mathrm{O}_n`$, $`\mathrm{SO}(2)`$ | determinant 1; $`A^{T} A = I`$; the circle, $`\mathrm{O}_2`$ with determinant 1 | 24, 8 and 4 points over $`\mathbb{F}_3`$ | — |
| $`B`$, $`s`$ | invertible upper triangular matrices; the swap matrix | 12 points over $`\mathbb{F}_3`$; `[[0, 1], [1, 0]]` | — |
| $`\mathrm{G}_a`$, $`\mathrm{G}_m`$, $`u`$, $`v`$, $`i`$ | the line under addition; nonzero numbers under multiplication, as $`uv = 1`$; $`i^2 = -1`$ | `[[1, t], [0, 1]]`; $`u = x + iy`$, $`v = x - iy`$ | — |
| $`G^\circ`$, $`[G : G^\circ]`$, $`r`$ | identity component; number of its copies | $`\mathrm{SO}(2)`$ in $`\mathrm{O}_2`$, index $`r = 2`$ | more components |
| $`k[G]`$, $`x`$, $`y`$ | polynomial functions on $`G`$; the circle's two coordinates | polynomials in $`x, y`$, with $`x^2 + y^2 = 1`$ | — |
| $`\rho_g`$ | right translation, $`f \mapsto f(\,\cdot\, g)`$ | $`\rho_g x = \tfrac35 x - \tfrac45 y`$ | — |
| $`f_1, \dots, f_n`$, $`h_j`$ | basis of a translation-stable space; the coefficients a translate picks up | $`x, y`$, so $`n = 2`$ | bigger matrices |
| $`a_{ji}(g)`$ | coefficient of $`f_j`$ in $`\rho_g f_i`$ | `[[3/5, 4/5], [-4/5, 3/5]]` | — |
| $`p`$, $`q`$ | size of a finite field | 3, 5, 7, 13 | for odd $`p`$, the circle has $`p - 1`$ or $`p + 1`$ points |

### When it holds

- **The subgroup must be closed.** The powers of $`g`$ form an infinite subgroup, since no power of $`(3 + 4i)/5`$ is 1. A closed set inside the circle, other than the circle, is finite. So the smallest closed set holding these powers is the whole circle, and the powers alone are not an algebraic group.
- **The field decides the group.** Over $`\mathbb{F}_3`$ the circle has 4 points and $`\mathrm{G}_m`$ has 2.
- **The group must be affine.** An elliptic curve is a projective group variety whose only regular functions are constants, so it sits in no $`\mathrm{GL}_n`$ ([Complete group varieties are commutative](04-complete-group-varieties-are-commutative.md)).
- **Closed images need a homomorphism.** The map $`(x, y) \mapsto (x, xy)`$ hits $`(1/n, 1)`$ for every $`n`$ but never $`(0, 1)`$. Over $`\mathbb{C}`$ a Zariski-closed set is closed in the usual sense too, so the image is not closed.
- **Finite-dimensional translates need a polynomial function.** The translates of $`1/(1 + t^2)`$ keep spanning new dimensions: 7 translates span 7.

---

## Why it works

### Step 0: sliding by a member is an isomorphism of the variety

Multiplying every point by a fixed member $`g`$ is a polynomial map, and multiplying by $`g^{-1}`$ undoes it. So the slide $`x \mapsto xg`$ is an isomorphism of varieties: it carries closed sets to closed sets and irreducible pieces to irreducible pieces. Whatever the group looks like near $`e`$, it looks the same near every point. Every result below uses this.

### Step 1: the six groups are varieties with polynomial laws

**$`\mathrm{GL}_n`$.** A matrix inverse divides by the determinant, and division is not a polynomial. The extra coordinate $`t`$ with $`t \cdot \det A = 1`$ fixes that: $`t`$ is $`1/\det A`$, so the inverse $`t \cdot \mathrm{adj}\, A`$ is polynomial. The product $`AB`$ is polynomial by [Matrix multiplication](../../03-Algebra/04-Matrices/03-matrix-multiplication.md).

**Closed subgroups.** $`\mathrm{SL}_n`$, $`\mathrm{O}_n`$ and $`B`$ add equations to $`\mathrm{GL}_n`$ and inherit its product and inverse. Over $`\mathbb{F}_3`$, enumerating all 81 matrices finds 48 invertible ones and 24 of determinant 1, as the formulas $`(3^2 - 1)(3^2 - 3) = 48`$ and $`3(3^2 - 1) = 24`$ say.

**The circle.** Its rule stays on the circle because of a polynomial identity:

```math
(xx' - yy')^2 + (xy' + x'y)^2 = (x^2 + y^2)(x'^2 + y'^2)
```

**Read it aloud:** the product's squared length is the product of the squared lengths, so two points at length 1 give a point at length 1.

For $`g \cdot g`$: $`49/625 + 576/625 = 1`$.

**$`\mathrm{G}_a`$ and $`\mathrm{G}_m`$.** Addition on the line is polynomial, and $`uv = 1`$ is $`\mathrm{GL}_1`$. The matrix `[[1, t], [0, 1]]` turns addition into multiplication: `[[1, 2], [0, 1]]` times `[[1, 5], [0, 1]]` is `[[1, 7], [0, 1]]`.

### Step 2: the same equations give different groups over different fields

Over $`\mathbb{C}`$, set $`u = x + iy`$ and $`v = x - iy`$ ([Complex numbers](../../07-Complex%20analysis/01-Complex%20Numbers%20and%20the%20Plane/01-complex-numbers.md)). Then $`uv = x^2 + y^2 = 1`$, and the circle's rule becomes complex multiplication. The change is undone by $`x = (u + v)/2`$, $`y = (u - v)/(2i)`$. So over $`\mathbb{C}`$ the circle group is $`\mathrm{G}_m`$. For $`g`$: $`u(g)^2 = (3 + 4i)^2/25 = (-7 + 24i)/25 = u(g \cdot g)`$.

Over $`\mathbb{R}`$ there is no $`i`$. The real circle is bounded; the nonzero reals are not. A polynomial isomorphism with real coefficients would be a continuous bijection between them in both directions, which cannot exist.

Over $`\mathbb{F}_p`$ ([Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md)), count points. $`\mathrm{G}_m`$ has $`p - 1`$. For an odd prime $`p`$, the circle has $`p - 1`$ when $`-1`$ has a square root mod $`p`$ (when $`p`$ mod 4 is 1), and $`p + 1`$ otherwise:

| $`p`$ | circle points | $`\mathrm{G}_m`$ points | $`p`$ mod 4 |
| ---: | ---: | ---: | ---: |
| 3 | 4 | 2 | 3 |
| 5 | 4 | 4 | 1 |
| 7 | 8 | 6 | 3 |
| 13 | 12 | 12 | 1 |

Over $`\mathbb{F}_5`$, $`i = 2`$ since $`2^2 = -1`$, and $`u = x + 2y`$ sends the 4 circle points onto 1, 2, 3, 4, products to products. Over $`\mathbb{F}_3`$, 4 points cannot match 2. A group that becomes $`\mathrm{G}_m`$ only over a larger field is a non-split torus ([Tori](06-tori-characters-and-cocharacters.md)).

### Step 3: the identity component is normal, of finite index

A closed set splits into finitely many irreducible pieces ([The Zariski topology](../02-Affine%20and%20Projective%20Varieties/02-zariski-topology-and-irreducibility.md)). In a group exactly one piece contains $`e`$: multiply the pieces through $`e`$ together, and the product is irreducible and contains each of them. That piece $`G^\circ`$ is a normal subgroup, and by Step 0 the other pieces are its slid copies $`gG^\circ`$. Finitely many pieces means finite index ([Cosets and Lagrange's theorem](../../03-Algebra/08-Groups/04-cosets-and-lagranges-theorem.md)).

<details>
<summary>Detailed proof: one piece through the identity, and the pieces are its cosets</summary>

Let $`X_1, \dots, X_m`$ be the pieces of $`G`$ that contain $`e`$. The product map sends the irreducible variety $`X_1 \times \dots \times X_m`$ onto $`X_1 \cdots X_m`$, so the closure $`Y`$ of that image is irreducible. Putting $`e`$ in every slot but the $`i`$-th shows $`X_i \subseteq Y`$. A piece is a largest irreducible closed set, so every $`X_i`$ equals $`Y`$: there is one piece through $`e`$, called $`G^\circ`$.

The closure of $`G^\circ G^\circ`$ is irreducible and contains $`G^\circ`$, so it is $`G^\circ`$. The sets $`\iota(G^\circ)`$ and $`g G^\circ g^{-1}`$ are irreducible closed sets through $`e`$, so they lie in $`G^\circ`$. So $`G^\circ`$ is a normal subgroup.

Sliding by $`g`$ permutes the pieces and sends the only piece through $`e`$ to the only piece through $`g`$, which is therefore $`gG^\circ`$. So the pieces are the cosets, they do not overlap, and there are finitely many.

</details>

**The example: $`\mathrm{O}_2`$.** The determinant is a polynomial homomorphism onto $`\pm 1`$, so its two fibres are closed and disjoint, and $`\mathrm{O}_2`$ is not irreducible. The rotations are the circle, which is $`\mathrm{G}_m`$ over $`\mathbb{C}`$, and $`uv = 1`$ is irreducible because $`uv - 1`$ has no factors. So $`\mathrm{O}_2^\circ = \mathrm{SO}(2)`$, of index 2. Over $`\mathbb{F}_3`$: 8 matrices, 4 of determinant 1 (the circle's 4 points) and 4 of determinant $`-1`$. The other five groups are irreducible, so each is its own identity component.

### Step 4: the image of a homomorphism is closed (stated)

A **homomorphism** of algebraic groups is a regular map that respects products ([Homomorphisms and isomorphisms](../../03-Algebra/08-Groups/05-homomorphisms-and-isomorphisms.md)). Its image is a closed subgroup. Key step: the image contains a dense open part $`U`$ of its closure, and for any point $`y`$ of the closure, $`U`$ and $`yU^{-1}`$ must meet, so $`y`$ is a product of two image points (Humphreys, section 7.4).

The determinant sends $`\mathrm{GL}_n`$ onto $`\mathrm{G}_m`$. The map $`t \mapsto`$ `[[1, t], [0, 1]]` sends $`\mathrm{G}_a`$ onto the closed set $`a_{11} = a_{22} = 1`$, $`a_{21} = 0`$.

### Step 5: the translates of one function span a finite-dimensional space

Take $`f`$ in $`k[G]`$. Since the product is polynomial, $`f(xg)`$ is a polynomial in the coordinates of $`x`$ and $`g`$. Group its terms by their part in $`x`$:

```math
f(xg) = \sum_{j=1}^{n} f_j(x)\, h_j(g) \qquad \text{finitely many terms}
```

**Read it aloud:** every translate of $`f`$ is a combination of the same finitely many functions $`f_j`$, with coefficients that depend on $`g`$.

So all translates of $`f`$ lie in one finite-dimensional space, which translation keeps inside itself. This is **local finiteness**.

- **On $`\mathrm{G}_a`$**, $`(x + g)^2 = x^2 + 2g\, x + g^2`$: the translates of $`t^2`$ span $`1, t, t^2`$. Any 3 to 7 sampled translates have rank 3.
- **Outside $`k[G]`$**, the translates of $`1/(1 + t^2)`$ give ranks 3, 4, 5, 6, 7 from 3 to 7 samples. No finite stable space appears.
- **On the circle**, write $`x_p`$ and $`y_p`$ for the coordinates of a point $`p`$. Then $`x(pg) = x_p x_g - y_p y_g`$ and $`y(pg) = x_p y_g + y_p x_g`$, so the span of $`x`$ and $`y`$ is stable.

### Step 6: the coefficients of translation are the matrix

Choose a finite-dimensional stable space that contains generators of $`k[G]`$, such as the coordinates; Step 5 gives one. Take a basis $`f_1, \dots, f_n`$. Then $`\rho_g f_i = \sum_j a_{ji}(g) f_j`$, and each $`a_{ji}`$ is in $`k[G]`$ (fold below). Three facts finish the proof:

1. **Homomorphism.** Applying $`\rho_h`$ and then $`\rho_g`$ is applying $`\rho_{gh}`$, since $`f((xg)h) = f(x(gh))`$. So the matrix of $`gh`$ is the product of the matrices ([Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md)), and $`g^{-1}`$ gives the inverse matrix.
2. **Regular.** Each entry $`a_{ji}`$ is a polynomial function on $`G`$.
3. **Closed embedding.** Put $`x = e`$: $`f_i(g) = \sum_j f_j(e)\, a_{ji}(g)`$. Each coordinate is a polynomial in the matrix entries, so the pullback $`k[\mathrm{GL}_n] \to k[G]`$ is onto, and a regular map with an onto pullback is an isomorphism onto a closed set ([Maps between varieties](../02-Affine%20and%20Projective%20Varieties/05-regular-and-rational-maps.md)).

<details>
<summary>Detailed proof: the coefficients are polynomial functions of g</summary>

Extend $`f_1, \dots, f_n`$ to a basis of $`k[G]`$ with extra functions $`w_1, w_2, \dots`$. Then, with finitely many nonzero terms and all coefficients in $`k[G]`$:

$`\displaystyle f_i(xg) = \sum_{j} f_j(x)\, a_{ji}(g) + \sum_{l} w_l(x)\, b_{li}(g)`$

For each fixed $`g`$ the left side lies in the span of the $`f_j`$, and the $`w_l`$ are independent of that span. So $`b_{li}(g) = 0`$ for every $`g`$, and each $`b_{li}`$ is the zero function. That last step uses that a function in $`k[G]`$ is fixed by its values at the points of $`G`$, which holds over an algebraically closed field such as $`\mathbb{C}`$. Over a finite field it can fail, since $`G`$ has only finitely many points there. The embedding still exists over every field, by a version of this argument carried out in the coordinate ring alone, through the comultiplication (the product law written as a map on functions) of [Group schemes](02-group-schemes-and-the-functor-of-points.md) (Waterhouse, chapter 3); this card states that version without proving it.

</details>

**On the circle**, with $`f_1 = x`$, $`f_2 = y`$ and $`g = (3/5, 4/5)`$: $`\rho_g x = \tfrac35 x - \tfrac45 y`$ and $`\rho_g y = \tfrac45 x + \tfrac35 y`$. Reading the coefficients by evaluating at $`e = (1, 0)`$ and the quarter turn $`(0, 1)`$ gives `[[3/5, 4/5], [-4/5, 3/5]]`, determinant 1. Its square is the matrix of $`g \cdot g`$, and its top row is $`g`$, so the map is one-to-one. The usual rotation matrix of $`g`$, used on [The Lie algebra of an algebraic group](03-lie-algebra-of-an-algebraic-group.md), is the transpose `[[3/5, -4/5], [4/5, 3/5]]`, which is the matrix this recipe gives $`g^{-1}`$. On a commutative group $`g \mapsto g^{-1}`$ respects products, so the usual matrices embed the circle too.

**On $`\mathrm{G}_a`$**, with $`f_1 = 1`$ and $`f_2 = t`$: $`\rho_g t = t + g`$, so the matrix is `[[1, g], [0, 1]]`, the embedding of Step 1.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`g`$ on the circle | $`9/25 + 16/25`$ | 1 |
| $`g \cdot g`$ | $`(9/25 - 16/25,\ 2 \cdot 12/25)`$ | $`(-7/25,\ 24/25)`$ |
| $`g \cdot g^{-1}`$ | $`(9/25 + 16/25,\ -12/25 + 12/25)`$ | $`(1, 0) = e`$ |
| $`u(g)^2`$, the same product in complex form | $`(3 + 4i)^2 / 25`$ | $`(-7 + 24i)/25`$ |
| matrix of $`g`$ | coefficients of $`\rho_g x`$, $`\rho_g y`$ | `[[3/5, 4/5], [-4/5, 3/5]]`, det 1 |
| its square | row by column | `[[-7/25, 24/25], [-24/25, -7/25]]` |
| circle over $`\mathbb{F}_3`$ | $`x^2 + y^2 = 1`$: $`(0, \pm 1), (\pm 1, 0)`$ | 4 points, against 2 for $`\mathrm{G}_m`$ |
| $`\mathrm{O}_2(\mathbb{F}_3)`$ | determinant $`+1`$ or $`-1`$ | 4 + 4 = 8, index **2** |
| $`\mathrm{SL}_2(\mathbb{F}_3)`$ | $`3 \cdot (9 - 1)`$ | **24** |
| $`B`$ and $`BsB`$ in $`\mathrm{GL}_2(\mathbb{F}_3)`$ | $`2 \cdot 2 \cdot 3`$ and $`48 - 12`$ | 12 + 36 = **48** |

So the rotation group sits inside $`\mathrm{GL}_2`$ as a closed subgroup, and its finite-field counts match the closed formulas. The last row is the shelf's house example: $`s`$ is the swap matrix `[[0, 1], [1, 0]]`, and $`BsB`$ is the set of products $`b_1 s b_2`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Circle taken as $`\mathrm{G}_m`$ over $`\mathbb{F}_3`$ | 4 points against 2 | The change $`u = x + iy`$ needs $`i`$, and $`\mathbb{F}_3`$ has none |
| All $`2 \times 2`$ matrices taken as a group | 33 of 81 have no inverse | The equation $`t \cdot \det A = 1`$ was dropped |
| $`\mathrm{O}_2`$ taken as one piece | 4 of its 8 points over $`\mathbb{F}_3`$ have det $`-1`$ | The determinant splits it into two closed cosets |
| Translating $`1/(1 + t^2)`$ | 7 translates span 7 dimensions, still growing | The function is not in $`k[G]`$, so Step 5 does not apply |

The code prints all four.

---

## Code, from first principles, and it actually runs

Exact fractions serve the circle over $`\mathbb{Q}`$, and whole numbers mod $`p`$ serve finite fields. Four independent roads: the change $`u = x + iy`$, tested over $`\mathbb{F}_5`$, where $`i = 2`$, as a one-to-one map of the circle onto 1, 2, 3, 4 that turns the circle's rule into multiplication (over $`\mathbb{Q}`$, the line for $`u(g)^2`$ is the circle's rule written in complex form, a reading rather than a separate road); translation matrices built from the group law alone, checked to multiply like the group over $`\mathbb{Q}`$ and four finite fields; point counts by enumeration against the closed formulas and the determinant's equal fibres; and ranks of translates, by row reduction mod the prime 1000003, against the dimensions Step 5 predicts, with each translate of $`t^2`$ checked against Step 5's expansion.

### Python

```python
# Linear algebraic groups -- the check behind the card.  Standard library only.
# Exact arithmetic throughout: fractions for the circle group over Q, whole
# numbers mod p over finite fields.  Nothing imported counts points or takes ranks.
from fractions import Fraction as F

def pt(v):                                   # a point or a row as text: (3/5, 4/5)
    return "(" + ", ".join(str(c) for c in v) + ")"

def mat(m):
    return "[" + ", ".join(pt(r) for r in m) + "]"

def cmul(a, b, p=0):                         # the circle's law: (x, y)(x', y')
    x, y = a[0] * b[0] - a[1] * b[1], a[0] * b[1] + b[0] * a[1]
    return (x % p, y % p) if p else (x, y)

def mmul(a, b, p=0):                         # 2 x 2 matrix product, row by column
    m = tuple(tuple(sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)) for i in range(2))
    return tuple(tuple(c % p for c in r) for r in m) if p else m

def rho(g, p=0):                             # translate x and y by g; read off coefficients
    e, j = (1, 0), (0, 1)                    # x is 1 at e and 0 at j; y the other way
    eg, jg = cmul(e, g, p), cmul(j, g, p)
    return ((eg[0], eg[1]), (jg[0], jg[1]))  # entry (r, c): function c's coefficient on basis r

def det(m, p=0):
    d = m[0][0] * m[1][1] - m[0][1] * m[1][0]
    return d % p if p else d

def yn(claim):
    return "yes" if claim else "no"

def circle(p):
    return [(x, y) for x in range(p) for y in range(p) if (x * x + y * y) % p == 1]

def mats(p):
    return [((a, b), (c, d)) for a in range(p) for b in range(p) for c in range(p) for d in range(p)]

P = 1000003                                  # a prime; ranks are taken mod P

def rank(rows):                              # row reduction mod P
    rows, rk = [list(r) for r in rows], 0
    for c in range(len(rows[0])):
        piv = next((i for i in range(rk, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        inv = pow(rows[rk][c], P - 2, P)
        for i in range(len(rows)):
            if i != rk and rows[i][c]:
                f = rows[i][c] * inv % P
                rows[i] = [(a - f * b) % P for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk

def translates(f, n):                        # rows: f(x + g) for g < n, sampled at x < n
    return [[f(x + g) for x in range(n)] for g in range(n)]

g = (F(3, 5), F(4, 5))
g2, ginv, e = cmul(g, g), (g[0], -g[1]), (F(1), F(0))
ug = (g[0], g[1])                            # u = x + iy as (real, imaginary)
ug2 = (ug[0] * ug[0] - ug[1] * ug[1], 2 * ug[0] * ug[1])
uv = g[0] * g[0] + g[1] * g[1]               # (x + iy)(x - iy)
print(f"circle point g = {pt(g)}: {g[0]**2} + {g[1]**2} = {uv}")
print(f"g*g = {pt(g2)}; g*g^-1 = {pt(cmul(g, ginv))}; on the circle: {g2[0]**2} + {g2[1]**2} = {g2[0]**2 + g2[1]**2}")
print(f"u = x + iy: u(g)^2 = {pt(ug2)} = u(g*g); u(g) v(g) = {uv}")
print(f"rho(g) on span(x, y) = {mat(rho(g))}; rho(g*g) = {mat(rho(g2))}")
print(f"rho(g) rho(g) = rho(g*g): {yn(mmul(rho(g), rho(g)) == rho(g2))}; det rho(g) = {det(rho(g))}; rho(g^-1) = {mat(rho(ginv))}")
ga = lambda t: ((1, t), (0, 1))
print(f"G_a in GL_2: ga(2) ga(5) = {mat(mmul(ga(2), ga(5)))} = ga(7)")
print("p | circle points | G_m points p - 1 | p mod 4")
for p in (3, 5, 7, 13):
    c = circle(p)
    closed = all(cmul(a, b, p) in c for a in c for b in c)
    hom = all(mmul(rho(a, p), rho(b, p), p) == rho(cmul(a, b, p), p) for a in c for b in c)
    inj = len({rho(a, p) for a in c}) == len(c)
    print(f"{p} | {len(c)} | {p - 1} | {p % 4}; closed {yn(closed)}; rho one-to-one homomorphism {yn(hom and inj)}")
    assert closed and hom and inj and len(c) == (p - 1 if p % 4 == 1 else p + 1)
c5 = circle(5)                               # over F_5, i = 2 since 2^2 = -1
umap = {a: (a[0] + 2 * a[1]) % 5 for a in c5}
iso = sorted(umap.values()) == [1, 2, 3, 4] and all(
    umap[cmul(a, b, 5)] == umap[a] * umap[b] % 5 for a in c5 for b in c5)
print(f"F_5: u = x + 2y sends the circle onto 1, 2, 3, 4 and products to products: {yn(iso)}")
q = 3
M = mats(q)
GL = [m for m in M if det(m, q)]
SL = [m for m in GL if det(m, q) == 1]
B = [m for m in GL if m[1][0] == 0]
s = ((0, 1), (1, 0))
BsB = {mmul(mmul(b1, s, q), b2, q) for b1 in B for b2 in B}
O2 = [m for m in M if mmul(((m[0][0], m[1][0]), (m[0][1], m[1][1])), m, q) == ((1, 0), (0, 1))]
SO2 = [m for m in O2 if det(m, q) == 1]
slc = all(mmul(a, b, q) in SL for a in SL for b in SL)
print(f"F_{q}: 2x2 matrices {len(M)}; GL_2 {len(GL)}; formula (q^2-1)(q^2-q) = {(q*q-1)*(q*q-q)}")
print(f"F_{q}: SL_2 {len(SL)}; formula q(q^2-1) = {q*(q*q-1)}; GL_2 / (q - 1) = {len(GL) // (q - 1)}; closed {yn(slc)}")
print(f"F_{q}: B {len(B)}; BsB {len(BsB)}; B and BsB together {len(set(B) | BsB)}")
print(f"F_{q}: O_2 {len(O2)}; det +1 (SO_2) {len(SO2)}; det -1 {len(O2) - len(SO2)}; index {len(O2) // len(SO2)}")
assert len(GL) == (q*q-1)*(q*q-q) == 48 and len(SL) == q*(q*q-1) == 24 and slc
assert len(B) == 12 and len(BsB) == 36 and len(set(B) | BsB) == 48 and ((1, 1), (0, 1)) in B
assert len(SO2) == len(circle(3)) == 4 and len(O2) == 8
sq = lambda n: n * n % P
bump = lambda n: pow(1 + n * n, P - 2, P)
r1 = [rank(translates(sq, n)) for n in range(3, 8)]
r2 = [rank(translates(bump, n)) for n in range(3, 8)]
print(f"rank of n translates of t^2, n = 3..7: {r1}")
print(f"rank of n translates of 1/(1 + t^2), n = 3..7: {r2}")
shift = all(row == [(x * x + 2 * h * x + h * h) % P for x in range(7)] for h, row in enumerate(translates(sq, 7)))
print(f"translate of t^2 by h equals t^2 + 2h t + h^2, for h < 7 at t < 7: {yn(shift)}")
assert r1 == [3, 3, 3, 3, 3] and r2 == [3, 4, 5, 6, 7] and shift
print(f"mistake 1, circle taken as G_m over F_3: {len(circle(3))} points against {3 - 1}")
print(f"mistake 2, all 2x2 matrices as a group: {len(M) - len(GL)} of {len(M)} have no inverse")
print(f"mistake 3, O_2 taken as one piece: {len(O2) - len(SO2)} of its {len(O2)} points over F_3 have det -1")
print(f"mistake 4, translating 1/(1 + t^2): 7 translates span {r2[-1]} dimensions, still growing")
print("figure, circle e (1, 0) g (3/5, 4/5) g^2 (-7/25, 24/25) g^-1 (3/5, -4/5); "
      "hyperbola uv = 1 e (1, 1) a (2, 1/2) a^2 (4, 1/4) a^-1 (1/2, 2) -e (-1, -1)")
assert g2 == (F(-7, 25), F(24, 25)) and ug2 == g2 and uv == 1 and rho(ginv) == ((g[0], -g[1]), (g[1], g[0]))
assert rho(g) == ((g[0], g[1]), (-g[1], g[0])) and mmul(rho(g), rho(g)) == rho(g2) and cmul(g, ginv) == e and iso
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
circle point g = (3/5, 4/5): 9/25 + 16/25 = 1
g*g = (-7/25, 24/25); g*g^-1 = (1, 0); on the circle: 49/625 + 576/625 = 1
u = x + iy: u(g)^2 = (-7/25, 24/25) = u(g*g); u(g) v(g) = 1
rho(g) on span(x, y) = [(3/5, 4/5), (-4/5, 3/5)]; rho(g*g) = [(-7/25, 24/25), (-24/25, -7/25)]
rho(g) rho(g) = rho(g*g): yes; det rho(g) = 1; rho(g^-1) = [(3/5, -4/5), (4/5, 3/5)]
G_a in GL_2: ga(2) ga(5) = [(1, 7), (0, 1)] = ga(7)
p | circle points | G_m points p - 1 | p mod 4
3 | 4 | 2 | 3; closed yes; rho one-to-one homomorphism yes
5 | 4 | 4 | 1; closed yes; rho one-to-one homomorphism yes
7 | 8 | 6 | 3; closed yes; rho one-to-one homomorphism yes
13 | 12 | 12 | 1; closed yes; rho one-to-one homomorphism yes
F_5: u = x + 2y sends the circle onto 1, 2, 3, 4 and products to products: yes
F_3: 2x2 matrices 81; GL_2 48; formula (q^2-1)(q^2-q) = 48
F_3: SL_2 24; formula q(q^2-1) = 24; GL_2 / (q - 1) = 24; closed yes
F_3: B 12; BsB 36; B and BsB together 48
F_3: O_2 8; det +1 (SO_2) 4; det -1 4; index 2
rank of n translates of t^2, n = 3..7: [3, 3, 3, 3, 3]
rank of n translates of 1/(1 + t^2), n = 3..7: [3, 4, 5, 6, 7]
translate of t^2 by h equals t^2 + 2h t + h^2, for h < 7 at t < 7: yes
mistake 1, circle taken as G_m over F_3: 4 points against 2
mistake 2, all 2x2 matrices as a group: 33 of 81 have no inverse
mistake 3, O_2 taken as one piece: 4 of its 8 points over F_3 have det -1
mistake 4, translating 1/(1 + t^2): 7 translates span 7 dimensions, still growing
figure, circle e (1, 0) g (3/5, 4/5) g^2 (-7/25, 24/25) g^-1 (3/5, -4/5); hyperbola uv = 1 e (1, 1) a (2, 1/2) a^2 (4, 1/4) a^-1 (1/2, 2) -e (-1, -1)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Linear algebraic groups -- the same check as the Python, in Rust.  No crates.
// Exact arithmetic throughout: an i128 fraction for the circle group over Q,
// whole numbers mod p over finite fields.  Overflow stops the run.
use std::collections::HashSet;

#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn neg(a: Q) -> Q { Q { n: -a.n, d: a.d } }
fn sub(a: Q, b: Q) -> Q { add(a, neg(b)) }
fn mul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn fs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }
fn pt(v: [Q; 2]) -> String { format!("({}, {})", fs(v[0]), fs(v[1])) }
fn mat(m: [[Q; 2]; 2]) -> String { format!("[{}, {}]", pt(m[0]), pt(m[1])) }

fn cmul_q(a: [Q; 2], b: [Q; 2]) -> [Q; 2] {         // the circle's law: (x, y)(x', y')
    [sub(mul(a[0], b[0]), mul(a[1], b[1])), add(mul(a[0], b[1]), mul(b[0], a[1]))]
}
fn mmul_q(a: [[Q; 2]; 2], b: [[Q; 2]; 2]) -> [[Q; 2]; 2] {
    let mut m = [[q(0, 1); 2]; 2];
    for i in 0..2 { for j in 0..2 { m[i][j] = add(mul(a[i][0], b[0][j]), mul(a[i][1], b[1][j])) } }
    m
}
fn rho_q(g: [Q; 2]) -> [[Q; 2]; 2] {                // translate x and y by g; read off coefficients
    let (e, j) = ([q(1, 1), q(0, 1)], [q(0, 1), q(1, 1)]);
    [cmul_q(e, g), cmul_q(j, g)]
}

type M = [[i64; 2]; 2];
fn cmul(a: [i64; 2], b: [i64; 2], p: i64) -> [i64; 2] {
    [(a[0] * b[0] - a[1] * b[1]).rem_euclid(p), (a[0] * b[1] + b[0] * a[1]).rem_euclid(p)]
}
fn mmul(a: M, b: M, p: i64) -> M {
    let mut m = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { m[i][j] = (a[i][0] * b[0][j] + a[i][1] * b[1][j]).rem_euclid(p) } }
    m
}
fn rho(g: [i64; 2], p: i64) -> M { [cmul([1, 0], g, p), cmul([0, 1], g, p)] }
fn det(m: M, p: i64) -> i64 { (m[0][0] * m[1][1] - m[0][1] * m[1][0]).rem_euclid(p) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn circle(p: i64) -> Vec<[i64; 2]> {
    let mut v = Vec::new();
    for x in 0..p { for y in 0..p { if (x * x + y * y) % p == 1 { v.push([x, y]) } } }
    v
}

const P: i64 = 1000003;                              // a prime; ranks are taken mod P
fn powmod(mut b: i64, mut k: i64) -> i64 {
    let mut r = 1;
    b = b.rem_euclid(P);
    while k > 0 { if k & 1 == 1 { r = r * b % P } b = b * b % P; k >>= 1 }
    r
}
fn rank(mut rows: Vec<Vec<i64>>) -> usize {        // row reduction mod P
    let mut rk = 0;
    for c in 0..rows[0].len() {
        let piv = match (rk..rows.len()).find(|&i| rows[i][c] != 0) { Some(i) => i, None => continue };
        rows.swap(rk, piv);
        let inv = powmod(rows[rk][c], P - 2);
        for i in 0..rows.len() {
            if i != rk && rows[i][c] != 0 {
                let f = rows[i][c] * inv % P;
                let pr = rows[rk].clone();
                for (a, b) in rows[i].iter_mut().zip(pr.iter()) { *a = (*a - f * b).rem_euclid(P) }
            }
        }
        rk += 1;
    }
    rk
}
fn translates(f: fn(i64) -> i64, n: i64) -> Vec<Vec<i64>> {   // rows: f(x + g), sampled at x < n
    (0..n).map(|g| (0..n).map(|x| f(x + g)).collect()).collect()
}
fn sq(n: i64) -> i64 { n * n % P }
fn bump(n: i64) -> i64 { powmod(1 + n * n, P - 2) }

fn main() {
    let g = [q(3, 5), q(4, 5)];
    let (g2, ginv, e) = (cmul_q(g, g), [g[0], neg(g[1])], [q(1, 1), q(0, 1)]);
    let ug2 = [sub(mul(g[0], g[0]), mul(g[1], g[1])), mul(q(2, 1), mul(g[0], g[1]))];
    let uv = add(mul(g[0], g[0]), mul(g[1], g[1]));
    let on = add(mul(g2[0], g2[0]), mul(g2[1], g2[1]));
    let (r, r2) = (rho_q(g), rho_q(g2));
    let detr = sub(mul(r[0][0], r[1][1]), mul(r[0][1], r[1][0]));
    println!("circle point g = {}: {} + {} = {}", pt(g), fs(mul(g[0], g[0])), fs(mul(g[1], g[1])), fs(uv));
    println!("g*g = {}; g*g^-1 = {}; on the circle: {} + {} = {}", pt(g2), pt(cmul_q(g, ginv)),
             fs(mul(g2[0], g2[0])), fs(mul(g2[1], g2[1])), fs(on));
    println!("u = x + iy: u(g)^2 = {} = u(g*g); u(g) v(g) = {}", pt(ug2), fs(uv));
    println!("rho(g) on span(x, y) = {}; rho(g*g) = {}", mat(r), mat(r2));
    println!("rho(g) rho(g) = rho(g*g): {}; det rho(g) = {}; rho(g^-1) = {}", yn(mmul_q(r, r) == r2), fs(detr), mat(rho_q(ginv)));
    let ga = |t: i128| [[q(1, 1), q(t, 1)], [q(0, 1), q(1, 1)]];
    println!("G_a in GL_2: ga(2) ga(5) = {} = ga(7)", mat(mmul_q(ga(2), ga(5))));
    println!("p | circle points | G_m points p - 1 | p mod 4");
    for p in [3i64, 5, 7, 13] {
        let c = circle(p);
        let closed = c.iter().all(|&a| c.iter().all(|&b| c.contains(&cmul(a, b, p))));
        let hom = c.iter().all(|&a| c.iter().all(|&b| mmul(rho(a, p), rho(b, p), p) == rho(cmul(a, b, p), p)));
        let inj = c.iter().map(|&a| rho(a, p)).collect::<HashSet<M>>().len() == c.len();
        println!("{} | {} | {} | {}; closed {}; rho one-to-one homomorphism {}",
                 p, c.len(), p - 1, p % 4, yn(closed), yn(hom && inj));
        assert!(closed && hom && inj && c.len() as i64 == if p % 4 == 1 { p - 1 } else { p + 1 });
    }
    let c5 = circle(5);                              // over F_5, i = 2 since 2^2 = -1
    let um = |a: [i64; 2]| (a[0] + 2 * a[1]) % 5;
    let mut vals: Vec<i64> = c5.iter().map(|&a| um(a)).collect();
    vals.sort();
    let iso = vals == vec![1, 2, 3, 4]
        && c5.iter().all(|&a| c5.iter().all(|&b| um(cmul(a, b, 5)) == um(a) * um(b) % 5));
    println!("F_5: u = x + 2y sends the circle onto 1, 2, 3, 4 and products to products: {}", yn(iso));
    let qq: i64 = 3;
    let mut all: Vec<M> = Vec::new();
    for a in 0..qq { for b in 0..qq { for c in 0..qq { for d in 0..qq { all.push([[a, b], [c, d]]) } } } }
    let gl: Vec<M> = all.iter().copied().filter(|&m| det(m, qq) != 0).collect();
    let sl: Vec<M> = gl.iter().copied().filter(|&m| det(m, qq) == 1).collect();
    let bor: Vec<M> = gl.iter().copied().filter(|m| m[1][0] == 0).collect();
    let s: M = [[0, 1], [1, 0]];
    let bsb: HashSet<M> = bor.iter().flat_map(|&b1| bor.iter().map(move |&b2| mmul(mmul(b1, s, qq), b2, qq))).collect();
    let mut both = bsb.clone();
    both.extend(bor.iter().copied());
    let o2: Vec<M> = all.iter().copied()
        .filter(|&m| mmul([[m[0][0], m[1][0]], [m[0][1], m[1][1]]], m, qq) == [[1, 0], [0, 1]]).collect();
    let so2 = o2.iter().filter(|&&m| det(m, qq) == 1).count();
    let slc = sl.iter().all(|&a| sl.iter().all(|&b| sl.contains(&mmul(a, b, qq))));
    println!("F_{}: 2x2 matrices {}; GL_2 {}; formula (q^2-1)(q^2-q) = {}", qq, all.len(), gl.len(), (qq*qq-1)*(qq*qq-qq));
    println!("F_{}: SL_2 {}; formula q(q^2-1) = {}; GL_2 / (q - 1) = {}; closed {}",
             qq, sl.len(), qq*(qq*qq-1), gl.len() as i64 / (qq - 1), yn(slc));
    println!("F_{}: B {}; BsB {}; B and BsB together {}", qq, bor.len(), bsb.len(), both.len());
    println!("F_{}: O_2 {}; det +1 (SO_2) {}; det -1 {}; index {}", qq, o2.len(), so2, o2.len() - so2, o2.len() / so2);
    assert!(gl.len() as i64 == (qq*qq-1)*(qq*qq-qq) && gl.len() == 48 && sl.len() as i64 == qq*(qq*qq-1) && slc);
    assert!(bor.len() == 12 && bsb.len() == 36 && both.len() == 48 && bor.contains(&[[1, 1], [0, 1]]));
    assert!(so2 == circle(3).len() && so2 == 4 && o2.len() == 8);
    let r1: Vec<usize> = (3..8).map(|n| rank(translates(sq, n))).collect();
    let rb: Vec<usize> = (3..8).map(|n| rank(translates(bump, n))).collect();
    println!("rank of n translates of t^2, n = 3..7: {:?}", r1);
    println!("rank of n translates of 1/(1 + t^2), n = 3..7: {:?}", rb);
    let shift = translates(sq, 7).iter().enumerate()
        .all(|(h, row)| { let h = h as i64; *row == (0..7).map(|x| (x * x + 2 * h * x + h * h) % P).collect::<Vec<i64>>() });
    println!("translate of t^2 by h equals t^2 + 2h t + h^2, for h < 7 at t < 7: {}", yn(shift));
    assert!(r1 == vec![3, 3, 3, 3, 3] && rb == vec![3, 4, 5, 6, 7] && shift);
    println!("mistake 1, circle taken as G_m over F_3: {} points against {}", circle(3).len(), 3 - 1);
    println!("mistake 2, all 2x2 matrices as a group: {} of {} have no inverse", all.len() - gl.len(), all.len());
    println!("mistake 3, O_2 taken as one piece: {} of its {} points over F_3 have det -1", o2.len() - so2, o2.len());
    println!("mistake 4, translating 1/(1 + t^2): 7 translates span {} dimensions, still growing", rb[4]);
    println!("figure, circle e (1, 0) g (3/5, 4/5) g^2 (-7/25, 24/25) g^-1 (3/5, -4/5); \
hyperbola uv = 1 e (1, 1) a (2, 1/2) a^2 (4, 1/4) a^-1 (1/2, 2) -e (-1, -1)");
    assert!(g2 == [q(-7, 25), q(24, 25)] && ug2 == g2 && uv == q(1, 1) && rho_q(ginv) == [[g[0], neg(g[1])], [g[1], g[0]]]);
    assert!(r == [[g[0], g[1]], [neg(g[1]), g[0]]] && mmul_q(r, r) == r2 && cmul_q(g, ginv) == e && iso);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
circle point g = (3/5, 4/5): 9/25 + 16/25 = 1
g*g = (-7/25, 24/25); g*g^-1 = (1, 0); on the circle: 49/625 + 576/625 = 1
u = x + iy: u(g)^2 = (-7/25, 24/25) = u(g*g); u(g) v(g) = 1
rho(g) on span(x, y) = [(3/5, 4/5), (-4/5, 3/5)]; rho(g*g) = [(-7/25, 24/25), (-24/25, -7/25)]
rho(g) rho(g) = rho(g*g): yes; det rho(g) = 1; rho(g^-1) = [(3/5, -4/5), (4/5, 3/5)]
G_a in GL_2: ga(2) ga(5) = [(1, 7), (0, 1)] = ga(7)
p | circle points | G_m points p - 1 | p mod 4
3 | 4 | 2 | 3; closed yes; rho one-to-one homomorphism yes
5 | 4 | 4 | 1; closed yes; rho one-to-one homomorphism yes
7 | 8 | 6 | 3; closed yes; rho one-to-one homomorphism yes
13 | 12 | 12 | 1; closed yes; rho one-to-one homomorphism yes
F_5: u = x + 2y sends the circle onto 1, 2, 3, 4 and products to products: yes
F_3: 2x2 matrices 81; GL_2 48; formula (q^2-1)(q^2-q) = 48
F_3: SL_2 24; formula q(q^2-1) = 24; GL_2 / (q - 1) = 24; closed yes
F_3: B 12; BsB 36; B and BsB together 48
F_3: O_2 8; det +1 (SO_2) 4; det -1 4; index 2
rank of n translates of t^2, n = 3..7: [3, 3, 3, 3, 3]
rank of n translates of 1/(1 + t^2), n = 3..7: [3, 4, 5, 6, 7]
translate of t^2 by h equals t^2 + 2h t + h^2, for h < 7 at t < 7: yes
mistake 1, circle taken as G_m over F_3: 4 points against 2
mistake 2, all 2x2 matrices as a group: 33 of 81 have no inverse
mistake 3, O_2 taken as one piece: 4 of its 8 points over F_3 have det -1
mistake 4, translating 1/(1 + t^2): 7 translates span 7 dimensions, still growing
figure, circle e (1, 0) g (3/5, 4/5) g^2 (-7/25, 24/25) g^-1 (3/5, -4/5); hyperbola uv = 1 e (1, 1) a (2, 1/2) a^2 (4, 1/4) a^-1 (1/2, 2) -e (-1, -1)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the group-theory core of Steps 3, 5 and 6 for every group, without regularity or closedness, and checks the worked numbers exactly.

- Take a basis $`f_1, \dots, f_n`$ of a translation-stable space of functions on a group G that tell points apart. Then the translation coefficients $`a_{ji}(g)`$ form an invertible matrix, and sending g to it is a one-to-one homomorphism into $`\mathrm{GL}_n`$.
- Suppose $`f(xg) = \sum_j f_j(x)\, h_j(g)`$ with finitely many terms. Then the translates of f span a finite-dimensional space, and translation keeps that space inside itself.
- Take a group whose closed sets, as on a variety, allow no endless shrinking chain, and whose slides and inverse keep closed sets closed. Then the largest set through e that splits into no two disjoint closed parts is a normal subgroup of finite index. Step 3 shows that on an algebraic group this set is $`G^\circ`$; Lean does not prove that match.
- Take $`g = (3/5, 4/5)`$. Then g is on the circle, $`g \cdot g = (-7/25, 24/25)`$ and $`g \cdot g^{-1} = (1, 0)`$.
- Take the matrix of g, `[[3/5, 4/5], [-4/5, 3/5]]`. Then its determinant is 1, and its square is the matrix of $`g \cdot g`$.
- In $`\mathrm{G}_a`$, `[[1, 2], [0, 1]]` times `[[1, 5], [0, 1]]` is `[[1, 7], [0, 1]]`.
- Over $`\mathbb{F}_p`$ for p = 3, 5, 7 and 13, the circle has 4, 4, 8 and 12 points.
- Over $`\mathbb{F}_5`$, $`u = x + 2y`$ sends the circle onto 1, 2, 3, 4 and products to products.
- Over $`\mathbb{F}_3`$, $`\mathrm{GL}_2`$ has 48 points, $`\mathrm{SL}_2`$ has 24, and 33 of the 81 matrices have no inverse.
- Over $`\mathbb{F}_3`$, B has 12 points and BsB has 36, and together they make all 48 invertible matrices.
- Over $`\mathbb{F}_3`$, $`\mathrm{O}_2`$ has 8 points: 4 of determinant 1 and 4 of determinant $`-1`$.

The ranks of translates, the $`\mathrm{G}_m`$ point counts and the figure points are left to the Python and Rust checks.

```lean
-- Linear algebraic groups: a group whose translates of chosen functions stay in their span embeds in some GL_n through the translation coefficients, translates of a function split as f(xg) = Σ f_j(x) h_j(g) span a finite-dimensional stable space, and under a Noetherian topology with continuous slides and inverse the identity component is a normal subgroup of finite index.
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Connected.Basic
import Mathlib.GroupTheory.Index
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.LinearCombination

open Matrix

/-- **The embedding theorem (Step 6).** Let `G` be a group and `f₁, …, fₙ` linearly independent
`k`-valued functions on `G` whose span is stable under right translation (each `x ↦ fᵢ(x g)`
is again a combination of the `fⱼ`) and which separate the points of `G`, as the coordinates
do. Then the coefficients of translation, `fᵢ(x g) = ∑ⱼ fⱼ(x) aⱼᵢ(g)`, form an invertible
matrix `(aⱼᵢ(g))`, and `g ↦ (aⱼᵢ(g))` is a one-to-one group homomorphism `G → GL_n(k)`: the
group sits inside the invertible `n × n` matrices. -/
theorem translation_coefficients_embed_in_GL
    {G k : Type*} [Group G] [Field k] {n : ℕ} (f : Fin n → G → k)
    (hind : LinearIndependent k f)
    (hstable : ∀ i (g : G), (fun x => f i (x * g)) ∈ Submodule.span k (Set.range f))
    (hsep : ∀ a b : G, (∀ i, f i a = f i b) → a = b) :
    ∃ ρ : G →* GL (Fin n) k, Function.Injective ρ ∧
      ∀ (g x : G) (i : Fin n), f i (x * g) = ∑ j, f j x * (ρ g : Matrix (Fin n) (Fin n) k) j i := by
  classical
  have huniq : ∀ c d : Fin n → k, (∀ x, ∑ j, f j x * c j = ∑ j, f j x * d j) → c = d := by
    intro c d h
    have h0 := Fintype.linearIndependent_iff.mp hind (fun j => c j - d j) (by
      funext x
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, sub_mul,
        Finset.sum_sub_distrib]
      rw [sub_eq_zero]
      simpa only [mul_comm] using h x)
    funext j
    exact sub_eq_zero.mp (h0 j)
  have hex : ∀ (g : G) (i : Fin n), ∃ c : Fin n → k, ∀ x, f i (x * g) = ∑ j, f j x * c j := by
    intro g i
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun k).mp (hstable i g)
    refine ⟨c, fun x => ?_⟩
    have := congrFun hc x
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    rw [← this]
    exact Finset.sum_congr rfl (fun j _ => mul_comm _ _)
  choose A hA using hex
  let M : G → Matrix (Fin n) (Fin n) k := fun g => Matrix.of fun j i => A g i j
  have hM : ∀ g x i, f i (x * g) = ∑ j, f j x * M g j i := fun g x i => hA g i x
  have hM1 : M 1 = 1 := by
    ext j i
    have := huniq (fun j => M 1 j i) (fun j => (1 : Matrix (Fin n) (Fin n) k) j i) (fun x => by
      rw [← hM, mul_one]
      simp [Matrix.one_apply])
    exact congrFun this j
  have hMmul : ∀ g h, M (g * h) = M g * M h := by
    intro g h
    ext j i
    have := huniq (fun j => M (g * h) j i) (fun j => (M g * M h) j i) (fun x => by
      rw [← hM, ← mul_assoc, hM h (x * g) i]
      simp only [hM g x, Matrix.mul_apply, Finset.sum_mul, Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun j _ => by ring)
    exact congrFun this j
  let ρ0 : G →* Matrix (Fin n) (Fin n) k :=
    { toFun := M, map_one' := hM1, map_mul' := hMmul }
  refine ⟨ρ0.toHomUnits, ?_, ?_⟩
  · intro a b hab
    have hab' : M a = M b := congrArg Units.val hab
    apply hsep
    intro i
    have h1 := hM a 1 i
    have h2 := hM b 1 i
    rw [one_mul] at h1 h2
    rw [h1, h2, hab']
  · intro g x i
    exact hM g x i

/-- **Local finiteness (Step 5).** If a function `f` on a group splits under translation as
`f(x g) = ∑ⱼ fⱼ(x) hⱼ(g)` with finitely many terms, as every polynomial function on an
algebraic group does, then all the translates `x ↦ f(x g)` span a finite-dimensional space,
and translation keeps that space inside itself. -/
theorem translates_span_finite_dimensional_stable
    {G k : Type*} [Group G] [Field k] {n : ℕ} (f : G → k) (fj hj : Fin n → G → k)
    (hsplit : ∀ x g : G, f (x * g) = ∑ j, fj j x * hj j g) :
    FiniteDimensional k (Submodule.span k (Set.range fun g : G => fun x : G => f (x * g))) ∧
      ∀ φ ∈ Submodule.span k (Set.range fun g : G => fun x : G => f (x * g)), ∀ g : G,
        (fun x => φ (x * g)) ∈ Submodule.span k (Set.range fun g : G => fun x : G => f (x * g)) := by
  classical
  have hle : Submodule.span k (Set.range fun g : G => fun x : G => f (x * g)) ≤
      Submodule.span k (Set.range fj) := by
    rw [Submodule.span_le]
    rintro _ ⟨g, rfl⟩
    rw [SetLike.mem_coe, Submodule.mem_span_range_iff_exists_fun]
    refine ⟨fun j => hj j g, ?_⟩
    funext x
    simp [hsplit, mul_comm]
  have hfin : FiniteDimensional k (Submodule.span k (Set.range fj)) :=
    FiniteDimensional.span_of_finite k (Set.finite_range fj)
  refine ⟨Submodule.finiteDimensional_of_le hle, ?_⟩
  intro φ hφ g
  have hcomap : Submodule.span k (Set.range fun g : G => fun x : G => f (x * g)) ≤
      (Submodule.span k (Set.range fun g : G => fun x : G => f (x * g))).comap
        (LinearMap.funLeft k k (fun x : G => x * g)) := by
    rw [Submodule.span_le]
    rintro _ ⟨g', rfl⟩
    apply Submodule.subset_span
    exact ⟨g * g', by funext x; simp [LinearMap.funLeft_apply, mul_assoc]⟩
  exact hcomap hφ

/-- **The identity component (Step 3).** Give a group a Noetherian topology (as the Zariski
topology of a variety is) in which sliding by a fixed member on either side and taking inverses
are continuous (as polynomial maps are). Then the piece through the identity, its connected
component `G°`, is a normal subgroup of finite index: `G` is a union of finitely many disjoint
slid copies `g G°`. -/
theorem identity_component_normal_finite_index
    {G : Type*} [Group G] [TopologicalSpace G] [TopologicalSpace.NoetherianSpace G]
    (hleft : ∀ g : G, Continuous fun x : G => g * x)
    (hright : ∀ g : G, Continuous fun x : G => x * g)
    (hinv : Continuous fun x : G => x⁻¹) :
    ∃ H : Subgroup G, (H : Set G) = connectedComponent (1 : G) ∧ H.Normal ∧ H.FiniteIndex := by
  classical
  -- a continuous self-map fixing `1` keeps the identity component inside itself
  have hsub : ∀ φ : G → G, Continuous φ → φ 1 = 1 →
      ∀ x ∈ connectedComponent (1 : G), φ x ∈ connectedComponent (1 : G) := by
    intro φ hφ h1 x hx
    have hs : φ '' connectedComponent 1 ⊆ connectedComponent 1 :=
      (isConnected_connectedComponent.image φ hφ.continuousOn).isPreconnected.subset_connectedComponent
        ⟨1, mem_connectedComponent, h1⟩
    exact hs ⟨x, hx, rfl⟩
  -- left translation carries components to components
  have htrans : ∀ a c x : G, x ∈ connectedComponent c → a * x ∈ connectedComponent (a * c) := by
    intro a c x hx
    have hs : (fun y => a * y) '' connectedComponent c ⊆ connectedComponent (a * c) :=
      (isConnected_connectedComponent.image _ (hleft a).continuousOn).isPreconnected.subset_connectedComponent
        ⟨c, mem_connectedComponent, rfl⟩
    exact hs ⟨x, hx, rfl⟩
  have hcc : ∀ a b : G, a⁻¹ * b ∈ connectedComponent (1 : G) ↔
      connectedComponent a = connectedComponent b := by
    intro a b
    constructor
    · intro h
      have := htrans a 1 _ h
      rw [mul_one, ← mul_assoc, mul_inv_cancel, one_mul] at this
      exact connectedComponent_eq this
    · intro h
      have hb : b ∈ connectedComponent a := h ▸ mem_connectedComponent
      have := htrans a⁻¹ a b hb
      rwa [inv_mul_cancel] at this
  let H : Subgroup G :=
    { carrier := connectedComponent 1
      one_mem' := mem_connectedComponent
      mul_mem' := by
        intro a b ha hb
        have := htrans a 1 b hb
        rw [mul_one, ← connectedComponent_eq ha] at this
        exact this
      inv_mem' := fun {x} hx => hsub _ hinv inv_one x hx }
  refine ⟨H, rfl, ⟨fun m hm g => ?_⟩, ?_⟩
  · exact hsub (fun x => g * x * g⁻¹) ((hright g⁻¹).comp (hleft g)) (by simp) m hm
  · -- finitely many connected components, since there are finitely many irreducible components
    have hfin : (Set.range (connectedComponent : G → Set G)).Finite := by
      refine ((TopologicalSpace.NoetherianSpace.finite_irreducibleComponents (α := G)).image
        (fun Z => ⋃ z ∈ Z, connectedComponent z)).subset ?_
      rintro _ ⟨x, rfl⟩
      refine ⟨irreducibleComponent x, irreducibleComponent_mem_irreducibleComponents x, ?_⟩
      apply Set.Subset.antisymm
      · refine Set.iUnion₂_subset fun z hz => ?_
        have hz' : z ∈ connectedComponent x :=
          isIrreducible_irreducibleComponent.isConnected.isPreconnected.subset_connectedComponent
            mem_irreducibleComponent hz
        rw [← connectedComponent_eq hz']
      · exact Set.subset_biUnion_of_mem (u := fun z => connectedComponent z)
          (mem_irreducibleComponent (x := x))
    have : Finite (Set.range (connectedComponent : G → Set G)) := hfin.to_subtype
    let F : G ⧸ H → Set.range (connectedComponent : G → Set G) :=
      Quotient.lift (fun g => ⟨connectedComponent g, g, rfl⟩) (fun a b hab =>
        Subtype.ext ((hcc a b).1 (QuotientGroup.leftRel_apply.mp hab)))
    have hF : Function.Injective F := by
      intro p q hpq
      induction p using QuotientGroup.induction_on with | H a => ?_
      induction q using QuotientGroup.induction_on with | H b => ?_
      rw [QuotientGroup.eq]
      exact (hcc a b).2 (congrArg Subtype.val hpq)
    have : Finite (G ⧸ H) := Finite.of_injective F hF
    exact Subgroup.finiteIndex_of_finite_quotient

-- The circle point g = (3/5, 4/5): 9/25 + 16/25 = 1, g·g = (-7/25, 24/25), g·g⁻¹ = (1, 0).
example : (3 / 5 : ℚ) ^ 2 + (4 / 5) ^ 2 = 1 ∧
    ((3 / 5 : ℚ) * (3 / 5) - (4 / 5) * (4 / 5), (3 / 5 : ℚ) * (4 / 5) + (3 / 5) * (4 / 5))
      = (-7 / 25, 24 / 25) ∧
    ((3 / 5 : ℚ) * (3 / 5) - (4 / 5) * (-4 / 5), (3 / 5 : ℚ) * (-4 / 5) + (3 / 5) * (4 / 5))
      = (1, 0) := by
  norm_num

-- The matrix of g, [[3/5, 4/5], [-4/5, 3/5]], has determinant 1, and its square is the
-- matrix of g·g, [[-7/25, 24/25], [-24/25, -7/25]].
example : (!![3 / 5, 4 / 5; -4 / 5, 3 / 5] : Matrix (Fin 2) (Fin 2) ℚ).det = 1 ∧
    (!![3 / 5, 4 / 5; -4 / 5, 3 / 5] : Matrix (Fin 2) (Fin 2) ℚ) * !![3 / 5, 4 / 5; -4 / 5, 3 / 5]
      = !![-7 / 25, 24 / 25; -24 / 25, -7 / 25] := by
  rw [Matrix.det_fin_two_of, Matrix.mul_fin_two]
  norm_num

-- G_a in GL_2: [[1, 2], [0, 1]] [[1, 5], [0, 1]] = [[1, 7], [0, 1]].
example : (!![1, 2; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 5; 0, 1] = !![1, 7; 0, 1] := by
  rw [Matrix.mul_fin_two]
  norm_num

-- Points of the circle x² + y² = 1 over F_p for p = 3, 5, 7, 13: 4, 4, 8, 12, against
-- p - 1 = 2, 4, 6, 12 points of G_m.
example : (Finset.univ.filter fun q : ZMod 3 × ZMod 3 => q.1 ^ 2 + q.2 ^ 2 = 1).card = 4 ∧
    (Finset.univ.filter fun q : ZMod 5 × ZMod 5 => q.1 ^ 2 + q.2 ^ 2 = 1).card = 4 ∧
    (Finset.univ.filter fun q : ZMod 7 × ZMod 7 => q.1 ^ 2 + q.2 ^ 2 = 1).card = 8 ∧
    (Finset.univ.filter fun q : ZMod 13 × ZMod 13 => q.1 ^ 2 + q.2 ^ 2 = 1).card = 12 := by
  decide

-- Over F_5, where 2² = -1, u = x + 2y sends the circle onto 1, 2, 3, 4 and the circle's
-- product to multiplication: the circle is G_m there.
example : (Finset.univ.filter fun q : ZMod 5 × ZMod 5 => q.1 ^ 2 + q.2 ^ 2 = 1).image
      (fun q => q.1 + 2 * q.2) = {1, 2, 3, 4} ∧
    ∀ a b : ZMod 5 × ZMod 5, a.1 ^ 2 + a.2 ^ 2 = 1 → b.1 ^ 2 + b.2 ^ 2 = 1 →
      (a.1 * b.1 - a.2 * b.2) + 2 * (a.1 * b.2 + b.1 * a.2) = (a.1 + 2 * a.2) * (b.1 + 2 * b.2) := by
  refine ⟨by decide, ?_⟩
  intro a b _ _
  have h5 : (5 : ZMod 5) = 0 := by decide
  linear_combination (-(a.2 * b.2)) * h5

-- Over F_3: |GL_2| = 48 = (3² - 1)(3² - 3), |SL_2| = 24 = 3(3² - 1), and 33 of the 81
-- matrices have no inverse.
example : Fintype.card (GL (Fin 2) (ZMod 3)) = 48 ∧
    Fintype.card (SpecialLinearGroup (Fin 2) (ZMod 3)) = 24 ∧
    (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => A.det = 0).card = 33 := by
  refine ⟨?_, ?_, ?_⟩
  · have h := Matrix.card_GL_field (𝔽 := ZMod 3) 2
    rw [← Nat.card_eq_fintype_card]
    convert h using 1
    simp [Fin.prod_univ_two, ZMod.card]
  · have h := Matrix.card_SL_field (𝔽 := ZMod 3) 2
    rw [← Nat.card_eq_fintype_card]
    convert h using 1
    simp [Fin.prod_univ_two, ZMod.card]
  · simp only [Matrix.det_fin_two]
    decide

/-- The invertible upper triangular 2 × 2 matrices over F_3: the Borel subgroup B of GL_2(F_3). -/
def borelF3 : Finset (Matrix (Fin 2) (Fin 2) (ZMod 3)) :=
  Finset.univ.filter fun A => A.det ≠ 0 ∧ A 1 0 = 0

/-- The double coset B s B in GL_2(F_3), with s the swap matrix [[0, 1], [1, 0]]. -/
def bsbF3 : Finset (Matrix (Fin 2) (Fin 2) (ZMod 3)) :=
  (borelF3 ×ˢ borelF3).image fun bb => bb.1 * !![0, 1; 1, 0] * bb.2

-- The house example over F_3: B has 12 members, B s B has 36, and together they make all
-- 48 invertible matrices.
example : borelF3.card = 12 ∧ bsbF3.card = 36 ∧ (borelF3 ∪ bsbF3).card = 48 ∧
    borelF3 ∪ bsbF3 = Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => A.det ≠ 0 := by
  simp only [bsbF3, borelF3, Matrix.det_fin_two]
  refine ⟨?_, ?_, ?_, ?_⟩
  · decide
  · set_option maxRecDepth 100000 in decide
  · set_option maxRecDepth 100000 in decide
  · set_option maxRecDepth 100000 in decide

-- O_2 over F_3: 8 matrices with AᵀA = I, 4 of determinant 1 (SO(2), the circle's 4 points)
-- and 4 of determinant -1, so the identity component has index 2.
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => Aᵀ * A = 1).card = 8 ∧
    (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
      Aᵀ * A = 1 ∧ A.det = 1).card = 4 ∧
    (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
      Aᵀ * A = 1 ∧ A.det = -1).card = 4 := by
  simp only [Matrix.det_fin_two]
  decide

#print axioms translation_coefficients_embed_in_GL
#print axioms translates_span_finite_dimensional_stable
#print axioms identity_component_normal_finite_index
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'translation_coefficients_embed_in_GL' depends on axioms: [propext, Classical.choice, Quot.sound]
'translates_span_finite_dimensional_stable' depends on axioms: [propext, Classical.choice, Quot.sound]
'identity_component_normal_finite_index' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many circle points over $`\mathbb{F}_{17}`$ and $`\mathbb{F}_{19}`$? Add 17 and 19 to the primes loop. The answers are 16 (equal to $`p - 1`$, since $`4^2 = -1`$ mod 17) and 20 (against 18 for $`\mathrm{G}_m`$).
> - Guess first: how big is $`\mathrm{GL}_2(\mathbb{F}_5)`$? Set `q = 5`. The lines print 480 invertible matrices, 120 of determinant 1, $`\lvert B \rvert = 80`$ and $`\lvert BsB \rvert = 400`$. The asserts pinned to $`q = 3`$ then stop the run.
> - Guess first: what dimension do the translates of $`t^3`$ span? Make `sq` return `n * n * n % P`. The ranks read 3, 4, 4, 4, 4: the span of $`1, t, t^2, t^3`$. The pinned assert then stops the run.
> - Guess first: does another Pythagorean rotation work? Set `g = (F(5, 13), F(12, 13))`. Then $`g \cdot g = (-119/169,\ 120/169)`$, and complex squaring and the matrix square agree again. The assert pinned to 3/5 then stops the run.

---

## The usual mistake

> [!warning]
> **Calling two groups the same because they agree over $`\mathbb{C}`$.** The circle is $`\mathrm{G}_m`$ over $`\mathbb{C}`$. Over $`\mathbb{R}`$ it is bounded and $`\mathrm{G}_m`$ is not; over $`\mathbb{F}_3`$ it has 4 points against 2. Name the field before naming the group.
>
> - **Forgetting the inverse.** 33 of the 81 matrices over $`\mathbb{F}_3`$ have no inverse; $`\mathrm{GL}_n`$ needs $`t \cdot \det A = 1`$.
> - **Taking one piece for granted.** Over $`\mathbb{F}_3`$, 4 of the 8 points of $`\mathrm{O}_2`$ have determinant $`-1`$: two pieces, index 2.
> - **Translating a function outside $`k[G]`$.** The translates of $`1/(1 + t^2)`$ span 7 dimensions from 7 samples, still growing.
> - **Calling every group variety linear.** An elliptic curve is projective, has no nonconstant regular functions, and sits in no $`\mathrm{GL}_n`$.

---

## Where you meet it in real life

- **Robotics and graphics.** Rotations of space are $`\mathrm{SO}(3)`$: $`A^{T} A = I`$ and determinant 1. Rotations with rational entries, like the 3-4-5 turn, let geometry software rotate exactly.
- **Finite simple groups.** $`\mathrm{SL}_2(\mathbb{F}_q)`$, of size $`q(q^2 - 1)`$, and its relatives over finite fields are the groups of Lie type: sixteen of the eighteen infinite families of finite simple groups.
- **Physics.** The Lorentz group of relativity is cut out by $`A^{T} \eta A = \eta`$, with $`\eta`$ = diag(1, −1, −1, −1). It has 4 components; the identity component keeps time's direction and space's orientation.
- **Cryptography.** Diffie–Hellman works in $`\mathrm{G}_m(\mathbb{F}_p)`$, the nonzero numbers mod $`p`$. Torus-based schemes use circle-like groups over finite fields, with $`p + 1`$ points when $`p`$ mod 4 is 3.
- **Invariant theory.** Which polynomials a matrix group fixes is the subject of [Reductive groups and invariant theory](10-reductive-groups-and-invariant-theory.md).

> **Say it back**
> A linear algebraic group is a group whose members solve polynomial equations, with a polynomial product and inverse, such as the circle, $`\mathrm{GL}_n`$, $`\mathrm{SL}_n`$, $`\mathrm{O}_n`$, $`\mathrm{G}_a`$ and $`\mathrm{G}_m`$. The field matters: the circle is $`\mathrm{G}_m`$ over $`\mathbb{C}`$ but not over $`\mathbb{R}`$ or $`\mathbb{F}_3`$. One irreducible piece passes through the identity; it is a normal subgroup, and the other pieces are its finitely many cosets. The translates of a polynomial function span a finite-dimensional space. Writing translation in a basis of that space turns each member into an invertible matrix and embeds the group in some $`\mathrm{GL}_n`$.

---

## What this builds on

- [Affine varieties](../02-Affine%20and%20Projective%20Varieties/01-affine-varieties-and-coordinate-rings.md): the coordinate ring $`k[G]`$, whose functions are translated in Steps 5 and 6.
- [The Zariski topology](../02-Affine%20and%20Projective%20Varieties/02-zariski-topology-and-irreducibility.md): closed sets and the split into finitely many irreducible pieces, which Step 3 turns into the identity component and its cosets.
- [Maps between varieties](../02-Affine%20and%20Projective%20Varieties/05-regular-and-rational-maps.md): regular maps and their pullbacks; a regular map with an onto pullback is a closed embedding, the last move of Step 6.
- [Matrix multiplication](../../03-Algebra/04-Matrices/03-matrix-multiplication.md): row by column, the polynomial product of $`\mathrm{GL}_n`$, and the reason "do $`h`$, then $`g`$" becomes a matrix product.
- [Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md): a group moving the members of a set; here the group moves functions by translation, and that action becomes the matrices.

## Where this goes next

- [Group schemes](02-group-schemes-and-the-functor-of-points.md): the next card. It keeps the equations and lets the field vary, so the circle over $`\mathbb{R}`$, $`\mathbb{C}`$ and $`\mathbb{F}_3`$ becomes one object read at three fields.
- [The Lie algebra of an algebraic group](03-lie-algebra-of-an-algebraic-group.md): the tangent space at $`e`$, where the group's product leaves a bracket.
- [Complete group varieties are commutative](04-complete-group-varieties-are-commutative.md): the groups that are projective instead of affine, such as elliptic curves, and why they cannot be linear.
- [Jordan decomposition in an algebraic group](05-jordan-decomposition-and-unipotent-groups.md): every member splits into a diagonalisable part and a part like `[[1, t], [0, 1]]`, using the embedding into $`\mathrm{GL}_n`$.
- [Tori](06-tori-characters-and-cocharacters.md): products of copies of $`\mathrm{G}_m`$, and the non-split ones such as the circle over $`\mathbb{R}`$.
- [Borel subgroups](07-borel-subgroups-and-the-flag-variety.md): the largest connected solvable subgroups, such as the upper triangular $`B`$ with its 12 points over $`\mathbb{F}_3`$.
- [The Weyl group and the Bruhat decomposition](08-weyl-group-and-bruhat-decomposition.md): why $`\mathrm{GL}_2(\mathbb{F}_3)`$ is $`B`$ together with $`BsB`$, 12 + 36 = 48.
- [Root data](09-root-data-and-reductive-groups.md) and [Reductive groups and invariant theory](10-reductive-groups-and-invariant-theory.md): the classification of the connected reductive groups, and the polynomials they fix.
- [Lie group](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/01-lie-groups-and-matrix-groups.md): the same matrix groups read as smooth manifolds, where the circle over $`\mathbb{R}`$ is a compact Lie group.
- [Gabriel's theorem](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/03-gabriels-theorem-and-finite-representation-type.md): a connected quiver has only finitely many indecomposable representations exactly when its underlying graph is one of the simply laced Dynkin diagrams A_n, D_n, E_6, E_7, E_8, and then they match the positive roots.
- [Modules, comodules and integrals](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/09-modules-comodules-and-integrals-of-hopf-algebras.md): over a Hopf algebra, modules can be tensored and dualised, comodules are representations of the dual group, and a finite-dimensional Hopf algebra is semisimple exactly when an integral has nonzero counit (Maschke for Hopf algebras).

This card embeds every affine group in some $`\mathrm{GL}_n`$; which connected groups exist at all, up to isomorphism, is the question it leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Humphreys, James E. *Linear Algebraic Groups*. Springer, 1975 (Graduate Texts in Mathematics 21). [doi:10.1007/978-1-4684-9443-3](https://doi.org/10.1007/978-1-4684-9443-3). Chapter II: the examples, the identity component (section 7.3), closed images of homomorphisms (section 7.4) and the embedding into $`\mathrm{GL}_n`$ (section 8.6).
- Springer, T. A. *Linear Algebraic Groups*, 2nd ed. Birkhäuser, 1998. [doi:10.1007/978-0-8176-4840-4](https://doi.org/10.1007/978-0-8176-4840-4). Chapter 2: algebraic groups, local finiteness of translation, and the linearity theorem.
- Waterhouse, William C. *Introduction to Affine Group Schemes*. Springer, 1979 (Graduate Texts in Mathematics 66). [doi:10.1007/978-1-4612-6217-6](https://doi.org/10.1007/978-1-4612-6217-6). Chapter 3: every affine group scheme of finite type over a field is a closed subgroup of some $`\mathrm{GL}_n`$, with no assumption on the field.
- Borel, Armand. *Linear Algebraic Groups*, 2nd ed. Springer, 1991 (Graduate Texts in Mathematics 126). [doi:10.1007/978-1-4612-0941-6](https://doi.org/10.1007/978-1-4612-0941-6). Groups over arbitrary fields, including forms such as the circle over $`\mathbb{R}`$ that become $`\mathrm{G}_m`$ over a larger field.
- Milne, J. S. *Algebraic Groups: The Theory of Group Schemes of Finite Type over a Field*. Cambridge University Press, 2017. [doi:10.1017/9781316711736](https://doi.org/10.1017/9781316711736). A modern account of affine algebraic groups, their identity components and their linear representations.
