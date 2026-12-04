# Howe-Moore for SL(2, R): matrix coefficients of a unitary representation with no invariant vectors fade to 0 at infinity, so the geodesic flow on a finite-area hyperbolic surface is mixing

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Howe-Moore for SL(2, R)

---

## General Overview

Fold the hyperbolic plane by the whole-number matrices of determinant 1, the group SL(2, ℤ). What is left is the **modular surface**: a finite surface with one horn, called the cusp, running off to infinity. Its area is $`\pi/3 = 1.047198`$. The part above height 2, the points $`x + iy`$ with $`y > 2`$, is called $`C`$ here. It takes 47.7465% of that area.

Start 9,508 particles at random points in $`C`$, each pointing in a random direction. Let each one travel 4 units of hyperbolic length along its geodesic, the surface's straightest path. Now 47.886% of them are in $`C`$. After 12 units the share is 47.129%. The share of particles in $`C`$ has fallen to the share of area that $`C`$ takes up. Starting in $`C`$ no longer tells you anything about where a particle is. That forgetting is **mixing**.

Nothing in that experiment is special to the modular surface or to $`C`$. The reason is a fact about the group SL(2, ℝ) itself, in three links:

1. **Mautner.** Let the group act on a space of vectors without changing lengths (a unitary representation). A vector that the stretching matrices $`a_t = \mathrm{diag}(e^t, e^{-t})`$ leave fixed is then fixed by the whole group.
2. **Howe-Moore.** So if nothing is fixed, every overlap number fades to 0 as the group element runs off to infinity. The overlap, written $`\langle \rho(g)v, w\rangle`$, measures how much of a vector $`w`$ is left in a vector $`v`$ after the element $`g`$ acts on it through the representation $`\rho`$.
3. **Moore.** On any finite-area quotient, only the constants are fixed. So overlaps of mean-zero functions fade, and the geodesic flow mixes.

**In a unitary representation of SL(2, ℝ) with no invariant vectors, every matrix coefficient tends to 0 as the group element goes to infinity, so on the quotient by any lattice the geodesic flow is mixing and the geodesic and horocycle flows are ergodic.**

**What kind of fact this is:** three theorems. The Mautner phenomenon and the Howe-Moore theorem for SL(2, ℝ) are proved on this card in Why it works, with the long step in a fold. Moore's ergodicity theorem follows in one step. The version for other simple groups, such as SL(n, ℝ), is stated with a source, not proved. Two facts are used and not proved here: the Cartan decomposition, from [Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md), and the weak compactness of bounded sets in a Hilbert space.

### The picture: the chain of the argument

```mermaid
flowchart LR
    A["a_t n_s a_-t = n_(e^2t s)<br/>shrinks to I as t → −∞"] --> B["Mautner:<br/>fixed by a_t ⇒ fixed by G"]
    B --> C["Howe-Moore:<br/>no fixed vectors ⇒<br/>coefficients → 0"]
    D["Γ a lattice:<br/>Γ\G has finite volume"] --> E["only constants are fixed<br/>on L²(Γ\G)"]
    C --> F["Moore: geodesic flow mixing,<br/>geodesic and horocycle flows ergodic"]
    E --> F
```

The left column is pure group theory about SL(2, ℝ). The second input, finite volume, is the one place the surface enters.

---

## The formula

Notation first, in words.

- $`G = \mathrm{SL}(2, \mathbb R)`$ is the group of real 2 × 2 matrices with determinant 1. It moves the upper half-plane $`\mathbb H^2`$ by $`g \cdot z = (az + b)/(cz + d)`$ ([SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md)). Plain $`a, b, c, d`$ are always the entries of $`g`$ = `[[a, b], [c, d]]`; the stretch $`a_t`$ below carries a subscript, and the coefficient $`c(g)`$ carries its argument.
- Three families of elements: the **stretch** $`a_t = \mathrm{diag}(e^t, e^{-t})`$, the **shears** $`n_s`$ (upper) and $`\bar n_s`$ (lower), and the **turns** $`k_\theta`$, which form SO(2).

```math
a_t = \begin{pmatrix} e^t & 0 \\ 0 & e^{-t} \end{pmatrix}, \quad n_s = \begin{pmatrix} 1 & s \\ 0 & 1 \end{pmatrix}, \quad \bar n_s = \begin{pmatrix} 1 & 0 \\ s & 1 \end{pmatrix}, \quad k_\theta = \begin{pmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{pmatrix}
```

- A **unitary representation** $`\rho`$ sends each $`g`$ to a length-keeping linear map $`\rho(g)`$ of a Hilbert space $`\mathcal H`$, respecting products and continuous in $`g`$ ([Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md)). The letter $`\rho`$ keeps $`\pi`$ free for 3.14159.
- A **matrix coefficient** is the number $`\langle \rho(g)v, w\rangle`$ for two fixed vectors $`v, w`$: how much of $`w`$ is in $`v`$ after $`g`$ has acted.
- The **size** of $`g`$ is $`\lVert g\rVert = \sqrt{a^2 + b^2 + c^2 + d^2}`$. "$`g \to \infty`$" means $`\lVert g\rVert \to \infty`$.

The whole card turns on one line of matrix algebra, the **conjugation identity**:

```math
a_t\, n_s\, a_{-t} = n_{e^{2t}s}, \qquad a_t\, \bar n_s\, a_{-t} = \bar n_{e^{-2t}s}
```

**Read it aloud:** stretching, shearing by s, and un-stretching is the same as shearing by e to the 2t times s; so as t goes to minus infinity the upper shear shrinks to the identity, and as t goes to plus infinity the lower one does.

The three theorems:

```math
\text{Mautner:}\quad \rho(a_t)v = v \ \text{for all } t \;\Longrightarrow\; \rho(g)v = v \ \text{for all } g \in G
```

**Read it aloud:** a vector the stretches leave alone is left alone by every element of the group.

```math
\text{Howe-Moore:}\quad \text{no nonzero } v \text{ with } \rho(G)v = v \;\Longrightarrow\; \langle \rho(g)v, w\rangle \to 0 \ \text{as } \lVert g\rVert \to \infty, \ \text{for all } v, w \in \mathcal H
```

**Read it aloud:** if no vector is fixed by everything, every overlap number fades to zero far out in the group.

A **lattice** $`\Gamma`$ is a discrete subgroup of $`G`$ whose quotient $`\Gamma\backslash G`$ has finite volume. SL(2, ℤ) is one: its quotient is the modular surface with all its directions, volume $`\tfrac{\pi}{3} \times \pi`$ when the area $`dx\,dy/y^2`$ is paired with $`d\theta`$ for the turn $`k_\theta`$, $`\theta`$ from 0 to $`\pi`$. Scale that volume to 1 and call the result $`\mu`$. ($`\Gamma`$ here is a group, not the Christoffel symbols of shelf 05.)

```math
\text{Moore:}\quad \mu\{x \in Q : x\,a_t \in P\} \;\longrightarrow\; \mu(P)\,\mu(Q) \quad \text{as } t \to \infty, \ \text{for all measurable } P, Q \subset \Gamma\backslash G
```

**Read it aloud:** the share of points that start in Q and sit in P after time t tends to the product of the two sizes, so starting place and ending place become independent.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`\mathbb H^2`$ | SL(2, ℝ), and the half-plane it moves | `[[2, 1], [1, 1]]` moves the geodesic from $`(1-\sqrt5)/2`$ to $`(1+\sqrt5)/2`$ along itself by 1.924847 | — |
| $`a_t`$, $`t`$ | the stretch, and its parameter | $`c(a_1) = 0.648054`$ | the base point moves $`2t`$ along a geodesic |
| $`n_s`$, $`\bar n_s`$, $`s`$ | upper and lower shears | $`a_{-3} n_1 a_3 = n_{0.002479}`$ | the base point moves along a horocycle, a circle tangent to the real line |
| $`k_\theta`$, $`\theta`$ | a turn; the turns form SO(2) | $`k_{0.7}`$ | the direction turns, the point stays put |
| $`\rho`$, $`\mathcal H`$ | a unitary representation and its Hilbert space | $`L^2(\mathbb R^2)`$ with $`\rho(g)f(v) = f(g^{-1}v)`$ | — |
| $`v`$, $`w`$, $`\langle \rho(g)v, w\rangle`$ | two vectors and their matrix coefficient | — | fades as $`\lVert g\rVert`$ grows |
| $`\lVert g\rVert`$; $`a, b, c, d`$ | the size of a matrix, root of the sum of squared entries; the entries of $`g`$ | $`\lVert g\rVert^2 = 7`$ for the house $`g`$ | further out in the group |
| $`c(g)`$, $`f`$ | the coefficient of the Gaussian $`f(v) = e^{-\pi\lvert v\rvert^2}`$, divided by $`\lVert f\rVert^2`$ | $`c(g) = 2/3`$ | falls towards 0 |
| $`\Gamma`$, $`\Gamma\backslash G`$ | a lattice and the quotient it leaves | SL(2, ℤ); the modular surface with directions | — |
| $`\mu`$, $`L^2_0`$ | the volume on $`\Gamma\backslash G`$ scaled to 1; square-integrable functions on it with mean 0 | area $`\pi/3 = 1.047198`$ | — |
| $`C`$; $`P`$, $`Q`$ | the cusp region $`y > 2`$; any two measurable sets | $`\mu(C) = 0.477465`$ | larger sets overlap more |
| $`z = x + iy`$ | a point of $`\mathbb H^2`$ | $`y > 2`$ in $`C`$ | higher up the horn |

### When it holds

- **The group is SL(2, ℝ), or another noncompact simple Lie group with finite centre, such as SL(n, ℝ).** An abelian group fails: turning a circle by an irrational angle $`\alpha`$ is ergodic, but the coefficient of $`e^{2\pi i x}`$ is $`e^{2\pi i n\alpha}`$, of size 1 for every n, so it never mixes ([Ergodicity and mixing](../../10-Measure%20and%20integration/12-Ergodic%20Theory/02-ergodicity-and-mixing.md)).
- **No invariant vectors.** On $`L^2(\Gamma\backslash G)`$ the constants are invariant, and their coefficient stays 1. The theorem applies to $`L^2_0`$, the mean-zero part, which is why the share falls to $`\mu(C) = 0.477465`$ and not to 0.
- **The representation is continuous.** Mautner's limit uses $`\rho(n_s)v \to v`$ as $`s \to 0`$. In a representation without that continuity, a coefficient can jump from 1 at the identity to 0 at every shear, and nothing passes along the limit.
- **The element really goes to infinity.** The turns $`k_\theta`$ stay in a bounded set. The Gaussian's coefficient on them is 1.000000 at every angle, and the share in $`C`$ after a turn stays 1.000000.
- **$`\Gamma`$ is a lattice: finite volume.** Fold the half-plane only by $`x \mapsto x + 1`$ and the area is infinite. Then geodesics escape down to the real line: the share left in $`C`$ is 0.061737 at $`t = 3`$ and 0.003471 at $`t = 6`$, heading to 0.

---

## Why it works

### Step 0: the idea in words

Stretching squeezes shears. Conjugate a shear by a stretch and it becomes a smaller shear, as small as you like. A vector the stretch leaves fixed cannot tell a shear from a tiny shear, and a tiny shear barely moves anything. So the shear does not move it at all.

Howe-Moore runs the same squeeze on the limit of a fading sequence. Take any limit of $`\rho(a_t)`$ as $`t \to \infty`$. The squeeze shows that limit cannot see the lower shears. Mautner then says what it sees is fixed by the whole group. With nothing fixed, the limit is 0.

### Step 1: the conjugation identity

Multiply out. $`a_t n_s = \begin{pmatrix} e^t & e^t s \\ 0 & e^{-t} \end{pmatrix}`$, and multiplying by $`a_{-t}`$ on the right scales the top-right entry by $`e^t`$ once more, giving $`e^{2t}s`$. The diagonal comes back to 1, 1. The lower shear is the mirror image, with $`e^{-2t}`$.

With $`s = 1`$: at $`t = 1`$ the shear grows to 7.389056. At $`t = -1`$ it is 0.135335, at $`t = -3`$ it is 0.002479, and at $`t = -6`$ it is 0.000006. Its distance from the identity matrix is that same number, so it heads to the identity.

### Step 2: Mautner, stretch to whole group

Let $`\rho(a_t)v = v`$ for all t. Apply $`\rho(a_t)`$, which keeps lengths, and use the identity:

```math
\lVert \rho(n_s)v - v\rVert = \lVert \rho(a_t)\rho(n_s)v - \rho(a_t)v\rVert = \lVert \rho(a_t n_s a_{-t})\rho(a_t)v - v\rVert = \lVert \rho(n_{e^{2t}s})v - v\rVert
```

**Read it aloud:** how far a shear by s moves v equals how far a shear by e to the 2t times s moves it.

Let $`t \to -\infty`$. The shear $`n_{e^{2t}s}`$ tends to the identity, so by continuity the right side tends to 0. The left side does not depend on t, so it is 0: $`\rho(n_s)v = v`$. With $`t \to +\infty`$ the same argument fixes every lower shear $`\bar n_s`$.

Upper and lower shears together make every element of $`G`$. When $`c \ne 0`$,

```math
\begin{pmatrix} a & b \\ c & d \end{pmatrix} = n_{(a-1)/c}\;\bar n_c\;n_{(d-1)/c}
```

as multiplying out shows, using $`ad - bc = 1`$ for the top-right entry. When $`c = 0`$, first multiply by $`\bar n_1`$, which makes the lower-left entry $`a \ne 0`$. So $`v`$ is fixed by all of $`G`$.

### Step 3: Mautner, shears to stretch

Now let $`v`$ be fixed by every upper shear, and look at the coefficient $`\varphi(g) = \langle \rho(g)v, v\rangle`$. It does not change when $`g`$ is multiplied by a shear on either side: $`\varphi(n_x g\, n_y) = \varphi(g)`$.

The same factorisation as Step 2, with $`a = e^t`$, $`d = e^{-t}`$ and $`b = 0`$, gives a squeeze:

