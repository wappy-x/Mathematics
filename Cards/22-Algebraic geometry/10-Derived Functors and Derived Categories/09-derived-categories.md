# Derived categories: complexes with quasi-isomorphisms made invertible, where Ext becomes an ordinary Hom

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Derived categories

---

## General Overview

Take the integers and the map "times 2" from $`\mathbb{Z}`$ to $`\mathbb{Z}`$. Write it as a complex C: a copy of $`\mathbb{Z}`$ in degree −1, a copy in degree 0, and the map between them. Its homology (cycles modulo boundaries, degree by degree) is 0 in degree −1, because times 2 kills nothing. In degree 0 it is $`\mathbb{Z}/2\mathbb{Z} = \mathbb{Z}/2`$, the integers modulo 2.

So C has the same homology as the single group $`\mathbb{Z}/2`$. Reducing modulo 2 gives a chain map (one map per degree, commuting with the complexes' maps) $`q : C \to \mathbb{Z}/2`$ that matches the homology exactly. Yet no nonzero chain map goes back: a map from $`\mathbb{Z}/2`$ into $`\mathbb{Z}`$ must send 1 to an integer g with 2g = 0, and only g = 0 works. Homology says "the same"; chain maps say "different".

The **derived category** settles the dispute by decree. It keeps the complexes, and it declares every map that matches homology to be invertible. In it, C and $`\mathbb{Z}/2`$ are isomorphic. The payoff is Ext (the groups that count ways to glue one module under another). It needed a resolution and a recipe; here it becomes a plain set of arrows: the arrows from $`\mathbb{Z}/2`$ to $`\mathbb{Z}/2`$ moved one degree are $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2) = \mathbb{Z}/2`$, with 2 elements.

The new category also keeps more than homology. Over the ring $`A = \mathbb{F}_2[x]/(x^2)`$ (the four elements a + bx with a, b in $`\mathbb{F}_2 = \{0, 1\}`$, the field of two elements, and $`x^2 = 0`$), the complex "A, times x, A" has homology $`\mathbb{F}_2`$ in two adjacent degrees. It is not the sum of those two pieces: a class $`t^2`$ in $`\mathrm{Ext}^2`$ (two-step gluings) glues them. Here t is the basic one-step gluing of $`\mathbb{F}_2`$ under itself, and $`t^2`$ is t spliced with t. Over $`\mathbb{Z}`$ no such glue exists, and every complex is the sum of its homology.

**The derived category is the category of complexes with every quasi-isomorphism (a map that matches homology) made invertible; its arrows are roofs, a map backwards along a quasi-isomorphism followed by a map forwards, and for modules the arrows from M to N shifted n places are exactly $`\mathrm{Ext}^n(M, N)`$.**

**What kind of fact this is:** a construction (a definition by a universal property), and three theorems proved on this card in Why it works: arrows are single roofs, Hom equals Ext, and over $`\mathbb{Z}`$ every complex of free groups splits into its shifted homology. That the calculus of fractions holds is proved in outline, with a source. The gluing-class test is a theorem stated with a source.

### The picture: the roof that is Ext¹

```mermaid
flowchart LR
    C["C = [ Z → Z ], times 2<br/>degrees −1 and 0"] -->|"q: reduce mod 2<br/>a quasi-isomorphism"| M["Z/2<br/>in degree 0"]
    C -->|"f: 1 ↦ 1 in degree −1"| N["Z/2[1]<br/>Z/2 in degree −1"]
```

Read the roof as "go back along q, then forward along f". No chain map from $`\mathbb{Z}/2`$ to $`\mathbb{Z}/2[1]`$ does this, since the two sit in different degrees. In the derived category the roof is an arrow, and it is the nonzero element of $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2)`$: the extension $`\mathbb{Z}/4`$, with $`\mathbb{Z}/2`$ glued under $`\mathbb{Z}/2`$.

---

## The formula

Carried over, each in one line:

- An **abelian category** $`\mathcal{A}`$ is a setting where maps have kernels and cokernels that behave as for modules; here it is always modules over a ring R ([Abelian categories](01-abelian-categories.md)).
- A **complex** X is a row of modules $`X^i`$ with maps $`d : X^i \to X^{i+1}`$ and $`d \circ d = 0`$; its homology is $`H^i(X) = \ker d / \mathrm{im}\, d`$ in degree i. This card counts degrees upwards, $`X^i = X_{-i}`$, so a resolution sits in degrees 0, −1, −2 and so on. Two chain maps are **homotopic** when they differ by $`dh + hd`$ for maps h going down one degree (a **homotopy**) ([Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md)).
- The **homotopy category** $`K(\mathcal{A})`$ has the complexes as objects and chain maps up to homotopy as arrows. The **cone** of a chain map is the complex that is exact exactly when the map is an isomorphism on homology (same card).
- $`\mathrm{Ext}^n_R(M, N)`$ is the n-th homology of $`\mathrm{Hom}(P, N)`$ for a projective resolution P of M ([Derived functors](06-derived-functors-and-delta-functors.md), [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md)).

New here, in words first:

- A **category** is a collection of objects with arrows between them that compose, and an identity arrow on each object. A **functor** sends objects to objects and arrows to arrows and respects composition.
- A **quasi-isomorphism** is a chain map that gives an isomorphism on every $`H^i`$. The reduction q above is one.
- The **shift** $`X[n]`$ moves a complex n places to the left: $`X[n]^i = X^{i+n}`$. A module N is a complex sitting in degree 0, so $`N[1]`$ sits in degree −1.
- A **roof** from X to Y is a pair: a quasi-isomorphism $`s : X' \to X`$ and a chain map $`f : X' \to Y`$. It stands for "f after the inverse of s", written $`f s^{-1}`$.

The definition, and the main theorem:

```math
D(\mathcal{A}) = K(\mathcal{A})\big[\{\text{quasi-isomorphisms}\}^{-1}\big], \qquad \mathrm{Hom}_{D(\mathcal{A})}(X, Y) = \big\{\, X \xleftarrow{\;s\;} X' \xrightarrow{\;f\;} Y \,\big\} / \sim
```

**Read it aloud:** the derived category is the homotopy category with every quasi-isomorphism made invertible, and an arrow from X to Y is a roof, one quasi-isomorphism backwards and one chain map forwards, counted up to equivalence.

Two roofs are **equivalent** when a third roof maps to both and makes the diagram commute up to homotopy. The functor $`Q : K(\mathcal{A}) \to D(\mathcal{A})`$ sends a chain map f to the roof with s the identity.

```math
\mathrm{Hom}_{D(R)}\big(M, N[n]\big) \;\cong\; \mathrm{Ext}^n_R(M, N) \quad (n \ge 0), \qquad \mathrm{Hom}_{D(R)}\big(M, N[n]\big) = 0 \quad (n < 0)
```

**Read it aloud:** arrows in the derived category from a module M to a module N moved n degrees to the left are exactly the n-th Ext group, and there are none when n is negative.

For the overview's example, with $`\mathbb{Z}/2`$ as both M and N and n = 1, both sides have 2 elements.

Over the integers, and over any ring where submodules of free modules are projective (a **hereditary** ring: $`\mathbb{Z}`$, any field, any PID), there is a splitting:

```math
X \;\cong\; \bigoplus_i H^i(X)[-i] \quad \text{in } D(\mathbb{Z})
```

**Read it aloud:** over the integers, every complex is isomorphic in the derived category to the sum of its homology groups, each placed back in its own degree.

Derived functors move into D as single functors. A **left exact** functor F (one that keeps kernels, such as $`\mathrm{Hom}(M, -)`$) has a **total derived functor** $`RF`$ between derived categories of complexes bounded below: replace a complex by injectives (modules into which every map from a submodule extends), then apply F piece by piece. Its homology gives back the derived functors of [Derived functors](06-derived-functors-and-delta-functors.md):

```math
H^i\big(RF(N)\big) = R^iF(N), \qquad H^n\big(R\mathrm{Hom}(M, N)\big) = \mathrm{Ext}^n_R(M, N)
```

**Read it aloud:** the i-th homology of the total derived functor is the i-th classical derived functor; for Hom out of M, it is Ext.

The general obstruction, for a complex with homology only in degrees −1 and 0, is one class:

```math
\text{a complex with } H^{-1} = N,\ H^0 = M \ \text{ is split} \iff \text{its gluing class in } \mathrm{Ext}^2_R(M, N) \text{ is } 0
```

**Read it aloud:** a two-step complex is the plain sum of its two homology modules exactly when a single element of Ext two vanishes.

This is a theorem stated with a source (first book in Sources, chapter 10). Cutting X at degree 0 gives arrows $`N[1] \to X \to M`$ and a third arrow $`M \to N[2]`$, which is the gluing class. X splits exactly when that third arrow is 0.

