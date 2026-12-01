# Model categories: weak equivalences, fibrations and cofibrations, and the homotopy category they build

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Model categories

---

## General Overview

A parity bit is the group $`\mathbb{Z}/2`$: even reads 0, odd reads 1. Put it in degree 0 of a chain complex (a row of groups joined by maps that compose to zero), and put a second copy one degree up, in degree 1. How many arrows run from the first to the second?

Chain maps give the answer 1: a chain map moves degree 0 to degree 0, and the second complex has nothing there, so only the zero map exists. The [Derived categories](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md) card gives the answer 2. Its arrow is a roof (a map backwards along a homology-matching map, then a map forwards) through the complex $`\mathbb{Z} \xrightarrow{\times 2} \mathbb{Z}`$, and the 2 arrows are $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2)`$: the split group $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$ (pairs of parity bits, added slot by slot) and the glued group $`\mathbb{Z}/4`$ (counting mod 4, where 2 is the inner parity bit).

A **model category** is a recipe that gets the right answer without roofs. It marks three kinds of maps:

- **weak equivalences**, the maps to be treated as invertible: here, maps that match homology (what each map in the row kills, modulo what the map before it hits);
- **cofibrations**, the good ways in: here, one-to-one maps that add only projective pieces (pieces that behave like free groups, such as $`\mathbb{Z}`$);
- **fibrations**, the good ways out: here, maps onto every group in degree 1 and up.

Two rules tie the three kinds together: lifting and factorising. Then every arrow of the **homotopy category**, the category with weak equivalences made invertible, is a plain map counted up to homotopy, provided the source is first swapped for a **cofibrant** object. For the parity bit the swap is $`\mathbb{Z} \xrightarrow{\times 2} \mathbb{Z}`$, and the count becomes 2.

**A model category marks weak equivalences, fibrations and cofibrations so that lifting and factorising always work; then the arrows from X to Y in the homotopy category are the maps from a cofibrant replacement of X to a fibrant replacement of Y, counted up to homotopy.**

**What kind of fact this is:** a model category is a definition. Three theorems sit on it. The structure on chain complexes is proved in outline in Why it works, with a source. The formula for arrows in the homotopy category is Quillen's theorem, stated with its key steps in a fold, with a source. Quillen's structures on spaces and on simplicial sets are stated with a source.

### The picture: swap the source, then count

```mermaid
flowchart LR
    Z0["0"] -->|"cofibration:<br/>QX is free in each degree"| QX["QX = Z, times 2, Z<br/>degrees 1 and 0"]
    QX -->|"q: reduce mod 2<br/>trivial fibration"| X["X = Z/2<br/>degree 0"]
    QX -->|"f: 1 goes to 1 in degree 1<br/>2 maps, 2 homotopy classes"| T["Z/2[1]<br/>Z/2 in degree 1"]
    X -.->|"chain maps: only 0"| T
