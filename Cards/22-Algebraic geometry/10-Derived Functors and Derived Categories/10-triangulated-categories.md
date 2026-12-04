# Triangulated categories: the structure a derived category keeps, with cones that exist but are not unique

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Triangulated categories

---

## General Overview

Count in half-metres. "Times 2" turns metres into half-metres, and "mod 2" reads off the leftover half. That is the short exact sequence $`0 \to \mathbb{Z} \xrightarrow{2} \mathbb{Z} \to \mathbb{Z}/2 \to 0`$. It does not split: odd plus odd carries a whole metre. Call it the ruler's sequence.

In [Derived categories](09-derived-categories.md), maps have no kernels or cokernels in general. The ruler's sequence survives as a **triangle**, the ruler's triangle:

```math
\mathbb{Z} \xrightarrow{\;2\;} \mathbb{Z} \xrightarrow{\;\mathrm{mod}\ 2\;} \mathbb{Z}/2 \xrightarrow{\;\delta\;} \mathbb{Z}[1]
```

Here $`\mathbb{Z}[1]`$ is $`\mathbb{Z}`$ moved one degree to the left, a shift defined below. The fourth arrow $`\delta`$ (delta) records the carry. It is the class of the sequence in $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z})`$, the group that lists the ways to glue $`\mathbb{Z}`$ under $`\mathbb{Z}/2`$.

A triangle pays out through a test object. Take $`\mathbb{Z}/2`$, and form the group of arrows from it into each corner and each shift. These groups make a long exact sequence with 1, 1, 2, 2, 2, 2 and 1 elements.

Two warnings come with it. Every arrow has a **cone**, a third corner that completes it to a triangle, but maps between cones are not unique: one square below has two fill-ins. And cones of a composite fit together: "times 2, then times 3" has cones $`\mathbb{Z}/2`$, $`\mathbb{Z}/3`$ and $`\mathbb{Z}/6`$, and the **octahedral axiom** joins them in a triangle $`\mathbb{Z}/2 \to \mathbb{Z}/6 \to \mathbb{Z}/3 \to`$.

**A triangulated category is an additive category with a shift and a chosen class of triangles A → B → C → A[1] obeying four axioms (cones exist, triangles rotate, squares extend, cones of a composite form a triangle), and from these alone every test object turns each triangle into a long exact sequence of Hom groups.**

**What kind of fact this is:** the axioms are a definition. The long exact Hom sequence is a theorem, proved on this card in Why it works. That the derived category is triangulated is a theorem stated with a source. That its Hom groups are Ext groups is proved in [Derived categories](09-derived-categories.md). The checks compute the example.

### The picture: one triangle, and what each arrow does

```mermaid
flowchart LR
    A["ℤ<br/>metres"] -->|"f: times 2"| B["ℤ<br/>half-metres"]
    B -->|"g: mod 2"| C["ℤ/2<br/>the leftover half<br/>(a cone of f)"]
    C -->|"δ: the carry,<br/>a class in Ext¹(ℤ/2, ℤ)"| D["ℤ[1]<br/>metres, shifted"]
    D -.->|"shift back"| A
```

The dotted arrow is not a map. The fourth corner is the first corner shifted, so the triangle can rotate and go round again.

---

## The formula

New words, one line each; [Abelian categories](01-abelian-categories.md) has the first three in full.

- A **category** has objects and arrows. Arrows compose associatively, and each object has an identity arrow $`1_A`$.
- A **functor** sends objects to objects and arrows to arrows, keeping composition and identities.
- A category is **additive** when each $`\mathrm{Hom}(X, Y)`$, the set of arrows X → Y, is an abelian group, composing is bilinear, finite direct sums exist, and a **zero object** $`0`$ has exactly one arrow to and from every object.
- A **universal property** defines an object by asking for exactly one arrow to (or from) it for each test. A kernel has one. A cone does not.
- The **shift** $`[1]`$ is a functor with an inverse. On complexes, degree n of $`X[1]`$ holds degree n + 1 of X. So $`\mathbb{Z}[1]`$ is $`\mathbb{Z}`$ in degree −1.
- A **triangle** is three arrows $`A \xrightarrow{f} B \xrightarrow{g} C \xrightarrow{\delta} A[1]`$. A **morphism of triangles** is three arrows $`a\colon A \to A'`$, $`b\colon B \to B'`$, $`c\colon C \to C'`$ making all three squares commute.

A **triangulated category** $`\mathcal{T}`$ is an additive category with a shift and a class of triangles, called **distinguished**, obeying four axioms.

- **TR1, cones exist.** $`A \xrightarrow{1} A \to 0 \to A[1]`$ is distinguished. Every $`f\colon A \to B`$ sits in a distinguished $`A \xrightarrow{f} B \to C(f) \to A[1]`$; $`C(f)`$ is a **cone** of f. A triangle isomorphic to a distinguished one is distinguished.
- **TR2, rotation.** $`A \xrightarrow{f} B \xrightarrow{g} C \xrightarrow{\delta} A[1]`$ is distinguished exactly when $`B \xrightarrow{g} C \xrightarrow{\delta} A[1] \xrightarrow{-f[1]} B[1]`$ is.
- **TR3, fill-ins exist.** Given distinguished triangles with first arrows f and f′, and arrows a, b with $`b f = f' a`$, some c completes a morphism of triangles. Nothing says c is unique.
- **TR4, the octahedral axiom.** For $`A \xrightarrow{f} B \xrightarrow{g} D`$, pick cones $`C(f)`$, $`C(g)`$ and $`C(gf)`$. Then there is a distinguished triangle

```math
C(f) \xrightarrow{\;u\;} C(gf) \xrightarrow{\;v\;} C(g) \xrightarrow{\;w\;} C(f)[1]
```

whose arrows agree with the given ones: u and v fill the evident squares, and w is the composite $`C(g) \to B[1] \to C(f)[1]`$.

The theorem: for every object W, each distinguished triangle gives a long exact sequence, where $`f_*`$ means "compose with f".

```math
\cdots \to \mathrm{Hom}(W, A[i]) \xrightarrow{f_*} \mathrm{Hom}(W, B[i]) \xrightarrow{g_*} \mathrm{Hom}(W, C[i]) \xrightarrow{\delta_*} \mathrm{Hom}(W, A[i+1]) \to \cdots
```

**Read it aloud:** an arrow from W into the middle corner comes from the first corner exactly when it dies in the third, and the gluing arrow passes what is left to the next shift.

In the derived category of abelian groups, $`\mathrm{Hom}(M, N[i]) = \mathrm{Ext}^i(M, N)`$. With $`W = \mathbb{Z}/2`$ and the ruler's triangle:

```math
\mathrm{Hom}(\mathbb{Z}/2,\mathbb{Z}) \xrightarrow{2} \mathrm{Hom}(\mathbb{Z}/2,\mathbb{Z}) \to \mathrm{Hom}(\mathbb{Z}/2,\mathbb{Z}/2) \xrightarrow{\delta_*} \mathrm{Ext}^1(\mathbb{Z}/2,\mathbb{Z}) \xrightarrow{2} \mathrm{Ext}^1(\mathbb{Z}/2,\mathbb{Z}) \to \mathrm{Ext}^1(\mathbb{Z}/2,\mathbb{Z}/2) \to \mathrm{Ext}^2(\mathbb{Z}/2,\mathbb{Z})
```

The terms are $`0, 0, \mathbb{Z}/2, \mathbb{Z}/2, \mathbb{Z}/2, \mathbb{Z}/2, 0`$. The map $`\delta_*`$ is an isomorphism, the second "times 2" is zero, and the map after it is an isomorphism.

