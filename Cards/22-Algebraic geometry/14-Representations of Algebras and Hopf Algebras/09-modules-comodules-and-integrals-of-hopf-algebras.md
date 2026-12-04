# Modules, comodules and integrals: over a Hopf algebra, modules can be tensored and dualised, comodules are representations of the dual group, and a finite-dimensional Hopf algebra is semisimple exactly when an integral has nonzero counit (Maschke for Hopf algebras)

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → Modules, comodules and integrals

---

## General Overview

A triangle has six symmetries: three turns and three flips. They form the group $`S_3`$. Add all six as one formal sum, $`\Lambda`$ (capital lambda). It lives in the group algebra $`k[S_3]`$: sums of symmetries with numbers from a field $`k`$ as coefficients.

Apply any symmetry to $`\Lambda`$ and the six terms only change places. So every symmetry leaves $`\Lambda`$ alone. Counting the terms instead gives 6.

Over the rationals, $`\Lambda / 6`$ is an averaging machine. Averaging over the group is exactly how Maschke's theorem splits every representation of the triangle into irreducible pieces. In the integers mod 2 or mod 3, 6 is 0, the division fails, and some representations stop splitting.

A **Hopf algebra** is an algebra with three extra maps: a coproduct, a counit and an antipode ([Hopf algebras](07-hopf-algebras-from-groups.md)). This card shows what those maps are for:

- the **coproduct** lets two modules be combined into one, the **tensor product**;
- the **antipode** turns a module into its **dual**;
- the **counit** gives the **trivial module**, and picks out the **integral**: the element that plays the role of "the sum of all symmetries".

The test from the triangle then works for every finite-dimensional Hopf algebra. Sweedler's 4-dimensional Hopf algebra $`H_4`$ (basis 1, g, x, gx, with $`g^2 = 1`$, $`x^2 = 0`$ and $`xg = -gx`$) has the integral $`x + gx`$, whose counit is 0. So $`H_4`$ has a 2-dimensional module with one kept line and no partner for it.

**Over a Hopf algebra, two modules combine through the coproduct and a module turns into its dual through the antipode; a finite-dimensional Hopf algebra splits every module into simple pieces exactly when its integral, the element that every h multiplies by the counit of h, has nonzero counit.**

**What kind of fact this is:** definitions (tensor and dual modules, comodules, integrals) and theorems. That tensors and duals are modules is proved here, and so is Maschke's theorem for Hopf algebras, in both directions. The existence and uniqueness of integrals (Larson and Sweedler), the freeness theorem of Nichols and Zoeller and the Larson-Radford theorem are stated with their sources.

### The picture: three maps, three constructions

```mermaid
flowchart LR
    D["coproduct Δ<br/>an algebra map H → H ⊗ H"] -->|"act on both factors"| T["V ⊗ W is a module"]
    S["antipode S<br/>reverses products"] -->|"undo the transpose's reversal"| U["the dual V* is a module"]
    E["counit ε<br/>an algebra map H → k"] -->|"act by a number"| K["the trivial module k"]
    K -->|"a copy of it inside H"| I["integral Λ: h Λ = ε(h) Λ"]
    I -->|"ε(Λ) ≠ 0 ?"| M["semisimple: every module splits"]
```

The last two arrows are the theorem: semisimple exactly when the trivial module splits off from H.

---

## The formula

Notation first, in words. The field is $`k`$; its **characteristic** is the prime $`p`$ with $`p \cdot 1 = 0`$ in $`k`$, or 0 when there is none. $`\mathbb{F}_p`$ is the integers mod p. A **module** over an algebra $`H`$ is a vector space $`V`$ on which each $`h`$ in $`H`$ acts as a linear map, with products acting as composites ([Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md) is the case of a group).

The coproduct $`\Delta`$ sends $`h`$ to a sum of tensors, written in **Sweedler's shorthand** $`\Delta(h) = \sum h_{(1)} \otimes h_{(2)}`$: "the first and second legs of h". The counit $`\varepsilon`$ sends $`h`$ to a number. The antipode $`S`$ is the formal inverse.

Tensor, dual and trivial module:

```math
h \cdot (v \otimes w) = \sum h_{(1)} v \otimes h_{(2)} w, \qquad (h \cdot f)(v) = f\big(S(h)\, v\big), \qquad h \cdot 1 = \varepsilon(h)\, 1
```

**Read it aloud:** h acts on a pair by sending its first leg to the first vector and its second leg to the second; h acts on a functional f by first applying the antipode of h to the input; and h acts on the one-dimensional trivial module by its counit.

A **comodule** over a coalgebra $`C`$ is the mirror image: a space $`V`$ with a **coaction** $`\rho : V \to V \otimes C`$ that obeys

```math
(\rho \otimes 1)\,\rho = (1 \otimes \Delta)\,\rho, \qquad (1 \otimes \varepsilon)\,\rho = 1
```

**Read it aloud:** coacting twice equals coacting once and then splitting the C-part by the coproduct; and erasing the C-part with the counit returns the vector.

A **left integral** in $`H`$ is an element $`\Lambda`$ that every $`h`$ multiplies by a number, its counit:

```math
h\, \Lambda = \varepsilon(h)\, \Lambda \quad \text{for every } h \text{ in } H
```

**Read it aloud:** multiplying the integral on the left by h gives the integral back, scaled by the counit of h. A **right integral** has $`\Lambda h = \varepsilon(h)\, \Lambda`$ instead.

In a finite-dimensional Hopf algebra the left integrals form a line: there is a nonzero one, and any two are multiples of each other. The theorem of the card:

```math
H \text{ is semisimple} \iff \varepsilon(\Lambda) \neq 0 \quad \text{for a nonzero left integral } \Lambda
```

**Read it aloud:** every module over H splits into simple pieces exactly when the integral's counit is not zero.

For the triangle, $`\varepsilon(\Lambda) = 6`$, the number of terms. For $`H_4`$, $`\varepsilon(x + gx) = 0 + 0 = 0`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`p`$, $`\mathbb{F}_p`$ | the field; its characteristic; integers mod p | $`\mathbb{Q}`$ and $`\mathbb{F}_5`$; p = 2, 3, 5, 7 | p dividing 6 stops $`k[S_3]`$ splitting |
| $`H`$, $`h`$, $`h'`$ | a Hopf algebra; two of its members | $`H_4`$ and $`k[S_3]`$ | — |
| $`\Delta`$, $`h_{(1)} \otimes h_{(2)}`$ | the coproduct; Sweedler's shorthand for its legs | $`\Delta(x) = x \otimes 1 + g \otimes x`$ | — |
| $`\varepsilon`$ | the counit: an algebra map to $`k`$ | $`\varepsilon(g) = 1`$, $`\varepsilon(x) = 0`$ | — |
| $`S`$ | the antipode: reverses products, undoes h | $`S(x) = -gx`$, $`S(S(x)) = -x`$ | — |
| $`U`$, $`V`$, $`W`$, $`v`$, $`w`$, $`V^*`$, $`f`$, $`\otimes`$ | modules; their members; the dual space of functionals f ([Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md)); the tensor product ([Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md)) | $`V`$ = span of $`v_0`$, $`v_1`$ with $`x v_0 = v_1`$ | — |
| $`C`$, $`\rho`$, $`V_g`$, $`\pi_g`$, $`\rho_g`$ | a coalgebra; a coaction; the piece of degree g in a grading; the projection onto it; the matrix by which g acts | $`C = k[\mathbb{Z}/2]`$ | — |
| $`\Lambda`$, $`e`$, $`L`$ | a left integral; $`e = \Lambda / \varepsilon(\Lambda)`$, an idempotent ($`e e = e`$) when the counit is nonzero; in Step 5, the line that partners $`\ker \varepsilon`$ | $`x + gx`$; the sum of the six symmetries | — |
| $`G`$, $`G'`$, $`\lvert G\rvert`$, $`k[G]`$, $`k^G`$, $`\delta_g`$ | a finite group; a subgroup; its size; its group algebra; the functions on it; the function that is 1 at g and 0 elsewhere | $`S_3`$, 6; $`\mathbb{Z}/2`$, 2 | a bigger group, more primes to avoid |
| $`H_4`$, $`g`$, $`x`$ | Sweedler's algebra: basis 1, g, x, gx with $`g^2 = 1`$, $`x^2 = 0`$, $`xg = -gx`$ | 4 dimensions | — |
| $`K`$, $`A`$ | a Hopf subalgebra; a plain subalgebra | span(1, g); span(1, x, gx) | — |
| $`\pi`$, $`\tilde\pi`$, $`H^*`$, $`\mathcal{O}(G)`$, $`\mathrm{GL}_n`$, $`\mathfrak{sl}_2`$ | a projection; its average; the dual of H; the coordinate ring of an affine group; the invertible n by n matrices; the Lie algebra of 2 by 2 matrices with trace 0 | $`\tilde\pi = \sum \Lambda_{(1)}\, \pi\, S(\Lambda_{(2)})`$ | — |

### When it holds

- **Finite dimension, for integrals.** In the polynomial ring $`k[t]`$ with $`t`$ primitive ($`\Delta(t) = t \otimes 1 + 1 \otimes t`$), a left integral would need $`t\Lambda = 0`$, and no nonzero polynomial does that. So no integral exists.
- **An antipode, for duals.** Transposing alone reverses products. On $`H_4`$'s module V the transposed matrices fail the module test (the code prints "no").
- **The characteristic, for groups.** $`\varepsilon(\Lambda) = \lvert G\rvert`$ in $`k[G]`$. Mod 2 and mod 3 it is 0 for $`S_3`$, and $`k[S_3]`$ is not semisimple there.
- **The side.** Left and right integrals can differ: in $`H_4`$ they are $`x + gx`$ and $`x - gx`$. The theorem works with either, but a proof must keep to one side.
- **A Hopf subalgebra, for Nichols-Zoeller.** The plain subalgebra span(1, x, gx) of $`H_4`$ has dimension 3, which does not divide 4. It is not closed under the coproduct.

---

## Why it works

### Step 0: each map does one job

