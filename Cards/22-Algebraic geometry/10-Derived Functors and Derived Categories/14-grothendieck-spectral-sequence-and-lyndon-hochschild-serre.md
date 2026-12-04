# The Grothendieck spectral sequence: derived functors of a composite, with the Lyndon-Hochschild-Serre sequence for a normal subgroup as the main case

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → The Grothendieck spectral sequence

---

## General Overview

Label the corners of a triangle 0, 1 and 2. The triangle has six symmetries: three rotations (including doing nothing) and three flips, each flip swapping two corners. Together they form the group $`S_3`$. The rotations alone form a smaller group with 3 members, the cyclic group $`\mathbb{Z}/3`$.

The question is the cohomology of $`S_3`$ modulo 3: the groups $`H^n(S_3, \mathbb{F}_3)`$, where $`\mathbb{F}_3`$ is the field {0, 1, 2} with arithmetic mod 3 and every symmetry acts on it as the identity. [Group cohomology](11-group-cohomology-and-the-bar-resolution.md) defines these groups by the bar resolution. In degree 1 they count the homomorphisms from $`S_3`$ to $`\mathbb{F}_3`$; in degree 2 they classify group extensions. Done directly, degree 4 already means functions on $`6^4 = 1296`$ quadruples of symmetries.

There is a shorter way. The rotations' answer is known: $`H^q(\mathbb{Z}/3, \mathbb{F}_3)`$ is one copy of $`\mathbb{F}_3`$ in every degree q. A flip acts on each copy by +1 or by −1, and because 2 is invertible mod 3, only the part it fixes survives. The flip fixes degrees 0, 3, 4, 7, 8, … and negates degrees 1, 2, 5, 6, … That is the answer.

The tool is the **Grothendieck spectral sequence**. Fixing under all of $`S_3`$ happens in two stages: fix under the rotations, then under the flip. The derived functors of such a composite are assembled from those of its two stages, on a grid of pages.

**If $`F_1`$ sends injective objects to objects $`F_2`$ cannot see, the derived functors of the composite $`F_2 \circ F_1`$ are assembled on a grid whose page 2 is $`R^pF_2(R^qF_1(A))`$; for a normal subgroup N of G this reads $`H^p(G/N, H^q(N, M)) \Rightarrow H^{p+q}(G, M)`$.**

**What kind of fact this is:** a theorem (Grothendieck, 1957), proved on this card in Why it works from [The spectral sequence of a double complex](08-spectral-sequence-of-a-double-complex.md). The Lyndon-Hochschild-Serre sequence is a corollary, also proved here. The Leray sequence for sheaves is stated with a source. The $`S_3`$ answer is computed by hand and checked by code two independent ways.

### The picture: invariants in two stages

```mermaid
flowchart LR
    A["S3-modules<br/>M = F3"] -->|"F1: fix under the rotations<br/>M ↦ M^N"| B["Z/2-modules<br/>V = F3"]
    B -->|"F2: fix under the flip<br/>V ↦ V^Q"| C["abelian groups<br/>F3"]
    A -.->|"the composite F2 ∘ F1: fix under all of S3<br/>its derived functors are H^n(S3, F3)"| C
```

Each solid arrow can turn an onto map into one that is not onto, and so can the dotted composite. Derived functors measure that loss. The spectral sequence says how the losses of the two stages combine into the loss of the composite.

---

## The formula

Carried over, each in one line:

- An **abelian category** is a setting with kernels, cokernels and exact sequences, like modules over a ring ([Abelian categories](01-abelian-categories.md)). A **functor** sends objects to objects and maps to maps, keeping composition.
- An **injective** object I is one into which every map from a subobject extends to the whole object. An **injective resolution** of A is an exact sequence $`0 \to A \to I^0 \to I^1 \to \cdots`$ of injectives ([Injective envelopes](03-injective-envelopes-and-enough-injectives.md)).
- A **left exact** functor F keeps the start of every short exact sequence. Its **right derived functors** $`R^qF`$ apply F to an injective resolution and take cohomology ([Derived functors](06-derived-functors-and-delta-functors.md)). An object is **F-acyclic** when every $`R^qF`$ with $`q \ge 1`$ sends it to 0.
- $`H^n(G, M)`$ is $`R^n`$ of taking the fixed members $`M^G`$ of a G-module M ([Group cohomology](11-group-cohomology-and-the-bar-resolution.md)).
- A **spectral sequence** is a list of pages, each a grid with a map on it, each the cohomology of the one before ([The spectral sequence of a double complex](08-spectral-sequence-of-a-double-complex.md)).

That card works in homology; here the maps point the other way. Page r has an entry $`E_r^{p,q}`$ at column p, row q, and a map

```math
d_r : E_r^{p,q} \to E_r^{p+r,\; q-r+1}, \qquad E_{r+1}^{p,q} = \frac{\ker(d_r \text{ out of } (p,q))}{\mathrm{im}(d_r \text{ into } (p,q))}
```

**Read it aloud:** the page-r map moves r columns right and r − 1 rows down, raising the total degree p + q by one; the next page keeps what it sends to zero, modulo what it hits.

The Grothendieck spectral sequence. Let $`F_1 : \mathcal{A} \to \mathcal{B}`$ and $`F_2 : \mathcal{B} \to \mathcal{C}`$ be left exact additive functors (functors that respect addition of maps) between abelian categories, where $`\mathcal{A}`$ and $`\mathcal{B}`$ have enough injectives and $`F_1`$ sends every injective to an $`F_2`$-acyclic object. Then for every A in $`\mathcal{A}`$:

```math
E_2^{p,q} = R^pF_2\big(R^qF_1(A)\big) \;\Longrightarrow\; R^{p+q}(F_2 F_1)(A)
```

**Read it aloud:** page 2 holds, at column p and row q, the p-th derived functor of the second stage applied to the q-th derived functor of the first stage; the double arrow says the pages converge to the derived functors of the composite.

**Converge** means the pages stop changing, and the entries of the last page $`E_\infty`$ on diagonal n are the **layers** of $`R^n(F_2F_1)(A)`$: the successive quotients of a chain of subobjects. Over a field, dimensions add along the diagonal.

The main case. Let G be a group, N a **normal subgroup** (one with $`gNg^{-1} = N`$ for every g in G), and $`Q = G/N`$ the quotient group. Fixing under G is fixing under N, then under Q: $`M^G = (M^N)^Q`$. That gives the **Lyndon-Hochschild-Serre spectral sequence**:

```math
E_2^{p,q} = H^p\big(Q,\, H^q(N, M)\big) \;\Longrightarrow\; H^{p+q}(G, M)
```

**Read it aloud:** page 2 is the cohomology of the quotient with coefficients in the cohomology of the normal subgroup, and it converges to the cohomology of the whole group.

Here Q acts on $`H^q(N, M)`$ by conjugation: each g in G maps N to itself by $`n \mapsto gng^{-1}`$ and acts on M. Members of N act trivially, so the action passes to Q.

The bottom-left corner always gives an exact sequence of five terms, the **inflation-restriction sequence**:

```math
0 \to H^1(Q, M^N) \to H^1(G, M) \to H^1(N, M)^Q \to H^2(Q, M^N) \to H^2(G, M)
```

**Read it aloud:** quotient classes inflate to group classes, which restrict to Q-fixed subgroup classes; what fails to extend lands in degree 2 of the quotient.

For $`S_3`$, $`N = \mathbb{Z}/3`$ and $`Q = \mathbb{Z}/2`$. With $`\mathbb{F}_3`$ coefficients only column 0 of page 2 is nonzero, so:

```math
H^n(S_3, \mathbb{F}_3) \cong H^n(\mathbb{Z}/3, \mathbb{F}_3)^{\mathbb{Z}/2} = \begin{cases} \mathbb{F}_3 & n \equiv 0, 3 \pmod 4 \\ 0 & n \equiv 1, 2 \pmod 4 \end{cases}
```

