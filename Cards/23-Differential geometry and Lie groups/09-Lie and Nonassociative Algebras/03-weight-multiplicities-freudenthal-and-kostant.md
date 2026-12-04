# Weight multiplicities: Freudenthal's recursion and Kostant's partition count say how often each weight occurs in an irreducible representation of a complex semisimple Lie algebra

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Weight multiplicities

---

## General Overview

The proton, the neutron, the Lambda and five other light particles form a family of eight, the baryon octet. Their shared, approximate flavour symmetry is SU(3), whose complex Lie algebra is sl(3), the 3 by 3 complex matrices with trace 0 ([The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md)). Two octet particles together have 8 × 8 = 64 flavour states. The symmetry splits those 64 states into pieces it never mixes: 27 + 10 + 10 + 8 + 8 + 1.

Every state carries a **weight**: the pair of numbers that two commuting diagonal matrices read off it, which after a change of axes are the isospin and the hypercharge of physics. Plot the weights of the 27-state piece and only 19 points appear. So some points hold more than one state. The number of independent states at one weight is that weight's **multiplicity**. In the 27 it is 1 on the 12 outer points, 2 on the 6 points of the middle hexagon and 3 at the centre: 12 + 12 + 3 = 27.

Multiplicities are what make the split computable. To split the 64 states, take the highest weight left, remove one whole piece with that top, and repeat. Removing a piece means removing the right number of states at every one of its weights. So each piece's multiplicities must be known first.

This card gives two ways to find them:

- **Freudenthal's recursion** starts at the top weight and works down. Each multiplicity comes from the ones above it, through one number the whole piece shares, the Casimir value.
- **Kostant's formula** is a closed count. It counts the ways to walk down from the top in root steps, then corrects the overcount with a signed sum over the six symmetries of the hexagon.

**The multiplicity of each weight of an irreducible representation is fixed by the multiplicities above it (Freudenthal), and it equals a signed sum, over the Weyl group, of the number of ways to write a gap as a sum of positive roots (Kostant).**

**What kind of fact this is:** two theorems. Freudenthal's recursion is proved on this card in Why it works, from the Casimir element. It uses two facts cited from Humphreys: multiplicities are the same on each Weyl-group orbit, and the left-hand coefficient is never zero. Kostant's formula is proved in outline from Weyl's character formula, which [Weyl's character formula, proved](02-weyl-character-formula-proved.md) proves. Both are global facts about the whole representation.

### The picture: the 27 states of V(2, 2)

<p align="center"><img src="../figures/weight-multiplicities-freudenthal-and-kostant.svg" alt="The 19 weights of V(2,2) of sl(3) on a hexagonal grid: 12 plain dots on the outer hexagon, 6 dots with one ring on the dashed middle hexagon, and a centre dot with two rings" width="420"></p>

Each dot is a weight, drawn to scale with 60 pixels per root. A plain dot holds 1 state, one ring means 2 states and two rings mean 3. The solid outer hexagon has corners at the six images of the top weight (2, 2).

---

## The formula

Notation first, in words.

- **The algebra.** $`\mathfrak{sl}(3)`$ has the diagonal test matrices $`H_1 = \mathrm{diag}(1, -1, 0)`$ and $`H_2 = \mathrm{diag}(0, 1, -1)`$. They commute, and they span the Cartan subalgebra (the traceless diagonal matrices).
- **A weight.** In a representation (the algebra acting by matrices on a space $`V`$), a vector $`v`$ with $`H_1 v = \mu_1 v`$ and $`H_2 v = \mu_2 v`$ has weight $`\mu = (\mu_1, \mu_2)`$. The quark triplet $`\mathbb{C}^3`$ has the three weights (1, 0), (−1, 1) and (0, −1).
- **The weight space** $`V_\mu`$ is every vector of weight $`\mu`$, with 0. The **multiplicity** $`m(\mu)`$ is its dimension.
- **The highest weight.** $`V(\lambda) = V(a, b)`$ is the irreducible representation (no smaller piece is kept by the algebra) with top weight $`\lambda = (a, b)`$, where $`a`$ and $`b`$ are whole numbers at least 0 ([Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md)). The quarks are V(1, 0), the eight gluons are V(1, 1), and this card's example is V(2, 2).
- **Roots.** The positive roots are $`\alpha_1 = (2, -1)`$, $`\alpha_2 = (-1, 2)`$ and $`\alpha_1 + \alpha_2 = (1, 1)`$: the weights of the raising matrices $`E_{12}`$, $`E_{23}`$ and $`E_{13}`$ ([Root systems and Dynkin diagrams](../08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md)). Raising a weight by a root moves one step on the grid.
- **The shift** $`\rho = (1, 1)`$ is half the sum of the positive roots.
- **The inner product** of two weights is $`(u, v) = (2u_1v_1 + u_1v_2 + u_2v_1 + 2u_2v_2)/3`$: the Killing form carried over to weights, scaled so every root has squared length 2. It gives the handy rules $`(\mu, \alpha_1) = \mu_1`$, $`(\mu, \alpha_2) = \mu_2`$ and $`(\mu, \alpha_1 + \alpha_2) = \mu_1 + \mu_2`$. Write $`|u|^2 = (u, u)`$.

**Freudenthal's recursion:**

```math
\big(|\lambda + \rho|^2 - |\mu + \rho|^2\big)\, m(\mu) = 2 \sum_{\alpha > 0}\ \sum_{k \geq 1} m(\mu + k\alpha)\,(\mu + k\alpha, \alpha)
```

**Read it aloud:** the gap between the squared lengths of lambda plus rho and mu plus rho, times the multiplicity at mu, equals twice the sum over every positive root and every step k up from mu of the multiplicity there times its pairing with the root.

Every weight on the right is higher than $`\mu`$, so the recursion runs from the top down. At the top, $`m(\lambda) = 1`$.

**Kostant's formula:**

```math
m(\mu) = \sum_{w \in W} \varepsilon(w)\; P\big(w(\lambda + \rho) - (\mu + \rho)\big)
```

**Read it aloud:** the multiplicity at mu is the sum over the six Weyl-group symmetries w of plus or minus the number of ways to write w of lambda plus rho, minus mu plus rho, as a sum of positive roots.

- **The Weyl group** $`W`$ is the six symmetries of the hexagon, built from two reflections: $`s_1(\mu) = (-\mu_1, \mu_1 + \mu_2)`$ and $`s_2(\mu) = (\mu_1 + \mu_2, -\mu_2)`$.
- **The sign** $`\varepsilon(w)`$ is +1 for a product of an even number of reflections and −1 for an odd number.
- **The partition count** $`P(\nu)`$ is the number of ways to write $`\nu`$ as a sum of positive roots, order ignored. For sl(3), $`P(n_1\alpha_1 + n_2\alpha_2) = \min(n_1, n_2) + 1`$ when $`n_1, n_2`$ are whole numbers at least 0, and 0 otherwise. The reason: choose how many copies of $`\alpha_1 + \alpha_2`$ to use, from 0 up to the smaller of $`n_1, n_2`$; the rest is forced.

Letters said once. Here $`\rho`$ is the half-sum of positive roots, not the radius of curvature of shelf 01 or a representation map of shelf 06. $`W`$ is the Weyl group, not the shape operator of shelf 02. $`P`$ is a partition count, not a momentum. $`C`$ below is the Casimir element.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`H_1`$, $`H_2`$; $`E_{ij}`$ | the two diagonal test matrices; the matrix with a 1 in row i, column j | diag(1, −1, 0), diag(0, 1, −1) | — |
| $`\mu = (\mu_1, \mu_2)`$; $`V_\mu`$ | a weight, the eigenvalues of $`H_1`$ and $`H_2`$ on one vector; its weight space | the centre (0, 0) | — |
| $`\lambda = (a, b)`$; $`V(\lambda)`$; $`v^+`$ | the top weight; the irreducible representation it names; its top vector | (2, 2); V(2, 2) | more weights: V(1, 1) has 8 states, V(2, 2) has 27 |
| $`m(\mu)`$ | multiplicity: the number of independent states of weight $`\mu`$ | 1, 2, 3 from the rim inwards | grows toward the centre |
| $`\alpha_1`$, $`\alpha_2`$; $`\alpha > 0`$ | the simple roots; a positive root, one of $`\alpha_1`$, $`\alpha_2`$, $`\alpha_1 + \alpha_2`$ | (2, −1), (−1, 2), (1, 1) | — |
| $`\rho`$ | half the sum of the positive roots | (1, 1) | — |
| $`(u, v)`$; $`\lvert u \rvert^2`$ | the inner product of weights; a squared length | $`\lvert\lambda + \rho\rvert^2 = 18`$ | — |
| $`k`$ | the number of root steps up from $`\mu`$ | 1 or 2 | the sum stops when the string leaves the diagram |
| $`W`$; $`w`$, $`s_1`$, $`s_2`$; $`\varepsilon(w)`$ | the Weyl group; one member and the two reflections; its sign | six members | — |
| $`P(\nu)`$; $`n_1`$, $`n_2`$ | ways to write $`\nu = n_1\alpha_1 + n_2\alpha_2`$ as a sum of positive roots | $`P(2\alpha_1 + 2\alpha_2) = 3`$ | grows with the gap |
| $`C`$; $`x_\alpha`$, $`h_i`$; $`t_\alpha(\mu)`$ | the Casimir element; its root and diagonal pieces; the trace of $`x_\alpha x_{-\alpha}`$ on $`V_\mu`$ | 16 on V(2, 2) | — |
| $`\chi`$; $`e^\mu`$ | the character, a list of weights with multiplicities; one entry | 19 entries for V(2, 2) | — |

### When it holds