A functor H to abelian groups is **homological** when it turns every distinguished triangle into an exact $`H(A) \to H(B) \to H(C)`$. The theorem says $`\mathrm{Hom}(W, -)`$ is homological. So is cohomology $`H^0`$ on a derived category.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{T}`$, $`\tau`$, $`X`$ | a triangulated category; τ cuts an object X into parts for a t-structure (Step 7) | the derived category of abelian groups | — |
| $`A, B, C`$; $`D`$ | the corners of a triangle; the end of a composite $`A \to B \to D`$ | $`\mathbb{Z}, \mathbb{Z}, \mathbb{Z}/2`$; $`D = \mathbb{Z}`$ | — |
| $`f, g, \delta`$ | the triangle's arrows; δ is the gluing arrow | times 2, mod 2, the carry class | a multiplier m gives the cone $`\mathbb{Z}/m`$ |
| $`[1]`$, $`[i]`$ | shift one place, or i places, to the left | $`\mathbb{Z}[1]`$: $`\mathbb{Z}`$ in degree −1 | — |
| $`C(f)`$ | a cone of f: a third corner completing f | $`C(\times 2) = \mathbb{Z}/2`$ | — |
| $`a, b, c`$; $`x, y, z`$ | a morphism of triangles, c the fill-in from TR3; in Step 2, an arrow W → B that g kills, the arrow W → A found for it, and the fill-in W[1] → A[1] that gives it | Step 5: $`a = b = 0`$, two choices of c | — |
| $`u, v, w`$ | the octahedral triangle's arrows | times 3, mod 3, zero | — |
| $`W`$, $`t`$ | the test object $`\mathbb{Z}/t`$ | $`t = 2`$ | $`t = 4`$ makes both $`\mathrm{Ext}^1(\mathbb{Z}/4, \mathbb{Z})`$ terms $`\mathbb{Z}/4`$ |
| $`\mathrm{Hom}`$, $`f_*`$, $`H`$ | arrows between two objects; composing with f; a homological functor | $`\mathrm{Hom}(\mathbb{Z}/2, \mathbb{Z}/2)`$ has 2 elements | — |
| $`\mathrm{Ext}^i(M, N)`$; $`F`$, $`h`$, $`(n, s)`$ | $`\mathrm{Hom}(M, N[i])`$ in the derived category; in the fold, a cocycle, a coboundary's source, and a member of an extension: n in N over the leftover s | $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}) = \mathbb{Z}/2`$; F(1, 1) = 1 | — |
| $`\mathbb{Z}`$, $`\mathbb{Z}/n`$, $`0`$, $`1`$ | the integers; the counter that wraps at n; the zero object; an identity arrow; also $`\mathbb{F}_2[x]/(x^2)`$, the house ring, where $`x^2 = 0`$ | $`\mathbb{Z}/2`$, $`\mathbb{Z}/3`$, $`\mathbb{Z}/6`$ | — |
| $`P`$, $`m`$ | the resolution $`\mathbb{Z} \xrightarrow{2} \mathbb{Z}`$ of $`\mathbb{Z}/2`$; the triangle's multiplier in the code | $`m = 2`$ | $`m = 3`$ hides the triangle from $`\mathbb{Z}/2`$ |

### When it holds

- **The triangle is distinguished.** Three arrows with zero composites are not enough. With δ replaced by 0, exactness fails at $`\mathrm{Hom}(\mathbb{Z}/2, \mathbb{Z}/2)`$: kernel 2 elements, image 1.
- **Hom is taken in the derived category.** Plain Hom of groups gives $`0, 0, \mathbb{Z}/2`$ and stops, with alternating product of sizes 2/1, so it cannot be exact.
- **A cone is a cokernel only for a one-to-one arrow.** The cone of the zero arrow on $`\mathbb{Z}/2`$ is $`\mathbb{Z}/2 \oplus \mathbb{Z}/2[1]`$. It receives 4 arrows from $`\mathbb{Z}/2`$, not 2.
- **TR3 gives a fill-in, not a unique one.** Step 5 finds two for one square, so the axioms do not determine c, and they give no rule that picks one cone per arrow compatibly with composition.
- **TR4 is a separate axiom.** A category with TR1 to TR3 is **pretriangulated**. The derived category satisfies TR4 too (Weibel, sections 10.2 to 10.4).

---

## Why it works

### Step 0: the axioms carry the proof

The theorem uses nothing about groups. TR1 supplies triangles to compare with. TR3 turns a commuting square into an arrow, and that arrow is the preimage exactness needs. TR2 moves any spot into the middle, so one proof covers every place.

### Step 1: two arrows in a row compose to zero

Compare $`A \xrightarrow{1} A \to 0 \to A[1]`$ with $`A \xrightarrow{f} B \xrightarrow{g} C \to A[1]`$, using $`a = 1`$ and $`b = f`$. The first square commutes.

TR3 gives $`c\colon 0 \to C`$ with $`c \circ 0 = g \circ f`$. An arrow out of the zero object is zero, so $`g f = 0`$. By rotation, $`\delta g = 0`$ too. So everything $`f_*`$ hits, $`g_*`$ kills.

### Step 2: whatever g kills, f hits

Take $`x\colon W \to B`$ with $`g x = 0`$. The task is to find $`y\colon W \to A`$ with $`f y = x`$.

1. Rotate $`W \xrightarrow{1} W \to 0 \to W[1]`$ to the distinguished $`W \to 0 \to W[1] \xrightarrow{-1} W[1]`$.
2. Rotate the given triangle to $`B \xrightarrow{g} C \xrightarrow{\delta} A[1] \xrightarrow{-f[1]} B[1]`$.
3. Map the first to the second with x on the first corners and 0 on the second. The square commutes because $`g x = 0`$.
4. TR3 gives $`z\colon W[1] \to A[1]`$ with $`-f[1]\,z = x[1] \circ (-1)`$, so $`f[1]\,z = x[1]`$.
5. Shift back: $`y = z[-1]`$ has $`f y = x`$.

### Step 3: rotation makes it exact everywhere

Steps 1 and 2 give exactness at $`\mathrm{Hom}(W, B)`$. Rotate once for $`\mathrm{Hom}(W, C)`$, again for $`\mathrm{Hom}(W, A[1])`$. The sign in $`-f[1]`$ changes no kernel or image. Shifting covers every i.

### Step 4: the example, computed

In the derived category, the distinguished triangles are those isomorphic to $`A \xrightarrow{f} B \to \mathrm{cone}(f) \to A[1]`$, using the chain-level mapping cone of [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md). Weibel, sections 10.2 to 10.4, proves the axioms.

The cone of "times 2" is the complex $`\mathbb{Z} \xrightarrow{2} \mathbb{Z}`$ in degrees −1 and 0. Its only cohomology is $`\mathbb{Z}/2`$ in degree 0, so $`C(\times 2) \cong \mathbb{Z}/2`$.

For $`\mathrm{Hom}(\mathbb{Z}/2, N[i])`$, replace $`\mathbb{Z}/2`$ by its resolution $`P = (\mathbb{Z} \xrightarrow{2} \mathbb{Z})`$. Arrows from P into N form the complex $`N \xrightarrow{2} N`$. Its kernel is $`\mathrm{Hom}(\mathbb{Z}/2, N)`$, its cokernel is $`\mathrm{Ext}^1(\mathbb{Z}/2, N)`$, and degree 2 is empty.

The map $`\delta_*`$ is the snake lemma's connecting map from [Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md): lift, apply the differential, pull back.

<details>
<summary>The second road: δ as the gluing class, by cocycles</summary>

An extension of $`\mathbb{Z}/2`$ by N can be written as pairs (n, s) with $`(n, s) + (n', s') = (n + n' + F(s, s'),\ s + s')`$. The **cocycle** F says how much carries. Two cocycles give the same extension when they differ by a **coboundary** $`h(s) + h(s') - h(s + s')`$.

For the ruler, lift each leftover s to s itself. Then

$`\displaystyle F(1, 1) = \tfrac{1}{2}\,(1 + 1 - 0) = 1,`$

and the other values are 0. A coboundary with $`F(0,0) = 0`$ has $`h(0) = 0`$, so its value at (1, 1) is $`2h(1)`$, which is even. So δ is the nonzero class.

Pushed along "times 2", F(1, 1) becomes 2, a coboundary: zero. Pushed along "mod 2", it becomes 1 in $`\mathbb{Z}/2`$. That extension is $`\mathbb{Z}/4`$: (0, 1) has order 4. The checks count the classes by brute force and find 2 in each Ext¹, matching road 1.

</details>

### Step 5: cones exist, fill-ins are not unique

Source: the ruler's triangle. Target: $`0 \to \mathbb{Z}[1] \xrightarrow{1} \mathbb{Z}[1] \to 0`$, the triangle of the arrow out of the zero object. Take $`a = 0`$ and $`b = 0`$.

A fill-in is $`c\colon \mathbb{Z}/2 \to \mathbb{Z}[1]`$ with $`c \circ g = 0`$. The candidates are $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}) = \{0, \delta\}`$.

- $`c = 0`$ works.
- $`c = \delta`$ works too, because $`\delta g = 0`$ by Step 1. Concretely, pulled back to $`\mathbb{Z}`$ the carry splits: $`h(n) = -\lfloor n/2 \rfloor`$ cancels it.

So one square has two fill-ins. The derived category identifies homotopic chain maps and inverts quasi-isomorphisms, and that erases the chain-level choices that made the mapping cone functorial. Two cones of one arrow are still isomorphic, but not by a unique isomorphism.

### Step 6: the octahedral axiom on "times 2, then times 3"

```mermaid
flowchart LR
    A["ℤ"] -->|"f: times 2"| B["ℤ"]
    B -->|"g: times 3"| D["ℤ"]
    B --> Cf["C(f) = ℤ/2"]
    D --> Cgf["C(gf) = ℤ/6"]
    D --> Cg["C(g) = ℤ/3"]
    Cf -->|"u: times 3"| Cgf
    Cgf -->|"v: mod 3"| Cg
    Cg -->|"w: zero"| Cf1["C(f)[1]"]
