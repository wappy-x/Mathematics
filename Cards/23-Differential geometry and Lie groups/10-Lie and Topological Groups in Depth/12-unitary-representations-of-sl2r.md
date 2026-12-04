# Unitary representations of SL(2, R): rotation-weight ladders that step by two, and Bargmann's list of principal, complementary and discrete series

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Unitary representations of SL(2, R)

---

## General Overview

The matrix $`g = [[2, 1], [1, 1]]`$ has determinant 1, so it lies in $`G = SL(2, \mathbb{R})`$: the group of real 2 by 2 matrices of determinant 1. It moves the upper half-plane $`\mathbb{H}`$ (complex numbers $`z = x + iy`$ with height $`y > 0`$) by $`z \mapsto (2z + 1)/(z + 1)`$. It slides points along the geodesic from $`(1 - \sqrt 5)/2 \approx -0.6180`$ to $`(1 + \sqrt 5)/2 \approx 1.6180`$, by a hyperbolic distance $`2\,\mathrm{arccosh}(3/2) \approx 1.9248`$ ([SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md)).

Moving the points moves the functions on them too. That turns every matrix of the group into an operator on an infinite-dimensional space of functions: a **representation**, written $`\rho`$. It is **unitary** when it keeps each function's total size, the square root of the integral of its squared absolute value. Vibrations of a hyperbolic drum, modular forms and quantum systems with this symmetry all live in such spaces.

The question is which unitary representations exist. The answer, found by Valentine Bargmann in 1947, is a short list. Each entry is a **ladder**: functions sorted by how they turn under rotations about the point $`i`$, joined by a step-up and a step-down operator that change the turning number by 2. Three ladders show the whole story:

- **A vibration mode.** The first Maass cusp form on the modular surface (a wave on the hyperbolic plane that repeats under the whole-number matrices) has Laplacian eigenvalue $`\lambda = 91.1413`$: the hyperbolic Laplacian (the operator that measures how a function bends, as for a drum) multiplies this wave by 91.1413. Its ladder runs forever both ways through the even turning numbers. Every step has positive length, so it is unitary: the **principal series**.
- **A modular form.** The weight-4 Eisenstein series $`E_4`$ starts a ladder at turning number 4 that climbs 4, 6, 8, … and never comes down. That ladder is unitary too, with its own inner product: the **discrete series** $`D_4^+`$.
- **A failure.** A two-sided ladder of even turning numbers with $`\lambda = -1`$ hangs together, but some of its steps have negative squared length. No inner product makes it unitary.

**A unitary representation of SL(2, R) is a ladder of rotation weights stepping by two, the Casimir (an operator that commutes with the whole group) fixes one number λ for the whole ladder, and the demand that every step has positive squared length, r_n = λ + n(n + 2)/4 > 0, leaves exactly Bargmann's list: the trivial one, the principal series (λ ≥ 1/4), the complementary series (0 < λ < 1/4, even weights only) and the discrete series, one-sided ladders from weight k with λ = (k/2)(1 − k/2).**

**What kind of fact this is:** a theorem. The ladder algebra and the positivity test are proved on this card in Why it works. Three analytic facts are stated and cited from Lang and from Howe and Tan, not proved: that a unitary representation is fixed by its ladder, that the Casimir acts by one number on an irreducible one, and that every ladder passing the test really comes from a unitary representation of the group.

### The picture: one ladder that breaks into three

The two-sided even ladder with $`\lambda = -2`$ is the clearest case. Its step lengths are zero at two places, so it falls into three pieces. Each label is a turning number, and each arrow carries the squared length $`r_n`$ of the step.

```mermaid
flowchart LR
    m6["-6"] -- "4" --> m4["-4"]
    m4 -. "0: broken" .-> m2["-2"]
    m2 -- "-2" --> z0["0"]
    z0 -- "-2" --> p2["2"]
    p2 -. "0: broken" .-> p4["4"]
    p4 -- "4" --> p6["6"]
    p6 -- "10" --> p8["8"]
    p8 -- "18" --> more["…"]
```

The right piece, weights 4, 6, 8, …, has every step positive: it is $`D_4^+`$, the ladder of a weight-4 modular form. The left piece is its mirror, $`D_4^-`$. The middle piece, weights −2, 0, 2, is the 3-dimensional representation of [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md); its steps are negative, so it is not unitary.

---

## The formula

Notation first, in words.

