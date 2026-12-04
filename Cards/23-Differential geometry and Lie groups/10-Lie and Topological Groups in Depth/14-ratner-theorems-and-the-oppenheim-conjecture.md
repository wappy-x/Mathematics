# Ratner's theorems in outline: orbits of a unipotent flow close up only on homogeneous pieces, and Margulis's theorem that an irrational indefinite quadratic form in 3 or more variables takes values near 0 at whole-number points

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Ratner's theorems in outline

---

## General Overview

Take the expression $`Q(x, y, z) = x^2 + y^2 - \sqrt{2}\,z^2`$ and feed it whole numbers. At (93, 155, 152) the two sides nearly cancel: 93² + 155² = 32674, while √2 × 152² = 32673.990145. The difference is 0.009855.

Search further and it gets smaller. Over every whole-number point with each coordinate at most 3000 in size, the smallest value of |Q| is 0.001324. It can never reach 0: that would make √2 a fraction. So the values creep towards 0 without landing on it.

Change √2 to 2 and the creeping stops. Now Q has whole-number coefficients, so every value is a whole number. A value that is not 0 is at least 1 in size.

In 1986 Grigory Margulis proved that the creeping never stops. Any **quadratic form** (a sum of squares and cross products with fixed coefficients) in three or more variables that cannot be rewritten with fewer variables (nondegenerate), takes both signs, and is not a multiple of a form with whole-number coefficients, gets as close to 0 as you like at whole-number points. That was the **Oppenheim conjecture**, open since 1929.

The proof is not number theory. It moves the question into a space of lattices and watches a group of matrices act there. The key motion is a **unipotent flow**: a one-parameter family of matrices whose entries are polynomials in the time. Marina Ratner's theorems of 1990–1991 say that such flows are rigid: every orbit fills out a smooth, symmetric piece, never a fractal.

**Orbits of a unipotent flow on a space of the form Γ\G are always dense in a closed homogeneous piece and spread evenly over it, and applied to the lattice space of a quadratic form, that rigidity forces an irrational indefinite form in three or more variables to take values arbitrarily close to 0 at nonzero whole-number points.**

**What kind of fact this is:** Ratner's three theorems (1990–1991) and Margulis's theorem (1986) are theorems, stated here with their sources and sketched, not proved. Hedlund's theorem (1936) is a theorem, checked here in numbers on one compact surface. The search up to 3000 is evidence only: no finite search proves that the values keep shrinking.

### The picture: the smallest |Q| keeps falling

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Smallest |Q| over nonzero whole-number points in a box"
    x-axis "Box size N: every coordinate between -N and N" ["10", "30", "100", "300", "1000", "3000"]
    y-axis "Smallest |Q|, no unit" 0 --> 0.3
    line [0.272078, 0.038672, 0.038672, 0.009855, 0.003465, 0.001324]
```

The line is $`x^2 + y^2 - \sqrt{2}\,z^2`$, falling past 0.01 once the box reaches 155. The rational form $`x^2 + y^2 - 2z^2`$ would sit at 1.000000 for every box, far off the top of this scale. A box of 100 is not enough for the irrational form to go below 0.01: its best there is 0.038672, at (1, 19, 16). The code prints every point.

---

## The formula

Notation first, in words. G is a Lie group of matrices, such as SL(3, ℝ), the 3 by 3 real matrices of determinant 1. Γ (gamma) is a **lattice** in G: a discrete subgroup such that the space Γ\G has finite volume. A point p of Γ\G is a **coset** Γg: the matrix g, with two matrices counted as the same point when one is an element of Γ times the other. (The letter p keeps x, y, z for whole numbers.) A **unipotent flow** is a family $`u_t = \exp(tX)`$ with $`X`$ a **nilpotent** matrix ($`X^k = 0`$ for some whole number k), acting by $`p \mapsto p u_t`$. Here H names a subgroup, not mean curvature, and T is a time, not a tangent.

Ratner's orbit-closure theorem, the statement that covers Margulis's case:

```math
\overline{p\,U} = p\,H, \quad \text{with } U \subseteq H \subseteq G \text{ closed and } p H \text{ of finite } H\text{-invariant volume}
```

**Read it aloud:** the closure of the orbit of a point under a unipotent group U is the orbit of that point under a larger closed subgroup H, and that orbit carries a finite volume.

Margulis's theorem, the payoff:

```math
n \ge 3,\ Q \text{ indefinite, nondegenerate, not a multiple of a rational form} \implies \inf_{v \in \mathbb{Z}^n,\ v \ne 0} \lvert Q(v)\rvert = 0
```

**Read it aloud:** in three or more variables, an indefinite form that is not secretly rational has whole-number values as close to 0 as you like.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`Q`$ | a quadratic form: squares and cross products with fixed coefficients | $`x^2 + y^2 - \sqrt{2}\,z^2`$ | — |
| $`x, y, z`$; $`v`$, $`v^*`$; $`c`$ | whole-number inputs; $`v`$ is the point (x, y, z); $`v^*`$ is a target vector in the proof, with target value $`c = Q_0(v^*)`$ | (93, 155, 152) | larger points reach smaller values |
| $`N`$ | box size: each coordinate between −N and N | 100, then 300 | smallest $`\lvert Q\rvert`$ falls, roughly like 1/N |
| $`n`$; $`\varphi`$ | number of variables; φ = (1 + √5)/2, the golden ratio | 3 | at n = 2 the theorem fails |
| $`G`$; $`g`$ | the big matrix group; one matrix in it | SL(3, ℝ); SL(2, ℝ) for surfaces, with house example g = `[[2, 1], [1, 1]]` | — |
| $`\Gamma`$; $`\Gamma\backslash G`$; $`p`$ | a lattice: discrete, with finite-volume quotient; the space the flow runs on; a point $`\Gamma g`$ of it | SL(3, ℤ), giving lattices in ℝ³ of covolume 1 (basic cell of volume 1); the triangle group | — |
| $`u_t`$ or $`u(s)`$, $`U`$, $`X`$, $`k`$ | unipotent flow at time t or s, its group, and the nilpotent X with $`u_t = \exp(tX)`$ and $`X^k = 0`$ | $`[[1, t], [0, 1]]`$, the horocycle flow; X = `[[0, -1, 1], [1, 0, 0], [1, 0, 0]]` in SO(2, 1) | orbit drifts polynomially, not exponentially |
| $`H`$; $`h`$; $`L`$ | the closed subgroup whose orbit is the closure; one element of it; in the proof, the larger group whose orbit is the closure of $`H\Lambda`$ | SO(2, 1) or all of G | bigger H, bigger closure |
| $`\mathrm{SO}(Q)`$ | the matrices that keep Q unchanged | a copy of SO(2, 1) | — |
| $`w`$, $`Q_0`$, $`g_Q`$, $`\Lambda`$; $`a`$, $`b`$ | new variable w = 2^(1/4) z; the form x² + y² − w²; the matrix diag(1, 1, 2^(1/4)); the lattice $`g_Q\mathbb{Z}^3`$; a = w + y and b = w − y, so $`Q_0 = x^2 - ab`$ | $`Q_0`$ = 0.009855 at the record point | — |
| $`T`$ | how long the orbit has run | 100, 1000, 10000 | time shares settle on area shares |
| $`\mu`$; $`\varepsilon`$ | the H-invariant volume on $`pH`$, as a probability; any small positive tolerance | area on the triangle | smaller ε needs a larger box |

### When it holds

- **Unipotent, not diagonal.** The house example $`g`$ = `[[2, 1], [1, 1]]` has trace 3 and stretches its geodesic by 1.924847 per step. Flows by such matrices (geodesic flows) have orbit closures that can be fractal, so Ratner says nothing about them.
- **Compact, for "every orbit is dense".** Ratner needs only a lattice (finite volume), and allows closed orbits. The modular surface Γ\G with Γ = SL(2, ℤ) has finite area but is not compact. There the horocycle through i closes after time 1 and never rises above height 2, a region holding 0.477465 of the area. That orbit is closed (H = U), not dense: Hedlund's density needs compactness.
- **Three or more variables.** The binary form $`x^2 - \varphi^2 y^2`$, with φ the golden ratio, is irrational and indefinite, yet its smallest value over a box of 1000 is 1.000000.
- **Indefinite.** The definite form $`x^2 + y^2 + \sqrt{2}\,z^2`$ has smallest nonzero value 1.000000: positive terms cannot cancel.
- **Not a multiple of a rational form.** $`x^2 + y^2 - 2z^2`$ takes only whole-number values, so 0 or at least 1.

---

## Why it works

### Step 0: slow drift forces symmetric closures

Two nearby points under a geodesic flow separate exponentially: by a factor $`e^{1.924847}`$ per step for the house example. That leaves room for orbits to trace fractal sets.

Two nearby points under a unipotent flow separate only polynomially. The matrix $`[[1, t], [0, 1]]`$ has trace 2, and its entries grow like t. So the gap between two orbits grows slowly, and grows mostly along a direction that commutes with the flow. Ratner turned this "polynomial divergence" into a proof that any invariant measure must be invariant under a larger group. Keep enlarging, and the measure is the volume on a closed orbit of a subgroup H. That is the whole idea; the work is in making it rigorous.

### Step 1: Hedlund's theorem, in numbers

A **horocycle** in the upper half-plane is a horizontal line Im z = constant, or its image under SL(2, ℝ) ([SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md)). Moving along it at unit hyperbolic speed is the flow by $`[[1, t], [0, 1]]`$. Hedlund proved in 1936 that on a compact hyperbolic surface every horocycle is dense. Furstenberg sharpened it in 1973: every horocycle spends time in each region in proportion to its area.

The check uses the triangle with angles π/7, π/2 and π/3. Its area is π − π/7 − π/2 − π/3 = π/42 = 0.074800 by Gauss–Bonnet, and 0.074800 again by integrating the area element in the disc. Reflections in its three sides tile the hyperbolic plane. A compact surface of genus 3 has area 4π(3 − 1) = 25.132741, exactly 336 such triangles, and the reflections fold that surface onto one triangle. A horocycle spread evenly on the surface is spread evenly on the triangle.

The triangle is cut into five bands by distance from its π/7 corner, each holding 0.2 of the area. The horocycle Im z = 1 runs for time T, and each moment is folded into the triangle:

```
Share of time in the most and least visited band at each T; one block = 0.01; target 0.20 each.