**Read it aloud:** the cohomology of $`S_3`$ mod 3 is the part of the rotations' cohomology that the flip fixes: one $`\mathbb{F}_3`$ when n leaves remainder 0 or 3 on division by 4, else nothing.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{A}`$, $`\mathcal{B}`$, $`\mathcal{C}`$ | three abelian categories | $`S_3`$-modules, $`\mathbb{Z}/2`$-modules, abelian groups | — |
| $`F_1`$, $`F_2`$; V | the left exact functors applied first and second; a Q-module, input to $`F_2`$ | $`M \mapsto M^N`$; $`V \mapsto V^Q`$, with $`V = \mathbb{F}_3`$ | — |
| $`A`$; $`I^\bullet`$, $`J^{p,q}`$; $`Z^p`$, $`B^p`$, $`H^p`$ | the object whose composite derived functors are wanted; its injective resolution; the Cartan-Eilenberg grid; cycles, boundaries and cohomology of one row | $`\mathbb{F}_3`$ with trivial action | — |
| $`R^q`$ | q-th right derived functor | $`R^qF_1 = H^q(\mathbb{Z}/3, -)`$ | — |
| $`E_r^{p,q}`$, $`d_r`$ | entry at column p, row q of page r; the page-r map | $`E_2^{0,3} = \mathbb{F}_3`$; every $`d_r`$ is 0 | a bigger page, more room for $`d_r`$ |
| $`E_\infty`$, $`\Rightarrow`$ | the last page; "converges to" | one $`\mathbb{F}_3`$ on diagonals 0, 3, 4, 7, 8 | — |
| $`p`$, $`q`$, $`n`$ | column, row and total degree $`n = p + q`$ | n = 0 to 8 in the check | — |
| $`G`$, $`N`$, $`Q`$ | a group, a normal subgroup, the quotient $`G/N`$ | $`S_3`$, the rotations $`\mathbb{Z}/3`$, $`\mathbb{Z}/2`$ | — |
| $`M`$, $`M^N`$; $`\varphi`$ | the coefficients; the members N fixes; a G-map into M from a Q-module | $`\mathbb{F}_3`$; all of it | — |
| $`H^n(G, M)`$ | group cohomology, the derived functors of $`M \mapsto M^G`$ | $`H^3(S_3, \mathbb{F}_3) = \mathbb{F}_3`$ | — |
| $`t`$, $`s`$, $`c_q`$, $`\lambda_q`$ | a rotation; a flip; the flip's lift to degree q of the resolution; the number by which the flip acts on $`H^q(\mathbb{Z}/3, \mathbb{F}_3)`$ | $`t`$: 0→1→2→0; $`s`$ swaps 0 and 1; $`\lambda_q`$ = 1, −1, −1, 1, 1, … | period 4 in q |
| $`f`$, $`X`$, $`Y`$, $`\mathcal{F}`$, $`f_*`$, $`\Gamma`$ | for Leray: a map of spaces, a sheaf on X, its pushforward to Y, global sections | not used for $`S_3`$ | — |

### When it holds

- **$`F_1`$ sends injectives to $`F_2`$-acyclic objects.** Over $`\mathbb{Z}`$, let $`F_1 = F_2 = \mathrm{Hom}(\mathbb{Z}/2, -)`$, the members killed by 2. The injective $`\mathbb{Q}/\mathbb{Z}`$ goes to $`\mathbb{Z}/2`$, whose $`R^1F_2`$ has order 2, not 0. On $`A = \mathbb{Z}/4`$, page 2 has orders 2, 4, 2 on diagonals 0, 1, 2, with no room for maps; the composite has 2, 2, 1.
- **$`\mathcal{A}`$ and $`\mathcal{B}`$ have enough injectives.** Without them there is no grid. Modules and sheaves have them; finite abelian groups do not.
- **N is normal, for Lyndon-Hochschild-Serre.** In $`S_3`$, $`\{e, (0\ 1)\}`$ is not: a rotation conjugates the flip of 0 and 1 into the flip of 1 and 2. Its cosets have no group law; pretending they form $`\mathbb{Z}/3`$ gives $`\mathbb{F}_3`$ in every degree.
- **Page 2 is the answer only when every later map is 0.** For $`\mathbb{Z}/4`$ over $`\mathbb{Z}/2`$ mod 2, page 2 has dimension 3 on diagonal 2; $`H^2(\mathbb{Z}/4, \mathbb{F}_2)`$ has dimension 1. The map $`d_2`$ cancels the rest.
- **$`E_\infty`$ gives layers, not the group.** Over $`\mathbb{Z}`$, layers $`\mathbb{Z}/2`$ and $`\mathbb{Z}/2`$ can build $`\mathbb{Z}/4`$ or $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$. Over a field, or with one entry per diagonal as for $`S_3`$, nothing is lost.

---

## Why it works

### Step 0: resolve twice, then read the grid two ways

The two-stage answer needs a resolution of A for $`F_1`$, then resolutions of the results for $`F_2`$. Resolving a resolution gives a grid, a double complex, with two spectral sequences (columns first, rows first) converging to the same total cohomology ([The spectral sequence of a double complex](08-spectral-sequence-of-a-double-complex.md)). One reading gives the composite; the other gives the two-stage page.

### Step 1: build the grid

Take an injective resolution $`0 \to A \to I^0 \to I^1 \to \cdots`$ in $`\mathcal{A}`$. Apply $`F_1`$ to get a complex $`F_1(I^\bullet)`$ in $`\mathcal{B}`$. Its cohomology is, by definition, $`R^qF_1(A)`$.

Now resolve that whole complex by a **Cartan-Eilenberg resolution**: a grid $`J^{p,q}`$ of injectives whose column p resolves $`F_1(I^p)`$, and whose row cycles, boundaries and cohomology also resolve those of $`F_1(I^\bullet)`$ by injectives. The horseshoe lemma, which builds a resolution of the middle of a short exact sequence from resolutions of its two ends, used twice, builds it (Weibel, section 5.7). Apply $`F_2`$ to every entry.

### Step 2: columns first gives the composite

Down column p, $`F_2(J^{p,\bullet})`$ computes $`R^qF_2(F_1(I^p))`$. The object $`F_1(I^p)`$ is $`F_2`$-acyclic by hypothesis, so this is 0 for $`q \ge 1`$ and $`F_2F_1(I^p)`$ for q = 0.

So page 1 is a single row, the complex $`F_2F_1(I^\bullet)`$, whose cohomology is $`R^n(F_2F_1)(A)`$ by definition. A single row leaves no room for later maps, so this is the total cohomology of the grid.

### Step 3: rows first gives the two-stage page

Along each row the Cartan-Eilenberg pieces split, so applying $`F_2`$ commutes with taking row cohomology. At column p, the row cohomology of the successive rows is $`F_2`$ of an injective resolution of $`R^pF_1(A)`$. Its cohomology down the column is $`R^qF_2(R^pF_1(A))`$. Swapping the names p and q gives page 2 of the second reading, in the stated form. Both readings converge to the same total cohomology, found in Step 2. This proves the theorem.

<details>
<summary>Detailed proof: why applying F2 commutes with row cohomology</summary>

Fix a row index and write $`J^\bullet`$ for that row, with cycles $`Z^p`$, boundaries $`B^p`$ and cohomology $`H^p`$. There are two short exact sequences at each spot:

$`\displaystyle 0 \to Z^p \to J^p \to B^{p+1} \to 0, \qquad 0 \to B^p \to Z^p \to H^p \to 0`$

In a Cartan-Eilenberg resolution, $`Z^p`$, $`B^p`$ and $`H^p`$ are all injective. A short exact sequence that starts with an injective splits: the injective is a direct summand of the middle. So both sequences split.

An additive functor keeps split sequences split, hence exact. Apply $`F_2`$ to both sequences. The first shows that the cycles of $`F_2(J^\bullet)`$ are $`F_2(Z^p)`$ and its boundaries are $`F_2(B^p)`$. The second then shows that its cohomology is $`F_2(H^p)`$.

</details>

### Step 4: the normal subgroup case

Set $`F_1(M) = M^N`$, from G-modules to Q-modules, and $`F_2(V) = V^Q`$, from Q-modules to abelian groups. Then $`F_2F_1(M) = M^G`$. Both are left exact. Two things need checking.

First, $`F_1`$ sends injective G-modules to injective Q-modules, which are $`F_2`$-acyclic. The reason is an **adjunction**: two functors are adjoint when maps out of one match maps into the other, one for one. Here G-maps into M from a Q-module match Q-maps into $`M^N`$. Viewing a Q-module as a G-module (**inflation**) is exact, which makes $`M^N`$ injective whenever M is.

Second, the derived functors of $`F_1`$ are $`H^q(N, M)`$: an injective G-module is injective over N, because the group ring of G is free over that of N, one basis vector per coset.

<details>
<summary>Detailed proof: the adjunction behind Step 4</summary>

Let V be a Q-module, viewed as a G-module through $`G \to Q`$. Then N acts on V as the identity. For a G-map $`\phi : V \to M`$ and n in N, $`n \cdot \phi(v) = \phi(n \cdot v) = \phi(v)`$. So $`\phi`$ lands in $`M^N`$, and

$`\displaystyle \mathrm{Hom}_G(V, M) = \mathrm{Hom}_Q(V, M^N)`$

If M is injective, the left side turns short exact sequences of Q-modules into short exact sequences, since inflation keeps them exact and $`\mathrm{Hom}_G(-, M)`$ does too. So $`\mathrm{Hom}_Q(-, M^N)`$ is exact, which is what injective means for $`M^N`$.

For restriction to N: its partner on the other side is induction, $`V \mapsto \mathbb{Z}[G] \otimes_{\mathbb{Z}[N]} V`$, which is exact because $`\mathbb{Z}[G]`$ is free over $`\mathbb{Z}[N]`$. The same argument then makes an injective G-module injective over N.

</details>

### Step 5: the five-term sequence