Over $`\mathbb{Z}`$ that group is always 0. Over $`A = \mathbb{F}_2[x]/(x^2)`$, $`\mathrm{Ext}^2(\mathbb{F}_2, \mathbb{F}_2)`$ has 2 elements, and the complex "A, times x, A" uses the nonzero one, $`t^2`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`\mathcal{A}`$ | the ring, and its modules as an abelian category | $`\mathbb{Z}`$, or $`A = \mathbb{F}_2[x]/(x^2)`$ | a ring with nonzero $`\mathrm{Ext}^2`$ allows glued complexes |
| $`X`$, $`X^i`$, $`d`$, $`h`$ | a complex, its piece in degree i, its map, a homotopy | C: $`\mathbb{Z} \xrightarrow{\times 2} \mathbb{Z}`$ in degrees −1, 0 | — |
| $`H^i(X)`$, $`Z^i`$, $`B^i`$, $`V^i`$ | homology; cycles; boundaries; a complement to the cycles | $`H^0(C) = \mathbb{Z}/2`$, $`H^{-1}(C) = 0`$ | — |
| $`X[n]`$ | X moved n degrees left | $`\mathbb{Z}/2[1]`$ sits in degree −1 | each step left raises the Ext index by 1 |
| $`K(\mathcal{A})`$, $`D(\mathcal{A})`$, $`Q`$ | homotopy category; derived category; the functor between | $`\mathrm{Hom}_K(C, C)`$ has 2 classes; in D, C is $`\mathbb{Z}/2`$ | — |
| $`s`$, $`u`$, $`q`$ | quasi-isomorphisms | $`q : C \to \mathbb{Z}/2`$, reduce mod 2 | — |
| $`f`$, $`g`$, $`g'`$; $`f s^{-1}`$, $`X'`$, $`Y'`$ | chain maps; a roof, and tops of roofs | the picture: top C, $`f(1) = 1`$ | — |
| $`P`$, $`W`$, $`E`$ | a projective resolution; an exact complex; the middle of an extension | P = C for $`\mathbb{Z}/2`$; E = $`\mathbb{Z}/4`$ | — |
| $`M`$, $`N`$, $`n`$ | two modules and a degree | $`\mathbb{Z}/2`$, $`\mathbb{Z}/2`$, 1 | more steps of gluing |
| $`\mathrm{Ext}^n_R(M, N)`$; $`\varphi`$, $`\psi`$; $`F`$, $`RF`$, $`R^iF`$ | gluings of N under M in n steps; a cocycle and a coboundary's source; a left exact functor, its total and classical derived functors | $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2) = \mathbb{Z}/2`$ | — |
| $`x`$, $`\mathbb{F}_2`$, $`t`$, $`\mathbb{F}_p`$ | the element with $`x^2 = 0`$; $`A/xA`$; the generator of $`\mathrm{Ext}^1_A(\mathbb{F}_2, \mathbb{F}_2)`$; the field of p elements | $`t^2 \neq 0`$ glues "A, times x, A" | — |
| $`m`$, $`n`$ in `roofs(m, n)`; $`U`$, $`k`$ | sizes of the cyclic groups $`\mathbb{Z}/m`$, $`\mathbb{Z}/n`$ (this n is a size, not a degree); a change of basis; a rank | m = n = 2; det U = −1 | gcd(m, n) arrows |

### When it holds

- **Invert quasi-isomorphisms in K, not among chain maps.** Up to homotopy, the quasi-isomorphisms admit a calculus of fractions, so every arrow is one roof. With raw chain maps an arrow can need a long zigzag of roofs.
- **Straighten a roof only when its top is projective.** The resolution must be a bounded-above complex of projectives. The roof top $`[\mathbb{Z}/2 \to \mathbb{Z}/4]`$ maps to $`\mathbb{Z}[1]`$ in only 1 way up to homotopy, yet $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z})`$ has 2 elements.
- **The shift goes left.** $`N[n]`$ sits in degree −n. Arrows from a module to a module shifted right ($`n < 0`$) are 0.
- **The splitting needs a hereditary ring.** Over $`\mathbb{Z}`$ the boundaries inside a free group are free. Over A the boundaries $`xA`$ have 2 elements, while free A-modules have $`4^k`$, so the argument stops.
- **Same homology is not same object.** Isomorphic homology in every degree does not make two complexes isomorphic in D, unless the ring is hereditary.

---

## Why it works

### Step 0: invert like fractions, then replace by a resolution

[Localisation](../06-Schemes%20and%20Modern%20Language/03-localisation-and-local-rings.md) makes elements of a ring invertible by allowing fractions $`r/s`$. The derived category does the same to arrows: it allows "fractions" $`f s^{-1}`$ with a quasi-isomorphism s on the bottom.

The point of inverting is replacement. A projective resolution $`P \to M`$ is a quasi-isomorphism, so in D the module M is the complex P. Arrows out of P turn out to need no fractions at all. Hom out of P is the recipe for Ext, so Hom out of M is Ext.

### Step 1: the derived category is defined by what it does

A **universal property** defines an object by asking for exactly one arrow to (or from) it for each test. Here: $`Q : K(\mathcal{A}) \to D(\mathcal{A})`$ sends every quasi-isomorphism to an isomorphism. The tests are the other functors out of K that do the same, and each factors through Q in exactly one way.

That fixes D up to a unique matching. Roofs are one way to build it, and the next step says why they suffice.

### Step 2: every arrow is a single roof

Quasi-isomorphisms in K satisfy two conditions, called a **calculus of fractions**:

1. **Completing a square.** Given a quasi-isomorphism $`s : Y' \to Y`$ and any $`g : X \to Y`$, there are a quasi-isomorphism $`u : X' \to X`$ and a map $`g' : X' \to Y'`$ with $`s g' = g u`$ up to homotopy. This is the fraction rule "$`s^{-1} g = g' u^{-1}`$".
2. **Cancelling.** If $`s f = 0`$ up to homotopy with s a quasi-isomorphism, then $`f u = 0`$ for some quasi-isomorphism u.

So a chain of roofs collapses into one: each wrong-way pair in the middle swaps by condition 1. Composition is "complete the square, then compose the tops".

<details>
<summary>Proof in outline: why the square can be completed</summary>

A chain map is a quasi-isomorphism exactly when its cone is exact (has zero homology). Let $`W = \mathrm{cone}(s)`$, an exact complex. It comes with a map $`Y \to W`$.

Compose $`X \to Y \to W`$ and take $`X' = \mathrm{cone}(X \to W)[-1]`$. The map $`X' \to X`$ has cone W, up to shift, and W is exact, so $`X' \to X`$ is a quasi-isomorphism. The map $`X' \to Y'`$ comes from the same construction.

Cancelling uses the same cones. Full details are in chapter 10 of the first book in Sources.

</details>

### Step 3: maps out of a projective complex need no fractions

**Lemma.** Let P be a bounded-above complex of projective modules ($`P^i = 0`$ for large i). Every chain map from P to an exact complex W is homotopic to 0.

The proof builds the homotopy h one degree at a time, downwards from the top. At each degree, the map still to be cancelled lands in the cycles of W. Since W is exact, those cycles are boundaries, and projectivity of $`P^i`$ lifts the map through the boundary map. That lift is the next piece of h.