```

Schematic. The dotted arrow is the wrong count, 1. The two solid arrows on the right are the right count, 2, read through the replacement $`QX`$.

---

## The formula

Carried over, one line each:

- A **category** has objects and composable arrows; $`\mathrm{Hom}(A, B)`$ is the set of arrows from A to B ([Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md)).
- A **chain complex** C in degrees 0 and up is a row of groups $`C_n`$, $`n \ge 0`$, with maps $`d : C_n \to C_{n-1}`$ and $`d \circ d = 0`$. Its **homology** $`H_n(C)`$ is what $`d`$ kills in degree n modulo what $`d`$ hits. A **quasi-isomorphism** is a chain map that is an isomorphism on every $`H_n`$ ([Complexes in an abelian category](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/05-complexes-chain-homotopy-and-mapping-cones.md)).
- Two chain maps are **chain homotopic** when they differ by $`dh + hd`$ for maps $`h`$ one degree up (same card).
- A module P is **projective** when every map out of P lifts through every onto map ([Projective, injective and flat](../../22-Algebraic%20geometry/07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md)). Free modules, such as $`\mathbb{Z}`$, are projective; $`\mathbb{Z}/2`$ over $`\mathbb{Z}`$ is not.

The shift $`N[1]`$ puts a module N in degree 1. This card counts degrees downwards, as the Complexes card does. The Derived categories card counts upwards, where the same object sits in degree −1, and writes it the same way.

### The definition

A **model category** $`\mathcal{M}`$ is a category with three classes of arrows. Arrow marks name them: $`\xrightarrow{\sim}`$ a **weak equivalence**, $`\twoheadrightarrow`$ a **fibration**, $`\rightarrowtail`$ a **cofibration**. A map that is both a fibration and a weak equivalence is a **trivial fibration**; likewise a **trivial cofibration**. Five rules, after Dwyer and Spalinski:

1. **Limits.** $`\mathcal{M}`$ has all finite limits and colimits: products, pullbacks, sums, pushouts and their kin.
2. **Two out of three.** If two of $`f`$, $`g`$ and $`g \circ f`$ are weak equivalences, so is the third.
3. **Retracts.** Each class is closed under retracts: if $`f`$ sits inside $`g`$ with maps out and back that compose to the identity, $`f`$ is in every class $`g`$ is in.
4. **Lifting.** Every commuting square with a cofibration on the left and a fibration on the right has a diagonal, provided one of the two is trivial.
5. **Factorising.** Every map factors as a cofibration then a trivial fibration, and as a trivial cofibration then a fibration.

The lifting square of rule 4:

```math
\begin{array}{ccc} A & \xrightarrow{\;u\;} & E \\ i \big\downarrow & \overset{\ell}{\nearrow} & \big\downarrow p \\ B & \xrightarrow{\;v\;} & Y \end{array} \qquad p \circ u = v \circ i \;\implies\; \text{some } \ell \text{ has } \ell \circ i = u,\ \ p \circ \ell = v
```

**Read it aloud:** whenever the outer square commutes, with the cofibration i on the left and the fibration p on the right and one of them trivial, a diagonal ℓ fills it in, matching u on top and v below.

An object X is **cofibrant** when the map from the empty or zero object into it is a cofibration, and **fibrant** when the map from it to the one-point or zero object is a fibration. Rule 5 applied to those two maps gives every X a **cofibrant replacement** $`q : QX \xrightarrow{\sim} X`$ and a **fibrant replacement** $`r : X \xrightarrow{\sim} RX`$.

### The homotopy category

The **homotopy category** $`\mathrm{Ho}(\mathcal{M})`$ has the same objects, with every weak equivalence made invertible and nothing else forced. Quillen's theorem computes its arrows:

```math
\mathrm{Hom}_{\mathrm{Ho}(\mathcal{M})}(X, Y) \;\cong\; \mathrm{Hom}_{\mathcal{M}}(QX,\ RY) \,/\, \simeq
```

**Read it aloud:** an arrow from X to Y in the homotopy category is a map from the cofibrant replacement of X to the fibrant replacement of Y, with homotopic maps counted as one.

Here $`\simeq`$ is **homotopy**: two maps are homotopic when they are the two ends of one map out of a **cylinder object**, a factorisation of "two copies of QX, then fold them into one" as a cofibration then a weak equivalence.

### Chain complexes in degrees 0 and up

For chain complexes of modules over a ring R (R alone is the ring; $`RY`$ is still a fibrant replacement) in degrees 0 and up, written $`\mathrm{Ch}_{\ge 0}(R)`$, the **projective model structure** is:

| Class | A chain map $`f : C \to Y`$ is in it when | The example |
| --- | --- | --- |
| weak equivalence | $`f`$ is a quasi-isomorphism | $`q : QX \to \mathbb{Z}/2`$, reduce mod 2 |
| fibration | $`f_n : C_n \to Y_n`$ is onto for every $`n \ge 1`$ | every map into $`0`$, so every complex is fibrant |
| cofibration | $`f_n`$ is one-to-one with projective cokernel for every $`n \ge 0`$ | $`0 \to QX`$, since $`\mathbb{Z}`$ is free |

A complex is cofibrant exactly when every $`C_n`$ is projective. So $`\mathbb{Z}/2`$ in degree 0 is not cofibrant, and $`QX = (\mathbb{Z} \xrightarrow{\times 2} \mathbb{Z})`$ in degrees 1 and 0 is. With $`RY = Y`$, the formula gives

```math
\mathrm{Hom}_{\mathrm{Ho}}\big(\mathbb{Z}/2,\ \mathbb{Z}/2[1]\big) \;=\; \mathrm{Hom}\big(QX,\ \mathbb{Z}/2[1]\big) / \simeq \;=\; \mathbb{Z}/2 \;=\; \mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2)
```

**Read it aloud:** arrows from the parity bit to the parity bit shifted up one degree are the 2 maps from its replacement, neither homotopic to the other: the Ext group of the Derived categories card.

In general $`\mathrm{Ho}(\mathrm{Ch}_{\ge 0}(R))`$ is the derived category of complexes in degrees 0 and up.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{M}`$, $`\mathrm{Ho}(\mathcal{M})`$ | a model category; its homotopy category | $`\mathrm{Ch}_{\ge 0}(\mathbb{Z})`$; the derived category in degrees 0 and up | — |
| $`\xrightarrow{\sim}`$, $`\twoheadrightarrow`$, $`\rightarrowtail`$ | weak equivalence, fibration, cofibration | quasi-isomorphism; onto in degrees 1 and up; one-to-one with projective cokernel | — |
| $`C`$, $`C_n`$, $`d`$, $`H_n`$, $`n`$ | a complex, its group in degree n, its map down one degree, homology, a degree | $`QX_1 = QX_0 = \mathbb{Z}`$, $`d = \times 2`$; $`H_0(QX) = \mathbb{Z}/2`$ | — |
| $`R`$, $`\mathrm{Ch}_{\ge 0}(R)`$ | the ring; chain complexes of R-modules in degrees 0 and up | $`R = \mathbb{Z}`$ | — |
| $`i`$, $`p`$, $`u`$, $`v`$, $`\ell`$; $`A`$, $`B`$, $`E`$ | in the lifting square: the cofibration, the fibration, the top and bottom maps, the diagonal; its corners | $`i : 0 \to QX`$, $`p = q`$ | — |
| $`X`$, $`QX`$, $`q`$ | an object; its cofibrant replacement; the trivial fibration between | $`\mathbb{Z}/2`$; $`\mathbb{Z} \xrightarrow{\times 2} \mathbb{Z}`$; reduce mod 2 | — |
| $`Y`$, $`RY`$, $`r`$ | a target; its fibrant replacement; the map between | $`\mathbb{Z}/2[1]`$, already fibrant, so $`RY = Y`$ | — |
| $`f`$, $`g`$, $`h`$, $`\simeq`$ | chain maps; a chain homotopy, one degree up; "homotopic" | $`f_1(1) = 0`$ or $`1`$; $`h`$ moves $`f_1(1)`$ by $`2h_0(1) = 0`$ | — |
| $`N[1]`$ | the module N moved to degree 1 | $`\mathbb{Z}/2[1]`$ | — |
| $`P_n`$, $`D(n)`$, $`\mathrm{Cyl}(A)`$ | the projective piece a cofibration adds in degree n; the disk, R in degrees n and n − 1 joined by the identity; the cylinder on A | $`QX`$ adds $`P_1 = P_0 = \mathbb{Z}`$ to 0 | — |
| $`m`$, $`n`$, $`\gcd(m, n)`$ | sizes of the cyclic groups $`\mathbb{Z}/m`$, $`\mathbb{Z}/n`$; their greatest common divisor | $`m = n = 2`$, gcd 2 | m = n = 4 gives 4 arrows |
| $`\mathrm{Ext}^1(M, N)`$ | the extensions of M by N: groups E with N inside and $`E/N = M`$, up to matching | 2: $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$ and $`\mathbb{Z}/4`$ | — |

### When it holds

- **The source must be cofibrant.** Maps out of $`\mathbb{Z}/2`$ itself give 1 class, not 2. Projective pieces are what let a homotopy class stand for an arrow of $`\mathrm{Ho}`$.
- **Cofibrations need projective cokernels, not just one-to-one maps.** Call $`0 \to \mathbb{Z}/2`$ a cofibration and the lifting rule breaks: the identity of $`\mathbb{Z}/2`$ has 0 lifts through q, since the only chain map $`\mathbb{Z}/2 \to QX`$ is 0.
- **Count up to homotopy, not map by map.** Chain maps $`QX \to QX`$ are one per integer: 11 with entries from −5 to 5. Up to homotopy they are 2, the two maps $`\mathbb{Z}/2 \to \mathbb{Z}/2`$.
- **The target must be fibrant.** In $`\mathrm{Ch}_{\ge 0}(R)`$ every complex is, so no target is replaced here. In other structures a target can need replacing too.
- **The three classes must fit together.** They are not chosen one at a time: any two fix the third, through lifting and factorising (Step 1).

---

## Why it works

### Step 0: invert by decree, then compute with good representatives

Making the weak equivalences invertible by decree works, but its arrows are zigzags of any length: forward maps and backward weak equivalences in alternation. No one can count those directly.

The axioms supply good representatives instead. Out of a cofibrant object and into a fibrant one, homotopy behaves like an equivalence relation that respects composition. Every weak equivalence between such objects is then invertible up to homotopy. So "maps up to homotopy" already has the weak equivalences inverted, and nothing more: it is the homotopy category.

### Step 1: lifting fixes each class from the other two

The **retract argument** shows the classes are not three free choices.

- A map is a cofibration exactly when it lifts against every trivial fibration.
- A map is a trivial cofibration exactly when it lifts against every fibration.
- Dually, fibrations and trivial fibrations are the maps that lift against trivial cofibrations and cofibrations.

So once the weak equivalences and the fibrations are named, the cofibrations follow, and dually the weak equivalences and the cofibrations fix the fibrations. The cofibrations and the fibrations fix the weak equivalences too. They are exactly the maps that factor as a trivial cofibration then a trivial fibration: factor a weak equivalence by rule 5, and rule 2 makes the second piece trivial. That is why $`\mathrm{Ch}_{\ge 0}`$ has no choice about "projective cokernel": it is forced by "onto in degrees 1 and up".