```math
n_x\, \bar n_\varepsilon\, n_y = \begin{pmatrix} e^t & 0 \\ \varepsilon & e^{-t} \end{pmatrix}, \qquad x = \frac{e^t - 1}{\varepsilon}, \quad y = \frac{e^{-t} - 1}{\varepsilon}
```

**Read it aloud:** a huge shear, a tiny lower shear and another huge shear multiply to a matrix that is $`a_t`$ except for $`\varepsilon`$ in one corner.

So $`\varphi(\bar n_\varepsilon) = \varphi(n_x \bar n_\varepsilon n_y)`$. Let $`\varepsilon \to 0`$: the left side tends to $`\varphi(I) = \lVert v\rVert^2`$, and the right side tends to $`\varphi(a_t)`$. Then

```math
\lVert \rho(a_t)v - v\rVert^2 = 2\lVert v\rVert^2 - 2\,\mathrm{Re}\,\varphi(a_t) = 0 .
```

So $`v`$ is fixed by every $`a_t`$, and Step 2 finishes the job. At $`t = 1`$: $`\varepsilon = 0.1`$ needs $`x = 17.182818`$ and $`y = -6.321206`$, and the product sits 0.100000 from $`a_1`$. At $`\varepsilon = 0.001`$ the shears are 1718.281828 and −632.120559, and the gap is 0.001000.

Turning by a quarter turn swaps the two kinds of shear: $`k_{\pi/2}\, n_s\, k_{\pi/2}^{-1} = \bar n_{-s}`$. So a vector fixed by every lower shear is fixed by all of $`G`$ too.

### Step 4: Howe-Moore

The Cartan decomposition writes every $`g`$ as $`k_\alpha\, a_t\, k_\beta`$ with $`t \ge 0`$, and then $`\lVert g\rVert^2 = 2\cosh 2t`$ ([Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md)). The turns are bounded, so $`g \to \infty`$ means $`t \to \infty`$. It is enough to show that $`\rho(a_t)`$ fades.

Along any $`t_j \to \infty`$, some subsequence of $`\rho(a_{t_j})`$ has coefficients converging to those of an operator $`E`$. The conjugation identity shows $`E`$ cannot see the lower shears. So every vector $`E^* w`$ is fixed by them, hence by $`G`$ (Step 3), hence is 0. So $`E = 0`$.

<details>
<summary>Detailed proof: matrix coefficients tend to 0</summary>

Suppose not. Then there are $`v, w`$, a number $`\delta > 0`$ and elements $`g_j \to \infty`$ with $`\lvert\langle \rho(g_j)v, w\rangle\rvert \ge \delta`$. Write $`g_j = k_j a_{t_j} k'_j`$ with $`t_j \to \infty`$.

SO(2) is compact, so after passing to a subsequence $`k_j \to k`$ and $`k'_j \to k'`$. Each $`\rho(a_{t_j})`$ has norm 1. Fix a countable dense set in $`\mathcal H`$ (it has one: every $`L^2`$ space on this card is separable); a diagonal choice of subsequence makes $`\langle \rho(a_{t_j})u, u'\rangle`$ converge for all $`u, u'`$ in that set, and then for all $`u, u'`$, to $`\langle Eu, u'\rangle`$ for a bounded operator $`E`$.

For any $`u, w`$ and any s, the conjugation identity gives

$`\displaystyle \langle \rho(a_t)\rho(\bar n_s)u, w\rangle = \langle \rho(\bar n_{e^{-2t}s})\rho(a_t)u, w\rangle = \langle \rho(a_t)u, \rho(\bar n_{-e^{-2t}s})w\rangle .`$

As $`t \to \infty`$, $`\rho(\bar n_{-e^{-2t}s})w \to w`$ in norm, by continuity. The operators $`\rho(a_t)`$ have norm 1, so along the subsequence the right side tends to $`\langle Eu, w\rangle`$. The left side tends to $`\langle E\rho(\bar n_s)u, w\rangle`$. So $`E\rho(\bar n_s) = E`$ for every s.

Take adjoints: $`\rho(\bar n_s)^* E^* = E^*`$, and $`\rho(\bar n_s)^* = \rho(\bar n_{-s})`$. So every vector $`E^* w`$ is fixed by all lower shears. By Step 3, turned a quarter turn, it is fixed by all of $`G`$. There are no such nonzero vectors, so $`E^* = 0`$ and $`E = 0`$.

Finally, $`\langle \rho(g_j)v, w\rangle = \langle \rho(a_{t_j})\rho(k'_j)v, \rho(k_j)^* w\rangle`$. Here $`\rho(k'_j)v \to \rho(k')v`$ and $`\rho(k_j)^* w \to \rho(k)^* w`$ in norm, and the operators in the middle have norm 1. So the coefficient tends to $`\langle E\rho(k')v, \rho(k)^* w\rangle = 0`$, which contradicts $`\ge \delta`$.

</details>

### Step 5: Moore's ergodicity theorem

Let $`\Gamma`$ be a lattice. Let $`G`$ act on functions on $`\Gamma\backslash G`$ from the right: $`\rho(g)f(x) = f(xg)`$. The volume $`\mu`$ is unchanged by right translation, so $`\rho`$ is unitary on $`L^2(\Gamma\backslash G)`$. Finite volume is what makes the constant function square-integrable, and $`\mu`$ a probability.

A function fixed by all of $`G`$ is constant almost everywhere, because $`G`$ carries any point of $`\Gamma\backslash G`$ to any other. On $`L^2_0`$, the functions with mean 0, the only such function is 0. So Howe-Moore applies to $`L^2_0`$. Split $`\mathbf 1_P = \mu(P) + f_0`$ and $`\mathbf 1_Q = \mu(Q) + h_0`$ into mean and mean-zero part. The cross terms vanish, and

```math
\mu\{x \in Q : x\,a_t \in P\} = \langle \rho(a_t)\mathbf 1_P, \mathbf 1_Q\rangle = \mu(P)\,\mu(Q) + \langle \rho(a_t) f_0, h_0\rangle \;\longrightarrow\; \mu(P)\,\mu(Q) .
```

That is mixing. Nothing used $`a_t`$ in particular: any $`g \to \infty`$ works, including the shears $`n_s`$ as $`s \to \infty`$. So the horocycle flow mixes too. Mixing implies ergodic ([Ergodicity and mixing](../../10-Measure%20and%20integration/12-Ergodic%20Theory/02-ergodicity-and-mixing.md), Step 5), so both flows are ergodic.

The same one line gives Moore's theorem in full for SL(2, ℝ). Let $`H`$ be any closed subgroup that is not compact. If $`f`$ in $`L^2_0`$ is fixed by $`H`$, its overlap with itself stays at $`\lVert f\rVert^2`$ along elements of $`H`$ running to infinity, yet Howe-Moore sends it to 0. So $`f = 0`$, and $`H`$ acts ergodically.

**The general theorem, stated and not proved here.** Howe and Moore proved the decay for every noncompact simple Lie group with finite centre, such as SL(n, ℝ) for n ≥ 2. Moore's theorem follows as above: for a lattice $`\Gamma`$ in such a group $`G`$, every closed noncompact subgroup acts ergodically on $`\Gamma\backslash G`$. The proof for SL(n, ℝ) runs the same squeeze with more shears (Zimmer, Chapter 2, in Sources).

### Step 6: why this is the geodesic flow

Send $`g`$ to the point $`g \cdot i`$ and the direction that $`g`$ carries the upward arrow at $`i`$ to. That matches $`\Gamma\backslash G`$ with the unit tangent vectors of the surface (up to the sign $`\pm I`$, which moves nothing).

Then $`g\,a_t \cdot i = g \cdot (e^{2t} i)`$. The point $`e^{2t}i`$ lies $`2t`$ above $`i`$ in hyperbolic length, straight up the geodesic. So right multiplication by $`a_t`$ slides every point $`2t`$ along its geodesic: it is the geodesic flow at speed 2. Likewise $`g\,n_s \cdot i = g \cdot (i + s)`$ slides along a horocycle, a circle tangent to the real line.

The modular surface has finite area by two roads. The region $`\lvert x\rvert \le \tfrac12`$, $`\lvert z\rvert \ge 1`$ has area $`\int_{-1/2}^{1/2} dx/\sqrt{1 - x^2} = 2\arcsin\tfrac12`$. Gauss-Bonnet gives $`\pi`$ minus the angles $`\tfrac\pi3, \tfrac\pi3, 0`$ of its corners, each the angle between the two sides that meet there. Both are $`\pi/3`$.

---

## Worked numbers, by hand

A clean test case: $`\mathbb R^2`$ with $`\rho(g)f(v) = f(g^{-1}v)`$, which keeps area because $`\det g = 1`$. No nonzero square-integrable function is fixed by all of $`G`$, since such a function would be constant off the origin. For the Gaussian $`f(v) = e^{-\pi\lvert v\rvert^2}`$, a Gaussian integral gives

```math
c(g) = \frac{\langle \rho(g)f, f\rangle}{\lVert f\rVert^2} = \frac{2}{\sqrt{2 + \lVert g\rVert^2}} .
```

**Read it aloud:** the overlap of the Gaussian with its own image under g is two over the root of two plus the squared size of g.

For a symmetric $`g`$ of determinant 1, $`\lVert g\rVert^2 = \mathrm{tr}(g^2) = (\mathrm{tr}\, g)^2 - 2`$, so $`c(g) = 2/\mathrm{tr}\, g`$. The house matrix $`g`$ = `[[2, 1], [1, 1]]` and its powers are symmetric.

| Step | Arithmetic | Value |
| --- | --- | --- |
| shear after conjugation, $`t = -1`$ | $`e^{-2} \times 1`$ | 0.135335 |
| shear after conjugation, $`t = -3`$ | $`e^{-6} \times 1`$ | 0.002479 |
| house $`g`$: size squared | $`4 + 1 + 1 + 1`$ | 7 |
| $`c(g)`$ | $`2/\sqrt{9} = 2/\mathrm{tr}\, g`$ | 0.666667 |
| $`c(g^2)`$, $`g^2`$ = `[[5, 3], [3, 2]]` | $`2/7`$ | 0.285714 |
| $`c(g^3)`$, trace 18 | $`2/18`$ | 0.111111 |
| $`c(g^4)`$, trace 47 | $`2/47`$ | 0.042553 |
| $`c(a_1)`$ | $`2/\sqrt{2 + 2\cosh 2} = 1/\cosh 1`$ | 0.648054 |
| area of the modular surface | $`2\arcsin\tfrac12 = \pi/3`$ | 1.047198 |
| $`\mu(C)`$, region $`y > 2`$ | $`\int_2^\infty dy/y^2 = \tfrac12`$, then $`\tfrac12 / \tfrac\pi3`$ | **0.477465** |

The overlap falls with every power of $`g`$, because each power stretches further: the house matrix is a turned copy of $`a_t`$ with $`t = 0.962424`$, and $`1/\cosh t`$ = 0.666667 as well. On the modular surface the same fading means a particle's chance of sitting in $`C`$ settles at 0.477465, whatever it started from.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Flow along the turns $`k_\theta`$ instead of $`a_t`$ | share in $`C`$ stays 1.000000 at $`\theta`$ = 0.5, 1.5, 3.0 radians | SO(2) is compact, so $`k_\theta`$ never goes to infinity; a turn changes the direction, never the point |
| Drop the lattice: fold only by $`x \mapsto x + 1`$ | share 0.061737 at $`t = 3`$, 0.003471 at $`t = 6`$, not 0.477465 | infinite area: geodesics run down to the real line and never come back |
| Run the conjugation limit the wrong way, $`t \to +\infty`$ | upper shear 162754.791419 at $`t = 6`$ | stretching grows the upper shear; Mautner needs the side where it shrinks |
| Expect the share to fall to 0 | it settles at 0.477465 | the constants are invariant; Howe-Moore speaks only about mean-zero functions |

---

## Code, from first principles, and it actually runs

The code multiplies 2 × 2 matrices and does nothing cleverer. It takes four roads. It checks the conjugation and squeeze identities against their closed forms. It computes the Gaussian coefficient twice, by the formula and by a 400 × 400 grid sum, which agree to 9 decimals. It finds the area $`\pi/3`$ three ways: the closed form $`2\arcsin\tfrac12`$, Simpson's rule, and Gauss-Bonnet with each corner angle measured from the directions of the two sides that meet there. The closed form and Gauss-Bonnet are each checked against Simpson's rule in an assert of its own. Finally it samples 20,000 random unit vectors on the modular surface with a written-out SplitMix64 generator (seed 20261130), flows them, folds each back into $`\lvert x\rvert \le \tfrac12`$, $`\lvert z\rvert \ge 1`$, and counts how many are in $`C`$. The Monte Carlo share is checked against the exact $`\mu(C)`$ within 4 standard errors.

### Python