Now take a quasi-isomorphism $`s : Y' \to Y`$. Its cone and the cone's shifts are exact, so by the lemma every map from P into them is homotopic to 0. The cone sits in a short exact sequence with Y and $`Y'[1]`$ that splits degree by degree ([Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md), Step 3), so maps from P keep it exact. In its long exact sequence (Step 2 there), the connecting map is composing with s (Step 4 there), from $`\mathrm{Hom}_K(P, Y')`$ to $`\mathrm{Hom}_K(P, Y)`$. It sits between two groups of maps into shifted cones, both 0, so it is a bijection.

Apply that to a roof $`P \xleftarrow{s} P' \xrightarrow{f} Y`$. There is a map $`g : P \to P'`$ with $`s g`$ homotopic to the identity. Then $`f s^{-1} = (f g)(s g)^{-1} = f g`$, an ordinary chain map. So $`\mathrm{Hom}_D(P, Y) = \mathrm{Hom}_K(P, Y)`$.

### Step 4: a chain map into a shifted module is a cocycle

A chain map from P to $`N[n]`$ has one nonzero piece: a module map $`\varphi : P^{-n} \to N`$. Being a chain map says $`\varphi \circ d = 0`$, so $`\varphi`$ is a **cocycle** of the complex $`\mathrm{Hom}(P, N)`$.

A homotopy has one piece too, $`\psi : P^{-n+1} \to N`$, and it changes $`\varphi`$ by $`\psi \circ d`$, a **coboundary**. So

```math
\mathrm{Hom}_K\big(P, N[n]\big) = \frac{\text{cocycles in } \mathrm{Hom}(P^{-n}, N)}{\text{coboundaries}} = H^n\big(\mathrm{Hom}(P, N)\big) = \mathrm{Ext}^n_R(M, N)
```

**Read it aloud:** maps from the resolution into N moved n places, up to homotopy, are the n-th homology of the Hom complex, which is the definition of Ext n.

### Step 5: put the pieces together

The resolution map $`P \to M`$ is a quasi-isomorphism, so M and P are isomorphic in D. Then

```math
\mathrm{Hom}_D\big(M, N[n]\big) = \mathrm{Hom}_D\big(P, N[n]\big) = \mathrm{Hom}_K\big(P, N[n]\big) = \mathrm{Ext}^n_R(M, N)
```

using Step 3 for the middle equality and Step 4 for the last. For $`n < 0`$, $`N[n]`$ sits in a positive degree where P is 0, so there are no maps. That proves the theorem.

For $`\mathbb{Z}/2`$: P is C. A chain map $`C \to \mathbb{Z}/2[1]`$ picks $`f(1)`$ in $`\mathbb{Z}/2`$, 2 choices. A homotopy changes it by $`2h = 0`$. So there are 2 arrows, as the roof in the picture shows.

### Step 6: an extension is a roof

An extension $`0 \to N \to E \to M \to 0`$ ([Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md)) gives a roof directly. Its top is the two-term complex $`[N \to E]`$ in degrees −1 and 0.

That complex maps to M by the quotient, a quasi-isomorphism, and to $`N[1]`$ by the identity on N. For $`\mathbb{Z}/4`$: the top $`[\mathbb{Z}/2 \to \mathbb{Z}/4]`$ has $`H^{-1}`$ of size 1 and $`H^0`$ of size 2, so the quotient is a quasi-isomorphism.

Composing roofs is splicing extensions, so the Yoneda product is composition in D. That is why Ext is a ring under it.

### Step 7: over the integers every complex splits

Take a complex X of free abelian groups. The boundaries $`B^{i+1} = d(X^i)`$ are a subgroup of the free group $`X^{i+1}`$, so they are free. A surjection onto a free group splits, so $`X^i = Z^i \oplus V^i`$, with $`Z^i`$ the cycles and $`V^i`$ a copy of $`B^{i+1}`$.

Then X is a direct sum of two-term complexes $`[V^{i-1} \to Z^i]`$, each an injective map with cokernel $`H^i(X)`$. Each one is a resolution of $`H^i(X)`$ placed in degree i, so it is isomorphic in D to $`H^i(X)[-i]`$.

Every bounded-above complex over $`\mathbb{Z}`$ is quasi-isomorphic to a complex of free groups (first book in Sources, chapter 10), so the splitting holds for all of them. A longer argument extends it to every complex over a hereditary ring.

The checks run this on $`X = [\mathbb{Z} \to \mathbb{Z}^2 \to \mathbb{Z}^2]`$ in degrees −2, −1, 0, with maps $`d^{-2} = (2, 2)`$ and $`d^{-1}`$ the rows $`(3, -3)`$ and $`(0, 0)`$. A new basis of $`\mathbb{Z}^2`$ in degree −1, given by a matrix U of determinant −1, leaves each map with one nonzero entry. The complex falls apart into $`[\mathbb{Z} \xrightarrow{2} \mathbb{Z}]`$, $`[\mathbb{Z} \xrightarrow{3} \mathbb{Z}]`$ and a lone $`\mathbb{Z}`$: homology $`\mathbb{Z}/2`$ in degree −1 and $`\mathbb{Z} \oplus \mathbb{Z}/3`$ in degree 0.

### Step 8: over F₂[x]/(x²) a complex can be glued

Over $`A = \mathbb{F}_2[x]/(x^2)`$ the boundaries of $`X = [A \xrightarrow{x} A]`$ are $`xA`$, which has 2 elements and is not free. Step 7 stops, and something genuinely new appears.

The resolution of $`\mathbb{F}_2`$ is $`P = [\cdots \xrightarrow{x} A \xrightarrow{x} A \xrightarrow{x} A]`$, ending in degree 0. Applying $`\mathrm{Hom}(-, \mathbb{F}_2)`$ gives $`\mathbb{F}_2`$ in every degree, with every map 0, since x acts on $`\mathbb{F}_2`$ as 0. So $`\mathrm{Ext}^n(\mathbb{F}_2, \mathbb{F}_2)`$ has dimension 1 for every n; [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md) shows it is the polynomial ring $`\mathbb{F}_2[t]`$.

X is the last two terms of P. The rest of P is P itself moved two places, which is $`\mathbb{F}_2[2]`$ in D. So P cut at that point gives an arrow $`\mathbb{F}_2 \to \mathbb{F}_2[2]`$: the cocycle that is 1 on $`P^{-2}`$, which is $`t^2`$, and it is not a coboundary because every map in the Hom complex is 0. As an extension it is $`0 \to \mathbb{F}_2 \to A \to A \to \mathbb{F}_2 \to 0`$, the splice of t with itself.

X is a bounded complex of free modules, so by Step 3 its arrows to $`\mathbb{F}_2[n]`$ are the homology of $`\mathrm{Hom}(X, \mathbb{F}_2) = [\mathbb{F}_2 \xrightarrow{0} \mathbb{F}_2]`$. The worked numbers below compare that count with the split sum's, and they differ.

---

## Worked numbers, by hand

First the overview's Ext, over $`\mathbb{Z}`$ with M and N both $`\mathbb{Z}/2`$ and n = 1. Then the glued complex over A.

| Step | Arithmetic | Value |
| --- | --- | --- |
| resolve $`\mathbb{Z}/2`$ | $`P = C = [\mathbb{Z} \xrightarrow{\times 2} \mathbb{Z}]`$, $`q : C \to \mathbb{Z}/2`$ | $`H^{-1} = 0`$, $`H^0 = \mathbb{Z}/2`$ |
| chain maps $`C \to \mathbb{Z}/2[1]`$ | $`f(1)`$ in $`\mathbb{Z}/2`$ | 2 maps |
| homotopies | $`f \mapsto f + 2h`$, and $`2h = 0`$ in $`\mathbb{Z}/2`$ | none identify |
| $`\mathrm{Hom}_D(\mathbb{Z}/2, \mathbb{Z}/2[1])`$ | 2 roofs, one per map | 2 elements |
| cross-check by gcd | $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2) = \mathbb{Z}/\gcd(2, 2)`$ | 2 |
| cross-check by carry rules | extensions of $`\mathbb{Z}/2`$ by $`\mathbb{Z}/2`$ up to equivalence | 2: the split sum and $`\mathbb{Z}/4`$ |
| X over A: homology | $`\ker x = \{0, x\}`$; $`A/xA`$ | $`H^{-1}`$ size 2, $`H^0`$ size 2 |
| $`\mathrm{Hom}(X, \mathbb{F}_2)`$ | $`\mathbb{F}_2 \xrightarrow{0} \mathbb{F}_2`$ in degrees 0, 1 | dims 1, 1, 0, 0 for n = 0 to 3 |
| if split | $`\mathrm{Ext}^n + \mathrm{Ext}^{n-1}`$ | dims 1, 2, 2, 2 |
| **verdict** | lists differ at n = 1, 2, 3 | **X is glued, by $`t^2 \neq 0`$** |

So over $`\mathbb{Z}`$ the derived category turns Ext into a count of roofs, here 2. Over A it holds information that homology alone loses: two complexes with the same homology, told apart by one Ext class.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Work in K, with no inverses | $`\mathrm{Hom}_K(\mathbb{Z}/2, \mathbb{Z}/2[1])`$: 1 element, against 2 | The two complexes share no degree, so only the zero chain map exists. The roof needs q inverted. |
| Straighten a roof with a non-projective top | $`[\mathbb{Z}/2 \to \mathbb{Z}/4]`$ to $`\mathbb{Z}[1]`$: 1 element, against $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z})`$ with 2 | $`\mathbb{Z}/2`$ is not projective, and no map $`\mathbb{Z}/2 \to \mathbb{Z}`$ is nonzero |
| Assume X over A splits | $`\mathrm{Hom}_D(X, \mathbb{F}_2[2])`$ predicted 2, actual 0 | $`\mathrm{Ext}^2_A(\mathbb{F}_2, \mathbb{F}_2) \neq 0`$, and X uses it |
| Run the integer splitting over A | boundaries $`xA`$ have size 2, free modules $`4^k`$ | A is not hereditary: a submodule of a free module need not be projective |

---

## Code, from first principles, and it actually runs

The scripts write out homology from minors of integer matrices, ranks over $`\mathbb{F}_p`$ (the field of p elements) by row reduction, chain maps and homotopies by enumeration, and extensions by brute force over carry rules. Three independent roads reach $`\mathrm{Hom}_D(\mathbb{Z}/m, \mathbb{Z}/n[1])`$: straightened roofs, the greatest common divisor gcd(m, n), and a count of extensions. The integer splitting is reached two ways: a change of basis that makes the complex diagonal, and Hom counts into $`\mathbb{F}_2`$ and $`\mathbb{F}_3`$ against the split prediction. Over A the Hom counts come two ways, from ranks and from a list of every A-linear chain map up to homotopy, and both show the split prediction failing.

### Python

