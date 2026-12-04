# Hopf algebras: algebras with a coproduct, a counit and an antipode, so that their modules can be tensored and dualised, as for a group algebra k[G] and the functions on a finite group

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → Hopf algebras

---

## General Overview

Take functions on the number line and one symmetry: the mirror flip g, which sends a function f(x) to f(−x). Flipping twice changes nothing, so g and 1 form the two-element group $`\mathbb{Z}/2`$. The function x is odd: the flip multiplies it by −1. So is $`x^3`$. Their product $`x^4`$ is even: the flip multiplies it by $`(-1)(-1) = +1`$.

That last step is the subject in miniature. The flip acts on a product factor by factor, $`g(fh) = (gf)(gh)`$: the rule "g passes through a product as $`g \otimes g`$". Differentiation passes through as $`D(fh) = (Df)h + f(Dh)`$, the rule "$`D \otimes 1 + 1 \otimes D`$". A **Hopf algebra** is an algebra with such a rule for every element, plus a rule for constants and one for duals. Then its modules can be tensored and dualised, as group representations can.

Three examples run through this card, all over the rationals $`\mathbb{Q}`$:

- **The group algebra $`\mathbb{Q}[\mathbb{Z}/2]`$**, basis 1 and g. Its modules are spaces the flip acts on, such as the **sign module**: $`\mathbb{Q}`$ with g acting by −1, as on the function x. The rule is $`g \mapsto g \otimes g`$.
- **The functions $`\mathbb{Q}^{\mathbb{Z}/2}`$** on the two-point group, basis $`\delta_0`$ and $`\delta_1`$ (1 at one point, 0 at the other). Its modules are spaces split into even and odd parts. The rule $`\delta_1 \mapsto \delta_0 \otimes \delta_1 + \delta_1 \otimes \delta_0`$ is the group law $`0 + 1 = 1 + 0 = 1`$ read backwards.
- **Sweedler's algebra $`H_4`$**, with a flip g and an element x that squares to 0 and anticommutes with g. It comes from no group. Its rule for duals, the antipode, sends x to −x when applied twice, so it has order 4.

**A Hopf algebra is an algebra H with a coproduct $`\Delta\colon H \to H \otimes H`$, a counit $`\varepsilon\colon H \to k`$ and an antipode $`S\colon H \to H`$, which tell it how to act on tensor products, on the trivial module and on duals; for a group algebra they are $`g \mapsto g \otimes g`$, $`g \mapsto 1`$ and $`g \mapsto g^{-1}`$, for the functions on a finite group they are the group law read backwards, and the antipode is always unique and reverses products.**

**What kind of fact this is:** definitions (coalgebra, bialgebra, Hopf algebra, group-like element), with theorems proved on this card in Why it works: the antipode is unique, reverses products, fixes 1 and the counit, and squares to the identity when H is commutative or cocommutative; the group-like elements of $`k[G]`$ are G; $`k^G`$ is the dual of $`k[G]`$. The module formulas are stated here and proved on [Modules, comodules and integrals](09-modules-comodules-and-integrals-of-hopf-algebras.md). Radford's and Taft's theorems on the antipode's order are stated with sources.

### The picture: the antipode axiom as a loop

```mermaid
flowchart LR
    A["h"] -->|"Δ: split"| B["Σ h₍₁₎ ⊗ h₍₂₎"]
    B -->|"S ⊗ id: invert the first piece"| C["Σ S(h₍₁₎) ⊗ h₍₂₎"]
    C -->|"m: multiply back"| D["Σ S(h₍₁₎) h₍₂₎"]
    A -->|"ε, then times 1"| E["ε(h) 1"]
    D ---|"equal"| E
```

For a group element the top path is $`g \mapsto g \otimes g \mapsto g^{-1} \otimes g \mapsto g^{-1}g = 1`$, and the bottom path is $`\varepsilon(g)1 = 1`$. The axiom is "an element times its inverse is the identity", written so that it makes sense for sums.

---

## The formula

Carried over, each in one line:

- k is a field; here $`k = \mathbb{Q}`$, with $`\mathbb{F}_5`$ and $`\mathbb{F}_7`$ (integers mod 5 and mod 7) for counting. An **algebra** H over k is a k-vector space with an associative bilinear product $`m(a \otimes b) = ab`$ and a unit 1.
- $`V \otimes W`$ is the tensor product of two spaces, with basis the pairs of basis vectors ([Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md)). $`V^*`$ is the dual space of linear readings of V ([Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md)).
- A **module** over H is a space V with a product $`h \cdot v`$ that respects H's product ([Modules over a noncommutative ring](../12-Noncommutative%20Rings/01-bimodules-and-tensor-products-over-noncommutative-rings.md)). For $`k[G]`$ a module is a representation of G ([Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md)).

New here, in words first. A **coalgebra** is a space C with a **coproduct** Δ, which splits an element into a sum of pairs, and a **counit** ε, which reads off a number. They obey the mirror images of associativity and the unit law:

```math
(\Delta \otimes \mathrm{id})\,\Delta = (\mathrm{id} \otimes \Delta)\,\Delta, \qquad (\varepsilon \otimes \mathrm{id})\,\Delta = \mathrm{id} = (\mathrm{id} \otimes \varepsilon)\,\Delta
```

**Read it aloud:** splitting the left piece again or the right piece again gives the same triple sum, and reading off either piece of a split leaves the element unchanged.

**Sweedler's notation** writes the split as $`\Delta(h) = \sum h_{(1)} \otimes h_{(2)}`$. The labels only name the slot; for $`\Delta(x) = x \otimes 1 + g \otimes x`$ the sum has two terms.

A **comodule** over C is a space V with a coaction $`\rho\colon V \to V \otimes C`$ obeying the mirrored module axioms. Over $`k[G]`$ it is a G-graded space, $`\rho(v) = v \otimes g`$ in degree g ([Modules, comodules and integrals](09-modules-comodules-and-integrals-of-hopf-algebras.md)).

On [Group schemes](../11-Algebraic%20Groups/02-group-schemes-and-the-functor-of-points.md) the coproduct is called the comultiplication. A **bialgebra** is an algebra and a coalgebra at once, with Δ and ε respecting products: $`\Delta(ab) = \Delta(a)\Delta(b)`$, $`\Delta(1) = 1 \otimes 1`$, $`\varepsilon(ab) = \varepsilon(a)\varepsilon(b)`$, $`\varepsilon(1) = 1`$. Here $`(a \otimes b)(c \otimes d) = ac \otimes bd`$.

The **convolution** of two linear maps $`\varphi, \psi\colon H \to H`$ splits, applies, and multiplies back: $`(\varphi * \psi)(h) = \sum \varphi(h_{(1)})\, \psi(h_{(2)})`$. Its unit is $`\eta\varepsilon\colon h \mapsto \varepsilon(h)1`$. A **Hopf algebra** is a bialgebra with an **antipode** S, a convolution inverse of the identity map:

```math
\sum S(h_{(1)})\, h_{(2)} \;=\; \varepsilon(h)\, 1 \;=\; \sum h_{(1)}\, S(h_{(2)}), \qquad \text{that is} \qquad S * \mathrm{id} = \eta\varepsilon = \mathrm{id} * S
```

**Read it aloud:** split h, apply S to the left piece and multiply back: the result is h's counit times 1; the same with S on the right piece.

The three examples:

| Algebra | Basis | Product | $`\Delta`$ | $`\varepsilon`$ | $`S`$ |
| --- | --- | --- | --- | --- | --- |
| $`k[G]`$ | $`g \in G`$ | the group's | $`g \otimes g`$ | 1 | $`g^{-1}`$ |
| $`k^G`$, G finite | $`\delta_x`$, $`x \in G`$ | $`\delta_x \delta_y = \delta_x`$ if x = y, else 0 | $`\sum_{yz = x} \delta_y \otimes \delta_z`$ | 1 if x = e, else 0 | $`\delta_{x^{-1}}`$ |
| $`H_4`$, char k ≠ 2 | 1, g, x, gx | $`g^2 = 1`$, $`x^2 = 0`$, $`xg = -gx`$ | $`g \mapsto g \otimes g`$, $`x \mapsto x \otimes 1 + g \otimes x`$ | $`g \mapsto 1`$, $`x \mapsto 0`$ | $`g \mapsto g`$, $`x \mapsto -gx`$ |

The unit of $`k^G`$ is $`\sum_x \delta_x`$, the constant function 1. What the three maps buy, for modules V and W (proved on [Modules, comodules and integrals](09-modules-comodules-and-integrals-of-hopf-algebras.md)):

```math
h \cdot (v \otimes w) = \sum h_{(1)} v \otimes h_{(2)} w, \qquad h \cdot c = \varepsilon(h)\, c \ \text{ on } k, \qquad (h \cdot f)(v) = f\big(S(h)\, v\big) \ \text{ on } V^*
```

**Read it aloud:** h acts on a tensor by acting with its two pieces on the two factors, on numbers by its counit, and on a reading by reading after S(h) has acted.

