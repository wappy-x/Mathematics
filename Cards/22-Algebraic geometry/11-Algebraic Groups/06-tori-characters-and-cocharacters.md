# Tori: products of copies of the multiplicative group, read completely from their characters, which form a lattice Z^n

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → Tori

---

## General Overview

Take the 3 by 3 diagonal matrices with determinant 1, such as $`t = \mathrm{diag}(2, 3, 1/6)`$. They multiply entry by entry, so they form a group. This group is $`T`$, the **diagonal torus** of $`\mathrm{SL}_3`$ (the 3 by 3 matrices of determinant 1). Over the complex numbers, $`T`$ is two independent copies of "nonzero numbers under multiplication", since the third entry is fixed by the other two.

A **character** of $`T`$ is a polynomial rule that turns its multiplication into multiplication of numbers. The ratio of the first two entries is one: $`t \mapsto t_1 / t_2`$ sends $`t`$ to $`2/3`$. Every character is a product of whole-number powers of the entries. Those powers form a grid of integer vectors, a **lattice**.

This lattice carries everything: the group up to isomorphism, its maps, and how it acts on any vector space. One example shows the payoff. Conjugate a 3 by 3 matrix by $`t`$. The 9-dimensional space of matrices splits into the 3 diagonal directions, which $`t`$ leaves fixed, and 6 single entries, each scaled by one ratio $`t_i / t_j`$. The entry in row 1, column 2 is scaled by $`2/3`$.

**A torus becomes, over the algebraic closure, a product of copies of the multiplicative group; its characters are the monomials and form a lattice $`\mathbb{Z}^n`$, and that lattice determines the torus, its maps, the splitting of every representation into weight spaces, and, with the Galois group acting on it, whether the torus is split over a smaller field such as the reals.**

**What kind of fact this is:** definitions (torus, character, cocharacter, weight) and theorems. That characters are monomials, the weight decomposition and rigidity are proved on this card in Why it works. The equivalence with finitely generated abelian groups and the classification of tori by lattices with a Galois action are stated with their key steps and sources.

### The picture: the character lattice of the SL_3 torus, and where conjugation's weights sit

<p align="center"><img src="../figures/tori-characters-and-cocharacters.svg" alt="A hexagonal lattice of grey dots. Six black dots on a regular hexagon around the centre are labelled e1 - e2, e1 - e3, e2 - e3, e2 - e1, e3 - e1, e3 - e2. The centre is a circle labelled 3. Three hollow squares inside the hexagon are e1, e2 and e3." width="420"></p>

To scale, in the plane at right angles to (1, 1, 1), with $`e_1 - e_2`$ at (100, 0). Grey dots: the characters of $`T`$. Black dots: the six weights of conjugation on 3 by 3 matrices; the centre holds weight 0 three times. Squares: the weights of $`T`$ on column vectors. Both checks print the coordinates.

---

## The formula

Notation first, in words.

- $`k`$ is the field; $`\bar k`$ is its algebraic closure (the field with every polynomial root added). Here $`k`$ is $`\mathbb{C}`$, $`\mathbb{R}`$ or $`\mathbb{F}_p`$, the integers mod a prime p.
- $`\mathbb{G}_m`$ is the **multiplicative group**: nonzero numbers under multiplication, with coordinate ring $`k[s, 1/s]`$ ([Group schemes](02-group-schemes-and-the-functor-of-points.md)).
- A **torus** of dimension n is an algebraic group $`T`$ that becomes $`\mathbb{G}_m^n`$ over $`\bar k`$. It is **split** if it is already $`\mathbb{G}_m^n`$ over $`k`$.
- A **character** is a homomorphism of algebraic groups $`\chi : T \to \mathbb{G}_m`$. A **cocharacter** is one the other way, $`\lambda : \mathbb{G}_m \to T`$. "Homomorphism of algebraic groups" means given by polynomials, respecting the products.

The two lattices:

```math
X^*(T) = \mathrm{Hom}(T, \mathbb{G}_m), \qquad X_*(T) = \mathrm{Hom}(\mathbb{G}_m, T), \qquad \chi(\lambda(s)) = s^{\langle \chi, \lambda \rangle}
```

**Read it aloud:** the characters map the torus into the multiplicative group; the cocharacters map the multiplicative group into the torus; doing a cocharacter then a character gives a map of the multiplicative group to itself, which is s to a whole-number power, and that power is the pairing of the two.

For the split torus $`\mathbb{G}_m^n`$ both lattices are $`\mathbb{Z}^n`$. Write $`t^m = t_1^{m_1} \cdots t_n^{m_n}`$ for the monomial of $`m`$. Then

```math
\chi_m(t) = t^m, \qquad \lambda_a(s) = (s^{a_1}, \dots, s^{a_n}), \qquad \langle m, a \rangle = m_1 a_1 + \cdots + m_n a_n
```

**Read it aloud:** the character of m is the monomial with exponents m; the cocharacter of a raises s to the powers in a; the pairing is the dot product.

The weight decomposition of a representation, a homomorphism $`T \to \mathrm{GL}(V)`$ to the invertible maps of a vector space $`V`$:

```math
V = \bigoplus_{\chi \in X^*(T)} V_\chi, \qquad V_\chi = \{\, v \in V : t \cdot v = \chi(t)\, v \text{ for every } t \,\}
```

**Read it aloud:** every representation of a split torus is the direct sum of its weight spaces; the weight space of a character is the set of vectors that each torus element only scales, by that character's value.

A character $`\chi`$ with $`V_\chi \neq 0`$ is a **weight** of $`V`$.

On the card's example the third entry of $`t`$ is $`1/(t_1 t_2)`$, so the exponent vector (1, 1, 1) gives the constant 1. Therefore

```math
X^*(T) = \mathbb{Z}^3 / \mathbb{Z}(1, 1, 1), \qquad X_*(T) = \{\, a \in \mathbb{Z}^3 : a_1 + a_2 + a_3 = 0 \,\}
```

**Read it aloud:** characters of the SL_3 torus are integer triples, with two triples equal when they differ by a multiple of (1, 1, 1); cocharacters are the integer triples adding to zero.

Worked once: $`e_1 - e_2`$ sends $`\mathrm{diag}(2, 3, 1/6)`$ to $`2/3`$. The cocharacter (1, −1, 0) is $`s \mapsto \mathrm{diag}(s, 1/s, 1)`$; after it, $`e_1 - e_2`$ reads $`s^2`$, so the pairing is 2.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`\bar k`$, $`\mathbb{F}_q`$ | the field; its algebraic closure; the finite field with q elements | $`\mathbb{C}`$, $`\mathbb{R}`$, $`\mathbb{F}_7`$ | a smaller field can make a torus non-split |
| $`\mathbb{G}_m`$, $`\mathbb{G}_m^n`$ | nonzero numbers under ×; n of them side by side | $`T \cong \mathbb{G}_m^2`$ | each copy adds one to the lattice's rank |
| $`T`$, $`t = \mathrm{diag}(t_1, t_2, t_3)`$ | a torus; one of its elements | $`\mathrm{diag}(2, 3, 1/6)`$ | — |
| $`X^*(T)`$, $`\chi`$, $`t^m`$, $`e_i`$ | the character lattice; one character; a monomial; the i-th unit vector | $`\mathbb{Z}^3/\mathbb{Z}(1,1,1)`$; $`e_1 - e_2`$ gives 2/3 | — |
| $`X_*(T)`$, $`\lambda`$, $`a`$ | the cocharacter lattice; one cocharacter; its vector of exponents | (1, −1, 0): $`s \mapsto \mathrm{diag}(s, 1/s, 1)`$ | — |
| $`\langle \chi, \lambda \rangle`$ | the pairing: the power of s in $`\chi(\lambda(s))`$ | $`\langle e_1 - e_2, (1, -1, 0) \rangle = 2`$; at s = 5, 25 | — |
| $`V`$, $`V_\chi`$, $`\rho`$, $`A_m`$ | a representation; its weight space for $`\chi`$; the map $`T \to \mathrm{GL}(V)`$; the matrix that $`t^m`$ multiplies in $`\rho(t)`$ | 3 by 3 matrices; $`V_0`$ = diagonal ones, dimension 3 | more weights, finer splitting |
| $`\mathrm{Ad}(t)`$, $`E_{ij}`$ | conjugation $`X \mapsto t X t^{-1}`$; the matrix with 1 in row i, column j | $`\mathrm{Ad}(t) E_{12} = (2/3) E_{12}`$ | — |
| $`D`$, $`M`$, $`k[M]`$ | a diagonalisable group; its character group; the Laurent monomials with exponents in M | $`\mu_6`$ ↔ $`\mathbb{Z}/6`$ | torsion in M gives finite factors |
| $`\mu_n`$, $`d`$ | the n-th roots of 1; a whole number, in Step 5 | 6 points over $`\mathbb{F}_7`$, 2 over $`\mathbb{F}_9`$ | p dividing n hides points |
| $`N(T)`$, $`C(T)`$, $`W`$, $`H`$ | the normaliser of T; its centraliser (elements commuting with all of T); the Weyl group $`N(T)/C(T)`$; a connected group acting on T | in $`\mathrm{GL}_3`$: order 6 | — |
| $`S`$, $`u`$, $`\Gamma`$, $`L`$, $`\varepsilon`$ | the circle $`x^2 + y^2 = 1`$; its character $`x + iy`$; a Galois group; the splitting field; the sign by which Frobenius acts | $`\mathrm{Gal}(\mathbb{C}/\mathbb{R})`$ sends $`u`$ to $`u^{-1}`$; over $`\mathbb{F}_3`$, $`\varepsilon = -1`$ and 4 points | a field where Galois acts trivially splits the torus |

### When it holds

