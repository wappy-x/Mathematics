# Group schemes: a group-valued functor on rings, and why mu_p over a field of characteristic p has one point yet is not the trivial group

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → Group schemes

---

## General Overview

Take the equation $`x^2 = 1`$ and ask for its solutions in three places.

- **In $`\mathbb{F}_3`$**, the integers mod 3: $`1^2 = 1`$ and $`2^2 = 4 = 1`$. Two solutions, and they multiply like the group $`\{+1, -1\}`$.
- **In $`\mathbb{F}_2`$**, the integers mod 2: only $`x = 1`$, because $`-1`$ and $`1`$ are the same number there. One solution. The group looks trivial.
- **In the dual numbers $`\mathbb{F}_2[e]`$**, numbers $`a + b\,e`$ with $`e^2 = 0`$: both $`1`$ and $`1 + e`$ work, since $`(1 + e)^2 = 1 + 2e + e^2 = 1`$. Two solutions again.

So over $`\mathbb{F}_2`$ the "square roots of 1" hide a second element. The field cannot see it; a ring with a nilpotent (an element with a zero power, here e) can. The cause is a double root: mod 2, $`x^2 - 1 = (x - 1)^2`$.

A **group scheme** keeps all of these answers at once. It records, for every ring R, the group G(R) of solutions with coordinates in R. That family of groups is the **functor of points**. One finite piece of algebra encodes it: the **coordinate ring** of the equations, with three extra maps that say how to multiply, where the identity is and how to invert. For $`x^2 = 1`$ this object is called $`\mu_2`$ ("mu two", the square roots of unity).

The payoff is a new kind of group. Over $`\mathbb{F}_2`$, $`\mu_2`$ has one point, yet its coordinate ring has dimension 2. It is a group of order 2 that is all "fuzz" around the identity. Cartier's theorem says nothing like it exists in characteristic 0.

**An affine group scheme is a ring A with three maps (comultiplication, counit, antipode) that make the solution set G(R) of A's equations a group in every ring R at once; over a field of characteristic p it can have one point and a nonzero tangent space, which characteristic 0 forbids.**

**What kind of fact this is:** a definition (the group scheme, by its functor of points and by its coordinate ring), with theorems proved on this card in Why it works: the two descriptions match, the examples $`\mathbb{G}_a`$, $`\mathbb{G}_m`$, $`\mu_n`$, $`\alpha_p`$ and $`\mathrm{GL}_n`$ satisfy the axioms, and the tangent space of $`\mu_n`$ is nonzero exactly when the characteristic divides n. Cartier's theorem is stated with its key step and source.

### The picture: points over k against points over the dual numbers

Each row counts one group's points over a field k and over its dual numbers $`k[e]`$. A longer second bar means a tangent direction at the identity.

```
                    points over k      points over k[e]
mu_2    over F_3    ████ 2             ████ 2
mu_2    over F_5    ████ 2             ████ 2
mu_2    over F_2    ██ 1               ████ 2
alpha_2 over F_2    ██ 1               ████ 2
mu_3    over F_3    ██ 1               ██████ 3
alpha_3 over F_3    ██ 1               ██████ 3
G_a     over F_3    ██████ 3           ██████████████████ 9
```

Two blocks per point. The four middle rows are new: one point over the field, more over the dual numbers.

---

## The formula

Notation first, in words.

- The field k is named on every line: $`\mathbb{F}_p`$ (integers mod a prime p), or ℚ. A **k-algebra** R is a commutative ring that contains k.
- $`G(R)`$ is the set of **R-points**: solutions of G's equations with coordinates in R.
- The **coordinate ring** $`A = \mathcal{O}(G)`$ is the polynomials in G's coordinates modulo its equations ([Affine varieties](../02-Affine%20and%20Projective%20Varieties/01-affine-varieties-and-coordinate-rings.md)). For $`\mu_2`$ it is $`k[x]/(x^2 - 1)`$.
- $`A \otimes A`$ is the **tensor product** of A with itself ([Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md)). For a ring in one variable it is polynomials in two letters, $`X = x \otimes 1`$ and $`Y = 1 \otimes x`$, each satisfying the equation. Read X as "the first point" and Y as "the second".

The dictionary:

```math
G(R) = \mathrm{Hom}_k(A, R), \qquad (\varphi \cdot \psi)(x) = D\big(\varphi(x), \psi(x)\big), \quad \text{where } \Delta(x) = D(X, Y)
```

**Read it aloud:** an R-point is a ring map from the coordinate ring into R; to multiply two points, write the comultiplication of x as a polynomial D in the first and second point, and put the two points' coordinates into it.

The three structure maps are:

- the **comultiplication** $`\Delta : A \to A \otimes A`$, which gives the product law;
- the **counit** $`\varepsilon : A \to k`$, which gives the identity point;
- the **antipode** $`S : A \to A`$, which gives the inverse.

They must satisfy three rules, each the ring-side copy of a group axiom:

```math
(\Delta \otimes 1)\,\Delta = (1 \otimes \Delta)\,\Delta, \qquad (1 \otimes \varepsilon)\,\Delta = 1, \qquad m\,(S \otimes 1)\,\Delta = \varepsilon(\cdot)\,1
```

**Read it aloud:** multiplying three points either way round gives the same polynomial (associativity); multiplying by the identity changes nothing; a point times its inverse is the identity. Here m multiplies the two tensor factors back together; on the right, $`\varepsilon(\cdot)\,1`$ sends f to the constant $`\varepsilon(f)`$, since ε lands in k, not A.

The five examples of this card:

| Group | Coordinate ring A | $`\Delta`$ (product) | $`\varepsilon`$ (identity) | S (inverse) | Points G(R) |
| --- | --- | --- | --- | --- | --- |
| $`\mathbb{G}_a`$, additive | $`k[t]`$ | $`t \mapsto t \otimes 1 + 1 \otimes t`$ | $`t \mapsto 0`$ | $`t \mapsto -t`$ | R under + |
| $`\mathbb{G}_m`$, multiplicative | $`k[t, 1/t]`$ | $`t \mapsto t \otimes t`$ | $`t \mapsto 1`$ | $`t \mapsto 1/t`$ | units of R under × |
| $`\mu_n`$, n-th roots of 1 | $`k[x]/(x^n - 1)`$ | $`x \mapsto x \otimes x`$ | $`x \mapsto 1`$ | $`x \mapsto x^{n-1}`$ | $`\{r : r^n = 1\}`$ |
| $`\alpha_p`$, char p only | $`k[t]/(t^p)`$ | $`t \mapsto t \otimes 1 + 1 \otimes t`$ | $`t \mapsto 0`$ | $`t \mapsto -t`$ | $`\{r : r^p = 0\}`$ under + |
| $`\mathrm{GL}_n`$ | $`k[x_{ij}, 1/\det]`$ | $`x_{ij} \mapsto \sum_l x_{il} \otimes x_{lj}`$ | $`x_{ij} \mapsto \delta_{ij}`$ | entries of the inverse matrix | invertible $`n \times n`$ matrices over R |

Here $`\delta_{ij}`$ is 1 when i = j and 0 otherwise, the entries of the identity matrix. In $`\mu_2`$'s line: $`\Delta(x) = x \otimes x`$ is $`D(X, Y) = XY`$, so two points multiply as numbers. In $`\mathbb{F}_3`$, $`2 \times 2 = 4 = 1`$.

The **tangent space** at the identity is the set of points over the dual numbers that sit above the identity:

```math
T_1 G = \ker\big(G(k[e]) \to G(k)\big), \qquad \dim T_1 G = \dim_k \mathfrak{m}/\mathfrak{m}^2, \quad \mathfrak{m} = \ker \varepsilon
```

**Read it aloud:** tangent vectors are the dual-number points that become the identity when e is set to 0; their dimension is that of $`\mathfrak{m}/\mathfrak{m}^2`$, the functions vanishing at the identity modulo products of two such.

The **order** of a finite group scheme is $`\dim_k A`$, the number of basis monomials of its coordinate ring. For $`\mu_2`$ it is 2 over every field: the basis is 1 and x.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$; $`\mathbb{F}_p`$ | the base field; integers mod a prime p | $`\mathbb{F}_2`$, $`\mathbb{F}_3`$, ℚ | p dividing n gives $`\mu_n`$ a tangent direction |
| $`R`$; $`G(R)`$; $`\varphi`$, $`\psi`$ | a ring of coordinates; the solutions with coordinates in R; two such points, as ring maps $`A \to R`$ | $`\mu_2(\mathbb{F}_2[e]) = \{1, 1 + e\}`$ | a ring with nilpotents can show more points |
| $`A = \mathcal{O}(G)`$ | the coordinate ring: polynomials modulo the equations | $`\mathbb{Z}[x]/(x^2 - 1)`$ | a bigger dimension means a bigger order |
| $`\otimes`$; $`X`$, $`Y`$ | the tensor product; $`x \otimes 1`$ and $`1 \otimes x`$, the first and second point | $`A \otimes A = k[X, Y]/(X^2 - 1, Y^2 - 1)`$ | — |
| $`\Delta`$; $`D`$; $`m`$ | comultiplication; the polynomial it gives in X and Y; multiplying the two tensor factors together | $`D = XY`$ | — |
| $`\varepsilon`$ | the counit: the coordinates of the identity point | $`x \mapsto 1`$ | — |
| $`S`$ | the antipode: the formula for the inverse | $`x \mapsto x`$, since $`n - 1 = 1`$ | — |
| $`k[e]`$ | dual numbers $`a + b\,e`$ with $`e^2 = 0`$ | $`\mathbb{F}_2[e]`$, 4 elements | — |
| $`\mu_n`$; $`\alpha_p`$; $`u`$ | n-th roots of 1; p-th-power-zero elements under +; the shifted coordinate x − 1 | $`\mu_2`$; $`\alpha_2`$; $`u^2 = 0`$ over $`\mathbb{F}_2`$ | — |
| $`\mathbb{G}_a`$, $`\mathbb{G}_m`$, $`\mathrm{GL}_n`$; $`B`$, $`s`$ | the line under +, the units under ×, invertible matrices; upper triangular ones, and the swap matrix | $`\lvert\mathrm{GL}_2(\mathbb{F}_3)\rvert = 48`$, $`\lvert B \rvert = 12`$ | a bigger field gives more points |
| $`T_1 G`$; $`\mathfrak{m}`$ | the tangent space at the identity; the functions vanishing there | dimension 1 for $`\mu_2`$ over $`\mathbb{F}_2`$ | above the dimension of G means not smooth |
| $`\lvert G \rvert`$ | the order: $`\dim_k A`$ | 2 for $`\mu_2`$ | — |

### When it holds

