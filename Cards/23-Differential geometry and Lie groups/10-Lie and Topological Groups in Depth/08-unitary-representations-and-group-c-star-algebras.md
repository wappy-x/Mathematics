# Unitary representations of a locally compact group: continuous in the strong sense, built from positive-definite functions by GNS, and the same as representations of the group C*-algebra

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Unitary representations of a locally compact group

---

## General Overview

A weather station logs its daily temperature anomaly: the reading minus the long-run mean for that date. In a simple model each day keeps half of yesterday's anomaly and adds fresh noise ([Autoregression](../../09-Probability%20and%20statistics/12-Time%20Series/02-ar-models.md), with carry-over 1/2; illustrative). Readings $`n`$ days apart then have correlation $`(1/2)^{\lvert n\rvert}`$: 1, 0.5, 0.25, 0.125 for 0, 1, 2, 3 days.

The correlation depends only on the gap, not on the date. So moving the record one day later keeps every length and angle between weighted sums of readings. An operator that keeps lengths and angles, and can be undone, is **unitary**. One such shift for each whole number $`n`$, composing as $`m + n`$, is a **unitary representation** of the group ℤ.

This card runs the story backwards, from the correlation alone, for any locally compact group (one with a sense of nearness in which small closed neighbourhoods are compact):

- **GNS builds the space.** GNS (Gelfand–Naimark–Segal, after its three inventors) is a recipe that turns a correlation into a space. A **positive-definite** function, one whose correlation tables never give a negative squared length, builds a unitary representation in which it is the correlation of one vector. For the station, a one-day shift becomes multiplication by $`e^{i\theta}`$ on the frequency circle, weighted by the spectrum $`w(\theta) = (3/4)/(5/4 - \cos\theta)`$.
- **Filters turn the group into an algebra.** Weighted averages of shifts multiply by convolution, and representations of the group are representations of this algebra $`L^1(G)`$.
- **The group C\*-algebra completes it.** Measured in the right size, the filters complete to $`C^*(G)`$. For ℤ it is the continuous functions on the circle: a filter is its frequency response.

**A unitary representation sends each group member to a length-keeping operator, respects products and moves each vector continuously; GNS builds one from any positive-definite function, and integrating over the group makes the unitary representations of G exactly the representations of the C\*-algebra C\*(G), which for an abelian group is the continuous functions on its dual.**

**What kind of fact this is:** definitions, then theorems. The GNS construction for groups, the integrated form, C\*(ℤ/12) and C\*(ℤ) are proved on this card in Why it works, the last using Herglotz's theorem from [Bochner's theorem](../../20-Harmonic%20analysis/06-Maximal%20Functions%20and%20Beyond/05-bochner-and-positive-definite-functions.md). Bochner's theorem for every abelian group and the full match between representations of G and of C\*(G) are stated, with sources (Folland, Dixmier).

### The picture: one group, three faces of a representation

```mermaid
flowchart LR
    P["Positive-definite function<br/>phi(n) = (1/2)^abs(n) on Z"] -->|"GNS: phi as an inner product"| U["Unitary representation<br/>n acts as multiplication by e^(i n theta)<br/>on L2 of w(theta) dtheta/2pi"]
    U -->|"integrate against Haar measure"| L["Representation of L1(G)<br/>a filter f acts as multiplication by f^(theta)"]
    L -->|"complete in the largest operator size"| C["Representation of C*(G)<br/>C*(Z) = continuous functions on the circle"]
    C -->|"restrict to point masses"| U
```

Schematic. Each arrow is one step of Why it works; the last arrow closes the loop, so the three faces carry the same information.

---

## The formula

Notation first, in words. $`G`$ is a locally compact group with identity $`e`$ ([Topological groups](01-topological-groups.md)). $`H`$ is a complex Hilbert space with inner product $`\langle u, v\rangle`$, conjugate in the first slot, and length $`\lVert v\rVert`$. A **unitary operator** $`U`$ on $`H`$ is invertible with $`\langle Uu, Uv\rangle = \langle u, v\rangle`$, so $`U^{-1} = U^*`$ (the adjoint).

A **unitary representation** is a map $`g \mapsto \pi(g)`$ from $`G`$ to unitary operators on $`H`$ with

```math
\pi(gh) = \pi(g)\,\pi(h), \qquad \pi(e) = I, \qquad \lim_{g \to e} \lVert \pi(g)v - v\rVert = 0 \ \text{ for every vector } v .
```

**Read it aloud:** acting by g then by h is acting by their product, the identity does nothing, and each single vector moves continuously as the group member moves.

That last condition is **strong continuity** ([Operator topologies](../../18-Functional%20analysis/03-Bounded%20Operators/13-strong-and-weak-operator-topologies.md)): one vector at a time, not uniformly over all vectors. With a group member or a function in its brackets, π is the representation; standing alone in an angle, π is 3.14159.

A continuous function $`\varphi`$ on $`G`$ is **positive-definite** when every correlation table it makes has no negative squared length:

```math
\sum_{j=1}^{m}\sum_{k=1}^{m} \bar c_j\, c_k\, \varphi(g_j^{-1} g_k) \ \ge\ 0 \quad \text{for all members } g_1, \dots, g_m \text{ and complex weights } c_1, \dots, c_m .
```

**GNS for groups.** For each such $`\varphi`$ with $`\varphi(e) = 1`$ there is a unitary representation $`\pi_\varphi`$ on a space $`H_\varphi`$ and a unit vector $`\Omega`$ with

```math
\varphi(g) = \langle \Omega,\ \pi_\varphi(g)\,\Omega\rangle ,
```

and the vectors $`\pi_\varphi(g)\Omega`$ span a dense subspace (Ω is **cyclic**).

**Read it aloud:** a positive-definite function is the correlation of one vector with its own moved copies, in a space built for it.

**The integrated form.** With a left Haar measure $`dg`$ ([Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md)) and modular function $`\Delta`$ (the factor by which right translation by $`x`$ rescales Haar measure; 1 on every abelian or compact group), the integrable functions $`L^1(G)`$ form an algebra under convolution, and each unitary representation extends to it:

```math
\pi(f) = \int_G f(g)\,\pi(g)\,dg, \qquad (f * h)(x) = \int_G f(y)\,h(y^{-1}x)\,dy, \qquad f^*(x) = \Delta(x^{-1})\,\overline{f(x^{-1})} .
```

```math
\pi(f * h) = \pi(f)\,\pi(h), \qquad \pi(f^*) = \pi(f)^*, \qquad \lVert \pi(f)\rVert \le \lVert f\rVert_1 .
```

**Read it aloud:** average the operators with weights f; convolution becomes the product, the star becomes the adjoint, and the size never exceeds the total weight.

**The group C\*-algebra.** Size each $`f`$ by its largest effect in any unitary representation, and complete:

```math
\lVert f\rVert_{C^*} = \sup_{\pi} \lVert \pi(f)\rVert \le \lVert f\rVert_1, \qquad C^*(G) = \text{the completion of } L^1(G) \text{ in this size} .
```

For an abelian group with dual group $`\widehat G`$ (its continuous characters, [Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md)):

```math
C^*(\mathbb{Z}) \cong C(\mathbb{T}), \qquad C^*(\mathbb{Z}/12) \cong \mathbb{C}^{12} = \text{functions on the 12 characters}, \qquad \lVert f\rVert_{C^*} = \max_\chi \lvert \chi(f)\rvert .
```

**Read it aloud:** for ℤ the completed filters are the continuous functions on the circle, for the clock they are lists of 12 numbers, and a filter's size is its largest character reading.

The station's correlation, written as a sum of waves (Herglotz's theorem, the ℤ case of Bochner's):

```math
\varphi(n) = \left(\tfrac12\right)^{\lvert n\rvert} = \int_{-\pi}^{\pi} e^{in\theta}\, \frac{3/4}{5/4 - \cos\theta}\, \frac{d\theta}{2\pi} .
```

**Read it aloud:** one half to the power of the gap is the average of the wave at frequency θ, weighted by a spectrum that is never negative.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`e`$, $`g`$, $`h`$, $`x`$, $`y`$, $`n`$ | a locally compact group, its identity, members; $`n`$ a whole number of days | ℤ, the days; $`e = 0`$ | — |
| $`H`$, $`\langle u, v\rangle`$, $`\lVert v\rVert`$, $`I`$, $`U`$, $`u`$, $`v`$ | Hilbert space, inner product, length, identity operator, a unitary operator, vectors | $`L^2`$ of the weighted circle | — |
| $`\pi(g)`$, $`\pi(f)`$ | the representation on a member; its integrated form on a function | shift by $`n`$ days is multiplication by $`e^{in\theta}`$ | — |
| $`\varphi`$, $`\varphi_{12}`$, $`c_j`$, $`m`$, $`j`$, $`k`$ | a positive-definite function; it wrapped onto the clock; weights in its test; how many; positions | $`(1/2)^{\lvert n\rvert}`$; m = 8 | — |
| $`\Omega`$, $`H_\varphi`$ | the cyclic vector and the space GNS builds | the constant function 1 | — |
| $`\theta`$, $`w(\theta)`$, $`\mu`$, $`p(\theta)`$ | frequency, in radians per day (t in the code); the spectrum; a spectrum as a measure; the wave sum of weights $`c`$ | $`w(0) = 3`$, $`w(\pi) = 1/3`$ | a weaker carry-over flattens $`w`$ |
| $`f`$, $`f * h`$, $`f^*`$, $`\lVert f\rVert_1`$ | a filter (integrable weights); convolution; the star; total weight | $`f = \delta_0 + \delta_1 - \delta_2`$, total weight 3 | — |
| $`\delta_n`$, $`\hat f(\theta)`$ | weight 1 on day $`n`$; the frequency response $`\sum_n f(n)\,e^{in\theta}`$ | $`\lvert\hat f(\pi/2)\rvert = \sqrt5`$ | — |
| $`dg`$, $`\Delta`$ | left Haar measure; the modular function | counting measure on ℤ; $`\Delta = 1`$ | — |
| $`C^*(G)`$, $`\lVert f\rVert_{C^*}`$ | the group C\*-algebra; its size | $`C(\mathbb{T})`$; $`\sqrt5 = 2.236068`$ | — |
| $`\widehat G`$, $`\chi`$, $`\chi_j`$, $`\mathbb{T}`$, $`M_2(\mathbb{C})`$ | the dual group; a character; the clock's character $`j`$; the circle; 2 by 2 complex matrices | 12 characters of the clock; S3 has 2 | — |
| $`\lambda(s)`$, $`e_k`$, $`s`$, $`\varepsilon`$ | rotation of the circle by $`s`$; the wave $`e^{ik\theta}`$; the angle; a small tolerance (fold) | $`s = 0.01`$, $`k = 314`$ | the gap grows with k up to k near π/s, where it is near 2, then falls back |

Two letters clash with the rest of the wing, said once: here $`\varphi`$ is a positive-definite function, not the globe's polar angle or a flow, and $`\Delta`$ is the modular function, not a Laplacian or a gap.

### When it holds

- **φ positive-definite.** Without it the space has negative lengths: the flat top, 1 at gaps 0 and ±1, gives the alternating weights (1, −1, 1, …, −1) squared length −6.
- **Strong, not norm, continuity.** Under norm continuity the circle's rotation fails: a turn of 0.01 rad moves the wave $`e_{314}`$ by 1.999999.
- **Δ in the star.** On a group whose modular function is not 1, such as the ax + b group (the maps $`t \mapsto at + b`$ with $`a > 0`$), dropping Δ from $`f^*`$ breaks $`\pi(f^*) = \pi(f)^*`$.
- **The C\* size, not the total weight.** For $`f = \delta_0 + \delta_1 - \delta_2`$, $`\lVert f^* * f\rVert_1 = 5`$ but $`\lVert f\rVert_1^2 = 9`$: $`L^1`$ is no C\*-algebra.
- **An abelian group, for "functions on the dual".** S3, the shuffles of three objects, has 2 characters but a 6-dimensional, non-commutative algebra $`\mathbb{C} \oplus \mathbb{C} \oplus M_2(\mathbb{C})`$.

---

## Why it works

### Step 0: a correlation table is already an inner product

Treat each group member $`g`$ as an abstract vector $`\delta_g`$ and declare $`\langle \delta_x, \delta_y\rangle = \varphi(x^{-1}y)`$. Positive-definiteness says exactly that no combination gets a negative squared length.