```python
# Derived categories -- the check behind the card.  Standard library only.
# Every number on the card is printed here.  Minors, ranks, chain maps, homotopies
# and carry rules are written out; nothing imported knows homology or Ext.
from math import gcd, prod

def det(M):                                    # Laplace expansion, small integer matrices
    if not M: return 1
    return sum((-1) ** j * M[0][j] * det([r[:j] + r[j + 1:] for r in M[1:]]) for j in range(len(M)))

def subsets(n, k, s=0):                        # k-element index lists from s..n-1
    if k == 0: return [[]]
    return [[i] + t for i in range(s, n) for t in subsets(n, k - 1, i + 1)]

def factors(M):                                # invariant factors: d_k = gcd of k-by-k minors
    out, prev = [], 1
    for k in range(1, min(len(M), len(M[0]) if M else 0) + 1):
        g = 0
        for R in subsets(len(M), k):
            for C in subsets(len(M[0]), k):
                g = gcd(g, det([[M[i][j] for j in C] for i in R]))
        if g == 0: break
        out.append(g // prev); prev = g
    return out

def rank_mod(M, p):                            # rank over F_p by row reduction
    A = [[x % p for x in r] for r in M]; rk = 0
    for c in range(len(A[0]) if A else 0):
        piv = next((i for i in range(rk, len(A)) if A[i][c]), None)
        if piv is None: continue
        A[rk], A[piv] = A[piv], A[rk]
        inv = pow(A[rk][c], p - 2, p); A[rk] = [x * inv % p for x in A[rk]]
        for i in range(len(A)):
            if i != rk and A[i][c]:
                f = A[i][c]; A[i] = [(x - f * y) % p for x, y in zip(A[i], A[rk])]
        rk += 1
    return rk

def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

def roofs(m, n, w=40):   # Hom_K([Z -m-> Z], N[1]), N = Z/n, or Z on [-w, w] if n = 0: f ~ f + m h; count classes
    E = range(n) if n else range(-w, w + 1)
    return len({min(v for v in ((f + m * h) % n if n else f + m * h for h in E) if v >= 0) for f in E})

def grp_maps(a, b, w=40):   # images of 1 under group maps Z/a -> Z/b; b = 0 is Z on [-w, w]; Z/1 is the zero group
    return [g for g in (range(b) if b else range(-w, w + 1)) if (a * g % b if b else a * g) == 0]

def carry_rules(m, n):   # extensions of Z/m by Z/n: symmetric normalised cocycles / coboundaries
    pairs = [(a, b) for a in range(1, m) for b in range(a, m)]
    def val(f, a, b): return 0 if a == 0 or b == 0 else f[pairs.index((min(a, b), max(a, b)))]
    coc = 0
    for code in range(n ** len(pairs)):
        f = [code // n ** i % n for i in range(len(pairs))]
        coc += all((val(f, a, b) + val(f, (a + b) % m, c) - val(f, b, c) - val(f, a, (b + c) % m)) % n == 0
                   for a in range(m) for b in range(m) for c in range(m))
    cob = set()
    for code in range(n ** (m - 1)):
        g = [0] + [code // n ** i % n for i in range(m - 1)]
        cob.add(tuple((g[a] + g[b] - g[(a + b) % m]) % n for a, b in pairs))
    return coc // len(cob)

print("part 1: over Z, C = [Z -2-> Z] in degrees -1, 0")
print("H^-1(C) free rank", 1 - len(factors([[2]])), " H^0(C) torsion", factors([[2]]))
back = len(grp_maps(2, 0))                                  # chain maps Z/2 -> C: a map Z/2 -> Z in degree 0
cmaps = [(a, b) for a in range(-6, 7) for b in range(-6, 7) if b * 2 == 2 * a]       # chain maps C -> C: b d = d a
selfmaps = len({min((a - 2 * h, b - 2 * h) for h in range(-6, 7) if a - 2 * h >= 0) for a, b in cmaps})  # mod (h d, d h)
print("chain maps Z/2 -> C:", back, " Hom_K(C, C) classes:", selfmaps)
assert back == 1 and selfmaps == 2
print("part 2: Hom_D(Z/m, Z/n[1]) by roofs, by gcd, by carry rules")
for m, n in [(2, 2), (4, 6), (3, 4), (3, 9)]:
    r, c = roofs(m, n), carry_rules(m, n)
    print(f"  m={m} n={n}: {r} {gcd(m, n)} {c}")
    assert r == gcd(m, n) == c
inc = [2 * a % 4 for a in range(2)]                          # Z/2 -> Z/4, 1 -> 2
yk, yc = sum(1 for a in range(2) if inc[a] == 0), 4 // len(set(inc))
print("Yoneda roof top [Z/2 -> Z/4]: H^-1 size", yk, " H^0 size", yc)
assert yk == 1 and yc == 2
print("part 3: over Z, X = [Z -> Z^2 -> Z^2] in degrees -2, -1, 0")
def z_complex(d1, d2=[[2], [2]], show=False):   # homology from minors; Hom_D(X, F_p[n]) two ways
    dims, maps, H, rows = [1, 2, 2], [[[0]], d2, d1, [[0, 0]]], [], []   # zero maps at both ends
    for i in range(3):
        fin, fout = factors(maps[i]), factors(maps[i + 1])
        H.append((dims[i] - len(fin) - len(fout), [e for e in fin if e > 1]))
        if show: print(f"  H^{i - 2}: free rank {H[-1][0]}, torsion {H[-1][1]}")
    for p in (2, 3):
        direct = [dims[2 - n] - rank_mod(maps[2 - n], p) - rank_mod(maps[3 - n], p) for n in range(3)]
        split = [H[2 - n][0] + sum(e % p == 0 for e in H[2 - n][1]) + (sum(e % p == 0 for e in H[3 - n][1]) if n else 0)
                 for n in range(3)]
        rows.append((p, direct, split))
    return rows
d2, d1 = [[2], [2]], [[3, -3], [0, 0]]                       # d^-2 and d^-1, as matrices
assert mul(d1, d2) == [[0], [0]]
for p, direct, split in z_complex(d1, show=True):
    print(f"  p={p}: Hom_D(X, F_p[n]) n=0..2 direct {direct} split {split}")
    assert direct == split
U, Ui = [[1, 1], [1, 0]], [[0, 1], [1, -1]]                   # new basis of X^-1 and its inverse
print("  new basis: d^-2 =", mul(Ui, d2), " d^-1 =", mul(d1, U), " det U =", det(U))
assert mul(U, Ui) == [[1, 0], [0, 1]] and mul(Ui, d2) == [[2], [0]] and mul(d1, U) == [[0, 3], [0, 0]]
print("part 4: over A = F2[x]/(x^2), elements a + b x as (a, b)")
A = [(a, b) for a in range(2) for b in range(2)]
def amul(u, v): return (u[0] * v[0] % 2, (u[0] * v[1] + u[1] * v[0]) % 2)   # (a + b x)(c + d x), x^2 = 0
def x_times(v): return amul((0, 1), v)
def proj(v): return v[0]                                      # A -> F2 = A/xA
def ev(r, v): return (r[0] * v[0] + r[1] * v[1]) % 2                 # the F2-linear map r : A -> F2 at v
homs = [r for r in A if all(ev(r, x_times(v)) == 0 for v in A)]           # A-linear: r(x v) = x r(v) = 0
s = sum(homs[1][0] * x_times(v)[0] + homs[1][1] * x_times(v)[1] for v in A) % 2   # induced map on Hom(A, F2)
kx, cx = [v for v in A if x_times(v) == (0, 0)], 4 // len({x_times(v) for v in A})
print("Hom_A(A, F2) size", len(homs), " map induced by x:", s, " X = [A -x-> A]: H^-1 size", len(kx), " H^0 size", cx)
assert kx == sorted({x_times(v) for v in A}) and len(homs) == 2 and s == 0     # ker x = im x: resolution exact
def hom_dims(L, top):    # H^n Hom([A -x-> ... -x-> A] with L terms, F2), n = 0..top
    return [(1 if n < L else 0) - (s if 0 < n < L else 0) - (s if n < L - 1 else 0) for n in range(top + 1)]
def listed(L, top):   # A-linear chain maps [A -x-> ... -x-> A] (L terms) -> F2[n], modulo homotopy, by listing
    tab, z = (lambda r, w: tuple(ev(r, w(v)) for v in A)), (0,) * 4          # a map A -> F2 as its 4 values
    coc = [{z} | {tab(r, lambda v: v) for r in homs if n < L and (n == L - 1 or tab(r, x_times) == z)} for n in range(top + 1)]
    cob = [{z} | {tab(r, x_times) for r in homs if 0 < n < L} for n in range(top + 1)]   # h after d, h : X^(1-n) -> F2
    return [(len(c) // len(b)).bit_length() - 1 for c, b in zip(coc, cob)]
ext = hom_dims(9, 4)
X_dims = hom_dims(2, 3)
split = [ext[n] + (ext[n - 1] if n else 0) for n in range(4)]
print("Ext^n(F2, F2) n=0..3:", ext[:4], " Hom_D(X, F2[n]):", X_dims, " if split:", split)
print("  again, listing A-linear chain maps X -> F2[n] up to homotopy:", listed(2, 3))
assert X_dims == listed(2, 3) and hom_dims(3, 3) == listed(3, 3) and X_dims != split and split[2] == 2
splice = all(x_times(v) == amul((proj(v), 0), (0, 1)) for v in A)   # A -> F2 -> A (1 -> x) is times x
exact = len(kx) == 2 and {proj(v) for v in A} == {0, 1}
print("splice of t with t equals A -x-> A:", splice, " 0 -> F2 -> A -> A -> F2 -> 0 exact:", exact)
print("t^2 class in Ext^2: cocycle 1, coboundaries rank", s, "-> nonzero:", s == 0)
assert splice and exact
print("what breaks")
zt, zt1 = {0: 2}, {-1: 2}      # Z/2 in degree 0, Z/2[1] in degree -1, the zero group Z/1 elsewhere; every d is 0
noinv = prod(len(grp_maps(zt.get(i, 1), zt1.get(i, 1))) for i in range(-3, 3))   # a map per degree; d h + h d = 0
print("  Hom in K, no inverses: Hom_K(Z/2, Z/2[1]) has", noinv, "element(s), Hom_D has", roofs(2, 2))
bad = len({min(g + 2 * h for h in grp_maps(4, 0)) for g in grp_maps(2, 0)})   # f: Z/2 -> Z, moved by h(d 1) = h(2)
print("  top [Z/2 -> Z/4] to Z[1]: Hom_K has", bad, "element(s); Ext^1(Z/2, Z) has", roofs(2, 0), "by roofs,",
      factors([[2]])[0], "by minors")
assert noinv == 1 < roofs(2, 2) and bad == 1 < roofs(2, 0) == factors([[2]])[0]
print("  split assumed over A: Hom_D(X, F2[2]) predicted", split[2], "actual", X_dims[2])
print("  boundaries xA have size", len(kx), "but free A-modules have size 4^k")
print("try: m=4 n=9 roofs", roofs(4, 9), "; d^-1 = [[6,-6],[0,0]]: H^0 torsion", factors([[6, -6], [0, 0]]),
      "Hom_D(X, F2[n])", z_complex([[6, -6], [0, 0]])[0][1])
print("try: [A -x-> A -x-> A] Hom_D n=0..3", hom_dims(3, 3), " if split", [ext[n] + (ext[n - 2] if n > 1 else 0) for n in range(4)])
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
part 1: over Z, C = [Z -2-> Z] in degrees -1, 0
H^-1(C) free rank 0  H^0(C) torsion [2]
chain maps Z/2 -> C: 1  Hom_K(C, C) classes: 2
part 2: Hom_D(Z/m, Z/n[1]) by roofs, by gcd, by carry rules
  m=2 n=2: 2 2 2
  m=4 n=6: 2 2 2
  m=3 n=4: 1 1 1
  m=3 n=9: 3 3 3
Yoneda roof top [Z/2 -> Z/4]: H^-1 size 1  H^0 size 2
part 3: over Z, X = [Z -> Z^2 -> Z^2] in degrees -2, -1, 0
  H^-2: free rank 0, torsion []
  H^-1: free rank 0, torsion [2]
  H^0: free rank 1, torsion [3]
  p=2: Hom_D(X, F_p[n]) n=0..2 direct [1, 1, 1] split [1, 1, 1]
  p=3: Hom_D(X, F_p[n]) n=0..2 direct [2, 1, 0] split [2, 1, 0]
  new basis: d^-2 = [[2], [0]]  d^-1 = [[0, 3], [0, 0]]  det U = -1
part 4: over A = F2[x]/(x^2), elements a + b x as (a, b)
Hom_A(A, F2) size 2  map induced by x: 0  X = [A -x-> A]: H^-1 size 2  H^0 size 2
Ext^n(F2, F2) n=0..3: [1, 1, 1, 1]  Hom_D(X, F2[n]): [1, 1, 0, 0]  if split: [1, 2, 2, 2]
  again, listing A-linear chain maps X -> F2[n] up to homotopy: [1, 1, 0, 0]
splice of t with t equals A -x-> A: True  0 -> F2 -> A -> A -> F2 -> 0 exact: True
t^2 class in Ext^2: cocycle 1, coboundaries rank 0 -> nonzero: True
what breaks
  Hom in K, no inverses: Hom_K(Z/2, Z/2[1]) has 1 element(s), Hom_D has 2
  top [Z/2 -> Z/4] to Z[1]: Hom_K has 1 element(s); Ext^1(Z/2, Z) has 2 by roofs, 2 by minors
  split assumed over A: Hom_D(X, F2[2]) predicted 2 actual 0
  boundaries xA have size 2 but free A-modules have size 4^k
try: m=4 n=9 roofs 1 ; d^-1 = [[6,-6],[0,0]]: H^0 torsion [6] Hom_D(X, F2[n]) [2, 2, 1]
try: [A -x-> A -x-> A] Hom_D n=0..3 [1, 1, 1, 0]  if split [1, 1, 2, 2]
ALL CHECKS PASS
```