- **R ranges over commutative k-algebras.** Over a noncommutative ring, two roots of $`x^2 = 1`$ need not multiply to a root.
- **$`\Delta`$ must be a ring map that respects the equations.** Give $`\mathbb{Z}[x]/(x^2 - 1)`$ the additive law and $`(X + Y)^2 - 1`$ reduces to $`2XY + 1`$, not 0. Over $`\mathbb{F}_3`$ the "sum" of the points 1 and 2 is 0, which is not a point.
- **The antipode must exist.** Of the 81 two-by-two matrices over $`\mathbb{F}_3`$, 33 have no inverse. $`\mathrm{GL}_2`$ inverts the determinant to keep the other 48.
- **The characteristic decides which groups exist.** $`\alpha_2`$ is a group scheme only over rings where 2 = 0: over ℤ, $`(X + Y)^2`$ reduces to $`2XY`$, not 0.
- **Affine only, on this card.** An elliptic curve is a group scheme too, but not one ring A. Its functor of points still works.

---

## Why it works

### Step 0: a point is a ring map, so one ring knows every solution set

A solution of $`f(x) = 0`$ with x = r in R is the same thing as a ring map $`k[x]/(f) \to R`$ sending x to r. The map exists exactly when f(r) = 0, because the map must send f to 0. So the coordinate ring A holds every solution set G(R) at once. A ring map $`R \to R'`$ moves points from G(R) to G(R′); that is what "functor" means here: a rule on rings that also carries maps along. This is the backwards reading of [Morphisms of schemes](../06-Schemes%20and%20Modern%20Language/04-morphisms-and-fibre-products-in-outline.md): a point of $`\mathrm{Spec}\, A`$ with values in R is a map $`\mathrm{Spec}\, R \to \mathrm{Spec}\, A`$ ([The spectrum of a ring](../06-Schemes%20and%20Modern%20Language/02-spectrum-of-a-ring-and-schemes.md)).

The group law then has to live in A too, and the next step finds it.

### Step 1: the comultiplication is the product of two "general" points

Suppose every G(R) is a group, and ring maps respect the products. Take $`R = A \otimes A`$ and in it the two points X and Y. They are the most general pair of points: any pair $`(r, s)`$ in any G(R) is the image of $`(X, Y)`$ under the ring map $`X \mapsto r`$, $`Y \mapsto s`$.

Their product $`X \cdot Y`$ is a point of $`G(A \otimes A)`$, so it is one element of $`A \otimes A`$ satisfying the equations. Call it $`\Delta(x)`$. Every other product is its image: $`r \cdot s = D(r, s)`$. So the whole group law, in every ring, is one polynomial D.

The converse runs the same way. If $`\Delta`$ is a ring map, f(D(X, Y)) is 0 in $`A \otimes A`$, so D(r, s) is a point. Associativity in every R is one identity in three letters, D(D(X, Y), Z) = D(X, D(Y, Z)): coassociativity. Identity and inverses match the counit and antipode the same way.

<details>
<summary>The axioms for the five examples, by hand</summary>

**$`\mu_n`$.** $`D = XY`$. Well defined: $`(XY)^n - 1 = X^n Y^n - 1 = 1 \cdot 1 - 1 = 0`$ in $`A \otimes A`$. Coassociative: $`(XY)Z = X(YZ)`$. Counit: $`X \cdot 1 = X`$. Antipode: $`X^{n-1} \cdot X = X^n = 1`$.

**$`\mathbb{G}_a`$ and $`\alpha_p`$.** $`D = X + Y`$, identity 0, inverse $`-X`$. For $`\alpha_p`$ the law must respect $`t^p = 0`$:

$`\displaystyle (X + Y)^p = \sum_{i=0}^{p} \binom{p}{i} X^i Y^{p-i} = X^p + Y^p = 0`$

The middle binomial coefficients are multiples of p, so they vanish exactly when p = 0 in the ring. Over ℤ with p = 2 the middle term $`2XY`$ survives.

**$`\mathbb{G}_m`$.** $`D = XY`$ and $`S(t) = 1/t`$, which is in A because A inverts t.

**$`\mathrm{GL}_n`$.** $`\Delta(x_{ij})`$ is entry (i, j) of the product of the first matrix and the second, so coassociativity is associativity of matrix multiplication. The determinant is multiplicative, so 1/det is respected. The antipode gives the inverse matrix: the adjugate divided by det.

</details>

### Step 2: the five examples, counted

The functor of points turns each example into counting.

- **$`\mu_n(\mathbb{F}_p)`$** is the n-th roots of 1 among the p − 1 nonzero residues. Those form a cyclic group, so the count is $`\gcd(n, p - 1)`$. Over $`\mathbb{F}_5`$, n = 2 to 6 gives 2, 1, 4, 1, 2.
- **$`\mathbb{G}_a(\mathbb{F}_3)`$** is all 3 elements; $`\mathbb{G}_a(\mathbb{F}_3[e])`$ is all 9.
- **$`\mathrm{GL}_2(\mathbb{F}_3)`$**: the first column is any of the $`9 - 1 = 8`$ nonzero vectors, the second any of the $`9 - 3 = 6`$ vectors off the first one's line. That gives 48.

$`\mathrm{GL}_2`$ is the shelf's house example. Its **Borel subgroup** B is the invertible upper triangular matrices: $`2 \times 2 \times 3 = 12`$ of them over $`\mathbb{F}_3`$. With $`s = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}`$, the products $`b_1 s b_2`$ fill the other 36 matrices. So $`48 = 12 + 36`$, the Bruhat decomposition of [The Weyl group and the Bruhat decomposition](08-weyl-group-and-bruhat-decomposition.md). The code lists all three sets.

### Step 3: the tangent space is the dual-number points above the identity

A dual-number point $`1 + b\,e`$ of $`\mu_n`$ needs $`(1 + b\,e)^n = 1`$. Expand: every term with $`e^2`$ dies, so

```math
(1 + b\,e)^n = 1 + n\,b\,e
```

**Read it aloud:** raising one plus b e to the n-th power gives one plus n b e, because e squared is zero.

So $`b`$ must satisfy $`n\,b = 0`$ in k. If n is nonzero in k, only b = 0 works: tangent space 0. If the characteristic p divides n, every b works: tangent space of dimension 1. This is the dual-number tangent test of [Kahler differentials](../08-Sheaf%20Cohomology%20and%20Differentials/01-kahler-differentials.md): it asks whether $`f'(1) = n`$ is zero in k.

For $`\mathrm{GL}_2`$ over $`\mathbb{F}_3`$, the points above the identity are $`I + e\,M`$ for any of the $`3^4 = 81`$ matrices M. All are invertible, since $`\det(I + eM) = 1 + e\,\mathrm{tr}\,M`$. The tangent dimension 4 equals the dimension of $`\mathrm{GL}_2`$, as for a smooth group. $`\mathrm{GL}_2(\mathbb{F}_3[e])`$ has $`48 \times 81 = 3888`$ points.

### Step 4: one point, order p

Over $`\mathbb{F}_p`$, put $`u = x - 1`$. Then

```math
x^p - 1 = (x - 1)^p \quad \text{in } \mathbb{F}_p[x], \qquad \text{so} \qquad \mathcal{O}(\mu_p) = \mathbb{F}_p[u]/(u^p)
```

**Read it aloud:** in characteristic p, x to the p minus 1 is x minus 1 to the p, so the coordinate ring of $`\mu_p`$ is polynomials in u with u to the p set to zero.

The binomial coefficients in the middle are multiples of p, which is why the two sides agree. That ring has one prime ideal, $`(u)`$, so $`\mu_p`$ has one point over every field of characteristic p: x = 1. Yet $`\dim A = p`$, so its order is p. And u is a nonzero nilpotent: the ring is not **reduced** (it has nonzero elements with a zero power). The scheme is a point with p − 1 layers of infinitesimal fuzz.

$`\alpha_p`$ has the same ring, $`\mathbb{F}_p[t]/(t^p)`$, and the same counts over $`\mathbb{F}_p`$ and $`\mathbb{F}_p[e]`$. It is a different group, and the **characters** tell them apart. A character is a homomorphism $`G \to \mathbb{G}_m`$; on the ring side it is an element g of A with $`\Delta(g) = g \otimes g`$ and $`\varepsilon(g) = 1`$, called **grouplike**.

- In $`\mathcal{O}(\mu_p)`$ the grouplike elements are $`1, x, \dots, x^{p-1}`$: p characters, forming the cyclic group $`\mathbb{Z}/p`$.
- In $`\mathcal{O}(\alpha_p)`$ only 1 is grouplike: one character.

The code searches all $`p^p`$ elements of A for p = 2 and 3 and finds exactly these. This is **Cartier duality** in numbers. Every finite commutative group scheme G has a dual whose R-points are the homomorphisms $`G \to \mathbb{G}_m`$ over R. The dual of $`\mu_p`$ is the constant group $`\mathbb{Z}/p`$, which has p points. $`\alpha_p`$ is its own dual (Waterhouse, chapter 2).

The same objects appear as kernels. In characteristic p, Frobenius $`x \mapsto x^p`$ is a homomorphism. On $`\mathbb{G}_m`$ its kernel is $`x^p = 1`$, which is $`\mu_p`$; on $`\mathbb{G}_a`$ it is $`\alpha_p`$. On an elliptic curve, [Isogenies](../04-Elliptic%20Curves/11-isogenies-and-the-dual-isogeny.md) found that Frobenius has degree p but kernel {O}. As a group scheme that kernel has order p and one point. Over an algebraically closed field it is $`\mu_p`$ for an ordinary curve and $`\alpha_p`$ for a supersingular one.

### Step 5: Cartier's theorem, and why characteristic 0 forbids the fuzz

**Cartier's theorem.** Over a field of characteristic 0, every group scheme of finite type (cut out by finitely many equations in finitely many variables) is smooth. In particular its coordinate ring is reduced, and a finite one has as many points over an algebraically closed field as its order.

The idea of the proof, in words. Pick coordinates $`u_1, \dots, u_d`$ at the identity whose classes form a basis of $`\mathfrak{m}/\mathfrak{m}^2`$. The group law moves tangent vectors to every point, and that gives derivations $`D_1, \dots, D_d`$ of A, one per tangent direction, with $`D_i(u_j) = \delta_{ij}`$ at the identity. Now suppose a polynomial in the $`u_j`$ of lowest degree m were zero in A. Apply derivations m times and evaluate at the identity. The leading coefficient comes out multiplied by a product of whole numbers up to m. In characteristic 0 that product is not zero, so the coefficient was zero. No relation survives, so the local ring is as large as the tangent space says: smooth (Waterhouse, section 11.4).

In characteristic p the step fails at $`u^p`$. Its derivative is $`p\,u^{p-1}\,du = 0`$. The equation $`u^p = 0`$ is invisible to every derivation, and that is how $`\mu_p`$ survives. Over ℚ the test of Step 3 reads $`f'(1) = n \neq 0`$ for every n: $`\mu_n`$ over ℚ has tangent dimension 0, as Cartier requires.