<details>
<summary>Detailed proof: a map with the lifting property is a cofibration</summary>

Let $`f : A \to B`$ lift against every trivial fibration. Rule 5 factors it as $`f = p \circ i`$, with $`i : A \to C`$ a cofibration and $`p : C \to B`$ a trivial fibration.

Draw the square with $`f`$ on the left, $`p`$ on the right, $`i`$ on top and the identity of B below. It commutes, because $`p \circ i = f`$. By assumption a diagonal $`\ell : B \to C`$ exists, with $`\ell \circ f = i`$ and $`p \circ \ell = \mathrm{id}_B`$.

Now $`f`$ is a retract of $`i`$: the identity of A on top, and $`\ell`$ then $`p`$ below, compose to identities. By rule 3, $`f`$ is a cofibration. The converse is rule 4. The other three statements have the same proof, with arrows turned round or "trivial" moved.

</details>

### Step 2: the chain-complex structure satisfies the rules

**Lifting.** Take a cofibration $`i : A \to B`$ and a trivial fibration $`p : E \to Y`$. In each degree, B is A plus a projective piece $`P_n`$. A trivial fibration is onto in every degree, degree 0 included, and its kernel has no homology: the long exact sequence of the Complexes card shows both. Build the diagonal one degree at a time, from 0 up. On $`P_n`$, projectivity gives a first lift through p. That lift may not respect $`d`$; the error lies in the kernel, which has no homology, so a correction in the kernel exists. In the other case, a trivial cofibration against a fibration, the added pieces $`P_n`$ have no homology, so they split into disks, and a disk lifts through any map that is onto in degrees 1 and up.

**Factorising.** Write $`D(n)`$ for the **disk**: R in degrees n and n − 1, joined by the identity. It has no homology and is projective in each degree. To factor $`f : C \to Y`$ as a trivial cofibration then a fibration, add to C one disk $`D(n)`$ for each element of $`Y_n`$, $`n \ge 1`$, and send it to that element. The added disks change no homology, and the new map is onto in degrees 1 and up. The other factorisation adds projective pieces one degree at a time, to make the map onto and then to kill each unwanted homology class.

The full proof is in Dwyer and Spalinski, in Sources, whose worked example is this structure.

### Step 3: replace the parity bit

Factor $`0 \to \mathbb{Z}/2`$ as a cofibration then a trivial fibration: $`0 \rightarrowtail QX \xrightarrow{q} \mathbb{Z}/2`$.

- $`QX = (\mathbb{Z} \xrightarrow{\times 2} \mathbb{Z})`$ is free in each degree, so $`0 \to QX`$ is a cofibration.
- q is onto in degree 1 (the target is 0 there) and in degree 0.
- q is a quasi-isomorphism. Its mapping cone $`\mathbb{Z} \xrightarrow{-2} \mathbb{Z} \xrightarrow{\bmod 2} \mathbb{Z}/2`$ is exact, the Complexes card's test. In particular $`H_1(QX) = 0`$: no integer except 0 doubles to 0.

The lifting rule now works where it failed before. Each of the 2 maps $`QX \to \mathbb{Z}/2`$ lifts through q to a chain map $`QX \to QX`$.

### Step 4: homotopy out of a cofibrant object is chain homotopy

For a complex A of projectives, a cylinder object is $`\mathrm{Cyl}(A)_n = A_n \oplus A_n \oplus A_{n-1}`$. A chain map out of it is two chain maps from A plus a chain homotopy between them. So homotopy in the model-category sense is ordinary chain homotopy.

<details>
<summary>Quillen's theorem, key steps: maps up to homotopy are the arrows of Ho</summary>

Let A be cofibrant and Y fibrant. The proof has four steps; Dwyer and Spalinski, in Sources, give it in full.

1. Homotopy, defined by cylinder objects, is an equivalence relation on maps $`A \to Y`$. Gluing two cylinders end to end needs A cofibrant, so that each end is a cofibration.
2. It respects composition on both sides, so the objects that are both cofibrant and fibrant, with maps up to homotopy, form a category.
3. A weak equivalence between two such objects has an inverse up to homotopy. Factor it by rule 5 and lift the identity through each piece by rule 4.
4. Every object is weakly equivalent to such an object, through $`X \leftarrow QX \to RQX`$. Steps 1 to 3 show that this category inverts exactly the weak equivalences and nothing more. So it has the universal property of $`\mathrm{Ho}(\mathcal{M})`$, and

$`\displaystyle \mathrm{Hom}_{\mathrm{Ho}(\mathcal{M})}(X, Y) \cong \mathrm{Hom}_{\mathcal{M}}(RQX,\ RQY)/\simeq\ \cong\ \mathrm{Hom}_{\mathcal{M}}(QX,\ RY)/\simeq .`$

</details>

### Step 5: count the arrows

A chain map $`f : QX \to \mathbb{Z}/2[1]`$ has two parts.

- In degree 1, $`f_1 : \mathbb{Z} \to \mathbb{Z}/2`$ is fixed by $`f_1(1)`$, which is 0 or 1: 2 maps.
- In degree 0 the target is 0, so $`f_0 = 0`$, and the square with $`d`$ commutes for both maps.