```python
# Howe-Moore for SL(2, R) -- the check behind the card.  Standard library only.
# Matrices are tuples (a, b, c, d) for [[a, b], [c, d]].  Every number on the
# card is printed here.  Roads: closed forms against grid sums, Monte Carlo
# against exact measures, and the Mautner limits against matrix products.
import math

def mul(p, q):
    return (p[0]*q[0] + p[1]*q[2], p[0]*q[1] + p[1]*q[3], p[2]*q[0] + p[3]*q[2], p[2]*q[1] + p[3]*q[3])
def a(t): return (math.exp(t), 0.0, 0.0, math.exp(-t))
def n(s): return (1.0, s, 0.0, 1.0)
def nlow(s): return (1.0, 0.0, s, 1.0)
def k(th): return (math.cos(th), -math.sin(th), math.sin(th), math.cos(th))
def dist(p, q): return math.sqrt(sum((x - y)**2 for x, y in zip(p, q)))
def f6(x): return f"{x:.6f}"

print("1. Mautner: a_t n_1 a_-t = n_(e^(2t)), shrinking to the identity as t -> -infinity")
for t in [1.0, 0.0, -1.0, -3.0, -6.0]:
    m = mul(mul(a(t), n(1.0)), a(-t))
    assert abs(m[1] - math.exp(2*t)) < 1e-9 * math.exp(2*t) and m[2] == 0.0
    print(f"conj,t={t:+.0f},top_right={m[1]:.6f},distance_to_identity={dist(m, (1, 0, 0, 1)):.6f}")
print("2. Mautner, unipotent to diagonal: n_x nlow_eps n_y = [[e^t, 0], [eps, e^-t]] -> a_t")
for eps in [0.1, 0.01, 0.001]:
    t = 1.0
    x, y = (math.exp(t) - 1) / eps, (math.exp(-t) - 1) / eps
    m = mul(mul(n(x), nlow(eps)), n(y))
    assert dist(m, (math.exp(t), 0.0, eps, math.exp(-t))) < 1e-9
    print(f"squeeze,eps={eps},x={x:.6f},y={y:.6f},distance_to_a_1={dist(m, a(t)):.6f}")

print("3. Gaussian f = exp(-pi |v|^2) in L2(R^2): c(g) = <f(g^-1 v), f> / |f|^2")
def coef_formula(g): return 2.0 / math.sqrt(2.0 + sum(x*x for x in g))
def coef_grid(g, L=4.0, m=400):
    gi, h, tot = (g[3], -g[1], -g[2], g[0]), 2*L/m, 0.0
    for i in range(m):
        u = -L + (i + 0.5)*h
        for j in range(m):
            v = -L + (j + 0.5)*h
            p, q = gi[0]*u + gi[1]*v, gi[2]*u + gi[3]*v
            tot += math.exp(-math.pi*(p*p + q*q + u*u + v*v))
    return tot*h*h / 0.5
g = (2.0, 1.0, 1.0, 1.0)
for name, m in [("identity", (1.0, 0.0, 0.0, 1.0)), ("g", g), ("a_1", a(1.0)), ("a_3", a(3.0)),
                ("n_5", n(5.0)), ("k_0.7", k(0.7))]:
    cf, cg = coef_formula(m), coef_grid(m)
    assert abs(cf - cg) < 1e-9
    print(f"coef,{name},formula={cf:.6f},grid={cg:.6f}")
assert abs(coef_formula(a(1.0)) - 1/math.cosh(1.0)) < 1e-12
p = g
for j in range(1, 5):
    tr = p[0] + p[3]
    assert abs(coef_formula(p) - 2/tr) < 1e-12
    print(f"power,g^{j},trace={tr:.0f},coef={coef_formula(p):.6f},2/trace={2/tr:.6f}")
    p = mul(p, g)
tg = math.acosh(1.5)
print(f"house,g_conjugate_to_a_t_with_t={tg:.6f},stretch_2t={2*tg:.6f},1/cosh_t={1/math.cosh(tg):.6f}")

print("4. Modular surface: area of |x| <= 1/2, |z| >= 1 under dx dy / y^2")
S = 200; h = 1.0 / S
simpson = sum((1 if i in (0, S) else 4 if i % 2 else 2) / math.sqrt(1 - (-0.5 + i*h)**2) for i in range(S + 1)) * h / 3
area = 2 * math.asin(0.5)                       # closed form: the integral of dx / sqrt(1 - x^2)
def angle(u, w): return math.atan2(abs(u[0]*w[1] - u[1]*w[0]), u[0]*w[0] + u[1]*w[1])
x0 = 0.5; y0 = math.sqrt(1 - x0*x0); up = (0.0, 1.0)   # corner where x = 1/2 meets |z| = 1; sides head up
corners = [angle(up, (-y0, x0)), angle(up, (y0, x0)), angle(up, up)]  # arc tangents at +-x0 + i y0; the cusp
gb = math.pi - sum(corners)                     # Gauss-Bonnet with curvature -1
assert abs(simpson - area) < 1e-9
assert abs(gb - simpson) < 1e-9
print(f"area,closed_form={area:.6f},simpson={simpson:.6f},gauss_bonnet={gb:.6f}")
print(f"corner_angles,at_e^(i pi/3)={corners[0]:.6f},at_e^(2i pi/3)={corners[1]:.6f},at_cusp={corners[2]:.6f}")
state = 20261130
def rnd():
    global state
    state = (state + 0x9E3779B97F4A7C15) & 0xFFFFFFFFFFFFFFFF
    z = state
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & 0xFFFFFFFFFFFFFFFF
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & 0xFFFFFFFFFFFFFFFF
    return ((z ^ (z >> 31)) >> 11) / 9007199254740992.0
def frame(x, y, th): return mul((math.sqrt(y), x/math.sqrt(y), 0.0, 1/math.sqrt(y)), k(th))
def height(g, invert):
    for _ in range(500):
        p, q, r, s = g
        den = r*r + s*s
        x, y = (p*r + q*s) / den, 1.0 / den
        m = math.floor(x + 0.5)
        if m != 0: g = (p - m*r, q - m*s, r, s)
        elif invert and x*x + y*y < 1.0: g = (-r, -s, p, q)
        else: return y
    raise RuntimeError("no reduction")
N, umax, tries = 20000, 2/math.sqrt(3), 0
starts = []
while len(starts) < N:
    x, u, th = rnd() - 0.5, rnd()*umax, rnd()*math.pi
    tries += 1
    if u == 0.0 or x*x + 1/(u*u) < 1.0: continue
    starts.append((frame(x, 1/u, th), 1/u))
inC = sum(y0 > 2.0 for _, y0 in starts)
muC = 0.5 / area
se = math.sqrt(muC*(1 - muC)/N)
print(f"cusp,mu_C_exact={muC:.6f},mu_C_monte_carlo={inC/N:.6f},area_monte_carlo={N/tries*umax:.6f}")
assert abs(inC/N - muC) < 4*se
assert abs(N/tries*umax - area) < 0.01
ncusp = inC
print(f"5. Mixing: of {ncusp} starts in C = {{y > 2}}, the share in C after the flow; mu(C) = {muC:.6f}")
def share(flow, invert=True, level=2.0):
    inside = [s0 for s0, y0 in starts if y0 > level]
    return sum(height(mul(s0, flow), invert) > level for s0 in inside) / len(inside)
se_c = math.sqrt(muC*(1 - muC)/ncusp)
for t in [0.0, 0.5, 1.0, 1.5, 2.0, 3.0, 4.0, 5.0, 6.0]:
    sh = share(a(t))
    print(f"geodesic,t={t:.1f},distance={2*t:.1f},share={sh:.6f}")
assert abs(sh - muC) < 4*se_c
for s in [1.0, 3.0, 10.0, 30.0, 100.0]:
    sh = share(n(s))
    print(f"horocycle,s={s:.0f},share={sh:.6f}")
assert abs(sh - muC) < 4*se_c
print("6. What breaks")
shk = [share(k(th)) for th in [0.5, 1.5, 3.0]]
assert min(shk) == 1.0
print(f"rotation_SO2,theta=0.5/1.5/3.0,share={shk[0]:.6f}/{shk[1]:.6f}/{shk[2]:.6f}")
for t in [3.0, 6.0]:
    print(f"no_lattice_strip,t={t:.1f},share={share(a(t), invert=False):.6f}")
print(f"wrong_direction,t=+6,top_right_of_a_t_n_1_a_-t={mul(mul(a(6.0), n(1.0)), a(-6.0))[1]:.6f}")
print(f"try,C=y>1.5,mu={(2/3)/area:.6f},share_t6={share(a(6.0), level=1.5):.6f}")
h2 = (3.0, 2.0, 1.0, 1.0)
print(f"try,[[3,2],[1,1]],coef={coef_formula(h2):.6f},grid={coef_grid(h2):.6f},2/trace={2/4:.6f}")
print(f"try,n_20,coef={coef_formula(n(20.0)):.6f}")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
1. Mautner: a_t n_1 a_-t = n_(e^(2t)), shrinking to the identity as t -> -infinity
conj,t=+1,top_right=7.389056,distance_to_identity=7.389056
conj,t=+0,top_right=1.000000,distance_to_identity=1.000000
conj,t=-1,top_right=0.135335,distance_to_identity=0.135335
conj,t=-3,top_right=0.002479,distance_to_identity=0.002479
conj,t=-6,top_right=0.000006,distance_to_identity=0.000006
2. Mautner, unipotent to diagonal: n_x nlow_eps n_y = [[e^t, 0], [eps, e^-t]] -> a_t
squeeze,eps=0.1,x=17.182818,y=-6.321206,distance_to_a_1=0.100000
squeeze,eps=0.01,x=171.828183,y=-63.212056,distance_to_a_1=0.010000
squeeze,eps=0.001,x=1718.281828,y=-632.120559,distance_to_a_1=0.001000
3. Gaussian f = exp(-pi |v|^2) in L2(R^2): c(g) = <f(g^-1 v), f> / |f|^2
coef,identity,formula=1.000000,grid=1.000000
coef,g,formula=0.666667,grid=0.666667
coef,a_1,formula=0.648054,grid=0.648054
coef,a_3,formula=0.099328,grid=0.099328
coef,n_5,formula=0.371391,grid=0.371391
coef,k_0.7,formula=1.000000,grid=1.000000
power,g^1,trace=3,coef=0.666667,2/trace=0.666667
power,g^2,trace=7,coef=0.285714,2/trace=0.285714
power,g^3,trace=18,coef=0.111111,2/trace=0.111111
power,g^4,trace=47,coef=0.042553,2/trace=0.042553
house,g_conjugate_to_a_t_with_t=0.962424,stretch_2t=1.924847,1/cosh_t=0.666667
4. Modular surface: area of |x| <= 1/2, |z| >= 1 under dx dy / y^2
area,closed_form=1.047198,simpson=1.047198,gauss_bonnet=1.047198
corner_angles,at_e^(i pi/3)=1.047198,at_e^(2i pi/3)=1.047198,at_cusp=0.000000
cusp,mu_C_exact=0.477465,mu_C_monte_carlo=0.475400,area_monte_carlo=1.046825
5. Mixing: of 9508 starts in C = {y > 2}, the share in C after the flow; mu(C) = 0.477465
geodesic,t=0.0,distance=0.0,share=1.000000
geodesic,t=0.5,distance=1.0,share=0.691733
geodesic,t=1.0,distance=2.0,share=0.517775
geodesic,t=1.5,distance=3.0,share=0.484539
geodesic,t=2.0,distance=4.0,share=0.478860
geodesic,t=3.0,distance=6.0,share=0.482541
geodesic,t=4.0,distance=8.0,share=0.472655
geodesic,t=5.0,distance=10.0,share=0.472339
geodesic,t=6.0,distance=12.0,share=0.471287
horocycle,s=1,share=0.700463
horocycle,s=3,share=0.502840
horocycle,s=10,share=0.482225
horocycle,s=30,share=0.483698
horocycle,s=100,share=0.483172
6. What breaks
rotation_SO2,theta=0.5/1.5/3.0,share=1.000000/1.000000/1.000000
no_lattice_strip,t=3.0,share=0.061737
no_lattice_strip,t=6.0,share=0.003471
wrong_direction,t=+6,top_right_of_a_t_n_1_a_-t=162754.791419
try,C=y>1.5,mu=0.636620,share_t6=0.634777
try,[[3,2],[1,1]],coef=0.485071,grid=0.485071,2/trace=0.500000
try,n_20,coef=0.099504
ALL CHECKS PASS
```

### Rust