In every characteristic, a reduced group scheme over a perfect field (one where every element has a p-th root, such as $`\mathbb{F}_p`$) is smooth (Milne, chapter 1). So in characteristic p, non-smooth means non-reduced, as $`\mu_p`$ shows. Smoothness is defined in [Flat, smooth and etale](../08-Sheaf%20Cohomology%20and%20Differentials/03-flat-smooth-and-etale-morphisms.md).

---

## Worked numbers, by hand

The example: $`\mu_2`$, with coordinate ring $`\mathbb{Z}[x]/(x^2 - 1)`$ and $`\Delta(x) = x \otimes x`$, over $`\mathbb{F}_3`$ and then $`\mathbb{F}_2`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| Points over $`\mathbb{F}_3`$ | $`0^2 = 0`$, $`1^2 = 1`$, $`2^2 = 4 = 1`$ | {1, 2}: 2 points |
| A product, read off $`D = XY`$ | $`2 \times 2 = 4 = 1`$ in $`\mathbb{F}_3`$ | 2 is its own inverse |
| Tangent over $`\mathbb{F}_3`$ | $`(1 + b\,e)^2 = 1 + 2b\,e`$; $`2b = 0`$ forces b = 0 | dimension 0 |
| Points over $`\mathbb{F}_2`$ | $`0^2 = 0`$, $`1^2 = 1`$ | {1}: 1 point |
| The equation mod 2 | $`(x - 1)^2 = x^2 - 2x + 1 = x^2 - 1`$ | a double root at 1 |
| Points over $`\mathbb{F}_2[e]`$ | $`(a + b\,e)^2 = a^2 + 2ab\,e = a^2`$, so a = 1, b free | {1, 1 + e}: 2 points |
| A product in $`\mathbb{F}_2[e]`$ | $`(1 + e)(1 + e) = 1 + 2e = 1`$ | 1 + e is its own inverse |
| Order | basis 1, x of A | 2 over both fields |
| Characters over $`\mathbb{F}_2`$ | grouplike elements 1 and x | 2, the group $`\mathbb{Z}/2`$ |
| **Over $`\mathbb{F}_2`$** | one point, order 2, tangent dimension 1 | **not the trivial group** |

So over $`\mathbb{F}_2`$ the square roots of 1 form a group of order 2 that no field can see, but the dual numbers and the two characters do.

The same tests run across $`\mu_n`$, for n = 2 to 6:

| Field | Points $`\gcd(n, p - 1)`$ | Tangent dimensions | Rule |
| --- | --- | --- | --- |
| $`\mathbb{F}_2`$ | 1, 1, 1, 1, 1 | 1, 0, 1, 0, 1 | 1 exactly when 2 divides n |
| $`\mathbb{F}_3`$ | 2, 1, 2, 1, 2 | 0, 1, 0, 0, 1 | 1 exactly when 3 divides n |
| $`\mathbb{F}_5`$ | 2, 1, 4, 1, 2 | 0, 0, 0, 1, 0 | 1 exactly when 5 divides n |
| ℚ | (not counted) | 0, 0, 0, 0, 0 | f′(1) = n is never 0 (Cartier) |

And the house example, smooth: $`\lvert\mathrm{GL}_2(\mathbb{F}_3[e])\rvert = 3888 = 48 \times 81`$, tangent dimension 4, as in Step 3.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Give $`\mathbb{Z}[x]/(x^2 - 1)`$ the additive law $`D = X + Y`$ | $`(X + Y)^2 - 1`$ reduces to $`2XY + 1`$, not 0; over $`\mathbb{F}_3`$, 1 + 2 = 0 is not a point | $`\Delta`$ does not respect the equation, so it is not a ring map |
| Read $`\mu_2`$ over $`\mathbb{F}_2`$ from its $`\mathbb{F}_2`$-points alone | 1 point, "trivial"; over $`\mathbb{F}_2[e]`$ there are 2 | a field cannot see a double root; $`x^2 - 1 = (x - 1)^2`$ mod 2 |
| Define $`\alpha_2`$ over ℤ | $`(X + Y)^2`$ reduces to $`2XY`$, not 0 | the additive law respects $`t^2 = 0`$ only where 2 = 0 |
| Use all 2 × 2 matrices for $`\mathrm{GL}_2`$ | 81 over $`\mathbb{F}_3`$, of which 33 have no inverse | no antipode without $`1/\det`$ |

The code prints all four.

---

## Code, from first principles, and it actually runs

Polynomials in up to three letters are dictionaries of exact integer coefficients, reduced mod p and mod the defining equation by hand. Nothing imported knows the answer. The scripts take four independent roads:

1. **The ring side:** check the three rules (coassociativity, counit, antipode) and that $`\Delta`$ respects the equation, as polynomial identities in $`A \otimes A`$ and $`A \otimes A \otimes A`$, using no points.
2. **The point side:** list $`G(\mathbb{F}_p)`$ and $`G(\mathbb{F}_p[e])`$ by trying every element, and check closure, identity and inverses with the law read off D and S.
3. **Two tangent tests:** count dual-number points above the identity, against $`\dim \mathfrak{m}/\mathfrak{m}^2`$ from the ring alone (1 exactly when $`f'(1) = 0`$); count $`\mu_n(\mathbb{F}_p)`$ against $`\gcd(n, p - 1)`$.
4. **Characters and the house example:** search every element of A for grouplike ones; count $`\mathrm{GL}_2(\mathbb{F}_3)`$ against $`(9 - 1)(9 - 3)`$, B against $`2 \cdot 2 \cdot 3`$, and check that B and BsB split it; invert every invertible $`g + e\,h`$ over $`\mathbb{F}_3[e]`$ explicitly.

### Python

