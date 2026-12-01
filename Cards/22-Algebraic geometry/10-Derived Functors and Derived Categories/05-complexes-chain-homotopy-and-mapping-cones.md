# Complexes in an abelian category: chain homotopy, the mapping cone, and quasi-isomorphisms

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Complexes in an abelian category

---

## General Overview

A parity bit is a counter that wraps at 2: even reads 0, odd reads 1. As a group it is $`\mathbb{Z}/2`$. There are two ways to hand it over.

- **Ready-made:** the two-element group $`\mathbb{Z}/2`$ itself.
- **As a recipe:** all whole numbers $`\mathbb{Z}`$, plus the instruction "count every double as zero". The instruction is the map "times 2" from $`\mathbb{Z}`$ to $`\mathbb{Z}`$.

The recipe is a **complex**: a row of groups joined by maps, where any two maps in a row compose to zero. Reading a parity off a whole number, "reduce mod 2", turns the recipe into the ready-made group. The recipe is bigger, with two infinite groups, but it carries the same information. Its **homology** (what each map kills, modulo what the map before it hits) is $`\mathbb{Z}/2`$ in degree 0 and nothing elsewhere, the same as the ready-made side. A map of complexes that matches homology like this is a **quasi-isomorphism**.

Every derived functor works this way. Tor and Ext swap a module for a recipe of free modules ([Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md)). The swap is safe because the recipe and the module are quasi-isomorphic. This card gives a one-step test for that. Glue the two complexes into a single complex, the **mapping cone**. Here it is $`\mathbb{Z} \to \mathbb{Z} \to \mathbb{Z}/2`$, times −2 and then mod 2. It is exact at every place, so the map is a quasi-isomorphism.

There is one surprise. The recipe and the parity bit are not equivalent in the older, stricter sense of chain homotopy equivalence: no map goes back from $`\mathbb{Z}/2`$ to $`\mathbb{Z}`$ except zero. That gap is why the [Derived categories](09-derived-categories.md) card exists.

**A short exact sequence of complexes gives a long exact sequence of homology, and applied to the mapping cone of a chain map f that sequence turns "f matches homology in every degree" into one check: the cone has no homology at all.**

**What kind of fact this is:** definitions (complex, homology, chain map, chain homotopy, mapping cone, quasi-isomorphism, the homotopy category) and two theorems, both proved on this card in Why it works. They are the long exact sequence of homology and the cone criterion. The snake lemma they rest on is proved for modules on [Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md). [Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md) carries it to any abelian category.

### The picture: the recipe, the parity bit, and the cone

```mermaid
flowchart LR
    subgraph P["P: the recipe"]
        P1["P₁ = ℤ"] -->|"× 2"| P0["P₀ = ℤ"]
    end
    subgraph Q["Q: the parity bit"]
        Q0["Q₀ = ℤ/2"]
    end
    P0 -->|"f₀: mod 2"| Q0
    subgraph C["Cone(f): exact everywhere"]
        C2["degree 2: ℤ"] -->|"× (−2)"| C1["degree 1: ℤ"] -->|"mod 2"| C0["degree 0: ℤ/2"]
    end
```

The cone moves P up one degree and lays it beside Q. The map f becomes the last arrow of the cone. P's own map comes along with a minus sign.

---

## The formula

**Category words, one line each.**

- A **category** is a collection of objects and arrows between them, with arrows that compose like functions.
- A **functor** sends objects to objects and arrows to arrows, keeping composition.
- An object is defined by a **universal property** when it is the one best fit for a job. The **kernel** of an arrow is the best arrow into its source that the arrow kills. The **cokernel** is the best arrow out of its target that kills everything the arrow hits.
- An **abelian category** $`\mathcal{A}`$ is a category that behaves like abelian groups ([Abelian categories](01-abelian-categories.md)). Arrows can be added, and every arrow has a kernel, a cokernel and an image.

The examples here live in abelian groups (modules over $`\mathbb{Z}`$) and in modules over the house ring $`R = \mathbb{F}_2[x]/(x^2)`$. Here $`\mathbb{F}_2`$ is the field with two elements, and $`R`$ is the polynomials in $`x`$ over it, with $`x^2 = 0`$.

**Complexes and homology.** A **complex** $`C`$ is a row of objects $`C_n`$, one for each whole number $`n`$, called the **degree**. Arrows $`d_n\colon C_n \to C_{n-1}`$, the **differentials**, join them, and each pair composes to zero:

```math
\cdots \to C_{n+1} \xrightarrow{\;d_{n+1}\;} C_n \xrightarrow{\;d_n\;} C_{n-1} \to \cdots, \qquad d_n\, d_{n+1} = 0, \qquad H_n(C) = \ker d_n \,/\, \mathrm{im}\, d_{n+1}
```

**Read it aloud:** in each degree, homology is what the outgoing arrow kills, with what the incoming arrow hits counted as zero.

A **chain map** $`f\colon P \to Q`$ is an arrow $`f_n\colon P_n \to Q_n`$ in each degree with $`d\, f = f\, d`$. It sends cycles (elements that d kills) to cycles, and boundaries (elements that d hits) to boundaries, so it induces $`H_n(f)\colon H_n(P) \to H_n(Q)`$. A complex is **exact**, or **acyclic**, when every $`H_n`$ is 0.

**Quasi-isomorphism and homotopy.** The map $`f`$ is a **quasi-isomorphism** when every $`H_n(f)`$ is an isomorphism. Two chain maps $`f, g\colon P \to Q`$ are **chain homotopic**, written $`f \simeq g`$, when arrows $`h_n\colon P_n \to Q_{n+1}`$, one degree up, satisfy

```math
f_n - g_n = d_{n+1}\, h_n + h_{n-1}\, d_n
```

**Read it aloud:** f and g differ by something of the form "go up one degree, then come down", plus "come down, then go up".

**The mapping cone.** Write $`P[-1]`$ for P moved up one degree: $`P[-1]_n = P_{n-1}`$, with differential $`-d`$. The cone of $`f\colon P \to Q`$ is

```math
\mathrm{Cone}(f)_n = P_{n-1} \oplus Q_n, \qquad d(p, q) = \big(-d\,p,\; f(p) + d\,q\big)
```

**Read it aloud:** in degree n the cone holds a piece of P from one degree lower and a piece of Q. The differential sends the P part down with a minus sign, and feeds it into Q through f.

Books that count degrees upward (cohomologically) write this shift as $`P[1]`$, as [Triangulated categories](10-triangulated-categories.md) does. Some books, the first source below among them, also negate $`f`$: $`d(p, q) = \big(-d\,p,\; d\,q - f(p)\big)`$. Sending $`(p, q)`$ to $`(-p, q)`$ makes that complex isomorphic to this one, and in this example the two agree, because −1 is 1 mod 2. The minus on $`d\,p`$ cannot be dropped.

**The two theorems.** A **short exact sequence of complexes** $`0 \to A \to B \to C \to 0`$ is a pair of chain maps that is exact in every degree.

```math
\cdots \to H_n(A) \to H_n(B) \to H_n(C) \xrightarrow{\;\delta\;} H_{n-1}(A) \to H_{n-1}(B) \to \cdots \quad \text{is exact;} \qquad f \text{ is a quasi-isomorphism} \iff \mathrm{Cone}(f) \text{ is exact}
```

**Read it aloud:** homology turns a short exact sequence of complexes into one long exact row, joined by a connecting map δ that steps down a degree. A chain map is a quasi-isomorphism exactly when its cone has no homology.