```rust
// Howe-Moore for SL(2, R) -- the check behind the card.  Rust std only.
// Matrices are arrays [a, b, c, d] for [[a, b], [c, d]].  Every number on the
// card is printed here.  Roads: closed forms against grid sums, Monte Carlo
// against exact measures, and the Mautner limits against matrix products.
use std::f64::consts::PI;
type M = [f64; 4];

fn mul(p: M, q: M) -> M {
    [p[0]*q[0] + p[1]*q[2], p[0]*q[1] + p[1]*q[3], p[2]*q[0] + p[3]*q[2], p[2]*q[1] + p[3]*q[3]]
}
fn a(t: f64) -> M { [t.exp(), 0.0, 0.0, (-t).exp()] }
fn n(s: f64) -> M { [1.0, s, 0.0, 1.0] }
fn nlow(s: f64) -> M { [1.0, 0.0, s, 1.0] }
fn k(th: f64) -> M { [th.cos(), -th.sin(), th.sin(), th.cos()] }
fn dist(p: M, q: M) -> f64 {
    let mut s = 0.0;
    for i in 0..4 { s += (p[i] - q[i]) * (p[i] - q[i]); }
    s.sqrt()
}
fn coef_formula(g: M) -> f64 {
    let mut s = 0.0;
    for x in g { s += x * x; }
    2.0 / (2.0 + s).sqrt()
}
fn coef_grid(g: M) -> f64 {
    let (l, m) = (4.0, 400);
    let gi = [g[3], -g[1], -g[2], g[0]];
    let h = 2.0 * l / m as f64;
    let mut tot = 0.0;
    for i in 0..m {
        let u = -l + (i as f64 + 0.5) * h;
        for j in 0..m {
            let v = -l + (j as f64 + 0.5) * h;
            let (p, q) = (gi[0]*u + gi[1]*v, gi[2]*u + gi[3]*v);
            tot += (-PI * (p*p + q*q + u*u + v*v)).exp();
        }
    }
    tot * h * h / 0.5
}
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> f64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) >> 11) as f64 / 9007199254740992.0
    }
}
fn frame(x: f64, y: f64, th: f64) -> M { mul([y.sqrt(), x / y.sqrt(), 0.0, 1.0 / y.sqrt()], k(th)) }
fn height(mut g: M, invert: bool) -> f64 {
    for _ in 0..500 {
        let [p, q, r, s] = g;
        let den = r*r + s*s;
        let (x, y) = ((p*r + q*s) / den, 1.0 / den);
        let m = (x + 0.5).floor();
        if m != 0.0 { g = [p - m*r, q - m*s, r, s]; }
        else if invert && x*x + y*y < 1.0 { g = [-r, -s, p, q]; }
        else { return y; }
    }
    panic!("no reduction");
}
fn share(starts: &Vec<(M, f64)>, flow: M, invert: bool, level: f64) -> f64 {
    let (mut c, mut tot) = (0, 0);
    for (s0, y0) in starts {
        if *y0 > level {
            tot += 1;
            if height(mul(*s0, flow), invert) > level { c += 1; }
        }
    }
    c as f64 / tot as f64
}

fn main() {
    println!("1. Mautner: a_t n_1 a_-t = n_(e^(2t)), shrinking to the identity as t -> -infinity");
    for t in [1.0f64, 0.0, -1.0, -3.0, -6.0] {
        let m = mul(mul(a(t), n(1.0)), a(-t));
        assert!((m[1] - (2.0*t).exp()).abs() < 1e-9 * (2.0*t).exp() && m[2] == 0.0);
        println!("conj,t={:+.0},top_right={:.6},distance_to_identity={:.6}", t, m[1], dist(m, [1.0, 0.0, 0.0, 1.0]));
    }
    println!("2. Mautner, unipotent to diagonal: n_x nlow_eps n_y = [[e^t, 0], [eps, e^-t]] -> a_t");
    for eps in [0.1f64, 0.01, 0.001] {
        let t = 1.0f64;
        let (x, y) = ((t.exp() - 1.0) / eps, ((-t).exp() - 1.0) / eps);
        let m = mul(mul(n(x), nlow(eps)), n(y));
        assert!(dist(m, [t.exp(), 0.0, eps, (-t).exp()]) < 1e-9);
        println!("squeeze,eps={},x={:.6},y={:.6},distance_to_a_1={:.6}", eps, x, y, dist(m, a(t)));
    }
    println!("3. Gaussian f = exp(-pi |v|^2) in L2(R^2): c(g) = <f(g^-1 v), f> / |f|^2");
    let g: M = [2.0, 1.0, 1.0, 1.0];
    for (name, m) in [("identity", [1.0, 0.0, 0.0, 1.0]), ("g", g), ("a_1", a(1.0)), ("a_3", a(3.0)),
                      ("n_5", n(5.0)), ("k_0.7", k(0.7))] {
        let (cf, cg) = (coef_formula(m), coef_grid(m));
        assert!((cf - cg).abs() < 1e-9);
        println!("coef,{},formula={:.6},grid={:.6}", name, cf, cg);
    }
    assert!((coef_formula(a(1.0)) - 1.0 / 1.0f64.cosh()).abs() < 1e-12);
    let mut p = g;
    for j in 1..5 {
        let tr = p[0] + p[3];
        assert!((coef_formula(p) - 2.0 / tr).abs() < 1e-12);
        println!("power,g^{},trace={:.0},coef={:.6},2/trace={:.6}", j, tr, coef_formula(p), 2.0 / tr);
        p = mul(p, g);
    }
    let tg = 1.5f64.acosh();
    println!("house,g_conjugate_to_a_t_with_t={:.6},stretch_2t={:.6},1/cosh_t={:.6}", tg, 2.0*tg, 1.0 / tg.cosh());

    println!("4. Modular surface: area of |x| <= 1/2, |z| >= 1 under dx dy / y^2");
    let sn = 200;
    let h = 1.0 / sn as f64;
    let mut simpson = 0.0;
    for i in 0..=sn {
        let w = if i == 0 || i == sn { 1.0 } else if i % 2 == 1 { 4.0 } else { 2.0 };
        let x = -0.5 + i as f64 * h;
        simpson += w / (1.0 - x * x).sqrt();
    }
    simpson = simpson * h / 3.0;
    let area = 2.0 * 0.5f64.asin();                  // closed form: the integral of dx / sqrt(1 - x^2)
    let angle = |u: [f64; 2], w: [f64; 2]| (u[0]*w[1] - u[1]*w[0]).abs().atan2(u[0]*w[0] + u[1]*w[1]);
    let x0 = 0.5f64; let y0 = (1.0 - x0*x0).sqrt(); let up = [0.0, 1.0]; // corner where x = 1/2 meets |z| = 1; sides head up
    let corners = [angle(up, [-y0, x0]), angle(up, [y0, x0]), angle(up, up)]; // arc tangents at +-x0 + i y0; the cusp
    let gb = PI - (corners[0] + corners[1] + corners[2]); // Gauss-Bonnet with curvature -1
    assert!((simpson - area).abs() < 1e-9);
    assert!((gb - simpson).abs() < 1e-9);
    println!("area,closed_form={:.6},simpson={:.6},gauss_bonnet={:.6}", area, simpson, gb);
    println!("corner_angles,at_e^(i pi/3)={:.6},at_e^(2i pi/3)={:.6},at_cusp={:.6}", corners[0], corners[1], corners[2]);
    let mut rng = Rng(20261130);
    let (nn, umax) = (20000usize, 2.0 / 3.0f64.sqrt());
    let mut tries = 0usize;
    let mut starts: Vec<(M, f64)> = Vec::new();
    while starts.len() < nn {
        let (x, u, th) = (rng.next() - 0.5, rng.next() * umax, rng.next() * PI);
        tries += 1;
        if u == 0.0 || x*x + 1.0 / (u*u) < 1.0 { continue; }
        starts.push((frame(x, 1.0 / u, th), 1.0 / u));
    }
    let in_c = starts.iter().filter(|p| p.1 > 2.0).count();
    let mu_c = 0.5 / area;
    let se = (mu_c * (1.0 - mu_c) / nn as f64).sqrt();
    let area_mc = nn as f64 / tries as f64 * umax;
    println!("cusp,mu_C_exact={:.6},mu_C_monte_carlo={:.6},area_monte_carlo={:.6}", mu_c, in_c as f64 / nn as f64, area_mc);
    assert!((in_c as f64 / nn as f64 - mu_c).abs() < 4.0 * se);
    assert!((area_mc - area).abs() < 0.01);
    println!("5. Mixing: of {} starts in C = {{y > 2}}, the share in C after the flow; mu(C) = {:.6}", in_c, mu_c);
    let se_c = (mu_c * (1.0 - mu_c) / in_c as f64).sqrt();
    let mut sh = 0.0;
    for t in [0.0f64, 0.5, 1.0, 1.5, 2.0, 3.0, 4.0, 5.0, 6.0] {
        sh = share(&starts, a(t), true, 2.0);
        println!("geodesic,t={:.1},distance={:.1},share={:.6}", t, 2.0*t, sh);
    }
    assert!((sh - mu_c).abs() < 4.0 * se_c);
    for s in [1.0f64, 3.0, 10.0, 30.0, 100.0] {
        sh = share(&starts, n(s), true, 2.0);
        println!("horocycle,s={:.0},share={:.6}", s, sh);
    }
    assert!((sh - mu_c).abs() < 4.0 * se_c);
    println!("6. What breaks");
    let shk: Vec<f64> = [0.5f64, 1.5, 3.0].iter().map(|&th| share(&starts, k(th), true, 2.0)).collect();
    assert!(shk.iter().cloned().fold(1.0, f64::min) == 1.0);
    println!("rotation_SO2,theta=0.5/1.5/3.0,share={:.6}/{:.6}/{:.6}", shk[0], shk[1], shk[2]);
    for t in [3.0f64, 6.0] {
        println!("no_lattice_strip,t={:.1},share={:.6}", t, share(&starts, a(t), false, 2.0));
    }
    println!("wrong_direction,t=+6,top_right_of_a_t_n_1_a_-t={:.6}", mul(mul(a(6.0), n(1.0)), a(-6.0))[1]);
    println!("try,C=y>1.5,mu={:.6},share_t6={:.6}", (2.0 / 3.0) / area, share(&starts, a(6.0), true, 1.5));
    let h2: M = [3.0, 2.0, 1.0, 1.0];
    println!("try,[[3,2],[1,1]],coef={:.6},grid={:.6},2/trace={:.6}", coef_formula(h2), coef_grid(h2), 2.0 / 4.0);
    println!("try,n_20,coef={:.6}", coef_formula(n(20.0)));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
1. Mautner: a_t n_1 a_-t = n_(e^(2t)), shrinking to the identity as t -> -infinity
conj,t=+1,top_right=7.389056,distance_to_identity=7.389056
conj,t=+0,top_right=1.000000,distance_to_identity=1.000000
conj,t=-1,top_right=0.135335,distance_to_identity=0.135335
conj,t=-3,top_right=0.002479,distance_to_identity=0.002479
conj,t=-6,top_right=0.000006,distance_to_identity=0.000006
2. Mautner, unipotent to diagonal: n_x nlow_eps n_y = [[e^t, 0], [eps, e^-t]] -> a_t
squeeze,eps=0.1,x=17.182818,y=-6.321206,distance_to_a_1=0.100000
squeeze,eps=0.01,x=171.828183,y=-63.212056,distance_to_a_1=0.010000
squeeze,eps=0.001,x=1718.281828,y=-632.120559,distance_to_a_1=0.001000
3. Gaussian f = exp(-pi |v|^2) in L2(R^2): c(g) = <f(g^-1 v), f> / |f|^2
coef,identity,formula=1.000000,grid=1.000000
coef,g,formula=0.666667,grid=0.666667
coef,a_1,formula=0.648054,grid=0.648054
coef,a_3,formula=0.099328,grid=0.099328
coef,n_5,formula=0.371391,grid=0.371391
coef,k_0.7,formula=1.000000,grid=1.000000
power,g^1,trace=3,coef=0.666667,2/trace=0.666667
power,g^2,trace=7,coef=0.285714,2/trace=0.285714
power,g^3,trace=18,coef=0.111111,2/trace=0.111111
power,g^4,trace=47,coef=0.042553,2/trace=0.042553
house,g_conjugate_to_a_t_with_t=0.962424,stretch_2t=1.924847,1/cosh_t=0.666667
4. Modular surface: area of |x| <= 1/2, |z| >= 1 under dx dy / y^2
area,closed_form=1.047198,simpson=1.047198,gauss_bonnet=1.047198
corner_angles,at_e^(i pi/3)=1.047198,at_e^(2i pi/3)=1.047198,at_cusp=0.000000
cusp,mu_C_exact=0.477465,mu_C_monte_carlo=0.475400,area_monte_carlo=1.046825
5. Mixing: of 9508 starts in C = {y > 2}, the share in C after the flow; mu(C) = 0.477465
geodesic,t=0.0,distance=0.0,share=1.000000
geodesic,t=0.5,distance=1.0,share=0.691733
geodesic,t=1.0,distance=2.0,share=0.517775
geodesic,t=1.5,distance=3.0,share=0.484539
geodesic,t=2.0,distance=4.0,share=0.478860
geodesic,t=3.0,distance=6.0,share=0.482541
geodesic,t=4.0,distance=8.0,share=0.472655
geodesic,t=5.0,distance=10.0,share=0.472339
geodesic,t=6.0,distance=12.0,share=0.471287
horocycle,s=1,share=0.700463
horocycle,s=3,share=0.502840
horocycle,s=10,share=0.482225
horocycle,s=30,share=0.483698
horocycle,s=100,share=0.483172
6. What breaks
rotation_SO2,theta=0.5/1.5/3.0,share=1.000000/1.000000/1.000000
no_lattice_strip,t=3.0,share=0.061737
no_lattice_strip,t=6.0,share=0.003471
wrong_direction,t=+6,top_right_of_a_t_n_1_a_-t=162754.791419
try,C=y>1.5,mu=0.636620,share_t6=0.634777
try,[[3,2],[1,1]],coef=0.485071,grid=0.485071,2/trace=0.500000
try,n_20,coef=0.099504
ALL CHECKS PASS
```

### Lean

Lean proves the conjugation identity, Mautner and Howe-Moore in full, for every continuous unitary representation of $`G`$.

- Take any real numbers $`t`$ and $`s`$. Then $`a_t\, n_s\, a_{-t} = n_{e^{2t}s}`$, and the lower shear gets $`e^{-2t}`$ instead.
- Suppose $`\rho`$ is a continuous unitary representation on a complex Hilbert space, and $`\rho(a_t)v = v`$ for every $`t`$. Then $`\rho(g)v = v`$ for every $`g`$ in $`G`$: Mautner.
- Suppose $`\rho`$ is continuous and unitary, and no nonzero vector is fixed by all of $`G`$. Then $`\langle \rho(g)v, w\rangle \to 0`$ as $`\lVert g\rVert \to \infty`$, for every $`v`$ and $`w`$.
- The house matrix `[[2, 1], [1, 1]]` has determinant 1, trace 3 and size squared 7. Its square is `[[5, 3], [3, 2]]`, and its cube and fourth power have traces 18 and 47.
- Take the house matrix, with $`a = 2`$, $`c = 1`$ and $`d = 1`$. Then $`n_1\, \bar n_1\, n_0`$ equals it, as Step 2's factorisation says.
- Take the quarter turn $`k_{\pi/2}`$. Then $`k_{\pi/2}\, n_1\, k_{\pi/2}^{-1} = \bar n_{-1}`$, as in Step 3.

Moore's mixing on the modular surface, its area, the Gaussian coefficients and every Monte Carlo share are left to the Python and Rust checks.