```python
# Group schemes by their points and by their coordinate rings: mu_n, alpha_p, G_a, G_m, GL_2.
# Standard library only, exact integers. A group scheme is (f, D, unit, S): coordinate ring Z[x]/(f),
# f monic (None: no equation); comultiplication x -> D(X, Y), with X = x (x) 1 and Y = 1 (x) x;
# counit x -> unit; antipode x -> S(x). Arithmetic is mod p, or over Z when p = 0.
from math import gcd

X, Y, Z, ONE = {(1, 0, 0): 1}, {(0, 1, 0): 1}, {(0, 0, 1): 1}, {(0, 0, 0): 1}
def md(c, p): return c % p if p else c
def clean(a, p): return {e: md(c, p) for e, c in a.items() if md(c, p)}
def add(a, b, p):
    r = dict(a)
    for e, c in b.items(): r[e] = r.get(e, 0) + c
    return clean(r, p)
def mul(a, b, p):
    r = {}
    for ea, ca in a.items():
        for eb, cb in b.items():
            e = (ea[0] + eb[0], ea[1] + eb[1], ea[2] + eb[2]); r[e] = r.get(e, 0) + ca * cb
    return clean(r, p)
def compose(g, subs, p):  # g(subs[0], subs[1], subs[2]), each subs a polynomial
    r = {}
    for e, c in g.items():
        t = {(0, 0, 0): c}
        for v in range(3):
            for _ in range(e[v]): t = mul(t, subs[v], p)
        r = add(r, t, p)
    return r
def red(a, f, p):  # reduce every variable modulo the monic f: x^n -> x^n - f(x)
    if f is None: return clean(a, p)
    n, a = len(f) - 1, dict(a)
    while True:
        big = [(e, v) for e in a for v in range(3) if e[v] >= n]
        if not big: return clean(a, p)
        e, v = big[0]; c = a.pop(e)
        for i, fi in enumerate(f[:-1]):
            e2 = list(e); e2[v] += i - n; e2 = tuple(e2); a[e2] = md(a.get(e2, 0) - c * fi, p)
        a = clean(a, p)
def poly1(cs): return {(i, 0, 0): c for i, c in enumerate(cs) if c}
def mu(n): return ([-1] + [0] * (n - 1) + [1], mul(X, Y, 0), 1, poly1([0] * (n - 1) + [1]))
def alpha(q): return ([0] * q + [1], add(X, Y, 0), 0, {(1, 0, 0): -1})
GA = (None, add(X, Y, 0), 0, {(1, 0, 0): -1})
BAD = ([-1, 0, 1], add(X, Y, 0), 0, {(1, 0, 0): -1})  # mistake: mu_2's ring with the additive law
def hopf(G, p):  # the four axioms, checked in the coordinate ring, no points used
    f, D, u, S = G; U = {(0, 0, 0): u} if u else {}
    ok = f is None or red(compose(poly1(f), [D, {}, {}], p), f, p) == {}
    co = red(compose(D, [D, Z, {}], p), f, p) == red(compose(D, [X, compose(D, [Y, Z, {}], p), {}], p), f, p)
    cu = red(compose(D, [X, U, {}], p), f, p) == red(X, f, p)
    an = red(compose(D, [S, X, {}], p), f, p) == clean(U, p)
    return ok, co, cu, an
def dm(a, b, p): return (a[0] * b[0] % p, (a[0] * b[1] + a[1] * b[0]) % p)  # dual numbers, e^2 = 0
def ev(g, xs, p):  # g at dual numbers xs = (x, y)
    r = (0, 0)
    for e, c in g.items():
        t = (c % p, 0)
        for v in range(2):
            for _ in range(e[v]): t = dm(t, xs[v], p)
        r = ((r[0] + t[0]) % p, (r[1] + t[1]) % p)
    return r
def points(G, p, dual):  # G(F_p) or G(F_p[e]) as solutions of f = 0, by enumeration
    f = G[0]; R = [(a, b) for a in range(p) for b in (range(p) if dual else [0])]
    return [r for r in R if f is None or ev(poly1(f), (r, (0, 0)), p) == (0, 0)]
def group_ok(G, pts, p):  # closure, unit and inverses, with the law read off D and S
    D, u, S = G[1], (G[2] % p, 0), G[3]
    cl = all(ev(D, (r, s), p) in pts for r in pts for s in pts)
    return cl and u in pts and all(ev(D, (ev(S, (r, (0, 0)), p), r), p) == u for r in pts)
def tangent_dim(G, p):  # dim of m/m^2 from the ring alone: 1 exactly when f'(unit) = 0 mod p
    f = G[0]; return 1 if f is None or sum(i * c * G[2] ** (i - 1) for i, c in enumerate(f) if i) % p == 0 else 0
yn = lambda b: "yes" if b else "NO"
def name(f): return "Z" if f == 0 else f"F_{f}"

print("rings: F_p = integers mod p; F_p[e] = dual numbers a + b e with e^2 = 0; Z exact")
for nm, G, p in [("mu_2", mu(2), 0), ("mu_2", mu(2), 2), ("mu_3", mu(3), 3), ("alpha_2", alpha(2), 2),
                 ("alpha_3", alpha(3), 3), ("G_a", GA, 0)]:
    h = hopf(G, p); assert all(h)
    print(f"{nm} over {name(p)}: Delta well defined {yn(h[0])}, coassociative {yn(h[1])}, counit {yn(h[2])}, antipode {yn(h[3])}")
rows = []
for nm, G, p in [("mu_2", mu(2), 3), ("mu_2", mu(2), 5), ("mu_2", mu(2), 2), ("alpha_2", alpha(2), 2),
                 ("mu_3", mu(3), 3), ("alpha_3", alpha(3), 3), ("G_a", GA, 3)]:
    P0, P1 = points(G, p, False), points(G, p, True); assert group_ok(G, P1, p)
    ker = [r for r in P1 if r[0] == G[2] % p]; d = tangent_dim(G, p); assert len(ker) == p ** d
    rows.append((nm, p, len(P0), len(P1)))
    show = ", ".join(((f"{a} + " if a else "") + (f"{b}e" if b > 1 else "e")) if b else str(a) for a, b in ker)
    print(f"{nm} over F_{p}: |G(F_{p})| = {len(P0)}, |G(F_{p}[e])| = {len(P1)}; above the unit: {show}; tangent dim {d}")
ee, tt = ev(mu(2)[1], ((1, 1), (1, 1)), 2), ev(mu(2)[1], ((2, 0), (2, 0)), 3); assert ee == tt == (1, 0)
print(f"products read off Delta: in mu_2(F_3), 2 x 2 = {tt[0]}; in mu_2(F_2[e]), (1 + e)(1 + e) = 1 + 2e = {ee[0]}")
for p in (2, 3, 5):  # mu_n for n = 2..6: points against gcd(n, p - 1), tangent dims against p | n
    c = [len(points(mu(n), p, False)) for n in range(2, 7)]; t = [tangent_dim(mu(n), p) for n in range(2, 7)]
    tb = [len([r for r in points(mu(n), p, True) if r[0] == 1]) for n in range(2, 7)]
    assert c == [gcd(n, p - 1) for n in range(2, 7)] and tb == [p ** d for d in t]
    print(f"mu_n over F_{p}, n = 2..6: points {c} = gcd(n, {p - 1}); tangent dims {t}; 1 exactly when {p} divides n")
print(f"mu_n over Q, n = 2..6: f'(1) = n = {list(range(2, 7))}, never 0, so tangent dims {[0] * 5} (Cartier)")
for nm, G, p in [("mu_2", mu(2), 2), ("mu_3", mu(3), 3), ("alpha_2", alpha(2), 2), ("alpha_3", alpha(3), 3)]:
    gl = []  # characters G -> G_m are the grouplike g in A: Delta(g) = g (x) g and counit(g) = 1
    for k in range(p ** p):
        cs = [k // p ** i % p for i in range(p)]; g = poly1(cs)
        if red(compose(g, [G[1], {}, {}], p), G[0], p) == mul(g, compose(g, [Y, {}, {}], p), p) and sum(c * G[2] ** i for i, c in enumerate(cs)) % p == 1:
            gl.append(" + ".join(("x" if i == 1 else f"x^{i}") if i else "1" for i, c in enumerate(cs) if c))
    assert len(gl) == (p if nm[0] == "m" else 1)
    print(f"characters of {nm} over F_{p}: {len(gl)}: {', '.join(gl)}")
q = 3; M = [(a, b, c, d) for a in range(q) for b in range(q) for c in range(q) for d in range(q)]
def mm(g, h): return ((g[0] * h[0] + g[1] * h[2]) % q, (g[0] * h[1] + g[1] * h[3]) % q, (g[2] * h[0] + g[3] * h[2]) % q, (g[2] * h[1] + g[3] * h[3]) % q)
GL = [g for g in M if (g[0] * g[3] - g[1] * g[2]) % q]; I = (1, 0, 0, 1)
def S2(g): di = pow((g[0] * g[3] - g[1] * g[2]) % q, q - 2, q); return (g[3] * di % q, -g[1] * di % q, -g[2] * di % q, g[0] * di % q)
sg = set(GL); assert all(mm(S2(g), g) == I and mm(g, h) in sg for g in GL for h in GL)
assert all(mm(mm(g, h), k) == mm(g, mm(h, k)) for g in GL for h in GL for k in GL[::4])
B = [g for g in GL if g[2] == 0]; s = (0, 1, 1, 0); BsB = {mm(mm(b, s), c) for b in B for c in B}
assert len(GL) == (q * q - 1) * (q * q - q) and len(B) == (q - 1) ** 2 * q and BsB.isdisjoint(B) and len(BsB) + len(B) == len(GL)
print(f"GL_2 over F_3: {len(GL)} points = (9 - 1)(9 - 3); |B| = {len(B)}, |BsB| = {len(BsB)}, B and BsB fill GL_2: yes")
def dd(g, h): return ((g[0] * g[3] - g[1] * g[2]) % q, (g[0] * h[3] + h[0] * g[3] - g[1] * h[2] - h[1] * g[2]) % q)  # det(g + e h)
def dmm(a, b): return mm(a[0], b[0]), tuple((x + y) % q for x, y in zip(mm(a[0], b[1]), mm(a[1], b[0])))  # (g + e h)(g' + e h')
dual = [(g, h) for g in M for h in M]  # g + e h over F_3[e]: a unit when det(g + e h) has nonzero real part
units = [(g, h) for g, h in dual if dd(g, h)[0]]; kd = [h for g, h in dual if g == I]  # inverse: S(g) - e S(g) h S(g)
assert all(dmm((g, h), (S2(g), tuple(-x % q for x in mm(mm(S2(g), h), S2(g))))) == (I, (0, 0, 0, 0)) for g, h in units)
assert len(units) == len(GL) * 3 ** 4 and all(dd(I, h) == (1, (h[0] + h[3]) % q) for h in kd)  # det(I + e h) = 1 + e tr h
print(f"GL_2 over F_3[e]: {len(units)} points = 48 x 81; above the identity: {len(kd)} = 3^4, tangent dim 4 = dim GL_2")
f2 = red(compose(poly1(BAD[0]), [BAD[1], {}, {}], 0), BAD[0], 0)
print(f"mistake 1, additive law on mu_2: f(X + Y) mod (X^2 - 1, Y^2 - 1) = {f2.get((1, 1, 0), 0)}XY + {f2.get((0, 0, 0), 0)}, not 0")
P3 = points(BAD, 3, False); bad = [(r[0], s[0]) for r in P3 for s in P3 if ev(BAD[1], (r, s), 3) not in P3]
assert not hopf(BAD, 0)[0] and bad
print(f"   over F_3 the points are {[r[0] for r in P3]}, but {bad[0][0]} + {bad[0][1]} = {sum(bad[0]) % 3} is not one")
sq = mul(poly1([-1, 1]), poly1([-1, 1]), 2); assert sq == clean(poly1(mu(2)[0]), 2)
print(f"mistake 2, mu_2 over F_2, where x^2 - 1 = (x - 1)^2: {rows[2][2]} point, looks trivial; over F_2[e]: {rows[2][3]}")
a2z = red(compose(poly1(alpha(2)[0]), [alpha(2)[1], {}, {}], 0), alpha(2)[0], 0); assert a2z and not hopf(alpha(2), 0)[0]
print(f"mistake 3, alpha_2 over Z: x^2 = 0 with the additive law: (X + Y)^2 reduces to {a2z[(1, 1, 0)]}XY, not 0")
print(f"mistake 4, all 2 x 2 matrices over F_3: {len(M)}, of which {len(M) - len(GL)} have no inverse: no antipode")
print("bars: " + "; ".join(f"{nm}/F_{p} {a} {b}" for nm, p, a, b in rows))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
rings: F_p = integers mod p; F_p[e] = dual numbers a + b e with e^2 = 0; Z exact
mu_2 over Z: Delta well defined yes, coassociative yes, counit yes, antipode yes
mu_2 over F_2: Delta well defined yes, coassociative yes, counit yes, antipode yes
mu_3 over F_3: Delta well defined yes, coassociative yes, counit yes, antipode yes
alpha_2 over F_2: Delta well defined yes, coassociative yes, counit yes, antipode yes
alpha_3 over F_3: Delta well defined yes, coassociative yes, counit yes, antipode yes
G_a over Z: Delta well defined yes, coassociative yes, counit yes, antipode yes
mu_2 over F_3: |G(F_3)| = 2, |G(F_3[e])| = 2; above the unit: 1; tangent dim 0
mu_2 over F_5: |G(F_5)| = 2, |G(F_5[e])| = 2; above the unit: 1; tangent dim 0
mu_2 over F_2: |G(F_2)| = 1, |G(F_2[e])| = 2; above the unit: 1, 1 + e; tangent dim 1
alpha_2 over F_2: |G(F_2)| = 1, |G(F_2[e])| = 2; above the unit: 0, e; tangent dim 1
mu_3 over F_3: |G(F_3)| = 1, |G(F_3[e])| = 3; above the unit: 1, 1 + e, 1 + 2e; tangent dim 1
alpha_3 over F_3: |G(F_3)| = 1, |G(F_3[e])| = 3; above the unit: 0, e, 2e; tangent dim 1
G_a over F_3: |G(F_3)| = 3, |G(F_3[e])| = 9; above the unit: 0, e, 2e; tangent dim 1
products read off Delta: in mu_2(F_3), 2 x 2 = 1; in mu_2(F_2[e]), (1 + e)(1 + e) = 1 + 2e = 1
mu_n over F_2, n = 2..6: points [1, 1, 1, 1, 1] = gcd(n, 1); tangent dims [1, 0, 1, 0, 1]; 1 exactly when 2 divides n
mu_n over F_3, n = 2..6: points [2, 1, 2, 1, 2] = gcd(n, 2); tangent dims [0, 1, 0, 0, 1]; 1 exactly when 3 divides n
mu_n over F_5, n = 2..6: points [2, 1, 4, 1, 2] = gcd(n, 4); tangent dims [0, 0, 0, 1, 0]; 1 exactly when 5 divides n
mu_n over Q, n = 2..6: f'(1) = n = [2, 3, 4, 5, 6], never 0, so tangent dims [0, 0, 0, 0, 0] (Cartier)
characters of mu_2 over F_2: 2: 1, x
characters of mu_3 over F_3: 3: 1, x, x^2
characters of alpha_2 over F_2: 1: 1
characters of alpha_3 over F_3: 1: 1
GL_2 over F_3: 48 points = (9 - 1)(9 - 3); |B| = 12, |BsB| = 36, B and BsB fill GL_2: yes
GL_2 over F_3[e]: 3888 points = 48 x 81; above the identity: 81 = 3^4, tangent dim 4 = dim GL_2
mistake 1, additive law on mu_2: f(X + Y) mod (X^2 - 1, Y^2 - 1) = 2XY + 1, not 0
   over F_3 the points are [1, 2], but 1 + 2 = 0 is not one
mistake 2, mu_2 over F_2, where x^2 - 1 = (x - 1)^2: 1 point, looks trivial; over F_2[e]: 2
mistake 3, alpha_2 over Z: x^2 = 0 with the additive law: (X + Y)^2 reduces to 2XY, not 0
mistake 4, all 2 x 2 matrices over F_3: 81, of which 33 have no inverse: no antipode
bars: mu_2/F_3 2 2; mu_2/F_5 2 2; mu_2/F_2 1 2; alpha_2/F_2 1 2; mu_3/F_3 1 3; alpha_3/F_3 1 3; G_a/F_3 3 9
ALL CHECKS PASS
```