- **A dominant integral top weight.** $`a`$ and $`b`$ must be whole numbers at least 0; exactly then is $`V(\lambda)`$ finite-dimensional. With $`\lambda = (-1, 0)`$, the point $`\lambda + \rho = (0, 1)`$ lies on the mirror of $`s_1`$. Kostant's terms cancel in pairs and give multiplicity 0 at the top itself, not 1.
- **An irreducible representation.** The proof needs the Casimir to be one number on the whole space. On the 36-state space $`\mathrm{Sym}^2(\mathbb{C}^3) \otimes \mathrm{Sym}^2(\mathbb{C}^{3*})`$ it takes three values, 16 on 27 states, 6 on 8 and 0 on 1, because that space is three pieces. Its multiplicities are sums over the pieces.
- **A semisimple algebra over the complex numbers.** The Casimir and the reflections need an invariant inner product with no blind direction, the Killing form ([The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md)). Weights need complex eigenvalues.
- **An invariant inner product, at any scale.** Both sides of Freudenthal's recursion scale together, so any multiple of the Killing form works. The pairing must be the Weyl-invariant one above, not the plain dot product of the coordinates.

---

## Why it works

### Step 0: one number, measured on one weight space

The Casimir element $`C`$ is a fixed quadratic combination of the algebra's matrices. On an irreducible representation it acts as one number on every vector. Freudenthal's idea is to take its trace on a single weight space $`V_\mu`$ in two ways. One way gives that number times $`m(\mu)`$. The other way splits $`C`$ into a diagonal part, which reads $`\mu`$, and root parts, which step up and back down. The step-up parts only see weight spaces above $`\mu`$. Setting the two equal gives the recursion.

### Step 1: the Casimir and its value

Pick an orthonormal basis $`h_1`$, $`h_2`$ of the Cartan subalgebra, and for each root $`\alpha`$ a matrix $`x_\alpha`$ in its root space, scaled so that $`(x_\alpha, x_{-\alpha}) = 1`$. Then

```math
C = h_1^2 + h_2^2 + \sum_{\alpha} x_\alpha x_{-\alpha}
```

with the sum over all six roots. $`C`$ commutes with the whole algebra, as on [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md). Schur's lemma (a map that commutes with every matrix of an irreducible representation is a multiple of the identity) then makes it one number on $`V(\lambda)`$.

Read the number on the top vector $`v^+`$, where every raising $`x_\alpha`$ with $`\alpha > 0`$ gives 0. The diagonal part gives $`|\lambda|^2`$. For a positive root, $`x_\alpha x_{-\alpha} v^+ = [x_\alpha, x_{-\alpha}]v^+ = (\lambda, \alpha)v^+`$. For a negative root the product kills $`v^+`$. So

```math
C = |\lambda|^2 + (\lambda, 2\rho) = |\lambda + \rho|^2 - |\rho|^2
```

For V(2, 2) this is 18 − 2 = 16. The code finds 16 directly as an eigenvalue of a 36 by 36 matrix.

### Step 2: the trace of one root pair on a weight space

$`x_{-\alpha}`$ carries $`V_\mu`$ down to $`V_{\mu - \alpha}`$ and $`x_\alpha`$ carries it back. Write $`t_\alpha(\mu)`$ for the trace of $`x_\alpha x_{-\alpha}`$ on $`V_\mu`$. The trace lemma is

```math
t_\alpha(\mu) = \sum_{k \geq 0} (\mu + k\alpha, \alpha)\, m(\mu + k\alpha)
```

The sum is finite: high enough up the string, the weight spaces are empty.

<details>
<summary>Detailed proof: the trace lemma</summary>

The bracket $`[x_\alpha, x_{-\alpha}]`$ lies in the Cartan subalgebra and acts on $`V_\mu`$ as the number $`(\mu, \alpha)`$. So on $`V_\mu`$:

$`\displaystyle \mathrm{tr}_{V_\mu}(x_\alpha x_{-\alpha}) - \mathrm{tr}_{V_\mu}(x_{-\alpha} x_\alpha) = (\mu, \alpha)\, m(\mu).`$

The map $`x_\alpha`$ sends $`V_\mu`$ to $`V_{\mu+\alpha}`$ and $`x_{-\alpha}`$ sends it back. For maps $`A`$ and $`B`$ between two spaces, $`\mathrm{tr}(BA) = \mathrm{tr}(AB)`$. Hence

$`\displaystyle \mathrm{tr}_{V_\mu}(x_{-\alpha} x_\alpha) = \mathrm{tr}_{V_{\mu+\alpha}}(x_\alpha x_{-\alpha}) = t_\alpha(\mu + \alpha).`$

So $`t_\alpha(\mu) = t_\alpha(\mu + \alpha) + (\mu, \alpha)\, m(\mu)`$. Repeat this up the string until the weight spaces are empty, and add the steps.

</details>

### Step 3: fold the negative roots onto the positive ones

The trace lemma for $`-\alpha`$ looks down the string instead of up. Two facts turn it around:

- **Multiplicities are constant on Weyl orbits.** Each root has its own copy of sl(2), spanned by $`x_\alpha`$, $`x_{-\alpha}`$ and their bracket. Under it the space splits into ladders ([Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md)), and each ladder is symmetric under the reflection $`s_\alpha`$. So $`m(s_\alpha\nu) = m(\nu)`$ (Humphreys, section 21).
- **The reflection flips the pairing.** $`(s_\alpha\nu, \alpha) = -(\nu, \alpha)`$.

Together they make the whole string sum vanish: $`\sum_{k} (\mu + k\alpha, \alpha)\, m(\mu + k\alpha) = 0`$, over every whole number $`k`$. The terms below $`\mu`$ therefore equal minus the terms above. The pair of roots $`\pm\alpha`$ then contributes

```math
t_\alpha(\mu) + t_{-\alpha}(\mu) = (\mu, \alpha)\, m(\mu) + 2\sum_{k \geq 1} (\mu + k\alpha, \alpha)\, m(\mu + k\alpha)
```

### Step 4: add up and rearrange

The diagonal part of $`C`$ contributes $`|\mu|^2 m(\mu)`$. Summing Step 3 over the three positive roots adds $`(\mu, 2\rho)\, m(\mu)`$ plus the double sum. The total equals the Casimir value times $`m(\mu)`$:

```math
\big(|\mu|^2 + (\mu, 2\rho)\big)\, m(\mu) + 2\sum_{\alpha > 0}\sum_{k \geq 1} (\mu + k\alpha, \alpha)\, m(\mu + k\alpha) = \big(|\lambda + \rho|^2 - |\rho|^2\big)\, m(\mu)
```

Since $`|\mu|^2 + (\mu, 2\rho) = |\mu + \rho|^2 - |\rho|^2`$, moving terms across gives Freudenthal's recursion. For every weight $`\mu \neq \lambda`$, $`|\mu + \rho| < |\lambda + \rho|`$ (Humphreys, section 13.4), so the left coefficient is never zero and the division is safe.

### Step 5: Kostant's formula from Weyl's character formula (outline)

Record the representation as its **character** $`\chi = \sum_\mu m(\mu)\, e^\mu`$: one entry $`e^\mu`$ per weight, weighted by its multiplicity. Weyl's character formula, with the denominator written as a product, reads

```math
\chi \cdot e^{\rho}\prod_{\alpha > 0}\big(1 - e^{-\alpha}\big) = \sum_{w \in W} \varepsilon(w)\, e^{w(\lambda + \rho)}
```

Divide by the product. Each factor inverts as a geometric series, $`1/(1 - e^{-\alpha}) = 1 + e^{-\alpha} + e^{-2\alpha} + \cdots`$. Multiplying the three series, the entry $`e^{-\nu}`$ appears once for each way to write $`\nu`$ as a sum of positive roots: $`P(\nu)`$ times. So

```math
\chi = \sum_{w \in W} \varepsilon(w) \sum_{\nu} P(\nu)\, e^{w(\lambda + \rho) - \rho - \nu}
```

The entry $`e^\mu`$ needs $`\nu = w(\lambda + \rho) - (\mu + \rho)`$. Reading off its coefficient gives Kostant's formula.

The counting picture explains the shape of the diagram. Deep inside, only the identity term survives, so $`m(\mu)`$ is the number of root paths down from the top. At the centre of V(2, 2), $`P(2\alpha_1 + 2\alpha_2) = 3`$: the gap is $`\alpha_1 + \alpha_1 + \alpha_2 + \alpha_2`$, or $`\alpha_1 + \alpha_2 + (\alpha_1 + \alpha_2)`$, or $`(\alpha_1 + \alpha_2) + (\alpha_1 + \alpha_2)`$. Near the rim, paths that would leave the diagram are counted too, and the reflected terms subtract them.

---

## Worked numbers, by hand

The example is V(2, 2), so $`\lambda + \rho = (3, 3)`$. Freudenthal runs over the dominant weights (both coordinates at least 0), from the top down; Weyl symmetry fills in the rest.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`\lvert\lambda+\rho\rvert^2`$ | $`(2 \cdot 9 + 9 + 9 + 2 \cdot 9)/3`$ | 18 |
| $`\lvert\rho\rvert^2`$; the Casimir value | $`(2 + 1 + 1 + 2)/3`$; 18 − 2 | 2; 16 |
| $`m(3, 0)`$ | one step up by $`\alpha_2`$ to (2, 2): $`2 \times (1 \times 2)`$ over $`18 - 14`$ | 4 / 4 = 1 |
| $`m(1, 1)`$ | up to (3, 0), (0, 3), (2, 2): $`2 \times (1 \times 3 + 1 \times 3 + 1 \times 4)`$ over $`18 - 8`$ | 20 / 10 = 2 |
| $`m(0, 0)`$ | two steps along each root: $`2 \times (2 \times 2 + 1 \times 4)`$ three times, over $`18 - 2`$ | 48 / 16 = 3 |
| orbits | (2, 2): 6 points, (3, 0) and (0, 3): 3 each, (1, 1): 6, (0, 0): 1 | 19 weights |
| total | $`12 \times 1 + 6 \times 2 + 1 \times 3`$ | **27** |
| Weyl's dimension formula | $`(a + 1)(b + 1)(a + b + 2)/2`$ | 27 |
| Kostant at the centre | only $`w = e`$ survives: $`P(2\alpha_1 + 2\alpha_2)`$ | 3 |
| Kostant at the lowest weight (−2, −2) | $`P(4\alpha_1 + 4\alpha_2) - P(\alpha_1 + 4\alpha_2) - P(4\alpha_1 + \alpha_2)`$ = 5 − 2 − 2 | 1 |
| gluons V(1, 1), zero weight | Freudenthal, Kostant, Casimir | 2, 2, 2 |