- **Characters are polynomial.** Over $`\mathbb{C}`$ the map $`t \mapsto \lvert t \rvert`$ respects multiplication but is not a polynomial, so it is not a character. Allow such maps and the lattice becomes a much larger group.
- **Split, or over $`\bar k`$.** Over $`\mathbb{R}`$ the circle $`x^2 + y^2 = 1`$ is a torus with no nonconstant real character: its lattice is $`\mathbb{Z}`$ only after passing to $`\mathbb{C}`$. Its real points form a closed loop, not a line with a gap.
- **A torus, not a unipotent group.** The additive group acting by `[[1, s], [0, 1]]` on the plane fixes one line and no second one, so the plane does not split into weight spaces. [Jordan decomposition in an algebraic group](05-jordan-decomposition-and-unipotent-groups.md) separates the two kinds of element.
- **Characteristic p hides p-torsion.** In characteristic 3, $`x^6 = 1`$ has 2 solutions, not 6. As a variety, $`\mu_6`$ then has character group $`\mathbb{Z}/2`$. The lost $`\mathbb{Z}/3`$ survives only in the group scheme.
- **Rigidity needs a connected group acting on a torus.** The multiplicative group scales the additive group, $`x \mapsto c\,x`$, through infinitely many automorphisms. A torus has no such family.

---

## Why it works

### Step 0: monomials multiply, and different monomials cannot imitate each other

A monomial turns products into products: $`(st)^m = s^m t^m`$. So every monomial is a character.

The converse rests on one fact. Different characters are linearly independent: no sum of some of them with nonzero coefficients is identically zero. That fact (Dedekind's lemma) forces a character to be one monomial, not a mix. Everything else on the card follows from it.

Why it holds: a character sends the identity to 1, so a shortest vanishing sum has at least two characters. Pick a point where the first two differ. Shift every argument by that point, and subtract the first character's value there times the old sum. The first term cancels, the second survives, and a shorter vanishing sum appears, which is impossible.

### Step 1: the characters of G_m^n are exactly the monomials

The coordinate ring of $`\mathbb{G}_m^n`$ is the Laurent polynomials (polynomials that allow negative powers) $`k[t_1^{\pm 1}, \dots, t_n^{\pm 1}]`$. A character is one of them, $`f = \sum c_m t^m`$, with $`f(st) = f(s) f(t)`$.

Expand both sides as polynomials in the two points' coordinates. The left side is $`\sum c_m s^m t^m`$. The right side is $`\sum c_m c_{m'} s^m t^{m'}`$. Compare coefficients of $`s^m t^{m'}`$, distinct characters of pairs of points, so independent by Step 0:

- for $`m \neq m'`$: $`c_m c_{m'} = 0`$, so at most one coefficient is nonzero;
- for $`m = m'`$: $`c_m^2 = c_m`$, so that coefficient is 1.

So $`f = t^m`$, one monomial. In the language of [Group schemes](02-group-schemes-and-the-functor-of-points.md), the characters are the grouplike elements of the coordinate ring (those $`f`$ whose comultiplication is $`f \otimes f`$), and here they are the monomials. The code tests all $`3^9 - 1 = 19682`$ nonzero Laurent polynomials with exponents in {−1, 0, 1} and coefficients 0, 1, 2. It evaluates them on all of $`(\mathbb{F}_{13}^\times)^2`$. Exactly 9 are characters: the 9 monomials.

Cocharacters go the same way. A homomorphism $`\mathbb{G}_m \to \mathbb{G}_m^n`$ is n characters of $`\mathbb{G}_m`$, each $`s \mapsto s^{a_i}`$. So $`X_*(\mathbb{G}_m^n) = \mathbb{Z}^n`$. A character after a cocharacter gives $`s \mapsto s^{m_1 a_1 + \cdots + m_n a_n}`$: the pairing is the dot product.

The pairing is **perfect**: each lattice is exactly the set of whole-number-valued linear functions on the other. The unit vectors of the two lattices pair to 1 on the diagonal and 0 elsewhere. So the two lattices are dual, and either one determines the other.

### Step 2: the SL_3 torus, as a quotient and a sublattice

The torus $`T`$ sits inside the diagonal torus of $`\mathrm{GL}_3`$, which is $`\mathbb{G}_m^3`$. Its coordinate ring is $`k[t_1^{\pm 1}, t_2^{\pm 1}, t_3^{\pm 1}]`$ with $`t_1 t_2 t_3 = 1`$ imposed. So every monomial still restricts to a character, and two monomials agree on $`T`$ exactly when they differ by a power of $`t_1 t_2 t_3`$. That gives $`X^*(T) = \mathbb{Z}^3 / \mathbb{Z}(1, 1, 1)`$.

A cocharacter $`s \mapsto (s^{a_1}, s^{a_2}, s^{a_3})`$ lands in $`T`$ exactly when $`s^{a_1 + a_2 + a_3} = 1`$ for every s, that is, when $`a_1 + a_2 + a_3 = 0`$. The pairing is well defined on the quotient, because $`(1, 1, 1) \cdot a = 0`$ for every such a. Both lattices have rank 2, matching $`T \cong \mathbb{G}_m^2`$.

### Step 3: every representation splits into weight spaces

Let $`\rho : T \to \mathrm{GL}(V)`$ be a representation of a split torus. Its matrix entries are Laurent polynomials, so it can be written $`\rho(t) = \sum_m t^m A_m`$: finitely many fixed matrices $`A_m`$, each weighted by a monomial.

Now $`\rho(st) = \rho(s)\rho(t)`$ and Step 1's coefficient comparison give two facts:

- $`A_m A_{m'} = 0`$ for $`m \neq m'`$, and $`A_m A_m = A_m`$;
- $`\sum_m A_m = I`$, setting t = 1.

So the $`A_m`$ are projections that split V into pieces, and on the image of $`A_m`$ every $`t`$ acts as the scalar $`t^m`$. Those images are the weight spaces. Over $`\mathbb{C}`$ this is the fact that commuting diagonalisable matrices share a basis of eigenvectors.

On the example, conjugation fixes each diagonal matrix and scales each $`E_{ij}`$ with $`i \neq j`$:

```math
t\, E_{ij}\, t^{-1} = \frac{t_i}{t_j}\, E_{ij}, \qquad \text{weight } e_i - e_j
```

**Read it aloud:** conjugating the matrix unit in row i, column j by a diagonal matrix multiplies it by the ratio of the i-th entry to the j-th.

So the 9-dimensional space is weight 0 with dimension 3, plus six lines of weights $`e_i - e_j`$. These six are the **roots** of $`\mathrm{SL}_3`$. At $`\mathrm{diag}(2, 3, 1/6)`$ the nine scalars are 1, 2/3, 12, 3/2, 1, 18, 1/12, 1/18, 1.

A second road uses only traces. On the finite group $`T(\mathbb{F}_7)`$, with 36 points, characters are orthogonal ([Fourier analysis on a finite abelian group](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/01-fourier-analysis-on-finite-abelian-groups.md)). The multiplicity of a weight $`\chi`$ is

```math
\dim V_\chi = \frac{1}{\lvert T(\mathbb{F}_7) \rvert} \sum_{t} \chi(t)^{-1}\, \mathrm{tr}\, \mathrm{Ad}(t), \qquad \mathrm{tr}\, \mathrm{Ad}(t) = \sum_{i, j} \frac{t_i}{t_j}
```

**Read it aloud:** the dimension of a weight space is the average, over the 36 points, of the trace of conjugation times the inverse of the character.

The code computes it mod 7 and recovers the same seven weights, with dimensions 3 and six 1s.

### Step 4: diagonalisable groups and finitely generated abelian groups match, with arrows reversed

A group is **diagonalisable** if it is isomorphic to a closed subgroup (one cut out by polynomial equations) of some diagonal torus. Its characters form a **finitely generated abelian group** $`M = X^*(D)`$: a group like $`\mathbb{Z}^r \oplus \mathbb{Z}/n_1 \oplus \cdots`$. Going back, any such $`M`$ gives the group $`\mathrm{Spec}\, k[M]`$, the group whose coordinate ring $`k[M]`$ is spanned by the monomials $`x^m`$, multiplied by adding exponents, and whose multiplication makes each $`x^m`$ a character.

```math
D \;\longmapsto\; X^*(D), \qquad M \;\longmapsto\; \mathrm{Spec}\, k[M], \qquad \mathrm{Hom}(D, D') \cong \mathrm{Hom}(X^*(D'), X^*(D))
```

**Read it aloud:** a diagonalisable group gives its character group, a finitely generated abelian group gives back a diagonalisable group, and maps between groups match maps between their character groups running the other way.

The arrows reverse because a map $`f : D \to D'`$ acts on characters by composing: a character $`\chi`$ of $`D'`$ becomes $`\chi \circ f`$, a character of $`D`$. This is the same reversal as in [The Galois correspondence](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/05-galois-groups-and-the-fundamental-theorem.md), and as in the matching of a finite abelian group with its group of characters.

The dictionary, row by row:

| Group side | Lattice side |
| --- | --- |
| a torus $`\mathbb{G}_m^r`$ | free: $`\mathbb{Z}^r`$ |
| $`\mu_n`$, the n-th roots of 1 | $`\mathbb{Z}/n`$ |
| a product $`D \times D'`$ | a direct sum $`M \oplus M'`$ ([Direct products](../../03-Algebra/08-Groups/07-direct-products.md)) |
| a connected D | M has no torsion |
| a subgroup of $`D`$ | a quotient of $`M`$ |

So every diagonalisable group is a torus times finitely many $`\mu_n`$. For $`\mu_6`$ over $`\mathbb{F}_7`$ the six characters $`x \mapsto x^j`$ for j = 0 to 5 are six different functions on the six points, and $`x^6`$ is 1 again: the group $`\mathbb{Z}/6`$.

**Characteristic p.** There $`x^p - 1 = (x - 1)^p`$, so $`\mu_p`$ has one point but order p ([Group schemes](02-group-schemes-and-the-functor-of-points.md)). So diagonalisable groups that are varieties match the M with no p-torsion. In characteristic 3, $`x^6 - 1 = (x^2 - 1)^3`$: over $`\mathbb{F}_9`$ only 2 points and 2 characters show. As a group scheme, $`\mu_6`$ keeps all of $`\mathbb{Z}/6`$.

