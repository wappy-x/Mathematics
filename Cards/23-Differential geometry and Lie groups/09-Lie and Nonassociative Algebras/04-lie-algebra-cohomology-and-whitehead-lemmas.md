# Lie algebra cohomology: H^1 counts derivations that are not brackets, H^2 counts central extensions, and over the complex numbers both vanish for a semisimple algebra

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Lie algebra cohomology

---

## General Overview

A particle on a line has a position and a momentum. Shifting the position and shifting the momentum are two moves, and in classical mechanics they commute: shift then kick equals kick then shift. Their rates of change, x and y, span the **abelian plane** $`\mathbb{R}^2`$: a Lie algebra whose bracket is always zero ([Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md)).

Quantum mechanics changes one entry. Position and momentum no longer commute: $`[x, p] = i\hbar`$, where p is the momentum direction, called y here. The answer is a fixed number times a new direction that commutes with everything ([Uncertainty](../../13-Engineering%20mathematics/09-Quantum%20Mechanics%20in%20Outline/05-uncertainty-principle.md)). Call that direction z. The rule $`[x, y] = z`$ defines the 3-dimensional **Heisenberg algebra**.

Two questions follow, and this card answers both with one machine.

- **How many ways can a central direction be bolted on?** For the plane: exactly one, up to scale. The only freedom is the size of the constant, which physics calls ħ. In symbols, $`H^2(\mathbb{R}^2, \mathbb{R})`$ has dimension 1.
- **How many symmetries does the result have that are not built in?** The Heisenberg algebra has a 6-dimensional space of infinitesimal symmetries. Only 2 dimensions of them are brackets with its own members. The other 4 are new: the linear stretches and shears of the phase plane, with z scaled to match. In symbols, $`H^1`$ has dimension 4.

For the spin algebra sl(2) both answers are zero. Every symmetry is a bracket, and no central direction can be added without being split off again. Whitehead's two lemmas say this holds for every **semisimple** algebra (one with no nonzero solvable ideal, [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md)). The first lemma also proves Weyl's theorem: every finite-dimensional representation splits into irreducible pieces. Two spin-1/2 particles always split into a triplet plus a singlet, and the card finds the singlet by a formula.

**Lie algebra cohomology is a ladder of linear maps $`d`$ built from the bracket; its first rung $`H^1`$ counts symmetries that are not brackets, its second $`H^2`$ counts central extensions, and for a semisimple algebra in characteristic 0 both vanish, which forces representations to split.**