The 27 flavour states sit 1 per outer point, 2 per hexagon point and 3 at the centre, and all three roads agree at every one of the 19 weights.

The middle row of the diagram, read as isospin ladders, has multiplicities 1, 2, 3, 2, 1. The centre's 3 states belong to three different ladders. For the gluons, the centre's 2 states are the two weight-zero gluons of [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md).

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| $`\rho`$ dropped from the left side | (3, 0) gets 2.00, not 1 | the Casimir value is $`\lvert\lambda+\rho\rvert^2 - \lvert\rho\rvert^2`$; the shift is part of it |
| only one step, $`k = 1`$ | the centre gets 1.50, not 3 | the trace lemma runs up the whole string |
| Kostant with $`w = e`$ only | (−2, −2) gets 5; all weights total 47, not 27 | root paths that leave the diagram are not cancelled |
| top weight (−1, 0), not dominant | Kostant at the top gives 0, not 1 | $`\lambda + \rho`$ lies on a mirror, so the terms cancel in pairs |
| counting weights as states | 19 points, not 27 states | a weight can hold several states |

The code prints all five.

---

## Code, from first principles, and it actually runs

The code finds every multiplicity of V(2, 2) by three roads that share no step. Road one is Freudenthal's recursion. Road two is Kostant's signed sum, with the partition count done by counting. Road three never uses a formula for multiplicities. It builds the 36-state space $`\mathrm{Sym}^2(\mathbb{C}^3) \otimes \mathrm{Sym}^2(\mathbb{C}^{3*})`$ (quadratic polynomials in three variables, times quadratic polynomials in three dual variables) and the matrices $`E_{ij}`$ acting on it. It forms the Casimir $`\sum E_{ij}E_{ji}`$ (the extra identity part of this sum acts as 0 here, because the degrees 2 and −2 cancel) and counts, by exact integer rank, how many states of each weight have Casimir value 16. All three must agree at every weight. The code then checks Freudenthal against Kostant and Weyl's dimension formula for every representation with $`a + b`$ from 1 to 4, and splits the 64 states of 8 × 8 by peeling.

### Python