### Rust

```rust
// Derived categories -- the check behind the card.  Rust std only, no crates.
// Every number on the card is printed here.  Minors, ranks, chain maps, homotopies
// and carry rules are written out; nothing used knows homology or Ext.
use std::collections::BTreeSet;
type M = Vec<Vec<i64>>;

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn det(m: &M) -> i64 {                                  // Laplace expansion, small integer matrices
    if m.is_empty() { return 1; }
    (0..m.len()).map(|j| (if j % 2 == 0 { 1 } else { -1 }) * m[0][j]
        * det(&m[1..].iter().map(|r| r.iter().enumerate().filter(|(k, _)| *k != j).map(|(_, &x)| x).collect()).collect())).sum()
}
fn subsets(n: usize, k: usize, s: usize) -> Vec<Vec<usize>> {  // k-element index lists from s..n-1
    if k == 0 { return vec![vec![]]; }
    (s..n).flat_map(|i| subsets(n, k - 1, i + 1).into_iter().map(move |t| [vec![i], t].concat())).collect()
}
fn factors(m: &M) -> Vec<i64> {                         // invariant factors: d_k = gcd of k-by-k minors
    let (mut out, mut prev) = (vec![], 1);
    let cols = if m.is_empty() { 0 } else { m[0].len() };
    for k in 1..=m.len().min(cols) {
        let mut g = 0;
        for r in subsets(m.len(), k, 0) { for c in subsets(cols, k, 0) {
            g = gcd(g, det(&r.iter().map(|&i| c.iter().map(|&j| m[i][j]).collect()).collect()));
        } }
        if g == 0 { break; }
        out.push(g / prev); prev = g;
    }
    out
}
fn rank_mod(m: &M, p: i64) -> i64 {                     // rank over F_p by row reduction
    let mut a: M = m.iter().map(|r| r.iter().map(|x| x.rem_euclid(p)).collect()).collect();
    let mut rk = 0;
    let cols = if a.is_empty() { 0 } else { a[0].len() };
    for c in 0..cols {
        let piv = match (rk..a.len()).find(|&i| a[i][c] != 0) { Some(i) => i, None => continue };
        a.swap(rk, piv);
        let mut inv = 1; for _ in 0..p - 2 { inv = inv * a[rk][c] % p; }
        a[rk] = a[rk].iter().map(|x| x * inv % p).collect();
        for i in 0..a.len() { if i != rk && a[i][c] != 0 {
            let (f, row) = (a[i][c], a[rk].clone());
            a[i] = a[i].iter().zip(row.iter()).map(|(x, y)| (x - f * y).rem_euclid(p)).collect();
        } }
        rk += 1;
    }
    rk as i64
}
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect() }
fn roofs(m: i64, n: i64) -> i64 {   // Hom_K([Z -m-> Z], N[1]), N = Z/n, or Z on [-40, 40] if n = 0: f ~ f + m h; count classes
    let e: Vec<i64> = if n > 0 { (0..n).collect() } else { (-40..=40).collect() };
    e.iter().map(|&f| e.iter().map(|&h| if n > 0 { (f + m * h) % n } else { f + m * h }).filter(|&v| v >= 0).min().unwrap()).collect::<BTreeSet<_>>().len() as i64
}
fn grp_maps(a: i64, b: i64) -> Vec<i64> {   // images of 1 under group maps Z/a -> Z/b; b = 0 is Z on [-40, 40]; Z/1 is 0
    (if b > 0 { 0..b } else { -40..41 }).filter(|&g| if b > 0 { a * g % b == 0 } else { a * g == 0 }).collect()
}
fn carry_rules(m: usize, n: usize) -> i64 {   // extensions of Z/m by Z/n: symmetric normalised cocycles / coboundaries
    let mut pairs = vec![]; for a in 1..m { for b in a..m { pairs.push((a, b)); } }
    let val = |f: &Vec<usize>, a: usize, b: usize| -> i64 {
        if a == 0 || b == 0 { 0 } else { f[pairs.iter().position(|&q| q == (a.min(b), a.max(b))).unwrap()] as i64 } };
    let coc = (0..n.pow(pairs.len() as u32)).filter(|code| {
        let f: Vec<usize> = (0..pairs.len()).map(|i| code / n.pow(i as u32) % n).collect();
        (0..m * m * m).all(|q| { let (a, b, c) = (q / (m * m), q / m % m, q % m);
            (val(&f, a, b) + val(&f, (a + b) % m, c) - val(&f, b, c) - val(&f, a, (b + c) % m)).rem_euclid(n as i64) == 0 })
    }).count() as i64;
    let cob: BTreeSet<Vec<usize>> = (0..n.pow(m as u32 - 1)).map(|code| {
        let g: Vec<usize> = (0..m).map(|i| if i == 0 { 0 } else { code / n.pow(i as u32 - 1) % n }).collect();
        pairs.iter().map(|&(a, b)| (g[a] + g[b] + n - g[(a + b) % m]) % n).collect() }).collect();
    coc / cob.len() as i64
}
fn v(x: &[i64]) -> String { format!("[{}]", x.iter().map(|y| y.to_string()).collect::<Vec<_>>().join(", ")) }
fn mm(x: &M) -> String { format!("[{}]", x.iter().map(|r| v(r)).collect::<Vec<_>>().join(", ")) }
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }

fn z_complex(d1: &M, d2: &M, show: bool) -> Vec<(i64, Vec<i64>, Vec<i64>)> {  // homology from minors; Hom_D two ways
    let dims = [1i64, 2, 2];
    let maps: Vec<M> = vec![vec![vec![0]], d2.clone(), d1.clone(), vec![vec![0, 0]]];   // zero maps at both ends
    let mut h: Vec<(i64, Vec<i64>)> = vec![];
    for i in 0..3 {
        let (fin, fout) = (factors(&maps[i]), factors(&maps[i + 1]));
        h.push((dims[i] - fin.len() as i64 - fout.len() as i64, fin.iter().cloned().filter(|&e| e > 1).collect()));
        if show { println!("  H^{}: free rank {}, torsion {}", i as i64 - 2, h[i].0, v(&h[i].1)); }
    }
    let mut rows = vec![];
    for p in [2i64, 3] {
        let direct: Vec<i64> = (0..3).map(|n| dims[2 - n] - rank_mod(&maps[2 - n], p) - rank_mod(&maps[3 - n], p)).collect();
        let cnt = |t: &Vec<i64>| t.iter().filter(|&&e| e % p == 0).count() as i64;
        let split: Vec<i64> = (0..3).map(|n| h[2 - n].0 + cnt(&h[2 - n].1) + if n > 0 { cnt(&h[3 - n].1) } else { 0 }).collect();
        rows.push((p, direct, split));
    }
    rows
}
fn amul(u: (i64, i64), w: (i64, i64)) -> (i64, i64) { (u.0 * w.0 % 2, (u.0 * w.1 + u.1 * w.0) % 2) }   // x^2 = 0
fn x_times(w: (i64, i64)) -> (i64, i64) { amul((0, 1), w) }
fn ev(r: (i64, i64), w: (i64, i64)) -> i64 { (r.0 * w.0 + r.1 * w.1) % 2 }   // the F2-linear map r : A -> F2 at w
fn proj(w: (i64, i64)) -> i64 { w.0 }                    // A -> F2 = A/xA
fn hom_dims(l: i64, top: i64, s: i64) -> Vec<i64> {      // H^n Hom([A -x-> ... -x-> A] with l terms, F2)
    (0..=top).map(|n| (if n < l { 1 } else { 0 }) - (if 0 < n && n < l { s } else { 0 }) - (if n < l - 1 { s } else { 0 })).collect()
}

fn main() {
    println!("part 1: over Z, C = [Z -2-> Z] in degrees -1, 0");
    println!("H^-1(C) free rank {}  H^0(C) torsion {}", 1 - factors(&vec![vec![2]]).len() as i64, v(&factors(&vec![vec![2]])));
    let back = grp_maps(2, 0).len();                              // chain maps Z/2 -> C: a map Z/2 -> Z in degree 0
    let cmaps: Vec<(i64, i64)> = (-6i64..7).flat_map(|a| (-6i64..7).filter(move |b| b * 2 == 2 * a).map(move |b| (a, b))).collect();
    let selfmaps: BTreeSet<_> = cmaps.iter().map(|&(a, b)| (-6i64..7).filter(|h| a - 2 * h >= 0).map(|h| (a - 2 * h, b - 2 * h)).min().unwrap()).collect();
    println!("chain maps Z/2 -> C: {}  Hom_K(C, C) classes: {}", back, selfmaps.len());
    assert!(back == 1 && selfmaps.len() == 2);
    println!("part 2: Hom_D(Z/m, Z/n[1]) by roofs, by gcd, by carry rules");
    for (m, n) in [(2i64, 2i64), (4, 6), (3, 4), (3, 9)] {
        let (r, c) = (roofs(m, n), carry_rules(m as usize, n as usize));
        println!("  m={} n={}: {} {} {}", m, n, r, gcd(m, n), c);
        assert!(r == gcd(m, n) && gcd(m, n) == c);
    }
    let inc: Vec<i64> = (0..2).map(|a| 2 * a % 4).collect();     // Z/2 -> Z/4, 1 -> 2
    let (yk, yc) = (inc.iter().filter(|&&x| x == 0).count(), 4 / inc.iter().collect::<BTreeSet<_>>().len());
    println!("Yoneda roof top [Z/2 -> Z/4]: H^-1 size {}  H^0 size {}", yk, yc);
    assert!(yk == 1 && yc == 2);
    println!("part 3: over Z, X = [Z -> Z^2 -> Z^2] in degrees -2, -1, 0");
    let (d2, d1): (M, M) = (vec![vec![2], vec![2]], vec![vec![3, -3], vec![0, 0]]);   // d^-2 and d^-1
    assert!(mul(&d1, &d2) == vec![vec![0], vec![0]]);
    for (p, direct, split) in z_complex(&d1, &d2, true) {
        println!("  p={}: Hom_D(X, F_p[n]) n=0..2 direct {} split {}", p, v(&direct), v(&split));
        assert!(direct == split);
    }
    let (u, ui): (M, M) = (vec![vec![1, 1], vec![1, 0]], vec![vec![0, 1], vec![1, -1]]);   // new basis of X^-1
    println!("  new basis: d^-2 = {}  d^-1 = {}  det U = {}", mm(&mul(&ui, &d2)), mm(&mul(&d1, &u)), det(&u));
    assert!(mul(&u, &ui) == vec![vec![1, 0], vec![0, 1]] && mul(&ui, &d2) == vec![vec![2], vec![0]] && mul(&d1, &u) == vec![vec![0, 3], vec![0, 0]]);
    println!("part 4: over A = F2[x]/(x^2), elements a + b x as (a, b)");
    let a_el: Vec<(i64, i64)> = vec![(0, 0), (0, 1), (1, 0), (1, 1)];
    let homs: Vec<(i64, i64)> = a_el.iter().cloned().filter(|&r| a_el.iter().all(|&w| ev(r, x_times(w)) == 0)).collect();   // A-linear
    let s = a_el.iter().map(|&w| homs[1].0 * x_times(w).0 + homs[1].1 * x_times(w).1).sum::<i64>() % 2;
    let kx: Vec<(i64, i64)> = a_el.iter().cloned().filter(|&w| x_times(w) == (0, 0)).collect();
    let im: BTreeSet<(i64, i64)> = a_el.iter().map(|&w| x_times(w)).collect();
    let cx = 4 / im.len();
    println!("Hom_A(A, F2) size {}  map induced by x: {}  X = [A -x-> A]: H^-1 size {}  H^0 size {}", homs.len(), s, kx.len(), cx);
    assert!(kx == im.iter().cloned().collect::<Vec<_>>() && homs.len() == 2 && s == 0);   // ker x = im x
    let listed = |l: i64, top: i64| -> Vec<i64> {   // A-linear chain maps [A -x-> ... -x-> A] (l terms) -> F2[n], mod homotopy
        let tab = |r: (i64, i64), x: bool| -> Vec<i64> { a_el.iter().map(|&w| ev(r, if x { x_times(w) } else { w })).collect() };
        (0..=top).map(|n| {
            let coc: BTreeSet<_> = homs.iter().filter(|&&r| n < l && (n == l - 1 || tab(r, true) == vec![0; 4])).map(|&r| tab(r, false)).chain([vec![0; 4]]).collect();
            let cob: BTreeSet<_> = homs.iter().filter(|_| 0 < n && n < l).map(|&r| tab(r, true)).chain([vec![0; 4]]).collect();   // h after d
            (coc.len() / cob.len()).ilog2() as i64
        }).collect()
    };
    let ext = hom_dims(9, 4, s);
    let x_dims = hom_dims(2, 3, s);
    let split: Vec<i64> = (0..4).map(|n| ext[n] + if n > 0 { ext[n - 1] } else { 0 }).collect();
    println!("Ext^n(F2, F2) n=0..3: {}  Hom_D(X, F2[n]): {}  if split: {}", v(&ext[..4]), v(&x_dims), v(&split));
    println!("  again, listing A-linear chain maps X -> F2[n] up to homotopy: {}", v(&listed(2, 3)));
    assert!(x_dims == listed(2, 3) && hom_dims(3, 3, s) == listed(3, 3) && x_dims != split && split[2] == 2);
    let splice = a_el.iter().all(|&w| x_times(w) == amul((proj(w), 0), (0, 1)));   // A -> F2 -> A (1 -> x) is times x
    let exact = kx.len() == 2 && a_el.iter().map(|&w| proj(w)).collect::<BTreeSet<_>>().len() == 2;
    println!("splice of t with t equals A -x-> A: {}  0 -> F2 -> A -> A -> F2 -> 0 exact: {}", tf(splice), tf(exact));
    println!("t^2 class in Ext^2: cocycle 1, coboundaries rank {} -> nonzero: {}", s, tf(s == 0));
    assert!(splice && exact);
    println!("what breaks");
    let (zt, zt1) = (|i: i64| if i == 0 { 2 } else { 1 }, |i: i64| if i == -1 { 2 } else { 1 });  // Z/2, Z/2[1]; Z/1 is 0
    let noinv: usize = (-3i64..3).map(|i| grp_maps(zt(i), zt1(i)).len()).product();   // a map per degree; d h + h d = 0
    println!("  Hom in K, no inverses: Hom_K(Z/2, Z/2[1]) has {} element(s), Hom_D has {}", noinv, roofs(2, 2));
    let bad = grp_maps(2, 0).iter().map(|g| grp_maps(4, 0).iter().map(|h| g + 2 * h).min().unwrap()).collect::<BTreeSet<_>>().len();
    println!("  top [Z/2 -> Z/4] to Z[1]: Hom_K has {} element(s); Ext^1(Z/2, Z) has {} by roofs, {} by minors", bad, roofs(2, 0), factors(&vec![vec![2]])[0]);
    assert!(noinv == 1 && 1 < roofs(2, 2) && bad == 1 && 1 < roofs(2, 0) && roofs(2, 0) == factors(&vec![vec![2]])[0]);
    println!("  split assumed over A: Hom_D(X, F2[2]) predicted {} actual {}", split[2], x_dims[2]);
    println!("  boundaries xA have size {} but free A-modules have size 4^k", kx.len());
    let d6: M = vec![vec![6, -6], vec![0, 0]];
    println!("try: m=4 n=9 roofs {} ; d^-1 = [[6,-6],[0,0]]: H^0 torsion {} Hom_D(X, F2[n]) {}", roofs(4, 9), v(&factors(&d6)), v(&z_complex(&d6, &d2, false)[0].1));
    let split3: Vec<i64> = (0..4).map(|n| ext[n] + if n > 1 { ext[n - 2] } else { 0 }).collect();
    println!("try: [A -x-> A -x-> A] Hom_D n=0..3 {}  if split {}", v(&hom_dims(3, 3, s)), v(&split3));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
part 1: over Z, C = [Z -2-> Z] in degrees -1, 0
H^-1(C) free rank 0  H^0(C) torsion [2]
chain maps Z/2 -> C: 1  Hom_K(C, C) classes: 2
part 2: Hom_D(Z/m, Z/n[1]) by roofs, by gcd, by carry rules
  m=2 n=2: 2 2 2
  m=4 n=6: 2 2 2
  m=3 n=4: 1 1 1
  m=3 n=9: 3 3 3
Yoneda roof top [Z/2 -> Z/4]: H^-1 size 1  H^0 size 2
part 3: over Z, X = [Z -> Z^2 -> Z^2] in degrees -2, -1, 0
  H^-2: free rank 0, torsion []
  H^-1: free rank 0, torsion [2]
  H^0: free rank 1, torsion [3]
  p=2: Hom_D(X, F_p[n]) n=0..2 direct [1, 1, 1] split [1, 1, 1]
  p=3: Hom_D(X, F_p[n]) n=0..2 direct [2, 1, 0] split [2, 1, 0]
  new basis: d^-2 = [[2], [0]]  d^-1 = [[0, 3], [0, 0]]  det U = -1
part 4: over A = F2[x]/(x^2), elements a + b x as (a, b)
Hom_A(A, F2) size 2  map induced by x: 0  X = [A -x-> A]: H^-1 size 2  H^0 size 2
Ext^n(F2, F2) n=0..3: [1, 1, 1, 1]  Hom_D(X, F2[n]): [1, 1, 0, 0]  if split: [1, 2, 2, 2]
  again, listing A-linear chain maps X -> F2[n] up to homotopy: [1, 1, 0, 0]
splice of t with t equals A -x-> A: True  0 -> F2 -> A -> A -> F2 -> 0 exact: True
t^2 class in Ext^2: cocycle 1, coboundaries rank 0 -> nonzero: True
what breaks
  Hom in K, no inverses: Hom_K(Z/2, Z/2[1]) has 1 element(s), Hom_D has 2
  top [Z/2 -> Z/4] to Z[1]: Hom_K has 1 element(s); Ext^1(Z/2, Z) has 2 by roofs, 2 by minors
  split assumed over A: Hom_D(X, F2[2]) predicted 2 actual 0
  boundaries xA have size 2 but free A-modules have size 4^k
try: m=4 n=9 roofs 1 ; d^-1 = [[6,-6],[0,0]]: H^0 torsion [6] Hom_D(X, F2[n]) [2, 2, 1]
try: [A -x-> A -x-> A] Hom_D n=0..3 [1, 1, 1, 0]  if split [1, 1, 2, 2]
ALL CHECKS PASS
```