T = 100     band 1   0.2295  ███████████████████████
            band 3   0.1663  █████████████████
T = 1000    band 2   0.2050  █████████████████████
            band 4   0.1961  ████████████████████
T = 10000   band 1   0.1978  ████████████████████
            band 4   0.2018  ████████████████████
```

The worst band misses its 0.2 by 0.0337 at T = 100, 0.0050 at T = 1000 and 0.0022 at T = 10000. Every band is visited, as density demands, and the shares settle on the areas, as equidistribution demands.

### Step 2: Ratner's three theorems

Let G be a Lie group, Γ a lattice in G, and U a group generated by unipotent one-parameter flows. Ratner proved three statements, in this order of logic:

1. **Measure classification** (Raghunathan's measure conjecture; Annals of Mathematics, 1991). Every ergodic U-invariant probability measure on Γ\G (one that cannot be split into two invariant pieces) is the H-invariant volume on a closed orbit pH, for some closed subgroup H containing U.
2. **Orbit closures** (Raghunathan's topological conjecture; Duke Mathematical Journal, 1991). The closure of every U-orbit is a closed orbit pH of finite volume.
3. **Equidistribution** (same Duke paper). For every continuous bounded f, the time average along a one-parameter unipotent orbit tends to the space average over its closure:

```math
\lim_{T \to \infty} \frac{1}{T} \int_0^T f(p u_t)\, dt = \int_{pH} f \, d\mu
```

This is Birkhoff's theorem ([Birkhoff's ergodic theorem](../../10-Measure%20and%20integration/12-Ergodic%20Theory/04-birkhoff-pointwise-ergodic-theorem.md)) for every start, not almost every. Step 1 checked it for G = SL(2, ℝ), where H = G.

The proofs are long; this card states them, and Morris's book in the Sources gives the full route.

### Step 3: Margulis's reduction of Oppenheim to an orbit

Write $`w = 2^{1/4} z`$, so $`Q(x, y, z) = x^2 + y^2 - w^2 = Q_0(x, y, w)`$. The integer points (x, y, z) become the points of a lattice $`\Lambda = g_Q\,\mathbb{Z}^3`$, with $`g_Q = \mathrm{diag}(1, 1, 2^{1/4})`$. Rescaled to determinant 1, it scales every value by the same constant, which does not change whether values approach 0.

The group $`H = \mathrm{SO}(Q_0)`$, a copy of SO(2, 1), keeps $`Q_0`$ unchanged. Moving Λ by any h in H gives a lattice $`h\Lambda`$ with the same set of values. So the question is about the orbit $`H\Lambda`$ in the space SL(3, ℝ)/SL(3, ℤ) of all lattices of covolume 1. Lattices are written $`g\mathbb{Z}^3`$, so here the group acts on the left of G/Γ; sending each matrix to its inverse matches this with Γ\G and the right action of Step 2.

```mermaid
flowchart TB
    A["Q at whole-number points<br/>values near 0?"] --> B["lattice Λ = g_Q Z³<br/>same values under Q0"]
    B --> C{"orbit H Λ closed?"}
    C -->|"yes"| D["Q is a multiple of a rational form<br/>values stay a fixed gap from 0"]
    C -->|"no"| E["Dani-Margulis 1989, or Ratner: closure is a bigger group orbit<br/>SO(2, 1) is maximal, so the orbit is dense"]
    E --> F["some hΛ has a vector near a chosen v*<br/>Q(v) = Q0(h g_Q v) is near Q0(v*)"]
