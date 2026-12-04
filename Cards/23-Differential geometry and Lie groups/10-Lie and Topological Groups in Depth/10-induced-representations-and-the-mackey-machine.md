# Induced representations: build a representation of a group from one of a subgroup, with Frobenius reciprocity, and Mackey's method that finds every irreducible unitary representation of the ax + b group

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Induced representations

---

## General Overview

Take a dial with five positions, 0 to 4, and do arithmetic on it with wrap-round: 4 + 3 reads 2. These five numbers with that arithmetic are the field $`\mathbb{F}_5`$. The maps $`x \mapsto ax + b`$, with a stretch $`a`$ from 1 to 4 and a shift $`b`$ from 0 to 4, shuffle the dial. There are 4 × 5 = **20** of them, and doing two in a row gives a third: they form the **affine group** of $`\mathbb{F}_5`$.

A **representation** writes each map as an invertible matrix, so that doing two maps in a row is multiplying their matrices. An **irreducible** one cannot be split into smaller ones ([Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md)). Which irreducible representations do these 20 maps have?

The five shifts $`x \mapsto x + b`$ are easy. They form a clock, and a clock's irreducible representations are its five **frequencies**: frequency $`k`$ sends shift $`b`$ to the complex number $`e^{2\pi i k b/5}`$. **Induction** builds a representation of the whole group out of one of these. It gives one coordinate to each **coset** of the shifts: a block of 5 maps sharing one stretch, so 4 coordinates. A stretch moves the coordinates around; a shift multiplies each coordinate by a phase. From frequency 1 this gives a 4-by-4 representation that cannot be split.

Add the 4 one-dimensional representations of the stretches, which ignore the shift, and the count closes: $`4 \times 1^2 + 4^2 = 20`$. A finite group's squared dimensions add to its size, so nothing is missing. **Mackey's machine** turns this into a recipe for any group built from an abelian normal piece and a complement acting on it. For the real maps $`t \mapsto at + b`$ with $`a > 0`$ it finds exactly two infinite-dimensional irreducible representations, one from positive frequencies and one from negative ones. They are the mathematics behind wavelets.

**Inducing builds a representation of a group from one of a subgroup, one copy per coset; Frobenius reciprocity says the result holds each irreducible piece exactly as often as that piece, cut down to the subgroup, holds the starting one; and for a group made of an abelian normal subgroup and a complement, Mackey's machine lists every irreducible representation, one for each orbit of frequencies and each irreducible representation of that orbit's stabiliser.**

**What kind of fact this is:** theorems. The character formula, Frobenius reciprocity and the finite Mackey machine are proved on this card in Why it works. For the real ax + b group, the card proves that the two induced representations are unitary, irreducible and different. That they and the characters are the complete list is Mackey's theorem, stated here with a named source.

### The picture: the machine run on the 20 maps

```mermaid
flowchart TB
    A["affine group of F_5<br/>20 maps x → ax + b"] --> B["the 5 shifts x → x + b<br/>frequencies k = 0, 1, 2, 3, 4"]
    B -->|"stretch a sends frequency k to k·a⁻¹"| C{"orbit of the frequency"}
    C -->|"orbit 0: every stretch fixes it"| D["4 characters of the stretches<br/>dimension 1 each"]
    C -->|"orbit 1, 2, 3, 4: no stretch fixes it"| E["induce frequency 1 from the shifts<br/>dimension 4"]
    D --> F["squares: 1 + 1 + 1 + 1 + 16 = 20"]
    E --> F
```

The shifts' frequencies fall into two orbits. Each orbit gives as many pieces as its stabiliser has irreducible representations.

---

## The formula

Notation first, in words.

- $`G`$ is a group, $`K`$ a subgroup, $`Kx`$ the coset of $`K`$ moved by a member $`x`$ (in formulas $`x`$ names a group member, not a point of the dial), and $`\sigma`$ (sigma) a representation of $`K`$ on a space $`V`$. Its **character** $`\chi_\sigma`$ (chi sub sigma) lists the trace (sum of the diagonal) of each matrix.
- A pair $`(a, b)`$ is the map $`x \mapsto ax + b`$. The product $`(a, b)(c, d)`$ means "do $`(c, d)`$, then $`(a, b)`$", which is $`(ac,\ ad + b)`$, as on [Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md).
- $`N`$ is the shifts $`(1, b)`$ and $`H`$ the stretches $`(a, 0)`$. The shifts are normal and abelian, and the group is their semidirect product $`N \rtimes H`$ ([Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md)).

The **induced representation** $`\mathrm{Ind}_K^G\,\sigma`$ lives on functions from $`G`$ to $`V`$ that follow $`\sigma`$ along $`K`$. The group acts by moving the argument:

```math
\mathrm{Ind}_K^G\,\sigma = \{\, f : G \to V \ \text{ with } \ f(\kappa x) = \sigma(\kappa)\,f(x) \ \text{ for } \kappa \text{ in } K \,\}, \qquad (\pi(g)f)(x) = f(xg)
```

**Read it aloud:** take functions on the group that, along each coset of $`K`$, are fixed by one value and the rule $`\sigma`$; the group acts by sliding where the function is read.

A function is fixed by its values at one point per coset, so the dimension is the number of cosets times $`\dim V`$. Its character is the **Frobenius formula**:

```math
\chi_{\mathrm{Ind}}(g) = \frac{1}{\lvert K\rvert} \sum_{x \in G,\ x g x^{-1} \in K} \chi_\sigma(x g x^{-1})
```

**Read it aloud:** look at every way of conjugating $`g`$ into the subgroup, add up the subgroup's character there, and divide by the subgroup's size.

**Frobenius reciprocity**, with $`\langle\ ,\ \rangle`$ the average of one character times the other's complex conjugate ([Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md)) and $`\mathrm{Res}_K\,\chi`$ the character $`\chi`$ of $`G`$ read only on $`K`$:

```math
\langle \mathrm{Ind}_K^G\,\chi_\sigma,\ \chi \rangle_G = \langle \chi_\sigma,\ \mathrm{Res}_K\,\chi \rangle_K
```

**Read it aloud:** the number of times a piece $`\chi`$ of $`G`$ sits inside the induced representation equals the number of times $`\sigma`$ sits inside $`\chi`$ cut down to $`K`$.

**The Mackey machine.** Let $`G = N \rtimes H`$ be finite with $`N`$ abelian. The characters $`\psi`$ (psi) of $`N`$ are its frequencies. $`H`$ moves them by $`(h \cdot \psi)(n) = \psi(h^{-1} n h)`$. For each orbit $`O`$ pick one $`\psi`$ in it, with stabiliser $`H_\psi`$, the members of $`H`$ that fix it. Then every irreducible representation of $`G`$ is exactly one of

```math
\mathrm{Ind}_{N \rtimes H_\psi}^{G}\,(\psi \otimes \rho), \qquad \rho \text{ an irreducible representation of } H_\psi, \qquad \dim = \lvert O\rvert \cdot \dim\rho
```

**Read it aloud:** extend the frequency to its stabiliser, twist by any irreducible representation of the stabiliser, and induce up; every irreducible arises once.

On the 20 maps the induced piece, written on functions of $`t`$ in $`\{1, 2, 3, 4\}`$, is

```math
(\pi(a, b)f)(t) = e^{2\pi i\, t b/5}\, f(ta)
```

**Read it aloud:** the stretch reads the function at $`ta`$, and the shift multiplies coordinate $`t`$ by its own phase, frequency $`t`$.

**Unitary induction** works the same way for a locally compact group (one where each point has a neighbourhood with compact closure, [Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md)). The functions must be square-integrable over the cosets, and when the coset space has no invariant measure a square-root factor corrects the rule along $`K`$. It comes from the **modular function**, the factor by which moving on the right rescales Haar measure: $`\Delta_G`$ for $`G`$, $`\Delta_K`$ for $`K`$.

```math
f(\kappa x) = \Big(\frac{\Delta_G(\kappa)}{\Delta_K(\kappa)}\Big)^{1/2} \sigma(\kappa)\, f(x), \qquad (\pi(g)f)(x) = f(xg)
```

**Read it aloud:** along each coset the function follows $`\sigma`$ times a square-root correction; the group still slides where the function is read.

Inducing from the stretches needs it: there $`\Delta_G(a, 0) = 1/a`$ and $`\Delta_K = 1`$, so the factor $`a^{-1/2}`$ keeps $`\pi(a, b)`$ unitary. For $`K = N`$ both modular functions are 1 on $`N`$, so the factor is 1, and the frequency-$`\xi`$ character $`b \mapsto e^{2\pi i \xi b}`$ of the shifts induces to

```math
(\pi_{\pm}(a, b) f)(t) = e^{\pm 2\pi i\, t b}\, f(ta) \quad \text{on } L^2\big((0, \infty),\ dt/t\big)
```