```python
# Weight multiplicities of sl(3) -- the check behind the card.  Standard library only.
# A weight is a pair of whole numbers in fundamental-weight coordinates; ip(u, v) is
# 3 times the inner product, so it stays a whole number.  Three roads to the multiplicities of V(2,2):
# Freudenthal's recursion, Kostant's alternating sum of partition counts, and the
# Casimir matrix on the 36-dimensional module Sym2(C^3) x Sym2(C^3*).
G = ((2, 1), (1, 2))                       # 3 (w_i, w_j) for the fundamental weights
POS, RHO = ((2, -1), (-1, 2), (1, 1)), (1, 1)   # positive roots a1, a2, a1 + a2; rho
WORDS = ((), (1,), (2,), (1, 2), (2, 1), (1, 2, 1))   # the six members of the Weyl group
NAMES = ("e", "s1", "s2", "s1s2", "s2s1", "s1s2s1")
def ip(u, v): return sum(u[i] * G[i][j] * v[j] for i in range(2) for j in range(2))
def add(u, v, k=1): return (u[0] + k * v[0], u[1] + k * v[1])
def dimf(a, b): return (a + 1) * (b + 1) * (a + b + 2) // 2   # Weyl's dimension formula
def depth(lam, mu):                        # lam - mu = n1 a1 + n2 a2: (n1, n2), or None
    d1, d2 = lam[0] - mu[0], lam[1] - mu[1]
    return None if (2 * d1 + d2) % 3 else ((2 * d1 + d2) // 3, (d1 + 2 * d2) // 3)
def s(i, mu):                              # the two simple reflections
    return (-mu[0], mu[1] + mu[0]) if i == 1 else (mu[0] + mu[1], -mu[1])
def act(word, mu):                         # apply a Weyl group word, rightmost letter first
    for i in reversed(word): mu = s(i, mu)
    return mu
def dominant(mu):                          # reflect until both coordinates are >= 0
    while mu[0] < 0 or mu[1] < 0: mu = s(1, mu) if mu[0] < 0 else s(2, mu)
    return mu
def is_weight(lam, mu):
    n = depth(lam, dominant(mu))
    return n is not None and min(n) >= 0
def weights(lam):
    r = 2 * (lam[0] + lam[1]) + 2
    return [(a, b) for b in range(r, -r - 1, -1) for a in range(-r, r + 1) if is_weight(lam, (a, b))]
def freudenthal(lam, kmax=99, shift=RHO, log=None):   # road 1
    memo = {}
    def m(mu):
        if not is_weight(lam, mu): return 0
        nu = dominant(mu)                  # multiplicities are the same on a Weyl orbit
        if nu == lam: return 1
        if nu not in memo:
            terms = [(m(add(nu, a, k)), ip(add(nu, a, k), a)) for a in POS
                     for k in range(1, kmax + 1) if is_weight(lam, add(nu, a, k))]
            coef = ip(add(lam, shift), add(lam, shift)) - ip(add(nu, shift), add(nu, shift))
            memo[nu] = 2 * sum(x * y for x, y in terms) / coef
            if log is not None: log.append((nu, terms, coef, memo[nu]))
        return memo[nu]
    return m
def partitions(v):                         # ways to write v as a sum of positive roots
    n = depth(v, (0, 0))
    if n is None or min(n) < 0: return 0
    return sum(1 for k in range(max(n) + 1) if n[0] >= k and n[1] >= k)  # k copies of a1 + a2
def kterm(w, lam, mu): return (-1) ** len(w) * partitions(add(act(w, add(lam, RHO)), add(mu, RHO), -1))
def kostant(lam, mu, words=WORDS): return sum(kterm(w, lam, mu) for w in words)   # road 2
mons = [(i, j, 2 - i - j) for i in range(3) for j in range(3 - i)]
basis = [(a, b) for a in mons for b in mons]
idx = {v: c for c, v in enumerate(basis)}
def E(i, j):                               # x_i d/dx_j - y_j d/dy_i on Sym2(C^3) x Sym2(C^3*)
    M = [[0] * 36 for _ in range(36)]
    for c, (a, b) in enumerate(basis):
        if a[j]:
            a2 = list(a); a2[j] -= 1; a2[i] += 1
            M[idx[(tuple(a2), b)]][c] += a[j]
        if b[i]:
            b2 = list(b); b2[i] -= 1; b2[j] += 1
            M[idx[(a, tuple(b2))]][c] -= b[i]
    return M
def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def rank(M):                               # integer elimination, exact
    M, r = [row[:] for row in M], 0
    for c in range(len(M[0])):
        p = next((i for i in range(r, len(M)) if M[i][c]), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        for i in range(r + 1, len(M)):
            M[i] = [M[r][c] * x - M[i][c] * y for x, y in zip(M[i], M[r])]
        r += 1
    return r
P9 = [mul(E(i, j), E(j, i)) for i in range(3) for j in range(3)]   # Casimir C = sum E_ij E_ji
C = [[sum(P[r][c] for P in P9) for c in range(36)] for r in range(36)]
wt = [(a[0] - b[0] - a[1] + b[1], a[1] - b[1] - a[2] + b[2]) for a, b in basis]
def casimir(mu, val):                      # road 3: dim of the val-eigenspace in weight space mu
    blk = [c for c in range(36) if wt[c] == mu]
    return len(blk) - rank([[C[r][c] - val * (r == c) for c in blk] for r in blk]) if blk else 0

lam = (2, 2)
cas = (ip(add(lam, RHO), add(lam, RHO)) - ip(RHO, RHO)) // 3
print(f"V(2,2) of sl(3): Weyl dimension {dimf(2, 2)}, |lam+rho|^2 = {ip((3, 3), (3, 3)) // 3}, "
      f"|rho|^2 = {ip(RHO, RHO) // 3}, Casimir {cas}")
log = []
m = freudenthal(lam, log=log)
ws = weights(lam)
F, K, Cs = [round(m(u)) for u in ws], [kostant(lam, u) for u in ws], [casimir(u, cas) for u in ws]
for nu, terms, coef, val in log:
    rhs = " + ".join(f"{round(x)}x{y // 3}" for x, y in terms)
    print(f"Freudenthal at {nu}: 2 x ({rhs}) = {round(2 * sum(x * y for x, y in terms)) // 3}; "
          f"18 - {ip(add(nu, RHO), add(nu, RHO)) // 3} = {coef // 3}; m = {round(val)}")
for nu in sorted({dominant(u) for u in ws}, key=lambda u: (-u[0] - u[1], u[0])):
    orb = [c for c, u in enumerate(ws) if dominant(u) == nu]
    print(f"orbit of {nu}, size {len(orb)}: Freudenthal {[F[c] for c in orb]}, "
          f"Kostant {[K[c] for c in orb]}, Casimir {[Cs[c] for c in orb]}")
print(f"{len(ws)} weights; multiplicity 1 on {F.count(1)}, 2 on {F.count(2)}, 3 on {F.count(3)}; total {sum(F)}")
for mu in ((-2, -2), (0, 0)):
    t = [(n, kterm(w, lam, mu), depth(add(act(w, (3, 3)), add(mu, RHO), -1), (0, 0))) for w, n in zip(WORDS, NAMES)]
    print(f"Kostant at {mu}: " + ", ".join(f"{n} {p:+d}" + (f" P{d}" if p else "") for n, p, d in t), f"-> {kostant(lam, mu)}")
ad = freudenthal((1, 1))
print(f"adjoint V(1,1): zero weight Freudenthal {round(ad((0, 0)))}, Kostant {kostant((1, 1), (0, 0))}, "
      f"Casimir-6 kernel {casimir((0, 0), 6)}; 6 roots x 1 + 2 = {sum(round(ad(u)) for u in weights((1, 1)))}")
spec = [(v, sum(casimir(u, v) for u in set(wt))) for v in (16, 6, 0)]
print("Casimir on Sym2(C^3) x Sym2(C^3*), 36 states:", ", ".join(f"{v} on {n}" for v, n in spec))
agree = True
for tot in range(1, 5):
    row = []
    for a in range(tot, -1, -1):
        mm, wl = freudenthal((a, tot - a)), weights((a, tot - a))
        fs = [round(mm(u)) for u in wl]
        agree &= [mm(u) for u in wl] == [kostant((a, tot - a), u) for u in wl] and sum(fs) == dimf(a, tot - a)
        row.append(f"V({a},{tot - a}) {sum(fs)}")
    print(f"a+b = {tot}: " + ", ".join(row) + f"; Freudenthal = Kostant = Weyl: {'yes' if agree else 'no'}")
left, pieces = {}, []
for u in weights((1, 1)):
    for v in weights((1, 1)):
        left[add(u, v)] = left.get(add(u, v), 0) + round(ad(u)) * round(ad(v))
while any(left.values()):
    top = max((u for u in left if left[u]), key=lambda u: (u[0] + u[1], u[0]))
    mt = freudenthal(top)
    for u in weights(top): left[u] -= round(mt(u))
    pieces.append((top, dimf(*top)))
print("8 x 8 = 64 peeled by multiplicities:", " + ".join(f"V{p}={d}" for p, d in pieces))
bad1, bad2 = freudenthal(lam, shift=(0, 0))((3, 0)), freudenthal(lam, kmax=1)((0, 0))
bad3, bad4 = [kostant(lam, u, WORDS[:1]) for u in ws], kostant((-1, 0), (-1, 0))
print(f"mistake 1, rho dropped: (3,0) gets {bad1:.2f}, not 1")
print(f"mistake 2, only k = 1: zero weight gets {bad2:.2f}, not 3")
print(f"mistake 3, Kostant with w = e only: (-2,-2) gets {bad3[ws.index((-2, -2))]}, total {sum(bad3)}, not 27")
print(f"mistake 4, top weight (-1,0), not dominant: Kostant at the top gives {bad4}, not 1")
print(f"mistake 5, counting weights: {len(ws)} points, not {sum(F)} states")
def px(u): return f"({210 + 30 * u[0]:.1f},{200 - 10 * (u[0] + 2 * u[1]) * 3 ** 0.5:.1f})"
for nu in ((2, 2), (1, 1)):
    print(f"figure, orbit of {nu} at 60 px per root:", " ".join(px(u) for u in ws if dominant(u) == nu))
assert [m(u) for u in ws] == K == Cs                 # three roads agree weight by weight
assert sorted(F) == [1] * 12 + [2] * 6 + [3] and sum(F) == dimf(2, 2)
assert spec == [(16, 27), (6, 8), (0, 1)] and agree
assert [d for p, d in pieces] == [27, 10, 10, 8, 8, 1]
assert bad1 != 1 and bad2 != 3 and sum(bad3) != 27 and bad4 == 0
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
V(2,2) of sl(3): Weyl dimension 27, |lam+rho|^2 = 18, |rho|^2 = 2, Casimir 16
Freudenthal at (3, 0): 2 x (1x2) = 4; 18 - 14 = 4; m = 1
Freudenthal at (0, 3): 2 x (1x2) = 4; 18 - 14 = 4; m = 1
Freudenthal at (1, 1): 2 x (1x3 + 1x3 + 1x4) = 20; 18 - 8 = 10; m = 2
Freudenthal at (0, 0): 2 x (2x2 + 1x4 + 2x2 + 1x4 + 2x2 + 1x4) = 48; 18 - 2 = 16; m = 3
orbit of (2, 2), size 6: Freudenthal [1, 1, 1, 1, 1, 1], Kostant [1, 1, 1, 1, 1, 1], Casimir [1, 1, 1, 1, 1, 1]
orbit of (0, 3), size 3: Freudenthal [1, 1, 1], Kostant [1, 1, 1], Casimir [1, 1, 1]
orbit of (3, 0), size 3: Freudenthal [1, 1, 1], Kostant [1, 1, 1], Casimir [1, 1, 1]
orbit of (1, 1), size 6: Freudenthal [2, 2, 2, 2, 2, 2], Kostant [2, 2, 2, 2, 2, 2], Casimir [2, 2, 2, 2, 2, 2]
orbit of (0, 0), size 1: Freudenthal [3], Kostant [3], Casimir [3]
19 weights; multiplicity 1 on 12, 2 on 6, 3 on 1; total 27
Kostant at (-2, -2): e +5 P(4, 4), s1 -2 P(1, 4), s2 -2 P(4, 1), s1s2 +0, s2s1 +0, s1s2s1 +0 -> 1
Kostant at (0, 0): e +3 P(2, 2), s1 +0, s2 +0, s1s2 +0, s2s1 +0, s1s2s1 +0 -> 3
adjoint V(1,1): zero weight Freudenthal 2, Kostant 2, Casimir-6 kernel 2; 6 roots x 1 + 2 = 8
Casimir on Sym2(C^3) x Sym2(C^3*), 36 states: 16 on 27, 6 on 8, 0 on 1
a+b = 1: V(1,0) 3, V(0,1) 3; Freudenthal = Kostant = Weyl: yes
a+b = 2: V(2,0) 6, V(1,1) 8, V(0,2) 6; Freudenthal = Kostant = Weyl: yes
a+b = 3: V(3,0) 10, V(2,1) 15, V(1,2) 15, V(0,3) 10; Freudenthal = Kostant = Weyl: yes
a+b = 4: V(4,0) 15, V(3,1) 24, V(2,2) 27, V(1,3) 24, V(0,4) 15; Freudenthal = Kostant = Weyl: yes
8 x 8 = 64 peeled by multiplicities: V(2, 2)=27 + V(3, 0)=10 + V(0, 3)=10 + V(1, 1)=8 + V(1, 1)=8 + V(0, 0)=1
mistake 1, rho dropped: (3,0) gets 2.00, not 1
mistake 2, only k = 1: zero weight gets 1.50, not 3
mistake 3, Kostant with w = e only: (-2,-2) gets 5, total 47, not 27
mistake 4, top weight (-1,0), not dominant: Kostant at the top gives 0, not 1
mistake 5, counting weights: 19 points, not 27 states
figure, orbit of (2, 2) at 60 px per root: (150.0,96.1) (90.0,200.0) (270.0,96.1) (150.0,303.9) (330.0,200.0) (270.0,303.9)
figure, orbit of (1, 1) at 60 px per root: (180.0,148.0) (150.0,200.0) (240.0,148.0) (180.0,252.0) (270.0,200.0) (240.0,252.0)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Weight multiplicities of sl(3) -- the same check as the Python, in Rust.  No crates.
// A weight is a pair of whole numbers in fundamental-weight coordinates; ip(u, v) is
// 3 times the inner product, so it stays a whole number.  Three roads to the multiplicities of V(2,2):
// Freudenthal's recursion, Kostant's alternating sum of partition counts, and the
// Casimir matrix on the 36-dimensional module Sym2(C^3) x Sym2(C^3*).
use std::collections::HashMap;
type W = (i64, i64);                                   // a weight, in fundamental-weight coordinates
type M = Vec<Vec<i64>>;
const G: [[i64; 2]; 2] = [[2, 1], [1, 2]];             // 3 (w_i, w_j) for the fundamental weights
const POS: [W; 3] = [(2, -1), (-1, 2), (1, 1)];       // positive roots a1, a2, a1 + a2
const RHO: W = (1, 1);
const WORDS: [&[u8]; 6] = [&[], &[1], &[2], &[1, 2], &[2, 1], &[1, 2, 1]];   // the Weyl group
const NAMES: [&str; 6] = ["e", "s1", "s2", "s1s2", "s2s1", "s1s2s1"];
fn ip(u: W, v: W) -> i64 { let (a, b) = ([u.0, u.1], [v.0, v.1]); (0..2).map(|i| (0..2).map(|j| a[i] * G[i][j] * b[j]).sum::<i64>()).sum() }
fn add(u: W, v: W, k: i64) -> W { (u.0 + k * v.0, u.1 + k * v.1) }
fn dimf(a: i64, b: i64) -> i64 { (a + 1) * (b + 1) * (a + b + 2) / 2 }   // Weyl's dimension formula
fn depth(lam: W, mu: W) -> Option<W> {                // lam - mu = n1 a1 + n2 a2: (n1, n2), or None
    let (d1, d2) = (lam.0 - mu.0, lam.1 - mu.1);
    if (2 * d1 + d2).rem_euclid(3) != 0 { None } else { Some(((2 * d1 + d2) / 3, (d1 + 2 * d2) / 3)) } }
fn s(i: u8, mu: W) -> W { if i == 1 { (-mu.0, mu.1 + mu.0) } else { (mu.0 + mu.1, -mu.1) } }
fn act(word: &[u8], mut mu: W) -> W { for &i in word.iter().rev() { mu = s(i, mu) } mu }
fn dominant(mut mu: W) -> W { while mu.0 < 0 || mu.1 < 0 { mu = if mu.0 < 0 { s(1, mu) } else { s(2, mu) } } mu }
fn is_weight(lam: W, mu: W) -> bool { matches!(depth(lam, dominant(mu)), Some((a, b)) if a >= 0 && b >= 0) }
fn weights(lam: W) -> Vec<W> {
    let r = 2 * (lam.0 + lam.1) + 2;
    (-r..=r).rev().flat_map(|b| (-r..=r).map(move |a| (a, b))).filter(|&u| is_weight(lam, u)).collect() }
struct Fr { lam: W, kmax: i64, shift: W, memo: HashMap<W, f64>, log: Vec<(W, Vec<(f64, i64)>, i64, f64)> }
impl Fr {                                              // road 1: Freudenthal's recursion
    fn new(lam: W, kmax: i64, shift: W) -> Fr { Fr { lam, kmax, shift, memo: HashMap::new(), log: Vec::new() } }
    fn m(&mut self, mu: W) -> f64 {
        if !is_weight(self.lam, mu) { return 0.0 }
        let nu = dominant(mu);                         // multiplicities are the same on a Weyl orbit
        if nu == self.lam { return 1.0 }
        if let Some(&x) = self.memo.get(&nu) { return x }
        let mut terms = Vec::new();
        for &a in POS.iter() { for k in 1..=self.kmax {
            let v = add(nu, a, k);
            if is_weight(self.lam, v) { let x = self.m(v); terms.push((x, ip(v, a))) } } }
        let (l, sh) = (self.lam, self.shift);
        let coef = ip(add(l, sh, 1), add(l, sh, 1)) - ip(add(nu, sh, 1), add(nu, sh, 1));
        let val = 2.0 * terms.iter().map(|&(x, y)| x * y as f64).sum::<f64>() / coef as f64;
        self.memo.insert(nu, val);
        self.log.push((nu, terms, coef, val));
        val
    }
}
fn partitions(v: W) -> i64 {                           // ways to write v as a sum of positive roots
    match depth(v, (0, 0)) {                           // k copies of a1 + a2, the rest a1 and a2
        Some((a, b)) if a >= 0 && b >= 0 => (0..=a.max(b)).filter(|&k| a >= k && b >= k).count() as i64, _ => 0 } }
fn kterm(w: &[u8], lam: W, mu: W) -> i64 {              // sign(w) P(w(lam + rho) - (mu + rho))
    (if w.len() % 2 == 0 { 1 } else { -1 }) * partitions(add(act(w, add(lam, RHO, 1)), add(mu, RHO, 1), -1)) }
fn kostant(lam: W, mu: W, n: usize) -> i64 { WORDS[..n].iter().map(|w| kterm(w, lam, mu)).sum() }   // road 2
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect() }
fn gcd(mut a: i64, mut b: i64) -> i64 { while b != 0 { (a, b) = (b, a % b) } a.abs() }
fn rank(m0: &M) -> usize {                             // integer elimination, exact
    let (mut m, mut r) = (m0.clone(), 0);
    for c in 0..m[0].len() {
        let p = match (r..m.len()).find(|&i| m[i][c] != 0) { Some(p) => p, None => continue };
        m.swap(r, p);
        for i in r + 1..m.len() {
            let row: Vec<i64> = (0..m[i].len()).map(|j| m[r][c] * m[i][j] - m[i][c] * m[r][j]).collect();
            let g = row.iter().fold(0, |g, &x| gcd(g, x));
            m[i] = if g != 0 { row.iter().map(|x| x / g).collect() } else { row };
        }
        r += 1;
    }
    r
}

fn main() {
    let mut mons = Vec::new();
    for i in 0..3usize { for j in 0..3 - i { mons.push([i, j, 2 - i - j]) } }
    let basis: Vec<([usize; 3], [usize; 3])> = mons.iter().flat_map(|&a| mons.iter().map(move |&b| (a, b))).collect();
    let idx = |v: ([usize; 3], [usize; 3])| basis.iter().position(|&x| x == v).unwrap();
    let e = |i: usize, j: usize| -> M {                // x_i d/dx_j - y_j d/dy_i on Sym2(C^3) x Sym2(C^3*)
        let mut m = vec![vec![0i64; 36]; 36];
        for (c, &(a, b)) in basis.iter().enumerate() {
            if a[j] > 0 { let mut a2 = a; a2[j] -= 1; a2[i] += 1; m[idx((a2, b))][c] += a[j] as i64 }
            if b[i] > 0 { let mut b2 = b; b2[i] -= 1; b2[j] += 1; m[idx((a, b2))][c] -= b[i] as i64 }
        }
        m
    };
    let mut cm = vec![vec![0i64; 36]; 36];             // Casimir C = sum E_ij E_ji
    for i in 0..3 { for j in 0..3 { let p = mul(&e(i, j), &e(j, i)); for r in 0..36 { for c in 0..36 { cm[r][c] += p[r][c] } } } }
    let d = |a: [usize; 3], b: [usize; 3], k: usize| a[k] as i64 - b[k] as i64;
    let wt: Vec<W> = basis.iter().map(|&(a, b)| (d(a, b, 0) - d(a, b, 1), d(a, b, 1) - d(a, b, 2))).collect();
    let casimir = |mu: W, val: i64| -> i64 {           // road 3: dim of the val-eigenspace in weight space mu
        let blk: Vec<usize> = (0..36).filter(|&c| wt[c] == mu).collect();
        if blk.is_empty() { return 0 }
        let sub: M = blk.iter().map(|&r| blk.iter().map(|&c| cm[r][c] - if r == c { val } else { 0 }).collect()).collect();
        (blk.len() - rank(&sub)) as i64
    };
    let lam = (2, 2);
    let cas = (ip(add(lam, RHO, 1), add(lam, RHO, 1)) - ip(RHO, RHO)) / 3;
    println!("V(2,2) of sl(3): Weyl dimension {}, |lam+rho|^2 = {}, |rho|^2 = {}, Casimir {}", dimf(2, 2), ip((3, 3), (3, 3)) / 3, ip(RHO, RHO) / 3, cas);
    let (mut fr, ws) = (Fr::new(lam, 99, RHO), weights(lam));
    let fv: Vec<f64> = ws.iter().map(|&u| fr.m(u)).collect();
    let f: Vec<i64> = fv.iter().map(|x| x.round() as i64).collect();
    let k: Vec<i64> = ws.iter().map(|&u| kostant(lam, u, 6)).collect();
    let cs: Vec<i64> = ws.iter().map(|&u| casimir(u, cas)).collect();
    for (nu, terms, coef, val) in fr.log.iter() {
        let rhs = terms.iter().map(|&(x, y)| format!("{}x{}", x.round() as i64, y / 3)).collect::<Vec<_>>().join(" + ");
        let tot = (2.0 * terms.iter().map(|&(x, y)| x * y as f64).sum::<f64>()).round() as i64 / 3;
        println!("Freudenthal at {:?}: 2 x ({}) = {}; 18 - {} = {}; m = {}", nu, rhs, tot, ip(add(*nu, RHO, 1), add(*nu, RHO, 1)) / 3, coef / 3, val.round() as i64);
    }
    let mut doms: Vec<W> = ws.iter().map(|&u| dominant(u)).collect();
    doms.sort_by_key(|u| (-u.0 - u.1, u.0)); doms.dedup();
    for nu in doms {
        let orb: Vec<usize> = (0..ws.len()).filter(|&c| dominant(ws[c]) == nu).collect();
        let pick = |v: &Vec<i64>| orb.iter().map(|&c| v[c]).collect::<Vec<_>>();
        println!("orbit of {:?}, size {}: Freudenthal {:?}, Kostant {:?}, Casimir {:?}", nu, orb.len(), pick(&f), pick(&k), pick(&cs));
    }
    let cnt = |n: i64| f.iter().filter(|&&x| x == n).count();
    println!("{} weights; multiplicity 1 on {}, 2 on {}, 3 on {}; total {}", ws.len(), cnt(1), cnt(2), cnt(3), f.iter().sum::<i64>());
    for mu in [(-2, -2), (0, 0)] {
        let t: Vec<String> = WORDS.iter().zip(NAMES).map(|(w, n)| {
            let p = kterm(w, lam, mu);
            let d = depth(add(act(w, (3, 3)), add(mu, RHO, 1), -1), (0, 0)).unwrap();
            if p != 0 { format!("{} {:+} P{:?}", n, p, d) } else { format!("{} {:+}", n, p) }
        }).collect();
        println!("Kostant at {:?}: {} -> {}", mu, t.join(", "), kostant(lam, mu, 6));
    }
    let (mut ad, adw) = (Fr::new((1, 1), 99, RHO), weights((1, 1)));
    let adm: Vec<i64> = adw.iter().map(|&u| ad.m(u).round() as i64).collect();
    println!("adjoint V(1,1): zero weight Freudenthal {}, Kostant {}, Casimir-6 kernel {}; 6 roots x 1 + 2 = {}",
             ad.m((0, 0)).round() as i64, kostant((1, 1), (0, 0), 6), casimir((0, 0), 6), adm.iter().sum::<i64>());
    let mut wset = wt.clone(); wset.sort(); wset.dedup();
    let spec: Vec<(i64, i64)> = [16, 6, 0].iter().map(|&v| (v, wset.iter().map(|&u| casimir(u, v)).sum())).collect();
    println!("Casimir on Sym2(C^3) x Sym2(C^3*), 36 states: {}", spec.iter().map(|(v, n)| format!("{} on {}", v, n)).collect::<Vec<_>>().join(", "));
    let mut agree = true;
    for tot in 1..5i64 {
        let mut row = Vec::new();
        for a in (0..=tot).rev() {
            let (mut mm, wl) = (Fr::new((a, tot - a), 99, RHO), weights((a, tot - a)));
            let fs: Vec<f64> = wl.iter().map(|&u| mm.m(u)).collect();
            let sum = fs.iter().map(|x| x.round() as i64).sum::<i64>();
            agree &= wl.iter().zip(&fs).all(|(&u, &x)| x == kostant((a, tot - a), u, 6) as f64) && sum == dimf(a, tot - a);
            row.push(format!("V({},{}) {}", a, tot - a, sum));
        }
        println!("a+b = {}: {}; Freudenthal = Kostant = Weyl: {}", tot, row.join(", "), if agree { "yes" } else { "no" });
    }
    let mut left: HashMap<W, i64> = HashMap::new();
    for (i, &u) in adw.iter().enumerate() { for (j, &v) in adw.iter().enumerate() { *left.entry(add(u, v, 1)).or_insert(0) += adm[i] * adm[j] } }
    let mut pieces = Vec::new();
    while left.values().any(|&x| x != 0) {
        let top = *left.iter().filter(|(_, &x)| x != 0).map(|(u, _)| u).max_by_key(|u| (u.0 + u.1, u.0)).unwrap();
        let mut mt = Fr::new(top, 99, RHO);
        for u in weights(top) { *left.get_mut(&u).unwrap() -= mt.m(u).round() as i64 }
        pieces.push((top, dimf(top.0, top.1)));
    }
    println!("8 x 8 = 64 peeled by multiplicities: {}", pieces.iter().map(|(p, d)| format!("V{:?}={}", p, d)).collect::<Vec<_>>().join(" + "));
    let (bad1, bad2) = (Fr::new(lam, 99, (0, 0)).m((3, 0)), Fr::new(lam, 1, RHO).m((0, 0)));
    let (bad3, bad4): (Vec<i64>, i64) = (ws.iter().map(|&u| kostant(lam, u, 1)).collect(), kostant((-1, 0), (-1, 0), 6));
    println!("mistake 1, rho dropped: (3,0) gets {:.2}, not 1", bad1);
    println!("mistake 2, only k = 1: zero weight gets {:.2}, not 3", bad2);
    println!("mistake 3, Kostant with w = e only: (-2,-2) gets {}, total {}, not 27", bad3[ws.iter().position(|&u| u == (-2, -2)).unwrap()], bad3.iter().sum::<i64>());
    println!("mistake 4, top weight (-1,0), not dominant: Kostant at the top gives {}, not 1", bad4);
    println!("mistake 5, counting weights: {} points, not {} states", ws.len(), f.iter().sum::<i64>());
    let px = |u: W| format!("({:.1},{:.1})", 210.0 + 30.0 * u.0 as f64, 200.0 - 10.0 * (u.0 + 2 * u.1) as f64 * 3f64.sqrt());
    for nu in [(2, 2), (1, 1)] {
        let orb: Vec<String> = ws.iter().filter(|&&u| dominant(u) == nu).map(|&u| px(u)).collect();
        println!("figure, orbit of {:?} at 60 px per root: {}", nu, orb.join(" "));
    }
    assert!(fv.iter().zip(&k).all(|(&x, &y)| x == y as f64) && k == cs);   // three roads agree weight by weight
    assert!((cnt(1), cnt(2), cnt(3), f.len()) == (12, 6, 1, 19) && f.iter().sum::<i64>() == dimf(2, 2));
    assert!(spec == vec![(16, 27), (6, 8), (0, 1)] && agree);
    assert!(pieces.iter().map(|p| p.1).collect::<Vec<_>>() == vec![27, 10, 10, 8, 8, 1]);
    assert!(bad1 != 1.0 && bad2 != 3.0 && bad3.iter().sum::<i64>() != 27 && bad4 == 0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
V(2,2) of sl(3): Weyl dimension 27, |lam+rho|^2 = 18, |rho|^2 = 2, Casimir 16
Freudenthal at (3, 0): 2 x (1x2) = 4; 18 - 14 = 4; m = 1
Freudenthal at (0, 3): 2 x (1x2) = 4; 18 - 14 = 4; m = 1
Freudenthal at (1, 1): 2 x (1x3 + 1x3 + 1x4) = 20; 18 - 8 = 10; m = 2
Freudenthal at (0, 0): 2 x (2x2 + 1x4 + 2x2 + 1x4 + 2x2 + 1x4) = 48; 18 - 2 = 16; m = 3
orbit of (2, 2), size 6: Freudenthal [1, 1, 1, 1, 1, 1], Kostant [1, 1, 1, 1, 1, 1], Casimir [1, 1, 1, 1, 1, 1]
orbit of (0, 3), size 3: Freudenthal [1, 1, 1], Kostant [1, 1, 1], Casimir [1, 1, 1]
orbit of (3, 0), size 3: Freudenthal [1, 1, 1], Kostant [1, 1, 1], Casimir [1, 1, 1]
orbit of (1, 1), size 6: Freudenthal [2, 2, 2, 2, 2, 2], Kostant [2, 2, 2, 2, 2, 2], Casimir [2, 2, 2, 2, 2, 2]
orbit of (0, 0), size 1: Freudenthal [3], Kostant [3], Casimir [3]
19 weights; multiplicity 1 on 12, 2 on 6, 3 on 1; total 27
Kostant at (-2, -2): e +5 P(4, 4), s1 -2 P(1, 4), s2 -2 P(4, 1), s1s2 +0, s2s1 +0, s1s2s1 +0 -> 1
Kostant at (0, 0): e +3 P(2, 2), s1 +0, s2 +0, s1s2 +0, s2s1 +0, s1s2s1 +0 -> 3
adjoint V(1,1): zero weight Freudenthal 2, Kostant 2, Casimir-6 kernel 2; 6 roots x 1 + 2 = 8
Casimir on Sym2(C^3) x Sym2(C^3*), 36 states: 16 on 27, 6 on 8, 0 on 1
a+b = 1: V(1,0) 3, V(0,1) 3; Freudenthal = Kostant = Weyl: yes
a+b = 2: V(2,0) 6, V(1,1) 8, V(0,2) 6; Freudenthal = Kostant = Weyl: yes
a+b = 3: V(3,0) 10, V(2,1) 15, V(1,2) 15, V(0,3) 10; Freudenthal = Kostant = Weyl: yes
a+b = 4: V(4,0) 15, V(3,1) 24, V(2,2) 27, V(1,3) 24, V(0,4) 15; Freudenthal = Kostant = Weyl: yes
8 x 8 = 64 peeled by multiplicities: V(2, 2)=27 + V(3, 0)=10 + V(0, 3)=10 + V(1, 1)=8 + V(1, 1)=8 + V(0, 0)=1
mistake 1, rho dropped: (3,0) gets 2.00, not 1
mistake 2, only k = 1: zero weight gets 1.50, not 3
mistake 3, Kostant with w = e only: (-2,-2) gets 5, total 47, not 27
mistake 4, top weight (-1,0), not dominant: Kostant at the top gives 0, not 1
mistake 5, counting weights: 19 points, not 27 states
figure, orbit of (2, 2) at 60 px per root: (150.0,96.1) (90.0,200.0) (270.0,96.1) (150.0,303.9) (330.0,200.0) (270.0,303.9)
figure, orbit of (1, 1) at 60 px per root: (180.0,148.0) (150.0,200.0) (240.0,148.0) (180.0,252.0) (270.0,200.0) (240.0,252.0)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the sl(3) partition count and Kostant's formula at the top, then checks the V(2, 2) numbers.

- Take whole numbers $`n_1`$ and $`n_2`$ at least 0. Then $`P(n_1\alpha_1 + n_2\alpha_2) = \min(n_1, n_2) + 1`$.
- Suppose $`\nu`$ is not $`n_1\alpha_1 + n_2\alpha_2`$ for any whole numbers $`n_1, n_2`$ at least 0. Then $`P(\nu) = 0`$.
- Take a top weight $`\lambda = (a, b)`$, with $`a`$ and $`b`$ whole numbers at least 0. Then Kostant's signed sum gives $`m(\lambda) = 1`$.
- Take V(2, 2) and Kostant's sum with this count. Then the multiplicity is 1 at (2, 2), (3, 0), (0, 3) and (−2, −2).
- It is 2 at the hexagon point (1, 1) and 3 at the centre (0, 0).
- The 19 weights of V(2, 2) carry 27 states in all, as Weyl's dimension formula says.
- Freudenthal's recursion holds on these numbers at (3, 0), (1, 1) and (0, 0).
- For the gluons V(1, 1), the zero weight has multiplicity 2.
- Take the top weight (−1, 0), which is not dominant. Then Kostant's sum gives 0 there, not 1.

Freudenthal's recursion in general, the Casimir count and the peeling of 64 states are left to the Python and Rust checks.

```lean
-- Weight multiplicities: for sl(3), Kostant's partition count P(n₁α₁ + n₂α₂) is min(n₁, n₂) + 1 and 0 off the cone of positive roots, Kostant's signed sum gives 1 at every dominant top weight, and his sum reproduces the card's multiplicities 1, 2, 3 of V(2, 2), which also satisfy Freudenthal's recursion.
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Module.Prod
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Weights of sl(3) are pairs of whole numbers in fundamental-weight coordinates, as on the card.
The positive roots are α₁ = (2, -1), α₂ = (-1, 2) and α₁ + α₂ = (1, 1); ρ = (1, 1). -/