```

The axiom gives $`\mathbb{Z}/2 \xrightarrow{u} \mathbb{Z}/6 \xrightarrow{v} \mathbb{Z}/3 \xrightarrow{w} \mathbb{Z}/2[1]`$.

- u comes from g on the targets: the class 1 goes to 3 in $`\mathbb{Z}/6`$.
- v comes from the identity on the targets: x mod 6 goes to x mod 3.
- w lies in $`\mathrm{Ext}^1(\mathbb{Z}/3, \mathbb{Z}/2)`$, which has 1 element. So w = 0 and $`\mathbb{Z}/6 \cong \mathbb{Z}/2 \oplus \mathbb{Z}/3`$, the Chinese remainder theorem.

The cone of a composite is glued from the cones of its pieces. For "times 2, then times 2" the glue w is nonzero, and the cone is $`\mathbb{Z}/4`$, not $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$.

### Step 7: getting the abelian world back

A **t-structure** picks two classes of objects, "in degrees ≤ 0" and "in degrees ≥ 1". No nonzero arrow runs from the first class to the second, and every X sits in a triangle $`\tau_{\le 0} X \to X \to \tau_{\ge 1} X \to`$, where τ (tau) cuts X into its two parts. X is "in degrees ≥ 0" when $`X[-1]`$ is in degrees ≥ 1, and shifting left keeps the first class: if X is in degrees ≤ 0, so is $`X[1]`$. The objects in both "≤ 0" and "≥ 0" form an abelian category, the **heart**. For the derived category of abelian groups with the usual choice, the heart is the abelian groups again.

---

## Worked numbers, by hand

Test object $`\mathbb{Z}/2`$; triangle $`\mathbb{Z} \xrightarrow{2} \mathbb{Z} \to \mathbb{Z}/2 \xrightarrow{\delta} \mathbb{Z}[1]`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`\mathrm{Hom}(\mathbb{Z}/2, \mathbb{Z})`$: kernel of 2 on $`\mathbb{Z}`$ | 2x = 0 only for x = 0 | 1 element |
| $`\mathrm{Hom}(\mathbb{Z}/2, \mathbb{Z}/2)`$: kernel of 2 on $`\mathbb{Z}/2`$ | 2 · 1 = 0 in $`\mathbb{Z}/2`$ | 2 elements |
| $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z})`$: cokernel of 2 on $`\mathbb{Z}`$ | even and odd | 2 elements |
| $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2)`$: cokernel of 2 on $`\mathbb{Z}/2`$ | the image is {0} | 2 elements |
| $`\mathrm{Ext}^2(\mathbb{Z}/2, \mathbb{Z})`$ | P has length 1 | 1 element |
| $`\delta_*(1)`$ by the chase | lift 1 to 1; times 2 gives 2; pull back along times 2 gives 1 | class 1, nonzero |
| times 2 on $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z})`$ | 2 · 1 = 2, an even class | 0 |
| mod 2 on $`\mathrm{Ext}^1`$ | 1 goes to 1 | 1, nonzero |
| exactness at places 1 to 5 | image of each map against kernel of the next | yes at all five |
| alternating product of sizes | $`(1 \cdot 2 \cdot 2 \cdot 1)/(1 \cdot 2 \cdot 2)`$ | **1/1** |

So $`\mathbb{Z}/2`$ cannot map into $`\mathbb{Z}`$, yet it detects the triangle through Ext¹: its nonzero arrow into $`\mathbb{Z}/2`$ goes to the carry, which dies under times 2. An exact finite sequence from 0 to 0 always has alternating product 1, as here.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Use plain Hom and stop: $`0, 0, \mathbb{Z}/2`$ | alternating product 2/1 | Hom is only exact on the left; the Ext¹ terms carry the rest |
| Set the third arrow δ to 0 | at $`\mathrm{Hom}(\mathbb{Z}/2, \mathbb{Z}/2)`$: kernel 2 elements, image 1 | the triangle is no longer distinguished |
| Read the cone of $`0\colon \mathbb{Z}/2 \to \mathbb{Z}/2`$ as its cokernel | 2 arrows from $`\mathbb{Z}/2`$ instead of 4 | the cone also keeps the kernel, shifted |
| Assume the TR3 fill-in is unique | 2 fill-ins for one square | the cone has no universal property |
| Take the cone of "times 2, then times 2" as a direct sum of cones | $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$, orders at most 2; the true cone $`\mathbb{Z}/4`$ has order 4 | the octahedral triangle need not split |

---

## Code, from first principles, and it actually runs

The code uses only cyclic groups $`\mathbb{Z}/n`$, searching $`\mathbb{Z}`$ on a window from −40 to 40. It takes **three independent roads**. Road 1 builds each Hom and Ext from the resolution P and computes δ by the snake chase. Road 2 classifies extensions by brute force over 2-cocycles, with no resolution, and counts the arrows $`\mathbb{Z}/2 \to \mathbb{Z}/2`$ among all four functions. Road 3 checks exactness element by element, and the alternating product. It then checks the octahedral triangle, counts fill-ins, and prints every "What breaks" number.

### Python