A group acts on a pair of vectors by acting on each: $`g(v \otimes w) = gv \otimes gw`$. That is $`\Delta(g) = g \otimes g`$. A Lie algebra element acts on a pair by the product rule, $`x \otimes 1 + 1 \otimes x`$. A Hopf algebra allows any coproduct of this kind, provided it is an algebra map.

Duals need the inverse. A group acts on functionals by $`(gf)(v) = f(g^{-1} v)`$, and the antipode is the formal inverse. The integral is a copy of the trivial module sitting inside $`H`$. Semisimplicity is then one question: does that copy split off?

### Step 1: the tensor product is a module

Write $`\rho_V(h)`$ for the matrix of h on V. The rule gives h the matrix $`\sum \rho_V(h_{(1)}) \otimes \rho_W(h_{(2)})`$. A product must act as the composite. It does, because the coproduct is an algebra map, $`\Delta(hh') = \Delta(h)\Delta(h')`$, and tensors of matrices multiply leg by leg.

Coassociativity, $`(\Delta \otimes 1)\Delta = (1 \otimes \Delta)\Delta`$, makes $`(U \otimes V) \otimes W`$ and $`U \otimes (V \otimes W)`$ the same module. The counit axiom makes $`V \otimes k`$ the same module as $`V`$. The code checks this last fact on $`H_4`$.

In category language, used here only informally: the modules form a **monoidal category**, a world of objects with a product that is associative and has a unit. Wing 24's cards on monoidal categories make this precise.

On $`H_4`$, the module V has $`g = \mathrm{diag}(1, -1)`$ and $`x`$ sending $`v_0`$ to $`v_1`$ and $`v_1`$ to 0. Through $`\Delta(x) = x \otimes 1 + g \otimes x`$, the 4-dimensional $`V \otimes V`$ passes all sixteen product tests. Through the product rule $`x \otimes 1 + 1 \otimes x`$ it fails: $`x^2 = 0`$ in $`H_4`$, yet the square acts as $`2\, x \otimes x`$, a matrix with entry 2.

### Step 2: the dual is a module, and evaluation respects it

On functionals, $`(h \cdot f)(v) = f(S(h)v)`$. The antipode reverses products, $`S(hh') = S(h')S(h)`$, so:

```math
\big((hh') \cdot f\big)(v) = f\big(S(h')\,S(h)\,v\big) = \big(h' \cdot f\big)\big(S(h) v\big) = \big(h \cdot (h' \cdot f)\big)(v)
```

**Read it aloud:** the reversal from the antipode cancels the reversal from moving h across to the functional, so products act as composites.

Evaluation, $`f \otimes v \mapsto f(v)`$, sends $`V^* \otimes V`$ to the trivial module. It respects the action because of the antipode axiom $`\sum S(h_{(1)})\, h_{(2)} = \varepsilon(h)\, 1`$:

```math
h \cdot (f \otimes v) \mapsto \sum f\big(S(h_{(1)})\, h_{(2)}\, v\big) = \varepsilon(h)\, f(v)
```

On $`H_4`$ the code computes $`\sum S(h_{(1)}) h_{(2)}`$ for the basis 1, g, x, gx and gets 1, 1, 0, 0: the counits. Transposing with no antipode gives no module at all.

### Step 3: comodules, and which side is the group

A comodule over $`C`$ attaches to each vector a C-valued "label". The two classic cases behave differently.

| Coalgebra | Coaction | The axioms force | So a comodule is |
| --- | --- | --- | --- |
| $`k[G]`$, with $`\Delta(g) = g \otimes g`$ | $`\rho(v) = \sum_g \pi_g(v) \otimes g`$ | $`\pi_g \pi_{g'} = 0`$ for $`g \neq g'`$, $`\pi_g \pi_g = \pi_g`$, $`\sum \pi_g = 1`$ | a **G-graded space** $`V = \bigoplus V_g`$ |
| $`k^G = \mathcal{O}(G)`$, with $`\Delta(\delta_g) = \sum_{ab = g} \delta_a \otimes \delta_b`$ | $`\rho(v) = \sum_g \rho_g(v) \otimes \delta_g`$ | $`\rho_a \rho_b = \rho_{ab}`$, $`\rho_e = 1`$ | a **representation** of G |

So comodules over the functions on G, its coordinate ring $`\mathcal{O}(G)`$, are representations of G. The same holds for an affine group over a field: a comodule over $`\mathcal{O}(G)`$ is a representation of G by polynomial matrices. That is how [Linear algebraic groups](../11-Algebraic%20Groups/01-linear-algebraic-groups.md) puts every affine group inside some $`\mathrm{GL}_n`$, and [Group schemes](../11-Algebraic%20Groups/02-group-schemes-and-the-functor-of-points.md) gives the coordinate ring.

For finite-dimensional $`H`$ there is one dictionary behind both rows: a comodule over $`H`$ is the same thing as a module over the dual algebra $`H^*`$. The dual of $`k^G`$ is $`k[G]`$, and the dual of $`k[G]`$ is $`k^G`$.

The code counts every coaction on the plane $`\mathbb{F}_p^2`$ by brute force, all $`p^8`$ pairs of matrices:

- over $`\mathbb{F}_2`$: 8 comodules over $`k[\mathbb{Z}/2]`$, as many as idempotent matrices (gradings); 4 over $`k^{\mathbb{Z}/2}`$, as many as matrices with $`AA = 1`$ (actions);
- over $`\mathbb{F}_3`$: 14 of each.

Mod 2 the two coalgebras differ. Mod 3, 2 is invertible, and $`k[\mathbb{Z}/2]`$ and $`k^{\mathbb{Z}/2}`$ become the same Hopf algebra. That is Maschke again: a grading always splits, an action of $`\mathbb{Z}/2`$ mod 2 need not.

### Step 4: integrals in the two examples

In $`k[G]`$ take $`\Lambda = \sum_g g`$. Multiplying by h shuffles the terms, so $`h\Lambda = \Lambda = \varepsilon(h)\Lambda`$, with $`\varepsilon(\Lambda) = \lvert G\rvert`$.

In $`H_4`$ take $`\Lambda = x + gx`$. Then $`g\Lambda = gx + g^2x = \Lambda`$, and $`x\Lambda = x^2 + xgx = 0 - gx^2 = 0`$. The counits are $`\varepsilon(g) = 1`$ and $`\varepsilon(x) = 0`$, so $`\Lambda`$ is a left integral. Its counit is $`\varepsilon(x) + \varepsilon(g)\varepsilon(x) = 0`$. The right integral is $`x - gx`$: $`H_4`$ is not **unimodular** (left and right integrals differ).

Larson and Sweedler proved that every finite-dimensional Hopf algebra has a nonzero left integral, unique up to a scalar. The code confirms the uniqueness in both examples by search. Of all 625 elements of $`H_4`$ over $`\mathbb{F}_5`$, exactly 5 are left integrals: the multiples of $`x + gx`$. In $`k[S_3]`$ mod p there are exactly p.

### Step 5: semisimple forces a nonzero counit

Suppose $`H`$ is semisimple. The counit $`\varepsilon : H \to k`$ is a map of modules from $`H`$ (acting on itself by left multiplication) onto the trivial module. Its kernel is a submodule, so it has a partner submodule $`L`$ with $`H = \ker \varepsilon \oplus L`$.

$`L`$ is one-dimensional and $`\varepsilon`$ is not zero on it. Pick $`\Lambda`$ in $`L`$ with $`\varepsilon(\Lambda) = 1`$. For any h, $`h\Lambda - \varepsilon(h)\Lambda`$ lies in $`L`$ and has counit 0, so it is 0. That makes $`\Lambda`$ a left integral with counit 1. Every other left integral is a multiple of it, so every nonzero one has nonzero counit.

### Step 6: a nonzero counit gives an average

Suppose $`\varepsilon(\Lambda) = 1`$. Let $`W`$ be a submodule of a module $`V`$, and $`\pi`$ any linear projection of V onto W. Average it with the integral:

```math
\tilde\pi(v) = \sum \Lambda_{(1)}\, \pi\big(S(\Lambda_{(2)})\, v\big)
```

**Read it aloud:** undo the second leg of the integral, project, then redo with the first leg, and add up. For $`k[G]`$ this is $`\sum_g g\, \pi(g^{-1}v)`$, the average from the classical proof, before dividing by $`\lvert G\rvert`$.

Three facts finish the proof:

1. **It lands in W.** $`\pi`$ lands in W, and W is a submodule.
2. **It fixes W.** For w in W, $`S(\Lambda_{(2)})w`$ is in W, so $`\pi`$ fixes it, and $`\tilde\pi(w) = \sum \Lambda_{(1)} S(\Lambda_{(2)}) w = \varepsilon(\Lambda)w = w`$, by the antipode axiom.
3. **It respects H.** The identity $`\sum h\Lambda_{(1)} \otimes S(\Lambda_{(2)}) = \sum \Lambda_{(1)} \otimes S(\Lambda_{(2)})\, h`$, proved in the fold, gives $`\tilde\pi(hv) = h\, \tilde\pi(v)`$.

So the kernel of $`\tilde\pi`$ is a submodule partner of W, and every module splits.

<details>
<summary>Detailed proof: the integral can be passed across the tensor sign</summary>

Since $`\Lambda`$ is a left integral and the coproduct is an algebra map, $`\sum h_{(1)}\Lambda_{(1)} \otimes h_{(2)}\Lambda_{(2)} = \Delta(h\Lambda) = \varepsilon(h)\Delta(\Lambda)`$.

Split h into three legs, $`h_{(1)}, h_{(2)}, h_{(3)}`$, which coassociativity allows. Apply the step above with $`h_{(1)}`$ in place of h:

$`\displaystyle \sum (h_{(1)}\Lambda)_{(1)} \otimes S\big((h_{(1)}\Lambda)_{(2)}\big)\, h_{(2)} = \sum \varepsilon(h_{(1)})\, \Lambda_{(1)} \otimes S(\Lambda_{(2)})\, h_{(2)} = \sum \Lambda_{(1)} \otimes S(\Lambda_{(2)})\, h`$

Expand the left side instead, using $`S(ab) = S(b)S(a)`$:

$`\displaystyle \sum h_{(1)}\Lambda_{(1)} \otimes S(\Lambda_{(2)})\, S(h_{(2)})\, h_{(3)} = \sum h_{(1)}\Lambda_{(1)} \otimes S(\Lambda_{(2)})\, \varepsilon(h_{(2)}) = \sum h\Lambda_{(1)} \otimes S(\Lambda_{(2)})`$

The two right sides are equal, which is the identity. Then

$`\displaystyle \tilde\pi(hv) = \sum \Lambda_{(1)}\, \pi\big(S(\Lambda_{(2)})\, h\, v\big) = \sum h\Lambda_{(1)}\, \pi\big(S(\Lambda_{(2)})\, v\big) = h\, \tilde\pi(v)`$

</details>

### Step 7: what the code finds

For $`k[S_3]`$ the counit of the integral is 6 mod p. Two witnesses back the verdict, each found by multiplication alone:

- **When 6 is invertible**, $`e = \Lambda / 6`$ satisfies $`ee = e`$. It splits the trivial module off, because $`\Lambda\Lambda = 6\Lambda`$.
- **When 6 is 0**, $`\Lambda\Lambda = 0`$. The line through $`\Lambda`$ is then an ideal (a subspace that stays inside itself when multiplied on either side by any element of $`k[S_3]`$) whose square is 0, and a semisimple ring has no such ideal ([Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md)).

In $`H_4`$ the ideal spanned by $`x`$ and $`gx`$ multiplies to zero, so $`H_4`$ is not semisimple, as $`\varepsilon(x + gx) = 0`$ predicts. The module V shows it. The only line kept by both g and x is the one through $`v_1`$, so $`v_1`$'s line has no partner.

### Step 8: three theorems stated

- **Nichols-Zoeller.** A finite-dimensional Hopf algebra is free as a module over any Hopf subalgebra $`K`$. So $`\dim K`$ divides $`\dim H`$. For $`K = k[G']`$ inside $`k[G]`$, with $`G'`$ a subgroup, this is Lagrange's theorem ([Cosets and Lagrange's theorem](../../03-Algebra/08-Groups/04-cosets-and-lagranges-theorem.md)). In $`H_4`$, $`K`$ = span(1, g) and $`H_4 = K \cdot 1 \oplus K \cdot x`$: 4 = 2 × 2.
- **Larson-Radford.** In characteristic 0, if $`H`$ is semisimple and its dual $`H^*`$ is semisimple too, then $`S^2 = 1`$. In $`H_4`$, $`S(S(x)) = -x`$: the antipode has order 4, as it may, since $`H_4`$ is not semisimple.
- **Tannaka reconstruction.** The modules with their tensor product, the trivial module and the forgetful map to vector spaces remember the Hopf algebra. For an affine group this recovers the group from its representations. The card states this in outline only; the precise version needs the category language of wing 24.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`k[S_3]`$: integral | sum of the six symmetries; h shuffles the terms | $`h\Lambda = \Lambda`$ |
| its counit | 1 + 1 + 1 + 1 + 1 + 1 | **6** |
| mod 2, 3, 5, 7 | 6 mod p | 0, 0, 1, 6 |
| idempotent mod 7 | $`6 \times 6 = 36`$ is 1 mod 7, so $`e = 6\Lambda`$ and $`ee = 36 \cdot 6\Lambda = 6\Lambda`$ | $`ee = e`$ |
| $`H_4`$: $`g\Lambda`$ | $`gx + g^2x = gx + x`$ | $`\Lambda`$ |
| $`x\Lambda`$ | $`x^2 + xgx = 0 - gx^2`$ | 0 |
| its counit | $`\varepsilon(x) + \varepsilon(g)\varepsilon(x) = 0 + 1 \cdot 0`$ | **0** |
| antipode | $`S(S(x)) = S(-gx) = -S(x)S(g) = gxg = -x`$ | order 4 |
| Nichols-Zoeller | dim span(1, g) = 2 divides 4 | free of rank 2 |

The triangle's algebra splits every module over the rationals, mod 5 and mod 7, and fails mod 2 and mod 3; $`H_4`$ fails over every field where it is defined.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Tensor $`H_4`$-modules by the product rule $`x \otimes 1 + 1 \otimes x`$ | $`x^2`$ acts with entry 2, not 0 | That rule is no algebra map on $`H_4`$; its coproduct has $`g \otimes x`$ |
| Dualise by transposing alone | not a module | Transposing reverses products; only S reverses them back |
| Divide $`H_4`$ by the plain subalgebra span(1, x, gx) | dimension 3, 4 mod 3 = 1 | It is not closed under the coproduct, so Nichols-Zoeller does not apply |
| Average over $`S_3`$ mod 3 | $`\varepsilon(\Lambda) = 0`$, $`\Lambda\Lambda = 0`$ | The characteristic divides the group's size |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported, and all arithmetic is exact mod a prime. The code builds $`H_4`$ from its multiplication rule and $`k[S_3]`$ from composing permutations. Every claim has two roads that share no arithmetic. The integral is checked by its formula, and all integrals are also found by searching every element (all 625 of $`H_4`$ over $`\mathbb{F}_5`$, and all of $`k[S_3]`$ mod p). Semisimplicity is read off the counit, and a witness is found by multiplication: an idempotent, or an element whose square is 0. Comodules are counted by brute force over all coactions, and the count is matched against a separate count of idempotent or self-inverse matrices.

### Python