The group moves these vectors by $`\delta_x \mapsto \delta_{gx}`$. That keeps every inner product, because $`(gx)^{-1}(gy) = x^{-1}y`$, so the moves are unitary. This is the GNS construction of [States](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/04-states-representations-and-the-gns-construction.md), with the group in place of the algebra and φ in place of the state.

### Step 1: GNS for a group, and why the result is strongly continuous

Take finite combinations of the $`\delta_g`$, set aside those of length 0 (a subspace, by Cauchy–Schwarz), and complete. That is $`H_\varphi`$. Put $`\pi_\varphi(g)\,\delta_x = \delta_{gx}`$ and $`\Omega = \delta_e`$. Then

```math
\langle \Omega,\ \pi_\varphi(g)\,\Omega\rangle = \langle \delta_e, \delta_g\rangle = \varphi(g) .
```

Each $`\pi_\varphi(g)`$ keeps inner products and has inverse $`\pi_\varphi(g^{-1})`$, and $`\delta_{g(hx)} = \delta_{(gh)x}`$ gives products. Continuity comes from φ:

```math
\lVert \pi_\varphi(g)\Omega - \Omega\rVert^2 = 2 - 2\,\mathrm{Re}\,\varphi(g) \to 0 \quad \text{as } g \to e .
```

<details>
<summary>Detailed proof: from one vector to all of them</summary>

For $`v = \pi_\varphi(x)\Omega`$, write $`\pi_\varphi(g)v - v = \pi_\varphi(x)\bigl(\pi_\varphi(x^{-1}gx)\Omega - \Omega\bigr)`$. The outer unitary keeps lengths, so

$`\displaystyle \lVert \pi_\varphi(g)v - v\rVert^2 = 2 - 2\,\mathrm{Re}\,\varphi(x^{-1}gx),`$

and $`x^{-1}gx \to e`$ because conjugation is continuous ([Topological groups](01-topological-groups.md), Step 0). Finite sums follow by the triangle inequality, and they are dense. For any $`u`$ and a dense-set vector $`v`$ within $`\varepsilon`$ of it, $`\lVert \pi(g)u - u\rVert \le 2\varepsilon + \lVert \pi(g)v - v\rVert`$, since every $`\pi(g)`$ has size 1.

</details>

**The station.** On days 0 to 7 the test is the 8 by 8 table $`[\varphi(k - j)]`$, a Toeplitz matrix (constant along each diagonal). Its eigenvalues, found by Jacobi's method (repeated plane rotations that clear the off-diagonal entries), are 0.344063, 0.378812, 0.446414, 0.566078, 0.776240, 1.147534, 1.769220, 2.571639: all positive. Elimination, a second road, gives pivots 1 and then 0.75 seven times, so the determinant is $`(3/4)^7 = 0.133484`$, the product of the eigenvalues. Each pivot 0.75 is the share of a day's variance that yesterday cannot predict, $`1 - (1/2)^2`$.

### Step 2: the space GNS builds is the spectrum's L²

Send $`\delta_n`$ to the wave $`e^{in\theta}`$ and measure with the weight $`w(\theta)\,d\theta/2\pi`$:

```math
\langle e^{ij\theta}, e^{ik\theta}\rangle_w = \int_{-\pi}^{\pi} e^{i(k - j)\theta}\, w(\theta)\, \frac{d\theta}{2\pi} = \varphi(k - j) .
```

So the GNS space is $`L^2(w\,d\theta/2\pi)`$, Ω is the constant 1, and a one-day shift is multiplication by $`e^{i\theta}`$. Waves are dense there because $`w`$ is bounded above and below. The trapezoid rule on 64 points returns 1, 0.5, 0.25, 0.125, 0.0625 for gaps 0 to 4, with imaginary parts below $`10^{-12}`$.

The same formula bounds the eigenvalues. For weights $`c`$, let $`p(\theta) = \sum_k c_k e^{ik\theta}`$. Then $`\sum_{j,k} \bar c_j c_k \varphi(k - j) = \int \lvert p\rvert^2 w\,d\theta/2\pi`$, while $`\sum_k \lvert c_k\rvert^2 = \int \lvert p\rvert^2 d\theta/2\pi`$. Since $`1/3 \le w \le 3`$, every eigenvalue lies between 1/3 and 3, at every table size.

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Spectrum of the station's anomaly, w = (3/4)/(5/4 - cos theta)"
    x-axis "Frequency theta (degrees per day)" [0, 30, 60, 90, 120, 150, 180, 210, 240, 270, 300, 330, 360]
    y-axis "Spectral weight (per unit of dtheta/2pi)" 0 --> 3.2
    line [3.000000, 1.953254, 1.000000, 0.600000, 0.428571, 0.354438, 0.333333, 0.354438, 0.428571, 0.600000, 1.000000, 1.953254, 3.000000]
```

The line is $`w`$, never negative. Most of the variance sits in slow swings near 0° per day; a sign flip every day, at 180°, carries the least. Both checks print every point.

This is the abelian pattern. **Bochner's theorem**: a continuous positive-definite function on a locally compact abelian group is $`\varphi(g) = \int_{\widehat G} \chi(g)\,d\mu(\chi)`$ for a measure μ on the dual that is never negative ([Bochner's theorem](../../20-Harmonic%20analysis/06-Maximal%20Functions%20and%20Beyond/05-bochner-and-positive-definite-functions.md) on the line; Folland, ch. 4, in general). GNS then gives $`L^2(\mu)`$, with $`g`$ acting by multiplication by $`\chi(g)`$.

### Step 3: why strong continuity, and not norm continuity

Rotate functions on the circle: $`\lambda(s)u(\theta) = u(\theta - s)`$ on $`L^2(d\theta/2\pi)`$. For the wave $`e_k = e^{ik\theta}`$,

```math
\lVert \lambda(s)e_k - e_k\rVert = \lvert e^{-iks} - 1\rvert = 2\,\lvert \sin(ks/2)\rvert .
```

At $`s = 0.01`$ rad, $`e_1`$ moves by 0.010000. But a search over $`k`$ up to 1000 finds $`e_{314}`$ moving by 1.999999. However small the turn, some fast wave is turned almost upside down, so $`\lVert \lambda(s) - I\rVert`$ never tends to 0.

Norm continuity would rule out this representation, and the like for ℝ and every group that is not discrete. Strong continuity is what remains, and it is what Step 4 needs: $`g \mapsto \pi(g)v`$ is continuous, so it can be integrated.

### Step 4: integrate, and the group becomes an algebra

Set $`\pi(f)v = \int_G f(g)\,\pi(g)v\,dg`$. The integrand is continuous and bounded by $`\lvert f(g)\rvert\,\lVert v\rVert`$, so $`\lVert \pi(f)\rVert \le \lVert f\rVert_1`$.

<details>
<summary>Detailed proof: convolution becomes composition, the star becomes the adjoint</summary>

Substitute $`x = yz`$, allowed because Haar measure is left-invariant:

$`\displaystyle \pi(f)\pi(h) = \int\!\!\int f(y)\,h(z)\,\pi(yz)\,dz\,dy = \int\!\!\int f(y)\,h(y^{-1}x)\,\pi(x)\,dx\,dy = \int (f * h)(x)\,\pi(x)\,dx .`$

For the star, $`\pi(f)^* = \int \overline{f(g)}\,\pi(g^{-1})\,dg`$. Substituting $`g \to g^{-1}`$ turns $`dg`$ into $`\Delta(g^{-1})\,dg`$, giving $`\pi(f^*)`$. Fubini's theorem allows the swaps, since everything is bounded by $`\lvert f\rvert`$ times $`\lvert h\rvert`$.

</details>

On ℤ, Haar measure counts, so $`\pi(f) = \sum_n f(n)\,\pi(n)`$. In the station's space this is multiplication by the frequency response $`\hat f(\theta) = \sum_n f(n)\,e^{in\theta}`$: a filter reweights frequencies.

The map runs back. On ℤ, $`\pi(\delta_n) = \pi(n)`$. On ℝ, with no point masses in $`L^1`$, $`\pi(g)`$ is the strong limit of $`\pi(f)`$ as $`f`$ runs through ever-narrower bumps of total weight 1 around $`g`$. So unitary representations of $`G`$ match the non-degenerate star-representations of $`L^1(G)`$ (those where the vectors $`\pi(f)v`$ are dense) one to one (stated; Folland, sec. 3.2).

### Step 5: the right size, and C\*(ℤ) is the circle's continuous functions

Take the three-tap filter $`f = \delta_0 + \delta_1 - \delta_2`$, total weight 3. Then $`f^* * f = 3\delta_0 - \delta_2 - \delta_{-2}`$, total weight 5, while the C\* rule $`\lVert f^* f\rVert = \lVert f\rVert^2`$ ([C-star algebras](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/03-c-star-algebras-in-outline.md)) asks for 9. So $`L^1`$ needs a new size: $`\sup_\pi \lVert \pi(f)\rVert`$. A supremum of C\*-sizes obeys the C\* rule, and it is a true norm because the regular representation (the group acting on its own $`L^2`$) already separates functions.

For ℤ the supremum is the largest frequency response, $`\lVert f\rVert_{C^*} = \max_\theta \lvert \hat f(\theta)\rvert`$:

- **At most.** By GNS and Herglotz, every representation is a sum of cyclic pieces $`L^2(\mu)`$, where $`\pi(f)`$ multiplies by $`\hat f`$, stretching by at most $`\max \lvert \hat f\rvert`$.
- **At least.** Each angle θ is a one-dimensional representation $`n \mapsto e^{in\theta}`$, where $`\pi(f) = \hat f(\theta)`$.

Here $`\lvert \hat f(\theta)\rvert^2 = 3 - 2\cos 2\theta`$, largest at $`\theta = \pi/2`$: $`\lVert f\rVert_{C^*} = \sqrt5 = 2.236068`$ and $`\lVert f^* f\rVert_{C^*} = 5`$. The code reaches 5 three ways:

| Road | 8 vectors | 32 vectors | Limit |
| --- | ---: | ---: | ---: |
| largest $`\lvert\hat f\rvert^2`$ over 3600 angles | — | — | 5.000000 |
| GNS space of φ: largest $`\lVert \pi(f)c\rVert^2 / \lVert c\rVert^2`$ on days 0 to n − 1 | 4.645544 | 4.966730 | 5 |
| regular representation, the same on $`\ell^2`$ | 4.618034 | 4.965946 | 5 |

The truncated roads climb to 5 from below, as a largest stretch over fewer vectors must. The regular road has the closed form $`3 + 2\cos(\pi/17) = 4.965946`$ at 32 vectors. A window four times wider shrinks the gap more than tenfold. The regular road's gap is $`2 - 2\cos(\pi/(n/2 + 1))`$, so it falls like one over the square of the width.

So $`C^*(\mathbb{Z})`$ is the closure of the responses $`\hat f`$ in the largest-value size. Finite sums of waves approach every continuous function on the circle uniformly (Fejér's theorem), so $`C^*(\mathbb{Z}) \cong C(\mathbb{T})`$. This is the Gelfand transform of [Banach algebras](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/01-banach-algebras-and-the-gelfand-transform.md) with the characters found explicitly: the points of the circle.

### Step 6: a finite abelian group, and one that is not

On the clock ℤ/12, $`L^1`$ is all 12-entry lists. The 12 characters $`\chi_j(x) = e^{2\pi i jx/12}`$ each turn convolution into a product, $`\chi(f * h) = \chi(f)\,\chi(h)`$; the code confirms all 12 to within $`10^{-12}`$. They are independent, so reading a list by all 12 is one to one onto $`\mathbb{C}^{12}`$: $`C^*(\mathbb{Z}/12)`$ is the functions on the dual. The wrapped three-tap filter stretches vectors by at most 2.236068 (power iteration: apply the operator again and again and watch the length grow), its largest character reading, at $`j = 3`$ and $`j = 9`$ (a quarter turn either way).

The station's φ wraps too: $`\varphi_{12}(n) = \sum_k (1/2)^{\lvert n + 12k\rvert}`$, giving 1.000488, 0.500611, 0.251038, 0.126984 for $`n`$ = 0 to 3. Its circulant table (each row the one above, shifted) has eigenvalues 0.333333, 0.354438, 0.428571, 0.600000, 1.000000, 1.953254, 3.000000, the middle five twice: exactly $`w`$ at the 12 hour angles. Positive-definite on a finite abelian group means a nonnegative function on its dual.

S3 is not abelian. The code finds 3 commutators, so 6/3 = 2 characters, and 3 conjugacy classes, so 3 irreducible representations, of dimensions 1, 1 and 2 ($`1 + 1 + 2 \times 2 = 6`$). The algebra $`\mathbb{C} \oplus \mathbb{C} \oplus M_2(\mathbb{C})`$ is not commutative, so it is not functions on any set.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the correlation | $`(1/2)^{\lvert n\rvert}`$ for n = 0 to 3 | 1, 0.5, 0.25, 0.125 |
| the spectrum's ends | $`0.75 / 0.25`$ and $`0.75 / 2.25`$ | 3 and 0.333333 |
| the 8 by 8 Toeplitz pivots | $`1`$, then $`1 - 0.5^2`$ seven times | 1, then 0.75 |
| its determinant | $`0.75^7`$ | **0.133484** |
| its eigenvalues | Jacobi, smallest and largest | 0.344063 and 2.571639, inside [1/3, 3] |
| one-day shift in the GNS space | multiply by $`e^{i\theta}`$; $`\langle 1, e^{in\theta}\rangle_w`$ | $`\varphi(n)`$ |
| three-tap filter | $`f^* * f = 3\delta_0 - \delta_2 - \delta_{-2}`$ | total weight 5, not 9 |
| its C\* size | $`\max \sqrt{3 - 2\cos 2\theta}`$ at $`\theta = \pi/2`$ | **2.236068** |
| the clock | 12 characters, one number each | $`C^*(\mathbb{Z}/12) = \mathbb{C}^{12}`$ |

Every finite correlation table of the station is a positive-definite matrix with determinant $`(3/4)^{m-1}`$, so φ builds a genuine Hilbert space; there the three-tap filter has size $`\sqrt5`$, its largest frequency response, not its total weight 3.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| The flat top 1, 1, 1 at gaps −1, 0, 1 taken as a correlation | smallest eigenvalue −0.879385; alternating weights get squared length −6 | its spectrum $`1 + 2\cos\theta`$ is −1 at θ = π: not positive-definite |
| Norm continuity demanded of the circle's rotation | $`\lVert \lambda(0.01)e_{314} - e_{314}\rVert`$ = 1.999999 | each vector moves continuously; the worst one does not |
| Total weight used as the C\* size | $`\lVert f^* f\rVert_1 = 5`$ against $`\lVert f\rVert_1^2 = 9`$ | $`L^1`$ breaks the C\* rule; the right size is $`\sqrt5`$ |
| C\*(S3) read as functions on its characters | 2 characters for a 6-dimensional algebra | S3 is not abelian; the missing piece is a 2 by 2 matrix block |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported beyond `math`. φ's positive-definiteness is checked two ways: Jacobi eigenvalues, and elimination against $`(3/4)^7`$. The spectrum is checked against a trapezoid-rule integral. The filter's C\* size is reached three ways: its largest frequency response, the GNS space of φ (a Cholesky factor and a generalised eigenvalue problem), and the regular representation. On the clock, circulant eigenvalues meet the spectrum at 12 angles, and a power iteration meets the character readings.

### Python

```python
# Unitary representations and group C*-algebras -- the check behind the card.
# Standard library only: math gives cos, sin, atan2, sqrt and pi.  The group is
# Z, with phi(n) = (1/2)^|n| and its density w(t) = (3/4)/(5/4 - cos t) on the
# circle; then the clock Z/12, and S3 as a group that is not abelian.  Every
# eigenvalue comes from the Jacobi solver written out below, never a library.
import math
PI = math.pi