**Read it aloud:** the same formula as the finite case, with $`t`$ now any positive number, the plus sign for positive frequencies, the minus sign for negative ones, and length measured by $`dt/t`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`\lvert G\rvert`$, $`g`$, $`x`$, $`y`$ | the group, its size, members | the 20 maps $`x \mapsto ax + b`$ on $`\mathbb{F}_5`$ | more pieces to find |
| $`\mathbb{F}_5`$, $`(a, b)`$, $`z`$ | numbers 0 to 4 with wrap-round; the map $`x \mapsto ax + b`$; a point $`z`$ of the upper half-plane | $`(2, 3)`$: $`x \mapsto 2x + 3`$; $`z = 1.5 + 0.5i`$ | — |
| $`N`$, $`H`$, $`K`$; $`n`$, $`h`$, $`\kappa`$ | shifts (normal, abelian); stretches; any subgroup; a member of each | 5 shifts; 4 stretches | a bigger $`K`$ gives a smaller induced space |
| $`\sigma`$, $`V`$, $`\chi_\sigma`$ | a representation of $`K`$, its space, its character | frequency 1 on the shifts | — |
| $`\mathrm{Ind}_K^G`$, $`\pi`$, $`f`$, $`t`$ | the induced representation; its matrices; a vector in it; its coordinate | dimension 4, $`t = 1, 2, 3, 4`$ | dimension = cosets × $`\dim V`$ |
| $`\psi`$, $`k`$, $`\xi`$, $`i`$ | a frequency (character) of the shifts, its number, a real frequency; the square root of −1 | $`\psi(b) = e^{2\pi i k b/5}`$ | — |
| $`O`$, $`H_\psi`$, $`\rho`$ | an orbit of frequencies, its stabiliser, a representation of that stabiliser | orbit 1, 2, 3, 4; stabiliser of size 1 | a bigger stabiliser, more but smaller pieces |
| $`\chi`$, $`\lambda_j`$, $`m`$, $`\langle\ ,\ \rangle`$, $`\mathrm{Res}_K`$ | a character of $`G`$; the 4 characters lifted from the stretches, with $`a = 2^m`$; the averaged inner product; reading on $`K`$ only | $`\langle \chi_\pi, \chi_\pi\rangle = 1`$ | — |
| $`\pi_{\pm}`$, $`dt/t`$ | the two infinite-dimensional pieces of the real group; the stretch-invariant measure on $`t > 0`$ | $`\lVert \pi_+(2, 0.3) f\rVert^2 = 0.25`$ | — |
| $`\chi_s`$, $`s`$ | characters $`(a, b) \mapsto a^{is}`$ of the real group, for real $`s`$ | one for each real $`s`$ | — |
| $`\mu`$, $`\Delta_G`$, $`\Delta_K`$ | left Haar measure $`da\,db/a^2`$; modular functions of $`G`$ and of $`K`$ | $`\Delta_G(a, b) = 1/a`$; coefficient integral 0.125 | — |
| $`v`$, $`u`$, $`\chi_\sigma^{\circ}`$, $`T`$, $`\eta(t)`$ | proof symbols: a vector of $`V`$; a substituted variable; $`\chi_\sigma`$ set to 0 off $`K`$; an operator commuting with $`\pi_+`$; the function it multiplies by | — | — |

### When it holds

- **A finite group for the formulas with $`1/\lvert K\rvert`$.** For a locally compact group $`K`$ must be closed, and the coset space may need the modular correction. Use plain length $`dt`$ on the real coset line and $`\pi_+(2, 0.3)`$ halves the squared length of a vector, 0.25 to 0.125: no longer unitary.
- **Reciprocity as an equation of counts needs a finite (or compact) group.** For the real group, $`\pi_+`$ is induced from a frequency, yet restricted to the shifts it contains no single frequency as a vector: its frequencies form a continuum.
- **$`N`$ abelian and normal, with a complement $`H`$.** In the Heisenberg group mod 3 (27 upper unitriangular 3-by-3 matrices) the centre has no complement. The stretches' role falls to a group of 9 that fixes every frequency, and the naive recipe predicts 27 one-dimensional pieces. There are only 11 conjugacy classes, so 11 pieces ([The Heisenberg group and Stone-von Neumann](11-heisenberg-group-and-stone-von-neumann.md)).
- **For infinite groups, a tidy orbit space.** Mackey's theorem needs the orbits of frequencies to be separated by measurable sets. On the real ax + b group the orbits are a point and two half-lines, which is tidy. Where orbits wind densely, the list of irreducibles has no usable parametrisation.

---

## Why it works

### Step 0: cut a representation along the abelian piece

Restrict any representation of $`G`$ to the shifts. Their matrices commute, so the space splits into lines, each carrying one frequency. Conjugating by a stretch moves the shifts around, so a stretch carries the frequency-$`k`$ lines to frequency-$`ka^{-1}`$ lines.

So the frequencies inside one irreducible form a single orbit. Knowing what happens on one frequency's lines, and how the stretches move them, fixes everything. Inducing is the construction that rebuilds the whole from that one piece.

### Step 1: what inducing builds, and its character

Pick one point $`x_j`$ in each coset $`Kx_j`$. A function $`f`$ in the induced space is fixed by the values $`f(x_j)`$, since $`f(\kappa x_j) = \sigma(\kappa) f(x_j)`$. So the space is one copy of $`V`$ per coset, with dimension the number of cosets times $`\dim V`$.

Acting by $`g`$ moves the copy at coset $`Kx`$ to coset $`Kxg^{-1}`$, and corrects it by a matrix of $`\sigma`$. Only copies that stay on their own coset add to the trace. That gives the Frobenius formula.

<details>
<summary>Detailed proof: the Frobenius character formula</summary>

Let $`f`$ be supported on the coset $`Kx`$. Then $`\pi(g)f`$, which is $`y \mapsto f(yg)`$, is supported on $`Kxg^{-1}`$. This is the same coset exactly when $`x g x^{-1}`$ lies in $`K`$.

In that case, with $`v = f(x)`$,

$`\displaystyle (\pi(g)f)(x) = f(xg) = f\big((x g x^{-1})\,x\big) = \sigma(x g x^{-1})\,v`$

so this diagonal block is the matrix $`\sigma(x g x^{-1})`$, with trace $`\chi_\sigma(x g x^{-1})`$. Adding over the cosets gives the trace of $`\pi(g)`$.

Replacing $`x`$ by $`\kappa x`$ conjugates $`x g x^{-1}`$ by $`\kappa`$, which leaves the character unchanged. So each coset contributes the same value for all $`\lvert K\rvert`$ of its points. Summing over every $`x`$ in $`G`$ counts each coset $`\lvert K\rvert`$ times:

$`\displaystyle \chi_{\mathrm{Ind}}(g) = \frac{1}{\lvert K\rvert} \sum_{x \in G,\ x g x^{-1} \in K} \chi_\sigma(x g x^{-1})`$

</details>

On the 20 maps, with $`K = N`$ and frequency 1, the coordinates $`t = 1, 2, 3, 4`$ are the 4 cosets. A stretch $`a \neq 1`$ moves every coordinate, so its trace is 0. The shift $`b = 1`$ keeps them all and multiplies coordinate $`t`$ by $`e^{2\pi i t/5}`$. The four phases are the four non-trivial fifth roots of 1, which add to −1. The trace is therefore $`(4, -1, 0, 0, 0)`$ on the five classes: identity, shifts, $`a = 2`$, $`a = 3`$, $`a = 4`$.

### Step 2: Frobenius reciprocity

Put the Frobenius formula into the inner product on $`G`$. A character takes one value on each conjugacy class, so $`\chi(g) = \chi(x g x^{-1})`$. Renaming $`x g x^{-1}`$ as $`y`$ turns the double sum into $`\lvert G\rvert`$ copies of a sum over $`K`$ alone.

<details>
<summary>Detailed proof: reciprocity in three lines</summary>

Write $`\chi_\sigma^{\circ}`$ for $`\chi_\sigma`$ extended by 0 outside $`K`$. Then

$`\displaystyle \langle \mathrm{Ind}\,\chi_\sigma, \chi\rangle_G = \frac{1}{\lvert G\rvert\,\lvert K\rvert} \sum_{x \in G} \sum_{g \in G} \chi_\sigma^{\circ}(x g x^{-1})\,\overline{\chi(g)}`$

For fixed $`x`$, the map $`g \mapsto y = x g x^{-1}`$ runs once through $`G`$, and $`\chi(g) = \chi(y)`$. The inner sum no longer depends on $`x`$, so the outer sum gives a factor $`\lvert G\rvert`$:

$`\displaystyle \langle \mathrm{Ind}\,\chi_\sigma, \chi\rangle_G = \frac{1}{\lvert K\rvert} \sum_{y \in K} \chi_\sigma(y)\,\overline{\chi(y)} = \langle \chi_\sigma, \mathrm{Res}_K\,\chi\rangle_K`$

</details>

Check it on the stretches, with $`\sigma`$ trivial. The induced representation is the 20 maps shuffling the 5 points of the dial, and its trace counts the fixed points: $`(5, 0, 1, 1, 1)`$. Paired with the 4-dimensional character, the left side is $`5 \times 4 / 20 = 1`$. On the right, that character restricted to the stretches reads $`(4, 0, 0, 0)`$, with average $`4/4 = 1`$.

### Step 3: the 4-dimensional piece cannot be split

Its character has inner product 1 with itself:

```math
\langle \chi_\pi, \chi_\pi\rangle = \frac{1 \cdot 4^2 + 4 \cdot (-1)^2 + 15 \cdot 0^2}{20} = 1
```

A character with inner product 1 is irreducible ([Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md)).

The same fact, seen through Step 0: the shifts give its four coordinates four different frequencies, 1, 2, 3, 4. A matrix that commutes with the shifts must keep each coordinate on its own line, so it is diagonal. Commuting with the stretch by 2, which cycles the coordinates 1 → 2 → 4 → 3 → 1, makes the diagonal entries equal. By Schur's lemma the piece is irreducible.

### Step 4: the machine, and why its list is complete

Run the recipe on the 20 maps. A stretch $`a`$ sends frequency $`k`$ to $`ka^{-1}`$, so the orbits are $`\{0\}`$ and $`\{1, 2, 3, 4\}`$.

1. **Orbit 0.** All 4 stretches fix it. The stretches form a 4-clock (powers of 2: 1, 2, 4, 3), with 4 one-dimensional representations. Each, lifted to ignore the shift, is a piece: $`\lambda_j(a, b) = i^{jm}`$ when $`a = 2^m`$.
2. **Orbit 1, 2, 3, 4.** Only the identity fixes frequency 1. Inducing it from the shifts gives the 4-dimensional piece of Steps 1 to 3.

Five pieces, for five conjugacy classes, with $`4 \times 1 + 16 = 20`$.

Completeness holds in general, by a count. For each orbit, the squares of the stabiliser's irreducible dimensions add to $`\lvert H_\psi\rvert`$, and $`\lvert O\rvert \cdot \lvert H_\psi\rvert = \lvert H\rvert`$ (orbit times stabiliser):

```math
\sum_{O}\ \sum_{\rho} \big(\lvert O\rvert \dim\rho\big)^2 = \sum_{O} \lvert O\rvert^2\, \lvert H_\psi\rvert = \sum_{O} \lvert O\rvert\,\lvert H\rvert = \lvert N\rvert\,\lvert H\rvert = \lvert G\rvert
```