A chain homotopy is a map $`h_0 : QX_0 = \mathbb{Z} \to \mathbb{Z}/2`$, one degree up. It changes $`f_1`$ by $`h_0 \circ d`$, so $`f_1(1)`$ moves by $`h_0(2) = 2 h_0(1) = 0`$ in $`\mathbb{Z}/2`$. No two maps are identified: 2 classes, the 2 elements of $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2)`$.

For $`\mathbb{Z}/m`$ to $`\mathbb{Z}/n[1]`$ the same count gives n maps, moved by multiples of m, so $`\gcd(m, n)`$ classes. The roof of the Derived categories card, $`\mathbb{Z}/2 \xleftarrow{q} QX \xrightarrow{f} \mathbb{Z}/2[1]`$, is this map read with q inverted. The model structure says one roof top, QX, serves every arrow out of $`\mathbb{Z}/2`$.

### Step 6: other model categories, stated

The same five rules hold in other settings. Quillen proved these in 1967 (first source):

| Category | Weak equivalences | Fibrations | Cofibrations |
| --- | --- | --- | --- |
| topological spaces | maps that are isomorphisms on every homotopy group | Serre fibrations: maps with the lifting property for cubes | retracts of cell attachments, such as the CW inclusions of [Cofibrations](../../17-Topology/04-Homotopy/11-cofibrations-mapping-cylinders-and-mapping-cones.md) |
| simplicial sets ([Simplicial sets](07-simplicial-sets-and-nerves.md)) | maps whose geometric realisation (the space glued from one simplex per element) is a homotopy equivalence | Kan fibrations: maps that fill horns, as Kan complexes do | one-to-one maps |
| complexes bounded below with maps raising degree, injective structure | quasi-isomorphisms | onto in each degree, with injective kernel | one-to-one in each degree |

In simplicial sets every object is cofibrant, and the fibrant objects are exactly the [Kan complexes](08-kan-complexes-and-geometric-realisation.md). In the injective structure every object is cofibrant too, and the replacement moves to the target: an injective resolution, such as $`\mathbb{Z}/2 \to \mathbb{Q}/\mathbb{Z} \xrightarrow{\times 2} \mathbb{Q}/\mathbb{Z}`$, where $`\mathbb{Q}/\mathbb{Z}`$ is fractions counted modulo whole numbers and the parity bit goes in as $`\tfrac12`$. Counting maps into it gives the same 2. This structure lives on a different category from $`\mathrm{Ch}_{\ge 0}`$: in this card's downward count the resolution sits in degrees 0 and −1. Both homotopy categories sit inside the derived category of all complexes, and they agree on this Hom. One category can also carry two model structures with one homotopy category: unbounded complexes over R have both a projective and an injective structure (Hovey, Section 2.3).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| is $`\mathbb{Z}/2`$ cofibrant? | chain maps $`\mathbb{Z}/2 \to QX`$ send 1 to k with k + k = 0 | 1 map, 0 lifts of the identity: **no** |
| the replacement | $`QX = \mathbb{Z} \xrightarrow{\times 2} \mathbb{Z}`$, q = reduce mod 2 | free in each degree |
| q a trivial fibration? | onto in degrees 1 and 0; cone $`\mathbb{Z} \to \mathbb{Z} \to \mathbb{Z}/2`$ exact | yes |
| maps $`QX \to \mathbb{Z}/2[1]`$ | $`f_1(1)`$ in $`\{0, 1\}`$, $`f_0 = 0`$ | 2 |
| homotopies | $`f_1(1)`$ moves by $`2 h_0(1) = 0`$ | none identify |
| arrows in Ho | 2 maps, 2 classes | **2** |
| cross-check: injective road | maps $`\mathbb{Z}/2 \to \mathbb{Q}/\mathbb{Z}`$: 0 and 1/2; times 2 sends both to 0 | 2 / 1 = 2 |
| cross-check: extensions | symmetric cocycles 2, coboundaries 1 | 2: $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$ and $`\mathbb{Z}/4`$ |

The homotopy category sees 2 arrows from the parity bit to its shift, where chain maps see 1. The 2 are the two ways to glue one parity bit under another, and the model structure found them with one replacement and one count.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Count maps out of $`\mathbb{Z}/2`$ itself | 1 class, against 2 | $`\mathbb{Z}/2`$ is not cofibrant; the source must be replaced first |
| Count chain maps $`QX \to QX`$ without homotopy | 11 maps with entries from −5 to 5, against 2 classes | Maps that differ by $`dh + hd`$ are one arrow of Ho |
| Take $`0 \to \mathbb{Z}/2`$ as a cofibration | 0 lifts of the identity through q | The cokernel $`\mathbb{Z}/2`$ is not projective, so rule 4 fails |

---

## Code, from first principles, and it actually runs

The code works in $`\mathrm{Ch}_{\ge 0}(\mathbb{Z})`$ with integers searched from −5 to 5. It checks that q is a trivial fibration and that lifts exist through it, and that $`\mathbb{Z}/2`$ fails the lift. It then counts arrows from $`\mathbb{Z}/m`$ to $`\mathbb{Z}/n[1]`$ for m and n from 2 to 4 by four independent roads: homotopy classes out of the cofibrant replacement, maps into the injective resolution of the target, extension classes as symmetric cocycles modulo coboundaries, and Euclid's gcd. All four agree on all 9 pairs.

### Python

```python
# Model categories -- the check behind the card.  Nothing is imported but
# itertools.product, which only lists tuples.  Chain complexes of abelian
# groups in degrees 0 and up.  X = Z/2 in degree 0 is not cofibrant; its
# replacement is QX = (Z --x2--> Z) in degrees 1 and 0, with q = reduce mod 2.
# Arrows in the homotopy category from Z/m to Z/n[1] are counted four ways.
from itertools import product

B = 5                                     # integers searched: -5..5
INTS = range(-B, B + 1)

def yn(claim):
    return "yes" if claim else "no"

def classes(values, moves, n):            # orbits of c under c -> c + move mod n
    seen, count = set(), 0
    for c in values:
        if c not in seen:
            count += 1
            seen |= {(c + t) % n for t in moves}
    return count

def hom(a, b):                            # maps Z/a -> Z/b, as the image c of 1;
    return [c for c in range(b) if a * c % b == 0]   # a = 0 is Z, b = 1 the zero group

def homotopy_road(m, n):                  # chain maps QX_m -> Z/n[1], up to homotopy
    maps = hom(0, n)                      # f_1(1) = c, any c; f_0 = 0 is forced
    return classes(maps, [m * t for t in range(n)], n)   # h_0(1) = t moves c by m t

def injective_road(m, n, D=12):           # target replaced: Z/n -> Q/Z --xn--> Q/Z
    hom_q = hom(m, D)                                     # maps Z/m -> Q/Z, as k/D
    hit = {n * k % D for k in hom_q}                      # image of xn on those maps
    return len(hom_q) // len(hit)

def extension_road(m, n):                 # symmetric 2-cocycles modulo coboundaries
    cells = [(a, b) for a in range(1, m) for b in range(1, m)]
    def f_of(vals):
        f = {(a, b): 0 for a in range(m) for b in range(m)}
        f.update(zip(cells, vals))
        return f
    def cocycle(f):
        return all(f[a, b] == f[b, a] and (f[a, b] + f[(a + b) % m, c] - f[b, c]
                   - f[a, (b + c) % m]) % n == 0
                   for a in range(m) for b in range(m) for c in range(m))
    cocycles = sum(1 for vals in product(range(n), repeat=len(cells)) if cocycle(f_of(vals)))
    bounds = {tuple((g[a] + g[b] - g[(a + b) % m]) % n for a, b in cells)
              for g in ((0,) + rest for rest in product(range(n), repeat=m - 1))}
    return cocycles, len(bounds), cocycles // len(bounds)

def gcd(a, b):                            # Euclid, the textbook value of Ext^1(Z/m, Z/n)
    while b:
        a, b = b, a % b
    return a

# the replacement: q is onto in each degree (degree 1 of Z/2 is 0), and a quasi-iso
onto1, onto0 = True, all(any(x % 2 == r for x in INTS) for r in range(2))
h1 = [x for x in INTS if 2 * x == 0]
cone = (all(x == 0 for x in INTS if -2 * x == 0)                 # Cone(q): Z -> Z -> Z/2,
        and all(any(-2 * y == x for y in INTS) for x in INTS if x % 2 == 0)  # maps -2, mod 2
        and onto0)                        # exact in degrees 2, 1 and 0