def phi(n): return 0.5 ** abs(n)                 # the positive-definite function on Z
def flat(n): return 1.0 if abs(n) <= 1 else 0.0  # a candidate that fails
def w(t): return 0.75 / (1.25 - math.cos(t))     # density against dt / (2 pi)

def jacobi(a):                                   # eigenvalues of a real symmetric matrix
    a = [row[:] for row in a]; n = len(a)
    for _ in range(60):
        if sum(a[i][j] ** 2 for i in range(n) for j in range(n) if i != j) < 1e-26: break
        for p in range(n - 1):
            for q in range(p + 1, n):
                th = 0.5 * math.atan2(2 * a[p][q], a[q][q] - a[p][p])
                c, s = math.cos(th), math.sin(th)
                for k in range(n):
                    a[k][p], a[k][q] = c * a[k][p] - s * a[k][q], s * a[k][p] + c * a[k][q]
                for k in range(n):
                    a[p][k], a[q][k] = c * a[p][k] - s * a[q][k], s * a[p][k] + c * a[q][k]
    return sorted(a[i][i] for i in range(n))

def toeplitz(g, n): return [[g(k - j) for k in range(n)] for j in range(n)]

def pivots(a):                                   # Gaussian elimination, no pivoting
    a = [row[:] for row in a]; n = len(a); out = []
    for i in range(n):
        out.append(a[i][i])
        for r in range(i + 1, n):
            m = a[r][i] / a[i][i]
            for c in range(i, n): a[r][c] -= m * a[i][c]
    return out

def coeff(n, m):                                 # trapezoid rule for the integral of e^{int} w(t) dt/2pi
    re = sum(w(2 * PI * j / m) * math.cos(2 * PI * j * n / m) for j in range(m)) / m
    im = sum(w(2 * PI * j / m) * math.sin(2 * PI * j * n / m) for j in range(m)) / m
    return re, im

def gns_norm_sq(n):                              # largest <pi(f)c, pi(f)c> / <c, c> on n basis vectors
    t = toeplitz(phi, n)
    a = toeplitz(lambda m: 3 * phi(m) - phi(m - 2) - phi(m + 2), n)
    low = [[0.0] * n for _ in range(n)]          # Cholesky: t = low low^T
    for i in range(n):
        for j in range(i + 1):
            s = t[i][j] - sum(low[i][k] * low[j][k] for k in range(j))
            low[i][j] = math.sqrt(s) if i == j else s / low[j][j]
    def solve(b):                                # low x = b, forward substitution
        x = []
        for i in range(n): x.append((b[i] - sum(low[i][k] * x[k] for k in range(i))) / low[i][i])
        return x
    x = [solve([a[r][c] for r in range(n)]) for c in range(n)]   # columns of low^-1 a
    m = [solve([x[c][r] for c in range(n)]) for r in range(n)]   # low^-1 a low^-T
    return jacobi(m)[-1]

print("Z, phi(n) = (1/2)^|n|, density w(t) = (3/4)/(5/4 - cos t)")
print("phi(0..4):", " ".join(f"{phi(n):.6f}" for n in range(5)))
q = [coeff(n, 64) for n in range(5)]
print("trapezoid, 64 points:", " ".join(f"{r:.6f}" for r, _ in q))
err = max(max(abs(r - phi(n)), abs(i)) for n, (r, i) in enumerate(q))
print(f"largest gap, real and imaginary parts, below 1e-12: {'yes' if err < 1e-12 else 'no'}")
print(f"w at 0 and at pi: {w(0):.6f} and {w(PI):.6f}")
print("chart, w every 30 degrees:", ", ".join(f"{w(PI * d / 180):.6f}" for d in range(0, 361, 30)))
ev = jacobi(toeplitz(phi, 8))
print("Toeplitz [phi(j - k)], size 8, eigenvalues:", " ".join(f"{e:.6f}" for e in ev))
pv = pivots(toeplitz(phi, 8)); det = math.prod(pv)
print(f"elimination pivots: {pv[0]:.6f} then {pv[1]:.6f} seven times; determinant {det:.6f}")
print(f"product of the eigenvalues {math.prod(ev):.6f}; (3/4)^7 = {0.75 ** 7:.6f}")
evf = jacobi(toeplitz(flat, 8)); alt = [(-1) ** j for j in range(8)]
sq = sum(alt[j] * alt[k] * flat(k - j) for j in range(8) for k in range(8))
print(f"flat top, size 8: smallest eigenvalue {evf[0]:.6f}; 1 + 2 cos(8 pi/9) = {1 + 2 * math.cos(8 * PI / 9):.6f}")
print(f"flat top: squared length of (1, -1, 1, ..., -1) = {sq:.6f}; density 1 + 2 cos t at pi = {1 + 2 * math.cos(PI):.6f}")
s = 0.01; gaps = [2 * abs(math.sin(k * s / 2)) for k in range(1, 1001)]
kmax = 1 + gaps.index(max(gaps))
print(f"rotation by s = {s}: |lambda(s)e_1 - e_1| = {gaps[0]:.6f}; worst k up to 1000 is {kmax}, gap {gaps[kmax - 1]:.6f}")
f = {0: 1, 1: 1, 2: -1}
ff = {}
for a, x in f.items():
    for b, y in f.items(): ff[b - a] = ff.get(b - a, 0) + x * y      # f* convolved with f
print(f"f = d0 + d1 - d2: L1 size {sum(abs(v) for v in f.values())}; f*f = {dict(sorted(ff.items()))}, L1 size {sum(abs(v) for v in ff.values())}")
fhat = lambda t: complex(sum(v * math.cos(n * t) for n, v in f.items()), sum(v * math.sin(n * t) for n, v in f.items()))
sup = max(abs(fhat(2 * PI * j / 3600)) for j in range(3600))
print(f"largest |f^(t)| over 3600 angles {sup:.6f}, squared {sup * sup:.6f}; at t = pi/2: {abs(fhat(PI / 2)):.6f}")
g8, g32 = gns_norm_sq(8), gns_norm_sq(32)
r8, r32 = jacobi(toeplitz(lambda m: ff.get(m, 0), 8))[-1], jacobi(toeplitz(lambda m: ff.get(m, 0), 32))[-1]
print(f"|pi(f)|^2 in the GNS space of phi, 8 and 32 vectors: {g8:.6f}, {g32:.6f}")
print(f"|pi(f)|^2 in the regular representation, 8 and 32: {r8:.6f}, {r32:.6f}; 3 + 2 cos(pi/17) = {3 + 2 * math.cos(PI / 17):.6f}")
N = 12
p12 = [(0.5 ** n + 0.5 ** (N - n)) / (1 - 0.5 ** N) for n in range(N)]   # phi wrapped onto Z/12
c12 = jacobi([[p12[(k - j) % N] for k in range(N)] for j in range(N)])
d12 = sorted(w(2 * PI * j / N) for j in range(N))
print("Z/12: wrapped phi(0..3):", " ".join(f"{p12[n]:.6f}" for n in range(4)))
print("circulant eigenvalues, each twice but the ends:", " ".join(f"{c12[i]:.6f}" for i in range(0, N, 2)), f"{c12[-1]:.6f}")
print(f"same as w at the 12 hour angles: {'yes' if max(abs(x - y) for x, y in zip(c12, d12)) < 1e-9 else 'no'}")
f12 = [1, 1, -1] + [0] * (N - 3)
conv = lambda u, v: [sum(u[y] * v[(x - y) % N] for y in range(N)) for x in range(N)]
read = lambda u, j: sum(u[x] * complex(math.cos(2 * PI * j * x / N), math.sin(2 * PI * j * x / N)) for x in range(N))
hom = max(abs(read(conv(f12, p12), j) - read(f12, j) * read(p12, j)) for j in range(N))
print(f"each of the 12 characters turns convolution into a product, gap below 1e-12: {'yes' if hom < 1e-12 else 'no'}")
v = [1.0 + (i % 5) for i in range(N)]
for _ in range(300):
    u = conv(f12, v); u = [sum(f12[(y - x) % N] * u[y] for y in range(N)) for x in range(N)]
    nv = math.sqrt(sum(x * x for x in u)); v = [x / nv for x in u]