In the bottom-left corner of the page, few maps can act. Nothing enters or leaves $`E_2^{1,0}`$, so it survives as the bottom layer of $`H^1(G, M)`$. The only map touching $`E_2^{0,1}`$ is $`d_2 : E_2^{0,1} \to E_2^{2,0}`$. Its kernel is the top layer of $`H^1(G, M)`$, and its cokernel is the bottom layer of $`H^2(G, M)`$. Writing that out gives the five-term sequence, with $`E_2^{1,0} = H^1(Q, M^N)`$, $`E_2^{0,1} = H^1(N, M)^Q`$ and $`E_2^{2,0} = H^2(Q, M^N)`$.

For $`S_3`$ mod 3 all five terms are 0, so $`H^1(S_3, \mathbb{F}_3) = 0`$. For $`\mathbb{Z}/4`$ over $`\mathbb{Z}/2`$ mod 2, all five have dimension 1, and exactness forces $`d_2`$ to be an isomorphism: the map that cancels the extra classes. This $`d_2`$ is the **transgression**: it sends the generator of $`H^1(N, \mathbb{F}_2)`$ to the class of the extension $`\mathbb{Z}/4`$ in $`H^2(Q, \mathbb{F}_2)`$ ([Group extensions](12-group-extensions-and-second-cohomology.md)).

### Step 6: the S3 page by hand

Write t for the rotation 0→1→2→0 and s for the flip that swaps 0 and 1. Then $`s t s^{-1} = t^2`$: the flip turns a rotation backwards. That is how Q acts on N.

**The rows.** $`\mathbb{Z}/3`$ has a resolution that repeats with period 2, with maps alternating between "times $`t - 1`$" and "times $`1 + t + t^2`$" ([Group cohomology](11-group-cohomology-and-the-bar-resolution.md)). Into $`\mathbb{F}_3`$ with trivial action these become times 0 and times 3, and 3 = 0 mod 3. Every map is 0, so $`H^q(\mathbb{Z}/3, \mathbb{F}_3) = \mathbb{F}_3`$ for every q.

**The flip's number $`\lambda_q`$.** Lift the swap $`t \mapsto t^2`$ to the resolution: in degree q, multiply by some $`c_q`$ in the group ring, chosen so each square commutes. The flip then acts on $`H^q`$ by $`\lambda_q`$, the sum of the coefficients of $`c_q`$, mod 3. The first five lifts are:

| q | map into degree q | lift $`c_q`$ | check | $`\lambda_q`$ mod 3 |
| --- | --- | --- | --- | --- |
| 0 | — | 1 | — | 1 |
| 1 | $`t - 1`$ | $`1 + t`$ | $`(t-1)(1+t) = t^2 - 1`$ | 2, that is −1 |
| 2 | $`1 + t + t^2`$ | 2 | $`(1+t+t^2)(1+t) = 2(1+t+t^2)`$ | 2, that is −1 |
| 3 | $`t - 1`$ | $`2 + 2t`$ | $`(t-1)(2+2t) = 2(t^2 - 1)`$ | 4, that is 1 |
| 4 | $`1 + t + t^2`$ | 1 | $`(1+t+t^2)(2+2t) = 4(1+t+t^2)`$ | 1 |

At q = 4 the lift is back to 1, so the pattern repeats with period 4. Equivalently, the flip negates both the degree-1 and the degree-2 generator, and products of them carry the signs.

**The columns.** $`H^p(\mathbb{Z}/2, V) = 0`$ for $`p \ge 1`$ and any V over $`\mathbb{F}_3`$. The resolution of $`\mathbb{Z}/2`$ alternates "times $`s - 1`$" and "times $`s + 1`$". Where s acts by +1 the second is times 2; where s acts by −1 the first is times −2. Both are invertible mod 3, so every gap closes.

**The collapse.** Page 2 is zero outside column 0, and column 0 holds the fixed part $`H^q(\mathbb{Z}/3, \mathbb{F}_3)^{\mathbb{Z}/2}`$. Every $`d_r`$ with $`r \ge 2`$ lands in column r, which is empty. So $`E_\infty = E_2`$, each diagonal has one entry at most, and $`H^n(S_3, \mathbb{F}_3)`$ is that entry.

### Step 7: Leray, the sheaf case

For a continuous map $`f : X \to Y`$ and a sheaf $`\mathcal{F}`$ on X, global sections on X are global sections on Y of the pushforward: $`\Gamma(X, \mathcal{F}) = \Gamma(Y, f_*\mathcal{F})`$. The pushforward sends injective sheaves to flasque ones (sections extend from any open set to a larger one), which have no higher cohomology. So the hypothesis holds, and the theorem becomes the **Leray spectral sequence**:

```math
E_2^{p,q} = H^p\big(Y,\, R^qf_*\mathcal{F}\big) \;\Longrightarrow\; H^{p+q}(X, \mathcal{F})
```

The higher pushforwards $`R^qf_*\mathcal{F}`$ record cohomology along the fibres of f. It partly answers the question [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md) leaves open, how cohomology behaves along a map: if $`R^qf_*\mathcal{F} = 0`$ for $`q \ge 1`$, then $`H^n(X, \mathcal{F}) = H^n(Y, f_*\mathcal{F})`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the groups | $`S_3`$ has 6 members; rotations $`N = \mathbb{Z}/3`$; $`Q = S_3/N`$ | 6, 3, 2 |
| the rows | resolution maps become times 0 and times 3 = 0 mod 3 | $`H^q(\mathbb{Z}/3, \mathbb{F}_3) = \mathbb{F}_3`$, q = 0 to 8 |
| the flip on row q | sums of the lifts $`c_q`$, mod 3 | 1, −1, −1, 1, 1, −1, −1, 1, 1 |
| the fixed part | +1 keeps the copy, −1 keeps only 0 | dimensions 1, 0, 0, 1, 1, 0, 0, 1, 1 |
| columns 1 and up | 2 is invertible mod 3 | all 0 |
| page 2 | column 0 only | no $`d_r`$ can act |
| five-term sequence | $`0 \to 0 \to H^1 \to 0`$ | $`H^1(S_3, \mathbb{F}_3) = 0`$ |
| answer, n = 0 to 8 | read each diagonal | **dimensions 1, 0, 0, 1, 1, 0, 0, 1, 1** |

So $`H^n(S_3, \mathbb{F}_3)`$ is one $`\mathbb{F}_3`$ exactly when n leaves remainder 0 or 3 on division by 4; in degree 1, the only homomorphism $`S_3 \to \mathbb{F}_3`$ is zero.

The page, rows q = 8 down to 0, columns p = 0 to 4, as dimensions over $`\mathbb{F}_3`$:

| q | p = 0 | p = 1 | p = 2 | p = 3 | p = 4 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 8 | 1 | 0 | 0 | 0 | 0 |
| 7 | 1 | 0 | 0 | 0 | 0 |
| 6 | 0 | 0 | 0 | 0 | 0 |
| 5 | 0 | 0 | 0 | 0 | 0 |
| 4 | 1 | 0 | 0 | 0 | 0 |
| 3 | 1 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 | 0 | 0 |

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Ignore the flip's action on $`H^q(\mathbb{Z}/3, \mathbb{F}_3)`$ | $`\mathbb{F}_3`$ in every degree, so $`H^1 = \mathbb{F}_3`$ | that is $`\mathbb{Z}/6`$, where the flip commutes with t |
| Guess the flip acts by $`(-1)^q`$ | dimensions 1, 0, 1, 0, 1, …, so $`H^2 = \mathbb{F}_3`$ | the degree-2 class is also negated; the true sign has period 4 |
| Read page 2 as the answer for $`\mathbb{Z}/4`$ over $`\mathbb{Z}/2`$, mod 2 | dimensions 1, 2, 3, 4, …, 9 | $`d_2`$ cancels pairs; the truth is 1 in every degree |
| Use the subgroup $`\{e, (0\ 1)\}`$, which is not normal | dimensions 1 in every degree | its cosets have no group law |

The code prints all four, and the Hom example of When it holds.

---

## Code, from first principles, and it actually runs

The code reaches $`H^n(S_3, \mathbb{F}_3)`$, n = 0 to 8, by two roads that share no step. Road 1 builds page 2: it finds each lift $`c_q`$ by searching all 27 members of $`\mathbb{F}_3[\mathbb{Z}/3]`$, reads off $`\lambda_q`$, and takes $`\mathbb{Z}/2`$ cohomology of each row. Road 2 never mentions the subgroup: it builds a free resolution of $`\mathbb{F}_3`$ over the group algebra $`\mathbb{F}_3[S_3]`$ by row reduction mod 3. A third road checks degree 1 by counting homomorphisms $`S_3 \to \mathbb{F}_3`$ among all 729 maps.

### Python

