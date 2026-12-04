# Auslander-Reiten theory: almost split sequences 0 -> tau M -> E -> M -> 0 exist over a finite-dimensional algebra and record its irreducible maps in a quiver of indecomposables, which for A_3 can be built by knitting

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → Auslander-Reiten theory

---

## General Overview

Take the quiver $`1 \to 2 \to 3`$: three dots and two arrows. A representation puts a vector space over the rationals $`\mathbb{Q}`$ at each dot and a linear map on each arrow ([Quivers and path algebras](01-quivers-and-path-algebras.md)). Up to change of basis there are exactly six indecomposable ones, named by their dimension vectors (the dimension at dot 1, then 2, then 3): `001`, `011`, `111`, `010`, `110` and `100`. In each one, every dot carries 0 or $`\mathbb{Q}`$, and every arrow between two copies of $`\mathbb{Q}`$ carries the identity ([Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md)).

The question is how they map to one another: which maps are basic steps, and which modules glue into larger ones? Auslander–Reiten theory answers both with one picture. Each indecomposable module that is not projective (not a summand of a free module) is the right end of one special short exact sequence, an **almost split sequence**. On $`1 \to 2 \to 3`$ there are three:

- $`0 \to`$ `001` $`\to`$ `011` $`\to`$ `010` $`\to 0`$
- $`0 \to`$ `011` $`\to`$ `111` $`\oplus`$ `010` $`\to`$ `110` $`\to 0`$
- $`0 \to`$ `010` $`\to`$ `110` $`\to`$ `100` $`\to 0`$

The left end is called $`\tau`$ of the right end, the **Auslander–Reiten translate**. The middle terms list the basic maps. Dimensions add along each sequence: `001` + `010` = `011`. That one fact lets the whole picture be built from the three projective modules alone, by a bookkeeping procedure called **knitting**.

**Over a finite-dimensional algebra every indecomposable non-projective module N ends exactly one almost split sequence 0 → τN → E → N → 0, with τ = D Tr; its middle term lists the irreducible maps into N, so the indecomposables and these maps form a quiver, and for a Dynkin quiver that quiver is knitted from the projectives by adding dimension vectors.**

**What kind of fact this is:** definitions (irreducible map, almost split sequence, τ, the quiver) and theorems. Uniqueness, the mesh rule and the Hom-counting rule are proved on this card. Existence and the Auslander–Reiten formula are proved for hereditary algebras (submodules of projectives are projective, as for any path algebra) and stated in general with sources. The checks compute every claim on $`A_3`$ and $`D_4`$ exactly.

### The picture: the Auslander–Reiten quiver of 1 → 2 → 3

```mermaid
flowchart LR
    P3["001 = P3"] --> P2["011 = P2"]
    P2 --> P1["111 = P1 = I3"]
    P2 --> S2["010"]
    P1 --> I2["110 = I2"]
    S2 --> I2
    I2 --> I1["100 = I1"]
    P3 -.->|"τ⁻¹"| S2
    P2 -.->|"τ⁻¹"| I2
    S2 -.->|"τ⁻¹"| I1
```

Solid arrows are the irreducible maps. A dotted arrow joins $`\tau N`$ to N and closes a **mesh**: one almost split sequence, with its middle terms between its ends.

---

## The formula

Carried over, each in one line:

- $`k = \mathbb{Q}`$ is the field. $`A`$ is the **path algebra** of the quiver $`Q`$, here $`1 \to 2 \to 3`$: the 6-dimensional algebra of triangular 3 by 3 matrices ([Quivers and path algebras](01-quivers-and-path-algebras.md)). Modules are its finite-dimensional modules, the same as representations.
- $`P_i`$, $`I_i`$, $`S_i`$ are the indecomposable projective, injective and simple modules at vertex i. $`P_i`$ has a basis of the paths that start at i ($`P_1 =`$ `111`), $`I_i`$ of the paths that end at i ($`I_1 =`$ `100`).
- A module is **indecomposable** when it is no direct sum of two nonzero modules. Splittings into indecomposables are unique, and each indecomposable has a local endomorphism ring: its non-invertible maps form an ideal ([Local rings and Krull-Schmidt](../12-Noncommutative%20Rings/09-noncommutative-local-rings-and-krull-schmidt.md)).
- $`\mathrm{Ext}^1_A(M, N)`$ lists the ways to glue N under M ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md)).
- $`D = \mathrm{Hom}_k(-, k)`$ sends a space to its dual space of linear readings and reverses every map ([Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md)).

New here, in words first. For indecomposable X and Y, the **radical** $`\mathrm{rad}(X, Y)`$ is the set of maps $`X \to Y`$ that are not isomorphisms. $`\mathrm{rad}^2(X, Y)`$ is the set of sums of composites $`X \to Z \to Y`$ of two radical maps. A map is **irreducible** when it lies in the first set and not the second: it is a basic step that is no composite of shorter ones.

A non-split short exact sequence of modules, with L and N indecomposable,

```math
0 \to L \xrightarrow{\ f\ } E \xrightarrow{\ g\ } N \to 0
```

is **almost split** when every map $`V \to N`$ that is not a split epimorphism (a map with a right inverse) factors through g. **Read it aloud:** E is the smallest step back from N; every map into N that does not simply project onto it passes through E.

The **transpose** is built from a minimal projective presentation $`P_1 \xrightarrow{p} P_0 \to M \to 0`$ (here $`P_0`$, $`P_1`$ are projective modules, not the $`P_i`$ at vertices). Apply $`(-)^{*} = \mathrm{Hom}_A(-, A)`$, which turns left modules into right modules and reverses maps:

```math
\mathrm{Tr}\, M = \mathrm{coker}\big(P_0^{*} \xrightarrow{\ p^{*}\ } P_1^{*}\big), \qquad \tau M = D\,\mathrm{Tr}\, M, \qquad \tau^{-1} N = \mathrm{Tr}\, D N
```

**Read it aloud:** present M by projectives, dualise twice, and the result is the translate of M.

**The existence theorem** (Auslander and Reiten, 1975). Let A be a finite-dimensional algebra over a field. For every indecomposable non-projective module N there is an almost split sequence

```math
0 \to \tau N \to E \to N \to 0
```

and it is unique up to isomorphism. Dually, every indecomposable non-injective L starts one, ending at $`\tau^{-1} L`$. So $`\tau`$ matches the indecomposable non-projectives with the indecomposable non-injectives.

The **Auslander–Reiten quiver** has a dot for each indecomposable and an arrow $`X \to Y`$ for each irreducible map, here counted by $`\dim \mathrm{rad}(X, Y)/\mathrm{rad}^2(X, Y)`$. The arrows into N are the summands of E, and so are the arrows out of $`\tau N`$. Dimension vectors, written $`\underline{\dim}`$, add along any short exact sequence, so each mesh obeys the **mesh rule**:

```math
\underline{\dim}\, \tau^{-1} X = \sum_{\text{arrows } X \to Y} \underline{\dim}\, Y \; - \; \underline{\dim}\, X
```

**Read it aloud:** the module one step to the right of X has the dimensions of X's successors added up, minus X's own. In the example, $`\tau^{-1}(\mathtt{011}) =`$ `111` + `010` − `011` = `110`.

**The Auslander–Reiten formula.** For modules M and N,

```math
\mathrm{Ext}^1_A(M, N) \cong D\,\overline{\mathrm{Hom}}_A(N, \tau M)
```

where $`\overline{\mathrm{Hom}}`$ is maps modulo those that factor through an injective module. For a hereditary algebra no map into $`\tau M`$ factors that way, so the bar drops. **Read it aloud:** the ways to glue N under M match, dually, the maps from N to the translate of M. In the example, $`\mathrm{Ext}^1(\mathtt{100}, \mathtt{011})`$ has dimension $`\dim \mathrm{Hom}(\mathtt{011}, \mathtt{010}) = 1`$, since $`\tau(\mathtt{100}) =`$ `010`.

**The Hom-counting rule.** Maps out of a fixed indecomposable X can also be read off the picture:

```math
\dim \mathrm{Hom}(X, Y) = \sum_{\text{arrows } Z \to Y} \dim \mathrm{Hom}(X, Z) \; - \; \dim \mathrm{Hom}(X, \tau Y) \; + \; [X \cong Y]
```

with $`\tau Y`$ taken as 0 when Y is projective, and $`[X \cong Y]`$ equal to 1 when X and Y are isomorphic and 0 otherwise. The region where it is nonzero is called the **hammock** of X.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`Q`$, $`A`$ | the field; the quiver; its path algebra | $`\mathbb{Q}`$; $`1 \to 2 \to 3`$; dimension 6 | more vertices, more modules to knit |
| `d1d2d3`, $`\underline{\dim}`$ | a dimension vector, at vertices 1, 2, 3 | `011` | — |
| $`P_i`$, $`I_i`$, $`S_i`$ | projective, injective, simple at vertex i | $`P_2 =`$ `011`, $`I_2 =`$ `110`, $`S_2 =`$ `010` | — |
| $`L`$, $`E`$, $`N`$; $`f`$, $`g`$; $`M`$, $`X`$, $`Y`$, $`Z`$ | left end, middle and right end of a sequence; its two maps; other modules | `011`, `111` $`\oplus`$ `010`, `110` | more arrows into N, more summands in E |
| $`\mathrm{rad}`$, $`\mathrm{rad}^2`$ | non-isomorphisms; sums of composites of two | `001` $`\to`$ `111` is in $`\mathrm{rad}^2`$ | — |
| $`\tau`$, $`\tau^{-1}`$ | the translate and its inverse | $`\tau(\mathtt{010}) =`$ `001` | each step moves one mesh along |
| $`\mathrm{Tr}`$, $`(-)^{*}`$ | the transpose; $`\mathrm{Hom}_A(-, A)`$ | $`\mathrm{Tr}`$ of `010` from $`P_3 \to P_2`$ | — |
| $`D`$, $`\nu`$ | the dual space; Nakayama functor $`D\,\mathrm{Hom}_A(-, A)`$ | $`\nu P_3 = I_3 =`$ `111` | — |
| $`\mathrm{Hom}`$, $`\overline{\mathrm{Hom}}`$ | maps; maps modulo those through an injective | $`\dim \mathrm{Hom}(\mathtt{011}, \mathtt{110}) = 1`$ | — |
| $`\mathrm{Ext}^1`$ | gluings | $`\mathrm{Ext}^1(\mathtt{010}, \mathtt{001}) = 1`$ | — |
| $`[X \cong Y]`$ | 1 if X and Y are isomorphic, else 0 | 1 on the diagonal | — |
| $`q(x)`$ | Tits form $`\sum x_i^2 - \sum_{a \to b} x_a x_b`$ | $`q(1, 1, 0) = 1`$ | $`q = 1`$ picks out the positive roots |