```python
# Triangulated categories -- the check behind the card.  Standard library only.
# Every group is cyclic, Z/n, with n = 0 meaning Z, searched on the window [-W, W].
# Hom(Z/t, B[i]) is read off the resolution 0 -> Z -t-> Z -> Z/t -> 0: it is H^i of [B -t-> B].
from itertools import product
from math import gcd
W = 40

def elems(n, w=W): return list(range(n)) if n else list(range(-w, w + 1))
def red(n, x): return x % n if n else x
def ker(t, n): return [x for x in elems(n) if red(n, t * x) == 0]           # H^0: what t kills
def cls(t, n, x): return min(v for v in (red(n, x + t * y) for y in elems(n)) if v >= 0)
def coker(t, n): return sorted({cls(t, n, x) for x in elems(n)})            # H^1: what t misses

def terms(t, m):  # Hom(Z/t, -) on Z -m-> Z -> Z/m -> Z[1]: seven terms, Hom then Ext^1, then Ext^2 = 0
    return [ker(t, 0), ker(t, 0), ker(t, m), coker(t, 0), coker(t, 0), coker(t, m), [0]]

def apply(k, x, t, m):  # road 1: the six maps of the long sequence
    if k == 0: return m * x
    if k == 1: return red(m, x)
    if k == 2:  # the connecting map, by the snake chase: lift, apply t, pull back along "times m"
        return cls(t, 0, next(p for p in elems(0) if m * p == t * x))
    if k == 3: return cls(t, 0, m * x)
    if k == 4: return cls(t, m, x)
    return 0

def exact_at(t, m, k):
    T = terms(t, m)
    assert all(apply(k, x, t, m) in T[k + 1] for x in T[k])
    return {apply(k - 1, x, t, m) for x in T[k - 1]} == {x for x in T[k] if apply(k, x, t, m) == 0}

def alt(sizes):  # product of the sizes in even places over the product in odd places, in lowest terms
    a, b = 1, 1
    for i, s in enumerate(sizes):
        if i % 2 == 0: a *= s
        else: b *= s
    g = gcd(a, b)
    return f"{a // g}/{b // g}"
def yn(b): return "yes" if b else "no"

t, m = 2, 2
T = terms(t, m)
sizes = [len(x) for x in T]
print("road 1, Hom(Z/2,-) on Z -2-> Z -> Z/2 -> Z[1]")
names = ["Hom(Z/2,Z)", "Hom(Z/2,Z)", "Hom(Z/2,Z/2)", "Ext1(Z/2,Z)", "Ext1(Z/2,Z)", "Ext1(Z/2,Z/2)", "Ext2(Z/2,Z)"]
for nm, s in zip(names, sizes): print(f"  {nm:<14} {s} element(s)")
print(f"  maps on the class 1: delta -> {apply(2, 1, t, m)}, times 2 -> {apply(3, 1, t, m)}, mod 2 -> {apply(4, 1, t, m)}")
ex = [exact_at(t, m, k) for k in range(1, 6)]
print(f"  exact at places 1-5: {' '.join(yn(e) for e in ex)}; sizes, alternating product: {alt(sizes)}")
assert sizes == [1, 1, 2, 2, 2, 2, 1] and all(ex) and alt(sizes) == "1/1"
assert apply(2, 1, t, m) == 1 and apply(3, 1, t, m) == 0 and apply(4, 1, t, m) == 1

# road 2: Yoneda.  Ext^1(Z/2, B) = symmetric 2-cocycles Z/2 x Z/2 -> B modulo coboundaries, by brute force.
def is_cocycle(n, f):
    F = lambda a, b: f[2 * a + b]
    return F(0, 1) == F(1, 0) and all(red(n, F(a, b) + F((a + b) % 2, c) - F(b, c) - F(a, (b + c) % 2)) == 0
                                      for a, b, c in product((0, 1), repeat=3))
def cob(n, h): return tuple(red(n, h[a] + h[b] - h[(a + b) % 2]) for a, b in product((0, 1), repeat=2))
def is_cob(n, f, w): return any(cob(n, h) == tuple(red(n, v) for v in f) for h in product(elems(n, w), repeat=2))
def ext_classes(n, w):
    reps = []
    for f in product(elems(n, w), repeat=4):
        if is_cocycle(n, f) and not any(is_cob(n, [a - b for a, b in zip(f, r)], 2 * w + 2) for r in reps):
            reps.append(f)
    return reps
def max_order(n, f):  # the extension group E = B x Z/2, (b,a)+(b',a') = (b+b'+f(a,a'), a+a')
    def add(p, q): return (red(n, p[0] + q[0] + f[2 * p[1] + q[1]]), (p[1] + q[1]) % 2)
    best = 0
    for g in product(range(n), range(2)):
        k, s = 1, g
        while s != (0, 0): s, k = add(s, g), k + 1
        best = max(best, k)
    return best
rZ, r2 = ext_classes(0, 2), ext_classes(2, 1)
s = lambda a: a                                              # section of Z -> Z/2 for the extension Z -2-> Z
yon = tuple((s(a) + s(b) - s((a + b) % 2)) // 2 for a, b in product((0, 1), repeat=2))
homs = sum(all((h[(a + b) % 2] - h[a] - h[b]) % 2 == 0 for a, b in product((0, 1), repeat=2)) for h in product((0, 1), repeat=2))
print(f"road 2, Yoneda: extension classes in Ext1(Z/2,Z): {len(rZ)}, in Ext1(Z/2,Z/2): {len(r2)}")
print(f"  additive maps Z/2 -> Z/2 among all 4 functions: {homs}")
print(f"  delta(id) = Z -2-> Z -> Z/2, cocycle {list(yon)}, split: {yn(is_cob(0, yon, 3))}")
print(f"  pushed along times 2: cocycle {[2 * v for v in yon]}, split: {yn(is_cob(0, [2 * v for v in yon], 3))}")
print(f"  pushed along mod 2: split: {yn(is_cob(2, yon, 1))}, largest order in E: {max_order(2, [v % 2 for v in yon])}"
      f" (split E: {max_order(2, (0, 0, 0, 0))})")
assert is_cocycle(0, yon) and len(rZ) == sizes[3] and len(r2) == sizes[5] and homs == sizes[2]
assert not is_cob(0, yon, 3) and is_cob(0, [2 * v for v in yon], 3) and not is_cob(2, yon, 1)
assert max_order(2, [v % 2 for v in yon]) == 4 and max_order(2, (0, 0, 0, 0)) == 2

# octahedral axiom on Z -2-> Z -3-> Z: cones Z/2, Z/3, Z/6, and the new triangle Z/2 -> Z/6 -> Z/3
c2, c3, c6 = coker(2, 0), coker(3, 0), coker(6, 0)
u = lambda x: cls(6, 0, 3 * x)                     # cone(x2) -> cone(x6): induced by "times 3"
v = lambda x: cls(3, 0, x)                         # cone(x6) -> cone(x3): induced by the identity
well = all(u(cls(2, 0, x)) == cls(6, 0, 3 * x) and v(cls(6, 0, x)) == cls(3, 0, x) for x in elems(0))
oct_ex = (len({u(x) for x in c2}) == len(c2) and {v(x) for x in c6} == set(c3)
          and {u(x) for x in c2} == {x for x in c6 if v(x) == 0})
crt = len({(x % 2, x % 3) for x in c6})
ext32 = len(coker(3, 2))                           # Ext1(Z/3, Z/2): where the third map lives
print(f"octahedron: cone sizes {len(c2)}, {len(c3)}, {len(c6)}; u = {[u(x) for x in c2]}, v = {[v(x) for x in c6]}")
print(f"  well defined: {yn(well)}; 0 -> Z/2 -> Z/6 -> Z/3 -> 0 exact: {yn(oct_ex)}")
print(f"  |Ext1(Z/3,Z/2)| = {ext32}, so the third map is 0; pairs (x mod 2, x mod 3): {crt}")
oz = [len(ker(2, 2)), len(ker(2, 6)), len(ker(2, 3)), len(coker(2, 2)), len(coker(2, 6)), len(coker(2, 3))]
print(f"  Hom(Z/2,-) on Z/2 -> Z/6 -> Z/3: sizes {oz}, alternating product: {alt(oz + [1])}")
assert (len(c2), len(c3), len(c6)) == (2, 3, 6) and well and oct_ex and ext32 == 1 and crt == 6
assert alt(oz + [1]) == "1/1"

# what breaks
fill = [c for c in coker(2, 0) if all(c * (a % 2) * (b % 2) == -c * ((a // 2) + (b // 2) - (a + b) // 2)
                                     for a in elems(0) for b in elems(0))]  # h o (mod 2) splits on Z
order4 = min(k for k in range(1, 9) if cls(4, 0, k) == 0)
print(f"breaks: Hom only, sizes 1, 1, 2 then 0, alternating product: {alt(sizes[:3])}")
img1 = {apply(1, x, t, m) for x in T[1]}         # with the third arrow 0, its kernel is all of Hom(Z/2,Z/2)
print(f"breaks: third arrow 0: at Hom(Z/2,Z/2) the kernel has {len(T[2])} elements, the image {len(img1)}")
print(f"breaks: cone of 0: Z/2 -> Z/2 read as its cokernel: Hom(Z/2,-) has {len(ker(2, 2))} elements,"
      f" true {len(ker(2, 2)) * len(coker(2, 2))}")
print(f"breaks: fill-ins of the zero square into 0 -> Z[1] -> Z[1] -> 0: {len(fill)}")
print(f"breaks: cone of times 4 (times 2, twice): order of 1 is {order4}; in Z/2 + Z/2 it is at most 2")
assert alt(sizes[:3]) == "2/1" and len(T[2]) == 2 and len(img1) == 1 and len(fill) == 2 and order4 == 4

# try changing
for tt, mm in ((2, 3), (4, 2), (3, 2)):
    S = [len(x) for x in terms(tt, mm)]
    assert all(exact_at(tt, mm, k) for k in range(1, 6)) and alt(S) == "1/1"
    print(f"try: Hom(Z/{tt},-) on Z -{mm}-> Z -> Z/{mm}: sizes {S}, image of delta"
          f" {sorted({apply(2, x, tt, mm) for x in terms(tt, mm)[2]})}")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
road 1, Hom(Z/2,-) on Z -2-> Z -> Z/2 -> Z[1]
  Hom(Z/2,Z)     1 element(s)
  Hom(Z/2,Z)     1 element(s)
  Hom(Z/2,Z/2)   2 element(s)
  Ext1(Z/2,Z)    2 element(s)
  Ext1(Z/2,Z)    2 element(s)
  Ext1(Z/2,Z/2)  2 element(s)
  Ext2(Z/2,Z)    1 element(s)
  maps on the class 1: delta -> 1, times 2 -> 0, mod 2 -> 1
  exact at places 1-5: yes yes yes yes yes; sizes, alternating product: 1/1
road 2, Yoneda: extension classes in Ext1(Z/2,Z): 2, in Ext1(Z/2,Z/2): 2
  additive maps Z/2 -> Z/2 among all 4 functions: 2
  delta(id) = Z -2-> Z -> Z/2, cocycle [0, 0, 0, 1], split: no
  pushed along times 2: cocycle [0, 0, 0, 2], split: yes
  pushed along mod 2: split: no, largest order in E: 4 (split E: 2)
octahedron: cone sizes 2, 3, 6; u = [0, 3], v = [0, 1, 2, 0, 1, 2]
  well defined: yes; 0 -> Z/2 -> Z/6 -> Z/3 -> 0 exact: yes
  |Ext1(Z/3,Z/2)| = 1, so the third map is 0; pairs (x mod 2, x mod 3): 6
  Hom(Z/2,-) on Z/2 -> Z/6 -> Z/3: sizes [2, 2, 1, 2, 2, 1], alternating product: 1/1
breaks: Hom only, sizes 1, 1, 2 then 0, alternating product: 2/1
breaks: third arrow 0: at Hom(Z/2,Z/2) the kernel has 2 elements, the image 1
breaks: cone of 0: Z/2 -> Z/2 read as its cokernel: Hom(Z/2,-) has 2 elements, true 4
breaks: fill-ins of the zero square into 0 -> Z[1] -> Z[1] -> 0: 2
breaks: cone of times 4 (times 2, twice): order of 1 is 4; in Z/2 + Z/2 it is at most 2
try: Hom(Z/2,-) on Z -3-> Z -> Z/3: sizes [1, 1, 1, 2, 2, 1, 1], image of delta [0]
try: Hom(Z/4,-) on Z -2-> Z -> Z/2: sizes [1, 1, 2, 4, 4, 2, 1], image of delta [0, 2]
try: Hom(Z/3,-) on Z -2-> Z -> Z/2: sizes [1, 1, 1, 3, 3, 1, 1], image of delta [0]
ALL CHECKS PASS
```