### Lean

Lean proves the roof theorem for any abelian category, and Hom equals Ext for any ring, then checks some worked numbers.

- Take any abelian category and two complexes X and Y. Then every arrow from X to Y in D is a single roof: back along a quasi-isomorphism, then forward along a chain map.
- Take a ring R, modules M and N, and $`n \ge 0`$. Then the arrows in $`D(R)`$ from M to $`N[n]`$ form a group isomorphic to $`\mathrm{Ext}^n_R(M, N)`$.
- Take the same R, M and N, and $`n < 0`$. Then the only arrow in $`D(R)`$ from M to $`N[n]`$ is 0.
- Suppose g is an integer with 2g = 0. Then g = 0, so no nonzero map goes from $`\mathbb{Z}/2`$ into $`\mathbb{Z}`$.
- Take 2 in $`\mathbb{Z}/4`$. Then 2 · 2 = 0, so sending 1 to 2 maps $`\mathbb{Z}/2`$ into $`\mathbb{Z}/4`$.
- Take (m, n) = (2, 2), (4, 6), (3, 4) and (3, 9). Then gcd(m, n) is 2, 2, 1 and 3, matching the printed roof counts.
- Take the complex X of Step 7. Then $`d^{-1} d^{-2} = 0`$.
- Take the matrix U of Step 7. Then $`\det U = -1`$, U is invertible, and in the new basis each map has one nonzero entry.