The third equality uses that a finite abelian group has as many frequencies as members ([Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md)). The pieces are distinct and irreducible, and their squares already add to $`\lvert G\rvert`$, so by [Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md) none is missing.

<details>
<summary>Detailed proof: each recipe piece is irreducible, and different pairs give different pieces</summary>

Restricted to $`N`$, the piece from $`(\psi, \rho)`$ holds only the frequencies in the orbit of $`\psi`$, so pieces from different orbits differ.

Inside one piece, the frequency-$`\psi`$ part is a copy of $`\rho`$, kept in place by $`N \rtimes H_\psi`$. A matrix commuting with the whole piece must keep that part (Step 0), commute with $`\rho`$ there, and is then fixed everywhere by the stretches. If $`\rho`$ is irreducible, Schur's lemma makes that part a multiple of the identity, hence the whole matrix. So the piece is irreducible, and two different $`\rho`$ give different pieces.

For this to make sense, $`\psi`$ must extend to $`N \rtimes H_\psi`$ by $`\psi(n, h) = \psi(n)`$. That uses the complement $`H`$: it is the step that fails in the Heisenberg group mod 3.

</details>

### Step 5: the real ax + b group

Now $`a > 0`$ and $`b`$ are real. The frequencies of the shifts are the real line: $`\xi`$ gives $`b \mapsto e^{2\pi i \xi b}`$. Conjugating, $`(a, 0)(1, b)(a, 0)^{-1} = (1, ab)`$, so a stretch rescales every frequency by a positive factor. The orbits are the point 0, the positive half-line and the negative half-line.

1. **Orbit 0.** The stabiliser is all the stretches, the positive reals under multiplication. Their irreducible unitary representations are $`a \mapsto a^{is}`$ for real $`s`$, so the group has the characters $`\chi_s(a, b) = a^{is}`$, a continuum of one-dimensional pieces.
2. **Positive half-line.** The stabiliser is the identity alone. Induce frequency 1 from the shifts: the result is $`\pi_+`$.
3. **Negative half-line.** The same with frequency −1 gives $`\pi_-`$.

Three things are proved here about $`\pi_{\pm}`$.

- **Unitary.** $`f(t) \mapsto f(ta)`$ keeps $`\int \lvert f\rvert^2\,dt/t`$ by the substitution $`u = ta`$, and the phase has size 1.
- **Irreducible.** See the fold.
- **Different.** On $`\pi_+`$ the shifts carry only positive frequencies, on $`\pi_-`$ only negative ones, and a matrix commuting with the group cannot move one set to the other.

<details>
<summary>Detailed proof: the commutant of the positive-frequency piece is the scalars</summary>

Let $`T`$ be a bounded operator commuting with every $`\pi_+(a, b)`$. The shifts act as multiplication by $`e^{2\pi i t b}`$. Limits of combinations of these functions (in the weak operator sense) give every bounded function of $`t`$, so $`T`$ commutes with every multiplication operator.

An operator commuting with all multiplication operators on $`L^2`$ is itself multiplication by a bounded function $`\eta(t)`$ (eta). Commuting with the stretches, $`f(t) \mapsto f(ta)`$, forces $`\eta(ta) = \eta(t)`$ for almost every $`t`$ and every $`a > 0`$. So $`\eta`$ is constant and $`T`$ is a multiple of the identity.

By the unitary Schur lemma ([Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md)), $`\pi_+`$ is irreducible. The same proof works for $`\pi_-`$.

</details>

That these and the characters $`\chi_s`$ are all the irreducible unitary representations is **Mackey's theorem** for semidirect products with abelian normal subgroup and tidy orbits (Folland, chapter 6, building on Mackey 1952). It is stated here, not proved: the proof needs the decomposition of representations by projection-valued measures, beyond this card.

Their matrix coefficients are square-integrable over the group. With the left Haar measure $`\mu = da\,db/a^2`$ and the vector $`f(t) = t e^{-t}`$:

```math
\int_G \lvert\langle \pi_+(g)f, f\rangle\rvert^2\, d\mu(g) = \lVert f\rVert^2 \int_0^\infty \frac{\lvert f(t)\rvert^2}{t^2}\,dt = 0.25 \times 0.5 = 0.125
```

**Read it aloud:** the squared overlaps of $`f`$ with all its moved copies add up to a finite number, its squared length times one fixed integral.

The coefficient itself has the closed form $`\langle \pi_+(a, b)f, f\rangle = a/(1 + a - 2\pi i b)^2`$. At $`(2, 0.1)`$ it is $`0.194992608 + 0.085425494i`$.

The ax + b group sits inside the house example. It is the upper-triangular part of SL(2, ℝ), moving the upper half-plane by $`z \mapsto az + b`$ ([SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md), [Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md)). The house matrix `[[2, 1], [1, 1]]` sends $`i`$ to $`1.5 + 0.5i`$, as does $`z \mapsto 0.5z + 1.5`$. The ax + b group reaches each point of the half-plane from $`i`$ exactly once.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| size of the group | 4 stretches × 5 shifts | 20 |
| conjugacy classes | identity; 4 shifts; 5 maps each for $`a = 2, 3, 4`$ | sizes 1, 4, 5, 5, 5 |
| orbits of frequencies | $`k \mapsto ka^{-1}`$ mod 5 | {0} and {1, 2, 3, 4} |
| stabilisers | stretches fixing 0; fixing 1 | 4 and 1 |
| induced trace at a shift | $`e^{2\pi i/5} + e^{4\pi i/5} + e^{6\pi i/5} + e^{8\pi i/5}`$ | −1 |
| induced trace at a stretch | no coordinate stays put | 0 |
| irreducible? | $`(16 + 4 \times 1)/20`$ | 1, yes |
| reciprocity from the stretches | $`5 \times 4/20`$ against $`4/4`$ | 1 = 1 |
| dimensions | four 1s and one 4 | **1 + 1 + 1 + 1 + 16 = 20** |
| real group: $`\lVert \pi_+(2, 0.3)f\rVert^2`$ | $`\int_0^\infty f(2t)^2\,dt/t`$ | 0.25 |
| square-integrable coefficient | $`0.25 \times 0.5`$ | **0.125** |

Five pieces account for all 20 squared dimensions: the affine group of $`\mathbb{F}_5`$ has exactly the 4 lifted characters and one 4-dimensional piece.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Induce frequency 0 straight from the shifts | $`\langle\chi, \chi\rangle = 4`$, not 1 | Frequency 0 has a stabiliser of size 4; the induced space is the 4 lifted characters added together |
| One piece per orbit | 2 pieces, $`1 + 16 = 17`$, not 20 | Each orbit gives one piece per irreducible representation of its stabiliser |
| The recipe on the Heisenberg group mod 3 | 27 predicted, 11 classes | The centre has no complement, so frequencies do not extend |
| Plain length $`dt`$ on the real coset line | $`\lVert \pi_+(2, 0.3)f\rVert^2 = 0.125`$, not 0.25 | $`dt`$ is not stretch-invariant; $`dt/t`$ is |

The code prints all four.

---

## Code, from first principles, and it actually runs

The scripts build the 20 maps as pairs and find their conjugacy classes by brute force. Several independent roads meet:

- The 4-dimensional character comes from the traces of explicit matrices and from the Frobenius formula.
- The Mackey count of dimensions is checked against the class count and against the orthonormality of all five characters.
- Reciprocity is checked by computing both sides for every frequency of the shifts and for the trivial character of the stretches, whose induced trace is also counted as fixed points.
- On the real group, quadrature on a log scale meets the closed-form coefficient and gives $`\lVert f\rVert^2`$ at two step sizes. A double integral over the group, at two step sizes, meets the product formula.

Complex numbers are a Rust struct.

### Python