- $`K = SO(2)`$ is the subgroup of rotations about the point $`i`$, the $`K`$ of [Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md). Its generator is $`W = [[0, 1], [-1, 0]]`$, and the rotation by angle $`\theta`$ is $`\exp(\theta W) = [[\cos\theta, \sin\theta], [-\sin\theta, \cos\theta]]`$. [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md) turns the other way: its $`k_\theta`$ is $`\exp(-\theta W)`$.
- A **weight vector** $`v_n`$ of **weight** $`n`$ (the overview's turning number) is a vector that a rotation by angle $`\theta`$ multiplies by $`e^{in\theta}`$. Since a full turn changes nothing, $`n`$ is a whole number.
- $`H' = -iW`$ reads the weight: $`H' v_n = n\, v_n`$.
- $`E_+ = \tfrac12(H_0 + iV)`$ and $`E_- = \tfrac12(H_0 - iV)`$, with $`H_0 = [[1, 0], [0, -1]]`$ and $`V = [[0, 1], [1, 0]]`$, are the step-up and step-down operators. They obey the same brackets as the $`H, E, F`$ of [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md): $`[H', E_\pm] = \pm 2E_\pm`$ and $`[E_+, E_-] = H'`$. So $`E_+`$ raises the weight by 2 and $`E_-`$ lowers it by 2.
- The **Casimir** $`\Omega = -\tfrac14(H'^2 + 2E_+E_- + 2E_-E_+)`$ is minus a quarter of that card's $`C`$. It commutes with the whole group, so on an irreducible representation it is one number, $`\lambda`$. On functions on $`\mathbb{H}`$ it is the hyperbolic Laplacian.

The ladder rule:

```math
r_n = \frac{\lVert E_+ v_n \rVert^2}{\lVert v_n \rVert^2} = \lambda + \frac{n(n+2)}{4} = \Bigl(\frac n2 + s\Bigr)\Bigl(\frac n2 + 1 - s\Bigr), \qquad \lambda = s(1 - s)
```

**Read it aloud:** the squared length gained by stepping up from weight n is the Casimir number plus n times n plus 2 over four; a unitary ladder needs it positive at every step it takes, and zero exactly where the ladder stops.

For the vibration mode, $`\lambda = 91.1413`$, and the step up from weight 0 has squared length $`r_0 = 91.1413`$, from weight 2 it is $`r_2 = 93.1413`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G = SL(2, \mathbb{R})`$; $`g`$; $`K = SO(2)`$; $`\theta`$ | real 2 by 2 matrices of determinant 1, the group; one of them; the rotations about $`i`$; a rotation angle | $`g = [[2, 1], [1, 1]]`$, trace 3 | — |
| $`\mathbb{H}`$; $`z = x + iy`$ | the upper half-plane; a point of it, with height $`y`$ | $`z = 0.3 + 1.1i`$ | — |
| $`\rho`$ | the representation: group member to operator on functions (the wing's letter, which leaves $`\pi`$ for the circle constant); the code writes `drho(X)` for how an algebra member $`X`$ acts | functions on $`\mathbb{H}`$, moved by $`g`$ | — |
| $`W`$; $`H'`$; $`H_0`$, $`V`$ | the rotation generator; $`-iW`$, the weight reader; two more members of the algebra | $`H' v_n = n v_n`$ | — |
| $`E_+`$, $`E_-`$ | step up and step down by 2 in weight | $`E_+ v_0`$ has weight 2 | — |
| $`n`$; $`v_n`$ | a weight: how many times a vector turns in one full rotation; a vector of that weight | $`n = 4`$ for $`E_4`$ | one rung higher |
| $`\Omega`$; $`\lambda`$; $`C`$ | the Casimir; its one number on a ladder; the sl(2) card's Casimir, $`C = -4\Omega`$ | 91.1413, −2, −1 | longer steps $`r_n`$ |
| $`s`$; $`t`$ | the label with $`\lambda = s(1-s)`$; $`s = \tfrac12 + it`$ on the principal series | $`t = 9.5337`$; $`s = 39/64`$; $`s = 2`$ | $`\lambda = \tfrac14 + t^2`$ grows |
| $`r_n`$ | squared length of the step from weight $`n`$ to $`n + 2`$ | $`r_4 = 4`$ on $`D_4^+`$ | — |
| $`\Delta`$; $`\Delta_k`$ | the positive hyperbolic Laplacian $`-y^2(\partial_x^2 + \partial_y^2)`$, equal to $`-\Delta_g`$ of wing 08's sign; its weight-$`k`$ form, with $`+\,iky\,\partial_x`$ added | $`\Delta y^s = s(1-s)\,y^s`$ | — |
| $`k`$; $`D_k^\pm`$; $`f`$, $`F`$; $`E_4`$ | a discrete-series weight; the ladders $`k, k+2, \ldots`$ and $`-k, -k-2, \ldots`$; a weight-$`k`$ modular form and its vector $`y^{k/2} f`$; the weight-4 Eisenstein series | $`D_4^+`$ from $`E_4`$, $`\lambda = -2`$ | $`\lambda = (k/2)(1 - k/2)`$ falls |

Here $`\Delta`$ is a Laplacian, not Ramanujan's cusp form or a mass gap, and $`K`$ is the rotation subgroup, not a curvature.

### When it holds

- **Unitary, so real algebra members act skew-adjointly** (an operator $`A`$ is skew-adjoint when $`\langle Au, v\rangle = -\langle u, Av\rangle`$). That gives $`E_+^* = -E_-`$ and makes $`r_n`$ a squared length. Drop unitarity and the 2-dimensional representation, with $`\lambda = -0.75`$, has $`r_{-1} = -1`$: a legal ladder, but not a unitary one.
- **Irreducible**, so the Casimir is one number. A reducible space can mix ladders with different $`\lambda`$, and the rule then applies to each piece separately.
- **The real group SL(2, R), not a cover of it.** Weights are whole numbers because a full rotation is the identity. On the universal cover weights can be any real numbers, and Bargmann's list grows.
- **The ladder decides only the infinitesimal shape.** The step from ladder back to group is analytic: the vectors of finite weight expansion are dense, and their ladder determines the representation (Lang, chapter VI). This card uses that fact and does not prove it.

---

## Why it works

### Step 0: the compact rotations sort, the noncompact directions move

Rotations about $`i`$ form a circle, a compact group. Any unitary representation of a circle splits into pieces where a rotation by $`\theta`$ multiplies by $`e^{in\theta}`$, just as a periodic signal splits into Fourier modes. So every vector is a sum of weight vectors, and weights are whole numbers.

The rest of the group is noncompact: it stretches and shears. Its two directions $`H_0`$ and $`V`$, recombined as $`E_\pm`$, move weight vectors by exactly 2, by the bracket $`[H', E_\pm] = \pm 2E_\pm`$, as in [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md). The new feature is that nothing forces the ladder to stop. A finite space had to run out of room; a Hilbert space never does.

### Step 1: unitarity turns the step-down into minus the adjoint

In a unitary representation each real algebra member $`X`$ acts skew-adjointly, since $`e^{tX}`$ keeps lengths. $`H_0`$ and $`V`$ are real, so

```math
E_+^* = \tfrac12(H_0 + iV)^* = \tfrac12(-H_0 + iV) = -E_-.
```

$`W`$ is real too, so $`H' = -iW`$ is self-adjoint, and weights are real, as Step 0 found. The check confirms $`E_+^* = -E_-`$ on a built model of the principal series.

### Step 2: the Casimir is one number, and the ladder carries it

$`\Omega`$ brackets to zero with $`H'`$, $`E_+`$ and $`E_-`$, by the same short calculation as for $`C`$ on the sl(2) card. On an irreducible unitary representation it then acts as one number $`\lambda`$ (Howe and Tan, chapter II, prove the infinite-dimensional version of Schur's lemma needed here).

Rewrite $`C = H'^2 + 2E_+E_- + 2E_-E_+`$ using $`E_+E_- = E_-E_+ + H'`$:

```math
C = H'^2 + 2H' + 4E_-E_+, \qquad\text{so}\qquad E_-E_+ v_n = -\Bigl(\lambda + \frac{n(n+2)}{4}\Bigr) v_n .
```

The step up and back down returns $`v_n`$ times a fixed number. So each weight appears at most once in an irreducible ladder: the vectors $`E_+^j v_n`$ and $`E_-^j v_n`$ already span a piece the algebra keeps.

### Step 3: positivity is a test on every rung

Combine Steps 1 and 2:

```math
\lVert E_+ v_n \rVert^2 = \langle E_+ v_n, E_+ v_n\rangle = -\langle E_- E_+ v_n, v_n\rangle = r_n \lVert v_n\rVert^2 .
```

A squared length cannot be negative. So a unitary ladder needs $`r_n \geq 0`$ at every rung, with $`r_n = 0`$ exactly where $`E_+`$ kills a vector: the top of a ladder going down. Lowering gives the mirror condition, $`r_{n-2} \geq 0`$, with zero at a bottom.

<details>
<summary>Detailed proof: the factorised form of r_n</summary>

Put $`\lambda = s(1 - s) = \tfrac14 - (s - \tfrac12)^2`$. Then

$`\displaystyle r_n = \frac{n^2 + 2n + 1}{4} - \Bigl(s - \frac12\Bigr)^2 = \Bigl(\frac{n+1}{2}\Bigr)^2 - \Bigl(s - \frac12\Bigr)^2 .`$

A difference of squares factors:

$`\displaystyle r_n = \Bigl(\frac{n+1}{2} - s + \frac12\Bigr)\Bigl(\frac{n+1}{2} + s - \frac12\Bigr) = \Bigl(\frac n2 + 1 - s\Bigr)\Bigl(\frac n2 + s\Bigr).`$

It vanishes exactly at $`n = 2s - 2`$ and at $`n = -2s`$. Both are whole numbers of the ladder's parity only when $`s`$ is a whole number (even weights) or a whole number plus one half (odd weights). Otherwise the two-sided ladder never breaks, so it is irreducible.

</details>

### Step 4: solve the test, and Bargmann's list falls out

Run through the cases.

- **Two-sided, even weights.** The smallest step is at $`n = 0`$ or $`n = -2`$, both equal to $`\lambda`$. So unitary and irreducible means $`\lambda > 0`$. With $`\lambda \geq \tfrac14`$, $`s = \tfrac12 + it`$ and $`\lambda = \tfrac14 + t^2`$: the **principal series**. With $`0 < \lambda < \tfrac14`$, $`s`$ is real between 0 and 1: the **complementary series**.
- **Two-sided, odd weights.** The smallest step is at $`n = -1`$, equal to $`\lambda - \tfrac14`$. So $`\lambda > \tfrac14`$: the odd principal series, and nothing complementary.
- **One-sided, from a lowest weight $`k`$.** $`E_-`$ kills $`v_k`$, so $`r_{k-2} = 0`$, which fixes $`s = k/2`$ and $`\lambda = (k/2)(1 - k/2)`$. Above that, $`r_n = (n/2 + 1 - k/2)(n/2 + k/2)`$ is positive for every $`n \geq k`$ once $`k \geq 1`$: the **discrete series** $`D_k^+`$. Its mirror is $`D_k^-`$.
- **Finite.** Both ends stop. Then some step in the middle is negative, as the $`-2`$ steps of the picture show, unless the ladder is the single weight 0 with $`\lambda = 0`$: the **trivial** representation.

| Name | Weights | $`\lambda`$ | $`s`$ |
| --- | --- | --- | --- |
| trivial | 0 only | 0 | 0 or 1 |
| principal series, even | all even | $`\tfrac14 + t^2 \geq \tfrac14`$ | $`\tfrac12 + it`$ |
| principal series, odd | all odd | $`\tfrac14 + t^2 > \tfrac14`$ | $`\tfrac12 + it`$, $`t > 0`$ |
| complementary series | all even | between 0 and $`\tfrac14`$ | real, between 0 and 1 |
| discrete series $`D_k^\pm`$, $`k \geq 2`$ | $`\pm k, \pm(k+2), \ldots`$ | $`(k/2)(1 - k/2) \leq 0`$ | $`k/2`$ |
| limits $`D_1^\pm`$ | $`\pm 1, \pm 3, \ldots`$ | $`\tfrac14`$ | $`\tfrac12`$ |

The odd principal series at $`t = 0`$ is the one place the test gives $`r_{-1} = 0`$ inside a would-be two-sided ladder. It splits into the two limits $`D_1^\pm`$.

The test proves that nothing outside this table is unitary. That every row really occurs, as a unitary representation of the whole group, is the third cited fact. The principal series is unitary on functions on the circle with their plain inner product, the model the code builds. The complementary and discrete series need inner products of their own, built in Lang and in Howe and Tan, chapter II.

### Step 5: on functions on the plane, the Casimir is the Laplacian

The plane is the group modulo the rotations, $`\mathbb{H} = G/K`$, the simplest of the [Riemannian symmetric spaces](07-riemannian-symmetric-spaces.md). So a function on $`\mathbb{H}`$ is a function on the group that ignores rotations about $`i`$: a weight-0 vector. On such functions $`\Omega`$ acts as $`\Delta = -y^2(\partial_x^2 + \partial_y^2)`$, the hyperbolic Laplacian of [Volume form and Laplace-Beltrami](../05-Riemannian%20Geometry/08-volume-form-and-the-laplace-beltrami-operator.md) with the opposite sign. The height to a power is the basic eigenfunction:

```math
\Delta\, y^s = -y^2 \cdot s(s - 1)\, y^{s-2} = s(1 - s)\, y^s .
```

Because $`\Delta`$ commutes with every matrix of the group, every moved copy $`y^s \circ g`$ has the same eigenvalue. Those copies span the principal series with $`\lambda = s(1 - s)`$: the Laplacian eigenvalue is the Casimir number. The check confirms it with the house matrix $`g`$ at $`z = 0.3 + 1.1i`$.

### Step 6: holomorphic forms start discrete-series ladders

A modular form $`f`$ of weight $`k`$ ([Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md)) gives the function $`F = y^{k/2} f`$, a weight-$`k`$ vector. On such vectors the step-down operator, up to a constant factor, sends $`y^{k/2} f`$ to $`-2i\,y^{k/2+1}\,\partial f/\partial \bar z`$. Here $`\partial/\partial \bar z = \tfrac12(\partial_x + i\partial_y)`$ is the Cauchy-Riemann operator, and it is zero on a holomorphic $`f`$. So $`E_-`$ kills $`F`$. A lowest weight $`k`$ means the ladder $`D_k^+`$.

The weight-$`k`$ Laplacian confirms the Casimir number directly:

```math
\Delta_k F = -y^2(\partial_x^2 + \partial_y^2)F + iky\,\partial_x F = \frac k2\Bigl(1 - \frac k2\Bigr) F .
```

<details>
<summary>Detailed proof: the weight-k Laplacian on y^(k/2) f</summary>

Write $`a = k/2`$ and use $`f_x = f'`$, $`f_y = if'`$ for holomorphic $`f`$. Then

$`\displaystyle F_{xx} + F_{yy} = a(a-1)y^{a-2} f + 2ia\,y^{a-1} f' .`$

Multiplying by $`-y^2`$ gives $`-a(a-1)y^a f - 2ia\,y^{a+1} f'`$. The extra term is $`iky\,F_x = 2ia\,y^{a+1} f'`$, which cancels the second piece. What is left is $`a(1-a)\,y^a f = a(1-a)F`$.

</details>

For $`E_4`$, $`k = 4`$ and $`\lambda = 2 \times (1 - 2) = -2`$. A negative Casimir, and still unitary: the ladder is one-sided, so the negative steps of the two-sided ladder never occur.

One caution. $`E_4`$ is not square-integrable on the modular surface, so its ladder is $`D_4^+`$ as an abstract ladder, made unitary by the positive steps 4, 10, 18, not by the integral over the surface. A holomorphic cusp form (one that decays at the cusp) of weight $`k`$ spans a genuine copy of $`D_k^+`$ inside the square-integrable functions.

---

## Worked numbers, by hand

The three ladders of the overview, with the numbers the checks print.

| Step | Arithmetic | Value |
| --- | --- | --- |
| vibration mode: $`t^2`$ | $`9.5337^2`$ | 90.8913 |
| its Casimir number | $`\tfrac14 + 90.8913`$ | $`\lambda = 91.1413`$ |
| steps from weights −2, 0, 2 | $`\lambda + 0`$, $`\lambda + 0`$, $`\lambda + 2`$ | 91.1413, 91.1413, 93.1413 |
| the sl(2) card's $`C`$ on it | $`-4 \times 91.1413`$ | −364.5654 |
| $`E_4`$ ladder: Casimir | $`2 \times (1 - 2)`$ | $`\lambda = -2`$ |
| its steps from weights 4, 6, 8 | $`-2 + 6`$, $`-2 + 12`$, $`-2 + 20`$ | 4, 10, 18 |
| the failure: Casimir | $`s = 1.6180`$, $`s(1 - s)`$ | $`\lambda = -1`$ |
| its step from weight 0 | $`-1 + 0`$ | **−1: not unitary** |

The vibration mode and the modular form pass at every rung; the $`\lambda = -1`$ ladder fails at its very first step. Its $`s`$ is the golden ratio, the right-hand end of the house matrix's geodesic, since both solve $`s^2 = s + 1`$.

Take $`\lVert v_0\rVert^2 = 1`$ and $`v_{n+2} = E_+ v_n`$ at every rung, so going up multiplies by $`r_n`$ and going down divides by it. Then the failing ladder's squared lengths at weights −6 to 6 are −0.20, −1.00, −1.00, +1.00, −1.00, −1.00, −5.00. Another choice of the $`v_n`$ changes the sizes but never the signs. The ladder is irreducible, since no step is zero, but its invariant form is positive on only one rung.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Reject a ladder because $`\lambda < 0`$ | rejects $`D_4^+`$, whose steps are 4, 10, 18 | Only the steps it takes must be positive; a one-sided ladder skips the negative ones |
| Put the complementary series on odd weights, $`\lambda = 0.2380`$ | $`r_{-1} = -0.0120`$ | Odd ladders need $`\lambda > \tfrac14`$ |
| Use the plain Laplacian on $`y^2 E_4`$ | $`-2.63 + 6.88i`$, not −2 | A weight-4 vector needs the weight-4 Laplacian, with its $`iky\,\partial_x`$ term |
| Treat a finite ladder as unitary | 2-dimensional: $`r_{-1} = -1`$ | Every finite ladder except the trivial one has a negative step |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code takes three roads that share no step, each checking one piece. The first builds $`H'`$, $`E_\pm`$ as 2 by 2 complex matrices and checks their brackets, the algebra the ladder rule comes from. The second builds each series on functions of the circle, the boundary of $`\mathbb{H}`$, measures $`E_+`$ and $`E_-`$ on each Fourier mode by 32-point sums, and compares the step lengths it finds with the rule for $`r_n`$, which it never uses to build them; this is the road that tests $`r_n`$ itself. The third takes finite-difference Laplacians on $`\mathbb{H}`$ at two step sizes and compares them with $`\lambda = s(1 - s)`$. A scan over 6,001 exact values of $`\lambda`$ then checks the case analysis of Step 4: positivity rung by rung against the closed-form conditions $`\lambda > 0`$ and $`\lambda > \tfrac14`$.

### Python

```python
# Unitary representations of SL(2, R) -- the check behind the card.  Standard
# library only.  Three roads reach the ladder rule r_n = lam + n(n + 2)/4:
# (1) 2 by 2 matrices fix the brackets; (2) the series is built on the circle
# and its raising and lowering operators are measured by Fourier sums; (3)
# finite-difference Laplacians on the upper half-plane read off lam directly.
import cmath, math

def mul(a, b): return [[sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def lin(x, a, y, b): return [[x * a[i][j] + y * b[i][j] for j in range(2)] for i in range(2)]
def br(a, b): return lin(1, mul(a, b), -1, mul(b, a))
def same(a, b): return all(abs(a[i][j] - b[i][j]) < 1e-12 for i in range(2) for j in range(2))
def yn(claim): return "yes" if claim else "no"

H0, V, W = [[1, 0], [0, -1]], [[0, 1], [1, 0]], [[0, 1], [-1, 0]]   # W turns: SO(2)
HP = lin(-1j, W, 0, W)                      # H' = -iW reads the weight
EP, EM = lin(0.5, H0, 0.5j, V), lin(0.5, H0, -0.5j, V)              # E+ and E-
cas2 = lin(1, mul(HP, HP), 2, lin(1, mul(EP, EM), 1, mul(EM, EP)))  # H'^2 + 2E+E- + 2E-E+
print("brackets [H',E+] = 2E+, [H',E-] = -2E-, [E+,E-] = H':", yn(same(br(HP, EP), lin(2, EP, 0, EP))),
      yn(same(br(HP, EM), lin(-2, EM, 0, EM))), yn(same(br(EP, EM), HP)))
lam2 = -cas2[0][0].real / 4
print(f"2-dim rep: Casimir C = {cas2[0][0].real:.4f}, lam = -C/4 = {lam2:.4f}; "
      f"r_-1 = {lam2 + (-1) * 1 / 4:.4f}, r_1 = {lam2 + 1 * 3 / 4:.4f}")

N = 32                                       # Fourier sample points on the circle
def coeff(X, s, n, m):                       # coefficient of e_m in drho(X) e_n
    tot = 0
    for j in range(N):
        th = 2 * math.pi * j / N
        c, d = math.cos(th), math.sin(th)
        w0, w1 = -(X[0][0] * c + X[0][1] * d), -(X[1][0] * c + X[1][1] * d)
        val = -2 * s * (w0 * c + w1 * d) + 1j * n * (-w0 * d + w1 * c)
        tot += val * cmath.exp(1j * (n - m) * th)
    return tot / N

def lam_of(s): return (s * (1 - s)).real
def r_rule(lam, n): return lam + n * (n + 2) / 4
def r_model(s, n): return (-coeff(EP, s, n, n + 2) * coeff(EM, s, n + 2, n)).real

T = 9.53369526135                            # first Maass cusp form on SL(2, Z)
PHI = (1 + math.sqrt(5)) / 2
print(f"principal: t^2 = {T * T:.4f}, lam = 1/4 + t^2 = {0.25 + T * T:.4f}")
cases = [("principal, t = 9.5337", 0.5 + 1j * T), ("complementary, s = 39/64", 39 / 64),
         ("even, s = golden ratio", PHI), ("even, s = 2", 2.0)]
worst = 0.0
for name, s in cases:
    lam = lam_of(s)
    rs = [r_rule(lam, n) for n in range(-6, 7, 2)]
    for n in range(-6, 7, 2):
        worst = max(worst, abs(r_model(s, n) - r_rule(lam, n)))
    print(f"{name}: lam = {lam:.4f}; r_n at n=-6..6: " + ", ".join(f"{r:.4f}" for r in rs))
print(f"circle model against the rule, 28 rungs, every gap below 1e-9: {yn(worst < 1e-9)}")

s = 0.5 + 1j * T
cas = [n * n + 2 * (-r_model(s, n - 2)) + 2 * (-r_model(s, n)) for n in (-4, 0, 4)]
a0, b0 = coeff(EP, s, 0, 2), coeff(EM, s, 2, 0)
print("principal Casimir on weights -4, 0, 4: " + ", ".join(f"{c:.4f}" for c in cas)
      + f"; -4 lam = {-4 * lam_of(s):.4f}")
print(f"principal, L2 on the circle: |E+ e_0|^2 = {abs(a0) ** 2:.4f}, E+ = -(E-)*: {yn(abs(a0 + b0.conjugate()) < 1e-9)}")

def norms(lam):                              # |v_n|^2 with |v_0|^2 = 1, n even
    out, up, down = {0: 1.0}, 1.0, 1.0
    for n in range(0, 6, 2):
        up *= r_rule(lam, n); out[n + 2] = up
        down /= r_rule(lam, -n - 2); out[-n - 2] = down
    return [out[n] for n in range(-6, 7, 2)]
print("lam = -1, norms |v_n|^2 at n=-6..6: " + ", ".join(f"{x:+.2f}" for x in norms(-1.0)))
print(f"complementary on odd weights: r_-1 = {r_rule(lam_of(39 / 64), -1):.4f}")
print(f"D_4+ (lam = -2), norm ratios r_4, r_6, r_8: {r_rule(-2, 4):.0f}, {r_rule(-2, 6):.0f}, {r_rule(-2, 8):.0f}")

agree, count = True, {0: 0, 1: 0}            # lam = k/1000 exactly, two-sided ladders
for par in (0, 1):
    for k in range(-3000, 3001):
        brute = all(4 * k + 1000 * n * (n + 2) > 0 for n in range(-400 + par, 401, 2))
        rule = k > 0 if par == 0 else 4 * k > 1000
        agree &= brute == rule; count[par] += brute
print(f"lam = k/1000 in [-3, 3]: unitary even ladders {count[0]}, odd {count[1]}; scan = Bargmann rule: {yn(agree)}")

def mob(g, z): return (g[0][0] * z + g[0][1]) / (g[1][0] * z + g[1][1])
def lap(f, z, h, k=0):                       # -y^2 (f_xx + f_yy) + i k y f_x
    fxx = (f(z + h) - 2 * f(z) + f(z - h)) / h ** 2
    fyy = (f(z + 1j * h) - 2 * f(z) + f(z - 1j * h)) / h ** 2
    return -z.imag ** 2 * (fxx + fyy) + 1j * k * z.imag * (f(z + h) - f(z - h)) / (2 * h)
def e4(z):
    q = cmath.exp(2j * math.pi * z)
    tot, qn = 1, 1
    for n in range(1, 30):
        qn *= q
        tot += 240 * sum(d ** 3 for d in range(1, n + 1) if n % d == 0) * qn
    return tot
Z0, G = 0.3 + 1.1j, [[2, 1], [1, 1]]
ell = 2 * math.acosh(1.5)
print(f"house g: trace 3, translation length 2 arccosh(3/2) = {ell:.4f}, fixed points {(1 - math.sqrt(5)) / 2:.4f}, {PHI:.4f}")
ys = lambda z: cmath.exp(s * cmath.log(z.imag))
gys = lambda z: cmath.exp(s * cmath.log(mob(G, z).imag))
F4 = lambda z: z.imag ** 2 * e4(z)
for h, hs in ((1e-3, "0.001"), (5e-4, "0.0005")):
    l1, l2 = lap(ys, Z0, h) / ys(Z0), lap(gys, Z0, h) / gys(Z0)
    l3, l4 = lap(F4, Z0, h, 4) / F4(Z0), lap(F4, Z0, h) / F4(Z0)
    print(f"h = {hs}: Lap y^s / y^s = {l1.real:.4f}, Lap of y^s moved by g = {l2.real:.4f}, "
          f"weight-4 Lap of y^2 E4 = {l3.real:.4f}, plain Lap = {l4.real:.2f}{l4.imag:+.2f}i")
lhs, rhs = e4(-1 / Z0), Z0 * Z0 * Z0 * Z0 * e4(Z0)
print(f"E4(-1/z) = {lhs.real:.6f}{lhs.imag:+.6f}i, z^4 E4(z) = {rhs.real:.6f}{rhs.imag:+.6f}i at z = 0.3+1.1i")

assert same(br(HP, EP), lin(2, EP, 0, EP)) and same(br(EP, EM), HP)    # the sl(2) triple
assert abs(cas2[0][0] - 3) < 1e-12 and abs(cas2[0][1]) < 1e-12           # C = n(n+2), n = 1
assert worst < 1e-9                                                       # circle model = rule
assert all(abs(c + 4 * lam_of(s)) < 1e-8 for c in cas)                    # one Casimir per ladder
assert abs(abs(a0) ** 2 - r_rule(lam_of(s), 0)) < 1e-8                    # L2 norm = r_0
assert agree and count[0] == 3000 and count[1] == 2750                    # Bargmann by scan
assert abs(l1 - lam_of(s)) < 1e-2 and abs(l2 - lam_of(s)) < 1e-2          # Laplacian = Casimir
assert abs(l3 + 2) < 1e-4 and abs(l4 + 2) > 1                            # weight 4: lam = -2
assert abs(lhs - rhs) < 1e-9                                              # E4 is modular
assert [x > 0 for x in norms(-1.0)].count(True) == 1                     # lam = -1: indefinite
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
brackets [H',E+] = 2E+, [H',E-] = -2E-, [E+,E-] = H': yes yes yes
2-dim rep: Casimir C = 3.0000, lam = -C/4 = -0.7500; r_-1 = -1.0000, r_1 = 0.0000
principal: t^2 = 90.8913, lam = 1/4 + t^2 = 91.1413
principal, t = 9.5337: lam = 91.1413; r_n at n=-6..6: 97.1413, 93.1413, 91.1413, 91.1413, 93.1413, 97.1413, 103.1413
complementary, s = 39/64: lam = 0.2380; r_n at n=-6..6: 6.2380, 2.2380, 0.2380, 0.2380, 2.2380, 6.2380, 12.2380
even, s = golden ratio: lam = -1.0000; r_n at n=-6..6: 5.0000, 1.0000, -1.0000, -1.0000, 1.0000, 5.0000, 11.0000
even, s = 2: lam = -2.0000; r_n at n=-6..6: 4.0000, 0.0000, -2.0000, -2.0000, 0.0000, 4.0000, 10.0000
circle model against the rule, 28 rungs, every gap below 1e-9: yes
principal Casimir on weights -4, 0, 4: -364.5654, -364.5654, -364.5654; -4 lam = -364.5654
principal, L2 on the circle: |E+ e_0|^2 = 91.1413, E+ = -(E-)*: yes
lam = -1, norms |v_n|^2 at n=-6..6: -0.20, -1.00, -1.00, +1.00, -1.00, -1.00, -5.00
complementary on odd weights: r_-1 = -0.0120
D_4+ (lam = -2), norm ratios r_4, r_6, r_8: 4, 10, 18
lam = k/1000 in [-3, 3]: unitary even ladders 3000, odd 2750; scan = Bargmann rule: yes
house g: trace 3, translation length 2 arccosh(3/2) = 1.9248, fixed points -0.6180, 1.6180
h = 0.001: Lap y^s / y^s = 91.1408, Lap of y^s moved by g = 91.1408, weight-4 Lap of y^2 E4 = -2.0000, plain Lap = -2.63+6.88i
h = 0.0005: Lap y^s / y^s = 91.1412, Lap of y^s moved by g = 91.1412, weight-4 Lap of y^2 E4 = -2.0000, plain Lap = -2.63+6.88i
E4(-1/z) = 1.091205-1.181450i, z^4 E4(z) = 1.091205-1.181450i at z = 0.3+1.1i
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Unitary representations of SL(2, R) -- the same check as the Python, in Rust.
// No crates.  Three roads reach the ladder rule r_n = lam + n(n + 2)/4:
// (1) 2 by 2 matrices fix the brackets; (2) the series is built on the circle
// and its raising and lowering operators are measured by Fourier sums; (3)
// finite-difference Laplacians on the upper half-plane read off lam directly.
use std::f64::consts::PI;
use std::ops::{Add, Div, Mul, Sub};

#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
fn c(re: f64, im: f64) -> C { C { re, im } }
impl Add for C { type Output = C; fn add(self, o: C) -> C { c(self.re + o.re, self.im + o.im) } }
impl Sub for C { type Output = C; fn sub(self, o: C) -> C { c(self.re - o.re, self.im - o.im) } }
impl Mul for C { type Output = C; fn mul(self, o: C) -> C { c(self.re * o.re - self.im * o.im, self.re * o.im + self.im * o.re) } }
impl Div for C {
    type Output = C;
    fn div(self, o: C) -> C { let d = o.re * o.re + o.im * o.im; c((self.re * o.re + self.im * o.im) / d, (self.im * o.re - self.re * o.im) / d) }
}
impl C {
    fn abs(self) -> f64 { self.re.hypot(self.im) }
    fn conj(self) -> C { c(self.re, -self.im) }
    fn exp(self) -> C { let m = self.re.exp(); c(m * self.im.cos(), m * self.im.sin()) }
    fn ln(self) -> C { c(self.abs().ln(), self.im.atan2(self.re)) }
}
fn r(x: f64) -> C { c(x, 0.0) }
type M = [[C; 2]; 2];
fn mul(a: &M, b: &M) -> M {
    let mut o = [[r(0.0); 2]; 2];
    for i in 0..2 { for j in 0..2 { o[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j] } }
    o
}
fn lin(x: C, a: &M, y: C, b: &M) -> M {
    let mut o = [[r(0.0); 2]; 2];
    for i in 0..2 { for j in 0..2 { o[i][j] = x * a[i][j] + y * b[i][j] } }
    o
}
fn br(a: &M, b: &M) -> M { lin(r(1.0), &mul(a, b), r(-1.0), &mul(b, a)) }
fn same(a: &M, b: &M) -> bool { (0..4).all(|k| (a[k / 2][k % 2] - b[k / 2][k % 2]).abs() < 1e-12) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

const N: usize = 32;                                   // Fourier sample points on the circle
fn coeff(x: &M, s: C, n: i64, m: i64) -> C {          // coefficient of e_m in drho(X) e_n
    let mut tot = r(0.0);
    for j in 0..N {
        let th = 2.0 * PI * j as f64 / N as f64;
        let (cs, sn) = (r(th.cos()), r(th.sin()));
        let w0 = r(0.0) - (x[0][0] * cs + x[0][1] * sn);
        let w1 = r(0.0) - (x[1][0] * cs + x[1][1] * sn);
        let val = r(-2.0) * s * (w0 * cs + w1 * sn) + c(0.0, n as f64) * (w1 * cs - w0 * sn);
        tot = tot + val * c(0.0, (n - m) as f64 * th).exp();
    }
    tot / r(N as f64)
}
fn lam_of(s: C) -> f64 { (s * (r(1.0) - s)).re }
fn r_rule(lam: f64, n: i64) -> f64 { lam + (n * (n + 2)) as f64 / 4.0 }
fn norms(lam: f64) -> Vec<f64> {                      // |v_n|^2 with |v_0|^2 = 1, n even
    let (mut out, mut up, mut down) = (vec![1.0; 7], 1.0, 1.0);
    for k in 0..3 {
        let n = 2 * k as i64;
        up *= r_rule(lam, n); out[4 + k] = up;
        down /= r_rule(lam, -n - 2); out[2 - k] = down;
    }
    out
}
fn mob(g: &[[f64; 2]; 2], z: C) -> C { (r(g[0][0]) * z + r(g[0][1])) / (r(g[1][0]) * z + r(g[1][1])) }
fn lap(f: &dyn Fn(C) -> C, z: C, h: f64, k: f64) -> C { // -y^2 (f_xx + f_yy) + i k y f_x
    let (hx, hy) = (r(h), c(0.0, h));
    let fxx = (f(z + hx) - r(2.0) * f(z) + f(z - hx)) / r(h * h);
    let fyy = (f(z + hy) - r(2.0) * f(z) + f(z - hy)) / r(h * h);
    r(-z.im * z.im) * (fxx + fyy) + c(0.0, k * z.im) * (f(z + hx) - f(z - hx)) / r(2.0 * h)
}
fn e4(z: C) -> C {
    let q = (c(0.0, 2.0 * PI) * z).exp();
    let (mut tot, mut qn) = (r(1.0), r(1.0));
    for n in 1..30i64 {
        qn = qn * q;
        let sig: i64 = (1..=n).filter(|d| n % d == 0).map(|d| d * d * d).sum();
        tot = tot + r(240.0 * sig as f64) * qn;
    }
    tot
}
fn join(v: &[f64], fmt: fn(f64) -> String) -> String { v.iter().map(|&x| fmt(x)).collect::<Vec<_>>().join(", ") }

fn main() {
    let (z, one) = (r(0.0), r(1.0));
    let h0: M = [[one, z], [z, r(-1.0)]];
    let v: M = [[z, one], [one, z]];
    let w: M = [[z, one], [r(-1.0), z]];             // W turns: SO(2)
    let hp = lin(c(0.0, -1.0), &w, z, &w);           // H' = -iW reads the weight
    let ep = lin(r(0.5), &h0, c(0.0, 0.5), &v);
    let em = lin(r(0.5), &h0, c(0.0, -0.5), &v);
    let cas2 = lin(one, &mul(&hp, &hp), r(2.0), &lin(one, &mul(&ep, &em), one, &mul(&em, &ep)));
    println!("brackets [H',E+] = 2E+, [H',E-] = -2E-, [E+,E-] = H': {} {} {}", yn(same(&br(&hp, &ep), &lin(r(2.0), &ep, z, &ep))),
             yn(same(&br(&hp, &em), &lin(r(-2.0), &em, z, &em))), yn(same(&br(&ep, &em), &hp)));
    let lam2 = -cas2[0][0].re / 4.0;
    println!("2-dim rep: Casimir C = {:.4}, lam = -C/4 = {:.4}; r_-1 = {:.4}, r_1 = {:.4}",
             cas2[0][0].re, lam2, lam2 + (-1.0) * 1.0 / 4.0, lam2 + 1.0 * 3.0 / 4.0);

    let r_model = |s: C, n: i64| -> f64 { (r(-1.0) * coeff(&ep, s, n, n + 2) * coeff(&em, s, n + 2, n)).re };
    let t = 9.53369526135;                           // first Maass cusp form on SL(2, Z)
    let phi = (1.0 + 5f64.sqrt()) / 2.0;
    println!("principal: t^2 = {:.4}, lam = 1/4 + t^2 = {:.4}", t * t, 0.25 + t * t);
    let cases = [("principal, t = 9.5337", c(0.5, t)), ("complementary, s = 39/64", r(39.0 / 64.0)),
                 ("even, s = golden ratio", r(phi)), ("even, s = 2", r(2.0))];
    let mut worst: f64 = 0.0;
    for (name, s) in cases {
        let lam = lam_of(s);
        let rs: Vec<f64> = (-3..4).map(|k| r_rule(lam, 2 * k)).collect();
        for k in -3..4 { worst = worst.max((r_model(s, 2 * k) - r_rule(lam, 2 * k)).abs()) }
        println!("{}: lam = {:.4}; r_n at n=-6..6: {}", name, lam, join(&rs, |x| format!("{:.4}", x)));
    }
    println!("circle model against the rule, 28 rungs, every gap below 1e-9: {}", yn(worst < 1e-9));

    let s = c(0.5, t);
    let cas: Vec<f64> = [-4i64, 0, 4].iter().map(|&n| (n * n) as f64 - 2.0 * r_model(s, n - 2) - 2.0 * r_model(s, n)).collect();
    let (a0, b0) = (coeff(&ep, s, 0, 2), coeff(&em, s, 2, 0));
    println!("principal Casimir on weights -4, 0, 4: {}; -4 lam = {:.4}", join(&cas, |x| format!("{:.4}", x)), -4.0 * lam_of(s));
    println!("principal, L2 on the circle: |E+ e_0|^2 = {:.4}, E+ = -(E-)*: {}", a0.abs().powi(2), yn((a0 + b0.conj()).abs() < 1e-9));
    println!("lam = -1, norms |v_n|^2 at n=-6..6: {}", join(&norms(-1.0), |x| format!("{:+.2}", x)));
    println!("complementary on odd weights: r_-1 = {:.4}", r_rule(lam_of(r(39.0 / 64.0)), -1));
    println!("D_4+ (lam = -2), norm ratios r_4, r_6, r_8: {:.0}, {:.0}, {:.0}", r_rule(-2.0, 4), r_rule(-2.0, 6), r_rule(-2.0, 8));

    let (mut agree, mut count) = (true, [0, 0]);     // lam = k/1000 exactly, two-sided ladders
    for par in 0..2i64 {
        for k in -3000..=3000i64 {
            let brute = (-200..=200).map(|j| 2 * j + par).filter(|&n| n <= 400)
                .all(|n| 4 * k + 1000 * n * (n + 2) > 0);
            let rule = if par == 0 { k > 0 } else { 4 * k > 1000 };
            agree &= brute == rule;
            count[par as usize] += brute as i64;
        }
    }
    println!("lam = k/1000 in [-3, 3]: unitary even ladders {}, odd {}; scan = Bargmann rule: {}", count[0], count[1], yn(agree));

    let (z0, g) = (c(0.3, 1.1), [[2.0, 1.0], [1.0, 1.0]]);
    let ell = 2.0 * 1.5f64.acosh();
    println!("house g: trace 3, translation length 2 arccosh(3/2) = {:.4}, fixed points {:.4}, {:.4}", ell, (1.0 - 5f64.sqrt()) / 2.0, phi);
    let ys = move |q: C| (s * r(q.im).ln()).exp();
    let gys = move |q: C| (s * r(mob(&g, q).im).ln()).exp();
    let f4 = |q: C| r(q.im * q.im) * e4(q);
    let (mut l1, mut l2, mut l3, mut l4) = (z, z, z, z);
    for (h, hs) in [(1e-3, "0.001"), (5e-4, "0.0005")] {
        l1 = lap(&ys, z0, h, 0.0) / ys(z0);
        l2 = lap(&gys, z0, h, 0.0) / gys(z0);
        l3 = lap(&f4, z0, h, 4.0) / f4(z0);
        l4 = lap(&f4, z0, h, 0.0) / f4(z0);
        println!("h = {}: Lap y^s / y^s = {:.4}, Lap of y^s moved by g = {:.4}, weight-4 Lap of y^2 E4 = {:.4}, plain Lap = {:.2}{:+.2}i",
                 hs, l1.re, l2.re, l3.re, l4.re, l4.im);
    }
    let (lhs, rhs) = (e4(r(-1.0) / z0), z0 * z0 * z0 * z0 * e4(z0));
    println!("E4(-1/z) = {:.6}{:+.6}i, z^4 E4(z) = {:.6}{:+.6}i at z = 0.3+1.1i", lhs.re, lhs.im, rhs.re, rhs.im);

    assert!(same(&br(&hp, &ep), &lin(r(2.0), &ep, z, &ep)) && same(&br(&ep, &em), &hp)); // the sl(2) triple
    assert!((cas2[0][0] - r(3.0)).abs() < 1e-12 && cas2[0][1].abs() < 1e-12);          // C = n(n+2), n = 1
    assert!(worst < 1e-9);                                                              // circle model = rule
    assert!(cas.iter().all(|&x| (x + 4.0 * lam_of(s)).abs() < 1e-8));                  // one Casimir per ladder
    assert!((a0.abs().powi(2) - r_rule(lam_of(s), 0)).abs() < 1e-8);                    // L2 norm = r_0
    assert!(agree && count[0] == 3000 && count[1] == 2750);                             // Bargmann by scan
    assert!((l1 - r(lam_of(s))).abs() < 1e-2 && (l2 - r(lam_of(s))).abs() < 1e-2);      // Laplacian = Casimir
    assert!((l3 + r(2.0)).abs() < 1e-4 && (l4 + r(2.0)).abs() > 1.0);                   // weight 4: lam = -2
    assert!((lhs - rhs).abs() < 1e-9);                                                  // E4 is modular
    assert!(norms(-1.0).iter().filter(|&&x| x > 0.0).count() == 1);                     // lam = -1: indefinite
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
brackets [H',E+] = 2E+, [H',E-] = -2E-, [E+,E-] = H': yes yes yes
2-dim rep: Casimir C = 3.0000, lam = -C/4 = -0.7500; r_-1 = -1.0000, r_1 = 0.0000
principal: t^2 = 90.8913, lam = 1/4 + t^2 = 91.1413
principal, t = 9.5337: lam = 91.1413; r_n at n=-6..6: 97.1413, 93.1413, 91.1413, 91.1413, 93.1413, 97.1413, 103.1413
complementary, s = 39/64: lam = 0.2380; r_n at n=-6..6: 6.2380, 2.2380, 0.2380, 0.2380, 2.2380, 6.2380, 12.2380
even, s = golden ratio: lam = -1.0000; r_n at n=-6..6: 5.0000, 1.0000, -1.0000, -1.0000, 1.0000, 5.0000, 11.0000
even, s = 2: lam = -2.0000; r_n at n=-6..6: 4.0000, 0.0000, -2.0000, -2.0000, 0.0000, 4.0000, 10.0000
circle model against the rule, 28 rungs, every gap below 1e-9: yes
principal Casimir on weights -4, 0, 4: -364.5654, -364.5654, -364.5654; -4 lam = -364.5654
principal, L2 on the circle: |E+ e_0|^2 = 91.1413, E+ = -(E-)*: yes
lam = -1, norms |v_n|^2 at n=-6..6: -0.20, -1.00, -1.00, +1.00, -1.00, -1.00, -5.00
complementary on odd weights: r_-1 = -0.0120
D_4+ (lam = -2), norm ratios r_4, r_6, r_8: 4, 10, 18
lam = k/1000 in [-3, 3]: unitary even ladders 3000, odd 2750; scan = Bargmann rule: yes
house g: trace 3, translation length 2 arccosh(3/2) = 1.9248, fixed points -0.6180, 1.6180
h = 0.001: Lap y^s / y^s = 91.1408, Lap of y^s moved by g = 91.1408, weight-4 Lap of y^2 E4 = -2.0000, plain Lap = -2.63+6.88i
h = 0.0005: Lap y^s / y^s = 91.1412, Lap of y^s moved by g = 91.1412, weight-4 Lap of y^2 E4 = -2.0000, plain Lap = -2.63+6.88i
E4(-1/z) = 1.091205-1.181450i, z^4 E4(z) = 1.091205-1.181450i at z = 0.3+1.1i
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the ladder rule and the positivity test for every weight and every $`\lambda`$, and checks the worked numbers.

- Take operators $`H_0`$, $`V`$, $`W`$ with the brackets of the matrices above, each skew-adjoint, and Casimir one number $`\lambda`$. Take a weight vector $`v_n`$ of whole-number weight $`n`$. Then $`\lVert E_+ v_n\rVert^2 = r_n \lVert v_n\rVert^2`$. So $`r_n \geq 0`$ whenever $`v_n \neq 0`$.
- Take a two-sided ladder through the even weights. Then every step is positive exactly when $`\lambda > 0`$.
- Take a two-sided ladder through the odd weights. Then every step is positive exactly when $`\lambda > \tfrac14`$.
- Take a lowest weight $`k \geq 1`$ and $`\lambda = (k/2)(1 - k/2)`$. Then $`r_{k-2} = 0`$ and $`r_n > 0`$ for every $`n \geq k`$, so $`D_k^+`$ passes.
- The house matrix $`g`$ has determinant 1 and trace 3, and the matrices $`H_0`$, $`V`$, $`W`$ have the stated brackets.
- On $`D_4^+`$, $`\lambda = -2`$ and the steps from weights 4, 6, 8 are 4, 10, 18.
- The picture's ladder, with $`\lambda = -2`$, has steps 4, 0, −2, −2, 0 from weights −6 to 2.
- The failing ladder has $`\lambda = -1`$ and $`r_0 = -1`$. Its squared lengths are −5 at weight 6 and −0.20 at weight −6.
- The 2-dimensional representation has $`\lambda = -0.75`$, $`r_{-1} = -1`$ and $`r_1 = 0`$.
- On odd weights, $`\lambda = 975/4096`$ gives $`r_{-1} = -49/4096`$, about −0.0120.

The circle model, the Laplacians on $`\mathbb{H}`$ and $`E_4`$ are left to the Python and Rust checks.

```lean
-- Unitary representations of SL(2, R): in a unitary ladder for sl(2, R) the step up from weight n has squared length λ + n(n + 2)/4 times the old one, so it is never negative, and this test keeps two-sided even ladders exactly when λ > 0, two-sided odd ladders exactly when λ > 1/4, and every one-sided ladder from a weight k ≥ 1 with λ = (k/2)(1 - k/2).
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

open Complex

/-! The algebra members of sl(2, R) used on the card, acting on a complex inner product
space `V` (the dense space of vectors with finite weight expansion):
`H0 = [[1, 0], [0, -1]]`, `V = [[0, 1], [1, 0]]` and the rotation generator
`W = [[0, 1], [-1, 0]]`. From them the card builds the weight reader `H' = -iW`,
the step up `E₊ = (H0 + iV)/2`, the step down `E₋ = (H0 - iV)/2` and the Casimir
`Ω = -(H'² + 2E₊E₋ + 2E₋E₊)/4`. -/

section Ladder

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- The weight reader `H' = -iW`. -/
noncomputable def weightOp (W : Module.End ℂ E) : Module.End ℂ E := (-I) • W

/-- The step-up operator `E₊ = (H0 + iV)/2`. -/
noncomputable def raiseOp (H0 V : Module.End ℂ E) : Module.End ℂ E := (1 / 2 : ℂ) • (H0 + I • V)

/-- The step-down operator `E₋ = (H0 - iV)/2`. -/
noncomputable def lowerOp (H0 V : Module.End ℂ E) : Module.End ℂ E := (1 / 2 : ℂ) • (H0 - I • V)

/-- The card's Casimir `Ω = -(H'² + 2E₊E₋ + 2E₋E₊)/4`, minus a quarter of the sl(2) card's `C`. -/
noncomputable def casimirOp (H0 V W : Module.End ℂ E) : Module.End ℂ E :=
  (-(1 / 4) : ℂ) • (weightOp W * weightOp W + (2 : ℂ) • (raiseOp H0 V * lowerOp H0 V)
    + (2 : ℂ) • (lowerOp H0 V * raiseOp H0 V))

end Ladder

/-- The squared length `r_n = λ + n(n + 2)/4` of the step from weight `n` to weight `n + 2`
on a ladder whose Casimir number is `λ`. -/
noncomputable def ladderStep (lam : ℝ) (n : ℤ) : ℝ := lam + (n : ℝ) * ((n : ℝ) + 2) / 4

/-- **The ladder rule.** Let `H0`, `V`, `W` act on a complex inner product space and obey the
brackets of sl(2, R): `[H0, V] = 2W`, `[W, H0] = -2V`, `[W, V] = 2H0`. Suppose the action is
unitary, so each of the three real algebra members acts skew-adjointly; irreducible, so the
Casimir `Ω` is one real number `λ`; and let `v` be a weight vector of whole-number weight `n`
(`H' v = n v`). Then stepping up multiplies squared length by `r_n = λ + n(n + 2)/4`:
`‖E₊ v‖² = r_n ‖v‖²`. In particular a nonzero weight vector forces `r_n ≥ 0`: every rung a
unitary ladder takes has nonnegative squared length. -/
theorem unitary_ladder_step_sq_norm {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (H0 V W : Module.End ℂ E)
    (hH0V : H0 * V - V * H0 = (2 : ℂ) • W)
    (hWH0 : W * H0 - H0 * W = (-2 : ℂ) • V)
    (hWV : W * V - V * W = (2 : ℂ) • H0)
    (hH0 : ∀ u w : E, inner ℂ (H0 u) w = -inner ℂ u (H0 w))
    (hV : ∀ u w : E, inner ℂ (V u) w = -inner ℂ u (V w))
    (hW : ∀ u w : E, inner ℂ (W u) w = -inner ℂ u (W w))
    (lam : ℝ) (hΩ : ∀ u : E, casimirOp H0 V W u = (lam : ℂ) • u)
    (n : ℤ) (v : E) (hv : weightOp W v = (n : ℂ) • v) :
    ‖raiseOp H0 V v‖ ^ 2 = ladderStep lam n * ‖v‖ ^ 2 ∧
      (v ≠ 0 → 0 ≤ ladderStep lam n) := by
  have hw : W v = (I * (n : ℂ)) • v := by
    have h := congrArg (fun x => I • x) hv
    simp only [weightOp, LinearMap.smul_apply, smul_smul] at h
    rw [show I * -I = 1 by rw [mul_neg, I_mul_I, neg_neg], one_smul] at h
    exact h
  have hww : W (W v) = (-(n : ℂ) ^ 2) • v := by
    rw [hw, map_smul, hw, smul_smul]
    congr 1
    linear_combination ((n : ℂ) ^ 2) * I_sq
  have h1 : inner ℂ v (H0 (V v)) - inner ℂ v (V (H0 v)) = 2 * inner ℂ v (W v) := by
    have h := congrArg (fun x => inner ℂ v x) (LinearMap.congr_fun hH0V v)
    simpa [inner_sub_right, inner_smul_right] using h
  have h2 : inner ℂ v (W v) = I * (n : ℂ) * inner ℂ v v := by
    rw [hw, inner_smul_right]
  have h3 : inner ℂ v (W (W v)) = (-(n : ℂ) ^ 2) * inner ℂ v v := by
    rw [hww, inner_smul_right]
  have hc := congrArg (fun x => inner ℂ v x) (hΩ v)
  simp only [casimirOp, weightOp, raiseOp, lowerOp, LinearMap.smul_apply, LinearMap.add_apply,
    LinearMap.sub_apply, Module.End.mul_apply, map_add, map_sub, map_smul, inner_add_right,
    inner_sub_right, inner_smul_right] at hc
  have key : ‖raiseOp H0 V v‖ ^ 2 = ladderStep lam n * ‖v‖ ^ 2 := by
    apply Complex.ofReal_injective
    simp only [ladderStep]
    push_cast
    have e1 : inner ℂ (raiseOp H0 V v) (raiseOp H0 V v) = ((‖raiseOp H0 V v‖ : ℂ)) ^ 2 :=
      inner_self_eq_norm_sq_to_K _
    have e2 : inner ℂ v v = ((‖v‖ : ℂ)) ^ 2 := inner_self_eq_norm_sq_to_K _
    rw [← e1, ← e2]
    simp only [raiseOp, LinearMap.smul_apply, LinearMap.add_apply,
      inner_add_left, inner_add_right, inner_smul_left, inner_smul_right, hH0, hV, conj_I,
      map_div₀, map_one, map_ofNat]
    linear_combination hc - (I / 4) * h1 - (I / 2) * h2 + (I ^ 2 / 4) * h3
      - ((n : ℂ) ^ 2 * inner ℂ v v / 4 + (n : ℂ) * inner ℂ v v / 2) * I_sq
  refine ⟨key, fun hv0 => ?_⟩
  by_contra hneg
  push Not at hneg
  have hpos : 0 < ‖v‖ ^ 2 := pow_pos (norm_pos_iff.2 hv0) 2
  nlinarith [sq_nonneg ‖raiseOp H0 V v‖, mul_neg_of_neg_of_pos hneg hpos]

/-- **Two-sided ladders.** A ladder running forever both ways through the even weights has
every step positive exactly when `λ > 0` (the principal series `λ ≥ 1/4` and the complementary
series `0 < λ < 1/4`); through the odd weights, exactly when `λ > 1/4` (the odd principal
series, with nothing complementary). -/
theorem two_sided_ladder_positive_iff (lam : ℝ) :
    ((∀ n : ℤ, Even n → 0 < ladderStep lam n) ↔ 0 < lam) ∧
      ((∀ n : ℤ, Odd n → 0 < ladderStep lam n) ↔ 1 / 4 < lam) := by
  constructor
  · constructor
    · intro h
      have := h 0 (by decide)
      simpa [ladderStep] using this
    · intro hl n hn
      obtain ⟨m, rfl⟩ := hn
      have hm : 0 ≤ m * (m + 1) := by
        rcases le_or_gt 0 m with h | h
        · positivity
        · nlinarith
      have hm' : (0 : ℝ) ≤ (m : ℝ) * ((m : ℝ) + 1) := by exact_mod_cast hm
      simp only [ladderStep]
      push_cast
      nlinarith
  · constructor
    · intro h
      have := h (-1) (by decide)
      simp only [ladderStep] at this
      push_cast at this
      linarith
    · intro hl n hn
      obtain ⟨m, rfl⟩ := hn
      simp only [ladderStep]
      push_cast
      nlinarith [sq_nonneg ((m : ℝ) + 1)]

/-- **One-sided ladders: the discrete series.** For a lowest weight `k ≥ 1` and Casimir number
`λ = (k/2)(1 - k/2)`, the step down from weight `k` has length zero (`r_{k-2} = 0`, so the
ladder stops there), and every step up from a weight `n ≥ k` is positive: the ladder
`D_k^+` with weights `k, k + 2, k + 4, …` passes the positivity test. -/
theorem discrete_series_ladder_positive (k : ℤ) (hk : 1 ≤ k) :
    ladderStep ((k : ℝ) / 2 * (1 - (k : ℝ) / 2)) (k - 2) = 0 ∧
      ∀ n : ℤ, k ≤ n → 0 < ladderStep ((k : ℝ) / 2 * (1 - (k : ℝ) / 2)) n := by
  constructor
  · simp only [ladderStep]
    push_cast
    ring
  · intro n hn
    have hk' : (1 : ℝ) ≤ k := by exact_mod_cast hk
    have hn' : (k : ℝ) ≤ n := by exact_mod_cast hn
    simp only [ladderStep]
    nlinarith [mul_pos (show (0 : ℝ) < n + k by linarith) (show (0 : ℝ) < n - k + 2 by linarith)]

/-! Worked numbers from the card. -/

-- The house matrix g = [[2, 1], [1, 1]] has determinant 1 and trace 3.
example : Matrix.det !![(2 : ℤ), 1; 1, 1] = 1 := by
  norm_num [Matrix.det_fin_two_of]
example : Matrix.trace !![(2 : ℤ), 1; 1, 1] = 3 := by
  norm_num [Matrix.trace_fin_two_of]

-- The brackets of H0, V and W as 2 by 2 matrices.
example : !![(1 : ℤ), 0; 0, -1] * !![0, 1; 1, 0] - !![0, 1; 1, 0] * !![1, 0; 0, -1]
    = 2 • !![(0 : ℤ), 1; -1, 0] := by
  decide
example : !![(0 : ℤ), 1; -1, 0] * !![1, 0; 0, -1] - !![1, 0; 0, -1] * !![0, 1; -1, 0]
    = (-2 : ℤ) • !![(0 : ℤ), 1; 1, 0] := by
  decide
example : !![(0 : ℤ), 1; -1, 0] * !![0, 1; 1, 0] - !![0, 1; 1, 0] * !![0, 1; -1, 0]
    = 2 • !![(1 : ℤ), 0; 0, -1] := by
  decide

-- E₄ ladder: λ = 2 × (1 - 2) = -2, and its steps from weights 4, 6, 8 are 4, 10, 18.
example : ((4 : ℝ) / 2) * (1 - (4 : ℝ) / 2) = -2 := by norm_num
example : ladderStep (-2) 4 = 4 := by norm_num [ladderStep]
example : ladderStep (-2) 6 = 10 := by norm_num [ladderStep]
example : ladderStep (-2) 8 = 18 := by norm_num [ladderStep]

-- The picture: the even two-sided ladder with λ = -2 has steps 4, 0, -2, -2, 0 from
-- weights -6, -4, -2, 0, 2, so it breaks at -4 → -2 and at 2 → 4.
example : ladderStep (-2) (-6) = 4 := by norm_num [ladderStep]
example : ladderStep (-2) (-4) = 0 := by norm_num [ladderStep]
example : ladderStep (-2) (-2) = -2 := by norm_num [ladderStep]
example : ladderStep (-2) 0 = -2 := by norm_num [ladderStep]
example : ladderStep (-2) 2 = 0 := by norm_num [ladderStep]

-- The failure: λ = -1 gives step -1 from weight 0, and squared lengths -5 at weight 6
-- and -1/5 at weight -6 when ‖v_0‖² = 1.
example : ladderStep (-1) 0 = -1 := by norm_num [ladderStep]
example : ladderStep (-1) 0 * ladderStep (-1) 2 * ladderStep (-1) 4 = -5 := by
  norm_num [ladderStep]
example : 1 / (ladderStep (-1) (-2) * ladderStep (-1) (-4) * ladderStep (-1) (-6)) = -1 / 5 := by
  norm_num [ladderStep]

-- The 2-dimensional representation: λ = -3/4, with r_{-1} = -1 and r_1 = 0.
example : ladderStep (-3 / 4) (-1) = -1 := by norm_num [ladderStep]
example : ladderStep (-3 / 4) 1 = 0 := by norm_num [ladderStep]

-- Complementary series on odd weights fails: λ = 975/4096 gives r_{-1} = -49/4096.
example : ladderStep (975 / 4096) (-1) = -49 / 4096 := by norm_num [ladderStep]

#print axioms unitary_ladder_step_sq_norm
#print axioms two_sided_ladder_positive_iff
#print axioms discrete_series_ladder_positive
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'unitary_ladder_step_sq_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'two_sided_ladder_positive_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'discrete_series_ladder_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: set `T` to `0.0`. The principal series drops to $`\lambda = 0.25`$, its smallest steps are 0.25, and every assert still holds: this is the bottom edge of the principal series.
> - Guess first: change both `39 / 64` to `0.9`. Then $`\lambda = 0.09`$, still complementary and unitary on even weights, while the odd step $`r_{-1}`$ drops to −0.16.
> - Guess first: change `lap(F4, Z0, h, 4)` to `lap(F4, Z0, h, 2)`. The weight-4 Laplacian of $`y^2 E_4`$ reads −2.3150, not −2, and the weight assert stops the run: the weight in the operator must match the form.
> - Guess first: in `coeff`, change `-2 * s` to `-1 * s`. The circle model is then a different series from the one the rule describes, and the circle-model assert stops the run.

---

## The usual mistake

> [!warning]
> **Reading unitarity off the sign of the Casimir.** A negative $`\lambda`$ does not rule a ladder out. $`D_4^+`$ has $`\lambda = -2`$ and steps 4, 10, 18, all positive. Unitarity is a test on each step the ladder actually takes, not on one number.
>
> - **Odd complementary series.** At $`\lambda = 0.2380`$ an odd two-sided ladder has $`r_{-1} = -0.0120`$: only even weights carry it.
> - **The Casimir alone names the representation.** At $`\lambda = -2`$ the even two-sided ladder breaks into $`D_4^-`$, a 3-dimensional piece and $`D_4^+`$; the middle one has steps of −2.
> - **Finite means unitary.** The 2-dimensional representation has $`r_{-1} = -1`$. Only the trivial representation is both finite and unitary.
> - **The plain Laplacian on a modular form.** On $`y^2 E_4`$ it gives $`-2.63 + 6.88i`$, not −2.

---

## Where you meet it in real life

- **Waves on the modular surface.** A Maass cusp form is an eigenfunction of $`\Delta`$ that repeats under the whole-number matrices. Each one spans a principal-series ladder; the first has $`t = 9.5337`$, computed to high precision by Then.
- **Selberg's eigenvalue conjecture.** For the congruence subgroups of the modular group, the conjecture says every nonzero Laplacian eigenvalue is at least $`\tfrac14`$: no complementary series appears. It is open as of 2026-11-30. Kim and Sarnak proved $`\lambda \geq 975/4096 = 0.2380`$, which is $`s = 39/64`$ on this card.
- **Modular forms as representations.** A weight-$`k`$ holomorphic cusp form is a lowest-weight vector of $`D_k^+`$. This is how number theorists move from forms to automorphic representations.
- **Physics in 2 + 1 dimensions.** The Lorentz group of a plane in time is covered by SL(2, R). Bargmann classified its unitary representations in 1947 to describe relativistic particles in that setting.

> **Say it back**
> A unitary representation of SL(2, R) is a ladder of rotation weights, whole numbers spaced by 2. Raising and lowering operators move along it, and unitarity makes the step down minus the adjoint of the step up. The Casimir is one number λ for the whole ladder, and each step has squared length λ + n(n + 2)/4. Demanding that every step taken is positive leaves the trivial representation, the principal series above 1/4, the even complementary series between 0 and 1/4, and the one-sided discrete series. On the plane λ is the Laplacian eigenvalue, and a weight-k modular form starts the ladder D_k^+.

---

## What this builds on

- [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md): the bracket rules, ladders stepping by two, and the Casimir $`C`$; here the ladders may run forever.
- [SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md): how the group moves $`\mathbb{H}`$, and the house matrix's geodesic.
- [Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md): what a unitary representation and an irreducible one are for a group with a topology.
- [Induced representations](10-induced-representations-and-the-mackey-machine.md): the principal series is induced from the upper triangular matrices, which is the circle model the code builds.
- [Volume form and Laplace-Beltrami](../05-Riemannian%20Geometry/08-volume-form-and-the-laplace-beltrami-operator.md): the Laplacian $`\Delta_g`$, whose negative is the Casimir on functions on $`\mathbb{H}`$.
- [Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md): $`E_4`$ and the weight-$`k`$ transformation rule.
- [The Heisenberg group and Stone-von Neumann](11-heisenberg-group-and-stone-von-neumann.md): the shelf's other noncompact group whose unitary representations are fully listed; a parallel case, not a prerequisite.

## Where this goes next

- [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md): the next card. In a unitary representation with no fixed vector, matrix coefficients fade to zero as the matrix runs off to infinity, which makes the group's actions mix.
- [Ratner's theorems in outline](14-ratner-theorems-and-the-oppenheim-conjecture.md): the orbits of unipotent subgroups, where this representation theory feeds equidistribution.

The question this card leaves open is which of these ladders occur, and how often, inside $`L^2`$ of a quotient such as the modular surface: Selberg's conjecture is the sharpest form of it.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Bargmann, V. "Irreducible unitary representations of the Lorentz group." *Annals of Mathematics* 48 (1947), 568–640. [doi:10.2307/1969129](https://doi.org/10.2307/1969129). The original list, found by this ladder method.
- Lang, Serge. *SL2(R)*. Graduate Texts in Mathematics 105, Springer, 1985. [Publisher page](https://link.springer.com/book/10.1007/978-1-4612-5142-2). Chapter VI classifies the ladders; the passage from group to ladder is proved there, and chapters III and IX build the induced and discrete series as representations of the group.
- Howe, Roger, and Eng-Chye Tan. *Non-Abelian Harmonic Analysis: Applications of SL(2, R)*. Universitext, Springer, 1992. [Publisher page](https://link.springer.com/book/10.1007/978-1-4613-9200-2). Chapter II treats the Casimir, positivity and the unitary dual.
- Kim, Henry H. "Functoriality for the exterior square of GL4 and the symmetric fourth of GL2," with appendices by Ramakrishnan and by Kim and Sarnak. *Journal of the American Mathematical Society* 16 (2003), 139–183. [doi:10.1090/S0894-0347-02-00410-1](https://doi.org/10.1090/S0894-0347-02-00410-1). The bound 975/4096 toward Selberg's conjecture.
- Then, Holger. "Maaß cusp forms for large eigenvalues." *Mathematics of Computation* 74 (2005), 363–381. [doi:10.1090/S0025-5718-04-01658-8](https://doi.org/10.1090/S0025-5718-04-01658-8). High-precision eigenvalues of Maass cusp forms on the modular group.