```python
# Modules, comodules and integrals of Hopf algebras -- the check behind the card.
# Nothing is imported.  All arithmetic is exact, modulo a prime.  Sweedler's H_4
# (basis 1, g, x, gx with g^2 = 1, x^2 = 0, xg = -gx) is worked mod 5; the group
# algebra of S_3, the six symmetries of a triangle, mod 2, 3, 5 and 7.
P = 5
NAMES = ["1", "g", "x", "gx"]                      # basis g^a x^b sits at index a + 2b
DELTA = [[(0, 0)], [(1, 1)], [(2, 0), (1, 2)], [(3, 1), (0, 3)]]  # coproduct, as pairs of basis indices
EPS = [1, 1, 0, 0]                                 # counit of each basis element

yn = lambda claim: "yes" if claim else "no"
sg = lambda a: a % P - P if a % P > P // 2 else a % P   # signed representative mod P: -1 prints as -1
def show(u):                                       # an element of H_4 written out
    s = ""
    for c, n in zip(map(sg, u), NAMES):
        if c:
            s += (" - " if c < 0 else " + ") if s else ("-" if c < 0 else "")
            s += ("" if abs(c) == 1 else str(abs(c)) + " ") + n
    return s or "0"
def mul(u, v):                                     # g^a x^b times g^c x^d = (-1)^(bc) g^(a+c) x^(b+d)
    out = [0] * 4
    for i in range(4):
        for j in range(4):
            a, b, c, d = i % 2, i // 2, j % 2, j // 2
            if b + d < 2:
                k = (a + c) % 2 + 2 * (b + d)
                out[k] = (out[k] + (-1) ** (b * c) * u[i] * v[j]) % P
    return out
def lin(images, u):                                # the linear map with these basis images, applied to u
    return [sum(u[i] * images[i][k] for i in range(4)) % P for k in range(4)]
def mm(A, B, p=P):                                 # matrix product mod p
    return [[sum(A[i][t] * B[t][j] for t in range(len(B))) % p for j in range(len(B[0]))] for i in range(len(A))]
def kron(A, B):                                    # the matrix of A (x) B
    return [[A[i][j] * B[k][l] % P for j in range(len(A)) for l in range(len(B))] for i in range(len(A)) for k in range(len(B))]
def comb(u, R):                                    # the matrix of the element u, given matrices R of the basis
    n = len(R[0])
    return [[sum(u[i] * R[i][r][c] for i in range(4)) % P for c in range(n)] for r in range(n)]
def is_module(R):                                  # R(e_i) R(e_j) = R(e_i e_j) for all sixteen pairs
    return all(mm(R[i], R[j]) == comb(mul(E[i], E[j]), R) for i in range(4) for j in range(4))
def tensor(R1, R2):                                # h acts on v (x) w as the sum of h1 v (x) h2 w
    n = len(R1[0]) * len(R2[0])
    return [[[sum(kron(R1[a], R2[b])[r][c] for a, b in DELTA[h]) % P for c in range(n)] for r in range(n)] for h in range(4)]
def rank(rows, p):                                 # Gaussian elimination mod p
    rows, r = [list(x) for x in rows], 0
    for c in range(len(rows[0])):
        piv = next((i for i in range(r, len(rows)) if rows[i][c] % p), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        rows[r] = [a * pow(rows[r][c], p - 2, p) % p for a in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] % p:
                rows[i] = [(a - rows[i][c] * b) % p for a, b in zip(rows[i], rows[r])]
        r += 1
    return r
E = [[int(i == j) for j in range(4)] for i in range(4)]
ONE, G, X, GX = E
ZERO = [0] * 4
eps = lambda u: sum(c * e for c, e in zip(u, EPS)) % P
S = [ONE, G, [0, 0, 0, P - 1], X]                  # antipode: S(x) = -gx, so S(gx) = S(x) S(g) = x
lam, lam_r = [0, 0, 1, 1], [0, 0, 1, P - 1]
left = [u for u in ([(n // P ** i) % P for i in range(4)] for n in range(P ** 4)) if mul(G, u) == u and mul(X, u) == ZERO]
nil = all(mul(a, b) == ZERO for a in (X, GX) for b in (X, GX))
addv = lambda us: [sum(c) % P for c in zip(*us)]
anti = [addv([mul(S[a], E[b]) for a, b in DELTA[h]]) for h in range(4)]       # the antipode axiom
print(f"H_4 over F_{P}: left integral L = {show(lam)}")
print(f"g L = {show(mul(G, lam))}, x L = {show(mul(X, lam))}, eps(L) = {eps(lam)}, L L = {show(mul(lam, lam))}")
print(f"right integral R = {show(lam_r)}: R g = {show(mul(lam_r, G))}, R x = {show(mul(lam_r, X))}")
print(f"search of all {P ** 4} elements: {len(left)} left integrals, the multiples of {show(left[1])}; "
      f"eps nonzero on {sum(eps(u) != 0 for u in left)}")
print(f"ideal spanned by x and gx multiplies to zero: {yn(nil)}")
print(f"antipode: S(x) = {show(S[2])}, S(S(x)) = {show(lin(S, S[2]))}, S(S(S(S(x)))) = {show(lin(S, lin(S, lin(S, S[2]))))}")
print(f"sum of S(h1) h2 for h = 1, g, x, gx: {', '.join(show(a) for a in anti)}")
Rg, Rx = [[1, 0], [0, P - 1]], [[0, 0], [1, 0]]
V = [[[1, 0], [0, 1]], Rg, Rx, mm(Rg, Rx)]         # a 2-dimensional module: x sends v0 to v1
VV = tensor(V, V)
leib = [[(a + b) % P for a, b in zip(r, s)] for r, s in zip(kron(Rx, V[0]), kron(V[0], Rx))]
naive = [kron(V[0], V[0]), kron(Rg, Rg), leib, mm(kron(Rg, Rg), leib)]
tr = lambda M: [list(c) for c in zip(*M)]
Vd = [tr(comb(S[h], V)) for h in range(4)]         # the dual: (h f)(v) = f(S(h) v)
Vbad = [tr(M) for M in V]                          # transposing with no antipode
ev = [int(i == j) for i in range(2) for j in range(2)]
evok = all([sum(ev[r] * M[r][c] for r in range(4)) % P for c in range(4)] == [e * EPS[h] for e in ev]
           for h, M in enumerate(tensor(Vd, V)))   # evaluation f (x) v -> f(v) commutes with every h
print(f"V (x) V, x acting as x (x) 1 + g (x) x, is a module: {yn(is_module(VV))}")
print(f"V (x) V, x acting as x (x) 1 + 1 (x) x, is a module: {yn(is_module(naive))}; "
      f"x x then acts with entry {max(sg(a) for r in mm(leib, leib) for a in r)}")
print(f"V (x) trivial module, acting through eps, equals V: {yn(tensor(V, [[[e]] for e in EPS]) == V)}")
print(f"dual through S is a module: {yn(is_module(Vd))}; evaluation V* (x) V -> k respects the action: {yn(evok)}")
print(f"dual by transposing alone is a module: {yn(is_module(Vbad))}")
inv = [u for u in ([a, b] for a in range(P) for b in range(P)) if u != [0, 0]
       and all((u[0] * (M[1][0] * u[0] + M[1][1] * u[1]) - u[1] * (M[0][0] * u[0] + M[0][1] * u[1])) % P == 0 for M in (Rg, Rx))]
print(f"lines in V kept by g and x: {len(inv) // (P - 1)}, through {inv[0]}, so V has no splitting")
prods = [mul(k, b) for k in (ONE, G) for b in (ONE, X)]
A = [ONE, X, GX]
closed = all(rank(A + [mul(a, b)], P) == 3 for a in A for b in A)
print(f"K = span(1, g), dimension 2: K 1 and K x together have rank {rank(prods, P)}, so H_4 is free over K, 4 = 2 x 2")
print(f"A = span(1, x, gx): closed under products {yn(closed)}, dimension 3, 4 mod 3 = {4 % 3}, contains g {yn(rank(A + [G], P) == 3)}")
PERMS = [(0, 1, 2), (1, 2, 0), (2, 0, 1), (1, 0, 2), (0, 2, 1), (2, 1, 0)]
idx = {q: i for i, q in enumerate(PERMS)}
comp = lambda a, b: tuple(a[b[i]] for i in range(3))
def gmul(u, v, p):                                 # product in the group algebra of S_3, mod p
    out = [0] * 6
    for i, a in enumerate(PERMS):
        for j, b in enumerate(PERMS):
            out[idx[comp(a, b)]] = (out[idx[comp(a, b)]] + u[i] * v[j]) % p
    return out
for p in (2, 3, 5, 7):
    L, e = [1] * 6, 6 % p
    sq = gmul(L, L, p)
    moves = [[idx[comp(s, q)] for q in PERMS] for s in (PERMS[3], PERMS[1])]   # a flip and a turn
    ints = [n for n in range(p ** 6) if all((n // p ** t[i]) % p == (n // p ** i) % p for t in moves for i in range(6))]
    good = sum(sum((n // p ** i) % p for i in range(6)) % p != 0 for n in ints)
    c = pow(6, p - 2, p)
    wit = f"e = {c} L has e e = e: {yn(gmul([c] * 6, [c] * 6, p) == [c] * 6)}" if e else f"L L = 0: {yn(sq == [0] * 6)}"
    print(f"S_3 mod {p}: eps(L) = {e}; L L = {sq[0]} times L; integrals by search {len(ints)}, eps nonzero on {good}; {wit}")
    assert sq == [e] * 6 and len(ints) == p and (good > 0) == (e != 0)
def comodules(p, delta, ep):                       # brute force every rho(v) = M0 v (x) c0 + M1 v (x) c1
    ms = [[[n % p, n // p % p], [n // p ** 2 % p, n // p ** 3 % p]] for n in range(p ** 4)]
    cnt = 0
    for M in ((A, B) for A in ms for B in ms):
        co = all(mm(M[j], M[k], p) == [[sum(delta[i].get((j, k), 0) * M[i][r][c] for i in range(2)) % p for c in range(2)]
                 for r in range(2)] for j in range(2) for k in range(2))
        cnt += co and [[(ep[0] * a + ep[1] * b) % p for a, b in zip(r, s)] for r, s in zip(*M)] == [[1, 0], [0, 1]]
    return cnt, ms
for p in (2, 3):
    gr, ms = comodules(p, [{(0, 0): 1}, {(1, 1): 1}], [1, 1])                         # k[Z/2], basis 1, g
    fn, _ = comodules(p, [{(0, 0): 1, (1, 1): 1}, {(0, 1): 1, (1, 0): 1}], [1, 0])     # k^(Z/2), basis d0, d1
    idem, invo = sum(mm(M, M, p) == M for M in ms), sum(mm(M, M, p) == [[1, 0], [0, 1]] for M in ms)
    print(f"F_{p}^2: comodules over k[Z/2] {gr}, gradings (A A = A) {idem}; comodules over k^(Z/2) {fn}, actions (A A = 1) {invo}")
    assert gr == idem and fn == invo
assert mul(G, lam) == lam and mul(X, lam) == ZERO and eps(lam) == 0 and nil
assert len(left) == P and all(u == [0, 0, u[2], u[2]] for u in left)
assert is_module(VV) and not is_module(naive) and is_module(Vd) and evok and not is_module(Vbad)
assert all(a == ([1, 0, 0, 0] if EPS[h] else ZERO) for h, a in enumerate(anti)) and lin(S, S[2]) == [0, 0, P - 1, 0]
assert rank(prods, P) == 4 and len(inv) == P - 1 and closed and rank(A + [G], P) == 4
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
H_4 over F_5: left integral L = x + gx
g L = x + gx, x L = 0, eps(L) = 0, L L = 0
right integral R = x - gx: R g = x - gx, R x = 0
search of all 625 elements: 5 left integrals, the multiples of x + gx; eps nonzero on 0
ideal spanned by x and gx multiplies to zero: yes
antipode: S(x) = -gx, S(S(x)) = -x, S(S(S(S(x)))) = x
sum of S(h1) h2 for h = 1, g, x, gx: 1, 1, 0, 0
V (x) V, x acting as x (x) 1 + g (x) x, is a module: yes
V (x) V, x acting as x (x) 1 + 1 (x) x, is a module: no; x x then acts with entry 2
V (x) trivial module, acting through eps, equals V: yes
dual through S is a module: yes; evaluation V* (x) V -> k respects the action: yes
dual by transposing alone is a module: no
lines in V kept by g and x: 1, through [0, 1], so V has no splitting
K = span(1, g), dimension 2: K 1 and K x together have rank 4, so H_4 is free over K, 4 = 2 x 2
A = span(1, x, gx): closed under products yes, dimension 3, 4 mod 3 = 1, contains g no
S_3 mod 2: eps(L) = 0; L L = 0 times L; integrals by search 2, eps nonzero on 0; L L = 0: yes
S_3 mod 3: eps(L) = 0; L L = 0 times L; integrals by search 3, eps nonzero on 0; L L = 0: yes
S_3 mod 5: eps(L) = 1; L L = 1 times L; integrals by search 5, eps nonzero on 4; e = 1 L has e e = e: yes
S_3 mod 7: eps(L) = 6; L L = 6 times L; integrals by search 7, eps nonzero on 6; e = 6 L has e e = e: yes
F_2^2: comodules over k[Z/2] 8, gradings (A A = A) 8; comodules over k^(Z/2) 4, actions (A A = 1) 4
F_3^2: comodules over k[Z/2] 14, gradings (A A = A) 14; comodules over k^(Z/2) 14, actions (A A = 1) 14
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Modules, comodules and integrals of Hopf algebras -- the same check as the Python, in Rust.
// No crates.  All arithmetic is exact, modulo a prime.  Sweedler's H_4 (basis 1, g, x, gx
// with g^2 = 1, x^2 = 0, xg = -gx) is worked mod 5; the group algebra of S_3 mod 2, 3, 5, 7.
type M = Vec<Vec<i64>>;
const P: i64 = 5;
const NAMES: [&str; 4] = ["1", "g", "x", "gx"];          // basis g^a x^b sits at index a + 2b
const DELTA: [&[(usize, usize)]; 4] = [&[(0, 0)], &[(1, 1)], &[(2, 0), (1, 2)], &[(3, 1), (0, 3)]];
const EPS: [i64; 4] = [1, 1, 0, 0];                        // counit of each basis element

fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn sg(a: i64) -> i64 { let a = a.rem_euclid(P); if a > P / 2 { a - P } else { a } }
fn show(u: &[i64]) -> String {                             // an element of H_4 written out
    let mut s = String::new();
    for (k, n) in NAMES.iter().enumerate() {
        let c = sg(u[k]);
        if c == 0 { continue }
        s += if s.is_empty() { if c < 0 { "-" } else { "" } } else if c < 0 { " - " } else { " + " };
        if c.abs() != 1 { s += &format!("{} ", c.abs()) }
        s += n;
    }
    if s.is_empty() { "0".to_string() } else { s }
}
fn mul(u: &[i64], v: &[i64]) -> Vec<i64> {                 // g^a x^b g^c x^d = (-1)^(bc) g^(a+c) x^(b+d)
    let mut out = vec![0; 4];
    for i in 0..4 { for j in 0..4 {
        let (a, b, c, d) = (i % 2, i / 2, j % 2, j / 2);
        if b + d < 2 {
            let k = (a + c) % 2 + 2 * (b + d);
            let sign = if b * c == 1 { -1 } else { 1 };
            out[k] = (out[k] + sign * u[i] * v[j]).rem_euclid(P);
        }
    } }
    out
}
fn lin(im: &[Vec<i64>], u: &[i64]) -> Vec<i64> { (0..4).map(|k| (0..4).map(|i| u[i] * im[i][k]).sum::<i64>().rem_euclid(P)).collect() }
fn mm(a: &M, b: &M, p: i64) -> M {                         // matrix product mod p
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|t| a[i][t] * b[t][j]).sum::<i64>().rem_euclid(p)).collect()).collect()
}
fn kron(a: &M, b: &M) -> M {                               // the matrix of A (x) B
    let (n, m) = (a.len(), b.len());
    (0..n * m).map(|r| (0..n * m).map(|c| (a[r / m][c / m] * b[r % m][c % m]).rem_euclid(P)).collect()).collect()
}
fn comb(u: &[i64], r: &[M]) -> M {                         // the matrix of the element u
    let n = r[0].len();
    (0..n).map(|i| (0..n).map(|j| (0..4).map(|k| u[k] * r[k][i][j]).sum::<i64>().rem_euclid(P)).collect()).collect()
}
fn unit(i: usize) -> Vec<i64> { (0..4).map(|j| (i == j) as i64).collect() }
fn is_module(r: &[M]) -> bool {                            // R(e_i) R(e_j) = R(e_i e_j) for all sixteen pairs
    (0..4).all(|i| (0..4).all(|j| mm(&r[i], &r[j], P) == comb(&mul(&unit(i), &unit(j)), r)))
}
fn tensor(r1: &[M], r2: &[M]) -> Vec<M> {                  // h acts on v (x) w as the sum of h1 v (x) h2 w
    let n = r1[0].len() * r2[0].len();
    (0..4).map(|h| (0..n).map(|i| (0..n).map(|j| DELTA[h].iter().map(|&(a, b)| kron(&r1[a], &r2[b])[i][j]).sum::<i64>().rem_euclid(P)).collect()).collect()).collect()
}
fn pw(b: i64, e: i64, p: i64) -> i64 { (0..e).fold(1, |acc, _| acc * b % p) }
fn rank(rows: &[Vec<i64>], p: i64) -> usize {              // Gaussian elimination mod p
    let mut rows: Vec<Vec<i64>> = rows.iter().map(|x| x.iter().map(|a| a.rem_euclid(p)).collect()).collect();
    let mut r = 0;
    for c in 0..rows[0].len() {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(i) => i, None => continue };
        rows.swap(r, piv);
        let iv = pw(rows[r][c], p - 2, p);
        rows[r] = rows[r].iter().map(|a| a * iv % p).collect();
        for i in 0..rows.len() {
            if i != r && rows[i][c] != 0 {
                let f = rows[i][c];
                rows[i] = (0..rows[i].len()).map(|k| (rows[i][k] - f * rows[r][k]).rem_euclid(p)).collect();
            }
        }
        r += 1;
    }
    r
}
fn tr(m: &M) -> M { (0..m[0].len()).map(|j| m.iter().map(|row| row[j]).collect()).collect() }
fn comodules(p: i64, delta: &[Vec<((usize, usize), i64)>], ep: [i64; 2]) -> (usize, Vec<M>) {
    let ms: Vec<M> = (0..p.pow(4)).map(|n| vec![vec![n % p, n / p % p], vec![n / p / p % p, n / p / p / p % p]]).collect();
    let mut cnt = 0;
    for a in &ms { for b in &ms {
        let m = [a, b];
        let co = (0..2).all(|j| (0..2).all(|k| mm(m[j], m[k], p) == (0..2).map(|r| (0..2).map(|c| (0..2).map(|i|
            delta[i].iter().filter(|e| e.0 == (j, k)).map(|e| e.1).sum::<i64>() * m[i][r][c]).sum::<i64>() % p).collect()).collect::<M>()));
        let id = (0..2).all(|r| (0..2).all(|c| (ep[0] * a[r][c] + ep[1] * b[r][c]) % p == (r == c) as i64));
        if co && id { cnt += 1 }
    } }
    (cnt, ms)
}
fn main() {
    let e: Vec<Vec<i64>> = (0..4).map(unit).collect();
    let (one, g, x, gx, zero) = (e[0].clone(), e[1].clone(), e[2].clone(), e[3].clone(), vec![0i64; 4]);
    let eps = |u: &[i64]| (0..4).map(|i| u[i] * EPS[i]).sum::<i64>().rem_euclid(P);
    let s: Vec<Vec<i64>> = vec![one.clone(), g.clone(), vec![0, 0, 0, P - 1], x.clone()];   // S(x) = -gx, S(gx) = x
    let (lam, lam_r) = (vec![0, 0, 1, 1], vec![0, 0, 1, P - 1]);
    let left: Vec<Vec<i64>> = (0..P.pow(4)).map(|n| (0..4).map(|i| n / P.pow(i) % P).collect::<Vec<i64>>())
        .filter(|u| mul(&g, u) == *u && mul(&x, u) == zero).collect();
    let nil = [&x, &gx].iter().all(|a| [&x, &gx].iter().all(|b| mul(a, b) == zero));
    let anti: Vec<Vec<i64>> = (0..4).map(|h| (0..4).map(|k| DELTA[h].iter().map(|&(a, b)| mul(&s[a], &e[b])[k]).sum::<i64>() % P).collect()).collect();
    let s2 = lin(&s, &s[2]);
    println!("H_4 over F_{}: left integral L = {}", P, show(&lam));
    println!("g L = {}, x L = {}, eps(L) = {}, L L = {}", show(&mul(&g, &lam)), show(&mul(&x, &lam)), eps(&lam), show(&mul(&lam, &lam)));
    println!("right integral R = {}: R g = {}, R x = {}", show(&lam_r), show(&mul(&lam_r, &g)), show(&mul(&lam_r, &x)));
    println!("search of all {} elements: {} left integrals, the multiples of {}; eps nonzero on {}",
             P.pow(4), left.len(), show(&left[1]), left.iter().filter(|u| eps(u) != 0).count());
    println!("ideal spanned by x and gx multiplies to zero: {}", yn(nil));
    println!("antipode: S(x) = {}, S(S(x)) = {}, S(S(S(S(x)))) = {}", show(&s[2]), show(&s2), show(&lin(&s, &lin(&s, &s2))));
    println!("sum of S(h1) h2 for h = 1, g, x, gx: {}", anti.iter().map(|a| show(a)).collect::<Vec<_>>().join(", "));
    let (rg, rx): (M, M) = (vec![vec![1, 0], vec![0, P - 1]], vec![vec![0, 0], vec![1, 0]]);
    let i2: M = vec![vec![1, 0], vec![0, 1]];
    let v: Vec<M> = vec![i2.clone(), rg.clone(), rx.clone(), mm(&rg, &rx, P)];   // x sends v0 to v1
    let vv = tensor(&v, &v);
    let leib: M = (0..4).map(|i| (0..4).map(|j| (kron(&rx, &i2)[i][j] + kron(&i2, &rx)[i][j]) % P).collect()).collect();
    let naive = vec![kron(&i2, &i2), kron(&rg, &rg), leib.clone(), mm(&kron(&rg, &rg), &leib, P)];
    let vd: Vec<M> = (0..4).map(|h| tr(&comb(&s[h], &v))).collect();          // the dual: (h f)(v) = f(S(h) v)
    let vbad: Vec<M> = v.iter().map(tr).collect();                             // transposing with no antipode
    let ev: Vec<i64> = (0..4).map(|k| (k / 2 == k % 2) as i64).collect();
    let evok = tensor(&vd, &v).iter().enumerate().all(|(h, m)| (0..4).all(|c| (0..4).map(|r| ev[r] * m[r][c]).sum::<i64>() % P == ev[c] * EPS[h]));
    let triv: Vec<M> = EPS.iter().map(|&a| vec![vec![a]]).collect();
    println!("V (x) V, x acting as x (x) 1 + g (x) x, is a module: {}", yn(is_module(&vv)));
    println!("V (x) V, x acting as x (x) 1 + 1 (x) x, is a module: {}; x x then acts with entry {}",
             yn(is_module(&naive)), mm(&leib, &leib, P).iter().flatten().map(|&a| sg(a)).max().unwrap());
    println!("V (x) trivial module, acting through eps, equals V: {}", yn(tensor(&v, &triv) == v));
    println!("dual through S is a module: {}; evaluation V* (x) V -> k respects the action: {}", yn(is_module(&vd)), yn(evok));
    println!("dual by transposing alone is a module: {}", yn(is_module(&vbad)));
    let inv: Vec<[i64; 2]> = (0..P * P).map(|n| [n / P, n % P]).filter(|u| *u != [0, 0] && [&rg, &rx].iter().all(|m|
        (u[0] * (m[1][0] * u[0] + m[1][1] * u[1]) - u[1] * (m[0][0] * u[0] + m[0][1] * u[1])).rem_euclid(P) == 0)).collect();
    println!("lines in V kept by g and x: {}, through {:?}, so V has no splitting", inv.len() as i64 / (P - 1), inv[0]);
    let prods: Vec<Vec<i64>> = [&one, &g].iter().flat_map(|k| [&one, &x].map(|b| mul(k, b))).collect();
    let a: Vec<Vec<i64>> = vec![one.clone(), x.clone(), gx.clone()];
    let closed = a.iter().all(|p| a.iter().all(|q| rank(&[a.clone(), vec![mul(p, q)]].concat(), P) == 3));
    let with_g = rank(&[a.clone(), vec![g.clone()]].concat(), P);
    println!("K = span(1, g), dimension 2: K 1 and K x together have rank {}, so H_4 is free over K, 4 = 2 x 2", rank(&prods, P));
    println!("A = span(1, x, gx): closed under products {}, dimension 3, 4 mod 3 = {}, contains g {}", yn(closed), 4 % 3, yn(with_g == 3));
    let perms: [[usize; 3]; 6] = [[0, 1, 2], [1, 2, 0], [2, 0, 1], [1, 0, 2], [0, 2, 1], [2, 1, 0]];
    let idx = |q: [usize; 3]| perms.iter().position(|&r| r == q).unwrap();
    let comp = |a: [usize; 3], b: [usize; 3]| [a[b[0]], a[b[1]], a[b[2]]];
    let gmul = |u: &[i64], v: &[i64], p: i64| { let mut out = vec![0i64; 6];
        for i in 0..6 { for j in 0..6 { let k = idx(comp(perms[i], perms[j])); out[k] = (out[k] + u[i] * v[j]) % p } } out };
    for p in [2i64, 3, 5, 7] {
        let (l, ep) = (vec![1i64; 6], 6 % p);
        let sq = gmul(&l, &l, p);
        let moves: Vec<Vec<usize>> = [perms[3], perms[1]].iter().map(|&t| perms.iter().map(|&q| idx(comp(t, q))).collect()).collect();
        let dig = |n: i64, i: usize| n / p.pow(i as u32) % p;
        let ints: Vec<i64> = (0..p.pow(6)).filter(|&n| moves.iter().all(|t| (0..6).all(|i| dig(n, t[i]) == dig(n, i)))).collect();
        let good = ints.iter().filter(|&&n| (0..6).map(|i| dig(n, i)).sum::<i64>() % p != 0).count();
        let c = pw(6, p - 2, p);
        let wit = if ep != 0 { format!("e = {} L has e e = e: {}", c, yn(gmul(&vec![c; 6], &vec![c; 6], p) == vec![c; 6])) }
                  else { format!("L L = 0: {}", yn(sq == vec![0; 6])) };
        println!("S_3 mod {}: eps(L) = {}; L L = {} times L; integrals by search {}, eps nonzero on {}; {}", p, ep, sq[0], ints.len(), good, wit);
        assert!(sq == vec![ep; 6] && ints.len() as i64 == p && (good > 0) == (ep != 0));
    }
    for p in [2i64, 3] {
        let (gr, ms) = comodules(p, &[vec![((0, 0), 1)], vec![((1, 1), 1)]], [1, 1]);                   // k[Z/2]
        let (fnc, _) = comodules(p, &[vec![((0, 0), 1), ((1, 1), 1)], vec![((0, 1), 1), ((1, 0), 1)]], [1, 0]); // k^(Z/2)
        let id: M = vec![vec![1, 0], vec![0, 1]];
        let idem = ms.iter().filter(|m| mm(m, m, p) == **m).count();
        let invo = ms.iter().filter(|m| mm(m, m, p) == id).count();
        println!("F_{}^2: comodules over k[Z/2] {}, gradings (A A = A) {}; comodules over k^(Z/2) {}, actions (A A = 1) {}", p, gr, idem, fnc, invo);
        assert!(gr == idem && fnc == invo);
    }
    assert!(mul(&g, &lam) == lam && mul(&x, &lam) == zero && eps(&lam) == 0 && nil);
    assert!(left.len() as i64 == P && left.iter().all(|u| *u == vec![0, 0, u[2], u[2]]));
    assert!(is_module(&vv) && !is_module(&naive) && is_module(&vd) && evok && !is_module(&vbad));
    assert!((0..4).all(|h| anti[h] == if EPS[h] == 1 { one.clone() } else { zero.clone() }) && s2 == vec![0, 0, P - 1, 0]);
    assert!(rank(&prods, P) == 4 && inv.len() as i64 == P - 1 && closed && with_g == 4);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
H_4 over F_5: left integral L = x + gx
g L = x + gx, x L = 0, eps(L) = 0, L L = 0
right integral R = x - gx: R g = x - gx, R x = 0
search of all 625 elements: 5 left integrals, the multiples of x + gx; eps nonzero on 0
ideal spanned by x and gx multiplies to zero: yes
antipode: S(x) = -gx, S(S(x)) = -x, S(S(S(S(x)))) = x
sum of S(h1) h2 for h = 1, g, x, gx: 1, 1, 0, 0
V (x) V, x acting as x (x) 1 + g (x) x, is a module: yes
V (x) V, x acting as x (x) 1 + 1 (x) x, is a module: no; x x then acts with entry 2
V (x) trivial module, acting through eps, equals V: yes
dual through S is a module: yes; evaluation V* (x) V -> k respects the action: yes
dual by transposing alone is a module: no
lines in V kept by g and x: 1, through [0, 1], so V has no splitting
K = span(1, g), dimension 2: K 1 and K x together have rank 4, so H_4 is free over K, 4 = 2 x 2
A = span(1, x, gx): closed under products yes, dimension 3, 4 mod 3 = 1, contains g no
S_3 mod 2: eps(L) = 0; L L = 0 times L; integrals by search 2, eps nonzero on 0; L L = 0: yes
S_3 mod 3: eps(L) = 0; L L = 0 times L; integrals by search 3, eps nonzero on 0; L L = 0: yes
S_3 mod 5: eps(L) = 1; L L = 1 times L; integrals by search 5, eps nonzero on 4; e = 1 L has e e = e: yes
S_3 mod 7: eps(L) = 6; L L = 6 times L; integrals by search 7, eps nonzero on 6; e = 6 L has e e = e: yes
F_2^2: comodules over k[Z/2] 8, gradings (A A = A) 8; comodules over k^(Z/2) 4, actions (A A = 1) 4
F_3^2: comodules over k[Z/2] 14, gradings (A A = A) 14; comodules over k^(Z/2) 14, actions (A A = 1) 14
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Maschke's theorem for every finite-dimensional Hopf algebra over a field, then the group case, and the card's small counts.

- Take a finite-dimensional Hopf algebra $`H`$ over a field, and a nonzero left integral $`\Lambda`$. Then $`H`$ is semisimple exactly when $`\varepsilon(\Lambda) \neq 0`$.
- Take a finite group $`G`$ and $`\Lambda = \sum_g g`$ in $`k[G]`$. Then $`h\Lambda = \varepsilon(h)\Lambda`$ for every h, and $`\varepsilon(\Lambda) = \lvert G\rvert`$.
- Take a finite group $`G`$ and any field $`k`$. Then $`k[G]`$ is semisimple exactly when $`\lvert G\rvert \neq 0`$ in $`k`$.
- The triangle's group $`S_3`$ has 6 members, and 6 mod 2, 3, 5 and 7 is 0, 0, 1 and 6.
- Mod 7, $`6 \times 6 = 36`$ is 1, so dividing by 6 is multiplying by 6.
- For the dimensions in $`H_4`$, 2 divides 4, 3 does not, and 4 mod 3 = 1.
- Over $`\mathbb{F}_2`$, 8 of the 2 by 2 matrices have $`AA = A`$ and 4 have $`AA = 1`$. Over $`\mathbb{F}_3`$, 14 have each.

The existence of integrals, the arithmetic inside $`H_4`$, tensor and dual modules, and the coaction search are left to the Python and Rust checks.

```lean
-- Modules, comodules and integrals: a finite-dimensional Hopf algebra over a field is semisimple exactly when a nonzero left integral has nonzero counit, and in a group algebra k[G] the sum of all g is a left integral with counit |G|, so k[G] is semisimple exactly when |G| is nonzero in k.
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RepresentationTheory.Maschke
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Matrix.Mul
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Projection