```python
# Induced representations and the Mackey machine -- the check behind the card.
# Standard library only.  Part 1: the affine group x -> a x + b over F_5, order
# 20, built from pairs (a, b).  Part 2: the real ax + b group, by quadrature.
import cmath, math

P = 5
G = [(a, b) for a in range(1, P) for b in range(P)]          # x -> a x + b
N = [(1, b) for b in range(P)]                               # the translations
H = [(a, 0) for a in range(1, P)]                            # the stretches
w = lambda k: cmath.exp(2j * math.pi * (k % P) / P)          # 5th roots of 1
LOG2 = {1: 0, 2: 1, 4: 2, 3: 3}                              # 2 generates F_5^*

def mul(g, h):                         # do h first, then g
    return (g[0] * h[0] % P, (g[0] * h[1] + g[1]) % P)

def inv(g):
    a = next(c for c in range(1, P) if c * g[0] % P == 1)
    return (a, -a * g[1] % P)

def classes(group, mul, inv):          # conjugacy classes by brute force
    seen = []
    for g in group:
        c = sorted({mul(mul(x, g), inv(x)) for x in group})
        if c not in seen:
            seen.append(c)
    return sorted(seen)

def rep(g):                            # the induced 4-by-4 matrix: (pi f)(t) = w(t b) f(t a)
    a, b = g
    return [[w(t * b) if s == t * a % P else 0 for s in range(1, P)] for t in range(1, P)]

def matmul(x, y):
    return [[sum(x[i][k] * y[k][j] for k in range(4)) for j in range(4)] for i in range(4)]

def induce(K, psi, g):                 # Frobenius formula: (1/|K|) sum_x psi(x g x^-1)
    return sum(psi[mul(mul(x, g), inv(x))] for x in G if mul(mul(x, g), inv(x)) in K) / len(K)

def ip(chi1, chi2, group):             # <chi1, chi2> averaged over a group
    return sum(chi1(g) * chi2(g).conjugate() for g in group) / len(group)

def rnd(z):
    assert abs(z.imag) < 1e-9 and abs(z.real - round(z.real)) < 1e-9
    return round(z.real) + 0

cls = classes(G, mul, inv)
reps_ = [c[0] for c in cls]
print(f"affine group of F_5: order {len(G)}, {len(cls)} classes of sizes {[len(c) for c in cls]}")
print(f"class representatives (a, b): {reps_}")
homs = all(abs(matmul(rep(g), rep(h))[i][j] - rep(mul(g, h))[i][j]) < 1e-12
           for g in G for h in G for i in range(4) for j in range(4))
print(f"induced 4-by-4 matrices multiply like the group (400 products): {'yes' if homs else 'no'}")
trace = [rnd(sum(rep(g)[i][i] for i in range(4))) for g in reps_]
psi1 = {(1, b): w(b) for b in range(P)}
frob = [rnd(induce(N, psi1, g)) for g in reps_]
print(f"its character by traces:            {trace}")
print(f"its character by Frobenius formula: {frob}")
lams = [lambda g, k=k: 1j ** (k * LOG2[g[0]]) for k in range(4)]
pi_chi = lambda g: complex(sum(rep(g)[i][i] for i in range(4)))
irr = lams + [pi_chi]
gram = [[rnd(ip(x, y, G)) for y in irr] for x in irr]
print(f"inner products of the 5 characters: {gram}")
lhom = all(abs(l(mul(g, h)) - l(g) * l(h)) < 1e-12 for l in lams for g in G for h in G)
print(f"4 lifted characters multiply like the group (1600 products): {'yes' if lhom else 'no'}")
orbits = sorted({tuple(sorted({k * a % P for a in range(1, P)})) for k in range(P)})
stab = [sum(1 for a in range(1, P) if o[0] * a % P == o[0]) for o in orbits]
dims = [len(o) for o in orbits for _ in range(stab[orbits.index(o)])]
print(f"stretches acting on frequencies: orbits {[list(o) for o in orbits]}, stabilisers of sizes {stab}")
print(f"Mackey machine: dimensions {dims}; squares add to {sum(d * d for d in dims)}")
print(f"translations act in the 4-dim piece with frequencies {[t for t in range(1, P)]}")
for k in range(P):
    psik = {(1, b): w(k * b) for b in range(P)}
    lhs = [rnd(ip(lambda g: induce(N, psik, g), c, G)) for c in irr]
    rhs = [rnd(ip(lambda n: psik[n], c, N)) for c in irr]
    print(f"reciprocity from translations, frequency {k}: <Ind, chi> {lhs}  <psi, Res chi> {rhs}")
    assert lhs == rhs
triv = {h: 1 for h in H}
perm = [rnd(induce(H, triv, g)) for g in reps_]
fixed = [sum(1 for x in range(P) if (g[0] * x + g[1]) % P == x) for g in reps_]
lhs = [rnd(ip(lambda g: induce(H, triv, g), c, G)) for c in irr]
rhs = [rnd(ip(lambda h: 1, c, H)) for c in irr]
print(f"induced from the stretches, trivial: character {perm}, fixed points of x -> ax+b {fixed}")
print(f"reciprocity from the stretches: <Ind, chi> {lhs}  <1, Res chi> {rhs}")
print(f"usual mistake, dimension read as the subgroup's size: {len(N)} from the translations, not {trace[0]}; "
      f"{len(H)} from the stretches, not {perm[0]}")
psi0 = {n: 1 for n in N}
print(f"mistake 1, induce frequency 0 from translations: <chi, chi> = {rnd(ip(lambda g: induce(N, psi0, g), lambda g: induce(N, psi0, g), G))}, not 1")
print(f"mistake 2, one piece per orbit: {len(orbits)} pieces, squares 1 + 16 = {1 + 16}, not 20")
def hmul(g, h): return (g[0] + h[0]) % 3, (g[1] + h[1]) % 3, (g[2] + h[2] + g[0] * h[1]) % 3
def hinv(g): return (-g[0] % 3, -g[1] % 3, (-g[2] + g[0] * g[1]) % 3)
heis = [(x, y, z) for x in range(3) for y in range(3) for z in range(3)]
hcls = len(classes(heis, hmul, hinv))
print(f"mistake 3, Heisenberg mod 3 (centre has no complement): {hcls} classes, naive recipe gives 27")

def simpson(f, lo, hi, n):
    h = (hi - lo) / n
    return h / 3 * (f(lo) + f(hi) + sum((4 if i % 2 else 2) * f(lo + i * h) for i in range(1, n)))

f = lambda t: t * math.exp(-t)                               # a test signal on t > 0
norm = lambda a, n: simpson(lambda u: f(math.exp(u) * a) ** 2, -40.0, 5.0, n)   # dt/t, t = e^u
flat = lambda a: simpson(lambda u: f(math.exp(u) * a) ** 2 * math.exp(u), -40.0, 5.0, 4000)
print(f"real ax+b: |f|^2 in dt/t = {norm(1, 2000):.9f} (2000 steps), {norm(1, 4000):.9f} (4000 steps)")
print(f"|pi(2, 0.3) f|^2 in dt/t = {norm(2, 4000):.9f}")
print(f"mistake 4, measure dt instead: |f|^2 = {flat(1):.9f}, |pi(2, 0.3) f|^2 = {flat(2):.9f}")
a, b = 2.0, 0.1
cre = simpson(lambda u: math.cos(2 * math.pi * math.exp(u) * b) * f(math.exp(u) * a) * f(math.exp(u)), -40.0, 5.0, 4000)
cim = simpson(lambda u: math.sin(2 * math.pi * math.exp(u) * b) * f(math.exp(u) * a) * f(math.exp(u)), -40.0, 5.0, 4000)
closed = a / complex(1 + a, -2 * math.pi * b) ** 2
print(f"<pi({a:.1f}, {b:.1f}) f, f> by quadrature {cre:.9f} {cim:+.9f}i, closed form {closed.real:.9f} {closed.imag:+.9f}i")
def coeff_sq(al, be):                  # |<pi(a,b) f, f>|^2 da db / a^2, with a = tan(al), b = tan(be)
    q = (1 + math.tan(al)) ** 2 + 4 * math.pi ** 2 * math.tan(be) ** 2
    return 2 / (q * q * math.cos(al) ** 2 * math.cos(be) ** 2)
grid = lambda n: simpson(lambda al: simpson(lambda be: coeff_sq(al, be), 0.0, math.pi / 2, n), 0.0, math.pi / 2, n)
inv_sq = simpson(lambda u: f(math.exp(u)) ** 2 * math.exp(-u), -40.0, 5.0, 4000)
print(f"square-integrable coefficient: double integral {grid(200):.9f} (200 steps), {grid(400):.9f} (400 steps)")
print(f"product formula |f|^2 x int |f|^2/t^2 dt = {norm(1, 4000):.6f} x {inv_sq:.6f} = {norm(1, 4000) * inv_sq:.9f}")
z = (2j + 1) / (1j + 1)
print(f"house example: g = [[2, 1], [1, 1]] sends i to {z.real:.6f} {z.imag:+.6f}i; so does z -> {z.imag:.1f} z + {z.real:.1f}")

assert [len(c) for c in cls] == [1, 4, 5, 5, 5] and homs
assert trace == frob == [4, -1, 0, 0, 0]                              # two roads to the character
assert gram == [[int(i == j) for j in range(5)] for i in range(5)]    # orthonormal: all irreducible
assert lhom                                                          # the lifted maps are characters
assert trace[0] == len(G) // len(N) and perm[0] == len(G) // len(H)  # dimension = number of cosets
assert sorted(dims) == [1, 1, 1, 1, 4] and len(dims) == len(cls) and sum(d * d for d in dims) == len(G)
assert perm == fixed and lhs == rhs == [1, 0, 0, 0, 1] and hcls == 11
assert abs(norm(2, 4000) - 0.25) < 1e-9 and abs(flat(2) - 0.125) < 1e-9
assert abs(complex(cre, cim) - closed) < 1e-9
assert abs(grid(400) - norm(1, 4000) * inv_sq) < 1e-8 and abs(grid(400) - 0.125) < 1e-8
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
affine group of F_5: order 20, 5 classes of sizes [1, 4, 5, 5, 5]
class representatives (a, b): [(1, 0), (1, 1), (2, 0), (3, 0), (4, 0)]
induced 4-by-4 matrices multiply like the group (400 products): yes
its character by traces:            [4, -1, 0, 0, 0]
its character by Frobenius formula: [4, -1, 0, 0, 0]
inner products of the 5 characters: [[1, 0, 0, 0, 0], [0, 1, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, 0, 1, 0], [0, 0, 0, 0, 1]]
4 lifted characters multiply like the group (1600 products): yes
stretches acting on frequencies: orbits [[0], [1, 2, 3, 4]], stabilisers of sizes [4, 1]
Mackey machine: dimensions [1, 1, 1, 1, 4]; squares add to 20
translations act in the 4-dim piece with frequencies [1, 2, 3, 4]
reciprocity from translations, frequency 0: <Ind, chi> [1, 1, 1, 1, 0]  <psi, Res chi> [1, 1, 1, 1, 0]
reciprocity from translations, frequency 1: <Ind, chi> [0, 0, 0, 0, 1]  <psi, Res chi> [0, 0, 0, 0, 1]
reciprocity from translations, frequency 2: <Ind, chi> [0, 0, 0, 0, 1]  <psi, Res chi> [0, 0, 0, 0, 1]
reciprocity from translations, frequency 3: <Ind, chi> [0, 0, 0, 0, 1]  <psi, Res chi> [0, 0, 0, 0, 1]
reciprocity from translations, frequency 4: <Ind, chi> [0, 0, 0, 0, 1]  <psi, Res chi> [0, 0, 0, 0, 1]
induced from the stretches, trivial: character [5, 0, 1, 1, 1], fixed points of x -> ax+b [5, 0, 1, 1, 1]
reciprocity from the stretches: <Ind, chi> [1, 0, 0, 0, 1]  <1, Res chi> [1, 0, 0, 0, 1]
usual mistake, dimension read as the subgroup's size: 5 from the translations, not 4; 4 from the stretches, not 5
mistake 1, induce frequency 0 from translations: <chi, chi> = 4, not 1
mistake 2, one piece per orbit: 2 pieces, squares 1 + 16 = 17, not 20
mistake 3, Heisenberg mod 3 (centre has no complement): 11 classes, naive recipe gives 27
real ax+b: |f|^2 in dt/t = 0.250000000 (2000 steps), 0.250000000 (4000 steps)
|pi(2, 0.3) f|^2 in dt/t = 0.250000000
mistake 4, measure dt instead: |f|^2 = 0.250000000, |pi(2, 0.3) f|^2 = 0.125000000
<pi(2.0, 0.1) f, f> by quadrature 0.194992608 +0.085425494i, closed form 0.194992608 +0.085425494i
square-integrable coefficient: double integral 0.125000009 (200 steps), 0.125000002 (400 steps)
product formula |f|^2 x int |f|^2/t^2 dt = 0.250000 x 0.500000 = 0.125000000
house example: g = [[2, 1], [1, 1]] sends i to 1.500000 +0.500000i; so does z -> 0.5 z + 1.5
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Induced representations and the Mackey machine -- the same check as the
// Python, in Rust.  No crates.  Part 1: the affine group x -> a x + b over F_5,
// order 20, built from pairs (a, b).  Part 2: the real ax + b group, by quadrature.
use std::f64::consts::PI;
const P: i64 = 5;
type E = (i64, i64);

#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
impl C {
    fn add(self, o: C) -> C { C { re: self.re + o.re, im: self.im + o.im } }
    fn mul(self, o: C) -> C { C { re: self.re * o.re - self.im * o.im, im: self.re * o.im + self.im * o.re } }
    fn conj(self) -> C { C { re: self.re, im: -self.im } }
    fn scale(self, s: f64) -> C { C { re: self.re * s, im: self.im * s } }
}
const Z: C = C { re: 0.0, im: 0.0 };
fn w(k: i64) -> C { let t = 2.0 * PI * (k.rem_euclid(P) as f64) / P as f64; C { re: t.cos(), im: t.sin() } }
fn ipow(k: i64) -> C { [C { re: 1.0, im: 0.0 }, C { re: 0.0, im: 1.0 }, C { re: -1.0, im: 0.0 }, C { re: 0.0, im: -1.0 }][(k % 4) as usize] }
fn log2(a: i64) -> i64 { match a { 1 => 0, 2 => 1, 4 => 2, _ => 3 } }

fn mul(g: E, h: E) -> E { (g.0 * h.0 % P, (g.0 * h.1 + g.1) % P) }   // do h first, then g
fn inv(g: E) -> E { let a = (1..P).find(|c| c * g.0 % P == 1).unwrap(); (a, (-a * g.1).rem_euclid(P)) }

fn classes<T: Ord + Copy>(group: &[T], m: fn(T, T) -> T, i: fn(T) -> T) -> Vec<Vec<T>> {
    let mut seen: Vec<Vec<T>> = Vec::new();
    for &g in group {
        let mut c: Vec<T> = group.iter().map(|&x| m(m(x, g), i(x))).collect();
        c.sort(); c.dedup();
        if !seen.contains(&c) { seen.push(c) }
    }
    seen.sort(); seen
}
fn rep(g: E) -> Vec<Vec<C>> {                // the induced matrix: (pi f)(t) = w(t b) f(t a)
    (1..P).map(|t| (1..P).map(|s| if s == t * g.0 % P { w(t * g.1) } else { Z }).collect()).collect()
}
fn matmul(x: &[Vec<C>], y: &[Vec<C>]) -> Vec<Vec<C>> {
    (0..4).map(|i| (0..4).map(|j| (0..4).fold(Z, |s, k| s.add(x[i][k].mul(y[k][j])))).collect()).collect()
}
fn tr(g: E) -> C { let m = rep(g); (0..4).fold(Z, |s, i| s.add(m[i][i])) }
fn induce(k: &[E], psi: &dyn Fn(E) -> C, g: E, all: &[E]) -> C {   // Frobenius formula
    let mut s = Z;
    for &x in all { let y = mul(mul(x, g), inv(x)); if k.contains(&y) { s = s.add(psi(y)) } }
    s.scale(1.0 / k.len() as f64)
}
fn ip(c1: &dyn Fn(E) -> C, c2: &dyn Fn(E) -> C, group: &[E]) -> C {
    group.iter().fold(Z, |s, &g| s.add(c1(g).mul(c2(g).conj()))).scale(1.0 / group.len() as f64)
}
fn rnd(z: C) -> i64 { assert!(z.im.abs() < 1e-9 && (z.re - z.re.round()).abs() < 1e-9); z.re.round() as i64 }
fn hmul(g: (i64, i64, i64), h: (i64, i64, i64)) -> (i64, i64, i64) { ((g.0 + h.0) % 3, (g.1 + h.1) % 3, (g.2 + h.2 + g.0 * h.1) % 3) }
fn hinv(g: (i64, i64, i64)) -> (i64, i64, i64) { ((-g.0).rem_euclid(3), (-g.1).rem_euclid(3), (-g.2 + g.0 * g.1).rem_euclid(3)) }
fn simpson(f: &dyn Fn(f64) -> f64, lo: f64, hi: f64, n: usize) -> f64 {
    let h = (hi - lo) / n as f64;
    let mut s = 0.0;
    for i in 1..n { s += (if i % 2 == 1 { 4.0 } else { 2.0 }) * f(lo + i as f64 * h) }
    h / 3.0 * (f(lo) + f(hi) + s)
}
fn f(t: f64) -> f64 { t * (-t).exp() }                    // a test signal on t > 0
fn norm(a: f64, n: usize) -> f64 { simpson(&|u: f64| f(u.exp() * a).powi(2), -40.0, 5.0, n) }
fn flat(a: f64) -> f64 { simpson(&|u: f64| f(u.exp() * a).powi(2) * u.exp(), -40.0, 5.0, 4000) }
fn coeff_sq(al: f64, be: f64) -> f64 {
    let q = (1.0 + al.tan()).powi(2) + 4.0 * PI.powi(2) * be.tan().powi(2);
    2.0 / (q * q * al.cos().powi(2) * be.cos().powi(2))
}
fn grid(n: usize) -> f64 { simpson(&|al: f64| simpson(&|be: f64| coeff_sq(al, be), 0.0, PI / 2.0, n), 0.0, PI / 2.0, n) }

fn main() {
    let g_all: Vec<E> = (1..P).flat_map(|a| (0..P).map(move |b| (a, b))).collect();
    let n_sub: Vec<E> = (0..P).map(|b| (1, b)).collect();
    let h_sub: Vec<E> = (1..P).map(|a| (a, 0)).collect();
    let cls = classes(&g_all, mul, inv);
    let reps: Vec<E> = cls.iter().map(|c| c[0]).collect();
    println!("affine group of F_5: order {}, {} classes of sizes {:?}", g_all.len(), cls.len(), cls.iter().map(|c| c.len()).collect::<Vec<_>>());
    println!("class representatives (a, b): {:?}", reps);
    let homs = g_all.iter().all(|&g| g_all.iter().all(|&h| { let (x, y) = (matmul(&rep(g), &rep(h)), rep(mul(g, h)));
        (0..4).all(|i| (0..4).all(|j| { let d = x[i][j].add(y[i][j].scale(-1.0)); (d.re * d.re + d.im * d.im).sqrt() < 1e-12 })) }));
    println!("induced 4-by-4 matrices multiply like the group (400 products): {}", if homs { "yes" } else { "no" });
    let trace: Vec<i64> = reps.iter().map(|&g| rnd(tr(g))).collect();
    let frob: Vec<i64> = reps.iter().map(|&g| rnd(induce(&n_sub, &|n: E| w(n.1), g, &g_all))).collect();
    println!("its character by traces:            {:?}", trace);
    println!("its character by Frobenius formula: {:?}", frob);
    let mut irr: Vec<Box<dyn Fn(E) -> C>> = (0..4).map(|k| Box::new(move |g: E| ipow(k * log2(g.0))) as Box<dyn Fn(E) -> C>).collect();
    irr.push(Box::new(tr));
    let gram: Vec<Vec<i64>> = irr.iter().map(|x| irr.iter().map(|y| rnd(ip(x.as_ref(), y.as_ref(), &g_all))).collect()).collect();
    println!("inner products of the 5 characters: {:?}", gram);
    let lhom = irr[..4].iter().all(|l| g_all.iter().all(|&g| g_all.iter().all(|&h| {
        let d = l(mul(g, h)).add(l(g).mul(l(h)).scale(-1.0)); (d.re * d.re + d.im * d.im).sqrt() < 1e-12 })));
    println!("4 lifted characters multiply like the group (1600 products): {}", if lhom { "yes" } else { "no" });
    let mut orbits: Vec<Vec<i64>> = (0..P).map(|k| { let mut o: Vec<i64> = (1..P).map(|a| k * a % P).collect(); o.sort(); o.dedup(); o }).collect();
    orbits.sort(); orbits.dedup();
    let stab: Vec<usize> = orbits.iter().map(|o| (1..P).filter(|a| o[0] * a % P == o[0]).count()).collect();
    let dims: Vec<usize> = orbits.iter().zip(&stab).flat_map(|(o, &s)| std::iter::repeat(o.len()).take(s)).collect();
    let sq: usize = dims.iter().map(|d| d * d).sum();
    println!("stretches acting on frequencies: orbits {:?}, stabilisers of sizes {:?}", orbits, stab);
    println!("Mackey machine: dimensions {:?}; squares add to {}", dims, sq);
    println!("translations act in the 4-dim piece with frequencies {:?}", (1..P).collect::<Vec<i64>>());
    for k in 0..P {
        let psik = move |n: E| w(k * n.1);
        let ind = |g: E| induce(&n_sub, &psik, g, &g_all);
        let lhs: Vec<i64> = irr.iter().map(|c| rnd(ip(&ind, c.as_ref(), &g_all))).collect();
        let rhs: Vec<i64> = irr.iter().map(|c| rnd(ip(&psik, c.as_ref(), &n_sub))).collect();
        println!("reciprocity from translations, frequency {}: <Ind, chi> {:?}  <psi, Res chi> {:?}", k, lhs, rhs);
        assert!(lhs == rhs);
    }
    let one = |_: E| C { re: 1.0, im: 0.0 };
    let perm: Vec<i64> = reps.iter().map(|&g| rnd(induce(&h_sub, &one, g, &g_all))).collect();
    let fixed: Vec<i64> = reps.iter().map(|g| (0..P).filter(|x| (g.0 * x + g.1) % P == *x).count() as i64).collect();
    let indh = |g: E| induce(&h_sub, &one, g, &g_all);
    let lhs: Vec<i64> = irr.iter().map(|c| rnd(ip(&indh, c.as_ref(), &g_all))).collect();
    let rhs: Vec<i64> = irr.iter().map(|c| rnd(ip(&one, c.as_ref(), &h_sub))).collect();
    println!("induced from the stretches, trivial: character {:?}, fixed points of x -> ax+b {:?}", perm, fixed);
    println!("reciprocity from the stretches: <Ind, chi> {:?}  <1, Res chi> {:?}", lhs, rhs);
    println!("usual mistake, dimension read as the subgroup's size: {} from the translations, not {}; {} from the stretches, not {}",
             n_sub.len(), trace[0], h_sub.len(), perm[0]);
    let ind0 = |g: E| induce(&n_sub, &one, g, &g_all);
    println!("mistake 1, induce frequency 0 from translations: <chi, chi> = {}, not 1", rnd(ip(&ind0, &ind0, &g_all)));
    println!("mistake 2, one piece per orbit: {} pieces, squares 1 + 16 = {}, not 20", orbits.len(), 1 + 16);
    let heis: Vec<(i64, i64, i64)> = (0..27).map(|i| (i / 9, i / 3 % 3, i % 3)).collect();
    let hcls = classes(&heis, hmul, hinv).len();
    println!("mistake 3, Heisenberg mod 3 (centre has no complement): {} classes, naive recipe gives 27", hcls);

    println!("real ax+b: |f|^2 in dt/t = {:.9} (2000 steps), {:.9} (4000 steps)", norm(1.0, 2000), norm(1.0, 4000));
    println!("|pi(2, 0.3) f|^2 in dt/t = {:.9}", norm(2.0, 4000));
    println!("mistake 4, measure dt instead: |f|^2 = {:.9}, |pi(2, 0.3) f|^2 = {:.9}", flat(1.0), flat(2.0));
    let (a, b) = (2.0_f64, 0.1_f64);
    let cre = simpson(&|u: f64| (2.0 * PI * u.exp() * b).cos() * f(u.exp() * a) * f(u.exp()), -40.0, 5.0, 4000);
    let cim = simpson(&|u: f64| (2.0 * PI * u.exp() * b).sin() * f(u.exp() * a) * f(u.exp()), -40.0, 5.0, 4000);
    let d = C { re: 1.0 + a, im: -2.0 * PI * b };
    let d2 = d.mul(d);
    let closed = d2.conj().scale(a / (d2.re * d2.re + d2.im * d2.im));
    println!("<pi({:.1}, {:.1}) f, f> by quadrature {:.9} {:+.9}i, closed form {:.9} {:+.9}i", a, b, cre, cim, closed.re, closed.im);
    let inv_sq = simpson(&|u: f64| f(u.exp()).powi(2) * (-u).exp(), -40.0, 5.0, 4000);
    let (g200, g400) = (grid(200), grid(400));
    println!("square-integrable coefficient: double integral {:.9} (200 steps), {:.9} (400 steps)", g200, g400);
    println!("product formula |f|^2 x int |f|^2/t^2 dt = {:.6} x {:.6} = {:.9}", norm(1.0, 4000), inv_sq, norm(1.0, 4000) * inv_sq);
    let num = C { re: 1.0, im: 2.0 };                       // (2i + 1) / (i + 1)
    let den = C { re: 1.0, im: 1.0 };
    let z = num.mul(den.conj()).scale(1.0 / 2.0);
    println!("house example: g = [[2, 1], [1, 1]] sends i to {:.6} {:+.6}i; so does z -> {:.1} z + {:.1}", z.re, z.im, z.im, z.re);

    assert!(cls.iter().map(|c| c.len()).collect::<Vec<_>>() == vec![1, 4, 5, 5, 5] && homs);
    assert!(trace == frob && frob == vec![4, -1, 0, 0, 0]);                       // two roads to the character
    assert!(gram == (0..5).map(|i| (0..5).map(|j| (i == j) as i64).collect()).collect::<Vec<Vec<i64>>>());
    assert!(lhom);                                                                // the lifted maps are characters
    assert!(trace[0] == (g_all.len() / n_sub.len()) as i64 && perm[0] == (g_all.len() / h_sub.len()) as i64);   // dimension = cosets
    let mut sd = dims.clone(); sd.sort();
    assert!(sd == vec![1, 1, 1, 1, 4] && dims.len() == cls.len() && sq == g_all.len());
    assert!(perm == fixed && lhs == rhs && rhs == vec![1, 0, 0, 0, 1] && hcls == 11);
    assert!((norm(2.0, 4000) - 0.25).abs() < 1e-9 && (flat(2.0) - 0.125).abs() < 1e-9);
    assert!((cre - closed.re).abs() < 1e-9 && (cim - closed.im).abs() < 1e-9);
    assert!((g400 - norm(1.0, 4000) * inv_sq).abs() < 1e-8 && (g400 - 0.125).abs() < 1e-8);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
affine group of F_5: order 20, 5 classes of sizes [1, 4, 5, 5, 5]
class representatives (a, b): [(1, 0), (1, 1), (2, 0), (3, 0), (4, 0)]
induced 4-by-4 matrices multiply like the group (400 products): yes
its character by traces:            [4, -1, 0, 0, 0]
its character by Frobenius formula: [4, -1, 0, 0, 0]
inner products of the 5 characters: [[1, 0, 0, 0, 0], [0, 1, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, 0, 1, 0], [0, 0, 0, 0, 1]]
4 lifted characters multiply like the group (1600 products): yes
stretches acting on frequencies: orbits [[0], [1, 2, 3, 4]], stabilisers of sizes [4, 1]
Mackey machine: dimensions [1, 1, 1, 1, 4]; squares add to 20
translations act in the 4-dim piece with frequencies [1, 2, 3, 4]
reciprocity from translations, frequency 0: <Ind, chi> [1, 1, 1, 1, 0]  <psi, Res chi> [1, 1, 1, 1, 0]
reciprocity from translations, frequency 1: <Ind, chi> [0, 0, 0, 0, 1]  <psi, Res chi> [0, 0, 0, 0, 1]
reciprocity from translations, frequency 2: <Ind, chi> [0, 0, 0, 0, 1]  <psi, Res chi> [0, 0, 0, 0, 1]
reciprocity from translations, frequency 3: <Ind, chi> [0, 0, 0, 0, 1]  <psi, Res chi> [0, 0, 0, 0, 1]
reciprocity from translations, frequency 4: <Ind, chi> [0, 0, 0, 0, 1]  <psi, Res chi> [0, 0, 0, 0, 1]
induced from the stretches, trivial: character [5, 0, 1, 1, 1], fixed points of x -> ax+b [5, 0, 1, 1, 1]
reciprocity from the stretches: <Ind, chi> [1, 0, 0, 0, 1]  <1, Res chi> [1, 0, 0, 0, 1]
usual mistake, dimension read as the subgroup's size: 5 from the translations, not 4; 4 from the stretches, not 5
mistake 1, induce frequency 0 from translations: <chi, chi> = 4, not 1
mistake 2, one piece per orbit: 2 pieces, squares 1 + 16 = 17, not 20
mistake 3, Heisenberg mod 3 (centre has no complement): 11 classes, naive recipe gives 27
real ax+b: |f|^2 in dt/t = 0.250000000 (2000 steps), 0.250000000 (4000 steps)
|pi(2, 0.3) f|^2 in dt/t = 0.250000000
mistake 4, measure dt instead: |f|^2 = 0.250000000, |pi(2, 0.3) f|^2 = 0.125000000
<pi(2.0, 0.1) f, f> by quadrature 0.194992608 +0.085425494i, closed form 0.194992608 +0.085425494i
square-integrable coefficient: double integral 0.125000009 (200 steps), 0.125000002 (400 steps)
product formula |f|^2 x int |f|^2/t^2 dt = 0.250000 x 0.500000 = 0.125000000
house example: g = [[2, 1], [1, 1]] sends i to 1.500000 +0.500000i; so does z -> 0.5 z + 1.5
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Step 1's Frobenius formula and Step 2's reciprocity for every finite group, Step 4's orbit count, and the 20 maps' counts.

- Take a finite group $`G`$, a subgroup $`K`$, and a representation $`\sigma`$ of $`K`$ on a finite-dimensional complex space. Then the character of $`\mathrm{Ind}_K^G\,\sigma`$ is given by the Frobenius formula.
- Take the same $`G`$, $`K`$ and $`\sigma`$, and the character $`\chi`$ of any finite-dimensional complex representation of $`G`$. Then $`\langle \mathrm{Ind}_K^G\,\chi_\sigma,\ \chi \rangle_G = \langle \chi_\sigma,\ \mathrm{Res}_K\,\chi \rangle_K`$. Lean writes $`\chi(g^{-1})`$ for $`\overline{\chi(g)}`$, the same number for a finite group.
- Take a finite group $`H`$ moving a finite set of frequencies, with orbits $`O`$ and stabilisers $`H_\psi`$. Then $`\sum_{O} \lvert O\rvert^2\, \lvert H_\psi\rvert`$ is the number of frequencies times $`\lvert H\rvert`$.
- The affine group of $`\mathbb{F}_5`$ has 20 members and exactly 5 conjugacy classes.
- The stretches move frequencies 1, 2, 3, 4 as one orbit, and only $`a = 1`$ fixes frequency 1.
- Take orbit $`\{0\}`$ with stabiliser of size 4, and orbit $`\{1, 2, 3, 4\}`$ with stabiliser of size 1. Then $`1^2 \cdot 4 + 4^2 \cdot 1 = 5 \cdot 4`$, and the dimensions give $`4 \times 1^2 + 4^2 = 20`$.
- Take the character $`(4, -1, 0, 0, 0)`$ on classes of sizes 1, 4, 5, 5, 5. Then its inner product with itself is 1, and reciprocity from the stretches reads $`5 \times 4/20 = 4/4`$.

The character values, irreducibility, the induced matrices and the real ax + b group are left to the Python and Rust checks.

```lean
-- Induced representations: for a finite group, the representation induced from a subgroup has the Frobenius character formula and satisfies Frobenius reciprocity, Mackey's orbit count adds the squared dimensions up to the order of the group, and the affine group of F_5 has 20 members, 5 conjugacy classes and squared dimensions 1 + 1 + 1 + 1 + 16 = 20.
import Mathlib.RepresentationTheory.Character
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.PID