```lean
-- Howe-Moore for SL(2, R): in a strongly continuous unitary representation of SL(2, ℝ) with no nonzero invariant vectors every matrix coefficient tends to 0 as the matrix size goes to infinity, a vector fixed by the stretches a_t is fixed by the whole group (Mautner), stretching conjugates the shears by e^(2t) and e^(-2t), and the card's whole-number matrix examples are exact.
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Algebra.Star.Unitary
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

open Filter Matrix
open scoped Topology InnerProductSpace MatrixGroups

/-- The stretch `a_t = diag(e^t, e^(-t))` in SL(2, ℝ). -/
noncomputable def stretch (t : ℝ) : SL(2, ℝ) :=
  ⟨!![Real.exp t, 0; 0, Real.exp (-t)], by
    simp [Matrix.det_fin_two_of, ← Real.exp_add]⟩

/-- The upper shear `n_s = [[1, s], [0, 1]]` in SL(2, ℝ). -/
def upperShear (s : ℝ) : SL(2, ℝ) :=
  ⟨!![1, s; 0, 1], by simp [Matrix.det_fin_two_of]⟩

/-- The lower shear `n̄_s = [[1, 0], [s, 1]]` in SL(2, ℝ). -/
def lowerShear (s : ℝ) : SL(2, ℝ) :=
  ⟨!![1, 0; s, 1], by simp [Matrix.det_fin_two_of]⟩

/-- The size `‖g‖ = √(a² + b² + c² + d²)` of `g = [[a, b], [c, d]]`. -/
noncomputable def matSize (g : SL(2, ℝ)) : ℝ :=
  Real.sqrt (∑ i, ∑ j, (g i j) ^ 2)

/-! Helper lemmas for the proofs below. -/
lemma stretch_conj_shear_aux (t s : ℝ) :
    stretch t * upperShear s * stretch (-t) = upperShear (Real.exp (2 * t) * s) ∧
    stretch t * lowerShear s * stretch (-t) = lowerShear (Real.exp (-(2 * t)) * s) := by
  constructor <;>
  · ext i j
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul]
    fin_cases i <;> fin_cases j <;>
      simp [stretch, upperShear, lowerShear, Matrix.mul_apply, Fin.sum_univ_two, two_mul,
        Real.exp_add, Real.exp_neg] <;> field_simp
section rep
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))

lemma rep_mul (g h : SL(2, ℝ)) (x : H) :
    (ρ (g * h) : H →L[ℂ] H) x = (ρ g : H →L[ℂ] H) ((ρ h : H →L[ℂ] H) x) := by
  rw [map_mul]; rfl

lemma rep_one (x : H) : (ρ 1 : H →L[ℂ] H) x = x := by
  rw [map_one]; rfl

lemma rep_norm (g : SL(2, ℝ)) (x : H) : ‖(ρ g : H →L[ℂ] H) x‖ = ‖x‖ :=
  Unitary.norm_map _ _

lemma rep_inner_inv (g : SL(2, ℝ)) (x y : H) :
    ⟪(ρ g : H →L[ℂ] H) x, y⟫_ℂ = ⟪x, (ρ g⁻¹ : H →L[ℂ] H) y⟫_ℂ := by
  rw [← Unitary.inner_map_map (ρ g⁻¹), ← rep_mul, inv_mul_cancel, rep_one]

end rep

lemma upperShear_zero : upperShear 0 = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [upperShear]

lemma lowerShear_zero : lowerShear 0 = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [lowerShear]

lemma continuous_upperShear : Continuous upperShear := by
  refine continuous_induced_rng.2 ?_
  change Continuous fun s : ℝ => (!![1, s; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ)
  refine continuous_matrix fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp <;> fun_prop

lemma continuous_lowerShear : Continuous lowerShear := by
  refine continuous_induced_rng.2 ?_
  change Continuous fun s : ℝ => (!![1, 0; s, 1] : Matrix (Fin 2) (Fin 2) ℝ)
  refine continuous_matrix fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp <;> fun_prop

lemma tendsto_SL_iff {ι : Type*} {F : Filter ι} {f : ι → SL(2, ℝ)} {g₀ : SL(2, ℝ)} :
    Tendsto f F (𝓝 g₀) ↔ ∀ i j, Tendsto (fun x => (f x : Matrix (Fin 2) (Fin 2) ℝ) i j) F
      (𝓝 ((g₀ : Matrix (Fin 2) (Fin 2) ℝ) i j)) := by
  have e : Topology.IsInducing (fun g : SL(2, ℝ) => (g : Matrix (Fin 2) (Fin 2) ℝ)) := ⟨rfl⟩
  constructor
  · intro h i j
    have hc : Continuous fun g : SL(2, ℝ) => (g : Matrix (Fin 2) (Fin 2) ℝ) i j :=
      (continuous_apply j).comp (Matrix.SpecialLinearGroup.continuous_apply id continuous_id i)
    exact (hc.tendsto g₀).comp h
  · intro h
    refine e.tendsto_nhds_iff.2 (tendsto_pi_nhds.2 fun i => tendsto_pi_nhds.2 fun j => h i j)

section rep2
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))

lemma rep_fixed_inv (g : SL(2, ℝ)) (v : H) (h : (ρ g : H →L[ℂ] H) v = v) :
    (ρ g⁻¹ : H →L[ℂ] H) v = v := by
  conv_lhs => rw [← h]
  rw [← rep_mul, inv_mul_cancel, rep_one]

lemma fixed_of_shears (v : H) (hu : ∀ s, (ρ (upperShear s) : H →L[ℂ] H) v = v)
    (hl : ∀ s, (ρ (lowerShear s) : H →L[ℂ] H) v = v) (g : SL(2, ℝ)) :
    (ρ g : H →L[ℂ] H) v = v := by
  have hc : ∀ g : SL(2, ℝ), (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ≠ 0 →
      (ρ g : H →L[ℂ] H) v = v := by
    intro g hc
    have hdet := g.prop
    rw [Matrix.det_fin_two] at hdet
    have hg : g = upperShear (((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 - 1) / (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0) *
        lowerShear ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0) *
        upperShear (((g : Matrix (Fin 2) (Fin 2) ℝ) 1 1 - 1) / (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0) := by
      ext i j
      rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul]
      fin_cases i <;> fin_cases j <;>
        simp [upperShear, lowerShear, Matrix.mul_apply, Fin.sum_univ_two] <;>
        field_simp <;>
        first
          | linear_combination hdet
          | linear_combination -hdet
          | linear_combination 2 * hdet
          | linear_combination -2 * hdet
          | linear_combination (-2 : ℝ) * hdet
          | ring1
    rw [hg, rep_mul, rep_mul, hu, hl, hu]
  by_cases h : (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 = 0
  · have hdet := g.prop
    rw [Matrix.det_fin_two, h, mul_zero, sub_zero] at hdet
    have ha : (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 ≠ 0 := by
      intro h0; rw [h0, zero_mul] at hdet; exact zero_ne_one hdet
    have h2 : ((lowerShear 1 * g : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ≠ 0 := by
      rw [Matrix.SpecialLinearGroup.coe_mul]
      simpa [lowerShear, Matrix.mul_apply, Fin.sum_univ_two, h] using ha
    have hg : g = lowerShear (-1) * (lowerShear 1 * g) := by
      rw [← mul_assoc]
      have : lowerShear (-1) * lowerShear 1 = 1 := by
        ext i j
        rw [Matrix.SpecialLinearGroup.coe_mul]
        fin_cases i <;> fin_cases j <;> simp [lowerShear, Matrix.mul_apply, Fin.sum_univ_two]
      rw [this, one_mul]
    rw [hg, rep_mul, hc _ h2, hl]
  · exact hc g h

lemma tendsto_exp_neg_two_mul :
    Tendsto (fun t : ℝ => Real.exp (-(2 * t))) atTop (𝓝 0) :=
  Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop two_pos)

lemma fixed_upper_of_fixed_stretch (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hv : ∀ t : ℝ, (ρ (stretch t) : H →L[ℂ] H) v = v) (s : ℝ) :
    (ρ (upperShear s) : H →L[ℂ] H) v = v := by
  have key : ∀ t : ℝ, ‖(ρ (upperShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖ =
      ‖(ρ (upperShear s) : H →L[ℂ] H) v - v‖ := by
    intro t
    have h := (stretch_conj_shear_aux t (Real.exp (-(2 * t)) * s)).1
    rw [← mul_assoc, ← Real.exp_add, show 2 * t + -(2 * t) = 0 by ring, Real.exp_zero,
      one_mul] at h
    rw [← h, rep_mul, rep_mul, hv (-t)]
    calc ‖(ρ (upperShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖
        = ‖(ρ (stretch t) : H →L[ℂ] H)
            ((ρ (upperShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v)‖ := (rep_norm _ _ _).symm
      _ = _ := by rw [map_sub, hv t]
  have hlim : Tendsto (fun t : ℝ => ‖(ρ (upperShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖)
      atTop (𝓝 ‖(ρ (upperShear (0 * s)) : H →L[ℂ] H) v - v‖) := by
    refine ((((hcont v).comp continuous_upperShear).sub continuous_const).norm.tendsto _).comp ?_
    exact tendsto_exp_neg_two_mul.mul_const s
  rw [zero_mul, upperShear_zero, rep_one, sub_self, norm_zero] at hlim
  simp only [key] at hlim
  exact sub_eq_zero.1 (norm_eq_zero.1 (tendsto_nhds_unique tendsto_const_nhds hlim))

lemma fixed_lower_of_fixed_stretch (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hv : ∀ t : ℝ, (ρ (stretch t) : H →L[ℂ] H) v = v) (s : ℝ) :
    (ρ (lowerShear s) : H →L[ℂ] H) v = v := by
  have key : ∀ t : ℝ, ‖(ρ (lowerShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖ =
      ‖(ρ (lowerShear s) : H →L[ℂ] H) v - v‖ := by
    intro t
    have h := (stretch_conj_shear_aux (-t) (Real.exp (-(2 * t)) * s)).2
    rw [← mul_assoc, ← Real.exp_add, show -(2 * -t) + -(2 * t) = 0 by ring, Real.exp_zero,
      one_mul] at h
    rw [← h, rep_mul, rep_mul, hv (-(-t))]
    calc ‖(ρ (lowerShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖
        = ‖(ρ (stretch (-t)) : H →L[ℂ] H)
            ((ρ (lowerShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v)‖ := (rep_norm _ _ _).symm
      _ = _ := by rw [map_sub, hv (-t)]
  have hlim : Tendsto (fun t : ℝ => ‖(ρ (lowerShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖)
      atTop (𝓝 ‖(ρ (lowerShear (0 * s)) : H →L[ℂ] H) v - v‖) := by
    refine ((((hcont v).comp continuous_lowerShear).sub continuous_const).norm.tendsto _).comp ?_
    exact tendsto_exp_neg_two_mul.mul_const s
  rw [zero_mul, lowerShear_zero, rep_one, sub_self, norm_zero] at hlim
  simp only [key] at hlim
  exact sub_eq_zero.1 (norm_eq_zero.1 (tendsto_nhds_unique tendsto_const_nhds hlim))

end rep2

lemma mautner_aux
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))
    (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hv : ∀ t : ℝ, (ρ (stretch t) : H →L[ℂ] H) v = v) :
    ∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v :=
  fixed_of_shears ρ v (fixed_upper_of_fixed_stretch ρ hcont v hv)
    (fixed_lower_of_fixed_stretch ρ hcont v hv)

section rep3
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))

lemma fixed_stretch_of_fixed_upper (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hu : ∀ s, (ρ (upperShear s) : H →L[ℂ] H) v = v) (t : ℝ) :
    (ρ (stretch t) : H →L[ℂ] H) v = v := by
  have hid : ∀ x : ℝ, x ≠ 0 → upperShear ((Real.exp t - 1) / x) * lowerShear x *
      upperShear ((Real.exp (-t) - 1) / x) = lowerShear (x * Real.exp (-t)) * stretch t := by
    intro x hx
    ext i j
    simp only [Matrix.SpecialLinearGroup.coe_mul]
    fin_cases i <;> fin_cases j <;>
      simp [upperShear, lowerShear, stretch, Matrix.mul_apply, Fin.sum_univ_two, Real.exp_neg] <;>
      field_simp <;> ring
  have heq : ∀ x : ℝ, x ≠ 0 →
      ⟪(ρ (lowerShear (x * Real.exp (-t)) * stretch t) : H →L[ℂ] H) v, v⟫_ℂ =
        ⟪(ρ (lowerShear x) : H →L[ℂ] H) v, v⟫_ℂ := by
    intro x hx
    rw [← hid x hx, rep_mul, rep_mul, hu, rep_inner_inv, rep_fixed_inv _ _ _ (hu _)]
  have h1 : Tendsto (fun x : ℝ =>
      ⟪(ρ (lowerShear (x * Real.exp (-t)) * stretch t) : H →L[ℂ] H) v, v⟫_ℂ) (𝓝[≠] 0)
      (𝓝 ⟪(ρ (stretch t) : H →L[ℂ] H) v, v⟫_ℂ) := by
    have hc : Continuous (fun x : ℝ =>
        ⟪(ρ (lowerShear (x * Real.exp (-t)) * stretch t) : H →L[ℂ] H) v, v⟫_ℂ) :=
      ((hcont v).comp ((continuous_lowerShear.comp (continuous_id.mul continuous_const)).mul
        continuous_const)).inner continuous_const
    have := hc.tendsto 0
    simp only [zero_mul, lowerShear_zero, one_mul] at this
    exact this.mono_left nhdsWithin_le_nhds
  have h2 : Tendsto (fun x : ℝ => ⟪(ρ (lowerShear x) : H →L[ℂ] H) v, v⟫_ℂ) (𝓝[≠] 0)
      (𝓝 ⟪v, v⟫_ℂ) := by
    have hc : Continuous (fun x : ℝ => ⟪(ρ (lowerShear x) : H →L[ℂ] H) v, v⟫_ℂ) :=
      ((hcont v).comp continuous_lowerShear).inner continuous_const
    have := hc.tendsto 0
    simp only [lowerShear_zero, rep_one] at this
    exact this.mono_left nhdsWithin_le_nhds
  have h3 : ⟪(ρ (stretch t) : H →L[ℂ] H) v, v⟫_ℂ = ⟪v, v⟫_ℂ :=
    tendsto_nhds_unique (h1.congr' (eventually_nhdsWithin_of_forall fun x hx => heq x hx)) h2
  have h4 : ‖(ρ (stretch t) : H →L[ℂ] H) v - v‖ ^ 2 = 0 := by
    rw [@norm_sub_sq ℂ, h3, rep_norm, inner_self_eq_norm_sq (𝕜 := ℂ)]
    ring
  exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h4))

lemma fixed_of_fixed_upper (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hu : ∀ s, (ρ (upperShear s) : H →L[ℂ] H) v = v) (g : SL(2, ℝ)) :
    (ρ g : H →L[ℂ] H) v = v :=
  mautner_aux ρ hcont v (fixed_stretch_of_fixed_upper ρ hcont v hu) g

lemma key_weak_zero (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (hnoinv : ∀ v : H, (∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v) → v = 0)
    {ι : Type*} (U : Ultrafilter ι) (γ : ι → SL(2, ℝ))
    (hγ : ∀ s, Tendsto (fun i => (γ i)⁻¹ * upperShear s * γ i) (U : Filter ι) (𝓝 1))
    (x y : H) : Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) (U : Filter ι) (𝓝 0) := by
  have hbd : ∀ y : H, ∀ i, ‖⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ‖ ≤ ‖x‖ * ‖y‖ := by
    intro y i
    calc _ ≤ ‖(ρ (γ i) : H →L[ℂ] H) x‖ * ‖y‖ := norm_inner_le_norm _ _
      _ = ‖x‖ * ‖y‖ := by rw [rep_norm]
  have hex : ∀ y : H, ∃ c, Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) (U : Filter ι)
      (𝓝 c) := by
    intro y
    obtain ⟨c, -, hc⟩ := (isCompact_closedBall (0 : ℂ) (‖x‖ * ‖y‖)).ultrafilter_le_nhds
      (Ultrafilter.map (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) U) (by
        rw [Ultrafilter.coe_map, le_principal_iff, Filter.mem_map]
        exact Filter.univ_mem' fun i => by
          simpa [mem_closedBall_zero_iff] using hbd y i)
    exact ⟨c, by rwa [Ultrafilter.coe_map] at hc⟩
  set L : H → ℂ := fun y => limUnder (U : Filter ι) (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ)
    with hLdef
  have hL : ∀ y, Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) (U : Filter ι) (𝓝 (L y)) :=
    fun y => tendsto_nhds_limUnder (hex y)
  have hadd : ∀ y₁ y₂, L (y₁ + y₂) = L y₁ + L y₂ := fun y₁ y₂ =>
    tendsto_nhds_unique (hL (y₁ + y₂))
      (((hL y₁).add (hL y₂)).congr fun i => (inner_add_right _ _ _).symm)
  have hsmul : ∀ (c : ℂ) y, L (c • y) = c • L y := fun c y =>
    tendsto_nhds_unique (hL (c • y))
      (((hL y).const_mul c).congr fun i => (inner_smul_right _ _ _).symm)
  have hLb : ∀ y, ‖L y‖ ≤ ‖x‖ * ‖y‖ := fun y => le_of_tendsto' (hL y).norm (hbd y)
  let ℓ : H →L[ℂ] ℂ := LinearMap.mkContinuous ⟨⟨L, hadd⟩, hsmul⟩ ‖x‖ hLb
  set z : H := (InnerProductSpace.toDual ℂ H).symm ℓ with hzdef
  have hz : ∀ y, ⟪z, y⟫_ℂ = L y := fun y => by
    rw [hzdef, InnerProductSpace.toDual_symm_apply]
    rfl
  have hfix : ∀ s, (ρ (upperShear s) : H →L[ℂ] H) z = z := by
    intro s
    apply ext_inner_right ℂ
    intro y
    rw [rep_inner_inv, hz, hz]
    refine tendsto_nhds_unique (hL _) ?_
    have e1 : ∀ i, ⟪(ρ (γ i) : H →L[ℂ] H) x, (ρ (upperShear s)⁻¹ : H →L[ℂ] H) y⟫_ℂ =
        ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ + ⟪(ρ (γ i) : H →L[ℂ] H)
          ((ρ ((γ i)⁻¹ * upperShear s * γ i) : H →L[ℂ] H) x - x), y⟫_ℂ := by
      intro i
      rw [← rep_inner_inv, ← rep_mul, map_sub, ← rep_mul, inner_sub_left]
      have : γ i * ((γ i)⁻¹ * upperShear s * γ i) = upperShear s * γ i := by group
      rw [this]
      ring
    have e2 : Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H)
        ((ρ ((γ i)⁻¹ * upperShear s * γ i) : H →L[ℂ] H) x - x), y⟫_ℂ) (U : Filter ι) (𝓝 0) := by
      have hconv : Tendsto (fun i => (ρ ((γ i)⁻¹ * upperShear s * γ i) : H →L[ℂ] H) x)
          (U : Filter ι) (𝓝 x) := by
        have := ((hcont x).tendsto 1).comp (hγ s)
        rwa [rep_one] at this
      have hn := (tendsto_iff_norm_sub_tendsto_zero.1 hconv).mul_const ‖y‖
      rw [zero_mul] at hn
      refine squeeze_zero_norm (fun i => ?_) hn
      calc _ ≤ ‖(ρ (γ i) : H →L[ℂ] H)
            ((ρ ((γ i)⁻¹ * upperShear s * γ i) : H →L[ℂ] H) x - x)‖ * ‖y‖ :=
          norm_inner_le_norm _ _
        _ = _ := by rw [rep_norm]
    have := (hL y).add e2
    rw [add_zero] at this
    exact this.congr fun i => (e1 i).symm
  have hz0 : z = 0 := hnoinv z (fixed_of_fixed_upper ρ hcont z hfix)
  have hLy : L y = 0 := by rw [← hz, hz0, inner_zero_left]
  rw [← hLy]
  exact hL y

lemma key_weak_zero' (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (hnoinv : ∀ v : H, (∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v) → v = 0)
    {ι : Type*} (U : Ultrafilter ι) (γ : ι → SL(2, ℝ))
    (hγ : ∀ s, Tendsto (fun i => γ i * upperShear s * (γ i)⁻¹) (U : Filter ι) (𝓝 1))
    (x y : H) : Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) (U : Filter ι) (𝓝 0) := by
  have h := key_weak_zero ρ hcont hnoinv U (fun i => (γ i)⁻¹) (by simpa only [inv_inv] using hγ) y x
  have h' := (Complex.continuous_conj.tendsto 0).comp h
  rw [map_zero] at h'
  refine h'.congr fun i => ?_
  simp only [Function.comp_apply]
  rw [rep_inner_inv, inv_inv, inner_conj_symm]

lemma peel (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    {ι : Type*} {F : Filter ι} (P D Q : ι → SL(2, ℝ)) (P₀ Q₀ : SL(2, ℝ))
    (hP : Tendsto P F (𝓝 P₀)) (hQ : Tendsto Q F (𝓝 Q₀))
    (hD : ∀ x y : H, Tendsto (fun i => ⟪(ρ (D i) : H →L[ℂ] H) x, y⟫_ℂ) F (𝓝 0)) (x y : H) :
    Tendsto (fun i => ⟪(ρ (P i * D i * Q i) : H →L[ℂ] H) x, y⟫_ℂ) F (𝓝 0) := by
  set a₀ := (ρ Q₀ : H →L[ℂ] H) x
  set b₀ := (ρ P₀⁻¹ : H →L[ℂ] H) y
  have e : ∀ i, ⟪(ρ (P i * D i * Q i) : H →L[ℂ] H) x, y⟫_ℂ =
      ⟪(ρ (D i) : H →L[ℂ] H) a₀, b₀⟫_ℂ +
      ⟪(ρ (D i) : H →L[ℂ] H) a₀, (ρ (P i)⁻¹ : H →L[ℂ] H) y - b₀⟫_ℂ +
      ⟪(ρ (D i) : H →L[ℂ] H) ((ρ (Q i) : H →L[ℂ] H) x - a₀), (ρ (P i)⁻¹ : H →L[ℂ] H) y⟫_ℂ := by
    intro i
    rw [rep_mul, rep_mul, rep_inner_inv, map_sub, inner_sub_left, inner_sub_right]
    ring
  have hA : Tendsto (fun i => (ρ (Q i) : H →L[ℂ] H) x) F (𝓝 a₀) := ((hcont x).tendsto Q₀).comp hQ
  have hB : Tendsto (fun i => (ρ (P i)⁻¹ : H →L[ℂ] H) y) F (𝓝 b₀) :=
    ((hcont y).tendsto P₀⁻¹).comp hP.inv
  have t2 : Tendsto (fun i => ⟪(ρ (D i) : H →L[ℂ] H) a₀, (ρ (P i)⁻¹ : H →L[ℂ] H) y - b₀⟫_ℂ) F
      (𝓝 0) := by
    have hn := (tendsto_iff_norm_sub_tendsto_zero.1 hB).const_mul ‖a₀‖
    rw [mul_zero] at hn
    refine squeeze_zero_norm (fun i => ?_) hn
    calc _ ≤ ‖(ρ (D i) : H →L[ℂ] H) a₀‖ * ‖(ρ (P i)⁻¹ : H →L[ℂ] H) y - b₀‖ :=
        norm_inner_le_norm _ _
      _ = _ := by rw [rep_norm]
  have t3 : Tendsto (fun i => ⟪(ρ (D i) : H →L[ℂ] H) ((ρ (Q i) : H →L[ℂ] H) x - a₀),
      (ρ (P i)⁻¹ : H →L[ℂ] H) y⟫_ℂ) F (𝓝 0) := by
    have hn := (tendsto_iff_norm_sub_tendsto_zero.1 hA).mul_const ‖y‖
    rw [zero_mul] at hn
    refine squeeze_zero_norm (fun i => ?_) hn
    calc _ ≤ ‖(ρ (D i) : H →L[ℂ] H) ((ρ (Q i) : H →L[ℂ] H) x - a₀)‖ *
          ‖(ρ (P i)⁻¹ : H →L[ℂ] H) y‖ := norm_inner_le_norm _ _
      _ = _ := by rw [rep_norm, rep_norm]
  have := ((hD a₀ b₀).add t2).add t3
  rw [add_zero, add_zero] at this
  exact this.congr fun i => (e i).symm

end rep3

/-! Iwasawa-type decomposition `g = k b` used in the proof of Howe-Moore. -/

/-- `√(a² + c²)`, the length of the first column of `g`. -/
noncomputable def colLen (g : SL(2, ℝ)) : ℝ :=
  Real.sqrt ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 ^ 2 + (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ^ 2)

lemma colLen_sq (g : SL(2, ℝ)) :
    colLen g ^ 2 = (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 ^ 2 + (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ^ 2 :=
  Real.sq_sqrt (by positivity)

lemma colLen_pos (g : SL(2, ℝ)) : 0 < colLen g := by
  have hdet := g.prop
  rw [Matrix.det_fin_two] at hdet
  apply Real.sqrt_pos.2
  by_contra h
  push Not at h
  have ha : (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 = 0 := by
    nlinarith [sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0),
      sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0)]
  have hc : (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 = 0 := by
    nlinarith [sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0),
      sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0)]
  rw [ha, hc] at hdet
  simp at hdet

/-- The rotation part `k` of `g = k b`. -/
noncomputable def rotPart (g : SL(2, ℝ)) : SL(2, ℝ) :=
  ⟨!![(g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 / colLen g, -((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 / colLen g);
      (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 / colLen g, (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 / colLen g],
    by
      have h1 := colLen_sq g
      have h2 := (colLen_pos g).ne'
      simp only [Matrix.det_fin_two_of]
      field_simp
      linarith⟩

/-- The off-diagonal entry `(ab + cd)/√(a² + c²)` of the triangular part. -/
noncomputable def triOff (g : SL(2, ℝ)) : ℝ :=
  ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 * (g : Matrix (Fin 2) (Fin 2) ℝ) 0 1 +
    (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 * (g : Matrix (Fin 2) (Fin 2) ℝ) 1 1) / colLen g

/-- The upper triangular part `b` of `g = k b`. -/
noncomputable def triPart (g : SL(2, ℝ)) : SL(2, ℝ) :=
  ⟨!![colLen g, triOff g; 0, (colLen g)⁻¹], by
    simp [Matrix.det_fin_two_of, (colLen_pos g).ne']⟩

lemma rotPart_mul_triPart (g : SL(2, ℝ)) : rotPart g * triPart g = g := by
  have hdet := g.prop
  rw [Matrix.det_fin_two] at hdet
  have h1 := colLen_sq g
  have h2 := (colLen_pos g).ne'
  ext i j
  rw [Matrix.SpecialLinearGroup.coe_mul]
  fin_cases i <;> fin_cases j <;>
    simp [rotPart, triPart, triOff, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp
  · linear_combination (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 * hdet -
      (g : Matrix (Fin 2) (Fin 2) ℝ) 0 1 * h1
  · linear_combination (-(g : Matrix (Fin 2) (Fin 2) ℝ) 0 0) * hdet -
      (g : Matrix (Fin 2) (Fin 2) ℝ) 1 1 * h1

lemma conj_eq_of_mul_eq {a n h : SL(2, ℝ)} (H : n * a = a * h) : a⁻¹ * n * a = h := by
  rw [mul_assoc, H, ← mul_assoc, inv_mul_cancel, one_mul]

lemma conj_eq_of_mul_eq' {a n h : SL(2, ℝ)} (H : a * n = h * a) : a * n * a⁻¹ = h := by
  rw [H, mul_assoc, mul_inv_cancel, mul_one]

lemma triPart_conj (g : SL(2, ℝ)) (s : ℝ) :
    (triPart g)⁻¹ * upperShear s * triPart g = upperShear (s / colLen g ^ 2) := by
  apply conj_eq_of_mul_eq
  have h2 := (colLen_pos g).ne'
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul]
  fin_cases i <;> fin_cases j <;>
    simp [triPart, upperShear, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

lemma triPart_conj' (g : SL(2, ℝ)) (s : ℝ) :
    triPart g * upperShear s * (triPart g)⁻¹ = upperShear (colLen g ^ 2 * s) := by
  apply conj_eq_of_mul_eq'
  have h2 := (colLen_pos g).ne'
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul]
  fin_cases i <;> fin_cases j <;>
    simp [triPart, upperShear, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- `diag(u, 1/u)` for `u ≠ 0` (and `1` for `u = 0`). -/
noncomputable def diagSL (u : ℝ) : SL(2, ℝ) :=
  if h : u = 0 then 1 else ⟨!![u, 0; 0, u⁻¹], by simp [Matrix.det_fin_two_of, h]⟩

lemma diagSL_coe (u : ℝ) (h : u ≠ 0) :
    (diagSL u : Matrix (Fin 2) (Fin 2) ℝ) = !![u, 0; 0, u⁻¹] := by
  simp [diagSL, h]

/-- The quarter turn `[[0, 1], [-1, 0]]`. -/
def quarterTurn : SL(2, ℝ) := ⟨!![0, 1; -1, 0], by simp [Matrix.det_fin_two_of]⟩

lemma diagSL_conj (u : ℝ) (h : u ≠ 0) (s : ℝ) :
    (diagSL u)⁻¹ * upperShear s * diagSL u = upperShear (s / u ^ 2) := by
  apply conj_eq_of_mul_eq
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, diagSL_coe u h]
  fin_cases i <;> fin_cases j <;>
    simp [upperShear, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp

lemma triPart_eq (g : SL(2, ℝ)) :
    triPart g = diagSL (colLen g) * upperShear (triOff g / colLen g) := by
  have h2 := (colLen_pos g).ne'
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, diagSL_coe _ h2]
  fin_cases i <;> fin_cases j <;>
    simp [triPart, upperShear, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp

lemma upperShear_decomp (u : ℝ) (h : u ≠ 0) :
    upperShear u = lowerShear u⁻¹ * diagSL u * quarterTurn * lowerShear u⁻¹ := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, diagSL_coe u h]
  fin_cases i <;> fin_cases j <;>
    simp [upperShear, lowerShear, quarterTurn, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> ring

lemma matSize_sq (g : SL(2, ℝ)) :
    matSize g ^ 2 = colLen g ^ 2 + triOff g ^ 2 + (colLen g)⁻¹ ^ 2 := by
  have hdet := g.prop
  rw [Matrix.det_fin_two] at hdet
  have h1 := colLen_sq g
  have h2 := (colLen_pos g).ne'
  rw [matSize, Real.sq_sqrt (by positivity)]
  simp only [Fin.sum_univ_two, triOff]
  rw [div_pow, inv_pow, h1]
  have h3 : (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 ^ 2 + (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ^ 2 ≠ 0 := by
    rw [← h1]; positivity
  field_simp
  linear_combination ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 * (g : Matrix (Fin 2) (Fin 2) ℝ) 1 1 -
      (g : Matrix (Fin 2) (Fin 2) ℝ) 0 1 * (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 + 1) * hdet

lemma diagSL_colLen (g : SL(2, ℝ)) :
    (diagSL (colLen g) : Matrix (Fin 2) (Fin 2) ℝ) = !![colLen g, 0; 0, (colLen g)⁻¹] :=
  diagSL_coe _ (colLen_pos g).ne'

lemma ultra_lim_of_bdd {ι : Type*} (U : Ultrafilter ι) (f : ι → ℝ) (a b : ℝ)
    (h : ∀ᶠ i in (U : Filter ι), f i ∈ Set.Icc a b) :
    ∃ c ∈ Set.Icc a b, Tendsto f (U : Filter ι) (𝓝 c) := by
  obtain ⟨c, hc, hl⟩ := (isCompact_Icc (a := a) (b := b)).ultrafilter_le_nhds
    (Ultrafilter.map f U) (by rw [Ultrafilter.coe_map, le_principal_iff]; exact h)
  exact ⟨c, hc, by rwa [Ultrafilter.coe_map] at hl⟩

lemma entry_div_colLen_mem (g : SL(2, ℝ)) (i : Fin 2) (hi : i = 0 ∨ i = 1) :
    (g : Matrix (Fin 2) (Fin 2) ℝ) i 0 / colLen g ∈ Set.Icc (-1 : ℝ) 1 := by
  have hr := colLen_pos g
  rw [Set.mem_Icc, ← abs_le, abs_div, abs_of_pos hr, div_le_one hr]
  apply Real.abs_le_sqrt
  rcases hi with rfl | rfl
  · nlinarith [sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0)]
  · nlinarith [sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0)]

lemma abs_triOff_div_lower (g : SL(2, ℝ)) (r₀ : ℝ) (hr₀ : 0 < r₀)
    (hg : colLen g ∈ Set.Ioo (r₀ / 2) (2 * r₀)) :
    (matSize g + -(2 * r₀ + 2 / r₀)) / (2 * r₀) ≤ |triOff g / colLen g| := by
  have hS2 := matSize_sq g
  have hSnn : 0 ≤ matSize g := Real.sqrt_nonneg _
  have hr := colLen_pos g
  have hri : 0 < (colLen g)⁻¹ := inv_pos.2 hr
  have hx := abs_nonneg (triOff g)
  have hsq : matSize g ^ 2 ≤ (colLen g + |triOff g| + (colLen g)⁻¹) ^ 2 := by
    rw [hS2]
    nlinarith [sq_abs (triOff g), mul_nonneg hr.le hx, mul_nonneg hx hri.le, mul_pos hr hri]
  have hT : matSize g ≤ colLen g + |triOff g| + (colLen g)⁻¹ := by
    nlinarith [sq_nonneg (matSize g - (colLen g + |triOff g| + (colLen g)⁻¹))]
  have hinv : (colLen g)⁻¹ < 2 / r₀ := by
    have := one_div_lt_one_div_of_lt (by positivity : 0 < r₀ / 2) hg.1
    rwa [one_div_div, one_div] at this
  have h1 : matSize g + -(2 * r₀ + 2 / r₀) ≤ |triOff g| := by linarith [hg.2]
  rw [abs_div, abs_of_pos hr, div_le_div_iff₀ (by positivity) hr]
  nlinarith [mul_nonneg (sub_nonneg.2 h1) hr.le, mul_nonneg hx (sub_nonneg.2 hg.2.le)]

#print axioms stretch_conj_shear_aux
#print axioms rep_mul
#print axioms rep_one
#print axioms rep_norm
#print axioms rep_inner_inv
#print axioms upperShear_zero
#print axioms lowerShear_zero
#print axioms continuous_upperShear
#print axioms continuous_lowerShear
#print axioms tendsto_SL_iff
#print axioms rep_fixed_inv
#print axioms fixed_of_shears
#print axioms tendsto_exp_neg_two_mul
#print axioms fixed_upper_of_fixed_stretch
#print axioms fixed_lower_of_fixed_stretch
#print axioms mautner_aux
#print axioms fixed_stretch_of_fixed_upper
#print axioms fixed_of_fixed_upper
#print axioms key_weak_zero
#print axioms key_weak_zero'
#print axioms peel
#print axioms colLen_sq
#print axioms colLen_pos
#print axioms rotPart_mul_triPart
#print axioms conj_eq_of_mul_eq
#print axioms conj_eq_of_mul_eq'
#print axioms triPart_conj
#print axioms triPart_conj'
#print axioms diagSL_coe
#print axioms diagSL_conj
#print axioms triPart_eq
#print axioms upperShear_decomp
#print axioms matSize_sq
#print axioms diagSL_colLen
#print axioms ultra_lim_of_bdd
#print axioms entry_div_colLen_mem
#print axioms abs_triOff_div_lower

/-- **Conjugation identity.** Stretching, shearing by `s` and un-stretching is a shear by
`e^(2t) s`: `a_t n_s a_(-t) = n_(e^(2t) s)`; for the lower shear the factor is `e^(-2t)`:
`a_t n̄_s a_(-t) = n̄_(e^(-2t) s)`. -/
theorem stretch_conj_shear (t s : ℝ) :
    stretch t * upperShear s * stretch (-t) = upperShear (Real.exp (2 * t) * s) ∧
    stretch t * lowerShear s * stretch (-t) = lowerShear (Real.exp (-(2 * t)) * s) := by
  exact stretch_conj_shear_aux t s

/-- **Mautner phenomenon for SL(2, ℝ).** Let `ρ` be a unitary representation of SL(2, ℝ) on a
complex Hilbert space that is continuous in `g` (each `g ↦ ρ(g) v` is continuous). A vector
left fixed by every stretch `a_t = diag(e^t, e^(-t))` is left fixed by every element of the
group. -/
theorem mautner_fixed_by_stretch_fixed_by_group
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))
    (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hv : ∀ t : ℝ, (ρ (stretch t) : H →L[ℂ] H) v = v) :
    ∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v := by
  exact mautner_aux ρ hcont v hv

/-- **Howe-Moore for SL(2, ℝ).** Let `ρ` be a unitary representation of SL(2, ℝ) on a complex
Hilbert space that is continuous in `g` and has no nonzero vector fixed by the whole group.
Then for every two vectors `v, w` the matrix coefficient `⟨ρ(g) v, w⟩` tends to 0 as the size
`‖g‖ = √(a² + b² + c² + d²)` of `g` goes to infinity. -/
theorem howe_moore_matrix_coefficients_tend_to_zero
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))
    (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (hnoinv : ∀ v : H, (∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v) → v = 0)
    (v w : H) :
    Tendsto (fun g : SL(2, ℝ) => ⟪(ρ g : H →L[ℂ] H) v, w⟫_ℂ)
      (comap matSize atTop) (𝓝 0) := by
  rw [tendsto_iff_ultrafilter]
  intro U hU
  have hS : Tendsto matSize (U : Filter (SL(2, ℝ))) atTop := tendsto_comap.mono_left hU
  obtain ⟨α₀, -, hα⟩ := ultra_lim_of_bdd U _ _ _
    (Eventually.of_forall fun g => entry_div_colLen_mem g 0 (Or.inl rfl))
  obtain ⟨γ₀, -, hγ⟩ := ultra_lim_of_bdd U _ _ _
    (Eventually.of_forall fun g => entry_div_colLen_mem g 1 (Or.inr rfl))
  have hαγ : α₀ * α₀ + γ₀ * γ₀ = 1 := by
    refine tendsto_nhds_unique ((hα.mul hα).add (hγ.mul hγ)) (tendsto_const_nhds.congr fun g => ?_)
    have h1 := colLen_sq g
    have h2 := (colLen_pos g).ne'
    field_simp
    linarith
  let k₀ : SL(2, ℝ) := ⟨!![α₀, -γ₀; γ₀, α₀], by simp [Matrix.det_fin_two_of]; linarith⟩
  have hk : Tendsto rotPart (U : Filter (SL(2, ℝ))) (𝓝 k₀) := by
    rw [tendsto_SL_iff]
    intro i j
    fin_cases i <;> fin_cases j <;> simp [rotPart, k₀]
    all_goals first | exact hα | exact hγ
  have hdecomp : ∀ g, rotPart g * triPart g * 1 = g := fun g => by
    rw [mul_one, rotPart_mul_triPart]
  by_cases hbdd : ∃ M, ∀ᶠ g in (U : Filter (SL(2, ℝ))), colLen g ≤ M
  · obtain ⟨M, hM⟩ := hbdd
    obtain ⟨r₀, hr₀, hr⟩ := ultra_lim_of_bdd U colLen 0 M
      (hM.mono fun g hg => ⟨(colLen_pos g).le, hg⟩)
    rcases hr₀.1.eq_or_lt with h0 | hpos
    · -- the first column shrinks: conjugating by the triangular part contracts the shears
      have hD := key_weak_zero' ρ hcont hnoinv U triPart (fun s => by
        simp only [triPart_conj']
        rw [← upperShear_zero]
        refine (continuous_upperShear.tendsto 0).comp ?_
        have := (hr.pow 2).mul_const s
        rwa [← h0, zero_pow two_ne_zero, zero_mul] at this)
      exact (peel ρ hcont rotPart triPart (fun _ => 1) k₀ 1 hk tendsto_const_nhds hD v w).congr
        fun g => by rw [hdecomp]
    · -- the first column stays bounded and away from 0: the shear part goes to infinity
      set u : SL(2, ℝ) → ℝ := fun g => triOff g / colLen g with hudef
      have hev : ∀ᶠ g in (U : Filter (SL(2, ℝ))), colLen g ∈ Set.Ioo (r₀ / 2) (2 * r₀) :=
        hr.eventually (Ioo_mem_nhds (by linarith) (by linarith))
      have hu : Tendsto (fun g => |u g|) (U : Filter (SL(2, ℝ))) atTop := by
        have hlow : Tendsto (fun g => (matSize g + -(2 * r₀ + 2 / r₀)) / (2 * r₀))
            (U : Filter (SL(2, ℝ))) atTop :=
          (tendsto_atTop_add_const_right _ _ hS).atTop_div_const (by positivity)
        refine tendsto_atTop_mono' _ ?_ hlow
        filter_upwards [hev] with g hg
        exact abs_triOff_div_lower g r₀ hpos hg
      have hune : ∀ᶠ g in (U : Filter (SL(2, ℝ))), u g ≠ 0 :=
        (hu.eventually_gt_atTop 0).mono fun g hg => abs_pos.1 hg
      have hinv : Tendsto (fun g => (u g)⁻¹) (U : Filter (SL(2, ℝ))) (𝓝 0) := by
        have := tendsto_inv_atTop_zero.comp hu
        refine (tendsto_zero_iff_norm_tendsto_zero).2 (this.congr fun g => ?_)
        simp [Real.norm_eq_abs]
      have hD := key_weak_zero ρ hcont hnoinv U (fun g => diagSL (u g)) (fun s => by
        have h1 : Tendsto (fun g => upperShear (s / u g ^ 2)) (U : Filter (SL(2, ℝ))) (𝓝 1) := by
          rw [← upperShear_zero]
          refine (continuous_upperShear.tendsto 0).comp ?_
          refine tendsto_const_nhds.div_atTop ?_
          exact ((tendsto_pow_atTop two_ne_zero).comp hu).congr fun g => by simp [sq_abs]
        exact h1.congr' (hune.mono fun g hg => (diagSL_conj _ hg s).symm))
      have hdg : Tendsto (fun g => diagSL (colLen g)) (U : Filter (SL(2, ℝ))) (𝓝 (diagSL r₀)) := by
        rw [tendsto_SL_iff]
        intro i j
        simp only [diagSL_colLen, diagSL_coe _ hpos.ne']
        fin_cases i <;> fin_cases j <;> simp
        · exact hr
        · exact hr.inv₀ hpos.ne'
      have hlow : Tendsto (fun g => lowerShear (u g)⁻¹) (U : Filter (SL(2, ℝ)))
          (𝓝 (lowerShear 0)) := (continuous_lowerShear.tendsto 0).comp hinv
      have hP := (hk.mul hdg).mul hlow
      have hQ := (tendsto_const_nhds (x := quarterTurn)).mul hlow
      have := peel ρ hcont (fun g => rotPart g * diagSL (colLen g) * lowerShear (u g)⁻¹)
        (fun g => diagSL (u g)) (fun g => quarterTurn * lowerShear (u g)⁻¹) _ _ hP hQ hD v w
      refine this.congr' (hune.mono fun g hg => ?_)
      have e : rotPart g * diagSL (colLen g) * lowerShear (u g)⁻¹ * diagSL (u g) *
          (quarterTurn * lowerShear (u g)⁻¹) = g := by
        conv_rhs => rw [← rotPart_mul_triPart g, triPart_eq, upperShear_decomp _ hg]
        simp only [mul_assoc]
      simp only [e]
  · have hA : Tendsto colLen (U : Filter (SL(2, ℝ))) atTop := tendsto_atTop.2 fun M =>
      (Ultrafilter.eventually_not.2 fun h => hbdd ⟨M, h⟩).mono fun g hg => (not_le.1 hg).le
    have hD := key_weak_zero ρ hcont hnoinv U triPart (fun s => by
      simp only [triPart_conj]
      rw [← upperShear_zero]
      refine (continuous_upperShear.tendsto 0).comp ?_
      exact tendsto_const_nhds.div_atTop ((tendsto_pow_atTop two_ne_zero).comp hA))
    exact (peel ρ hcont rotPart triPart (fun _ => 1) k₀ 1 hk tendsto_const_nhds hD v w).congr
      fun g => by rw [hdecomp]

/-! The card's whole-number examples. -/

-- The house matrix g = [[2, 1], [1, 1]] has determinant 1, trace 3 and size squared 4+1+1+1 = 7.
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by
  simp [Matrix.det_fin_two_of]
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 3 := by
  simp [Matrix.trace_fin_two_of]
example : (2 : ℤ) ^ 2 + 1 ^ 2 + 1 ^ 2 + 1 ^ 2 = 7 := by norm_num

-- Its powers: g² = [[5, 3], [3, 2]] (trace 7), and g³, g⁴ have traces 18 and 47.
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 2 = !![5, 3; 3, 2] := by
  simp [sq]
example : ((!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 3).trace = 18 := by
  simp [pow_succ, Matrix.trace_fin_two_of]
example : ((!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 4).trace = 47 := by
  simp [pow_succ, Matrix.trace_fin_two_of]

-- The factorisation g = n_((a-1)/c) n̄_c n_((d-1)/c) for the house matrix (a = 2, c = 1, d = 1):
-- n_1 n̄_1 n_0 = [[2, 1], [1, 1]].
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 1, 1] * !![1, 0; 0, 1]
    = !![2, 1; 1, 1] := by
  simp

-- A quarter turn swaps the shears: k_(π/2) n_1 k_(π/2)⁻¹ = n̄_(-1).
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 1; 0, 1] * !![0, 1; -1, 0]
    = !![1, 0; -1, 1] := by
  simp

#print axioms stretch_conj_shear
#print axioms mautner_fixed_by_stretch_fixed_by_group
#print axioms howe_moore_matrix_coefficients_tend_to_zero
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'stretch_conj_shear_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'rep_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'rep_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'rep_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'rep_inner_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'upperShear_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'lowerShear_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'continuous_upperShear' depends on axioms: [propext, Classical.choice, Quot.sound]
'continuous_lowerShear' depends on axioms: [propext, Classical.choice, Quot.sound]
'tendsto_SL_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'rep_fixed_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'fixed_of_shears' depends on axioms: [propext, Classical.choice, Quot.sound]
'tendsto_exp_neg_two_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'fixed_upper_of_fixed_stretch' depends on axioms: [propext, Classical.choice, Quot.sound]
'fixed_lower_of_fixed_stretch' depends on axioms: [propext, Classical.choice, Quot.sound]
'mautner_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'fixed_stretch_of_fixed_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'fixed_of_fixed_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'key_weak_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'key_weak_zero'' depends on axioms: [propext, Classical.choice, Quot.sound]
'peel' depends on axioms: [propext, Classical.choice, Quot.sound]
'colLen_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'colLen_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'rotPart_mul_triPart' depends on axioms: [propext, Classical.choice, Quot.sound]
'conj_eq_of_mul_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'conj_eq_of_mul_eq'' depends on axioms: [propext, Classical.choice, Quot.sound]
'triPart_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'triPart_conj'' depends on axioms: [propext, Classical.choice, Quot.sound]
'diagSL_coe' depends on axioms: [propext, Classical.choice, Quot.sound]
'diagSL_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'triPart_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'upperShear_decomp' depends on axioms: [propext, Classical.choice, Quot.sound]
'matSize_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'diagSL_colLen' depends on axioms: [propext, Classical.choice, Quot.sound]
'ultra_lim_of_bdd' depends on axioms: [propext, Classical.choice, Quot.sound]
'entry_div_colLen_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'abs_triOff_div_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'stretch_conj_shear' depends on axioms: [propext, Classical.choice, Quot.sound]
'mautner_fixed_by_stretch_fixed_by_group' depends on axioms: [propext, Classical.choice, Quot.sound]
'howe_moore_matrix_coefficients_tend_to_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### The share in C, flow by flow

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Share of starts in C still in C, modular surface"
    x-axis "Hyperbolic length travelled, 2t" [0, 1, 2, 3, 4, 6, 8, 10, 12]
    y-axis "Share in C (no units)" 0 --> 1
    line [1.000000, 0.691733, 0.517775, 0.484539, 0.478860, 0.482541, 0.472655, 0.472339, 0.471287]
    line [0.477465, 0.477465, 0.477465, 0.477465, 0.477465, 0.477465, 0.477465, 0.477465, 0.477465]
```