### Step 5: tori are rigid, so the Weyl group is finite

An automorphism of $`T`$ acts on $`X^*(T)`$ by composing. By Step 4 this gives $`\mathrm{Aut}(T) \cong \mathrm{Aut}(X^*(T))`$, which for $`\mathbb{G}_m^n`$ is $`\mathrm{GL}_n(\mathbb{Z})`$: invertible integer matrices with integer inverses. That group is discrete. It has no continuous families through the identity.

**Rigidity.** If a connected algebraic group $`H`$ acts on $`T`$ by automorphisms, it acts trivially.

The proof, in words. For each whole number $`d`$, the points with $`t^d = 1`$ form a finite set, and the group action keeps that set. A connected group acting on a finite set fixes every point. Points of finite order are dense in $`T`$, so the action is trivial.

Apply this to conjugation inside a group $`G`$ containing $`T`$. The connected part of the normaliser $`N(T)`$ (the elements g with $`gTg^{-1} = T`$) acts trivially, so it centralises $`T`$. So $`W = N(T)/C(T)`$ is finite: the **Weyl group**. For the diagonal torus of $`\mathrm{GL}_n`$ the centraliser is $`T`$ itself, and $`W`$ is the permutation matrices modulo $`T`$, the symmetric group on n letters.

The code finds the normaliser by brute force over $`\mathbb{F}_3`$:

- in the house example $`\mathrm{GL}_2(\mathbb{F}_3)`$, with 48 elements, 8 normalise the 4 diagonal ones: $`W`$ has order 2, the group $`\{1, s\}`$ with $`s`$ = `[[0, 1], [1, 0]]`;
- in $`\mathrm{GL}_3(\mathbb{F}_3)`$, with 11232 elements, 48 normalise the 8 diagonal ones: $`W`$ has order 6.

The 6 elements of $`W`$ permute $`e_1, e_2, e_3`$, and with them the six roots: in the figure, the symmetries of the triangle of squares.

### Step 6: over a smaller field, Galois acts on the lattice

Over a field $`k`$ that is not algebraically closed, a torus $`T`$ becomes $`\mathbb{G}_m^n`$ over some finite Galois extension $`L`$ (a field extension whose symmetries fix exactly $`k`$). The Galois group $`\Gamma`$ of $`L`$ over $`k`$ acts on $`X^*(T_L)`$: it applies each symmetry to a character's coefficients. Characters defined over $`k`$ are exactly the fixed ones.

The circle $`S`$, $`x^2 + y^2 = 1`$, with $`(x, y)(x', y') = (xx' - yy', xy' + x'y)`$:

- Over $`\mathbb{C}`$, $`u = x + iy`$ is a character, and $`S \cong \mathbb{G}_m`$ ([Linear algebraic groups](01-linear-algebraic-groups.md) builds this map).
- Complex conjugation sends $`u`$ to $`x - iy`$. On the circle $`(x + iy)(x - iy) = x^2 + y^2 = 1`$, so $`x - iy = u^{-1}`$. At (3/5, 4/5): $`9/25 + 16/25 = 1`$.
- So conjugation acts on $`X^*(S) = \mathbb{Z}`$ as $`m \mapsto -m`$. Only 0 is fixed: the circle has no nonconstant real character. A torus with no nonconstant character over $`k`$ is **anisotropic**.

**Classification (stated).** Tori over $`k`$ split by $`L`$ match lattices $`\mathbb{Z}^n`$ with an action of $`\Gamma`$, again with arrows reversed. A torus is split exactly when $`\Gamma`$ acts trivially. Its smallest splitting field is the field fixed by the symmetries that act trivially, by the Galois correspondence. In rank 1 over $`\mathbb{R}`$ there are two actions on $`\mathbb{Z}`$, by +1 and by −1. They give $`\mathbb{G}_m`$ and the circle, and those are the only one-dimensional real tori.

Over $`\mathbb{F}_q`$ the role of $`\Gamma`$ is played by Frobenius, $`x \mapsto x^q`$. A one-dimensional torus on which Frobenius acts by $`\varepsilon = \pm 1`$ has $`q - \varepsilon`$ points. The circle has $`i`$ in $`\mathbb{F}_q`$ exactly when q leaves remainder 1 on division by 4. Then $`\varepsilon = +1`$ and the count is $`q - 1`$; otherwise $`\varepsilon = -1`$ and the count is $`q + 1`$. The code checks q = 3, 5, 7, 11, 13 against a direct count.

---

## Worked numbers, by hand

The example: the diagonal torus $`T`$ of $`\mathrm{SL}_3`$ at $`t = \mathrm{diag}(2, 3, 1/6)`$, then $`\mu_6`$ and the circle.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`t`$ is in $`\mathrm{SL}_3`$ | $`2 \times 3 \times 1/6`$ | 1 |
| character $`e_1 - e_2`$ at $`t`$ | $`2 / 3`$ | **2/3** |
| its other name (2, 0, 1) | $`2^2 \times (1/6)`$ | 2/3 |
| (1, 1, 1) at $`t`$ | $`2 \times 3 \times 1/6`$ | 1: the zero character |
| cocharacter (1, −1, 0) at s = 5 | $`\mathrm{diag}(5, 1/5, 1)`$, then $`5 \div (1/5)`$ | 25, so pairing 2 |
| $`\mathrm{Ad}(t)`$ on $`E_{13}`$, $`E_{23}`$ | $`2 \div (1/6)`$; $`3 \div (1/6)`$ | 12; 18 |
| weight 0 | the 3 diagonal units, each scaled by 1 | dimension 3 |
| roots | 6 off-diagonal units | 3 + 6 = 9 |
| $`\mu_6`$ over $`\mathbb{F}_7`$ | $`x^6 = 1`$ for all 6 nonzero x | $`\mathbb{Z}/6`$ |
| circle over $`\mathbb{R}`$ | conjugation sends u to $`u^{-1}`$ | **no real character** |

So the six off-diagonal entries of a 3 by 3 matrix are six different characters of the torus, and the character $`e_1 - e_2`$ is what scales the entry in row 1, column 2 by 2/3.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Take $`X^*(T)`$ to be $`\mathbb{Z}^3`$ | (1, 1, 1) looks nonzero, but at $`t`$ it is 1 | the relation $`t_1 t_2 t_3 = 1`$ kills it |
| Use (1, 0, 0) as a cocharacter of $`T`$ | s = 5 gives $`\mathrm{diag}(5, 1, 1)`$, det 5 | exponents must add to 0 to stay in $`\mathrm{SL}_3`$ |
| Call the circle split over $`\mathbb{F}_3`$ | split predicts q − 1 = 2 points; it has 4 | Frobenius acts on its lattice by −1 |
| Read $`\mu_6`$ off its points in characteristic 3 | 2 points, for a group scheme of order 6 | the 3-part is hidden: $`x^6 - 1 = (x^2 - 1)^3`$ |

The code prints all four.

---

## Code, from first principles, and it actually runs

Exact fractions and arithmetic mod small primes; nothing imported knows about tori. Four independent roads:

1. **Conjugation, exactly:** multiply out $`t\, E_{ij}\, t^{-1}`$ and check it is $`(t_i / t_j)\, E_{ij}`$.
2. **Orthogonality on a finite torus:** recover the multiplicities from traces over $`T(\mathbb{F}_7)`$, never mentioning $`E_{ij}`$.
3. **Characters by brute force:** test 19682 small Laurent polynomials on $`(\mathbb{F}_{13}^\times)^2`$, and check by rank that the 36 characters of $`(\mathbb{F}_7^\times)^2`$ are independent.
4. **Counts:** normalisers over $`\mathbb{F}_3`$ by trying every matrix; $`\mu_6`$ over $`\mathbb{F}_7`$ and $`\mathbb{F}_9`$; the circle against $`q - \varepsilon`$.

### Python