print("cofibrant replacement QX: Z --x2--> Z in degrees 1 and 0; q reduces mod 2")
print(f"q onto in degree 1: {yn(onto1)}; in degree 0: {yn(onto0)}")
print(f"H_1(QX), integers x in -{B}..{B} with 2x = 0: {h1}")
print(f"cone of q exact in degrees 2, 1 and 0, so q is a quasi-isomorphism: {yn(cone)}")
# lifting: every map QX -> Z/2 lifts through q to a chain map QX -> QX
lifts = [any(2 * a == 2 * b and b % 2 == c for a in INTS for b in INTS) for c in range(2)]
print(f"lifting: maps QX -> Z/2: {len(lifts)}; each lifts through q: {yn(all(lifts))}")
# Z/2 is not cofibrant: chain maps Z/2 -> QX send 1 to k with k + k = 0
back = [k for k in INTS if 2 * k == 0]
id_lifts = [k for k in back if k % 2 == 1]
print(f"chain maps Z/2 -> QX: {len(back)}; lifts of the identity of Z/2 through q: {len(id_lifts)}")
naive_maps = [(f1, f0) for f1 in hom(1, 2) for f0 in hom(2, 1)]  # degrees 1 and 0
naive = classes([f1 for f1, _ in naive_maps], [0 * h for h in hom(2, 2)], 2)  # h_0 meets d = 0
print(f"chain maps Z/2 -> Z/2[1]: {len(naive_maps)}; up to homotopy: {naive}")
print(f"chain maps QX -> Z/2[1]: {len(hom(0, 2))}; up to homotopy: {homotopy_road(2, 2)}")
cz, bz, ez = extension_road(2, 2)
print(f"extensions of Z/2 by Z/2: cocycles {cz}, coboundaries {bz}, classes {ez}")
print("m n | homotopy classes | injective road | extensions | gcd")
rows = []
for m, n in product((2, 3, 4), repeat=2):
    row = (homotopy_road(m, n), injective_road(m, n), extension_road(m, n)[2], gcd(m, n))
    rows.append(row)
    print(f"{m} {n} | {row[0]} | {row[1]} | {row[2]} | {row[3]}")
# mistake 2: chain maps QX -> QX are (a, b) with 2a = 2b; homotopy moves both by 2h
ends = [(a, b) for a in INTS for b in INTS if 2 * a == 2 * b]
reps = []                                 # a ~ a' when a - a' = 2h for an integer h
for a, _ in ends:
    if not any(a - r == 2 * h for r in reps for h in INTS):
        reps.append(a)
end_classes = len(reps)
print(f"mistake 1, source not replaced: {naive} class, against {homotopy_road(2, 2)}")
print(f"mistake 2, homotopy forgotten: chain maps QX -> QX with entries in -{B}..{B}: "
      f"{len(ends)}; up to homotopy: {end_classes}")
print(f"mistake 3, 0 -> Z/2 taken as a cofibration: lifts of the identity: {len(id_lifts)}")
assert cone and h1 == [0] and all(lifts)                         # q: trivial fibration
assert id_lifts == [] and naive == 1 == len(naive_maps)     # Z/2 is not cofibrant
assert all(r[0] == r[1] == r[2] == r[3] for r in rows)            # four roads agree
assert homotopy_road(2, 2) == 2 and (cz, bz, ez) == (2, 1, 2)
assert len(ends) == 2 * B + 1 and end_classes == gcd(2, 2)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
cofibrant replacement QX: Z --x2--> Z in degrees 1 and 0; q reduces mod 2
q onto in degree 1: yes; in degree 0: yes
H_1(QX), integers x in -5..5 with 2x = 0: [0]
cone of q exact in degrees 2, 1 and 0, so q is a quasi-isomorphism: yes
lifting: maps QX -> Z/2: 2; each lifts through q: yes
chain maps Z/2 -> QX: 1; lifts of the identity of Z/2 through q: 0
chain maps Z/2 -> Z/2[1]: 1; up to homotopy: 1
chain maps QX -> Z/2[1]: 2; up to homotopy: 2
extensions of Z/2 by Z/2: cocycles 2, coboundaries 1, classes 2
m n | homotopy classes | injective road | extensions | gcd
2 2 | 2 | 2 | 2 | 2
2 3 | 1 | 1 | 1 | 1
2 4 | 2 | 2 | 2 | 2
3 2 | 1 | 1 | 1 | 1
3 3 | 3 | 3 | 3 | 3
3 4 | 1 | 1 | 1 | 1
4 2 | 2 | 2 | 2 | 2
4 3 | 1 | 1 | 1 | 1
4 4 | 4 | 4 | 4 | 4
mistake 1, source not replaced: 1 class, against 2
mistake 2, homotopy forgotten: chain maps QX -> QX with entries in -5..5: 11; up to homotopy: 2
mistake 3, 0 -> Z/2 taken as a cofibration: lifts of the identity: 0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Model categories -- the same check as the Python, in Rust.  No crates.
// Chain complexes of abelian groups in degrees 0 and up.  X = Z/2 in degree 0
// is not cofibrant; its replacement is QX = (Z --x2--> Z) in degrees 1 and 0,
// with q = reduce mod 2.  Arrows in the homotopy category from Z/m to Z/n[1]
// are counted four ways.
use std::collections::HashSet;

const B: i64 = 5; // integers searched: -5..5

fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn classes(values: &[i64], moves: &[i64], n: i64) -> usize { // orbits of c under c -> c + move mod n
    let mut seen: HashSet<i64> = HashSet::new();
    let mut count = 0;
    for &c in values {
        if !seen.contains(&c) {
            count += 1;
            for &t in moves { seen.insert((c + t).rem_euclid(n)); }
        }
    }
    count
}

fn hom(a: i64, b: i64) -> Vec<i64> { // maps Z/a -> Z/b, as the image c of 1;
    (0..b).filter(|c| a * c % b == 0).collect() // a = 0 is Z, b = 1 the zero group
}

fn homotopy_road(m: i64, n: i64) -> usize { // chain maps QX_m -> Z/n[1], up to homotopy
    let maps = hom(0, n); // f_1(1) = c, any c; f_0 = 0 is forced
    let moves: Vec<i64> = (0..n).map(|t| m * t).collect(); // h_0(1) = t moves c by m t
    classes(&maps, &moves, n)
}

fn injective_road(m: i64, n: i64) -> usize { // target replaced: Z/n -> Q/Z --xn--> Q/Z
    let d = 12;
    let hom_q = hom(m, d); // maps Z/m -> Q/Z, as k/D
    let hit: HashSet<i64> = hom_q.iter().map(|k| n * k % d).collect(); // image of xn
    hom_q.len() / hit.len()
}

fn tuples(base: i64, len: usize) -> Vec<Vec<i64>> { // every tuple of len digits 0..base-1
    let mut out = vec![vec![]];
    for _ in 0..len {
        out = out.iter().flat_map(|t| (0..base).map(move |v| { let mut u = t.clone(); u.push(v); u })).collect();
    }
    out
}