The orange line is the geodesic flow's share, from the Monte Carlo run. The teal line is $`\mu(C) = 0.477465`$, the level mixing predicts. From 4 units of length on, the two lines agree to within the Monte Carlo noise. The horocycle flow settles too, more slowly: 0.700463 at $`s = 1`$, 0.502840 at $`s = 3`$, 0.483172 at $`s = 100`$.

> [!TIP]
> **Try changing**
> - Guess first: if $`C`$ becomes $`y > 1.5`$, what share should the flow settle at? Change `level=2.0` to `level=1.5` in `share`. The exact answer is $`\tfrac23 / \tfrac\pi3 = 2/\pi = 0.636620`$, and the run gives 0.634777 at $`t = 6`$.
> - Guess first: does $`c(g) = 2/\mathrm{tr}\, g`$ hold for `[[3, 2], [1, 1]]`? Its trace is 4, so the shortcut says 0.500000. Both the formula and the grid give 0.485071: the shortcut needs a symmetric matrix.
> - Guess first: how small is the Gaussian's overlap after a shear by 20? Set `n(20.0)`. It is $`2/\sqrt{404}`$ = 0.099504. Shears go to infinity too, and their overlap fades more slowly than a stretch's: about $`2/s`$ against $`2e^{-t}`$.
> - Guess first: what happens without the flip $`z \mapsto -1/z`$? Call `share(a(t), invert=False)`. The share drops to 0.003471 by $`t = 6`$: without the flip the quotient has infinite area.

