# Graded and filtered rings: split a noncommutative ring by degree, or by a growing chain of pieces, and the associated graded ring passes back being a domain and being Noetherian

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Graded and filtered rings

---

## General Overview

Take the Weyl algebra $`A_1`$ over the rationals: the machines built from x (multiply by x) and d (differentiate), with the one rule $`d x = x d + 1`$ ([The Weyl algebra](02-weyl-algebras-and-differential-operators.md)). Its members are sums of $`x^i d^j`$. Give x and d each a "size" of 1, so $`x^i d^j`$ has size $`i + j`$.

Collect everything of size at most 10. That is a box holding the 66 monomials $`x^i d^j`$ with $`i + j \le 10`$. The boxes grow, 1, 3, 6, 10, ..., and multiplying something from box 4 by something from box 6 lands in box 10. The rule $`d x = x d + 1`$ does not break this: the extra 1 is *smaller*, not bigger.

Now look only at the top layer of each product. $`d x^3 = x^3 d + 3x^2`$: the top layer is $`x^3 d`$, exactly what commuting letters would give, and the correction $`3x^2`$ sits 2 sizes lower. So on top layers, x and d commute. The ring of top layers is the ordinary polynomial ring $`\mathbb{Q}[x, y]`$, with y standing for d. That ring is a domain (no two nonzero members multiply to 0) and Noetherian (every growing chain of ideals stops). Both facts climb back up to $`A_1`$. So does its growth: the boxes grow like $`n^2/2`$, which is what Gelfand-Kirillov dimension 2 means (the power of n in the growth of the boxes).

**A filtration splits a ring into a growing chain of pieces whose products add their indices; the associated graded ring keeps only the top layer of each product; and when that simpler ring is a domain or left Noetherian, so is the original, which is how the Weyl algebra becomes a Noetherian domain of Gelfand-Kirillov dimension 2.**

**What kind of fact this is:** definitions (graded ring and module, filtration, associated graded ring, Rees ring, Hilbert series) and two theorems, proved on this card in Why it works: gr R a domain gives R a domain, and gr R left Noetherian gives R left Noetherian, for filtrations indexed by 0, 1, 2, .... The structure theorems for Artin-Schelter regular algebras are stated with their source.