print(f"convolution by f on Z/12: largest stretch {math.sqrt(nv):.6f}; largest |character reading| {max(abs(read(f12, j)) for j in range(N)):.6f}")
S = [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]
mul = lambda a, b: tuple(a[b[i]] for i in range(3)); inv = lambda a: tuple(sorted(range(3), key=lambda i: a[i]))
comm = {mul(mul(a, b), mul(inv(a), inv(b))) for a in S for b in S}
classes = {frozenset(mul(mul(g, a), inv(g)) for g in S) for a in S}
print(f"S3: {len(S)} members, commutators {len(comm)}, so {len(S) // len(comm)} characters; {len(classes)} classes; 1 + 1 + 2*2 = 6; commutative: {'yes' if all(mul(a, b) == mul(b, a) for a in S for b in S) else 'no'}")
assert err < 1e-12 and all(1 / 3 < e < 3 for e in ev)                  # Herglotz: phi is positive-definite
assert abs(det - 0.75 ** 7) < 1e-12 and abs(math.prod(ev) - det) < 1e-12  # elimination against eigenvalues
assert abs(evf[0] - (1 + 2 * math.cos(8 * PI / 9))) < 1e-9 and sq == -6  # the flat top fails
assert abs(sup * sup - 5) < 1e-12 and r8 < g8 < 5 and r32 < g32 < 5 and 5 - g32 < 0.05  # C* size of f is sqrt 5
assert max(abs(x - y) for x, y in zip(c12, d12)) < 1e-9 and hom < 1e-12 and abs(nv - 5) < 1e-9
assert len(classes) == 3 and len(comm) == 3 and kmax == 314
assert sum(abs(v) for v in ff.values()) == 5 and abs(r32 - 3 - 2 * math.cos(PI / 17)) < 1e-9  # regular road, closed form
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Z, phi(n) = (1/2)^|n|, density w(t) = (3/4)/(5/4 - cos t)
phi(0..4): 1.000000 0.500000 0.250000 0.125000 0.062500
trapezoid, 64 points: 1.000000 0.500000 0.250000 0.125000 0.062500
largest gap, real and imaginary parts, below 1e-12: yes
w at 0 and at pi: 3.000000 and 0.333333
chart, w every 30 degrees: 3.000000, 1.953254, 1.000000, 0.600000, 0.428571, 0.354438, 0.333333, 0.354438, 0.428571, 0.600000, 1.000000, 1.953254, 3.000000
Toeplitz [phi(j - k)], size 8, eigenvalues: 0.344063 0.378812 0.446414 0.566078 0.776240 1.147534 1.769220 2.571639
elimination pivots: 1.000000 then 0.750000 seven times; determinant 0.133484
product of the eigenvalues 0.133484; (3/4)^7 = 0.133484
flat top, size 8: smallest eigenvalue -0.879385; 1 + 2 cos(8 pi/9) = -0.879385
flat top: squared length of (1, -1, 1, ..., -1) = -6.000000; density 1 + 2 cos t at pi = -1.000000
rotation by s = 0.01: |lambda(s)e_1 - e_1| = 0.010000; worst k up to 1000 is 314, gap 1.999999
f = d0 + d1 - d2: L1 size 3; f*f = {-2: -1, -1: 0, 0: 3, 1: 0, 2: -1}, L1 size 5
largest |f^(t)| over 3600 angles 2.236068, squared 5.000000; at t = pi/2: 2.236068
|pi(f)|^2 in the GNS space of phi, 8 and 32 vectors: 4.645544, 4.966730
|pi(f)|^2 in the regular representation, 8 and 32: 4.618034, 4.965946; 3 + 2 cos(pi/17) = 4.965946
Z/12: wrapped phi(0..3): 1.000488 0.500611 0.251038 0.126984
circulant eigenvalues, each twice but the ends: 0.333333 0.354438 0.428571 0.600000 1.000000 1.953254 3.000000
same as w at the 12 hour angles: yes
each of the 12 characters turns convolution into a product, gap below 1e-12: yes
convolution by f on Z/12: largest stretch 2.236068; largest |character reading| 2.236068
S3: 6 members, commutators 3, so 2 characters; 3 classes; 1 + 1 + 2*2 = 6; commutative: no
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Unitary representations and group C*-algebras -- the same check as the
// Python, in Rust.  No crates.  The group is Z, with phi(n) = (1/2)^|n| and its
// density w(t) = (3/4)/(5/4 - cos t) on the circle; then the clock Z/12, and S3
// as a group that is not abelian.  Every eigenvalue comes from the Jacobi
// solver written out below.  Complex numbers are a two-field struct.
use std::f64::consts::PI;

#[derive(Clone, Copy)]
struct C { re: f64, im: f64 }
impl C {
    fn add(self, o: C) -> C { C { re: self.re + o.re, im: self.im + o.im } }
    fn sub(self, o: C) -> C { C { re: self.re - o.re, im: self.im - o.im } }
    fn mul(self, o: C) -> C { C { re: self.re * o.re - self.im * o.im, im: self.re * o.im + self.im * o.re } }
    fn abs(self) -> f64 { (self.re * self.re + self.im * self.im).sqrt() }
}

fn phi(n: i64) -> f64 { 0.5f64.powi(n.abs() as i32) }      // the positive-definite function on Z
fn flat(n: i64) -> f64 { if n.abs() <= 1 { 1.0 } else { 0.0 } }  // a candidate that fails
fn w(t: f64) -> f64 { 0.75 / (1.25 - t.cos()) }              // density against dt / (2 pi)

fn jacobi(m: &Vec<Vec<f64>>) -> Vec<f64> {                   // eigenvalues of a real symmetric matrix
    let mut a = m.clone(); let n = a.len();
    for _ in 0..60 {
        let mut off = 0.0;
        for i in 0..n { for j in 0..n { if i != j { off += a[i][j] * a[i][j] } } }
        if off < 1e-26 { break }
        for p in 0..n - 1 { for q in p + 1..n {
            let th = 0.5 * (2.0 * a[p][q]).atan2(a[q][q] - a[p][p]);
            let (c, s) = (th.cos(), th.sin());
            for k in 0..n { let (x, y) = (a[k][p], a[k][q]); a[k][p] = c * x - s * y; a[k][q] = s * x + c * y; }
            for k in 0..n { let (x, y) = (a[p][k], a[q][k]); a[p][k] = c * x - s * y; a[q][k] = s * x + c * y; }
        } }
    }
    let mut e: Vec<f64> = (0..n).map(|i| a[i][i]).collect();
    e.sort_by(|x, y| x.partial_cmp(y).unwrap());
    e
}

fn toeplitz(g: &dyn Fn(i64) -> f64, n: usize) -> Vec<Vec<f64>> {
    (0..n).map(|j| (0..n).map(|k| g(k as i64 - j as i64)).collect()).collect()
}

fn pivots(m: &Vec<Vec<f64>>) -> Vec<f64> {                   // Gaussian elimination, no pivoting
    let mut a = m.clone(); let n = a.len(); let mut out = vec![];
    for i in 0..n {
        out.push(a[i][i]);
        for r in i + 1..n { let f = a[r][i] / a[i][i]; for c in i..n { a[r][c] -= f * a[i][c] } }
    }
    out
}

fn coeff(n: i64, m: usize) -> (f64, f64) {                   // trapezoid rule for e^{int} w(t) dt/2pi
    let (mut re, mut im) = (0.0, 0.0);
    for j in 0..m {
        let t = 2.0 * PI * j as f64 / m as f64;
        let a = 2.0 * PI * (j as i64 * n) as f64 / m as f64;
        re += w(t) * a.cos(); im += w(t) * a.sin();
    }
    (re / m as f64, im / m as f64)
}

fn gns_norm_sq(n: usize) -> f64 {                            // largest <pi(f)c, pi(f)c> / <c, c>
    let t = toeplitz(&phi, n);
    let a = toeplitz(&|m| 3.0 * phi(m) - phi(m - 2) - phi(m + 2), n);
    let mut low = vec![vec![0.0; n]; n];                     // Cholesky: t = low low^T
    for i in 0..n { for j in 0..=i {
        let s = t[i][j] - (0..j).map(|k| low[i][k] * low[j][k]).sum::<f64>();
        low[i][j] = if i == j { s.sqrt() } else { s / low[j][j] };
    } }
    let solve = |b: Vec<f64>| -> Vec<f64> {                  // low x = b, forward substitution
        let mut x: Vec<f64> = vec![];
        for i in 0..n { let s: f64 = (0..i).map(|k| low[i][k] * x[k]).sum(); x.push((b[i] - s) / low[i][i]); }
        x
    };
    let x: Vec<Vec<f64>> = (0..n).map(|c| solve((0..n).map(|r| a[r][c]).collect())).collect();
    let m: Vec<Vec<f64>> = (0..n).map(|r| solve((0..n).map(|c| x[c][r]).collect())).collect();
    *jacobi(&m).last().unwrap()
}

fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn join(v: &[f64], sep: &str) -> String { v.iter().map(|x| format!("{:.6}", x)).collect::<Vec<_>>().join(sep) }