namespace Sl3Weights

/-- The simple root α₁ = (2, -1). -/
def α₁ : ℤ × ℤ := (2, -1)
/-- The simple root α₂ = (-1, 2). -/
def α₂ : ℤ × ℤ := (-1, 2)
/-- The half-sum of positive roots, ρ = (1, 1). -/
def ρ : ℤ × ℤ := (1, 1)

/-- Kostant's partition count P(ν): the number of ways to write ν as a sum of positive roots,
order ignored, i.e. the number of triples (c₁, c₂, c₃) of whole numbers with
c₁ α₁ + c₂ α₂ + c₃ (α₁ + α₂) = ν. -/
noncomputable def kostantP (ν : ℤ × ℤ) : ℕ :=
  Set.ncard {c : ℕ × ℕ × ℕ |
    (c.1 : ℤ) • α₁ + (c.2.1 : ℤ) • α₂ + (c.2.2 : ℤ) • (α₁ + α₂) = ν}

/-- The simple reflection s₁(μ) = (-μ₁, μ₁ + μ₂). -/
def s₁ (μ : ℤ × ℤ) : ℤ × ℤ := (-μ.1, μ.1 + μ.2)
/-- The simple reflection s₂(μ) = (μ₁ + μ₂, -μ₂). -/
def s₂ (μ : ℤ × ℤ) : ℤ × ℤ := (μ.1 + μ.2, -μ.2)