Roads 1 and 2 agree on every size and on the three maps. The mod-2 push of the carry builds a group with an element of order 4: $`\mathbb{Z}/4`$.

### Rust

The same checks and the same output. Sets are `BTreeSet`, so they print in order. No crates.

```rust
// Triangulated categories -- the check behind the card.  std only, no crates.
// Every group is cyclic, Z/n, with n = 0 meaning Z, searched on the window [-W, W].
// Hom(Z/t, B[i]) is read off the resolution 0 -> Z -t-> Z -> Z/t -> 0: it is H^i of [B -t-> B].
use std::collections::BTreeSet;
const W: i64 = 40;

fn elems(n: i64, w: i64) -> Vec<i64> { if n > 0 { (0..n).collect() } else { (-w..=w).collect() } }
fn red(n: i64, x: i64) -> i64 { if n > 0 { x.rem_euclid(n) } else { x } }
fn ker(t: i64, n: i64) -> Vec<i64> { elems(n, W).into_iter().filter(|&x| red(n, t * x) == 0).collect() }
fn cls(t: i64, n: i64, x: i64) -> i64 {
    elems(n, W).iter().map(|&y| red(n, x + t * y)).filter(|&v| v >= 0).min().unwrap()
}
fn coker(t: i64, n: i64) -> Vec<i64> {
    elems(n, W).iter().map(|&x| cls(t, n, x)).collect::<BTreeSet<_>>().into_iter().collect()
}
fn terms(t: i64, m: i64) -> Vec<Vec<i64>> {
    vec![ker(t, 0), ker(t, 0), ker(t, m), coker(t, 0), coker(t, 0), coker(t, m), vec![0]]
}
fn apply(k: usize, x: i64, t: i64, m: i64) -> i64 {
    match k {
        0 => m * x,
        1 => red(m, x),
        // the connecting map, by the snake chase: lift, apply t, pull back along "times m"
        2 => cls(t, 0, *elems(0, W).iter().find(|&&p| m * p == t * x).unwrap()),
        3 => cls(t, 0, m * x),
        4 => cls(t, m, x),
        _ => 0,
    }
}
fn exact_at(t: i64, m: i64, k: usize) -> bool {
    let tt = terms(t, m);
    assert!(tt[k].iter().all(|&x| tt[k + 1].contains(&apply(k, x, t, m))));
    let im: BTreeSet<i64> = tt[k - 1].iter().map(|&x| apply(k - 1, x, t, m)).collect();
    let kr: BTreeSet<i64> = tt[k].iter().copied().filter(|&x| apply(k, x, t, m) == 0).collect();
    im == kr
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a } else { gcd(b, a % b) } }
fn alt(sizes: &[usize]) -> String {
    let (mut a, mut b) = (1i64, 1i64);
    for (i, &s) in sizes.iter().enumerate() { if i % 2 == 0 { a *= s as i64 } else { b *= s as i64 } }
    let g = gcd(a, b);
    format!("{}/{}", a / g, b / g)
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
// road 2: Yoneda.  f = [f(0,0), f(0,1), f(1,0), f(1,1)], a 2-cocycle Z/2 x Z/2 -> Z/n
fn is_cocycle(n: i64, f: &[i64; 4]) -> bool {
    let ff = |a: usize, b: usize| f[2 * a + b];
    if ff(0, 1) != ff(1, 0) { return false; }
    for a in 0..2 { for b in 0..2 { for c in 0..2 {
        if red(n, ff(a, b) + ff((a + b) % 2, c) - ff(b, c) - ff(a, (b + c) % 2)) != 0 { return false; }
    } } }
    true
}
fn is_cob(n: i64, f: &[i64; 4], w: i64) -> bool {
    let target: Vec<i64> = f.iter().map(|&v| red(n, v)).collect();
    for &h0 in &elems(n, w) { for &h1 in &elems(n, w) {
        let h = [h0, h1];
        let c: Vec<i64> = (0..4).map(|i| { let (a, b) = (i / 2, i % 2); red(n, h[a] + h[b] - h[(a + b) % 2]) }).collect();
        if c == target { return true; }
    } }
    false
}
fn ext_classes(n: i64, w: i64) -> usize {
    let e = elems(n, w);
    let mut reps: Vec<[i64; 4]> = vec![];
    for &a in &e { for &b in &e { for &c in &e { for &d in &e {
        let f = [a, b, c, d];
        if is_cocycle(n, &f) && !reps.iter().any(|r| is_cob(n, &[a - r[0], b - r[1], c - r[2], d - r[3]], 2 * w + 2)) {
            reps.push(f);
        }
    } } } }
    reps.len()
}
fn max_order(n: i64, f: &[i64; 4]) -> i64 { // E = B x Z/2, (b,a)+(b',a') = (b+b'+f(a,a'), a+a')
    let add = |p: (i64, usize), q: (i64, usize)| (red(n, p.0 + q.0 + f[2 * p.1 + q.1]), (p.1 + q.1) % 2);
    let mut best = 0;
    for b in 0..n { for a in 0..2 {
        let g = (b, a);
        let (mut k, mut s) = (1, g);
        while s != (0, 0) { s = add(s, g); k += 1; }
        best = best.max(k);
    } }
    best
}

fn main() {
    let (t, m) = (2, 2);
    let tt = terms(t, m);
    let sizes: Vec<usize> = tt.iter().map(|x| x.len()).collect();
    println!("road 1, Hom(Z/2,-) on Z -2-> Z -> Z/2 -> Z[1]");
    let names = ["Hom(Z/2,Z)", "Hom(Z/2,Z)", "Hom(Z/2,Z/2)", "Ext1(Z/2,Z)", "Ext1(Z/2,Z)", "Ext1(Z/2,Z/2)", "Ext2(Z/2,Z)"];
    for (nm, s) in names.iter().zip(&sizes) { println!("  {:<14} {} element(s)", nm, s); }
    println!("  maps on the class 1: delta -> {}, times 2 -> {}, mod 2 -> {}", apply(2, 1, t, m), apply(3, 1, t, m), apply(4, 1, t, m));
    let ex: Vec<bool> = (1..6).map(|k| exact_at(t, m, k)).collect();
    println!("  exact at places 1-5: {}; sizes, alternating product: {}", ex.iter().map(|&e| yn(e)).collect::<Vec<_>>().join(" "), alt(&sizes));
    assert!(sizes == vec![1, 1, 2, 2, 2, 2, 1] && ex.iter().all(|&e| e) && alt(&sizes) == "1/1");
    assert!(apply(2, 1, t, m) == 1 && apply(3, 1, t, m) == 0 && apply(4, 1, t, m) == 1);

    let (rz, r2) = (ext_classes(0, 2), ext_classes(2, 1));
    let s = |a: i64| a; // section of Z -> Z/2 for the extension Z -2-> Z
    let mut yon = [0i64; 4];
    for i in 0..4 { let (a, b) = ((i / 2) as i64, (i % 2) as i64); yon[i] = (s(a) + s(b) - s((a + b) % 2)) / 2; }
    let yon2 = yon.map(|v| 2 * v);
    let yonm = yon.map(|v| v % 2);
    let homs = (0..4usize).filter(|&i| { let h = [(i / 2) as i64, (i % 2) as i64]; (0..4usize).all(|j| { let (a, b) = (j / 2, j % 2); (h[(a + b) % 2] - h[a] - h[b]).rem_euclid(2) == 0 }) }).count();
    println!("road 2, Yoneda: extension classes in Ext1(Z/2,Z): {}, in Ext1(Z/2,Z/2): {}", rz, r2);
    println!("  additive maps Z/2 -> Z/2 among all 4 functions: {}", homs);
    println!("  delta(id) = Z -2-> Z -> Z/2, cocycle {:?}, split: {}", yon, yn(is_cob(0, &yon, 3)));
    println!("  pushed along times 2: cocycle {:?}, split: {}", yon2, yn(is_cob(0, &yon2, 3)));
    println!("  pushed along mod 2: split: {}, largest order in E: {} (split E: {})", yn(is_cob(2, &yon, 1)), max_order(2, &yonm), max_order(2, &[0; 4]));
    assert!(is_cocycle(0, &yon) && rz == sizes[3] && r2 == sizes[5] && homs == sizes[2]);
    assert!(!is_cob(0, &yon, 3) && is_cob(0, &yon2, 3) && !is_cob(2, &yon, 1));
    assert!(max_order(2, &yonm) == 4 && max_order(2, &[0; 4]) == 2);

    // octahedral axiom on Z -2-> Z -3-> Z: cones Z/2, Z/3, Z/6, and the new triangle Z/2 -> Z/6 -> Z/3
    let (c2, c3, c6) = (coker(2, 0), coker(3, 0), coker(6, 0));
    let u = |x: i64| cls(6, 0, 3 * x); // cone(x2) -> cone(x6): induced by "times 3"
    let v = |x: i64| cls(3, 0, x);     // cone(x6) -> cone(x3): induced by the identity
    let well = elems(0, W).iter().all(|&x| u(cls(2, 0, x)) == cls(6, 0, 3 * x) && v(cls(6, 0, x)) == cls(3, 0, x));
    let imu: BTreeSet<i64> = c2.iter().map(|&x| u(x)).collect();
    let imv: BTreeSet<i64> = c6.iter().map(|&x| v(x)).collect();
    let kerv: BTreeSet<i64> = c6.iter().copied().filter(|&x| v(x) == 0).collect();
    let oct_ex = imu.len() == c2.len() && imv == c3.iter().copied().collect() && imu == kerv;
    let crt = c6.iter().map(|&x| (x % 2, x % 3)).collect::<BTreeSet<_>>().len();
    let ext32 = coker(3, 2).len(); // Ext1(Z/3, Z/2): where the third map lives
    println!("octahedron: cone sizes {}, {}, {}; u = {:?}, v = {:?}", c2.len(), c3.len(), c6.len(),
             c2.iter().map(|&x| u(x)).collect::<Vec<_>>(), c6.iter().map(|&x| v(x)).collect::<Vec<_>>());
    println!("  well defined: {}; 0 -> Z/2 -> Z/6 -> Z/3 -> 0 exact: {}", yn(well), yn(oct_ex));
    println!("  |Ext1(Z/3,Z/2)| = {}, so the third map is 0; pairs (x mod 2, x mod 3): {}", ext32, crt);
    let mut oz = vec![ker(2, 2).len(), ker(2, 6).len(), ker(2, 3).len(), coker(2, 2).len(), coker(2, 6).len(), coker(2, 3).len()];
    let shown = format!("{:?}", oz);
    oz.push(1);
    println!("  Hom(Z/2,-) on Z/2 -> Z/6 -> Z/3: sizes {}, alternating product: {}", shown, alt(&oz));
    assert!((c2.len(), c3.len(), c6.len()) == (2, 3, 6) && well && oct_ex && ext32 == 1 && crt == 6);
    assert!(alt(&oz) == "1/1");

    // what breaks
    let fill = coker(2, 0).iter().filter(|&&c| elems(0, W).iter().all(|&a| elems(0, W).iter().all(|&b|
        c * a.rem_euclid(2) * b.rem_euclid(2) == -c * (a.div_euclid(2) + b.div_euclid(2) - (a + b).div_euclid(2))))).count();
    let order4 = (1..9).find(|&k| cls(4, 0, k) == 0).unwrap();
    println!("breaks: Hom only, sizes 1, 1, 2 then 0, alternating product: {}", alt(&sizes[..3]));
    let img1: BTreeSet<i64> = tt[1].iter().map(|&x| apply(1, x, t, m)).collect(); // third arrow 0: kernel is all of Hom(Z/2,Z/2)
    println!("breaks: third arrow 0: at Hom(Z/2,Z/2) the kernel has {} elements, the image {}", tt[2].len(), img1.len());
    println!("breaks: cone of 0: Z/2 -> Z/2 read as its cokernel: Hom(Z/2,-) has {} elements, true {}",
             ker(2, 2).len(), ker(2, 2).len() * coker(2, 2).len());
    println!("breaks: fill-ins of the zero square into 0 -> Z[1] -> Z[1] -> 0: {}", fill);
    println!("breaks: cone of times 4 (times 2, twice): order of 1 is {}; in Z/2 + Z/2 it is at most 2", order4);
    assert!(alt(&sizes[..3]) == "2/1" && tt[2].len() == 2 && img1.len() == 1 && fill == 2 && order4 == 4);

    // try changing
    for (t2, m2) in [(2, 3), (4, 2), (3, 2)] {
        let s2: Vec<usize> = terms(t2, m2).iter().map(|x| x.len()).collect();
        assert!((1..6).all(|k| exact_at(t2, m2, k)) && alt(&s2) == "1/1");
        let img: BTreeSet<i64> = terms(t2, m2)[2].iter().map(|&x| apply(2, x, t2, m2)).collect();
        println!("try: Hom(Z/{},-) on Z -{}-> Z -> Z/{}: sizes {:?}, image of delta {:?}", t2, m2, m2, s2, img.into_iter().collect::<Vec<_>>());
    }
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
road 1, Hom(Z/2,-) on Z -2-> Z -> Z/2 -> Z[1]
  Hom(Z/2,Z)     1 element(s)
  Hom(Z/2,Z)     1 element(s)
  Hom(Z/2,Z/2)   2 element(s)
  Ext1(Z/2,Z)    2 element(s)
  Ext1(Z/2,Z)    2 element(s)
  Ext1(Z/2,Z/2)  2 element(s)
  Ext2(Z/2,Z)    1 element(s)
  maps on the class 1: delta -> 1, times 2 -> 0, mod 2 -> 1
  exact at places 1-5: yes yes yes yes yes; sizes, alternating product: 1/1
road 2, Yoneda: extension classes in Ext1(Z/2,Z): 2, in Ext1(Z/2,Z/2): 2
  additive maps Z/2 -> Z/2 among all 4 functions: 2
  delta(id) = Z -2-> Z -> Z/2, cocycle [0, 0, 0, 1], split: no
  pushed along times 2: cocycle [0, 0, 0, 2], split: yes
  pushed along mod 2: split: no, largest order in E: 4 (split E: 2)
octahedron: cone sizes 2, 3, 6; u = [0, 3], v = [0, 1, 2, 0, 1, 2]
  well defined: yes; 0 -> Z/2 -> Z/6 -> Z/3 -> 0 exact: yes
  |Ext1(Z/3,Z/2)| = 1, so the third map is 0; pairs (x mod 2, x mod 3): 6
  Hom(Z/2,-) on Z/2 -> Z/6 -> Z/3: sizes [2, 2, 1, 2, 2, 1], alternating product: 1/1
breaks: Hom only, sizes 1, 1, 2 then 0, alternating product: 2/1
breaks: third arrow 0: at Hom(Z/2,Z/2) the kernel has 2 elements, the image 1
breaks: cone of 0: Z/2 -> Z/2 read as its cokernel: Hom(Z/2,-) has 2 elements, true 4
breaks: fill-ins of the zero square into 0 -> Z[1] -> Z[1] -> 0: 2
breaks: cone of times 4 (times 2, twice): order of 1 is 4; in Z/2 + Z/2 it is at most 2
try: Hom(Z/2,-) on Z -3-> Z -> Z/3: sizes [1, 1, 1, 2, 2, 1, 1], image of delta [0]
try: Hom(Z/4,-) on Z -2-> Z -> Z/2: sizes [1, 1, 2, 4, 4, 2, 1], image of delta [0, 2]
try: Hom(Z/3,-) on Z -2-> Z -> Z/2: sizes [1, 1, 1, 3, 3, 1, 1], image of delta [0]
ALL CHECKS PASS
```