fn extension_road(m: i64, n: i64) -> (usize, usize, usize) { // symmetric 2-cocycles mod coboundaries
    let mu = m as usize;
    let cells: Vec<(usize, usize)> = (1..mu).flat_map(|a| (1..mu).map(move |b| (a, b))).collect();
    let mut cocycles = 0;
    for vals in tuples(n, cells.len()) {
        let mut f = vec![vec![0i64; mu]; mu];
        for (i, &(a, b)) in cells.iter().enumerate() { f[a][b] = vals[i]; }
        let ok = (0..mu).all(|a| (0..mu).all(|b| (0..mu).all(|c| f[a][b] == f[b][a]
            && (f[a][b] + f[(a + b) % mu][c] - f[b][c] - f[a][(b + c) % mu]).rem_euclid(n) == 0)));
        if ok { cocycles += 1; }
    }
    let mut bounds: HashSet<Vec<i64>> = HashSet::new();
    for rest in tuples(n, mu - 1) {
        let mut g = vec![0i64];
        g.extend(rest);
        bounds.insert(cells.iter().map(|&(a, b)| (g[a] + g[b] - g[(a + b) % mu]).rem_euclid(n)).collect());
    }
    (cocycles, bounds.len(), cocycles / bounds.len())
}

fn gcd(mut a: i64, mut b: i64) -> i64 { // Euclid, the textbook value of Ext^1(Z/m, Z/n)
    while b != 0 { (a, b) = (b, a % b) }
    a
}