### When it holds

- **A finite-dimensional algebra over a field.** The duality D needs finite dimension. It also holds for Artin algebras (finite over a commutative artinian ring). Beyond them, almost split sequences exist only in special settings, such as Cohen–Macaulay modules over an isolated singularity (Auslander, 1986).
- **N indecomposable and not projective.** A sequence that ends in a projective module splits, so $`P_3 =`$ `001` ends no almost split sequence. Dually, an injective starts none: the mesh rule at `111` gives $`(0, 0, -1)`$, which is no module.
- **Hereditary, for knitting from the projectives.** Knitting needs the arrows into each projective $`P_i`$: they come from the indecomposable summands of its radical. Over a path algebra those are projective, $`\mathrm{rad}\, P_1 = P_2`$, so they are known at the start. With relations the radical can be any module.
- **A Dynkin quiver, for knitting to stop.** On $`A_3`$ and $`D_4`$ the knitting reaches every injective and stops. On the Kronecker quiver (two arrows $`1 \rightrightarrows 2`$) it runs for ever: `01`, `12`, `23`, `34`, … ([The Kronecker quiver](04-kronecker-quiver-and-tame-representation-type.md)).
- **Each indecomposable has endomorphism ring k.** Over $`\mathbb{Q}`$ this holds for every quiver module on this card, so each irreducible map is one arrow. Otherwise arrows carry a pair of multiplicities.

---

## Why it works

### Step 0: one sequence holds every basic step into N

By Krull–Schmidt, every map is a matrix of maps between indecomposables. With finitely many indecomposables, as on $`A_3`$ and $`D_4`$, every non-isomorphism among those is a sum of composites of basic steps (Auslander). Not otherwise: on the Kronecker quiver the inclusion `01` $`\to`$ `11` (both arrows the identity) is no such sum, as paths of irreducible maps from `01` reach only `12`, `23`, `34`, … The almost split sequence collects every basic step into N in its middle term E. Dimension vectors add along it: $`\underline{\dim}\, \tau N + \underline{\dim}\, N = \underline{\dim}\, E`$. Knitting uses nothing else.

### Step 1: irreducible maps on 1 → 2 → 3

The inclusion `001` $`\to`$ `011` is irreducible: it is the left map of the almost split sequence that starts at `001` (next paragraph). Having no module strictly between is not enough: the Kronecker inclusion of Step 0 has none, yet is not irreducible. The inclusion `001` $`\to`$ `111` is not irreducible either: it is the composite `001` $`\to`$ `011` $`\to`$ `111`, so it lies in $`\mathrm{rad}^2`$.

In an almost split sequence $`0 \to L \to E \to N \to 0`$ with $`E = \bigoplus E_i`$, each component $`E_i \to N`$ is irreducible, and every irreducible map into N is one of them (Auslander, Reiten and Smalø, V.5.3). The same holds for the maps $`L \to E_i`$. So the arrows into N and the arrows out of $`\tau N`$ end and start at the same dots.

### Step 2: an almost split sequence is unique

Two almost split sequences ending in N are isomorphic. Each one's map onto N factors through the other's, since neither map is a split epimorphism. Composing gives an endomorphism of the first sequence that fixes N, and a local endomorphism ring forces it to be an isomorphism.

<details>
<summary>Detailed proof: uniqueness</summary>

Let $`0 \to L \xrightarrow{f} E \xrightarrow{g} N \to 0`$ and $`0 \to L' \xrightarrow{f'} E' \xrightarrow{g'} N \to 0`$ be almost split. Since $`g'`$ is not a split epimorphism, $`g' = g h`$ for some $`h\colon E' \to E`$. Likewise $`g = g' h'`$. Then $`\varphi = h h'\colon E \to E`$ has $`g \varphi = g`$, so $`\varphi`$ sends $`f(L)`$ into $`f(L)`$ and restricts to some $`u \in \mathrm{End}(L)`$ with $`\varphi f = f u`$.