### Rust

```rust
// Group schemes by their points and by their coordinate rings: mu_n, alpha_p, G_a, G_m, GL_2.
// Std only, exact integers. A group scheme is (f, D, unit, S): coordinate ring Z[x]/(f),
// f monic (None: no equation); comultiplication x -> D(X, Y), with X = x (x) 1 and Y = 1 (x) x;
// counit x -> unit; antipode x -> S(x). Arithmetic is mod p, or over Z when p = 0.
use std::collections::{BTreeMap, HashSet};
type P = BTreeMap<[usize; 3], i64>;
type D = (i64, i64); // dual number a + b e, e^2 = 0
#[derive(Clone)]
struct G { f: Option<Vec<i64>>, d: P, u: i64, s: P }

fn mono(e: [usize; 3], c: i64) -> P { let mut r = P::new(); if c != 0 { r.insert(e, c); } r }
fn md(c: i64, p: i64) -> i64 { if p == 0 { c } else { c.rem_euclid(p) } }
fn clean(a: &P, p: i64) -> P { a.iter().map(|(e, c)| (*e, md(*c, p))).filter(|(_, c)| *c != 0).collect() }
fn add(a: &P, b: &P, p: i64) -> P { let mut r = a.clone(); for (e, c) in b { *r.entry(*e).or_insert(0) += c; } clean(&r, p) }
fn mul(a: &P, b: &P, p: i64) -> P {
    let mut r = P::new();
    for (ea, ca) in a { for (eb, cb) in b {
        *r.entry([ea[0] + eb[0], ea[1] + eb[1], ea[2] + eb[2]]).or_insert(0) += ca * cb; } }
    clean(&r, p)
}
fn compose(g: &P, subs: [&P; 3], p: i64) -> P {
    let mut r = P::new();
    for (e, c) in g {
        let mut t = mono([0, 0, 0], *c);
        for v in 0..3 { for _ in 0..e[v] { t = mul(&t, subs[v], p); } }
        r = add(&r, &t, p);
    }
    r
}
fn red(a: &P, f: &Option<Vec<i64>>, p: i64) -> P {
    let f = match f { None => return clean(a, p), Some(f) => f };
    let n = f.len() - 1; let mut a = a.clone();
    loop {
        let big = a.keys().flat_map(|e| (0..3).map(move |v| (*e, v))).find(|(e, v)| e[*v] >= n);
        let (e, v) = match big { None => return clean(&a, p), Some(b) => b };
        let c = a.remove(&e).unwrap();
        for (i, fi) in f[..n].iter().enumerate() {
            let mut e2 = e; e2[v] = e2[v] + i - n; let x = a.get(&e2).copied().unwrap_or(0) - c * fi; a.insert(e2, md(x, p));
        }
        a = clean(&a, p);
    }
}
fn poly1(cs: &[i64]) -> P { cs.iter().enumerate().filter(|(_, c)| **c != 0).map(|(i, c)| ([i, 0, 0], *c)).collect() }
fn xv() -> P { mono([1, 0, 0], 1) }
fn yv() -> P { mono([0, 1, 0], 1) }
fn zv() -> P { mono([0, 0, 1], 1) }
fn mu(n: usize) -> G { let mut f = vec![0; n + 1]; f[0] = -1; f[n] = 1; let mut s = vec![0; n]; s[n - 1] = 1;
    G { f: Some(f), d: mul(&xv(), &yv(), 0), u: 1, s: poly1(&s) } }
fn alpha(q: usize) -> G { let mut f = vec![0; q + 1]; f[q] = 1; G { f: Some(f), d: add(&xv(), &yv(), 0), u: 0, s: mono([1, 0, 0], -1) } }
fn ga() -> G { G { f: None, d: add(&xv(), &yv(), 0), u: 0, s: mono([1, 0, 0], -1) } }
fn bad() -> G { G { f: Some(vec![-1, 0, 1]), d: add(&xv(), &yv(), 0), u: 0, s: mono([1, 0, 0], -1) } }
fn hopf(g: &G, p: i64) -> [bool; 4] {
    let (f, d, e) = (&g.f, &g.d, P::new()); let uu = mono([0, 0, 0], g.u);
    let ok = match f { None => true, Some(fv) => red(&compose(&poly1(fv), [d, &e, &e], p), f, p).is_empty() };
    let co = red(&compose(d, [d, &zv(), &e], p), f, p) == red(&compose(d, [&xv(), &compose(d, [&yv(), &zv(), &e], p), &e], p), f, p);
    let cu = red(&compose(d, [&xv(), &uu, &e], p), f, p) == red(&xv(), f, p);
    let an = red(&compose(d, [&g.s, &xv(), &e], p), f, p) == clean(&uu, p);
    [ok, co, cu, an]
}
fn dm(a: D, b: D, p: i64) -> D { (a.0 * b.0 % p, (a.0 * b.1 + a.1 * b.0) % p) }
fn ev(g: &P, xs: [D; 2], p: i64) -> D {
    let mut r = (0, 0);
    for (e, c) in g {
        let mut t = (c.rem_euclid(p), 0);
        for v in 0..2 { for _ in 0..e[v] { t = dm(t, xs[v], p); } }
        r = ((r.0 + t.0) % p, (r.1 + t.1) % p);
    }
    r
}
fn points(g: &G, p: i64, dual: bool) -> Vec<D> {
    let mut out = vec![];
    for a in 0..p { for b in 0..(if dual { p } else { 1 }) {
        if match &g.f { None => true, Some(f) => ev(&poly1(f), [(a, b), (0, 0)], p) == (0, 0) } { out.push((a, b)); } } }
    out
}
fn group_ok(g: &G, pts: &[D], p: i64) -> bool {
    let u = (g.u.rem_euclid(p), 0);
    let cl = pts.iter().all(|r| pts.iter().all(|s| pts.contains(&ev(&g.d, [*r, *s], p))));
    cl && pts.contains(&u) && pts.iter().all(|r| ev(&g.d, [ev(&g.s, [*r, (0, 0)], p), *r], p) == u)
}
fn tangent_dim(g: &G, p: i64) -> u32 {
    match &g.f { None => 1, Some(f) => {
        let s: i64 = f.iter().enumerate().skip(1).map(|(i, c)| i as i64 * c * g.u.pow(i as u32 - 1)).sum();
        if s.rem_euclid(p) == 0 { 1 } else { 0 } } }
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "NO" } }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a } else { gcd(b, a % b) } }
type M = [i64; 4];
fn mm(g: &M, h: &M) -> M { [(g[0] * h[0] + g[1] * h[2]) % 3, (g[0] * h[1] + g[1] * h[3]) % 3, (g[2] * h[0] + g[3] * h[2]) % 3, (g[2] * h[1] + g[3] * h[3]) % 3] }
fn det(g: &M) -> i64 { (g[0] * g[3] - g[1] * g[2]).rem_euclid(3) }

fn main() {
    println!("rings: F_p = integers mod p; F_p[e] = dual numbers a + b e with e^2 = 0; Z exact");
    for (nm, g, p) in [("mu_2", mu(2), 0), ("mu_2", mu(2), 2), ("mu_3", mu(3), 3), ("alpha_2", alpha(2), 2), ("alpha_3", alpha(3), 3), ("G_a", ga(), 0)] {
        let h = hopf(&g, p); assert!(h.iter().all(|b| *b));
        let name = if p == 0 { "Z".to_string() } else { format!("F_{}", p) };
        println!("{} over {}: Delta well defined {}, coassociative {}, counit {}, antipode {}", nm, name, yn(h[0]), yn(h[1]), yn(h[2]), yn(h[3]));
    }
    let mut rows = vec![];
    for (nm, g, p) in [("mu_2", mu(2), 3), ("mu_2", mu(2), 5), ("mu_2", mu(2), 2), ("alpha_2", alpha(2), 2), ("mu_3", mu(3), 3), ("alpha_3", alpha(3), 3), ("G_a", ga(), 3)] {
        let (p0, p1) = (points(&g, p, false), points(&g, p, true)); assert!(group_ok(&g, &p1, p));
        let ker: Vec<D> = p1.iter().filter(|r| r.0 == g.u.rem_euclid(p)).copied().collect();
        let d = tangent_dim(&g, p); assert_eq!(ker.len() as i64, p.pow(d));
        rows.push((nm, p, p0.len(), p1.len()));
        let show: Vec<String> = ker.iter().map(|&(a, b)| if b == 0 { a.to_string() } else {
            format!("{}{}", if a != 0 { format!("{} + ", a) } else { String::new() }, if b > 1 { format!("{}e", b) } else { "e".to_string() }) }).collect();
        println!("{} over F_{}: |G(F_{})| = {}, |G(F_{}[e])| = {}; above the unit: {}; tangent dim {}", nm, p, p, p0.len(), p, p1.len(), show.join(", "), d);
    }
    let (ee, tt) = (ev(&mu(2).d, [(1, 1), (1, 1)], 2), ev(&mu(2).d, [(2, 0), (2, 0)], 3)); assert!(ee == (1, 0) && tt == (1, 0));
    println!("products read off Delta: in mu_2(F_3), 2 x 2 = {}; in mu_2(F_2[e]), (1 + e)(1 + e) = 1 + 2e = {}", tt.0, ee.0);
    for p in [2i64, 3, 5] {
        let c: Vec<usize> = (2..7).map(|n| points(&mu(n), p, false).len()).collect();
        let t: Vec<u32> = (2..7).map(|n| tangent_dim(&mu(n), p)).collect();
        let tb: Vec<i64> = (2..7).map(|n| points(&mu(n), p, true).iter().filter(|r| r.0 == 1).count() as i64).collect();
        assert!(c.iter().zip(2..7).all(|(c, n)| *c as i64 == gcd(n, p - 1)) && tb.iter().zip(&t).all(|(b, d)| *b == p.pow(*d)));
        println!("mu_n over F_{}, n = 2..6: points {:?} = gcd(n, {}); tangent dims {:?}; 1 exactly when {} divides n", p, c, p - 1, t, p);
    }
    println!("mu_n over Q, n = 2..6: f'(1) = n = {:?}, never 0, so tangent dims {:?} (Cartier)", (2..7).collect::<Vec<i32>>(), [0; 5]);
    for (nm, g, p) in [("mu_2", mu(2), 2i64), ("mu_3", mu(3), 3), ("alpha_2", alpha(2), 2), ("alpha_3", alpha(3), 3)] {
        let mut gl = vec![]; // characters G -> G_m are the grouplike g in A: Delta(g) = g (x) g and counit(g) = 1
        for k in 0..p.pow(p as u32) {
            let cs: Vec<i64> = (0..p as u32).map(|i| k / p.pow(i) % p).collect(); let gg = poly1(&cs); let e = P::new();
            let cnt: i64 = cs.iter().enumerate().map(|(i, c)| c * g.u.pow(i as u32)).sum();
            if red(&compose(&gg, [&g.d, &e, &e], p), &g.f, p) == mul(&gg, &compose(&gg, [&yv(), &e, &e], p), p) && cnt % p == 1 {
                let s: Vec<String> = cs.iter().enumerate().filter(|(_, c)| **c != 0)
                    .map(|(i, _)| if i == 0 { "1".to_string() } else if i == 1 { "x".to_string() } else { format!("x^{}", i) }).collect();
                gl.push(s.join(" + "));
            }
        }
        assert_eq!(gl.len() as i64, if nm.starts_with('m') { p } else { 1 });
        println!("characters of {} over F_{}: {}: {}", nm, p, gl.len(), gl.join(", "));
    }
    let all: Vec<M> = (0..81).map(|k| [k / 27 % 3, k / 9 % 3, k / 3 % 3, k % 3]).collect();
    let gl2: Vec<M> = all.iter().filter(|g| det(g) != 0).copied().collect(); let id = [1, 0, 0, 1];
    let sg: HashSet<M> = gl2.iter().copied().collect();
    let s2 = |g: &M| { let di = if det(g) == 1 { 1 } else { 2 }; [g[3] * di % 3, (-g[1] * di).rem_euclid(3), (-g[2] * di).rem_euclid(3), g[0] * di % 3] };
    assert!(gl2.iter().all(|g| mm(&s2(g), g) == id && gl2.iter().all(|h| sg.contains(&mm(g, h)))));
    assert!(gl2.iter().all(|g| gl2.iter().all(|h| gl2.iter().step_by(4).all(|k| mm(&mm(g, h), k) == mm(g, &mm(h, k))))));
    let b: Vec<M> = gl2.iter().filter(|g| g[2] == 0).copied().collect(); let s = [0, 1, 1, 0];
    let bsb: HashSet<M> = b.iter().flat_map(|x| b.iter().map(move |y| mm(&mm(x, &s), y))).collect();
    assert!(gl2.len() == 8 * 6 && b.len() == 2 * 2 * 3 && b.iter().all(|x| !bsb.contains(x)) && bsb.len() + b.len() == gl2.len());
    println!("GL_2 over F_3: {} points = (9 - 1)(9 - 3); |B| = {}, |BsB| = {}, B and BsB fill GL_2: yes", gl2.len(), b.len(), bsb.len());
    let dd = |g: &M, h: &M| (det(g), (g[0] * h[3] + h[0] * g[3] - g[1] * h[2] - h[1] * g[2]).rem_euclid(3)); // det(g + e h)
    let dmm = |a: (M, M), b: (M, M)| { let (x, y) = (mm(&a.0, &b.1), mm(&a.1, &b.0)); (mm(&a.0, &b.0), [0, 1, 2, 3].map(|i| (x[i] + y[i]) % 3)) };
    let dual: Vec<(M, M)> = all.iter().flat_map(|g| all.iter().map(move |h| (*g, *h))).collect(); // g + e h over F_3[e]
    let units: Vec<(M, M)> = dual.iter().filter(|(g, h)| dd(g, h).0 != 0).copied().collect(); // unit: nonzero real part of det
    let kd: Vec<M> = dual.iter().filter(|(g, _)| *g == id).map(|(_, h)| *h).collect(); // inverse: S(g) - e S(g) h S(g)
    assert!(units.iter().all(|(g, h)| { let w = s2(g); dmm((*g, *h), (w, mm(&mm(&w, h), &w).map(|x| (3 - x) % 3))) == (id, [0; 4]) }));
    assert!(units.len() == gl2.len() * 81 && kd.iter().all(|h| dd(&id, h) == (1, (h[0] + h[3]) % 3))); // det(I + e h) = 1 + e tr h
    println!("GL_2 over F_3[e]: {} points = 48 x 81; above the identity: {} = 3^4, tangent dim 4 = dim GL_2", units.len(), kd.len());
    let bd = bad(); let e = P::new();
    let f2 = red(&compose(&poly1(bd.f.as_ref().unwrap()), [&bd.d, &e, &e], 0), &bd.f, 0);
    println!("mistake 1, additive law on mu_2: f(X + Y) mod (X^2 - 1, Y^2 - 1) = {}XY + {}, not 0", f2.get(&[1, 1, 0]).unwrap_or(&0), f2.get(&[0, 0, 0]).unwrap_or(&0));
    let p3 = points(&bd, 3, false);
    let bads: Vec<(i64, i64)> = p3.iter().flat_map(|r| p3.iter().map(move |s| (*r, *s))).filter(|(r, s)| !p3.contains(&ev(&bd.d, [*r, *s], 3))).map(|(r, s)| (r.0, s.0)).collect();
    assert!(!hopf(&bd, 0)[0] && !bads.is_empty());
    println!("   over F_3 the points are {:?}, but {} + {} = {} is not one", p3.iter().map(|r| r.0).collect::<Vec<_>>(), bads[0].0, bads[0].1, (bads[0].0 + bads[0].1) % 3);
    let lin = poly1(&[-1, 1]); assert!(mul(&lin, &lin, 2) == clean(&poly1(mu(2).f.as_ref().unwrap()), 2));
    println!("mistake 2, mu_2 over F_2, where x^2 - 1 = (x - 1)^2: {} point, looks trivial; over F_2[e]: {}", rows[2].2, rows[2].3);
    let a2 = alpha(2); let a2z = red(&compose(&poly1(a2.f.as_ref().unwrap()), [&a2.d, &e, &e], 0), &a2.f, 0);
    assert!(!a2z.is_empty() && !hopf(&a2, 0)[0]);
    println!("mistake 3, alpha_2 over Z: x^2 = 0 with the additive law: (X + Y)^2 reduces to {}XY, not 0", a2z[&[1, 1, 0]]);
    println!("mistake 4, all 2 x 2 matrices over F_3: {}, of which {} have no inverse: no antipode", all.len(), all.len() - gl2.len());
    let bars: Vec<String> = rows.iter().map(|(nm, p, a, b)| format!("{}/F_{} {} {}", nm, p, a, b)).collect();
    println!("bars: {}", bars.join("; "));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
rings: F_p = integers mod p; F_p[e] = dual numbers a + b e with e^2 = 0; Z exact
mu_2 over Z: Delta well defined yes, coassociative yes, counit yes, antipode yes
mu_2 over F_2: Delta well defined yes, coassociative yes, counit yes, antipode yes
mu_3 over F_3: Delta well defined yes, coassociative yes, counit yes, antipode yes
alpha_2 over F_2: Delta well defined yes, coassociative yes, counit yes, antipode yes
alpha_3 over F_3: Delta well defined yes, coassociative yes, counit yes, antipode yes
G_a over Z: Delta well defined yes, coassociative yes, counit yes, antipode yes
mu_2 over F_3: |G(F_3)| = 2, |G(F_3[e])| = 2; above the unit: 1; tangent dim 0
mu_2 over F_5: |G(F_5)| = 2, |G(F_5[e])| = 2; above the unit: 1; tangent dim 0
mu_2 over F_2: |G(F_2)| = 1, |G(F_2[e])| = 2; above the unit: 1, 1 + e; tangent dim 1
alpha_2 over F_2: |G(F_2)| = 1, |G(F_2[e])| = 2; above the unit: 0, e; tangent dim 1
mu_3 over F_3: |G(F_3)| = 1, |G(F_3[e])| = 3; above the unit: 1, 1 + e, 1 + 2e; tangent dim 1
alpha_3 over F_3: |G(F_3)| = 1, |G(F_3[e])| = 3; above the unit: 0, e, 2e; tangent dim 1
G_a over F_3: |G(F_3)| = 3, |G(F_3[e])| = 9; above the unit: 0, e, 2e; tangent dim 1
products read off Delta: in mu_2(F_3), 2 x 2 = 1; in mu_2(F_2[e]), (1 + e)(1 + e) = 1 + 2e = 1
mu_n over F_2, n = 2..6: points [1, 1, 1, 1, 1] = gcd(n, 1); tangent dims [1, 0, 1, 0, 1]; 1 exactly when 2 divides n
mu_n over F_3, n = 2..6: points [2, 1, 2, 1, 2] = gcd(n, 2); tangent dims [0, 1, 0, 0, 1]; 1 exactly when 3 divides n
mu_n over F_5, n = 2..6: points [2, 1, 4, 1, 2] = gcd(n, 4); tangent dims [0, 0, 0, 1, 0]; 1 exactly when 5 divides n
mu_n over Q, n = 2..6: f'(1) = n = [2, 3, 4, 5, 6], never 0, so tangent dims [0, 0, 0, 0, 0] (Cartier)
characters of mu_2 over F_2: 2: 1, x
characters of mu_3 over F_3: 3: 1, x, x^2
characters of alpha_2 over F_2: 1: 1
characters of alpha_3 over F_3: 1: 1
GL_2 over F_3: 48 points = (9 - 1)(9 - 3); |B| = 12, |BsB| = 36, B and BsB fill GL_2: yes
GL_2 over F_3[e]: 3888 points = 48 x 81; above the identity: 81 = 3^4, tangent dim 4 = dim GL_2
mistake 1, additive law on mu_2: f(X + Y) mod (X^2 - 1, Y^2 - 1) = 2XY + 1, not 0
   over F_3 the points are [1, 2], but 1 + 2 = 0 is not one
mistake 2, mu_2 over F_2, where x^2 - 1 = (x - 1)^2: 1 point, looks trivial; over F_2[e]: 2
mistake 3, alpha_2 over Z: x^2 = 0 with the additive law: (X + Y)^2 reduces to 2XY, not 0
mistake 4, all 2 x 2 matrices over F_3: 81, of which 33 have no inverse: no antipode
bars: mu_2/F_3 2 2; mu_2/F_5 2 2; mu_2/F_2 1 2; alpha_2/F_2 1 2; mu_3/F_3 1 3; alpha_3/F_3 1 3; G_a/F_3 3 9
ALL CHECKS PASS
```