```python
# The Grothendieck spectral sequence -- the check behind the card.  Standard
# library only.  It finds dim H^n(S3, F3) for n = 0..8 by two roads that share
# no step: road 1 reads the Lyndon-Hochschild-Serre page E2 = H^p(Z/2, H^q(Z/3, F3));
# road 2 builds a free resolution of F3 over the group algebra F3[S3] by linear algebra.
TOP = 8

def reduce(rows, ncols, p):              # row reduction mod p: (reduced rows, pivot columns)
    rows, piv = [r[:] for r in rows], []
    for c in range(ncols):
        k = next((i for i in range(len(piv), len(rows)) if rows[i][c] % p), None)
        if k is None:
            continue
        r = len(piv)
        rows[r], rows[k] = rows[k], rows[r]
        inv = pow(rows[r][c], p - 2, p)
        rows[r] = [x * inv % p for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] % p:
                f = rows[i][c]
                rows[i] = [(x - f * y) % p for x, y in zip(rows[i], rows[r])]
        piv.append(c)
    return rows[:len(piv)], piv

def nullspace(rows, ncols, p):           # a basis of {x : every row . x = 0} mod p
    red, piv = reduce(rows, ncols, p)
    out = []
    for f in [c for c in range(ncols) if c not in piv]:
        v = [0] * ncols
        v[f] = 1
        for row, c in zip(red, piv):
            v[c] = -row[f] % p
        out.append(v)
    return out

def act(g, v, mul):                      # group element g times a vector of the free module A^r
    m, out = len(mul), [0] * len(v)
    for b in range(0, len(v), m):
        for h in range(m):
            out[b + mul[g][h]] = v[b + h]
    return out

def resolve(mul, p):                     # road 2: dims of H^n(G, F_p) from a free resolution
    m, r = len(mul), 1
    kernel = nullspace([[1] * m], m, p)  # kernel of the augmentation A -> F_p
    ranks, drank = [1], []
    for n in range(TOP + 1):
        gens, span = [], []
        for v in kernel:                 # pick A-module generators of the kernel, greedily
            red = reduce(span + [act(g, v, mul) for g in range(m)], m * r, p)[0]
            if len(red) > len(span):
                gens, span = gens + [v], red
        cob = [[sum(g[i * m:(i + 1) * m]) % p for i in range(r)] for g in gens]
        drank.append(len(reduce(cob, r, p)[1]))  # rank of Hom(P_n, F_p) -> Hom(P_n+1, F_p)
        if n < TOP:
            cols = [act(h, g, mul) for g in gens for h in range(m)]
            kernel = nullspace([list(x) for x in zip(*cols)], len(cols), p)
        r = len(gens)
        ranks.append(r)
    dims = [ranks[n] - drank[n] - (drank[n - 1] if n else 0) for n in range(TOP + 1)]
    return dims, ranks

def cyclic(n):
    return [[(a + b) % n for b in range(n)] for a in range(n)]

PERMS = [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]
S3 = [[PERMS.index(tuple(a[b[i]] for i in range(3))) for b in PERMS] for a in PERMS]

def lhs(n, k, p):                        # road 1: E2[q][a] = dim H^a(Z/2, H^q(Z/n, F_p))
    times = lambda x, y: [sum(x[i] * y[(j - i) % n] for i in range(n)) % p for j in range(n)]
    phi = lambda x: [sum(x[i] for i in range(n) if i * k % n == j) % p for j in range(n)]
    d = lambda q: [p - 1, 1] + [0] * (n - 2) if q % 2 else [1] * n   # t - 1, or 1 + t + ...
    every = [[c // p ** i % p for i in range(n)] for c in range(p ** n)]
    f, eps = [1] + [0] * (n - 1), [1]
    lifts = [f]
    for q in range(1, TOP + 1):          # lift the swap t -> t^k to the periodic resolution
        target = times(phi(d(q)), f)
        f = next(x for x in every if times(d(q), x) == target)
        eps.append(sum(f) % p)           # the swap acts on H^q(Z/n, F_p) by this number
        lifts.append(f)
    cob = [0 if q % 2 == 0 else n % p for q in range(TOP + 1)]   # Z/n cochain maps on F_p
    dimn = [1 - (cob[q] != 0) - (q > 0 and cob[q - 1] != 0) for q in range(TOP + 1)]
    def z2(lam, a):                      # dim H^a(Z/2, F_p) with the generator acting by lam
        c = [(lam - 1) % p if b % 2 == 0 else (lam + 1) % p for b in range(TOP + 1)]
        return 1 - (c[a] != 0) - (a > 0 and c[a - 1] != 0)
    page = [[z2(eps[q], a) if dimn[q] else 0 for a in range(TOP + 1)] for q in range(TOP + 1)]
    diag = [sum(page[q][s - q] for q in range(s + 1)) for s in range(TOP + 1)]
    return page, eps, dimn, diag, lifts

page, eps, dimn, road1, lifts = lhs(3, 2, 3)
road2, ranks = resolve(S3, 3)
fixed = [page[q][0] for q in range(TOP + 1)]
homs = sum(all((f[S3[a][b]] - f[a] - f[b]) % 3 == 0 for a in range(6) for b in range(6))
           for f in [[c // 3 ** i % 3 for i in range(6)] for c in range(3 ** 6)])
print(f"S3: 6 elements; N = Z/3, the rotations, 3 elements; Q = S3/N = Z/2, the swap; bar cochains in degree 4: 6^4 = {6 ** 4}")
print(f"H^q(Z/3, F3) dims, q = 0..{TOP}: {dimn}")
print(f"lifts c_q, q = 0..4, coefficients of 1, t, t^2, each found among {3 ** 3}: {lifts[:5]}")
print(f"swap acts on H^q(Z/3, F3) by (mod 3, 2 means -1): {eps}")
print(f"part fixed by the swap, dims: {fixed}")
print(f"guessing the sign (-1)^q instead, fixed dims: {[1 - q % 2 for q in range(TOP + 1)]}")
print("E2 page dims, rows q = 8 down to 0, columns p = 0..4:")
for q in range(TOP, -1, -1):
    print(f"  q = {q}: {page[q][:5]}")
print(f"road 1, sum of E2 along p + q = n: {road1}")
print(f"road 2, free resolution over F3[S3], free ranks n = 0..{TOP + 1}: {ranks}")
print(f"road 2, dim H^n(S3, F3): {road2}")
print(f"homomorphisms S3 -> F3 among all 729 maps: {homs}, so dim H^1 = 0")
print(f"five-term sequence dims, S3 and F3: {[page[0][1], road2[1], page[1][0], page[0][2], road2[2]]}")
naive = lhs(3, 1, 3)[3]
z6 = resolve(cyclic(6), 3)[0]
print(f"mistake 1, ignore the swap: {naive}; that is Z/6, by resolution: {z6}")
z4diag = lhs(2, 1, 2)[3]
z4page = lhs(2, 1, 2)[0]
z4 = resolve(cyclic(4), 2)[0]
print(f"mistake 2, Z/4 over N = Z/2 with F2, E2 sums read as the answer: {z4diag}")
print(f"          true dim H^n(Z/4, F2), by resolution: {z4}")
print(f"          five-term sequence dims: {[z4page[0][1], z4[1], z4page[1][0], z4page[0][2], z4[2]]}")
moved = PERMS[S3[S3[3][2]][4]]           # rotation, then the swap of 0 and 1, then back
z3 = resolve(cyclic(3), 3)[0]
print(f"mistake 3, H = {{e, swap of 0 and 1}}: a rotation conjugates the swap to {moved}, outside H")
print(f"          H^q(Z/2, F3) dims {lhs(2, 1, 3)[2]}, so the pretend E2 sums are H^n(Z/3, F3): {z3}")
def ext_z(a, k):                         # orders of Ext^0, Ext^1, Ext^2 over Z from Z/a to Z/k
    return [sum(a * x % k == 0 for x in range(k)), k // len({a * x % k for x in range(k)}), 1]
inner = ext_z(2, 4)                      # F1 = Hom(Z/2, -) on Z/4; then F2 = Hom(Z/2, -) again
bad = [ext_z(2, inner[q]) for q in range(3)]
pred = [bad[0][n] * (bad[1][n - 1] if n else 1) * (bad[2][n - 2] if n > 1 else 1) for n in range(3)]
print(f"hypothesis fails, F1 = F2 = Hom(Z/2, -) over Z on Z/4: R^1 F2(Z/2) order {bad[0][1]}")
print(f"          E2 diagonal orders {pred}; true Ext^n(Z/2, Z/4) orders {ext_z(2, 4)}")
assert road1 == road2                                       # two roads, one answer
assert road2 == [1 if n % 4 in (0, 3) else 0 for n in range(TOP + 1)]
assert homs == 3 ** road2[1]                                # degree 1 a third way
assert naive == z6 and naive != road2                       # the swap matters
assert z4 == [1] * (TOP + 1) and z4diag[2] == 3             # E2 is not the answer for Z/4
assert pred == [2, 4, 2] and ext_z(2, 4) == [2, 2, 1]      # without acyclicity, E2 misleads
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
S3: 6 elements; N = Z/3, the rotations, 3 elements; Q = S3/N = Z/2, the swap; bar cochains in degree 4: 6^4 = 1296
H^q(Z/3, F3) dims, q = 0..8: [1, 1, 1, 1, 1, 1, 1, 1, 1]
lifts c_q, q = 0..4, coefficients of 1, t, t^2, each found among 27: [[1, 0, 0], [1, 1, 0], [2, 0, 0], [2, 2, 0], [1, 0, 0]]
swap acts on H^q(Z/3, F3) by (mod 3, 2 means -1): [1, 2, 2, 1, 1, 2, 2, 1, 1]
part fixed by the swap, dims: [1, 0, 0, 1, 1, 0, 0, 1, 1]
guessing the sign (-1)^q instead, fixed dims: [1, 0, 1, 0, 1, 0, 1, 0, 1]
E2 page dims, rows q = 8 down to 0, columns p = 0..4:
  q = 8: [1, 0, 0, 0, 0]
  q = 7: [1, 0, 0, 0, 0]
  q = 6: [0, 0, 0, 0, 0]
  q = 5: [0, 0, 0, 0, 0]
  q = 4: [1, 0, 0, 0, 0]
  q = 3: [1, 0, 0, 0, 0]
  q = 2: [0, 0, 0, 0, 0]
  q = 1: [0, 0, 0, 0, 0]
  q = 0: [1, 0, 0, 0, 0]
road 1, sum of E2 along p + q = n: [1, 0, 0, 1, 1, 0, 0, 1, 1]
road 2, free resolution over F3[S3], free ranks n = 0..9: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
road 2, dim H^n(S3, F3): [1, 0, 0, 1, 1, 0, 0, 1, 1]
homomorphisms S3 -> F3 among all 729 maps: 1, so dim H^1 = 0
five-term sequence dims, S3 and F3: [0, 0, 0, 0, 0]
mistake 1, ignore the swap: [1, 1, 1, 1, 1, 1, 1, 1, 1]; that is Z/6, by resolution: [1, 1, 1, 1, 1, 1, 1, 1, 1]
mistake 2, Z/4 over N = Z/2 with F2, E2 sums read as the answer: [1, 2, 3, 4, 5, 6, 7, 8, 9]
          true dim H^n(Z/4, F2), by resolution: [1, 1, 1, 1, 1, 1, 1, 1, 1]
          five-term sequence dims: [1, 1, 1, 1, 1]
mistake 3, H = {e, swap of 0 and 1}: a rotation conjugates the swap to (0, 2, 1), outside H
          H^q(Z/2, F3) dims [1, 0, 0, 0, 0, 0, 0, 0, 0], so the pretend E2 sums are H^n(Z/3, F3): [1, 1, 1, 1, 1, 1, 1, 1, 1]
hypothesis fails, F1 = F2 = Hom(Z/2, -) over Z on Z/4: R^1 F2(Z/2) order 2
          E2 diagonal orders [2, 4, 2]; true Ext^n(Z/2, Z/4) orders [2, 2, 1]
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// The Grothendieck spectral sequence -- the same check as the Python, in Rust.
// No crates.  It finds dim H^n(S3, F3) for n = 0..8 by two roads that share no
// step: road 1 reads the Lyndon-Hochschild-Serre page E2 = H^p(Z/2, H^q(Z/3, F3));
// road 2 builds a free resolution of F3 over the group algebra F3[S3] by linear algebra.
const TOP: usize = 8;
type M = Vec<Vec<i64>>;

fn reduce(rows: &M, ncols: usize, p: i64) -> (M, Vec<usize>) { // row reduction mod p
    let (mut rows, mut piv) = (rows.clone(), Vec::new());
    for c in 0..ncols {
        let r = piv.len();
        let k = match (r..rows.len()).find(|&i| rows[i][c] % p != 0) { Some(k) => k, None => continue };
        rows.swap(r, k);
        let mut inv = 1;
        for _ in 0..p - 2 { inv = inv * rows[r][c] % p }
        rows[r] = rows[r].iter().map(|x| x * inv % p).collect();
        for i in 0..rows.len() {
            if i != r && rows[i][c] % p != 0 {
                let f = rows[i][c];
                let pr = rows[r].clone();
                rows[i] = rows[i].iter().zip(pr.iter()).map(|(x, y)| (x - f * y).rem_euclid(p)).collect();
            }
        }
        piv.push(c);
    }
    rows.truncate(piv.len());
    (rows, piv)
}

fn nullspace(rows: &M, ncols: usize, p: i64) -> M { // a basis of {x : every row . x = 0} mod p
    let (red, piv) = reduce(rows, ncols, p);
    let mut out = Vec::new();
    for f in (0..ncols).filter(|c| !piv.contains(c)) {
        let mut v = vec![0; ncols];
        v[f] = 1;
        for (row, &c) in red.iter().zip(piv.iter()) { v[c] = (-row[f]).rem_euclid(p) }
        out.push(v);
    }
    out
}

fn act(g: usize, v: &[i64], mul: &[Vec<usize>]) -> Vec<i64> { // group element g times a vector of A^r
    let (m, mut out) = (mul.len(), vec![0; v.len()]);
    for b in (0..v.len()).step_by(m) {
        for h in 0..m { out[b + mul[g][h]] = v[b + h] }
    }
    out
}

fn resolve(mul: &[Vec<usize>], p: i64) -> (Vec<i64>, Vec<i64>) { // road 2: dims of H^n(G, F_p)
    let (m, mut r) = (mul.len(), 1usize);
    let mut kernel = nullspace(&vec![vec![1; m]], m, p);
    let (mut ranks, mut drank) = (vec![1i64], Vec::<i64>::new());
    for n in 0..=TOP {
        let (mut gens, mut span): (M, M) = (Vec::new(), Vec::new());
        for v in &kernel { // pick A-module generators of the kernel, greedily
            let mut trial = span.clone();
            for g in 0..m { trial.push(act(g, v, mul)) }
            let red = reduce(&trial, m * r, p).0;
            if red.len() > span.len() { gens.push(v.clone()); span = red }
        }
        let cob: M = gens.iter().map(|g| (0..r).map(|i| g[i * m..(i + 1) * m].iter().sum::<i64>() % p).collect()).collect();
        drank.push(reduce(&cob, r, p).1.len() as i64);
        if n < TOP {
            let cols: M = gens.iter().flat_map(|g| (0..m).map(move |h| act(h, g, mul))).collect();
            let rows: M = (0..m * r).map(|i| cols.iter().map(|c| c[i]).collect()).collect();
            kernel = nullspace(&rows, cols.len(), p);
        }
        r = gens.len();
        ranks.push(r as i64);
    }
    let dims = (0..=TOP).map(|n| ranks[n] - drank[n] - if n > 0 { drank[n - 1] } else { 0 }).collect();
    (dims, ranks)
}

fn cyclic(n: usize) -> Vec<Vec<usize>> { (0..n).map(|a| (0..n).map(|b| (a + b) % n).collect()).collect() }

fn times(x: &[i64], y: &[i64], p: i64) -> Vec<i64> {
    let n = x.len();
    (0..n).map(|j| (0..n).map(|i| x[i] * y[(j + n - i) % n]).sum::<i64>() % p).collect()
}

fn ext_z(a: i64, k: i64) -> [i64; 3] { // orders of Ext^0, Ext^1, Ext^2 over Z from Z/a to Z/k
    let mut im: Vec<i64> = (0..k).map(|x| a * x % k).collect();
    im.sort();
    im.dedup();
    [(0..k).filter(|x| a * x % k == 0).count() as i64, k / im.len() as i64, 1]
}

struct Lhs { page: M, eps: Vec<i64>, dimn: Vec<i64>, diag: Vec<i64>, lifts: M }

fn lhs(n: usize, k: usize, p: i64) -> Lhs { // road 1: E2[q][a] = dim H^a(Z/2, H^q(Z/n, F_p))
    let phi = |x: &[i64]| -> Vec<i64> { (0..n).map(|j| (0..n).filter(|i| i * k % n == j).map(|i| x[i]).sum::<i64>() % p).collect() };
    let d = |q: usize| -> Vec<i64> {
        if q % 2 == 1 { let mut v = vec![0; n]; v[0] = p - 1; v[1] = 1; v } else { vec![1; n] }
    };
    let every: M = (0..p.pow(n as u32)).map(|c| (0..n).map(|i| c / p.pow(i as u32) % p).collect()).collect();
    let (mut f, mut eps) = (vec![0i64; n], vec![1i64]);
    f[0] = 1;
    let mut lifts = vec![f.clone()];
    for q in 1..=TOP { // lift the swap t -> t^k to the periodic resolution
        let target = times(&phi(&d(q)), &f, p);
        f = every.iter().find(|x| times(&d(q), x, p) == target).unwrap().clone();
        eps.push(f.iter().sum::<i64>() % p); // the swap acts on H^q(Z/n, F_p) by this number
        lifts.push(f.clone());
    }
    let cob: Vec<i64> = (0..=TOP).map(|q| if q % 2 == 0 { 0 } else { n as i64 % p }).collect();
    let dimn: Vec<i64> = (0..=TOP).map(|q| 1 - (cob[q] != 0) as i64 - (q > 0 && cob[q - 1] != 0) as i64).collect();
    let z2 = |lam: i64, a: usize| -> i64 {
        let c: Vec<i64> = (0..=TOP).map(|b| if b % 2 == 0 { (lam - 1).rem_euclid(p) } else { (lam + 1) % p }).collect();
        1 - (c[a] != 0) as i64 - (a > 0 && c[a - 1] != 0) as i64
    };
    let page: M = (0..=TOP).map(|q| (0..=TOP).map(|a| if dimn[q] != 0 { z2(eps[q], a) } else { 0 }).collect()).collect();
    let diag = (0..=TOP).map(|s| (0..=s).map(|q| page[q][s - q]).sum()).collect();
    Lhs { page, eps, dimn, diag, lifts }
}

fn main() {
    let perms: [[usize; 3]; 6] = [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let s3: Vec<Vec<usize>> = perms.iter().map(|a| perms.iter().map(|b| {
        let c = [a[b[0]], a[b[1]], a[b[2]]];
        perms.iter().position(|x| *x == c).unwrap()
    }).collect()).collect();
    let main_ss = lhs(3, 2, 3);
    let (page, road1) = (&main_ss.page, &main_ss.diag);
    let (road2, ranks) = resolve(&s3, 3);
    let fixed: Vec<i64> = (0..=TOP).map(|q| page[q][0]).collect();
    let mut homs = 0;
    for c in 0..729i64 {
        let f: Vec<i64> = (0..6).map(|i| c / 3i64.pow(i) % 3).collect();
        if (0..6).all(|a| (0..6).all(|b| (f[s3[a][b]] - f[a] - f[b]).rem_euclid(3) == 0)) { homs += 1 }
    }
    println!("S3: 6 elements; N = Z/3, the rotations, 3 elements; Q = S3/N = Z/2, the swap; bar cochains in degree 4: 6^4 = {}", 6i64.pow(4));
    println!("H^q(Z/3, F3) dims, q = 0..{}: {:?}", TOP, main_ss.dimn);
    println!("lifts c_q, q = 0..4, coefficients of 1, t, t^2, each found among {}: {:?}", 3i64.pow(3), &main_ss.lifts[..5]);
    println!("swap acts on H^q(Z/3, F3) by (mod 3, 2 means -1): {:?}", main_ss.eps);
    println!("part fixed by the swap, dims: {:?}", fixed);
    println!("guessing the sign (-1)^q instead, fixed dims: {:?}", (0..=TOP).map(|q| 1 - q % 2).collect::<Vec<_>>());
    println!("E2 page dims, rows q = 8 down to 0, columns p = 0..4:");
    for q in (0..=TOP).rev() { println!("  q = {}: {:?}", q, &page[q][..5]) }
    println!("road 1, sum of E2 along p + q = n: {:?}", road1);
    println!("road 2, free resolution over F3[S3], free ranks n = 0..{}: {:?}", TOP + 1, ranks);
    println!("road 2, dim H^n(S3, F3): {:?}", road2);
    println!("homomorphisms S3 -> F3 among all 729 maps: {}, so dim H^1 = 0", homs);
    println!("five-term sequence dims, S3 and F3: {:?}", [page[0][1], road2[1], page[1][0], page[0][2], road2[2]]);
    let naive = lhs(3, 1, 3).diag;
    let z6 = resolve(&cyclic(6), 3).0;
    println!("mistake 1, ignore the swap: {:?}; that is Z/6, by resolution: {:?}", naive, z6);
    let z4ss = lhs(2, 1, 2);
    let z4 = resolve(&cyclic(4), 2).0;
    println!("mistake 2, Z/4 over N = Z/2 with F2, E2 sums read as the answer: {:?}", z4ss.diag);
    println!("          true dim H^n(Z/4, F2), by resolution: {:?}", z4);
    println!("          five-term sequence dims: {:?}", [z4ss.page[0][1], z4[1], z4ss.page[1][0], z4ss.page[0][2], z4[2]]);
    let moved = perms[s3[s3[3][2]][4]]; // rotation, then the swap of 0 and 1, then back
    let z3 = resolve(&cyclic(3), 3).0;
    println!("mistake 3, H = {{e, swap of 0 and 1}}: a rotation conjugates the swap to ({}, {}, {}), outside H", moved[0], moved[1], moved[2]);
    println!("          H^q(Z/2, F3) dims {:?}, so the pretend E2 sums are H^n(Z/3, F3): {:?}", lhs(2, 1, 3).dimn, z3);
    let inner = ext_z(2, 4); // F1 = Hom(Z/2, -) on Z/4; then F2 = Hom(Z/2, -) again
    let bad: Vec<[i64; 3]> = (0..3).map(|q| ext_z(2, inner[q])).collect();
    let pred: Vec<i64> = (0..3).map(|n| bad[0][n] * if n > 0 { bad[1][n - 1] } else { 1 } * if n > 1 { bad[2][n - 2] } else { 1 }).collect();
    println!("hypothesis fails, F1 = F2 = Hom(Z/2, -) over Z on Z/4: R^1 F2(Z/2) order {}", bad[0][1]);
    println!("          E2 diagonal orders {:?}; true Ext^n(Z/2, Z/4) orders {:?}", pred, ext_z(2, 4));
    assert!(road1 == &road2); // two roads, one answer
    assert!(road2 == (0..=TOP).map(|n| if n % 4 == 0 || n % 4 == 3 { 1 } else { 0 }).collect::<Vec<i64>>());
    assert!(homs == 3i64.pow(road2[1] as u32)); // degree 1 a third way
    assert!(naive == z6 && naive != road2); // the swap matters
    assert!(z4 == vec![1; TOP + 1] && z4ss.diag[2] == 3); // E2 is not the answer for Z/4
    assert!(pred == vec![2, 4, 2] && ext_z(2, 4) == [2, 2, 1]); // without acyclicity, E2 misleads
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
S3: 6 elements; N = Z/3, the rotations, 3 elements; Q = S3/N = Z/2, the swap; bar cochains in degree 4: 6^4 = 1296
H^q(Z/3, F3) dims, q = 0..8: [1, 1, 1, 1, 1, 1, 1, 1, 1]
lifts c_q, q = 0..4, coefficients of 1, t, t^2, each found among 27: [[1, 0, 0], [1, 1, 0], [2, 0, 0], [2, 2, 0], [1, 0, 0]]
swap acts on H^q(Z/3, F3) by (mod 3, 2 means -1): [1, 2, 2, 1, 1, 2, 2, 1, 1]
part fixed by the swap, dims: [1, 0, 0, 1, 1, 0, 0, 1, 1]
guessing the sign (-1)^q instead, fixed dims: [1, 0, 1, 0, 1, 0, 1, 0, 1]
E2 page dims, rows q = 8 down to 0, columns p = 0..4:
  q = 8: [1, 0, 0, 0, 0]
  q = 7: [1, 0, 0, 0, 0]
  q = 6: [0, 0, 0, 0, 0]
  q = 5: [0, 0, 0, 0, 0]
  q = 4: [1, 0, 0, 0, 0]
  q = 3: [1, 0, 0, 0, 0]
  q = 2: [0, 0, 0, 0, 0]
  q = 1: [0, 0, 0, 0, 0]
  q = 0: [1, 0, 0, 0, 0]
road 1, sum of E2 along p + q = n: [1, 0, 0, 1, 1, 0, 0, 1, 1]
road 2, free resolution over F3[S3], free ranks n = 0..9: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
road 2, dim H^n(S3, F3): [1, 0, 0, 1, 1, 0, 0, 1, 1]
homomorphisms S3 -> F3 among all 729 maps: 1, so dim H^1 = 0
five-term sequence dims, S3 and F3: [0, 0, 0, 0, 0]
mistake 1, ignore the swap: [1, 1, 1, 1, 1, 1, 1, 1, 1]; that is Z/6, by resolution: [1, 1, 1, 1, 1, 1, 1, 1, 1]
mistake 2, Z/4 over N = Z/2 with F2, E2 sums read as the answer: [1, 2, 3, 4, 5, 6, 7, 8, 9]
          true dim H^n(Z/4, F2), by resolution: [1, 1, 1, 1, 1, 1, 1, 1, 1]
          five-term sequence dims: [1, 1, 1, 1, 1]
mistake 3, H = {e, swap of 0 and 1}: a rotation conjugates the swap to (0, 2, 1), outside H
          H^q(Z/2, F3) dims [1, 0, 0, 0, 0, 0, 0, 0, 0], so the pretend E2 sums are H^n(Z/3, F3): [1, 1, 1, 1, 1, 1, 1, 1, 1]
hypothesis fails, F1 = F2 = Hom(Z/2, -) over Z on Z/4: R^1 F2(Z/2) order 2
          E2 diagonal orders [2, 4, 2]; true Ext^n(Z/2, Z/4) orders [2, 2, 1]
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the start of the five-term sequence for every group, two pieces of the $`S_3`$ answer and the worked numbers.

- Take a group G, a normal subgroup N, $`Q = G/N`$ and a G-module M. Then the five-term sequence is exact at $`H^1(Q, M^N)`$ and at $`H^1(G, M)`$.
- Inflation is one-to-one. The classes on G that restrict to 0 on N are exactly those inflated from Q.
- Take $`\mathbb{Z}/3`$ acting trivially on $`\mathbb{F}_3`$. Then $`H^q(\mathbb{Z}/3, \mathbb{F}_3)`$ is one copy of $`\mathbb{F}_3`$ for every q.
- The only homomorphism $`S_3 \to \mathbb{F}_3`$ is zero. So $`H^1(S_3, \mathbb{F}_3) = 0`$.
- $`S_3`$ has 6 members and the rotations 3. Also $`6^4 = 1296`$ and $`3^6 = 729`$.
- A rotation conjugates the flip of 0 and 1 to the flip of 1 and 2. So $`\{e, (0\ 1)\}`$ is not normal.
- The flip turns a rotation backwards: $`s t s^{-1} = t^2`$.
- The coefficient sums 1, 2, 2, 4, 1 of the lifts $`c_q`$ are 1, −1, −1, 1, 1 mod 3.
- $`2 \cdot 2 = 1`$ mod 3, so 2 is invertible mod 3.

The flip's action and $`H^n(S_3, \mathbb{F}_3)`$ for $`n \ge 2`$ are left to the Python and Rust checks.

```lean
-- The Grothendieck spectral sequence: for a normal subgroup the start of the five-term inflation-restriction sequence is exact, every cohomology group of Z/3 with F3 coefficients is one copy of F3, and the first cohomology of S3 with F3 coefficients is zero.
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.ZMod.Basic