The splitting over $`\mathbb{Z}`$, the gluing over A by $`t^2`$, and the counts of arrows are left to the Python and Rust checks.

```lean
-- Derived categories: arrows in the derived category of modules from M to N shifted n places are the Ext groups computed from a projective resolution, none exist for negative n, and every arrow of the derived category is a single roof.
import Mathlib.CategoryTheory.Abelian.Ext
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Homology.DerivedCategory.Fractions
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Homology.DerivedCategory.TStructure
import Mathlib.CategoryTheory.Abelian.Projective.Ext
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

universe w u v

open CategoryTheory Limits DerivedCategory

lemma extMk_zero_eq_zero_imp {C : Type u} [Category.{v} C] [Abelian C] [HasExt.{w} C]
    {X Y : C} (P : ProjectiveResolution X) (f : P.complex.X 0 ⟶ Y)
    (hf : P.complex.d 1 0 ≫ f = 0) (h : P.extMk f 1 rfl hf = 0) : f = 0 := by
  rw [← P.extEquivCohomologyClass.apply_eq_iff_eq, P.extEquivCohomologyClass_extMk,
    P.extEquivCohomologyClass_zero, CochainComplex.HomComplex.CohomologyClass.mk_eq_zero_iff,
    CochainComplex.HomComplex.Cocycle.toSingleMk_mem_coboundaries_iff _ _ _ _ _ 1 (by simp)] at h
  obtain ⟨g, hg⟩ := h
  have : g = 0 := (P.cochainComplex.isZero_of_isStrictlyLE 0 1 (by simp)).eq_of_src _ _
  rw [this, comp_zero] at hg
  rw [← cancel_epi (P.cochainComplexXIso (-(0 : ℕ)) 0 rfl).hom, comp_zero]
  exact hg.symm

#print axioms extMk_zero_eq_zero_imp

lemma ext_addEquiv_homology_sc' {R : Type u} [Ring R] [HasExt.{w} (ModuleCat.{u} R)]
    {M : ModuleCat.{u} R} (N : ModuleCat.{u} R) (P : ProjectiveResolution M) (n i : ℕ)
    (hi : (ComplexShape.up ℕ).prev n = i) :
    Nonempty (Abelian.Ext.{w} M N n ≃+
      ((P.complex.linearYonedaObj ℤ N).sc' i n (n + 1)).moduleCatLeftHomologyData.H) := by
  let S := (P.complex.linearYonedaObj ℤ N).sc' i n (n + 1)
  have hg (x : S.X₂) : S.g x = P.complex.d (n + 1) n ≫ x := by
    simp [S]; rfl
  have hf (x : S.X₁) : S.f x = P.complex.d n i ≫ x := by
    simp [S]; rfl
  let φ : LinearMap.ker S.g.hom →+ Abelian.Ext.{w} M N n :=
    { toFun x := P.extMk x.1 (n + 1) rfl (by rw [← hg]; exact x.2)
      map_zero' := P.extMk_zero _ _
      map_add' x y := (P.add_extMk _ _ _ _ _ _).symm }
  have hsurj : Function.Surjective φ := by
    intro α
    obtain ⟨f, hf, rfl⟩ := P.extMk_surjective α (n + 1) rfl
    exact ⟨⟨f, (hg f).trans hf⟩, rfl⟩
  have hker : φ.ker = (LinearMap.range S.moduleCatToCycles).toAddSubgroup := by
    ext x
    rw [AddMonoidHom.mem_ker, Submodule.mem_toAddSubgroup, LinearMap.mem_range]
    change P.extMk x.1 (n + 1) rfl (by rw [← hg]; exact x.2) = 0 ↔ _
    rcases n with _ | p
    · obtain rfl : 0 = i := CochainComplex.prev_nat_zero.symm.trans hi
      constructor
      · intro h
        have h0 := extMk_zero_eq_zero_imp P _ _ h
        exact ⟨0, Subtype.ext ((map_zero _).trans h0.symm)⟩
      · rintro ⟨y, hy⟩
        obtain ⟨x, hx⟩ := x
        have h0 : x = 0 := (congrArg Subtype.val hy).symm.trans
          ((hf y).trans (by rw [P.complex.shape 0 0 (by simp)]; exact zero_comp))
        subst h0
        exact P.extMk_zero _ _
    · obtain rfl : p = i := (CochainComplex.prev_nat_succ p).symm.trans hi
      refine (P.extMk_eq_zero_iff (Y := N) (n := p + 1) x.1 _ rfl _ p rfl).trans ⟨?_, ?_⟩
      · rintro ⟨g, hg'⟩
        exact ⟨g, Subtype.ext ((hf g).trans hg')⟩
      · rintro ⟨y, hy⟩
        exact ⟨y, (hf y).symm.trans (congrArg Subtype.val hy)⟩
  let e₃ := (QuotientAddGroup.quotientAddEquivOfEq hker.symm).trans
    (QuotientAddGroup.quotientKerEquivOfSurjective φ hsurj)
  exact ⟨e₃.symm⟩

#print axioms ext_addEquiv_homology_sc'

/-- Hom equals Ext: for modules `M` and `N` over a ring `R` and `n ≥ 0`, the arrows in the
derived category `D(R)` from `M` to `N[n]` (each module placed as a complex in degree 0, and
`N[n]` moved `n` places left, into degree `-n`) form a group isomorphic to `Ext^n_R(M, N)`,
the `n`-th homology of `Hom(P, N)` for a projective resolution `P` of `M`. -/
theorem derived_hom_shift_equiv_ext (R : Type u) [Ring R]
    [HasDerivedCategory.{w} (ModuleCat.{u} R)] (M N : ModuleCat.{u} R) (n : ℕ) :
    Nonempty (((singleFunctor (ModuleCat.{u} R) 0).obj M ⟶
        ((singleFunctor (ModuleCat.{u} R) 0).obj N)⟦(n : ℤ)⟧) ≃+
      ((_root_.Ext ℤ (ModuleCat.{u} R) n).obj (Opposite.op M)).obj N) := by
  have : HasExt.{w} (ModuleCat.{u} R) := hasExt_of_hasDerivedCategory _
  let P : ProjectiveResolution M := projectiveResolution M
  let K := P.complex.linearYonedaObj ℤ N
  let S := K.sc' ((ComplexShape.up ℕ).prev n) n (n + 1)
  let e₂ : ((_root_.Ext ℤ (ModuleCat.{u} R) n).obj (Opposite.op M)).obj N ≅
      S.moduleCatLeftHomologyData.H :=
    P.isoExt n N ≪≫ K.homologyIsoSc' _ n (n + 1) rfl (by simp) ≪≫ S.moduleCatHomologyIso
  obtain ⟨e₃⟩ := ext_addEquiv_homology_sc'.{w} N P n _ rfl
  exact ⟨(Abelian.Ext.homAddEquiv (X := M) (Y := N) (n := n)).symm.trans
    (e₃.trans e₂.toLinearEquiv.toAddEquiv.symm)⟩

/-- The shift goes left: for modules `M` and `N` over a ring `R` and `n < 0`, the only arrow
in the derived category from `M` to `N[n]` is `0`. -/
theorem derived_hom_shift_eq_zero_of_neg (R : Type u) [Ring R]
    [HasDerivedCategory.{w} (ModuleCat.{u} R)] (M N : ModuleCat.{u} R) (n : ℤ) (hn : n < 0)
    (f : (singleFunctor (ModuleCat.{u} R) 0).obj M ⟶
      ((singleFunctor (ModuleCat.{u} R) 0).obj N)⟦n⟧) :
    f = 0 := by
  have : TStructure.t.IsGE (((singleFunctor (ModuleCat.{u} R) 0).obj N)⟦n⟧) (-n) :=
    TStructure.t.isGE_shift _ 0 n (-n) (by lia)
  exact TStructure.t.zero f 0 (-n) (by lia)

/-- Every arrow is a single roof: in the derived category of an abelian category, every arrow
`f : X ⟶ Y` between complexes is `f s⁻¹`, a quasi-isomorphism `s : X' ⟶ X` followed backwards
and then a chain map `g : X' ⟶ Y` forwards. -/
theorem derived_arrow_eq_roof {C : Type u} [Category.{v} C] [Abelian C]
    [HasDerivedCategory.{w} C] {X Y : CochainComplex C ℤ} (f : Q.obj X ⟶ Q.obj Y) :
    ∃ (X' : CochainComplex C ℤ) (s : X' ⟶ X) (_ : QuasiIso s) (g : X' ⟶ Y),
      f = inv (Q.map s) ≫ Q.map g := by
  obtain ⟨X', s, hs, g, rfl⟩ := right_fac f
  exact ⟨X', s, (isIso_Q_map_iff_quasiIso (φ := s)).1 hs, g, rfl⟩

-- Times 2 on Z kills nothing: the only g with 2g = 0 is 0, so no nonzero map Z/2 → Z.
example : ∀ g : ℤ, 2 * g = 0 → g = 0 := by omega

-- Z/2 → Z/4, 1 ↦ 2, is a map of groups because 2 · 2 = 0 in Z/4.
example : (2 : ZMod 4) * 2 = 0 := by decide

-- Hom_D(Z/m, Z/n[1]) has gcd(m, n) elements, for (m, n) = (2, 2), (4, 6), (3, 4), (3, 9).
example : Nat.gcd 2 2 = 2 ∧ Nat.gcd 4 6 = 2 ∧ Nat.gcd 3 4 = 1 ∧ Nat.gcd 3 9 = 3 := by decide

-- The complex X = [Z → Z² → Z²]: d⁻¹ ∘ d⁻² = 0, and the basis change U (det −1) makes each
-- map have one nonzero entry.
example : !![(3 : ℤ), -3; 0, 0] * !![(2 : ℤ); 2] = !![0; 0] := by decide
example : !![(1 : ℤ), 1; 1, 0] * !![(0 : ℤ), 1; 1, -1] = 1 := by decide
example : !![(0 : ℤ), 1; 1, -1] * !![(2 : ℤ); 2] = !![2; 0] := by decide
example : !![(3 : ℤ), -3; 0, 0] * !![(1 : ℤ), 1; 1, 0] = !![0, 3; 0, 0] := by decide
example : Matrix.det !![(1 : ℤ), 1; 1, 0] = -1 := by
  rw [Matrix.det_fin_two_of]; norm_num

#print axioms derived_hom_shift_equiv_ext
#print axioms derived_hom_shift_eq_zero_of_neg
#print axioms derived_arrow_eq_roof
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'extMk_zero_eq_zero_imp' depends on axioms: [propext, Classical.choice, Quot.sound]
'ext_addEquiv_homology_sc'' depends on axioms: [propext, Classical.choice, Quot.sound]
'derived_hom_shift_equiv_ext' depends on axioms: [propext, Classical.choice, Quot.sound]
'derived_hom_shift_eq_zero_of_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'derived_arrow_eq_roof' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many arrows go from $`\mathbb{Z}/4`$ to $`\mathbb{Z}/9[1]`$? Call `roofs(4, 9)`. Answer: 1, only zero, since gcd(4, 9) = 1.
> - Guess first: does doubling the second map of the integer complex X change whether it splits? Set $`d^{-1}`$ to the rows $`(6, -6)`$ and $`(0, 0)`$. Answer: it still splits; the torsion of $`H^0`$ becomes 6, and the Hom dimensions into $`\mathbb{F}_2`$ become 2, 2, 1.
> - Guess first: is $`[A \xrightarrow{x} A \xrightarrow{x} A]`$ the sum of its homology $`\mathbb{F}_2 \oplus \mathbb{F}_2[2]`$? Answer: no. Its Hom dimensions are 1, 1, 1, 0 for n = 0 to 3; the split sum gives 1, 1, 2, 2. The glue is $`t^3`$.
> - Guess first: are there more extensions of $`\mathbb{Z}/3`$ by $`\mathbb{Z}/9`$ than of $`\mathbb{Z}/3`$ by $`\mathbb{Z}/4`$? Answer: yes, 3 against 1, by all three roads.

---

## The usual mistake

> [!warning]
> **Same homology does not mean isomorphic in the derived category.** Over A, the complex $`[A \xrightarrow{x} A]`$ and the sum $`\mathbb{F}_2 \oplus \mathbb{F}_2[1]`$ have the same homology in every degree. The arrows into $`\mathbb{F}_2[2]`$ form a space of dimension 0 for the first and 2 for the second. Homology forgets the gluing class; the derived category keeps it. Only over a hereditary ring such as $`\mathbb{Z}`$ is the homology the whole story.
>
> - **A quasi-isomorphism has an inverse chain map.** The chain maps from $`\mathbb{Z}/2`$ back to C number 1, only zero. The inverse exists only as a roof.
> - **Hom in K is already Ext.** $`\mathrm{Hom}_K(\mathbb{Z}/2, \mathbb{Z}/2[1])`$ has 1 element; the true answer has 2. Replace the source by a projective resolution first.
> - **Shifting the wrong way.** $`N[1]`$ sits in degree −1, not +1. Read the other way, Ext¹ becomes arrows to a module shifted right, and there are none.

---

## Where you meet it in real life

- **Sheaf cohomology.** On a variety, the n-th cohomology of a sheaf is the group of arrows from the structure sheaf (the sheaf of functions) to that sheaf shifted n places, in the derived category of sheaves. [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md) builds the groups by injective resolutions, the same replacement as Step 0.
- **Duality on varieties.** [Serre duality](../08-Sheaf%20Cohomology%20and%20Differentials/06-serre-duality-and-riemann-roch.md) pairs the Ext groups from a sheaf into the canonical sheaf with the sheaf's cohomology in the complementary degree. In its general form it says that a functor between derived categories has an adjoint: a second functor whose arrows correspond exactly to the first one's.
- **Cohomology of spaces.** Over $`\mathbb{Z}`$ the chains of a space split into their shifted homology, and mapping that splitting into the coefficients gives [Universal coefficients and Kunneth](../../17-Topology/05-Homology/11-universal-coefficients-and-kunneth.md). Over rings that are not hereditary, the chains carry more than the homology groups.
- **Invariants of varieties.** Two varieties whose derived categories of coherent sheaves match share many invariants, such as dimension. The third book in Sources works through this for curves and surfaces.

> **Say it back**
> A derived category keeps the complexes and makes every quasi-isomorphism invertible, so a complex and its resolution become the same object. Its arrows are roofs: back along a quasi-isomorphism, then forward along a chain map. Out of a projective complex no roof is needed, so arrows from M to N shifted n places are exactly $`\mathrm{Ext}^n(M, N)`$; for $`\mathbb{Z}/2`$ and n = 1 there are 2. Over $`\mathbb{Z}`$ every complex is the sum of its shifted homology. Over $`\mathbb{F}_2[x]/(x^2)`$ the complex "A, times x, A" is glued by $`t^2`$ and is not.

---

## What this builds on

- [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md): complexes, homotopy and cones, the raw material of K and of the calculus of fractions.
- [Derived functors](06-derived-functors-and-delta-functors.md): resolutions and Ext as the homology of Hom, which Step 4 recognises inside D.
- [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md): extensions, splicing and the ring $`\mathbb{F}_2[t]`$, which become roofs and their composition here.
- [Localisation](../06-Schemes%20and%20Modern%20Language/03-localisation-and-local-rings.md): inverting chosen elements by fractions, the model for inverting arrows.

## Where this goes next

- [Triangulated categories](10-triangulated-categories.md): the structure D keeps from cones, distinguished triangles, in which the gluing class of Step 8 is the third arrow of a triangle.
- [Group cohomology](11-group-cohomology-and-the-bar-resolution.md): the cohomology of a group as arrows from $`\mathbb{Z}`$ to $`M[n]`$ over its group ring, computed by the bar resolution.
- [The Grothendieck spectral sequence](14-grothendieck-spectral-sequence-and-lyndon-hochschild-serre.md): the total derived functor of a composite as the composite of total derived functors, read off degree by degree.
- [Universal properties](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md): the general form of the property that defines D in Step 1.
- [Adjunctions](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/06-adjunctions.md): the language in which derived functors and duality are stated in full.
- [Equivalence of categories](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): the sense in which two derived categories are "the same".
- [Tilting in outline](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/06-tilting-modules-and-derived-equivalences-in-outline.md): a tilting module T over a finite-dimensional algebra A gives a new algebra End(T) with the same derived category, and turning one arrow of a quiver around is the simplest case.

The card leaves open how to describe D itself without roofs: which triangles exist, and which complexes over a given ring are glued.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Weibel, C. A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Chapter 10: localisation, the calculus of fractions, roofs, and Hom in D as Ext.
- Gelfand, S. I. and Manin, Yu. I. *Methods of Homological Algebra*, 2nd ed. Springer, 2003. [doi:10.1007/978-3-662-12492-5](https://doi.org/10.1007/978-3-662-12492-5). Chapter III: derived categories by localisation, with the Ore conditions proved in full.
- Huybrechts, D. *Fourier–Mukai Transforms in Algebraic Geometry*. Oxford University Press, 2006. [doi:10.1093/acprof:oso/9780199296866.001.0001](https://doi.org/10.1093/acprof:oso/9780199296866.001.0001). Chapters 2 and 3: derived and triangulated categories as used for varieties, and the splitting of complexes on a smooth curve, the geometric twin of Step 7.