On the example: $`H(P) = H(Q) = \mathbb{Z}/2`$ in degree 0 and 0 elsewhere, and the cone $`\mathbb{Z} \xrightarrow{-2} \mathbb{Z} \xrightarrow{\bmod 2} \mathbb{Z}/2`$ has $`H = 0`$ in degrees 2, 1 and 0.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{A}`$ | an abelian category: objects with kernels, cokernels and images | abelian groups; modules over $`R`$ | — |
| $`C`$, $`C_n`$, $`d_n`$, $`\bar d_n`$, $`n`$ | a complex; its object in degree n; its differential; the same arrow read from cokernel to kernel (Step 2); the degree | $`P_1 = P_0 = \mathbb{Z}`$, $`d_1 = \times 2`$ | — |
| $`\ker`$, $`\mathrm{im}`$, $`H_n`$ | what an arrow kills; what it hits; homology, kernel over image | $`H_0(P) = \mathbb{Z}/2`$ | times m in place of times 2 gives $`H_0 = \mathbb{Z}/m`$ |
| $`f`$, $`f_n`$, $`H_n(f)`$ | a chain map; its arrow in degree n; the arrow it induces on homology | $`f_0`$ = reduce mod 2; $`H_0(f)`$ the identity of $`\mathbb{Z}/2`$ | — |
| $`g`$ | a chain map back, $`Q \to P`$ | only $`g = 0`$ exists | — |
| $`h_n`$, $`\simeq`$ | a chain homotopy, one degree up; "chain homotopic" | on the cone of the identity, $`h(p, q) = (q, 0)`$ | — |
| $`P[-1]`$ | P moved up one degree, differential negated | $`\mathbb{Z} \xrightarrow{-2} \mathbb{Z}`$ in degrees 2 and 1 | — |
| $`\mathrm{Cone}(f)`$, $`p`$, $`q`$ | the mapping cone; its P part and Q part | $`\mathbb{Z} \xrightarrow{-2} \mathbb{Z} \xrightarrow{\bmod 2} \mathbb{Z}/2`$ | — |
| $`A, B, C`$; $`\iota`$, $`\pi`$ | a short exact sequence of complexes; the cone's own: $`Q \to \mathrm{Cone}(f) \to P[-1]`$ | $`\iota(q) = (0, q)`$, $`\pi(p, q) = p`$ | — |
| $`\delta`$ | the connecting map, $`H_n(C) \to H_{n-1}(A)`$ | for the cone, $`\delta = H(f)`$ | — |
| $`K(\mathcal{A})`$ | the homotopy category: complexes, with chain maps up to homotopy | f has no inverse there | — |
| $`R`$, $`\mathbb{F}_2`$, $`x`$, $`\varepsilon`$, $`k`$, $`t^2`$ | the house ring $`\mathbb{F}_2[x]/(x^2)`$; the two-element field; the variable; the map $`R \to \mathbb{F}_2`$ setting $`x = 0`$; the length at which the resolution of $`\mathbb{F}_2`$ is cut; the degree-2 Ext class that glues the two ends of $`R \xrightarrow{x} R`$ | cut at $`k = 1, 2, 3`$ | a larger k moves the leftover to degree $`k + 1`$ |

### When it holds

- **The differentials compose to zero, signs included.** The minus sign on $`d\,p`$ in the cone is what makes $`d\,d = 0`$. Drop it and the cone of the identity of P has $`d_1 d_2 = 4`$, not 0. That is not a complex, and its homology is not defined.
- **The category is abelian.** Homology needs kernels and images. Free abelian groups do not form an abelian category: P lives there, but $`H_0(P) = \mathbb{Z}/2`$ is not free, so the homology of P falls outside the category.
- **The sequence of complexes is exact in every degree.** The long exact sequence is built degree by degree from the snake lemma. A degree where exactness fails breaks the chase there.
- **Quasi-isomorphism is weaker than homotopy equivalence** (a chain map with an inverse up to chain homotopy). Every homotopy equivalence is a quasi-isomorphism. The converse fails: f matches homology, but the only chain map back is 0.
- **The cone test covers every degree.** Drop $`P_1`$, so that f is just "reduce mod 2" from $`\mathbb{Z}`$. Then the cone has $`H_1 = \mathbb{Z}`$, the even numbers, and the map is not a quasi-isomorphism.

---

## Why it works

### Step 0: turn a comparison into a vanishing

Comparing two homologies needs groups on two sides and a map between them. The cone packs both complexes into one, so that $`f`$ becomes the connecting map of a short exact sequence. In the long exact sequence, "$`H(f)`$ is an isomorphism" and "the cone's homology is 0" are then the same statement. Step 2 proves the long exact sequence; Steps 3 to 5 build the cone and read off the criterion.

### Step 1: homology, chain maps and homotopy in any abelian category

**Homology makes sense.** Since $`d_n d_{n+1} = 0`$, the image of $`d_{n+1}`$ sits inside the kernel of $`d_n`$. The quotient is the cokernel of that inclusion, which exists in an abelian category.

**Chain maps act on homology.** If $`d\,f = f\,d`$, then f sends what d kills to what d kills, and what d hits to what d hits. So f passes to the quotients, and each $`H_n`$ is a functor.

**Homotopic maps act the same.** If $`f - g = dh + hd`$ and $`z`$ is a cycle, then $`(f - g)(z) = d(hz)`$, which is a boundary. So $`H(f) = H(g)`$. [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md) uses this to show Tor does not depend on the resolution.

**The homotopy category.** If $`f \simeq f'`$, then $`gf \simeq gf'`$, using the homotopy $`gh`$. So complexes, with chain maps counted up to homotopy, form a category $`K(\mathcal{A})`$, and homology is still a functor on it. A **homotopy equivalence** is a map with an inverse in $`K(\mathcal{A})`$. It is always a quasi-isomorphism, since homotopic maps act the same on homology.

### Step 2: a short exact sequence of complexes gives a long exact sequence

The proof applies the snake lemma once per degree to a well-chosen square of rows. No element of any object is needed.

For one complex C, the differential $`d_n`$ kills everything $`d_{n+1}`$ hits. It also lands inside the kernel of $`d_{n-1}`$. So it induces an arrow

```math
\bar d_n\colon \mathrm{coker}\, d_{n+1} \to \ker d_{n-1}, \qquad \ker \bar d_n = H_n(C), \qquad \mathrm{coker}\, \bar d_n = H_{n-1}(C)
```

**Read it aloud:** read the differential from "n-chains modulo boundaries" to "(n−1)-cycles". It kills exactly the homology in degree n, and it misses exactly the homology in degree n − 1.

Now take $`0 \to A \to B \to C \to 0`$. Cokernels keep the right end of a short exact row exact, and kernels keep the left end exact. That gives two exact rows, joined by the three arrows $`\bar d_n`$:

```math
\begin{array}{ccccccc} & \mathrm{coker}\, d^A_{n+1} & \to & \mathrm{coker}\, d^B_{n+1} & \to & \mathrm{coker}\, d^C_{n+1} & \to 0 \\ & \downarrow \bar d & & \downarrow \bar d & & \downarrow \bar d & \\ 0 \to & \ker d^A_{n-1} & \to & \ker d^B_{n-1} & \to & \ker d^C_{n-1} & \end{array}
```

The snake lemma joins the kernels and the cokernels of the downward arrows. By the line above, they are the homology objects:

```math
H_n(A) \to H_n(B) \to H_n(C) \xrightarrow{\;\delta\;} H_{n-1}(A) \to H_{n-1}(B) \to H_{n-1}(C)
```

Each six-term piece overlaps the next one in three terms, so the pieces splice into one long exact row.

<details>
<summary>Detailed proof: why the two rows are exact, and how δ is found</summary>

**The top row.** In each degree, $`A_n \to B_n \to C_n \to 0`$ is exact. Taking cokernels of the incoming differentials is right exact: an onto map stays onto, and exactness in the middle survives. So $`\mathrm{coker}\, d^A \to \mathrm{coker}\, d^B \to \mathrm{coker}\, d^C \to 0`$ is exact. The left arrow need not be one-to-one, and the snake lemma does not need it to be.

**The bottom row.** Dually, $`0 \to A_{n-1} \to B_{n-1} \to C_{n-1}`$ is exact, and taking kernels is left exact. So $`0 \to \ker d^A \to \ker d^B \to \ker d^C`$ is exact.

**The squares commute,** because the chain maps commute with d.

**The connecting map, by elements.** In modules, take a cycle c in $`C_n`$. Lift it to b in $`B_n`$ and apply d. Since c is a cycle, $`d\,b`$ maps to 0 in $`C_{n-1}`$, so $`d\,b`$ comes from a unique a in $`A_{n-1}`$. Then a is a cycle, and $`\delta[c] = [a]`$. The [Mayer-Vietoris and exact sequences](../../17-Topology/05-Homology/06-mayer-vietoris-and-long-exact-sequences.md) card runs this chase on chains of a space.

**Why element chases are allowed in any abelian category.** The Freyd–Mitchell embedding theorem places any small abelian category (one whose objects form a set) inside a category of modules. The embedding is an exact functor, one-to-one on arrows. So a chase proved for modules also holds in $`\mathcal{A}`$. Weibel (Sources) uses the theorem to justify such chases, and [Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md) gives its statement.

</details>

### Step 3: the cone is a complex, and it sits in a short exact sequence

**It is a complex.** Apply d twice:

```math
d\big(d(p, q)\big) = d\big(-dp,\; fp + dq\big) = \big(ddp,\; -f\,dp + d\,f\,p + ddq\big) = (0, 0)
```

The first entry vanishes because $`dd = 0`$ on P. The second vanishes because $`dd = 0`$ on Q and $`d\,f = f\,d`$. Without the minus sign the second entry would be $`2\,d\,f\,p`$, which is not 0 in general. That is the source of the 4 in When it holds.

**The short exact sequence.** In each degree, $`Q_n \to P_{n-1} \oplus Q_n \to P_{n-1}`$ is the inclusion $`\iota(q) = (0, q)`$ followed by the projection $`\pi(p, q) = p`$. Both are chain maps into and out of the cone:

- $`d(0, q) = (0, dq) = \iota(dq)`$;
- $`\pi\big(d(p, q)\big) = -dp`$, which is the differential of $`P[-1]`$ applied to p.

So $`0 \to Q \xrightarrow{\iota} \mathrm{Cone}(f) \xrightarrow{\pi} P[-1] \to 0`$ is a short exact sequence of complexes. Since $`H_n(P[-1]) = H_{n-1}(P)`$, Step 2 gives

```math
\cdots \to H_n(Q) \to H_n(\mathrm{Cone}\, f) \to H_{n-1}(P) \xrightarrow{\;\delta\;} H_{n-1}(Q) \to H_{n-1}(\mathrm{Cone}\, f) \to \cdots
```

### Step 4: the connecting map is H(f)

Run the chase from Step 2. Take a cycle p in $`P_{n-1}`$.

1. Lift it through π: take $`(p, 0)`$ in the cone.
2. Apply d: $`d(p, 0) = (-dp,\; fp) = (0,\; fp)`$, since p is a cycle.
3. Pull back through ι: $`(0, fp) = \iota(fp)`$.

So $`\delta[p] = [f\,p]`$: the connecting map is $`H_{n-1}(f)`$.

On the example, the class of 1 in $`H_0(P) = \mathbb{Z}/2`$ lifts to $`(1, 0)`$ in degree 1 of the cone. The cone's $`d_1`$ sends it to 1 in $`Q_0`$, which is $`f_0(1)`$. So δ sends the class of 1 to the class of 1: the identity of $`\mathbb{Z}/2`$.

### Step 5: the cone criterion

**If the cone is exact,** every $`H_n(\mathrm{Cone}\, f)`$ is 0. Then each stretch of the long row reads $`0 \to H_{n-1}(P) \xrightarrow{\delta} H_{n-1}(Q) \to 0`$, so δ, which is $`H_{n-1}(f)`$, is an isomorphism.

**If every $`H(f)`$ is an isomorphism,** look at $`H_n(\mathrm{Cone}\, f)`$ in the row.

- The arrow into it, from $`H_n(Q)`$, has as kernel the image of the δ before it. That δ is onto, so the arrow in is zero.
- The arrow out of it, to $`H_{n-1}(P)`$, has as image the kernel of the δ after it. That δ is one-to-one, so the arrow out is zero.
- Exactness at $`H_n(\mathrm{Cone}\, f)`$: the kernel of the arrow out is everything, and it equals the image of the arrow in, which is 0.

So $`H_n(\mathrm{Cone}\, f) = 0`$ for every n.

### Step 6: exact is not contractible

A complex is **contractible** when its identity map is homotopic to zero. A contractible complex is exact, by Step 1. The cone of an identity map is contractible: with $`h(p, q) = (q, 0)`$,

```math
(dh + hd)(p, q) = d(q, 0) + h(-dp,\; p + dq) = (-dq,\; q) + (p + dq,\; 0) = (p, q)
```

The checks multiply out these matrices for $`\mathrm{Cone}(1_P)`$, the cone of the identity map of P.

Our cone is exact but not contractible. A contraction would split the short exact sequence $`0 \to \mathbb{Z} \to \mathbb{Z} \to \mathbb{Z}/2 \to 0`$ in degrees 2, 1, 0. That needs a section of "mod 2", an arrow $`\mathbb{Z}/2 \to \mathbb{Z}`$ sending 1 to an odd number y with $`2y = 0`$. Only $`y = 0`$ has $`2y = 0`$.

The same equation stops f from having a homotopy inverse. A chain map $`g\colon Q \to P`$ needs $`g_0\colon \mathbb{Z}/2 \to \mathbb{Z}`$, and the only one is 0. Then $`g f = 0`$, and $`H_0(g f) = 0`$ is not the identity of $`\mathbb{Z}/2`$. So f is a quasi-isomorphism and is not an isomorphism in $`K(\mathcal{A})`$. [Derived categories](09-derived-categories.md) builds the category where it becomes one.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`H_1(P)`$ | what times 2 kills in $`\mathbb{Z}`$ | 0 |
| $`H_0(P)`$ | $`\mathbb{Z}`$ modulo the doubles | $`\mathbb{Z}/2`$ |
| $`H_0(Q)`$ | nothing comes in, nothing goes out | $`\mathbb{Z}/2`$ |
| $`H_0(f)`$ | the class of 1 goes to $`1 \bmod 2`$ | the identity: f is a quasi-isomorphism |
| cone, degree 2 | $`P_1`$ | $`\mathbb{Z}`$ |
| cone, degree 1 | $`P_0 \oplus Q_1 = \mathbb{Z} \oplus 0`$ | $`\mathbb{Z}`$ |
| cone, degree 0 | $`P_{-1} \oplus Q_0 = 0 \oplus \mathbb{Z}/2`$ | $`\mathbb{Z}/2`$ |
| $`d_2`$ | $`-d_1^P`$ | times −2 |
| $`d_1`$ | $`f_0`$ on the P part | reduce mod 2 |
| $`d_1 d_2`$ | $`-2a \bmod 2`$, for any whole number a | 0 |
| $`H_2`$ of the cone | what times −2 kills | 0 |
| $`H_1`$ of the cone | mod 2 kills the even numbers, and each is −2y | 0 |
| $`H_0`$ of the cone | mod 2 hits 0 and 1 | 0 |
| δ on the class of 1 | lift to (1, 0), apply $`d_1`$, get 1 in $`Q_0`$ | **$`\delta = H_0(f)`$, and the cone is exact** |
| maps back, $`\mathbb{Z}/2 \to \mathbb{Z}`$ | $`2y = 0`$ | only y = 0: no homotopy inverse |

The parity bit and its recipe carry the same homology, and the cone confirms it in one check. Up to homotopy they still differ.

**The house example.** Over $`R = \mathbb{F}_2[x]/(x^2)`$, the module $`\mathbb{F}_2`$ ($`R`$ with x set to 0) has the free resolution $`\cdots \to R \xrightarrow{x} R \xrightarrow{x} R \to \mathbb{F}_2`$. That resolution never stops, which is why Ext of $`\mathbb{F}_2`$ with itself is $`\mathbb{F}_2`$ in every degree ([Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md)). The cone sees why it cannot stop. Cut the resolution at length k and map it to $`\mathbb{F}_2`$ by $`\varepsilon\colon R \to \mathbb{F}_2`$, the map that sets x = 0. The cone then has homology $`\mathbb{F}_2`$ in degree $`k + 1`$ and nothing else. That leftover is the element x at the top, which the missing next map would have hit.

| Cut at length k | Cone homology dimensions, degrees 0 to k + 1 |
| --- | --- |
| 1 | 0, 0, 1 |
| 2 | 0, 0, 0, 1 |
| 3 | 0, 0, 0, 0, 1 |

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop the minus sign on $`d\,p`$ in the cone | cone of the identity of P has $`d_1 d_2 = 4`$ | the differentials no longer compose to zero, so there is no homology to take |
| Drop $`P_1`$, so f is "mod 2" from $`\mathbb{Z}`$ alone | cone homology $`\mathbb{Z}`$ in degree 1, 0 in degree 0 | without the relation "doubles are zero", $`H_0(P) = \mathbb{Z}`$ does not match $`\mathbb{Z}/2`$ |
| Compare groups, not the map: take $`f = 0`$ | cone homology 0, $`\mathbb{Z}/2`$, $`\mathbb{Z}/2`$ in degrees 2, 1, 0 | both sides have $`\mathbb{Z}/2`$, but the zero map does not match them |
| Cut the house resolution at length 3 | one $`\mathbb{F}_2`$ in degree 4 of the cone | a finite free resolution of $`\mathbb{F}_2`$ over $`R`$ always leaves x uncovered at the top |

---

## Code, from first principles, and it actually runs

The code stores a complex as a list of cyclic groups in each degree, with integer matrices for the differentials. It builds the cone from the formula and decides "f is a quasi-isomorphism" by three independent roads. Road 1 computes $`H(P)`$ and $`H(Q)`$ and asks whether $`H(f)`$ is an isomorphism. Road 2 computes the homology of the cone. Road 3 checks exactness of the cone element by element on a window of integers. It also multiplies out the contraction of the cone of the identity and rules out maps back from $`\mathbb{Z}/2`$. The house example's cone homology is found two ways: by ranks over $`\mathbb{F}_2`$, and by counting every vector.

### Python

```python
# Complexes, chain homotopy and mapping cones -- the check behind the card.
# Only gcd is imported.  A complex is two dicts: degree n -> the list of cyclic
# summands of C_n (0 stands for Z, m for Z/m), and n -> the integer matrix of
# d_n : C_n -> C_(n-1).  The cone of f : P -> Q is built from the formula, and
# "f is a quasi-isomorphism" is decided twice: through H(f), and through H(cone).
from math import gcd
DEG = range(-1, 6)