/-- The six members of the Weyl group e, s₁, s₂, s₁s₂, s₂s₁, s₁s₂s₁, each with its sign ε(w). -/
def weylGroup : List ((ℤ × ℤ → ℤ × ℤ) × ℤ) :=
  [(id, 1), (s₁, -1), (s₂, -1), (s₁ ∘ s₂, 1), (s₂ ∘ s₁, 1), (s₁ ∘ s₂ ∘ s₁, -1)]

/-- Kostant's signed sum Σ_{w ∈ W} ε(w) P(w(λ + ρ) - (μ + ρ)), for a given partition count P. -/
def kostantSum (P : ℤ × ℤ → ℤ) (lam μ : ℤ × ℤ) : ℤ :=
  (weylGroup.map fun w => w.2 * P (w.1 (lam + ρ) - (μ + ρ))).sum

/-- Membership in the partition set, in coordinates. -/
theorem kostantP_mem_iff (c : ℕ × ℕ × ℕ) (ν : ℤ × ℤ) :
    (c.1 : ℤ) • α₁ + (c.2.1 : ℤ) • α₂ + (c.2.2 : ℤ) • (α₁ + α₂) = ν ↔
      2 * ((c.1 : ℤ) + c.2.2) - ((c.2.1 : ℤ) + c.2.2) = ν.1 ∧
      -((c.1 : ℤ) + c.2.2) + 2 * ((c.2.1 : ℤ) + c.2.2) = ν.2 := by
  obtain ⟨ν1, ν2⟩ := ν
  simp only [α₁, α₂, Prod.ext_iff, Prod.smul_mk, Prod.mk_add_mk,
    smul_eq_mul]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> omega