open CategoryTheory groupCohomology

universe u

namespace GrothendieckLHS

/-- `ofAdd 1` generates the cyclic group `Multiplicative (ZMod 3)`. -/
theorem z3_gen : ∀ x : Multiplicative (ZMod 3),
    x ∈ Subgroup.zpowers (Multiplicative.ofAdd (1 : ZMod 3)) := by
  intro x
  rw [Subgroup.mem_zpowers_iff]
  refine ⟨(x.toAdd.val : ℤ), ?_⟩
  rw [zpow_natCast, ← ofAdd_nsmul, nsmul_one, ZMod.natCast_zmod_val]
  rfl

/-- On the trivial module, the generator minus the identity is the zero map. -/
theorem z3_sub_zero :
    ModuleCat.ofHom (Rep.applyAsHom (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3))
      (Multiplicative.ofAdd (1 : ZMod 3)) -
        𝟙 (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3))).hom.toLinearMap = 0 := by
  ext
  simp [Rep.sub_hom]
  exact sub_self (1 : ZMod 3)

/-- On the trivial module, the norm map is multiplication by 3, which is zero in `𝔽₃`. -/
theorem z3_norm_zero :
    ModuleCat.ofHom
      (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3)).norm.asHom.hom.toLinearMap = 0 := by
  ext
  simp [Rep.norm, Representation.norm]
  decide