open Coalgebra

open TensorProduct in
/-- The averaging map `a ⊗ b ↦ (v ↦ a * p (b * v))`. -/
noncomputable def hopfAvg {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H) :
    H ⊗[k] H →ₗ[k] (H →ₗ[k] H) :=
  TensorProduct.lift <| LinearMap.mk₂ k
    (fun a b => LinearMap.mulLeft k a ∘ₗ p ∘ₗ LinearMap.mulLeft k b)
    (by intros; ext; simp [add_mul])
    (by intros; ext; simp)
    (by intros; ext; simp [add_mul, mul_add])
    (by intros; ext; simp)

#print axioms hopfAvg

open TensorProduct in
lemma hopfAvg_tmul {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H) (a b v : H) :
    hopfAvg p (a ⊗ₜ b) v = a * p (b * v) := rfl

#print axioms hopfAvg_tmul

open TensorProduct in
lemma hopfAvg_mul_right {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H)
    (t : H ⊗[k] H) (h v : H) :
    hopfAvg p (t * (1 ⊗ₜ h)) v = hopfAvg p t (h * v) := by
  induction t using TensorProduct.inductionOn with
  | tmul a b => simp [Algebra.TensorProduct.tmul_mul_tmul, hopfAvg_tmul, mul_assoc]
  | add x y hx hy => simp [add_mul, hx, hy]