---

## The usual mistake

> [!warning]
> **Applying Howe-Moore to all of $`L^2(\Gamma\backslash G)`$.** The constant function is fixed by every $`g`$, and its coefficient stays 1 for ever. The theorem is about the mean-zero part $`L^2_0`$. So the share in $`C`$ falls to $`\mu(C) = 0.477465`$, not to 0, and the correlation $`\langle \rho(a_t)\mathbf 1_C, \mathbf 1_C\rangle`$ tends to $`\mu(C)^2`$.
>
> Smaller traps:
> - **Taking the conjugation limit the wrong way.** For upper shears, Mautner needs $`t \to -\infty`$. Going the other way the shear grows: 162754.791419 at $`t = 6`$.
> - **Forgetting the speed.** Right multiplication by $`a_t`$ moves a point $`2t`$, not $`t`$. The 47.886% share is at length 4, which is $`t = 2`$.
> - **Reading "fades at infinity" as "small away from the identity".** The Gaussian's coefficient on every turn $`k_\theta`$ is exactly 1.000000. Turns are not near infinity; they form a compact set.
> - **Dropping finite volume.** A discrete group with infinite-area quotient gives no probability to mix towards: with only $`x \mapsto x + 1`$, the share falls to 0.003471.

---

## Where you meet it in real life