```

<details>
<summary>The argument in five steps</summary>

1. **Closed means rational.** If $`H\Lambda`$ is closed, then H ∩ (the stabiliser of Λ) is a lattice in H. The Borel density theorem says such a lattice is not trapped in any smaller set cut out by polynomial equations (it is Zariski dense). Its matrices have whole-number entries after the change of variables, so SO(Q) is cut out by equations with rational coefficients, and Q is a multiple of a form with rational coefficients. The converse, rational means closed, is the Borel–Harish-Chandra theorem.

2. **Not closed means dense.** H is generated by unipotent flows. The closure of $`H\Lambda`$ is an orbit $`L\Lambda`$ of a closed subgroup L with $`H \subseteq L \subseteq \mathrm{SL}(3, \mathbb{R})`$. SO(2, 1) is a maximal connected subgroup, so L is H or everything. L = H would mean closed, so L is everything and the orbit is dense. Dani and Margulis proved this "closed or dense" statement in 1989; Ratner's orbit-closure theorem gives it again as a special case.

3. **Pick a target.** Choose any real number c and a vector $`v^*`$ with $`Q_0(v^*) = c`$.

4. **Use density.** Some lattice $`h\Lambda`$ comes as close as we like to a lattice that contains $`v^*`$. So $`h g_Q v`$ lies near $`v^*`$ for some integer vector v, and $`Q(v) = Q_0(g_Q v) = Q_0(h g_Q v)`$ lies near c.

5. **Take c = 0.** Pick $`v^* \ne 0`$ on the cone $`Q_0 = 0`$, say (1, 0, 1). Then $`h g_Q v`$ is near $`v^*`$, which is far from 0, so v is not 0, and |Q(v)| is below any ε.

Margulis's own proof (1986) came before Ratner's theorems and took a different road. He proved that an SO(2, 1)-orbit which stays in a bounded part of the space of lattices is closed. If |Q| stayed above some ε at every nonzero whole-number point, then no lattice $`h\Lambda`$ would contain a vector shorter than $`\sqrt\varepsilon`$, since $`\lvert Q_0(u)\rvert \le \lvert u\rvert^2`$ for every vector u. By Mahler's criterion (lattices of covolume 1 with no short vectors form a bounded set), the orbit would stay bounded, so it would be closed, and step 1 would make Q rational. Dani and Margulis's "closed or dense" theorem then gave values near every c, even at primitive points (coordinates sharing no factor).

</details>

### Step 4: the unipotent inside SO(2, 1)

Write a = w + y and b = w − y, so $`Q_0 = x^2 - ab`$. The map x ↦ x + sb, a ↦ a + 2sx + s²b, b ↦ b keeps $`x^2 - ab`$: expanding, the s terms and s² terms cancel. In (x, y, w) it is $`u(s) = I + sX + \tfrac{s^2}{2}X^2`$ with X = `[[0, -1, 1], [1, 0, 0], [1, 0, 0]]` and $`X^3 = 0`$. The entries are polynomials in s: this is the unipotent flow the proof uses.

Starting at the record point (93, 155, 152), which is (93, 155, 2^(1/4) × 152) in (x, y, w), u(0.5) moves it to (105.8797, 204.7199, 230.4794) and u(3) to (170.2784, 549.9177, 575.6771), both in (x, y, w). Both still give $`Q_0`$ = 0.009855.

### Step 5: why two variables are not enough

For n = 2 the group SO(1, 1) is diagonal, a geodesic flow with no unipotent part, and Ratner has nothing to say. The numbers agree. For $`x^2 - \varphi^2 y^2 = (x - \varphi y)(x + \varphi y)`$, the first factor is at least about $`1/(\sqrt{5}\,y)`$ because φ is badly approximable ([Chasing an algebraic number with fractions](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/10-diophantine-approximation-liouville-to-roth.md)). The second is about $`2\varphi y`$, so the product stays bounded away from 0. The box search finds 1.000000 at (1, 0).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| squares of x and y | 93² + 155² | 32674 |
| square of z | 152² | 23104 |
| times √2 | √2 × 23104 | 32673.990145 |
| Q at (93, 155, 152) | 32674 − 32673.990145 | **0.009855** |
| first box below 0.01 | the largest coordinate of the point | 155 |
| scale check | N × smallest $`\lvert Q\rvert`$ at N = 300 | 2.956 |

The point (93, 155, 152) sits within 0.01 of the light-cone $`x^2 + y^2 = \sqrt{2}\,z^2`$, and Margulis's theorem says ever closer points exist forever.

Why about 1/N: a box of size N holds about $`(2N+1)^3`$ points, while Q on it takes values between $`-\sqrt{2}\,N^2`$ and $`2N^2`$. If those values were spread evenly, neighbours near 0 would sit about $`N^2/N^3 = 1/N`$ apart, up to a constant that this count does not fix. The printed N × min is 2.956, 3.465 and 3.972 at N = 300, 1000 and 3000: the order 1/N fits. This is a heuristic, not a theorem: for three variables the precise counts can carry extra logarithms.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Rational coefficients, $`x^2 + y^2 - 2z^2`$ | smallest nonzero $`\lvert Q\rvert`$ = 1.000000; Q(1, 1, 1) = 0 | values are whole numbers, so no creep |
| Two variables, $`x^2 - \varphi^2 y^2`$ | smallest $`\lvert Q\rvert`$ = 1.000000 at (1, 0) | SO(1, 1) has no unipotents |
| Definite, $`x^2 + y^2 + \sqrt{2}\,z^2`$ | smallest $`\lvert Q\rvert`$ = 1.000000 | positive terms cannot cancel |
| Non-compact surface, the modular surface | time above height 2 = 0.000000, area share 0.477465 | the horocycle through i is closed |

The code prints all four.

---

## Code, from first principles, and it actually runs

The scripts take three roads. Part 1 finds the smallest |Q| by brute force over the 1030301 points with 0 ≤ x, y, z ≤ 100, which covers the whole box of 100 because signs do not change Q, and, separately, by trying only the two z values nearest $`\sqrt{(x^2+y^2)/\sqrt 2}`$ for each (x, y); the two agree, and the second runs on to 3000. A third search tries only the two x values nearest the cone for each (y, z), finds the same minima for the boxes of 300, 1000 and 3000, and confirms that they fall strictly. Part 2 checks that the sampled curve is a horocycle (in the disc, a circle touching the edge at 1), folds it into the π/7, π/2, π/3 triangle by reflections and compares its time shares with areas found by Gauss–Bonnet and by Simpson's rule. Part 3 builds the unipotent u(s), checks $`X^3 = 0`$, and checks Q is unchanged. The two-variable case is a full search of the box. Nothing random is used.

### Python

```python
# Ratner's theorems and the Oppenheim conjecture -- the check behind the card.
# Standard library only.  Part 1 hunts small values of Q = x^2 + y^2 - sqrt2 z^2
# at whole-number points by two roads.  Part 2 runs a horocycle on a compact
# hyperbolic triangle and compares the time it spends in five bands with their
# areas.  Part 3 checks a unipotent matrix keeps Q.  Then the broken cases.
import math
R2, PHI = math.sqrt(2.0), (1.0 + math.sqrt(5.0)) / 2.0
def brute_min(N, a, b, c):              # road 1: every point of the box (signs don't matter)
    best = (1e18, 0, 0, 0)
    for x in range(N + 1):
        for y in range(N + 1):
            for z in range(N + 1):
                q = abs(a * x * x + b * y * y + c * z * z)
                if (x, y, z) != (0, 0, 0) and 1e-9 < q < best[0]:
                    best = (q, x, y, z)
    return best
def records(N):                         # road 2: for each x <= y, only the two z nearest the cone
    best = {}
    for x in range(N + 1):
        for y in range(x, N + 1):
            s = x * x + y * y
            z0 = int(math.sqrt(s / R2))
            for z in (z0, z0 + 1):
                k = max(y, z)
                if 0 < k <= N:
                    q = abs(s - R2 * z * z)
                    if q < best.get(k, (1e18,))[0]:
                        best[k] = (q, x, y, z)
    out, m = [], 1e18
    for k in sorted(best):
        if best[k][0] < m:
            m = best[k][0]
            out.append((k,) + best[k])
    return out
def box_min(recs, N):
    return [r for r in recs if r[0] <= N][-1]
def solve_x(N):                         # road 3: for each (y, z), only the two x nearest the cone
    best = 1e18
    for y in range(N + 1):
        for z in range(N + 1):
            t = R2 * z * z - y * y
            x0 = int(math.sqrt(t)) if t > 0 else 0
            for x in (x0, x0 + 1):
                if 0 < max(x, y, z) and x <= N and abs(x * x - t) < best: best = abs(x * x - t)
    return best
recs = records(3000)
print("Part 1: Q = x^2 + y^2 - sqrt2 z^2, smallest |Q| over nonzero points with |x|,|y|,|z| <= N")
for r in recs:
    print(f"record at N = {r[0]:4d}: (x, y, z) = ({r[2]}, {r[3]}, {r[4]}), |Q| = {r[1]:.6f}")
for N in (10, 30, 100, 300, 1000, 3000):
    r = box_min(recs, N)
    print(f"box N = {N:4d}: min |Q| = {r[1]:.6f}, N x min = {N * r[1]:.3f}")