/-- If ν is not a whole-number combination of the simple roots, the partition count is 0. -/
theorem kostantP_eq_zero_of (ν : ℤ × ℤ)
    (h : ∀ x y : ℤ, 0 ≤ x → 0 ≤ y → 2 * x - y = ν.1 → -x + 2 * y = ν.2 → False) :
    kostantP ν = 0 := by
  unfold kostantP
  have hempty : {c : ℕ × ℕ × ℕ |
      (c.1 : ℤ) • α₁ + (c.2.1 : ℤ) • α₂ + (c.2.2 : ℤ) • (α₁ + α₂) = ν} = ∅ := by
    refine Set.eq_empty_of_forall_notMem fun c hc => ?_
    obtain ⟨h1, h2⟩ := (kostantP_mem_iff c ν).mp hc
    exact h _ _ (by positivity) (by positivity) h1 h2
  rw [hempty, Set.ncard_empty]

/-- **Kostant's partition count for sl(3).** If ν = n₁α₁ + n₂α₂ with n₁, n₂ whole numbers
at least 0, the number of ways to write ν as a sum of positive roots is min(n₁, n₂) + 1:
choose how many copies of α₁ + α₂ to use, from 0 up to min(n₁, n₂); the rest is forced. -/
theorem kostant_partition_count_sl3 (n₁ n₂ : ℕ) :
    kostantP ((n₁ : ℤ) • α₁ + (n₂ : ℤ) • α₂) = min n₁ n₂ + 1 := by
  unfold kostantP
  have hset : {c : ℕ × ℕ × ℕ |
      (c.1 : ℤ) • α₁ + (c.2.1 : ℤ) • α₂ + (c.2.2 : ℤ) • (α₁ + α₂) =
        (n₁ : ℤ) • α₁ + (n₂ : ℤ) • α₂} =
      ↑((Finset.range (min n₁ n₂ + 1)).image fun k => (n₁ - k, n₂ - k, k)) := by
    ext ⟨c1, c2, c3⟩
    simp only [Set.mem_ofPred_eq, Finset.coe_image, Finset.coe_range,
      Set.mem_image, Set.mem_Iio, Prod.mk.injEq, α₁, α₂, Prod.smul_mk, Prod.mk_add_mk,
      smul_eq_mul]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨c3, ?_, ?_, ?_, rfl⟩ <;> omega
    · rintro ⟨k, hk, rfl, rfl, rfl⟩
      constructor <;> omega
  rw [hset, Set.ncard_coe_finset, Finset.card_image_of_injective, Finset.card_range]
  intro k l hkl
  simp only [Prod.mk.injEq] at hkl
  exact hkl.2.2

/-- The partition count is 0 when ν is not n₁α₁ + n₂α₂ with n₁, n₂ whole numbers at least 0. -/
theorem kostant_partition_count_sl3_eq_zero (ν : ℤ × ℤ)
    (h : ¬ ∃ n₁ n₂ : ℕ, ν = (n₁ : ℤ) • α₁ + (n₂ : ℤ) • α₂) :
    kostantP ν = 0 := by
  apply kostantP_eq_zero_of
  intro x y hx hy h1 h2
  apply h
  refine ⟨x.toNat, y.toNat, ?_⟩
  obtain ⟨ν1, ν2⟩ := ν
  simp only [α₁, α₂, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq] at h1 h2 ⊢
  constructor <;> omega

/-- **Kostant's formula at the top.** For a dominant integral top weight λ = (a, b), with a and b
whole numbers at least 0, Kostant's signed sum gives multiplicity 1 at λ itself. -/
theorem kostant_sum_top_weight (a b : ℕ) :
    kostantSum (fun ν => (kostantP ν : ℤ)) ((a : ℤ), (b : ℤ)) ((a : ℤ), (b : ℤ)) = 1 := by
  have h0 : kostantP 0 = 1 := by
    have := kostant_partition_count_sl3 0 0
    simpa using this
  simp only [kostantSum, weylGroup, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    id, sub_self, h0]
  rw [kostantP_eq_zero_of, kostantP_eq_zero_of, kostantP_eq_zero_of, kostantP_eq_zero_of,
    kostantP_eq_zero_of]
  · norm_num
  all_goals
    intro x y hx hy h1 h2
    simp only [Function.comp, s₁, s₂, ρ, Prod.fst_sub, Prod.snd_sub, Prod.fst_add,
      Prod.snd_add] at h1 h2
    omega

/-! ### The card's worked numbers

`sl3P` is the card's closed form for P, which the two theorems above justify: write
ν = n₁α₁ + n₂α₂, so n₁ = (2ν₁ + ν₂)/3 and n₂ = (ν₁ + 2ν₂)/3. -/

/-- The closed form P(n₁α₁ + n₂α₂) = min(n₁, n₂) + 1 for whole n₁, n₂ ≥ 0, and 0 otherwise. -/
def sl3P (ν : ℤ × ℤ) : ℤ :=
  if (2 * ν.1 + ν.2) % 3 = 0 ∧ 0 ≤ 2 * ν.1 + ν.2 ∧ 0 ≤ ν.1 + 2 * ν.2 then
    min ((2 * ν.1 + ν.2) / 3) ((ν.1 + 2 * ν.2) / 3) + 1
  else 0

/-- Kostant's multiplicity with the closed-form partition count. -/
def kostantMult (lam μ : ℤ × ℤ) : ℤ := kostantSum sl3P lam μ

/-- Three times the card's inner product: (u, v) = (2u₁v₁ + u₁v₂ + u₂v₁ + 2u₂v₂)/3. -/
def ip3 (u v : ℤ × ℤ) : ℤ := 2 * u.1 * v.1 + u.1 * v.2 + u.2 * v.1 + 2 * u.2 * v.2

/-- Three times Freudenthal's left side, (|λ+ρ|² - |μ+ρ|²) m(μ), with m from Kostant. -/
def freudenthalLHS (lam μ : ℤ × ℤ) : ℤ :=
  (ip3 (lam + ρ) (lam + ρ) - ip3 (μ + ρ) (μ + ρ)) * kostantMult lam μ

/-- Three times Freudenthal's right side, 2 Σ_{α>0} Σ_{k=1}^{6} m(μ+kα)(μ+kα, α), with m from
Kostant; six steps cover every root string of V(2, 2). -/
def freudenthalRHS (lam μ : ℤ × ℤ) : ℤ :=
  2 * (([α₁, α₂, α₁ + α₂].map fun α =>
    ((List.range 6).map fun j =>
      let v := μ + ((j + 1 : ℕ) : ℤ) • α
      kostantMult lam v * ip3 v α).sum).sum)