def zero(r, c): return [[0] * c for _ in range(r)]
def mul(A, B, r, k, c): return [[sum(A[i][t] * B[t][j] for t in range(k)) for j in range(c)] for i in range(r)]
def red(x, m): return x % m if m else x
def ob(C, n): return C[0].get(n, [])
def dm(C, n): return C[1].get(n, zero(len(ob(C, n - 1)), len(ob(C, n))))
def fm(f, P, Q, n): return f.get(n, zero(len(ob(Q, n)), len(ob(P, n))))
def name(o): return {0: "Z", 1: "0"}.get(o, f"Z/{o}")
def yn(b): return "yes" if b else "no"

def cone(P, Q, f, s=-1):                 # cone_n = P_(n-1) + Q_n, d(p, q) = (s dp, f p + dq)
    obj, d = {n: ob(P, n - 1) + ob(Q, n) for n in DEG}, {}
    for n in DEG:
        a, b, c, e = len(ob(P, n - 2)), len(ob(Q, n - 1)), len(ob(P, n - 1)), len(ob(Q, n))
        A, F, B = dm(P, n - 1), fm(f, P, Q, n - 1), dm(Q, n)
        d[n] = [[s * A[i][j] for j in range(c)] + [0] * e for i in range(a)] + [F[i] + B[i] for i in range(b)]
    return obj, d

def dd(C, n):                            # d_(n-1) d_n, reduced in the target's summands
    t = ob(C, n - 2)
    M = mul(dm(C, n - 1), dm(C, n), len(t), len(ob(C, n - 1)), len(ob(C, n)))
    return [[red(x, t[i]) for x in row] for i, row in enumerate(M)]