```python
# Tori: characters, cocharacters and weights -- the check behind the card.  Standard library only.
# T is the diagonal torus of SL_3: diag(t1, t2, t3) with t1 t2 t3 = 1.  A character is an exponent
# vector m in Z^3, read modulo (1, 1, 1); a cocharacter is a vector a in Z^3 with a1 + a2 + a3 = 0.
from fractions import Fraction as Q
from itertools import product
def char(m, t):                                   # chi_m(t) = t1^m1 t2^m2 t3^m3, exactly
    out = Q(1)
    for mi, ti in zip(m, t): out *= Q(ti) ** mi
    return out
def mat(a, b): return [[sum(a[i][l] * b[l][j] for l in range(3)) for j in range(3)] for i in range(3)]
def unit(i, j): return [[Q(int((r, c) == (i, j))) for c in range(3)] for r in range(3)]
def fr(x): return str(x) if x.denominator > 1 else str(x.numerator)
t = [Q(2), Q(3), Q(1, 6)]
D = [[t[i] if i == j else Q(0) for j in range(3)] for i in range(3)]
Dinv = [[1 / t[i] if i == j else Q(0) for j in range(3)] for i in range(3)]
E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
def sub(u, v): return tuple(x - y for x, y in zip(u, v))
print(f"t = diag(2, 3, 1/6), det = {fr(t[0] * t[1] * t[2])}")
print(f"character e1 - e2 at t: {fr(char((1, -1, 0), t))}; its other name (2, 0, 1): {fr(char((2, 0, 1), t))}")
print(f"character (1, 1, 1) at t: {fr(char((1, 1, 1), t))}, so it is zero in X*(T) = Z^3 / Z(1, 1, 1)")
lam, s = (1, -1, 0), Q(5)
pair = sum(x * y for x, y in zip((1, -1, 0), lam))
print(f"cocharacter (1, -1, 0): s -> diag(s, 1/s, 1); e1 - e2 after it at s = 5: {fr(char((1, -1, 0), [s ** a for a in lam]))} = 5^{pair}")
print(f"pairing <e1 - e2, (1, -1, 0)> = {pair}; <(2, 0, 1), (1, -1, 0)> = {sum(x * y for x, y in zip((2, 0, 1), lam))}")
# Road 1: conjugate each matrix unit E_ij by t, exactly, and read off the scalar
weights, adj = {}, []
for i, j in product(range(3), range(3)):
    c = mat(mat(D, unit(i, j)), Dinv)
    scal = c[i][j]
    assert all(c[r][k] == (scal if (r, k) == (i, j) else 0) for r in range(3) for k in range(3))
    assert scal == char(sub(E[i], E[j]), t)                    # the scalar is chi_{e_i - e_j}(t)
    adj.append(fr(scal)); w = sub(E[i], E[j]); weights[w] = weights.get(w, 0) + 1
print(f"Ad(t) on the 9 matrix units E_11, E_12, ..., E_33: {', '.join(adj)}")
print(f"weight 0 has dimension {weights[(0, 0, 0)]}; nonzero weights: {sum(1 for w in weights if w != (0, 0, 0))} lines")
# Road 2: weight multiplicities from character orthogonality on the finite torus T(F_7), 36 points
p, g = 7, 3                                       # 3 generates the 6 nonzero residues mod 7
def coords(w): return ((w[0] - w[2]) % 6, (w[1] - w[2]) % 6)   # t3 = 1/(t1 t2)
mult = {}
for a, b in product(range(6), range(6)):
    total = 0
    for x, y in product(range(6), range(6)):
        tt = [pow(g, x, p), pow(g, y, p), pow(g, (-x - y) % 6, p)]
        trace = sum(tt[i] * pow(tt[j], p - 2, p) for i in range(3) for j in range(3))
        total += pow(g, (-a * x - b * y) % 6, p) * trace
    if total % p: mult[(a, b)] = total * pow(36, p - 2, p) % p
print(f"multiplicities over F_7 by orthogonality: {sorted(mult.items())}")
assert mult == {coords(w): k for w, k in weights.items()}                     # two roads agree
# Road 3: every character of G_m^2 is a monomial: test f(st) = f(s) f(t) on (F_13^*)^2
P, EXP = 13, list(product((-1, 0, 1), repeat=2))
pts = [(x, y) for x in range(1, P) for y in range(1, P)]
def ev(f, q): return sum(c * pow(q[0], e[0] % 12, P) * pow(q[1], e[1] % 12, P) for c, e in zip(f, EXP)) % P
found = []
for f in product(range(3), repeat=9):
    if any(f) and all(ev(f, (u[0] * v[0] % P, u[1] * v[1] % P)) == ev(f, u) * ev(f, v) % P
                      for u in pts for v in pts):
        found.append([e for c, e in zip(f, EXP) if c])
print(f"characters among the {3 ** 9 - 1} Laurent polynomials tried: {len(found)}, each a single monomial: "
      f"{'yes' if all(len(m) == 1 for m in found) else 'NO'}")
assert sorted(m[0] for m in found) == sorted(EXP)
def rank_mod(rows, q):                            # Gaussian elimination mod a prime
    rows, r = [list(x) for x in rows], 0
    for c in range(len(rows[0])):
        piv = next((k for k in range(r, len(rows)) if rows[k][c] % q), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]; inv = pow(rows[r][c], q - 2, q)
        for k in range(len(rows)):
            if k != r and rows[k][c] % q:
                f = rows[k][c] * inv % q; rows[k] = [(x - f * y) % q for x, y in zip(rows[k], rows[r])]
        r += 1
    return r
chars36 = [[pow(g, (a * x + b * y) % 6, p) for x in range(6) for y in range(6)] for a in range(6) for b in range(6)]
r36 = rank_mod(chars36, p)
print(f"the 36 characters of (F_7^*)^2 as vectors: rank {r36} ({'linearly independent' if r36 == 36 else 'DEPENDENT'})")
assert r36 == 36                                  # Dedekind: distinct characters are independent
# mu_6 and characteristic 3: points of x^6 = 1 over F_7, F_13 and F_9 = F_3[i], i^2 = -1
def mul9(u, v): return ((u[0] * v[0] - u[1] * v[1]) % 3, (u[0] * v[1] + u[1] * v[0]) % 3)
def pow9(u, n):
    out = (1, 0)
    for _ in range(n): out = mul9(out, u)
    return out
mu7 = [x for x in range(1, 7) if pow(x, 6, 7) == 1]
mu9 = [u for u in product(range(3), repeat=2) if pow9(u, 6) == (1, 0)]
fun7 = {tuple(pow(x, j, 7) for x in mu7) for j in range(12)}
fun9 = {tuple(pow9(u, j) for u in mu9) for j in range(12)}
mu13 = [x for x in range(1, 13) if pow(x, 6, 13) == 1]
print(f"mu_6: points over F_7 {len(mu7)}, over F_13 {len(mu13)}, over F_9 {len(mu9)}")
print(f"distinct characters x -> x^j on those points: F_7 {len(fun7)} (Z/6), F_9 {len(fun9)} (Z/2: the 3-part is lost)")
assert (len(mu7), len(mu13), len(mu9)) == (6, 6, 2) and len(fun7) == 6 and len(fun9) == 2   # char 3: x^6 - 1 = (x^2 - 1)^3
# Rigidity: the normaliser of the diagonal torus over F_3, by brute force
def normaliser(n):
    diag = [[[(-1 if (i == j == k) else 1) if i == j else 0 for j in range(n)] for i in range(n)] for k in range(n)]
    good, inv = 0, 0
    for e in product(range(3), repeat=n * n):
        m = [list(e[i * n:(i + 1) * n]) for i in range(n)]
        cols = [[m[i][j] for i in range(n)] for j in range(n)]
        if rank_mod(cols, 3) < n: continue
        inv += 1                                  # m normalises iff each m d has the pattern d' m
        if all(any(all((sum(m[i][l] * d[l][j] for l in range(n)) - s[i] * m[i][j]) % 3 == 0
                       for i in range(n) for j in range(n)) for s in product((1, 2), repeat=n)) for d in diag):
            good += 1
    return inv, good
for n in (2, 3):
    inv, nt = normaliser(n)
    print(f"GL_{n}(F_3): {inv} matrices; normaliser of the diagonal torus: {nt}; torus {2 ** n}; quotient {nt // 2 ** n}")
    assert nt // 2 ** n == (2 if n == 2 else 6)
# The circle x^2 + y^2 = 1 over R: complex conjugation sends u = x + iy to x - iy = 1/u
x, y = Q(3, 5), Q(4, 5)
print(f"point (3/5, 4/5): u = 3/5 + 4/5 i, u times its conjugate = {fr(x * x + y * y)}")
fixed = [m for m in range(-5, 6) if m == -m]
print(f"characters u^m with m in -5..5 fixed by conjugation (m -> -m): {fixed}")
circle = {}
for q in (3, 5, 7, 11, 13):
    pts_c = circle[q] = sum(1 for a in range(q) for b in range(q) if (a * a + b * b) % q == 1)
    eps = 1 if pow(q - 1, (q - 1) // 2, q) == 1 else -1
    print(f"circle over F_{q}: {pts_c} points; Frobenius acts on X* by {eps:+d}; q - ({eps:+d}) = {q - eps}")
    assert pts_c == q - eps
# Figure: the weights of Ad on sl_3, drawn in the plane perpendicular to (1, 1, 1), e1 - e2 at (100, 0)
def plane(w): return (50 * (w[0] - w[1]), 50 * (w[0] + w[1] - 2 * w[2]) / 3 ** 0.5)
roots = sorted((w for w in weights if w != (0, 0, 0)), key=lambda w: plane(w)[1] * 1000 + plane(w)[0])
print("figure, roots: " + "; ".join(f"{w} ({plane(w)[0]:.2f}, {plane(w)[1]:.2f})" for w in roots))
print(f"figure, weights of k^3: " + "; ".join(f"e{i + 1} ({plane(E[i])[0]:.2f}, {plane(E[i])[1]:.2f})" for i in range(3)))
# What breaks
print(f"mistake 1, X*(T) taken as Z^3: (1, 1, 1) looks nonzero, but at t it is {fr(char((1, 1, 1), t))}")
bad = [s ** a for a in (1, 0, 0)]                # the cocharacter (1, 0, 0) at s = 5; det is the character (1, 1, 1)
print(f"mistake 2, (1, 0, 0) as a cocharacter: s = 5 gives diag({', '.join(fr(x) for x in bad)}) with det {fr(char((1, 1, 1), bad))}, not in SL_3")
assert char((1, 1, 1), bad) == 5
print(f"mistake 3, the circle called split over F_3: q - 1 = {3 - 1} points, but it has {circle[3]}")
print(f"mistake 4, mu_6 read off its points in characteristic 3: {len(mu9)} points, order 6")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
t = diag(2, 3, 1/6), det = 1
character e1 - e2 at t: 2/3; its other name (2, 0, 1): 2/3
character (1, 1, 1) at t: 1, so it is zero in X*(T) = Z^3 / Z(1, 1, 1)
cocharacter (1, -1, 0): s -> diag(s, 1/s, 1); e1 - e2 after it at s = 5: 25 = 5^2
pairing <e1 - e2, (1, -1, 0)> = 2; <(2, 0, 1), (1, -1, 0)> = 2
Ad(t) on the 9 matrix units E_11, E_12, ..., E_33: 1, 2/3, 12, 3/2, 1, 18, 1/12, 1/18, 1
weight 0 has dimension 3; nonzero weights: 6 lines
multiplicities over F_7 by orthogonality: [((0, 0), 3), ((1, 2), 1), ((1, 5), 1), ((2, 1), 1), ((4, 5), 1), ((5, 1), 1), ((5, 4), 1)]
characters among the 19682 Laurent polynomials tried: 9, each a single monomial: yes
the 36 characters of (F_7^*)^2 as vectors: rank 36 (linearly independent)
mu_6: points over F_7 6, over F_13 6, over F_9 2
distinct characters x -> x^j on those points: F_7 6 (Z/6), F_9 2 (Z/2: the 3-part is lost)
GL_2(F_3): 48 matrices; normaliser of the diagonal torus: 8; torus 4; quotient 2
GL_3(F_3): 11232 matrices; normaliser of the diagonal torus: 48; torus 8; quotient 6
point (3/5, 4/5): u = 3/5 + 4/5 i, u times its conjugate = 1
characters u^m with m in -5..5 fixed by conjugation (m -> -m): [0]
circle over F_3: 4 points; Frobenius acts on X* by -1; q - (-1) = 4
circle over F_5: 4 points; Frobenius acts on X* by +1; q - (+1) = 4
circle over F_7: 8 points; Frobenius acts on X* by -1; q - (-1) = 8
circle over F_11: 12 points; Frobenius acts on X* by -1; q - (-1) = 12
circle over F_13: 12 points; Frobenius acts on X* by +1; q - (+1) = 12
figure, roots: (-1, 0, 1) (-50.00, -86.60); (0, -1, 1) (50.00, -86.60); (-1, 1, 0) (-100.00, 0.00); (1, -1, 0) (100.00, 0.00); (0, 1, -1) (-50.00, 86.60); (1, 0, -1) (50.00, 86.60)
figure, weights of k^3: e1 (50.00, 28.87); e2 (-50.00, 28.87); e3 (0.00, -57.74)
mistake 1, X*(T) taken as Z^3: (1, 1, 1) looks nonzero, but at t it is 1
mistake 2, (1, 0, 0) as a cocharacter: s = 5 gives diag(5, 1, 1) with det 5, not in SL_3
mistake 3, the circle called split over F_3: q - 1 = 2 points, but it has 4
mistake 4, mu_6 read off its points in characteristic 3: 2 points, order 6
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`. Fractions are an i128 struct with checked multiplication, so an overflow stops the run.