#print axioms hopfAvg_mul_right

open TensorProduct in
lemma hopfAvg_mul_left {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H)
    (t : H ⊗[k] H) (h v : H) :
    hopfAvg p ((h ⊗ₜ 1) * t) v = h * hopfAvg p t v := by
  induction t using TensorProduct.inductionOn with
  | tmul a b => simp [Algebra.TensorProduct.tmul_mul_tmul, hopfAvg_tmul, mul_assoc]
  | add x y hx hy => simp [mul_add, hx, hy]

#print axioms hopfAvg_mul_left

open TensorProduct in
lemma hopfAvg_mem {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H)
    (W : Submodule H H) (hp : ∀ v, p v ∈ W) (t : H ⊗[k] H) (v : H) :
    hopfAvg p t v ∈ W := by
  induction t using TensorProduct.inductionOn with
  | tmul a b => exact W.smul_mem a (hp _)
  | add x y hx hy => simpa using W.add_mem hx hy

#print axioms hopfAvg_mem

open TensorProduct in
lemma hopfAvg_of_mem {k H : Type*} [Field k] [Ring H] [Algebra k H] (p : H →ₗ[k] H)
    (W : Submodule H H) (hp : ∀ w ∈ W, p w = w) (t : H ⊗[k] H) (w : H) (hw : w ∈ W) :
    hopfAvg p t w = LinearMap.mul' k H t * w := by
  induction t using TensorProduct.inductionOn with
  | tmul a b =>
    have hb : b * w ∈ W := W.smul_mem b hw
    simp [hopfAvg_tmul, hp _ hb, mul_assoc]
  | add x y hx hy => simp [hx, hy, add_mul]