/-- Every additive map `S₃ → 𝔽₃` is zero: each swap squares to the identity and 2 is a unit
mod 3, so each swap goes to zero, and swaps generate `S₃`. -/
theorem hom_S3_zero (f : Additive (Equiv.Perm (Fin 3)) →+ ZMod 3) : f = 0 := by
  have hswap : ∀ x y : Fin 3, f (Additive.ofMul (Equiv.swap x y)) = 0 := by
    intro x y
    have h : f (Additive.ofMul (Equiv.swap x y)) + f (Additive.ofMul (Equiv.swap x y)) = 0 := by
      rw [← map_add, ← ofMul_mul, Equiv.swap_mul_self, ofMul_one, map_zero]
    have h2 : (2 : ZMod 3) * f (Additive.ofMul (Equiv.swap x y)) = 0 := by rw [two_mul]; exact h
    have := congrArg (fun z => (2 : ZMod 3) * z) h2
    simpa [← mul_assoc, show (2 : ZMod 3) * 2 = 1 by decide] using this
  refine AddMonoidHom.ext fun σ => ?_
  rw [AddMonoidHom.zero_apply, ← ofMul_toMul σ]
  induction σ.toMul using Equiv.Perm.swap_induction_on with
  | one => rw [ofMul_one, map_zero]
  | swap_mul τ x y _ ih => rw [ofMul_mul, map_add, hswap, ih, add_zero]