def H(C, n):                             # homology of a complex with one summand per degree
    if not ob(C, n): return 1, 0
    m, t, s = ob(C, n)[0], ob(C, n - 1), ob(C, n + 1)
    b, nn = (dm(C, n)[0][0], t[0]) if t else (0, 1)
    a = dm(C, n + 1)[0][0] if s else 0
    g = (1 if b == 0 else 0) if nn == 0 else nn // gcd(nn, b)
    k, i = gcd(g, m), gcd(a, m)          # kernel = <k>, image = <i>, inside Z/m
    return ((1 if k == 0 else 0) if i == 0 else i // k), k

def Hf(P, Q, f, n):                      # is H_n(f) an isomorphism?
    (oP, kP), (oQ, kQ) = H(P, n), H(Q, n)
    if oP == 1 or oQ == 1: return oP == oQ
    c = red(f[n][0][0] * kP, ob(Q, n)[0]) // kQ
    return oP == oQ and gcd(c, oQ) == 1

def rank2(M):                            # rank over F2, by an xor basis
    basis = []
    for row in M:
        v = sum((x % 2) << j for j, x in enumerate(row))
        for u in basis: v = min(v, v ^ u)
        if v: basis.append(v); basis.sort(reverse=True)
    return len(basis)

def count2(M, c):                        # brute force: sizes of kernel and image over F2
    imgs = [tuple(sum(r[j] * ((v >> j) & 1) for j in range(c)) % 2 for r in M) for v in range(2 ** c)]
    return sum(1 for w in imgs if not any(w)), len(set(imgs))

P = ({1: [0], 0: [0]}, {1: [[2]]})       # Z --times 2--> Z, degrees 1 and 0
Q = ({0: [2]}, {})                       # Z/2 in degree 0
f = {0: [[1]]}                           # reduction mod 2
C = cone(P, Q, f)
hp, hq, hc = [name(H(P, n)[0]) for n in (1, 0)], [name(H(Q, n)[0]) for n in (1, 0)], [name(H(C, n)[0]) for n in (2, 1, 0)]
quasi_by_Hf = all(Hf(P, Q, f, n) for n in DEG)
quasi_by_cone = all(H(C, n)[0] == 1 for n in DEG)
print("P: Z -> Z, times 2, degrees 1 and 0.  Q: Z/2 in degree 0.  f_0: reduction mod 2")
print(f"H(P) in degrees 1, 0: {hp};  H(Q): {hq}")
print(f"road 1, H(f) an isomorphism in every degree: {yn(quasi_by_Hf)}")
print(f"cone, degrees 2, 1, 0: {[name(ob(C, n)[0]) for n in (2, 1, 0)]}; d_2 = {C[1][2]}, d_1 = {C[1][1]}")
print(f"cone d o d = 0 in every degree: {yn(all(not any(map(any, dd(C, n))) for n in DEG))}")
print(f"road 2, H(cone) in degrees 2, 1, 0: {hc}")
W, a2, a1, m0 = range(-12, 13), C[1][2][0][0], C[1][1][0][0], ob(C, 0)[0]   # read off the cone
kerw = [x for x in W if a2 * x == 0]
hit = all(any(a2 * y == x for y in range(-6, 7)) for x in W if red(a1 * x, m0) == 0)
hits = sorted({red(a1 * x, m0) for x in W})
print(f"road 3, elements -12..12: ker(d_2) = {kerw}; every x with d_1 x = 0 is d_2 y: {yn(hit)}; d_1 hits {hits}")
up = C[1][1][0][0] * 1                   # chase: cycle 1 in P_0, lifted to (1, 0) in cone_1
print(f"chase: class of 1 in H_0(P) -> (1, 0) in cone_1 -> d gives {up} in Q_0 = f_0(1) = {f[0][0][0]}")
Ci = cone(P, P, {n: [[1]] for n in (0, 1)})
def hmat(n):                             # h(p, q) = (q, 0) : P_(n-1) + P_n -> P_n + P_(n+1)
    a, b, c = len(ob(P, n - 1)), len(ob(P, n)), len(ob(P, n + 1))
    return [[1 if j == a + i else 0 for j in range(a + b)] for i in range(b)] + zero(c, a + b)
def homotopy_ok(n):
    r = len(ob(Ci, n))
    L = mul(dm(Ci, n + 1), hmat(n), r, len(ob(Ci, n + 1)), r)
    R = mul(hmat(n - 1), dm(Ci, n), r, len(ob(Ci, n - 1)), r)
    return all(L[i][j] + R[i][j] == (i == j) for i in range(r) for j in range(r))
print(f"cone of the identity of P, dh + hd = 1 in every degree: {yn(all(homotopy_ok(n) for n in DEG))}")
back = [y for y in range(-6, 7) if 2 * y == 0]
print(f"maps Z/2 -> Z: y with 2y = 0, y in -6..6: {back}; so g = 0 is the only chain map Q -> P")
gf = sorted({red(y * f[0][0][0], H(P, 0)[0]) for y in back})   # H_0(g f) on the class of 1, every g
print(f"H_0(g o f) on the class of 1, over every g: {gf}; quasi-isomorphism with no homotopy inverse: {yn(quasi_by_Hf and 1 not in gf)}")
print(f"a section of mod 2 is the same map Z/2 -> Z: only {back}; the cone is exact, not contractible")
X, E = [[0, 0], [1, 0]], [[1, 0]]        # times x on F2[x]/(x^2), basis 1, x; and x -> 0
house = []
for k in (1, 2, 3):
    Pk = ({n: [2, 2] for n in range(k + 1)}, {n: X for n in range(1, k + 1)})
    T, hres = cone(Pk, Q, {0: E}), [2 - rank2(dm(Pk, n)) - rank2(dm(Pk, n + 1)) for n in range(k + 1)]
    ranks = [len(ob(T, n)) - rank2(dm(T, n)) - rank2(dm(T, n + 1)) for n in range(k + 2)]
    counts = []
    for n in range(k + 2):
        kz, _ = count2(dm(T, n), len(ob(T, n)))
        _, im = count2(dm(T, n + 1), len(ob(T, n + 1)))
        counts.append((kz // im).bit_length() - 1)
    house.append((k, ranks, counts, hres))
    print(f"house, cut at length {k}: resolution H dims {hres}; cone H dims, degrees 0..{k + 1}: rank {ranks}, count {counts}")
Cs = cone(P, P, {n: [[1]] for n in (0, 1)}, s=1)
print(f"mistake 1, no minus on dP: cone of the identity, d_1 d_2 = {dd(Cs, 2)}, not zero")
P0 = ({0: [0]}, {})
C0 = cone(P0, Q, f)
print(f"mistake 2, drop P_1 (f: Z -> Z/2 alone): H(cone) in degrees 1, 0: {[name(H(C0, n)[0]) for n in (1, 0)]}")
hz = [name(H(cone(P, Q, {}), n)[0]) for n in (2, 1, 0)]
print(f"mistake 3, the zero map P -> Q, same groups both sides: H(cone) in degrees 2, 1, 0: {hz}")
assert hp == ["0", "Z/2"] and hq == ["0", "Z/2"]                         # by hand: H_0(P) = Z/2Z
assert C[0][2] == [0] and C[0][1] == [0] and C[0][0] == [2] and C[1][2] == [[-2]] and C[1][1] == [[1]]
assert quasi_by_Hf and quasi_by_cone and hc == ["0", "0", "0"]           # two roads agree
assert kerw == [0] and hit and hits == [0, 1] and back == [0] and gf == [0] and up % 2 == f[0][0][0]
assert all(homotopy_ok(n) for n in DEG)
assert all(r == c == [0] * (k + 1) + [1] and h == [1] + [0] * (k - 1) + [1] for k, r, c, h in house)           # one F2 left, at the top
assert dd(Cs, 2) == [[4]] and name(H(C0, 1)[0]) == "Z" and not all(Hf(P0, Q, f, n) for n in DEG)
assert hz == ["0", "Z/2", "Z/2"] and not all(Hf(P, Q, {0: [[0]]}, n) for n in DEG)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
P: Z -> Z, times 2, degrees 1 and 0.  Q: Z/2 in degree 0.  f_0: reduction mod 2
H(P) in degrees 1, 0: ['0', 'Z/2'];  H(Q): ['0', 'Z/2']
road 1, H(f) an isomorphism in every degree: yes
cone, degrees 2, 1, 0: ['Z', 'Z', 'Z/2']; d_2 = [[-2]], d_1 = [[1]]
cone d o d = 0 in every degree: yes
road 2, H(cone) in degrees 2, 1, 0: ['0', '0', '0']
road 3, elements -12..12: ker(d_2) = [0]; every x with d_1 x = 0 is d_2 y: yes; d_1 hits [0, 1]
chase: class of 1 in H_0(P) -> (1, 0) in cone_1 -> d gives 1 in Q_0 = f_0(1) = 1
cone of the identity of P, dh + hd = 1 in every degree: yes
maps Z/2 -> Z: y with 2y = 0, y in -6..6: [0]; so g = 0 is the only chain map Q -> P
H_0(g o f) on the class of 1, over every g: [0]; quasi-isomorphism with no homotopy inverse: yes
a section of mod 2 is the same map Z/2 -> Z: only [0]; the cone is exact, not contractible
house, cut at length 1: resolution H dims [1, 1]; cone H dims, degrees 0..2: rank [0, 0, 1], count [0, 0, 1]
house, cut at length 2: resolution H dims [1, 0, 1]; cone H dims, degrees 0..3: rank [0, 0, 0, 1], count [0, 0, 0, 1]
house, cut at length 3: resolution H dims [1, 0, 0, 1]; cone H dims, degrees 0..4: rank [0, 0, 0, 0, 1], count [0, 0, 0, 0, 1]
mistake 1, no minus on dP: cone of the identity, d_1 d_2 = [[4]], not zero
mistake 2, drop P_1 (f: Z -> Z/2 alone): H(cone) in degrees 1, 0: ['Z', '0']
mistake 3, the zero map P -> Q, same groups both sides: H(cone) in degrees 2, 1, 0: ['0', 'Z/2', 'Z/2']
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Complexes, chain homotopy and mapping cones -- the same check as the Python,
// in Rust, no crates.  A complex maps each degree n to the cyclic summands of
// C_n (0 stands for Z, m for Z/m) and to the integer matrix of d_n.  The cone of
// f : P -> Q is built from the formula, and "f is a quasi-isomorphism" is
// decided twice: through H(f), and through H(cone).
use std::collections::BTreeMap;
type M = Vec<Vec<i64>>;
#[derive(Clone)]
struct Cx { obj: BTreeMap<i64, Vec<i64>>, d: BTreeMap<i64, M> }
const DEG: std::ops::Range<i64> = -1..6;

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn zero(r: usize, c: usize) -> M { vec![vec![0; c]; r] }
fn mul(a: &M, b: &M, r: usize, k: usize, c: usize) -> M {
    (0..r).map(|i| (0..c).map(|j| (0..k).map(|t| a[i][t] * b[t][j]).sum()).collect()).collect()
}
fn red(x: i64, m: i64) -> i64 { if m != 0 { x.rem_euclid(m) } else { x } }
fn ob(c: &Cx, n: i64) -> Vec<i64> { c.obj.get(&n).cloned().unwrap_or_default() }
fn dm(c: &Cx, n: i64) -> M { c.d.get(&n).cloned().unwrap_or_else(|| zero(ob(c, n - 1).len(), ob(c, n).len())) }
fn fm(f: &BTreeMap<i64, M>, p: &Cx, q: &Cx, n: i64) -> M {
    f.get(&n).cloned().unwrap_or_else(|| zero(ob(q, n).len(), ob(p, n).len()))
}
fn name(o: i64) -> String { match o { 0 => "Z".into(), 1 => "0".into(), _ => format!("Z/{}", o) } }
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn strs(v: &[String]) -> String { format!("[{}]", v.iter().map(|s| format!("'{}'", s)).collect::<Vec<_>>().join(", ")) }
fn ints(v: &[i64]) -> String { format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn mat(m: &M) -> String { format!("[{}]", m.iter().map(|r| ints(r)).collect::<Vec<_>>().join(", ")) }
fn cx(obj: &[(i64, Vec<i64>)], d: &[(i64, M)]) -> Cx {
    Cx { obj: obj.iter().cloned().collect(), d: d.iter().cloned().collect() }
}

fn cone(p: &Cx, q: &Cx, f: &BTreeMap<i64, M>, s: i64) -> Cx {   // cone_n = P_(n-1) + Q_n
    let mut c = Cx { obj: BTreeMap::new(), d: BTreeMap::new() };
    for n in DEG {
        let mut o = ob(p, n - 1); o.extend(ob(q, n)); c.obj.insert(n, o);
        let (a, b, cc, e) = (ob(p, n - 2).len(), ob(q, n - 1).len(), ob(p, n - 1).len(), ob(q, n).len());
        let (am, fmx, bm) = (dm(p, n - 1), fm(f, p, q, n - 1), dm(q, n));
        let mut rows: M = (0..a).map(|i| { let mut r: Vec<i64> = (0..cc).map(|j| s * am[i][j]).collect(); r.extend(vec![0; e]); r }).collect();
        for i in 0..b { let mut r = fmx[i].clone(); r.extend(bm[i].iter().cloned()); rows.push(r); }
        c.d.insert(n, rows);
    }
    c
}

fn dd(c: &Cx, n: i64) -> M {                 // d_(n-1) d_n, reduced in the target's summands
    let t = ob(c, n - 2);
    let m = mul(&dm(c, n - 1), &dm(c, n), t.len(), ob(c, n - 1).len(), ob(c, n).len());
    m.iter().enumerate().map(|(i, r)| r.iter().map(|&x| red(x, t[i])).collect()).collect()
}
fn dd_zero(c: &Cx, n: i64) -> bool { dd(c, n).iter().all(|r| r.iter().all(|&x| x == 0)) }

fn h(c: &Cx, n: i64) -> (i64, i64) {         // homology with one summand per degree
    if ob(c, n).is_empty() { return (1, 0); }
    let (m, t, s) = (ob(c, n)[0], ob(c, n - 1), ob(c, n + 1));
    let (b, nn) = if !t.is_empty() { (dm(c, n)[0][0], t[0]) } else { (0, 1) };
    let a = if !s.is_empty() { dm(c, n + 1)[0][0] } else { 0 };
    let g = if nn == 0 { if b == 0 { 1 } else { 0 } } else { nn / gcd(nn, b) };
    let (k, i) = (gcd(g, m), gcd(a, m));     // kernel = <k>, image = <i>, inside Z/m
    (if i == 0 { if k == 0 { 1 } else { 0 } } else { i / k }, k)
}

fn hf(p: &Cx, q: &Cx, f: &BTreeMap<i64, M>, n: i64) -> bool {   // is H_n(f) an isomorphism?
    let ((op, kp), (oq, kq)) = (h(p, n), h(q, n));
    if op == 1 || oq == 1 { return op == oq; }
    let c = red(f[&n][0][0] * kp, ob(q, n)[0]) / kq;
    op == oq && gcd(c, oq) == 1
}

fn rank2(m: &M) -> usize {                   // rank over F2, by an xor basis
    let mut basis: Vec<u64> = vec![];
    for row in m {
        let mut v: u64 = row.iter().enumerate().map(|(j, &x)| (x.rem_euclid(2) as u64) << j).sum();
        for &u in &basis { v = v.min(v ^ u); }
        if v != 0 { basis.push(v); basis.sort_by(|a, b| b.cmp(a)); }
    }
    basis.len()
}

fn count2(m: &M, c: usize) -> (usize, usize) { // brute force: kernel and image sizes over F2
    let imgs: Vec<Vec<i64>> = (0..1u64 << c).map(|v| m.iter().map(|r|
        (0..c).map(|j| r[j] * ((v >> j) & 1) as i64).sum::<i64>().rem_euclid(2)).collect()).collect();
    let mut set = imgs.clone(); set.sort(); set.dedup();
    (imgs.iter().filter(|w| w.iter().all(|&x| x == 0)).count(), set.len())
}

fn main() {
    let p = cx(&[(1, vec![0]), (0, vec![0])], &[(1, vec![vec![2]])]);
    let q = cx(&[(0, vec![2])], &[]);
    let f: BTreeMap<i64, M> = [(0, vec![vec![1]])].into_iter().collect();
    let c = cone(&p, &q, &f, -1);
    let hp: Vec<String> = [1, 0].iter().map(|&n| name(h(&p, n).0)).collect();
    let hq: Vec<String> = [1, 0].iter().map(|&n| name(h(&q, n).0)).collect();
    let hc: Vec<String> = [2, 1, 0].iter().map(|&n| name(h(&c, n).0)).collect();
    let by_hf = DEG.clone().all(|n| hf(&p, &q, &f, n));
    let by_cone = DEG.clone().all(|n| h(&c, n).0 == 1);
    println!("P: Z -> Z, times 2, degrees 1 and 0.  Q: Z/2 in degree 0.  f_0: reduction mod 2");
    println!("H(P) in degrees 1, 0: {};  H(Q): {}", strs(&hp), strs(&hq));
    println!("road 1, H(f) an isomorphism in every degree: {}", yn(by_hf));
    let co: Vec<String> = [2, 1, 0].iter().map(|&n| name(ob(&c, n)[0])).collect();
    println!("cone, degrees 2, 1, 0: {}; d_2 = {}, d_1 = {}", strs(&co), mat(&c.d[&2]), mat(&c.d[&1]));
    println!("cone d o d = 0 in every degree: {}", yn(DEG.clone().all(|n| dd_zero(&c, n))));
    println!("road 2, H(cone) in degrees 2, 1, 0: {}", strs(&hc));
    let (a2, a1, m0) = (c.d[&2][0][0], c.d[&1][0][0], ob(&c, 0)[0]);   // read off the cone
    let kerw: Vec<i64> = (-12..13).filter(|x| a2 * x == 0).collect();
    let hit = (-12..13i64).filter(|&x| red(a1 * x, m0) == 0).all(|x| (-6..7).any(|y| a2 * y == x));
    let mut par: Vec<i64> = (-12..13i64).map(|x| red(a1 * x, m0)).collect(); par.sort(); par.dedup();
    println!("road 3, elements -12..12: ker(d_2) = {}; every x with d_1 x = 0 is d_2 y: {}; d_1 hits {}", ints(&kerw), yn(hit), ints(&par));
    let up = c.d[&1][0][0] * 1;              // chase: cycle 1 in P_0, lifted to (1, 0) in cone_1
    println!("chase: class of 1 in H_0(P) -> (1, 0) in cone_1 -> d gives {} in Q_0 = f_0(1) = {}", up, f[&0][0][0]);
    let id: BTreeMap<i64, M> = [(0, vec![vec![1]]), (1, vec![vec![1]])].into_iter().collect();
    let ci = cone(&p, &p, &id, -1);
    let hmat = |n: i64| -> M {               // h(p, q) = (q, 0) : P_(n-1) + P_n -> P_n + P_(n+1)
        let (a, b, cc) = (ob(&p, n - 1).len(), ob(&p, n).len(), ob(&p, n + 1).len());
        let mut r: M = (0..b).map(|i| (0..a + b).map(|j| if j == a + i { 1 } else { 0 }).collect()).collect();
        r.extend(zero(cc, a + b)); r
    };
    let homotopy_ok = |n: i64| -> bool {
        let r = ob(&ci, n).len();
        let l = mul(&dm(&ci, n + 1), &hmat(n), r, ob(&ci, n + 1).len(), r);
        let rr = mul(&hmat(n - 1), &dm(&ci, n), r, ob(&ci, n - 1).len(), r);
        (0..r).all(|i| (0..r).all(|j| l[i][j] + rr[i][j] == (i == j) as i64))
    };
    println!("cone of the identity of P, dh + hd = 1 in every degree: {}", yn(DEG.clone().all(|n| homotopy_ok(n))));
    let back: Vec<i64> = (-6..7).filter(|y| 2 * y == 0).collect();
    println!("maps Z/2 -> Z: y with 2y = 0, y in -6..6: {}; so g = 0 is the only chain map Q -> P", ints(&back));
    let mut gf: Vec<i64> = back.iter().map(|y| red(y * f[&0][0][0], h(&p, 0).0)).collect(); gf.sort(); gf.dedup();
    println!("H_0(g o f) on the class of 1, over every g: {}; quasi-isomorphism with no homotopy inverse: {}", ints(&gf), yn(by_hf && !gf.contains(&1)));
    println!("a section of mod 2 is the same map Z/2 -> Z: only {}; the cone is exact, not contractible", ints(&back));
    let (x, e): (M, M) = (vec![vec![0, 0], vec![1, 0]], vec![vec![1, 0]]);
    let mut house_ok = true;
    for k in 1..4i64 {
        let pk = Cx { obj: (0..k + 1).map(|n| (n, vec![2, 2])).collect(), d: (1..k + 1).map(|n| (n, x.clone())).collect() };
        let t = cone(&pk, &q, &[(0, e.clone())].into_iter().collect(), -1);
        let hres: Vec<i64> = (0..k + 1).map(|n| 2 - (rank2(&dm(&pk, n)) + rank2(&dm(&pk, n + 1))) as i64).collect();
        let mut wres = vec![1]; wres.extend(vec![0; k as usize - 1]); wres.push(1);
        let ranks: Vec<i64> = (0..k + 2).map(|n| (ob(&t, n).len() - rank2(&dm(&t, n)) - rank2(&dm(&t, n + 1))) as i64).collect();
        let counts: Vec<i64> = (0..k + 2).map(|n| {
            let (kz, _) = count2(&dm(&t, n), ob(&t, n).len());
            let (_, im) = count2(&dm(&t, n + 1), ob(&t, n + 1).len());
            ((kz / im) as u64).trailing_zeros() as i64
        }).collect();
        let mut want = vec![0; k as usize + 1]; want.push(1);
        house_ok &= ranks == want && counts == want && hres == wres;
        println!("house, cut at length {}: resolution H dims {}; cone H dims, degrees 0..{}: rank {}, count {}", k, ints(&hres), k + 1, ints(&ranks), ints(&counts));
    }
    let cs = cone(&p, &p, &id, 1);
    println!("mistake 1, no minus on dP: cone of the identity, d_1 d_2 = {}, not zero", mat(&dd(&cs, 2)));
    let p0 = cx(&[(0, vec![0])], &[]);
    let c0 = cone(&p0, &q, &f, -1);
    let h0: Vec<String> = [1, 0].iter().map(|&n| name(h(&c0, n).0)).collect();
    println!("mistake 2, drop P_1 (f: Z -> Z/2 alone): H(cone) in degrees 1, 0: {}", strs(&h0));
    let hz: Vec<String> = [2, 1, 0].iter().map(|&n| name(h(&cone(&p, &q, &BTreeMap::new(), -1), n).0)).collect();
    println!("mistake 3, the zero map P -> Q, same groups both sides: H(cone) in degrees 2, 1, 0: {}", strs(&hz));
    assert!(hp == ["0", "Z/2"] && hq == ["0", "Z/2"]);                       // by hand: H_0(P) = Z/2Z
    assert!(c.obj[&2] == vec![0] && c.obj[&1] == vec![0] && c.obj[&0] == vec![2]);
    assert!(c.d[&2] == vec![vec![-2]] && c.d[&1] == vec![vec![1]]);
    assert!(by_hf && by_cone && hc == ["0", "0", "0"]);                     // two roads agree
    assert!(kerw == vec![0] && hit && par == vec![0, 1] && back == vec![0] && gf == vec![0] && up % 2 == f[&0][0][0]);
    assert!(DEG.clone().all(|n| homotopy_ok(n)) && house_ok);              // one F2 left, at the top
    assert!(dd(&cs, 2) == vec![vec![4]] && h0[0] == "Z" && !DEG.clone().all(|n| hf(&p0, &q, &f, n)));
    let f0: BTreeMap<i64, M> = [(0, vec![vec![0]])].into_iter().collect();
    assert!(hz == ["0", "Z/2", "Z/2"] && !DEG.clone().all(|n| hf(&p, &q, &f0, n)));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
P: Z -> Z, times 2, degrees 1 and 0.  Q: Z/2 in degree 0.  f_0: reduction mod 2
H(P) in degrees 1, 0: ['0', 'Z/2'];  H(Q): ['0', 'Z/2']
road 1, H(f) an isomorphism in every degree: yes
cone, degrees 2, 1, 0: ['Z', 'Z', 'Z/2']; d_2 = [[-2]], d_1 = [[1]]
cone d o d = 0 in every degree: yes
road 2, H(cone) in degrees 2, 1, 0: ['0', '0', '0']
road 3, elements -12..12: ker(d_2) = [0]; every x with d_1 x = 0 is d_2 y: yes; d_1 hits [0, 1]
chase: class of 1 in H_0(P) -> (1, 0) in cone_1 -> d gives 1 in Q_0 = f_0(1) = 1
cone of the identity of P, dh + hd = 1 in every degree: yes
maps Z/2 -> Z: y with 2y = 0, y in -6..6: [0]; so g = 0 is the only chain map Q -> P
H_0(g o f) on the class of 1, over every g: [0]; quasi-isomorphism with no homotopy inverse: yes
a section of mod 2 is the same map Z/2 -> Z: only [0]; the cone is exact, not contractible
house, cut at length 1: resolution H dims [1, 1]; cone H dims, degrees 0..2: rank [0, 0, 1], count [0, 0, 1]
house, cut at length 2: resolution H dims [1, 0, 1]; cone H dims, degrees 0..3: rank [0, 0, 0, 1], count [0, 0, 0, 1]
house, cut at length 3: resolution H dims [1, 0, 0, 1]; cone H dims, degrees 0..4: rank [0, 0, 0, 0, 1], count [0, 0, 0, 0, 1]
mistake 1, no minus on dP: cone of the identity, d_1 d_2 = [[4]], not zero
mistake 2, drop P_1 (f: Z -> Z/2 alone): H(cone) in degrees 1, 0: ['Z', '0']
mistake 3, the zero map P -> Q, same groups both sides: H(cone) in degrees 2, 1, 0: ['0', 'Z/2', 'Z/2']
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves both theorems for every abelian category, the missing map back, and the example's arithmetic on a window of integers.

- Take a short exact sequence of complexes $`0 \to A \to B \to C \to 0`$. Then a connecting map δ makes the long row of homology exact at every place.
- Take a chain map f between complexes, with its cone as in The formula. Then f is a quasi-isomorphism exactly when the cone is exact.
- The only map $`\mathbb{Z}/2 \to \mathbb{Z}`$ that respects addition is 0.
- Take a whole number a from −12 to 12. Then the cone's $`d_1 d_2`$ sends a to $`-2a \bmod 2`$, which is 0.
- Take x from −12 to 12 with $`x \bmod 2 = 0`$. Then $`x = -2y`$ for some y from −6 to 6.
- Among the whole numbers from −12 to 12, times −2 kills only 0.
- Take y from −6 to 6 with $`2y = 0`$. Then $`y = 0`$.
- Drop the minus sign on $`d\,p`$ in the cone of the identity of P. Then $`d_1 d_2 = 2 \cdot 2 = 4`$.
- Take "times x" on the house ring R, in the basis 1, x. Then its matrix squares to 0.

The homology tables, the contraction of the identity's cone and the house cones are left to the Python and Rust checks.

```lean
-- Complexes in an abelian category: a short exact sequence of chain complexes gives a long exact homology sequence, and a chain map is a quasi-isomorphism exactly when its mapping cone is exact.
import Mathlib.Algebra.Homology.HomotopyCofiber
import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.QuasiIso
import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.Interval
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Homology.CochainComplexOpposite
import Mathlib.Algebra.Homology.HomotopyCategory.Acyclic
import Mathlib.Algebra.Homology.HomotopyCategory.Pretriangulated

open CategoryTheory CategoryTheory.Limits

variable {C : Type*} [Category C] [Abelian C]

theorem cochain_quasiIso_iff_acyclic {K L : CochainComplex C ℤ} (φ : K ⟶ L) :
    QuasiIso φ ↔ (HomologicalComplex.homotopyCofiber φ).Acyclic := by
  have := (HomotopyCategory.subcategoryAcyclic C).trW_iff_of_distinguished _
    (HomotopyCategory.mappingCone_triangleh_distinguished φ)
  rw [← HomotopyCategory.quasiIso_eq_trW_subcategoryAcyclic] at this
  dsimp [CochainComplex.mappingCone.triangleh] at this
  rw [HomotopyCategory.quotient_map_mem_quasiIso_iff,
    HomotopyCategory.quotient_obj_mem_subcategoryAcyclic_iff_acyclic,
    HomologicalComplex.mem_quasiIso_iff] at this
  exact this

open HomologicalComplex in
theorem chain_cochain_quasiIso_iff {P Q : ChainComplex C ℤ} (f : P ⟶ Q) :
    QuasiIso f ↔ QuasiIso (restrictionMap f ComplexShape.embeddingUpIntDownInt) := by
  rw [quasiIso_iff, quasiIso_iff]
  constructor
  · intro h n
    have := h (-n)
    rw [quasiIsoAt_iff' f (-(n-1)) (-n) (-(n+1)) (by simp; omega) (by simp; omega)] at this
    rw [quasiIsoAt_iff' _ (n-1) n (n+1) (by simp) (by simp)]
    exact this
  · intro h n
    obtain ⟨m, rfl⟩ : ∃ m, n = -m := ⟨-n, by simp⟩
    have := h m
    rw [quasiIsoAt_iff' _ (m-1) m (m+1) (by simp) (by simp)] at this
    rw [quasiIsoAt_iff' f (-(m-1)) (-m) (-(m+1)) (by simp; omega) (by simp; omega)]
    exact this

open HomologicalComplex in
theorem chain_cochain_acyclic_iff (K : ChainComplex C ℤ) :
    K.Acyclic ↔ (K.restriction ComplexShape.embeddingUpIntDownInt).Acyclic := by
  constructor
  · intro h n
    have := h (-n)
    rw [exactAt_iff' K (-(n-1)) (-n) (-(n+1)) (by simp; omega) (by simp; omega)] at this
    rw [exactAt_iff' _ (n-1) n (n+1) (by simp) (by simp)]
    exact this
  · intro h n
    obtain ⟨m, rfl⟩ : ∃ m, n = -m := ⟨-n, by simp⟩
    have := h m
    rw [exactAt_iff' _ (m-1) m (m+1) (by simp) (by simp)] at this
    rw [exactAt_iff' K (-(m-1)) (-m) (-(m+1)) (by simp; omega) (by simp; omega)]
    exact this

open HomologicalComplex homotopyCofiber in
set_option linter.unusedSimpArgs false in
theorem chain_cone_iso_exists {P Q : ChainComplex C ℤ} (f : P ⟶ Q) :
    Nonempty ((homotopyCofiber f).restriction ComplexShape.embeddingUpIntDownInt ≅
      homotopyCofiber (restrictionMap f ComplexShape.embeddingUpIntDownInt)) := by
  set φ' := restrictionMap f ComplexShape.embeddingUpIntDownInt
  have hrel : ∀ n : ℤ, (ComplexShape.down ℤ).Rel (-n) (-(n+1)) := fun n => by
    show -(n+1) + 1 = -n
    omega
  have hup : ∀ n : ℤ, (ComplexShape.up ℤ).Rel n (n+1) := fun n => rfl
  let rP : ∀ n : ℤ, (P.restriction ComplexShape.embeddingUpIntDownInt).X n ≅ P.X (-n) :=
    fun n => P.restrictionXIso _ rfl
  let rQ : ∀ n : ℤ, (Q.restriction ComplexShape.embeddingUpIntDownInt).X n ≅ Q.X (-n) :=
    fun n => Q.restrictionXIso _ rfl
  let isoX : ∀ n : ℤ, homotopyCofiber.X f (-n) ≅ homotopyCofiber.X φ' n := fun n =>
    { hom := fstX f (-n) (-(n+1)) (hrel n) ≫ (rP (n+1)).inv ≫ inlX φ' (n+1) n (hup n) +
        sndX f (-n) ≫ (rQ n).inv ≫ inrX φ' n
      inv := fstX φ' n (n+1) (hup n) ≫ (rP (n+1)).hom ≫ inlX f (-(n+1)) (-n) (hrel n) +
        sndX φ' n ≫ (rQ n).hom ≫ inrX f (-n)
      hom_inv_id := by
        apply ext_from_X f (-(n+1)) (-n) (hrel n)
        · simp
        · simp
      inv_hom_id := by
        apply ext_from_X φ' (n+1) n (hup n)
        · simp
        · simp }
  have h1 : ∀ n : ℤ, inlX f (-(n+1)) (-n) (hrel n) ≫ (isoX n).hom =
      (rP (n+1)).inv ≫ inlX φ' (n+1) n (hup n) := fun n => by simp [isoX]
  have h2 : ∀ n : ℤ, inrX f (-n) ≫ (isoX n).hom = (rQ n).inv ≫ inrX φ' n :=
    fun n => by simp [isoX]
  have h3 : ∀ n : ℤ, (isoX n).hom ≫ fstX φ' n (n+1) (hup n) =
      fstX f (-n) (-(n+1)) (hrel n) ≫ (rP (n+1)).inv := fun n => by simp [isoX]
  have h4 : ∀ n : ℤ, (isoX n).hom ≫ sndX φ' n = sndX f (-n) ≫ (rQ n).inv :=
    fun n => by simp [isoX]
  refine ⟨Hom.isoOfComponents isoX ?_⟩
  intro i j hij
  obtain rfl : j = i + 1 := hij.symm
  have hrel' : (ComplexShape.down ℤ).Rel (-(i+1)) (-(i+1+1)) := hrel (i+1)
  change (isoX i).hom ≫ homotopyCofiber.d φ' i (i+1) =
    homotopyCofiber.d f (-i) (-(i+1)) ≫ (isoX (i+1)).hom
  apply ext_from_X f (-(i+1)) (-i) (hrel i) <;> apply ext_to_X φ' (i+1) (i+1+1) (hup (i+1)) <;>
  · simp only [Category.assoc, d_fstX φ' i (i+1) (i+1+1) (hup i) (hup (i+1)),
      d_sndX φ' i (i+1) (hup i),
      inlX_d_assoc f (-i) (-(i+1)) (-(i+1+1)) (hrel i) hrel', inrX_d_assoc,
      reassoc_of% (h1 i), reassoc_of% (h1 (i+1)), reassoc_of% (h2 i), reassoc_of% (h2 (i+1)),
      reassoc_of% (h3 (i+1)), reassoc_of% (h4 i), reassoc_of% (h4 (i+1)),
      Preadditive.comp_neg, Preadditive.neg_comp, Preadditive.add_comp,
      Preadditive.comp_add, inlX_fstX_assoc, inrX_fstX_assoc, inlX_sndX_assoc, inrX_sndX_assoc,
      inlX_fstX, inrX_fstX, inlX_sndX, inrX_sndX, zero_comp, comp_zero, Category.comp_id,
      add_zero, zero_add, neg_zero]
    all_goals simp [rP, rQ, restrictionXIso, φ']

#print axioms cochain_quasiIso_iff_acyclic
#print axioms chain_cochain_quasiIso_iff
#print axioms chain_cochain_acyclic_iff
#print axioms chain_cone_iso_exists

/-- The cone criterion. In an abelian category, let `f : P ⟶ Q` be a chain map between
complexes indexed by the integers, with differentials lowering the degree by one. Its mapping
cone has `P_(n-1) ⊕ Q_n` in degree `n` and differential `d(p, q) = (-d p, f p + d q)`
(Mathlib's `homotopyCofiber`). Then `f` induces an isomorphism on homology in every degree
exactly when the cone is exact in every degree. -/
theorem quasiIso_iff_mappingCone_acyclic {P Q : ChainComplex C ℤ} (f : P ⟶ Q) :
    QuasiIso f ↔ (HomologicalComplex.homotopyCofiber f).Acyclic := by
  rw [chain_cochain_quasiIso_iff f, cochain_quasiIso_iff_acyclic,
    chain_cochain_acyclic_iff (HomologicalComplex.homotopyCofiber f)]
  obtain ⟨e⟩ := chain_cone_iso_exists f
  exact ⟨fun h n => (h n).of_iso e.symm, fun h n => (h n).of_iso e⟩

/-- The long exact sequence of homology. A short exact sequence of chain complexes
`0 → A → B → C → 0` in an abelian category has, in each degree `n`, a connecting map
`δ : H_n(C) → H_(n-1)(A)` such that `H_n(A) → H_n(B) → H_n(C) → H_(n-1)(A) → H_(n-1)(B)`
is exact at `H_n(B)`, at `H_n(C)` and at `H_(n-1)(A)`. -/
theorem homology_long_exact_sequence (S : ShortComplex (ChainComplex C ℤ))
    (hS : S.ShortExact) (n : ℤ) :
    ∃ (δ : S.X₃.homology n ⟶ S.X₁.homology (n - 1))
      (w₂ : HomologicalComplex.homologyMap S.g n ≫ δ = 0)
      (w₃ : δ ≫ HomologicalComplex.homologyMap S.f (n - 1) = 0),
      (ShortComplex.mk (HomologicalComplex.homologyMap S.f n)
        (HomologicalComplex.homologyMap S.g n)
        (by rw [← HomologicalComplex.homologyMap_comp, S.zero,
          HomologicalComplex.homologyMap_zero])).Exact ∧
      (ShortComplex.mk _ _ w₂).Exact ∧ (ShortComplex.mk _ _ w₃).Exact := by
  have h : (ComplexShape.down ℤ).Rel n (n - 1) := by simp
  exact ⟨hS.δ n (n - 1) h, hS.comp_δ n (n - 1) h, hS.δ_comp n (n - 1) h,
    hS.homology_exact₂ n, hS.homology_exact₃ n (n - 1) h, hS.homology_exact₁ n (n - 1) h⟩

/-- No map goes back from the parity bit to the whole numbers: the only additive map
`ℤ/2 → ℤ` is zero. So the quasi-isomorphism from `ℤ --2--> ℤ` to `ℤ/2` has no chain map back
except zero, hence no homotopy inverse, and the cone `ℤ → ℤ → ℤ/2` has no contraction. -/
theorem zmod_two_to_int_hom_eq_zero (g : ZMod 2 →+ ℤ) : g = 0 := by
  have h : g 1 + g 1 = 0 := by
    rw [← map_add]
    have : (1 + 1 : ZMod 2) = 0 := by decide
    rw [this, map_zero]
  refine AddMonoidHom.ext fun x => ?_
  rw [AddMonoidHom.zero_apply]
  fin_cases x
  · exact map_zero g
  · change g 1 = 0
    omega

-- The cone of the example: `d_1 ∘ d_2` sends `a` to `-2a mod 2`, which is zero, checked on -12..12.
example : ∀ a ∈ Finset.Icc (-12 : ℤ) 12, ((-2 * a : ℤ) : ZMod 2) = 0 := by decide

-- Exact in degree 1: every `x` in -12..12 killed by "mod 2" is `-2y` for some `y` in -6..6.
example : ∀ x ∈ Finset.Icc (-12 : ℤ) 12, ((x : ℤ) : ZMod 2) = 0 →
    ∃ y ∈ Finset.Icc (-6 : ℤ) 6, -2 * y = x := by decide

-- Exact in degree 2: "times -2" kills only 0 (window -12..12).
example : (Finset.Icc (-12 : ℤ) 12).filter (fun x => -2 * x = 0) = {0} := by decide

-- Maps back: the only `y` in -6..6 with `2y = 0` is 0.
example : (Finset.Icc (-6 : ℤ) 6).filter (fun y => 2 * y = 0) = {0} := by decide

-- Dropping the minus sign: the cone of the identity of P has `d_1 d_2 = 2 * 2 = 4`, not 0.
example : (2 : ℤ) * 2 = 4 := by norm_num

-- The house ring: "times x" on F2[x]/(x^2), in the basis 1, x, squares to zero.
example : (!![0, 0; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 2)) * !![0, 0; 1, 0] = 0 := by decide

#print axioms quasiIso_iff_mappingCone_acyclic
#print axioms homology_long_exact_sequence
#print axioms zmod_two_to_int_hom_eq_zero
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'cochain_quasiIso_iff_acyclic' depends on axioms: [propext, Classical.choice, Quot.sound]
'chain_cochain_quasiIso_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'chain_cochain_acyclic_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'chain_cone_iso_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'quasiIso_iff_mappingCone_acyclic' depends on axioms: [propext, Classical.choice, Quot.sound]
'homology_long_exact_sequence' depends on axioms: [propext, Classical.choice, Quot.sound]
'zmod_two_to_int_hom_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: replace "times 2" by "times 3" and Q by $`\mathbb{Z}/3`$. Set `P = ({1: [0], 0: [0]}, {1: [[3]]})` and `Q = ({0: [3]}, {})`. The cone becomes $`\mathbb{Z} \xrightarrow{-3} \mathbb{Z} \to \mathbb{Z}/3`$, still exact: road 2 prints `['0', '0', '0']`, and road 3 prints `d_1 hits [0, 1, 2]`. The hard-coded asserts on the times-2 example then fail, as they should.
> - Guess first: keep $`\mathbb{Z}/2`$ but send 1 to 0, with `f = {0: [[0]]}`. Road 1 prints `no`, and the cone has homology $`\mathbb{Z}/2`$ in degrees 1 and 0, as in mistake 3.
> - Guess first: cut the house resolution at length 4 by running `k` up to 4. The resolution's homology is 1, 0, 0, 0, 1, and both roads put the single $`\mathbb{F}_2`$ of the cone in degree 5.
> - Guess first: give the cone of the identity the sign `s=1` in the line that builds `Ci`. The homotopy check prints `no`, and the assert on it fails.

---

## The usual mistake

> [!warning]
> **Deciding "quasi-isomorphic" by comparing homology groups.** A quasi-isomorphism is a chain map that induces the isomorphisms. Equal groups on both sides are not enough. The zero map from P to Q has $`\mathbb{Z}/2`$ on both sides in degree 0, yet its cone has homology $`\mathbb{Z}/2`$ in degrees 1 and 0. Over the house ring the gap is deeper. The complex $`R \xrightarrow{x} R`$, the resolution cut at length 1, has homology $`\mathbb{F}_2`$ in degrees 1 and 0, yet no chain of quasi-isomorphisms joins it to $`\mathbb{F}_2`$ beside $`\mathbb{F}_2`$. The glue between its two pieces is the class $`t^2`$ of [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md).
>
> - **Taking quasi-isomorphism for homotopy equivalence.** Our f has no homotopy inverse: the only arrow $`\mathbb{Z}/2 \to \mathbb{Z}`$ is 0.
> - **Taking exact for contractible.** The cone $`\mathbb{Z} \to \mathbb{Z} \to \mathbb{Z}/2`$ is exact but has no contraction. A contraction would need a section of "mod 2", and there is none.
> - **Losing the sign.** Without the minus on $`d\,p`$, the cone of the identity of P has $`d_1 d_2 = 4`$.
> - **Forgetting a degree.** A cone with one nonzero homology group fails the test. Dropping $`P_1`$ leaves $`H_1 = \mathbb{Z}`$.

---

## Where you meet it in real life

- **Resolutions.** A free resolution P of a module M, mapped to M, is a quasi-isomorphism. That is the whole reason Tor and Ext can be computed from P ([Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md)). The house example shows the cone catching a resolution cut too short.
- **Long exact sequences in topology.** Mayer–Vietoris and the sequence of a pair are both Step 2, applied to chains on a space ([Mayer-Vietoris and exact sequences](../../17-Topology/05-Homology/06-mayer-vietoris-and-long-exact-sequences.md)).
- **The cone of a map of spaces.** [Cofibrations](../../17-Topology/04-Homotopy/11-cofibrations-mapping-cylinders-and-mapping-cones.md) glues a cone on X to Y along f. The algebraic cone of the cellular chain map has the reduced homology of that space, which is where the name comes from. For $`z \mapsto z^2`$ on the circle, the topological cone is the projective plane.
- **Derived functors and derived categories.** [Derived functors](06-derived-functors-and-delta-functors.md) read their long exact sequences off Step 2. [Derived categories](09-derived-categories.md) invert every quasi-isomorphism, and [Triangulated categories](10-triangulated-categories.md) take the sequence $`Q \to \mathrm{Cone}(f) \to P[-1]`$ as their basic triangle.
- **Group cohomology.** [Group cohomology](11-group-cohomology-and-the-bar-resolution.md) compares the bar resolution with smaller ones by chain maps that lift the identity, unique up to homotopy.

> **Say it back**
> A complex is a row of arrows in which any two in a row compose to zero, and its homology is kernel over image in each degree. A short exact sequence of complexes gives a long exact sequence of homology, by the snake lemma run once per degree. The mapping cone of f puts P, moved up one degree with a minus sign, beside Q, and its connecting map is H(f). So f is a quasi-isomorphism exactly when the cone is exact. The recipe $`\mathbb{Z} \xrightarrow{2} \mathbb{Z}`$ and the parity bit $`\mathbb{Z}/2`$ pass this test, yet no map goes back, so a quasi-isomorphism need not be a homotopy equivalence.

---

## What this builds on

- [Abelian categories](01-abelian-categories.md): the setting, with kernels, cokernels and images for every arrow, so homology can be formed.
- [Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md): exactness and the snake lemma, run here once per degree.
- [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md): free resolutions, chain maps that lift the identity, and the proof that homotopic maps act the same on homology.
- [Cofibrations](../../17-Topology/04-Homotopy/11-cofibrations-mapping-cylinders-and-mapping-cones.md): the mapping cone of a map of spaces, the shape this card's algebraic cone copies.
- [Mayer-Vietoris and exact sequences](../../17-Topology/05-Homology/06-mayer-vietoris-and-long-exact-sequences.md): the long exact sequence for chains on a space, with the zig-zag connecting map.
- [Homology groups](../../17-Topology/05-Homology/02-homology-groups.md): cycles over boundaries, the "kernel over image" taken here in any abelian category.

## Where this goes next

- [Derived functors](06-derived-functors-and-delta-functors.md): the next card, where resolutions turn a functor that breaks exactness into a sequence of functors with long exact sequences.
- [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md): Ext as glued extensions, and the class $`t^2`$ that stops $`R \xrightarrow{x} R`$ from splitting into its homology.
- [The spectral sequence of a double complex](08-spectral-sequence-of-a-double-complex.md): complexes of complexes, and how their homology is computed one direction at a time.
- [Derived categories](09-derived-categories.md): start from $`K(\mathcal{A})`$ and invert every quasi-isomorphism, so that f gains an inverse.
- [Triangulated categories](10-triangulated-categories.md): the cone sequence $`P \to Q \to \mathrm{Cone}(f) \to P[-1]`$ made into axioms.

The question this card leaves open: f is a quasi-isomorphism with no inverse, so what category has f as an isomorphism, and what do its arrows look like?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, and every DOI was checked against Crossref.

- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Sections 1.1 to 1.5: complexes in an abelian category, the long exact sequence from the snake lemma, chain homotopy, and the mapping cone with the criterion that f is a quasi-isomorphism exactly when its cone is exact.
- Gelfand, Sergei I., and Yuri I. Manin. *Methods of Homological Algebra*, 2nd ed. Springer, 2003. [doi:10.1007/978-3-662-12492-5](https://doi.org/10.1007/978-3-662-12492-5). Chapter III: complexes, the homotopy category, cones and quasi-isomorphisms, on the way to derived categories.