### The picture: the boxes and their layers

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Weyl algebra A_1: size of each box and of its top layer"
    x-axis "n, the largest size i + j allowed" [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    y-axis "dimension over Q (a count)" 0 --> 70
    bar [1, 3, 6, 10, 15, 21, 28, 36, 45, 55, 66]
    line [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
```

Orange bars: $`\dim F_n`$, the number of monomials $`x^i d^j`$ with $`i + j \le n`$, ending at 66. Green line: $`\dim \mathrm{gr}_n`$, the new monomials of size exactly n, which is $`n + 1`$, ending at 11. Both checks print every point.

---

## The formula

Notation in use. $`\mathbb{Q}`$ is the field of rationals, and every ring here is a $`\mathbb{Q}`$-algebra (a ring that is also a vector space over $`\mathbb{Q}`$). A ring R has a 1 and need not be commutative. A left ideal absorbs multiplication on the left; **left Noetherian** means every growing chain of left ideals stops ([Noetherian rings without commutativity](../12-Noncommutative%20Rings/11-noetherian-rings-and-hopkins-levitzki.md)). A **domain** is a ring where $`ab = 0`$ forces $`a = 0`$ or $`b = 0`$. Commutative graded rings and their Hilbert functions were met in [Proj](../06-Schemes%20and%20Modern%20Language/10-proj-of-a-graded-ring.md) and [Degree](../02-Affine%20and%20Projective%20Varieties/09-degree-and-the-hilbert-polynomial.md); here the ring may be noncommutative.

New on this card.

- A **G-graded ring**, for a group G, is a ring split as a direct sum of pieces $`R_g`$, one for each g in G, with $`R_g R_h \subseteq R_{gh}`$. An element of one piece is **homogeneous**. A **graded module** M splits the same way, with $`R_g M_h \subseteq M_{gh}`$.
- A **filtration** is a chain of subspaces $`F_0 \subseteq F_1 \subseteq F_2 \subseteq \cdots`$ with $`1 \in F_0`$ and $`F_i F_j \subseteq F_{i+j}`$. It is **exhaustive** when the union is all of R. Set $`F_{-1} = 0`$; then the filtration is automatically **separated** (going down, the boxes shrink to 0, so every nonzero element has a least box).
- The **degree** of a nonzero a is the least n with $`a \in F_n`$, and its **principal symbol** $`\sigma(a)`$ is its class in $`F_n / F_{n-1}`$: the top layer of a.

The associated graded ring, with its multiplication:

```math
\mathrm{gr}\, R = \bigoplus_{n \ge 0} F_n / F_{n-1}, \qquad (a + F_{i-1})(b + F_{j-1}) = ab + F_{i+j-1} \quad (a \in F_i,\ b \in F_j)
```

**Read it aloud:** gr R is the direct sum of the layers, each box modulo the box before it, and two layers multiply by multiplying representatives and keeping only the top layer of the product.

The Rees ring, with a new letter t that commutes with everything:

```math
\widetilde{R} = \bigoplus_{n \ge 0} F_n\, t^n \subseteq R[t], \qquad \widetilde{R}/(t - 1) \cong R, \qquad \widetilde{R}/(t) \cong \mathrm{gr}\, R
```

**Read it aloud:** the Rees ring tags each element of box n with $`t^n`$; setting t to 1 gives back the ring, and setting t to 0 gives the associated graded ring.

For a graded algebra $`A = \bigoplus_{n \ge 0} A_n`$ that is **connected** ($`A_0 = \mathbb{Q}`$) with finite-dimensional pieces, the **Hilbert series** records the piece sizes, with t now only a counting letter:

```math
H_A(t) = \sum_{n \ge 0} (\dim A_n)\, t^n, \qquad H_{\mathbb{Q}[x,y]}(t) = \frac{1}{(1-t)^2}, \qquad \sum_{n \ge 0} (\dim F_n)\, t^n = \frac{H_{\mathrm{gr}\, R}(t)}{1-t}
```

For $`A_1`$ with x and d in size 1, this is the **Bernstein filtration**: $`\dim F_n = (n+1)(n+2)/2`$, which is 66 at n = 10, the coefficient of $`t^{10}`$ in $`1/(1-t)^3`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A_1`$; x, d | the Weyl algebra; multiply by x, differentiate | $`dx - xd = 1`$ | — |
| $`G`$; $`R_g`$, $`M_g`$ | a grading group; the piece of degree g of the ring, of a graded module M | $`\mathbb{Z}`$, with x in degree 1 and d in degree −1 | — |
| $`n`$; $`F_n`$ | a size; the box of elements of size at most n | $`F_{10}`$, 66 monomials | the box grows like $`n^2/2`$ |
| $`\mathrm{gr}\, R`$, $`\mathrm{gr}_n`$ | the associated graded ring; its layer of size n | $`\mathbb{Q}[x, y]`$; 11 monomials at n = 10 | the layer grows like n |
| $`\sigma(a)`$, $`\deg a`$; $`y`$ | the top layer of a; its size; the symbol $`\sigma(d)`$ | $`\sigma(d x^3) = x^3 y`$, size 4 | — |
| $`s`$; $`V^n`$ | the variable the operators act on; the span of words of length at most n in 1, x, d | operators on $`\mathbb{Q}[s]`$; $`V^{10} = F_{10}`$, 66 | — |
| $`\widetilde{R}`$, $`t`$ | the Rees ring; its tagging letter | $`d x^3 = x^3 d + 3t^2 x^2`$ in $`\widetilde{A_1}`$ | t = 1 gives $`A_1`$, t = 0 gives $`\mathbb{Q}[x, y]`$ |
| $`H_A(t)`$ | the Hilbert series of a connected graded algebra; here t is only a counting letter, not the Rees ring's t | $`1/(1-t)^2`$ for $`\mathbb{Q}[x, y]`$ and the quantum plane | — |
| $`\mathbb{Q}_q[x, y]`$, $`q`$ | the quantum plane; its twist in $`yx = qxy`$ | $`q = 2`$ in the code | no change to the sizes |
| $`\theta`$; $`U(\mathfrak{g})`$ | the Euler operator $`xd`$; the enveloping algebra of a Lie algebra $`\mathfrak{g}`$ | $`\theta m - m \theta = (i - j) m`$ for $`m = x^i d^j`$ | — |
| $`L`$; $`I`$, $`J`$ | the left ideal $`A_1 x + A_1 d`$; any left ideals | L is all of $`A_1`$, since $`dx - xd = 1`$ | — |

### When it holds

- **Products add sizes.** Without $`F_i F_j \subseteq F_{i+j}`$, the top layer of a product is not defined and gr R has no multiplication.
- **The index starts at 0, with $`F_{-1} = 0`$.** Index by all integers and take $`F_n = R`$ for every n: every layer is 0, so gr R is the zero ring, which is Noetherian, whatever R is. Both proofs below run an induction downward in size that needs a floor.
- **Exhaustive.** If the boxes miss part of R, gr R says nothing about the missing part.
- **One direction only.** gr R a domain gives R a domain, not the reverse in general: $`\mathbb{Q}[x, y]/(y - x^2)`$ is a domain, but its gr by total degree has $`\sigma(x)^2 = 0`$ (Worked numbers).
- **Gradings need homogeneous relations.** The quantum plane's rule $`yx = qxy`$ has both sides of size 2, so total degree is a grading. The Weyl rule $`dx - xd = 1`$ mixes sizes 2 and 0, so total degree is only a filtration.

---

## Why it works

### Step 0: the top layer of a product is the product of the top layers

The idea behind every result here is one line. If a has size i and b has size j, then ab lies in box $`i + j`$, and its top layer is $`\sigma(a)\sigma(b)`$ computed in gr R. So questions about products in R reduce to questions about products in gr R, a simpler ring, as long as the simpler product is not 0.

### Step 1: gradings, by a group

The Weyl algebra has a true grading, not by size, but by the group $`\mathbb{Z}`$: put x in degree 1 and d in degree −1. Then $`x^i d^j`$ has degree $`i - j`$, and the rule $`dx = xd + 1`$ has degree 0 on both sides. The code checks that every product of two monomials with $`i + j \le 5`$ is homogeneous for this degree.

The degree is an eigenvalue. With $`\theta = xd`$, the **Euler operator**, $`\theta m - m\theta = (i - j) m`$ for every monomial $`m = x^i d^j`$; the code checks all monomials with $`i + j \le 5`$. So the piece of degree g is exactly where "commutator with θ" acts as multiplication by g. The degree-0 piece is spanned by the $`x^i d^i`$, which are polynomials in θ.

The polynomials $`\mathbb{Q}[s]`$ form a graded module over this grading: $`s^m`$ sits in degree m, x raises it by 1 and d lowers it by 1.

Other groups occur too: the group ring $`\mathbb{Q}[G]`$ has the element g as its piece of degree g, and crossed products are G-graded rings with a unit in each piece ([Skew group rings and crossed products](03-skew-group-rings-and-crossed-products.md)).

### Step 2: the Bernstein filtration and gr A_1 = Q[x, y]

Let $`F_n`$ be spanned by the $`x^i d^j`$ with $`i + j \le n`$. These monomials are a basis of $`A_1`$ ([The Weyl algebra](02-weyl-algebras-and-differential-operators.md)), so $`\dim F_n`$ counts pairs with $`i + j \le n`$: $`(n+1)(n+2)/2`$.

Products add sizes because of the reordering rule. Pushing $`d^j`$ past $`x^c`$ gives

```math
d^j x^c = \sum_{k \ge 0} k! \binom{j}{k} \binom{c}{k}\, x^{c-k} d^{j-k}
```

whose k-th term has size $`c + j - 2k`$. Only $`k = 0`$ keeps the full size, and its coefficient is 1. So the top layer of $`x^a d^b \cdot x^c d^e`$ is $`x^{a+c} d^{b+e}`$, the commuting product, and every commutator drops at least 2 sizes. In gr, $`\sigma(d)\sigma(x) - \sigma(x)\sigma(d)`$ is the image of 1 in layer 2, which is 0.

The map $`\sigma(x^i d^j) \mapsto x^i y^j`$ is then an isomorphism of $`\mathrm{gr}\, A_1`$ with $`\mathbb{Q}[x, y]`$: it matches bases, layer by layer, and respects products. The code checks the top layers on all 441 pairs of monomials with $`i + j \le 5`$.

The **order filtration** counts only the d's: $`F_n = \sum_{j \le n} \mathbb{Q}[x]\, d^j`$. Its gr is also $`\mathbb{Q}[x, y]`$, and $`\sigma(P)`$ is the principal symbol of a differential operator P. Its boxes are infinite-dimensional, so it cannot count growth.

### Step 3: gr R a domain gives R a domain

Take nonzero a of size i and b of size j. Their symbols are nonzero in gr R. If gr R is a domain, $`\sigma(a)\sigma(b) \neq 0`$ in layer $`i + j`$. By Step 0, that is the top layer of ab, so ab is not in $`F_{i+j-1}`$, and in particular $`ab \ne 0`$. As a bonus, sizes add exactly: $`\deg(ab) = \deg a + \deg b`$.

For $`A_1`$ the code tests this on 200 random pairs of elements of size at most 4, from a SplitMix64 generator with seed 2026: in every pair, sizes add and the top layer of ab equals the commuting product of the top layers.

### Step 4: gr R left Noetherian gives R left Noetherian

For a left ideal I, let $`\mathrm{gr}\, I`$ collect the top layers of the members of I:

```math
\mathrm{gr}\, I = \bigoplus_{n \ge 0} \big( (I \cap F_n) + F_{n-1} \big) / F_{n-1}
```

It is a graded left ideal of gr R. The proof has three moves.

1. **Comparison.** If $`I \subseteq J`$ are left ideals with $`\mathrm{gr}\, I = \mathrm{gr}\, J`$, then $`I = J`$.
2. **Chains.** A growing chain $`I_1 \subseteq I_2 \subseteq \cdots`$ in R gives a growing chain $`\mathrm{gr}\, I_1 \subseteq \mathrm{gr}\, I_2 \subseteq \cdots`$ in gr R.
3. **Stop.** In gr R that chain stops, so by the comparison the chain in R stops at the same place.

<details>
<summary>Detailed proof of the comparison, by induction on size</summary>

Suppose $`I \subseteq J`$ and $`\mathrm{gr}\, I = \mathrm{gr}\, J`$. Show that every b in J of size n lies in I, by induction on n.

For $`n = -1`$, b is in $`F_{-1} = 0`$, so $`b = 0 \in I`$. This is where the floor $`F_{-1} = 0`$ is used.

For size n, $`\sigma(b)`$ lies in layer n of $`\mathrm{gr}\, J = \mathrm{gr}\, I`$, so some a in $`I \cap F_n`$ has the same top layer:

$`\displaystyle b - a \in F_{n-1}`$

Now $`b - a`$ is in J, because $`a \in I \subseteq J`$, and it has size at most $`n - 1`$. By induction $`b - a \in I`$, so $`b = a + (b - a) \in I`$.

For the chains: the layers grow with the ideals, so $`\mathrm{gr}\, I_k \subseteq \mathrm{gr}\, I_{k+1}`$. If gr R is left Noetherian, there is an N with $`\mathrm{gr}\, I_N = \mathrm{gr}\, I_k`$ for all $`k \ge N`$. The comparison, applied to $`I_N \subseteq I_k`$, gives $`I_N = I_k`$.

</details>

The same induction shows that lifts of homogeneous generators of gr I generate I. They must be generators of gr I itself, not the top layers of some generators of I. The left ideal $`L = A_1 x + A_1 d`$ shows why: the top layers of its generators are x and y, but $`dx - xd = 1`$ is in L, so gr L is everything.

For $`A_1`$: $`\mathbb{Q}[x, y]`$ is a domain and Noetherian (Hilbert's basis theorem), so $`A_1`$ is a left and right Noetherian domain.

### Step 5: the Rees ring joins R to gr R

The Rees ring of $`A_1`$ has the tagged letters $`xt`$ and $`dt`$ in degree 1; write them x and d again. Their rule becomes $`dx - xd = t^2`$, the **homogenised Weyl algebra**: every relation now has all terms in one degree, so it is a true $`\mathbb{N}`$-graded ring. Its degree-10 piece has the 66 monomials $`t^e x^i d^j`$ with $`e + i + j = 10`$, one for each element of the basis of $`F_{10}`$.

The family over t connects the two rings:

```mermaid
flowchart LR
    A["A_1<br/>d x^3 = x^3 d + 3 x^2"] -- "t = 1" --- R["Rees ring<br/>d x^3 = x^3 d + 3 t^2 x^2"]
    R -- "t = 0" --- G["gr A_1 = Q[x, y]<br/>d x^3 = x^3 d"]
```

At t = 1 the correction survives; at t = 0 it vanishes. The Rees ring is the standard way to move a property along this family, from the graded end, where it is easier, to the filtered end.

### Step 6: growth and Hilbert series

The boxes add up the layers: $`\dim F_n = \sum_{m \le n} \dim \mathrm{gr}_m`$, which is the statement $`\sum (\dim F_n) t^n = H_{\mathrm{gr}\, R}(t)/(1-t)`$. For $`A_1`$, the layers have $`n + 1`$ monomials, $`H_{\mathrm{gr}\, A_1}(t) = 1/(1-t)^2`$, and the boxes have $`(n+1)(n+2)/2`$, 66 at n = 10.

The Bernstein box $`F_n`$ is also the span of all words of length at most n in 1, x and d, the space $`V^n`$ of [Gelfand-Kirillov dimension](../12-Noncommutative%20Rings/13-gelfand-kirillov-dimension.md), as [The Weyl algebra](02-weyl-algebras-and-differential-operators.md) counted; here that count is read as a filtration. The code builds $`V^n`$ word by word and finds exactly $`\dim F_n`$. So $`A_1`$ grows like $`n^2/2`$ and has Gelfand-Kirillov dimension 2, the same as $`\mathbb{Q}[x, y]`$, although it is not commutative.

The **quantum plane** $`\mathbb{Q}_q[x, y] = \mathbb{Q}\langle x, y\rangle/(yx - qxy)`$, for a nonzero rational q, is already graded by total degree, since its rule is homogeneous. Its normal words are $`x^i y^j`$, one per pair, by the [Ore extensions](01-ore-extensions-and-skew-polynomial-rings.md) construction: it is the Ore extension $`\mathbb{Q}[x][y; x \mapsto qx]`$, with the letters' roles swapped from that card's $`xy = 2yx`$. So its degree-n piece has $`n + 1`$ elements and $`H(t) = 1/(1-t)^2`$, the same as $`\mathbb{Q}[x, y]`$. The code reduces every word of length up to 10 with $`q = 2`$, one swap at a time, and finds 1, 2, ..., 11 distinct normal words; the Ore extension construction shows they are independent.

### Step 7: almost commutative rings and noncommutative projective geometry

A filtered ring whose gr is commutative is **almost commutative**; with gr finitely generated, it is Noetherian by Step 4. The Weyl algebra is the first example. The next is the enveloping algebra $`U(\mathfrak{g})`$ of a Lie algebra $`\mathfrak{g}`$ (a vector space with a bracket modelled on $`ab - ba`$), filtered by word length: the Poincaré-Birkhoff-Witt theorem says its gr is a polynomial ring.

Stated with their sources: Artin and Schelter defined **regular** graded algebras, the noncommutative analogues of polynomial rings, and began the classification of those of global dimension 3 (global dimension is a homological measure of size: [Global dimension](08-global-dimension-of-rings.md)). In global dimension 2, generated in degree 1 and over an algebraically closed field, there are, up to a change of variables, only the quantum planes and the **Jordan plane** $`yx = xy + x^2`$, all with Hilbert series $`1/(1-t)^2`$.

Artin and Zhang then defined the **noncommutative projective scheme** of a graded ring: its graded modules with the finite-dimensional ones set aside, playing the role that [Proj](../06-Schemes%20and%20Modern%20Language/10-proj-of-a-graded-ring.md) plays for commutative graded rings. The quantum plane is a "noncommutative projective line" in this sense.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| Box $`F_{10}`$ of $`A_1`$ | pairs with $`i + j \le 10`$: $`11 \times 12 / 2`$ | 66 |
| Box $`F_9`$ | $`10 \times 11 / 2`$ | 55 |
| Layer 10 of gr $`A_1`$ | $`66 - 55`$ | 11 |
| $`d x^3`$ | $`(xd + 1)x^2 = x(xd + 1)x + x^2 = x^2(xd + 1) + 2x^2`$ | $`x^3 d + 3x^2`$ |
| Its top layer | the part of size 4 | $`x^3 d`$, the commuting product |
| The correction | $`3x^2`$ has size 2 | 2 sizes lower |
| Coefficient of $`t^{10}`$ in $`1/(1-t)^3`$ | $`\binom{12}{2}`$ | 66 |
| Quantum plane, degree 10 | normal words $`x^i y^{10-i}`$ | 11 |
| Answer | gr $`A_1 = \mathbb{Q}[x, y]`$ | **$`A_1`$ is a Noetherian domain; its boxes grow like $`n^2/2`$** |

The Weyl algebra has the size, the cancellation law and the chain condition of a polynomial ring in two letters, though $`dx \ne xd`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Treat total degree as a grading of $`A_1`$ | $`d x = x d + 1`$: two size-1 letters multiply to something with a size-0 part | the rule is not homogeneous; total degree is only a filtration |
| Read gr L off the top layers of the generators of $`L = A_1 x + A_1 d`$ | 65 instead of 66 inside $`F_{10}`$ | $`dx - xd = 1`$ is in L, so gr L contains the size-0 layer too |
| Expect the converse: R a domain, so gr R a domain | in $`\mathbb{Q}[x, y]/(y - x^2)`$, $`\deg(x \cdot x) = 1`$, not 2 | $`x^2 = y`$ has size 1, so $`\sigma(x)^2 = 0`$: gr is $`\mathbb{Q}[x, y]/(x^2)`$, with $`\dim F_{10} = 21`$ and layer 10 of size 2 |
| Count the quantum plane as free words | 1,024 in degree 10 instead of 11 | $`yx = qxy`$ identifies words up to a factor; only $`x^i y^j`$ remain |

---

## Code, from first principles, and it actually runs

The code stores an element of the Rees ring of $`A_1`$ as a table of coefficients of $`t^e x^i d^j`$ and multiplies by the reordering formula of Step 2. Setting t to 1 gives $`A_1`$, keeping only $`t^0`$ gives gr $`A_1`$. Ranks are found by exact row reduction modulo the prime 1,000,003; the coefficients are integers, so a full rank modulo the prime is a full rank over $`\mathbb{Q}`$. It takes **four independent roads**: products checked against operators acting on polynomials in s; the box $`F_n`$ built word by word against $`(n+1)(n+2)/2`$ and the series $`1/(1-t)^3`$; top layers of products against the commuting product, on all small pairs and 200 random ones; and quantum-plane words rewritten one swap at a time against $`1/(1-t)^2`$.

### Python

```python
# Graded and filtered rings -- the check behind the card.  Standard library only.
# Key (e, i, j) = t^e x^i d^j in the Rees ring of A_1, d x = x d + t^2: t = 1 gives A_1, t = 0
# gives gr A_1 = Q[x, y].  Roads: products against operators on polynomials; V^n word by word
# against 1/(1-t)^3; top parts against commuting products; quantum-plane rewriting vs 1/(1-t)^2.
from itertools import product
from math import comb, factorial
P = 1_000_003

def mul(a, b):                     # d^j x^c = sum_k k! C(j,k) C(c,k) t^2k x^(c-k) d^(j-k)
    out = {}
    for (e1, i1, j1), c1 in a.items():
        for (e2, i2, j2), c2 in b.items():
            for k in range(min(j1, i2) + 1):
                key = (e1 + e2 + 2 * k, i1 + i2 - k, j1 + j2 - k)
                out[key] = out.get(key, 0) + c1 * c2 * factorial(k) * comb(j1, k) * comb(i2, k)
    return {k: c for k, c in out.items() if c}

at1 = lambda a: {k: c for k in {(0, i, j) for _, i, j in a}                # t = 1: A_1 itself
                 if (c := sum(v for (_, i, j), v in a.items() if (0, i, j) == k))}
at0 = lambda a: {k: c for k, c in a.items() if k[0] == 0}        # t = 0: commuting product
amul = lambda a, b: at1(mul(a, b))
sub = lambda a, b: {k: c for k in a | b if (c := a.get(k, 0) - b.get(k, 0))}
deg = lambda a: max(i + j for _, i, j in a)
top = lambda a: {k: c for k, c in a.items() if k[1] + k[2] == deg(a)}
mono = lambda i, j: {(0, i, j): 1}
unit = lambda m: [0] * m + [1]
cum = lambda s: [sum(s[:n + 1]) for n in range(len(s))]          # times 1/(1 - t)
X, D, ONE, TH = mono(1, 0), mono(0, 1), mono(0, 0), mono(1, 1)   # TH = theta = x d
F10 = [(i, n - i) for n in range(11) for i in range(n + 1)]       # x^i d^j, i + j <= 10
low = F10[:21]                                                   # i + j <= 5

def fmt(a):
    ks = sorted(a, key=lambda k: (-(k[1] + k[2]), -k[1]))
    return " + ".join(" ".join(([str(a[k])] if a[k] != 1 else []) +
                               [f"{v}^{n}" if n > 1 else v for v, n in zip("txd", k) if n]) or "1" for k in ks)

def insert(basis, vec):            # echelon basis mod P; True if vec is new
    vec = {k: c % P for k, c in vec.items() if c % P}
    while vec:
        k = min(vec)
        if k not in basis:
            inv = pow(vec[k], P - 2, P)
            basis[k] = {kk: c * inv % P for kk, c in vec.items()}
            return True
        c = vec[k]
        for kk, b in basis[k].items():
            vec[kk] = (vec.get(kk, 0) - c * b) % P
        vec = {kk: v for kk, v in vec.items() if v}
    return False

def op(a, p):                      # x^i d^j acting on a polynomial in s: d = d/ds, x = times s
    out = [0] * 40
    for (_, i, j), c in a.items():
        for m, pm in enumerate(p):
            if pm and m >= j:
                out[m - j + i] += c * pm * factorial(m) // factorial(m - j)
    return out

# Road 1: the normal-form product agrees with composing operators on Q[s].
for a, b, m in product(low[:15], low[:15], range(9)):
    assert op(amul(mono(*a), mono(*b)), unit(m)) == op(mono(*a), op(mono(*b), unit(m)))
ind = {}
for a in F10:
    insert(ind, {(m, r): v for m in range(21) for r, v in enumerate(op(mono(*a), unit(m)))})
print(f"225 products checked as operators; x^i d^j with i + j <= 10 as operators: rank {len(ind)}")
assert len(ind) == 66
# Road 2: F_n = V^n, V = span(1, x, d), built word by word; against the series 1/(1-t)^3.
h3, basis, dims = cum(h2 := cum([1] * 11)), {(0, 0, 0): ONE}, []
print("n, dim F_n, dim gr_n, words of length <= n, coefficient of t^n in 1/(1-t)^3")
for n in range(11):
    if n:
        new = dict(basis)
        for v, g in product(list(basis.values()), (X, D)):
            insert(new, amul(v, g))
        basis = new
    assert all(i + j <= n for _, i, j in basis) and len(basis) == (n + 1) * (n + 2) // 2 == h3[n]
    dims.append(len(basis))
    assert dims[n] - (dims[n - 1] if n else 0) == h2[n]
    print(f"{n},{dims[n]},{dims[n] - (dims[n - 1] if n else 0)},{2 ** (n + 1) - 1},{h3[n]}")
# Road 3: the top part of a product is the commuting product, so gr A_1 = Q[x, y].
drop = 0
for a, b in product(low, low):
    ab, ba = amul(mono(*a), mono(*b)), amul(mono(*b), mono(*a))
    assert top(ab) == mono(a[0] + b[0], a[1] + b[1]) == top(ba)
    br = sub(ab, ba)
    assert not br or deg(br) <= sum(a) + sum(b) - 2
    assert all(i - j == a[0] - a[1] + b[0] - b[1] for _, i, j in ab)        # x: +1, d: -1
    drop += bool(br)
    assert sub(amul(TH, mono(*a)), amul(mono(*a), TH)) == ({(0, *a): a[0] - a[1]} if a[0] != a[1] else {})
print(f"pairs of x^i d^j with i + j <= 5: {len(low) ** 2}; top of product = commuting product "
      f"in all; noncommuting pairs {drop}, each commutator at least 2 degrees lower")
print("Euler grading: every product homogeneous for deg x = 1, deg d = -1; xd m - m xd = (i - j) m")
S = 2026
def rnd():                         # SplitMix64
    global S
    S = (S + 0x9E3779B97F4A7C15) % 2 ** 64
    z = (S ^ (S >> 30)) * 0xBF58476D1CE4E5B9 % 2 ** 64
    z = (z ^ (z >> 27)) * 0x94D049BB133111EB % 2 ** 64
    return z ^ (z >> 31)
pairs = [[{(0, *low[rnd() % 15]): rnd() % 11 - 5 or 1 for _ in range(4)} for _ in range(2)] for _ in range(200)]
ok = sum(deg(amul(a, b)) == deg(a) + deg(b) and top(amul(a, b)) == at0(mul(top(a), top(b))) for a, b in pairs)
print(f"200 random pairs a, b of degree <= 4: deg ab = deg a + deg b and top(ab) = top(a) top(b) in {ok}")
assert ok == 200
# The Rees ring: graded by e + i + j; t = 1 gives A_1 and t = 0 gives Q[x, y].
r = mul(D, mono(3, 0))
assert r == {(0, 3, 1): 1, (2, 2, 0): 3} and at1(r) == amul(D, mono(3, 0))
print(f"Rees: d x^3 = {fmt(r)}; at t = 1: {fmt(at1(r))}; at t = 0: {fmt(at0(r))}")
assert (rees10 := sum(1 for e in range(11) for i in range(11 - e))) == dims[10]
print(f"Rees ring, degree 10: {rees10} monomials t^e x^i d^j with e + i + j = 10, = dim F_10")
# A left ideal is not read off its generators: L = A_1 x + A_1 d contains d x - x d = 1.
L = {}
for a, g in product(F10[:55], (X, D)):                              # a of degree <= 9
    insert(L, amul(mono(*a), g))
sym = sum(1 for i, j in F10 if i + j >= 1)                          # (x, y): no constant
print(f"L = A_1 x + A_1 d inside F_10: dim {len(L)}; ideal (x, y) of the symbols: dim {sym}")
assert len(L) == 66 and sub(amul(D, X), amul(X, D)) == ONE
# The converse fails: R = Q[x, y]/(y - x^2) is a domain, but in gr, x times x is 0.
dg = lambda m: min(i + j for i in range(m + 1) for j in range(m + 1) if i + 2 * j == m)
F = [sum(1 for m in range(23) if dg(m) <= n) for n in (9, 10)]
print(f"Q[x,y]/(y - x^2): deg x = {dg(1)}, deg x*x = {dg(2)}; dim F_10 = {F[1]}, dim gr_10 = {F[1] - F[0]}")
assert [dg(m) for m in range(9)] == [(m + 1) // 2 for m in range(9)] and F == [19, 21]
# Quantum plane, y x = q x y with q = 2: rewrite every word one swap at a time.
hq = []
for n in range(11):
    seen = set()
    for w in map("".join, product("xy", repeat=n)):
        nf, c = w, 1
        while "yx" in nf:
            nf, c = nf.replace("yx", "xy", 1), c * 2
        inv = sum(1 for a in range(n) for b in range(a + 1, n) if w[a] + w[b] == "yx")
        assert c == 2 ** inv and nf == "x" * w.count("x") + "y" * w.count("y")
        seen.add(nf)
    hq.append(len(seen))
print("quantum plane, dim of degree n: " + ",".join(map(str, hq)) + "; 1/(1-t)^2: " + ",".join(map(str, h2)))
assert hq == h2
print(f"mistake, total degree as a grading of A_1: d x = {fmt(amul(D, X))}, a degree-0 part")
print(f"mistake, symbols of the generators of L: {sym} instead of {len(L)}")
print(f"mistake, expect the converse: deg x*x = {dg(2)} in Q[x,y]/(y - x^2), not 2")
print(f"mistake, quantum plane counted as free: {2 ** 10} words of degree 10 instead of {hq[10]}")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
225 products checked as operators; x^i d^j with i + j <= 10 as operators: rank 66
n, dim F_n, dim gr_n, words of length <= n, coefficient of t^n in 1/(1-t)^3
0,1,1,1,1
1,3,2,3,3
2,6,3,7,6
3,10,4,15,10
4,15,5,31,15
5,21,6,63,21
6,28,7,127,28
7,36,8,255,36
8,45,9,511,45
9,55,10,1023,55
10,66,11,2047,66
pairs of x^i d^j with i + j <= 5: 441; top of product = commuting product in all; noncommuting pairs 338, each commutator at least 2 degrees lower
Euler grading: every product homogeneous for deg x = 1, deg d = -1; xd m - m xd = (i - j) m
200 random pairs a, b of degree <= 4: deg ab = deg a + deg b and top(ab) = top(a) top(b) in 200
Rees: d x^3 = x^3 d + 3 t^2 x^2; at t = 1: x^3 d + 3 x^2; at t = 0: x^3 d
Rees ring, degree 10: 66 monomials t^e x^i d^j with e + i + j = 10, = dim F_10
L = A_1 x + A_1 d inside F_10: dim 66; ideal (x, y) of the symbols: dim 65
Q[x,y]/(y - x^2): deg x = 1, deg x*x = 1; dim F_10 = 21, dim gr_10 = 2
quantum plane, dim of degree n: 1,2,3,4,5,6,7,8,9,10,11; 1/(1-t)^2: 1,2,3,4,5,6,7,8,9,10,11
mistake, total degree as a grading of A_1: d x = x d + 1, a degree-0 part
mistake, symbols of the generators of L: 65 instead of 66
mistake, expect the converse: deg x*x = 1 in Q[x,y]/(y - x^2), not 2
mistake, quantum plane counted as free: 1024 words of degree 10 instead of 11
ALL CHECKS PASS
```

### Rust

```rust
// Graded and filtered rings -- the check behind the card.  std only, no crates.
// Key (e, i, j) = t^e x^i d^j in the Rees ring of A_1, d x = x d + t^2: t = 1 gives A_1, t = 0
// gives gr A_1 = Q[x, y].  Roads: products against operators on polynomials; V^n word by word
// against 1/(1-t)^3; top parts against commuting products; quantum-plane rewriting vs 1/(1-t)^2.
use std::collections::{BTreeMap, BTreeSet};
type K = (i64, i64, i64);
type El = BTreeMap<K, i128>;
type Basis = BTreeMap<K, El>;
const P: i128 = 1_000_003;

fn fact(n: i64) -> i128 { (1..=n as i128).product() }
fn comb(n: i64, k: i64) -> i128 { fact(n) / (fact(k) * fact(n - k)) }
fn clean(m: El) -> El { m.into_iter().filter(|(_, c)| *c != 0).collect() }
fn mul(a: &El, b: &El) -> El {      // d^j x^c = sum_k k! C(j,k) C(c,k) t^2k x^(c-k) d^(j-k)
    let mut out = El::new();
    for (&(e1, i1, j1), c1) in a { for (&(e2, i2, j2), c2) in b {
        for k in 0..=j1.min(i2) {
            *out.entry((e1 + e2 + 2 * k, i1 + i2 - k, j1 + j2 - k)).or_insert(0) +=
                c1 * c2 * fact(k) * comb(j1, k) * comb(i2, k);
        } } }
    clean(out)
}
fn at1(a: &El) -> El {               // t = 1: A_1 itself
    let mut out = El::new(); for (&(_, i, j), c) in a { *out.entry((0, i, j)).or_insert(0) += c; } clean(out) }
fn at0(a: &El) -> El { a.iter().filter(|(k, _)| k.0 == 0).map(|(k, c)| (*k, *c)).collect() }
fn amul(a: &El, b: &El) -> El { at1(&mul(a, b)) }
fn sub(a: &El, b: &El) -> El {
    let mut out = a.clone(); for (k, c) in b { *out.entry(*k).or_insert(0) -= c; } clean(out) }
fn deg(a: &El) -> i64 { a.keys().map(|k| k.1 + k.2).max().unwrap() }
fn top(a: &El) -> El { let d = deg(a); a.iter().filter(|(k, _)| k.1 + k.2 == d).map(|(k, c)| (*k, *c)).collect() }
fn mono(i: i64, j: i64) -> El { El::from([((0, i, j), 1)]) }
fn cum(s: &[i64]) -> Vec<i64> { (0..s.len()).map(|n| s[..=n].iter().sum()).collect() }
fn fmt(a: &El) -> String {
    let mut ks: Vec<K> = a.keys().cloned().collect();
    ks.sort_by_key(|k| (-(k.1 + k.2), -k.1));
    ks.iter().map(|k| {
        let mut p: Vec<String> = if a[k] != 1 { vec![a[k].to_string()] } else { vec![] };
        p.extend([("t", k.0), ("x", k.1), ("d", k.2)].iter().filter(|v| v.1 > 0)
            .map(|&(v, n)| if n > 1 { format!("{}^{}", v, n) } else { v.to_string() }));
        if p.is_empty() { "1".to_string() } else { p.join(" ") }
    }).collect::<Vec<_>>().join(" + ")
}
fn pw(b: i128, e: i128) -> i128 { if e == 0 { 1 } else { let h = pw(b * b % P, e / 2); if e % 2 == 1 { h * b % P } else { h } } }
fn insert(basis: &mut Basis, v: &El) -> bool {   // echelon basis mod P; true if v is new
    let mut vec: El = clean(v.iter().map(|(k, c)| (*k, c.rem_euclid(P))).collect());
    while let Some((&k, &c)) = vec.iter().next() {
        let Some(b) = basis.get(&k) else {
            let inv = pw(c, P - 2);
            basis.insert(k, vec.iter().map(|(kk, x)| (*kk, x * inv % P)).collect());
            return true;
        };
        for (kk, x) in b { let e = vec.entry(*kk).or_insert(0); *e = (*e - c * x).rem_euclid(P); }
        vec = clean(vec);
    }
    false
}
fn op(a: &El, p: &[i128]) -> Vec<i128> {        // x^i d^j on a polynomial in s: d = d/ds, x = times s
    let mut out = vec![0i128; 40];
    for (&(_, i, j), c) in a { for (m, pm) in p.iter().enumerate().map(|(m, pm)| (m as i64, pm)) {
        if *pm != 0 && m >= j { out[(m - j + i) as usize] += c * pm * fact(m) / fact(m - j); } } }
    out
}
fn unit(m: usize) -> Vec<i128> { let mut u = vec![0i128; m + 1]; u[m] = 1; u }
fn join<T: ToString>(v: &[T]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(",") }
fn main() {
    let (x, d, one, th) = (mono(1, 0), mono(0, 1), mono(0, 0), mono(1, 1));
    let f10: Vec<(i64, i64)> = (0..11).flat_map(|n| (0..=n).map(move |i| (i, n - i))).collect();
    let low = &f10[..21];
    let m = |a: (i64, i64)| mono(a.0, a.1);
    // Road 1: the normal-form product agrees with composing operators on Q[s].
    for (&a, &b, s) in low[..15].iter().flat_map(|a| low[..15].iter().flat_map(move |b| (0..9).map(move |s| (a, b, s)))) {
        assert_eq!(op(&amul(&m(a), &m(b)), &unit(s)), op(&m(a), &op(&m(b), &unit(s)))); }
    let mut ind = Basis::new();
    for &a in &f10 {
        let v: El = (0..21).flat_map(|s| op(&m(a), &unit(s)).into_iter().enumerate().map(move |(r, c)| ((s as i64, r as i64, 0), c))).collect();
        insert(&mut ind, &v);
    }
    println!("225 products checked as operators; x^i d^j with i + j <= 10 as operators: rank {}", ind.len());
    assert_eq!(ind.len(), 66);
    // Road 2: F_n = V^n, V = span(1, x, d), built word by word; against the series 1/(1-t)^3.
    let (h2, mut dims) = (cum(&[1; 11]), Vec::<i64>::new());
    let h3 = cum(&h2);
    let mut basis = Basis::from([((0, 0, 0), one.clone())]);
    println!("n, dim F_n, dim gr_n, words of length <= n, coefficient of t^n in 1/(1-t)^3");
    for n in 0..11i64 {
        if n > 0 {
            let mut new = basis.clone();
            for v in basis.values() { for g in [&x, &d] { insert(&mut new, &amul(v, g)); } }
            basis = new;
        }
        assert!(basis.keys().all(|k| k.1 + k.2 <= n) && basis.len() as i64 == (n + 1) * (n + 2) / 2 && basis.len() as i64 == h3[n as usize]);
        dims.push(basis.len() as i64);
        let gr = dims[n as usize] - if n > 0 { dims[n as usize - 1] } else { 0 };
        assert_eq!(gr, h2[n as usize]);
        println!("{},{},{},{},{}", n, dims[n as usize], gr, (1i64 << (n + 1)) - 1, h3[n as usize]);
    }
    // Road 3: the top part of a product is the commuting product, so gr A_1 = Q[x, y].
    let mut drop = 0;
    for &a in low { for &b in low {
        let (ab, ba) = (amul(&m(a), &m(b)), amul(&m(b), &m(a)));
        assert!(top(&ab) == mono(a.0 + b.0, a.1 + b.1) && top(&ba) == top(&ab));
        let br = sub(&ab, &ba);
        assert!(br.is_empty() || deg(&br) <= a.0 + a.1 + b.0 + b.1 - 2);
        assert!(ab.keys().all(|k| k.1 - k.2 == a.0 - a.1 + b.0 - b.1));      // x: +1, d: -1
        if !br.is_empty() { drop += 1; }
        assert_eq!(sub(&amul(&th, &m(a)), &amul(&m(a), &th)), clean(El::from([((0, a.0, a.1), (a.0 - a.1) as i128)])));
    } }
    println!("pairs of x^i d^j with i + j <= 5: {}; top of product = commuting product in all; noncommuting pairs {}, each commutator at least 2 degrees lower", low.len() * low.len(), drop);
    println!("Euler grading: every product homogeneous for deg x = 1, deg d = -1; xd m - m xd = (i - j) m");
    let mut s: u64 = 2026;
    let mut rnd = || {                                // SplitMix64
        s = s.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (s ^ (s >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        z ^ (z >> 31)
    };
    let mut relt = || {
        let mut el = El::new();
        for _ in 0..4 { let k = low[(rnd() % 15) as usize]; let c = (rnd() % 11) as i128 - 5; el.insert((0, k.0, k.1), if c == 0 { 1 } else { c }); }
        el
    };
    let mut ok = 0;
    for _ in 0..200 {
        let (a, b) = (relt(), relt());
        let p = amul(&a, &b);
        if deg(&p) == deg(&a) + deg(&b) && top(&p) == at0(&mul(&top(&a), &top(&b))) { ok += 1; }
    }
    println!("200 random pairs a, b of degree <= 4: deg ab = deg a + deg b and top(ab) = top(a) top(b) in {}", ok);
    assert_eq!(ok, 200);
    // The Rees ring: graded by e + i + j; t = 1 gives A_1 and t = 0 gives Q[x, y].
    let r = mul(&d, &mono(3, 0));
    assert!(r == El::from([((0, 3, 1), 1), ((2, 2, 0), 3)]) && at1(&r) == amul(&d, &mono(3, 0)));
    println!("Rees: d x^3 = {}; at t = 1: {}; at t = 0: {}", fmt(&r), fmt(&at1(&r)), fmt(&at0(&r)));
    let rees10: i64 = (0..11).map(|e| 11 - e).sum();
    assert_eq!(rees10, dims[10]);
    println!("Rees ring, degree 10: {} monomials t^e x^i d^j with e + i + j = 10, = dim F_10", rees10);
    // A left ideal is not read off its generators: L = A_1 x + A_1 d contains d x - x d = 1.
    let mut l = Basis::new();
    for &a in &f10[..55] { for g in [&x, &d] { insert(&mut l, &amul(&m(a), g)); } }
    let sym = f10.iter().filter(|a| a.0 + a.1 >= 1).count();
    println!("L = A_1 x + A_1 d inside F_10: dim {}; ideal (x, y) of the symbols: dim {}", l.len(), sym);
    assert!(l.len() == 66 && sub(&amul(&d, &x), &amul(&x, &d)) == one);
    // The converse fails: R = Q[x, y]/(y - x^2) is a domain, but in gr, x times x is 0.
    let dg = |m: i64| (0..=m).flat_map(|i| (0..=m).map(move |j| (i, j))).filter(|&(i, j)| i + 2 * j == m).map(|(i, j)| i + j).min().unwrap();
    let f: Vec<usize> = [9, 10].iter().map(|&n| (0..23).filter(|&q| dg(q) <= n).count()).collect();
    println!("Q[x,y]/(y - x^2): deg x = {}, deg x*x = {}; dim F_10 = {}, dim gr_10 = {}", dg(1), dg(2), f[1], f[1] - f[0]);
    assert!((0..9).all(|q| dg(q) == (q + 1) / 2) && f == vec![19, 21]);
    // Quantum plane, y x = q x y with q = 2: rewrite every word one swap at a time.
    let mut hq: Vec<i64> = vec![];
    for n in 0..11usize {
        let mut seen = BTreeSet::new();
        for code in 0..(1u32 << n) {
            let w: String = (0..n).map(|k| if code >> (n - 1 - k) & 1 == 1 { 'y' } else { 'x' }).collect();
            let (mut nf, mut c) = (w.clone(), 1i64);
            while nf.contains("yx") { nf = nf.replacen("yx", "xy", 1); c *= 2; }
            let (b, nx) = (w.as_bytes(), w.matches('x').count());
            let inv = (0..n).flat_map(|a| (a + 1..n).map(move |bb| (a, bb))).filter(|&(a, bb)| b[a] == b'y' && b[bb] == b'x').count();
            assert!(c == 1i64 << inv && nf == "x".repeat(nx) + &"y".repeat(n - nx));
            seen.insert(nf);
        }
        hq.push(seen.len() as i64);
    }
    println!("quantum plane, dim of degree n: {}; 1/(1-t)^2: {}", join(&hq), join(&h2));
    assert_eq!(hq, h2);
    println!("mistake, total degree as a grading of A_1: d x = {}, a degree-0 part", fmt(&amul(&d, &x)));
    println!("mistake, symbols of the generators of L: {} instead of {}", sym, l.len());
    println!("mistake, expect the converse: deg x*x = {} in Q[x,y]/(y - x^2), not 2", dg(2));
    println!("mistake, quantum plane counted as free: {} words of degree 10 instead of {}", 1 << 10, hq[10]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
225 products checked as operators; x^i d^j with i + j <= 10 as operators: rank 66
n, dim F_n, dim gr_n, words of length <= n, coefficient of t^n in 1/(1-t)^3
0,1,1,1,1
1,3,2,3,3
2,6,3,7,6
3,10,4,15,10
4,15,5,31,15
5,21,6,63,21
6,28,7,127,28
7,36,8,255,36
8,45,9,511,45
9,55,10,1023,55
10,66,11,2047,66
pairs of x^i d^j with i + j <= 5: 441; top of product = commuting product in all; noncommuting pairs 338, each commutator at least 2 degrees lower
Euler grading: every product homogeneous for deg x = 1, deg d = -1; xd m - m xd = (i - j) m
200 random pairs a, b of degree <= 4: deg ab = deg a + deg b and top(ab) = top(a) top(b) in 200
Rees: d x^3 = x^3 d + 3 t^2 x^2; at t = 1: x^3 d + 3 x^2; at t = 0: x^3 d
Rees ring, degree 10: 66 monomials t^e x^i d^j with e + i + j = 10, = dim F_10
L = A_1 x + A_1 d inside F_10: dim 66; ideal (x, y) of the symbols: dim 65
Q[x,y]/(y - x^2): deg x = 1, deg x*x = 1; dim F_10 = 21, dim gr_10 = 2
quantum plane, dim of degree n: 1,2,3,4,5,6,7,8,9,10,11; 1/(1-t)^2: 1,2,3,4,5,6,7,8,9,10,11
mistake, total degree as a grading of A_1: d x = x d + 1, a degree-0 part
mistake, symbols of the generators of L: 65 instead of 66
mistake, expect the converse: deg x*x = 1 in Q[x,y]/(y - x^2), not 2
mistake, quantum plane counted as free: 1024 words of degree 10 instead of 11
ALL CHECKS PASS
```

### Lean

Lean proves both lifting theorems for any exhaustive filtration indexed by 0, 1, 2, ..., and counts the Bernstein boxes for every n.

- Take a ring R, possibly noncommutative, with an exhaustive filtration indexed by 0, 1, 2, .... Then gr R a domain gives R a domain.
- Take the same kind of filtration. Then gr R left Noetherian gives R left Noetherian.
- In both, gr R is built as the Rees ring with t set to 0, the card's $`\widetilde{R}/(t)`$.
- Take any n. Then the pairs (i, j) with $`i + j \le n`$ number $`(n+1)(n+2)/2`$, the size of the box $`F_n`$.
- The box $`F_{10}`$ holds 66 monomials and $`F_9`$ holds 55, so layer 10 holds 11.
- 66 is $`\binom{12}{2}`$, the coefficient of $`t^{10}`$ in $`1/(1-t)^3`$, and also $`1 + 2 + \cdots + 11`$.
- Free words of degree 10 number $`2^{10} = 1024`$, against the quantum plane's 11.
- Inside $`F_{10}`$, 65 monomials have size at least 1: the wrong count for gr L.

The Weyl algebra itself, its products and top layers, the Euler operator and the quantum plane are left to the Python and Rust checks.

```lean
-- Graded and filtered rings: for an exhaustive filtration indexed by 0, 1, 2, ..., if the associated graded ring is a domain or left Noetherian then so is the ring, and the Bernstein box F_n has (n + 1)(n + 2)/2 monomials.
import Mathlib.RingTheory.FilteredAlgebra.Basic
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.RingTheory.Ideal.Quotient.Defs
import Mathlib.RingTheory.Noetherian.Defs
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Polynomial.Coeff

open Polynomial

noncomputable section

variable {R : Type*} [Ring R]

/-- The Rees ring of a filtration `F` of `R`: the subring of `R[t]` generated by the tagged
elements `a t^n` with `a ∈ F n`, that is, the sums `∑ a_n t^n` with every `a_n ∈ F n`. -/
def filtrationReesRing (F : ℕ → AddSubgroup R) : Subring R[X] :=
  Subring.closure {p | ∃ n, ∃ a ∈ F n, p = monomial n a}

/-- The two-sided ideal `(t)` of the Rees ring, generated by the letter `t`. -/
def reesTIdeal (F : ℕ → AddSubgroup R) : TwoSidedIdeal (filtrationReesRing F) :=
  TwoSidedIdeal.span {p | (p : R[X]) = X}

/-- The associated graded ring `gr R = ⊕ F_n / F_(n-1)` (with `F_(-1) = 0`), built as the
Rees ring modulo `t`, the card's `R̃/(t) ≅ gr R`. -/
abbrev AssocGraded (F : ℕ → AddSubgroup R) : Type _ :=
  filtrationReesRing F ⧸ (reesTIdeal F).asIdeal

theorem rees_coeff_mem (F F_lt : ℕ → AddSubgroup R) [IsRingFiltration F F_lt]
    {p : R[X]} (hp : p ∈ filtrationReesRing F) : ∀ n, p.coeff n ∈ F n := by
  induction hp using Subring.closure_induction with
  | mem x hx =>
    obtain ⟨m, a, ha, rfl⟩ := hx
    intro n
    rw [coeff_monomial]
    split_ifs with h
    · subst h; exact ha
    · exact zero_mem _
  | zero => intro n; simp
  | one =>
    intro n
    rw [coeff_one]
    split_ifs with h
    · subst h; exact SetLike.GradedOne.one_mem (A := F)
    · exact zero_mem _
  | add x y _ _ hx hy => intro n; rw [coeff_add]; exact add_mem (hx n) (hy n)
  | neg x _ hx => intro n; rw [coeff_neg]; exact neg_mem (hx n)
  | mul x y _ _ hx hy =>
    intro n
    rw [coeff_mul]
    refine sum_mem fun k hk => ?_
    rw [Finset.mem_antidiagonal] at hk
    have := SetLike.GradedMul.mul_mem (A := F) (hx k.1) (hy k.2)
    rwa [hk] at this

theorem X_mem_filtrationReesRing (F F_lt : ℕ → AddSubgroup R) [IsRingFiltration F F_lt] :
    (X : R[X]) ∈ filtrationReesRing F :=
  Subring.subset_closure ⟨1, 1, IsFiltration.mono (F := F) (F_lt := F_lt) (Nat.zero_le 1)
    (SetLike.GradedOne.one_mem (A := F)), monomial_one_one_eq_X.symm⟩

theorem exists_X_mul_of_mem_reesTIdeal (F F_lt : ℕ → AddSubgroup R) [IsRingFiltration F F_lt]
    {x : filtrationReesRing F} (hx : x ∈ reesTIdeal F) :
    ∃ q ∈ filtrationReesRing F, (x : R[X]) = X * q := by
  let S : TwoSidedIdeal (filtrationReesRing F) := TwoSidedIdeal.mk'
    {x | ∃ q ∈ filtrationReesRing F, (x : R[X]) = X * q}
    ⟨0, zero_mem _, by simp⟩
    (by
      rintro x y ⟨q, hq, hxq⟩ ⟨r, hr, hyr⟩
      exact ⟨q + r, add_mem hq hr, by simp [hxq, hyr, mul_add]⟩)
    (by
      rintro x ⟨q, hq, hxq⟩
      exact ⟨-q, neg_mem hq, by simp [hxq]⟩)
    (by
      rintro x y ⟨q, hq, hyq⟩
      refine ⟨x * q, mul_mem x.2 hq, ?_⟩
      simp only [Subring.coe_mul, hyq]
      rw [← mul_assoc, ← (commute_X (x : R[X])).eq, mul_assoc])
    (by
      rintro x y ⟨q, hq, hxq⟩
      exact ⟨q * y, mul_mem hq y.2, by simp [hxq, mul_assoc]⟩)
  have hle : reesTIdeal F ≤ S := by
    unfold reesTIdeal
    rw [TwoSidedIdeal.span_le]
    intro x hx
    rw [SetLike.mem_coe, TwoSidedIdeal.mem_mk']
    refine ⟨1, one_mem _, ?_⟩
    have hx' : (x : R[X]) = X := hx
    simp [hx']
  have := hle hx
  rwa [TwoSidedIdeal.mem_mk'] at this

theorem coeff_of_mem_reesTIdeal (F F_lt : ℕ → AddSubgroup R) [IsRingFiltration F F_lt]
    {x : filtrationReesRing F} (hx : x ∈ reesTIdeal F) :
    (x : R[X]).coeff 0 = 0 ∧ ∀ k, (x : R[X]).coeff (k + 1) ∈ F k := by
  obtain ⟨q, hq, h⟩ := exists_X_mul_of_mem_reesTIdeal F F_lt hx
  rw [h]
  exact ⟨by simp, fun k => by rw [coeff_X_mul]; exact rees_coeff_mem F F_lt hq k⟩

theorem exists_strictMono_ideal_assocGraded (F F_lt : ℕ → AddSubgroup R)
    [IsRingFiltration F F_lt] (hexh : ∀ a : R, ∃ n, a ∈ F n) :
    ∃ G : Submodule R R → Ideal (AssocGraded F), StrictMono G := by
  classical
  let G : Submodule R R → Ideal (AssocGraded F) := fun I =>
    { carrier := {z | ∃ p : filtrationReesRing F, (∀ n, (p : R[X]).coeff n ∈ I) ∧
        Ideal.Quotient.mk (reesTIdeal F).asIdeal p = z}
      add_mem' := by
        rintro _ _ ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
        exact ⟨p + q, fun n => by simpa using add_mem (hp n) (hq n), map_add _ _ _⟩
      zero_mem' := ⟨0, fun n => by simp, map_zero _⟩
      smul_mem' := by
        rintro c _ ⟨p, hp, rfl⟩
        obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective c
        refine ⟨r * p, fun n => ?_, by simp⟩
        simp only [Subring.coe_mul, coeff_mul]
        exact sum_mem fun k _ => by simpa using I.smul_mem ((r : R[X]).coeff k.1) (hp k.2) }
  have hG : ∀ I z, z ∈ G I ↔ ∃ p : filtrationReesRing F, (∀ n, (p : R[X]).coeff n ∈ I) ∧
      Ideal.Quotient.mk (reesTIdeal F).asIdeal p = z := fun _ _ => Iff.rfl
  have hmono : Monotone G := by
    intro I J hIJ z hz
    rw [hG] at hz ⊢
    obtain ⟨p, hp, rfl⟩ := hz
    exact ⟨p, fun n => hIJ (hp n), rfl⟩
  refine ⟨G, fun I J hIJ => lt_of_le_of_ne (hmono hIJ.le) fun heq => hIJ.ne ?_⟩
  refine le_antisymm hIJ.le ?_
  have key : ∀ n, ∀ a, a ∈ F n → a ∈ J → a ∈ I := by
    intro n
    induction n with
    | zero =>
      intro a haF haJ
      have hmem : Ideal.Quotient.mk (reesTIdeal F).asIdeal
          ⟨monomial 0 a, Subring.subset_closure ⟨0, a, haF, rfl⟩⟩ ∈ G J :=
        ⟨_, fun m => by
          simp only [coeff_monomial]
          split_ifs
          · exact haJ
          · exact zero_mem _, rfl⟩
      rw [← heq, hG] at hmem
      obtain ⟨p, hp, hpe⟩ := hmem
      rw [Ideal.Quotient.eq, TwoSidedIdeal.mem_asIdeal] at hpe
      have h0 := (coeff_of_mem_reesTIdeal F F_lt hpe).1
      simp only [AddSubgroupClass.coe_sub, coeff_sub, coeff_monomial, ite_true, sub_eq_zero] at h0
      rw [← h0]
      exact hp 0
    | succ k ih =>
      intro a haF haJ
      have hmem : Ideal.Quotient.mk (reesTIdeal F).asIdeal
          ⟨monomial (k + 1) a, Subring.subset_closure ⟨k + 1, a, haF, rfl⟩⟩ ∈ G J :=
        ⟨_, fun m => by
          simp only [coeff_monomial]
          split_ifs
          · exact haJ
          · exact zero_mem _, rfl⟩
      rw [← heq, hG] at hmem
      obtain ⟨p, hp, hpe⟩ := hmem
      rw [Ideal.Quotient.eq, TwoSidedIdeal.mem_asIdeal] at hpe
      have hk := (coeff_of_mem_reesTIdeal F F_lt hpe).2 k
      simp only [AddSubgroupClass.coe_sub, coeff_sub, coeff_monomial, ite_true] at hk
      have hpI : (p : R[X]).coeff (k + 1) ∈ I := hp (k + 1)
      have hdiff : (p : R[X]).coeff (k + 1) - a ∈ I :=
        ih _ hk (sub_mem (hIJ.le hpI) haJ)
      have : a = (p : R[X]).coeff (k + 1) - ((p : R[X]).coeff (k + 1) - a) := by abel
      rw [this]
      exact sub_mem hpI hdiff
  intro a haJ
  obtain ⟨n, hn⟩ := hexh a
  exact key n a hn haJ

#print axioms rees_coeff_mem
#print axioms X_mem_filtrationReesRing
#print axioms exists_X_mul_of_mem_reesTIdeal
#print axioms coeff_of_mem_reesTIdeal
#print axioms exists_strictMono_ideal_assocGraded

/-- **gr R a domain gives R a domain.** Let `F_0 ⊆ F_1 ⊆ ⋯` be a filtration of a ring `R`
(possibly noncommutative), indexed by `0, 1, 2, …`, with `1 ∈ F_0` and `F_i F_j ⊆ F_(i+j)`
(Mathlib's `IsRingFiltration`), and exhaustive (every element lies in some `F_n`). If the
associated graded ring is a domain, then `R` is a domain. -/
theorem isDomain_of_isDomain_assocGraded (F F_lt : ℕ → AddSubgroup R)
    [IsRingFiltration F F_lt] (hexh : ∀ a : R, ∃ n, a ∈ F n)
    (hgr : IsDomain (AssocGraded F)) : IsDomain R := by
  classical
  have hnt : Nontrivial R := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    have : Subsingleton (AssocGraded F) := by
      constructor
      intro a b
      obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective a
      obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective b
      congr 1
      exact Subtype.ext (Subsingleton.elim _ _)
    exact not_nontrivial (AssocGraded F) hgr.toNontrivial
  have : NoZeroDivisors R := by
    constructor
    intro a b hab
    by_contra hne
    push Not at hne
    obtain ⟨ha, hb⟩ := hne
    have key : ∀ (c : R) (hc : ∃ n, c ∈ F n), c ≠ 0 →
        Ideal.Quotient.mk (reesTIdeal F).asIdeal
          ⟨monomial (Nat.find hc) c, Subring.subset_closure ⟨_, c, Nat.find_spec hc, rfl⟩⟩ ≠ 0 := by
      intro c hc hc0 h
      rw [Ideal.Quotient.eq_zero_iff_mem, TwoSidedIdeal.mem_asIdeal] at h
      obtain ⟨h0, hk⟩ := coeff_of_mem_reesTIdeal F F_lt h
      rcases hn : Nat.find hc with _ | k
      · apply hc0
        simpa [hn] using h0
      · have hck : c ∈ F k := by simpa [hn] using hk k
        exact Nat.find_min hc (show k < Nat.find hc by omega) hck
    have hprod := mul_ne_zero (key a (hexh a) ha) (key b (hexh b) hb)
    apply hprod
    rw [← map_mul]
    convert map_zero (Ideal.Quotient.mk (reesTIdeal F).asIdeal)
    apply Subtype.ext
    simp [monomial_mul_monomial, hab]
  exact NoZeroDivisors.to_isDomain R

/-- **gr R left Noetherian gives R left Noetherian.** For the same kind of filtration
(indexed by `0, 1, 2, …`, `1 ∈ F_0`, `F_i F_j ⊆ F_(i+j)`, exhaustive) of a possibly
noncommutative ring `R`: if the associated graded ring is left Noetherian (every growing chain
of left ideals stops), then so is `R`. -/
theorem isNoetherianRing_of_isNoetherianRing_assocGraded (F F_lt : ℕ → AddSubgroup R)
    [IsRingFiltration F F_lt] (hexh : ∀ a : R, ∃ n, a ∈ F n)
    (hgr : IsNoetherianRing (AssocGraded F)) : IsNoetherianRing R := by
  obtain ⟨G, hG⟩ := exists_strictMono_ideal_assocGraded F F_lt hexh
  have hwf : WellFoundedGT (Ideal (AssocGraded F)) := isNoetherian_iff.mp hgr
  have hwf' : WellFounded (fun x y : Ideal (AssocGraded F) => x > y) := wellFounded_gt
  rw [isNoetherianRing_iff, isNoetherian_iff]
  exact Subrelation.wf (fun {a b} (h : a > b) => hG h) (InvImage.wf G hwf')

end

/-- **The Bernstein box count.** The monomials `x^i d^j` with `i + j ≤ n`, a basis of the box
`F_n` of the Weyl algebra, number `(n + 1)(n + 2)/2`; equivalently the layers of sizes
`0, 1, …, n`, with `m + 1` monomials each, add up to that. -/
theorem card_pairs_sum_le (n : ℕ) :
    ((Finset.range (n + 1) ×ˢ Finset.range (n + 1)).filter (fun p : ℕ × ℕ => p.1 + p.2 ≤ n)).card
      = (n + 1) * (n + 2) / 2 := by
  rw [Finset.card_filter, Finset.sum_product]
  have h1 : ∀ i ∈ Finset.range (n + 1),
      (∑ j ∈ Finset.range (n + 1), if i + j ≤ n then 1 else 0) = n + 1 - 1 - i + 1 := by
    intro i hi
    rw [← Finset.card_filter]
    have : (Finset.range (n + 1)).filter (fun j => i + j ≤ n) = Finset.range (n + 1 - 1 - i + 1) := by
      ext j; simp only [Finset.mem_filter, Finset.mem_range] at hi ⊢; omega
    rw [this, Finset.card_range]
  rw [Finset.sum_congr rfl h1, Finset.sum_range_reflect (fun i => i + 1) (n + 1)]
  have h2 := Finset.sum_range_succ' (fun i => i) (n + 1)
  simp only [add_zero] at h2
  rw [← h2, Finset.sum_range_id]
  rw [mul_comm]; rfl

-- The box F_10 of A_1 holds 66 monomials x^i d^j, and F_9 holds 55.
example : ((Finset.range 11 ×ˢ Finset.range 11).filter (fun p : ℕ × ℕ => p.1 + p.2 ≤ 10)).card = 66 := by
  decide
example : ((Finset.range 10 ×ˢ Finset.range 10).filter (fun p : ℕ × ℕ => p.1 + p.2 ≤ 9)).card = 55 := by
  decide
-- Layer 10 of gr A_1 has 66 - 55 = 11 monomials, those with i + j = 10.
example : ((Finset.range 11 ×ˢ Finset.range 11).filter (fun p : ℕ × ℕ => p.1 + p.2 = 10)).card = 11 := by
  decide
-- 66 is the coefficient of t^10 in 1/(1 - t)^3, namely C(12, 2); the layers 1, 2, ..., 11 sum to it.
example : Nat.choose 12 2 = 66 := by decide
example : (Finset.range 11).sum (fun m => m + 1) = 66 := by decide
-- The quantum plane counted as free words: 2^10 = 1024 words of degree 10, against 11 normal words.
example : 2 ^ 10 = 1024 := by norm_num
-- Symbols of the generators of L = A_1 x + A_1 d inside F_10: 65 monomials of size at least 1.
example : ((Finset.range 11 ×ˢ Finset.range 11).filter (fun p : ℕ × ℕ => 1 ≤ p.1 + p.2 ∧ p.1 + p.2 ≤ 10)).card = 65 := by
  decide

#print axioms isDomain_of_isDomain_assocGraded
#print axioms isNoetherianRing_of_isNoetherianRing_assocGraded
#print axioms card_pairs_sum_le
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'rees_coeff_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'X_mem_filtrationReesRing' depends on axioms: [propext, Classical.choice, Quot.sound]
'exists_X_mul_of_mem_reesTIdeal' depends on axioms: [propext, Classical.choice, Quot.sound]
'coeff_of_mem_reesTIdeal' depends on axioms: [propext, Classical.choice, Quot.sound]
'exists_strictMono_ideal_assocGraded' depends on axioms: [propext, Classical.choice, Quot.sound]
'isDomain_of_isDomain_assocGraded' depends on axioms: [propext, Classical.choice, Quot.sound]
'isNoetherianRing_of_isNoetherianRing_assocGraded' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_pairs_sum_le' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does the twist q change the size of the quantum plane? Replace `c * 2` and `2 ** inv` by `c * 3` and `3 ** inv`. The sizes stay 1, 2, ..., 11.
> - Guess first: build the boxes from x alone, changing `(X, D)` to `(X,)` in Road 2. The box $`F_1`$ has 2 elements instead of 3, and the Road 2 assert stops the run: x alone spans $`\mathbb{Q}[x]`$, not $`A_1`$.
> - Guess first: change the seed 2026. The random pairs change, and sizes still add in 200 of 200, because gr $`A_1`$ is a domain.
> - Guess first: drop the factor `factorial(k)` in `mul`. The products no longer match the operators on polynomials, and Road 1 fails at once.

---

## The usual mistake

> [!warning]
> **Treating a filtration as a grading.** In $`A_1`$ the sizes of x and d add in the top layer, but the rule $`dx = xd + 1`$ puts a size-0 term into a product of two size-1 letters. Splitting $`A_1`$ into "elements of size exactly n" is not closed under multiplication. Only the boxes $`F_n`$ are; the grading lives on gr $`A_1`$, after the lower terms are thrown away.
>
> Smaller traps:
> - **Taking top layers of generators only.** For $`L = A_1 x + A_1 d`$ the generators' top layers span 65 dimensions inside $`F_{10}`$, but L fills all 66, because $`dx - xd = 1`$.
> - **Running the theorems backwards.** $`\mathbb{Q}[x, y]/(y - x^2)`$ is a domain, but $`\deg(x \cdot x) = 1`$ in it, so its gr has $`\sigma(x)^2 = 0`$.
> - **Counting words instead of normal forms.** The quantum plane has 1,024 words of length 10 but 11 independent ones.
> - **Forgetting the floor.** With an integer-indexed filtration that never reaches 0, the inductions in Step 4 have nowhere to stop, and gr R can be Noetherian while R is not.

---

## Where you meet it in real life

- **Differential equations.** The principal symbol of a differential operator is its top layer under the order filtration. The symbol's zeros, the **characteristic variety**, decide where solutions can be singular, and Bernstein used the Bernstein filtration to prove his inequality, the base of the theory of holonomic systems, whose solution spaces are finite-dimensional.
- **Quantum mechanics.** The Rees ring of the Weyl algebra has $`dx - xd = t^2`$, where $`t^2`$ plays the part of Planck's constant. At t = 0 position and momentum commute again: the classical limit is gr.
- **Computer algebra.** Gröbner bases for differential operators, used to prove identities among sums and integrals automatically, work because leading terms multiply like commuting monomials, the statement $`\mathrm{gr}\, A_1 = \mathbb{Q}[x, y]`$.
- **Physics with fermions.** A $`\mathbb{Z}/2`$-graded algebra, a superalgebra, keeps even and odd elements apart, so that two odd elements multiply to an even one.

> **Say it back**
> A grading splits a ring into pieces whose products add degrees; a filtration splits it into growing boxes whose products land in the sum box. The associated graded ring keeps only the top layer of each product. When gr R is a domain or left Noetherian, so is R, because top layers multiply like the elements themselves and an induction on size climbs back down. For the Weyl algebra, the boxes hold $`(n+1)(n+2)/2`$ monomials, 66 at size 10, and gr $`A_1 = \mathbb{Q}[x, y]`$, so $`A_1`$ is a Noetherian domain of Gelfand-Kirillov dimension 2. The Rees ring joins the two ends: t = 1 gives $`A_1`$, t = 0 gives $`\mathbb{Q}[x, y]`$.

---

## What this builds on

- [Ore extensions](01-ore-extensions-and-skew-polynomial-rings.md): skew polynomial rings, which give the normal words $`x^i y^j`$ of the quantum plane.
- [The Weyl algebra](02-weyl-algebras-and-differential-operators.md): the ring $`A_1`$, its basis $`x^i d^j`$ and the rule $`d x^3 = x^3 d + 3x^2`$.
- [Proj](../06-Schemes%20and%20Modern%20Language/10-proj-of-a-graded-ring.md): commutative graded rings and homogeneous ideals, which this card extends to noncommutative rings and group gradings.
- [Degree](../02-Affine%20and%20Projective%20Varieties/09-degree-and-the-hilbert-polynomial.md): the Hilbert function, here packed into the Hilbert series.
- [Gelfand-Kirillov dimension](../12-Noncommutative%20Rings/13-gelfand-kirillov-dimension.md): the growth measure, which a filtration computes as the growth of its boxes.
- [Noetherian rings without commutativity](../12-Noncommutative%20Rings/11-noetherian-rings-and-hopkins-levitzki.md): left Noetherian rings and the leading-coefficient argument that Step 4 generalises.

## Where this goes next

- [Rings with involution](05-rings-with-involution.md): another structure laid on a ring, here an order-reversing map such as the adjoint of a differential operator.
- [Noncommutative Groebner bases and Bergman's diamond lemma](06-noncommutative-groebner-bases-and-the-diamond-lemma.md): normal forms by rewriting, the machine behind the bases $`x^i d^j`$ and $`x^i y^j`$.
- [Global dimension](08-global-dimension-of-rings.md): a homological size of a ring, which a filtration can bound by that of gr R.
- [Universal enveloping algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/08-universal-enveloping-algebras-and-primitive-elements.md): the second almost commutative ring, with gr a polynomial ring by the Poincaré-Birkhoff-Witt theorem.

The question this card leaves open: which graded algebras behave like polynomial rings in three or more variables, so that a noncommutative projective space can be built from them?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- McConnell, J. C., and J. C. Robson. *Noncommutative Noetherian Rings*. Graduate Studies in Mathematics 30, American Mathematical Society, 2001. [doi:10.1090/gsm/030](https://doi.org/10.1090/gsm/030). Chapter 1, "Some Noetherian rings": the Weyl algebra, filtered and graded rings, and the lifting of domain and Noetherian from gr R; chapter 8 for Gelfand-Kirillov dimension.
- Năstăsescu, Constantin, and Freddy Van Oystaeyen. *Methods of Graded Rings*. Lecture Notes in Mathematics 1836, Springer, 2004. [doi:10.1007/b94904](https://doi.org/10.1007/b94904). Group-graded rings and modules, filtrations, the associated graded ring and the Rees ring.
- Coutinho, S. C. *A Primer of Algebraic D-Modules*. London Mathematical Society Student Texts, Cambridge University Press, 1995. [doi:10.1017/CBO9780511623653](https://doi.org/10.1017/CBO9780511623653). The Bernstein filtration of the Weyl algebra, its associated graded ring and the order filtration, written for a first reading.
- Artin, Michael, and William F. Schelter. "Graded algebras of global dimension 3." *Advances in Mathematics* 66 (1987): 171–216. [doi:10.1016/0001-8708(87)90034-X](https://doi.org/10.1016/0001-8708(87)90034-X). The definition of regular graded algebras, with the quantum planes and the Jordan plane in dimension 2, and the start of the classification in dimension 3.
- Artin, Michael, and J. J. Zhang. "Noncommutative projective schemes." *Advances in Mathematics* 109 (1994): 228–287. [doi:10.1006/aima.1994.1087](https://doi.org/10.1006/aima.1994.1087). The noncommutative projective scheme of a graded ring.