-- P(2α₁ + 2α₂) = 3 at the centre of V(2, 2); P(4α₁ + 4α₂) = 5, P(α₁ + 4α₂) = P(4α₁ + α₂) = 2.
example : sl3P ((2 : ℤ) • α₁ + (2 : ℤ) • α₂) = 3 := by decide
example : sl3P ((4 : ℤ) • α₁ + (4 : ℤ) • α₂) = 5 := by decide
example : sl3P ((1 : ℤ) • α₁ + (4 : ℤ) • α₂) = 2 := by decide
example : sl3P ((4 : ℤ) • α₁ + (1 : ℤ) • α₂) = 2 := by decide

-- V(2, 2): multiplicity 1 at the top (2, 2), at (3, 0), (0, 3) and the lowest weight (-2, -2),
-- 2 on the hexagon point (1, 1), 3 at the centre (0, 0).
example : kostantMult (2, 2) (2, 2) = 1 := by decide
example : kostantMult (2, 2) (3, 0) = 1 := by decide
example : kostantMult (2, 2) (0, 3) = 1 := by decide
example : kostantMult (2, 2) (1, 1) = 2 := by decide
example : kostantMult (2, 2) (0, 0) = 3 := by decide
example : kostantMult (2, 2) (-2, -2) = 1 := by decide

-- The 19 weights of V(2, 2) carry 27 states in all; the box -6..6 holds every weight.
set_option maxRecDepth 20000 in
example : (((List.range 13).flatMap fun i => (List.range 13).map fun j =>
    kostantMult (2, 2) ((i : ℤ) - 6, (j : ℤ) - 6))).sum = 27 := by decide
set_option maxRecDepth 20000 in
example : (((List.range 13).flatMap fun i => (List.range 13).map fun j =>
    if kostantMult (2, 2) ((i : ℤ) - 6, (j : ℤ) - 6) ≠ 0 then 1 else 0)).sum = 19 := by decide

-- Weyl's dimension formula (a + 1)(b + 1)(a + b + 2)/2 for V(2, 2).
example : (2 + 1) * (2 + 1) * (2 + 2 + 2) / 2 = 27 := by norm_num

-- |λ + ρ|² = 18 and |ρ|² = 2 (times 3), so the Casimir value on V(2, 2) is 18 - 2 = 16.
example : ip3 ((2, 2) + ρ) ((2, 2) + ρ) = 3 * 18 ∧ ip3 ρ ρ = 3 * 2 := by decide

-- Freudenthal's recursion holds on Kostant's numbers at (3, 0), (1, 1) and (0, 0):
-- 4 · 1 = 2 · 2, 10 · 2 = 20, 16 · 3 = 48 (all times 3).
example : freudenthalLHS (2, 2) (3, 0) = freudenthalRHS (2, 2) (3, 0) := by decide
example : freudenthalLHS (2, 2) (1, 1) = freudenthalRHS (2, 2) (1, 1) := by decide
example : freudenthalLHS (2, 2) (0, 0) = freudenthalRHS (2, 2) (0, 0) := by decide
example : freudenthalLHS (2, 2) (0, 0) = 3 * 48 := by decide

-- The gluons V(1, 1): the zero weight has multiplicity 2.
example : kostantMult (1, 1) (0, 0) = 2 := by decide

-- What breaks: the top weight (-1, 0) is not dominant, and Kostant's sum gives 0 there, not 1.
example : kostantMult (-1, 0) (-1, 0) = 0 := by decide

end Sl3Weights

open Sl3Weights

#print axioms kostantP_mem_iff
#print axioms kostantP_eq_zero_of
#print axioms kostant_partition_count_sl3
#print axioms kostant_partition_count_sl3_eq_zero
#print axioms kostant_sum_top_weight
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'Sl3Weights.kostantP_mem_iff' depends on axioms: [propext, Quot.sound]
'Sl3Weights.kostantP_eq_zero_of' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sl3Weights.kostant_partition_count_sl3' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sl3Weights.kostant_partition_count_sl3_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sl3Weights.kostant_sum_top_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Bigger representations.** Change `range(1, 5)` to `range(1, 7)` in the survey loop. Guess first: the dimension of V(3, 3)? It is 64, and Freudenthal, Kostant and Weyl still agree on every row.
> - **An edge weight by Kostant.** Add `(2, -4)` to the tuple in `for mu in ((-2, -2), (0, 0)):`. Guess first: how many terms survive? Two: $`P(2\alpha_1 + 4\alpha_2) = 3`$ for $`w = e`$ and $`-P(2\alpha_1 + \alpha_2) = -2`$ for $`s_2`$, so 3 − 2 = 1.
> - **Forget a root.** Delete `(1, 1)` from `POS`. Guess first: which road notices? Freudenthal now gives 1.2 on the hexagon and 1.6 at the centre, which the code prints rounded as 1 and 2, for a total of 20; the fractions give it away. Kostant's count and the Casimir are untouched, and the first assert stops the run.

---

## The usual mistake

> [!warning]
> **Counting weights as if each held one state.** V(2, 2) has 19 weights but 27 states. Treating every multiplicity as 1 loses the extra states on the hexagon and at the centre. Then the peeling of 8 × 8 removes too little at each step and the pieces come out wrong.
>
> - **Dropping the shift $`\rho`$.** The left side becomes $`\lvert\lambda\rvert^2 - \lvert\mu\rvert^2`$, and the outer weight (3, 0) gets 2.00 instead of 1.
> - **Stopping the string at one step.** Using only $`k = 1`$ gives the centre 1.50 instead of 3. A fraction is the warning sign.
> - **Keeping only the identity term in Kostant's sum.** The lowest weight gets 5 instead of 1, and the 19 weights total 47 instead of 27.
> - **Using a top weight that is not dominant.** For $`\lambda = (-1, 0)`$ Kostant's sum gives 0 at the top itself. There is no finite-dimensional V(−1, 0).

---

## Where you meet it in real life

- **Particle families.** Two octet baryons give 8 × 8 = 27 + 10 + 10 + 8 + 8 + 1 flavour states. The top row of the 27 holds the proton-proton, proton-neutron and neutron-neutron states with spins paired to zero. The split is found by exactly the peeling the code does.
- **Gluons.** The eight gluons are V(1, 1). Its zero weight has multiplicity 2: the two gluons whose weight is zero ([The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md) splits 8 = 2 + 6).
- **Software for Lie algebras.** Programs that tabulate representations of large algebras, such as E8, use Freudenthal's recursion. It needs only the weights above, and it uses each Weyl orbit once. Kostant's sum has one term per Weyl-group member, which grows too fast for large algebras.
- **Model building.** Grand unified theories place known particles inside one representation of a larger algebra. Splitting that representation under the smaller algebra again means matching multiplicities, weight by weight.
- **Counting in combinatorics.** Kostant's $`P`$ is a vector partition function: it counts the ways to write a vector as a sum of fixed vectors. The same kind of count enumerates integer flows through a network.

> **Say it back**
> A weight is the pair of numbers the diagonal matrices read off a state, and its multiplicity is how many independent states share it. Freudenthal takes the trace of the Casimir on one weight space two ways and gets a recursion from the top weight down. Kostant writes the multiplicity as a signed sum over the six Weyl-group symmetries of the number of ways to split a gap into positive roots. For V(2, 2) of sl(3) both give 1 on 12 outer weights, 2 on 6 hexagon weights and 3 at the centre, 27 states in all. A real Casimir matrix on 36 states agrees weight by weight.

---

## What this builds on

- [Weyl's character formula, proved](02-weyl-character-formula-proved.md): the alternating sum over the Weyl group that Kostant's formula unpacks into partition counts.
- [Highest weights](../08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md): one irreducible representation per dominant weight, the dimension formula that checks the total, and the gluon diagram whose doubled centre this card counts.
- [Root systems and Dynkin diagrams](../08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md): the roots of sl(3), the Weyl group of reflections and the inner product on weights.
- [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md): ladders symmetric under reflection, and the Casimir of sl(2), which this card generalises.
- [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md): the invariant form that builds the Casimir, and the split of sl(3) into the Cartan part and six root lines.

## Where this goes next

- [Lie algebra cohomology](04-lie-algebra-cohomology-and-whitehead-lemmas.md): the Casimir used again, now to prove Whitehead's lemmas and complete reducibility.
- [Affine Kac-Moody algebras](05-kac-moody-and-affine-lie-algebras.md): the Weyl-Kac character formula has the same shape over an infinite Weyl group, and Freudenthal's recursion carries over.
- [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md): a different 27, the Albert algebra, which is a representation of the exceptional algebra E6, not of sl(3).

Multiplicities say how many states one piece holds at each weight; how many copies of V(ν) sit inside V(λ) ⊗ V(μ), without peeling weight by weight, is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Freudenthal, Hans. "Zur Berechnung der Charaktere der halbeinfachen Lieschen Gruppen. I." *Indagationes Mathematicae (Proceedings)* 57 (1954): 369–376. [doi:10.1016/S1385-7258(54)50046-6](https://doi.org/10.1016/S1385-7258(54)50046-6). The original recursion for multiplicities.
- Kostant, Bertram. "A formula for the multiplicity of a weight." *Transactions of the American Mathematical Society* 93 (1959): 53–73. [doi:10.1090/S0002-9947-1959-0109192-6](https://doi.org/10.1090/S0002-9947-1959-0109192-6). The alternating sum of partition counts.
- Humphreys, James E. *Introduction to Lie Algebras and Representation Theory*. Springer, 1972. [Chapter VI, "Representation Theory"](https://doi.org/10.1007/978-1-4612-6398-2_6). Section 22 proves Freudenthal's formula with the Casimir; section 24 derives Kostant's formula; section 21 gives the Weyl symmetry of multiplicities.
- Fulton, William, and Joe Harris. *Representation Theory: A First Course*. Springer, 1991. [Lecture 25, "More Character Formulas"](https://doi.org/10.1007/978-1-4612-0979-9_25). Freudenthal's multiplicity formula and Kostant's formula, side by side, with exercises on small algebras.