A **group-like** element c has $`\Delta(c) = c \otimes c`$ and $`\varepsilon(c) = 1`$. H is **cocommutative** when $`\tau\Delta = \Delta`$, with τ the flip $`a \otimes b \mapsto b \otimes a`$. A commutative Hopf algebra is the coordinate ring of an affine group scheme, the dictionary of [Group schemes](../11-Algebraic%20Groups/02-group-schemes-and-the-functor-of-points.md): $`k^G`$ is the coordinate ring of G seen as |G| points.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$; $`\mathbb{Q}`$, $`\mathbb{F}_p`$ | the field; rationals, integers mod a prime p | $`\mathbb{Q}`$; $`\mathbb{F}_5`$, $`\mathbb{F}_7`$ | p = 2 makes $`H_4`$ commutative |
| $`H`$; $`m`$, 1; $`\otimes`$, $`\tau`$ | the algebra, its product and unit; tensor product, and the swap of its slots | $`H_4`$, dimension 4; $`H_4 \otimes H_4`$, dimension 16 | — |
| $`\Delta`$; $`h_{(1)}`$, $`h_{(2)}`$ | coproduct; Sweedler's slot labels | $`\Delta(x) = x \otimes 1 + g \otimes x`$ | — |
| $`\varepsilon`$; $`\eta\varepsilon`$ | counit; the map $`h \mapsto \varepsilon(h)1`$ | $`\varepsilon(g) = 1`$, $`\varepsilon(x) = 0`$ | — |
| $`S`$ | the antipode | $`S(x) = -gx`$, $`S(gx) = x`$ | its order: 1, 2, 4 in our examples |
| $`\varphi * \psi`$; $`\chi`$ | convolution: split, apply, multiply; a third map | $`S * \mathrm{id} = \eta\varepsilon`$ | — |
| $`G`$, $`e`$; $`k[G]`$ | a group and its identity; its group algebra | $`\mathbb{Z}/2`$, $`S_3`$ (the 6 permutations of 3 things) | a bigger group, a bigger algebra |
| $`k^G`$; $`\delta_x`$ | functions on finite G; the function 1 at the group element x, 0 elsewhere (this x is not $`H_4`$'s) | $`\delta_0`$, $`\delta_1`$ | — |
| V, W; $`V^*`$; $`\langle f, a\rangle`$; $`\rho`$ | modules; the dual space; a reading f applied to a; a comodule's coaction | $`\langle \delta_x, y\rangle = 1`$ if x = y, else 0 | — |
| $`H_4`$; g, x | Sweedler's algebra; its flip and its square-zero element | $`xg = -gx`$ | — |
| c; $`k^\times`$ | a group-like element; the nonzero numbers, where characters take values | the 6 elements of $`S_3`$ in $`k[S_3]`$; 2 characters of $`S_3`$ | a field with more roots of 1 gives $`k^G`$ more group-likes |

### When it holds

- **Δ must respect products,** or $`V \otimes W`$ is not a module. With $`g \mapsto g \otimes 1 + 1 \otimes g`$, g acts on sign ⊗ sign by −2, so g times g acts by 4, yet $`g^2 = 1`$ must act by 1.
- **The antipode must exist.** The monoid $`\{1, t, t^2, \dots\}`$ gives the bialgebra $`k[t]`$ with $`\Delta t = t \otimes t`$, but no polynomial S(t) has $`S(t)\, t = 1`$. Monoids give bialgebras; groups give Hopf algebras.
- **$`k^G`$ is a Hopf algebra dual to $`k[G]`$ only for finite G.** $`k[G]^*`$ is always the algebra $`k^G`$, but for infinite G, $`k^G \otimes k^G`$ is smaller than the functions on $`G \times G`$, and the coproduct of $`k^G`$ does not land in it.
- **$`H_4`$ needs characteristic ≠ 2.** Over $`\mathbb{F}_2`$, $`xg = -gx = gx`$: the algebra is commutative and S has order 2.

---

## Why it works

### Step 0: an action on a product needs a rule for splitting

A group element acts on a tensor factor by factor: $`g(v \otimes w) = gv \otimes gw`$. A sum $`a + b`$ must then act as $`av \otimes aw + bv \otimes bw`$, not as $`(a + b)v \otimes (a + b)w`$. So "act on each factor" is a rule on the basis, extended linearly: that linear map is Δ. For the result to be a module, Δ must respect products. The counit does the same job for the trivial module, the antipode for duals. The axioms are the group axioms, written to survive sums.

### Step 1: k[G] satisfies the axioms

Each axiom is a short line on a basis element g:

- **Coassociative:** both triple splits give $`g \otimes g \otimes g`$.
- **Counit:** $`\varepsilon(g)\, g = g`$.
- **Bialgebra:** $`\Delta(gh) = gh \otimes gh = (g \otimes g)(h \otimes h) = \Delta(g)\Delta(h)`$, and $`\varepsilon(gh) = 1 = \varepsilon(g)\varepsilon(h)`$.
- **Antipode:** $`S(g)\, g = g^{-1} g = e = \varepsilon(g)\, 1`$, and the same on the other side.

Every axiom is linear in h, so checking it on the basis proves it for all of $`k[G]`$. The checks find no failure for $`\mathbb{Q}[\mathbb{Z}/2]`$ or $`\mathbb{Q}[S_3]`$. $`\mathbb{Q}[S_3]`$ is not commutative, but it is cocommutative: $`g \otimes g`$ is symmetric. On sign ⊗ sign (g acting by −1 on each factor), g acts by $`(-1)(-1) = 1`$: the overview's "odd times odd is even".

### Step 2: the functions on G are the dual, and read the group law backwards

Pair a function with a group element by evaluation: $`\langle \delta_x, y\rangle = 1`$ if x = y, else 0. Every structure map of $`k^G`$ is the transpose of one of $`k[G]`$ under this pairing ([Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md)):

| $`k^G`$ | is the transpose of $`k[G]`$'s | because |
| --- | --- | --- |
| product of functions | coproduct $`y \mapsto y \otimes y`$ | $`(\delta_x \delta_{x'})(y) = \delta_x(y)\delta_{x'}(y)`$ |
| coproduct $`\Delta\delta_x = \sum_{yz = x} \delta_y \otimes \delta_z`$ | product | $`\langle \Delta\delta_x, y \otimes z\rangle = \delta_x(yz)`$ |
| unit $`\sum_x \delta_x`$ | counit | the constant function 1 |
| counit $`\delta_x \mapsto \delta_x(e)`$ | unit e | evaluation at the identity |
| antipode $`\delta_x \mapsto \delta_{x^{-1}}`$ | antipode $`y \mapsto y^{-1}`$ | $`\langle \delta_x, y^{-1}\rangle = \delta_{x^{-1}}(y)`$ |

Transposing reverses every arrow, so each axiom of $`k[G]`$ becomes the matching axiom of $`k^G`$. Products become coproducts: $`k^G`$ is commutative and, for $`S_3`$, not cocommutative. The checks build $`\mathbb{Q}^{S_3}`$ from the function formulas alone, test its axioms, then compare all 474 entries of its structure maps with the transposes of $`\mathbb{Q}[S_3]`$'s: all agree.

For $`\mathbb{Z}/2`$, a module is a space with an even part (where $`\delta_0`$ acts as 1) and an odd part (where $`\delta_1`$ does). On odd ⊗ odd, $`\Delta(\delta_0) = \delta_0 \otimes \delta_0 + \delta_1 \otimes \delta_1`$ acts by $`0 + 1 = 1`$ and $`\delta_1`$ by 0: odd ⊗ odd is even, now as a grading.

### Step 3: the antipode is unique

Convolution is associative, because coassociativity and associativity let both $`(\varphi * \psi) * \chi`$ and $`\varphi * (\psi * \chi)`$ be written as $`\sum \varphi(a_{(1)})\, \psi(a_{(2)})\, \chi(a_{(3)})`$. Its unit is $`\eta\varepsilon`$, by the counit law. So the linear maps $`H \to H`$ form a monoid under convolution, and in a monoid an inverse is unique. If S and S′ both satisfy the antipode axiom:

```math
S = S * \eta\varepsilon = S * (\mathrm{id} * S') = (S * \mathrm{id}) * S' = \eta\varepsilon * S' = S'
```

**Read it aloud:** insert the unit, write it as id convolved with S′, regroup, and collapse S convolved with id back to the unit.

So a bialgebra has at most one antipode: being Hopf is a property, not extra structure. The checks confirm it a second way. They treat the 16 entries of $`H_4`$'s S as unknowns and the left axiom on each basis element as 16 linear equations. The rank is 16, and the only solution is the S in the table. The rank is found mod the prime $`10^9 + 7`$; full rank mod p forces full rank over $`\mathbb{Q}`$.

### Step 4: the antipode reverses products, fixes 1, and keeps the counit

```math
S(ab) = S(b)\,S(a), \qquad S(1) = 1, \qquad \varepsilon\big(S(h)\big) = \varepsilon(h)
```

**Read it aloud:** the antipode of a product is the product of the antipodes in the other order; it sends 1 to 1; and it does not change the counit.

For a group this is $`(ab)^{-1} = b^{-1}a^{-1}`$. The proof reruns Step 3 one level up, in maps $`H \otimes H \to H`$.

<details>
<summary>Proof that S reverses products, fixes 1 and keeps the counit</summary>

Maps $`H \otimes H \to H`$ also convolve, using $`\Delta(a \otimes b) = \sum (a_{(1)} \otimes b_{(1)}) \otimes (a_{(2)} \otimes b_{(2)})`$. Define three of them: $`M(a \otimes b) = ab`$, $`F(a \otimes b) = S(ab)`$ and $`R(a \otimes b) = S(b)S(a)`$.

**F is a left inverse of M.** Since Δ respects products, $`\Delta(ab) = \sum a_{(1)}b_{(1)} \otimes a_{(2)}b_{(2)}`$. So

$`\displaystyle (F * M)(a \otimes b) = \sum S(a_{(1)}b_{(1)})\, a_{(2)}b_{(2)} = (S * \mathrm{id})(ab) = \varepsilon(ab)\,1`$

**R is a right inverse of M.** Multiply out and use the antipode axiom twice, inside out:

$`\displaystyle (M * R)(a \otimes b) = \sum a_{(1)}b_{(1)}\, S(b_{(2)})\, S(a_{(2)}) = \sum a_{(1)}\, \varepsilon(b)\, S(a_{(2)}) = \varepsilon(a)\varepsilon(b)\,1`$

**So F = R**, by the monoid argument of Step 3: $`F = F * (M * R) = (F * M) * R = R`$.

**S(1) = 1.** $`\Delta(1) = 1 \otimes 1`$, so the axiom at h = 1 reads $`S(1) \cdot 1 = \varepsilon(1)\,1 = 1`$.

**ε(S(h)) = ε(h).** Apply ε to $`\sum S(h_{(1)})h_{(2)} = \varepsilon(h)1`$. Since ε respects products, $`\sum \varepsilon(S(h_{(1)}))\,\varepsilon(h_{(2)}) = \varepsilon(h)`$. The left side is $`\varepsilon\big(S(\sum h_{(1)}\varepsilon(h_{(2)}))\big) = \varepsilon(S(h))`$ by the counit law.

</details>

The checks test all three on every basis element and every pair, for all five algebras: none fails.

### Step 5: S squared is the identity when H is commutative or cocommutative

S is the convolution inverse of id. Show that $`S^2 = S \circ S`$ is also a convolution inverse of S; then $`S^2 = \mathrm{id}`$, by uniqueness. By Step 4,

```math
(S * S^2)(h) = \sum S(h_{(1)})\, S\big(S(h_{(2)})\big) = S\Big(\sum S(h_{(2)})\, h_{(1)}\Big)
```

**Read it aloud:** convolving S with S squared gives S applied to the sum of S of the right piece times the left piece.

- If H is **cocommutative**, the two pieces can swap, so the inner sum is $`\sum S(h_{(1)})h_{(2)} = \varepsilon(h)1`$.
- If H is **commutative**, the two factors can swap, so the inner sum is $`\sum h_{(1)}S(h_{(2)}) = \varepsilon(h)1`$.

Either way the result is $`S(\varepsilon(h)1) = \varepsilon(h)1`$. So $`S * S^2 = \eta\varepsilon`$, and the same on the other side. The checks find S of order 1 on both $`\mathbb{Z}/2`$ algebras (there $`g^{-1} = g`$) and order 2 on $`\mathbb{Q}[S_3]`$ and $`\mathbb{Q}^{S_3}`$.

### Step 6: the group-like elements of k[G] are G

Write $`c = \sum_g c_g\, g`$. Then $`\Delta(c) = \sum_g c_g\, g \otimes g`$, while $`c \otimes c = \sum_{g, h} c_g c_h\, g \otimes h`$. Matching coefficients gives $`c_g c_h = 0`$ for $`g \ne h`$ and $`c_g^2 = c_g`$, so at most one coefficient is nonzero, and it is 1. The counit condition $`\sum c_g = 1`$ forces exactly one: c is a group element. So the Hopf algebra remembers its group. In any Hopf algebra the group-likes form a group, with $`S(c) = c^{-1}`$ by the antipode axiom at c.

In $`k^G`$, by Step 2's table, a group-like is a function with $`f(yz) = f(y)f(z)`$ and $`f(e) = 1`$: a **character** $`G \to k^\times`$ (a homomorphism to the nonzero numbers). Characters depend on the field. The checks search every vector:

| Hopf algebra | field | group-likes found | independent count |
| --- | --- | --- | --- |
| $`k[S_3]`$ | $`\mathbb{F}_7`$ | 6, the basis | $`\lvert S_3\rvert = 6`$ |
| $`k^{S_3}`$ | $`\mathbb{F}_7`$ | 2 | u with $`u^2 = 1`$: 2 (a character of $`S_3`$ only sees the sign) |
| $`k^{\mathbb{Z}/3}`$ | $`\mathbb{F}_7`$ | 3 | cube roots of 1 in $`\mathbb{F}_7`$: 3 |
| $`k^{\mathbb{Z}/3}`$ | $`\mathbb{F}_5`$ | 1 | cube roots of 1 in $`\mathbb{F}_5`$: 1 |

### Step 7: Sweedler's H₄, with an antipode of order 4

$`H_4`$ has basis 1, g, x, gx, with $`g^2 = 1`$, $`x^2 = 0`$ and $`xg = -gx`$. Δ and ε are given on g and x, and extended by respecting products. So $`\Delta(gx) = (g \otimes g)(x \otimes 1 + g \otimes x) = gx \otimes g + 1 \otimes gx`$.

Δ is well defined only if it respects the relations. The hard one is $`x^2 = 0`$:

```math
\Delta(x)^2 = x^2 \otimes 1 + xg \otimes x + gx \otimes x + g^2 \otimes x^2 = 0 + (xg + gx) \otimes x + 0 = 0
```

**Read it aloud:** squaring x ⊗ 1 + g ⊗ x leaves two cross terms, xg ⊗ x and gx ⊗ x, and they cancel because x and g anticommute.

The antipode on x: $`\Delta(x) = x \otimes 1 + g \otimes x`$, so the axiom needs $`S(x) \cdot 1 + S(g)\, x = \varepsilon(x)1 = 0`$. With $`S(g) = g`$, $`S(x) = -gx`$. Then, using that S reverses products:

```math
S(gx) = S(x)S(g) = -gxg = x, \qquad S^2(x) = S(-gx) = -S(gx) = -x
```

**Read it aloud:** S of gx is minus g x g, which is x; so S applied twice to x gives minus x.

So $`S^2 \ne \mathrm{id}`$. A second road shows $`S^4 = \mathrm{id}`$: on the basis, $`S^2`$ and conjugation $`h \mapsto ghg^{-1}`$ both give 1, g, −x, −gx. So $`S^4`$ is conjugation by $`g^2 = 1`$, and S has order 4.

By Step 5, then, $`H_4`$ is neither commutative nor cocommutative, so it is no $`k[G]`$ and no $`k^G`$. Directly: $`xg = -gx`$, and $`\tau\Delta(x) = 1 \otimes x + x \otimes g \ne \Delta(x)`$. Over $`\mathbb{F}_2`$ the sign disappears, $`xg = gx`$, and S has order 2.

Two theorems, proved in the cited papers, frame it. **Radford (1976):** the antipode of a finite-dimensional Hopf algebra has finite order. **Taft (1971):** for every n there is a Hopf algebra of dimension $`n^2`$ whose antipode has order 2n; $`H_4`$ is n = 2.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| sign ⊗ sign over $`\mathbb{Q}[\mathbb{Z}/2]`$ | $`\Delta(g) = g \otimes g`$ acts by $`(-1)(-1)`$ | 1: even |
| odd ⊗ odd over $`\mathbb{Q}^{\mathbb{Z}/2}`$ | $`\Delta(\delta_1) = \delta_0 \otimes \delta_1 + \delta_1 \otimes \delta_0`$ acts by $`0 \cdot 1 + 1 \cdot 0`$ | 0: not odd |
| $`\Delta(gx)`$ in $`H_4`$ | $`(g \otimes g)(x \otimes 1 + g \otimes x)`$ | $`gx \otimes g + 1 \otimes gx`$ |
| $`S(x)`$ | $`S(x) + g x = 0`$ | $`-gx`$ |
| $`S(gx)`$ | $`S(x)S(g) = -gxg = -g(-gx)`$ | x |
| antipode at gx | $`S(gx)\,g + S(1)\,gx = xg + gx`$ | 0 = ε(gx) |
| $`S^2(x)`$ | $`S(-gx) = -x`$ | $`-x`$ |
| $`S^2`$ against conjugation by g | 1, g, −x, −gx both ways | equal |
| order of S | $`S^2 \ne \mathrm{id}`$, $`S^4 = \mathrm{id}`$ | **4** |

**$`H_4`$'s antipode is forced by the axiom to send x to −gx, and applying it twice sends x to −x, so it has order 4.** No group algebra and no function algebra can do this, since there the antipode is an inverse map and squares to the identity.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| $`\Delta(g) = g \otimes 1 + 1 \otimes g`$ on $`\mathbb{Q}[\mathbb{Z}/2]`$ | $`\Delta(g)^2 = 2 \cdot 1 \otimes 1 + 2 \cdot g \otimes g`$, not $`\Delta(1) = 1 \otimes 1`$; on sign ⊗ sign g acts by −2, $`g^2`$ by 4; 3 axioms fail | Δ does not respect $`g^2 = 1`$, so the tensor is not a module |
| $`S(gx) = S(g)S(x)`$ in $`H_4`$ | $`S(gx) = -x`$; the antipode sum at gx is $`2gx`$, not 0 | S reverses products; it does not keep them |
| $`S(x) = -x`$, as for a derivation | the antipode sum at x is $`-x + gx`$, not 0 | x splits as $`x \otimes 1 + g \otimes x`$, with a g where a derivation has 1 |
| $`H_4`$ over $`\mathbb{F}_2`$ | $`xg - gx = 0`$; order of S is 2 | the sign that made S of order 4 is gone |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. Each algebra is a table of integer structure constants: the product of two basis elements, the coproduct of one, the counit and the antipode. Five roads meet. Every axiom and every antipode property is tested on every basis element, pair and triple. The antipode is found again from the axiom alone, as the only solution of a linear system. $`S^2`$ on $`H_4`$ is compared with conjugation by g. $`\mathbb{Q}^{S_3}`$ is built from the function formulas and compared with the transpose of $`\mathbb{Q}[S_3]`$. Group-likes are found by brute-force search and compared with an independent count of characters.

### Python

```python
# Hopf algebras from groups -- the check behind the card.  Nothing is imported.  Field Q; group-likes
# also over F_5 and F_7.  H = [names, M, u, C, eps, S]: M[i][j][l] is e_l in e_i e_j, u the unit, C[i][j][k]
# is e_j (x) e_k in Delta e_i, eps[i] the counit, S[i][l] is e_l in S(e_i).  Roads: every axiom on every
# basis element; the antipode found again as the only solution of a linear system; S^2 against
# conjugation by g; k^G built from functions, checked dual to k[G]; group-likes by search, against characters.
P = 1_000_000_007
zeros = lambda *d: [zeros(*d[1:]) for _ in range(d[0])] if len(d) > 1 else [0] * d[0]
eye = lambda n: [[int(i == j) for j in range(n)] for i in range(n)]
def group(el, op, names):                  # k[G]: Delta g = g (x) g, eps g = 1, S g = g^-1
    n, ix = len(el), {g: i for i, g in enumerate(el)}
    M, C, S = zeros(n, n, n), zeros(n, n, n), zeros(n, n)
    one = next(i for i in range(n) if all(op(el[i], h) == h for h in el))
    for i in range(n):
        C[i][i][i] = 1
        S[i][next(j for j in range(n) if op(el[i], el[j]) == el[one])] = 1
        for j in range(n):
            M[i][j][ix[op(el[i], el[j])]] = 1
    return [names, M, eye(n)[one], C, [1] * n, S]
def functions(el, op, names):              # k^G: d_x d_y = [x = y] d_x, Delta d_x = sum over yz = x of d_y (x) d_z
    n, e = len(el), next(x for x in el if all(op(x, h) == h for h in el))
    M = [[[int(x == y == z) for z in range(n)] for y in range(n)] for x in range(n)]
    C = [[[int(op(el[y], el[z]) == el[x]) for z in range(n)] for y in range(n)] for x in range(n)]
    return [names, M, [1] * n, C, [int(x == e) for x in el], [[int(op(x, y) == e) for y in el] for x in el]]
def tmul(H, T, U):                         # product in H (x) H, dense n by n
    R, M = range(len(H[0])), H[1]
    return [[sum(T[p][q] * U[s][t] * M[p][s][a] * M[q][t][b] for p in R for q in R for s in R for t in R if T[p][q] * U[s][t])
             for b in R] for a in R]
def conv(H, F, G, i):                      # sum F(h1) G(h2) for h = e_i, F and G given on the basis
    R, M, C = range(len(H[0])), H[1], H[3]
    return [sum(C[i][j][k] * F[j][p] * G[k][q] * M[p][q][l] for j in R for k in R for p in R for q in R if C[i][j][k]) for l in R]
def fails(H):                              # failed basis identities: the axioms, then S's three properties
    N, M, u, C, e, S = H
    R, I, ax, th = range(len(N)), eye(len(N)), 0, 0
    for i in R:
        ax += [sum(u[p] * M[p][i][l] for p in R) for l in R] != I[i] or [sum(u[p] * M[i][p][l] for p in R) for l in R] != I[i]
        ax += [sum(C[i][j][k] * e[k] for k in R) for j in R] != I[i] or [sum(C[i][j][k] * e[j] for j in R) for k in R] != I[i]
        ax += conv(H, S, I, i) != [e[i] * x for x in u] or conv(H, I, S, i) != [e[i] * x for x in u]
        th += sum(S[i][p] * e[p] for p in R) != e[i]
        for j in R:
            ax += [[sum(M[i][j][p] * C[p][a][b] for p in R) for b in R] for a in R] != tmul(H, C[i], C[j])
            ax += sum(M[i][j][p] * e[p] for p in R) != e[i] * e[j]
            th += [sum(M[i][j][p] * S[p][l] for p in R) for l in R] != [sum(S[j][p] * S[i][q] * M[p][q][l] for p in R for q in R) for l in R]
            for k in R:
                for l in R:
                    ax += sum(M[i][j][p] * M[p][k][l] for p in R) != sum(M[j][k][p] * M[i][p][l] for p in R)
                    ax += sum(C[i][p][l] * C[p][j][k] for p in R) != sum(C[i][j][p] * C[p][k][l] for p in R)
    ax += [[sum(u[p] * C[p][a][b] for p in R) for b in R] for a in R] != [[x * y for y in u] for x in u] or sum(u[p] * e[p] for p in R) != 1
    th += [sum(u[p] * S[p][l] for p in R) for l in R] != u
    return ax, th
def compose(A, B, mod):                    # the linear map "A, then B", entries reduced mod `mod`
    return [[sum(A[i][p] * B[p][l] for p in range(len(A))) % mod for l in range(len(A))] for i in range(len(A))]
def order(H, mod=P):
    T, k = H[5], 1
    while compose(eye(len(T)), T, mod) != eye(len(T)) and k < 99:   # 99 stands for 'no finite order found'
        T, k = compose(T, H[5], mod), k + 1
    return k
def solve_antipode(H):                     # unknowns S[j][p]; equations sum S(h1) h2 = eps(h) 1, solved mod P
    N, M, u, C, e, _ = H
    n, R = len(N), range(len(N))
    A = [[sum(C[i][j][k] * M[p][k][l] for k in R) % P for j in R for p in R] + [e[i] * u[l] % P] for i in R for l in R]
    rk = 0
    for c in range(n * n):
        piv = next((r for r in range(rk, len(A)) if A[r][c]), None)
        if piv is None: continue
        A[rk], A[piv] = [x * pow(A[piv][c], P - 2, P) % P for x in A[piv]], A[rk]
        for r in range(len(A)):
            if r != rk and A[r][c]:
                A[r] = [(x - A[r][c] * y) % P for x, y in zip(A[r], A[rk])]
        rk += 1
    sol = [A[r][-1] if A[r][-1] < P // 2 else A[r][-1] - P for r in range(n * n)]
    return rk, [sol[j * n:(j + 1) * n] for j in R]
show = lambda N, v: ' + '.join(('' if c == 1 else '-' if c == -1 else str(c) + '·') + N[i] for i, c in enumerate(v) if c).replace('+ -', '- ') or '0'
showt = lambda N, T: show([a + '⊗' + b for a in N for b in N], [x for row in T for x in row])
def report(H, name):
    ax, th = fails(H)
    rk, sol = solve_antipode(H)
    R = range(len(H[0]))
    com = all(H[1][i][j] == H[1][j][i] for i in R for j in R)
    coc = all(H[3][i][j][k] == H[3][i][k][j] for i in R for j in R for k in R)
    print(f'{name}: dim {len(R)}; axioms failing {ax}; S-properties failing {th}; commutative {com}; cocommutative {coc}; order of S {order(H)}')
    print(f'  antipode as unknowns: {len(R) ** 2} unknowns, rank {rk}, only solution = S: {sol == H[5]}')
    assert ax == 0 and th == 0 and rk == len(R) ** 2 and sol == H[5]
    return com, coc
def grouplikes(H, p):                      # every c over F_p with Delta c = c (x) c and eps c = 1
    n, C, e, found = len(H[0]), H[3], H[4], []
    for code in range(p ** n):
        c = [code // p ** i % p for i in range(n)]
        if sum(x * y for x, y in zip(c, e)) % p == 1 and all((sum(c[i] * C[i][a][b] for i in range(n)) - c[a] * c[b]) % p == 0 for a in range(n) for b in range(n)):
            found.append(c)
    return found
act = lambda H, r1, r2: [sum(C[j][k] * r1[j] * r2[k] for j in range(len(C)) for k in range(len(C))) for C in H[3]]   # on V (x) W, dim 1
add2 = lambda a, b: (a + b) % 2
Z2, F2 = group([0, 1], add2, ['1', 'g']), functions([0, 1], add2, ['d0', 'd1'])
print(f'Q[Z/2]: Delta(g) = {showt(Z2[0], Z2[3][1])}; eps(g) = {Z2[4][1]}; S(g) = {show(Z2[0], Z2[5][1])}')
report(Z2, 'Q[Z/2]')
print(f'Q^(Z/2): unit {show(F2[0], F2[2])}; Delta(d1) = {showt(F2[0], F2[3][1])}; eps(d1) = {F2[4][1]}; S(d1) = {show(F2[0], F2[5][1])}')
report(F2, 'Q^(Z/2)')
sg, od = act(Z2, [1, -1], [1, -1]), act(F2, [0, 1], [0, 1])
print(f'sign ⊗ sign over Q[Z/2]: 1 acts by {sg[0]}, g by {sg[1]}; odd ⊗ odd over Q^(Z/2): d0 acts by {od[0]}, d1 by {od[1]}, so even')
assert sg == [1, 1] and od == [1, 0]
S3 = [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]
cmp = lambda a, b: tuple(a[b[i]] for i in range(3))
G, F = group(S3, cmp, ['s%d' % i for i in range(6)]), functions(S3, cmp, ['d%d' % i for i in range(6)])
assert report(G, 'Q[S3]') == (False, True) and report(F, 'Q^(S3)') == (True, False)
R6 = range(6)
pair = [F[1][i][j][l] == G[3][l][i][j] for i in R6 for j in R6 for l in R6] + [F[3][i][j][k] == G[1][j][k][i] for i in R6 for j in R6 for k in R6] \
    + [F[2][i] == G[4][i] and F[4][i] == G[2][i] for i in R6] + [F[5][i][l] == G[5][l][i] for i in R6 for l in R6]
print(f'duality Q[S3]* = Q^(S3): {len(pair)} pairings checked, {sum(pair)} agree')
assert all(pair)
roots = lambda p, d: sum(1 for x in range(1, p) if pow(x, d, p) == 1)
gG, gF = grouplikes(G, 7), grouplikes(F, 7)
print(f'group-likes over F_7: in F_7[S3] {len(gG)}, the 6 basis elements {gG == eye(6)}; in F_7^(S3) {len(gF)}; characters S3 -> F_7^x: {roots(7, 2)}')
assert gG == eye(6) and len(gF) == roots(7, 2)
Z3 = lambda p: len(grouplikes(functions([0, 1, 2], lambda a, b: (a + b) % 3, ['d0', 'd1', 'd2']), p))
print(f'group-likes of k^(Z/3): over F_7 {Z3(7)} (cube roots of 1: {roots(7, 3)}); over F_5 {Z3(5)} (cube roots of 1: {roots(5, 3)})')
assert Z3(7) == roots(7, 3) == 3 and Z3(5) == roots(5, 3) == 1
N4 = ['1', 'g', 'x', 'gx']           # Sweedler's H4: g^a x^b at index i = a + 2b; (g^a x^b)(g^c x^d) = (-1)^(bc) g^(a+c) x^(b+d)
h4 = lambda i, j, l: (-1) ** (i // 2 * (j % 2)) * (i // 2 + j // 2 < 2 and l == (i + j) % 2 + 2 * (i // 2 + j // 2))
M4 = [[[h4(i, j, l) for l in range(4)] for j in range(4)] for i in range(4)]
H = [N4, M4, [1, 0, 0, 0], None, [1, 1, 0, 0], [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, -1], [0, 0, 1, 0]]]
dg, dx = [[int((p, q) == (1, 1)) for q in range(4)] for p in range(4)], [[int((p, q) in ((2, 0), (1, 2))) for q in range(4)] for p in range(4)]
H[3] = [eye(4)[0:1] + zeros(3, 4), dg, dx, tmul(H, dg, dx)]
print(f'H4: xg = {show(N4, M4[2][1])}; Delta(x) = {showt(N4, dx)}; Delta(gx) = {showt(N4, H[3][3])}; S(x) = {show(N4, H[5][2])}; S(gx) = {show(N4, H[5][3])}')
assert report(H, 'H4') == (False, False) and order(H) == 4
S2 = [[x if x < P // 2 else x - P for x in r] for r in compose(H[5], H[5], P)]
gcj = [[sum(M4[1][i][p] * M4[p][1][l] for p in range(4)) for l in range(4)] for i in range(4)]
print(f'H4: S^2 on the basis = {", ".join(show(N4, r) for r in S2)}; g h g^-1 = {", ".join(show(N4, r) for r in gcj)}; equal {S2 == gcj}')
print('what breaks:')
bad = [[0, 1], [1, 0]]
print(f'  Delta(g) = g⊗1 + 1⊗g: Delta(g)Delta(g) = {showt(Z2[0], tmul(Z2, bad, bad))}, but Delta(g^2) = Delta(1) = 1⊗1')
Zb = Z2[:3] + [[Z2[3][0], bad]] + Z2[4:]
print(f'  with it, sign ⊗ sign: g acts by {act(Zb, [1, -1], [1, -1])[1]}, so g^2 by {act(Zb, [1, -1], [1, -1])[1] ** 2}, yet g^2 = 1 acts by 1; axioms failing {fails(Zb)[0]}')
Sb = H[5][:3] + [[sum(H[5][1][p] * H[5][2][q] * M4[p][q][l] for p in range(4) for q in range(4)) for l in range(4)]]
print(f'  S(gx) = S(g)S(x) = {show(N4, Sb[3])}: sum S(h1)h2 at gx = {show(N4, conv(H, Sb, eye(4), 3))}, should be eps(gx)1 = 0')
Sc = H[5][:2] + [[0, 0, -1, 0]] + H[5][3:]
print(f'  S(x) = -x: sum S(h1)h2 at x = {show(N4, conv(H, Sc, eye(4), 2))}, should be 0')
print(f'  H4 over F_2: xg - gx = {show(N4, [(p - q) % 2 for p, q in zip(M4[2][1], M4[1][2])])}, order of S {order(H, 2)}')
assert S2 == gcj and fails(Zb)[0] > 0 and act(Zb, [1, -1], [1, -1])[1] == -2
assert conv(H, Sb, eye(4), 3) == [0, 0, 0, 2] and conv(H, Sc, eye(4), 2) == [0, 0, -1, 1] and order(H, 2) == 2
print('ALL CHECKS PASS')
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Q[Z/2]: Delta(g) = g⊗g; eps(g) = 1; S(g) = g
Q[Z/2]: dim 2; axioms failing 0; S-properties failing 0; commutative True; cocommutative True; order of S 1
  antipode as unknowns: 4 unknowns, rank 4, only solution = S: True
Q^(Z/2): unit d0 + d1; Delta(d1) = d0⊗d1 + d1⊗d0; eps(d1) = 0; S(d1) = d1
Q^(Z/2): dim 2; axioms failing 0; S-properties failing 0; commutative True; cocommutative True; order of S 1
  antipode as unknowns: 4 unknowns, rank 4, only solution = S: True
sign ⊗ sign over Q[Z/2]: 1 acts by 1, g by 1; odd ⊗ odd over Q^(Z/2): d0 acts by 1, d1 by 0, so even
Q[S3]: dim 6; axioms failing 0; S-properties failing 0; commutative False; cocommutative True; order of S 2
  antipode as unknowns: 36 unknowns, rank 36, only solution = S: True
Q^(S3): dim 6; axioms failing 0; S-properties failing 0; commutative True; cocommutative False; order of S 2
  antipode as unknowns: 36 unknowns, rank 36, only solution = S: True
duality Q[S3]* = Q^(S3): 474 pairings checked, 474 agree
group-likes over F_7: in F_7[S3] 6, the 6 basis elements True; in F_7^(S3) 2; characters S3 -> F_7^x: 2
group-likes of k^(Z/3): over F_7 3 (cube roots of 1: 3); over F_5 1 (cube roots of 1: 1)
H4: xg = -gx; Delta(x) = g⊗x + x⊗1; Delta(gx) = 1⊗gx + gx⊗g; S(x) = -gx; S(gx) = x
H4: dim 4; axioms failing 0; S-properties failing 0; commutative False; cocommutative False; order of S 4
  antipode as unknowns: 16 unknowns, rank 16, only solution = S: True
H4: S^2 on the basis = 1, g, -x, -gx; g h g^-1 = 1, g, -x, -gx; equal True
what breaks:
  Delta(g) = g⊗1 + 1⊗g: Delta(g)Delta(g) = 2·1⊗1 + 2·g⊗g, but Delta(g^2) = Delta(1) = 1⊗1
  with it, sign ⊗ sign: g acts by -2, so g^2 by 4, yet g^2 = 1 acts by 1; axioms failing 3
  S(gx) = S(g)S(x) = -x: sum S(h1)h2 at gx = 2·gx, should be eps(gx)1 = 0
  S(x) = -x: sum S(h1)h2 at x = -x + gx, should be 0
  H4 over F_2: xg - gx = 0, order of S 2
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Hopf algebras from groups -- the check behind the card, std only.  Field Q; group-likes also over F_5 and F_7.  H keeps names,
// m[i][j][l] (e_l in e_i e_j), the unit u, c[i][j][k] (e_j (x) e_k in Delta e_i), the counit e and s[i][l] (e_l in S(e_i)).
type V = Vec<i64>; type Mat = Vec<V>; type T3 = Vec<Mat>;
const P: i64 = 1_000_000_007;
#[derive(Clone)] struct H { names: Vec<String>, m: T3, u: V, c: T3, e: V, s: Mat }
fn eye(n: usize) -> Mat { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn z3(n: usize) -> T3 { vec![vec![vec![0; n]; n]; n] }
fn names(v: &[&str]) -> Vec<String> { v.iter().map(|s| s.to_string()).collect() }
fn group(t: &Vec<Vec<usize>>, nm: Vec<String>) -> H { // k[G]: Delta g = g (x) g, eps g = 1, S g = g^-1
    let (n, one) = (t.len(), (0..t.len()).find(|&i| (0..t.len()).all(|h| t[i][h] == h)).unwrap());
    let (mut m, mut c, mut s) = (z3(n), z3(n), vec![vec![0; n]; n]);
    for i in 0..n { c[i][i][i] = 1; s[i][(0..n).find(|&j| t[i][j] == one).unwrap()] = 1; for j in 0..n { m[i][j][t[i][j]] = 1; } }
    H { names: nm, m, u: eye(n)[one].clone(), c, e: vec![1; n], s }
}
fn functions(t: &Vec<Vec<usize>>, nm: Vec<String>) -> H { // k^G: d_x d_y = [x = y] d_x, Delta d_x = sum over yz = x
    let (n, one) = (t.len(), (0..t.len()).find(|&i| (0..t.len()).all(|h| t[i][h] == h)).unwrap());
    let m = (0..n).map(|x| (0..n).map(|y| (0..n).map(|z| (x == y && y == z) as i64).collect()).collect()).collect();
    let c = (0..n).map(|x| (0..n).map(|y| (0..n).map(|z| (t[y][z] == x) as i64).collect()).collect()).collect();
    H { names: nm, m, u: vec![1; n], c, e: (0..n).map(|x| (x == one) as i64).collect(), s: (0..n).map(|x| (0..n).map(|y| (t[x][y] == one) as i64).collect()).collect() }
}
fn tmul(h: &H, t: &Mat, w: &Mat) -> Mat { // product in H (x) H
    let (n, mut r) = (h.u.len(), vec![vec![0; h.u.len()]; h.u.len()]);
    for p in 0..n { for q in 0..n { for s in 0..n { for v in 0..n { if t[p][q] * w[s][v] == 0 { continue; }
        for a in 0..n { for b in 0..n { r[a][b] += t[p][q] * w[s][v] * h.m[p][s][a] * h.m[q][v][b]; } } } } } }
    r
}
fn conv(h: &H, f: &Mat, g: &Mat, i: usize) -> V { // sum f(h1) g(h2) for h = e_i
    let n = h.u.len();
    (0..n).map(|l| { let mut t = 0; for j in 0..n { for k in 0..n { if h.c[i][j][k] == 0 { continue; }
        for p in 0..n { for q in 0..n { t += h.c[i][j][k] * f[j][p] * g[k][q] * h.m[p][q][l]; } } } } t }).collect()
}
fn fails(h: &H) -> (i64, i64) { // failed basis identities: the axioms, then S's three properties
    let (n, m, u, c, e, s) = (h.u.len(), &h.m, &h.u, &h.c, &h.e, &h.s);
    let (id, mut ax, mut th) = (eye(n), 0, 0);
    let sm = |f: &dyn Fn(usize) -> i64| -> i64 { (0..n).map(|p| f(p)).sum() };
    for i in 0..n {
        let eu: V = u.iter().map(|x| e[i] * x).collect();
        ax += ((0..n).map(|l| sm(&|p| u[p] * m[p][i][l])).collect::<V>() != id[i] || (0..n).map(|l| sm(&|p| u[p] * m[i][p][l])).collect::<V>() != id[i]) as i64;
        ax += ((0..n).map(|j| sm(&|k| c[i][j][k] * e[k])).collect::<V>() != id[i] || (0..n).map(|k| sm(&|j| c[i][j][k] * e[j])).collect::<V>() != id[i]) as i64;
        ax += (conv(h, s, &id, i) != eu || conv(h, &id, s, i) != eu) as i64;
        th += (sm(&|p| s[i][p] * e[p]) != e[i]) as i64;
        for j in 0..n {
            ax += ((0..n).map(|a| (0..n).map(|b| sm(&|p| m[i][j][p] * c[p][a][b])).collect()).collect::<Mat>() != tmul(h, &c[i], &c[j])) as i64;
            ax += (sm(&|p| m[i][j][p] * e[p]) != e[i] * e[j]) as i64;
            let (l1, l2): (V, V) = ((0..n).map(|l| sm(&|p| m[i][j][p] * s[p][l])).collect(), (0..n).map(|l| sm(&|p| sm(&|q| s[j][p] * s[i][q] * m[p][q][l]))).collect());
            th += (l1 != l2) as i64;
            for k in 0..n { for l in 0..n { ax += (sm(&|p| m[i][j][p] * m[p][k][l]) != sm(&|p| m[j][k][p] * m[i][p][l])) as i64
                + (sm(&|p| c[i][p][l] * c[p][j][k]) != sm(&|p| c[i][j][p] * c[p][k][l])) as i64; } }
        }
    }
    let (du, uu): (Mat, Mat) = ((0..n).map(|a| (0..n).map(|b| sm(&|p| u[p] * c[p][a][b])).collect()).collect(), u.iter().map(|x| u.iter().map(|y| x * y).collect()).collect());
    ax += (du != uu || sm(&|p| u[p] * e[p]) != 1) as i64;
    th += ((0..n).map(|l| sm(&|p| u[p] * s[p][l])).collect::<V>() != *u) as i64;
    (ax, th)
}
fn compose(a: &Mat, b: &Mat, md: i64) -> Mat { // the linear map "a, then b", entries reduced mod md
    let n = a.len(); (0..n).map(|i| (0..n).map(|l| (0..n).map(|p| a[i][p] * b[p][l]).sum::<i64>().rem_euclid(md)).collect()).collect()
}
fn order(h: &H, md: i64) -> usize {
    let (mut t, mut k) = (h.s.clone(), 1);
    while compose(&eye(t.len()), &t, md) != eye(t.len()) && k < 99 { t = compose(&t, &h.s, md); k += 1; } // 99: no finite order
    k
}
fn solve_antipode(h: &H) -> (usize, Mat) { // unknowns S[j][p]; equations sum S(h1) h2 = eps(h) 1, mod P
    let (n, pp, mut rk) = (h.u.len(), P as i128, 0);
    let mut a: Vec<Vec<i128>> = (0..n * n).map(|il| { let (i, l) = (il / n, il % n);
        (0..n * n).map(|jp| ((0..n).map(|k| h.c[i][jp / n][k] * h.m[jp % n][k][l]).sum::<i64>() as i128).rem_euclid(pp))
            .chain(std::iter::once(((h.e[i] * h.u[l]) as i128).rem_euclid(pp))).collect() }).collect();
    for c in 0..n * n {
        let piv = match (rk..a.len()).find(|&r| a[r][c] != 0) { Some(p) => p, None => continue };
        let (mut inv, mut b, mut ex) = (1i128, a[piv][c], pp - 2);
        while ex > 0 { if ex & 1 == 1 { inv = inv * b % pp; } b = b * b % pp; ex >>= 1; }
        let row: Vec<i128> = a[piv].iter().map(|x| x * inv % pp).collect();
        a[piv] = a[rk].clone(); a[rk] = row;
        for r in 0..a.len() { if r != rk && a[r][c] != 0 { let f = a[r][c]; for q in 0..=n * n { a[r][q] = (a[r][q] - f * a[rk][q]).rem_euclid(pp); } } }
        rk += 1;
    }
    let sol: V = (0..n * n).map(|r| { let x = a[r][n * n] as i64; if x < P / 2 { x } else { x - P } }).collect();
    (rk, (0..n).map(|j| sol[j * n..(j + 1) * n].to_vec()).collect())
}
fn show(nm: &[String], v: &V) -> String {
    let t: Vec<String> = v.iter().enumerate().filter(|(_, c)| **c != 0).map(|(i, &c)|
        format!("{}{}", if c == 1 { "".to_string() } else if c == -1 { "-".to_string() } else { format!("{}·", c) }, nm[i])).collect();
    if t.is_empty() { "0".to_string() } else { t.join(" + ").replace("+ -", "- ") }
}
fn showt(nm: &[String], t: &Mat) -> String {
    let pairs: Vec<String> = nm.iter().flat_map(|a| nm.iter().map(move |b| format!("{}⊗{}", a, b))).collect();
    show(&pairs, &t.concat())
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn report(h: &H, name: &str) -> (bool, bool) {
    let ((ax, th), (rk, sol), n) = (fails(h), solve_antipode(h), h.u.len());
    let (com, coc) = ((0..n).all(|i| (0..n).all(|j| h.m[i][j] == h.m[j][i])), (0..n).all(|i| (0..n).all(|j| (0..n).all(|k| h.c[i][j][k] == h.c[i][k][j]))));
    println!("{}: dim {}; axioms failing {}; S-properties failing {}; commutative {}; cocommutative {}; order of S {}", name, n, ax, th, tf(com), tf(coc), order(h, P));
    println!("  antipode as unknowns: {} unknowns, rank {}, only solution = S: {}", n * n, rk, tf(sol == h.s));
    assert!(ax == 0 && th == 0 && rk == n * n && sol == h.s);
    (com, coc)
}
fn grouplikes(h: &H, p: i64) -> Vec<V> { // every c over F_p with Delta c = c (x) c and eps c = 1
    let (n, mut found) = (h.u.len(), Vec::new());
    for code in 0..p.pow(n as u32) {
        let c: V = (0..n).map(|i| code / p.pow(i as u32) % p).collect();
        if (0..n).map(|i| c[i] * h.e[i]).sum::<i64>() % p == 1
            && (0..n).all(|a| (0..n).all(|b| ((0..n).map(|i| c[i] * h.c[i][a][b]).sum::<i64>() - c[a] * c[b]).rem_euclid(p) == 0)) { found.push(c); }
    }
    found
}
fn act(h: &H, r1: &V, r2: &V) -> V { // each basis element on V (x) W, both 1-dimensional
    let n = h.u.len(); h.c.iter().map(|c| (0..n).map(|j| (0..n).map(|k| c[j][k] * r1[j] * r2[k]).sum::<i64>()).sum()).collect()
}
fn roots(p: i64, d: u32) -> usize { (1..p).filter(|&x| x.pow(d) % p == 1).count() }
fn cyc(n: usize) -> Vec<Vec<usize>> { (0..n).map(|a| (0..n).map(|b| (a + b) % n).collect()).collect() }
fn main() {
    let (z2, f2) = (group(&cyc(2), names(&["1", "g"])), functions(&cyc(2), names(&["d0", "d1"])));
    println!("Q[Z/2]: Delta(g) = {}; eps(g) = {}; S(g) = {}", showt(&z2.names, &z2.c[1]), z2.e[1], show(&z2.names, &z2.s[1]));
    report(&z2, "Q[Z/2]");
    println!("Q^(Z/2): unit {}; Delta(d1) = {}; eps(d1) = {}; S(d1) = {}", show(&f2.names, &f2.u), showt(&f2.names, &f2.c[1]), f2.e[1], show(&f2.names, &f2.s[1]));
    report(&f2, "Q^(Z/2)");
    let (sg, od) = (act(&z2, &vec![1, -1], &vec![1, -1]), act(&f2, &vec![0, 1], &vec![0, 1]));
    println!("sign ⊗ sign over Q[Z/2]: 1 acts by {}, g by {}; odd ⊗ odd over Q^(Z/2): d0 acts by {}, d1 by {}, so even", sg[0], sg[1], od[0], od[1]);
    assert!(sg == vec![1, 1] && od == vec![1, 0]);
    let s3: [[usize; 3]; 6] = [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let t6: Vec<Vec<usize>> = (0..6).map(|a| (0..6).map(|b| { let c: Vec<usize> = (0..3).map(|i| s3[a][s3[b][i]]).collect();
        (0..6).find(|&k| s3[k].to_vec() == c).unwrap() }).collect()).collect();
    let (g, f) = (group(&t6, (0..6).map(|i| format!("s{}", i)).collect()), functions(&t6, (0..6).map(|i| format!("d{}", i)).collect()));
    assert!(report(&g, "Q[S3]") == (false, true) && report(&f, "Q^(S3)") == (true, false));
    let mut pair: Vec<bool> = (0..216).map(|x| f.m[x / 36][x / 6 % 6][x % 6] == g.c[x % 6][x / 36][x / 6 % 6]).collect();
    pair.extend((0..216).map(|x| f.c[x / 36][x / 6 % 6][x % 6] == g.m[x / 6 % 6][x % 6][x / 36]));
    pair.extend((0..6).map(|i| f.u[i] == g.e[i] && f.e[i] == g.u[i]));
    pair.extend((0..36).map(|x| f.s[x / 6][x % 6] == g.s[x % 6][x / 6]));
    let agree = pair.iter().filter(|&&b| b).count();
    println!("duality Q[S3]* = Q^(S3): {} pairings checked, {} agree", pair.len(), agree);
    assert!(agree == pair.len());
    let (gg, gf) = (grouplikes(&g, 7), grouplikes(&f, 7));
    println!("group-likes over F_7: in F_7[S3] {}, the 6 basis elements {}; in F_7^(S3) {}; characters S3 -> F_7^x: {}", gg.len(), tf(gg == eye(6)), gf.len(), roots(7, 2));
    assert!(gg == eye(6) && gf.len() == roots(7, 2));
    let zf3 = |p: i64| grouplikes(&functions(&cyc(3), names(&["d0", "d1", "d2"])), p).len();
    println!("group-likes of k^(Z/3): over F_7 {} (cube roots of 1: {}); over F_5 {} (cube roots of 1: {})", zf3(7), roots(7, 3), zf3(5), roots(5, 3));
    assert!(zf3(7) == roots(7, 3) && roots(7, 3) == 3 && zf3(5) == roots(5, 3) && roots(5, 3) == 1);
    let n4 = names(&["1", "g", "x", "gx"]); // Sweedler's H4: g^a x^b at index a + 2b
    let mut m4 = z3(4);
    for i in 0..4 { for j in 0..4 { let (b, c, d) = (i / 2, j % 2, j / 2);
        if b + d < 2 { m4[i][j][(i + j) % 2 + 2 * (b + d)] = if b * c == 1 { -1 } else { 1 }; } } }
    let mut h = H { names: n4.clone(), m: m4.clone(), u: vec![1, 0, 0, 0], c: z3(4), e: vec![1, 1, 0, 0],
        s: vec![vec![1, 0, 0, 0], vec![0, 1, 0, 0], vec![0, 0, 0, -1], vec![0, 0, 1, 0]] };
    let (dg, dx): (Mat, Mat) = ((0..4).map(|p| (0..4).map(|q| ((p, q) == (1, 1)) as i64).collect()).collect(), (0..4).map(|p| (0..4).map(|q| ((p, q) == (2, 0) || (p, q) == (1, 2)) as i64).collect()).collect());
    h.c = vec![eye(4)[0..1].iter().cloned().chain(vec![vec![0; 4]; 3]).collect(), dg.clone(), dx.clone(), tmul(&h, &dg, &dx)];
    println!("H4: xg = {}; Delta(x) = {}; Delta(gx) = {}; S(x) = {}; S(gx) = {}", show(&n4, &m4[2][1]), showt(&n4, &dx), showt(&n4, &h.c[3]), show(&n4, &h.s[2]), show(&n4, &h.s[3]));
    assert!(report(&h, "H4") == (false, false) && order(&h, P) == 4);
    let s2: Mat = compose(&h.s, &h.s, P).iter().map(|r| r.iter().map(|&x| if x < P / 2 { x } else { x - P }).collect()).collect();
    let gcj: Mat = (0..4).map(|i| (0..4).map(|l| (0..4).map(|p| m4[1][i][p] * m4[p][1][l]).sum()).collect()).collect();
    let js = |m: &Mat| m.iter().map(|r| show(&n4, r)).collect::<Vec<_>>().join(", ");
    println!("H4: S^2 on the basis = {}; g h g^-1 = {}; equal {}", js(&s2), js(&gcj), tf(s2 == gcj));
    println!("what breaks:");
    let bad: Mat = vec![vec![0, 1], vec![1, 0]];
    println!("  Delta(g) = g⊗1 + 1⊗g: Delta(g)Delta(g) = {}, but Delta(g^2) = Delta(1) = 1⊗1", showt(&z2.names, &tmul(&z2, &bad, &bad)));
    let mut zb = z2.clone(); zb.c[1] = bad.clone();
    let gb = act(&zb, &vec![1, -1], &vec![1, -1])[1];
    println!("  with it, sign ⊗ sign: g acts by {}, so g^2 by {}, yet g^2 = 1 acts by 1; axioms failing {}", gb, gb * gb, fails(&zb).0);
    let mut sb = h.s.clone(); sb[3] = (0..4).map(|l| (0..4).map(|p| (0..4).map(|q| h.s[1][p] * h.s[2][q] * m4[p][q][l]).sum::<i64>()).sum()).collect();
    println!("  S(gx) = S(g)S(x) = {}: sum S(h1)h2 at gx = {}, should be eps(gx)1 = 0", show(&n4, &sb[3]), show(&n4, &conv(&h, &sb, &eye(4), 3)));
    let mut sc = h.s.clone(); sc[2] = vec![0, 0, -1, 0];
    println!("  S(x) = -x: sum S(h1)h2 at x = {}, should be 0", show(&n4, &conv(&h, &sc, &eye(4), 2)));
    let df: V = (0..4).map(|l| (m4[2][1][l] - m4[1][2][l]).rem_euclid(2)).collect();
    println!("  H4 over F_2: xg - gx = {}, order of S {}", show(&n4, &df), order(&h, 2));
    assert!(s2 == gcj && fails(&zb).0 > 0 && gb == -2 && conv(&h, &sb, &eye(4), 3) == vec![0, 0, 0, 2] && conv(&h, &sc, &eye(4), 2) == vec![0, 0, -1, 1] && order(&h, 2) == 2);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Q[Z/2]: Delta(g) = g⊗g; eps(g) = 1; S(g) = g
Q[Z/2]: dim 2; axioms failing 0; S-properties failing 0; commutative True; cocommutative True; order of S 1
  antipode as unknowns: 4 unknowns, rank 4, only solution = S: True
Q^(Z/2): unit d0 + d1; Delta(d1) = d0⊗d1 + d1⊗d0; eps(d1) = 0; S(d1) = d1
Q^(Z/2): dim 2; axioms failing 0; S-properties failing 0; commutative True; cocommutative True; order of S 1
  antipode as unknowns: 4 unknowns, rank 4, only solution = S: True
sign ⊗ sign over Q[Z/2]: 1 acts by 1, g by 1; odd ⊗ odd over Q^(Z/2): d0 acts by 1, d1 by 0, so even
Q[S3]: dim 6; axioms failing 0; S-properties failing 0; commutative False; cocommutative True; order of S 2
  antipode as unknowns: 36 unknowns, rank 36, only solution = S: True
Q^(S3): dim 6; axioms failing 0; S-properties failing 0; commutative True; cocommutative False; order of S 2
  antipode as unknowns: 36 unknowns, rank 36, only solution = S: True
duality Q[S3]* = Q^(S3): 474 pairings checked, 474 agree
group-likes over F_7: in F_7[S3] 6, the 6 basis elements True; in F_7^(S3) 2; characters S3 -> F_7^x: 2
group-likes of k^(Z/3): over F_7 3 (cube roots of 1: 3); over F_5 1 (cube roots of 1: 1)
H4: xg = -gx; Delta(x) = g⊗x + x⊗1; Delta(gx) = 1⊗gx + gx⊗g; S(x) = -gx; S(gx) = x
H4: dim 4; axioms failing 0; S-properties failing 0; commutative False; cocommutative False; order of S 4
  antipode as unknowns: 16 unknowns, rank 16, only solution = S: True
H4: S^2 on the basis = 1, g, -x, -gx; g h g^-1 = 1, g, -x, -gx; equal True
what breaks:
  Delta(g) = g⊗1 + 1⊗g: Delta(g)Delta(g) = 2·1⊗1 + 2·g⊗g, but Delta(g^2) = Delta(1) = 1⊗1
  with it, sign ⊗ sign: g acts by -2, so g^2 by 4, yet g^2 = 1 acts by 1; axioms failing 3
  S(gx) = S(g)S(x) = -x: sum S(h1)h2 at gx = 2·gx, should be eps(gx)1 = 0
  S(x) = -x: sum S(h1)h2 at x = -x + gx, should be 0
  H4 over F_2: xg - gx = 0, order of S 2
ALL CHECKS PASS
```

### Lean

Lean proves the antipode's general laws for every Hopf algebra over a field, and the group algebra facts for every group G.

- Take a linear map S′ that satisfies both antipode axioms. Then S′ = S, so the antipode is unique.
- Take any a, b and h in H. Then $`S(ab) = S(b)\,S(a)`$, $`S(1) = 1`$ and $`\varepsilon(S(h)) = \varepsilon(h)`$.
- Take a group element g in $`k[G]`$. Then $`\Delta(g) = g \otimes g`$, $`\varepsilon(g) = 1`$ and $`S(g) = g^{-1}`$.
- The group-like elements of $`k[G]`$ are exactly the group elements.
- Suppose H is commutative or cocommutative. Then $`S(S(h)) = h`$ for every h.
- On sign ⊗ sign over $`\mathbb{Q}[\mathbb{Z}/2]`$, g acts by $`(-1)(-1) = 1`$.
- Take the wrong coproduct $`\Delta(g) = g \otimes 1 + 1 \otimes g`$. Then g acts on sign ⊗ sign by −2, and $`g^2`$ by 4.
- $`\mathbb{F}_7`$ has 2 square roots of 1 and 3 cube roots of 1, and $`\mathbb{F}_5`$ has 1 cube root of 1.
- The duality check's 474 entries add up as 216 + 216 + 6 + 36.

Sweedler's $`H_4`$, the duality $`k[G]^* = k^G`$ and the group-like searches are left to the Python and Rust checks.

```lean
-- Hopf algebras: the antipode of a Hopf algebra over a field is unique, reverses products, fixes 1 and keeps the counit, and on a group algebra k[G] the coproduct, counit and antipode are g ↦ g ⊗ g, g ↦ 1, g ↦ g⁻¹ with group-like elements exactly G.
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.Algebra.Field.ZMod

open Coalgebra HopfAlgebra TensorProduct

/-- In a Hopf algebra H over a field k, the antipode S is unique: any linear map S' satisfying
both antipode axioms, Σ S'(h₍₁₎) h₍₂₎ = ε(h) 1 = Σ h₍₁₎ S'(h₍₂₎), equals S. Moreover S reverses
products, S(ab) = S(b) S(a), fixes the unit, S(1) = 1, and keeps the counit, ε(S(h)) = ε(h). -/
theorem antipode_unique_and_reverses_products
    {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H] (S' : H →ₗ[k] H)
    (hleft : LinearMap.mul' k H ∘ₗ S'.rTensor H ∘ₗ comul =
      Algebra.linearMap k H ∘ₗ counit)
    (hright : LinearMap.mul' k H ∘ₗ S'.lTensor H ∘ₗ comul =
      Algebra.linearMap k H ∘ₗ counit) :
    S' = antipode k ∧
    (∀ a b : H, antipode k (a * b) = antipode k b * antipode k a) ∧
    antipode k (1 : H) = 1 ∧
    (∀ h : H, counit (R := k) (antipode k h) = counit h) := by
  refine ⟨?_, fun a b => antipode_mul_antidistrib a b, antipode_one, fun h => counit_antipode h⟩
  apply eq_antipode_of_convMul_id_eq_one
  rw [LinearMap.convMul_def, LinearMap.convOne_def]
  exact congrArg WithConv.toConv hleft

/-- For a group G and a field k, the group algebra k[G] is a Hopf algebra with
Δ(g) = g ⊗ g, ε(g) = 1 and S(g) = g⁻¹ on each group element g, and its group-like elements
(those c with Δ(c) = c ⊗ c and ε(c) = 1) are exactly the group elements. -/
theorem group_algebra_coproduct_counit_antipode_and_grouplikes
    {k G : Type*} [Field k] [Group G] :
    (∀ g : G,
      comul (R := k) (MonoidAlgebra.single g (1 : k)) =
        MonoidAlgebra.single g (1 : k) ⊗ₜ[k] MonoidAlgebra.single g (1 : k) ∧
      counit (R := k) (MonoidAlgebra.single g (1 : k)) = 1 ∧
      antipode k (MonoidAlgebra.single g (1 : k)) = MonoidAlgebra.single g⁻¹ (1 : k)) ∧
    (∀ c : MonoidAlgebra k G, IsGroupLikeElem k c ↔ ∃ g : G, c = MonoidAlgebra.single g 1) := by
  refine ⟨fun g => ⟨(MonoidAlgebra.isGroupLikeElem_single_one g).comul_eq_tmul_self,
    (MonoidAlgebra.isGroupLikeElem_single_one g).counit_eq_one, ?_⟩, fun c => ?_⟩
  · rw [MonoidAlgebra.antipode_single]; simp
  · rw [MonoidAlgebra.isGroupLikeElem_iff_mem_range_single_one]
    simp [eq_comm]

/-- In a Hopf algebra over a field that is commutative or cocommutative, the antipode
squares to the identity: S(S(h)) = h for every h. -/
theorem antipode_antipode_of_comm_or_cocomm
    {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (hcomm : (∀ a b : H, a * b = b * a) ∨ IsCocomm k H) :
    ∀ h : H, antipode k (antipode k h) = h := by
  have key : WithConv.toConv (antipode k ∘ₗ antipode k) * WithConv.toConv (antipode k (A := H))
      = 1 := by
    ext h
    rw [(ℛ k h).convMul_apply, LinearMap.convOne_apply]
    simp only [LinearMap.comp_apply]
    rcases hcomm with hc | hc
    · calc ∑ i ∈ (ℛ k h).index, antipode k (antipode k ((ℛ k h).left i)) * antipode k ((ℛ k h).right i)
          = ∑ i ∈ (ℛ k h).index, antipode k (antipode k ((ℛ k h).left i) * (ℛ k h).right i) := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [antipode_mul_antidistrib, hc]
        _ = algebraMap k H (counit h) := by
            rw [← map_sum, sum_antipode_mul_eq_algebraMap_counit, Algebra.algebraMap_eq_smul_one,
              map_smul, antipode_one]
    · calc ∑ i ∈ (ℛ k h).index, antipode k (antipode k ((ℛ k h).left i)) * antipode k ((ℛ k h).right i)
          = antipode k (∑ i ∈ (ℛ k h).index, (ℛ k h).right i * antipode k ((ℛ k h).left i)) := by
            rw [map_sum]
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [antipode_mul_antidistrib]
        _ = antipode k (LinearMap.mul' k H ((antipode k).lTensor H
              (TensorProduct.comm k H H (comul h)))) := by
            rw [← (ℛ k h).eq]
            simp
        _ = algebraMap k H (counit h) := by
            rw [comm_comul, mul_antipode_lTensor_comul_apply, Algebra.algebraMap_eq_smul_one,
              map_smul, antipode_one]
  have := left_inv_eq_right_inv key LinearMap.antipode_mul_id
  intro h
  exact congrArg (fun f => (WithConv.ofConv f) h) this

-- sign ⊗ sign over k[Z/2]: g acts by (-1)(-1) = 1, so odd times odd is even.
example : (-1 : ℤ) * (-1) = 1 := by norm_num

-- The wrong coproduct g ⊗ 1 + 1 ⊗ g: on sign ⊗ sign, g acts by -2, so g² by 4, not 1.
example : (-1 : ℤ) + (-1) = -2 ∧ (-2 : ℤ) ^ 2 = 4 := by norm_num

-- Characters of S3 into F_7^×: the u with u² = 1 in F_7, of which there are 2.
example : (Finset.univ.filter (fun u : ZMod 7 => u ≠ 0 ∧ u ^ 2 = 1)).card = 2 := by decide

-- Group-likes of k^(Z/3): cube roots of 1, 3 of them in F_7 and 1 in F_5.
example : (Finset.univ.filter (fun u : ZMod 7 => u ≠ 0 ∧ u ^ 3 = 1)).card = 3 := by decide
example : (Finset.univ.filter (fun u : ZMod 5 => u ≠ 0 ∧ u ^ 3 = 1)).card = 1 := by decide

-- The duality check for Q[S3]* = Q^(S3): 216 + 216 + 6 + 36 = 474 pairings.
example : 6 ^ 3 + 6 ^ 3 + 6 + 6 ^ 2 = 474 := by norm_num

#print axioms antipode_unique_and_reverses_products
#print axioms group_algebra_coproduct_counit_antipode_and_grouplikes
#print axioms antipode_antipode_of_comm_or_cocomm
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'antipode_unique_and_reverses_products' depends on axioms: [propext, Classical.choice, Quot.sound]
'group_algebra_coproduct_counit_antipode_and_grouplikes' depends on axioms: [propext, Classical.choice, Quot.sound]
'antipode_antipode_of_comm_or_cocomm' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: does S(x) = gx pass?** In `H = [...]` change `[0, 0, 0, -1]` to `[0, 0, 0, 1]`. The H4 line prints axioms failing 1 and order of S 2; the assert stops the run.
> - **Guess first: the order of $`H_4`$'s antipode over $`\mathbb{F}_3`$.** In the last "what breaks" line change `order(H, 2)` to `order(H, 3)`. It prints 4: only characteristic 2 kills the sign (the label still reads F_2).
> - **Guess first: characters of $`\mathbb{Z}/3`$ over $`\mathbb{F}_{13}`$.** In the `k^(Z/3)` print line change `Z3(5)` and `roots(5, 3)` to `Z3(13)` and `roots(13, 3)`. It prints 3 cube roots of 1 and 3 group-likes, since 3 divides 13 − 1 = 12 (the label still reads F_5; the assert still tests $`\mathbb{F}_5`$ and passes).
> - **Guess first: the antipode's order on $`\mathbb{Q}[\mathbb{Z}/3]`$.** Replace `group([0, 1], add2, ['1', 'g'])` by `group([0, 1, 2], lambda a, b: (a + b) % 3, ['1', 'g', 'g2'])`. It prints S(g) = g2 and order 2, as Step 5 predicts; the run stops later at the sign module.

---

## The usual mistake

> [!warning]
> **Treating the antipode as an algebra map.** It reverses products, $`S(ab) = S(b)S(a)`$, as $`(ab)^{-1} = b^{-1}a^{-1}`$ does. Commutative examples hide the difference. In $`H_4`$, $`S(g)S(x) = -x`$ while $`S(x)S(g) = x`$, and with the wrong one the antipode sum at gx comes out at $`2gx`$ instead of 0.
>
> Smaller traps:
> - **Assuming $`S^2 = \mathrm{id}`$.** True for $`k[G]`$, $`k^G`$ and every commutative or cocommutative Hopf algebra; false for $`H_4`$, where $`S^2(x) = -x`$.
> - **Mixing up the two coproducts.** On $`k[G]`$ a basis element splits as $`g \otimes g`$; on $`k^G`$ it splits over all factorisations, $`\sum_{yz = x} \delta_y \otimes \delta_z`$.
> - **Expecting $`k^G`$ to have |G| group-likes.** Its group-likes are characters, and they depend on the field: $`k^{\mathbb{Z}/3}`$ has 3 over $`\mathbb{F}_7`$ and only 1 over $`\mathbb{F}_5`$.

---

## Where you meet it in real life

- **Quantum mechanics.** The parity of a two-particle state is the product of the parities, by $`g \mapsto g \otimes g`$. Its angular momentum is the sum, by the derivation rule of the next card.
- **Fermions and bosons.** A super vector space, with even (boson) and odd (fermion) parts, is a module over $`k^{\mathbb{Z}/2}`$, and odd ⊗ odd is even.
- **Discrete Fourier transform.** For a finite abelian group G, $`\mathbb{C}[G]`$ is isomorphic as a Hopf algebra to the functions on G's group of characters. The isomorphism is the discrete Fourier transform of signal processing.
- **Knot invariants.** The quantum group $`U_q(\mathfrak{sl}_2)`$, a Hopf algebra whose antipode has infinite order when q is not a root of 1, gives the Jones polynomial of a knot ([The quantum group U_q(sl_2)](11-quantum-group-uq-sl2.md)).

> **Say it back**
> A Hopf algebra is an algebra with three more maps: a coproduct that splits an element into pairs, a counit that reads off a number, and an antipode that inverts. They let the algebra act on tensor products, on the trivial module and on duals. For a group algebra they are $`g \mapsto g \otimes g`$, $`g \mapsto 1`$ and $`g \mapsto g^{-1}`$; for the functions on a finite group they are the transposes, so the group law appears read backwards. The antipode is the convolution inverse of the identity, so it is unique, and it reverses products. It squares to the identity when the algebra is commutative or cocommutative; Sweedler's $`H_4`$ is neither, and its antipode has order 4.

---

## What this builds on

- [Group schemes](../11-Algebraic%20Groups/02-group-schemes-and-the-functor-of-points.md): the three structure maps of $`\mathbb{G}_a`$, $`\mathbb{G}_m`$ and $`\mu_n`$, here made into axioms; a commutative Hopf algebra is an affine group scheme.
- [Modules over a noncommutative ring](../12-Noncommutative%20Rings/01-bimodules-and-tensor-products-over-noncommutative-rings.md): modules over an algebra, and why two of them have no tensor product without extra structure.
- [Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md): the split of a group algebra into matrix rings, the algebra side of $`k[G]`$.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): the space $`H \otimes H`$ in which the coproduct lands.
- [Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md): the transpose that turns $`k[G]`$ into $`k^G`$.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): the modules of $`k[G]`$, with their tensor products and duals.

---

## Where this goes next

- [Universal enveloping algebras](08-universal-enveloping-algebras-and-primitive-elements.md): the next card; elements with the derivation rule $`x \otimes 1 + 1 \otimes x`$, which give the Hopf algebra of a Lie algebra.
- [Modules, comodules and integrals](09-modules-comodules-and-integrals-of-hopf-algebras.md): the proofs of the tensor and dual formulas, comodules, and the integral that generalises averaging over a group.
- [The quantum group U_q(sl_2)](11-quantum-group-uq-sl2.md): a Hopf algebra built like $`H_4`$, with group-likes and twisted elements, whose antipode has infinite order.
- [Quasitriangular Hopf algebras](12-quasitriangular-hopf-algebras-and-the-drinfeld-double.md): when $`V \otimes W`$ and $`W \otimes V`$ are isomorphic modules for a noncocommutative H.
- [Braided monoidal categories](../../24-Computability%20and%20complexity/08-Categories%20in%20Depth/05-braided-monoidal-categories-and-yang-baxter.md): the category language for "modules can be tensored, and the factors swapped".
- [Duals in a monoidal category](../../24-Computability%20and%20complexity/08-Categories%20in%20Depth/06-duals-and-traces-in-monoidal-categories.md): the category language for "modules can be dualised", which the antipode provides.

The question this card leaves open: when the swap $`v \otimes w \mapsto w \otimes v`$ is not a module map, what extra structure on H still makes $`V \otimes W`$ and $`W \otimes V`$ isomorphic?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Kassel, [*Quantum Groups*](https://doi.org/10.1007/978-1-4612-0783-2) (Springer, Graduate Texts in Mathematics 155, 1995): chapter III on coalgebras, bialgebras, Hopf algebras, convolution and the antipode's properties.
- Montgomery, [*Hopf Algebras and Their Actions on Rings*](https://doi.org/10.1090/cbms/082) (AMS, CBMS Regional Conference Series 82, 1993): chapter 1, the definitions with $`k[G]`$, $`k^G`$ and Sweedler's 4-dimensional example.
- Radford, [*Hopf Algebras*](https://doi.org/10.1142/8055) (World Scientific, 2011): a full textbook treatment, including group-like elements and the Taft algebras.
- Radford, [The order of the antipode of a finite dimensional Hopf algebra is finite](https://doi.org/10.2307/2373888), Amer. J. Math. 98 (1976) 333–355: the antipode has finite order in finite dimension.
- Taft, [The order of the antipode of finite-dimensional Hopf algebra](https://doi.org/10.1073/pnas.68.11.2631), Proc. Natl. Acad. Sci. USA 68 (1971) 2631–2633: Hopf algebras of dimension $`n^2`$ with antipode of order 2n.