fn main() {
    println!("Z, phi(n) = (1/2)^|n|, density w(t) = (3/4)/(5/4 - cos t)");
    println!("phi(0..4): {}", join(&(0..5).map(phi).collect::<Vec<_>>(), " "));
    let q: Vec<(f64, f64)> = (0..5).map(|n| coeff(n, 64)).collect();
    println!("trapezoid, 64 points: {}", join(&q.iter().map(|x| x.0).collect::<Vec<_>>(), " "));
    let err = q.iter().enumerate().map(|(n, &(r, i))| (r - phi(n as i64)).abs().max(i.abs())).fold(0.0, f64::max);
    println!("largest gap, real and imaginary parts, below 1e-12: {}", yn(err < 1e-12));
    println!("w at 0 and at pi: {:.6} and {:.6}", w(0.0), w(PI));
    println!("chart, w every 30 degrees: {}", join(&(0..13).map(|d| w(PI * (30 * d) as f64 / 180.0)).collect::<Vec<_>>(), ", "));
    let ev = jacobi(&toeplitz(&phi, 8));
    println!("Toeplitz [phi(j - k)], size 8, eigenvalues: {}", join(&ev, " "));
    let pv = pivots(&toeplitz(&phi, 8)); let det: f64 = pv.iter().product();
    println!("elimination pivots: {:.6} then {:.6} seven times; determinant {:.6}", pv[0], pv[1], det);
    let pe: f64 = ev.iter().product();
    println!("product of the eigenvalues {:.6}; (3/4)^7 = {:.6}", pe, 0.75f64.powi(7));
    let evf = jacobi(&toeplitz(&flat, 8));
    let mut sq = 0.0;
    for j in 0..8i64 { for k in 0..8i64 { sq += (-1f64).powi(j as i32) * (-1f64).powi(k as i32) * flat(k - j) } }
    println!("flat top, size 8: smallest eigenvalue {:.6}; 1 + 2 cos(8 pi/9) = {:.6}", evf[0], 1.0 + 2.0 * (8.0 * PI / 9.0).cos());
    println!("flat top: squared length of (1, -1, 1, ..., -1) = {:.6}; density 1 + 2 cos t at pi = {:.6}", sq, 1.0 + 2.0 * PI.cos());
    let s = 0.01; let gaps: Vec<f64> = (1..1001).map(|k| 2.0 * (k as f64 * s / 2.0).sin().abs()).collect();
    let mut kmax = 1; for k in 1..=1000 { if gaps[k - 1] > gaps[kmax - 1] { kmax = k } }
    println!("rotation by s = {}: |lambda(s)e_1 - e_1| = {:.6}; worst k up to 1000 is {}, gap {:.6}", s, gaps[0], kmax, gaps[kmax - 1]);
    let f: [(i64, i64); 3] = [(0, 1), (1, 1), (2, -1)];
    let mut ff = [0i64; 5];                                  // f* convolved with f, lags -2..2
    for &(a, x) in &f { for &(b, y) in &f { ff[(b - a + 2) as usize] += x * y } }
    let ffs: Vec<String> = (0..5).map(|i| format!("{}: {}", i as i64 - 2, ff[i])).collect();
    println!("f = d0 + d1 - d2: L1 size {}; f*f = {{{}}}, L1 size {}", f.iter().map(|p| p.1.abs()).sum::<i64>(), ffs.join(", "), ff.iter().map(|v| v.abs()).sum::<i64>());
    let fhat = |t: f64| C { re: f.iter().map(|&(n, v)| v as f64 * (n as f64 * t).cos()).sum(), im: f.iter().map(|&(n, v)| v as f64 * (n as f64 * t).sin()).sum() };
    let sup = (0..3600).map(|j| fhat(2.0 * PI * j as f64 / 3600.0).abs()).fold(0.0, f64::max);
    println!("largest |f^(t)| over 3600 angles {:.6}, squared {:.6}; at t = pi/2: {:.6}", sup, sup * sup, fhat(PI / 2.0).abs());
    let (g8, g32) = (gns_norm_sq(8), gns_norm_sq(32));
    let ffg = |m: i64| if m.abs() <= 2 { ff[(m + 2) as usize] as f64 } else { 0.0 };
    let (r8, r32) = (*jacobi(&toeplitz(&ffg, 8)).last().unwrap(), *jacobi(&toeplitz(&ffg, 32)).last().unwrap());
    println!("|pi(f)|^2 in the GNS space of phi, 8 and 32 vectors: {:.6}, {:.6}", g8, g32);
    println!("|pi(f)|^2 in the regular representation, 8 and 32: {:.6}, {:.6}; 3 + 2 cos(pi/17) = {:.6}", r8, r32, 3.0 + 2.0 * (PI / 17.0).cos());
    const N: usize = 12;
    let p12: Vec<f64> = (0..N).map(|n| (0.5f64.powi(n as i32) + 0.5f64.powi((N - n) as i32)) / (1.0 - 0.5f64.powi(N as i32))).collect();
    let c12 = jacobi(&(0..N).map(|j| (0..N).map(|k| p12[(k + N - j) % N]).collect()).collect());
    let mut d12: Vec<f64> = (0..N).map(|j| w(2.0 * PI * j as f64 / N as f64)).collect();
    d12.sort_by(|x, y| x.partial_cmp(y).unwrap());
    println!("Z/12: wrapped phi(0..3): {}", join(&p12[0..4], " "));
    let shown: Vec<f64> = (0..N).step_by(2).map(|i| c12[i]).chain([c12[N - 1]]).collect();
    println!("circulant eigenvalues, each twice but the ends: {}", join(&shown, " "));
    let gap12 = c12.iter().zip(&d12).map(|(x, y)| (x - y).abs()).fold(0.0, f64::max);
    println!("same as w at the 12 hour angles: {}", yn(gap12 < 1e-9));
    let f12: Vec<f64> = (0..N).map(|i| [1.0, 1.0, -1.0].get(i).copied().unwrap_or(0.0)).collect();
    let conv = |u: &Vec<f64>, v: &Vec<f64>| -> Vec<f64> { (0..N).map(|x| (0..N).map(|y| u[y] * v[(x + N - y) % N]).sum()).collect() };
    let read = |u: &Vec<f64>, j: usize| -> C {
        (0..N).fold(C { re: 0.0, im: 0.0 }, |acc, x| { let a = 2.0 * PI * (j * x) as f64 / N as f64; acc.add(C { re: u[x] * a.cos(), im: u[x] * a.sin() }) })
    };
    let hom = (0..N).map(|j| read(&conv(&f12, &p12), j).sub(read(&f12, j).mul(read(&p12, j))).abs()).fold(0.0, f64::max);
    println!("each of the 12 characters turns convolution into a product, gap below 1e-12: {}", yn(hom < 1e-12));
    let mut v: Vec<f64> = (0..N).map(|i| 1.0 + (i % 5) as f64).collect(); let mut nv = 0.0;
    for _ in 0..300 {
        let u = conv(&f12, &v);
        let u: Vec<f64> = (0..N).map(|x| (0..N).map(|y| f12[(y + N - x) % N] * u[y]).sum()).collect();
        nv = u.iter().map(|x| x * x).sum::<f64>().sqrt(); v = u.iter().map(|x| x / nv).collect();
    }
    let best = (0..N).map(|j| read(&f12, j).abs()).fold(0.0, f64::max);
    println!("convolution by f on Z/12: largest stretch {:.6}; largest |character reading| {:.6}", nv.sqrt(), best);
    let s3: Vec<[usize; 3]> = vec![[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let mul = |a: [usize; 3], b: [usize; 3]| [a[b[0]], a[b[1]], a[b[2]]];
    let inv = |a: [usize; 3]| { let mut r = [0; 3]; for i in 0..3 { r[a[i]] = i } r };
    let mut comm: Vec<[usize; 3]> = vec![]; let mut classes: Vec<Vec<[usize; 3]>> = vec![];
    for &a in &s3 { for &b in &s3 { let c = mul(mul(a, b), mul(inv(a), inv(b))); if !comm.contains(&c) { comm.push(c) } } }
    for &a in &s3 {
        let mut cl: Vec<[usize; 3]> = s3.iter().map(|&g| mul(mul(g, a), inv(g))).collect(); cl.sort(); cl.dedup();
        if !classes.contains(&cl) { classes.push(cl) }
    }
    let commutes = s3.iter().all(|&a| s3.iter().all(|&b| mul(a, b) == mul(b, a)));
    println!("S3: {} members, commutators {}, so {} characters; {} classes; 1 + 1 + 2*2 = 6; commutative: {}", s3.len(), comm.len(), s3.len() / comm.len(), classes.len(), yn(commutes));
    assert!(err < 1e-12 && ev.iter().all(|&e| 1.0 / 3.0 < e && e < 3.0));        // Herglotz: phi is positive-definite
    assert!((det - 0.75f64.powi(7)).abs() < 1e-12 && (pe - det).abs() < 1e-12);  // elimination against eigenvalues
    assert!((evf[0] - (1.0 + 2.0 * (8.0 * PI / 9.0).cos())).abs() < 1e-9 && sq == -6.0); // the flat top fails
    assert!((sup * sup - 5.0).abs() < 1e-12 && r8 < g8 && g8 < 5.0 && r32 < g32 && g32 < 5.0 && 5.0 - g32 < 0.05);
    assert!(gap12 < 1e-9 && hom < 1e-12 && (nv - 5.0).abs() < 1e-9);
    assert!(classes.len() == 3 && comm.len() == 3 && kmax == 314);
    assert!(ff.iter().map(|v| v.abs()).sum::<i64>() == 5 && (r32 - 3.0 - 2.0 * (PI / 17.0).cos()).abs() < 1e-9); // regular road, closed form
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Z, phi(n) = (1/2)^|n|, density w(t) = (3/4)/(5/4 - cos t)
phi(0..4): 1.000000 0.500000 0.250000 0.125000 0.062500
trapezoid, 64 points: 1.000000 0.500000 0.250000 0.125000 0.062500
largest gap, real and imaginary parts, below 1e-12: yes
w at 0 and at pi: 3.000000 and 0.333333
chart, w every 30 degrees: 3.000000, 1.953254, 1.000000, 0.600000, 0.428571, 0.354438, 0.333333, 0.354438, 0.428571, 0.600000, 1.000000, 1.953254, 3.000000
Toeplitz [phi(j - k)], size 8, eigenvalues: 0.344063 0.378812 0.446414 0.566078 0.776240 1.147534 1.769220 2.571639
elimination pivots: 1.000000 then 0.750000 seven times; determinant 0.133484
product of the eigenvalues 0.133484; (3/4)^7 = 0.133484
flat top, size 8: smallest eigenvalue -0.879385; 1 + 2 cos(8 pi/9) = -0.879385
flat top: squared length of (1, -1, 1, ..., -1) = -6.000000; density 1 + 2 cos t at pi = -1.000000
rotation by s = 0.01: |lambda(s)e_1 - e_1| = 0.010000; worst k up to 1000 is 314, gap 1.999999
f = d0 + d1 - d2: L1 size 3; f*f = {-2: -1, -1: 0, 0: 3, 1: 0, 2: -1}, L1 size 5
largest |f^(t)| over 3600 angles 2.236068, squared 5.000000; at t = pi/2: 2.236068
|pi(f)|^2 in the GNS space of phi, 8 and 32 vectors: 4.645544, 4.966730
|pi(f)|^2 in the regular representation, 8 and 32: 4.618034, 4.965946; 3 + 2 cos(pi/17) = 4.965946
Z/12: wrapped phi(0..3): 1.000488 0.500611 0.251038 0.126984
circulant eigenvalues, each twice but the ends: 0.333333 0.354438 0.428571 0.600000 1.000000 1.953254 3.000000
same as w at the 12 hour angles: yes
each of the 12 characters turns convolution into a product, gap below 1e-12: yes
convolution by f on Z/12: largest stretch 2.236068; largest |character reading| 2.236068
S3: 6 members, commutators 3, so 2 characters; 3 classes; 1 + 1 + 2*2 = 6; commutative: no
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves GNS for every locally compact group, Herglotz's formula for the station, and functions on the dual for every finite abelian group.

- Take a continuous positive-definite function $`\varphi`$ on a locally compact group, with $`\varphi(e) = 1`$. Then a strongly continuous unitary representation $`\pi`$ has a cyclic unit vector $`\Omega`$ with $`\varphi(g) = \langle \Omega, \pi(g)\Omega\rangle`$ for every $`g`$.
- Take any whole number $`n`$. Then $`(1/2)^{\lvert n\rvert} = \int_{-\pi}^{\pi} e^{in\theta} w(\theta) d\theta/2\pi`$, the station's wave sum.
- Take any angle $`\theta`$. Then $`w(\theta) > 0`$, so the spectrum is never negative.
- Take a finite abelian group, such as the clock ℤ/12. Then reading a function by every character is one to one and onto the functions on the dual. It turns convolution into the pointwise product, and the star into the complex conjugate.
- Take the flat top on days 0 to 7 with the alternating weights. Then their squared length is −6, so the flat top is not positive-definite.
- Take the three-tap filter $`f = \delta_0 + \delta_1 - \delta_2`$. Then $`f^* * f = 3\delta_0 - \delta_2 - \delta_{-2}`$, with total weight 5, not $`3^2 = 9`$.
- Take S3, the shuffles of three objects. Then it has 6 members, and $`1 + 1 + 2 \times 2 = 6`$.

The eigenvalues, trapezoid sums, the rotation's 1.999999, the C\* size $`\sqrt5`$ and wrapped clock numbers are left to the Python and Rust checks.

```lean
-- Unitary representations of a locally compact group: every continuous positive-definite function with value 1 at the identity is the correlation of a cyclic unit vector in a strongly continuous unitary representation, the station's correlation (1/2)^|n| is the wave average of a never-negative spectrum, and the group algebra of a finite abelian group is the functions on its dual.
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Algebra.Star.Unitary
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.Complex.CauchyIntegral

open Filter Complex
open scoped Topology ComplexOrder InnerProductSpace

universe u

/-- The form `∑ⱼ ∑ₖ conj(a j) b k φ(j⁻¹ k)` on finitely supported functions on `G`. -/
noncomputable def gnsForm {G : Type u} [Group G] (φ : G → ℂ) (a b : G →₀ ℂ) : ℂ :=
  a.sum fun j x => b.sum fun k y => star x * y * φ (j⁻¹ * k)

/-- The two properties of `φ` that the GNS construction uses. -/
class GnsPosDef {G : Type u} [Group G] (φ : G → ℂ) : Prop where
  symm : ∀ g, φ g⁻¹ = star (φ g)
  nonneg : ∀ a : G →₀ ℂ, 0 ≤ (gnsForm φ a a).re

/-- The pre-Hilbert space: finitely supported functions on `G`, with the form from `φ`. -/
def GnsPre {G : Type u} (_φ : G → ℂ) : Type u := G →₀ ℂ

lemma gnsForm_add_left {G : Type u} [Group G] (φ : G → ℂ) (a b c : G →₀ ℂ) :
    gnsForm φ (a + b) c = gnsForm φ a c + gnsForm φ b c := by
  unfold gnsForm
  rw [Finsupp.sum_add_index']
  · intro i; simp
  · intro i x y; simp [Finsupp.sum, add_mul, Finset.sum_add_distrib]
#print axioms gnsForm_add_left

lemma gnsForm_smul_left {G : Type u} [Group G] (φ : G → ℂ) (a b : G →₀ ℂ) (r : ℂ) :
    gnsForm φ (r • a) b = starRingEnd ℂ r * gnsForm φ a b := by
  unfold gnsForm
  rw [Finsupp.sum_smul_index']
  · simp only [Finsupp.sum, Finset.mul_sum, smul_eq_mul, star_mul', starRingEnd_apply]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
    ring
  · intro i; simp
#print axioms gnsForm_smul_left

namespace GnsPre

variable {G : Type u} [Group G] (φ : G → ℂ)

noncomputable instance : AddCommGroup (GnsPre φ) := inferInstanceAs (AddCommGroup (G →₀ ℂ))
noncomputable instance : Module ℂ (GnsPre φ) := inferInstanceAs (Module ℂ (G →₀ ℂ))

noncomputable instance core [GnsPosDef φ] : PreInnerProductSpace.Core ℂ (GnsPre φ) where
  inner a b := gnsForm φ a b
  conj_inner_symm a b := by
    simp only [gnsForm, Finsupp.sum, map_sum, map_mul, starRingEnd_apply, star_star]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
    have h := GnsPosDef.symm (φ := φ) (k⁻¹ * j)
    rw [mul_inv_rev, inv_inv] at h
    rw [← h]; ring
  re_inner_nonneg a := GnsPosDef.nonneg a
  add_left a b c := gnsForm_add_left φ a b c
  smul_left a b r := gnsForm_smul_left φ a b r

noncomputable instance [GnsPosDef φ] : SeminormedAddCommGroup (GnsPre φ) :=
  @InnerProductSpace.Core.toSeminormedAddCommGroup ℂ (GnsPre φ) _ _ _ (core φ)

noncomputable instance [GnsPosDef φ] : InnerProductSpace ℂ (GnsPre φ) :=
  InnerProductSpace.ofCore (core φ)

lemma inner_def [GnsPosDef φ] (a b : GnsPre φ) : ⟪a, b⟫_ℂ = gnsForm φ a b := rfl
#print axioms inner_def



lemma gnsForm_shift_left (g : G) (a b : G →₀ ℂ) :
    gnsForm φ (Finsupp.mapDomain (g * ·) a) b
      = a.sum fun j x => b.sum fun k y => star x * y * φ ((g * j)⁻¹ * k) := by
  unfold gnsForm
  rw [Finsupp.sum_mapDomain_index_inj (mul_right_injective g)]
#print axioms gnsForm_shift_left

lemma gnsForm_shift_shift (g : G) (a b : G →₀ ℂ) :
    gnsForm φ (Finsupp.mapDomain (g * ·) a) (Finsupp.mapDomain (g * ·) b) = gnsForm φ a b := by
  rw [gnsForm_shift_left]
  unfold gnsForm
  congr 1
  funext j x
  rw [Finsupp.sum_mapDomain_index_inj (mul_right_injective g)]
  simp [mul_inv_rev, mul_assoc]
#print axioms gnsForm_shift_shift

lemma mapDomain_mul_mul (g h : G) (a : G →₀ ℂ) :
    Finsupp.mapDomain (fun x => g * h * x) a
      = Finsupp.mapDomain (fun x => g * x) (Finsupp.mapDomain (fun x => h * x) a) := by
  rw [← Finsupp.mapDomain_comp]
  congr 1
  funext x
  simp [mul_assoc]
#print axioms mapDomain_mul_mul

lemma gnsForm_single (j k : G) :
    gnsForm φ (Finsupp.single j 1) (Finsupp.single k 1) = φ (j⁻¹ * k) := by
  simp [gnsForm, Finsupp.sum_single_index]
#print axioms gnsForm_single

/-- Left translation by `g`. -/
noncomputable def shift (g : G) : GnsPre φ →ₗ[ℂ] GnsPre φ := Finsupp.lmapDomain ℂ ℂ (g * ·)

lemma shift_apply (g : G) (a : GnsPre φ) :
    shift φ g a = (Finsupp.mapDomain (g * ·) (a : G →₀ ℂ) : G →₀ ℂ) := rfl
#print axioms shift_apply

/-- The point mass at `g`. -/
noncomputable def delta (g : G) : GnsPre φ := (Finsupp.single g (1 : ℂ) : G →₀ ℂ)

lemma shift_delta (g h : G) : shift φ g (delta φ h) = delta φ (g * h) := by
  change Finsupp.mapDomain (g * ·) (Finsupp.single h (1 : ℂ)) = Finsupp.single (g * h) (1 : ℂ)
  exact Finsupp.mapDomain_single
#print axioms shift_delta

lemma shift_mul (g h : G) (a : GnsPre φ) : shift φ (g * h) a = shift φ g (shift φ h a) := by
  exact mapDomain_mul_mul g h a
#print axioms shift_mul

lemma shift_one (a : GnsPre φ) : shift φ 1 a = a := by
  change (Finsupp.mapDomain (fun x => 1 * x) a : G →₀ ℂ) = a
  simp only [one_mul]
  exact Finsupp.mapDomain_id
#print axioms shift_one

variable [GnsPosDef φ]

lemma norm_shift (g : G) (a : GnsPre φ) : ‖shift φ g a‖ = ‖a‖ := by
  rw [norm_eq_sqrt_re_inner (𝕜 := ℂ), norm_eq_sqrt_re_inner (𝕜 := ℂ), inner_def, inner_def,
    shift_apply]
  exact congrArg (fun z : ℂ => √(RCLike.re z)) (gnsForm_shift_shift φ g (a : G →₀ ℂ) a)
#print axioms norm_shift

lemma shift_uc (g : G) : UniformContinuous (shift φ g) :=
  (AddMonoidHomClass.isometry_of_norm _ (norm_shift φ g)).uniformContinuous
#print axioms shift_uc

open UniformSpace in
/-- Left translation by `g`, extended to the completion. -/
noncomputable def ushift (g : G) : Completion (GnsPre φ) →ₗᵢ[ℂ] Completion (GnsPre φ) where
  toFun := Completion.map (shift φ g)
  map_add' x y := by
    have hc : Continuous (Completion.map (shift φ g)) := Completion.continuous_map
    refine Completion.induction_on₂ x y ?_ fun a b => ?_
    · exact isClosed_eq (by fun_prop) (by fun_prop)
    · rw [← Completion.coe_add, Completion.map_coe (shift_uc φ g),
        Completion.map_coe (shift_uc φ g), Completion.map_coe (shift_uc φ g), map_add,
        Completion.coe_add]
  map_smul' c x := by
    have hc : Continuous (Completion.map (shift φ g)) := Completion.continuous_map
    have h1 : Continuous fun x : Completion (GnsPre φ) => c • x := continuous_const_smul c
    refine Completion.induction_on x ?_ fun a => ?_
    · exact isClosed_eq (hc.comp h1) (h1.comp hc)
    · rw [← Completion.coe_smul, Completion.map_coe (shift_uc φ g),
        Completion.map_coe (shift_uc φ g), map_smul, Completion.coe_smul]
      rfl
  norm_map' x := by
    refine Completion.induction_on x ?_ fun a => ?_
    · exact isClosed_eq (continuous_norm.comp Completion.continuous_map) continuous_norm
    · change ‖Completion.map (shift φ g) (a : Completion (GnsPre φ))‖ = _
      rw [Completion.map_coe (shift_uc φ g), Completion.norm_coe, Completion.norm_coe, norm_shift]

open UniformSpace in
lemma ushift_coe (g : G) (a : GnsPre φ) :
    ushift φ g (a : Completion (GnsPre φ)) = (shift φ g a : Completion (GnsPre φ)) :=
  Completion.map_coe (shift_uc φ g) a
#print axioms ushift_coe

open UniformSpace in
lemma ushift_mul (g h : G) (x : Completion (GnsPre φ)) :
    ushift φ (g * h) x = ushift φ g (ushift φ h x) := by
  refine Completion.induction_on x ?_ fun a => ?_
  · exact isClosed_eq (ushift φ (g * h)).continuous
      ((ushift φ g).continuous.comp (ushift φ h).continuous)
  · rw [ushift_coe, ushift_coe, ushift_coe, shift_mul]
#print axioms ushift_mul

open UniformSpace in
lemma ushift_one (x : Completion (GnsPre φ)) : ushift φ 1 x = x := by
  refine Completion.induction_on x ?_ fun a => ?_
  · exact isClosed_eq (ushift φ 1).continuous continuous_id
  · rw [ushift_coe, shift_one]
#print axioms ushift_one

open UniformSpace in
/-- The unitary representation on the completion. -/
noncomputable def piRep : G →* unitary (Completion (GnsPre φ) →L[ℂ] Completion (GnsPre φ)) where
  toFun g := Unitary.linearIsometryEquiv.symm
    (LinearIsometryEquiv.ofSurjective (ushift φ g)
      (fun x => ⟨ushift φ g⁻¹ x, by rw [← ushift_mul, mul_inv_cancel, ushift_one]⟩))
  map_one' := by
    refine Subtype.ext (ContinuousLinearMap.ext fun x => ?_)
    exact ushift_one φ x
  map_mul' g h := by
    refine Subtype.ext (ContinuousLinearMap.ext fun x => ?_)
    exact ushift_mul φ g h x

open UniformSpace in
lemma piRep_apply (g : G) (x : Completion (GnsPre φ)) :
    ((piRep φ g : unitary (Completion (GnsPre φ) →L[ℂ] Completion (GnsPre φ))) :
      Completion (GnsPre φ) →L[ℂ] Completion (GnsPre φ)) x = ushift φ g x := rfl
#print axioms piRep_apply

omit [GnsPosDef φ] in
lemma tendsto_shift_aux [TopologicalSpace G] [IsTopologicalGroup G] (hcont : Continuous φ)
    (a : G →₀ ℂ) :
    Continuous fun g : G => a.sum fun j x => a.sum fun k y => star x * y * φ ((g * j)⁻¹ * k) := by
  unfold Finsupp.sum
  fun_prop
#print axioms tendsto_shift_aux

lemma tendsto_shift [TopologicalSpace G] [IsTopologicalGroup G] (hcont : Continuous φ)
    (a : GnsPre φ) : Tendsto (fun g => shift φ g a) (𝓝 1) (𝓝 a) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have hsq : ∀ g, ‖shift φ g a - a‖ ^ 2
      = 2 * ‖a‖ ^ 2 - 2 * RCLike.re (gnsForm φ (shift φ g a) a) := by
    intro g
    rw [norm_sub_sq (𝕜 := ℂ), norm_shift, inner_def]
    ring
  have hcont' : Continuous fun g => gnsForm φ (shift φ g a) a := by
    have := tendsto_shift_aux φ hcont (a : G →₀ ℂ)
    refine this.congr fun g => ?_
    exact (gnsForm_shift_left φ g a a).symm
  have h1 : Tendsto (fun g => RCLike.re (gnsForm φ (shift φ g a) a)) (𝓝 1) (𝓝 (‖a‖ ^ 2)) := by
    have := ((RCLike.continuous_re (K := ℂ)).comp hcont').tendsto 1
    rw [Function.comp_apply, shift_one, ← inner_def, ← norm_sq_eq_re_inner (𝕜 := ℂ)] at this
    exact this
  have h2 : Tendsto (fun g => ‖shift φ g a - a‖ ^ 2) (𝓝 1) (𝓝 0) := by
    simp_rw [hsq]
    have := (tendsto_const_nhds (x := 2 * ‖a‖ ^ 2)).sub (h1.const_mul 2)
    simpa using this
  have h3 := h2.sqrt
  simpa [Real.sqrt_sq (norm_nonneg _)] using h3
#print axioms tendsto_shift

end GnsPre

lemma station_pointwise (m : ℕ) (θ : ℝ) :
    Complex.exp ((m : ℂ) * θ * I) * ((3 / 4 : ℝ) / (5 / 4 - Real.cos θ) : ℝ) / (2 * Real.pi)
      = (2 * Real.pi * I)⁻¹ *
        ((fun z : ℂ => z * I * ((z - 1 / 2)⁻¹ * (z ^ m * (3 / 4) / (1 - z / 2))))
          (circleMap 0 1 θ)) := by
  have hcos : 0 < 5 / 4 - Real.cos θ := by linarith [Real.cos_le_one θ]
  set z := Complex.exp (θ * I) with hzdef
  have hc : circleMap 0 1 θ = z := by simp [circleMap_zero, hzdef]
  have hz : z ≠ 0 := Complex.exp_ne_zero _
  have hnorm : ‖z‖ = 1 := by rw [hzdef, Complex.norm_exp_ofReal_mul_I]
  have hcosz : Complex.cos (θ : ℂ) = (z + z⁻¹) / 2 := by
    rw [Complex.cos, hzdef, ← Complex.exp_neg]; ring_nf
  have hexp : Complex.exp ((m : ℂ) * θ * I) = z ^ m := by
    rw [hzdef, ← Complex.exp_nat_mul]; ring_nf
  have h1 : z - 1 / 2 ≠ 0 := by
    intro h
    have : z = 1 / 2 := by linear_combination h
    rw [this] at hnorm; norm_num at hnorm
  have h2 : 1 - z / 2 ≠ 0 := by
    intro h
    have : z = 2 := by linear_combination -2 * h
    rw [this] at hnorm; norm_num at hnorm
  have key : (5 / 4 : ℂ) - (z + z⁻¹) / 2 = (z - 1 / 2) * (1 - z / 2) / z := by
    field_simp; ring
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [hc]
  push_cast
  rw [hexp, hcosz, key]
  field_simp
#print axioms station_pointwise

lemma station_nat (m : ℕ) :
    ∫ θ in (-Real.pi)..Real.pi,
        Complex.exp ((m : ℂ) * θ * I) * ((3 / 4 : ℝ) / (5 / 4 - Real.cos θ) : ℝ) / (2 * Real.pi)
      = (1 / 2 : ℂ) ^ m := by
  set g : ℂ → ℂ := fun z : ℂ => z * I * ((z - 1 / 2)⁻¹ * (z ^ m * (3 / 4) / (1 - z / 2)))
    with hg
  simp_rw [station_pointwise m]
  rw [intervalIntegral.integral_const_mul]
  have hper : Function.Periodic (fun θ => g (circleMap 0 1 θ)) (2 * Real.pi) :=
    (periodic_circleMap 0 1).comp g
  have hshift := hper.intervalIntegral_add_eq (-Real.pi) 0
  rw [show -Real.pi + 2 * Real.pi = Real.pi by ring, zero_add] at hshift
  rw [hshift]
  have hcirc : (∫ θ in (0:ℝ)..2 * Real.pi, g (circleMap 0 1 θ))
      = ∮ z in C(0, 1), (z - 1 / 2)⁻¹ • (z ^ m * (3 / 4) / (1 - z / 2)) := by
    rw [circleIntegral]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    simp only [hg, deriv_circleMap, smul_eq_mul, circleMap_zero]
  rw [hcirc]
  have hd : DifferentiableOn ℂ (fun z : ℂ => z ^ m * (3 / 4) / (1 - z / 2))
      (Metric.closedBall 0 1) := by
    refine DifferentiableOn.div (by fun_prop) (by fun_prop) fun z hz => ?_
    intro h
    have : z = 2 := by linear_combination -2 * h
    rw [this, Metric.mem_closedBall] at hz; norm_num at hz
  have hw : (1 / 2 : ℂ) ∈ Metric.ball (0 : ℂ) 1 := by
    rw [Metric.mem_ball, dist_zero_right]; norm_num
  rw [hd.circleIntegral_sub_inv_smul hw, smul_eq_mul]
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  field_simp
  norm_num
#print axioms station_nat

/-- **GNS for groups.** Let `G` be a locally compact group and `φ` a continuous function on `G`
that is positive-definite (every correlation table `∑ⱼ ∑ₖ c̄ⱼ cₖ φ(gⱼ⁻¹ gₖ)` is a nonnegative
real number) with `φ(e) = 1`. Then there is a complex Hilbert space `H`, a unitary
representation `π` of `G` on `H` that is strongly continuous (each single vector `π(g) v`
tends to `v` as `g` tends to `e`), and a unit vector `Ω` with `φ(g) = ⟨Ω, π(g) Ω⟩` for every
`g`, whose moved copies `π(g) Ω` span a dense subspace (`Ω` is cyclic). -/
theorem positive_definite_function_is_correlation_of_cyclic_vector
    {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    (φ : G → ℂ) (hcont : Continuous φ)
    (hpos : ∀ (m : ℕ) (g : Fin m → G) (c : Fin m → ℂ),
      0 ≤ ∑ j, ∑ k, star (c j) * c k * φ ((g j)⁻¹ * g k))
    (hone : φ 1 = 1) :
    ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H)
      (π : G →* unitary (H →L[ℂ] H)) (Ω : H),
      (∀ v : H, Tendsto (fun g => (π g : H →L[ℂ] H) v) (𝓝 1) (𝓝 v)) ∧
      ‖Ω‖ = 1 ∧
      (∀ g : G, φ g = ⟪Ω, (π g : H →L[ℂ] H) Ω⟫_ℂ) ∧
      Dense (Submodule.span ℂ (Set.range fun g : G => (π g : H →L[ℂ] H) Ω) : Set H) := by
  classical
  have hsymm : ∀ g, φ g⁻¹ = star (φ g) := by
    intro g
    have h1 := Complex.le_def.1 (hpos 2 ![1, g] ![1, 1])
    have h2 := Complex.le_def.1 (hpos 2 ![1, g] ![1, I])
    simp [Fin.sum_univ_two, hone] at h1 h2
    apply Complex.ext <;> simp <;> linarith
  have hnn : ∀ a : G →₀ ℂ, 0 ≤ (gnsForm φ a a).re := by
    intro a
    let e := a.support.equivFin
    have h := hpos a.support.card (fun i => (e.symm i : G)) (fun i => a (e.symm i))
    have heq : (∑ j : Fin a.support.card, ∑ k : Fin a.support.card,
        star (a (e.symm j)) * a (e.symm k) * φ ((e.symm j : G)⁻¹ * e.symm k))
        = gnsForm φ a a := by
      unfold gnsForm Finsupp.sum
      dsimp only
      rw [← Finset.sum_coe_sort a.support, ← e.symm.sum_comp]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← Finset.sum_coe_sort a.support, ← e.symm.sum_comp]
    rw [← heq]
    exact (Complex.le_def.1 h).1
  have : GnsPosDef φ := ⟨hsymm, hnn⟩
  let H := UniformSpace.Completion (GnsPre φ)
  let Ω : H := (GnsPre.delta φ 1 : H)
  refine ⟨H, inferInstance, inferInstance, inferInstance, GnsPre.piRep φ, Ω, ?_, ?_, ?_, ?_⟩
  · -- strong continuity
    intro v
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨a, ha⟩ := UniformSpace.Completion.denseRange_coe.exists_dist_lt v
      (by positivity : (0 : ℝ) < ε / 3)
    have hA : Tendsto (fun g => ((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) (a : H))
        (𝓝 1) (𝓝 (a : H)) := by
      simp only [GnsPre.piRep_apply, GnsPre.ushift_coe]
      exact ((UniformSpace.Completion.continuous_coe _).tendsto _).comp
        (GnsPre.tendsto_shift φ hcont a)
    filter_upwards [Metric.tendsto_nhds.1 hA (ε / 3) (by positivity)] with g hg
    have e1 : dist (((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) v)
        (((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) (a : H)) = dist v (a : H) := by
      simp only [GnsPre.piRep_apply]
      exact (GnsPre.ushift φ g).dist_map v a
    have e2 := dist_triangle4 (((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) v)
      (((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) (a : H)) (a : H) v
    rw [dist_comm (a : H) v] at e2
    linarith
  · -- unit vector
    change ‖((GnsPre.delta φ 1 : GnsPre φ) : H)‖ = 1
    rw [UniformSpace.Completion.norm_coe, norm_eq_sqrt_re_inner (𝕜 := ℂ), GnsPre.inner_def]
    change √(RCLike.re (gnsForm φ (Finsupp.single 1 1) (Finsupp.single 1 1))) = 1
    rw [GnsPre.gnsForm_single]
    simp [hone]
  · -- correlation
    intro g
    change φ g = ⟪((GnsPre.delta φ 1 : GnsPre φ) : H),
      GnsPre.ushift φ g ((GnsPre.delta φ 1 : GnsPre φ) : H)⟫_ℂ
    rw [GnsPre.ushift_coe, UniformSpace.Completion.inner_coe, GnsPre.shift_delta,
      GnsPre.inner_def, mul_one]
    change φ g = gnsForm φ (Finsupp.single 1 1) (Finsupp.single g 1)
    rw [GnsPre.gnsForm_single, inv_one, one_mul]
  · -- cyclic
    set S := Submodule.span ℂ
      (Set.range fun g : G => ((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) Ω)
    have hdelta : ∀ g : G, ((GnsPre.delta φ g : GnsPre φ) : H) ∈ S := by
      intro g
      refine Submodule.subset_span ⟨g, ?_⟩
      change GnsPre.ushift φ g ((GnsPre.delta φ 1 : GnsPre φ) : H) = _
      rw [GnsPre.ushift_coe, GnsPre.shift_delta, mul_one]
    have hsub : Set.range (fun a : GnsPre φ => (a : H)) ⊆ (S : Set H) := by
      rintro _ ⟨a, rfl⟩
      refine Finsupp.induction_linear
        (motive := fun b : G →₀ ℂ => ((@id (GnsPre φ) b) : H) ∈ S) a ?_ ?_ ?_
      · exact (UniformSpace.Completion.coe_zero (α := GnsPre φ)) ▸ S.zero_mem
      · intro f h hf hh
        have := S.add_mem hf hh
        rw [← UniformSpace.Completion.coe_add] at this
        exact this
      · intro g c
        have e : (@id (GnsPre φ) (Finsupp.single g c)) = c • GnsPre.delta φ g := by
          change Finsupp.single g c = c • Finsupp.single g (1 : ℂ)
          rw [Finsupp.smul_single, smul_eq_mul, mul_one]
        change (((@id (GnsPre φ) (Finsupp.single g c)) : GnsPre φ) : H) ∈ S
        rw [e, UniformSpace.Completion.coe_smul]
        exact S.smul_mem c (hdelta g)
    exact UniformSpace.Completion.denseRange_coe.mono hsub

/-- **The station's correlation as a sum of waves (Herglotz).** For every whole number `n`,
`(1/2)^|n|` equals the average over `θ` in `[-π, π]` of the wave `e^{inθ}` weighted by the
spectrum `w(θ) = (3/4)/(5/4 - cos θ)` against `dθ/2π`, and that spectrum is never negative
(indeed positive everywhere). -/
theorem station_correlation_is_wave_average_of_positive_spectrum :
    (∀ n : ℤ, ((1 / 2 : ℂ) ^ n.natAbs) =
      ∫ θ in (-Real.pi)..Real.pi,
        Complex.exp (n * θ * I) * ((3 / 4 : ℝ) / (5 / 4 - Real.cos θ) : ℝ) / (2 * Real.pi)) ∧
    (∀ θ : ℝ, 0 < (3 / 4 : ℝ) / (5 / 4 - Real.cos θ)) := by
  refine ⟨fun n => ?_, fun θ => ?_⟩
  · rcases Int.natAbs_eq n with hn | hn
    · rw [← station_nat n.natAbs]
      refine intervalIntegral.integral_congr fun θ _ => ?_
      have hn' : (n : ℂ) = (n.natAbs : ℂ) := by
        simpa only [Int.cast_natCast] using congrArg (Int.cast : ℤ → ℂ) hn
      rw [hn']
    · rw [← station_nat n.natAbs]
      have := intervalIntegral.integral_comp_neg (a := -Real.pi) (b := Real.pi)
        (fun θ : ℝ => Complex.exp ((n.natAbs : ℂ) * θ * I) *
          ((3 / 4 : ℝ) / (5 / 4 - Real.cos θ) : ℝ) / (2 * Real.pi))
      simp only [neg_neg] at this
      rw [← this]
      refine intervalIntegral.integral_congr fun θ _ => ?_
      have hn' : (n : ℂ) = -(n.natAbs : ℂ) := by
        simpa only [Int.cast_neg, Int.cast_natCast] using congrArg (Int.cast : ℤ → ℂ) hn
      simp only [Real.cos_neg, hn']
      push_cast; ring_nf
  · have : 0 < 5 / 4 - Real.cos θ := by linarith [Real.cos_le_one θ]
    positivity

/-- **C\*(G) of a finite abelian group is the functions on its dual.** For a finite abelian
group `G` (such as the clock `ℤ/12`), reading a function `f` on `G` by every character,
`χ ↦ ∑_g f(g) χ(g)`, is one to one and onto the functions on the characters, turns
convolution `(f * h)(x) = ∑_y f(y) h(x - y)` into the pointwise product, and turns the star
`f*(x) = conj f(-x)` into the pointwise complex conjugate. -/
theorem finite_abelian_group_algebra_is_functions_on_dual
    {G : Type*} [AddCommGroup G] [Fintype G] :
    let F : (G → ℂ) → (AddChar G ℂ → ℂ) := fun f χ => ∑ g, f g * χ g
    Function.Bijective F ∧
    (∀ f h : G → ℂ, F (fun x => ∑ y, f y * h (x - y)) = F f * F h) ∧
    (∀ f : G → ℂ, F (fun x => star (f (-x))) = star (F f)) := by
  intro F
  classical
  refine ⟨?_, ?_, ?_⟩
  · let L : (G → ℂ) →ₗ[ℂ] (AddChar G ℂ → ℂ) :=
      { toFun := F
        map_add' := fun f h => by
          funext χ; simp [F, add_mul, Finset.sum_add_distrib]
        map_smul' := fun c f => by
          funext χ; simp [F, Finset.mul_sum, mul_assoc] }
    have hinj : Function.Injective L := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro f hf
      funext a
      have h1 : ∀ χ : AddChar G ℂ, ∑ g, f g * χ g = 0 := fun χ => congrFun hf χ
      have h2 : ∑ χ : AddChar G ℂ, χ (-a) * ∑ g, f g * χ g = 0 := by simp [h1]
      have h3 : ∑ χ : AddChar G ℂ, χ (-a) * ∑ g, f g * χ g
          = ∑ g, f g * ∑ χ : AddChar G ℂ, χ (g - a) := by
        simp_rw [Finset.mul_sum]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun g _ => Finset.sum_congr rfl fun χ _ => ?_
        rw [sub_eq_add_neg, AddChar.map_add_eq_mul]; ring
      rw [h3] at h2
      simp_rw [AddChar.sum_apply_eq_ite, sub_eq_zero] at h2
      simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ] at h2
      have hc : (Fintype.card G : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
      simpa [hc] using h2
    have hsurj : Function.Surjective L := by
      rwa [← LinearMap.injective_iff_surjective_of_finrank_eq_finrank]
      simp [Module.finrank_fintype_fun_eq_card]
    exact ⟨hinj, hsurj⟩
  · intro f h
    funext χ
    simp only [F, Pi.mul_apply]
    rw [Finset.sum_mul_sum]
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [← Equiv.sum_comp (Equiv.addRight y)]
    refine Finset.sum_congr rfl fun x _ => ?_
    simp only [Equiv.coe_addRight, add_sub_cancel_right, AddChar.map_add_eq_mul]
    ring
  · intro f
    funext χ
    simp only [F, Pi.star_apply, star_sum, star_mul']
    rw [← Equiv.sum_comp (Equiv.neg G)]
    refine Finset.sum_congr rfl fun x _ => ?_
    simp [AddChar.map_neg_eq_conj]

/-- The flat top (1 at gaps -1, 0, 1, else 0) is not positive-definite: on days 0 to 7 the
alternating weights `(1, -1, 1, ..., -1)` get squared length `-6`. -/
example :
    (∑ j : Fin 8, ∑ k : Fin 8,
      (-1 : ℤ) ^ (j : ℕ) * (-1) ^ (k : ℕ) *
        (if ((k : ℤ) - (j : ℤ)).natAbs ≤ 1 then 1 else 0)) = -6 := by
  decide

/-- The three-tap filter `f = δ₀ + δ₁ - δ₂`: `f* * f = 3δ₀ - δ₂ - δ₋₂`, read off at gaps
`-2, -1, 0, 1, 2`. -/
example :
    [-2, -1, 0, 1, 2].map (fun n : ℤ =>
      ∑ x ∈ Finset.range 3,
        (fun m : ℤ => if m = 0 then (1 : ℤ) else if m = 1 then 1 else if m = 2 then -1 else 0) x *
        (fun m : ℤ => if m = 0 then (1 : ℤ) else if m = 1 then 1 else if m = 2 then -1 else 0)
          (x + n)) = [-1, 0, 3, 0, -1] := by
  decide

/-- Total weights: `‖f‖₁ = 3`, `‖f* * f‖₁ = 5`, and `‖f‖₁² = 9 ≠ 5`, so `L¹` breaks the C* rule. -/
example : |(1 : ℤ)| + |1| + |-1| = 3 ∧ |(-1 : ℤ)| + |0| + |3| + |0| + |-1| = 5 ∧
    (3 : ℤ) ^ 2 = 9 ∧ (9 : ℤ) ≠ 5 := by
  decide

/-- S3 has 6 members, its irreducible representations have dimensions 1, 1 and 2, and
`1 + 1 + 2 * 2 = 6`. -/
example : Fintype.card (Equiv.Perm (Fin 3)) = 6 ∧ 1 + 1 + 2 * 2 = 6 := by
  decide

#print axioms positive_definite_function_is_correlation_of_cyclic_vector
#print axioms station_correlation_is_wave_average_of_positive_spectrum
#print axioms finite_abelian_group_algebra_is_functions_on_dual
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'gnsForm_add_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'gnsForm_smul_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.inner_def' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.gnsForm_shift_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.gnsForm_shift_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.mapDomain_mul_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.gnsForm_single' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.shift_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.shift_delta' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.shift_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.shift_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.norm_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.shift_uc' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.ushift_coe' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.ushift_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.ushift_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.piRep_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.tendsto_shift_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'GnsPre.tendsto_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'station_pointwise' depends on axioms: [propext, Classical.choice, Quot.sound]
'station_nat' depends on axioms: [propext, Classical.choice, Quot.sound]
'positive_definite_function_is_correlation_of_cyclic_vector' depends on axioms: [propext, Classical.choice, Quot.sound]
'station_correlation_is_wave_average_of_positive_spectrum' depends on axioms: [propext, Classical.choice, Quot.sound]
'finite_abelian_group_algebra_is_functions_on_dual' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **A longer memory.** Change `0.5` in `phi` to `0.8`, and the density to $`0.36/(1.64 - 1.6\cos t)`$. Guess first: how high does the spectrum peak, and how low does it dip? Answer: its ends become 9.000000 and 0.111111, the pivots $`1 - 0.64 = 0.36`$, and the determinant $`0.36^7 = 0.000784`$. The asserts pinned to 1/2 stop the run.
> - **Sample the clock more finely.** Set `N = 24`. Guess first: the circulant eigenvalues are $`w`$ at 24 angles, 15° apart, with 2.640156 at 15°. The filter's C\* size stays 2.236068, since a quarter turn is still one of the 24 marks. Every check passes.
> - **The one-day difference.** Set `f = {0: 1, 1: -1}`. Guess first: total weight 2, largest frequency response 2.000000 at θ = π, so here the two sizes agree. The GNS road is written for the three-tap filter, so the asserts stop the run.
> - **Repair the flat top.** Give `flat` the value 0.5 at gaps ±1. Guess first: its spectrum $`1 + \cos\theta`$ touches 0 but never goes below, so the smallest eigenvalue becomes 0.060307, positive, and the alternating weights get squared length 1.000000. The flat-top assert stops the run.

---

## The usual mistake

> [!warning]
> **Asking for norm continuity.** It looks natural, and on a finite group it is automatic. But a turn of the circle by 0.01 rad moves the wave $`e_{314}`$ by 1.999999, so $`\lVert\lambda(s) - I\rVert`$ never shrinks. Norm continuity would discard the regular representations of ℝ, the circle and SL(2, ℝ), where harmonic analysis lives. Continuity is asked one vector at a time.
>
> - **Total weight as the C\* size.** The three-tap filter weighs 3 but acts with size $`\sqrt5 = 2.236068`$; with the weight, $`\lVert f^* f\rVert`$ is 5, not 9.
> - **A table that looks like a correlation.** The flat top is symmetric with 1 on the diagonal, yet its 8 by 8 table has eigenvalue −0.879385.
> - **Functions on the dual, for every group.** S3 has 2 characters and a 6-dimensional algebra.
> - **No Δ in the star.** On the ax + b group, $`\overline{f(x^{-1})}`$ alone does not give $`\pi(f)^*`$.

---

## Where you meet it in real life

- **Time series.** A stationary series' correlation is positive-definite on ℤ, and Herglotz's theorem gives its power spectrum; $`w`$ is the spectrum of [Autoregression](../../09-Probability%20and%20statistics/12-Time%20Series/02-ar-models.md) with carry-over 1/2.
- **Filters.** A filter's size in $`C^*(\mathbb{Z})`$ is its largest gain. [Wiener's lemma](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/02-wieners-lemma-and-invertible-filters.md) is the matching fact for inverting one.
- **Quantum mechanics.** Time evolution $`t \mapsto e^{-iHt}`$, with H the energy operator, is a strongly continuous unitary representation of ℝ. Norm continuity would force H to be bounded, which fails for a free particle.
- **Kernel methods.** A stationary kernel in machine learning is a positive-definite function on $`\mathbb{R}^d`$; Bochner's theorem lets it be sampled by random frequencies (random Fourier features).
- **The house example.** SL(2, ℝ) acts on functions on the upper half-plane by unitary operators; apart from the trivial one, all its irreducible unitary representations are infinite-dimensional.

> **Say it back**
> A unitary representation turns each group member into a length-keeping operator, respects products, and moves each vector continuously, though not all vectors uniformly. A positive-definite function, such as the station's correlation $`(1/2)^{\lvert n\rvert}`$, builds such a representation by GNS: it becomes the correlation of one cyclic vector. Averaging the operators against Haar measure turns the group into the convolution algebra $`L^1(G)`$, and completing in the largest operator size gives $`C^*(G)`$, whose representations are exactly the group's. For abelian groups $`C^*(G)`$ is the continuous functions on the dual: the circle for ℤ, 12 points for the clock.

---

## What this builds on

- [Topological groups](01-topological-groups.md): a group whose product and inverse are continuous, so conjugation is a homeomorphism; used in the strong-continuity proof.
- [States](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/04-states-representations-and-the-gns-construction.md): the GNS construction for a state on a C\*-algebra, reused here with the group in place of the algebra.
- [C-star algebras](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/03-c-star-algebras-in-outline.md): the rule $`\lVert x^* x\rVert = \lVert x\rVert^2`$ that $`L^1`$ fails and $`C^*(G)`$ satisfies.
- [Banach algebras](../../18-Functional%20analysis/06-Banach%20Algebras%20and%20Fixed%20Points/01-banach-algebras-and-the-gelfand-transform.md): characters and the Gelfand transform, which identify $`C^*(\mathbb{Z})`$ with functions on the circle.
- [Operator topologies](../../18-Functional%20analysis/03-Bounded%20Operators/13-strong-and-weak-operator-topologies.md): strong against norm convergence, the distinction Step 3 turns on.
- [Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md): the invariant measure that makes convolution and the integrated form possible, and the modular function in the star.
- [Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md): the dual group of characters; ℤ's dual is the circle and the clock's is a clock.
- [Bochner's theorem](../../20-Harmonic%20analysis/06-Maximal%20Functions%20and%20Beyond/05-bochner-and-positive-definite-functions.md): positive-definite functions are spectra that are never negative; Herglotz's theorem is its ℤ case.

## Where this goes next

- [Amenable groups](09-amenable-groups-folner-sets-and-kesten.md): the next card. The completion using only the regular representation, the reduced C\*-algebra, equals $`C^*(G)`$ exactly when the group is amenable.
- [Induced representations](10-induced-representations-and-the-mackey-machine.md): building representations of a group from those of a subgroup, and Mackey's way of listing them all.
- [The Heisenberg group and Stone-von Neumann](11-heisenberg-group-and-stone-von-neumann.md): a group that is not abelian with essentially one irreducible representation for each value of Planck's constant.
- [Unitary representations of SL(2, R)](12-unitary-representations-of-sl2r.md): the house example's group, whose irreducible unitary representations are listed in full.
- [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md): the correlations $`\langle u, \pi(g)v\rangle`$ of such representations decay as $`g`$ leaves every compact set.

The question this card leaves open: for a group that is not abelian, such as SL(2, ℝ), what replaces the circle as the space whose points are the irreducible representations?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Folland, Gerald B. *A Course in Abstract Harmonic Analysis*, 2nd ed. Chapman and Hall/CRC, 2016. [doi:10.1201/b19172](https://doi.org/10.1201/b19172). Chapter 3 has unitary representations, the integrated form on $`L^1(G)`$ and functions of positive type with GNS; chapter 4 has Bochner's theorem; section 7.1 defines the group C\*-algebra.
- Dixmier, Jacques. *C\*-Algebras*. North-Holland Mathematical Library 15, North-Holland, 1977. [doi:10.1016/s0924-6509(09)x7009-1](https://doi.org/10.1016/s0924-6509(09)x7009-1). Chapter 13: unitary representations of locally compact groups, the group C\*-algebra, and the match between their representations.
- Gelfand, I. M., and D. A. Raikov. "Irreducible unitary representations of locally bicompact groups." *American Mathematical Society Translations, Series 2* 36 (1964): 1–15, translated from the 1943 original. [doi:10.1090/trans2/036/01](https://doi.org/10.1090/trans2/036/01). Positive-definite functions build enough unitary representations to separate the points of any locally compact group.
- Segal, I. E. "Irreducible representations of operator algebras." *Bulletin of the American Mathematical Society* 53 (1947): 73–88. [doi:10.1090/S0002-9904-1947-08742-5](https://doi.org/10.1090/S0002-9904-1947-08742-5). The S in GNS: a positive functional on an operator algebra builds a representation.
