# Weyl's character formula, proved: for a compact connected Lie group, the integration formula turns orthogonality of characters into a ratio of alternating sums

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Weyl's character formula, proved

---

## General Overview

A drone's attitude, the way it points, is a unit quaternion q up to sign: four numbers with squares summing to 1, where q and −q give the same attitude ([Rotation group](../06-Lie%20Groups/04-rotations-so3-and-quaternions.md)). So the unit quaternions fill a sphere one dimension up from the globe, the unit 3-sphere, covering each attitude twice. As a group, that sphere is $`SU(2)`$: the 2-by-2 complex matrices $`U`$ with $`U^* U = I`$ and determinant 1, where $`U^*`$ is the conjugate transpose.

Pick an attitude at random, fairly. How often does the drone end up less than a quarter-turn (90°, or $`\pi/2`$ radians) from where it started? Treating the turning angle as evenly spread from 0° to 180° says 50%. The true answer is 18.17%.

The reason is the globe's own geometry. On Earth, a random point is more likely near the equator than near a pole, because the circles of latitude are longer there. On the 3-sphere the "latitudes" are 2-spheres of radius $`\sin\theta`$, where $`\theta`$ is the quaternion's angle, half the turning angle. Small turns sit near a pole, on tiny spheres. So the fair weight on $`\theta`$ is not flat. It is $`(2/\pi)\sin^2\theta`$.

That weight is Weyl's integration formula for $`SU(2)`$. It is also the tool that proves Weyl's character formula, which [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md) stated and checked but did not prove. Spin 1 (three states) has the character (the trace of the matrix that represents each group member) $`\sin 3\theta / \sin\theta = 1 + 2\cos 2\theta`$, and against the weight its square integrates to exactly 1.

**For a compact connected Lie group, integrating a class function (one with the same value on conjugate members) over the group equals integrating it over the maximal torus (a largest connected subgroup whose members commute, a product of circles; for $`SU(2)`$, the circle of angles $`\theta`$) against a weight $`|\Delta|^2/|W|`$ that measures the size of each conjugacy class; feeding characters through that formula, and using that irreducible characters have norm 1, forces every irreducible character to be one alternating sum divided by another.**

**What kind of fact this is:** a theorem, proved on this card in Why it works. Two facts are taken as given with a named source: every element of the group is conjugate into the maximal torus, and the highest weight theory of [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md). The result is global: it is about integrals over the whole group.

### The picture: the fair weight on the angle

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "How the angle of a random member of SU(2) is spread"
    x-axis "angle theta, centre of each 15 degree band (degrees)" ["7.5", "22.5", "37.5", "52.5", "67.5", "82.5", "97.5", "112.5", "127.5", "142.5", "157.5", "172.5"]
    y-axis "density (per radian)" 0 --> 0.7
    line [0.011, 0.093, 0.236, 0.401, 0.543, 0.626, 0.626, 0.543, 0.401, 0.236, 0.093, 0.011]
    line [0.014, 0.093, 0.238, 0.403, 0.539, 0.625, 0.619, 0.538, 0.400, 0.239, 0.097, 0.015]
    line [0.318, 0.318, 0.318, 0.318, 0.318, 0.318, 0.318, 0.318, 0.318, 0.318, 0.318, 0.318]