b100 = brute_min(100, 1.0, 1.0, -R2)
print(f"brute force over the 1030301 points with 0 <= x, y, z <= 100 (signs do not change Q): min |Q| = {b100[0]:.6f} at {b100[1:]}")
x, y, z = 93, 155, 152
print(f"by hand: {x}^2 + {y}^2 = {x*x + y*y}, {z}^2 = {z*z}, sqrt2 x {z*z} = {R2 * z * z:.6f}")
assert abs(b100[0] - box_min(recs, 100)[1]) < 1e-12           # two roads, one minimum
assert box_min(recs, 300)[1] < 0.01 < box_min(recs, 100)[1]   # below 0.01 needs a box past 100
third = [solve_x(N) for N in (300, 1000, 3000)]
print("solving for x from each (y, z) instead: min |Q| for N = 300, 1000, 3000: " + ", ".join(f"{m:.6f}" for m in third))
assert all(abs(m - box_min(recs, N)[1]) < 1e-12 for m, N in zip(third, (300, 1000, 3000)))  # roads 2 and 3 agree
assert third[0] > third[1] > third[2]                          # the minimum falls strictly as the box grows
# Part 2: the (pi/7, pi/2, pi/3) triangle in the Poincare disc; sides: real axis, ray at pi/7, circle
A = math.pi / 7
coshc = math.cos(math.pi / 3) / math.sin(A)                   # hyperbolic law of cosines, beta = pi/2
coshb = (math.cos(math.pi / 2) + math.cos(A) * math.cos(math.pi / 3)) / (math.sin(A) * math.sin(math.pi / 3))
tb = math.sqrt((coshc - 1) / (coshc + 1))                      # disc radius of vertex B, tanh(c/2)
tc = math.sqrt((coshb - 1) / (coshb + 1))                      # disc radius of vertex C
D = (tb * tb + 1) / (2 * tb); RR = D - tb                      # third side: centre D, radius RR
C2, S2, CA, SA = math.cos(2 * A), math.sin(2 * A), math.cos(A), math.sin(A)
def fold(u, v):                         # reflect into the triangle; reflections tile the disc
    while True:
        if v < 0: v = -v
        elif u * SA - v * CA < 0: u, v = C2 * u + S2 * v, S2 * u - C2 * v
        elif (u - D) ** 2 + v * v < RR * RR:
            q = (u - D) ** 2 + v * v
            u, v = D + RR * RR * (u - D) / q, RR * RR * v / q
        else: return u, v
CUTS = [f / 6.0 for f in (0.2, 0.4, 0.6, 0.8)]                  # cosh(rho) - 1 at area shares 0.2 .. 0.8
horo = lambda xx: (xx * xx / (xx * xx + 4.0), -2.0 * xx / (xx * xx + 4.0))  # xx + i, Cayley map z -> (z - i)/(z + i)
def shares(T, steps):                   # horocycle Im z = 1 at unit speed, sampled for time T
    cnt = [0] * 5
    for k in range(steps):
        xx = T * (k + 0.5) / steps
        u, v = fold(*horo(xx))
        h = 2 * (u * u + v * v) / (1 - u * u - v * v)          # cosh(distance to the pi/7 corner) - 1
        cnt[sum(h > c for c in CUTS)] += 1
    return [c / steps for c in cnt]
def simpson_area(n):                    # area element 4 r dr dth / (1 - r^2)^2, integrated in r by hand
    f = lambda t: 2 / (1 - (D * math.cos(t) - math.sqrt((D * math.cos(t)) ** 2 - 1)) ** 2) - 2
    h = A / n
    return h / 3 * sum((1 if i in (0, n) else 4 if i % 2 else 2) * f(i * h) for i in range(n + 1))
print("Part 2: horocycle on the compact (pi/7, pi/2, pi/3) triangle surface")
print(f"area by Gauss-Bonnet pi - pi/7 - pi/2 - pi/3 = {math.pi / 42:.6f}; by Simpson = {simpson_area(2000):.6f}")
print(f"vertex C on the third side: distance from centre {math.hypot(tc * CA - D, tc * SA):.6f}, radius {RR:.6f}")
print(f"band share of area (by the sector formula): {6 * CUTS[0]:.6f} each, five bands")
print(f"genus-3 surface: area 4 pi (3 - 1) = {8 * math.pi:.6f} = {8 * math.pi / (math.pi / 42):.0f} triangles")
runs = {T: shares(T, 200000) for T in (100, 1000, 10000)}
for T in runs:
    print(f"time T = {T:5d}: shares " + ", ".join(f"{s:.4f}" for s in runs[T])
          + f"; worst gap {max(abs(s - 0.2) for s in runs[T]):.4f}")