### Lean

Lean proves Steps 0, 3 and 4 in general, and checks the card's worked counts exactly.

- Take a field k of characteristic p, a prime. Then $`\mu_p`$ has one point over k, yet order p.
- Take the same k. Then $`1 + e`$ is a point of $`\mu_p`$ over $`k[e]`$ other than 1, so $`\mu_p`$ is not trivial.
- Take a field k and a whole number n. Then $`\mu_n`$ has a nonzero tangent vector $`1 + b\,e`$ exactly when the characteristic of k divides n.
- Take a commutative ring k, a polynomial f over it, a k-algebra R and r in R. Then f(r) = 0 exactly when some ring map $`k[x]/(f) \to R`$ sends x to r.
- That ring map is then unique.
- Over $`\mathbb{F}_3`$, $`\mu_2`$ has the points 1 and 2, and $`2 \times 2 = 1`$. The sum 1 + 2 = 0 is not a point.
- Over $`\mathbb{F}_2`$, $`\mu_2`$ has one point, and $`x^2 - 1 = (x - 1)^2`$. Over $`\mathbb{F}_2[e]`$ its points are 1 and $`1 + e`$.
- Over $`\mathbb{F}_3`$, $`\mu_3`$ and $`\alpha_3`$ have one point each. Over $`\mathbb{F}_3[e]`$ they have 3 each.
- $`\mathbb{G}_a`$ has 3 points over $`\mathbb{F}_3`$ and 9 over $`\mathbb{F}_3[e]`$.
- Take n = 2 to 6. Then $`\mu_n(\mathbb{F}_5)`$ has 2, 1, 4, 1, 2 points, which is $`\gcd(n, 4)`$.
- Take n = 2 to 6 and p = 2, 3 or 5. Then $`\mu_n`$ has p points $`1 + b\,e`$ above the identity when p divides n, and 1 otherwise.
- Of the 81 two-by-two matrices over $`\mathbb{F}_3`$, 33 have determinant 0 and 48 do not.
- Over $`\mathbb{F}_3`$, $`\lvert B \rvert = 12`$, and the products $`b_1 s b_2`$ give 36 different matrices.
- Over $`\mathbb{F}_3[e]`$, 3888 matrices have a determinant $`a + b\,e`$ with $`a \neq 0`$. That is $`48 \times 81`$.