```

Orange: Weyl's weight $`(2/\pi)\sin^2\theta`$. Green: 200000 random points on the 3-sphere, sorted into 15° bands. Dark blue: the flat guess $`1/\pi`$. The green points sit on the orange curve, not on the flat line.

---

## The formula

### Words first

- **Maximal torus** $`T`$: a largest connected subgroup whose members all commute, a product of circles. In $`U(n)`$ and $`SU(n)`$ it is the diagonal matrices; in $`SU(2)`$, the matrices $`\mathrm{diag}(e^{i\theta}, e^{-i\theta})`$.
- **Class function**: a function on the group with $`f(hgh^{-1}) = f(g)`$, the same value on look-alike (conjugate) members. Every character is one ([Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md)).
- **Weyl group** $`W`$: the reorderings of the torus that conjugation produces. For $`U(n)`$ it is all $`n!`$ reorderings of the diagonal, so $`|W| = 2`$ for $`SU(2)`$ and 6 for $`SU(3)`$. The sign $`\varepsilon(w)`$ is +1 for an even reordering, −1 for an odd one.
- **Weight** $`\mu`$ and $`e^{\mu}`$: a list of whole numbers, and the function $`e^{\mu}(t) = e^{i(\mu_1\theta_1 + \dots + \mu_n\theta_n)}`$ it defines on the torus. A character restricted to the torus is $`\sum_\mu m_\mu e^{\mu}`$, with $`m_\mu`$ the **multiplicity**: how many independent states carry weight $`\mu`$.
- **Roots, $`\rho`$, highest weight** $`\lambda`$: as on [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md). Roots $`\alpha`$ are the weights of the group acting on its own Lie algebra; $`\rho`$ is half the sum of the positive ones.
- **Haar measure** $`dg`$, $`dt`$: the fair volume on the group and on the torus, each with total 1 ([Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md)).

Two more functions on the torus carry the whole card. The **Weyl denominator** is a product over the positive roots, and the **alternating sum** of a weight is a signed sum over the Weyl group:

```math
\Delta = \prod_{\alpha > 0} \big(e^{\alpha/2} - e^{-\alpha/2}\big), \qquad A_\mu = \sum_{w \in W} \varepsilon(w)\, e^{w\mu}
```

For $`SU(2)`$ there is one positive root, $`2\theta`$, so $`\Delta = e^{i\theta} - e^{-i\theta} = 2i\sin\theta`$ and $`|\Delta|^2 = 4\sin^2\theta`$.

### Weyl's integration formula

```math
\int_G f(g)\, dg = \frac{1}{|W|} \int_T f(t)\, |\Delta(t)|^2\, dt \qquad \text{for every class function } f
```

**Read it aloud:** to average a class function over the group, average it over the torus only, weighted by the squared size of the Weyl denominator, and divide by the size of the Weyl group.

For $`SU(2)`$, $`dt = d\theta / 2\pi`$ on $`[0, 2\pi)`$, and folding $`\theta`$ onto $`[0, \pi]`$ gives

```math
\int_{SU(2)} f\, dg = \frac{2}{\pi} \int_0^{\pi} f(\theta) \sin^2\theta\, d\theta
```

### Weyl's character formula

```math
\chi_\lambda = \frac{A_{\lambda + \rho}}{A_\rho} = \frac{\sum_{w \in W} \varepsilon(w)\, e^{w(\lambda + \rho)}}{\sum_{w \in W} \varepsilon(w)\, e^{w\rho}}
```

**Read it aloud:** the character with highest weight $`\lambda`$ is the alternating sum of $`\lambda`$ shifted by rho, divided by the alternating sum of rho alone.

For $`SU(2)`$ and spin $`n/2`$, $`\lambda + \rho = (n + 1)\theta`$ and the formula reads $`\chi_n = \sin((n + 1)\theta) / \sin\theta`$. Spin 1 ($`n = 2`$) at $`\theta = 1`$ radian: $`\sin 3 / \sin 1 = 0.167706`$, and its three weights give $`1 + 2\cos 2 = 0.167706`$.

### The denominator identity

```math
\prod_{\alpha > 0} \big(e^{\alpha/2} - e^{-\alpha/2}\big) = \sum_{w \in W} \varepsilon(w)\, e^{w\rho}
```

**Read it aloud:** the product over positive roots equals the alternating sum of rho. It is the character formula for the trivial representation, where $`\chi = 1`$.

For $`U(n)`$ it is the Vandermonde determinant: $`\det\big[z_i^{\,n - j}\big] = \prod_{i < j} (z_i - z_j)`$, with $`z_i`$ the diagonal entries. At $`z = (1, 2, 3)`$ both sides are −2.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`g`$, $`dg`$ | a compact connected Lie group; a member; its Haar measure, total 1 | $`SU(2)`$, the unit 3-sphere | — |
| $`T`$, $`t`$, $`dt`$ | the maximal torus; a member; its Haar measure, total 1 | $`\mathrm{diag}(e^{i\theta}, e^{-i\theta})`$, $`d\theta/2\pi`$ | — |
| $`\theta`$ | the angle of an $`SU(2)`$ member: half its turning angle in space; the code writes `t` | 45° for a quarter-turn | weight $`\sin^2\theta`$ rises to 90° |
| $`f`$ | a class function | $`\chi_2^2`$ | — |
| $`W`$, $`w`$, $`\varepsilon(w)`$ | the Weyl group; a member; its sign | $`\lvert W\rvert = 2`$ for $`SU(2)`$, 6 for $`SU(3)`$ | bigger groups, more terms |
| $`\mu`$, $`\nu`$, $`e^{\mu}`$, $`m_\mu`$ | weights; its function on the torus; its multiplicity | the 8 of $`SU(3)`$: weight 0 twice | — |
| $`\alpha`$, $`\alpha > 0`$ | roots; positive roots | $`2\theta`$ for $`SU(2)`$ | — |
| $`\lambda`$, $`n`$ | the highest weight; for $`SU(2)`$, $`n`$ in spin $`n/2`$ | spin 1: $`n = 2`$ | more states |
| $`\rho`$ | half the sum of the positive roots | $`\theta`$ for $`SU(2)`$ | — |
| $`\chi_\lambda`$, $`\chi_n`$ | the character: trace of the group member acting on the representation | $`1 + 2\cos 2\theta`$ | — |
| $`\Delta`$, $`A_\mu`$, $`c_\nu`$ | the Weyl denominator; an alternating sum; leftover whole numbers in the proof | $`2i\sin\theta`$; $`A_{3\theta} = 2i\sin 3\theta`$ | — |
| $`z_i`$, $`s_\lambda`$ | diagonal entries of a $`U(n)`$ member; the Schur polynomial | $`z = (1, 2, 3)`$, $`s_{(2,1,0)} = 60`$ | — |

### When it holds

- **Compact.** The proof needs a Haar measure of total volume 1. On a non-compact group such as the real 2-by-2 matrices of determinant 1, Haar measure has infinite total, characters are not square-integrable, and Step 4 has nothing to stand on.
- **Connected.** Every member must be conjugate into the torus. In $`O(2)`$, the rotations and reflections of the plane, no reflection is conjugate to a rotation. The trivial and determinant characters agree on every rotation, so the torus alone gives their inner product as 1; over all of $`O(2)`$ it is 0.
- **$`\rho`$ need not be a weight.** If $`\rho`$ has half-integer entries (as for $`SO(3)`$), $`e^{\rho}`$ is not a function on the torus. Multiplying top and bottom by $`e^{-\rho}`$ fixes it: $`e^{-\rho}\Delta = \prod_{\alpha > 0}(1 - e^{-\alpha})`$ is always a function.

---

## Why it works

### Step 0: the idea in words

A character has norm 1: averaged over the group, $`|\chi_\lambda|^2`$ gives exactly 1. Weyl's integration formula moves that average onto the torus, where it becomes $`\frac{1}{|W|}\int_T |\chi_\lambda \Delta|^2 dt`$.

The product $`\chi_\lambda \Delta`$ is a finite signed sum of torus waves $`e^{\nu}`$ that changes sign under every odd reordering. Such sums are built from the alternating sums $`A_\nu`$. One of them, $`A_{\lambda + \rho}`$, appears with coefficient 1 and already uses up the whole norm. So no other term fits, and $`\chi_\lambda \Delta = A_{\lambda + \rho}`$.

### Step 1: the integration formula, from the geometry of conjugacy classes

On $`SU(2)`$ the picture is the globe one dimension up. A unit quaternion with angle $`\theta`$ is $`\cos\theta + \sin\theta\, u`$, with $`u`$ a unit pure quaternion ($`u = ai + bj + ck`$, $`a^2 + b^2 + c^2 = 1`$). Conjugating changes $`u`$ and keeps $`\theta`$. So a conjugacy class is the 2-sphere at height $`\cos\theta`$, of radius $`\sin\theta`$ and area $`4\pi\sin^2\theta`$.

The whole 3-sphere has volume $`\int_0^\pi 4\pi\sin^2\theta\, d\theta = 2\pi^2`$. A class function is constant on each 2-sphere, so its average is $`\int_0^\pi f(\theta)\, 4\pi\sin^2\theta\, d\theta / 2\pi^2`$. That is $`(2/\pi)\int_0^\pi f \sin^2\theta\, d\theta`$, the $`SU(2)`$ formula.

In general the map that sends a torus member $`t`$ and a group member $`g`$ to $`g t g^{-1}`$ covers the group. Its volume stretch, the Jacobian, is $`|\Delta(t)|^2`$, and it covers almost every point exactly $`|W|`$ times.

<details>
<summary>Detailed proof: Weyl's integration formula for any compact connected Lie group</summary>

Write $`\mathfrak{g}`$ for the Lie algebra of $`G`$ and $`\mathfrak{t}`$ for that of $`T`$, and let $`\mathfrak{p}`$ be the part of $`\mathfrak{g}`$ perpendicular to $`\mathfrak{t}`$. Consider

$`\displaystyle \psi : G/T \times T \to G, \qquad \psi(gT, t) = g t g^{-1}`$

It is well defined because $`T`$ commutes with itself. It is onto by the torus theorem: every member of a compact connected Lie group is conjugate into $`T`$ (Hall, ch. 11, in Sources). This is the step that needs connectedness.

Move $`g`$ along $`\exp(sX)`$ with $`X`$ in $`\mathfrak{p}`$, and $`t`$ along $`\exp(sH)`$ with $`H`$ in $`\mathfrak{t}`$. Differentiating at $`s = 0`$ and translating back to the identity:

$`\displaystyle d\psi(X, H) = \mathrm{Ad}(g)\Big( \big(\mathrm{Ad}(t^{-1}) - I\big) X + H \Big)`$

Here $`\mathrm{Ad}(g)Y = g Y g^{-1}`$. It keeps volume on a compact group, so the Jacobian is $`\det\big(\mathrm{Ad}(t^{-1}) - I\big)`$ on $`\mathfrak{p}`$. Over the complex numbers $`\mathfrak{p}`$ splits into root spaces, and $`\mathrm{Ad}(t^{-1})`$ multiplies the one for $`\alpha`$ by $`e^{-\alpha(t)}`$. Pairing $`\alpha`$ with $`-\alpha`$:

$`\displaystyle \det = \prod_{\alpha > 0} \big(e^{-\alpha} - 1\big)\big(e^{\alpha} - 1\big) = \prod_{\alpha > 0} \big\lvert 1 - e^{\alpha} \big\rvert^2 = \lvert \Delta \rvert^2`$

since $`|e^{\alpha}| = 1`$ and $`|1 - e^{\alpha}| = |e^{\alpha/2} - e^{-\alpha/2}|`$.

A **regular** member of $`T`$ is one where $`\Delta \ne 0`$; the others form a set of measure zero. Over a regular point, $`\psi`$ has exactly $`|W|`$ preimages, one for each way the Weyl group can reorder $`t`$ inside $`T`$. The change of variables formula then gives, for any integrable $`f`$:

$`\displaystyle \int_G f\, dg = \frac{1}{|W|} \int_T \int_{G/T} f(g t g^{-1})\, d(gT)\, \lvert\Delta(t)\rvert^2\, dt`$

For a class function the inner integrand does not depend on $`g`$, and the inner integral is $`f(t)`$.

</details>

### Step 2: characters have norm 1, and the torus waves are orthonormal

Two facts about averages. Irreducible characters of a compact group are orthonormal: $`\int_G \chi_\lambda \overline{\chi_\mu}\, dg`$ is 1 when $`\lambda = \mu`$ and 0 otherwise. This comes from Schur's lemma, through averaging with Haar measure ([Peter-Weyl](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/04-peter-weyl-theorem.md); for finite groups, [Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md)).

On the torus, the waves $`e^{\nu}`$ for different weights $`\nu`$ are orthonormal too: this is Fourier series in each angle. So two alternating sums satisfy $`\int_T A_\nu \overline{A_{\nu'}}\, dt = |W|`$ when $`\nu = \nu'`$ and 0 when $`\nu'`$ is not a reordering $`w\nu`$ of $`\nu`$, for $`\nu`$ off every mirror (fixed by no reflection). The count $`|W|`$ holds because $`W`$ moves such a $`\nu`$ to $`|W|`$ different weights.

### Step 3: the character times the denominator is an alternating sum

Three facts about $`\chi_\lambda \Delta`$:

1. **It is a whole-number combination of waves.** $`\chi_\lambda = \sum m_\mu e^{\mu}`$, and $`\Delta = e^{\rho} \prod_{\alpha > 0}(1 - e^{-\alpha})`$ expands to a sum of waves with whole-number coefficients.
2. **It changes sign under each reflection.** $`\chi_\lambda`$ is unchanged by $`W`$, since conjugation keeps a trace. The reflection in a simple root $`\alpha`$ flips $`\alpha`$ to $`-\alpha`$ and reorders the other positive roots ([Root systems and Dynkin diagrams](../08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md)). So exactly one factor of $`\Delta`$ changes sign. The simple reflections generate $`W`$, so $`w\Delta = \varepsilon(w)\Delta`$ for every $`w`$.
3. **Its top term is $`e^{\lambda + \rho}`$, once.** The top weight of $`\chi_\lambda`$ is $`\lambda`$, held once ([Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md)); the top of $`\Delta`$ is $`e^{\rho}`$. Every other term sits lower by a sum of positive roots.

A sum $`\sum c_\nu e^{\nu}`$ that changes sign under $`W`$ has $`c_{w\nu} = \varepsilon(w)c_\nu`$. A weight on a mirror is fixed by some reflection, so its coefficient equals minus itself and is 0. Every other weight is $`w\nu`$ for exactly one strictly dominant $`\nu`$: one on which every positive root takes a positive value. So

```math
\chi_\lambda \Delta = A_{\lambda + \rho} + \sum_{\nu} c_\nu A_\nu
```

with whole numbers $`c_\nu`$, over strictly dominant $`\nu`$ lower than $`\lambda + \rho`$.

### Step 4: the norm leaves no room

Apply Steps 1 and 2 to $`f = |\chi_\lambda|^2`$. Since $`|\chi_\lambda|^2 |\Delta|^2 = |\chi_\lambda\Delta|^2`$:

```math
1 = \int_G |\chi_\lambda|^2 dg = \frac{1}{|W|}\int_T \Big|A_{\lambda + \rho} + \sum_\nu c_\nu A_\nu\Big|^2 dt = 1 + \sum_\nu c_\nu^2
```

**Read it aloud:** the norm 1 on the group equals 1 from the leading alternating sum plus the squares of all the leftover whole numbers.

So every $`c_\nu`$ is 0, and $`\chi_\lambda \Delta = A_{\lambda + \rho}`$ on the torus. Off the measure-zero set where $`\Delta = 0`$, dividing gives the character formula. Every member of $`G`$ is conjugate into $`T`$, so it holds on the whole group, by continuity where $`\Delta = 0`$.

On $`SU(2)`$ with spin 1, the whole proof fits in one line. Here $`\chi_2 \cdot 2i\sin\theta = 2i\sin 3\theta`$, so the weighted square is $`\sin^2 3\theta`$. Its integral over $`[0, \pi]`$ is $`\pi/2`$, and $`(2/\pi)(\pi/2) = 1`$.

### Step 5: the denominator identity, and why every dominant weight occurs

Take $`\lambda = 0`$, the trivial representation, with $`\chi = 1`$. Step 4 says $`\Delta = A_\rho`$. That is the denominator identity, now proved, and it turns the ratio into $`A_{\lambda+\rho}/A_\rho`$.

The analytic route also gives existence. Suppose some dominant weight $`\lambda`$ of $`T`$ had no irreducible representation. Then $`A_{\lambda + \rho}/\Delta`$ is unchanged by $`W`$, since top and bottom both flip sign, so it extends to a class function. By Step 2 it is orthogonal to every irreducible character, yet its norm is 1. By [Peter-Weyl](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/04-peter-weyl-theorem.md) the characters span the class functions, so this cannot happen. This covers groups that are not simply connected, such as $`U(n)`$, where [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md) built representations only for simply connected ones.

### Step 6: on U(n), the characters are Schur polynomials

For $`U(n)`$ the torus is the diagonal $`(z_1, \dots, z_n)`$, $`W`$ is all reorderings, and a highest weight is a list $`\lambda_1 \ge \dots \ge \lambda_n`$. Here $`\rho = \big(\tfrac{n-1}{2}, \tfrac{n-3}{2}, \dots, -\tfrac{n-1}{2}\big)`$. Adding $`\tfrac{n-1}{2}`$ to every entry multiplies both alternating sums by the same power of $`z_1 z_2 \cdots z_n`$, so the ratio is unchanged, and it gives $`\lambda + \rho = (\lambda_1 + n - 1, \dots, \lambda_n)`$. Then:

```math
\chi_\lambda(z) = \frac{\det\big[z_i^{\,\lambda_j + n - j}\big]}{\det\big[z_i^{\,n - j}\big]} = s_\lambda(z)
```

**Read it aloud:** the character of $`U(n)`$ is a ratio of two determinants, which is the Schur polynomial of the list $`\lambda`$.

The Schur polynomial also has a counting definition. Fill rows of lengths $`\lambda_1, \lambda_2, \dots`$ with numbers 1 to $`n`$, rows never decreasing and columns strictly increasing: a **semistandard tableau**. Each one contributes the product of $`z_k`$ over its entries. That this sum equals the determinant ratio is a classical identity (Fulton and Harris, Appendix A); the code checks it on ten shapes.

The 8 of $`SU(3)`$ is $`U(3)`$'s $`\lambda = (2, 1, 0)`$ restricted to determinant 1. At the diagonal point $`(1, 2, 3)`$, which has determinant 6 and is not unitary, both sides are polynomials, so they still agree. Three roads give 60: the ratio, the 8 tableaux, and the 8 weights $`2 + \sum_{i \ne j} z_i/z_j = 10`$ times $`\det = 6`$. That is the 60 that [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md) quoted, now proved.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| spin 1 at $`\theta = 1`$ rad, from weights | $`1 + 2\cos 2`$ | 0.167706 |
| the same, from Weyl's ratio | $`\sin 3 / \sin 1`$ | 0.167706 |
| weight times character squared | $`\sin^2\theta \cdot (\sin 3\theta/\sin\theta)^2`$ | $`\sin^2 3\theta`$ |
| integral over $`[0, \pi]`$, times $`2/\pi`$ | $`(2/\pi)(\pi/2)`$ | **1** |
| chance $`\theta < 45°`$ | $`(2/\pi)\int_0^{\pi/4}\sin^2\theta\, d\theta = 1/4 - 1/(2\pi)`$ | 0.090845 |
| the same, 200000 random points | count with $`\cos\theta \ge 1/\sqrt 2`$ | 0.090300 |
| turn under 90° ($`\theta`$ and $`\pi - \theta`$ give one turn) | 2 × 0.090845 | **0.181690** |
| the 8 of $`SU(3)`$ at $`(1, 2, 3)`$ | $`(2 + 8) \times 6`$ | **60** |
| denominator identity at $`(1, 2, 3)`$ | $`(1 - 2)(1 - 3)(2 - 3)`$ | −2 |

A fair random attitude is within a quarter-turn of the start 18.17% of the time, not 50%: small turns are rare because their conjugacy classes are small spheres.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Flat weight on the torus, spin 1 | 3, not 1 | Without $`\lvert\Delta\rvert^2`$ the torus average sums squared multiplicities: 1 + 1 + 1 |
| Flat weight on the torus, the 8 of $`SU(3)`$ | 10, not 1 | Six weights once and weight 0 twice: 6 × 1 + 2² |
| $`\lvert\Delta\rvert^2`$ without dividing by $`\lvert W\rvert`$ | 2, not 1 | Each class meets the torus twice, at $`\theta`$ and $`-\theta`$ |
| Dropping $`\rho`$ for spin 1 | 2 states, not 3 | $`\sin 2\theta/\sin\theta`$ is the character of spin 1/2 |
| $`O(2)`$, not connected | torus says 1, truth 0 | Reflections are never conjugate to rotations, so the torus misses them |

The code prints all five.

---

## Code, from first principles, and it actually runs

Four independent roads meet. Weyl's weighted torus integral is matched against a Monte Carlo average over the whole 3-sphere, from random points that know nothing of the weight. Characters from their weights are matched against Weyl's ratio, on $`SU(2)`$ and on the 8. Schur polynomials from tableaux are matched against the determinant ratio and against the column printed on [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md). The denominator identity is matched as a signed sum over all reorderings against the product. Torus integrals use the trapezoid rule on an even grid, which is exact for these finite sums of waves.

### Python

```python
# Weyl's character formula, proved -- the check behind the card.  Standard
# library only.  SU(2): the integration formula's weight (2/pi) sin^2 t against
# random points on the whole group (the unit 3-sphere).  SU(3): characters on
# its torus with weight |Delta|^2 / 6.  U(3): Weyl's ratio of alternating sums
# against Schur polynomials counted by tableaux.  The denominator identity.
from math import sin, cos, acos, pi, sqrt

def f6(x):
    s = f"{x:.6f}"
    return "0.000000" if s == "-0.000000" else s

def chi(n, t):                       # spin-n/2 character from its n + 1 weights
    return sum(cos((n - 2 * k) * t) for k in range(n + 1))

M = 64                               # trapezoid points on [0, 2 pi): exact for these waves
TS = [2 * pi * j / M for j in range(M)]
def su2(f, weight=True):             # integral over SU(2) of a class function f(t)
    if weight:                       # (1/|W|) (1/2pi) int |Delta|^2 f, |Delta|^2 = 4 sin^2 t
        return sum(4 * sin(t) ** 2 * f(t) for t in TS) / M / 2
    return sum(f(t) for t in TS) / M # the flat torus average: the usual mistake

print(f"spin 1 at t = 1 rad: weights 1 + 2 cos 2 = {f6(chi(2, 1.0))}, Weyl ratio sin 3 / sin 1 = {f6(sin(3.0) / sin(1.0))}")
for n in range(6):
    for t in (0.3, 1.0, 2.5):
        assert abs(chi(n, t) - sin((n + 1) * t) / sin(t)) < 1e-12   # two roads, one character
for m in range(4):
    row = [su2(lambda t: chi(m, t) * chi(n, t)) for n in range(4)]
    print(f"<chi_{m}, chi_n> for n = 0..3, weight (2/pi) sin^2 t: " + ", ".join(f6(g) for g in row))
    assert all(abs(row[n] - (m == n)) < 1e-12 for n in range(4))
flat, no_w = su2(lambda t: chi(2, t) ** 2, False), 2 * su2(lambda t: chi(2, t) ** 2)
print(f"spin 1 norm, flat weight 1/pi: {f6(flat)}; |Delta|^2 without the 1/|W|: {f6(no_w)}")
print(f"four spin-1/2 particles, integral of (2 cos t)^4: {f6(su2(lambda t: chi(1, t) ** 4))} spin-0 states")

state = 2026                         # SplitMix64, seed 2026: uniform points in the 4-ball
def unit():
    global state
    state = (state + 0x9E3779B97F4A7C15) & 0xFFFFFFFFFFFFFFFF
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & 0xFFFFFFFFFFFFFFFF
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & 0xFFFFFFFFFFFFFFFF
    return 2 * ((z ^ (z >> 31)) >> 11) * 2.0 ** -53 - 1
N, got, s1, s2, low, bins = 200000, 0, 0.0, 0.0, 0, [0] * 12
while got < N:                       # a unit quaternion = a member of SU(2); Haar = round volume
    x = [unit() for _ in range(4)]
    r2 = sum(v * v for v in x)
    if r2 > 1 or r2 < 1e-12:
        continue
    got += 1
    c2 = x[0] * x[0] / r2            # cos^2 t, where t is the rotation angle
    v = (4 * c2 - 1) ** 2            # chi_2 = 1 + 2 cos 2t = 4 cos^2 t - 1
    s1, s2 = s1 + v, s2 + v * v
    low += x[0] > 0 and 2 * c2 >= 1  # t < 45 degrees
    bins[min(11, int(acos(x[0] / sqrt(r2)) / (pi / 12)))] += 1
mean, se = s1 / N, sqrt((s2 / N - (s1 / N) ** 2) / N)
p, exact = low / N, 0.25 - 1 / (2 * pi)
print(f"Monte Carlo, {N} random members of SU(2): mean chi_2^2 = {f6(mean)} (standard error {f6(se)})")
print(f"P(angle < 45 deg): Monte Carlo {f6(p)}, Weyl weight 1/4 - 1/(2 pi) = {f6(exact)}")
print(f"a fair random turn of space is under 90 deg: 2 x {f6(exact)} = {f6(2 * exact)}; a flat angle says 0.500000")
assert abs(mean - 1) < 4 * se and abs(p - exact) < 4 * sqrt(exact * (1 - exact) / N)
print("chart, Weyl weight (2/pi) sin^2 t: " + ", ".join(f"{2 / pi * sin((k + 0.5) * pi / 12) ** 2:.3f}" for k in range(12)))
print("chart, Monte Carlo density:        " + ", ".join(f"{b / N / (pi / 12):.3f}" for b in bins))
print(f"chart, flat weight 1/pi:           {1 / pi:.3f}")

G = 24                               # SU(3) torus grid, t3 = -t1 - t2
def su3(f, weight=True):
    tot = 0.0
    for j in range(G):
        for k in range(G):
            a = (2 * pi * j / G, 2 * pi * k / G, -2 * pi * (j + k) / G)
            d = [a[0] - a[1], a[0] - a[2], a[1] - a[2]]
            w = (2 - 2 * cos(d[0])) * (2 - 2 * cos(d[1])) * (2 - 2 * cos(d[2])) / 6
            tot += f(a, d) * (w if weight else 1)
    return tot / G / G
c8 = lambda a, d: 2 + 2 * sum(cos(e) for e in d)             # the 8 from its 8 weights
cs, sn = lambda a: sum(cos(e) for e in a), lambda a: sum(sin(e) for e in a)
vol, n3, n8 = su3(lambda a, d: 1), su3(lambda a, d: cs(a) ** 2 + sn(a) ** 2), su3(lambda a, d: c8(a, d) ** 2)
x81, fl8 = su3(c8), su3(lambda a, d: c8(a, d) ** 2, False)
sq3 = su3(lambda a, d: cs(a) ** 2 - sn(a) ** 2)             # real part of chi_3^2
cube = su3(lambda a, d: cs(a) ** 3 - 3 * cs(a) * sn(a) ** 2) # real part of chi_3^3
print(f"SU(3), weight |Delta|^2/6: volume {f6(vol)}, <3,3> {f6(n3)}, <8,8> {f6(n8)}, <8,1> {f6(x81)}")
print(f"SU(3), flat torus average of chi_8^2: {f6(fl8)}; multiplicities squared 6 x 1 + 2^2 = {6 + 2 ** 2}")
print(f"colourless states: 3 x 3bar {f6(n3)}, 3 x 3 {f6(sq3)}, 3 x 3 x 3 {f6(cube)}")
for got_, want in ((vol, 1), (n3, 1), (n8, 1), (x81, 0), (fl8, 10), (sq3, 0), (cube, 1)):
    assert abs(got_ - want) < 1e-9

def perms(n):                        # every reordering of 0..n-1, with its sign
    if n == 1:
        return [([0], 1)]
    return [(p[:i] + [n - 1] + p[i:], s * (-1) ** (n - 1 - i)) for p, s in perms(n - 1) for i in range(n)]
def alt(e, z):                       # alternating sum over S_n: det[z_i^(e_j)]
    tot = 0
    for p, s in perms(len(z)):
        for i in range(len(z)):
            s *= z[i] ** e[p[i]]
        tot += s
    return tot
def tableaux(lam, z, fill=None, i=0): # semistandard tableaux: (sum of z^content, count)
    fill = {} if fill is None else fill
    cells = [(r, c) for r in range(len(lam)) for c in range(lam[r])]
    if i == len(cells):
        out = 1
        for v in fill.values():
            out *= z[v]
        return out, 1
    r, c = cells[i]
    tot = (0, 0)
    for v in range(max(fill.get((r, c - 1), 0), fill.get((r - 1, c), -1) + 1), len(z)):
        s, k = tableaux(lam, z, {**fill, (r, c): v}, i + 1)
        tot = (tot[0] + s, tot[1] + k)
    return tot

z = (1, 2, 3)
prev = [1, 6, 11, 25, 60, 85, 90, 239, 444, 575]             # 23-08-04's column
for i, (a, b) in enumerate([(a, s - a) for s in range(4) for a in range(s, -1, -1)]):
    lam = (a + b, b, 0)
    ratio = alt([lam[j] + 2 - j for j in range(3)], z) // alt([2, 1, 0], z)
    val, cnt = tableaux(lam, z)
    print(f"U(3) {lam} = SU(3) ({a}, {b}): {cnt} tableaux; at (1, 2, 3): tableaux {val}, Weyl ratio {ratio}")
    assert val == ratio == prev[i] and 2 * cnt == (a + 1) * (b + 1) * (a + b + 2)
by_weights = 2 * 6 + sum(z[i] * 6 // z[j] for i in range(3) for j in range(3) if i != j)
print(f"the 8 at (1, 2, 3) from its weights: (2 + sum z_i/z_j) x det = {by_weights // 6} x 6 = {by_weights}")
assert by_weights == 60
for zz in ((1, 2, 3), (1, 2, 3, 4), (2, 3, 5, 7)):
    prod = 1
    for i in range(len(zz)):
        for j in range(i + 1, len(zz)):
            prod *= zz[i] - zz[j]
    a_rho = alt(list(range(len(zz) - 1, -1, -1)), zz)
    print(f"denominator identity at {zz}: sum over {len(perms(len(zz)))} reorderings {a_rho}, product {prod}")
    assert a_rho == prod
rot, o2 = 0.0, 0.0                   # trivial against det on O(2): rotations, then reflections
for t in TS:
    d_rot = cos(t) * cos(t) + sin(t) * sin(t)              # det [[c, -s], [s, c]]
    d_ref = -cos(t) * cos(t) - sin(t) * sin(t)             # det [[c, s], [s, -c]]
    rot, o2 = rot + d_rot / M, o2 + (d_rot + d_ref) / M / 2
print(f"O(2), not connected: <trivial, det> from rotations alone {f6(rot)}, over all of O(2) {f6(o2)}")
assert abs(rot - 1) < 1e-12 and abs(o2) < 1e-12
print(f"mistake, dropping rho for spin 1: sin 2t / sin t at t -> 0 gives {f6(chi(1, 0))} states, not {f6(chi(2, 0))}")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
spin 1 at t = 1 rad: weights 1 + 2 cos 2 = 0.167706, Weyl ratio sin 3 / sin 1 = 0.167706
<chi_0, chi_n> for n = 0..3, weight (2/pi) sin^2 t: 1.000000, 0.000000, 0.000000, 0.000000
<chi_1, chi_n> for n = 0..3, weight (2/pi) sin^2 t: 0.000000, 1.000000, 0.000000, 0.000000
<chi_2, chi_n> for n = 0..3, weight (2/pi) sin^2 t: 0.000000, 0.000000, 1.000000, 0.000000
<chi_3, chi_n> for n = 0..3, weight (2/pi) sin^2 t: 0.000000, 0.000000, 0.000000, 1.000000
spin 1 norm, flat weight 1/pi: 3.000000; |Delta|^2 without the 1/|W|: 2.000000
four spin-1/2 particles, integral of (2 cos t)^4: 2.000000 spin-0 states
Monte Carlo, 200000 random members of SU(2): mean chi_2^2 = 0.999281 (standard error 0.003156)
P(angle < 45 deg): Monte Carlo 0.090300, Weyl weight 1/4 - 1/(2 pi) = 0.090845
a fair random turn of space is under 90 deg: 2 x 0.090845 = 0.181690; a flat angle says 0.500000
chart, Weyl weight (2/pi) sin^2 t: 0.011, 0.093, 0.236, 0.401, 0.543, 0.626, 0.626, 0.543, 0.401, 0.236, 0.093, 0.011
chart, Monte Carlo density:        0.014, 0.093, 0.238, 0.403, 0.539, 0.625, 0.619, 0.538, 0.400, 0.239, 0.097, 0.015
chart, flat weight 1/pi:           0.318
SU(3), weight |Delta|^2/6: volume 1.000000, <3,3> 1.000000, <8,8> 1.000000, <8,1> 0.000000
SU(3), flat torus average of chi_8^2: 10.000000; multiplicities squared 6 x 1 + 2^2 = 10
colourless states: 3 x 3bar 1.000000, 3 x 3 0.000000, 3 x 3 x 3 1.000000
U(3) (0, 0, 0) = SU(3) (0, 0): 1 tableaux; at (1, 2, 3): tableaux 1, Weyl ratio 1
U(3) (1, 0, 0) = SU(3) (1, 0): 3 tableaux; at (1, 2, 3): tableaux 6, Weyl ratio 6
U(3) (1, 1, 0) = SU(3) (0, 1): 3 tableaux; at (1, 2, 3): tableaux 11, Weyl ratio 11
U(3) (2, 0, 0) = SU(3) (2, 0): 6 tableaux; at (1, 2, 3): tableaux 25, Weyl ratio 25
U(3) (2, 1, 0) = SU(3) (1, 1): 8 tableaux; at (1, 2, 3): tableaux 60, Weyl ratio 60
U(3) (2, 2, 0) = SU(3) (0, 2): 6 tableaux; at (1, 2, 3): tableaux 85, Weyl ratio 85
U(3) (3, 0, 0) = SU(3) (3, 0): 10 tableaux; at (1, 2, 3): tableaux 90, Weyl ratio 90
U(3) (3, 1, 0) = SU(3) (2, 1): 15 tableaux; at (1, 2, 3): tableaux 239, Weyl ratio 239
U(3) (3, 2, 0) = SU(3) (1, 2): 15 tableaux; at (1, 2, 3): tableaux 444, Weyl ratio 444
U(3) (3, 3, 0) = SU(3) (0, 3): 10 tableaux; at (1, 2, 3): tableaux 575, Weyl ratio 575
the 8 at (1, 2, 3) from its weights: (2 + sum z_i/z_j) x det = 10 x 6 = 60
denominator identity at (1, 2, 3): sum over 6 reorderings -2, product -2
denominator identity at (1, 2, 3, 4): sum over 24 reorderings 12, product 12
denominator identity at (2, 3, 5, 7): sum over 24 reorderings 240, product 240
O(2), not connected: <trivial, det> from rotations alone 1.000000, over all of O(2) 0.000000
mistake, dropping rho for spin 1: sin 2t / sin t at t -> 0 gives 2.000000 states, not 3.000000
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Weyl's character formula, proved -- the same check as the Python, in Rust.
// No crates.  SU(2): the integration formula's weight (2/pi) sin^2 t against
// random points on the whole group (the unit 3-sphere).  SU(3): characters on
// its torus with weight |Delta|^2 / 6.  U(3): Weyl's ratio of alternating sums
// against Schur polynomials counted by tableaux.  The denominator identity.
use std::f64::consts::PI;

fn f6(x: f64) -> String { let s = format!("{:.6}", x); if s == "-0.000000" { "0.000000".into() } else { s } }
fn chi(n: i64, t: f64) -> f64 { (0..=n).fold(0.0, |acc, k| acc + (((n - 2 * k) as f64) * t).cos()) } // n + 1 weights

const M: usize = 64; // trapezoid points on [0, 2 pi): exact for these waves
fn ts() -> Vec<f64> { (0..M).map(|j| 2.0 * PI * j as f64 / M as f64).collect() }
fn su2(f: &dyn Fn(f64) -> f64, weight: bool) -> f64 { // integral over SU(2) of a class function
    if weight { // (1/|W|) (1/2pi) int |Delta|^2 f, |Delta|^2 = 4 sin^2 t
        return ts().iter().fold(0.0, |a, &t| a + 4.0 * t.sin().powf(2.0) * f(t)) / M as f64 / 2.0;
    }
    ts().iter().fold(0.0, |a, &t| a + f(t)) / M as f64 // the flat torus average: the usual mistake
}

struct Mix(u64); // SplitMix64: uniform numbers in [-1, 1)
impl Mix {
    fn unit(&mut self) -> f64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15); let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        2.0 * ((z ^ (z >> 31)) >> 11) as f64 * 2f64.powi(-53) - 1.0
    }
}

const G: usize = 24; // SU(3) torus grid, t3 = -t1 - t2
fn su3(f: &dyn Fn(&[f64; 3], &[f64; 3]) -> f64, weight: bool) -> f64 {
    let mut tot = 0.0;
    for j in 0..G {
        for k in 0..G {
            let a = [2.0 * PI * j as f64 / G as f64, 2.0 * PI * k as f64 / G as f64, -2.0 * PI * (j + k) as f64 / G as f64];
            let d = [a[0] - a[1], a[0] - a[2], a[1] - a[2]];
            let w = (2.0 - 2.0 * d[0].cos()) * (2.0 - 2.0 * d[1].cos()) * (2.0 - 2.0 * d[2].cos()) / 6.0;
            tot += f(&a, &d) * if weight { w } else { 1.0 };
        }
    }
    tot / G as f64 / G as f64
}
fn sum_cos(v: &[f64; 3]) -> f64 { v.iter().fold(0.0, |s, e| s + e.cos()) }
fn sum_sin(v: &[f64; 3]) -> f64 { v.iter().fold(0.0, |s, e| s + e.sin()) }
fn c8(d: &[f64; 3]) -> f64 { 2.0 + 2.0 * sum_cos(d) } // the 8 from its 8 weights

fn perms(n: usize) -> Vec<(Vec<usize>, i64)> { // every reordering of 0..n-1, with its sign
    if n == 1 { return vec![(vec![0], 1)] }
    perms(n - 1).into_iter().flat_map(|(p, s)| (0..n).map(move |i| {
        let mut q = p.clone(); q.insert(i, n - 1); (q, if (n - 1 - i) % 2 == 0 { s } else { -s }) })).collect()
}
fn alt(e: &[i64], z: &[i64]) -> i64 { // alternating sum over S_n: det[z_i^(e_j)]
    perms(z.len()).iter().map(|(p, s)| (0..z.len()).fold(*s, |acc, i| acc * z[i].pow(e[p[i]] as u32))).sum()
}
fn tableaux(cells: &[(usize, usize)], z: &[i64], fill: &mut Vec<(usize, usize, usize)>) -> (i64, i64) {
    let i = fill.len(); // semistandard tableaux: (sum of z^content, count)
    if i == cells.len() { return (fill.iter().map(|f| z[f.2]).product(), 1) }
    let (r, c) = cells[i];
    let get = |rr: usize, cc: usize| fill.iter().find(|f| f.0 == rr && f.1 == cc).map(|f| f.2);
    let left = if c > 0 { get(r, c - 1).unwrap() } else { 0 };
    let above = if r > 0 { get(r - 1, c).unwrap() + 1 } else { 0 };
    let mut tot = (0, 0);
    for v in left.max(above)..z.len() {
        fill.push((r, c, v)); let (s, k) = tableaux(cells, z, fill); fill.pop();
        tot = (tot.0 + s, tot.1 + k);
    }
    tot
}
fn tuple(v: &[i64]) -> String {
    format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))
}

fn main() {
    println!("spin 1 at t = 1 rad: weights 1 + 2 cos 2 = {}, Weyl ratio sin 3 / sin 1 = {}",
             f6(chi(2, 1.0)), f6(3f64.sin() / 1f64.sin()));
    for n in 0..6 {
        for t in [0.3, 1.0, 2.5] { assert!((chi(n, t) - ((n + 1) as f64 * t).sin() / t.sin()).abs() < 1e-12) } // two roads
    }
    for m in 0..4 {
        let row: Vec<f64> = (0..4).map(|n| su2(&|t| chi(m, t) * chi(n, t), true)).collect();
        println!("<chi_{}, chi_n> for n = 0..3, weight (2/pi) sin^2 t: {}", m,
                 row.iter().map(|&g| f6(g)).collect::<Vec<_>>().join(", "));
        assert!((0..4).all(|n| (row[n] - if m == n as i64 { 1.0 } else { 0.0 }).abs() < 1e-12));
    }
    let (flat, no_w) = (su2(&|t| chi(2, t).powf(2.0), false), 2.0 * su2(&|t| chi(2, t).powf(2.0), true));
    println!("spin 1 norm, flat weight 1/pi: {}; |Delta|^2 without the 1/|W|: {}", f6(flat), f6(no_w));
    println!("four spin-1/2 particles, integral of (2 cos t)^4: {} spin-0 states", f6(su2(&|t| chi(1, t).powf(4.0), true)));

    let mut rng = Mix(2026); // seed 2026: uniform points in the 4-ball
    let n_pts = 200000usize;
    let (mut got, mut s1, mut s2, mut low, mut bins) = (0usize, 0.0f64, 0.0f64, 0usize, [0usize; 12]);
    while got < n_pts { // a unit quaternion = a member of SU(2); Haar = round volume
        let x: Vec<f64> = (0..4).map(|_| rng.unit()).collect();
        let r2 = x.iter().fold(0.0, |s, v| s + v * v);
        if r2 > 1.0 || r2 < 1e-12 { continue }
        got += 1;
        let c2 = x[0] * x[0] / r2; // cos^2 t, where t is the rotation angle
        let v = (4.0 * c2 - 1.0).powf(2.0); // chi_2 = 1 + 2 cos 2t = 4 cos^2 t - 1
        (s1, s2) = (s1 + v, s2 + v * v);
        if x[0] > 0.0 && 2.0 * c2 >= 1.0 { low += 1 } // t < 45 degrees
        bins[11.min(((x[0] / r2.sqrt()).acos() / (PI / 12.0)) as usize)] += 1;
    }
    let nf = n_pts as f64;
    let (mean, se) = (s1 / nf, ((s2 / nf - (s1 / nf).powf(2.0)) / nf).sqrt());
    let (p, exact) = (low as f64 / nf, 0.25 - 1.0 / (2.0 * PI));
    println!("Monte Carlo, {} random members of SU(2): mean chi_2^2 = {} (standard error {})", n_pts, f6(mean), f6(se));
    println!("P(angle < 45 deg): Monte Carlo {}, Weyl weight 1/4 - 1/(2 pi) = {}", f6(p), f6(exact));
    println!("a fair random turn of space is under 90 deg: 2 x {} = {}; a flat angle says 0.500000", f6(exact), f6(2.0 * exact));
    assert!((mean - 1.0).abs() < 4.0 * se && (p - exact).abs() < 4.0 * (exact * (1.0 - exact) / nf).sqrt());
    let w: Vec<String> = (0..12).map(|k| format!("{:.3}", 2.0 / PI * ((k as f64 + 0.5) * PI / 12.0).sin().powf(2.0))).collect();
    let mc: Vec<String> = bins.iter().map(|&b| format!("{:.3}", b as f64 / nf / (PI / 12.0))).collect();
    println!("chart, Weyl weight (2/pi) sin^2 t: {}", w.join(", "));
    println!("chart, Monte Carlo density:        {}", mc.join(", "));
    println!("chart, flat weight 1/pi:           {:.3}", 1.0 / PI);

    let vol = su3(&|_, _| 1.0, true);
    let n3 = su3(&|a, _| sum_cos(a).powf(2.0) + sum_sin(a).powf(2.0), true);
    let n8 = su3(&|_, d| c8(d).powf(2.0), true);
    let (x81, fl8) = (su3(&|_, d| c8(d), true), su3(&|_, d| c8(d).powf(2.0), false));
    let sq3 = su3(&|a, _| sum_cos(a).powf(2.0) - sum_sin(a).powf(2.0), true); // real part of chi_3^2
    let cube = su3(&|a, _| sum_cos(a).powf(3.0) - 3.0 * sum_cos(a) * sum_sin(a).powf(2.0), true);
    println!("SU(3), weight |Delta|^2/6: volume {}, <3,3> {}, <8,8> {}, <8,1> {}", f6(vol), f6(n3), f6(n8), f6(x81));
    println!("SU(3), flat torus average of chi_8^2: {}; multiplicities squared 6 x 1 + 2^2 = {}", f6(fl8), 6 + 2i64.pow(2));
    println!("colourless states: 3 x 3bar {}, 3 x 3 {}, 3 x 3 x 3 {}", f6(n3), f6(sq3), f6(cube));
    for (g, want) in [(vol, 1.0), (n3, 1.0), (n8, 1.0), (x81, 0.0), (fl8, 10.0), (sq3, 0.0), (cube, 1.0)] { assert!((g - want).abs() < 1e-9) }

    let z = [1i64, 2, 3];
    let prev = [1i64, 6, 11, 25, 60, 85, 90, 239, 444, 575]; // 23-08-04's column
    let mut i = 0;
    for s in 0..4i64 {
        for a in (0..=s).rev() {
            let b = s - a;
            let lam = [a + b, b, 0];
            let ratio = alt(&[lam[0] + 2, lam[1] + 1, lam[2]], &z) / alt(&[2, 1, 0], &z);
            let cells: Vec<(usize, usize)> = (0..3).flat_map(|r| (0..lam[r] as usize).map(move |c| (r, c))).collect();
            let (val, cnt) = tableaux(&cells, &z, &mut Vec::new());
            println!("U(3) {} = SU(3) ({}, {}): {} tableaux; at (1, 2, 3): tableaux {}, Weyl ratio {}",
                     tuple(&lam), a, b, cnt, val, ratio);
            assert!(val == ratio && ratio == prev[i] && 2 * cnt == (a + 1) * (b + 1) * (a + b + 2));
            i += 1;
        }
    }
    let mut by_weights = 2 * 6;
    for i in 0..3 { for j in 0..3 { if i != j { by_weights += z[i] * 6 / z[j] } } }
    println!("the 8 at (1, 2, 3) from its weights: (2 + sum z_i/z_j) x det = {} x 6 = {}", by_weights / 6, by_weights);
    assert!(by_weights == 60);
    for zz in [vec![1i64, 2, 3], vec![1, 2, 3, 4], vec![2, 3, 5, 7]] {
        let mut prod = 1;
        for i in 0..zz.len() { for j in i + 1..zz.len() { prod *= zz[i] - zz[j] } }
        let e: Vec<i64> = (0..zz.len() as i64).rev().collect();
        let a_rho = alt(&e, &zz);
        println!("denominator identity at {}: sum over {} reorderings {}, product {}", tuple(&zz), perms(zz.len()).len(), a_rho, prod);
        assert!(a_rho == prod);
    }
    let (mut rot, mut o2) = (0.0, 0.0); // trivial against det on O(2): rotations, then reflections
    for t in ts() {
        let d_rot = t.cos() * t.cos() + t.sin() * t.sin(); // det [[c, -s], [s, c]]
        let d_ref = -t.cos() * t.cos() - t.sin() * t.sin(); // det [[c, s], [s, -c]]
        (rot, o2) = (rot + d_rot / M as f64, o2 + (d_rot + d_ref) / M as f64 / 2.0);
    }
    println!("O(2), not connected: <trivial, det> from rotations alone {}, over all of O(2) {}", f6(rot), f6(o2));
    assert!((rot - 1.0).abs() < 1e-12 && o2.abs() < 1e-12);
    println!("mistake, dropping rho for spin 1: sin 2t / sin t at t -> 0 gives {} states, not {}", f6(chi(1, 0.0)), f6(chi(2, 0.0)));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
spin 1 at t = 1 rad: weights 1 + 2 cos 2 = 0.167706, Weyl ratio sin 3 / sin 1 = 0.167706
<chi_0, chi_n> for n = 0..3, weight (2/pi) sin^2 t: 1.000000, 0.000000, 0.000000, 0.000000
<chi_1, chi_n> for n = 0..3, weight (2/pi) sin^2 t: 0.000000, 1.000000, 0.000000, 0.000000
<chi_2, chi_n> for n = 0..3, weight (2/pi) sin^2 t: 0.000000, 0.000000, 1.000000, 0.000000
<chi_3, chi_n> for n = 0..3, weight (2/pi) sin^2 t: 0.000000, 0.000000, 0.000000, 1.000000
spin 1 norm, flat weight 1/pi: 3.000000; |Delta|^2 without the 1/|W|: 2.000000
four spin-1/2 particles, integral of (2 cos t)^4: 2.000000 spin-0 states
Monte Carlo, 200000 random members of SU(2): mean chi_2^2 = 0.999281 (standard error 0.003156)
P(angle < 45 deg): Monte Carlo 0.090300, Weyl weight 1/4 - 1/(2 pi) = 0.090845
a fair random turn of space is under 90 deg: 2 x 0.090845 = 0.181690; a flat angle says 0.500000
chart, Weyl weight (2/pi) sin^2 t: 0.011, 0.093, 0.236, 0.401, 0.543, 0.626, 0.626, 0.543, 0.401, 0.236, 0.093, 0.011
chart, Monte Carlo density:        0.014, 0.093, 0.238, 0.403, 0.539, 0.625, 0.619, 0.538, 0.400, 0.239, 0.097, 0.015
chart, flat weight 1/pi:           0.318
SU(3), weight |Delta|^2/6: volume 1.000000, <3,3> 1.000000, <8,8> 1.000000, <8,1> 0.000000
SU(3), flat torus average of chi_8^2: 10.000000; multiplicities squared 6 x 1 + 2^2 = 10
colourless states: 3 x 3bar 1.000000, 3 x 3 0.000000, 3 x 3 x 3 1.000000
U(3) (0, 0, 0) = SU(3) (0, 0): 1 tableaux; at (1, 2, 3): tableaux 1, Weyl ratio 1
U(3) (1, 0, 0) = SU(3) (1, 0): 3 tableaux; at (1, 2, 3): tableaux 6, Weyl ratio 6
U(3) (1, 1, 0) = SU(3) (0, 1): 3 tableaux; at (1, 2, 3): tableaux 11, Weyl ratio 11
U(3) (2, 0, 0) = SU(3) (2, 0): 6 tableaux; at (1, 2, 3): tableaux 25, Weyl ratio 25
U(3) (2, 1, 0) = SU(3) (1, 1): 8 tableaux; at (1, 2, 3): tableaux 60, Weyl ratio 60
U(3) (2, 2, 0) = SU(3) (0, 2): 6 tableaux; at (1, 2, 3): tableaux 85, Weyl ratio 85
U(3) (3, 0, 0) = SU(3) (3, 0): 10 tableaux; at (1, 2, 3): tableaux 90, Weyl ratio 90
U(3) (3, 1, 0) = SU(3) (2, 1): 15 tableaux; at (1, 2, 3): tableaux 239, Weyl ratio 239
U(3) (3, 2, 0) = SU(3) (1, 2): 15 tableaux; at (1, 2, 3): tableaux 444, Weyl ratio 444
U(3) (3, 3, 0) = SU(3) (0, 3): 10 tableaux; at (1, 2, 3): tableaux 575, Weyl ratio 575
the 8 at (1, 2, 3) from its weights: (2 + sum z_i/z_j) x det = 10 x 6 = 60
denominator identity at (1, 2, 3): sum over 6 reorderings -2, product -2
denominator identity at (1, 2, 3, 4): sum over 24 reorderings 12, product 12
denominator identity at (2, 3, 5, 7): sum over 24 reorderings 240, product 240
O(2), not connected: <trivial, det> from rotations alone 1.000000, over all of O(2) 0.000000
mistake, dropping rho for spin 1: sin 2t / sin t at t -> 0 gives 2.000000 states, not 3.000000
ALL CHECKS PASS
```

The two outputs match line for line. The Monte Carlo lines match too, because both programs use the same SplitMix64 generator with seed 2026 and the same arithmetic.

### Lean

Lean proves the denominator identity for every $`U(n)`$, and the character formula and orthonormality for $`SU(2)`$, but not the general theorem.

- Take a diagonal point $`z`$ of $`U(n)`$, with $`\rho`$ shifted to $`(n - 1, \dots, 1, 0)`$. Then $`A_\rho = \prod_{i < j} (z_i - z_j)`$, the denominator identity, for every $`n`$.
- At $`(1, 2, 3)`$, $`(1, 2, 3, 4)`$ and $`(2, 3, 5, 7)`$ the denominator identity gives −2, 12 and 240.
- Take the spin-$`n/2`$ character $`\chi_n`$, the sum of $`\cos((n - 2k)\theta)`$ over its $`n + 1`$ weights. Then $`\chi_n \sin\theta = \sin((n + 1)\theta)`$ at every angle $`\theta`$.
- Take spins $`m/2`$ and $`n/2`$. Then $`\chi_m \chi_n`$ averaged against Weyl's weight $`(2/\pi)\sin^2\theta`$ is 1 when $`m = n`$, and 0 otherwise.
- Take the 8 of $`SU(3)`$ as $`U(3)`$'s $`\lambda = (2, 1, 0)`$ at $`z = (1, 2, 3)`$. Then $`A_{\lambda + \rho} = 60\, A_\rho`$, and its 8 weights give $`10 \times 6 = 60`$.
- Take spin 1. Then $`(1 + 2\cos 2\theta)\sin\theta = \sin 3\theta`$, and its norm under Weyl's weight is 1.
- The flat weight $`1/\pi`$ gives spin 1 the norm 3, the usual mistake.
- Take four spin-1/2 particles. Then the average of $`(2\cos\theta)^4`$ under Weyl's weight is 2, their number of spin-0 states.
- Take a fair random turn of space. Then it is under 90° with chance $`1/2 - 1/\pi`$, about 18.17%.

The Monte Carlo runs, the $`SU(3)`$ torus integrals, the tableaux and $`O(2)`$ are left to the Python and Rust checks.

```lean
-- Weyl's character formula, proved: Weyl's denominator identity for U(n) as an alternating sum over all reorderings, the SU(2) character formula and SU(2) orthonormality under Weyl's weight, with the card's worked numbers.
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open Finset Real

theorem prod_Ioi_rev {R : Type*} [CommMonoid R] (n : ℕ) (g : Fin n → Fin n → R) :
    ∏ i : Fin n, ∏ j ∈ Ioi i, g i j = ∏ i : Fin n, ∏ j ∈ Ioi i, g (Fin.rev j) (Fin.rev i) := by
  have key : ∀ g : Fin n → Fin n → R, ∏ i : Fin n, ∏ j ∈ Ioi i, g i j =
      ∏ p ∈ univ.filter (fun p : Fin n × Fin n => p.1 < p.2), g p.1 p.2 := by
    intro g
    rw [Finset.prod_finset_product _ univ (fun i => Ioi i)]
    simp
  rw [key, key]
  refine Finset.prod_nbij' (fun p => (Fin.rev p.2, Fin.rev p.1)) (fun p => (Fin.rev p.2, Fin.rev p.1)) ?_ ?_ ?_ ?_ ?_
  · intro p hp; simp at hp ⊢; exact hp
  · intro p hp; simp at hp ⊢; exact hp
  · intro p _; simp
  · intro p _; simp
  · intro p _; simp

theorem integral_cos_int_mul (k : ℤ) (hk : k ≠ 0) :
    ∫ θ in (0 : ℝ)..π, cos ((k : ℝ) * θ) = 0 := by
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk
  rw [intervalIntegral.integral_comp_mul_left (fun x => cos x) hk', integral_cos]
  simp [sin_int_mul_pi]

theorem sum_perm_eq_det {R : Type*} [CommRing R] (n : ℕ) (f : Fin n → Fin n → R) :
    ∑ σ : Equiv.Perm (Fin n), Equiv.Perm.sign σ • ∏ i : Fin n, f i (σ i) = (Matrix.of f).det := by
  rw [← Matrix.det_transpose, Matrix.det_apply]
  rfl

theorem integral_cos_nat_mul (k : ℕ) (hk : k ≠ 0) :
    ∫ θ in (0 : ℝ)..π, cos ((k : ℝ) * θ) = 0 := by
  simpa using integral_cos_int_mul (k : ℤ) (by omega)

theorem integral_cos_comb (a b c d : ℝ) :
    ∫ θ in (0 : ℝ)..π, (a + b * cos (2 * θ) + c * cos (4 * θ) + d * cos (6 * θ)) = a * π := by
  have h2 : ∫ θ in (0 : ℝ)..π, cos (2 * θ) = 0 := by simp
  have h4 : ∫ θ in (0 : ℝ)..π, cos (4 * θ) = 0 := by simpa using integral_cos_nat_mul 4 (by norm_num)
  have h6 : ∫ θ in (0 : ℝ)..π, cos (6 * θ) = 0 := by simpa using integral_cos_nat_mul 6 (by norm_num)
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul, h2, h4, h6]
  simp
  ring

/-- **Weyl's denominator identity for `U(n)`.** For the diagonal entries `z 0, ..., z (n-1)` of a
member of the torus of `U(n)` (taken in any commutative ring, so the identity holds as polynomials),
`ρ` shifted to `(n - 1, n - 2, ..., 0)`, the alternating sum of `ρ` over the Weyl group, which is
every reordering `σ` with its sign `ε(σ)`, equals the product over positive roots, which is the
Vandermonde product `∏_{i < j} (z i - z j)`:
`∑_σ ε(σ) ∏_i z_i ^ (n - 1 - σ(i)) = ∏_{i < j} (z_i - z_j)`. -/
theorem weyl_denominator_identity_unitary {R : Type*} [CommRing R] (n : ℕ) (z : Fin n → R) :
    ∑ σ : Equiv.Perm (Fin n), Equiv.Perm.sign σ • ∏ i : Fin n, z i ^ (n - 1 - (σ i : ℕ)) =
      ∏ i : Fin n, ∏ j ∈ Ioi i, (z i - z j) := by
  set w : Fin n → R := fun i => z (Fin.rev i) with hw
  have h1 : ∏ i : Fin n, ∏ j ∈ Ioi i, (z i - z j) = (Matrix.vandermonde w).det := by
    rw [Matrix.det_vandermonde, prod_Ioi_rev]
  have h2 : (Matrix.vandermonde w).det =
      ∑ τ : Equiv.Perm (Fin n), Equiv.Perm.sign τ • ∏ i : Fin n, w i ^ (τ i : ℕ) := by
    rw [← Matrix.det_transpose, Matrix.det_apply]
    simp [Matrix.vandermonde_apply]
  rw [h1, h2, ← (Fin.revPerm.permCongr).sum_comp]
  refine Finset.sum_congr rfl fun σ _ => ?_
  congr 1
  · simp only [Equiv.permCongr]
    simp
  · rw [← Equiv.prod_comp Fin.revPerm]
    refine Finset.prod_congr rfl fun i _ => ?_
    simp [hw, Fin.val_rev]
    have := (σ i).isLt
    congr 1
    omega

/-- **Weyl's character formula for `SU(2)`.** The spin-`n/2` character, read off its `n + 1`
weights as `χ_n(θ) = ∑_{k=0}^{n} cos((n - 2k) θ)`, times the Weyl denominator `sin θ`, is the
alternating sum `sin((n + 1) θ)`; so `χ_n = sin((n + 1) θ) / sin θ` wherever `sin θ ≠ 0`, and the
product form holds at every angle. -/
theorem su2_character_formula (n : ℕ) (θ : ℝ) :
    (∑ k ∈ range (n + 1), cos (((n : ℝ) - 2 * k) * θ)) * sin θ = sin ((n + 1) * θ) := by
  set f : ℕ → ℝ := fun k => sin (((n : ℝ) - 2 * k + 1) * θ) with hf
  have hterm : ∀ k : ℕ, cos (((n : ℝ) - 2 * k) * θ) * sin θ = (f k - f (k + 1)) / 2 := by
    intro k
    simp only [hf]
    have e1 : ((n : ℝ) - 2 * k + 1) * θ = ((n : ℝ) - 2 * k) * θ + θ := by ring
    have e2 : ((n : ℝ) - 2 * ((k + 1 : ℕ) : ℝ) + 1) * θ = ((n : ℝ) - 2 * k) * θ - θ := by
      push_cast; ring
    rw [e1, e2, sin_add, sin_sub]
    ring
  rw [Finset.sum_mul, Finset.sum_congr rfl (fun k _ => hterm k), ← Finset.sum_div,
    Finset.sum_range_sub']
  simp only [hf]
  have e3 : ((n : ℝ) - 2 * ((n + 1 : ℕ) : ℝ) + 1) * θ = -((n + 1) * θ) := by push_cast; ring
  rw [e3, sin_neg]
  push_cast
  ring_nf

/-- **The `SU(2)` characters are orthonormal under Weyl's weight.** Averaging the product of the
spin-`m/2` and spin-`n/2` characters over `SU(2)` by Weyl's integration formula, against the weight
`(2/π) sin² θ` on `[0, π]`, gives 1 when `m = n` and 0 otherwise. -/
theorem su2_characters_orthonormal_weyl_weight (m n : ℕ) :
    (2 / π) * ∫ θ in (0 : ℝ)..π, sin θ ^ 2 *
        (∑ k ∈ range (m + 1), cos (((m : ℝ) - 2 * k) * θ)) *
        (∑ k ∈ range (n + 1), cos (((n : ℝ) - 2 * k) * θ)) =
      if m = n then 1 else 0 := by
  have hpt : ∀ θ : ℝ, sin θ ^ 2 *
        (∑ k ∈ range (m + 1), cos (((m : ℝ) - 2 * k) * θ)) *
        (∑ k ∈ range (n + 1), cos (((n : ℝ) - 2 * k) * θ)) =
      (cos ((((m : ℤ) - n : ℤ) : ℝ) * θ) - cos ((((m : ℤ) + n + 2 : ℤ) : ℝ) * θ)) / 2 := by
    intro θ
    have hm := su2_character_formula m θ
    have hn := su2_character_formula n θ
    have : sin θ ^ 2 *
        (∑ k ∈ range (m + 1), cos (((m : ℝ) - 2 * k) * θ)) *
        (∑ k ∈ range (n + 1), cos (((n : ℝ) - 2 * k) * θ)) =
        sin ((m + 1) * θ) * sin ((n + 1) * θ) := by
      rw [← hm, ← hn]; ring
    rw [this]
    have a1 : (((m : ℤ) - n : ℤ) : ℝ) * θ = (m + 1) * θ - (n + 1) * θ := by push_cast; ring
    have a2 : (((m : ℤ) + n + 2 : ℤ) : ℝ) * θ = (m + 1) * θ + (n + 1) * θ := by push_cast; ring
    rw [a1, a2, cos_sub, cos_add]
    ring
  simp_rw [hpt]
  rw [intervalIntegral.integral_div, intervalIntegral.integral_sub
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  rw [integral_cos_int_mul ((m : ℤ) + n + 2) (by omega)]
  split_ifs with h
  · subst h
    simp
  · rw [integral_cos_int_mul ((m : ℤ) - n) (by omega)]
    simp

-- Denominator identity at z = (1, 2, 3): the sum over 6 reorderings is (1 - 2)(1 - 3)(2 - 3) = -2.
example : ∑ σ : Equiv.Perm (Fin 3), Equiv.Perm.sign σ • ∏ i : Fin 3, (![1, 2, 3] i : ℤ) ^ (2 - (σ i : ℕ)) = -2 := by
  rw [weyl_denominator_identity_unitary 3 ![1, 2, 3]]
  decide
-- Denominator identity at z = (1, 2, 3, 4): both sides 12.
example : ∑ σ : Equiv.Perm (Fin 4), Equiv.Perm.sign σ • ∏ i : Fin 4, (![1, 2, 3, 4] i : ℤ) ^ (3 - (σ i : ℕ)) = 12 := by
  rw [weyl_denominator_identity_unitary 4 ![1, 2, 3, 4]]
  decide
-- Denominator identity at z = (2, 3, 5, 7): both sides 240.
example : ∑ σ : Equiv.Perm (Fin 4), Equiv.Perm.sign σ • ∏ i : Fin 4, (![2, 3, 5, 7] i : ℤ) ^ (3 - (σ i : ℕ)) = 240 := by
  rw [weyl_denominator_identity_unitary 4 ![2, 3, 5, 7]]
  decide
-- The 8 of SU(3) as U(3)'s λ = (2, 1, 0) at z = (1, 2, 3): the alternating sum of λ + ρ = (4, 2, 0)
-- is 60 times the alternating sum of ρ = (2, 1, 0), so Weyl's ratio is 60.
example : ∑ σ : Equiv.Perm (Fin 3), Equiv.Perm.sign σ • ∏ i : Fin 3, (![1, 2, 3] i : ℤ) ^ (![4, 2, 0] (σ i)) =
    60 * ∑ σ : Equiv.Perm (Fin 3), Equiv.Perm.sign σ • ∏ i : Fin 3, (![1, 2, 3] i : ℤ) ^ (![2, 1, 0] (σ i)) := by
  rw [sum_perm_eq_det 3 (fun i j => (![1, 2, 3] i : ℤ) ^ (![4, 2, 0] j)),
    sum_perm_eq_det 3 (fun i j => (![1, 2, 3] i : ℤ) ^ (![2, 1, 0] j)),
    Matrix.det_fin_three, Matrix.det_fin_three]
  simp
-- The same 60 from the 8 weights: (2 + Σ_{i ≠ j} z_i / z_j) × det = 10 × 6.
example : (2 + (1 / 2 + 1 / 3 + 2 / 1 + 2 / 3 + 3 / 1 + 3 / 2) : ℚ) * (1 * 2 * 3) = 60 := by
  norm_num
-- Spin 1: the weights 1 + 2 cos 2θ times sin θ give sin 3θ.
example (θ : ℝ) : (1 + 2 * cos (2 * θ)) * sin θ = sin (3 * θ) := by
  rw [show 3 * θ = 2 * θ + θ by ring, sin_add, sin_two_mul, cos_two_mul]
  ring
-- Spin 1 has norm 1 under Weyl's weight (2/π) sin² θ.
example : (2 / π) * ∫ θ in (0 : ℝ)..π, sin θ ^ 2 * (1 + 2 * cos (2 * θ)) ^ 2 = 1 := by
  have hχ : ∀ θ : ℝ, ∑ k ∈ range (2 + 1), cos ((((2 : ℕ) : ℝ) - 2 * k) * θ) = 1 + 2 * cos (2 * θ) := by
    intro θ
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    push_cast
    have : ((2 : ℝ) - 2 * 2) * θ = -(2 * θ) := by ring
    rw [this, cos_neg]
    ring_nf
    simp
    ring
  have h := su2_characters_orthonormal_weyl_weight 2 2
  simp only [hχ] at h
  have e : (∫ θ in (0 : ℝ)..π, sin θ ^ 2 * (1 + 2 * cos (2 * θ)) ^ 2) =
      ∫ θ in (0 : ℝ)..π, sin θ ^ 2 * (1 + 2 * cos (2 * θ)) * (1 + 2 * cos (2 * θ)) := by
    congr 1
    funext θ
    ring
  rw [e, h]
  simp
-- The usual mistake: the flat weight 1/π gives spin 1 norm 3, the squared multiplicities 1 + 1 + 1.
example : (1 / π) * ∫ θ in (0 : ℝ)..π, (1 + 2 * cos (2 * θ)) ^ 2 = 3 := by
  have hpt : ∀ θ : ℝ, (1 + 2 * cos (2 * θ)) ^ 2 =
      3 + 4 * cos (2 * θ) + 2 * cos (4 * θ) + 0 * cos (6 * θ) := by
    intro θ
    rw [show 4 * θ = 2 * (2 * θ) by ring, cos_two_mul (2 * θ)]
    ring
  simp_rw [hpt]
  rw [integral_cos_comb]
  field_simp
-- Four spin-1/2 particles: the average of (2 cos θ)^4 under Weyl's weight is 2 spin-0 states.
example : (2 / π) * ∫ θ in (0 : ℝ)..π, sin θ ^ 2 * (2 * cos θ) ^ 4 = 2 := by
  have hpt : ∀ θ : ℝ, sin θ ^ 2 * (2 * cos θ) ^ 4 =
      1 + (1 / 2) * cos (2 * θ) + (-1) * cos (4 * θ) + (-1 / 2) * cos (6 * θ) := by
    intro θ
    rw [show 6 * θ = 3 * (2 * θ) by ring, cos_three_mul, show 4 * θ = 2 * (2 * θ) by ring,
      cos_two_mul (2 * θ), cos_two_mul θ, sin_sq]
    ring
  simp_rw [hpt]
  rw [integral_cos_comb]
  field_simp
-- A fair random turn of space is under 90° with chance 2 × (2/π) ∫_0^{π/4} sin² θ dθ = 1/2 - 1/π.
example : 2 * ((2 / π) * ∫ θ in (0 : ℝ)..(π / 4), sin θ ^ 2) = 1 / 2 - 1 / π := by
  rw [integral_sin_sq]
  simp only [sin_zero, cos_zero, sin_pi_div_four, cos_pi_div_four]
  have h2 : (√2 / 2) * (√2 / 2) = (1 / 2 : ℝ) := by
    rw [div_mul_div_comm, Real.mul_self_sqrt (by norm_num)]; norm_num
  rw [h2]
  field_simp
  ring

#print axioms prod_Ioi_rev
#print axioms integral_cos_int_mul
#print axioms sum_perm_eq_det
#print axioms integral_cos_nat_mul
#print axioms integral_cos_comb
#print axioms weyl_denominator_identity_unitary
#print axioms su2_character_formula
#print axioms su2_characters_orthonormal_weyl_weight
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'prod_Ioi_rev' depends on axioms: [propext, Classical.choice, Quot.sound]
'integral_cos_int_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'sum_perm_eq_det' depends on axioms: [propext, Classical.choice, Quot.sound]
'integral_cos_nat_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'integral_cos_comb' depends on axioms: [propext, Classical.choice, Quot.sound]
'weyl_denominator_identity_unitary' depends on axioms: [propext, Classical.choice, Quot.sound]
'su2_character_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'su2_characters_orthonormal_weyl_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first:** does the Monte Carlo agreement depend on luck? Change `state = 2026` to `state = 7`. The third decimal moves, and both estimates stay within four standard errors, so the run still passes.
> - **Guess first:** how fine must the $`SU(3)`$ grid be? Change `G = 24` to `G = 6`. The norm of the 8 comes out at 3.000000 and three quarks show 2 colourless states: the grid is too coarse to be exact, and the assert stops the run.
> - **Guess first:** what does the weight do? In `su2`, change `4 * sin(t) ** 2` to `2`, the flat average. The first row reads 1, 0, 1, 0: without the weight, the trivial character and spin 1 are no longer perpendicular, and the assert stops the run.

---

## The usual mistake

> [!warning]
> **Averaging over the torus as if it were the whole group.** A character is fixed by its values on the torus, but its average is not the torus average. With the flat weight, spin 1 has norm 3 and the 8 of $`SU(3)`$ has norm 10: each counts the squared multiplicities, not the representation. The weight $`|\Delta|^2/|W|`$ is what turns the torus into a fair sample of the group.
>
> - **Forgetting the $`1/|W|`$.** On $`SU(2)`$ each conjugacy class meets the torus at $`\theta`$ and at $`-\theta`$. Without the division the spin-1 norm is 2.
> - **Dropping $`\rho`$.** The ratio $`\sin 2\theta/\sin\theta = 2\cos\theta`$ gives 2 states at $`\theta \to 0`$, spin 1/2, not spin 1's 3.
> - **Using the torus on a group that is not connected.** On $`O(2)`$ the trivial and determinant characters agree on all rotations, so the torus says their inner product is 1; over the whole group it is 0.

---

## Where you meet it in real life

- **Counting spin states.** The number of ways four spin-1/2 particles combine to total spin 0 is the average of $`\chi_1^4 = (2\cos\theta)^4`$ against Weyl's weight: 2. Invariant states are counted this way without writing any of them down.
- **Colour in particle physics.** The same averages over $`SU(3)`$ give the colourless states: 1 for a quark with an antiquark, 0 for two quarks, 1 for three quarks. That matches mesons and baryons, as on [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md), now by integration.
- **Random orientations and random matrices.** Simulating a tumbling body or a camera gimbal needs fair random rotations, and a flat angle overweights small turns: 50% against the true 18.17% under 90°. For $`U(n)`$ the weight $`\prod_{i<j}|z_i - z_j|^2`$ is the joint law of the eigenvalues of a fair random unitary matrix. The eigenvalues repel each other: the weight vanishes when two meet. This is the integration formula read as probability.

> **Say it back**
> On a compact connected Lie group, a class function's average equals its average over the maximal torus against the weight $`|\Delta|^2/|W|`$, because conjugacy classes have size $`|\Delta|^2`$ and each meets the torus $`|W|`$ times. On $`SU(2)`$ that weight is $`(2/\pi)\sin^2\theta`$. A character times $`\Delta`$ is a signed sum that flips under reorderings, so it is built from alternating sums, led by $`A_{\lambda+\rho}`$ with coefficient 1. A character's norm is 1, so the integration formula leaves no room for any other term, and $`\chi_\lambda = A_{\lambda+\rho}/A_\rho`$. The trivial case is the denominator identity, and for $`U(n)`$ the characters are Schur polynomials.

---

## What this builds on

- [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md): the highest weight, $`\rho`$, the statement of the character formula and the 60 at $`(1, 2, 3)`$ that this card proves.
- [Root systems and Dynkin diagrams](../08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md): the Weyl group, its reflections and the fact that a simple reflection reorders the other positive roots.
- [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md): the spin-$`n/2`$ representations and their $`n + 1`$ weights, whose character is the $`SU(2)`$ example.
- [Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md): the fair volume on the group and on the torus that both sides of the integration formula use.
- [Peter-Weyl](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/04-peter-weyl-theorem.md): characters are orthonormal and span the class functions, used in Steps 2 and 5.
- [Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md): why irreducible characters have norm 1, first for finite groups.

## Where this goes next

- [Weight multiplicities](03-weight-multiplicities-freudenthal-and-kostant.md): the multiplicities $`m_\mu`$ inside the character, by Freudenthal's and Kostant's formulas, with a second, algebraic proof through the Casimir.
- [Lie algebra cohomology](04-lie-algebra-cohomology-and-whitehead-lemmas.md): an algebraic proof of complete reducibility (every finite-dimensional representation splits into irreducible pieces), which a compact group gets by averaging over Haar measure ([Peter-Weyl](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/04-peter-weyl-theorem.md)).
- [Affine Kac-Moody algebras](05-kac-moody-and-affine-lie-algebras.md): an infinite Weyl group, where the denominator identity becomes the Macdonald identities, such as Jacobi's triple product.

The character formula lists each weight's multiplicity only implicitly, as the coefficients of a ratio; how to read those whole numbers off directly is the question it leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Weyl, Hermann. "Theorie der Darstellung kontinuierlicher halb-einfacher Gruppen durch lineare Transformationen. II." *Mathematische Zeitschrift* 24, 328–376 (1926). [DOI 10.1007/BF01216788](https://doi.org/10.1007/BF01216788). The original integration formula and character formula, proved by integrating over the group.
- Hall, Brian C. *Lie Groups, Lie Algebras, and Representations*, 2nd ed. Springer, 2015. [DOI 10.1007/978-3-319-13467-3](https://doi.org/10.1007/978-3-319-13467-3). Chapter 11, compact Lie groups and maximal tori, with the torus theorem and the integration formula; chapter 12, the compact group approach to the character formula.
- Bröcker, Theodor, and Tammo tom Dieck. *Representations of Compact Lie Groups*. Springer, 1985. [DOI 10.1007/978-3-662-12918-0](https://doi.org/10.1007/978-3-662-12918-0). Chapter IV, the maximal torus; chapter VI, irreducible characters and weights.
- Fulton, William, and Joe Harris. *Representation Theory: A First Course*. Springer, 1991. [DOI 10.1007/978-1-4612-0979-9](https://doi.org/10.1007/978-1-4612-0979-9). Lecture 24, Weyl's character formula; Appendix A, Schur polynomials as determinant ratios and as sums over tableaux.