assert abs(simpson_area(2000) - math.pi / 42) < 1e-9                    # two roads to the area
assert abs(math.hypot(tc * CA - D, tc * SA) - RR) < 1e-12               # the triangle closes up
assert max(abs(s - 0.2) for s in runs[10000]) < 0.005 < max(abs(s - 0.2) for s in runs[100])
assert CUTS[-1] < coshc - 1          # every sector of the band formula stays inside the triangle
assert all(abs((horo(s)[0] - 0.5) ** 2 + horo(s)[1] ** 2 - 0.25) < 1e-12 for s in (0.5, 7.0, 300.0))  # circle touching the edge at 1
# Part 3: in w = 2^(1/4) z, Q = x^2 + y^2 - w^2; u(s) = I + sX + s^2 X^2 / 2 is unipotent
NIL = [[0, -1, 1], [1, 0, 0], [1, 0, 0]]
mul = lambda P, M: [[sum(P[i][k] * M[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
N2 = mul(NIL, NIL); N3 = mul(N2, NIL)
Q0 = lambda v: v[0] ** 2 + v[1] ** 2 - v[2] ** 2
v0 = [93.0, 155.0, 2 ** 0.25 * 152]
print("Part 3: unipotent flow u(s) on the form, starting at the record point (93, 155, 152)")
print(f"X^3 = {N3}, so u(s) is a polynomial in s")
for s in (0.5, 3.0):
    u = [[(i == j) + s * NIL[i][j] + s * s * N2[i][j] / 2 for j in range(3)] for i in range(3)]
    w = [sum(u[i][j] * v0[j] for j in range(3)) for i in range(3)]
    print(f"s = {s}: moved to ({w[0]:.4f}, {w[1]:.4f}, {w[2]:.4f}), Q = {Q0(w):.6f}")
    assert abs(Q0(w) - Q0(v0)) < 1e-6 and abs(Q0(v0) - recs[4][1]) < 1e-9
assert N3 == [[0] * 3] * 3
print(f"house example: trace 3 stretches by 2 arccosh(3/2) = {2 * math.acosh(1.5):.6f}; [[1, s], [0, 1]] has trace 2")
print("What breaks")
rat = brute_min(100, 1, 1, -2)
print(f"rational x^2 + y^2 - 2z^2, box 100: smallest nonzero |Q| = {rat[0]:.6f}; Q(1, 1, 1) = {1 + 1 - 2}")
two = min((abs(x * x - PHI * PHI * y * y), x, y) for x in range(1001) for y in range(1001) if x or y)
print(f"two variables x^2 - phi^2 y^2, box 1000: smallest |Q| = {two[0]:.6f} at ({two[1]}, {two[2]})")
dfn = brute_min(30, 1.0, 1.0, R2)
print(f"definite x^2 + y^2 + sqrt2 z^2, box 30: smallest |Q| = {dfn[0]:.6f}")
def modular_height(xx):                 # fold x + i into the modular domain |x| <= 1/2, |z| >= 1
    zr, zi = xx, 1.0
    while True:
        zr -= math.floor(zr + 0.5)
        if zr * zr + zi * zi < 1 - 1e-12: zr, zi = -zr / (zr * zr + zi * zi), zi / (zr * zr + zi * zi)
        else: return zi
above = sum(modular_height(10000 * (k + 0.5) / 200000) > 2 for k in range(200000)) / 200000
print(f"non-compact modular surface: horocycle through i closes after time 1; time above height 2 = {above:.6f}, area share {1.5 / math.pi:.6f}")
assert rat[0] == 1 and two[0] > 0.99 and dfn[0] == 1 and above == 0
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Part 1: Q = x^2 + y^2 - sqrt2 z^2, smallest |Q| over nonzero points with |x|,|y|,|z| <= N
record at N =    1: (x, y, z) = (0, 1, 1), |Q| = 0.414214
record at N =    3: (x, y, z) = (2, 3, 3), |Q| = 0.272078
record at N =   14: (x, y, z) = (9, 14, 14), |Q| = 0.185858
record at N =   19: (x, y, z) = (1, 19, 16), |Q| = 0.038672
record at N =  155: (x, y, z) = (93, 155, 152), |Q| = 0.009855
record at N =  855: (x, y, z) = (111, 855, 725), |Q| = 0.003722
record at N =  954: (x, y, z) = (184, 954, 817), |Q| = 0.003465
record at N = 2486: (x, y, z) = (1799, 2346, 2486), |Q| = 0.001324
box N =   10: min |Q| = 0.272078, N x min = 2.721
box N =   30: min |Q| = 0.038672, N x min = 1.160
box N =  100: min |Q| = 0.038672, N x min = 3.867
box N =  300: min |Q| = 0.009855, N x min = 2.956
box N = 1000: min |Q| = 0.003465, N x min = 3.465
box N = 3000: min |Q| = 0.001324, N x min = 3.972
brute force over the 1030301 points with 0 <= x, y, z <= 100 (signs do not change Q): min |Q| = 0.038672 at (1, 19, 16)
by hand: 93^2 + 155^2 = 32674, 152^2 = 23104, sqrt2 x 23104 = 32673.990145
solving for x from each (y, z) instead: min |Q| for N = 300, 1000, 3000: 0.009855, 0.003465, 0.001324
Part 2: horocycle on the compact (pi/7, pi/2, pi/3) triangle surface
area by Gauss-Bonnet pi - pi/7 - pi/2 - pi/3 = 0.074800; by Simpson = 0.074800
vertex C on the third side: distance from centre 1.746115, radius 1.746115
band share of area (by the sector formula): 0.200000 each, five bands
genus-3 surface: area 4 pi (3 - 1) = 25.132741 = 336 triangles
time T =   100: shares 0.2295, 0.2016, 0.1663, 0.1930, 0.2095; worst gap 0.0337
time T =  1000: shares 0.1997, 0.2050, 0.2010, 0.1961, 0.1982; worst gap 0.0050
time T = 10000: shares 0.1978, 0.1993, 0.2006, 0.2018, 0.2006; worst gap 0.0022
Part 3: unipotent flow u(s) on the form, starting at the record point (93, 155, 152)
X^3 = [[0, 0, 0], [0, 0, 0], [0, 0, 0]], so u(s) is a polynomial in s
s = 0.5: moved to (105.8797, 204.7199, 230.4794), Q = 0.009855
s = 3.0: moved to (170.2784, 549.9177, 575.6771), Q = 0.009855
house example: trace 3 stretches by 2 arccosh(3/2) = 1.924847; [[1, s], [0, 1]] has trace 2
What breaks
rational x^2 + y^2 - 2z^2, box 100: smallest nonzero |Q| = 1.000000; Q(1, 1, 1) = 0
two variables x^2 - phi^2 y^2, box 1000: smallest |Q| = 1.000000 at (1, 0)
definite x^2 + y^2 + sqrt2 z^2, box 30: smallest |Q| = 1.000000
non-compact modular surface: horocycle through i closes after time 1; time above height 2 = 0.000000, area share 0.477465
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Ratner's theorems and the Oppenheim conjecture -- the same check as the Python,
// in Rust.  No crates.  Part 1 hunts small values of Q = x^2 + y^2 - sqrt2 z^2 at
// whole-number points by two roads.  Part 2 runs a horocycle on a compact
// hyperbolic triangle and compares the time it spends in five bands with their
// areas.  Part 3 checks a unipotent matrix keeps Q.  Then the broken cases.
use std::collections::BTreeMap;
use std::f64::consts::PI;
type Rec = (i64, f64, i64, i64, i64);
fn brute_min(n: i64, a: f64, b: f64, c: f64) -> (f64, i64, i64, i64) { // road 1: every point
    let mut best = (1e18, 0, 0, 0);
    for x in 0..=n { for y in 0..=n { for z in 0..=n {
        let (xf, yf, zf) = (x as f64, y as f64, z as f64);
        let q = (a * xf * xf + b * yf * yf + c * zf * zf).abs();
        if (x, y, z) != (0, 0, 0) && 1e-9 < q && q < best.0 { best = (q, x, y, z) }
    } } }
    best
}
fn records(n: i64, r2: f64) -> Vec<Rec> {   // road 2: for each x <= y, the two z nearest the cone
    let mut best: BTreeMap<i64, (f64, i64, i64, i64)> = BTreeMap::new();
    for x in 0..=n { for y in x..=n {
        let s = x * x + y * y;
        let z0 = ((s as f64) / r2).sqrt() as i64;
        for z in [z0, z0 + 1] {
            let k = y.max(z);
            if 0 < k && k <= n {
                let q = (s as f64 - r2 * z as f64 * z as f64).abs();
                if q < best.get(&k).map_or(1e18, |b| b.0) { best.insert(k, (q, x, y, z)); }
            }
        }
    } }
    let (mut out, mut m) = (Vec::new(), 1e18);
    for (k, b) in best { if b.0 < m { m = b.0; out.push((k, b.0, b.1, b.2, b.3)) } }
    out
}
fn box_min(recs: &[Rec], n: i64) -> Rec { *recs.iter().filter(|r| r.0 <= n).last().unwrap() }
fn solve_x(n: i64, r2: f64) -> f64 {         // road 3: for each (y, z), only the two x nearest the cone
    let mut best = 1e18;
    for y in 0..=n { for z in 0..=n {
        let t = r2 * z as f64 * z as f64 - (y * y) as f64;
        let x0 = if t > 0.0 { t.sqrt() as i64 } else { 0 };
        for x in [x0, x0 + 1] { if 0 < x.max(y).max(z) && x <= n && ((x * x) as f64 - t).abs() < best { best = ((x * x) as f64 - t).abs() } }
    } }
    best
}
fn main() {
    let r2 = 2f64.sqrt();
    let phi = (1.0 + 5f64.sqrt()) / 2.0;
    let recs = records(3000, r2);
    println!("Part 1: Q = x^2 + y^2 - sqrt2 z^2, smallest |Q| over nonzero points with |x|,|y|,|z| <= N");
    for r in &recs { println!("record at N = {:4}: (x, y, z) = ({}, {}, {}), |Q| = {:.6}", r.0, r.2, r.3, r.4, r.1) }
    for n in [10, 30, 100, 300, 1000, 3000] {
        let r = box_min(&recs, n);
        println!("box N = {:4}: min |Q| = {:.6}, N x min = {:.3}", n, r.1, n as f64 * r.1);
    }
    let b100 = brute_min(100, 1.0, 1.0, -r2);
    println!("brute force over the 1030301 points with 0 <= x, y, z <= 100 (signs do not change Q): min |Q| = {:.6} at ({}, {}, {})", b100.0, b100.1, b100.2, b100.3);
    let (x, y, z) = (93i64, 155i64, 152i64);
    println!("by hand: {}^2 + {}^2 = {}, {}^2 = {}, sqrt2 x {} = {:.6}", x, y, x * x + y * y, z, z * z, z * z, r2 * z as f64 * z as f64);
    assert!((b100.0 - box_min(&recs, 100).1).abs() < 1e-12);               // two roads, one minimum
    assert!(box_min(&recs, 300).1 < 0.01 && 0.01 < box_min(&recs, 100).1); // below 0.01 needs a box past 100
    let third: Vec<f64> = [300, 1000, 3000].iter().map(|&n| solve_x(n, r2)).collect();
    println!("solving for x from each (y, z) instead: min |Q| for N = 300, 1000, 3000: {}", third.iter().map(|m| format!("{:.6}", m)).collect::<Vec<_>>().join(", "));
    assert!(third.iter().zip([300, 1000, 3000]).all(|(m, n)| (m - box_min(&recs, n).1).abs() < 1e-12)); // roads 2 and 3 agree
    assert!(third[0] > third[1] && third[1] > third[2]);                   // the minimum falls strictly as the box grows
    // Part 2: the (pi/7, pi/2, pi/3) triangle in the Poincare disc; sides: real axis, ray at pi/7, circle
    let a = PI / 7.0;
    let coshc = (PI / 3.0).cos() / a.sin();
    let coshb = ((PI / 2.0).cos() + a.cos() * (PI / 3.0).cos()) / (a.sin() * (PI / 3.0).sin());
    let tb = ((coshc - 1.0) / (coshc + 1.0)).sqrt();
    let tc = ((coshb - 1.0) / (coshb + 1.0)).sqrt();
    let d = (tb * tb + 1.0) / (2.0 * tb);
    let rr = d - tb;
    let (c2, s2, ca, sa) = ((2.0 * a).cos(), (2.0 * a).sin(), a.cos(), a.sin());
    let fold = |mut u: f64, mut v: f64| -> (f64, f64) {        // reflect into the triangle
        loop {
            if v < 0.0 { v = -v }
            else if u * sa - v * ca < 0.0 { let t = c2 * u + s2 * v; v = s2 * u - c2 * v; u = t }
            else if (u - d).powi(2) + v * v < rr * rr {
                let q = (u - d).powi(2) + v * v;
                let t = d + rr * rr * (u - d) / q; v = rr * rr * v / q; u = t;
            } else { return (u, v) }
        }
    };
    let cuts: Vec<f64> = [0.2, 0.4, 0.6, 0.8].iter().map(|f| f / 6.0).collect();
    let horo = |xx: f64| (xx * xx / (xx * xx + 4.0), -2.0 * xx / (xx * xx + 4.0)); // xx + i, Cayley map z -> (z - i)/(z + i)
    let shares = |t_end: f64, steps: usize| -> Vec<f64> {    // horocycle Im z = 1 at unit speed
        let mut cnt = [0usize; 5];
        for k in 0..steps {
            let xx = t_end * (k as f64 + 0.5) / steps as f64;
            let (u, v) = { let (u0, v0) = horo(xx); fold(u0, v0) };
            let h = 2.0 * (u * u + v * v) / (1.0 - u * u - v * v);
            cnt[cuts.iter().filter(|&&c| h > c).count()] += 1;
        }
        cnt.iter().map(|&c| c as f64 / steps as f64).collect()
    };
    let simpson_area = |n: usize| -> f64 {                      // area element 4 r dr dth / (1 - r^2)^2
        let f = |t: f64| { let e = d * t.cos() - ((d * t.cos()).powi(2) - 1.0).sqrt(); 2.0 / (1.0 - e.powi(2)) - 2.0 };
        let h = a / n as f64;
        h / 3.0 * (0..=n).map(|i| (if i == 0 || i == n { 1.0 } else if i % 2 == 1 { 4.0 } else { 2.0 }) * f(i as f64 * h)).sum::<f64>()
    };
    let dist_c = (tc * ca - d).hypot(tc * sa);
    println!("Part 2: horocycle on the compact (pi/7, pi/2, pi/3) triangle surface");
    println!("area by Gauss-Bonnet pi - pi/7 - pi/2 - pi/3 = {:.6}; by Simpson = {:.6}", PI / 42.0, simpson_area(2000));
    println!("vertex C on the third side: distance from centre {:.6}, radius {:.6}", dist_c, rr);
    println!("band share of area (by the sector formula): {:.6} each, five bands", 6.0 * cuts[0]);
    println!("genus-3 surface: area 4 pi (3 - 1) = {:.6} = {:.0} triangles", 8.0 * PI, 8.0 * PI / (PI / 42.0));
    let mut gaps = Vec::new();
    for t in [100usize, 1000, 10000] {
        let sh = shares(t as f64, 200000);
        let gap = sh.iter().map(|s| (s - 0.2).abs()).fold(0.0, f64::max);
        let txt: Vec<String> = sh.iter().map(|s| format!("{:.4}", s)).collect();
        println!("time T = {:5}: shares {}; worst gap {:.4}", t, txt.join(", "), gap);
        gaps.push(gap);
    }
    assert!((simpson_area(2000) - PI / 42.0).abs() < 1e-9);    // two roads to the area
    assert!((dist_c - rr).abs() < 1e-12);                       // the triangle closes up
    assert!(gaps[2] < 0.005 && 0.005 < gaps[0]);
    assert!(cuts[3] < coshc - 1.0);                            // every band sector stays inside the triangle
    assert!([0.5, 7.0, 300.0].iter().all(|&s| { let (u, v) = horo(s); ((u - 0.5).powi(2) + v * v - 0.25).abs() < 1e-12 })); // circle touching the edge at 1
    // Part 3: in w = 2^(1/4) z, Q = x^2 + y^2 - w^2; u(s) = I + sX + s^2 X^2 / 2 is unipotent
    let nil = [[0i64, -1, 1], [1, 0, 0], [1, 0, 0]];
    let mul = |p: [[i64; 3]; 3], m: [[i64; 3]; 3]| {
        let mut o = [[0i64; 3]; 3];
        for i in 0..3 { for j in 0..3 { o[i][j] = (0..3).map(|k| p[i][k] * m[k][j]).sum() } }
        o
    };
    let n2 = mul(nil, nil);
    let n3 = mul(n2, nil);
    let q0 = |v: [f64; 3]| v[0].powi(2) + v[1].powi(2) - v[2].powi(2);
    let v0 = [93.0, 155.0, 2f64.powf(0.25) * 152.0];
    println!("Part 3: unipotent flow u(s) on the form, starting at the record point (93, 155, 152)");
    println!("X^3 = {:?}, so u(s) is a polynomial in s", n3.iter().map(|r| r.to_vec()).collect::<Vec<_>>());
    for s in [0.5f64, 3.0] {
        let mut w = [0.0f64; 3];
        for i in 0..3 { for j in 0..3 {
            let uij = (if i == j { 1.0 } else { 0.0 }) + s * nil[i][j] as f64 + s * s * n2[i][j] as f64 / 2.0;
            w[i] += uij * v0[j];
        } }
        println!("s = {:.1}: moved to ({:.4}, {:.4}, {:.4}), Q = {:.6}", s, w[0], w[1], w[2], q0(w));
        assert!((q0(w) - q0(v0)).abs() < 1e-6 && (q0(v0) - recs[4].1).abs() < 1e-9);
    }
    assert!(n3 == [[0i64; 3]; 3]);
    println!("house example: trace 3 stretches by 2 arccosh(3/2) = {:.6}; [[1, s], [0, 1]] has trace 2", 2.0 * 1.5f64.acosh());
    println!("What breaks");
    let rat = brute_min(100, 1.0, 1.0, -2.0);
    println!("rational x^2 + y^2 - 2z^2, box 100: smallest nonzero |Q| = {:.6}; Q(1, 1, 1) = {}", rat.0, 1 + 1 - 2);
    let mut two = (1e18, 0i64, 0i64);
    for x in 0..=1000i64 { for y in 0..=1000i64 {
        if x != 0 || y != 0 {
            let q = ((x * x) as f64 - phi * phi * y as f64 * y as f64).abs();
            if q < two.0 { two = (q, x, y) }
        }
    } }
    println!("two variables x^2 - phi^2 y^2, box 1000: smallest |Q| = {:.6} at ({}, {})", two.0, two.1, two.2);
    let dfn = brute_min(30, 1.0, 1.0, r2);
    println!("definite x^2 + y^2 + sqrt2 z^2, box 30: smallest |Q| = {:.6}", dfn.0);
    let modular_height = |xx: f64| -> f64 {                     // fold x + i into |x| <= 1/2, |z| >= 1
        let (mut zr, mut zi) = (xx, 1.0f64);
        loop {
            zr -= (zr + 0.5).floor();
            let m = zr * zr + zi * zi;
            if m < 1.0 - 1e-12 { zr = -zr / m; zi = zi / m } else { return zi }
        }
    };
    let above = (0..200000).filter(|&k| modular_height(10000.0 * (k as f64 + 0.5) / 200000.0) > 2.0).count() as f64 / 200000.0;
    println!("non-compact modular surface: horocycle through i closes after time 1; time above height 2 = {:.6}, area share {:.6}", above, 1.5 / PI);
    assert!(rat.0 == 1.0 && two.0 > 0.99 && dfn.0 == 1.0 && above == 0.0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Part 1: Q = x^2 + y^2 - sqrt2 z^2, smallest |Q| over nonzero points with |x|,|y|,|z| <= N
record at N =    1: (x, y, z) = (0, 1, 1), |Q| = 0.414214
record at N =    3: (x, y, z) = (2, 3, 3), |Q| = 0.272078
record at N =   14: (x, y, z) = (9, 14, 14), |Q| = 0.185858
record at N =   19: (x, y, z) = (1, 19, 16), |Q| = 0.038672
record at N =  155: (x, y, z) = (93, 155, 152), |Q| = 0.009855
record at N =  855: (x, y, z) = (111, 855, 725), |Q| = 0.003722
record at N =  954: (x, y, z) = (184, 954, 817), |Q| = 0.003465
record at N = 2486: (x, y, z) = (1799, 2346, 2486), |Q| = 0.001324
box N =   10: min |Q| = 0.272078, N x min = 2.721
box N =   30: min |Q| = 0.038672, N x min = 1.160
box N =  100: min |Q| = 0.038672, N x min = 3.867
box N =  300: min |Q| = 0.009855, N x min = 2.956
box N = 1000: min |Q| = 0.003465, N x min = 3.465
box N = 3000: min |Q| = 0.001324, N x min = 3.972
brute force over the 1030301 points with 0 <= x, y, z <= 100 (signs do not change Q): min |Q| = 0.038672 at (1, 19, 16)
by hand: 93^2 + 155^2 = 32674, 152^2 = 23104, sqrt2 x 23104 = 32673.990145
solving for x from each (y, z) instead: min |Q| for N = 300, 1000, 3000: 0.009855, 0.003465, 0.001324
Part 2: horocycle on the compact (pi/7, pi/2, pi/3) triangle surface
area by Gauss-Bonnet pi - pi/7 - pi/2 - pi/3 = 0.074800; by Simpson = 0.074800
vertex C on the third side: distance from centre 1.746115, radius 1.746115
band share of area (by the sector formula): 0.200000 each, five bands
genus-3 surface: area 4 pi (3 - 1) = 25.132741 = 336 triangles
time T =   100: shares 0.2295, 0.2016, 0.1663, 0.1930, 0.2095; worst gap 0.0337
time T =  1000: shares 0.1997, 0.2050, 0.2010, 0.1961, 0.1982; worst gap 0.0050
time T = 10000: shares 0.1978, 0.1993, 0.2006, 0.2018, 0.2006; worst gap 0.0022
Part 3: unipotent flow u(s) on the form, starting at the record point (93, 155, 152)
X^3 = [[0, 0, 0], [0, 0, 0], [0, 0, 0]], so u(s) is a polynomial in s
s = 0.5: moved to (105.8797, 204.7199, 230.4794), Q = 0.009855
s = 3.0: moved to (170.2784, 549.9177, 575.6771), Q = 0.009855
house example: trace 3 stretches by 2 arccosh(3/2) = 1.924847; [[1, s], [0, 1]] has trace 2
What breaks
rational x^2 + y^2 - 2z^2, box 100: smallest nonzero |Q| = 1.000000; Q(1, 1, 1) = 0
two variables x^2 - phi^2 y^2, box 1000: smallest |Q| = 1.000000 at (1, 0)
definite x^2 + y^2 + sqrt2 z^2, box 30: smallest |Q| = 1.000000
non-compact modular surface: horocycle through i closes after time 1; time above height 2 = 0.000000, area share 0.477465
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three exact facts about forms, each for every input it names, and checks the sums done by hand.

- Take a real number c times a form with whole-number coefficients, at a whole-number point. Then a value that is not 0 is at least $`\lvert c\rvert`$ in size.
- It also checks $`x^2 + y^2 - 2z^2`$ as a whole-number matrix: Q(1, 1, 1) = 0 and Q(1, 0, 0) = 1.
- Take whole numbers x, y and z, not all 0. Then $`x^2 + y^2 - \sqrt{2}\,z^2`$ is not 0.
- The matrix X of Step 4 has $`X^3 = 0`$.
- Take any real s and any point (x, y, w). Then u(s) keeps $`Q_0 = x^2 + y^2 - w^2`$ unchanged.
- It also checks 93² + 155² = 32674, 152² = 23104 and the 336 triangles on the genus-3 surface.

The box searches, horocycle time shares and decimals are left to the Python and Rust checks; Ratner's and Margulis's theorems are not proved here.

```lean
-- Ratner's theorems in outline: a form that is a multiple of a whole-number form keeps its nonzero values a fixed gap from 0, x^2 + y^2 - sqrt 2 z^2 is never 0 at a nonzero whole-number point, and the unipotent u(s) inside SO(2, 1) keeps x^2 + y^2 - w^2 unchanged.
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.NumberTheory.Real.Irrational

open Matrix

/-- The nilpotent matrix X = [[0, -1, 1], [1, 0, 0], [1, 0, 0]] in the variables (x, y, w). -/
def nilX : Matrix (Fin 3) (Fin 3) ℝ := !![0, -1, 1; 1, 0, 0; 1, 0, 0]

/-- The unipotent flow u(s) = I + s X + (s^2 / 2) X^2. -/
noncomputable def unipotentU (s : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  1 + s • nilX + (s ^ 2 / 2) • (nilX * nilX)

/-- The form Q0(x, y, w) = x^2 + y^2 - w^2. -/
def formQ0 (v : Fin 3 → ℝ) : ℝ := v 0 ^ 2 + v 1 ^ 2 - v 2 ^ 2

/-- Not a multiple of a rational form, the hypothesis that cannot be dropped: if Q is a real
multiple c of a quadratic form with whole-number coefficients (the matrix A), then at every
whole-number point v the value Q(v) is either 0 or at least |c| in size, so the values of Q stay
a fixed gap from 0. For x^2 + y^2 - 2z^2 (c = 1) a nonzero value is at least 1. -/
theorem rational_form_values_gap {n : ℕ} (c : ℝ) (A : Matrix (Fin n) (Fin n) ℤ) (v : Fin n → ℤ)
    (h : c * ((v ⬝ᵥ A *ᵥ v : ℤ) : ℝ) ≠ 0) :
    |c| ≤ |c * ((v ⬝ᵥ A *ᵥ v : ℤ) : ℝ)| := by
  set m : ℤ := v ⬝ᵥ A *ᵥ v with hm
  have hm0 : m ≠ 0 := by
    intro h0
    apply h
    simp [h0]
  have h1 : (1 : ℝ) ≤ |(m : ℝ)| := by
    rw [← Int.cast_abs]
    exact_mod_cast Int.one_le_abs hm0
  rw [abs_mul]
  calc |c| = |c| * 1 := (mul_one _).symm
    _ ≤ |c| * |(m : ℝ)| := mul_le_mul_of_nonneg_left h1 (abs_nonneg c)

/-- The irrational form x^2 + y^2 - sqrt 2 z^2 never takes the value 0 at a nonzero
whole-number point (x, y, z): that would make sqrt 2 a fraction. -/
theorem sqrt_two_form_ne_zero (x y z : ℤ) (h : (x, y, z) ≠ (0, 0, 0)) :
    (x : ℝ) ^ 2 + (y : ℝ) ^ 2 - Real.sqrt 2 * (z : ℝ) ^ 2 ≠ 0 := by
  intro h0
  by_cases hz : z = 0
  · subst hz
    simp only [Int.cast_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      mul_zero, sub_zero] at h0
    have hx : (x : ℝ) = 0 := by nlinarith [sq_nonneg (x : ℝ), sq_nonneg (y : ℝ)]
    have hy : (y : ℝ) = 0 := by nlinarith [sq_nonneg (x : ℝ), sq_nonneg (y : ℝ)]
    have hx' : x = 0 := by exact_mod_cast hx
    have hy' : y = 0 := by exact_mod_cast hy
    exact h (by simp [hx', hy'])
  · have hz' : ((z : ℝ)) ^ 2 ≠ 0 := pow_ne_zero 2 (by exact_mod_cast hz)
    have hs : Real.sqrt 2 = (((x ^ 2 + y ^ 2 : ℤ) : ℚ) / ((z ^ 2 : ℤ) : ℚ) : ℚ) := by
      push_cast
      field_simp
      linarith
    exact irrational_sqrt_two ⟨_, hs.symm⟩

/-- The matrix X = [[0, -1, 1], [1, 0, 0], [1, 0, 0]] is nilpotent, X^3 = 0, and the unipotent
u(s) = I + s X + (s^2 / 2) X^2 keeps the form x^2 + y^2 - w^2 unchanged for every real s. -/
theorem unipotent_preserves_form :
    nilX * nilX * nilX = 0 ∧ ∀ (s : ℝ) (v : Fin 3 → ℝ), formQ0 (unipotentU s *ᵥ v) = formQ0 v := by
  have h3 : nilX * nilX * nilX = 0 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [nilX, Matrix.mul_apply, Fin.sum_univ_three]
  refine ⟨h3, fun s v => ?_⟩
  simp only [formQ0, unipotentU, nilX, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
    Matrix.add_apply, Matrix.smul_apply, Matrix.mul_apply, Matrix.one_apply]
  simp
  ring

-- By hand: 93^2 + 155^2 = 32674 and 152^2 = 23104.
example : (93 : ℤ) ^ 2 + 155 ^ 2 = 32674 := by norm_num
example : (152 : ℤ) ^ 2 = 23104 := by norm_num
-- The rational form x^2 + y^2 - 2z^2 as a whole-number matrix: Q(1, 1, 1) = 0 and Q(1, 0, 0) = 1.
example : (![1, 1, 1] ⬝ᵥ !![1, 0, 0; 0, 1, 0; 0, 0, -2] *ᵥ ![1, 1, 1] : ℤ) = 0 := by decide
example : (![1, 0, 0] ⬝ᵥ !![1, 0, 0; 0, 1, 0; 0, 0, -2] *ᵥ ![1, 0, 0] : ℤ) = 1 := by decide
-- Genus 3: area 4 pi (3 - 1) over triangle area pi / 42 is 336 triangles.
example : 4 * (3 - 1) * 42 = 336 := by norm_num

#print axioms rational_form_values_gap
#print axioms sqrt_two_form_ne_zero
#print axioms unipotent_preserves_form
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'rational_form_values_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'sqrt_two_form_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'unipotent_preserves_form' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does a box of 100 already beat 0.01? Change nothing and read the line `box N =  100`: the best is 0.038672, so no. The box must reach 155.
> - Guess first: how even is the horocycle after a short run? Change `(100, 1000, 10000)` in `runs` to `(10, 100, 1000)`: at T = 10 the worst band misses 0.2 by 0.0617. Equidistribution is a statement about long times.
> - Guess first: is $`x^2 + y^2 - 3z^2`$ any better than the form with 2? Change `brute_min(100, 1, 1, -2)` to `brute_min(100, 1, 1, -3)`: the smallest nonzero value is still 1.000000 (the label still says 2z^2). Whole-number coefficients give whole-number values.

---

## The usual mistake

> [!warning]
> **Taking the search as the proof.** A search up to 3000 shows |Q| = 0.001324 and nothing more. It cannot rule out a floor below that, and the record list stalls for long stretches: from a box of 19 until a box of 155 the best stays at 0.038672. Only Margulis's theorem says the values reach every ε > 0.
>
> - **Irrational is enough.** It is not: $`x^2 - \varphi^2 y^2`$ is irrational and indefinite, and its smallest value over a box of 1000 is 1.000000. Three variables are needed.
> - **Q might hit 0 exactly.** For $`x^2 + y^2 - \sqrt{2}\,z^2`$ it never does at a nonzero point: $`x^2 + y^2 = \sqrt{2}\,z^2`$ with z ≠ 0 would make √2 a fraction.
> - **Ratner covers every flow.** It covers unipotent flows only. The house example's geodesic flow stretches by $`e^{1.924847}`$ per step and has fractal orbit closures.
> - **Every horocycle is dense on every surface.** On the non-compact modular surface the horocycle through i closes after time 1 and spends 0.000000 of its time above height 2, against an area share of 0.477465.

---

## Where you meet it in real life

- **Counting lattice points.** Quantitative versions of Oppenheim count how many integer points of size at most N give Q in a fixed interval. They feed estimates of energy-level spacings for a particle in a flat box, a model problem in quantum chaos.
- **The free path of a particle in a crystal.** In the periodic Lorentz gas, a point particle moves among fixed round obstacles on a lattice. The distribution of its free path lengths in the small-obstacle limit was computed with Ratner's equidistribution theorem.
- **Translation surfaces and billiards.** A Ratner-type theorem for SL(2, ℝ) acting on spaces of translation surfaces (2015) controls the orbits of billiards in polygons with rational angles.
- **Diophantine approximation.** Measure rigidity for diagonal actions, a cousin of Ratner's theorem, showed in 2006 that the exceptions to Littlewood's conjecture on products of approximation errors form a set of dimension 0.

> **Say it back**
> A unipotent flow moves points along matrices whose entries are polynomials in time, so nearby orbits drift apart slowly.
> Ratner proved that, on a finite-volume space Γ\G, every such orbit is dense in a closed homogeneous piece and spreads evenly over it.
> On a compact hyperbolic surface the horocycle flow is the simplest case: every horocycle visits each region in proportion to its area.
> Margulis turned the values of a quadratic form into the orbit of SO(2, 1) on lattices; for an irrational indefinite form in three variables that orbit is dense, so the values come arbitrarily close to 0.
> The search finds 0.009855 at (93, 155, 152) and 0.001324 by a box of 3000, while the rational form never goes below 1.

---

## What this builds on

- [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md): the unipotent flow is already ergodic on Γ\SL(2, ℝ); this card asks for every orbit, not almost every.
- [SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md): the upper half-plane, the horocycle as a horizontal line, and the house example $`g`$ = `[[2, 1], [1, 1]]`.
- [Birkhoff's ergodic theorem](../../10-Measure%20and%20integration/12-Ergodic%20Theory/04-birkhoff-pointwise-ergodic-theorem.md): time averages equal space averages for almost every start; Ratner's equidistribution upgrades this to every start.
- [Chasing an algebraic number with fractions](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/10-diophantine-approximation-liouville-to-roth.md): how closely fractions approach an irrational, which explains why the binary form stays away from 0.
- [Quadratic forms](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/05-quadratic-forms-and-positive-definite.md): forms, and definite against indefinite, the sign pattern the theorem needs.

---

## Where this goes next

- [Arithmetic groups](../11-Geometric%20Group%20Theory/15-arithmetic-groups-and-congruence-subgroups.md): SL(n, ℤ) as a lattice in SL(n, ℝ), the Borel–Harish-Chandra theorem behind it, and the space of lattices on which Margulis's orbit lives.

The question this card leaves open: Ratner's theorems are not effective, so for a given form no one can yet say, in general, how large a box guarantees |Q| below a chosen ε.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Ratner, Marina. "On Raghunathan's measure conjecture." *Annals of Mathematics* 134 (1991), 545–607. [doi:10.2307/2944357](https://doi.org/10.2307/2944357). The measure-classification theorem.
- Ratner, Marina. "Raghunathan's topological conjecture and distributions of unipotent flows." *Duke Mathematical Journal* 63 (1991), 235–280. [doi:10.1215/S0012-7094-91-06311-8](https://doi.org/10.1215/S0012-7094-91-06311-8). The orbit-closure and equidistribution theorems.
- Margulis, G. A. "Discrete subgroups and ergodic theory." In *Number Theory, Trace Formulas and Discrete Groups*, Academic Press, 1989, 377–398. [doi:10.1016/B978-0-12-067570-8.50029-9](https://doi.org/10.1016/B978-0-12-067570-8.50029-9). Margulis's proof of the Oppenheim conjecture, through bounded SO(2, 1)-orbits being closed.
- Dani, S. G., and G. A. Margulis. "Values of quadratic forms at primitive integral points." *Inventiones Mathematicae* 98 (1989), 405–424. [doi:10.1007/BF01388860](https://doi.org/10.1007/BF01388860). Every SO(2, 1)-orbit on the space of lattices is closed or dense, and values near any number at primitive points.
- Morris, Dave Witte. *Ratner's Theorems on Unipotent Flows*. Chicago Lectures in Mathematics, University of Chicago Press, 2005. [Publisher page](https://press.uchicago.edu/ucp/books/book/chicago/R/bo3621083.html). The three theorems, Hedlund's theorem on horocycles, Margulis's reduction, and the Borel density argument for "closed means rational", at textbook pace.