fn main() {
    let ints: Vec<i64> = (-B..=B).collect();
    // the replacement: q is onto in each degree (degree 1 of Z/2 is 0), and a quasi-iso
    let (onto1, onto0) = (true, (0..2).all(|r| ints.iter().any(|x| x.rem_euclid(2) == r)));
    let h1: Vec<i64> = ints.iter().copied().filter(|x| 2 * x == 0).collect();
    let cone = ints.iter().filter(|&&x| -2 * x == 0).all(|&x| x == 0) // Cone(q): Z -> Z -> Z/2
        && ints.iter().filter(|&&x| x.rem_euclid(2) == 0).all(|&x| ints.iter().any(|y| -2 * y == x))
        && onto0; // exact in degrees 2, 1 and 0
    println!("cofibrant replacement QX: Z --x2--> Z in degrees 1 and 0; q reduces mod 2");
    println!("q onto in degree 1: {}; in degree 0: {}", yn(onto1), yn(onto0));
    println!("H_1(QX), integers x in -{}..{} with 2x = 0: {:?}", B, B, h1);
    println!("cone of q exact in degrees 2, 1 and 0, so q is a quasi-isomorphism: {}", yn(cone));
    // lifting: every map QX -> Z/2 lifts through q to a chain map QX -> QX
    let lifts: Vec<bool> = (0..2).map(|c| ints.iter().any(|a| ints.iter()
        .any(|b| 2 * a == 2 * b && b.rem_euclid(2) == c))).collect();
    println!("lifting: maps QX -> Z/2: {}; each lifts through q: {}", lifts.len(), yn(lifts.iter().all(|&l| l)));
    // Z/2 is not cofibrant: chain maps Z/2 -> QX send 1 to k with k + k = 0
    let back: Vec<i64> = ints.iter().copied().filter(|k| 2 * k == 0).collect();
    let id_lifts: Vec<i64> = back.iter().copied().filter(|k| k.rem_euclid(2) == 1).collect();
    println!("chain maps Z/2 -> QX: {}; lifts of the identity of Z/2 through q: {}", back.len(), id_lifts.len());
    let naive_maps: Vec<(i64, i64)> = hom(1, 2).iter() // degrees 1 and 0
        .flat_map(|&f1| hom(2, 1).into_iter().map(move |f0| (f1, f0))).collect();
    let f1s: Vec<i64> = naive_maps.iter().map(|p| p.0).collect();
    let naive_moves: Vec<i64> = hom(2, 2).iter().map(|h| 0 * h).collect(); // h_0 meets d = 0
    let naive = classes(&f1s, &naive_moves, 2);
    println!("chain maps Z/2 -> Z/2[1]: {}; up to homotopy: {}", naive_maps.len(), naive);
    println!("chain maps QX -> Z/2[1]: {}; up to homotopy: {}", hom(0, 2).len(), homotopy_road(2, 2));
    let (cz, bz, ez) = extension_road(2, 2);
    println!("extensions of Z/2 by Z/2: cocycles {}, coboundaries {}, classes {}", cz, bz, ez);
    println!("m n | homotopy classes | injective road | extensions | gcd");
    let mut rows: Vec<(usize, usize, usize, usize)> = Vec::new();
    for m in [2i64, 3, 4] {
        for n in [2i64, 3, 4] {
            let row = (homotopy_road(m, n), injective_road(m, n), extension_road(m, n).2, gcd(m, n) as usize);
            rows.push(row);
            println!("{} {} | {} | {} | {} | {}", m, n, row.0, row.1, row.2, row.3);
        }
    }
    // mistake 2: chain maps QX -> QX are (a, b) with 2a = 2b; homotopy moves both by 2h
    let ends: Vec<(i64, i64)> = ints.iter().flat_map(|&a| ints.iter().map(move |&b| (a, b)))
        .filter(|&(a, b)| 2 * a == 2 * b).collect();
    let mut reps: Vec<i64> = Vec::new(); // a ~ a' when a - a' = 2h for an integer h
    for &(a, _) in &ends {
        if !reps.iter().any(|r| ints.iter().any(|h| a - r == 2 * h)) { reps.push(a); }
    }
    let end_classes = reps.len();
    println!("mistake 1, source not replaced: {} class, against {}", naive, homotopy_road(2, 2));
    println!("mistake 2, homotopy forgotten: chain maps QX -> QX with entries in -{}..{}: {}; up to homotopy: {}",
             B, B, ends.len(), end_classes);
    println!("mistake 3, 0 -> Z/2 taken as a cofibration: lifts of the identity: {}", id_lifts.len());
    assert!(cone && h1 == vec![0] && lifts.iter().all(|&l| l)); // q: trivial fibration
    assert!(id_lifts.is_empty() && naive == 1 && naive_maps.len() == 1); // Z/2 is not cofibrant
    assert!(rows.iter().all(|r| r.0 == r.1 && r.1 == r.2 && r.2 == r.3)); // four roads agree
    assert!(homotopy_road(2, 2) == 2 && (cz, bz, ez) == (2, 1, 2));
    assert!(ends.len() as i64 == 2 * B + 1 && end_classes as i64 == gcd(2, 2));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
cofibrant replacement QX: Z --x2--> Z in degrees 1 and 0; q reduces mod 2
q onto in degree 1: yes; in degree 0: yes
H_1(QX), integers x in -5..5 with 2x = 0: [0]
cone of q exact in degrees 2, 1 and 0, so q is a quasi-isomorphism: yes
lifting: maps QX -> Z/2: 2; each lifts through q: yes
chain maps Z/2 -> QX: 1; lifts of the identity of Z/2 through q: 0
chain maps Z/2 -> Z/2[1]: 1; up to homotopy: 1
chain maps QX -> Z/2[1]: 2; up to homotopy: 2
extensions of Z/2 by Z/2: cocycles 2, coboundaries 1, classes 2
m n | homotopy classes | injective road | extensions | gcd
2 2 | 2 | 2 | 2 | 2
2 3 | 1 | 1 | 1 | 1
2 4 | 2 | 2 | 2 | 2
3 2 | 1 | 1 | 1 | 1
3 3 | 3 | 3 | 3 | 3
3 4 | 1 | 1 | 1 | 1
4 2 | 2 | 2 | 2 | 2
4 3 | 1 | 1 | 1 | 1
4 4 | 4 | 4 | 4 | 4
mistake 1, source not replaced: 1 class, against 2
mistake 2, homotopy forgotten: chain maps QX -> QX with entries in -5..5: 11; up to homotopy: 2
mistake 3, 0 -> Z/2 taken as a cofibration: lifts of the identity: 0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Quillen's theorem and the lifting test for cofibrations in any model category, and the gcd count for positive m and n.

- Take any model category, a cofibrant replacement $`QX`$ of X and a fibrant replacement $`RY`$ of Y. Then the arrows from X to Y in the homotopy category are the maps from $`QX`$ to $`RY`$, counted up to homotopy.
- In any model category, a map is a cofibration exactly when it lifts against every trivial fibration.
- Take positive whole numbers m and n, and move each element of $`\mathbb{Z}/n`$ by multiples of m. Then the classes number exactly $`\gcd(m, n)`$.
- Take a whole number k from −5 to 5 with k + k = 0. Then k = 0, so the one chain map from $`\mathbb{Z}/2`$ to $`QX`$ is 0.
- Take any h in $`\mathbb{Z}/2`$. Then 2h = 0, so no homotopy joins the 2 maps from $`QX`$ to $`\mathbb{Z}/2[1]`$.
- Take pairs (a, b) from −5 to 5 with 2a = 2b. Then there are 11, the chain maps from $`QX`$ to $`QX`$ in the search.
- The 9 gcd values in the code's table, for m and n from 2 to 4, are right.

The projective structure itself, the replacement q and the four roads agreeing are left to the Python and Rust checks.

```lean
-- Model categories: arrows of the homotopy category are maps from a cofibrant replacement of the source to a fibrant replacement of the target counted up to homotopy, cofibrations are exactly the maps that lift against every trivial fibration, and the count from Z/m to Z/n[1] is gcd(m, n).
import Mathlib.AlgebraicTopology.ModelCategory.FundamentalLemma
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Int.Interval
import Mathlib.Data.ZMod.QuotientGroup

open CategoryTheory HomotopicalAlgebra

/-- Quillen's theorem on the homotopy category. In a model category, let `q : QX ⟶ X` be a
weak equivalence from a cofibrant object `QX` (a cofibrant replacement of `X`) and
`r : Y ⟶ RY` a weak equivalence into a fibrant object `RY` (a fibrant replacement of `Y`).
Then the arrows from `X` to `Y` in the homotopy category (any localization `L` of the
category at its weak equivalences) are exactly the maps `QX ⟶ RY` counted up to homotopy
(homotopy through cylinder objects): sending the class of `f` to `q⁻¹ ≫ f ≫ r⁻¹` is a
bijection. -/
theorem homotopy_category_hom_equiv_homotopy_classes
    {C : Type*} [Category* C] [ModelCategory C] {H : Type*} [Category* H]
    (L : C ⥤ H) [L.IsLocalization (weakEquivalences C)]
    {X Y QX RY : C} (q : QX ⟶ X) (r : Y ⟶ RY) [WeakEquivalence q] [WeakEquivalence r]
    [IsCofibrant QX] [IsFibrant RY] :
    Function.Bijective (fun f : LeftHomotopyClass QX RY =>
      (Localization.isoOfHom L (weakEquivalences C) q (mem_weakEquivalences q)).inv ≫
        leftHomotopyClassToHom L f ≫
        (Localization.isoOfHom L (weakEquivalences C) r (mem_weakEquivalences r)).inv) := by
  have h := (bijective_leftHomotopyClassToHom L QX RY)
  exact (Iso.homCongr (Localization.isoOfHom L (weakEquivalences C) q (mem_weakEquivalences q))
    (Localization.isoOfHom L (weakEquivalences C) r (mem_weakEquivalences r)).symm).bijective.comp h

/-- The retract argument (Step 1): in a model category, a map is a cofibration exactly when
it has the lifting property against every trivial fibration (a map that is both a fibration
and a weak equivalence). -/
theorem cofibration_iff_lifts_against_trivial_fibrations
    {C : Type*} [Category* C] [ModelCategory C] {A B : C} (i : A ⟶ B) :
    Cofibration i ↔
      ∀ ⦃E Y : C⦄ (p : E ⟶ Y), Fibration p → WeakEquivalence p → HasLiftingProperty i p := by
  rw [cofibration_iff, ← MorphismProperty.llp_eq_of_wfs (cofibrations C) (trivialFibrations C)]
  constructor
  · intro h E Y p hp hw
    exact h p ((mem_trivialFibrations_iff p).2 ⟨hp, hw⟩)
  · intro h E Y p hp
    obtain ⟨hp, hw⟩ := (mem_trivialFibrations_iff p).1 hp
    exact h p hp hw

/-- The count of Step 5: a chain map from the cofibrant replacement `Z --×m--> Z` of `Z/m` to
`Z/n[1]` is fixed by the image `c` of `1` in degree 1, an element of `Z/n`, and a chain
homotopy moves `c` by a multiple of `m`. So the homotopy classes are `Z/n` modulo the
multiples of `m`, and there are `gcd(m, n)` of them. -/
theorem homotopy_classes_to_shift_card_eq_gcd (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    Nat.card (ZMod n ⧸ AddSubgroup.zmultiples (m : ZMod n)) = Nat.gcd m n := by
  have h := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup
    (AddSubgroup.zmultiples (m : ZMod n))
  rw [Nat.card_zmultiples, ZMod.addOrderOf_coe _ hn.ne', Nat.card_zmod] at h
  have hd : 0 < n / n.gcd m :=
    Nat.div_pos (Nat.le_of_dvd hn (Nat.gcd_dvd_left n m)) (Nat.gcd_pos_of_pos_left _ hn)
  have h2 : n = n.gcd m * (n / n.gcd m) := (Nat.mul_div_cancel' (Nat.gcd_dvd_left n m)).symm
  rw [Nat.gcd_comm m n]
  exact Nat.eq_of_mul_eq_mul_right hd (h.symm.trans h2)

-- Z/2 is not cofibrant: a chain map Z/2 → QX sends 1 to some k with k + k = 0
-- (searched over -5..5), so only k = 0, and the identity of Z/2 has no lift through q.
example : (Finset.Icc (-5 : ℤ) 5).filter (fun k => k + k = 0) = {0} := by decide

-- Homotopy out of QX into Z/2[1] moves f₁(1) by h₀(2) = 2 h₀(1), which is 0 in Z/2:
-- the 2 chain maps stay 2 classes.
example : ∀ h : ZMod 2, 2 * h = 0 := by decide

-- Chain maps QX → QX with entries in -5..5 are pairs (a, b) with 2a = 2b: 11 of them.
example : ((Finset.Icc (-5 : ℤ) 5 ×ˢ Finset.Icc (-5 : ℤ) 5).filter
    (fun p => 2 * p.1 = 2 * p.2)).card = 11 := by decide

-- The table of arrows from Z/m to Z/n[1], m and n from 2 to 4, read as gcd(m, n).
example : Nat.gcd 2 2 = 2 ∧ Nat.gcd 2 3 = 1 ∧ Nat.gcd 2 4 = 2 ∧
    Nat.gcd 3 2 = 1 ∧ Nat.gcd 3 3 = 3 ∧ Nat.gcd 3 4 = 1 ∧
    Nat.gcd 4 2 = 2 ∧ Nat.gcd 4 3 = 1 ∧ Nat.gcd 4 4 = 4 := by decide

#print axioms homotopy_category_hom_equiv_homotopy_classes
#print axioms cofibration_iff_lifts_against_trivial_fibrations
#print axioms homotopy_classes_to_shift_card_eq_gcd
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'homotopy_category_hom_equiv_homotopy_classes' depends on axioms: [propext, Classical.choice, Quot.sound]
'cofibration_iff_lifts_against_trivial_fibrations' depends on axioms: [propext, Classical.choice, Quot.sound]
'homotopy_classes_to_shift_card_eq_gcd' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many arrows from $`\mathbb{Z}/3`$ to $`\mathbb{Z}/2[1]`$? Read row `3 2` of the table: 1. Times 3 moves $`f_1(1)`$ by 3t, which reaches both elements of $`\mathbb{Z}/2`$, so every map is homotopic to 0.
> - Guess first: $`\mathbb{Z}/4`$ to $`\mathbb{Z}/4[1]`$? Row `4 4`: 4 classes. Times 4 is 0 on $`\mathbb{Z}/4`$, so no homotopy identifies anything.
> - Guess first: widen the search by setting `B = 50`. The count of chain maps $`QX \to QX`$ grows, one per integer, and the classes stay 2.
> - Guess first: drop the factor m from the homotopy moves in `homotopy_road`, so that $`h_0(1) = t`$ moves $`f_1(1)`$ by t. Every row collapses to 1 class and the four-roads assert fails.

---

## The usual mistake

> [!warning]
> **Computing arrows of the homotopy category with the original objects.** Chain maps from $`\mathbb{Z}/2`$ to $`\mathbb{Z}/2[1]`$ are only 0, so the count is 1. The right count is 2. Inverting weak equivalences adds arrows, and they become visible as maps only after the source is replaced by a cofibrant object.
>
> - **Forgetting homotopy.** Chain maps $`QX \to QX`$ number 11 in the search range and infinitely many in all. Up to homotopy they are 2.
> - **Calling every one-to-one map a cofibration.** In simplicial sets that is right. In $`\mathrm{Ch}_{\ge 0}`$ it breaks lifting: the identity of $`\mathbb{Z}/2`$ gets 0 lifts through q.
> - **Thinking the model structure is the answer.** The projective structure on $`\mathrm{Ch}_{\ge 0}`$ and the injective structure on complexes bounded below differ, yet both give 2 arrows here, because both homotopy categories sit inside the derived category. The homotopy category is the object of study; a model structure is a way to compute in it.

---

## Where you meet it in real life

- **Derived functors in algebra and geometry.** A total derived functor, such as the derived tensor product, is a functor applied after cofibrant replacement. Hovey's book in Sources builds them this way.
- **Rational homotopy theory.** Quillen used model categories to show that simply connected spaces (every loop shrinks to a point), compared up to rational equivalence (maps that match homotopy groups once fractions are allowed, so all torsion is ignored), have the same homotopy theory as reduced differential graded Lie algebras over $`\mathbb{Q}`$ (Lie algebras that are also complexes, starting in degree 1): an algebraic model of the spaces.
- **Homotopy type theory.** Proof assistants built on univalent foundations, a logic where equal types can be swapped everywhere, take their meaning in simplicial sets, where types are Kan complexes: the fibrant objects of Quillen's structure.
- **Motivic homotopy theory.** Model structures on simplicial presheaves on a site, the [Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md) of this shelf with homotopy added, carry the homotopy theory of algebraic varieties.
- **Formal libraries.** Mathlib, a library of machine-checked proofs, defines model categories, proves Quillen's theorem as its fundamental lemma, and builds the injective structure of Step 6. As of 2026-11-30 the projective structure on chain complexes is not there.

> **Say it back**
> A model category marks three kinds of maps: weak equivalences to invert, fibrations and cofibrations. Lifting and factorising tie them together, and any two fix the third. Every object then has a cofibrant replacement, and arrows in the homotopy category are maps from the replaced source to the replaced target, counted up to homotopy. For chain complexes in degrees 0 and up, the parity bit $`\mathbb{Z}/2`$ is replaced by $`\mathbb{Z} \xrightarrow{\times 2} \mathbb{Z}`$. Then the arrows to $`\mathbb{Z}/2[1]`$ number 2, which is $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2)`$, the derived category's answer.

---

## What this builds on

- [Kan complexes](08-kan-complexes-and-geometric-realisation.md): the fibrant simplicial sets, which are the fibrant objects of Quillen's structure on simplicial sets.
- [Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md): the matching of arrows that relates two model categories and their homotopy categories.
- [Derived categories](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md): quasi-isomorphisms inverted by roofs, and Hom there as Ext; this card recovers it as a homotopy category.
- [Complexes in an abelian category](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/05-complexes-chain-homotopy-and-mapping-cones.md): chain maps, chain homotopy, the cone test and the long exact sequence used in Steps 2 to 4.
- [Projective, injective and flat](../../22-Algebraic%20geometry/07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): the lifting property of projectives, which is rule 4 in each degree.
- [Cofibrations](../../17-Topology/04-Homotopy/11-cofibrations-mapping-cylinders-and-mapping-cones.md): the homotopy extension property and mapping cylinders, the topological source of the word and of the cylinder object.

## Where this goes next

- [Homotopy pushouts](10-homotopy-colimits-and-quillen-adjunctions.md): Quillen adjunctions, adjoint functors that keep cofibrations and fibrations, and the colimits that respect weak equivalences.
- [Quasi-categories](11-quasi-categories.md): infinity-categories built from simplicial sets, which keep the homotopies that Ho forgets.

This card leaves open what the homotopy category loses: it keeps maps up to homotopy, but not the homotopies themselves, nor homotopy pushouts.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Quillen, D. G. *Homotopical Algebra*. Lecture Notes in Mathematics 43, Springer, 1967. [doi:10.1007/BFb0097438](https://doi.org/10.1007/BFb0097438). Chapter I: the original axioms, the homotopy category and the structures on complexes; Chapter II: the structures on spaces and simplicial sets.
- Dwyer, W. G. and Spalinski, J. "Homotopy theories and model categories." In *Handbook of Algebraic Topology*, Elsevier, 1995, pages 73–126. [doi:10.1016/B978-044481779-2/50003-1](https://doi.org/10.1016/B978-044481779-2/50003-1). The five rules as stated here, the retract argument, Quillen's theorem on Ho, and the projective structure on chain complexes in degrees 0 and up, proved in full.
- Hovey, M. *Model Categories*. Mathematical Surveys and Monographs 63, American Mathematical Society, 1999. [doi:10.1090/surv/063](https://doi.org/10.1090/surv/063). Chapters 1 and 2: functorial factorisations, derived functors, and the structures on chain complexes and spaces.