/-- The bottom-left corner of the Lyndon-Hochschild-Serre spectral sequence: for a group `G`,
a normal subgroup `N` and a `G`-module `M` over a commutative ring `k`, the sequence
`0 → H¹(G/N, M^N) → H¹(G, M) → H¹(N, M)` of inflation followed by restriction is exact.
Inflation is one-to-one, and a class on `G` restricts to zero on `N` exactly when it is
inflated from the quotient. These are the first two places of the five-term sequence
`0 → H¹(Q, M^N) → H¹(G, M) → H¹(N, M)^Q → H²(Q, M^N) → H²(G, M)`. -/
theorem inflation_restriction_exact {k G : Type u} [CommRing k] [Group G]
    (M : Rep k G) (N : Subgroup G) [N.Normal] :
    Function.Injective (H1InfRes M N).f.hom ∧
      LinearMap.range (H1InfRes M N).f.hom = LinearMap.ker (H1InfRes M N).g.hom := by
  refine ⟨(ModuleCat.mono_iff_injective _).1 inferInstance, ?_⟩
  exact (ShortComplex.moduleCat_exact_iff_range_eq_ker _).1 (H1InfRes_exact M N)

/-- The rows of the `S₃` page: for the rotations `N = ℤ/3` acting trivially on `𝔽₃`,
every cohomology group `H^q(ℤ/3, 𝔽₃)` is one copy of `𝔽₃`, that is, has dimension 1
over `𝔽₃`, in every degree `q`. -/
theorem cohomology_Z3_F3_finrank_eq_one (q : ℕ) :
    Module.finrank (ZMod 3)
      (groupCohomology (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3)) q) = 1 := by
  rcases Nat.even_or_odd q with hq | hq
  · rcases Nat.eq_zero_or_pos q with rfl | hpos
    · rw [((H0IsoOfIsTrivial
        (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3))).toLinearEquiv).finrank_eq]
      exact Module.finrank_self _
    · have : NeZero q := ⟨hpos.ne'⟩
      let S := Rep.FiniteCyclicGroup.normHomCompSub
        (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3)) (Multiplicative.ofAdd (1 : ZMod 3))
      have e := Rep.FiniteCyclicGroup.groupCohomologyIsoEven _ _ z3_gen q hq ≪≫
        (ShortComplex.HomologyData.ofZeros S z3_norm_zero z3_sub_zero).left.homologyIso
      rw [e.toLinearEquiv.finrank_eq]
      exact Module.finrank_self _
  · let S := Rep.FiniteCyclicGroup.subCompNormHom
      (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3)) (Multiplicative.ofAdd (1 : ZMod 3))
    have e := Rep.FiniteCyclicGroup.groupCohomologyIsoOdd _ _ z3_gen q hq ≪≫
      (ShortComplex.HomologyData.ofZeros S z3_sub_zero z3_norm_zero).left.homologyIso
    rw [e.toLinearEquiv.finrank_eq]
    exact Module.finrank_self _

/-- Degree 1 of the `S₃` answer: the first cohomology of the symmetric group `S₃`
with coefficients in `𝔽₃` (every symmetry acting as the identity) is zero, because the only
homomorphism `S₃ → 𝔽₃` is the zero map. -/
theorem cohomology_one_S3_F3_eq_zero :
    Subsingleton
      (groupCohomology (Rep.trivial (ZMod 3) (Equiv.Perm (Fin 3)) (ZMod 3)) 1) := by
  let e := (H1IsoOfIsTrivial (Rep.trivial (ZMod 3) (Equiv.Perm (Fin 3)) (ZMod 3))).toLinearEquiv
  refine ⟨fun a b => e.injective ?_⟩
  exact (hom_S3_zero _).trans (hom_S3_zero _).symm

/-! ### The card's whole-number worked examples -/

-- `S₃` has 6 members, the rotations 3, and the quotient 2.
example : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by decide
example : Fintype.card (Multiplicative (ZMod 3)) = 3 := by decide

-- Degree 4 of the bar resolution: functions on 6^4 = 1296 quadruples; 3^6 = 729 maps S₃ → 𝔽₃.
example : (6 : ℕ) ^ 4 = 1296 := by norm_num
example : (3 : ℕ) ^ 6 = 729 := by norm_num