Suppose u is not invertible. $`\mathrm{End}(L)`$ is local and L has finite length, so u is nilpotent (Fitting's lemma): $`u^m = 0`$. Then $`\varphi^m f = f u^m = 0`$, so $`\varphi^m`$ kills $`f(L)`$ and factors through g:

$`\displaystyle \varphi^m = s\, g \quad \text{for some } s\colon N \to E.`$

Now $`g s g = g \varphi^m = g`$, and g is onto, so $`g s = 1_N`$. The sequence splits, which is false. So u is invertible, and $`\varphi`$ is an isomorphism by the five lemma (a map of exact sequences that is an isomorphism at both ends is one in the middle). The same holds for $`h' h`$, so h is an isomorphism of sequences.

</details>

### Step 3: τ by hand on 010

The simple module $`S_2 =`$ `010` is $`P_2 =`$ `011` with its bottom `001` = $`P_3`$ cut off. So its minimal projective presentation is $`0 \to P_3 \to P_2 \to S_2 \to 0`$, and $`\underline{\dim}\, S_2 = P_2 - P_3`$.

Now apply D to the definition of Tr. D turns a cokernel into a kernel, and $`D(P^{*}) = \nu P`$, where the **Nakayama functor** $`\nu = D\,\mathrm{Hom}_A(-, A)`$ sends $`P_i`$ to $`I_i`$. So for any algebra

```math
0 \to \tau M \to \nu P_1 \xrightarrow{\ \nu p\ } \nu P_0 \to \nu M \to 0
```

is exact. **Read it aloud:** the translate of M is the kernel of the presentation map after the projectives are swapped for injectives.

For $`S_2`$: $`\nu P_3 = I_3 =`$ `111` and $`\nu P_2 = I_2 =`$ `110`. The map `111` $`\to`$ `110` is onto, with kernel `001`. So $`\tau(\mathtt{010}) =`$ `001`, as the picture says. The check prints this as $`-I_2 + I_3 =`$ `001`.

Over a hereditary algebra, $`\nu M = D\,\mathrm{Hom}(M, A) = 0`$ for an indecomposable non-projective M: the image of a map $`M \to A`$ would be a projective summand of M. So $`\underline{\dim}\, \tau M = \underline{\dim}\, \nu P_1 - \underline{\dim}\, \nu P_0`$. This is the Coxeter functor of Bernstein, Gelfand and Ponomarev, written without a choice of sink ([Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md)). The checks compute τ this way for every non-projective of $`A_3`$ and $`D_4`$, as an independent road against knitting.

### Step 4: the Auslander–Reiten formula, for a hereditary algebra

Take $`0 \to P_1 \to P_0 \to M \to 0`$, a projective resolution of length 1. Apply $`\mathrm{Hom}(-, N)`$. Since $`\mathrm{Ext}^1`$ vanishes on projectives,

```math
\mathrm{Ext}^1(M, N) = \mathrm{coker}\big(\mathrm{Hom}(P_0, N) \to \mathrm{Hom}(P_1, N)\big)
```

For a projective P there is a natural isomorphism $`\mathrm{Hom}(P, N) \cong D\,\mathrm{Hom}(N, \nu P)`$: at $`P = P_i`$ both sides have dimension $`\dim N_i`$. Substitute it. D turns the cokernel into a kernel, and $`\mathrm{Hom}(N, -)`$ keeps kernels:

```math
\mathrm{Ext}^1(M, N) \cong D \ker\big(\mathrm{Hom}(N, \nu P_1) \to \mathrm{Hom}(N, \nu P_0)\big) = D\,\mathrm{Hom}(N, \tau M)
```

The last step is Step 3's exact sequence. For a general algebra the sequence $`\nu P_1 \to \nu P_0`$ need not be onto, and the same argument leaves $`\overline{\mathrm{Hom}}`$ (Auslander, Reiten and Smalø, IV.4.6).

### Step 5: existence, from the formula

Put $`M = N`$ and replace N by $`\tau N`$: $`\mathrm{Ext}^1(N, \tau N) \cong D\,\mathrm{End}(\tau N)`$. Pick a linear reading $`\xi`$ of $`\mathrm{End}(\tau N)`$ that is 0 on the non-invertible maps and 1 on the identity. It exists because those maps form an ideal of codimension 1: $`\mathrm{End}(\tau N)`$ is local with residue field k. Its sequence $`\eta`$ is the almost split one.

<details>
<summary>Detailed proof: the chosen gluing is almost split</summary>

Let $`w\colon \tau N \to W`$ be a map that is not a split monomorphism (a map with a left inverse). Pushing $`\eta`$ out along w gives a class $`w_{*}\eta`$ in $`\mathrm{Ext}^1(N, W)`$. The isomorphism of Step 4 is natural in its second variable, so $`w_{*}\eta`$ corresponds to the reading

$`\displaystyle h \longmapsto \xi(h \circ w), \qquad h\colon W \to \tau N.`$

If $`h \circ w`$ were invertible, w would have a left inverse. So $`h \circ w`$ is never invertible, $`\xi`$ kills it, and $`w_{*}\eta = 0`$. A zero pushout means w extends through $`\tau N \to E`$.

So every map out of $`\tau N`$ that is not a split monomorphism factors through E, and $`\eta`$ is non-split because $`\xi \ne 0`$. With $`\tau N`$ and N indecomposable this one-sided property is equivalent to being almost split (Auslander, Reiten and Smalø, V.1.14). For a hereditary algebra $`\tau`$ sends indecomposables to indecomposables because it is the Coxeter functor; in general Tr is a duality once maps through projectives are ignored, and D is a duality, so $`\tau N`$ is indecomposable.

</details>

### Step 6: the mesh rule, and knitting 1 → 2 → 3

Start with the projectives and the arrows between them. For a path algebra, $`\mathrm{rad}\, P_i`$ is the sum of $`P_j`$ over the arrows $`i \to j`$, and the inclusions are the irreducible maps into $`P_i`$. So $`P_3 \to P_2 \to P_1`$, that is `001` $`\to`$ `011` $`\to`$ `111`.

Then repeat one move. When every arrow out of a module X is known, X's successors form the middle term of the sequence that starts at X, so the mesh rule gives $`\tau^{-1} X`$. Each arrow $`X \to Y`$ then gives an arrow $`Y \to \tau^{-1} X`$.

| X | arrows out of X | mesh rule | $`\tau^{-1} X`$ |
| --- | --- | --- | --- |
| `001` | `011` | `011` − `001` | `010` |
| `011` | `111`, `010` | `111` + `010` − `011` | `110` |
| `010` | `110` | `110` − `010` | `100` |
| `111` | `110` | `110` − `111` | $`(0, 0, -1)`$: stop |
| `110` | `100` | `100` − `110` | $`(0, -1, 0)`$: stop |
| `100` | none | 0 − `100` | $`(-1, 0, 0)`$: stop |

A negative entry means no sequence starts at X: X is injective. The three stops, `111`, `110` and `100`, are exactly $`I_3`$, $`I_2`$, $`I_1`$, read off the columns of the path matrix. Knitting found six modules in three $`\tau`$-orbits: `001`, `010`, `100`; then `011`, `110`; then `111`. Six is also the number of positive roots (Gabriel's theorem): the nonzero vectors x of non-negative integers with Tits form $`q(x) = 1`$.

### Step 7: reading Hom and Ext off the picture

Apply $`\mathrm{Hom}(X, -)`$ to the almost split sequence ending at Y. The sequence $`0 \to \mathrm{Hom}(X, \tau Y) \to \mathrm{Hom}(X, E) \to \mathrm{Hom}(X, Y)`$ is exact. The last map reaches every map $`X \to Y`$ except the isomorphisms, by the almost split property. Those add one dimension when $`X \cong Y`$. That is the Hom-counting rule. When Y is projective, no sequence ends at Y, but every radical map into Y lands in its radical, the sum of its predecessors, so the same count holds with $`\tau Y = 0`$.

Run it with $`X =`$ `011`, along the knitting order:

- `011`: 1, the identity.
- `111`: Hom into its predecessor `011` is 1, and `111` is projective: 1.
- `010`: 1 from `011`, minus Hom into $`\tau(\mathtt{010}) =`$ `001`, which is 0: 1.
- `110`: 1 + 1 from `111` and `010`, minus 1 from $`\tau(\mathtt{110}) =`$ `011`: 1.
- `100`: 1 from `110`, minus 1 from $`\tau(\mathtt{100}) =`$ `010`: 0.

So `011` maps to exactly four modules, the row printed by the checks. The checks compute all 36 Hom dimensions this way and again from the representations themselves, by the rank of one linear map. All 36 agree.

The Auslander–Reiten formula then gives gluings from the same table. $`\mathrm{Ext}^1(\mathtt{110}, \mathtt{001}) = \dim \mathrm{Hom}(\mathtt{001}, \mathtt{011}) = 1`$: the gluing is $`0 \to`$ `001` $`\to`$ `111` $`\to`$ `110` $`\to 0`$. Five pairs have a nonzero $`\mathrm{Ext}^1`$, and all 36 pairs match the formula.

### Step 8: D_4, Auslander's theorem and Brauer–Thrall

The star $`D_4`$ has arms 1, 2, 3, each with an arrow into the centre 4. Its projectives are `1001`, `0101`, `0011` and `0001`. Knitting gives four $`\tau`$-orbits of three modules each:

| Orbit of | $`\tau^0`$ | $`\tau^{-1}`$ | $`\tau^{-2}`$ |
| --- | --- | --- | --- |
| $`P_1`$ | `1001` | `0111` | `1000` |
| $`P_2`$ | `0101` | `1011` | `0100` |
| $`P_3`$ | `0011` | `1101` | `0010` |
| $`P_4`$ | `0001` | `1112` | `1111` |

The mesh at the centre is $`\tau^{-1}(\mathtt{0001}) =`$ `1001` + `0101` + `0011` − `0001` = `1112`, the one module with a 2-dimensional space. The 12 modules are the 12 positive roots of $`D_4`$, and the D Tr road agrees on all 8 meshes.

Here the knitting closed up into a finite picture holding every indecomposable. **Auslander's theorem** (1974): if A is connected and its Auslander–Reiten quiver has a component in which the lengths of the modules are bounded, that component is the whole quiver, and A has only finitely many indecomposables. On the Kronecker quiver the knitted component grows without bound, as the dimension vectors `12`, `23`, `34`, … show.

The **Brauer–Thrall conjectures** started the subject. The first says that bounded lengths of indecomposables force finitely many of them: Roiter proved it in 1968, and Auslander reproved it with this theory in 1974. The second says that infinitely many indecomposables, over an infinite field, means infinitely many dimensions that each hold infinitely many; it is proved over algebraically closed fields (Nazarova and Roiter; Bautista, 1985).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| projectives | paths starting at 1, 2, 3 | `111`, `011`, `001` |
| mesh at `001` | `011` − `001` | `010` |
| mesh at `011` | `111` + `010` − `011` | `110` |
| mesh at `010` | `110` − `010` | `100` |
| test at `111` | `110` − `111` | $`(0, 0, -1)`$, injective |
| τ of `010` by D Tr | `010` = $`P_2 - P_3`$, kernel of `111` $`\to`$ `110` | `001` |
| $`\dim \mathrm{Hom}(\mathtt{011}, \mathtt{110})`$ | 1 + 1 − 1 | 1 |
| $`\dim \mathrm{Ext}^1(\mathtt{100}, \mathtt{011})`$ | $`\dim \mathrm{Hom}(\mathtt{011}, \tau(\mathtt{100}))`$ = Hom into `010` | 1 |
| count | three orbits of sizes 3, 2, 1 | **6 indecomposables, 3 almost split sequences** |

**The six indecomposables of $`1 \to 2 \to 3`$ are knitted from the three projectives by three meshes, and the picture then gives every Hom and every gluing.** The gluing found in the last two rows is $`0 \to`$ `011` $`\to`$ `111` $`\to`$ `100` $`\to 0`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Knit past an injective | $`\tau^{-1}(\mathtt{111}) = (0, 0, -1)`$ | injectives start no almost split sequence |
| Drop `010` from the middle at `011` | $`\tau^{-1}(\mathtt{011}) =`$ `100`; 5 modules, `010` taken as injective | the middle term must hold every arrow out of X |
| Use $`\mathrm{Hom}(\tau M, N)`$ in the formula | 8 of 36 pairs wrong | the formula maps N into $`\tau M`$, not out of it |
| Knit the Kronecker quiver | `12`, `01`, `23`, `34`, … `89`, no injective found | not Dynkin: the component is infinite |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported, and every number is an exact integer. Four independent roads meet:

1. **Knitting**: the mesh rule from the projectives, stopping at non-positive vectors.
2. **D Tr**: $`\underline{\dim}\, \nu P_1 - \underline{\dim}\, \nu P_0`$ from path counts alone, for every mesh.
3. **Roots**: a brute-force count of the vectors with $`q(x) = 1`$.
4. **Real representations of $`A_3`$**: Hom and $`\mathrm{Ext}^1`$ as the kernel and cokernel of Ringel's map ([Quivers and path algebras](01-quivers-and-path-algebras.md)), its rank found by exact row reduction, checked against the Hom-counting rule and the Auslander–Reiten formula on all 36 pairs.

### Python

```python
# Auslander-Reiten theory -- the check behind the card.  Nothing is imported.  Field Q.
# Quivers have vertices 0..n-1 (printed 1..n) and arrows a -> b with a < b.  Roads:
# (1) knit the AR quiver from the projectives by the mesh rule; (2) tau = D Tr on dimension
# vectors, from a projective presentation and the Nakayama functor; (3) positive roots by
# brute force; (4) Hom and Ext^1 of real A_3 representations by exact rank (Ringel's sequence),
# against Hom read off the picture (hammocks) and the AR formula Ext^1(M, N) = D Hom(N, tau M).
def paths(n, arrows):                      # row i = dimension vector of the projective P_i
    N = [[int(i == j) for j in range(n)] for i in range(n)]
    for i in reversed(range(n)):
        for a, b in arrows:
            if a == i:
                N[i] = [x + y for x, y in zip(N[i], N[b])]
    return N
def show(v): return "".join(map(str, v)) if min(v) >= 0 and max(v) < 10 else str(tuple(v))
def yn(c): return "yes" if c else "no"
def combo(p, L):                           # [0, 1, -1] with "P" -> "P2 - P3"
    s = "".join(f" {'-' if c < 0 else '+'} {abs(c) if abs(c) > 1 else ''}{L}{i + 1}" for i, c in enumerate(p) if c)
    return s[3:] if s.startswith(" +") else "-" + s[3:]
def knit(n, arrows, cap=40, log=False, drop=None):
    mods = [tuple(r) for r in paths(n, arrows)]
    arr = [(b, a) for a, b in arrows]      # an arrow a -> b gives the irreducible map P_b -> P_a
    tinv, inj, moved = {}, [], True
    while moved and len(mods) < cap:
        moved = False
        for x in range(len(mods)):
            preds = [s for s, t in arr if t == x]
            if x in tinv or x in inj or any(p not in tinv and p not in inj for p in preds):
                continue
            succ = [t for s, t in arr if s == x and mods[t] != drop]
            v = [sum(mods[t][k] for t in succ) - mods[x][k] for k in range(n)]
            if log:
                print(f"mesh: tau^-1({show(mods[x])}) = {' + '.join(show(mods[t]) for t in succ) or '0'}"
                      f" - {show(mods[x])} = {show(v)}" + ("" if min(v) >= 0 else ", not a module: injective"))
            moved = True
            if min(v) < 0 or max(v) == 0:
                inj.append(x)
            else:
                tinv[x] = len(mods)
                mods.append(tuple(v))
                arr += [(t, len(mods) - 1) for t in succ]
    return mods, arr, tinv, inj
def dtr(n, arrows, d):                     # d = P_0 - P_1 as p; tau d = nu P_1 - nu P_0 = -sum p_i I_i
    N, p = paths(n, arrows), []
    for j in range(n):
        p.append(d[j] - sum(p[i] * N[i][j] for i in range(j)))
    return tuple(-sum(p[i] * N[j][i] for i in range(n)) for j in range(n)), p
def roots(n, arrows, top):                 # vectors with Tits form q(x) = 1, entries 0..top
    out, x = [], [0] * n
    while True:
        k = 0
        while k < n and x[k] == top:
            x[k] = 0; k += 1
        if k == n:
            return out
        x[k] += 1
        if sum(t * t for t in x) - sum(x[a] * x[b] for a, b in arrows) == 1:
            out.append(tuple(x))
def rank(rows):                            # exact integer elimination
    rows, r = [row[:] for row in rows], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(r + 1, len(rows)):
            rows[i] = [rows[r][c] * x - rows[i][c] * y for x, y in zip(rows[i], rows[r])]
        r += 1
    return r
def hom_ext(M, N, arrows):                 # interval modules: a 1 on each arrow inside the support
    var = [i for i in range(len(M)) if M[i] and N[i]]
    rows = [[(i == b) * M[a] * N[b] * M[b] - (i == a) * N[a] * M[a] * N[b] for i in var]
            for a, b in arrows if M[a] and N[b]]
    r = rank(rows)
    return len(var) - r, len(rows) - r

A3, D4, K2 = [(0, 1), (1, 2)], [(0, 3), (1, 3), (2, 3)], [(0, 1), (0, 1)]
n4 = 1 + max(b for a, b in D4)        # 4 vertices
print("A_3 = 1 -> 2 -> 3 over Q; projectives P1, P2, P3 =", ", ".join(show(r) for r in paths(3, A3)),
      "; dim A =", sum(map(sum, paths(3, A3))))
mods, arr, tinv, inj = knit(3, A3, log=True)
tau = {y: x for x, y in tinv.items()}
orbits = [[i] for i in range(3)]
for o in orbits:
    while o[-1] in tinv:
        o.append(tinv[o[-1]])
print("tau-orbits:", "  ".join("{" + ", ".join(show(mods[i]) for i in o) + "}" for o in orbits[::-1]))
cols = sorted(tuple(r[j] for r in paths(3, A3)) for j in range(3))
print("injectives by knitting:", ", ".join(sorted(show(mods[i]) for i in inj)),
      "= columns of the path matrix:", ", ".join(map(show, cols)))
t010, p010 = dtr(3, A3, (0, 1, 0))
print(f"D Tr by hand: 010 = {combo(p010, 'P')}, so tau 010 = {combo([-c for c in p010], 'I')} = {show(t010)}")
for y, x in sorted(tau.items()):
    print(f"almost split: 0 -> {show(mods[x])} -> {' + '.join(show(mods[t]) for s, t in arr if s == x)}"
          f" -> {show(mods[y])} -> 0;  D Tr {show(mods[y])} = {show(dtr(3, A3, mods[y])[0])};"
          f"  dim Ext^1 = {hom_ext(mods[y], mods[x], A3)[1]}")
order, left = [], list(range(len(mods)))
while left:
    x = next(x for x in left if all(s in order for s, t in arr if t == x))
    order.append(x); left.remove(x)
H = {}
for X in order:
    for Y in order:
        H[X, Y] = sum(H[X, s] for s, t in arr if t == Y) - (H[X, tau[Y]] if Y in tau else 0) + (X == Y)
print("dim Hom(X, Y) read off the picture; row X, column Y:")
print("      " + " ".join(show(mods[y]) for y in order))
for X in order:
    print(show(mods[X]) + "   " + "   ".join(str(H[X, Y]) for Y in order))
R = {(X, Y): hom_ext(mods[X], mods[Y], A3) for X in order for Y in order}
ar = [R[M, N][1] == (H[N, tau[M]] if M in tau else 0) for M in order for N in order]
wrong = sum(R[M, N][1] != (H[tau[M], N] if M in tau else 0) for M in order for N in order)
print(f"Hom by hammocks = Hom by Ringel rank: {sum(H[k] == R[k][0] for k in H)} of 36 pairs")
print("nonzero Ext^1(M, N):", ", ".join(f"({show(mods[M])}, {show(mods[N])})"
      for M in order for N in order if R[M, N][1]))
print(f"AR formula Ext^1(M, N) = D Hom(N, tau M): {sum(ar)} of 36 pairs agree")
print(f"mistake, Hom(tau M, N) in its place: {wrong} of 36 pairs wrong")
print(f"positive roots of A_3: {len(roots(3, A3, 3))}; knitted modules: {len(mods)}")
bad = knit(3, A3, drop=(0, 1, 0))
print(f"mistake, drop 010 from the middle at 011: tau^-1(011) = 111 - 011 = {show(bad[0][4])};"
      f" {len(bad[0])} modules, 010 taken as injective: {yn(bad[0].index((0, 1, 0)) in bad[3])}")
print("D_4 = 1, 2, 3 -> 4 over Q; projectives =", ", ".join(show(r) for r in paths(n4, D4)))
dm, darr, dtinv, dinj = knit(n4, D4)
for i in range(n4):
    o = [i]
    while o[-1] in dtinv:
        o.append(dtinv[o[-1]])
    print(f"D_4 tau-orbit of P{i + 1}:", ", ".join(show(dm[j]) for j in o))
dtr_ok = all(dtr(n4, D4, dm[y])[0] == dm[x] for x, y in dtinv.items())
droots = roots(n4, D4, 3)
print(f"D_4: {len(dm)} modules, {len(droots)} positive roots, same set: {yn(sorted(droots) == sorted(dm))};"
      f" D Tr agrees on all {len(dtinv)} meshes: {yn(dtr_ok)}")
km = knit(2, K2, cap=8)
print("Kronecker 1 => 2: knitting gives", ", ".join(show(v) for v in km[0]), "... injectives found:",
      len(km[3]), "; roots in box 0..9:", len(roots(2, K2, 9)))
assert [mods[i] for i in order] == [(0, 0, 1), (0, 1, 1), (1, 1, 1), (0, 1, 0), (1, 1, 0), (1, 0, 0)]
assert sorted(mods[i] for i in inj) == cols and sorted(roots(3, A3, 3)) == sorted(mods)
assert all(dtr(3, A3, mods[y])[0] == mods[x] for x, y in tinv.items())
assert all(H[k] == R[k][0] for k in H) and all(ar) and wrong > 0
assert len(dm) == 12 and sorted(droots) == sorted(dm) and dtr_ok and len(dinj) == 4
assert km[3] == [] and all(b - a == 1 for a, b in km[0]) and bad[0][4] == (1, 0, 0)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
A_3 = 1 -> 2 -> 3 over Q; projectives P1, P2, P3 = 111, 011, 001 ; dim A = 6
mesh: tau^-1(001) = 011 - 001 = 010
mesh: tau^-1(011) = 111 + 010 - 011 = 110
mesh: tau^-1(010) = 110 - 010 = 100
mesh: tau^-1(111) = 110 - 111 = (0, 0, -1), not a module: injective
mesh: tau^-1(110) = 100 - 110 = (0, -1, 0), not a module: injective
mesh: tau^-1(100) = 0 - 100 = (-1, 0, 0), not a module: injective
tau-orbits: {001, 010, 100}  {011, 110}  {111}
injectives by knitting: 100, 110, 111 = columns of the path matrix: 100, 110, 111
D Tr by hand: 010 = P2 - P3, so tau 010 = -I2 + I3 = 001
almost split: 0 -> 001 -> 011 -> 010 -> 0;  D Tr 010 = 001;  dim Ext^1 = 1
almost split: 0 -> 011 -> 111 + 010 -> 110 -> 0;  D Tr 110 = 011;  dim Ext^1 = 1
almost split: 0 -> 010 -> 110 -> 100 -> 0;  D Tr 100 = 010;  dim Ext^1 = 1
dim Hom(X, Y) read off the picture; row X, column Y:
      001 011 111 010 110 100
001   1   1   1   0   0   0
011   0   1   1   1   1   0
111   0   0   1   0   1   1
010   0   0   0   1   1   0
110   0   0   0   0   1   1
100   0   0   0   0   0   1
Hom by hammocks = Hom by Ringel rank: 36 of 36 pairs
nonzero Ext^1(M, N): (010, 001), (110, 001), (110, 011), (100, 011), (100, 010)
AR formula Ext^1(M, N) = D Hom(N, tau M): 36 of 36 pairs agree
mistake, Hom(tau M, N) in its place: 8 of 36 pairs wrong
positive roots of A_3: 6; knitted modules: 6
mistake, drop 010 from the middle at 011: tau^-1(011) = 111 - 011 = 100; 5 modules, 010 taken as injective: yes
D_4 = 1, 2, 3 -> 4 over Q; projectives = 1001, 0101, 0011, 0001
D_4 tau-orbit of P1: 1001, 0111, 1000
D_4 tau-orbit of P2: 0101, 1011, 0100
D_4 tau-orbit of P3: 0011, 1101, 0010
D_4 tau-orbit of P4: 0001, 1112, 1111
D_4: 12 modules, 12 positive roots, same set: yes; D Tr agrees on all 8 meshes: yes
Kronecker 1 => 2: knitting gives 12, 01, 23, 34, 45, 56, 67, 78, 89 ... injectives found: 0 ; roots in box 0..9: 18
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Auslander-Reiten theory -- the same check as the Python, in Rust.  No crates.  Field Q.
// Quivers have vertices 0..n-1 (printed 1..n) and arrows a -> b with a < b.  Roads:
// (1) knit the AR quiver from the projectives by the mesh rule; (2) tau = D Tr on dimension
// vectors, from a projective presentation and the Nakayama functor; (3) positive roots by
// brute force; (4) Hom and Ext^1 of real A_3 representations by exact rank (Ringel's sequence),
// against Hom read off the picture (hammocks) and the AR formula Ext^1(M, N) = D Hom(N, tau M).
type V = Vec<i64>;
struct Knit { mods: Vec<V>, arr: Vec<(usize, usize)>, tinv: Vec<(usize, usize)>, inj: Vec<usize> }

fn paths(n: usize, arrows: &[(usize, usize)]) -> Vec<V> {   // row i = dimension vector of P_i
    let mut m: Vec<V> = (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect();
    for i in (0..n).rev() { for &(a, b) in arrows {
        if a == i { let r = m[b].clone(); for k in 0..n { m[i][k] += r[k] } }
    } }
    m
}
fn show(v: &[i64]) -> String {
    if v.iter().all(|&x| (0..10).contains(&x)) { v.iter().map(|x| x.to_string()).collect() }
    else { format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn combo(p: &[i64], l: &str) -> String {                     // [0, 1, -1] with "P" -> "P2 - P3"
    let s: String = p.iter().enumerate().filter(|t| *t.1 != 0).map(|(i, &c)| format!(" {} {}{}{}",
        if c < 0 { "-" } else { "+" }, if c.abs() > 1 { c.abs().to_string() } else { String::new() }, l, i + 1)).collect();
    if s.starts_with(" +") { s[3..].to_string() } else { format!("-{}", &s[3..]) }
}
fn tinv_of(t: &[(usize, usize)], x: usize) -> Option<usize> { t.iter().find(|p| p.0 == x).map(|p| p.1) }
fn tau_of(t: &[(usize, usize)], y: usize) -> Option<usize> { t.iter().find(|p| p.1 == y).map(|p| p.0) }
fn joined(mods: &[V], ix: &[usize], sep: &str) -> String {
    ix.iter().map(|&i| show(&mods[i])).collect::<Vec<_>>().join(sep)
}
fn knit(n: usize, arrows: &[(usize, usize)], cap: usize, log: bool, drop: Option<V>) -> Knit {
    let mut k = Knit { mods: paths(n, arrows), arr: arrows.iter().map(|&(a, b)| (b, a)).collect(),
                       tinv: vec![], inj: vec![] };
    let mut moved = true;
    while moved && k.mods.len() < cap {
        moved = false;
        for x in 0..k.mods.len() {
            let preds: Vec<usize> = k.arr.iter().filter(|p| p.1 == x).map(|p| p.0).collect();
            let done = |p: usize, k: &Knit| tinv_of(&k.tinv, p).is_some() || k.inj.contains(&p);
            if done(x, &k) || preds.iter().any(|&p| !done(p, &k)) { continue }
            let succ: Vec<usize> = k.arr.iter().filter(|p| p.0 == x && Some(&k.mods[p.1]) != drop.as_ref())
                .map(|p| p.1).collect();
            let v: V = (0..n).map(|j| succ.iter().map(|&t| k.mods[t][j]).sum::<i64>() - k.mods[x][j]).collect();
            let neg = v.iter().any(|&c| c < 0);
            if log {
                let mid = if succ.is_empty() { "0".to_string() } else { joined(&k.mods, &succ, " + ") };
                println!("mesh: tau^-1({}) = {} - {} = {}{}", show(&k.mods[x]), mid, show(&k.mods[x]), show(&v),
                         if neg { ", not a module: injective" } else { "" });
            }
            moved = true;
            if neg || v.iter().all(|&c| c == 0) { k.inj.push(x); continue }
            let y = k.mods.len();
            k.tinv.push((x, y)); k.mods.push(v);
            for &t in &succ { k.arr.push((t, y)) }
        }
    }
    k
}
fn dtr(n: usize, arrows: &[(usize, usize)], d: &[i64]) -> (V, V) {   // tau d = -sum p_i I_i
    let m = paths(n, arrows);
    let mut p: V = vec![];
    for j in 0..n { let s: i64 = (0..j).map(|i| p[i] * m[i][j]).sum(); p.push(d[j] - s) }
    ((0..n).map(|j| -(0..n).map(|i| p[i] * m[j][i]).sum::<i64>()).collect(), p)
}
fn roots(n: usize, arrows: &[(usize, usize)], top: i64) -> Vec<V> {  // Tits form q(x) = 1
    let (mut out, mut x) = (vec![], vec![0i64; n]);
    loop {
        let mut k = 0; while k < n && x[k] == top { x[k] = 0; k += 1 }
        if k == n { return out }
        x[k] += 1;
        let q: i64 = x.iter().map(|t| t * t).sum::<i64>() - arrows.iter().map(|&(a, b)| x[a] * x[b]).sum::<i64>();
        if q == 1 { out.push(x.clone()) }
    }
}
fn rank(mut rows: Vec<V>) -> usize {                             // exact integer elimination
    let (mut r, cols) = (0, if rows.is_empty() { 0 } else { rows[0].len() });
    for c in 0..cols {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for i in r + 1..rows.len() { rows[i] = (0..cols).map(|j| rows[r][c] * rows[i][j] - rows[i][c] * rows[r][j]).collect() }
        r += 1;
    }
    r
}
fn hom_ext(m: &[i64], nn: &[i64], arrows: &[(usize, usize)]) -> (i64, i64) {  // interval modules
    let var: Vec<usize> = (0..m.len()).filter(|&i| m[i] != 0 && nn[i] != 0).collect();
    let rows: Vec<V> = arrows.iter().filter(|&&(a, b)| m[a] != 0 && nn[b] != 0).map(|&(a, b)|
        var.iter().map(|&i| (i == b) as i64 * m[a] * nn[b] * m[b] - (i == a) as i64 * nn[a] * m[a] * nn[b]).collect())
        .collect();
    let (nv, nr) = (var.len() as i64, rows.len() as i64); let r = rank(rows) as i64; (nv - r, nr - r)
}
fn sorted(mut v: Vec<V>) -> Vec<V> { v.sort(); v }
fn main() {
    let (a3, d4, k2) = (vec![(0, 1), (1, 2)], vec![(0, 3), (1, 3), (2, 3)], vec![(0, 1), (0, 1)]);
    let p3 = paths(3, &a3); println!("A_3 = 1 -> 2 -> 3 over Q; projectives P1, P2, P3 = {} ; dim A = {}", joined(&p3, &[0, 1, 2], ", "),
             p3.iter().flatten().sum::<i64>());
    let k = knit(3, &a3, 40, true, None); let mods = &k.mods;
    let mut orbits: Vec<Vec<usize>> = (0..3).map(|i| vec![i]).collect();
    for o in orbits.iter_mut() { while let Some(y) = tinv_of(&k.tinv, *o.last().unwrap()) { o.push(y) } }
    let ob: Vec<String> = orbits.iter().rev().map(|o| format!("{{{}}}", joined(mods, o, ", "))).collect();
    println!("tau-orbits: {}", ob.join("  "));
    let cols = sorted((0..3).map(|j| p3.iter().map(|r| r[j]).collect()).collect());
    let mut injs: Vec<String> = k.inj.iter().map(|&i| show(&mods[i])).collect(); injs.sort();
    println!("injectives by knitting: {} = columns of the path matrix: {}", injs.join(", "),
             cols.iter().map(|c| show(c)).collect::<Vec<_>>().join(", "));
    let (t010, p010) = dtr(3, &a3, &[0, 1, 0]); let neg: V = p010.iter().map(|c| -c).collect();
    println!("D Tr by hand: 010 = {}, so tau 010 = {} = {}", combo(&p010, "P"), combo(&neg, "I"), show(&t010));
    let mut tau = k.tinv.clone(); tau.sort_by_key(|p| p.1);
    for &(x, y) in &tau {
        let mid: Vec<usize> = k.arr.iter().filter(|p| p.0 == x).map(|p| p.1).collect();
        println!("almost split: 0 -> {} -> {} -> {} -> 0;  D Tr {} = {};  dim Ext^1 = {}", show(&mods[x]),
                 joined(mods, &mid, " + "), show(&mods[y]), show(&mods[y]), show(&dtr(3, &a3, &mods[y]).0),
                 hom_ext(&mods[y], &mods[x], &a3).1);
    }
    let (mut order, mut left): (Vec<usize>, Vec<usize>) = (vec![], (0..mods.len()).collect());
    while !left.is_empty() {
        let pos = left.iter().position(|&x| k.arr.iter().filter(|p| p.1 == x).all(|p| order.contains(&p.0))).unwrap();
        order.push(left.remove(pos));
    }
    let nm = mods.len(); let mut h = vec![vec![0i64; nm]; nm];
    for &x in &order { for &y in &order {
        let s: i64 = k.arr.iter().filter(|p| p.1 == y).map(|p| h[x][p.0]).sum();
        h[x][y] = s - tau_of(&k.tinv, y).map_or(0, |t| h[x][t]) + (x == y) as i64;
    } }
    println!("dim Hom(X, Y) read off the picture; row X, column Y:\n      {}", joined(mods, &order, " "));
    for &x in &order {
        println!("{}   {}", show(&mods[x]), order.iter().map(|&y| h[x][y].to_string()).collect::<Vec<_>>().join("   "));
    }
    let r = |x: usize, y: usize| hom_ext(&mods[x], &mods[y], &a3);
    let (mut agree_h, mut agree_ar, mut wrong, mut ext) = (0, 0, 0, vec![]);
    for &m in &order { for &n in &order {
        if h[m][n] == r(m, n).0 { agree_h += 1 }
        if r(m, n).1 == tau_of(&k.tinv, m).map_or(0, |t| h[n][t]) { agree_ar += 1 }
        if r(m, n).1 != tau_of(&k.tinv, m).map_or(0, |t| h[t][n]) { wrong += 1 }
        if r(m, n).1 != 0 { ext.push(format!("({}, {})", show(&mods[m]), show(&mods[n]))) }
    } }
    println!("Hom by hammocks = Hom by Ringel rank: {} of 36 pairs", agree_h);
    println!("nonzero Ext^1(M, N): {}", ext.join(", "));
    println!("AR formula Ext^1(M, N) = D Hom(N, tau M): {} of 36 pairs agree", agree_ar);
    println!("mistake, Hom(tau M, N) in its place: {} of 36 pairs wrong", wrong);
    let r3 = roots(3, &a3, 3); println!("positive roots of A_3: {}; knitted modules: {}", r3.len(), nm);
    let bad = knit(3, &a3, 40, false, Some(vec![0, 1, 0]));
    let i010 = bad.mods.iter().position(|v| *v == vec![0, 1, 0]).unwrap();
    println!("mistake, drop 010 from the middle at 011: tau^-1(011) = 111 - 011 = {}; {} modules, 010 taken as injective: {}",
             show(&bad.mods[4]), bad.mods.len(), yn(bad.inj.contains(&i010)));
    let n4 = 1 + d4.iter().map(|p| p.1).max().unwrap();      // 4 vertices
    let p4 = paths(n4, &d4); println!("D_4 = 1, 2, 3 -> 4 over Q; projectives = {}", joined(&p4, &(0..n4).collect::<Vec<_>>(), ", "));
    let dk = knit(n4, &d4, 40, false, None);
    for i in 0..n4 {
        let mut o = vec![i];
        while let Some(y) = tinv_of(&dk.tinv, *o.last().unwrap()) { o.push(y) }
        println!("D_4 tau-orbit of P{}: {}", i + 1, joined(&dk.mods, &o, ", "));
    }
    let (dtr_ok, droots) = (dk.tinv.iter().all(|&(x, y)| dtr(n4, &d4, &dk.mods[y]).0 == dk.mods[x]), roots(n4, &d4, 3));
    let same = sorted(droots.clone()) == sorted(dk.mods.clone());
    println!("D_4: {} modules, {} positive roots, same set: {}; D Tr agrees on all {} meshes: {}",
             dk.mods.len(), droots.len(), yn(same), dk.tinv.len(), yn(dtr_ok));
    let km = knit(2, &k2, 8, false, None); let all: Vec<usize> = (0..km.mods.len()).collect();
    println!("Kronecker 1 => 2: knitting gives {} ... injectives found: {} ; roots in box 0..9: {}",
             joined(&km.mods, &all, ", "), km.inj.len(), roots(2, &k2, 9).len());
    let want: Vec<V> = vec![vec![0, 0, 1], vec![0, 1, 1], vec![1, 1, 1], vec![0, 1, 0], vec![1, 1, 0], vec![1, 0, 0]];
    assert!(order.iter().map(|&i| mods[i].clone()).collect::<Vec<V>>() == want);
    assert!(sorted(k.inj.iter().map(|&i| mods[i].clone()).collect()) == cols && sorted(r3) == sorted(mods.clone()));
    assert!(k.tinv.iter().all(|&(x, y)| dtr(3, &a3, &mods[y]).0 == mods[x]));
    assert!(agree_h == 36 && agree_ar == 36 && wrong > 0);
    assert!(dk.mods.len() == 12 && same && dtr_ok && dk.inj.len() == 4);
    assert!(km.inj.is_empty() && km.mods.iter().all(|v| v[1] - v[0] == 1) && bad.mods[4] == vec![1, 0, 0]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
A_3 = 1 -> 2 -> 3 over Q; projectives P1, P2, P3 = 111, 011, 001 ; dim A = 6
mesh: tau^-1(001) = 011 - 001 = 010
mesh: tau^-1(011) = 111 + 010 - 011 = 110
mesh: tau^-1(010) = 110 - 010 = 100
mesh: tau^-1(111) = 110 - 111 = (0, 0, -1), not a module: injective
mesh: tau^-1(110) = 100 - 110 = (0, -1, 0), not a module: injective
mesh: tau^-1(100) = 0 - 100 = (-1, 0, 0), not a module: injective
tau-orbits: {001, 010, 100}  {011, 110}  {111}
injectives by knitting: 100, 110, 111 = columns of the path matrix: 100, 110, 111
D Tr by hand: 010 = P2 - P3, so tau 010 = -I2 + I3 = 001
almost split: 0 -> 001 -> 011 -> 010 -> 0;  D Tr 010 = 001;  dim Ext^1 = 1
almost split: 0 -> 011 -> 111 + 010 -> 110 -> 0;  D Tr 110 = 011;  dim Ext^1 = 1
almost split: 0 -> 010 -> 110 -> 100 -> 0;  D Tr 100 = 010;  dim Ext^1 = 1
dim Hom(X, Y) read off the picture; row X, column Y:
      001 011 111 010 110 100
001   1   1   1   0   0   0
011   0   1   1   1   1   0
111   0   0   1   0   1   1
010   0   0   0   1   1   0
110   0   0   0   0   1   1
100   0   0   0   0   0   1
Hom by hammocks = Hom by Ringel rank: 36 of 36 pairs
nonzero Ext^1(M, N): (010, 001), (110, 001), (110, 011), (100, 011), (100, 010)
AR formula Ext^1(M, N) = D Hom(N, tau M): 36 of 36 pairs agree
mistake, Hom(tau M, N) in its place: 8 of 36 pairs wrong
positive roots of A_3: 6; knitted modules: 6
mistake, drop 010 from the middle at 011: tau^-1(011) = 111 - 011 = 100; 5 modules, 010 taken as injective: yes
D_4 = 1, 2, 3 -> 4 over Q; projectives = 1001, 0101, 0011, 0001
D_4 tau-orbit of P1: 1001, 0111, 1000
D_4 tau-orbit of P2: 0101, 1011, 0100
D_4 tau-orbit of P3: 0011, 1101, 0010
D_4 tau-orbit of P4: 0001, 1112, 1111
D_4: 12 modules, 12 positive roots, same set: yes; D Tr agrees on all 8 meshes: yes
Kronecker 1 => 2: knitting gives 12, 01, 23, 34, 45, 56, 67, 78, 89 ... injectives found: 0 ; roots in box 0..9: 18
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves that almost split sequences are unique, and finds the positive roots of $`A_3`$ and $`D_4`$.

- Take a finite-dimensional algebra over a field, and an indecomposable, non-projective, finite-dimensional module N. Then any two almost split sequences ending in N are isomorphic.
- The isomorphisms of the left ends and of the middle terms commute with the sequences' maps and fix N.
- Fitting's lemma: an endomorphism of an indecomposable finite-dimensional module is invertible, or some power of it is 0.
- Take an almost split sequence with maps f and g, and a map $`\varphi`$ from E to itself with $`g \varphi = g`$. Then $`\varphi`$ is an isomorphism.
- Take non-negative integers $`x_1, x_2, x_3`$, not all 0. Then the Tits form of $`1 \to 2 \to 3`$ is 1 exactly at `100`, `010`, `001`, `110`, `011`, `111`.
- Take four such integers for $`D_4`$. Then its Tits form is 1 exactly at the twelve dimension vectors of Step 8's table.
- The mesh sums hold: `010`, `110` and `100` for $`1 \to 2 \to 3`$, and `1112` at the centre of $`D_4`$.
- The mesh rule at `111`, `110` and `100` gives a negative entry, so knitting stops there.

Computing τ by D Tr, the Hom and Ext¹ tables, and the Kronecker run are left to the Python and Rust checks.

```lean
-- Auslander-Reiten theory: two almost split sequences ending in the same module over a finite-dimensional algebra are isomorphic, and the positive roots of A_3 and D_4 are exactly the 6 and 12 dimension vectors that knitting produces.
import Mathlib.Algebra.Module.Projective
import Mathlib.Algebra.Exact.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.Artinian.Module
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith

universe u v

namespace AuslanderReiten

variable (k : Type u) (A : Type u) [Field k] [Ring A] [Algebra k A]

/-- A module is indecomposable when it is nonzero and is no direct sum of two nonzero
submodules. -/
def IsIndecomposable (M : Type v) [AddCommGroup M] [Module A M] : Prop :=
  Nontrivial M ∧ ∀ p q : Submodule A M, IsCompl p q → p = ⊥ ∨ q = ⊥

/-- `0 → L --f--> E --g--> N → 0` is an almost split sequence of finite-dimensional modules:
it is short exact and non-split, `L` and `N` are indecomposable, and every map from a
finite-dimensional module `V` to `N` that is not a split epimorphism factors through `g`. -/
structure IsAlmostSplit {L E N : Type v}
    [AddCommGroup L] [Module A L] [AddCommGroup E] [Module A E] [AddCommGroup N] [Module A N]
    (f : L →ₗ[A] E) (g : E →ₗ[A] N) : Prop where
  indec_left : IsIndecomposable A L
  indec_right : IsIndecomposable A N
  injective : Function.Injective f
  surjective : Function.Surjective g
  exact : Function.Exact f g
  not_split : ¬ ∃ s : N →ₗ[A] E, g ∘ₗ s = LinearMap.id
  factors : ∀ (V : Type v) [AddCommGroup V] [Module A V] [Module k V] [IsScalarTower k A V]
    [Module.Finite k V] (h : V →ₗ[A] N),
    (¬ ∃ s : N →ₗ[A] V, h ∘ₗ s = LinearMap.id) → ∃ t : V →ₗ[A] E, g ∘ₗ t = h

/-- A map into `E'` whose values lie in the range of an injective `f'` factors through `f'`. -/
theorem factor_through_injective {L L' E' : Type v}
    [AddCommGroup L] [Module A L] [AddCommGroup L'] [Module A L'] [AddCommGroup E'] [Module A E']
    (f' : L' →ₗ[A] E') (hf' : Function.Injective f') (α : L →ₗ[A] E')
    (hα : ∀ x, α x ∈ LinearMap.range f') : ∃ β : L →ₗ[A] L', f' ∘ₗ β = α := by
  refine ⟨(LinearEquiv.ofInjective f' hf').symm.toLinearMap ∘ₗ α.codRestrict _ hα, ?_⟩
  ext x
  simp [LinearEquiv.ofInjective_symm_apply]

/-- Fitting's lemma for an indecomposable finite-dimensional module: an endomorphism is bijective
or nilpotent. -/
theorem bijective_or_nilpotent {M : Type v} [AddCommGroup M] [Module A M] [Module k M]
    [IsScalarTower k A M] [Module.Finite k M] (hM : IsIndecomposable A M) (ψ : M →ₗ[A] M) :
    Function.Bijective ψ ∨ ∃ n : ℕ, ψ ^ n = 0 := by
  have : IsNoetherian A M := isNoetherian_of_tower k inferInstance
  have : IsArtinian A M := isArtinian_of_tower k inferInstance
  obtain ⟨n, hc, hn⟩ :=
    ((LinearMap.eventually_isCompl_ker_pow_range_pow ψ).and (Filter.eventually_ge_atTop 1)).exists
  rcases hM.2 _ _ hc with hk | hr
  · left
    apply IsArtinian.bijective_of_injective_endomorphism
    have hinj : Function.Injective (ψ ^ n) := LinearMap.ker_eq_bot.mp hk
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [pow_succ, Module.End.mul_eq_comp, LinearMap.coe_comp] at hinj
    exact hinj.of_comp
  · right
    exact ⟨n, LinearMap.range_eq_bot.mp hr⟩

/-- An endomorphism `φ` of the middle term of an almost split sequence with `g ∘ φ = g` is an
automorphism. -/
theorem bijective_of_comp_eq {L E N : Type v}
    [AddCommGroup L] [Module A L] [Module k L] [IsScalarTower k A L] [Module.Finite k L]
    [AddCommGroup E] [Module A E] [Module k E] [IsScalarTower k A E] [Module.Finite k E]
    [AddCommGroup N] [Module A N]
    (f : L →ₗ[A] E) (g : E →ₗ[A] N) (h : IsAlmostSplit k A f g) (φ : E →ₗ[A] E)
    (hφ : g ∘ₗ φ = g) : Function.Bijective φ := by
  have : IsArtinian A E := isArtinian_of_tower k inferInstance
  have hgφ : ∀ x, g (φ x) = g x := fun x => LinearMap.congr_fun hφ x
  obtain ⟨ψ, hψ⟩ := factor_through_injective A f h.injective (φ ∘ₗ f) (fun x => by
    have := (h.exact (φ (f x))).mp (by simp [hgφ, h.exact.apply_apply_eq_zero])
    simpa using this)
  have hψx : ∀ x, f (ψ x) = φ (f x) := fun x => LinearMap.congr_fun hψ x
  rcases bijective_or_nilpotent k A h.indec_left ψ with hb | ⟨n, hn⟩
  · apply IsArtinian.bijective_of_injective_endomorphism
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    have hgx : g x = 0 := by rw [← hgφ, hx, map_zero]
    obtain ⟨l, rfl⟩ := (h.exact x).mp hgx
    have : ψ l = 0 := by
      apply h.injective
      rw [hψx, hx, map_zero]
    have hl : l = 0 := hb.1 (by rw [this, map_zero])
    rw [hl, map_zero]
  · exfalso
    have hpow : ∀ m x, (φ ^ m) (f x) = f ((ψ ^ m) x) := by
      intro m
      induction m with
      | zero => intro x; simp
      | succ m ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply,
          ← hψx, ih]
    have hgpow : ∀ m x, g ((φ ^ m) x) = g x := by
      intro m
      induction m with
      | zero => intro x; simp
      | succ m ih => intro x; rw [pow_succ', Module.End.mul_apply, hgφ, ih]
    have hle : LinearMap.ker g ≤ LinearMap.ker (φ ^ n) := by
      intro x hx
      obtain ⟨l, rfl⟩ := (h.exact x).mp hx
      rw [LinearMap.mem_ker, hpow, hn, LinearMap.zero_apply, map_zero]
    apply h.not_split
    refine ⟨(LinearMap.ker g).liftQ (φ ^ n) hle ∘ₗ
      (g.quotKerEquivOfSurjective h.surjective).symm.toLinearMap, ?_⟩
    ext y
    obtain ⟨x, rfl⟩ := h.surjective y
    simp [LinearMap.quotKerEquivOfSurjective_symm_apply, hgpow]

/-- Uniqueness of almost split sequences: over a finite-dimensional algebra `A` over a field
`k`, if `N` is an indecomposable, non-projective finite-dimensional module, then any two almost
split sequences `0 → L → E → N → 0` and `0 → L' → E' → N → 0` ending in `N` are isomorphic,
by isomorphisms `L ≅ L'` and `E ≅ E'` that commute with the maps and fix `N`. -/
theorem almost_split_sequence_unique [FiniteDimensional k A]
    {L E L' E' N : Type v}
    [AddCommGroup L] [Module A L] [Module k L] [IsScalarTower k A L] [Module.Finite k L]
    [AddCommGroup E] [Module A E] [Module k E] [IsScalarTower k A E] [Module.Finite k E]
    [AddCommGroup L'] [Module A L'] [Module k L'] [IsScalarTower k A L'] [Module.Finite k L']
    [AddCommGroup E'] [Module A E'] [Module k E'] [IsScalarTower k A E'] [Module.Finite k E']
    [AddCommGroup N] [Module A N] [Module k N] [IsScalarTower k A N] [Module.Finite k N]
    (hN : IsIndecomposable A N) (hNproj : ¬ Module.Projective A N)
    (f : L →ₗ[A] E) (g : E →ₗ[A] N) (f' : L' →ₗ[A] E') (g' : E' →ₗ[A] N)
    (h : IsAlmostSplit k A f g) (h' : IsAlmostSplit k A f' g') :
    ∃ (u : L ≃ₗ[A] L') (e : E ≃ₗ[A] E'),
      e.toLinearMap ∘ₗ f = f' ∘ₗ u.toLinearMap ∧ g' ∘ₗ e.toLinearMap = g := by
  obtain ⟨t, ht⟩ := h.factors E' g' h'.not_split
  obtain ⟨t', ht'⟩ := h'.factors E g h.not_split
  have b1 : Function.Bijective (t ∘ₗ t') :=
    bijective_of_comp_eq k A f g h _ (by rw [← LinearMap.comp_assoc, ht, ht'])
  have b2 : Function.Bijective (t' ∘ₗ t) :=
    bijective_of_comp_eq k A f' g' h' _ (by rw [← LinearMap.comp_assoc, ht', ht])
  have hinj : Function.Injective t' := by
    have := b1.1; rw [LinearMap.coe_comp] at this; exact this.of_comp
  have hsurj : Function.Surjective t' := by
    have := b2.2; rw [LinearMap.coe_comp] at this; exact this.of_comp
  let e : E ≃ₗ[A] E' := LinearEquiv.ofBijective t' ⟨hinj, hsurj⟩
  have he : ∀ x, e x = t' x := fun x => rfl
  have hge : ∀ x, g' (e x) = g x := fun x => by rw [he]; exact LinearMap.congr_fun ht' x
  have hge' : ∀ y, g (e.symm y) = g' y := fun y => by
    rw [← hge, LinearEquiv.apply_symm_apply]
  obtain ⟨u0, hu0⟩ := factor_through_injective A f' h'.injective (e.toLinearMap ∘ₗ f)
    (fun x => by
      have := (h'.exact (e (f x))).mp (by rw [hge]; exact h.exact.apply_apply_eq_zero x)
      simpa using this)
  obtain ⟨v0, hv0⟩ := factor_through_injective A f h.injective (e.symm.toLinearMap ∘ₗ f')
    (fun x => by
      have := (h.exact (e.symm (f' x))).mp (by rw [hge']; exact h'.exact.apply_apply_eq_zero x)
      simpa using this)
  have hu0x : ∀ x, f' (u0 x) = e (f x) := fun x => LinearMap.congr_fun hu0 x
  have hv0x : ∀ x, f (v0 x) = e.symm (f' x) := fun x => LinearMap.congr_fun hv0 x
  let u : L ≃ₗ[A] L' := LinearEquiv.ofLinearMap u0 v0
    (by ext x; apply h'.injective; simp [hu0x, hv0x])
    (by ext x; apply h.injective; simp [hu0x, hv0x])
  refine ⟨u, e, ?_, ?_⟩
  · ext x; exact (hu0x x).symm
  · ext x; exact hge x

end AuslanderReiten

/-- The Tits form of `1 → 2 → 3`: `q(x) = x₁² + x₂² + x₃² - x₁x₂ - x₂x₃`. -/
def titsA3 (a b c : ℤ) : ℤ := a ^ 2 + b ^ 2 + c ^ 2 - a * b - b * c

/-- The Tits form of `D₄`, arms 1, 2, 3 with an arrow each into the centre 4. -/
def titsD4 (a b c d : ℤ) : ℤ := a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 - a * d - b * d - c * d

/-- The positive roots of `A₃` (nonzero vectors of natural numbers with Tits form 1) are exactly
the six dimension vectors knitted on the card: 100, 010, 001, 110, 011, 111. -/
theorem a3_positive_roots (a b c : ℕ) :
    ((a, b, c) ≠ (0, 0, 0) ∧ titsA3 a b c = 1) ↔
      (a, b, c) ∈ ({(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 0), (0, 1, 1), (1, 1, 1)} :
        Finset (ℕ × ℕ × ℕ)) := by
  constructor
  · rintro ⟨hne, hq⟩
    unfold titsA3 at hq
    have ha : a ≤ 1 := by
      by_contra! h
      have : (2 : ℤ) ≤ a := by exact_mod_cast h
      nlinarith [sq_nonneg ((a : ℤ) - b), sq_nonneg ((b : ℤ) - c), sq_nonneg (c : ℤ)]
    have hb : b ≤ 1 := by
      by_contra! h
      have : (2 : ℤ) ≤ b := by exact_mod_cast h
      nlinarith [sq_nonneg ((a : ℤ) - b), sq_nonneg ((b : ℤ) - c), sq_nonneg (c : ℤ),
        sq_nonneg (a : ℤ)]
    have hc : c ≤ 1 := by
      by_contra! h
      have : (2 : ℤ) ≤ c := by exact_mod_cast h
      nlinarith [sq_nonneg ((a : ℤ) - b), sq_nonneg ((b : ℤ) - c), sq_nonneg (a : ℤ)]
    interval_cases a <;> interval_cases b <;> interval_cases c <;> simp_all
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;> simp [titsA3]

/-- The positive roots of `D₄` are exactly the twelve dimension vectors knitted on the card,
in four τ-orbits of three: {1001, 0111, 1000}, {0101, 1011, 0100}, {0011, 1101, 0010},
{0001, 1112, 1111}. -/
theorem d4_positive_roots (a b c d : ℕ) :
    ((a, b, c, d) ≠ (0, 0, 0, 0) ∧ titsD4 a b c d = 1) ↔
      (a, b, c, d) ∈ ({(1, 0, 0, 1), (0, 1, 1, 1), (1, 0, 0, 0),
                       (0, 1, 0, 1), (1, 0, 1, 1), (0, 1, 0, 0),
                       (0, 0, 1, 1), (1, 1, 0, 1), (0, 0, 1, 0),
                       (0, 0, 0, 1), (1, 1, 1, 2), (1, 1, 1, 1)} :
        Finset (ℕ × ℕ × ℕ × ℕ)) := by
  constructor
  · rintro ⟨hne, hq⟩
    unfold titsD4 at hq
    have key : (2 * (a : ℤ) - d) ^ 2 + (2 * (b : ℤ) - d) ^ 2 + (2 * (c : ℤ) - d) ^ 2
        + (d : ℤ) ^ 2 = 4 := by nlinarith
    have hd : d ≤ 2 := by
      by_contra! h
      have : (3 : ℤ) ≤ d := by exact_mod_cast h
      nlinarith [sq_nonneg (2 * (a : ℤ) - d), sq_nonneg (2 * (b : ℤ) - d),
        sq_nonneg (2 * (c : ℤ) - d)]
    have ha : a ≤ 2 := by
      by_contra! h
      have : (3 : ℤ) ≤ a := by exact_mod_cast h
      have : (d : ℤ) ≤ 2 := by exact_mod_cast hd
      nlinarith [sq_nonneg (2 * (b : ℤ) - d), sq_nonneg (2 * (c : ℤ) - d), sq_nonneg (d : ℤ)]
    have hb : b ≤ 2 := by
      by_contra! h
      have : (3 : ℤ) ≤ b := by exact_mod_cast h
      have : (d : ℤ) ≤ 2 := by exact_mod_cast hd
      nlinarith [sq_nonneg (2 * (a : ℤ) - d), sq_nonneg (2 * (c : ℤ) - d), sq_nonneg (d : ℤ)]
    have hc : c ≤ 2 := by
      by_contra! h
      have : (3 : ℤ) ≤ c := by exact_mod_cast h
      have : (d : ℤ) ≤ 2 := by exact_mod_cast hd
      nlinarith [sq_nonneg (2 * (a : ℤ) - d), sq_nonneg (2 * (b : ℤ) - d), sq_nonneg (d : ℤ)]
    clear key
    interval_cases a <;> interval_cases b <;> interval_cases c <;> interval_cases d <;>
      simp_all
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;> simp [titsD4]

-- Projectives of 1 → 2 → 3 are 111, 011, 001, so dim A = 3 + 2 + 1 = 6.
example : (3 + 2 + 1 : ℕ) = 6 := by decide
-- Knitting 1 → 2 → 3 by the mesh rule.
example : (![0, 1, 1] - ![0, 0, 1] : Fin 3 → ℤ) = ![0, 1, 0] := by decide
example : (![1, 1, 1] + ![0, 1, 0] - ![0, 1, 1] : Fin 3 → ℤ) = ![1, 1, 0] := by decide
example : (![1, 1, 0] - ![0, 1, 0] : Fin 3 → ℤ) = ![1, 0, 0] := by decide
-- Injectives stop the knitting: the mesh rule at 111, 110, 100 gives negative vectors.
example : (![1, 1, 0] - ![1, 1, 1] : Fin 3 → ℤ) = ![0, 0, -1] := by decide
example : (![1, 0, 0] - ![1, 1, 0] : Fin 3 → ℤ) = ![0, -1, 0] := by decide
example : (0 - ![1, 0, 0] : Fin 3 → ℤ) = ![-1, 0, 0] := by decide
-- Dimension vectors add along 0 → 010 → 110 → 100 → 0 and 0 → 001 → 011 → 010 → 0.
example : (![0, 1, 0] + ![1, 0, 0] : Fin 3 → ℤ) = ![1, 1, 0] := by decide
example : (![0, 0, 1] + ![0, 1, 0] : Fin 3 → ℤ) = ![0, 1, 1] := by decide
-- The mesh at the centre of D₄: 1001 + 0101 + 0011 - 0001 = 1112.
example : (![1, 0, 0, 1] + ![0, 1, 0, 1] + ![0, 0, 1, 1] - ![0, 0, 0, 1] : Fin 4 → ℤ)
    = ![1, 1, 1, 2] := by decide
-- Tits form values: q(1, 1, 0) = 1 on A₃, and q(1, 1, 1, 2) = 1 on D₄.
example : titsA3 1 1 0 = 1 := by decide
example : titsD4 1 1 1 2 = 1 := by decide
-- Hom-counting: dim Hom(011, 110) = 1 + 1 - 1 = 1; orbit sizes 3 + 2 + 1 = 6; D₄ has 4 · 3 = 12.
example : (1 + 1 - 1 : ℤ) = 1 := by decide
example : (3 + 2 + 1 : ℕ) = 6 ∧ (4 * 3 : ℕ) = 12 := by decide

open AuslanderReiten in
#print axioms factor_through_injective
open AuslanderReiten in
#print axioms bijective_or_nilpotent
open AuslanderReiten in
#print axioms bijective_of_comp_eq
open AuslanderReiten in
#print axioms almost_split_sequence_unique
#print axioms a3_positive_roots
#print axioms d4_positive_roots
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'AuslanderReiten.factor_through_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuslanderReiten.bijective_or_nilpotent' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuslanderReiten.bijective_of_comp_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuslanderReiten.almost_split_sequence_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'a3_positive_roots' depends on axioms: [propext, Classical.choice, Quot.sound]
'd4_positive_roots' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: how many indecomposables has $`1 \to 2 \to 3 \to 4`$?** Set `D4` to `[(0, 1), (1, 2), (2, 3)]`. The run prints 10 modules and 10 positive roots, in orbits of sizes 1, 2, 3 and 4. Then the assert that wants 12 stops it.
> - **Guess first: the count for $`E_6`$.** Set `D4` to `[(0, 1), (1, 2), (2, 3), (3, 4), (2, 5)]`. Knitting gives 36 modules, the 36 positive roots of $`E_6`$, and D Tr agrees on all 30 meshes. Then the assert that wants 12 stops the run.
> - **Guess first: a star with four arms.** Set `D4` to `[(0, 4), (1, 4), (2, 4), (3, 4)]`. This is not Dynkin. The knitting stops only at the cap, with 41 modules, and the centre's orbit climbs `00001`, `11113`, `22225`, `33337`, …; the assert that wants 12 stops the run.
> - **Guess first: three arrows in place of two.** Set `K2` to `[(0, 1), (0, 1), (0, 1)]`. Knitting gives `13`, `01`, `38`, then (8, 21), (21, 55), (55, 144): every other Fibonacci number. Then the Kronecker assert stops the run.

---

## The usual mistake

> [!warning]
> **Knitting past an injective.** The mesh rule describes a sequence that starts at X, and an injective starts none. Applied at `111` it gives $`(0, 0, -1)`$, which is no module. Knitting must know where to stop: either list the injectives in advance (the paths ending at each vertex) or stop at the first non-positive vector, and check one against the other.
>
> Smaller traps:
> - **Leaving out a middle summand.** Dropping `010` at `011` gives `100` in place of `110`, 5 modules, and `010` called injective.
> - **Reading the formula backwards.** Maps from $`\tau M`$ into N, in place of N into $`\tau M`$, get 8 of the 36 pairs wrong.
> - **Expecting the knitting to stop.** Only Dynkin quivers stop; the Kronecker quiver knits `23`, `34`, … for ever.

---

## Where you meet it in real life

- **Topological data analysis.** A persistence module is a representation of $`1 \to 2 \to \dots \to n`$, and its indecomposables are the bars of a barcode. The Auslander–Reiten quiver lays the bars out by their endpoints, and the Hom-counting rule says which bars map to which.
- **Cluster algebras and frieze patterns.** The Auslander–Reiten quiver of a Dynkin quiver is the skeleton of its cluster category. Conway and Coxeter's frieze patterns are knitting with multiplication: each mesh obeys $`ad - bc = 1`$.
- **Quantum groups.** Ringel built the positive half of a quantum group from the modules of a Dynkin quiver ([The quantum group U_q(sl_2)](11-quantum-group-uq-sl2.md)).
- **Algebraic geometry.** Over a simple surface singularity such as $`x^2 + y^2 + z^{n+1} = 0`$, the Auslander–Reiten quiver of the Cohen–Macaulay modules is the extended Dynkin diagram (for this surface, $`\tilde{A}_n`$) with each edge replaced by a pair of opposite arrows (Auslander, 1986).

> **Say it back**
> An irreducible map is a basic step between indecomposables, not a composite of shorter ones. An almost split sequence 0 → τN → E → N → 0 collects every basic step into N in its middle term; it exists for each indecomposable non-projective N over a finite-dimensional algebra, and it is unique. The translate τ = D Tr comes from a projective presentation; over a path algebra it is the kernel of a map between injectives. Dimension vectors add along each sequence, so the mesh rule knits a Dynkin quiver's whole picture from its projectives: six modules for 1 → 2 → 3, twelve for D_4. The picture then gives every Hom, and every gluing by Ext¹(M, N) = D Hom(N, τM).

---

## What this builds on

- [Quivers and path algebras](01-quivers-and-path-algebras.md): representations, the path algebra, and the projectives $`P_i`$ as paths starting at i.
- [Bound quiver algebras](02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md): why every finite-dimensional algebra is close to a path algebra, so this theory covers them all.
- [Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md): the indecomposables of a Dynkin quiver as positive roots, and the reflection functors that τ assembles into the Coxeter functor.
- [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md): gluings as $`\mathrm{Ext}^1`$, the group the Auslander–Reiten formula computes.
- [Local rings and Krull-Schmidt](../12-Noncommutative%20Rings/09-noncommutative-local-rings-and-krull-schmidt.md): unique splitting into indecomposables, and the local endomorphism rings that make the radical and uniqueness work.
- [Dual spaces](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/02-dual-spaces.md): the duality D that turns the transpose into the translate.

---

## Where this goes next

- [Tilting in outline](06-tilting-modules-and-derived-equivalences-in-outline.md): the next card. It uses $`\tau^{-1}`$ of a simple projective to build a tilting module, which turns the arrows of a quiver round and keeps the derived category.

The question this card leaves open: when knitting never stops, as for the Kronecker quiver, what do the components that hold no projective and no injective look like?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Auslander, Reiten and Smalø, [*Representation Theory of Artin Algebras*](https://doi.org/10.1017/CBO9780511623608) (Cambridge Studies in Advanced Mathematics 36, 1995): the transpose, the Auslander–Reiten formula (chapter IV), almost split sequences and irreducible maps (chapter V), and the Auslander–Reiten quiver (chapter VII).
- Assem, Simson and Skowroński, [*Elements of the Representation Theory of Associative Algebras*, Vol. 1](https://doi.org/10.1017/CBO9780511614309) (LMS Student Texts 65, Cambridge, 2006): chapter IV, with knitting of the quivers of hereditary algebras and Auslander's theorem.
- Schiffler, [*Quiver Representations*](https://doi.org/10.1007/978-3-319-09204-1) (CMS Books in Mathematics, Springer, 2014): chapter 3, the knitting algorithm and Hom by hammocks for Dynkin quivers.
- Auslander and Reiten, [Representation theory of Artin algebras III: almost split sequences](https://doi.org/10.1080/00927877508822046), Communications in Algebra 3 (1975) 239–294: the existence theorem.
- Auslander, [Representation theory of Artin algebras II](https://doi.org/10.1080/00927877409412807), Communications in Algebra 1 (1974) 269–310: the first Brauer–Thrall conjecture and Auslander's theorem on bounded components.