### Lean

Lean proves the Hom sequence and the cone facts for every pretriangulated category, that derived categories are triangulated, and the example's arithmetic.

- Take a distinguished triangle A → B → C → A[1] in a pretriangulated category, and any object W. Then the Hom sequence from W is exact at every place.
- Every arrow f has a cone, and any two cones of f are isomorphic.
- The derived category of any abelian category is triangulated: it obeys TR1 to TR4.
- Among the whole numbers from −20 to 20, times 2 kills only 0.
- On $`\mathbb{Z}/2`$, times 2 kills both elements, and its image is {0}.
- The sizes 1, 1, 2, 2, 2, 2, 1 have alternating product 1/1. Plain Hom's 1, 1, 2 gives 2/1.
- Take u, times 3 from $`\mathbb{Z}/2`$ to $`\mathbb{Z}/6`$, and v, mod 3. Then u is one-to-one, its image is the kernel of v, and v is onto.
- The pairs (x mod 2, x mod 3) for the 6 classes x in $`\mathbb{Z}/6`$ are all different.
- In $`\mathbb{Z}/4`$ the class 1 has order 4. In $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$ every element p has p + p = 0.

The Ext groups themselves, δ, the two fill-ins and the cocycle counts are left to the Python and Rust checks.

```lean
-- Triangulated categories: in a pretriangulated category every object W turns each distinguished triangle into a long exact sequence of Hom groups, cones exist and are unique up to isomorphism, and the derived category of an abelian category is triangulated.
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.Interval

open CategoryTheory CategoryTheory.Limits CategoryTheory.Pretriangulated

section Pretriangulated

variable {C : Type*} [Category C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

omit [HasZeroObject C] [HasShift C ℤ] [∀ n : ℤ, (shiftFunctor C n).Additive]
  [Pretriangulated C] in
lemma comp_iso_eq_zero_iff {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) [IsIso g] :
    f ≫ g = 0 ↔ f = 0 := by
  constructor
  · intro h
    simpa using congrArg (· ≫ inv g) h
  · rintro rfl; simp

#print axioms comp_iso_eq_zero_iff

lemma exact_shift_mid (W : C) {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (h : Z ⟶ X⟦(1 : ℤ)⟧)
    (hT : Triangle.mk f g h ∈ distTriang C) (i : ℤ) (x : W ⟶ Y⟦i⟧) :
    x ≫ g⟦i⟧' = 0 ↔ ∃ y : W ⟶ X⟦i⟧, y ≫ f⟦i⟧' = x := by
  have hS : Triangle.mk (i.negOnePow • f⟦i⟧') (i.negOnePow • g⟦i⟧')
      (i.negOnePow • h⟦i⟧' ≫ (shiftFunctorComm C 1 i).hom.app X) ∈ distTriang C :=
    Triangle.shift_distinguished _ hT i
  constructor
  · intro hx
    obtain ⟨y, hy⟩ := Triangle.coyoneda_exact₂ _ hS x (by
      dsimp only [Triangle.mk_mor₂]
      rw [Linear.comp_units_smul, hx, smul_zero])
    refine ⟨i.negOnePow • y, ?_⟩
    dsimp only [Triangle.mk_mor₁] at hy
    rw [hy, Linear.comp_units_smul, Linear.units_smul_comp]
  · rintro ⟨y, rfl⟩
    have hfg : f ≫ g = 0 := comp_distTriang_mor_zero₁₂ _ hT
    rw [Category.assoc, ← Functor.map_comp, hfg, Functor.map_zero, comp_zero]

#print axioms exact_shift_mid

/-- The long exact Hom sequence. Let `A --f--> B --g--> C --δ--> A[1]` be a distinguished
triangle in a category satisfying TR1 to TR3, and let `W` be any test object. For every shift
`i`, in the sequence
`Hom(W, A[i]) --f_*--> Hom(W, B[i]) --g_*--> Hom(W, C[i]) --δ_*--> Hom(W, A[i+1]) --f_*--> Hom(W, B[i+1])`
(each map is "compose with the shifted arrow", and `δ_*` composes with `δ[i]` followed by the
identification `A[1][i] = A[i+1]`), the arrows killed by each map are exactly the arrows hit by
the map before it. Taken over all `i`, this is exactness at every place of the long sequence. -/
theorem hom_long_exact_sequence (W : C) (T : Triangle C) (hT : T ∈ distTriang C) (i : ℤ) :
    (∀ x : W ⟶ T.obj₂⟦i⟧, x ≫ T.mor₂⟦i⟧' = 0 ↔
      ∃ y : W ⟶ T.obj₁⟦i⟧, y ≫ T.mor₁⟦i⟧' = x) ∧
    (∀ x : W ⟶ T.obj₃⟦i⟧,
      x ≫ T.mor₃⟦i⟧' ≫ (shiftFunctorAdd' C 1 i (i + 1) (add_comm 1 i)).inv.app T.obj₁ = 0 ↔
      ∃ y : W ⟶ T.obj₂⟦i⟧, y ≫ T.mor₂⟦i⟧' = x) ∧
    (∀ x : W ⟶ T.obj₁⟦i + 1⟧, x ≫ T.mor₁⟦i + 1⟧' = 0 ↔
      ∃ y : W ⟶ T.obj₃⟦i⟧,
        y ≫ T.mor₃⟦i⟧' ≫ (shiftFunctorAdd' C 1 i (i + 1) (add_comm 1 i)).inv.app T.obj₁ = x) := by
  have hR : Triangle.mk T.mor₂ T.mor₃ (-T.mor₁⟦(1 : ℤ)⟧') ∈ distTriang C :=
    rot_of_distTriang _ hT
  have hRR : Triangle.mk T.mor₃ (-T.mor₁⟦(1 : ℤ)⟧') (-T.mor₂⟦(1 : ℤ)⟧') ∈ distTriang C :=
    rot_of_distTriang _ hR
  refine ⟨exact_shift_mid W T.mor₁ T.mor₂ T.mor₃ hT i, ?_, ?_⟩
  · intro x
    rw [← Category.assoc, comp_iso_eq_zero_iff]
    exact exact_shift_mid W _ _ _ hR i x
  · intro x
    set e := (shiftFunctorAdd' C 1 i (i + 1) (add_comm 1 i))
    have nat : e.hom.app T.obj₁ ≫ (T.mor₁⟦(1:ℤ)⟧')⟦i⟧' = T.mor₁⟦i + 1⟧' ≫ e.hom.app T.obj₂ :=
      (e.hom.naturality T.mor₁).symm
    have key := exact_shift_mid W _ _ _ hRR i (x ≫ e.hom.app T.obj₁)
    simp only [Functor.map_neg, Preadditive.comp_neg, neg_eq_zero, Category.assoc] at key
    rw [nat, ← Category.assoc, comp_iso_eq_zero_iff] at key
    rw [key]
    constructor
    · rintro ⟨y, hy⟩
      refine ⟨y, ?_⟩
      rw [← Category.assoc, hy, Category.assoc, Iso.hom_inv_id_app, Category.comp_id]
    · rintro ⟨y, rfl⟩
      refine ⟨y, ?_⟩
      simp

/-- Cones exist and are unique up to isomorphism. Every arrow `f : A ⟶ B` sits in a
distinguished triangle `A --f--> B --> Z --> A[1]`, and any two such triangles have isomorphic
third corners `Z ≅ Z'` (the isomorphism itself is not unique). -/
theorem cone_exists_and_unique_up_to_iso {A B : C} (f : A ⟶ B) :
    (∃ (Z : C) (g : B ⟶ Z) (h : Z ⟶ A⟦(1 : ℤ)⟧), Triangle.mk f g h ∈ distTriang C) ∧
    ∀ (Z Z' : C) (g : B ⟶ Z) (h : Z ⟶ A⟦(1 : ℤ)⟧) (g' : B ⟶ Z') (h' : Z' ⟶ A⟦(1 : ℤ)⟧),
      Triangle.mk f g h ∈ distTriang C → Triangle.mk f g' h' ∈ distTriang C →
        Nonempty (Z ≅ Z') := by
  refine ⟨distinguished_cocone_triangle f, ?_⟩
  intro Z Z' g h g' h' hT hT'
  obtain ⟨e, -⟩ := exists_iso_of_arrow_iso _ _ hT hT' (Iso.refl _)
  exact ⟨Triangle.π₃.mapIso e⟩

end Pretriangulated

/-- The derived category of an abelian category is triangulated: it satisfies TR1 to TR3 and
the octahedral axiom TR4 (Weibel, sections 10.2 to 10.4). -/
theorem derivedCategory_isTriangulated (A : Type*) [Category A] [Abelian A]
    [HasDerivedCategory A] : IsTriangulated (DerivedCategory A) := by
  infer_instance

-- Hom(Z/2, Z) is the kernel of "times 2" on Z: only 0 (checked on -20..20).
example : (Finset.Icc (-20 : ℤ) 20).filter (fun x => 2 * x = 0) = {0} := by decide

-- Hom(Z/2, Z/2) is the kernel of "times 2" on Z/2: both elements, so 2 arrows.
example : (Finset.univ.filter (fun x : ZMod 2 => 2 * x = 0)).card = 2 := by decide

-- Ext^1(Z/2, Z/2) is the cokernel of "times 2" on Z/2: the image is {0}, leaving 2 classes.
example : Finset.univ.image (fun x : ZMod 2 => 2 * x) = {0} := by decide

-- The long sequence has sizes 1, 1, 2, 2, 2, 2, 1: alternating product 1/1.
example : (1 * 2 * 2 * 1 : ℕ) = 1 * 2 * 2 := by norm_num

-- Plain Hom stops at 1, 1, 2: alternating product 2/1, not 1.
example : (1 * 2 : ℕ) ≠ 1 := by norm_num

-- The octahedron for "times 2, then times 3": u sends x in Z/2 to 3x in Z/6, v is "mod 3";
-- u is one-to-one, its image is the kernel of v, and v is onto Z/3.
example : Finset.univ.image (fun x : ZMod 2 => 3 * (x.val : ZMod 6)) =
    Finset.univ.filter (fun y : ZMod 6 => y.val % 3 = 0) := by decide
example : (Finset.univ.image (fun x : ZMod 2 => 3 * (x.val : ZMod 6))).card = 2 := by decide
example : Finset.univ.image (fun y : ZMod 6 => (y.val : ZMod 3)) = Finset.univ := by decide

-- Chinese remainder: x mod 6 is fixed by (x mod 2, x mod 3), so Z/6 = Z/2 + Z/3.
example : (Finset.univ.image (fun y : ZMod 6 => ((y.val : ZMod 2), (y.val : ZMod 3)))).card = 6 := by
  decide

-- "Times 2, then times 2": the cone Z/4 has an element of order 4, unlike Z/2 + Z/2.
example : (1 : ZMod 4) + 1 ≠ 0 ∧ (1 : ZMod 4) + 1 + 1 ≠ 0 ∧ (1 : ZMod 4) + 1 + 1 + 1 = 0 := by
  decide
example : ∀ p : ZMod 2 × ZMod 2, p + p = 0 := by decide

#print axioms hom_long_exact_sequence
#print axioms cone_exists_and_unique_up_to_iso
#print axioms derivedCategory_isTriangulated
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'comp_iso_eq_zero_iff' depends on axioms: [propext, Classical.choice]
'exact_shift_mid' depends on axioms: [propext, Classical.choice, Quot.sound]
'hom_long_exact_sequence' depends on axioms: [propext, Classical.choice, Quot.sound]
'cone_exists_and_unique_up_to_iso' depends on axioms: [propext, Classical.choice, Quot.sound]
'derivedCategory_isTriangulated' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: test with $`\mathbb{Z}/4`$, `terms(4, 2)`. Sizes 1, 1, 2, 4, 4, 2, 1; the image of δ is {0, 2}, so δ is one-to-one but not onto.
> - Guess first: use the times-3 triangle with test object $`\mathbb{Z}/2`$, `terms(2, 3)`. Sizes 1, 1, 1, 2, 2, 1, 1: times 3 is an isomorphism on $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z})`$.
> - Guess first: test with $`\mathbb{Z}/3`$ on the times-2 triangle, `terms(3, 2)`. Sizes 1, 1, 1, 3, 3, 1, 1.
> - Guess first: make case 2 of `apply` return 0, killing δ. Exactness fails at places 2 and 3, and the assert after road 1 stops the run.

---

## The usual mistake

> [!warning]
> **Treating the cone as a function of the arrow.** Every arrow has a cone, and two cones of one arrow are isomorphic, but neither that isomorphism nor the maps between cones are unique. Step 5 finds two fill-ins for one square. So the axioms of a triangulated category do not define "the cone of a diagram of arrows".
>
> Smaller traps:
> - **Every cone is a cokernel.** Only for one-to-one arrows: for the zero arrow on $`\mathbb{Z}/2`$ it gives 2 arrows from $`\mathbb{Z}/2`$ where the cone has 4.
> - **Any three arrows with zero composites form a triangle.** With δ = 0 the sequence has kernel 2 and image 1 at $`\mathrm{Hom}(\mathbb{Z}/2, \mathbb{Z}/2)`$.
> - **Cones of a composite split.** "Times 2, then times 2" gives $`\mathbb{Z}/4`$, with an element of order 4.
> - **Plain Hom is enough.** It gives $`0, 0, \mathbb{Z}/2`$, alternating product 2/1.

---

## Where you meet it in real life

- **Sheaf cohomology.** A short exact sequence of sheaves is a triangle, and $`\mathrm{Hom}(\mathcal{O}_X, -)`$ turns it into the long exact sequence of [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md). Here $`\mathcal{O}_X`$ is the sheaf of functions on X.
- **Derived categories of varieties.** Bondal and Orlov proved that a smooth projective variety with ample or anti-ample canonical bundle is determined by its triangulated derived category.
- **Fourier–Mukai transforms.** Mukai showed that an abelian variety and its dual have equivalent derived categories, though the varieties can differ.
- **Stable homotopy theory.** Spectra form a triangulated category whose triangles are cofibre sequences.
- **Modules over** $`\mathbb{F}_2[x]/(x^2)`$. In the shelf's house example, Ext of $`\mathbb{F}_2`$ is $`\mathbb{F}_2`$ in every degree. In the triangulated stable module category the shift sends $`\mathbb{F}_2`$ to itself, because the kernel of the map from $`\mathbb{F}_2[x]/(x^2)`$ onto $`\mathbb{F}_2`$ is the multiples of x, a copy of $`\mathbb{F}_2`$.

> **Say it back**
> A derived category keeps exact sequences as triangles A → B → C → A[1], whose last arrow records the gluing. Four axioms govern them: cones exist, triangles rotate, squares have fill-ins, and cones of a composite form a triangle. From these, arrows out of any test object form a long exact sequence; for $`\mathbb{Z}/2`$ against the ruler it is 0, 0, ℤ/2, ℤ/2, ℤ/2, ℤ/2, 0. Fill-ins are not unique, so the axioms do not make the cone a functor.

---

## What this builds on

- [Derived categories](09-derived-categories.md): the category this card axiomatises, where $`\mathrm{Hom}(M, N[i]) = \mathrm{Ext}^i(M, N)`$.
- [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md): the chain-level mapping cone, functorial before the derived category forgets its choices.
- [Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md): the ruler, exactness and the connecting map, which is δ here.

## Where this goes next

- [Group cohomology](11-group-cohomology-and-the-bar-resolution.md): Ext over a group ring, where each short exact sequence of coefficients gives a triangle and so a long exact sequence.
- [The Grothendieck spectral sequence](14-grothendieck-spectral-sequence-and-lyndon-hochschild-serre.md): the derived functor of a composite, built from derived functors that are exact functors between triangulated categories.
- [Categories and functors](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/01-categories-and-functors.md): the category language used here in one line, set out in full.
- [Stable infinity-categories in outline](../../24-Computability%20and%20complexity/09-Toposes%20and%20Higher%20Categories/12-stable-infinity-categories-in-outline.md): a setting where the cone is canonical, so fill-ins are unique up to a contractible choice.
- [Tilting in outline](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/06-tilting-modules-and-derived-equivalences-in-outline.md): a tilting module T over a finite-dimensional algebra A gives a new algebra End(T) with the same derived category, and turning one arrow of a quiver around is the simplest case.

The question this card leaves open: what extra structure makes cones functorial while keeping the long exact sequences?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Neeman, Amnon. *Triangulated Categories*. Annals of Mathematics Studies 148, Princeton University Press, 2001. [doi:10.1515/9781400837212](https://doi.org/10.1515/9781400837212). Chapter 1: the axioms TR1 to TR4, pretriangulated categories and homological functors.
- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge Studies in Advanced Mathematics 38, Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Sections 10.2 to 10.4: triangulated categories, and the proof that the homotopy and derived categories are triangulated.
- Huybrechts, Daniel. *Fourier–Mukai Transforms in Algebraic Geometry*. Oxford Mathematical Monographs, Oxford University Press, 2006. [doi:10.1093/acprof:oso/9780199296866.001.0001](https://doi.org/10.1093/acprof:oso/9780199296866.001.0001). Chapter 1 on triangulated categories, and the Bondal–Orlov and Mukai results above.
- Gelfand, Sergei I., and Yuri I. Manin. *Methods of Homological Algebra*, 2nd ed. Springer Monographs in Mathematics, 2003. [doi:10.1007/978-3-662-12492-5](https://doi.org/10.1007/978-3-662-12492-5). The octahedral axiom drawn as an octahedron, and t-structures with their hearts.