The ring-side rules, the character search, the mistakes over ℤ and the split of $`\mathrm{GL}_2`$ are left to the Python and Rust checks.

```lean
-- Group schemes: over a field of characteristic p the group scheme mu_p has one point and coordinate ring of dimension p, yet a second point over the dual numbers, and mu_n has a nonzero tangent space exactly when the characteristic divides n.
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.CharP.Two
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.RootsOfUnity.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.CharP.Lemmas

open DualNumber Polynomial

/-- Mathlib builds the dual numbers `k[ε] = k[e]/(e²)` as pairs `a + b ε`; these two
instances read off equality and the finite list of elements from the pairs, so that the
card's counts over `𝔽_p[ε]` can be checked by `decide`. -/
instance instDecidableEqDualNumber {R : Type*} [DecidableEq R] : DecidableEq (DualNumber R) :=
  inferInstanceAs (DecidableEq (R × R))

instance instFintypeDualNumber {R : Type*} [Fintype R] : Fintype (DualNumber R) :=
  inferInstanceAs (Fintype (R × R))

theorem one_add_smul_eps_pow {k : Type*} [CommRing k] (b : k) (n : ℕ) :
    (1 + b • ε : DualNumber k) ^ n = 1 + ((n : k) * b) • ε := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih]
    ext <;> simp [add_mul, mul_add]

#print axioms one_add_smul_eps_pow

/-- **One point, order p, not trivial.** Let k be a field of characteristic p, a prime.
The group scheme `μ_p` (solutions of `x^p = 1`, coordinate ring `k[x]/(x^p - 1)`) has a
single point over k: the only p-th root of 1 in k is 1. Yet its coordinate ring has
dimension p over k, so its order is p, and over the dual numbers `k[ε]` it has a point
other than 1 (namely `1 + ε`), so it is not the trivial group. -/
theorem mu_p_has_one_point_yet_order_p_and_is_not_trivial
    (k : Type*) [Field k] (p : ℕ) [Fact p.Prime] [CharP k p] :
    rootsOfUnity p k = ⊥ ∧
      Module.finrank k (AdjoinRoot (X ^ p - 1 : k[X])) = p ∧
      rootsOfUnity p (DualNumber k) ≠ ⊥ := by
  have hp : (p : k) = 0 := CharP.cast_eq_zero k p
  refine ⟨?_, ?_, ?_⟩
  · rw [eq_bot_iff]
    intro u hu
    rw [mem_rootsOfUnity] at hu
    rw [Subgroup.mem_bot]
    have h1 : ((u : k) - 1) ^ p = 0 := by
      rw [sub_pow_char, one_pow, ← Units.val_pow_eq_pow_val, hu, Units.val_one, sub_self]
    have := pow_eq_zero_iff (n := p) (Fact.out : p.Prime).ne_zero |>.mp h1
    ext; simpa [sub_eq_zero] using this
  · have hm : (X ^ p - 1 : k[X]).Monic := monic_X_pow_sub_C 1 (Fact.out : p.Prime).ne_zero
    rw [(AdjoinRoot.powerBasis' hm).finrank]
    simp only [AdjoinRoot.powerBasis']
    rw [← C_1, natDegree_X_pow_sub_C]
  · intro hbot
    have hu : (1 + ε : DualNumber k) * (1 - ε) = 1 := by
      rw [mul_sub, mul_one, add_mul, one_mul, eps_mul_eps]; abel
    let v : (DualNumber k)ˣ := ⟨1 + ε, 1 - ε, hu, by rw [mul_comm]; exact hu⟩
    have hv : v ∈ rootsOfUnity p (DualNumber k) := by
      rw [mem_rootsOfUnity]
      apply Units.ext
      simp only [Units.val_pow_eq_pow_val, Units.val_one, v]
      have := one_add_smul_eps_pow (1 : k) p
      rw [one_smul, hp, zero_mul, zero_smul, add_zero] at this
      exact this
    rw [hbot, Subgroup.mem_bot] at hv
    have := congrArg (fun w : (DualNumber k)ˣ => TrivSqZeroExt.snd (w : DualNumber k)) hv
    simp [v] at this

/-- **The tangent space of `μ_n`.** Over a field k, the points of `μ_n` over the dual numbers
`k[ε]` that sit above the identity are the `1 + b ε` with `(1 + b ε)^n = 1`. Such a point
with `b ≠ 0` (a nonzero tangent vector) exists exactly when the characteristic of k divides
n. In characteristic 0 (as over ℚ) this never happens for n ≥ 1, as Cartier's theorem
requires. -/
theorem mu_n_tangent_space_nonzero_iff_char_dvd (k : Type*) [Field k] (n : ℕ) :
    (∃ b : k, b ≠ 0 ∧ (1 + b • ε : DualNumber k) ^ n = 1) ↔ ringChar k ∣ n := by
  rw [← ringChar.spec]
  constructor
  · rintro ⟨b, hb, h⟩
    rw [one_add_smul_eps_pow] at h
    have := congrArg TrivSqZeroExt.snd h
    simp at this
    tauto
  · intro h
    refine ⟨1, one_ne_zero, ?_⟩
    rw [one_add_smul_eps_pow, h]; simp

/-- **A point is a ring map.** Let k be a commutative ring, f a polynomial over k with
coordinate ring `A = k[x]/(f)`, and R a commutative k-algebra. An element r of R solves
`f(r) = 0` exactly when there is a k-algebra map `A → R` sending x to r, and that map is
then unique. So `G(R) = Hom_k(A, R)`: the one ring A knows every solution set. -/
theorem point_iff_unique_ring_map_from_coordinate_ring
    {k R : Type*} [CommRing k] [CommRing R] [Algebra k R] (f : k[X]) (r : R) :
    aeval r f = 0 ↔ ∃! φ : AdjoinRoot f →ₐ[k] R, φ (AdjoinRoot.root f) = r := by
  constructor
  · intro h
    have h' : f.eval₂ (Algebra.ofId k R : k →+* R) r = 0 := by rwa [aeval_def] at h
    refine ⟨AdjoinRoot.liftAlgHom f (Algebra.ofId k R) r h', ?_, ?_⟩
    · exact AdjoinRoot.liftAlgHom_root _ _ _ _
    · intro ψ hψ
      apply AdjoinRoot.algHom_ext
      rw [hψ, AdjoinRoot.liftAlgHom_root]
  · rintro ⟨φ, hφ, -⟩
    rw [← hφ, Polynomial.aeval_algHom_apply, AdjoinRoot.aeval_eq, AdjoinRoot.mk_self, map_zero]

-- μ_2 over 𝔽_3: the points are 1 and 2, and 2 × 2 = 4 = 1.
example : (Finset.univ.filter fun x : ZMod 3 => x ^ 2 = 1) = {1, 2} := by decide
example : (2 * 2 : ZMod 3) = 1 := by decide

-- μ_2 over 𝔽_2: one point; mod 2, x² - 1 = (x - 1)², a double root at 1.
example : (Finset.univ.filter fun x : ZMod 2 => x ^ 2 = 1) = {1} := by decide
example : (X ^ 2 - 1 : (ZMod 2)[X]) = (X - 1) ^ 2 := by
  rw [CharTwo.sub_eq_add, CharTwo.sub_eq_add, CharTwo.add_sq, one_pow]

-- μ_2 over 𝔽_2[ε]: two points, 1 and 1 + ε, since (1 + ε)² = 1 + 2ε = 1.
example : ((1 + ε : DualNumber (ZMod 2))) ^ 2 = 1 := by decide
example : (Finset.univ.filter fun x : DualNumber (ZMod 2) => x ^ 2 = 1) = {1, 1 + ε} := by
  decide

-- μ_3 and α_3 over 𝔽_3: one point each over 𝔽_3, three over 𝔽_3[ε].
example : (Finset.univ.filter fun x : ZMod 3 => x ^ 3 = 1) = {1} := by decide
example : (Finset.univ.filter fun x : DualNumber (ZMod 3) => x ^ 3 = 1).card = 3 := by decide
example : (Finset.univ.filter fun x : ZMod 3 => x ^ 3 = 0) = {0} := by decide
example : (Finset.univ.filter fun x : DualNumber (ZMod 3) => x ^ 3 = 0).card = 3 := by decide

-- G_a over 𝔽_3: 3 points; over 𝔽_3[ε]: 9.
example : Fintype.card (ZMod 3) = 3 ∧ Fintype.card (DualNumber (ZMod 3)) = 9 := by decide

-- μ_n(𝔽_5) for n = 2, …, 6 has 2, 1, 4, 1, 2 points, which is gcd(n, 4).
example : [2, 3, 4, 5, 6].map (fun n => (Finset.univ.filter fun x : ZMod 5 => x ^ n = 1).card) =
    [2, 1, 4, 1, 2] := by decide
example : [2, 3, 4, 5, 6].map (fun n => Nat.gcd n 4) = [2, 1, 4, 1, 2] := by decide

-- Points 1 + bε of μ_n above the identity, n = 2, …, 6: p of them (tangent dimension 1)
-- exactly when p divides n, and 1 otherwise.
example : [2, 3, 4, 5, 6].map (fun n => (Finset.univ.filter fun b : ZMod 2 =>
    (1 + b • ε : DualNumber (ZMod 2)) ^ n = 1).card) = [2, 1, 2, 1, 2] := by decide
example : [2, 3, 4, 5, 6].map (fun n => (Finset.univ.filter fun b : ZMod 3 =>
    (1 + b • ε : DualNumber (ZMod 3)) ^ n = 1).card) = [1, 3, 1, 1, 3] := by decide
example : [2, 3, 4, 5, 6].map (fun n => (Finset.univ.filter fun b : ZMod 5 =>
    (1 + b • ε : DualNumber (ZMod 5)) ^ n = 1).card) = [1, 1, 1, 5, 1] := by decide

-- The additive law on μ_2 over 𝔽_3 fails: 1 and 2 are points but 1 + 2 = 0 is not.
example : (1 : ZMod 3) ^ 2 = 1 ∧ (2 : ZMod 3) ^ 2 = 1 ∧ (1 + 2 : ZMod 3) ^ 2 ≠ 1 := by decide

-- GL_2 over 𝔽_3: of the 81 matrices, 33 have no inverse and 48 do.
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) => M.det = 0).card = 33 := by
  decide
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) => M.det ≠ 0).card = 48 := by
  decide

-- The Borel subgroup B (invertible upper triangular) has 12 members, and B s B has 36,
-- with s = [[0, 1], [1, 0]]: 48 = 12 + 36.
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
    M.det ≠ 0 ∧ M 1 0 = 0).card = 12 := by decide
example : (((Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
      M.det ≠ 0 ∧ M 1 0 = 0) ×ˢ
    (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) => M.det ≠ 0 ∧ M 1 0 = 0)).image
    (fun bc => bc.1 * !![0, 1; 1, 0] * bc.2)).card = 36 := by decide +kernel

-- GL_2 over 𝔽_3[ε]: a matrix g + εh is invertible when det g ≠ 0, giving 3888 = 48 × 81.
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (DualNumber (ZMod 3)) =>
    M.det.fst ≠ 0).card = 3888 := by decide +kernel

#print axioms mu_p_has_one_point_yet_order_p_and_is_not_trivial
#print axioms mu_n_tangent_space_nonzero_iff_char_dvd
#print axioms point_iff_unique_ring_map_from_coordinate_ring
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'one_add_smul_eps_pow' depends on axioms: [propext, Quot.sound]
'mu_p_has_one_point_yet_order_p_and_is_not_trivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'mu_n_tangent_space_nonzero_iff_char_dvd' depends on axioms: [propext, Classical.choice, Quot.sound]
'point_iff_unique_ring_map_from_coordinate_ring' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many points does $`\mu_5`$ have over $`\mathbb{F}_5`$, and over $`\mathbb{F}_5[e]`$? Add `("mu_5", mu(5), 5)` after `("G_a", GA, 3)` in the second list (in the Rust, `("mu_5", mu(5), 5)` after `("G_a", ga(), 3)`). The answer: 1 and 5, the points $`1, 1 + e, \dots, 1 + 4e`$, tangent dimension 1.
> - Guess first: does $`\mu_n`$ over $`\mathbb{F}_7`$ get a tangent direction for any n from 2 to 6? Change `for p in (2, 3, 5)` to `(2, 3, 7)` (in the Rust, `[2i64, 3, 5]` to `[2i64, 3, 7]`). The answer: no. The points are 2, 3, 2, 1, 6, which is $`\gcd(n, 6)`$, and every tangent dimension is 0, since 7 divides none of them.
> - Guess first: how many characters does $`\mu_5`$ have over $`\mathbb{F}_5`$? In the characters loop, replace `("mu_3", mu(3), 3)` by `("mu_5", mu(5), 5)` (the same in the Rust). The answer: 5, namely $`1, x, x^2, x^3, x^4`$, after a search of all 3125 elements of A.
> - Guess first: is $`\alpha_2`$ a group scheme over ℤ? Add `("alpha_2", alpha(2), 0)` to the first list (in the Rust, the same with `alpha(2)`). The answer: no. The "well defined" test fails, because $`2XY`$ survives, and the assert stops the run.

---

## The usual mistake

> [!warning]
> **Counting points over a field and calling the group trivial.** $`\mu_2`$ over $`\mathbb{F}_2`$ has one point, so it looks like the group {1}. But its coordinate ring $`\mathbb{F}_2[x]/((x - 1)^2)`$ has dimension 2, its dual-number points are {1, 1 + e}, and it has 2 characters. A group scheme is the whole functor, not its points over one field. Two group schemes with the same points over every field, $`\mu_p`$ and the trivial group, can differ.
>
> Smaller traps:
> - **A product law the equations do not allow.** The additive law on $`x^2 = 1`$ leaves $`2XY + 1`$, not 0, and sends the points 1 and 2 of $`\mathbb{F}_3`$ to 0.
> - **Confusing $`\mu_p`$ with $`\alpha_p`$.** Both have one point and tangent dimension 1 over $`\mathbb{F}_p`$. $`\mu_2`$ has 2 characters and $`\alpha_2`$ has 1.
> - **Expecting the fuzz in characteristic 0.** $`\mu_n`$ over ℚ has tangent dimension 0 for every n, since $`f'(1) = n \neq 0`$; Cartier's theorem says no example exists there.