open Representation

/-- Helper: the trace of an endomorphism of `ι → V` built from blocks `A x` placed at
`(x, h x)` adds up the traces of the blocks sitting on the diagonal. -/
theorem trace_sum_single_comp_proj {ι V : Type*} [Fintype ι] [DecidableEq ι]
    [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (A : ι → V →ₗ[ℂ] V) (h : ι → ι) :
    LinearMap.trace ℂ (ι → V)
        (∑ x, LinearMap.single ℂ (fun _ => V) x ∘ₗ A x ∘ₗ LinearMap.proj (h x)) =
      ∑ x, if h x = x then LinearMap.trace ℂ V (A x) else 0 := by
  rw [map_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [LinearMap.trace_comp_comm', LinearMap.comp_assoc]
  split_ifs with hx
  · rw [hx, LinearMap.proj_comp_single_same, LinearMap.comp_id]
  · rw [LinearMap.proj_comp_single_ne ℂ (fun _ => V) _ _ hx, LinearMap.comp_zero, map_zero]

open scoped Classical in
/-- Helper: the Frobenius character formula, proved before its first use. -/
theorem coind_character_formula {G : Type*} [Group G] [Fintype G] (K : Subgroup G)
    {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (σ : Representation ℂ K V) (g : G) :
    (coind K.subtype σ).character g =
      (Nat.card K : ℂ)⁻¹ * ∑ x : G,
        if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0 := by
  have : Fintype K := Fintype.ofFinite K
  set n : ℂ := (Nat.card K : ℂ) with hn
  have hn0 : n ≠ 0 := by
    rw [hn]; exact_mod_cast Nat.card_pos.ne'
  let Φ : (G → V) →ₗ[ℂ] (G → V) := n⁻¹ • ∑ κ : K, ∑ x : G,
    LinearMap.single ℂ (fun _ => V) x ∘ₗ σ κ⁻¹ ∘ₗ LinearMap.proj (κ.1 * x * g)
  have hΦ : ∀ f x, Φ f x = n⁻¹ • ∑ κ : K, σ κ⁻¹ (f (κ.1 * x * g)) := by
    intro f x
    simp [Φ, LinearMap.sum_apply, Finset.sum_apply, Pi.single_apply]
  have hmem : ∀ f, Φ f ∈ coindV K.subtype σ := by
    intro f κ' y
    simp only [Subgroup.subtype_apply, hΦ, map_smul, map_sum]
    congr 1
    refine Fintype.sum_equiv (Equiv.mulRight κ') _ _ fun κ => ?_
    simp only [Equiv.coe_mulRight, Subgroup.coe_mul, mul_assoc, ← Module.End.mul_apply,
      ← map_mul, mul_inv_rev, mul_inv_cancel_left]
  have hres : coind K.subtype σ g = Φ.restrict (fun f _ => hmem f) := by
    ext f x
    rw [LinearMap.coe_restrict_apply, hΦ]
    have h1 : ∀ κ : K, σ κ⁻¹ (f.1 (κ.1 * x * g)) = f.1 (x * g) := by
      intro κ
      have := f.2 κ (x * g)
      simp only [Subgroup.subtype_apply] at this
      rw [mul_assoc, this, ← Module.End.mul_apply, ← map_mul, inv_mul_cancel, map_one,
        Module.End.one_apply]
    simp only [h1, Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card]
    rw [← Nat.cast_smul_eq_nsmul ℂ, ← hn, smul_smul, inv_mul_cancel₀ hn0, one_smul]
    rfl
  rw [character, hres, LinearMap.trace_restrict_eq_of_forall_mem _ _ hmem]
  have ht : ∀ κ : K, LinearMap.trace ℂ (G → V) (∑ x : G,
      LinearMap.single ℂ (fun _ => V) x ∘ₗ σ κ⁻¹ ∘ₗ LinearMap.proj (κ.1 * x * g)) =
      ∑ x : G, if κ.1 * x * g = x then σ.character κ⁻¹ else 0 := fun κ =>
    trace_sum_single_comp_proj (fun _ => σ κ⁻¹) (fun x => κ.1 * x * g)
  simp only [Φ, map_smul, map_sum, ht, smul_eq_mul]
  rw [hn]
  congr 1
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  split_ifs with hx
  · rw [Finset.sum_eq_single (⟨x * g * x⁻¹, hx⟩⁻¹ : K)]
    · split_ifs with h'
      · rw [inv_inv]
      · exact absurd (by simp [mul_assoc]) h'
    · intro κ _ hκ
      refine ite_eq_right_iff.mpr fun h => ?_
      exfalso
      apply hκ
      ext
      simp only [Subgroup.coe_inv]
      rw [eq_inv_iff_mul_eq_one]
      calc κ.1 * (x * g * x⁻¹) = (κ.1 * x * g) * x⁻¹ := by group
        _ = 1 := by rw [h, mul_inv_cancel]
    · intro h; exact absurd (Finset.mem_univ _) h
  · refine Finset.sum_eq_zero fun κ _ => ?_
    refine ite_eq_right_iff.mpr fun h => ?_
    exfalso
    apply hx
    have : x * g * x⁻¹ = κ.1⁻¹ := by
      calc x * g * x⁻¹ = κ.1⁻¹ * (κ.1 * x * g) * x⁻¹ := by group
        _ = κ.1⁻¹ := by rw [h]; group
    rw [this]
    exact K.inv_mem κ.2

/-- Frobenius reciprocity. Let G be a finite group, K a subgroup, σ a finite-dimensional complex
representation of K and ρ one of G. Induce σ to G as on the card: the functions f : G → V with
f(κ x) = σ(κ) f(x) for κ in K, with g acting by (π(g) f)(x) = f(x g). Then
⟨Ind χ_σ, χ⟩_G = ⟨χ_σ, Res_K χ⟩_K: the number of times the piece χ = χ_ρ sits inside the induced
representation equals the number of times σ sits inside χ cut down to K. Here ⟨φ, ψ⟩ is the
average of φ(g) ψ(g⁻¹), which for a finite group is the average of φ(g) times the complex
conjugate of ψ(g). -/
theorem frobenius_reciprocity {G : Type*} [Group G] [Fintype G] (K : Subgroup G) [Fintype K]
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (σ : Representation ℂ K V) (ρ : Representation ℂ G W) :
    (Nat.card G : ℂ)⁻¹ * ∑ g : G, (coind K.subtype σ).character g * ρ.character g⁻¹ =
      (Nat.card K : ℂ)⁻¹ * ∑ κ : K, σ.character κ * Representation.character (ρ.comp K.subtype) κ⁻¹ := by
  classical
  set S : ℂ := ∑ κ : K, σ.character κ * ρ.character (κ⁻¹ : K).1 with hS
  have hR : ∑ κ : K, σ.character κ * Representation.character (ρ.comp K.subtype) κ⁻¹ = S := rfl
  have hx : ∀ x : G, (∑ g : G,
      (if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0) * ρ.character g⁻¹) = S := by
    intro x
    let F : G → ℂ := fun h => if hh : h ∈ K then σ.character ⟨h, hh⟩ * ρ.character h⁻¹ else 0
    have h1 : ∀ g : G,
        (if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0) * ρ.character g⁻¹ =
          F (x * g * x⁻¹) := by
      intro g
      simp only [F]
      split_ifs with h
      · congr 1
        rw [← ρ.char_conj g⁻¹ x]
        congr 1
        group
      · simp
    simp only [h1]
    rw [Fintype.sum_equiv (MulAut.conj x).toEquiv (fun g => F (x * g * x⁻¹)) F (fun g => rfl)]
    rw [← Fintype.sum_subtype_add_sum_subtype (fun h => h ∈ K) F]
    rw [Finset.sum_eq_zero (s := Finset.univ) (f := fun h : {h // h ∉ K} => F h.1)
      (fun h _ => by simp [F, h.2]), add_zero]
    rw [hS]
    refine Finset.sum_congr (by congr 1; exact Subsingleton.elim _ _) fun κ _ => ?_
    simp [F]
  have h2 : ∀ g : G, (coind K.subtype σ).character g * ρ.character g⁻¹ =
      (Nat.card K : ℂ)⁻¹ * ∑ x : G,
        (if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0) * ρ.character g⁻¹ := by
    intro g
    rw [coind_character_formula, mul_assoc, Finset.sum_mul]
  simp only [h2, ← Finset.mul_sum]
  rw [Finset.sum_comm]
  simp only [hx, hR, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Nat.card_eq_fintype_card]
  have hG : (Nat.card G : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
  field_simp

open scoped Classical in
/-- The Frobenius character formula. For a subgroup K of a finite group G and a
finite-dimensional complex representation σ of K, the character of the induced representation
at g is found by conjugating g into K in every possible way, adding the character of σ there, and
dividing by the size of K: χ_Ind(g) = (1/|K|) ∑ over x in G with x g x⁻¹ in K of χ_σ(x g x⁻¹). -/
theorem frobenius_character_formula {G : Type*} [Group G] [Fintype G] (K : Subgroup G)
    {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (σ : Representation ℂ K V) (g : G) :
    (coind K.subtype σ).character g =
      (Nat.card K : ℂ)⁻¹ * ∑ x : G,
        if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0 := by
  exact coind_character_formula K σ g

/-- Mackey's completeness count. Let a finite group H act on a finite set X of frequencies (for
the machine, the |N| characters of the abelian normal subgroup N). Each orbit O, with the
stabiliser H_ψ of a chosen ψ in it, contributes squared dimensions adding to |O|² · |H_ψ|, and
over all orbits these add to |X| · |H|, which is |N| · |H| = |G|: no irreducible is missing. -/
theorem mackey_count {H X : Type*} [Group H] [MulAction H X] [Finite H] [Finite X] :
    ∑ᶠ O : MulAction.orbitRel.Quotient H X,
        Nat.card (MulAction.orbit H O.out) ^ 2 * Nat.card (MulAction.stabilizer H O.out) =
      Nat.card X * Nat.card H := by
  classical
  have : Fintype (MulAction.orbitRel.Quotient H X) := Fintype.ofFinite _
  rw [finsum_eq_sum_of_fintype]
  have key : ∀ O : MulAction.orbitRel.Quotient H X,
      Nat.card (MulAction.orbit H O.out) ^ 2 * Nat.card (MulAction.stabilizer H O.out) =
        Nat.card (MulAction.orbit H O.out) * Nat.card H := by
    intro O
    rw [← Subgroup.card_mul_index (MulAction.stabilizer H O.out), MulAction.index_stabilizer, Nat.card_coe_set_eq]
    ring
  simp_rw [key, ← Finset.sum_mul]
  congr 1
  rw [Nat.card_congr (MulAction.selfEquivSigmaOrbits H X), Nat.card_sigma]

-- The affine group x ↦ a x + b of F_5, as pairs (a, b): 4 stretches times 5 shifts.
example : Fintype.card ((ZMod 5)ˣ × ZMod 5) = 20 := by decide

-- Conjugating (c, d) by (a, b) gives (c, a d + (1 - c) b); this makes exactly 5 classes.
example : (Finset.univ.image (fun g : (ZMod 5)ˣ × ZMod 5 =>
    Finset.univ.image (fun x : (ZMod 5)ˣ × ZMod 5 =>
      ((g.1 : ZMod 5), (x.1 : ZMod 5) * g.2 + (1 - (g.1 : ZMod 5)) * x.2)))).card = 5 := by
  decide

-- Class sizes 1, 4, 5, 5, 5 add to 20.
example : 1 + 4 + 5 + 5 + 5 = 20 := by norm_num

-- The stretches move the nonzero frequencies as one orbit, and only a = 1 fixes frequency 1.
example : ∀ k j : ZMod 5, k ≠ 0 → j ≠ 0 → ∃ a : (ZMod 5)ˣ, j = k * a := by decide
example : ∀ a : (ZMod 5)ˣ, (1 : ZMod 5) * a = 1 → a = 1 := by decide

-- Orbit {0} with stabiliser 4 and orbit {1, 2, 3, 4} with stabiliser 1: 1² · 4 + 4² · 1 = 5 · 4.
example : 1 ^ 2 * 4 + 4 ^ 2 * 1 = 5 * 4 := by norm_num

-- Dimensions: four 1s and one 4.
example : 4 * 1 ^ 2 + 4 ^ 2 = 20 := by norm_num

-- The 4-dimensional character (4, -1, 0, 0, 0) on classes of sizes 1, 4, 5, 5, 5 has norm 1.
example : ((1 * 4 ^ 2 + 4 * (-1) ^ 2 + 15 * 0 ^ 2 : ℚ)) / 20 = 1 := by norm_num

-- Reciprocity from the stretches: 5 · 4 / 20 on G against 4 / 4 on the stretches.
example : (5 * 4 : ℚ) / 20 = 4 / 4 := by norm_num

#print axioms trace_sum_single_comp_proj
#print axioms coind_character_formula
#print axioms frobenius_reciprocity
#print axioms frobenius_character_formula
#print axioms mackey_count
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'trace_sum_single_comp_proj' depends on axioms: [propext, Classical.choice, Quot.sound]
'coind_character_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'frobenius_reciprocity' depends on axioms: [propext, Classical.choice, Quot.sound]
'frobenius_character_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'mackey_count' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Start from another frequency.** Change `psi1 = {(1, b): w(b)` to `psi1 = {(1, b): w(3 * b)`. Guess first: a new piece? Answer: no. Frequency 3 is in the same orbit, the character is still `[4, -1, 0, 0, 0]`, and the run passes.
> - **Start from frequency 0.** Make it `w(0 * b)`. Guess first: what character? Answer: `[4, 4, 0, 0, 0]`, the four lifted characters added together, and the assert on the character stops the run.
> - **Another test vector.** Change `f = lambda t: t * math.exp(-t)` to `t * t * math.exp(-t)`. Guess first: its squared length? Answer: 0.375, the product formula gives 0.375 × 0.25 = 0.09375, and the assert pinned to 0.25 stops the run.

---

## The usual mistake

> [!warning]
> **Expecting an induced representation to be irreducible.** Inducing builds a representation, not an irreducible one. It is irreducible when no stretch fixes the starting frequency. Induce frequency 0 from the shifts and the result has $`\langle\chi, \chi\rangle = 4`$: it is the four lifted characters stacked together.
>
> - **Dimension read as the subgroup's size.** That gives 5 from the shifts, not 4, and 4 from the stretches, not 5. The dimension is the number of cosets: 20/5 = 4 and 20/4 = 5.
> - **Counting orbits instead of pieces.** Two orbits, but five pieces: squares $`1 + 16 = 17`$ would leave 3 of the 20 unaccounted for.
> - **The wrong measure on the cosets.** With $`dt`$ in place of $`dt/t`$, stretching by 2 halves a squared length, 0.25 to 0.125, and the induced action is no longer unitary.
> - **Running the recipe without a complement.** On the Heisenberg group mod 3 it predicts 27 one-dimensional pieces; the group has 11 conjugacy classes.

---

## Where you meet it in real life

- **Wavelets.** A continuous wavelet transform compares a signal with stretched and shifted copies of one wavelet: it is the matrix coefficient $`\langle \pi_+(a, b) f, \cdot\rangle`$. The integral 0.125 above, finite, is why the signal can be rebuilt. The factor 0.5 is the wavelet's admissibility constant, where $`f(t)`$ is $`\sqrt t`$ times the wavelet's spectrum.
- **Electrons in crystals.** The lattice of translations is an abelian normal subgroup of a crystal's symmetry group. Its frequencies are the wave vectors of Bloch waves. The rotations that fix a wave vector form its stabiliser, the "little group". For a symmorphic crystal (symmetries split as translations times rotations about one point) the irreducible representations are induced from it.
- **Particle physics.** The symmetries of special relativity are spacetime translations with Lorentz transformations acting on them. Their frequencies are energy-momentum vectors, and the orbits are the mass shells. The stabiliser's representations give a particle's spin, so the machine lists the possible elementary particles.
- **SL(2, ℝ).** Its principal series are induced from the upper-triangular subgroup, the ax + b group with a sign, as on [Unitary representations of SL(2, R)](12-unitary-representations-of-sl2r.md).

> **Say it back**
> Inducing builds a representation of a group from one of a subgroup: one copy per coset, moved by the group and corrected by the subgroup. Its character is the Frobenius formula, and reciprocity says it holds each irreducible piece as often as that piece, cut down to the subgroup, holds the starting one. For a group made of an abelian normal subgroup and a complement, each orbit of frequencies and each irreducible representation of its stabiliser give exactly one irreducible piece. On the 20 maps $`x \mapsto ax + b`$ of $`\mathbb{F}_5`$ that is four characters and one 4-dimensional piece, $`4 + 16 = 20`$. On the real ax + b group it is a line of characters and two infinite-dimensional pieces, one for positive and one for negative frequencies.

---

## What this builds on

- [Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md): unitary representations on Hilbert spaces, irreducibility, and the unitary Schur lemma used in Step 5.
- [Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md): irreducible pieces match conjugacy classes, and their squared dimensions add to the group's size, which closes the count in Step 4.
- [Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md): the inner product of characters, and why inner product 1 means irreducible.
- [Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md): the group built from a normal piece and a complement acting on it, here shifts and stretches.
- [Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md): the left measure $`da\,db/a^2`$ on the ax + b group, its modular function, and the stretch-invariant $`dt/t`$.
- [Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md): the frequencies of an abelian group, five for the 5-clock and a line for the real line.

## Where this goes next

- [The Heisenberg group and Stone-von Neumann](11-heisenberg-group-and-stone-von-neumann.md): the machine run with the abelian normal subgroup chosen to have a complement, giving the one representation of quantum mechanics' position and momentum for each nonzero central frequency.
- [Unitary representations of SL(2, R)](12-unitary-representations-of-sl2r.md): the principal series, induced from the upper-triangular subgroup that contains the ax + b group.
- [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md): matrix coefficients of SL(2, ℝ)'s nontrivial irreducible representations decay at infinity; on the ax + b group above they are even square-integrable.

This card lists the pieces when the frequencies' orbits are tidy, but leaves open what an irreducible representation looks like when they are not, as for groups whose orbits wind densely.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Serre, Jean-Pierre. *Linear Representations of Finite Groups*. Graduate Texts in Mathematics 42, Springer, 1977. [Publisher page](https://doi.org/10.1007/978-1-4684-9458-7). Chapter 7: induced representations, the character formula and Frobenius reciprocity; section 8.2: the method of little groups for a semidirect product by an abelian group.
- Mackey, George W. "Induced representations of locally compact groups I." *Annals of Mathematics* 55 (1952), 101–139. [DOI](https://doi.org/10.2307/1969423). Unitary induction for locally compact groups, with its modular correction.
- Folland, Gerald B. *A Course in Abstract Harmonic Analysis*, 2nd ed. CRC Press, 2016. [Publisher page](https://doi.org/10.1201/b19172). Chapter 6: induced representations, the Mackey machine for semidirect products, and the ax + b group worked out.
- Grossmann, A., J. Morlet and T. Paul. "Transforms associated to square integrable group representations. I. General results." *Journal of Mathematical Physics* 26 (1985), 2473–2479. [DOI](https://doi.org/10.1063/1.526761). Square-integrable representations of the ax + b group and the continuous wavelet transform.