#print axioms hopfAvg_of_mem

open TensorProduct HopfAlgebra in
lemma lTensor_antipode_tmul_mul {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (b d : H) (z : H ⊗[k] H) :
    (antipode k).lTensor H ((b ⊗ₜ d) * z) =
      (b ⊗ₜ 1) * (antipode k).lTensor H z * (1 ⊗ₜ antipode k d) := by
  induction z using TensorProduct.inductionOn with
  | tmul u v => simp [Algebra.TensorProduct.tmul_mul_tmul, antipode_mul_antidistrib]
  | add x y hx hy => simp [mul_add, add_mul, hx, hy]

#print axioms lTensor_antipode_tmul_mul

open TensorProduct in
/-- `a ⊗ c ↦ (a ⊗ 1) X (1 ⊗ c)`. -/
noncomputable def sandwich {k H : Type*} [Field k] [Ring H] [Algebra k H] (X : H ⊗[k] H) :
    H ⊗[k] H →ₗ[k] H ⊗[k] H :=
  TensorProduct.lift <| LinearMap.mk₂ k
    (fun a c => (a ⊗ₜ 1) * X * (1 ⊗ₜ c))
    (by intros; simp [add_tmul, add_mul])
    (by intros; rw [← smul_tmul', smul_mul_assoc, smul_mul_assoc])
    (by intros; simp [tmul_add, mul_add])
    (by intros; simp [tmul_smul])

#print axioms sandwich

open TensorProduct in
lemma sandwich_tmul {k H : Type*} [Field k] [Ring H] [Algebra k H] (X : H ⊗[k] H) (a c : H) :
    sandwich X (a ⊗ₜ c) = (a ⊗ₜ 1) * X * (1 ⊗ₜ c) := rfl

#print axioms sandwich_tmul

open TensorProduct HopfAlgebra in
lemma integral_tensor_identity {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (Λ : H) (hΛ : ∀ h : H, h * Λ = counit (R := k) h • Λ) (h : H) :
    (antipode k).lTensor H (comul Λ) * (1 ⊗ₜ h) =
      (h ⊗ₜ 1) * (antipode k).lTensor H (comul Λ) := by
  set X := (antipode k).lTensor H (comul (R := k) Λ) with hX
  set M : H ⊗[k] H →ₗ[k] H := LinearMap.mul' k H ∘ₗ (antipode k).rTensor H with hM
  set N : H ⊗[k] H →ₗ[k] H := TensorProduct.lift (LinearMap.lsmul k H ∘ₗ counit) with hN
  -- inner claim
  have claim2 : ∀ (s : H ⊗[k] H) (c : H),
      sandwich X (M.lTensor H (TensorProduct.assoc k H H H (s ⊗ₜ c))) =
        (antipode k).lTensor H (s * comul Λ) * (1 ⊗ₜ c) := by
    intro s c
    induction s using TensorProduct.inductionOn with
    | tmul b d =>
      rw [lTensor_antipode_tmul_mul]
      simp [hM, hX, sandwich_tmul, mul_assoc, Algebra.TensorProduct.tmul_mul_tmul]
    | add x y hx hy => simp [add_tmul, hx, hy, add_mul]
  have claim : ∀ t : H ⊗[k] H,
      sandwich X (M.lTensor H (TensorProduct.assoc k H H H (comul.rTensor H t))) =
        X * (1 ⊗ₜ N t) := by
    intro t
    induction t using TensorProduct.inductionOn with
    | tmul a c =>
      rw [LinearMap.rTensor_tmul, claim2, ← Bialgebra.comul_mul, hΛ]
      simp [hN, hX, tmul_smul]
    | add x y hx hy => simp [hx, hy, tmul_add, mul_add]
  have hNc : N (comul h) = h := by
    simpa using congr($(lift_lsmul_comp_counit_comp_comul (R := k) (A := H)) h)
  have hMc : M.lTensor H (comul.lTensor H (comul (R := k) h)) = h ⊗ₜ 1 := by
    rw [← LinearMap.lTensor_comp_apply]
    have : M ∘ₗ comul = Algebra.linearMap k H ∘ₗ counit := by
      rw [hM, LinearMap.comp_assoc]; exact mul_antipode_rTensor_comul
    rw [this, LinearMap.lTensor_comp_apply, lTensor_counit_comul]
    simp
  calc X * (1 ⊗ₜ h) = X * (1 ⊗ₜ N (comul h)) := by rw [hNc]
    _ = sandwich X (M.lTensor H (TensorProduct.assoc k H H H (comul.rTensor H (comul h)))) :=
        (claim _).symm
    _ = sandwich X (h ⊗ₜ 1) := by rw [coassoc_apply, hMc]
    _ = (h ⊗ₜ 1) * X := by rw [sandwich_tmul, ← Algebra.TensorProduct.one_def, mul_one]

#print axioms integral_tensor_identity


/-- Maschke's theorem for Hopf algebras (Larson and Sweedler). Let H be a finite-dimensional
Hopf algebra over a field k and let Λ be a nonzero left integral, that is, h Λ = ε(h) Λ for
every h in H. Then H is semisimple (every module splits into simple pieces) exactly when
ε(Λ) ≠ 0. -/
theorem isSemisimpleRing_iff_counit_left_integral_ne_zero
    {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H] [FiniteDimensional k H]
    (Λ : H) (hΛ0 : Λ ≠ 0) (hΛ : ∀ h : H, h * Λ = counit (R := k) h • Λ) :
    IsSemisimpleRing H ↔ counit (R := k) Λ ≠ 0 := by
  constructor
  · intro hss hε
    obtain ⟨M, hM⟩ := exists_isCompl (Submodule.span H {Λ})
    let π := Submodule.projectionOnto _ M hM
    have h1 : π Λ = ⟨Λ, Submodule.mem_span_singleton_self Λ⟩ :=
      Submodule.projectionOnto_apply_left hM ⟨Λ, Submodule.mem_span_singleton_self Λ⟩
    obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp (π 1).2
    have h2 : π Λ = Λ • π 1 := by rw [← π.map_smul, smul_eq_mul, mul_one]
    have h3 : ((π Λ : _) : H) = 0 := by
      rw [h2, Submodule.coe_smul, ← ha, smul_eq_mul, smul_eq_mul, ← mul_assoc, hΛ,
        Bialgebra.counit_mul, hε, zero_mul, zero_smul]
    exact hΛ0 (by rw [h1] at h3; exact h3)
  · intro hε
    refine { exists_isCompl := fun W => ?_ }
    obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective (W.restrictScalars k).subtype
      (Submodule.ker_subtype _)
    let p : H →ₗ[k] H := (W.restrictScalars k).subtype ∘ₗ g
    have hp1 : ∀ v, p v ∈ W := fun v => (g v).2
    have hp2 : ∀ w ∈ W, p w = w := fun w hw => by
      have := congr($hg ⟨w, hw⟩)
      simp only [LinearMap.comp_apply, LinearMap.id_apply] at this
      exact congrArg Subtype.val this
    let X := (HopfAlgebra.antipode k).lTensor H (comul (R := k) Λ)
    let P := hopfAvg p X
    have hPmul : ∀ h v, P (h * v) = h * P v := by
      intro h v
      simp only [P, X]
      rw [← hopfAvg_mul_right, integral_tensor_identity Λ hΛ, hopfAvg_mul_left]
    have hPW : ∀ w ∈ W, P w = counit (R := k) Λ • w := by
      intro w hw
      simp only [P, X]
      rw [hopfAvg_of_mem p W hp2 _ w hw, HopfAlgebra.mul_antipode_lTensor_comul_apply,
        Algebra.smul_def]
    let f : H →ₗ[H] W :=
      { toFun := fun v => ⟨(counit (R := k) Λ)⁻¹ • P v,
          W.smul_of_tower_mem _ (hopfAvg_mem p W hp1 X v)⟩
        map_add' := by intros; ext; simp [smul_add]
        map_smul' := by
          intro h v
          ext
          simp [hPmul] }
    refine ⟨LinearMap.ker f, LinearMap.isCompl_of_proj (fun x => ?_)⟩
    ext
    simp [f, hPW _ x.2, smul_smul, inv_mul_cancel₀ hε]

/-- In the group algebra k[G] of a finite group, Λ = Σ_g g is a left integral,
h Λ = ε(h) Λ for every h, and its counit is ε(Λ) = |G|. -/
theorem group_algebra_sum_is_left_integral_with_counit_card
    {k G : Type*} [Field k] [Group G] [Fintype G] :
    (∀ h : MonoidAlgebra k G,
      h * (∑ g : G, MonoidAlgebra.single g (1 : k)) =
        counit (R := k) h • (∑ g : G, MonoidAlgebra.single g (1 : k))) ∧
    counit (R := k) (∑ g : G, MonoidAlgebra.single g (1 : k)) = (Fintype.card G : k) := by
  constructor
  · intro h
    induction h using MonoidAlgebra.induction_linear with
    | zero => simp
    | add f g hf hg => rw [add_mul, hf, hg, map_add, add_smul]
    | single x a =>
      calc MonoidAlgebra.single x a * (∑ g : G, MonoidAlgebra.single g (1 : k))
          = ∑ g : G, MonoidAlgebra.single (x * g) a := by
            simp [Finset.mul_sum, MonoidAlgebra.single_mul_single]
        _ = ∑ g : G, MonoidAlgebra.single g a :=
            Fintype.sum_equiv (Equiv.mulLeft x) _ _ (fun _ => rfl)
        _ = counit (R := k) (MonoidAlgebra.single x a) •
              (∑ g : G, MonoidAlgebra.single g (1 : k)) := by
            simp [Finset.smul_sum, MonoidAlgebra.counit_single]
  · simp [map_sum]

/-- Classical Maschke and its converse, the case H = k[G] of the theorem: the group algebra of a
finite group over a field k is semisimple exactly when |G| is nonzero in k, that is, when the
characteristic of k does not divide |G|. -/
theorem group_algebra_isSemisimpleRing_iff_card_ne_zero
    {k G : Type*} [Field k] [Group G] [Fintype G] :
    IsSemisimpleRing (MonoidAlgebra k G) ↔ (Fintype.card G : k) ≠ 0 := by
  obtain ⟨h1, h2⟩ := group_algebra_sum_is_left_integral_with_counit_card (k := k) (G := G)
  constructor
  · intro hss
    have hΛ0 : (∑ g : G, MonoidAlgebra.single g (1 : k)) ≠ 0 := by
      intro h0
      have := congrArg (fun f => f.coeff 1) h0
      simp [MonoidAlgebra.coeff_sum, MonoidAlgebra.coeff_single] at this
    have := (isSemisimpleRing_iff_counit_left_integral_ne_zero _ hΛ0 h1).mp hss
    rwa [h2] at this
  · intro h
    have : NeZero (Nat.card G : k) := ⟨by simpa [Nat.card_eq_fintype_card] using h⟩
    infer_instance

-- The triangle's group S_3 has six symmetries, so ε(Λ) = 6.
example : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by decide
-- 6 mod 2, 3, 5, 7 is 0, 0, 1, 6: k[S_3] fails mod 2 and 3, splits mod 5 and 7.
example : (6 : ZMod 2) = 0 := by decide
example : (6 : ZMod 3) = 0 := by decide
example : (6 : ZMod 5) = 1 := by decide
example : (6 : ZMod 7) = 6 := by decide
-- The idempotent mod 7: 6 × 6 = 36 is 1 mod 7, so e = 6 Λ.
example : (6 * 6 : ZMod 7) = 1 := by decide
-- Nichols-Zoeller in H_4: span(1, g) has dimension 2, which divides 4; span(1, x, gx) has
-- dimension 3, which does not, and 4 mod 3 = 1.
example : 2 ∣ 4 ∧ ¬ 3 ∣ 4 ∧ 4 % 3 = 1 := by decide
-- Comodules on the plane: over F_2, 8 idempotent 2 by 2 matrices (gradings) and 4 with A A = 1
-- (actions of Z/2); over F_3, 14 of each.
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 2) => A * A = A).card = 8 := by
  decide
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 2) => A * A = 1).card = 4 := by
  decide
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => A * A = A).card = 14 := by
  decide
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => A * A = 1).card = 14 := by
  decide