---

## Where you meet it in real life

- **Roots of unity in number theory.** $`\mu_n`$ over ℤ has n points over every algebraically closed field where n is invertible, and its points collide at the primes dividing n. That collision is the same one that makes the prime p special for p-th roots of unity in number fields.
- **Elliptic curves in characteristic p.** The kernel of Frobenius is $`\mu_p`$ or $`\alpha_p`$: a group of order p with one point. Whether it is $`\mu_p`$ (ordinary) or $`\alpha_p`$ (supersingular) is a basic invariant of a curve mod p, and supersingular curves are the ones used in isogeny-based cryptography.
- **Lifting solutions mod p.** A smooth group such as $`\mathrm{GL}_2`$ has every point over $`\mathbb{F}_3`$ lifting to $`3^4`$ points over $`\mathbb{F}_3[e]`$. That uniform count is the dual-number form of the lifting that Hensel's lemma performs mod $`p^2`$.

> **Say it back**
> A group scheme gives a group G(R) for every ring R, compatibly with ring maps. All of it is stored in one coordinate ring A, with a comultiplication for the product, a counit for the identity and an antipode for the inverse. $`\mu_2`$ over $`\mathbb{F}_3`$ has two points, 1 and 2. Over $`\mathbb{F}_2`$ the equation becomes $`(x - 1)^2 = 0`$: one point, but order 2, because the dual numbers see $`1 + e`$ as a second element. In characteristic 0 Cartier's theorem rules this out: every group scheme there is smooth.

---

## What this builds on

- [Linear algebraic groups](01-linear-algebraic-groups.md): groups cut out by polynomial equations, as varieties; this card keeps their coordinate rings and lets the coefficients and the test ring vary.
- [The spectrum of a ring](../06-Schemes%20and%20Modern%20Language/02-spectrum-of-a-ring-and-schemes.md): prime ideals as points, which is why $`\mathbb{F}_p[u]/(u^p)`$ has one point.
- [Morphisms of schemes](../06-Schemes%20and%20Modern%20Language/04-morphisms-and-fibre-products-in-outline.md): ring maps read backwards, so an R-point is a ring map out of A.
- [Kahler differentials](../08-Sheaf%20Cohomology%20and%20Differentials/01-kahler-differentials.md): the dual-number test for tangent vectors used in Step 3.
- [Flat, smooth and etale](../08-Sheaf%20Cohomology%20and%20Differentials/03-flat-smooth-and-etale-morphisms.md): smoothness, which Cartier's theorem guarantees in characteristic 0 and $`\mu_p`$ lacks.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): $`A \otimes A`$, the home of the comultiplication.
- [Isogenies](../04-Elliptic%20Curves/11-isogenies-and-the-dual-isogeny.md): Frobenius with degree p and kernel {O}, which this card reads as a group scheme of order p.

## Where this goes next

- [The Lie algebra of an algebraic group](03-lie-algebra-of-an-algebraic-group.md): the next card. It gives the tangent space $`T_1 G`$ found here its bracket, and computes it for $`\mathrm{GL}_n`$.
- [Tori](06-tori-characters-and-cocharacters.md): products of $`\mathbb{G}_m`$, studied through their characters, the grouplike elements of Step 4.
- [The Weyl group and the Bruhat decomposition](08-weyl-group-and-bruhat-decomposition.md): the split $`48 = 12 + 36`$ of $`\mathrm{GL}_2(\mathbb{F}_3)`$, explained for every reductive group.
- [Natural transformations and Yoneda](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md): the general reason Step 1 works, that a functor of this kind is determined by one universal point.
- [Hopf algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/07-hopf-algebras-from-groups.md): the three structure maps as axioms in general, with quantum groups as examples.
- [Hopf algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/07-hopf-algebras-from-groups.md): algebras with a coproduct, a counit and an antipode, so that their modules can be tensored and dualised, as for a group algebra k[G] and the functions on a finite group.
- [Modules, comodules and integrals](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/09-modules-comodules-and-integrals-of-hopf-algebras.md): over a Hopf algebra, modules can be tensored and dualised, comodules are representations of the dual group, and a finite-dimensional Hopf algebra is semisimple exactly when an integral has nonzero counit (Maschke for Hopf algebras).

The question this card leaves open: the tangent space of a smooth group is a vector space, so what extra structure does the group law put on it?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Waterhouse, William C. *Introduction to Affine Group Schemes*. Springer, 1979. [doi:10.1007/978-1-4612-6217-6](https://doi.org/10.1007/978-1-4612-6217-6). Chapters 1 and 2: the functor of points, Hopf algebras, $`\mu_n`$, $`\alpha_p`$ and Cartier duality; section 11.4: Cartier's theorem.
- Milne, J. S. *Algebraic Groups: The Theory of Group Schemes of Finite Type over a Field*. Cambridge University Press, 2017. [doi:10.1017/9781316711736](https://doi.org/10.1017/9781316711736). Chapters 1 to 3: group schemes over a field, smoothness and reducedness; chapter 11: finite group schemes.
- Springer, T. A. *Linear Algebraic Groups*, 2nd ed. Birkhäuser, 1998. [doi:10.1007/978-0-8176-4840-4](https://doi.org/10.1007/978-0-8176-4840-4). Chapter 2: algebraic groups through their coordinate rings, with $`\mathbb{G}_a`$, $`\mathbb{G}_m`$ and $`\mathrm{GL}_n`$.