- **Continued fractions.** Geodesics on the modular surface can be coded by the continued-fraction digits of their endpoints. Ergodicity of the geodesic flow is one route to the Gauss-Kuzmin law, which gives how often each digit appears in the continued fraction of almost every number.
- **Counting and equidistribution in number theory.** Mixing on $`\Gamma\backslash G`$ counts lattice points in growing hyperbolic discs, and spreads long closed horocycles evenly over the modular surface.
- **Diophantine inequalities.** The proof of the Oppenheim conjecture on values of quadratic forms uses unipotent flows on a lattice quotient of SL(3, ℝ). Moore's theorem for SL(2, ℝ) is the first case of that toolkit.
- **Chaotic billiards and quantum chaos.** The modular surface is a standard model of a chaotic system. Its geodesic flow mixes, and physicists study its wave functions as a test of how chaos shows up in quantum mechanics.

> **Say it back**
> Conjugating a shear by the stretch $`a_t`$ multiplies it by $`e^{2t}`$, so on one side it shrinks to the identity. That makes any vector fixed by the stretches fixed by the shears too, and so by all of SL(2, ℝ): the Mautner phenomenon. A limit of the stretches therefore sees only fixed vectors, so when there are none every matrix coefficient fades to 0 at infinity: Howe-Moore. On the quotient by a lattice only the constants are fixed, so mean-zero overlaps fade and the geodesic flow mixes. On the modular surface, the share of particles left in the top 47.7465% of the area falls to 0.477465 after about 4 units of travel.

---

## What this builds on

- [Unitary representations of SL(2, R)](12-unitary-representations-of-sl2r.md): the list of SL(2, ℝ)'s irreducible unitary representations, whose coefficients this card shows all fade except the trivial one.
- [SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md): SL(2, ℝ) moving $`\mathbb H^2`$, and the house matrix that stretches its geodesic by 1.924847.
- [Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md): unitary representations, their continuity, and matrix coefficients.
- [Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md): every element as turn, stretch, turn, used to reduce Howe-Moore to the stretches.
- [Ergodicity and mixing](../../10-Measure%20and%20integration/12-Ergodic%20Theory/02-ergodicity-and-mixing.md): the definitions of ergodic and mixing, and the proof that mixing implies ergodic.
- [Von Neumann's mean ergodic theorem](../../10-Measure%20and%20integration/12-Ergodic%20Theory/03-von-neumann-mean-ergodic-theorem.md): ergodicity as "only constants are invariant in L2", the Hilbert-space view this card uses.
- [Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md): SL(2, ℤ) acting on the upper half-plane and its fundamental region, the modular surface here.

---

## Where this goes next

- [Ratner's theorems in outline](14-ratner-theorems-and-the-oppenheim-conjecture.md): Moore says almost every orbit of a unipotent flow is spread evenly; Ratner says what every single orbit closure looks like, and uses it on the Oppenheim conjecture.
- [Fuchsian groups](../11-Geometric%20Group%20Theory/13-fuchsian-groups-and-the-area-formula.md): the lattices of SL(2, ℝ) in general, for each of which this card's mixing holds.

Howe-Moore says the coefficients fade but not how fast. The rate is set by the spectral gap of the Laplacian on the surface, and whether that gap is at least 1/4 for every congruence subgroup of SL(2, ℤ), Selberg's eigenvalue conjecture, is open as of 2026-11-30.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Howe, Roger E., and Calvin C. Moore. "Asymptotic properties of unitary representations." *Journal of Functional Analysis* 32 (1979), 72–96. [doi:10.1016/0022-1236(79)90078-8](https://doi.org/10.1016/0022-1236(79)90078-8). The decay of matrix coefficients for simple Lie groups, of which this card proves the SL(2, ℝ) case.
- Moore, Calvin C. "Ergodicity of flows on homogeneous spaces." *American Journal of Mathematics* 88 (1966), 154–178. [doi:10.2307/2373052](https://doi.org/10.2307/2373052). The ergodicity theorem for noncompact subgroups acting on finite-volume quotients.
- Einsiedler, Manfred, and Thomas Ward. *Ergodic Theory with a View towards Number Theory*. Graduate Texts in Mathematics 259, Springer, 2011. [Chapter 9, Geodesic flow on quotients of the hyperbolic plane](https://doi.org/10.1007/978-0-85729-021-2_9) and [Chapter 11, More dynamics on quotients of the hyperbolic plane](https://doi.org/10.1007/978-0-85729-021-2_11). The geodesic flow as right multiplication by $`a_t`$, and its ergodic theory on SL(2, ℤ)'s quotient.
- Zimmer, Robert J. *Ergodic Theory and Semisimple Groups*. Monographs in Mathematics 81, Birkhäuser, 1984. [Chapter 2, Moore's ergodicity theorem](https://doi.org/10.1007/978-1-4684-9488-4_2). The Mautner phenomenon and Moore's theorem for semisimple groups.
- Bekka, M. Bachir, and Matthias Mayer. *Ergodic Theory and Topological Dynamics of Group Actions on Homogeneous Spaces*. London Mathematical Society Lecture Note Series 269, Cambridge University Press, 2000. [Publisher page](https://doi.org/10.1017/CBO9780511758898). Chapter II on the geodesic flow of locally symmetric spaces and Chapter III, "The vanishing theorem of Howe and Moore".