```rust
// Tori: characters, cocharacters and weights -- the same check as the Python, in Rust.  No crates.
// T is the diagonal torus of SL_3: diag(t1, t2, t3) with t1 t2 t3 = 1.  A character is an exponent
// vector m in Z^3, read modulo (1, 1, 1); a cocharacter is a vector a in Z^3 with a1 + a2 + a3 = 0.
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn qmul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn qadd(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn qinv(a: Q) -> Q { q(a.d, a.n) }
fn qpow(a: Q, e: i64) -> Q { let b = if e < 0 { qinv(a) } else { a }; (0..e.abs()).fold(q(1, 1), |r, _| qmul(r, b)) }
fn fr(x: Q) -> String { if x.d > 1 { format!("{}/{}", x.n, x.d) } else { format!("{}", x.n) } }
fn chr(m: [i64; 3], t: &[Q; 3]) -> Q { (0..3).fold(q(1, 1), |r, i| qmul(r, qpow(t[i], m[i]))) }
fn mat(a: &[[Q; 3]; 3], b: &[[Q; 3]; 3]) -> [[Q; 3]; 3] {
    let mut c = [[q(0, 1); 3]; 3];
    for i in 0..3 { for j in 0..3 { for l in 0..3 { c[i][j] = qadd(c[i][j], qmul(a[i][l], b[l][j])); } } }
    c
}
fn pw(b: i64, e: i64, m: i64) -> i64 { let mut r = 1; for _ in 0..e { r = r * b % m; } r }
fn tup(w: [i64; 3]) -> String { format!("({}, {}, {})", w[0], w[1], w[2]) }
fn rank_mod(rows: &Vec<Vec<i64>>, qq: i64) -> usize {   // Gaussian elimination mod a prime
    let mut rows = rows.clone(); let mut r = 0;
    for c in 0..rows[0].len() {
        let piv = (r..rows.len()).find(|&k| rows[k][c] % qq != 0);
        let Some(piv) = piv else { continue };
        rows.swap(r, piv); let inv = pw(rows[r][c], qq - 2, qq);
        for k in 0..rows.len() {
            if k != r && rows[k][c] % qq != 0 {
                let f = rows[k][c] * inv % qq;
                let rr = rows[r].clone();
                for (x, y) in rows[k].iter_mut().zip(rr.iter()) { *x = ((*x - f * y) % qq + qq) % qq; }
            }
        }
        r += 1;
    }
    r
}
fn mul9(u: (i64, i64), v: (i64, i64)) -> (i64, i64) {
    (((u.0 * v.0 - u.1 * v.1) % 3 + 3) % 3, ((u.0 * v.1 + u.1 * v.0) % 3 + 3) % 3)
}
fn pow9(u: (i64, i64), n: i64) -> (i64, i64) { (0..n).fold((1, 0), |r, _| mul9(r, u)) }
fn normaliser(n: usize) -> (usize, usize) {
    let (mut inv, mut good) = (0, 0);
    for code in 0..3usize.pow((n * n) as u32) {
        let mut e = vec![0i64; n * n]; let mut c = code;
        for k in (0..n * n).rev() { e[k] = (c % 3) as i64; c /= 3; }
        let m: Vec<Vec<i64>> = (0..n).map(|i| e[i * n..(i + 1) * n].to_vec()).collect();
        let cols: Vec<Vec<i64>> = (0..n).map(|j| (0..n).map(|i| m[i][j]).collect()).collect();
        if rank_mod(&cols, 3) < n { continue; }
        inv += 1;                                   // m normalises iff each m d has the pattern d' m
        let ok = (0..n).all(|k| (0..1usize << n).any(|sb| {
            let s: Vec<i64> = (0..n).map(|i| if sb >> (n - 1 - i) & 1 == 1 { 2 } else { 1 }).collect();
            (0..n).all(|i| (0..n).all(|j| {
                let dj = if j == k { -1 } else { 1 };
                (m[i][j] * dj - s[i] * m[i][j]).rem_euclid(3) == 0
            }))
        }));
        if ok { good += 1; }
    }
    (inv, good)
}
fn main() {
    let t = [q(2, 1), q(3, 1), q(1, 6)];
    let e = [[1, 0, 0], [0, 1, 0], [0, 0, 1]];
    let sub = |u: [i64; 3], v: [i64; 3]| [u[0] - v[0], u[1] - v[1], u[2] - v[2]];
    println!("t = diag(2, 3, 1/6), det = {}", fr(qmul(qmul(t[0], t[1]), t[2])));
    println!("character e1 - e2 at t: {}; its other name (2, 0, 1): {}", fr(chr([1, -1, 0], &t)), fr(chr([2, 0, 1], &t)));
    println!("character (1, 1, 1) at t: {}, so it is zero in X*(T) = Z^3 / Z(1, 1, 1)", fr(chr([1, 1, 1], &t)));
    let lam = [1i64, -1, 0]; let s = q(5, 1);
    let pair = 1 * lam[0] - 1 * lam[1];
    let ls = [qpow(s, lam[0]), qpow(s, lam[1]), qpow(s, lam[2])];
    println!("cocharacter (1, -1, 0): s -> diag(s, 1/s, 1); e1 - e2 after it at s = 5: {} = 5^{}", fr(chr([1, -1, 0], &ls)), pair);
    println!("pairing <e1 - e2, (1, -1, 0)> = {}; <(2, 0, 1), (1, -1, 0)> = {}", pair, 2 * lam[0] + 0 * lam[1] + 1 * lam[2]);
    // Road 1: conjugate each matrix unit E_ij by t, exactly, and read off the scalar
    let mut dm = [[q(0, 1); 3]; 3]; let mut dinv = [[q(0, 1); 3]; 3];
    for i in 0..3 { dm[i][i] = t[i]; dinv[i][i] = qinv(t[i]); }
    let mut weights: Vec<([i64; 3], usize)> = Vec::new(); let mut adj = Vec::new();
    for i in 0..3 { for j in 0..3 {
        let mut u = [[q(0, 1); 3]; 3]; u[i][j] = q(1, 1);
        let c = mat(&mat(&dm, &u), &dinv); let scal = c[i][j];
        assert!((0..3).all(|r| (0..3).all(|k| c[r][k] == if (r, k) == (i, j) { scal } else { q(0, 1) })));
        assert!(scal == chr(sub(e[i], e[j]), &t));               // the scalar is chi_{e_i - e_j}(t)
        adj.push(fr(scal)); let w = sub(e[i], e[j]);
        match weights.iter_mut().find(|x| x.0 == w) { Some(x) => x.1 += 1, None => weights.push((w, 1)) }
    } }
    println!("Ad(t) on the 9 matrix units E_11, E_12, ..., E_33: {}", adj.join(", "));
    println!("weight 0 has dimension {}; nonzero weights: {} lines", weights.iter().find(|x| x.0 == [0, 0, 0]).unwrap().1,
             weights.iter().filter(|x| x.0 != [0, 0, 0]).count());
    // Road 2: weight multiplicities from character orthogonality on the finite torus T(F_7), 36 points
    let (p, g) = (7i64, 3i64);
    let coords = |w: [i64; 3]| ((w[0] - w[2]).rem_euclid(6), (w[1] - w[2]).rem_euclid(6));
    let mut mult: Vec<((i64, i64), i64)> = Vec::new();
    for a in 0..6 { for b in 0..6 {
        let mut total = 0;
        for x in 0..6 { for y in 0..6 {
            let tt = [pw(g, x, p), pw(g, y, p), pw(g, (-x - y).rem_euclid(6), p)];
            let trace: i64 = (0..3).map(|i| (0..3).map(|j| tt[i] * pw(tt[j], p - 2, p)).sum::<i64>()).sum();
            total += pw(g, (-a * x - b * y).rem_euclid(6), p) * trace;
        } }
        if total % p != 0 { mult.push(((a, b), total * pw(36, p - 2, p) % p)); }
    } }
    println!("multiplicities over F_7 by orthogonality: [{}]",
             mult.iter().map(|((a, b), k)| format!("(({}, {}), {})", a, b, k)).collect::<Vec<_>>().join(", "));
    let mut from_road1: Vec<((i64, i64), i64)> = weights.iter().map(|(w, k)| (coords(*w), *k as i64)).collect();
    from_road1.sort();
    assert!(mult == from_road1);                                                  // two roads agree
    // Road 3: every character of G_m^2 is a monomial: test f(st) = f(s) f(t) on (F_13^*)^2
    let pp = 13i64;
    let exps: Vec<(i64, i64)> = (-1..=1).flat_map(|a| (-1..=1).map(move |b| (a, b))).collect();
    let pts: Vec<(i64, i64)> = (1..pp).flat_map(|x| (1..pp).map(move |y| (x, y))).collect();
    let ev = |f: &[i64], u: (i64, i64)| -> i64 { f.iter().zip(exps.iter())
        .map(|(c, ex)| c * pw(u.0, ex.0.rem_euclid(12), pp) * pw(u.1, ex.1.rem_euclid(12), pp)).sum::<i64>() % pp };
    let mut found: Vec<Vec<(i64, i64)>> = Vec::new();
    for code in 1..3usize.pow(9) {
        let mut f = [0i64; 9]; let mut c = code;
        for k in (0..9).rev() { f[k] = (c % 3) as i64; c /= 3; }
        let ok = pts.iter().all(|&u| pts.iter().all(|&v| ev(&f, (u.0 * v.0 % pp, u.1 * v.1 % pp)) == ev(&f, u) * ev(&f, v) % pp));
        if ok { found.push((0..9).filter(|&k| f[k] != 0).map(|k| exps[k]).collect()); }
    }
    println!("characters among the {} Laurent polynomials tried: {}, each a single monomial: {}", 3i64.pow(9) - 1,
             found.len(), if found.iter().all(|m| m.len() == 1) { "yes" } else { "NO" });
    let mut fm: Vec<(i64, i64)> = found.iter().map(|m| m[0]).collect(); fm.sort();
    assert!(fm == exps);
    let chars36: Vec<Vec<i64>> = (0..36).map(|ab| (0..36).map(|xy| pw(g, ((ab / 6) * (xy / 6) + (ab % 6) * (xy % 6)) % 6, p)).collect()).collect();
    let r36 = rank_mod(&chars36, p);                                   // Dedekind: distinct characters are independent
    println!("the 36 characters of (F_7^*)^2 as vectors: rank {} ({})", r36, if r36 == 36 { "linearly independent" } else { "DEPENDENT" }); assert!(r36 == 36);
    // mu_6 and characteristic 3: points of x^6 = 1 over F_7, F_13 and F_9 = F_3[i], i^2 = -1
    let mu7: Vec<i64> = (1..7).filter(|&x| pw(x, 6, 7) == 1).collect();
    let mu9: Vec<(i64, i64)> = (0..3).flat_map(|a| (0..3).map(move |b| (a, b))).filter(|&u| pow9(u, 6) == (1, 0)).collect();
    let mut fun7: Vec<Vec<i64>> = (0..12).map(|j| mu7.iter().map(|&x| pw(x, j, 7)).collect()).collect();
    fun7.sort(); fun7.dedup();
    let mut fun9: Vec<Vec<(i64, i64)>> = (0..12).map(|j| mu9.iter().map(|&u| pow9(u, j)).collect()).collect();
    fun9.sort(); fun9.dedup();
    let mu13 = (1..13).filter(|&x| pw(x, 6, 13) == 1).count(); println!("mu_6: points over F_7 {}, over F_13 {}, over F_9 {}", mu7.len(), mu13, mu9.len());
    println!("distinct characters x -> x^j on those points: F_7 {} (Z/6), F_9 {} (Z/2: the 3-part is lost)", fun7.len(), fun9.len());
    assert!((mu7.len(), mu13, mu9.len()) == (6, 6, 2) && fun7.len() == 6 && fun9.len() == 2);   // char 3: x^6 - 1 = (x^2 - 1)^3
    // Rigidity: the normaliser of the diagonal torus over F_3, by brute force
    for n in [2usize, 3] {
        let (inv, nt) = normaliser(n);
        println!("GL_{}(F_3): {} matrices; normaliser of the diagonal torus: {}; torus {}; quotient {}", n, inv, nt, 1 << n, nt / (1 << n));
        assert!(nt / (1 << n) == if n == 2 { 2 } else { 6 });
    }
    // The circle x^2 + y^2 = 1 over R: complex conjugation sends u = x + iy to x - iy = 1/u
    let (x, y) = (q(3, 5), q(4, 5));
    println!("point (3/5, 4/5): u = 3/5 + 4/5 i, u times its conjugate = {}", fr(qadd(qmul(x, x), qmul(y, y))));
    let fixed: Vec<String> = (-5i64..6).filter(|&m| m == -m).map(|m| m.to_string()).collect();
    println!("characters u^m with m in -5..5 fixed by conjugation (m -> -m): [{}]", fixed.join(", "));
    let mut circle3 = 0;
    for qq in [3i64, 5, 7, 11, 13] {
        let pc = (0..qq).flat_map(|a| (0..qq).map(move |b| (a, b))).filter(|&(a, b)| (a * a + b * b) % qq == 1).count() as i64;
        if qq == 3 { circle3 = pc; }
        let eps = if pw(qq - 1, (qq - 1) / 2, qq) == 1 { 1 } else { -1 };
        println!("circle over F_{}: {} points; Frobenius acts on X* by {:+}; q - ({:+}) = {}", qq, pc, eps, eps, qq - eps);
        assert!(pc == qq - eps);
    }
    // Figure: the weights of Ad on sl_3, drawn in the plane perpendicular to (1, 1, 1), e1 - e2 at (100, 0)
    let plane = |w: [i64; 3]| (50.0 * (w[0] - w[1]) as f64, 50.0 * (w[0] + w[1] - 2 * w[2]) as f64 / 3f64.sqrt());
    let mut roots: Vec<[i64; 3]> = weights.iter().map(|x| x.0).filter(|w| *w != [0, 0, 0]).collect();
    roots.sort_by(|a, b| { let (pa, pb) = (plane(*a), plane(*b));
        (pa.1 * 1000.0 + pa.0).partial_cmp(&(pb.1 * 1000.0 + pb.0)).unwrap() });
    println!("figure, roots: {}", roots.iter().map(|w| format!("{} ({:.2}, {:.2})", tup(*w), plane(*w).0, plane(*w).1)).collect::<Vec<_>>().join("; "));
    println!("figure, weights of k^3: {}", (0..3).map(|i| format!("e{} ({:.2}, {:.2})", i + 1, plane(e[i]).0, plane(e[i]).1)).collect::<Vec<_>>().join("; "));
    // What breaks
    println!("mistake 1, X*(T) taken as Z^3: (1, 1, 1) looks nonzero, but at t it is {}", fr(chr([1, 1, 1], &t)));
    let bad = [qpow(s, 1), qpow(s, 0), qpow(s, 0)]; assert!(chr([1, 1, 1], &bad) == q(5, 1));   // (1, 0, 0) at s = 5; det = character (1, 1, 1)
    println!("mistake 2, (1, 0, 0) as a cocharacter: s = 5 gives diag({}, {}, {}) with det {}, not in SL_3", fr(bad[0]), fr(bad[1]), fr(bad[2]), fr(chr([1, 1, 1], &bad)));
    println!("mistake 3, the circle called split over F_3: q - 1 = {} points, but it has {}", 3 - 1, circle3);
    println!("mistake 4, mu_6 read off its points in characteristic 3: {} points, order 6", mu9.len());
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
t = diag(2, 3, 1/6), det = 1
character e1 - e2 at t: 2/3; its other name (2, 0, 1): 2/3
character (1, 1, 1) at t: 1, so it is zero in X*(T) = Z^3 / Z(1, 1, 1)
cocharacter (1, -1, 0): s -> diag(s, 1/s, 1); e1 - e2 after it at s = 5: 25 = 5^2
pairing <e1 - e2, (1, -1, 0)> = 2; <(2, 0, 1), (1, -1, 0)> = 2
Ad(t) on the 9 matrix units E_11, E_12, ..., E_33: 1, 2/3, 12, 3/2, 1, 18, 1/12, 1/18, 1
weight 0 has dimension 3; nonzero weights: 6 lines
multiplicities over F_7 by orthogonality: [((0, 0), 3), ((1, 2), 1), ((1, 5), 1), ((2, 1), 1), ((4, 5), 1), ((5, 1), 1), ((5, 4), 1)]
characters among the 19682 Laurent polynomials tried: 9, each a single monomial: yes
the 36 characters of (F_7^*)^2 as vectors: rank 36 (linearly independent)
mu_6: points over F_7 6, over F_13 6, over F_9 2
distinct characters x -> x^j on those points: F_7 6 (Z/6), F_9 2 (Z/2: the 3-part is lost)
GL_2(F_3): 48 matrices; normaliser of the diagonal torus: 8; torus 4; quotient 2
GL_3(F_3): 11232 matrices; normaliser of the diagonal torus: 48; torus 8; quotient 6
point (3/5, 4/5): u = 3/5 + 4/5 i, u times its conjugate = 1
characters u^m with m in -5..5 fixed by conjugation (m -> -m): [0]
circle over F_3: 4 points; Frobenius acts on X* by -1; q - (-1) = 4
circle over F_5: 4 points; Frobenius acts on X* by +1; q - (+1) = 4
circle over F_7: 8 points; Frobenius acts on X* by -1; q - (-1) = 8
circle over F_11: 12 points; Frobenius acts on X* by -1; q - (-1) = 12
circle over F_13: 12 points; Frobenius acts on X* by +1; q - (+1) = 12
figure, roots: (-1, 0, 1) (-50.00, -86.60); (0, -1, 1) (50.00, -86.60); (-1, 1, 0) (-100.00, 0.00); (1, -1, 0) (100.00, 0.00); (0, 1, -1) (-50.00, 86.60); (1, 0, -1) (50.00, 86.60)
figure, weights of k^3: e1 (50.00, 28.87); e2 (-50.00, 28.87); e3 (0.00, -57.74)
mistake 1, X*(T) taken as Z^3: (1, 1, 1) looks nonzero, but at t it is 1
mistake 2, (1, 0, 0) as a cocharacter: s = 5 gives diag(5, 1, 1) with det 5, not in SL_3
mistake 3, the circle called split over F_3: q - 1 = 2 points, but it has 4
mistake 4, mu_6 read off its points in characteristic 3: 2 points, order 6
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the matchings of Steps 1 and 4 over every field, and checks the worked numbers exactly.

- Take m in $`\mathbb{Z}^n`$. Then its character is the monomial $`t^m`$, and every character of $`\mathbb{G}_m^n`$ arises once this way.
- Take a in $`\mathbb{Z}^n`$. Then $`\lambda_a`$ is a cocharacter, every cocharacter arises once this way, and $`t^m`$ after $`\lambda_a`$ is $`s^{\langle m, a \rangle}`$.
- Take finitely generated abelian groups M and M′, and the groups $`\mathrm{Spec}\, k[M]`$ and $`\mathrm{Spec}\, k[M']`$. Then maps between those groups match group maps from M′ to M.
- At $`t`$, $`e_1 - e_2`$ and (2, 0, 1) both give 2/3, and (1, 1, 1) gives 1. Both pair to 2 with (1, −1, 0).
- Over $`\mathbb{F}_7`$, $`\mu_6`$ has 6 points, and $`x \mapsto x^j`$ for j = 0 to 5 are six different characters.
- The circle has 4, 4, 8, 12 and 12 points over $`\mathbb{F}_q`$ for q = 3, 5, 7, 11 and 13.
- In the house example, $`\mathrm{GL}_2(\mathbb{F}_3)`$ has 48 matrices, and 12 of them are upper triangular.

The weight spaces, the search for characters by brute force, the normalisers and the Galois action are left to the Python and Rust checks.

```lean
-- Tori: the characters of the split torus G_m^n over a field are exactly the monomials t^m, one for each m in Z^n, its cocharacters are Z^n paired with the characters by the dot product, and maps of diagonalisable groups match maps of their character groups with arrows reversed.
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open LaurentPolynomial

/-! The split torus `G_m^n` over a field `k` has coordinate ring the Laurent polynomials
`k[t_1^{±1}, ..., t_n^{±1}] = k[ℤ^n]` (`AddMonoidAlgebra k (Fin n → ℤ)`), with the group law
recorded by the comultiplication `t^m ↦ t^m ⊗ t^m`; the multiplicative group `G_m` has coordinate
ring `k[s, 1/s]` (`LaurentPolynomial k`, with `s = T 1`).  A homomorphism of algebraic groups
`T → G_m` is a bialgebra map `k[s, 1/s] → k[T]` the other way, determined by where it sends `s`. -/

/-- Integer vectors `a ∈ ℤ^n` are the additive maps `ℤ^n → ℤ`, via `m ↦ m ⬝ᵥ a`. -/
def intVecEquivAddHom (n : ℕ) : (Fin n → ℤ) ≃ ((Fin n → ℤ) →+ ℤ) where
  toFun a := ⟨⟨fun m => m ⬝ᵥ a, by simp⟩, fun x y => by simp [add_dotProduct]⟩
  invFun f i := f (Pi.single i 1)
  left_inv a := by funext i; simp [single_dotProduct]
  right_inv f := by
    ext i
    simp [single_dotProduct]

theorem intVecEquivAddHom_apply (n : ℕ) (a m : Fin n → ℤ) :
    intVecEquivAddHom n a m = m ⬝ᵥ a := rfl

#print axioms intVecEquivAddHom
#print axioms intVecEquivAddHom_apply

/-- **The characters of `G_m^n` are exactly the monomials, a lattice `ℤ^n`.**  Over any field `k`,
the characters `χ : G_m^n → G_m` (homomorphisms of algebraic groups, i.e. bialgebra maps
`k[s, 1/s] → k[t_1^{±1}, ..., t_n^{±1}]`) correspond one to one with the integer vectors
`m ∈ ℤ^n`, the character of `m` being the monomial `χ_m(t) = t^m = t_1^{m_1} ⋯ t_n^{m_n}`. -/
theorem characters_of_split_torus_are_monomials (k : Type*) [Field k] (n : ℕ) :
    ∃ e : (Fin n → ℤ) ≃ (LaurentPolynomial k →ₐc[k] AddMonoidAlgebra k (Fin n → ℤ)),
      ∀ m : Fin n → ℤ, e m (T 1) = AddMonoidAlgebra.single m 1 := by
  refine ⟨(zmultiplesHom (Fin n → ℤ)).trans AddMonoidAlgebra.mapDomainBialgHomEquiv, fun m => ?_⟩
  change AddMonoidAlgebra.mapDomainBialgHom k (zmultiplesHom (Fin n → ℤ) m)
    (AddMonoidAlgebra.single 1 1) = _
  rw [AddMonoidAlgebra.mapDomainBialgHom_single, zmultiplesHom_apply, one_zsmul]

/-- **Cocharacters of `G_m^n` and the pairing.**  Over any field `k`, the cocharacters
`λ : G_m → G_m^n` (bialgebra maps `k[t_1^{±1}, ..., t_n^{±1}] → k[s, 1/s]`) correspond one to one
with the integer vectors `a ∈ ℤ^n`, `λ_a(s) = (s^{a_1}, ..., s^{a_n})`; and the character `t^m`
after the cocharacter `λ_a` is `s ↦ s^{⟨m, a⟩}` with `⟨m, a⟩ = m_1 a_1 + ⋯ + m_n a_n`. -/
theorem cocharacters_of_split_torus_and_dot_product_pairing (k : Type*) [Field k] (n : ℕ) :
    ∃ e : (Fin n → ℤ) ≃ (AddMonoidAlgebra k (Fin n → ℤ) →ₐc[k] LaurentPolynomial k),
      ∀ a m : Fin n → ℤ, e a (AddMonoidAlgebra.single m 1) = T (m ⬝ᵥ a) := by
  refine ⟨(intVecEquivAddHom n).trans AddMonoidAlgebra.mapDomainBialgHomEquiv, fun a m => ?_⟩
  change AddMonoidAlgebra.mapDomainBialgHom k (intVecEquivAddHom n a)
    (AddMonoidAlgebra.single m 1) = AddMonoidAlgebra.single (m ⬝ᵥ a) 1
  rw [AddMonoidAlgebra.mapDomainBialgHom_single, intVecEquivAddHom_apply]

/-- **Diagonalisable groups match finitely generated abelian groups, with arrows reversed.**
For diagonalisable groups `D = Spec k[M]` and `D' = Spec k[M']` over a field `k`, with character
groups the finitely generated abelian groups `M` and `M'`, the homomorphisms `D → D'` (bialgebra
maps `k[M'] → k[M]`) correspond one to one with the group homomorphisms `M' → M`
(`Hom(D, D') ≅ Hom(X^*(D'), X^*(D))`), the map `f` sending each character `x^m` of `D'` to the
character `x^{f(m)}` of `D`. -/
theorem diagonalisable_homs_match_character_homs_reversed (k : Type*) [Field k]
    (M M' : Type*) [AddCommGroup M] [AddCommGroup M'] [AddGroup.FG M] [AddGroup.FG M'] :
    ∃ e : (M' →+ M) ≃ (AddMonoidAlgebra k M' →ₐc[k] AddMonoidAlgebra k M),
      ∀ (f : M' →+ M) (m : M'),
        e f (AddMonoidAlgebra.single m 1) = AddMonoidAlgebra.single (f m) 1 := by
  refine ⟨AddMonoidAlgebra.mapDomainBialgHomEquiv, fun f m => ?_⟩
  simp [AddMonoidAlgebra.mapDomainBialgHom_single]

/-! The card's worked numbers, at `t = diag(2, 3, 1/6)` in the diagonal torus of `SL_3`. -/

-- t is in SL_3: 2 × 3 × 1/6 = 1
example : (2 : ℚ) * 3 * (1 / 6) = 1 := by norm_num

-- the character e1 - e2 at t is 2/3
example : (2 : ℚ) ^ (1 : ℤ) * 3 ^ (-1 : ℤ) * (1 / 6 : ℚ) ^ (0 : ℤ) = 2 / 3 := by norm_num

-- its other name (2, 0, 1) also gives 2/3
example : (2 : ℚ) ^ (2 : ℤ) * 3 ^ (0 : ℤ) * (1 / 6 : ℚ) ^ (1 : ℤ) = 2 / 3 := by norm_num

-- (1, 1, 1) reads 1 at t: the zero character of X*(T) = Z^3 / Z(1, 1, 1)
example : (2 : ℚ) ^ (1 : ℤ) * 3 ^ (1 : ℤ) * (1 / 6 : ℚ) ^ (1 : ℤ) = 1 := by norm_num

-- the cocharacter (1, -1, 0) at s = 5 is diag(5, 1/5, 1); e1 - e2 then reads 5 / (1/5) = 25 = 5^2
example : (5 : ℚ) / (1 / 5) = 5 ^ 2 := by norm_num

-- the pairings <e1 - e2, (1, -1, 0)> = 2 and <(2, 0, 1), (1, -1, 0)> = 2
example : ![(1 : ℤ), -1, 0] ⬝ᵥ ![1, -1, 0] = 2 := by decide
example : ![(2 : ℤ), 0, 1] ⬝ᵥ ![1, -1, 0] = 2 := by decide

-- Ad(t) scales E_12, E_13, E_23 by 2/3, 12, 18
example : (2 : ℚ) / 3 = 2 / 3 ∧ (2 : ℚ) / (1 / 6) = 12 ∧ (3 : ℚ) / (1 / 6) = 18 := by norm_num

-- the 3 diagonal units (weight 0) and the 6 roots fill the 9-dimensional space
example : 3 + 6 = 9 := by norm_num

/-! `μ_6` over `F_7`: all six nonzero residues are sixth roots of 1, and `x ↦ x^j` for
`j = 0, ..., 5` are six different characters (3 has order 6), so the character group is `Z/6`. -/

example : ∀ x : ZMod 7, x ≠ 0 → x ^ 6 = 1 := by decide

example : ((Finset.univ : Finset (ZMod 7)).filter (fun x => x ^ 6 = 1)).card = 6 := by decide

example : ((Finset.univ : Finset (ZMod 13)).filter (fun x => x ^ 6 = 1)).card = 6 := by decide

example : ∀ j ∈ Finset.range 6, j ≠ 0 → (3 : ZMod 7) ^ j ≠ 1 := by decide

/-! The circle `x^2 + y^2 = 1` over `F_q` has `q - ε` points, `ε = +1` when `q ≡ 1 mod 4` and
`-1` otherwise: 4, 4, 8, 12, 12 points for `q = 3, 5, 7, 11, 13`.  A split one-dimensional torus
over `F_3` would have `3 - 1 = 2`. -/

example : ((Finset.univ : Finset (ZMod 3 × ZMod 3)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 4 := by decide

example : ((Finset.univ : Finset (ZMod 5 × ZMod 5)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 4 := by decide

example : ((Finset.univ : Finset (ZMod 7 × ZMod 7)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 8 := by decide

example : ((Finset.univ : Finset (ZMod 11 × ZMod 11)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 12 := by decide

example : ((Finset.univ : Finset (ZMod 13 × ZMod 13)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 12 := by decide

-- the point (3/5, 4/5) is on the real circle: u times its conjugate is 9/25 + 16/25 = 1
example : (3 / 5 : ℚ) ^ 2 + (4 / 5) ^ 2 = 1 := by norm_num

/-! The house example `GL_2(F_3)`: 48 invertible matrices `[[a, b], [c, d]]`, of which 12 are
upper triangular (`c = 0`). -/

example : ((Finset.univ : Finset (ZMod 3 × ZMod 3 × ZMod 3 × ZMod 3)).filter
    (fun x => x.1 * x.2.2.2 - x.2.1 * x.2.2.1 ≠ 0)).card = 48 := by decide

example : ((Finset.univ : Finset (ZMod 3 × ZMod 3 × ZMod 3 × ZMod 3)).filter
    (fun x => x.2.2.1 = 0 ∧ x.1 * x.2.2.2 - x.2.1 * x.2.2.1 ≠ 0)).card = 12 := by decide

#print axioms characters_of_split_torus_are_monomials
#print axioms cocharacters_of_split_torus_and_dot_product_pairing
#print axioms diagonalisable_homs_match_character_homs_reversed
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'intVecEquivAddHom' depends on axioms: [propext, Classical.choice, Quot.sound]
'intVecEquivAddHom_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'characters_of_split_torus_are_monomials' depends on axioms: [propext, Classical.choice, Quot.sound]
'cocharacters_of_split_torus_and_dot_product_pairing' depends on axioms: [propext, Classical.choice, Quot.sound]
'diagonalisable_homs_match_character_homs_reversed' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **A different point.** Set `t` to `[Q(5), Q(1, 2), Q(2, 5)]`. Guess the scalar on $`E_{12}`$ first. It is 10, and the weights do not move: they belong to the torus, not to the point.
> - **A field that sees too little.** In road 2, change `p, g = 7, 3` to `p, g = 3, 2`; then, in that block only, replace 36 by 4 and every other 6 by 2. Guess first: modulo 2, $`e_1 - e_2`$ and $`e_2 - e_1`$ coincide, the six roots pile onto three, the weight-0 count 3 reads as 0 mod 3, and the assert stops the run.
> - **The circle over more fields.** Add 17, 19 and 23 to the list in the circle loop. Guess first: 17 leaves remainder 1 on division by 4, so 16 points; 19 and 23 give 20 and 24.

---

## The usual mistake

> [!warning]
> **Calling every torus a product of copies of the multiplicative group over its own field.** That holds only after enlarging the field. Over $`\mathbb{R}`$ the circle $`x^2 + y^2 = 1`$ is a torus, yet it has no nonconstant real character, because conjugation sends $`x + iy`$ to its inverse. Over $`\mathbb{F}_3`$ the same circle has 4 points, where a split one-dimensional torus has 2.
>
> - **Forgetting the relation.** The SL_3 torus has characters $`\mathbb{Z}^3 / \mathbb{Z}(1, 1, 1)`$, not $`\mathbb{Z}^3`$: (1, 1, 1) reads 1 at every point, such as 2 × 3 × 1/6 = 1.
> - **Mixing the two lattices.** (1, 0, 0) is a character of $`T`$, but not a cocharacter: $`s \mapsto \mathrm{diag}(s, 1, 1)`$ has determinant 5 at s = 5.
> - **Counting points in characteristic p.** $`\mu_6`$ in characteristic 3 has 2 points over $`\mathbb{F}_9`$, but order 6 as a group scheme.
> - **Thinking "torus" means the doughnut.** $`\mathbb{G}_m(\mathbb{C})`$ is the punctured plane, which is not closed and bounded. The doughnut $`S^1 \times S^1`$ is the real points of the anisotropic torus $`S \times S`$.

---

## Where you meet it in real life

- **Particle physics.** In the quark model the approximate "flavour" symmetry that swaps the three light quarks is $`\mathrm{SU}(3)`$ (not the colour symmetry of the strong force), and its diagonal torus sorts particles by weight. On trace-zero matrices, conjugation has the six roots of the figure plus weight 0 twice: the eight mesons of the "eightfold way" sit on exactly that hexagon and its centre.
- **Quantum angular momentum.** The magnetic quantum number m is a weight of the circle of rotations about one axis acting on a state space. The states with m = −l to l are its weight spaces.
- **Toric geometry.** The torus inside a toric variety is $`\mathbb{G}_m^n`$, its characters are the exponent lattice M and its cocharacters the lattice N of the fan ([Toric varieties](../06-Schemes%20and%20Modern%20Language/13-toric-varieties.md)). The pairing on this card is the dot product there.

> **Say it back**
> A torus is a group that becomes a product of copies of the nonzero numbers once the field is big enough. Its characters are the monomials, so they form a lattice, and its cocharacters form the dual lattice. Every representation of a split torus splits into weight spaces, one for each character: conjugation on 3 by 3 matrices gives weight 0 three times and six roots. Diagonalisable groups match finitely generated abelian groups with arrows reversed, and tori are rigid, so the Weyl group is finite. Over a smaller field the Galois group acts on the lattice, and the circle over the reals, where it acts by −1, is the simplest non-split torus.

---

## What this builds on

- [Jordan decomposition in an algebraic group](05-jordan-decomposition-and-unipotent-groups.md): the diagonalisable elements, which tori are made of, as opposed to unipotent ones.
- [Group schemes](02-group-schemes-and-the-functor-of-points.md): $`\mathbb{G}_m`$ and $`\mu_n`$ by their coordinate rings, and characters as grouplike elements.
- [Toric varieties](../06-Schemes%20and%20Modern%20Language/13-toric-varieties.md): the same torus with its lattices M and N, used to build varieties.
- [Direct products](../../03-Algebra/08-Groups/07-direct-products.md): $`\mathbb{G}_m^n`$ is n copies side by side, and its lattice is the direct sum.
- [Fourier analysis on a finite abelian group](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/01-fourier-analysis-on-finite-abelian-groups.md): characters of a finite group and their orthogonality, the finite case of this card's duality.
- [The Galois correspondence](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/05-galois-groups-and-the-fundamental-theorem.md): the Galois group whose action on the lattice decides split against non-split.

## Where this goes next

- [Borel subgroups](07-borel-subgroups-and-the-flag-variety.md): the next card. A Borel subgroup is a torus with a unipotent part on top, such as the upper triangular matrices over the diagonal torus.
- [The Weyl group and the Bruhat decomposition](08-weyl-group-and-bruhat-decomposition.md): the finite group $`N(T)/T`$ from Step 5, and how it cuts the whole group into pieces.
- [Root data](09-root-data-and-reductive-groups.md): the characters, cocharacters and roots of this card, packaged as the data that classifies reductive groups.
- [Reductive groups and invariant theory](10-reductive-groups-and-invariant-theory.md): weight spaces used to find the polynomials a group leaves fixed.

A maximal torus of $`\mathrm{SL}_3`$ (one inside no larger torus) is not unique: any conjugate of the diagonal one is another. Whether every maximal torus is such a conjugate is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Humphreys, James E. *Linear Algebraic Groups*. Graduate Texts in Mathematics 21, Springer, 1975. [doi:10.1007/978-1-4684-9443-3](https://doi.org/10.1007/978-1-4684-9443-3). Chapter VI, section 16: diagonalisable groups and tori, characters, and rigidity.
- Springer, T. A. *Linear Algebraic Groups*, 2nd ed. Birkhäuser, 1998. [doi:10.1007/978-0-8176-4840-4](https://doi.org/10.1007/978-0-8176-4840-4). Chapter 3, Commutative algebraic groups: diagonalisable groups, the duality with finitely generated abelian groups, and cocharacters.
- Borel, Armand. *Linear Algebraic Groups*, 2nd ed. Graduate Texts in Mathematics 126, Springer, 1991. [doi:10.1007/978-1-4612-0941-6](https://doi.org/10.1007/978-1-4612-0941-6). Chapter III, section 8: diagonalisable groups and tori, including tori over a non-closed field and the Galois action on characters.
- Milne, J. S. *Algebraic Groups: The Theory of Group Schemes of Finite Type over a Field*. Cambridge University Press, 2017. [doi:10.1017/9781316711736](https://doi.org/10.1017/9781316711736). Chapter 12, Groups of multiplicative type: the anti-equivalence with Galois lattices, split and anisotropic tori, and the group scheme case with p-torsion.