#print axioms isSemisimpleRing_iff_counit_left_integral_ne_zero
#print axioms group_algebra_sum_is_left_integral_with_counit_card
#print axioms group_algebra_isSemisimpleRing_iff_card_ne_zero
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'hopfAvg' depends on axioms: [propext, Quot.sound]
'hopfAvg_tmul' depends on axioms: [propext, Quot.sound]
'hopfAvg_mul_right' depends on axioms: [propext, Quot.sound]
'hopfAvg_mul_left' depends on axioms: [propext, Quot.sound]
'hopfAvg_mem' depends on axioms: [propext, Quot.sound]
'hopfAvg_of_mem' depends on axioms: [propext, Quot.sound]
'lTensor_antipode_tmul_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'sandwich' depends on axioms: [propext, Quot.sound]
'sandwich_tmul' depends on axioms: [propext, Quot.sound]
'integral_tensor_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'isSemisimpleRing_iff_counit_left_integral_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'group_algebra_sum_is_left_integral_with_counit_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'group_algebra_isSemisimpleRing_iff_card_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Use the product rule for x.** Change `DELTA`'s entry for x to `[(2, 0), (0, 2)]`. Guess: does $`V \otimes V`$ stay a module? No, and the assert on `is_module(VV)` stops the run.
> - **Drop the sign in $`H_4`$.** Replace `(-1) ** (b * c)` by `1`, so that $`xg = gx`$. Guess: is $`x + gx`$ still an integral? Yes, but the antipode axiom now fails at gx (the sum prints `2 gx`), V stops being a module, and an assert stops the run.
> - **A prime that does not divide 6.** Change `for p in (2, 3, 5, 7)` to `(2, 3, 5, 7, 11)`. Guess: does $`k[S_3]`$ split mod 11? Yes: the counit prints 6, and $`e = 2\Lambda`$, since 6 × 2 = 12 is 1 mod 11.
> - **Count comodules mod 5.** Change `for p in (2, 3)` to `(2, 3, 5)`. Guess: do the two counts agree mod 5, as mod 3? Yes, 32 each, since 2 is invertible; the search takes a few seconds.

---

## The usual mistake

> [!warning]
> **Swapping the group side and the function side.** Comodules over the group algebra $`k[G]`$ are G-graded spaces. Comodules over the functions $`k^G = \mathcal{O}(G)`$ are representations of G. Mod 2 the code counts 8 gradings but only 4 actions of $`\mathbb{Z}/2`$ on the plane, so the two are not the same thing.
>
> - **Tensoring by acting on each factor alike.** That works for $`k[G]`$, where $`\Delta(g) = g \otimes g`$. On $`H_4`$ the product rule makes $`x^2`$ act with entry 2 instead of 0.
> - **Dualising without the antipode.** The transpose of an action is not an action; the code prints "no".
> - **Reading $`\varepsilon(\Lambda) = 0`$ as "no integral".** $`H_4`$ has the integral $`x + gx`$; its counit is 0, and that is the obstruction.
> - **Using a subalgebra for Nichols-Zoeller.** span(1, x, gx) is closed under products and has dimension 3, which does not divide 4.

---

## Where you meet it in real life

- **Modular representation theory.** Representations of a finite group over $`\mathbb{F}_p`$ split exactly when p does not divide the group's size. Here this is the case $`H = k[G]`$, $`\varepsilon(\Lambda) = \lvert G\rvert`$.
- **Adding angular momentum.** Physicists combine two spins by adding their angular momenta, each acting on its own factor: the primitive coproduct $`x \otimes 1 + 1 \otimes x`$ of a Lie algebra, treated in [Universal enveloping algebras](08-universal-enveloping-algebras-and-primitive-elements.md).
- **Quantum error correction.** In Kitaev's quantum double models, such as the toric code, each vertex check is the group's integral divided by its size. It projects onto states that every local symmetry leaves alone.
- **Knot and 3-manifold invariants.** Quantum groups give modules with tensor products, duals and a braiding. Those three operations are what the invariants are built from.

> **Say it back**
> A Hopf algebra's coproduct lets two modules combine into one, its antipode turns a module into its dual, and its counit gives the trivial module. A comodule is the mirror image: over functions on a group it is a representation, over the group algebra a grading. An integral is an element that every h multiplies by its counit, the analogue of "the sum of all group elements". A finite-dimensional Hopf algebra splits every module exactly when the integral's counit is not zero, and then averaging with the integral builds the splitting. The triangle's algebra passes over the rationals but fails mod 2 and mod 3; Sweedler's $`H_4`$ fails everywhere.

---

## What this builds on

- [Hopf algebras](07-hopf-algebras-from-groups.md): the coproduct, counit and antipode, Sweedler's notation, and $`H_4`$.
- [Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md): what "semisimple" means, and why a nonzero ideal with square 0 rules it out.
- [Linear algebraic groups](../11-Algebraic%20Groups/01-linear-algebraic-groups.md): affine groups and their embedding in $`\mathrm{GL}_n`$, which comodules over $`\mathcal{O}(G)`$ explain.
- [Group schemes](../11-Algebraic%20Groups/02-group-schemes-and-the-functor-of-points.md): the coordinate ring with its three structure maps, the commutative case of a Hopf algebra.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): classical Maschke by averaging, which Step 6 generalises.
- [Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md): functionals and the transpose.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): the space $`V \otimes W`$ and the matrix $`A \otimes B`$.

## Where this goes next

- [The quantum plane](10-quantum-plane-and-q-binomial-coefficients.md), the next card: a plane whose coordinates do not commute, and the quantum matrices that coact on it, a comodule in action.
- [The quantum group U_q(sl_2)](11-quantum-group-uq-sl2.md): a deformed Hopf algebra whose tensor products of modules mirror those of $`\mathfrak{sl}_2`$.
- [Quasitriangular Hopf algebras](12-quasitriangular-hopf-algebras-and-the-drinfeld-double.md): when $`V \otimes W`$ and $`W \otimes V`$ are isomorphic modules, and the Drinfeld double that makes it so.

The tensor products here depend on order: $`V \otimes W`$ and $`W \otimes V`$ need not be the same module, so which Hopf algebras make them isomorphic, in a way compatible with three factors?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Montgomery, [*Hopf Algebras and Their Actions on Rings*](https://doi.org/10.1090/cbms/082), CBMS Regional Conference Series in Mathematics 82, American Mathematical Society, 1993: modules, comodules, integrals and Maschke's theorem for Hopf algebras, in chapters 1 to 3.
- Larson and Sweedler, [An associative orthogonal bilinear form for Hopf algebras](https://doi.org/10.2307/2373270), *American Journal of Mathematics* 91 (1969) 75–94: existence and uniqueness of integrals, and semisimplicity by the counit of the integral.
- Nichols and Zoeller, [A Hopf algebra freeness theorem](https://doi.org/10.2307/2374514), *American Journal of Mathematics* 111 (1989) 381–385: freeness over a Hopf subalgebra, so its dimension divides.
- Larson and Radford, [Semisimple cosemisimple Hopf algebras](https://doi.org/10.2307/2374545), *American Journal of Mathematics* 110 (1988) 187–195: the antipode squares to the identity in characteristic 0.