-- The subgroup {e, (0 1)} is not normal: a rotation conjugates the flip of 0 and 1
-- to the flip of 1 and 2.
example : finRotate 3 * Equiv.swap (0 : Fin 3) 1 * (finRotate 3)⁻¹ = Equiv.swap 1 2 := by
  decide

-- The flip turns a rotation backwards: s t s⁻¹ = t².
example : Equiv.swap (0 : Fin 3) 1 * finRotate 3 * (Equiv.swap (0 : Fin 3) 1)⁻¹ =
    finRotate 3 ^ 2 := by
  decide

-- The flip's numbers λ_q mod 3, from the lifts c_q = 1, 1 + t, 2, 2 + 2t, 1:
-- coefficient sums 1, 2, 2, 4, 1, that is 1, -1, -1, 1, 1.
example : ((1 : ZMod 3), (1 + 1 : ZMod 3), (2 : ZMod 3), (2 + 2 : ZMod 3), (1 : ZMod 3)) =
    (1, -1, -1, 1, 1) := by decide

-- 2 is invertible mod 3, so the columns p ≥ 1 vanish.
example : (2 : ZMod 3) * 2 = 1 := by decide

#print axioms z3_gen
#print axioms z3_sub_zero
#print axioms z3_norm_zero
#print axioms hom_S3_zero
#print axioms inflation_restriction_exact
#print axioms cohomology_Z3_F3_finrank_eq_one
#print axioms cohomology_one_S3_F3_eq_zero

end GrothendieckLHS
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'GrothendieckLHS.z3_gen' depends on axioms: [propext, Quot.sound]
'GrothendieckLHS.z3_sub_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckLHS.z3_norm_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckLHS.hom_S3_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckLHS.inflation_restriction_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckLHS.cohomology_Z3_F3_finrank_eq_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrothendieckLHS.cohomology_one_S3_F3_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does the period-4 pattern go on? Set `TOP = 8` to `TOP = 12`. Both roads print 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, the free ranks climb to 14, and every check passes.
> - Guess first: what happens at the prime 2? Change `lhs(3, 2, 3)` to `lhs(3, 2, 2)` and `resolve(S3, 3)` to `resolve(S3, 2)`. Now 3 is invertible, the rows above 0 vanish instead, and only the bottom row $`H^p(\mathbb{Z}/2, \mathbb{F}_2)`$ survives: both roads give 1 in every degree. The run stops at the assert that expects period 4.
> - Guess first: what if the flip commuted with the rotations? Change `lhs(3, 2, 3)` to `lhs(3, 1, 3)`, so the action is $`t \mapsto t`$. Road 1 prints 1 in every degree, the $`\mathbb{Z}/6`$ answer, and the first assert stops the run because road 2 still computes $`S_3`$.

---

## The usual mistake

> [!warning]
> **Forgetting that Q acts on the rows.** Q may act trivially on M and still act on $`H^q(N, M)`$, by conjugation. For $`S_3`$ mod 3 the flip negates rows 1, 2, 5, 6. Treating every row as trivial gives $`\mathbb{F}_3`$ in every degree, the answer for $`\mathbb{Z}/6`$, and claims $`H^1(S_3, \mathbb{F}_3) = \mathbb{F}_3`$, though only the zero homomorphism exists.
>
> - **Reading page 2 as the answer.** For $`\mathbb{Z}/4`$ over $`\mathbb{Z}/2`$ mod 2, page 2 gives dimension 3 in degree 2; the truth is 1, because $`d_2`$ cancels classes in pairs, in degree 2 mapping row 1 one-to-one onto row 0, two columns over.
> - **Guessing the sign from the degree.** A sign $`(-1)^q`$ gives $`H^2(S_3, \mathbb{F}_3) = \mathbb{F}_3`$; the real sign has period 4 and gives 0.
> - **Using a subgroup that is not normal.** For $`\{e, (0\ 1)\}`$ there is no quotient group, and treating its three cosets as $`\mathbb{Z}/3`$ gives 1 in every degree.
> - **Skipping the acyclicity check.** With $`F_1 = F_2 = \mathrm{Hom}(\mathbb{Z}/2, -)`$ over $`\mathbb{Z}`$, page 2 on $`\mathbb{Z}/4`$ predicts orders 2, 4, 2, where the composite has 2, 2, 1.

---

## Where you meet it in real life

- **Cohomology of finite groups.** Hand calculations and software split a group along a normal subgroup and assemble page 2, as for $`S_3`$ here. A group of prime-power order always has a normal subgroup of index p, so the split can be repeated.
- **Galois cohomology.** For fields $`k \subset K \subset L`$ with L and K Galois over k (L can be a separable closure), inflation-restriction links the three Galois groups. It computes the Brauer group ([Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md)), which classifies a field's central division algebras, in stages.
- **Fibrations in topology.** A normal subgroup gives a fibration of classifying spaces (spaces whose fundamental group is the group and whose higher homotopy groups vanish), whose Serre spectral sequence has the same page 2 ([Spectral sequences in outline](../../17-Topology/07-Higher%20Homotopy%20and%20Mapping%20Spaces/04-spectral-sequences-and-eilenberg-maclane-spaces-in-outline.md)).
- **Varieties over finite fields.** A Hochschild-Serre sequence relates étale cohomology (a cohomology for varieties over any field) over a finite field to that over its algebraic closure, the setting of [The Weil conjectures](../08-Sheaf%20Cohomology%20and%20Differentials/07-weil-conjectures-and-etale-cohomology.md).
- **Families of varieties.** Leray computes the cohomology of a family of curves or a projective bundle from the base and the fibres.

> **Say it back**
> The derived functors of a composite of two left exact functors are assembled on a grid whose page 2 applies the second's derived functors to the first's. It needs the first to send injectives to objects the second cannot see, and it is proved by resolving a resolution and reading the grid both ways. For a normal subgroup N of G, fixing under G is fixing under N then under G/N: the Lyndon-Hochschild-Serre sequence. For $`S_3`$ mod 3 only column 0 survives, and the flip fixes degrees 0, 3, 4, 7, 8, where $`H^n(S_3, \mathbb{F}_3) = \mathbb{F}_3`$.

---

## What this builds on

- [The spectral sequence of a double complex](08-spectral-sequence-of-a-double-complex.md): the two readings of a grid and their common limit, which Steps 2 and 3 apply to the grid of resolutions.
- [Derived functors](06-derived-functors-and-delta-functors.md): right derived functors and acyclic objects, the ingredients of the statement.
- [Group cohomology](11-group-cohomology-and-the-bar-resolution.md): $`H^n(G, M)`$ as derived invariants, and the period-2 resolution of a cyclic group used in Step 6.
- [Injective envelopes](03-injective-envelopes-and-enough-injectives.md): enough injectives, so both resolutions in Step 1 exist.
- [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md): cohomology of sheaves as derived global sections, the setting of the Leray case.
- [Spectral sequences in outline](../../17-Topology/07-Higher%20Homotopy%20and%20Mapping%20Spaces/04-spectral-sequences-and-eilenberg-maclane-spaces-in-outline.md): pages, differentials and convergence met first for fibrations.

## Where this goes next

- [Categories and functors](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/01-categories-and-functors.md): the language of categories and functors in which the theorem is stated, treated in full.
- [Adjunctions](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/06-adjunctions.md): the general pattern behind Step 4, where a right adjoint of an exact functor keeps injectives injective.
- The Serre spectral sequence (planned for the topology wing): the same page 2 for a fibration of spaces, of which the $`S_3`$ computation is the classifying-space case.

Page 2 and the vanishing of later maps settled $`S_3`$; when several entries share a diagonal and the maps $`d_r`$ do not vanish, how to find them without computing the whole double complex is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Grothendieck, Alexander. "Sur quelques points d'algèbre homologique, I". *Tôhoku Mathematical Journal* 9 (1957), 119–221. [doi:10.2748/tmj/1178244839](https://doi.org/10.2748/tmj/1178244839). Section 2.4: the spectral sequence of a composite functor, under the acyclicity hypothesis used here.
- Hochschild, G., and J.-P. Serre. "Cohomology of group extensions". *Transactions of the American Mathematical Society* 74 (1953), 110–134. [doi:10.1090/S0002-9947-1953-0052438-8](https://doi.org/10.1090/S0002-9947-1953-0052438-8). The spectral sequence of a group with a normal subgroup, and the inflation-restriction sequence in low degrees.
- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Sections 5.7 and 5.8: Cartan-Eilenberg resolutions and the Grothendieck spectral sequence; section 6.8: the Lyndon-Hochschild-Serre spectral sequence.
- Brown, Kenneth S. *Cohomology of Groups*. Springer, Graduate Texts in Mathematics 87, 1982. [doi:10.1007/978-1-4684-9327-6](https://doi.org/10.1007/978-1-4684-9327-6). The periodic resolution of a cyclic group, the action of conjugation on cohomology, and the Hochschild-Serre spectral sequence with worked examples.