**What kind of fact this is:** definitions (cochains, $`d`$, $`H^n`$), theorems proved on this card in Why it works ($`H^1`$ is outer derivations, $`H^2`$ is central extensions, Whitehead's first lemma, Weyl's theorem, the second lemma for trivial coefficients), and theorems stated with a source (the second lemma for other modules, with Weibel, section 7.8, as source; the Levi decomposition and Malcev's conjugacy, with Weibel, Theorem 7.8.13, as source and the proof outlined).

### The picture: one ladder, four rungs read

```mermaid
flowchart LR
    C0["C^0: vectors m of M<br/>H^0 = vectors every x kills"] -->|"d"| C1["C^1: linear maps f from g to M<br/>H^1 = derivations not brackets"]
    C1 -->|"d"| C2["C^2: skew maps c(x, y)<br/>H^2 = central extensions"]
    C2 -->|"d"| C3["C^3: skew maps of 3 arguments<br/>H^3 = 1 for sl(2), trivial values"]
```

Each arrow is the map $`d`$ below. Applying it twice gives zero, so each rung can be read as "what passes the test, modulo what passes for a trivial reason".

---

## The formula

Notation first, in words.

- $`\mathfrak{g}`$ is a Lie algebra with members $`x, y, z, w`$ and bracket $`[x, y]`$.
- A **module** $`M`$ is a vector space on which each $`x`$ acts by a linear map, written $`x \cdot m`$, keeping brackets: $`x \cdot (y \cdot m) - y \cdot (x \cdot m) = [x, y] \cdot m`$. It is a representation, viewed as the space acted on ([Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md)). The **trivial module** $`\mathbb{R}`$ has every $`x`$ acting as 0. The **adjoint module** is $`\mathfrak{g}`$ itself, with $`x \cdot y = [x, y]`$.
- An **n-cochain** is a map $`\omega(x_1, \ldots, x_n)`$ from n members to $`M`$, linear in each slot and **alternating**: swapping two arguments flips the sign. They form a space $`C^n(\mathfrak{g}, M)`$. A 0-cochain is one vector of $`M`$.

The **Chevalley-Eilenberg map** $`d`$ sends n-cochains to (n+1)-cochains. In degrees 0 to 3:

```math
\begin{aligned} (dm)(x) &= x \cdot m \\ (df)(x, y) &= x \cdot f(y) - y \cdot f(x) - f([x, y]) \\ (dc)(x, y, z) &= x \cdot c(y, z) - y \cdot c(x, z) + z \cdot c(x, y) - c([x, y], z) + c([x, z], y) - c([y, z], x) \\ (d\varphi)(w, x, y, z) &= w \cdot \varphi(x, y, z) - x \cdot \varphi(w, y, z) + y \cdot \varphi(w, x, z) - z \cdot \varphi(w, x, y) \\ &\quad - \varphi([w, x], y, z) + \varphi([w, y], x, z) - \varphi([w, z], x, y) - \varphi([x, y], w, z) + \varphi([x, z], w, y) - \varphi([y, z], w, x) \end{aligned}
```

**Read it aloud:** act with each argument on the value at the others, with alternating signs; then bracket each pair of arguments and feed the bracket back in, again with alternating signs.

The general rule has the same two sums. Count the arguments from 1. The first sum runs over each argument $`x_i`$ left out, with sign $`(-1)^{i+1}`$. The second runs over each pair $`i < j`$, with $`[x_i, x_j]`$ put first and sign $`(-1)^{i+j}`$. Then $`d \circ d = 0`$, and

```math
H^n(\mathfrak{g}, M) = \frac{Z^n}{B^n} = \frac{\ker\,(d : C^n \to C^{n+1})}{\mathrm{im}\,(d : C^{n-1} \to C^n)}, \qquad \dim H^n = \dim C^n - \mathrm{rank}\, d_n - \mathrm{rank}\, d_{n-1}
```

**Read it aloud:** the n-th cohomology is the cochains that d sends to zero, the **cocycles** $`Z^n`$, with the ones of the form d of something, the **coboundaries** $`B^n`$, counted as zero.

Read in low degrees, with the plane and the Heisenberg algebra:

- **$`H^0`$** is the vectors every $`x`$ kills. For the adjoint module that is the **centre**: the members that bracket to zero with everything. The Heisenberg centre is the line through z.
- **$`H^1(\mathfrak{g}, \mathfrak{g})`$.** For the adjoint module, $`df = 0`$ reads $`f([x, y]) = [f(x), y] + [x, f(y)]`$. That is a **derivation**: a linear map obeying the product rule for brackets. The coboundaries $`f = dm`$ are $`f(x) = [x, m]`$, which is minus the bracket map $`\mathrm{ad}\,m`$, so they are the **inner derivations**. $`H^1(\mathfrak{g}, \mathfrak{g}) = \mathrm{Der}(\mathfrak{g}) / \mathrm{ad}\,\mathfrak{g}`$, the **outer derivations**.
- **$`H^2(\mathfrak{g}, \mathbb{R})`$.** For the trivial module, $`dc = 0`$ reads $`c([x, y], z) + c([y, z], x) + c([z, x], y) = 0`$. The new bracket on $`\hat{\mathfrak{g}} = \mathfrak{g} \oplus \mathbb{R}`$,

```math
[(x, a), (y, b)] = ([x, y],\; c(x, y))
```

obeys the Jacobi identity exactly when $`c`$ is a cocycle. The added line $`\mathbb{R}`$ brackets to zero with everything: a **central extension**. For the plane, $`c(x, y) = 1`$ gives $`[x, y] = z`$: the Heisenberg algebra.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathfrak{g}`$; $`x, y, z, w`$ | the Lie algebra; its members | the plane $`\mathbb{R}^2`$, the Heisenberg algebra $`\mathfrak{h}`$, sl(2) | — |
| $`M`$; $`x \cdot m`$ | a module; the action of $`x`$ on a vector $`m`$ | $`\mathbb{R}`$ with every action 0; $`\mathfrak{h}`$ acting on itself | — |
| $`C^n`$; $`\omega`$, $`f`$, $`c`$, $`\varphi`$ | alternating n-argument maps to $`M`$; cochains of degree n, 1, 2, 3 | $`c(x, y) = 1`$ | $`\dim C^n`$ = (ways to choose n basis members) × $`\dim M`$ |
| $`d`$; $`Z^n`$, $`B^n`$ | the Chevalley-Eilenberg map; cocycles, coboundaries | every 2-cochain of the plane is a cocycle | — |
| $`H^n(\mathfrak{g}, M)`$ | cocycles modulo coboundaries | $`\dim H^2(\mathbb{R}^2, \mathbb{R}) = 1`$ | — |
| $`\mathrm{Der}`$; $`\mathrm{ad}\,m`$ | derivations; the inner one $`y \mapsto [m, y]`$ | $`\dim \mathrm{Der}(\mathfrak{h}) = 6`$, inner 2 | — |
| $`\hat{\mathfrak{g}}`$ | the central extension built from $`c`$ | $`\mathfrak{h}`$, with $`z`$ the new direction | a bigger centre |
| $`H`$, $`E`$, $`F`$ | the sl(2) basis: weight reader, step up, step down | $`[E, F] = H`$ | — |
| $`V`$; $`W`$, $`U`$ | a representation; a kept subspace; the quotient $`V/W`$ | two spins: $`V`$ 4-dim, triplet $`W`$, $`U`$ 1-dim | — |
| $`s`$; $`v`$ | a linear lift from $`U`$ into $`V`$; its correction | $`s(1) = e_{12}`$, $`v = (e_{12} + e_{21})/2`$ | — |
| $`\beta_V`$; $`\Omega_V`$; $`\lambda`$ | the trace form $`\mathrm{tr}(\rho(x)\rho(y))`$; the Casimir $`\sum x_i y_i`$ over dual bases; its value | Gram 8 and 4; $`\lambda = 1`$ | $`\lambda = \dim \mathfrak{g} / \dim V`$ |
| $`B`$; $`\mathfrak{r}`$, $`\mathfrak{s}`$ | the Killing form; the radical, a Levi factor | rigid motions: translations, rotations | — |

Letters said once: $`\mathfrak{h}`$ here is the Heisenberg algebra, not a Cartan subalgebra; $`H`$ in sl(2) is a matrix, not cohomology, which always carries a superscript. The Casimir is written $`\Omega`$ because $`c`$ is a cocycle; the sl(2) card's $`C = H^2 + 2EF + 2FE`$ is $`8\,\Omega`$ on the triplet.

### When it holds

- **Characteristic 0.** The Casimir proof divides by $`\lambda = \dim \mathfrak{g}/\dim V`$. Over the integers mod 2, $`[H, E] = 2E`$ becomes 0, sl(2) turns into the Heisenberg algebra, and $`H^1`$ of its adjoint module is 4, not 0.
- **Semisimple.** The plane and the Heisenberg algebra are solvable, so the lemmas say nothing about them: $`H^2(\mathbb{R}^2, \mathbb{R})`$ is 1 and $`H^1(\mathfrak{h}, \mathfrak{h})`$ is 4. The 1-dimensional algebra spanned by E acting on $`\mathbb{C}^2`$ has $`H^1 = 1`$ for the module that decides the split, and its kept line has no complement.
- **Finite dimension.** The Casimir argument needs a finite trace. Infinite-dimensional modules of sl(2) need not split: a Verma module (the ladder that never stops at the bottom) holds a kept sub-ladder with no kept complement.
- **Degrees 1 and 2 only, for trivial coefficients.** $`H^3(\mathfrak{sl}(2), \mathbb{R})`$ is 1, not 0. For a nontrivial irreducible module, every degree vanishes.

---

## Why it works

### Step 0: d measures failure, and a failure that is fixable counts as zero

Each rung asks: does a cochain pass a test, $`d\omega = 0`$? Some pass for a dull reason: they are $`d`$ of something one step lower. Cohomology counts the interesting passes.

In degree 1 the test is the product rule, and the dull passes are brackets. In degree 2 the test is the Jacobi identity, and the dull passes are extensions that a change of basis undoes. This is the same shape as [Group cohomology](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/11-group-cohomology-and-the-bar-resolution.md): crossed homomorphisms modulo principal ones, and factor sets modulo relabelling ([Group extensions](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/12-group-extensions-and-second-cohomology.md)). Both are [Derived functors](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/06-derived-functors-and-delta-functors.md) of "take the fixed vectors". Here $`H^n(\mathfrak{g}, M) = \mathrm{Ext}^n(\mathbb{R}, M)`$ over the universal enveloping algebra, the associative algebra generated by $`\mathfrak{g}`$ with $`xy - yx = [x, y]`$ ([Universal enveloping algebras](../../22-Algebraic%20geometry/14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/08-universal-enveloping-algebras-and-primitive-elements.md)).

### Step 1: d after d is zero

In degree 0, $`(d\,dm)(x, y) = x \cdot (y \cdot m) - y \cdot (x \cdot m) - [x, y] \cdot m = 0`$: that is the module rule. In degree 1, $`d\,df`$ for the trivial module is $`f([[x, y], z] + [[y, z], x] + [[z, x], y]) = 0`$: the Jacobi identity. So $`d \circ d = 0`$ is the bracket's own axioms, read twice. The code multiplies the matrices of $`d_{n+1}`$ and $`d_n`$ for every algebra and confirms zero.

### Step 2: H^1 of the adjoint module is outer derivations

Shown in The formula. For the Heisenberg algebra, write $`D x = a x + b y + p z`$ and $`D y = k x + e y + q z`$ (the letter c stays free for cocycles). The product rule then forces $`D z = D[x, y] = [Dx, y] + [x, Dy] = (a + e) z`$. The other brackets give no new condition. So six numbers $`a, b, k, e, p, q`$ are free: $`\dim \mathrm{Der}(\mathfrak{h}) = 6`$.

The inner ones: $`\mathrm{ad}\,x`$ sends $`y \mapsto z`$ (that is $`q`$), $`\mathrm{ad}\,y`$ sends $`x \mapsto -z`$ (that is $`p`$), and $`\mathrm{ad}\,z = 0`$ since z is central. That is 2 dimensions. So $`\dim H^1(\mathfrak{h}, \mathfrak{h}) = 6 - 2 = 4`$. The four survivors $`a, b, k, e`$ are all linear maps of the $`(x, y)`$ plane. The trace-zero ones, $`a + e = 0`$, keep z fixed: they are sl(2) acting on phase space, the squeezes and shears of quantum optics. The trace changes z, which rescales ħ.

For sl(2), $`\mathrm{ad}`$ is one-to-one, since the centre is 0. So inner derivations have dimension 3, and the derivation equations leave exactly 3: $`H^1 = 0`$. Step 4 proves this for every semisimple algebra.

### Step 3: H^2 with trivial coefficients is central extensions

Bracket $`\hat{\mathfrak{g}}`$ three times: the $`\mathfrak{g}`$ part obeys Jacobi already, and the $`\mathbb{R}`$ part is $`c([x, y], z) + c([y, z], x) + c([z, x], y)`$. So Jacobi holds exactly when $`dc = 0`$.

Change the lift of $`\mathfrak{g}`$ into $`\hat{\mathfrak{g}}`$ by a linear $`f`$: send $`x`$ to $`(x, f(x))`$ instead of $`(x, 0)`$. The new carry is $`c(x, y) - f([x, y]) = c + df`$. So cocycles that differ by a coboundary give the same extension, and $`c = df`$ exactly when some lift is closed under the bracket: the extension **splits** as $`\mathfrak{g} \oplus \mathbb{R}`$.

For the plane every bracket is 0, so every $`df`$ is 0 and every 2-cochain is a cocycle: $`C^2`$ is 1-dimensional, so $`H^2 = 1`$. The class is not zero, because a split extension of an abelian algebra is abelian, and the Heisenberg algebra has $`[x, y] = z \neq 0`$. The code builds $`\hat{\mathfrak{g}}`$ from $`c`$, checks Jacobi on all 27 triples, and finds its bracket table equal to $`\mathfrak{h}`$'s.

### Step 4: Whitehead's first lemma, by the Casimir

**Whitehead's first lemma:** for a semisimple $`\mathfrak{g}`$ over a field of characteristic 0 and a finite-dimensional module $`V`$, $`H^1(\mathfrak{g}, V) = 0`$.

The idea: the Casimir $`\Omega_V`$ commutes with the action. On an irreducible nontrivial $`V`$ it is invertible (over the complex numbers Schur's lemma makes it a nonzero number $`\lambda`$), and one formula then turns any cocycle into a coboundary.

<details>
<summary>Detailed proof: the Casimir undoes a 1-cocycle</summary>

Suppose first that $`V`$ is irreducible and every nonzero $`x`$ acts by a nonzero map. The trace form $`\beta_V(x, y) = \mathrm{tr}(\rho(x)\rho(y))`$ is invariant and, by Cartan's criterion, nondegenerate. Take a basis $`x_i`$ and the dual basis $`y_i`$, with $`\beta_V(x_i, y_j) = 1`$ when $`i = j`$ and 0 otherwise. Set $`\Omega_V = \sum_i x_i y_i`$, acting on $`V`$.

Its trace is $`\sum_i \beta_V(x_i, y_i) = \dim \mathfrak{g}`$, which is not 0 in characteristic 0, so $`\Omega_V \ne 0`$. It commutes with every $`x`$, so its kernel is a kept subspace; on irreducible $`V`$ that kernel is 0, and $`\Omega_V`$ is invertible. Over the complex numbers Schur's lemma makes it a number, $`\lambda = \dim \mathfrak{g} / \dim V`$.

Let $`f`$ be a 1-cocycle, $`f([x, y]) = x \cdot f(y) - y \cdot f(x)`$. Put $`v = \Omega_V^{-1} \sum_i x_i \cdot f(y_i)`$. Write $`[x, x_i] = \sum_j a_{ij} x_j`$ and $`[x, y_i] = \sum_j b_{ij} y_j`$. Invariance of $`\beta_V`$ gives $`a_{ij} = -b_{ji}`$. Then

$`\displaystyle x \cdot \sum_i x_i \cdot f(y_i) = \sum_{i,j} a_{ij}\, x_j \cdot f(y_i) + \sum_i x_i \cdot \big( f([x, y_i]) + y_i \cdot f(x) \big) = \sum_{i,j} (a_{ij} + b_{ji})\, x_j \cdot f(y_i) + \Omega_V f(x).`$

The middle sum is zero, and $`\Omega_V^{-1}`$ commutes with $`x`$, so $`x \cdot v = f(x)`$: $`f = dv`$.

If some $`x`$ act as 0, they form an ideal, and $`\mathfrak{g}`$ is that ideal plus a semisimple complement acting faithfully; build $`\Omega_V`$ from the complement and the same lines give $`f = dv`$ there. On the ideal itself $`f`$ is 0, because a semisimple ideal is spanned by its own brackets and $`f([a, b]) = a \cdot f(b) - b \cdot f(a) = 0`$ when $`a, b`$ act as 0; and $`x \cdot v = 0`$ there too. If $`V`$ is trivial, $`H^1(\mathfrak{g}, \mathbb{R})`$ is the linear maps killing $`[\mathfrak{g}, \mathfrak{g}]`$, and $`[\mathfrak{g}, \mathfrak{g}] = \mathfrak{g}`$ for semisimple $`\mathfrak{g}`$. If $`V`$ has a kept subspace $`W`$, the long exact sequence of [Derived functors](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/06-derived-functors-and-delta-functors.md) gives $`H^1(W) \to H^1(V) \to H^1(V/W)`$ exact; both ends are 0 by induction on dimension, so the middle is 0.

</details>

### Step 5: Weyl's theorem from the first lemma

Let $`W`$ be a kept subspace of $`V`$, with quotient $`U = V/W`$. Choose any linear lift $`s : U \to V`$. It may ignore the action. Measure that by $`f(x) = x \circ s - s \circ x`$, a map $`U \to W`$. Then $`f`$ is a 1-cocycle for the module $`\mathrm{Hom}(U, W)`$. By Step 4, $`f = dv`$ for some $`v`$ in $`\mathrm{Hom}(U, W)`$. Then $`s - v`$ commutes with the action, and its image is a kept complement to $`W`$.

So **every kept subspace has a kept complement**, and induction on dimension splits $`V`$ into irreducibles. The [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md) card cited this; this step proves it.

The two-spin example. $`V = \mathbb{C}^2 \otimes \mathbb{C}^2`$ with basis $`e_{11}, e_{12}, e_{21}, e_{22}`$. $`W`$ is the symmetric triplet, $`U = V/W`$ is 1-dimensional and trivial. The careless lift is $`s(1) = e_{12}`$, one spin up and one down. Then $`f(H) = 0`$, $`f(E) = e_{11}`$ and $`f(F) = e_{22}`$. With $`\lambda = 1`$, the formula gives $`v = \tfrac{1}{4}(E\,e_{22} + F\,e_{11}) = (e_{12} + e_{21})/2`$, and $`s - v = (e_{12} - e_{21})/2`$: the singlet. Here $`\sum_i x_i \cdot f(y_i)`$ is $`\Omega_V`$ applied to $`s`$, so the correction is the Casimir used as a sorting tool: it is 1 on the triplet and 0 on the singlet.

### Step 6: Whitehead's second lemma

**Whitehead's second lemma:** under the same hypotheses, $`H^2(\mathfrak{g}, V) = 0`$. For the trivial module it follows from the first lemma and the Killing form $`B`$.

<details>
<summary>Detailed proof: semisimple algebras have no central extensions</summary>

Let $`c`$ be a 2-cocycle with values in $`\mathbb{R}`$. Since $`B`$ is nondegenerate, there is one linear map $`D`$ with $`c(x, y) = B(Dx, y)`$ for all $`x, y`$. Rewrite the cocycle rule with the invariance $`B([u, v], w) = B(u, [v, w])`$:

$`\displaystyle B(D[x, y], z) = c([x, y], z) = -c([y, z], x) - c([z, x], y) = B([Dx, y], z) + B([x, Dy], z).`$

So $`D`$ is a derivation. By the first lemma with $`V = \mathfrak{g}`$, $`D = \mathrm{ad}\,w`$ for some $`w`$. Then $`c(x, y) = B([w, x], y) = B(w, [x, y])`$. Put $`f(u) = -B(w, u)`$: $`(df)(x, y) = -f([x, y]) = B(w, [x, y]) = c(x, y)`$. So every cocycle is a coboundary.

</details>

For a nontrivial irreducible module the Casimir again gives the answer: it acts by $`\lambda \neq 0`$ on cochains and equals $`d h + h d`$ for an explicit map $`h`$, so every cocycle is a coboundary in every degree (Weibel, section 7.8). The vanishing for trivial coefficients stops at degree 2. $`H^3(\mathfrak{sl}(2), \mathbb{R})`$ is spanned by $`B(x, [y, z])`$, the class of the 3-sphere $`SU(2)`$ in [de Rham cohomology](../04-Differential%20Forms/08-de-rham-cohomology.md).

### Step 7: the Levi decomposition (stated)

The **radical** $`\mathfrak{r}`$ of $`\mathfrak{g}`$ is its largest solvable ideal. The quotient $`\mathfrak{g}/\mathfrak{r}`$ is semisimple.

**Levi's theorem** (Weibel, Theorem 7.8.13): for a finite-dimensional $`\mathfrak{g}`$ over characteristic 0, $`\mathfrak{g}`$ contains a semisimple subalgebra $`\mathfrak{s}`$, a **Levi factor**, with $`\mathfrak{g} = \mathfrak{s} \oplus \mathfrak{r}`$ as vector spaces. When $`\mathfrak{r}`$ is abelian, the extension $`0 \to \mathfrak{r} \to \mathfrak{g} \to \mathfrak{g}/\mathfrak{r} \to 0`$ is classed by $`H^2(\mathfrak{g}/\mathfrak{r}, \mathfrak{r})`$, which is 0 by the second lemma, so it splits; the general case runs an induction down the derived series of $`\mathfrak{r}`$ (its brackets with itself, repeated). In that abelian case, $`H^1(\mathfrak{s}, \mathfrak{r}) = 0`$ also makes any two Levi factors conjugate; Malcev proved this in general (the remark after Weibel's Theorem 7.8.13).

The rigid motions of space show it. Their algebra is rotations so(3) plus translations $`\mathbb{R}^3`$. The translations are the radical. Rotations about any chosen point are a Levi factor. The code finds $`H^0`$ to $`H^3`$ of so(3) with values in $`\mathbb{R}^3`$ all 0. So the split exists, and rotations about two different points are conjugate by a translation.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| plane: sizes of $`C^0, C^1, C^2`$ | 1, 2, 1 | 1, 2, 1 |
| plane: every $`d`$ | bracket 0, action 0 | 0 |
| $`H^2(\mathbb{R}^2, \mathbb{R})`$ | $`1 - 0 - 0`$ | **1** |
| Heisenberg: free entries of $`D`$ | $`Dx`$: 3, $`Dy`$: 3, $`Dz = (a + e)z`$ forced | 6 |
| inner | $`\mathrm{ad}\,x`$, $`\mathrm{ad}\,y`$; $`\mathrm{ad}\,z = 0`$ | 2 |
| $`H^1(\mathfrak{h}, \mathfrak{h})`$ | 6 − 2 | **4** |
| sl(2): derivations, inner | centre 0, so ad is one-to-one | 3, 3 |
| $`H^1(\mathfrak{sl}(2), \mathfrak{sl}(2))`$ | 3 − 3 | **0** |
| two spins: cocycle of $`s(1) = e_{12}`$ | $`f(H), f(E), f(F)`$ | $`0, e_{11}, e_{22}`$ |
| trace-form Gram | $`\beta(H, H)`$, $`\beta(E, F)`$ | 8, 4 |
| Casimir value | $`\dim \mathfrak{g} / \dim W = 3/3`$ | 1 |
| correction | $`\tfrac{1}{4}(E\,e_{22} + F\,e_{11})`$ | $`(e_{12} + e_{21})/2`$ |
| complement | $`s - v`$ | **$`(e_{12} - e_{21})/2`$** |

The plane has one central extension, the Heisenberg algebra; that algebra has four symmetries that are not brackets; sl(2) has none, and the same Casimir that proves it finds the singlet of two spins.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Every derivation of $`\mathfrak{h}`$ called outer | $`H^1 = 6`$ | $`\mathrm{ad}\,x`$ and $`\mathrm{ad}\,y`$ are brackets, so they count as zero |
| Inner derivations counted as $`\dim \mathfrak{h} = 3`$ | $`H^1 = 3`$ | $`\mathrm{ad}\,z = 0`$: the centre gives no derivation |
| sl(2) over the integers mod 2 | Der 6, inner 2, $`H^1 = 4`$ | $`2E = 0`$, so sl(2) becomes the Heisenberg algebra: characteristic 0 fails |
| span(E) on $`\mathbb{C}^2`$, not semisimple | $`H^1 = 1`$ for $`\mathrm{Hom}(U, W)`$ | E kills $`e_1`$ and sends $`e_2`$ into $`W`$, so $`\mathrm{Hom}(U, W)`$ is trivial; the cocycle $`f(E) = e_1`$ is no coboundary, so the kept line has no complement |
| Whitehead applied in degree 3 | $`H^3(\mathfrak{sl}(2), \mathbb{R}) = 1`$ | the lemmas cover degrees 1 and 2 only |

The code prints all five.

---

## Code, from first principles, and it actually runs

The code builds the matrix of $`d`$ in degrees 0 to 3 from the general formula, for any algebra given by its bracket table and any module given by its matrices. It checks $`d \circ d = 0`$ and reads each $`\dim H^n`$ from exact ranks, over the rationals or the integers mod 2. It takes four roads. Road one is the cochain ladder. Road two solves the derivation equations directly and subtracts the rank of ad, for $`\mathfrak{h}`$, sl(2), sl(3) and sl(2) mod 2; it must agree with $`H^1`$ of the adjoint module. Road three builds the central extension from $`c(x, y) = 1`$ and tests Jacobi on every triple. Road four runs Weyl's construction on two spins and checks the result against the vectors H, E and F all kill, found by rank.

### Python

```python
# Lie algebra cohomology: the Chevalley-Eilenberg complex in degrees 0 to 3, derivations
# counted directly, a central extension built and tested, and Weyl's complement found by the Casimir.
from fractions import Fraction as Fr
from itertools import combinations, product
from math import gcd, comb
def rank(rows, p=0):  # exact rank: over the rationals (p = 0) or the integers mod p
    m = [[x % p if p else x for x in r] for r in rows]
    rk = 0
    for c in range(len(m[0]) if m else 0):
        piv = next((i for i in range(rk, len(m)) if m[i][c]), None)
        if piv is None:
            continue
        m[rk], m[piv] = m[piv], m[rk]
        a = m[rk][c]
        for i in range(rk + 1, len(m)):
            b = m[i][c]
            if b:
                row = [a * x - b * y for x, y in zip(m[i], m[rk])]
                m[i] = [x % p for x in row] if p else [x // (gcd(*row) or 1) for x in row]
        rk += 1
    return rk
def sign(S, idx):  # value of the basic alternating cochain on S at the arguments idx
    if sorted(idx) != list(S):
        return 0
    inv = sum(1 for a in range(len(idx)) for b in range(a + 1, len(idx)) if idx[a] > idx[b])
    return -1 if inv % 2 else 1
def d_matrix(br, act, k):  # the Chevalley-Eilenberg map d: C^k -> C^(k+1)
    n, dm = len(br), len(act[0])
    src, rows = list(combinations(range(n), k)), []
    for T in combinations(range(n), k + 1):
        for out in range(dm):
            row = []
            for S in src:
                for m in range(dm):
                    v = sum((-1) ** i * act[T[i]][out][m] for i in range(k + 1) if T[:i] + T[i + 1:] == S)
                    if out == m:
                        for i, j in combinations(range(k + 1), 2):
                            rest = [t for t in T if t not in (T[i], T[j])]
                            v += sum((-1) ** (i + j) * c * sign(S, [q] + rest) for q, c in enumerate(br[T[i]][T[j]]) if c)
                    row.append(v)
            rows.append(row)
    return rows
def matmul(A, B):
    return [[sum(A[i][t] * B[t][j] for t in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def cohomology(br, act, p=0, top=3):
    n, dm = len(br), len(act[0])
    ds = [d_matrix(br, act, k) for k in range(top + 2)]
    for k in range(top):  # d after d is zero: the formula's own consistency check
        if ds[k] and ds[k + 1]:
            assert not any(any(x for x in r) for r in matmul(ds[k + 1], ds[k])), "d d must vanish"
    r = [rank(d, p) for d in ds]
    return [comb(n, k) * dm - r[k] - (r[k - 1] if k else 0) for k in range(top + 1)]
def make(n, pairs):  # structure constants from the brackets [x_i, x_j] = vector
    br = [[[0] * n for _ in range(n)] for _ in range(n)]
    for (i, j), v in pairs.items():
        br[i][j], br[j][i] = list(v), [-x for x in v]
    return br
triv = lambda n: [[[0]] for _ in range(n)]
adj = lambda br: [[[br[i][m][o] for m in range(len(br))] for o in range(len(br))] for i in range(len(br))]
def derivations(br, p=0):  # D[x, y] = [Dx, y] + [x, Dy], solved directly for the n*n entries of D
    n, eqs = len(br), []
    for i, j, o in product(range(n), repeat=3):
        row = [0] * (n * n)
        for q in range(n):
            row[o * n + q] += br[i][j][q]
            row[q * n + i] -= br[q][j][o]
            row[q * n + j] -= br[i][q][o]
        eqs.append(row)
    inner = rank([[br[i][m][o] for o in range(n) for m in range(n)] for i in range(n)], p)
    return n * n - rank(eqs, p), inner
ab2 = make(2, {})
heis = make(3, {(0, 1): (0, 0, 1)})                       # x, y, z with [x, y] = z
sl2 = make(3, {(0, 1): (0, 2, 0), (0, 2): (0, 0, -2), (1, 2): (1, 0, 0)})   # H, E, F
so3 = make(3, {(0, 1): (0, 0, 1), (1, 2): (1, 0, 0), (2, 0): (0, 1, 0)})    # rotation rates L1, L2, L3
units = [(i, j) for i in range(3) for j in range(3) if i != j]
def sl3coords(M):  # traceless 3x3 matrix -> coordinates in E_ij (6), H1, H2
    return [M[i][j] for i, j in units] + [M[0][0], M[0][0] + M[1][1]]
basis3 = [[[int((r, c) == u) for c in range(3)] for r in range(3)] for u in units]
basis3 += [[[1, 0, 0], [0, -1, 0], [0, 0, 0]], [[0, 0, 0], [0, 1, 0], [0, 0, -1]]]
sl3 = [[sl3coords([[a - b for a, b in zip(r1, r2)] for r1, r2 in zip(matmul(X, Y), matmul(Y, X))]) for Y in basis3] for X in basis3]
rows = [("abelian plane R^2, trivial R", ab2, triv(2), 2), ("Heisenberg h, trivial R", heis, triv(3), 3),
        ("Heisenberg h, adjoint h", heis, adj(heis), 3), ("sl(2), trivial", sl2, triv(3), 3),
        ("sl(2), adjoint", sl2, adj(sl2), 3), ("so(3), on R^3 (rigid motions)", so3, adj(so3), 3),
        ("sl(3), trivial (gluons)", sl3, triv(8), 3), ("span(E), on C^2 by E: Hom(U, W)", make(1, {}), triv(1), 1)]
print("Chevalley-Eilenberg dimensions          H^0 H^1 H^2 H^3")
res = {}
for name, br, act, top in rows:
    res[name] = cohomology(br, act, 0, top)
    print(f"{name:<38}" + "".join(f"{h:>4}" for h in res[name]))
print(f"{'sl(2), adjoint, integers mod 2':<38}" + "".join(f"{h:>4}" for h in cohomology(sl2, adj(sl2), 2, 1)))
print("\nderivations, solved directly          Der inner outer")
der = {}
for name, br, p in [("Heisenberg h", heis, 0), ("sl(2)", sl2, 0), ("sl(3)", sl3, 0), ("sl(2) mod 2", sl2, 2)]:
    der[name] = derivations(br, p)
    print(f"{name:<38}{der[name][0]:>4}{der[name][1]:>6}{der[name][0] - der[name][1]:>6}")
print(f"mistake: every derivation of h called outer   H^1 = {der['Heisenberg h'][0]}")
print(f"mistake: inner counted as dim h, ad z kept    H^1 = {der['Heisenberg h'][0] - len(heis)}")
print(f"try: plane Der, inner {derivations(ab2)}; sl(2) mod 3 Der, inner {derivations(sl2, 3)}")
# the central extension of R^2 by the cocycle c(x, y) = 1: the bracket ([u, v], c(u, v)) on x, y, z
cc = [[0, 1], [-1, 0]]                                    # c(x, y) = 1, c(y, x) = -1
ext = [[(ab2[a][b] + [cc[a][b]]) if a < 2 and b < 2 else [0, 0, 0] for b in range(3)] for a in range(3)]
jac = all(sum(ext[a][b][q] * ext[q][c][o] + ext[b][c][q] * ext[q][a][o] + ext[c][a][q] * ext[q][b][o]
              for q in range(3)) == 0 for a in range(3) for b in range(3) for c in range(3) for o in range(3))
derived = rank([ext[a][b] for a in range(3) for b in range(3)])
print(f"\nextension of R^2 by c(x,y)=1: Jacobi holds {jac}, dim [g^, g^] = {derived} (split would give 0), equals h: {ext == heis}")
# Weyl's theorem on V = C^2 (x) C^2 for sl(2): W = symmetric part, U = V/W trivial; basis e11, e12, e21, e22
s1 = {"H": [[1, 0], [0, -1]], "E": [[0, 1], [0, 0]], "F": [[0, 0], [1, 0]]}
V = {k: [[Fr(M[a][c] * (b == d) + M[b][d] * (a == c)) for c in range(2) for d in range(2)] for a in range(2) for b in range(2)] for k, M in s1.items()}
names = ["H", "E", "F"]
tr = lambda A: sum(A[i][i] for i in range(4))
G = [[tr(matmul(V[a], V[b])) for b in names] for a in names]       # trace form; on W it equals this, U adds 0
minor = lambda r, c: [[G[a][b] for b in range(3) if b != c] for a in range(3) if a != r]
cof = lambda r, c: (-1) ** (r + c) * (minor(r, c)[0][0] * minor(r, c)[1][1] - minor(r, c)[0][1] * minor(r, c)[1][0])
detG = sum(G[0][c] * cof(0, c) for c in range(3))
Ginv = [[cof(j, i) / detG for j in range(3)] for i in range(3)]       # dual basis y_i = sum_j Ginv[i][j] x_j
cas = [[sum(Ginv[i][j] * matmul(V[names[i]], V[names[j]])[r][c] for i in range(3) for j in range(3)) for c in range(4)] for r in range(4)]
act = lambda A, v: [sum(A[r][c] * v[c] for c in range(4)) for r in range(4)]
s = [Fr(0), Fr(1), Fr(0), Fr(0)]                                    # a careless section: 1 -> e12
f = {k: act(V[k], s) for k in names}                                # the 1-cocycle f(x) = x.s(1), lands in W
lam = act(cas, f["E"])[0] / f["E"][0]
v = [x / lam for x in act(cas, s)]                                  # (1/lam) sum x_i f(y_i) = (1/lam) c.s
fix = [a - b for a, b in zip(s, v)]
show = lambda w: "(" + ", ".join(f"{float(x) + 0.0:.3f}" for x in w) + ")"
print(f"trace-form Gram on H, E, F: {[[int(x) for x in r] for r in G]}")
print(f"cocycle f(H), f(E), f(F): {show(f['H'])} {show(f['E'])} {show(f['F'])}")
print(f"Casimir value lambda = {float(lam):.3f}, dim g / dim W = {3 / 3:.3f}")
print(f"correction v = {show(v)}, complement s - v = {show(fix)}")
killed = [act(V[k], fix) for k in names]
kernel_dim = 4 - rank([[int(x) for x in r] for k in names for r in V[k]])
print(f"H, E, F on s - v: {' '.join(show(w) for w in killed)}; vectors killed by all three: {kernel_dim} dimension")
assert res["abelian plane R^2, trivial R"][:3] == [1, 2, 1], "H^2(R^2, R) is one-dimensional"
assert der["Heisenberg h"] == (6, 2) and res["Heisenberg h, adjoint h"][1] == 4, "two roads to H^1(h, h) = 4"
assert der["sl(2)"] == (3, 3) and res["sl(2), adjoint"][1] == 0, "two roads to H^1(sl2, sl2) = 0"
assert res["sl(2), trivial"] == [1, 0, 0, 1] and res["sl(3), trivial (gluons)"] == [1, 0, 0, 1], "Whitehead, and H^3 survives"
assert der["sl(3)"] == (8, 8) and der["sl(2) mod 2"] == (6, 2), "char 0 matters"
assert res["so(3), on R^3 (rigid motions)"] == [0, 0, 0, 0] and res["span(E), on C^2 by E: Hom(U, W)"][1] == 1
assert jac and derived == 1 and ext == heis, "the extension is a Lie algebra and is not split"
assert all(x == 0 for w in killed for x in w) and any(fix) and kernel_dim == 1 and lam == Fr(3, 3), "Weyl complement"
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Chevalley-Eilenberg dimensions          H^0 H^1 H^2 H^3
abelian plane R^2, trivial R             1   2   1
Heisenberg h, trivial R                  1   2   2   1
Heisenberg h, adjoint h                  1   4   5   2
sl(2), trivial                           1   0   0   1
sl(2), adjoint                           0   0   0   0
so(3), on R^3 (rigid motions)            0   0   0   0
sl(3), trivial (gluons)                  1   0   0   1
span(E), on C^2 by E: Hom(U, W)          1   1
sl(2), adjoint, integers mod 2           1   4

derivations, solved directly          Der inner outer
Heisenberg h                             6     2     4
sl(2)                                    3     3     0
sl(3)                                    8     8     0
sl(2) mod 2                              6     2     4
mistake: every derivation of h called outer   H^1 = 6
mistake: inner counted as dim h, ad z kept    H^1 = 3
try: plane Der, inner (4, 0); sl(2) mod 3 Der, inner (3, 3)

extension of R^2 by c(x,y)=1: Jacobi holds True, dim [g^, g^] = 1 (split would give 0), equals h: True
trace-form Gram on H, E, F: [[8, 0, 0], [0, 0, 4], [0, 4, 0]]
cocycle f(H), f(E), f(F): (0.000, 0.000, 0.000, 0.000) (1.000, 0.000, 0.000, 0.000) (0.000, 0.000, 0.000, 1.000)
Casimir value lambda = 1.000, dim g / dim W = 1.000
correction v = (0.000, 0.500, 0.500, 0.000), complement s - v = (0.000, 0.500, -0.500, 0.000)
H, E, F on s - v: (0.000, 0.000, 0.000, 0.000) (0.000, 0.000, 0.000, 0.000) (0.000, 0.000, 0.000, 0.000); vectors killed by all three: 1 dimension
ALL CHECKS PASS
```

### Rust

```rust
// Lie algebra cohomology: the Chevalley-Eilenberg complex in degrees 0 to 3, derivations
// counted directly, a central extension built and tested, and Weyl's complement found by the Casimir.
type Br = Vec<Vec<Vec<i64>>>; // br[i][j] = coordinates of [x_i, x_j]
type Mat = Vec<Vec<i64>>;
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn rank(rows: &Mat, p: i64) -> usize { // exact rank: over the rationals (p = 0) or the integers mod p
    let mut m: Mat = rows.iter().map(|r| r.iter().map(|&x| if p > 0 { x.rem_euclid(p) } else { x }).collect()).collect();
    let (mut rk, nc) = (0, if m.is_empty() { 0 } else { m[0].len() });
    for c in 0..nc {
        let piv = match (rk..m.len()).find(|&i| m[i][c] != 0) { Some(i) => i, None => continue };
        m.swap(rk, piv); let a = m[rk][c];
        for i in rk + 1..m.len() {
            let b = m[i][c];
            if b != 0 {
                let row: Vec<i64> = m[i].iter().zip(&m[rk]).map(|(x, y)| a * x - b * y).collect();
                let g = row.iter().fold(0, |g, &x| gcd(g, x)).max(1);
                m[i] = row.iter().map(|&x| if p > 0 { x.rem_euclid(p) } else { x / g }).collect();
            }
        }
        rk += 1;
    }
    rk
}
fn combos(n: usize, k: usize) -> Vec<Vec<usize>> {
    if k == 0 { return vec![vec![]]; }
    let mut out = vec![];
    for last in k - 1..n { for mut c in combos(last, k - 1) { c.push(last); out.push(c); } }
    out.sort();
    out
}
fn sign(s: &[usize], idx: &[usize]) -> i64 { // the basic alternating cochain on s, at the arguments idx
    let mut srt = idx.to_vec(); srt.sort();
    if srt != s { return 0; }
    let inv = (0..idx.len()).flat_map(|a| (a + 1..idx.len()).map(move |b| (a, b))).filter(|&(a, b)| idx[a] > idx[b]).count();
    if inv % 2 == 1 { -1 } else { 1 }
}
fn pm(e: usize) -> i64 { if e % 2 == 1 { -1 } else { 1 } }
fn d_matrix(br: &Br, act: &Br, k: usize) -> Mat { // the Chevalley-Eilenberg map d: C^k -> C^(k+1)
    let (n, dm) = (br.len(), act[0].len());
    let (src, mut rows) = (combos(n, k), vec![]);
    for t in combos(n, k + 1) { for out in 0..dm {
        let mut row = vec![];
        for s in &src { for m in 0..dm {
            let mut v = 0;
            for i in 0..=k { let mut r = t.clone(); r.remove(i); if r == *s { v += pm(i) * act[t[i]][out][m]; } }
            if out == m { for i in 0..=k { for j in i + 1..=k {
                let rest: Vec<usize> = t.iter().cloned().filter(|&x| x != t[i] && x != t[j]).collect();
                for (q, &c) in br[t[i]][t[j]].iter().enumerate() {
                    if c != 0 { let mut a = vec![q]; a.extend(&rest); v += pm(i + j) * c * sign(s, &a); }
                }
            } } }
            row.push(v);
        } }
        rows.push(row);
    } }
    rows
}
fn matmul(a: &Mat, b: &Mat) -> Mat {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|t| a[i][t] * b[t][j]).sum()).collect()).collect()
}
fn binom(n: usize, k: usize) -> usize { if k > n { 0 } else { (0..k).fold(1, |acc, i| acc * (n - i) / (i + 1)) } }
fn cohomology(br: &Br, act: &Br, p: i64, top: usize) -> Vec<usize> {
    let (n, dm) = (br.len(), act[0].len());
    let ds: Vec<Mat> = (0..top + 2).map(|k| d_matrix(br, act, k)).collect();
    for k in 0..top { if !ds[k].is_empty() && !ds[k + 1].is_empty() {
        assert!(matmul(&ds[k + 1], &ds[k]).iter().all(|r| r.iter().all(|&x| x == 0)), "d d must vanish");
    } }
    let r: Vec<usize> = ds.iter().map(|d| rank(d, p)).collect();
    (0..=top).map(|k| binom(n, k) * dm - r[k] - if k > 0 { r[k - 1] } else { 0 }).collect()
}
fn make(n: usize, pairs: &[((usize, usize), Vec<i64>)]) -> Br {
    let mut br = vec![vec![vec![0; n]; n]; n];
    for ((i, j), v) in pairs { br[*i][*j] = v.clone(); br[*j][*i] = v.iter().map(|x| -x).collect(); }
    br
}
fn triv(n: usize) -> Br { vec![vec![vec![0]]; n] }
fn adj(br: &Br) -> Br { let n = br.len(); (0..n).map(|i| (0..n).map(|o| (0..n).map(|m| br[i][m][o]).collect()).collect()).collect() }
fn derivations(br: &Br, p: i64) -> (usize, usize) { // D[x, y] = [Dx, y] + [x, Dy], solved for the n*n entries of D
    let (n, mut eqs) = (br.len(), vec![]);
    for i in 0..n { for j in 0..n { for o in 0..n {
        let mut row = vec![0; n * n];
        for q in 0..n { row[o * n + q] += br[i][j][q]; row[q * n + i] -= br[q][j][o]; row[q * n + j] -= br[i][q][o]; }
        eqs.push(row);
    } } }
    let ad: Mat = (0..n).map(|i| (0..n).flat_map(|o| (0..n).map(move |m| (o, m))).map(|(o, m)| br[i][m][o]).collect()).collect();
    (n * n - rank(&eqs, p), rank(&ad, p))
}
fn show(w: &[f64]) -> String { format!("({})", w.iter().map(|x| format!("{:.3}", x + 0.0)).collect::<Vec<_>>().join(", ")) }
fn main() {
    let ab2 = make(2, &[]);
    let heis = make(3, &[((0, 1), vec![0, 0, 1])]);
    let sl2 = make(3, &[((0, 1), vec![0, 2, 0]), ((0, 2), vec![0, 0, -2]), ((1, 2), vec![1, 0, 0])]);
    let so3 = make(3, &[((0, 1), vec![0, 0, 1]), ((1, 2), vec![1, 0, 0]), ((2, 0), vec![0, 1, 0])]);
    let units: Vec<(usize, usize)> = (0..3).flat_map(|i| (0..3).map(move |j| (i, j))).filter(|(i, j)| i != j).collect();
    let mut basis3: Vec<Mat> = units.iter().map(|&u| (0..3).map(|r| (0..3).map(|c| ((r, c) == u) as i64).collect()).collect()).collect();
    basis3.extend([vec![vec![1, 0, 0], vec![0, -1, 0], vec![0, 0, 0]], vec![vec![0, 0, 0], vec![0, 1, 0], vec![0, 0, -1]]]);
    let coords = |m: &Mat| -> Vec<i64> { let mut v: Vec<i64> = units.iter().map(|&(i, j)| m[i][j]).collect(); v.push(m[0][0]); v.push(m[0][0] + m[1][1]); v };
    let sl3: Br = basis3.iter().map(|x| basis3.iter().map(|y| {
        let (a, b) = (matmul(x, y), matmul(y, x));
        coords(&(0..3).map(|r| (0..3).map(|c| a[r][c] - b[r][c]).collect()).collect())
    }).collect()).collect();
    let rows: Vec<(&str, &Br, Br, usize)> = vec![("abelian plane R^2, trivial R", &ab2, triv(2), 2), ("Heisenberg h, trivial R", &heis, triv(3), 3),
        ("Heisenberg h, adjoint h", &heis, adj(&heis), 3), ("sl(2), trivial", &sl2, triv(3), 3),
        ("sl(2), adjoint", &sl2, adj(&sl2), 3), ("so(3), on R^3 (rigid motions)", &so3, adj(&so3), 3),
        ("sl(3), trivial (gluons)", &sl3, triv(8), 3)];
    let line = |name: &str, h: &[usize]| println!("{:<38}{}", name, h.iter().map(|x| format!("{:>4}", x)).collect::<String>());
    println!("Chevalley-Eilenberg dimensions          H^0 H^1 H^2 H^3");
    let mut res = vec![];
    for (name, br, act, top) in &rows { let h = cohomology(br, act, 0, *top); line(name, &h); res.push(h); }
    let eh = cohomology(&make(1, &[]), &triv(1), 0, 1);
    line("span(E), on C^2 by E: Hom(U, W)", &eh);
    line("sl(2), adjoint, integers mod 2", &cohomology(&sl2, &adj(&sl2), 2, 1));
    println!("\nderivations, solved directly          Der inner outer");
    let mut der = vec![]; for (name, br, p) in [("Heisenberg h", &heis, 0), ("sl(2)", &sl2, 0), ("sl(3)", &sl3, 0), ("sl(2) mod 2", &sl2, 2)] {
        let d = derivations(br, p);
        println!("{:<38}{:>4}{:>6}{:>6}", name, d.0, d.1, d.0 - d.1);
        der.push(d);
    }
    println!("mistake: every derivation of h called outer   H^1 = {}", der[0].0);
    println!("mistake: inner counted as dim h, ad z kept    H^1 = {}", der[0].0 - heis.len());
    println!("try: plane Der, inner {:?}; sl(2) mod 3 Der, inner {:?}", derivations(&ab2, 0), derivations(&sl2, 3));
    // the central extension of R^2 by the cocycle c(x, y) = 1: the bracket ([u, v], c(u, v)) on x, y, z
    let cc = [[0, 1], [-1, 0]];
    let ext: Br = (0..3).map(|a| (0..3).map(|b| if a < 2 && b < 2 { let mut v = ab2[a][b].clone(); v.push(cc[a][b]); v } else { vec![0, 0, 0] }).collect()).collect();
    let mut jac = true;
    for a in 0..3 { for b in 0..3 { for c in 0..3 { for o in 0..3 {
        let s: i64 = (0..3).map(|q| ext[a][b][q] * ext[q][c][o] + ext[b][c][q] * ext[q][a][o] + ext[c][a][q] * ext[q][b][o]).sum();
        if s != 0 { jac = false; }
    } } } }
    let derived = rank(&(0..9).map(|t| ext[t / 3][t % 3].clone()).collect(), 0);
    let tf = |b: bool| if b { "True" } else { "False" };
    println!("\nextension of R^2 by c(x,y)=1: Jacobi holds {}, dim [g^, g^] = {} (split would give 0), equals h: {}", tf(jac), derived, tf(ext == heis));
    // Weyl's theorem on V = C^2 (x) C^2 for sl(2): W = symmetric part, U = V/W trivial; basis e11, e12, e21, e22
    let s1: [Mat; 3] = [vec![vec![1, 0], vec![0, -1]], vec![vec![0, 1], vec![0, 0]], vec![vec![0, 0], vec![1, 0]]];
    let v4: Vec<Mat> = s1.iter().map(|m| (0..4).map(|r| (0..4).map(|c| {
        let (a, b, cc, d) = (r / 2, r % 2, c / 2, c % 2);
        m[a][cc] * (b == d) as i64 + m[b][d] * (a == cc) as i64
    }).collect()).collect()).collect();
    let g: Mat = (0..3).map(|a| (0..3).map(|b| { let p = matmul(&v4[a], &v4[b]); (0..4).map(|i| p[i][i]).sum() }).collect()).collect();
    let cof = |r: usize, c: usize| -> f64 {
        let mi: Vec<Vec<i64>> = (0..3).filter(|&a| a != r).map(|a| (0..3).filter(|&b| b != c).map(|b| g[a][b]).collect()).collect();
        (pm(r + c) * (mi[0][0] * mi[1][1] - mi[0][1] * mi[1][0])) as f64
    };
    let det_g: f64 = (0..3).map(|c| g[0][c] as f64 * cof(0, c)).sum();
    let mut cas = vec![vec![0.0; 4]; 4];
    for i in 0..3 { for j in 0..3 { let p = matmul(&v4[i], &v4[j]); for r in 0..4 { for c in 0..4 { cas[r][c] += cof(j, i) / det_g * p[r][c] as f64; } } } }
    let act = |a: &Vec<Vec<f64>>, v: &[f64]| -> Vec<f64> { (0..4).map(|r| (0..4).map(|c| a[r][c] * v[c]).sum()).collect() };
    let fl: Vec<Vec<Vec<f64>>> = v4.iter().map(|m| m.iter().map(|r| r.iter().map(|&x| x as f64).collect()).collect()).collect();
    let s = [0.0, 1.0, 0.0, 0.0]; // a careless section: 1 -> e12
    let f: Vec<Vec<f64>> = fl.iter().map(|m| act(m, &s)).collect(); // the 1-cocycle f(x) = x.s(1), lands in W
    let lam = act(&cas, &f[1])[0] / f[1][0];
    let v: Vec<f64> = act(&cas, &s).iter().map(|x| x / lam).collect(); // (1/lam) sum x_i f(y_i) = (1/lam) c.s
    let fix: Vec<f64> = s.iter().zip(&v).map(|(a, b)| a - b).collect();
    println!("trace-form Gram on H, E, F: {:?}", g);
    println!("cocycle f(H), f(E), f(F): {} {} {}", show(&f[0]), show(&f[1]), show(&f[2]));
    println!("Casimir value lambda = {:.3}, dim g / dim W = {:.3}", lam, 3.0 / 3.0);
    println!("correction v = {}, complement s - v = {}", show(&v), show(&fix));
    let killed: Vec<Vec<f64>> = fl.iter().map(|m| act(m, &fix)).collect();
    let kernel_dim = 4 - rank(&v4.iter().flat_map(|m| m.iter().cloned()).collect(), 0);
    println!("H, E, F on s - v: {}; vectors killed by all three: {} dimension", killed.iter().map(|w| show(w)).collect::<Vec<_>>().join(" "), kernel_dim);
    assert!(res[0][..3] == [1, 2, 1], "H^2(R^2, R) is one-dimensional");
    assert!(der[0] == (6, 2) && res[2][1] == 4, "two roads to H^1(h, h) = 4");
    assert!(der[1] == (3, 3) && res[4][1] == 0, "two roads to H^1(sl2, sl2) = 0");
    assert!(res[3] == [1, 0, 0, 1] && res[6] == [1, 0, 0, 1], "Whitehead, and H^3 survives");
    assert!(der[2] == (8, 8) && der[3] == (6, 2), "char 0 matters");
    assert!(res[5] == [0, 0, 0, 0] && eh[1] == 1);
    assert!(jac && derived == 1 && ext == heis, "the extension is a Lie algebra and is not split");
    assert!(killed.iter().all(|w| w.iter().all(|&x| x == 0.0)) && fix.iter().any(|&x| x != 0.0) && kernel_dim == 1 && lam == 1.0, "Weyl complement");
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Chevalley-Eilenberg dimensions          H^0 H^1 H^2 H^3
abelian plane R^2, trivial R             1   2   1
Heisenberg h, trivial R                  1   2   2   1
Heisenberg h, adjoint h                  1   4   5   2
sl(2), trivial                           1   0   0   1
sl(2), adjoint                           0   0   0   0
so(3), on R^3 (rigid motions)            0   0   0   0
sl(3), trivial (gluons)                  1   0   0   1
span(E), on C^2 by E: Hom(U, W)          1   1
sl(2), adjoint, integers mod 2           1   4

derivations, solved directly          Der inner outer
Heisenberg h                             6     2     4
sl(2)                                    3     3     0
sl(3)                                    8     8     0
sl(2) mod 2                              6     2     4
mistake: every derivation of h called outer   H^1 = 6
mistake: inner counted as dim h, ad z kept    H^1 = 3
try: plane Der, inner (4, 0); sl(2) mod 3 Der, inner (3, 3)

extension of R^2 by c(x,y)=1: Jacobi holds True, dim [g^, g^] = 1 (split would give 0), equals h: True
trace-form Gram on H, E, F: [[8, 0, 0], [0, 0, 4], [0, 4, 0]]
cocycle f(H), f(E), f(F): (0.000, 0.000, 0.000, 0.000) (1.000, 0.000, 0.000, 0.000) (0.000, 0.000, 0.000, 1.000)
Casimir value lambda = 1.000, dim g / dim W = 1.000
correction v = (0.000, 0.500, 0.500, 0.000), complement s - v = (0.000, 0.500, -0.500, 0.000)
H, E, F on s - v: (0.000, 0.000, 0.000, 0.000) (0.000, 0.000, 0.000, 0.000) (0.000, 0.000, 0.000, 0.000); vectors killed by all three: 1 dimension
ALL CHECKS PASS
```

### Lean

Lean proves Whitehead's first lemma and Weyl's theorem for every finite-dimensional semisimple algebra over a field of characteristic 0.

- Take such an algebra $`\mathfrak{g}`$. Then every derivation of $`\mathfrak{g}`$ is inner, so $`H^1(\mathfrak{g}, \mathfrak{g}) = 0`$.
- Take a 2-cocycle $`c`$ with values in the trivial module, the field itself. Then $`c = df`$ for some 1-cochain $`f`$, so every central extension splits.
- Take a finite-dimensional module $`V`$ and a 1-cocycle $`f`$, so $`df = 0`$. Then $`f(x) = x \cdot v`$ for one vector $`v`$ of $`V`$.
- Take a kept subspace $`W`$ of a finite-dimensional module $`V`$. Then $`W`$ has a kept complement.
- Take the two-spin matrices for H, E and F. Then $`[E, F] = H`$, and the trace-form Gram entries are 8 and 4.
- Take the careless lift $`s(1) = e_{12}`$. Then $`f(E) = e_{11}`$ and $`f(F) = e_{22}`$, and H, E and F all kill $`e_{12} - e_{21}`$.

The cohomology dimensions, the Heisenberg algebra, the mod 2 failure and the rigid motions are left to the Python and Rust checks.

```lean
-- Lie algebra cohomology: for a finite-dimensional semisimple Lie algebra over a field of characteristic 0, every derivation is inner (H^1 of the adjoint module vanishes), every 2-cocycle with trivial coefficients is a coboundary (H^2 vanishes), every 1-cocycle in a finite-dimensional module is a coboundary, and every submodule has a complement.
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Killing
import Mathlib.Algebra.Lie.Semisimple.Basic
import Mathlib.Algebra.Lie.Abelian
import Mathlib.Algebra.Lie.CartanCriterion
import Mathlib.Algebra.Lie.Engel
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul

open LieModule.Cohomology Matrix

/-- Helper: every ideal of a finite-dimensional semisimple Lie algebra in characteristic 0 is
perfect, `⁅I, I⁆ = I`. -/
theorem lacw_lie_self_eq {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L] (I : LieIdeal K L) :
    ⁅I, I⁆ = I := by
  apply le_antisymm (LieSubmodule.lie_le_right I I)
  set D : LieIdeal K L := ⁅I, I⁆ with hD
  have hc := LieIdeal.isCompl_killingCompl D
  set C := LieIdeal.killingCompl K L D
  have hA : I ⊓ C = ⊥ := by
    have : IsLieAbelian (↥(I ⊓ C)) := by
      rw [LieSubmodule.lie_abelian_iff_lie_self_eq_bot]
      have h1 : ⁅I ⊓ C, I ⊓ C⁆ ≤ D := LieSubmodule.mono_lie inf_le_left inf_le_left
      have h2 : ⁅I ⊓ C, I ⊓ C⁆ ≤ C := (LieSubmodule.lie_le_right _ _).trans inf_le_right
      exact eq_bot_iff.mpr (hc.inf_eq_bot ▸ le_inf h1 h2)
    exact LieAlgebra.IsKilling.ideal_eq_bot_of_isLieAbelian _
  intro x hx
  have hx' : x ∈ D ⊔ C := hc.sup_eq_top ▸ LieSubmodule.mem_top x
  obtain ⟨d, hd, c, hc', rfl⟩ := (LieSubmodule.mem_sup _ _ _).mp hx'
  have hcI : c ∈ I := by
    have := I.sub_mem hx (LieSubmodule.lie_le_right I I hd)
    simpa using this
  have hcC : c ∈ I ⊓ C := (LieSubmodule.mem_inf _ _ _).mpr ⟨hcI, hc'⟩
  rw [hA, LieSubmodule.mem_bot] at hcC
  rw [hcC, add_zero]
  exact hd

#print axioms lacw_lie_self_eq


/-- Helper: the Casimir identity. If `u`, `v` are dual families for an invariant form `β` modulo
`J`, then `∑ P ⁅x, u i⁆ (v i) + P (u i) ⁅x, v i⁆ = 0` for every bilinear `P` vanishing on `J`. -/
theorem lacw_casimir_sum {K L V ι : Type*} [Field K] [LieRing L] [LieAlgebra K L]
    [AddCommGroup V] [Module K V] [Fintype ι]
    (β : L →ₗ[K] L →ₗ[K] K) (hβ : ∀ x a b : L, β ⁅x, a⁆ b = - β ⁅x, b⁆ a)
    (J : Submodule K L) (u v : ι → L)
    (h1 : ∀ y, y - ∑ k, β y (v k) • u k ∈ J) (h2 : ∀ y, y - ∑ k, β y (u k) • v k ∈ J)
    (P : L →ₗ[K] L →ₗ[K] V) (hPl : ∀ j ∈ J, ∀ b, P j b = 0) (hPr : ∀ a, ∀ j ∈ J, P a j = 0)
    (x : L) : ∑ i, (P ⁅x, u i⁆ (v i) + P (u i) ⁅x, v i⁆) = 0 := by
  have e1 : ∀ a b, P a b = ∑ k, β a (v k) • P (u k) b := by
    intro a b
    have := hPl _ (h1 a) b
    simpa [sub_eq_zero, map_sum, map_smul] using this
  have e2 : ∀ a b, P a b = ∑ k, β b (u k) • P a (v k) := by
    intro a b
    have := hPr a _ (h2 b)
    simpa [sub_eq_zero, map_sum, map_smul] using this
  have s1 : ∑ i, P ⁅x, u i⁆ (v i) = ∑ i, ∑ k, β ⁅x, u i⁆ (v k) • P (u k) (v i) :=
    Finset.sum_congr rfl fun i _ => e1 _ _
  have s2 : ∑ i, P (u i) ⁅x, v i⁆ = ∑ i, ∑ k, β ⁅x, v i⁆ (u k) • P (u i) (v k) :=
    Finset.sum_congr rfl fun i _ => e2 _ _
  rw [Finset.sum_add_distrib, s1, s2,
    Finset.sum_comm (f := fun i k => β ⁅x, v i⁆ (u k) • P (u i) (v k)),
    ← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun a _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun b _ => ?_
  rw [hβ, neg_smul, neg_add_cancel]

#print axioms lacw_casimir_sum


universe w

/-- Helper: Whitehead's first lemma for a module with no proper nonzero submodule, via the
Casimir operator of the trace form. -/
theorem lacw_whitehead_irred {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L]
    (M : Type w) [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
    [FiniteDimensional K M] (hred : ∀ N : LieSubmodule K L M, N ≠ ⊥ → N = ⊤)
    (f : L →ₗ[K] M) (hf : ∀ x y, ⁅x, f y⁆ - ⁅y, f x⁆ - f ⁅x, y⁆ = 0) :
    ∃ m : M, ∀ x, f x = ⁅x, m⁆ := by
  rcases subsingleton_or_nontrivial M with hM | hM
  · exact ⟨0, fun x => Subsingleton.elim _ _⟩
  set β := LieModule.traceForm K L M with hβdef
  let J : LieIdeal K L :=
    { carrier := {x | ∀ y, β x y = 0}
      add_mem' := fun {a b} ha hb y => by simp [ha y, hb y]
      zero_mem' := fun y => by simp
      smul_mem' := fun c a ha y => by simp [ha y]
      lie_mem := fun {z x} hx y => by
        show β ⁅z, x⁆ y = 0
        rw [LieModule.traceForm_apply_lie_apply', show β x ⁅z, y⁆ = 0 from hx _, neg_zero] }
  have memJ : ∀ x, x ∈ J ↔ ∀ y, β x y = 0 := fun x => Iff.rfl
  have hperf : ⁅J, J⁆ = J := lacw_lie_self_eq J
  -- J acts trivially on M
  have hJ : ∀ j ∈ J, ∀ m : M, ⁅j, m⁆ = 0 := by
    have htf : LieModule.traceForm K J M = 0 := by
      ext ⟨x, hx⟩ ⟨y, hy⟩
      exact hx y
    have hnil := LieModule.isNilpotent_derivedSeries_of_traceForm_eq_zero htf
    have hds : LieAlgebra.derivedSeries K J 1 = ⊤ := by
      rw [LieIdeal.derivedSeries_eq_derivedSeriesOfIdeal_comap,
        LieAlgebra.derivedSeriesOfIdeal_succ, LieAlgebra.derivedSeriesOfIdeal_zero, hperf,
        LieIdeal.comap_incl_self]
    have hnil' : ∀ j : J, IsNilpotent (LieModule.toEnd K J M j) := by
      intro j
      exact (LieModule.isNilpotent_iff_forall' (R := K)).mp hnil ⟨j, hds ▸ LieSubmodule.mem_top j⟩
    have : LieModule.IsNilpotent J M := (LieModule.isNilpotent_iff_forall' (R := K)).mpr hnil'
    have := LieModule.nontrivial_max_triv_of_isNilpotent K J M
    obtain ⟨⟨m0, hm0⟩, hne⟩ := exists_ne (0 : LieModule.maxTrivSubmodule K J M)
    let N : LieSubmodule K L M :=
      { carrier := {m | ∀ j ∈ J, ⁅j, m⁆ = 0}
        add_mem' := fun {a b} ha hb j hj => by simp [ha j hj, hb j hj]
        zero_mem' := fun j hj => by simp
        smul_mem' := fun c a ha j hj => by simp [ha j hj]
        lie_mem := fun {x m} hm j hj => by
          show ⁅j, ⁅x, m⁆⁆ = 0
          rw [leibniz_lie, hm _ (lie_mem_left K L J j x hj), hm j hj, lie_zero, add_zero] }
    have hN : N ≠ ⊥ := by
      intro h
      have hm0N : m0 ∈ N := fun j hj => (LieModule.mem_maxTrivSubmodule K J M m0).mp hm0 ⟨j, hj⟩
      rw [h, LieSubmodule.mem_bot] at hm0N
      exact hne (by simp [hm0N])
    have hNt := hred N hN
    intro j hj m
    have : m ∈ N := hNt ▸ LieSubmodule.mem_top m
    exact this j hj
  -- f vanishes on J
  have hfJ : ∀ j ∈ J, f j = 0 := by
    intro j hj
    rw [← hperf, ← LieSubmodule.mem_toSubmodule, LieSubmodule.lieIdeal_oper_eq_linear_span'] at hj
    induction hj using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨a, ha, b, hb, rfl⟩ := hz
      simpa [hJ a ha, hJ b hb] using hf a b
    | zero => simp
    | add a b _ _ ha hb => simp [ha, hb]
    | smul c a _ ha => simp [ha]
  -- a complement of `J` and dual bases for the restricted trace form
  obtain ⟨L', hL'⟩ := Submodule.exists_isCompl J.toSubmodule
  have hsplit : ∀ y : L, ∃ j ∈ J, ∃ y' ∈ L', j + y' = y := by
    intro y
    have : y ∈ J.toSubmodule ⊔ L' := hL'.sup_eq_top ▸ Submodule.mem_top
    obtain ⟨j, hj, y', hy', h⟩ := Submodule.mem_sup.mp this
    exact ⟨j, hj, y', hy', h⟩
  have hrefl : β.IsRefl := (LieModule.traceForm_isSymm K L M).isRefl
  have hdisj : Disjoint L' (β.orthogonal L') := by
    rw [Submodule.disjoint_def]
    intro y hy hy'
    have hyJ : y ∈ J := by
      intro z
      obtain ⟨j, hj, z', hz', rfl⟩ := hsplit z
      have h1 : β y j = 0 := by rw [LieModule.traceForm_comm]; exact hj y
      have h2 : β y z' = 0 := by
        rw [LieModule.traceForm_comm]; exact (LinearMap.BilinForm.mem_orthogonal_iff.mp hy') z' hz'
      rw [map_add, h1, h2, add_zero]
    exact (Submodule.disjoint_def.mp hL'.disjoint) y hyJ hy
  have hnd := LinearMap.BilinForm.nondegenerate_restrict_of_disjoint_orthogonal β hrefl hdisj
  set B := β.restrict L' with hB
  have hBsymm : B.IsSymm := ⟨fun a b => LieModule.traceForm_comm K L M a b⟩
  set r := Module.finrank K L'
  have hexp : ∀ (b' : Module.Basis (Fin r) K L') (y : L),
      y - ∑ k, β y (b' k) • ((B.dualBasis hnd b' k : L')  : L) ∈ J := by
    intro b' y
    obtain ⟨j, hj, y', hy', rfl⟩ := hsplit y
    have e := congrArg Subtype.val ((B.dualBasis hnd b').sum_repr ⟨y', hy'⟩)
    simp only [LinearMap.BilinForm.dualBasis_repr_apply, Submodule.coe_sum,
      Submodule.coe_smul] at e
    have e2 : ∀ k, β (j + y') (b' k) = B ⟨y', hy'⟩ (b' k) := by
      intro k
      rw [map_add, LinearMap.add_apply, show β j (b' k) = 0 from hj _, zero_add]
      rfl
    simp_rw [e2, e, add_sub_cancel_right]
    exact hj
  let b := Module.finBasis K L'
  let d := B.dualBasis hnd b
  let u : Fin r → L := fun i => (d i : L)
  let v : Fin r → L := fun i => (b i : L)
  have h1 : ∀ y, y - ∑ k, β y (v k) • u k ∈ J := hexp b
  have h2 : ∀ y, y - ∑ k, β y (u k) • v k ∈ J := by
    intro y
    have := hexp d y
    rwa [LinearMap.BilinForm.dualBasis_dualBasis hnd hBsymm] at this
  have hβinv : ∀ x a b : L, β ⁅x, a⁆ b = - β ⁅x, b⁆ a := by
    intro x a b
    rw [LieModule.traceForm_apply_lie_apply', LieModule.traceForm_comm]
  -- degenerate case: `J = L`
  by_cases hr : r = 0
  · refine ⟨0, fun x => ?_⟩
    have : IsEmpty (Fin r) := by rw [hr]; infer_instance
    have hx := h1 x
    simp only [Finset.univ_eq_empty, Finset.sum_empty, sub_zero] at hx
    rw [hfJ x hx, lie_zero]
  -- the Casimir operator
  let C : Module.End K M := ∑ i, LieModule.toEnd K L M (u i) * LieModule.toEnd K L M (v i)
  have hC : ∀ m, C m = ∑ i, ⁅u i, ⁅v i, m⁆⁆ := by
    intro m
    simp [C, LinearMap.sum_apply]
  have hcomm : ∀ (x : L) (m : M), ⁅x, C m⁆ = C ⁅x, m⁆ := by
    intro x m
    let P : L →ₗ[K] L →ₗ[K] M := LinearMap.mk₂ K (fun a b => ⁅a, ⁅b, m⁆⁆)
      (fun a a' b => add_lie a a' _) (fun c a b => smul_lie c a _)
      (fun a b b' => by rw [add_lie, lie_add]) (fun c a b => by rw [smul_lie, lie_smul])
    have hcas := lacw_casimir_sum β hβinv J.toSubmodule u v h1 h2 P
      (fun j hj b => hJ j hj _) (fun a j hj => by simp [P, hJ j hj]) x
    simp only [P, LinearMap.mk₂_apply] at hcas
    calc ⁅x, C m⁆
        = ∑ i, ((⁅⁅x, u i⁆, ⁅v i, m⁆⁆ + ⁅u i, ⁅⁅x, v i⁆, m⁆⁆) + ⁅u i, ⁅v i, ⁅x, m⁆⁆⁆) := by
          rw [hC, lie_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [leibniz_lie x (u i), leibniz_lie x (v i), lie_add, add_assoc]
      _ = (∑ i, (⁅⁅x, u i⁆, ⁅v i, m⁆⁆ + ⁅u i, ⁅⁅x, v i⁆, m⁆⁆)) + ∑ i, ⁅u i, ⁅v i, ⁅x, m⁆⁆⁆ :=
          Finset.sum_add_distrib
      _ = C ⁅x, m⁆ := by rw [hcas, zero_add, hC]
  set w : M := ∑ i, ⁅u i, f (v i)⁆
  have hCf : ∀ x, C (f x) = ⁅x, w⁆ := by
    intro x
    let P : L →ₗ[K] L →ₗ[K] M := LinearMap.mk₂ K (fun a b => ⁅a, f b⁆)
      (fun a a' b => add_lie a a' _) (fun c a b => smul_lie c a _)
      (fun a b b' => by rw [map_add, lie_add]) (fun c a b => by rw [map_smul, lie_smul])
    have hcas := lacw_casimir_sum β hβinv J.toSubmodule u v h1 h2 P
      (fun j hj b => hJ j hj _) (fun a j hj => by simp [P, hfJ j hj]) x
    simp only [P, LinearMap.mk₂_apply] at hcas
    have hfx : ∀ y, ⁅x, f y⁆ = ⁅y, f x⁆ + f ⁅x, y⁆ := by
      intro y
      have := hf x y
      rwa [sub_sub, sub_eq_zero] at this
    symm
    calc ⁅x, w⁆
        = ∑ i, ((⁅⁅x, u i⁆, f (v i)⁆ + ⁅u i, f ⁅x, v i⁆⁆) + ⁅u i, ⁅v i, f x⁆⁆) := by
          rw [lie_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [leibniz_lie x (u i), hfx (v i), lie_add]
          abel
      _ = (∑ i, (⁅⁅x, u i⁆, f (v i)⁆ + ⁅u i, f ⁅x, v i⁆⁆)) + ∑ i, ⁅u i, ⁅v i, f x⁆⁆ :=
          Finset.sum_add_distrib
      _ = C (f x) := by rw [hcas, zero_add, hC]
  -- the Casimir operator has trace `r ≠ 0`, so it is invertible
  have htr : LinearMap.trace K M C = (r : K) := by
    have : ∀ i, LinearMap.trace K M (LieModule.toEnd K L M (u i) * LieModule.toEnd K L M (v i))
        = 1 := by
      intro i
      have := LinearMap.BilinForm.apply_dualBasis_left hnd b i i
      simp only [↓reduceIte] at this
      exact this
    simp [C, map_sum, this]
  have hinj : Function.Injective C := by
    rw [← LinearMap.ker_eq_bot]
    by_contra hne
    let KC : LieSubmodule K L M :=
      { toSubmodule := LinearMap.ker C
        lie_mem := fun {x m} hm => by
          simp only [Submodule.carrier_eq_coe, SetLike.mem_coe, LinearMap.mem_ker] at hm ⊢
          rw [← hcomm, hm, lie_zero] }
    have hKC : KC ≠ ⊥ := by
      intro h
      apply hne
      rw [← LieSubmodule.toSubmodule_inj] at h
      exact h
    have hKCt := hred KC hKC
    have hC0 : C = 0 := by
      ext m
      have : m ∈ KC := hKCt ▸ LieSubmodule.mem_top m
      exact this
    rw [hC0, map_zero] at htr
    exact hr (by exact_mod_cast htr.symm)
  obtain ⟨m, hm⟩ := (LinearMap.injective_iff_surjective.mp hinj) w
  refine ⟨m, fun x => hinj ?_⟩
  rw [hCf, ← hcomm, hm]

#print axioms lacw_whitehead_irred


/-- Helper: Whitehead's first lemma, by induction on the dimension of the module. -/
theorem lacw_whitehead_core {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L] (n : ℕ) :
    ∀ (M : Type w) [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
      [FiniteDimensional K M], Module.finrank K M = n → ∀ (f : L →ₗ[K] M),
      (∀ x y, ⁅x, f y⁆ - ⁅y, f x⁆ - f ⁅x, y⁆ = 0) → ∃ m : M, ∀ x, f x = ⁅x, m⁆ := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro M _ _ _ _ _ hn f hf
  by_cases hred : ∃ N : LieSubmodule K L M, N ≠ ⊥ ∧ N ≠ ⊤
  · obtain ⟨N, hN0, hNt⟩ := hred
    have hN0' : N.toSubmodule ≠ ⊥ := by
      intro h; apply hN0; rwa [← LieSubmodule.toSubmodule_eq_bot]
    have hNt' : N.toSubmodule ≠ ⊤ := by
      intro h; apply hNt; rwa [← LieSubmodule.toSubmodule_eq_top]
    have hpos : 0 < Module.finrank K N.toSubmodule := by
      rw [Nat.pos_iff_ne_zero, Ne, Submodule.finrank_eq_zero]; exact hN0'
    have hq := Submodule.finrank_quotient_add_finrank N.toSubmodule
    have hlt1 : Module.finrank K (M ⧸ N) < n := by
      rw [← hn]; change Module.finrank K (M ⧸ N.toSubmodule) < _; omega
    have hlt2 : Module.finrank K N < n := by
      rw [← hn]; exact Submodule.finrank_lt hNt'
    let π := LieSubmodule.Quotient.mk' N
    obtain ⟨mq, hmq⟩ := ih _ hlt1 (M ⧸ N) rfl ((π : M →ₗ[K] M ⧸ N) ∘ₗ f) (by
      intro x y
      simp only [LinearMap.comp_apply, LieModuleHom.coe_toLinearMap, ← LieModuleHom.map_lie,
        ← map_sub, hf, map_zero])
    obtain ⟨m, rfl⟩ := LieSubmodule.Quotient.surjective_mk' N mq
    have hmem : ∀ x, f x - ⁅x, m⁆ ∈ N := by
      intro x
      have := hmq x
      simp only [LinearMap.comp_apply, LieModuleHom.coe_toLinearMap, ← LieModuleHom.map_lie] at this
      rw [← LieSubmodule.Quotient.mk_eq_zero, map_sub, this, sub_self]
    let g : L →ₗ[K] N :=
      { toFun := fun x => ⟨f x - ⁅x, m⁆, hmem x⟩
        map_add' := fun a b => by ext; simp [add_lie]; abel
        map_smul' := fun c a => by ext; simp [smul_sub] }
    obtain ⟨n', hn'⟩ := ih _ hlt2 N rfl g (by
      intro x y
      ext
      simp only [LieSubmodule.coe_sub, LieSubmodule.coe_bracket, LinearMap.coe_mk, AddHom.coe_mk,
        g, LieSubmodule.coe_zero]
      calc ⁅x, f y - ⁅y, m⁆⁆ - ⁅y, f x - ⁅x, m⁆⁆ - (f ⁅x, y⁆ - ⁅⁅x, y⁆, m⁆)
          = ⁅x, f y⁆ - ⁅y, f x⁆ - f ⁅x, y⁆ := by rw [lie_lie, lie_sub, lie_sub]; abel
        _ = 0 := hf x y)
    refine ⟨m + n', fun x => ?_⟩
    have := congrArg Subtype.val (hn' x)
    simp only [LieSubmodule.coe_bracket, LinearMap.coe_mk, AddHom.coe_mk, g] at this
    rw [lie_add, ← this]
    abel
  · exact lacw_whitehead_irred M (fun N h0 => by
      by_contra ht
      exact hred ⟨N, h0, ht⟩) f hf

#print axioms lacw_whitehead_core

/-- Whitehead's lemmas in the card's title: for a finite-dimensional Lie algebra `L` over a field
of characteristic 0 with no nonzero solvable ideal (semisimple), `H^1(L, L) = 0`, that is every
derivation is inner, `D = ad x`; and `H^2(L, K) = 0` for the trivial module `K`, that is every
2-cocycle `c` is a coboundary `c = d f`, so every central extension of `L` by a line splits. -/
theorem semisimple_derivations_inner_and_central_extensions_split
    {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L] :
    (∀ D : LieDerivation K L L, ∃ x : L, LieDerivation.ad K L x = D) ∧
    (∀ c ∈ twoCocycle K L (TrivialLieModule K L K),
      ∃ f : oneCochain K L (TrivialLieModule K L K),
        d₁₂ K L (TrivialLieModule K L K) f = c) := by
  refine ⟨fun D => LieDerivation.IsKilling.exists_eq_ad D, fun c hc => ?_⟩
  rw [mem_twoCocycle_iff_of_trivial] at hc
  have : FiniteDimensional K (TrivialLieModule K L K) := inferInstanceAs (FiniteDimensional K K)
  let φ : L →ₗ[K] (L →ₗ[K] TrivialLieModule K L K) := c.1
  have hφ : ∀ x y, φ x y = c x y := fun x y => rfl
  obtain ⟨ξ, hξ⟩ := lacw_whitehead_core (K := K) (L := L) _ _ rfl φ (by
    intro x y
    ext z
    simp only [LinearMap.sub_apply, LieHom.lie_apply, hφ, trivial_lie_zero,
      zero_sub, LinearMap.zero_apply]
    rw [hc x y z]
    abel)
  refine ⟨ξ, ?_⟩
  ext x y
  have := LinearMap.congr_fun (hξ x) y
  rw [hφ, LieHom.lie_apply, trivial_lie_zero, zero_sub] at this
  show (d₁₂ K L (TrivialLieModule K L K) ξ) x y = c x y
  rw [d₁₂_apply_apply_ofTrivial, this]

/-- Whitehead's first lemma: for a finite-dimensional semisimple Lie algebra `L` over a field of
characteristic 0 and a finite-dimensional module `M`, `H^1(L, M) = 0`: every 1-cocycle `f`
(`d f = 0`) is the coboundary of a vector `m`, `f x = x • m`. -/
theorem whitehead_first_lemma
    {K L M : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L]
    [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M] [FiniteDimensional K M]
    (f : oneCochain K L M) (hf : d₁₂ K L M f = 0) :
    ∃ m : M, ∀ x : L, f x = ⁅x, m⁆ := by
  refine lacw_whitehead_core _ M rfl f fun x y => ?_
  have := congrArg (fun c : twoCochain K L M => c x y) hf
  simp only [d₁₂_apply_apply] at this
  exact this.trans rfl

/-- Weyl's theorem on complete reducibility, proved on the card from the first lemma: for a
finite-dimensional semisimple Lie algebra over a field of characteristic 0, every submodule `W`
of a finite-dimensional module `M` has a complementary submodule. -/
theorem weyl_complete_reducibility
    {K L M : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [LieAlgebra.HasTrivialRadical K L]
    [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M] [FiniteDimensional K M]
    (W : LieSubmodule K L M) :
    ∃ W' : LieSubmodule K L M, IsCompl W W' := by
  obtain ⟨p0, hp⟩ := LinearMap.exists_leftInverse_of_injective W.toSubmodule.subtype
    (Submodule.ker_subtype _)
  let p : M →ₗ[K] W := p0
  have hpw : ∀ w (hw : w ∈ W), p w = ⟨w, hw⟩ := fun w hw => LinearMap.congr_fun hp ⟨w, hw⟩
  let 𝒲 : LieSubmodule K L (M →ₗ[K] W) :=
    { carrier := {φ | ∀ w ∈ W, φ w = 0}
      add_mem' := fun {a b} ha hb w hw => by
        rw [LinearMap.add_apply, ha w hw, hb w hw, add_zero]
      zero_mem' := fun w hw => LinearMap.zero_apply w
      smul_mem' := fun c a ha w hw => by rw [LinearMap.smul_apply, ha w hw, smul_zero]
      lie_mem := fun {x φ} hφ w hw => by
        show ⁅x, φ⁆ w = 0
        rw [LieHom.lie_apply, hφ w hw, hφ _ (W.lie_mem hw), lie_zero, sub_zero] }
  have hmem : ∀ x : L, ⁅x, p⁆ ∈ 𝒲 := by
    intro x w hw
    show ⁅x, p⁆ w = 0
    rw [LieHom.lie_apply, hpw w hw, hpw _ (W.lie_mem hw)]
    ext
    simp
  let F : L →ₗ[K] 𝒲 :=
    { toFun := fun x => ⟨⁅x, p⁆, hmem x⟩
      map_add' := fun a b => by ext1; simp [add_lie]
      map_smul' := fun c a => by ext1; simp [smul_lie] }
  obtain ⟨ψ, hψ⟩ := lacw_whitehead_core _ 𝒲 rfl F (by
    intro x y
    ext1
    simp only [LieSubmodule.coe_sub, LieSubmodule.coe_bracket, LinearMap.coe_mk, AddHom.coe_mk,
      F, LieSubmodule.coe_zero]
    rw [lie_lie]
    abel)
  let q : M →ₗ[K] W := p - (ψ : M →ₗ[K] W)
  have hq : ∀ x : L, ⁅x, q⁆ = 0 := by
    intro x
    have := congrArg Subtype.val (hψ x)
    simp only [LieSubmodule.coe_bracket, LinearMap.coe_mk, AddHom.coe_mk, F] at this
    simp only [q, lie_sub, this, sub_self]
  have hqw : ∀ w (hw : w ∈ W), q w = ⟨w, hw⟩ := by
    intro w hw
    have h0 : (ψ : M →ₗ[K] W) w = 0 := (ψ.2 : ∀ w ∈ W, (ψ : M →ₗ[K] W) w = 0) w hw
    simp only [q, LinearMap.sub_apply, hpw w hw, h0, sub_zero]
  have hqlie : ∀ (x : L) (m : M), q ⁅x, m⁆ = ⁅x, q m⁆ := by
    intro x m
    have := LinearMap.congr_fun (hq x) m
    rw [LieHom.lie_apply, LinearMap.zero_apply, sub_eq_zero] at this
    exact this.symm
  let W' : LieSubmodule K L M :=
    { toSubmodule := LinearMap.ker q
      lie_mem := fun {x m} hm => by
        simp only [Submodule.carrier_eq_coe, SetLike.mem_coe, LinearMap.mem_ker] at hm ⊢
        rw [hqlie, hm, lie_zero] }
  refine ⟨W', ?_⟩
  rw [← LieSubmodule.isCompl_toSubmodule]
  exact LinearMap.isCompl_of_proj (f := q) fun w => hqw w.1 w.2

/-! The card's two-spin example: `sl(2)` acting on `C^2 ⊗ C^2` in the basis
`e11, e12, e21, e22`. -/

/-- `H` on two spins. -/
def VH : Matrix (Fin 4) (Fin 4) ℤ := !![2, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, -2]
/-- `E` on two spins. -/
def VE : Matrix (Fin 4) (Fin 4) ℤ := !![0, 1, 1, 0; 0, 0, 0, 1; 0, 0, 0, 1; 0, 0, 0, 0]
/-- `F` on two spins. -/
def VF : Matrix (Fin 4) (Fin 4) ℤ := !![0, 0, 0, 0; 1, 0, 0, 0; 1, 0, 0, 0; 0, 1, 1, 0]

-- the matrices obey the sl(2) brackets [E, F] = H, [H, E] = 2E, [H, F] = -2F
example : VE * VF - VF * VE = VH := by decide
example : VH * VE - VE * VH = 2 • VE := by decide
example : VH * VF - VF * VH = -2 • VF := by decide
-- trace-form Gram entries: beta(H, H) = 8, beta(E, F) = 4, beta(E, E) = 0
example : (VH * VH).trace = 8 := by decide
example : (VE * VF).trace = 4 := by decide
example : (VE * VE).trace = 0 := by decide
-- the careless lift s(1) = e12 gives the cocycle f(H) = 0, f(E) = e11, f(F) = e22
example : VH *ᵥ ![0, 1, 0, 0] = ![0, 0, 0, 0] := by decide
example : VE *ᵥ ![0, 1, 0, 0] = ![1, 0, 0, 0] := by decide
example : VF *ᵥ ![0, 1, 0, 0] = ![0, 0, 0, 1] := by decide
-- the complement s - v = (e12 - e21)/2 (scaled by 2): H, E and F all kill the singlet
example : VH *ᵥ ![0, 1, -1, 0] = 0 := by decide
example : VE *ᵥ ![0, 1, -1, 0] = 0 := by decide
example : VF *ᵥ ![0, 1, -1, 0] = 0 := by decide
-- sizes of C^0, C^1, C^2 for the plane with trivial values: 1, 2, 1
example : (Nat.choose 2 0, Nat.choose 2 1, Nat.choose 2 2) = (1, 2, 1) := by decide

#print axioms semisimple_derivations_inner_and_central_extensions_split
#print axioms whitehead_first_lemma
#print axioms weyl_complete_reducibility
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'lacw_lie_self_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'lacw_casimir_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'lacw_whitehead_irred' depends on axioms: [propext, Classical.choice, Quot.sound]
'lacw_whitehead_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'semisimple_derivations_inner_and_central_extensions_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'whitehead_first_lemma' depends on axioms: [propext, Classical.choice, Quot.sound]
'weyl_complete_reducibility' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many derivations does the plane $`\mathbb{R}^2`$ have, and how many are inner? Call `derivations(ab2)`. The output reads `(4, 0)`: all 4 linear maps are derivations and none is inner, so $`H^1(\mathbb{R}^2, \mathbb{R}^2) = 4`$.
> - Guess first: is sl(2) still free of outer derivations over the integers mod 3? Call `derivations(sl2, 3)`. The output reads `(3, 3)`: all inner, since 2 is not 0 mod 3. Only the prime 2 turns sl(2) into the Heisenberg algebra.
> - Guess first: does sl(3), the gluon algebra of the house example, have outer derivations? Call `derivations(sl3)`. The derivation table says Der 8, inner 8: none.
> - Guess first: how many central extensions does the Heisenberg algebra itself have? The first table's row for $`\mathfrak{h}`$ with trivial values gives $`H^2 = 2`$: a new central w with $`[x, z] = w`$, or with $`[y, z] = w`$.

---

## The usual mistake

> [!warning]
> **Counting every derivation as new.** A derivation that is a bracket, $`\mathrm{ad}\,m`$, is a coboundary and counts as zero in $`H^1`$. The Heisenberg algebra has 6 derivations but only 4 outer ones; sl(2) has 3 derivations and 0 outer ones. $`H^1`$ is a quotient, not a count of solutions.
>
> - **Inner counted as $`\dim \mathfrak{g}`$.** Central members give $`\mathrm{ad} = 0`$. For $`\mathfrak{h}`$ that gives 3 inner instead of 2, and $`H^1 = 3`$ instead of 4.
> - **Whitehead in every degree.** With trivial coefficients only degrees 1 and 2 vanish. $`H^3(\mathfrak{sl}(2), \mathbb{R}) = 1`$ and $`H^3(\mathfrak{sl}(3), \mathbb{R}) = 1`$.
> - **Forgetting characteristic 0.** Over the integers mod 2, sl(2) has 4 outer derivations.
> - **Every cocycle a new extension.** A coboundary $`c = df`$ gives a split extension $`\mathfrak{g} \oplus \mathbb{R}`$. On the plane no nonzero cocycle is a coboundary, since every bracket there is 0; on sl(2) every one is.

---

## Where you meet it in real life

- **Quantum mechanics.** Translations of phase space commute classically. Quantum mechanics uses their unique central extension, the Heisenberg algebra, and $`\dim H^2(\mathbb{R}^2, \mathbb{R}) = 1`$ says ħ is the only constant that can appear there.
- **Quantum optics.** The outer derivations of the Heisenberg algebra include the squeezes of phase space. Squeezed light, used in gravitational-wave detectors, is described by them.
- **Spin and chemistry.** Weyl's theorem guarantees that two spin-1/2 particles split into a triplet and a singlet ([Two particles](../../13-Engineering%20mathematics/09-Quantum%20Mechanics%20in%20Outline/11-two-particle-states-and-entanglement.md)). The same splitting labels the singlet and triplet states of a helium atom.
- **Robotics and mechanics.** The Levi decomposition of rigid motions into rotations and translations is the choice of a reference point. $`H^1(\mathfrak{so}(3), \mathbb{R}^3) = 0`$ says every choice is equivalent.
- **Deformations.** $`H^2(\mathfrak{g}, \mathfrak{g})`$ counts first-order ways to bend a bracket. sl(2) has 0, so it is rigid; the Heisenberg algebra has 5.

> **Say it back**
> Lie algebra cohomology applies a map d, built from the bracket, to alternating maps of 0, 1, 2 and 3 arguments, and counts what d kills modulo what d produces. H^1 of the algebra acting on itself is derivations modulo brackets: 4 for the Heisenberg algebra, 0 for sl(2). H^2 with trivial values is central extensions: the plane has exactly one, the Heisenberg algebra. Whitehead's lemmas say H^1 and H^2 vanish for a semisimple algebra in characteristic 0. The first lemma, through the Casimir, gives every kept subspace a kept complement, which is Weyl's theorem, and the second gives the Levi split into a semisimple part and a solvable radical.

---

## What this builds on

- [Engel's and Lie's theorems](01-engel-and-lie-theorems.md): solvable and nilpotent algebras, such as the plane and the Heisenberg algebra, where cohomology does not vanish.
- [The Killing form and roots](../08-Roots%2C%20Weights%20and%20Representations/02-killing-form-and-root-decomposition.md): semisimple means a nondegenerate Killing form, which turns a 2-cocycle into a derivation.
- [Representations of sl(2)](../08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md): the Casimir and the ladders; it cites Weyl's theorem, which this card proves.
- [Group cohomology](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/11-group-cohomology-and-the-bar-resolution.md): the same ladder for a group, with crossed homomorphisms in degree 1.
- [Group extensions](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/12-group-extensions-and-second-cohomology.md): $`H^2`$ counts extensions there too; here the kernel is a central line.
- [Derived functors](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/06-derived-functors-and-delta-functors.md): the long exact sequence that carries the first lemma from irreducible modules to all.

## Where this goes next

- [Affine Kac-Moody algebras](05-kac-moody-and-affine-lie-algebras.md): the loop algebra of sl(2) has a nonzero 2-cocycle, unlike sl(2) itself, and the central extension it builds is the affine algebra.
- [Pre-Lie algebras](11-pre-lie-algebras-and-rooted-trees.md): composing cochains gives a pre-Lie product, the structure that governs deformations measured by $`H^2(\mathfrak{g}, \mathfrak{g})`$.

Whitehead's lemmas say nothing about solvable algebras, whose cohomology can be large; which nilpotent algebras are rigid, and how their $`H^2(\mathfrak{g}, \mathfrak{g})`$ grows with dimension, is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Chevalley, C., and S. Eilenberg. "Cohomology theory of Lie groups and Lie algebras." *Transactions of the American Mathematical Society* 63 (1948), 85–124. [doi:10.1090/S0002-9947-1948-0024908-8](https://doi.org/10.1090/S0002-9947-1948-0024908-8). The cochain complex, and its match with the de Rham cohomology of compact groups.
- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [Chapter 7, "Lie Algebra Homology and Cohomology"](https://doi.org/10.1017/CBO9781139644136.008). Cohomology as Ext over the enveloping algebra, derivations and extensions in low degree, and Whitehead's lemmas with their consequences for semisimple algebras, Levi's theorem (7.8.13) among them.
- Humphreys, James E. *Introduction to Lie Algebras and Representation Theory*. Springer, 1972. [Chapter II, "Semisimple Lie Algebras"](https://doi.org/10.1007/978-1-4612-6398-2_2). The Casimir element and Weyl's theorem on complete reducibility (section 6), and that every derivation of a semisimple algebra is inner (section 5).
