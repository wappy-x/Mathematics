# Tilting in outline: a tilting module T over a finite-dimensional algebra A gives a new algebra End(T) with the same derived category, and turning one arrow of a quiver around is the simplest case

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → Tilting in outline

---

## General Overview

Take the quiver $`1 \to 2`$: two dots and one arrow. A representation of it is two vector spaces over the rationals $`\mathbb{Q}`$ and one linear map $`V_1 \to V_2`$ ([Quivers and path algebras](01-quivers-and-path-algebras.md)). Every representation is a direct sum of three indecomposable kinds (pieces that do not split further). Each is named by its dimension vector, the dimension at dot 1 and then at dot 2: `10`, `01` and `11`. They are the modules over the path algebra $`A`$ (the algebra whose basis is the paths of the quiver). Here $`A`$ is the 3-dimensional algebra of upper triangular 2 by 2 matrices.

Turn the arrow round, $`2 \to 1`$, and there are again three: `10`, `01` and `11`. The two module categories differ. On $`1 \to 2`$ the module `01` sits inside `11` as its bottom layer; on $`2 \to 1`$ it sits on top as a quotient. Yet one module, $`T = `$ `11` $`\oplus`$ `10`, translates between them. It sends `10` to `11` and `11` to `10`, and sends `01` to `01` moved one step sideways, into the next degree of a complex (a chain of modules joined by maps, each in its own numbered degree).

With that sideways step allowed, the two algebras are the same: they have equivalent derived categories ([Derived categories](../10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md)). A derived category is the setting where complexes live and a gluing of modules becomes a map one degree up. Such a T is a **tilting module**, and its algebra of self-maps, composed in the opposite order, is the path algebra of the reversed quiver.

**A tilting module T over a finite-dimensional algebra A is a module of projective dimension at most 1, with no self-extensions and as many indecomposable summands as A has simple modules; the opposite B of its endomorphism algebra has the same bounded derived category as A, the modules on each side split into matched halves, and at a sink of a quiver the simplest such T turns the arrows round.**

**What kind of fact this is:** a definition and four theorems. The match between the simplest tilt and turning arrows round is proved in Why it works. The Brenner–Butler, Happel and Rickard theorems are stated with key steps and sources; the checks test them on the 2-dot and 3-dot quivers by exact linear algebra.

### The picture: one module, two halves, one shift

```mermaid
flowchart LR
    subgraph A["modules over A: 1 → 2"]
        A11["11 = P1"]
        A10["10 = S1"]
        A01["01 = S2"]
    end
    subgraph B["modules over B: 2 → 1"]
        B10["10"]
        B11["11"]
        B01["01, one degree up"]
    end
    A11 -->|"Hom(T, −)"| B10
    A10 -->|"Hom(T, −)"| B11
    A01 -->|"Ext¹(T, −), shifted"| B01
```

T sees the top two modules through its maps. The bottom one receives no maps from T, and T sees it through gluings instead, one degree up. Nothing is lost.

---

## The formula

Carried over from earlier cards:

- A **finite-dimensional algebra** $`A`$ over a field k is a ring that is also a finite-dimensional vector space over k; here $`k = \mathbb{Q}`$. $`\mathrm{mod}\, A`$ is its category of finite-dimensional modules.
- $`P_i`$, $`S_i`$ and $`I_i`$ are the indecomposable projective, simple and injective modules at vertex i ([Quivers and path algebras](01-quivers-and-path-algebras.md)). For $`1 \to 2`$: $`P_1 = I_2 =`$ `11`, $`P_2 = S_2 =`$ `01`, $`S_1 = I_1 =`$ `10`.
- $`\tau^{-1}`$, the inverse Auslander–Reiten translate: the almost split sequence that starts at X ends at $`\tau^{-1}X`$ ([Auslander-Reiten theory](05-auslander-reiten-sequences-and-the-ar-quiver.md)).
- The **projective dimension** $`\mathrm{pd}\, M`$ is the length of the shortest resolution of M by projective modules. A path algebra is **hereditary**: every module has $`\mathrm{pd} \le 1`$ ([Global dimension](../13-Ring%20Constructions/08-global-dimension-of-rings.md)).
- $`\mathrm{Ext}^1_A(M, N)`$ counts the ways to glue N under M ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md)).
- $`D^b(\mathrm{mod}\, A)`$, the bounded derived category: bounded complexes of modules, with quasi-isomorphisms (maps that give the same cohomology) made invertible ([Derived categories](../10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md)). $`[n]`$ shifts a complex n places left, so a module N placed in degree 1 is $`N[-1]`$. It is triangulated ([Triangulated categories](../10-Derived%20Functors%20and%20Derived%20Categories/10-triangulated-categories.md)).

New here, in words first. A module $`T`$ over $`A`$ is a **(classical) tilting module** when it passes three tests:

```math
\text{(T1)}\ \ \mathrm{pd}_A T \le 1, \qquad \text{(T2)}\ \ \mathrm{Ext}^1_A(T, T) = 0, \qquad \text{(T3)}\ \ T \text{ has } n \text{ pairwise non-isomorphic indecomposable summands, } n = \#\{\text{simple } A\text{-modules}\}
```

**Read it aloud:** T has a projective resolution of length at most one, cannot be glued to itself, and has as many different building blocks as A has simple modules.

$`A`$ itself passes, with summands the n modules $`P_i`$. A tilting module is a replacement set of building blocks, and its self-maps make the new algebra:

```math
B = \mathrm{End}_A(T)^{\mathrm{op}}, \qquad \mathrm{Hom}_A(T, M) \ \text{is a } B\text{-module for every } A\text{-module } M
```

The "op" (opposite ring, multiplication reversed) is there because $`B`$ acts on $`\mathrm{Hom}_A(T, M)`$ by composing on the right.

A **torsion pair** in $`\mathrm{mod}\, A`$ is two classes of modules $`(\mathcal{T}, \mathcal{F})`$, the torsion and torsion-free classes. No nonzero map runs from $`\mathcal{T}`$ to $`\mathcal{F}`$. Every module M sits in one short exact sequence $`0 \to tM \to M \to M/tM \to 0`$ with $`tM`$ in $`\mathcal{T}`$ and $`M/tM`$ in $`\mathcal{F}`$. A tilting module makes one:

```math
\mathcal{T}(T) = \{M : \mathrm{Ext}^1_A(T, M) = 0\}, \qquad \mathcal{F}(T) = \{M : \mathrm{Hom}_A(T, M) = 0\}
```

$`\mathcal{T}(T)`$ is also $`\mathrm{Gen}\, T`$, the quotients of sums of copies of T. On the $`B`$ side, $`\mathcal{X}(T) = \{N : N \otimes_B T = 0\}`$ and $`\mathcal{Y}(T) = \{N : \mathrm{Tor}^B_1(N, T) = 0\}`$, where Tor is the derived tensor product's first term.

**The Brenner–Butler theorem** (1980). For a tilting module T:

```math
\mathrm{Hom}_A(T, -)\colon \mathcal{T}(T) \xrightarrow{\ \sim\ } \mathcal{Y}(T), \qquad \mathrm{Ext}^1_A(T, -)\colon \mathcal{F}(T) \xrightarrow{\ \sim\ } \mathcal{X}(T)
```

**Read it aloud:** maps out of T match A's torsion modules with B's torsion-free ones, and gluings out of T match A's torsion-free modules with B's torsion ones. The inverses are $`- \otimes_B T`$ and $`\mathrm{Tor}^B_1(-, T)`$.

**Happel's theorem** (1987). The two halves glue into one equivalence of triangulated categories:

```math
R\mathrm{Hom}_A(T, -)\colon D^b(\mathrm{mod}\, A) \xrightarrow{\ \sim\ } D^b(\mathrm{mod}\, B), \qquad \text{inverse } - \otimes^{L}_B T
```

**Read it aloud:** derived maps out of T are an equivalence of bounded derived categories. A torsion module goes to $`\mathrm{Hom}_A(T, M)`$ in degree 0; a torsion-free one goes to $`\mathrm{Ext}^1_A(T, M)[-1]`$, in degree 1.

**The APR tilt** (Auslander, Platzeck and Reiten, 1979). If $`P_k`$ is simple projective, as at a sink k of a quiver (a vertex no arrow leaves), and not injective (at least one arrow enters k), then

```math
T = \Big(\bigoplus_{i \ne k} P_i\Big) \oplus \tau^{-1} P_k
```

is tilting, and for a quiver $`Q`$ the algebra $`B`$ is the path algebra of $`Q`$ with every arrow at k reversed. On dimension vectors $`\mathrm{Hom} - \mathrm{Ext}`$ is the reflection $`s_k`$:

```math
s_k(d)_k = \sum_{i \to k} d_i - d_k, \qquad s_k(d)_j = d_j \ (j \ne k)
```

In the example, $`k = 2`$, $`T = P_1 \oplus \tau^{-1} P_2 =`$ `11` $`\oplus`$ `10`, and $`s_2(d_1, d_2) = (d_1, d_1 - d_2)`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`A`$, $`B`$ | the field; the algebra; $`\mathrm{End}_A(T)^{\mathrm{op}}`$ | $`\mathbb{Q}`$; path algebra of $`1 \to 2`$; of $`2 \to 1`$ | bigger quiver, bigger algebras, same rule |
| $`Q`$, $`i \to k`$, $`n`$ | a quiver; an arrow; the number of vertices | $`1 \to 2`$, n = 2 | more vertices, more summands needed in T |
| $`M`$, `d1 d2` | a module; its dimension vector | `10`, `01`, `11` | — |
| $`P_i`$, $`S_i`$, $`I_i`$ | projective, simple, injective at vertex i | $`P_1 =`$ `11`, $`S_2 = P_2 =`$ `01` | — |
| $`\tau`$, $`\tau^{-1}`$ | the AR translate and its inverse | $`\tau^{-1} P_2 = S_1 =`$ `10` | — |
| $`T`$, $`T_i`$ | the tilting module and its summands | `11` $`\oplus`$ `10` | — |
| $`\mathrm{pd}`$ | projective dimension | $`\mathrm{pd}\, S_1 = 1`$ | above 1, (T1) fails |
| $`\mathrm{Hom}`$, $`\mathrm{Ext}^1`$, $`\otimes_B`$, $`\mathrm{Tor}^B_1`$, $`\delta`$ | maps; gluings; tensor over B and its first derived term; Ringel's map whose kernel is Hom and cokernel Ext | $`\mathrm{Ext}^1(S_1, S_2) = 1`$ | a self-gluing breaks (T2) |
| $`\mathcal{T}, \mathcal{F}`$; $`\mathcal{X}, \mathcal{Y}`$; $`\mathrm{Gen}\, T`$, $`tM`$ | torsion and torsion-free classes over A; over B; quotients of sums of copies of T; the torsion part of M | torsion `10`, `11`; torsion-free `01` | — |
| $`D^b`$, $`[n]`$, $`R\mathrm{Hom}`$ | bounded derived category; shift; derived Hom | `01` goes to `01`$`[-1]`$ | — |
| $`\langle x, y\rangle`$, $`s_k`$ | Euler form; reflection at vertex k | $`\langle x, y\rangle = x_1 y_1 + x_2 y_2 - x_1 y_2`$; $`s_2`$ | — |
| $`C`$, $`E`$, $`\Phi`$ | path-count (Cartan) matrix; $`E = C^{-1}`$; Coxeter matrix $`-C E^{\mathsf{T}}`$ | characteristic polynomial $`x^2 + x + 1`$ | — |

### When it holds

- **T has projective dimension at most 1.** Then Hom and $`\mathrm{Ext}^1`$ out of T are the only nonzero terms, and two halves cover everything. With $`\mathrm{pd}\, T = 2`$ a third piece, $`\mathrm{Ext}^2`$, appears, and a tilting complex (Step 7) is needed. Over a path algebra every module passes.
- **T has no self-extensions.** Then T is a projective object of its own torsion class, so $`\mathrm{Hom}(T, -)`$ is exact there. Over $`1 \to 2`$, $`T = S_1 \oplus S_2`$ has $`\mathrm{Ext}^1(S_1, S_2) = 1`$, and its endomorphism algebra $`\mathbb{Q} \times \mathbb{Q}`$ is not derived equivalent to $`A`$.
- **T has n different summands.** Then T builds the whole derived category. $`T = P_1`$ alone has $`\mathrm{End}(T) = \mathbb{Q}`$, with one simple module against A's two.
- **The tilt is at a simple projective.** At a non-simple projective, $`\tau^{-1}`$ makes a module that glues to the others: on $`1 \to 2 \to 3`$, $`\tau^{-1}P_2`$ is `110`, and $`\mathrm{Ext}^1`$ from `110` to $`P_3`$ is 1.
- **The algebra is finite-dimensional over a field.** The proofs use finite length and duality over k. Over general rings tilting needs more care.

---

## Why it works

### Step 0: change the building blocks, keep the bookkeeping

The module $`A = \bigoplus P_i`$ is the standard set of building blocks: $`\mathrm{Hom}_A(A, M) = M`$ reads any module off directly. A tilting module swaps one block for another. Most modules are still seen by maps out of the new blocks. The rest receive no maps from T, and are seen by gluings out of T instead.

Maps live in degree 0 and gluings in degree 1. A module category holds only degree 0, so Brenner–Butler gives two half-equivalences. The derived category holds both degrees, so Happel's theorem gives a whole equivalence.

### Step 1: T = 11 ⊕ 10 is tilting

- **(T1)** The almost split sequence $`0 \to P_2 \to P_1 \to S_1 \to 0`$, that is $`0 \to`$ `01` $`\to`$ `11` $`\to`$ `10` $`\to 0`$, is a projective resolution of $`S_1`$ of length 1. $`P_1`$ is projective. So $`\mathrm{pd}\, T = 1`$.
- **(T2)** $`\mathrm{Ext}^1(P_1, -) = 0`$ since $`P_1`$ is projective. $`\mathrm{Ext}^1(S_1, S_1) = 0`$: a gluing needs a space at vertex 2 to receive the arrow, and $`S_1`$ has none. $`\mathrm{Ext}^1(S_1, P_1) = 0`$: there is one possible arrow map, but a change of basis at vertex 1 removes it, so every such gluing splits. The checks find all four Ext groups 0.
- **(T3)** Two summands, two vertices.

The checks compute Hom and Ext as the kernel and cokernel of Ringel's map $`\delta`$, one linear map per pair of modules ([Quivers and path algebras](01-quivers-and-path-algebras.md), Step 5): one rank gives both.

### Step 2: B is the reversed quiver

The maps between the summands are:

| from \ to | $`P_1 =`$ `11` | $`S_1 =`$ `10` |
| --- | --- | --- |
| `11` | 1 (identity) | 1 (the quotient map) |
| `10` | 0 | 1 (identity) |

So $`\mathrm{End}_A(T)`$ has dimension 3, with one non-identity map $`f\colon P_1 \to S_1`$. The B-module $`\mathrm{Hom}_A(T, M)`$ has one space per summand: $`\mathrm{Hom}(P_1, M)`$ at vertex 1 and $`\mathrm{Hom}(S_1, M)`$ at vertex 2. Composing with f sends the second space to the first. So B's arrow runs $`2 \to 1`$.

### Step 3: the torsion pair

Over $`A`$, a module is torsion when $`\mathrm{Ext}^1(T, M) = 0`$ and torsion-free when $`\mathrm{Hom}(T, M) = 0`$.

| M | Hom(T, M) | Ext¹(T, M) | class |
| --- | --- | --- | --- |
| `10` | `11` | `00` | torsion |
| `01` | `00` | `01` | torsion-free |
| `11` | `10` | `00` | torsion |

Each entry lists the value for $`T_1 = P_1`$, then for $`T_2 = S_1`$. Both torsion modules are quotients of $`T`$. `01` is not: it sits inside `11`, but no nonzero map from T reaches it, $`\mathrm{Hom}(T,`$ `01`$`) =`$ `00`, so it is no quotient of a sum of copies of T. Every indecomposable falls on exactly one side.

### Step 4: Brenner–Butler, on the example

The Hom column gives B-modules with dimension vectors `11` and `10`. The Ext column gives `01`. Those are B's three indecomposables, each once. The checks confirm each is a brick (its only self-maps are scalars). That holds over either orientation; what pins B to $`2 \to 1`$ is the Euler-form test of Step 5.

On the B side, $`\mathcal{Y}(T)`$ holds `10` and `11`, and $`\mathcal{X}(T)`$ holds `01`. Over $`2 \to 1`$, vertex 2 is a source, so `01` is the simple injective. It maps to nothing in $`\mathcal{Y}`$: the checks find the Hom spaces from `01` to `10` and to `11` add up to 0. The torsion pair has flipped sides: the simple that sat at the bottom over A sits at the top over B.

<details>
<summary>Key steps of the Brenner–Butler theorem</summary>

**Maps out of T on the torsion side.** Each M in $`\mathcal{T}(T)`$ is a quotient of some $`T^a`$. Choose the map $`T^a \to M`$ from a basis of $`\mathrm{Hom}(T, M)`$, so every map $`T \to M`$ lifts through it. The long exact sequence of $`\mathrm{Hom}(T, -)`$ then forces the kernel K to have $`\mathrm{Ext}^1(T, K) = 0`$, so K is again in $`\mathcal{T}(T)`$. So M has a presentation $`T^b \to T^a \to M \to 0`$ by copies of T.

**Full faithfulness.** $`\mathrm{Hom}_A(T, -)`$ sends T to $`B`$ itself and keeps this presentation exact, because the kernel has no $`\mathrm{Ext}^1`$ from T. Maps between presentations are matrices over $`\mathrm{End}(T)`$, so Hom out of T is an equivalence onto its image, which is $`\mathcal{Y}(T)`$. This is the argument of [Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md), run only on the modules T generates.

**The other half.** For M in $`\mathcal{F}(T)`$, glue copies of T on top of M until no gluing from T is left. Hom out of T then turns $`\mathrm{Ext}^1(T, M)`$ into a cokernel of B-modules, and the same argument gives the second equivalence.

**Counting.** (T3) is used to show that T generates enough: there is an exact $`0 \to A \to T' \to T'' \to 0`$ with $`T'`$ and $`T''`$ sums of copies of T. In the example it is $`0 \to`$ `01` $`\oplus`$ `11` $`\to`$ `11` $`\oplus`$ `11` $`\to`$ `10` $`\to 0`$: the resolution of $`S_1`$ with an identity map on `11` added. Full details: Assem, Simson and Skowroński, chapter VI.

</details>

### Step 5: Happel's theorem, and the number it keeps

View T as a complex in degree 0. In $`D^b(\mathrm{mod}\, A)`$, $`\mathrm{Hom}(T, T[i]) = \mathrm{Ext}^i(T, T)`$ is zero for $`i \ne 0`$, by (T1) and (T2). The functor sends T to B, whose shifts also have no maps between them. The functor is a triangle functor: it keeps triangles, the derived category's version of short exact sequences. Such a functor, fully faithful on the shifts of one object, stays fully faithful on everything built from that object. Building means taking cones, shifts and summands (the five lemma, applied to triangles).

T builds A, by the sequence $`0 \to A \to T' \to T'' \to 0`$ of Step 4 read as a triangle. A builds all of $`D^b(\mathrm{mod}\, A)`$, because a path algebra has global dimension at most 1. On the other side B builds $`D^b(\mathrm{mod}\, B)`$ in the same way, because B also has finite global dimension. This is the shape of Happel's proof (Happel 1988, chapter III). In the example, `01` goes to `01`$`[-1]`$.

A derived equivalence keeps every Hom and Ext, so it keeps the **Euler form** $`\langle M, N\rangle = \sum_i (-1)^i \dim \mathrm{Ext}^i(M, N)`$. For a quiver it depends only on the dimension vectors x of M and y of N:

```math
\langle x, y\rangle_Q = \sum_i x_i y_i - \sum_{a\colon i \to j} x_i y_j
```

so $`\langle x, y\rangle_A = x_1 y_1 + x_2 y_2 - x_1 y_2`$ and $`\langle x, y\rangle_B = x_1 y_1 + x_2 y_2 - x_2 y_1`$. The equivalence acts on dimension vectors by $`[M] \mapsto [\mathrm{Hom}(T, M)] - [\mathrm{Ext}^1(T, M)]`$, which is $`s_2`$. The checks test $`\langle s_2 x, s_2 y\rangle_B = \langle x, y\rangle_A`$ on all 625 pairs in $`[-2, 2]^2`$: every one holds.

### Step 6: the APR tilt is the BGP reflection

At a sink k with arrows $`i \to k`$, the almost split sequence starting at the simple projective $`P_k`$ is

```math
0 \to P_k \to \bigoplus_{i \to k} P_i \to \tau^{-1} P_k \to 0
```

Apply $`\mathrm{Hom}_A(-, M)`$. Since $`\mathrm{Hom}(P_i, M) = M_i`$ and each $`P_i`$ is projective, the long exact sequence is

```math
0 \to \mathrm{Hom}(\tau^{-1} P_k, M) \to \bigoplus_{i \to k} M_i \xrightarrow{\ (M_a)\ } M_k \to \mathrm{Ext}^1(\tau^{-1} P_k, M) \to 0
```

**Read it aloud:** at the new vertex, maps out of $`\tau^{-1}P_k`$ are the kernel of the arrows into k, and gluings out of it are the cokernel.

That kernel is exactly what the Bernstein–Gelfand–Ponomarev reflection functor $`S_k^+`$ puts at vertex k ([Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md)). At every other vertex Hom gives back $`M_i`$. So Hom out of T is $`S_k^+`$, and kernel minus cokernel is $`\sum_{i \to k} d_i - d_k`$, the reflection $`s_k`$. The one module $`S_k^+`$ kills is $`S_k`$; the derived equivalence keeps it, one degree up.

**The house example.** On $`1 \to 2 \to 3`$, vertex 3 is a sink and $`P_3 = S_3 =`$ `001`. The almost split sequence $`0 \to`$ `001` $`\to`$ `011` $`\to`$ `010` $`\to 0`$ gives $`\tau^{-1}P_3 =`$ `010`, so $`T = `$ `111` $`\oplus`$ `011` $`\oplus`$ `010`.

| M | Hom(T, M) | Ext¹(T, M) | $`s_3(M)`$ |
| --- | --- | --- | --- |
| `100` | `100` | `000` | (1, 0, 0) |
| `010` | `011` | `000` | (0, 1, 1) |
| `001` | `000` | `001` | (0, 0, −1) |
| `110` | `111` | `000` | (1, 1, 1) |
| `011` | `010` | `000` | (0, 1, 0) |
| `111` | `110` | `000` | (1, 1, 0) |

Five modules are torsion and `001` is torsion-free. The six images are the six indecomposables of $`1 \to 2 \leftarrow 3`$, whose path algebra has dimension 5 (3 vertices, 2 arrows), matching $`\mathrm{End}(T)`$. The Euler forms agree on all 15625 pairs in $`[-2, 2]^3`$.

### Step 7: Rickard's theorem, tilted algebras, and orientations

**Rickard's Morita theorem for derived categories** (1989). For finite-dimensional algebras A and B, $`D^b(\mathrm{mod}\, A)`$ and $`D^b(\mathrm{mod}\, B)`$ are equivalent as triangulated categories exactly when $`B \cong \mathrm{End}(T)^{\mathrm{op}}`$ for a **tilting complex** T. That is a bounded complex of finitely generated projective A-modules with $`\mathrm{Hom}(T, T[i]) = 0`$ for $`i \ne 0`$, which builds all such complexes by cones, shifts and summands.

A progenerator (a finitely generated projective module that generates every module) placed in degree 0 is a tilting complex. So Morita's theorem is the case with no shifts. A tilting module enters through its projective resolution, a tilting complex with two terms.

**Tilted algebras.** $`\mathrm{End}_A(T)^{\mathrm{op}}`$ for a tilting module over a path algebra is a **tilted algebra** (Happel and Ringel, 1982). It need not be a path algebra. On $`1 \to 2 \to 3`$, $`T = `$ `001` $`\oplus`$ `111` $`\oplus`$ `100` is tilting (all nine Ext groups are 0). Its maps run `001` $`\to`$ `111` $`\to`$ `100`, one each, but there is no map from `001` to `100`, so the composite is zero. $`\mathrm{End}(T)`$ has dimension 5, not the 6 of a path with two arrows: one relation. Tilted algebras have global dimension at most 2 (ASS, chapter VIII), so they sit one step past hereditary.

**Orientations.** On a tree, any orientation of the arrows reaches any other by reflections at sinks. Each step is an APR tilt, so all orientations of a tree give derived equivalent path algebras (Happel 1988). The **Coxeter polynomial** is a derived invariant that tests this. It is the characteristic polynomial of $`\Phi = -C E^{\mathsf{T}}`$, where $`C_{ij}`$ counts paths from i to j and $`E = C^{-1}`$ holds the Euler form. The checks find $`x^3 + x^2 + x + 1`$ for all three orientations of $`A_3`$, and $`x^2 + x + 1`$ for both of $`A_2`$, against $`(x + 1)^2`$ for $`\mathbb{Q} \times \mathbb{Q}`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the tilting module | $`P_1 \oplus \tau^{-1} P_2`$ | `11` $`\oplus`$ `10` |
| (T1) | $`0 \to`$ `01` $`\to`$ `11` $`\to`$ `10` $`\to 0`$ | $`\mathrm{pd}\, T = 1`$ |
| (T2) | four Ext groups between summands | total 0 |
| (T3) | summands against vertices | 2 = 2 |
| End(T) | Hom table: 1 + 1 + 0 + 1 | dimension 3, quiver $`2 \to 1`$ |
| `11` | $`s_2(1, 1) = (1, 1 - 1)`$ | Hom = `10`, torsion |
| `10` | $`s_2(1, 0) = (1, 1 - 0)`$ | Hom = `11`, torsion |
| `01` | $`s_2(0, 1) = (0, 0 - 1)`$ | Ext = `01`, torsion-free, shifted |
| Euler form | $`\langle s_2 x, s_2 y\rangle_B`$ against $`\langle x, y\rangle_A`$ | 625 of 625 agree |
| Coxeter | $`\Phi`$ for $`1 \to 2`$ and $`2 \to 1`$ | **both $`x^2 + x + 1`$** |

**$`T = P_1 \oplus S_1`$ is tilting, and $`\mathrm{End}(T)^{\mathrm{op}}`$ is the path algebra of the reversed quiver $`2 \to 1`$.** The three modules over $`1 \to 2`$ go to the three over $`2 \to 1`$: two by Hom, and one by Ext one degree up. Turning the arrow round changes the module category and keeps the derived category.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| $`T = S_1 \oplus S_2`$ | $`\mathrm{Ext}^1(S_1, S_2) = 1`$; $`\mathrm{End}(T) = \mathbb{Q} \times \mathbb{Q}`$, Coxeter $`(x + 1)^2`$ | T glues to itself: (T2) fails, no derived equivalence |
| APR at the non-simple $`P_2`$ on $`1 \to 2 \to 3`$ | $`T = `$ `111` $`\oplus`$ `001` $`\oplus`$ `110`; $`\mathrm{Ext}^1`$ from `110` to `001` is 1 | $`\tau^{-1}P_2`$ glues onto $`P_3`$ |
| $`T = P_1`$ alone | 1 summand against 2 vertices; $`\mathrm{End}(T) = \mathbb{Q}`$, dimension 1 | (T3) fails: T does not generate |
| $`\mathrm{Hom}(T, -)`$ taken as the whole story | $`\mathrm{Hom}(T,`$ `01`$`) =`$ `00` | `01` survives only as $`\mathrm{Ext}^1 =`$ `01`, one degree up |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. A representation is a dimension per vertex and a 0/1 matrix per arrow. Hom and Ext come from the rank of Ringel's map $`\delta`$, found by exact integer row reduction. Four independent roads meet:

- Hom and Ext of real representations, from the rank of $`\delta`$.
- The reflection formula $`s_k`$, asserted against Hom minus Ext for every indecomposable.
- The Euler forms of A and B, compared on every pair in a box.
- Coxeter polynomials from path counts, with $`EC = I`$ checked on the way and the $`A_n`$ answer $`1 + x + \dots + x^n`$ asserted.

### Python

```python
# Tilting in outline -- the check behind the card.  Nothing is imported.  Field Q.
# A representation of a quiver is a dimension per vertex and a matrix per arrow.  Hom and
# Ext^1 come from one linear map (Ringel's exact sequence), its rank found by exact integer
# row reduction.  Roads: Hom/Ext of real representations; the BGP reflection formula on
# dimension vectors; the Euler form carried isometrically from A to B; Coxeter polynomials.
def gcd(a, b):
    while b:
        a, b = b, a % b
    return abs(a)
def rank(rows):                                  # exact rank over Q, integer arithmetic only
    rows, r = [list(x) for x in rows if any(x)], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c]:
                a, b = rows[r][c], rows[i][c]
                rows[i] = [a * x - b * y for x, y in zip(rows[i], rows[r])]
                g = 0
                for x in rows[i]:
                    g = gcd(g, x)
                rows[i] = [x // g for x in rows[i]] if g else rows[i]
        r += 1
    return r
def rep(arrows, d):                              # 0/1 dimension vector, identity on each arrow
    return d, [[[1 if d[i] and d[j] else 0] * d[i] for _ in range(d[j])] for i, j in arrows]
def hom_ext(arrows, M, N):    # 0 -> Hom -> sum Hom(M_i, N_i) -> sum_(i->j) Hom(M_i, N_j) -> Ext^1 -> 0
    (d, Ma), (e, Na) = M, N
    var = {k: n for n, k in enumerate((i, r, c) for i in range(len(d)) for r in range(e[i]) for c in range(d[i]))}
    eqs = []
    for a, (i, j) in enumerate(arrows):
        for r in range(e[j]):
            for c in range(d[i]):
                row = [0] * len(var)
                for k in range(d[j]):
                    row[var[(j, r, k)]] += Ma[a][k][c]
                for k in range(e[i]):
                    row[var[(i, k, c)]] -= Na[a][r][k]
                eqs.append(row)
    rk = rank(eqs)
    return len(var) - rk, len(eqs) - rk
def V(s):
    return tuple(int(ch) for ch in s)
def S(v):
    return "".join(str(x) for x in v)
def euler(arrows, x, y):                         # <x, y> = sum x_i y_i - sum over arrows x_i y_j
    return sum(a * b for a, b in zip(x, y)) - sum(x[i] * y[j] for i, j in arrows)
def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def coxeter_poly(n, arrows):                     # char poly of -C E^T; also checks E C = I
    E = [[(i == j) - sum(1 for a in arrows if a == (i, j)) for j in range(n)] for i in range(n)]
    adj = [[sum(1 for a in arrows if a == (i, j)) for j in range(n)] for i in range(n)]
    C, P = [[int(i == j) for j in range(n)] for i in range(n)], [[int(i == j) for j in range(n)] for i in range(n)]
    for _ in range(n):
        P = matmul(P, adj)
        C = [[C[i][j] + P[i][j] for j in range(n)] for i in range(n)]
    assert matmul(E, C) == [[int(i == j) for j in range(n)] for i in range(n)]
    A = [[-x for x in row] for row in matmul(C, [list(r) for r in zip(*E)])]
    c, Mk = [1], [[0] * n for _ in range(n)]
    for k in range(1, n + 1):                    # Faddeev-LeVerrier, exact in integers
        Mk = [[x + (c[-1] if i == j else 0) for j, x in enumerate(row)] for i, row in enumerate(matmul(A, Mk))]
        c.append(-sum(matmul(A, Mk)[i][i] for i in range(n)) // k)
    return c, sum(sum(r) for r in C)
def study(name, arrows, B, T, inds, refl):
    n = len(T[0])
    R = [rep(arrows, V(t)) for t in T]
    homT = [[hom_ext(arrows, a, b)[0] for b in R] for a in R]
    selfext = sum(hom_ext(arrows, a, b)[1] for a in R for b in R)
    print(f"{name}: T = {' + '.join(T)}; summands {len(T)} = vertices {n}; Ext^1(T, T) total {selfext}")
    print(f"  Hom(T_a, T_b): {homT}; dim End(T) = {sum(map(sum, homT))}")
    images, torsion = [], []
    for m in inds:
        M = rep(arrows, V(m))
        h, x = [hom_ext(arrows, t, M)[0] for t in R], [hom_ext(arrows, t, M)[1] for t in R]
        kind = "torsion" if not any(x) else "torsion-free" if not any(h) else "neither"
        phi = tuple(a - b for a, b in zip(h, x))
        assert phi == refl(V(m)) and kind != "neither"    # Hom - Ext against the reflection formula
        images.append(tuple(h) if kind == "torsion" else tuple(x))
        torsion += [m] if kind == "torsion" else []
        print(f"  M = {m}: Hom(T, M) = {S(h)}, Ext^1(T, M) = {S(x)}, {kind}; reflection gives {phi}")
    bricks = [hom_ext(B, rep(B, v), rep(B, v)) for v in images]
    box = [tuple(v) for v in box_vectors(n)]
    iso = all(euler(B, refl(x), refl(y)) == euler(arrows, x, y) for x in box for y in box)
    print(f"  B-modules made: {sorted(S(v) for v in images)}; End over B of each: {sorted(set(bricks))}")
    print(f"  Euler form kept, <s x, s y>_B = <x, y>_A, on all {len(box) ** 2} pairs in [-2, 2]^{n}: {iso}")
    assert len(set(images)) == len(inds) and set(bricks) == {(1, 0)} and iso and selfext == 0
    return homT, torsion, images
def box_vectors(n):
    out = [[]]
    for _ in range(n):
        out = [v + [k] for v in out for k in range(-2, 3)]
    return out
A2, B2 = [(0, 1)], [(1, 0)]
A3, B3 = [(0, 1), (1, 2)], [(0, 1), (2, 1)]
s2 = lambda d: (d[0], d[0] - d[1])
s3 = lambda d: (d[0], d[1], d[1] - d[2])
roots3 = ["100", "010", "001", "110", "011", "111"]
h2, tor2, im2 = study("A_2, 1 -> 2", A2, B2, ["11", "10"], ["10", "01", "11"], s2)
xy = hom_ext(B2, rep(B2, (0, 1)), rep(B2, (1, 0)))[0] + hom_ext(B2, rep(B2, (0, 1)), rep(B2, (1, 1)))[0]
print(f"  over B: Hom(01, 10) + Hom(01, 11) = {xy}: torsion 01 maps to nothing torsion-free")
h3, tor3, im3 = study("A_3, 1 -> 2 -> 3", A3, B3, ["111", "011", "010"], roots3, s3)
tiltT = [rep(A3, V(t)) for t in ["001", "111", "100"]]
hT = [[hom_ext(A3, a, b)[0] for b in tiltT] for a in tiltT]
eT = sum(hom_ext(A3, a, b)[1] for a in tiltT for b in tiltT)
print(f"tilted: T = 001 + 111 + 100 over A_3; Ext^1(T, T) total {eT}; Hom(T_a, T_b): {hT}; dim End = {sum(map(sum, hT))}")
cox = [("A_2: 1 -> 2", 2, A2), ("A_2: 2 -> 1", 2, B2), ("k x k", 2, []), ("A_3: 1 -> 2 -> 3", 3, A3),
       ("A_3: 1 -> 2 <- 3", 3, B3), ("A_3: 1 <- 2 -> 3", 3, [(1, 0), (1, 2)])]
for nm, n, ar in cox:
    c, paths = coxeter_poly(n, ar)
    print(f"Coxeter polynomial of {nm}: coefficients {c}; dim of path algebra {paths}")
p1 = hom_ext(A2, rep(A2, (1, 0)), rep(A2, (0, 1)))
p2 = hom_ext(A3, rep(A3, (1, 1, 0)), rep(A3, (0, 0, 1)))
s2h = [hom_ext(A2, rep(A2, V(t)), rep(A2, (0, 1))) for t in ["11", "10"]]
print(f"mistake 1, T = S1 + S2: Ext^1(S1, S2) = {p1[1]}, so T is not tilting")
print(f"mistake 2, APR at the non-simple P2 = 011: T = 111 + 001 + 110 has Ext^1(110, 001) = {p2[1]}")
print(f"mistake 3, T = P1 alone: summands 1 against 2 vertices; End(T) = Q, dim {h2[0][0]}")
print(f"mistake 4, Hom(T, -) alone: Hom(T, 01) = {S(h for h, _ in s2h)}; Ext^1(T, 01) = {S(x for _, x in s2h)}")
assert h2 == [[1, 1], [0, 1]] and tor2 == ["10", "11"] and xy == 0
assert h3 == [[1, 0, 0], [1, 1, 1], [0, 0, 1]] and tor3 == ["100", "010", "110", "011", "111"]
assert eT == 0 and hT == [[1, 1, 0], [0, 1, 1], [0, 0, 1]] and p1 == (0, 1) and p2 == (0, 1)
assert coxeter_poly(2, A2)[0] == coxeter_poly(2, B2)[0] != coxeter_poly(2, [])[0]
assert len({tuple(coxeter_poly(3, ar)[0]) for _, n, ar in cox[3:6]}) == 1
assert coxeter_poly(2, A2)[0] == [1] * 3 and coxeter_poly(3, A3)[0] == [1] * 4    # A_n: (x^(n+1) - 1)/(x - 1)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
A_2, 1 -> 2: T = 11 + 10; summands 2 = vertices 2; Ext^1(T, T) total 0
  Hom(T_a, T_b): [[1, 1], [0, 1]]; dim End(T) = 3
  M = 10: Hom(T, M) = 11, Ext^1(T, M) = 00, torsion; reflection gives (1, 1)
  M = 01: Hom(T, M) = 00, Ext^1(T, M) = 01, torsion-free; reflection gives (0, -1)
  M = 11: Hom(T, M) = 10, Ext^1(T, M) = 00, torsion; reflection gives (1, 0)
  B-modules made: ['01', '10', '11']; End over B of each: [(1, 0)]
  Euler form kept, <s x, s y>_B = <x, y>_A, on all 625 pairs in [-2, 2]^2: True
  over B: Hom(01, 10) + Hom(01, 11) = 0: torsion 01 maps to nothing torsion-free
A_3, 1 -> 2 -> 3: T = 111 + 011 + 010; summands 3 = vertices 3; Ext^1(T, T) total 0
  Hom(T_a, T_b): [[1, 0, 0], [1, 1, 1], [0, 0, 1]]; dim End(T) = 5
  M = 100: Hom(T, M) = 100, Ext^1(T, M) = 000, torsion; reflection gives (1, 0, 0)
  M = 010: Hom(T, M) = 011, Ext^1(T, M) = 000, torsion; reflection gives (0, 1, 1)
  M = 001: Hom(T, M) = 000, Ext^1(T, M) = 001, torsion-free; reflection gives (0, 0, -1)
  M = 110: Hom(T, M) = 111, Ext^1(T, M) = 000, torsion; reflection gives (1, 1, 1)
  M = 011: Hom(T, M) = 010, Ext^1(T, M) = 000, torsion; reflection gives (0, 1, 0)
  M = 111: Hom(T, M) = 110, Ext^1(T, M) = 000, torsion; reflection gives (1, 1, 0)
  B-modules made: ['001', '010', '011', '100', '110', '111']; End over B of each: [(1, 0)]
  Euler form kept, <s x, s y>_B = <x, y>_A, on all 15625 pairs in [-2, 2]^3: True
tilted: T = 001 + 111 + 100 over A_3; Ext^1(T, T) total 0; Hom(T_a, T_b): [[1, 1, 0], [0, 1, 1], [0, 0, 1]]; dim End = 5
Coxeter polynomial of A_2: 1 -> 2: coefficients [1, 1, 1]; dim of path algebra 3
Coxeter polynomial of A_2: 2 -> 1: coefficients [1, 1, 1]; dim of path algebra 3
Coxeter polynomial of k x k: coefficients [1, 2, 1]; dim of path algebra 2
Coxeter polynomial of A_3: 1 -> 2 -> 3: coefficients [1, 1, 1, 1]; dim of path algebra 6
Coxeter polynomial of A_3: 1 -> 2 <- 3: coefficients [1, 1, 1, 1]; dim of path algebra 5
Coxeter polynomial of A_3: 1 <- 2 -> 3: coefficients [1, 1, 1, 1]; dim of path algebra 5
mistake 1, T = S1 + S2: Ext^1(S1, S2) = 1, so T is not tilting
mistake 2, APR at the non-simple P2 = 011: T = 111 + 001 + 110 has Ext^1(110, 001) = 1
mistake 3, T = P1 alone: summands 1 against 2 vertices; End(T) = Q, dim 1
mistake 4, Hom(T, -) alone: Hom(T, 01) = 00; Ext^1(T, 01) = 01
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Tilting in outline -- the same check as the Python, in Rust.  No crates.  Field Q.
// A representation of a quiver is a dimension per vertex and a matrix per arrow.  Hom and
// Ext^1 come from one linear map (Ringel's exact sequence), its rank found by exact integer
// row reduction in i128 with checked_mul and checked_sub, so an overflow stops the run.
use std::collections::HashMap;
type Mat = Vec<Vec<i64>>;
type Rep = (Vec<usize>, Vec<Mat>);
type Ar = Vec<(usize, usize)>;
fn gcd(mut a: i128, mut b: i128) -> i128 {
    while b != 0 { (a, b) = (b, a % b) }
    a.abs()
}
fn rank(input: &[Vec<i64>]) -> usize {          // exact rank over Q, integer arithmetic only
    let mut rows: Vec<Vec<i128>> = input.iter().filter(|x| x.iter().any(|&v| v != 0))
        .map(|x| x.iter().map(|&v| v as i128).collect()).collect();
    let mut r = 0;
    let ncols = if rows.is_empty() { 0 } else { rows[0].len() };
    for c in 0..ncols {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for i in 0..rows.len() {
            if i != r && rows[i][c] != 0 {
                let (a, b) = (rows[r][c], rows[i][c]);
                let new: Vec<i128> = rows[i].iter().zip(&rows[r])
                    .map(|(&x, &y)| a.checked_mul(x).unwrap().checked_sub(b.checked_mul(y).unwrap()).unwrap()).collect();
                let g = new.iter().fold(0, |g, &x| gcd(g, x));
                rows[i] = if g != 0 { new.iter().map(|&x| x / g).collect() } else { new };
            }
        }
        r += 1;
    }
    r
}
fn rep(arrows: &Ar, d: &[usize]) -> Rep {      // 0/1 dimension vector, identity on each arrow
    let m = arrows.iter().map(|&(i, j)| (0..d[j]).map(|_| vec![if d[i] > 0 && d[j] > 0 { 1 } else { 0 }; d[i]]).collect()).collect();
    (d.to_vec(), m)
}
fn hom_ext(arrows: &Ar, m: &Rep, n: &Rep) -> (usize, usize) {
    let ((d, ma), (e, na)) = (m, n);
    let mut var = HashMap::new();
    for i in 0..d.len() { for r in 0..e[i] { for c in 0..d[i] { let k = var.len(); var.insert((i, r, c), k); } } }
    let mut eqs: Vec<Vec<i64>> = Vec::new();
    for (a, &(i, j)) in arrows.iter().enumerate() {
        for r in 0..e[j] {
            for c in 0..d[i] {
                let mut row = vec![0i64; var.len()];
                for k in 0..d[j] { row[var[&(j, r, k)]] += ma[a][k][c]; }
                for k in 0..e[i] { row[var[&(i, k, c)]] -= na[a][r][k]; }
                eqs.push(row);
            }
        }
    }
    let rk = rank(&eqs);
    (var.len() - rk, eqs.len() - rk)
}
fn v(s: &str) -> Vec<usize> { s.chars().map(|c| c.to_digit(10).unwrap() as usize).collect() }
fn st<T: std::fmt::Display>(x: &[T]) -> String { x.iter().map(|a| a.to_string()).collect() }
fn tup(x: &[i64]) -> String { format!("({})", x.iter().map(|a| a.to_string()).collect::<Vec<_>>().join(", ")) }
fn lst<T: std::fmt::Display>(x: &[T]) -> String { format!("[{}]", x.iter().map(|a| a.to_string()).collect::<Vec<_>>().join(", ")) }
fn lst2(x: &[Vec<usize>]) -> String { format!("[{}]", x.iter().map(|r| lst(r)).collect::<Vec<_>>().join(", ")) }
fn euler(arrows: &Ar, x: &[i64], y: &[i64]) -> i64 {
    x.iter().zip(y).map(|(a, b)| a * b).sum::<i64>() - arrows.iter().map(|&(i, j)| x[i] * y[j]).sum::<i64>()
}
fn matmul(a: &Mat, b: &Mat) -> Mat {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect()
}
fn ident(n: usize) -> Mat { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn coxeter_poly(n: usize, arrows: &Ar) -> (Vec<i64>, i64) {  // char poly of -C E^T; checks E C = I
    let cnt = |i: usize, j: usize| arrows.iter().filter(|&&a| a == (i, j)).count() as i64;
    let e: Mat = (0..n).map(|i| (0..n).map(|j| (i == j) as i64 - cnt(i, j)).collect()).collect();
    let adj: Mat = (0..n).map(|i| (0..n).map(|j| cnt(i, j)).collect()).collect();
    let (mut c, mut p) = (ident(n), ident(n));
    for _ in 0..n {
        p = matmul(&p, &adj);
        c = (0..n).map(|i| (0..n).map(|j| c[i][j] + p[i][j]).collect()).collect();
    }
    assert!(matmul(&e, &c) == ident(n));
    let et: Mat = (0..n).map(|i| (0..n).map(|j| e[j][i]).collect()).collect();
    let a: Mat = matmul(&c, &et).iter().map(|r| r.iter().map(|x| -x).collect()).collect();
    let (mut co, mut mk) = (vec![1i64], vec![vec![0i64; n]; n]);
    for k in 1..=n {                             // Faddeev-LeVerrier, exact in integers
        let last = *co.last().unwrap();
        mk = matmul(&a, &mk).iter().enumerate().map(|(i, r)| r.iter().enumerate().map(|(j, x)| x + if i == j { last } else { 0 }).collect()).collect();
        let am = matmul(&a, &mk);
        co.push(-(0..n).map(|i| am[i][i]).sum::<i64>() / k as i64);
    }
    (co, c.iter().flatten().sum())
}
fn box_vectors(n: usize) -> Vec<Vec<i64>> {
    let mut out = vec![vec![]];
    for _ in 0..n { out = out.iter().flat_map(|w: &Vec<i64>| (-2..3).map(move |k| { let mut u = w.clone(); u.push(k); u })).collect(); }
    out
}
fn study(name: &str, arrows: &Ar, b: &Ar, t: &[&str], inds: &[&str], refl: &dyn Fn(&[i64]) -> Vec<i64>) -> (Vec<Vec<usize>>, Vec<String>) {
    let n = t[0].len();
    let r: Vec<Rep> = t.iter().map(|x| rep(arrows, &v(x))).collect();
    let homt: Vec<Vec<usize>> = r.iter().map(|a| r.iter().map(|bb| hom_ext(arrows, a, bb).0).collect()).collect();
    let selfext: usize = r.iter().map(|a| r.iter().map(|bb| hom_ext(arrows, a, bb).1).sum::<usize>()).sum();
    println!("{}: T = {}; summands {} = vertices {}; Ext^1(T, T) total {}", name, t.join(" + "), t.len(), n, selfext);
    println!("  Hom(T_a, T_b): {}; dim End(T) = {}", lst2(&homt), homt.iter().flatten().sum::<usize>());
    let (mut images, mut torsion): (Vec<Vec<usize>>, Vec<String>) = (vec![], vec![]);
    for m in inds {
        let mm = rep(arrows, &v(m));
        let h: Vec<usize> = r.iter().map(|x| hom_ext(arrows, x, &mm).0).collect();
        let x: Vec<usize> = r.iter().map(|y| hom_ext(arrows, y, &mm).1).collect();
        let kind = if x.iter().all(|&a| a == 0) { "torsion" } else if h.iter().all(|&a| a == 0) { "torsion-free" } else { "neither" };
        let phi: Vec<i64> = h.iter().zip(&x).map(|(&a, &bb)| a as i64 - bb as i64).collect();
        let dm: Vec<i64> = v(m).iter().map(|&a| a as i64).collect();
        assert!(phi == refl(&dm) && kind != "neither");   // Hom - Ext against the reflection formula
        images.push(if kind == "torsion" { h.clone() } else { x.clone() });
        if kind == "torsion" { torsion.push(m.to_string()) }
        println!("  M = {}: Hom(T, M) = {}, Ext^1(T, M) = {}, {}; reflection gives {}", m, st(&h), st(&x), kind, tup(&phi));
    }
    let mut bricks: Vec<(usize, usize)> = images.iter().map(|w| hom_ext(b, &rep(b, w), &rep(b, w))).collect();
    bricks.sort(); bricks.dedup();
    let bx = box_vectors(n);
    let iso = bx.iter().all(|x| bx.iter().all(|y| euler(b, &refl(x), &refl(y)) == euler(arrows, x, y)));
    let mut names: Vec<String> = images.iter().map(|w| format!("'{}'", st(w))).collect();
    names.sort();
    let bs: Vec<String> = bricks.iter().map(|(p, q)| format!("({}, {})", p, q)).collect();
    println!("  B-modules made: {}; End over B of each: {}", lst(&names), lst(&bs));
    println!("  Euler form kept, <s x, s y>_B = <x, y>_A, on all {} pairs in [-2, 2]^{}: {}", bx.len() * bx.len(), n, if iso { "True" } else { "False" });
    let mut uniq = images.clone(); uniq.sort(); uniq.dedup();
    assert!(uniq.len() == inds.len() && bricks == vec![(1, 0)] && iso && selfext == 0);
    (homt, torsion)
}
fn main() {
    let (a2, b2): (Ar, Ar) = (vec![(0, 1)], vec![(1, 0)]);
    let (a3, b3): (Ar, Ar) = (vec![(0, 1), (1, 2)], vec![(0, 1), (2, 1)]);
    let s2 = |d: &[i64]| vec![d[0], d[0] - d[1]];
    let s3 = |d: &[i64]| vec![d[0], d[1], d[1] - d[2]];
    let roots3 = ["100", "010", "001", "110", "011", "111"];
    let (h2, tor2) = study("A_2, 1 -> 2", &a2, &b2, &["11", "10"], &["10", "01", "11"], &s2);
    let xy = hom_ext(&b2, &rep(&b2, &[0, 1]), &rep(&b2, &[1, 0])).0 + hom_ext(&b2, &rep(&b2, &[0, 1]), &rep(&b2, &[1, 1])).0;
    println!("  over B: Hom(01, 10) + Hom(01, 11) = {}: torsion 01 maps to nothing torsion-free", xy);
    let (h3, tor3) = study("A_3, 1 -> 2 -> 3", &a3, &b3, &["111", "011", "010"], &roots3, &s3);
    let tilt: Vec<Rep> = ["001", "111", "100"].iter().map(|x| rep(&a3, &v(x))).collect();
    let ht: Vec<Vec<usize>> = tilt.iter().map(|a| tilt.iter().map(|b| hom_ext(&a3, a, b).0).collect()).collect();
    let et: usize = tilt.iter().map(|a| tilt.iter().map(|b| hom_ext(&a3, a, b).1).sum::<usize>()).sum();
    println!("tilted: T = 001 + 111 + 100 over A_3; Ext^1(T, T) total {}; Hom(T_a, T_b): {}; dim End = {}", et, lst2(&ht), ht.iter().flatten().sum::<usize>());
    let cox: Vec<(&str, usize, Ar)> = vec![("A_2: 1 -> 2", 2, a2.clone()), ("A_2: 2 -> 1", 2, b2.clone()), ("k x k", 2, vec![]),
        ("A_3: 1 -> 2 -> 3", 3, a3.clone()), ("A_3: 1 -> 2 <- 3", 3, b3.clone()), ("A_3: 1 <- 2 -> 3", 3, vec![(1, 0), (1, 2)])];
    for (nm, n, ar) in &cox {
        let (c, paths) = coxeter_poly(*n, ar);
        println!("Coxeter polynomial of {}: coefficients {}; dim of path algebra {}", nm, lst(&c), paths);
    }
    let p1 = hom_ext(&a2, &rep(&a2, &[1, 0]), &rep(&a2, &[0, 1]));
    let p2 = hom_ext(&a3, &rep(&a3, &[1, 1, 0]), &rep(&a3, &[0, 0, 1]));
    let s2h: Vec<(usize, usize)> = ["11", "10"].iter().map(|t| hom_ext(&a2, &rep(&a2, &v(t)), &rep(&a2, &[0, 1]))).collect();
    println!("mistake 1, T = S1 + S2: Ext^1(S1, S2) = {}, so T is not tilting", p1.1);
    println!("mistake 2, APR at the non-simple P2 = 011: T = 111 + 001 + 110 has Ext^1(110, 001) = {}", p2.1);
    println!("mistake 3, T = P1 alone: summands 1 against 2 vertices; End(T) = Q, dim {}", h2[0][0]);
    let hs: Vec<usize> = s2h.iter().map(|p| p.0).collect();
    let xs: Vec<usize> = s2h.iter().map(|p| p.1).collect();
    println!("mistake 4, Hom(T, -) alone: Hom(T, 01) = {}; Ext^1(T, 01) = {}", st(&hs), st(&xs));
    assert!(h2 == vec![vec![1, 1], vec![0, 1]] && tor2 == vec!["10", "11"] && xy == 0);
    assert!(h3 == vec![vec![1, 0, 0], vec![1, 1, 1], vec![0, 0, 1]] && tor3 == vec!["100", "010", "110", "011", "111"]);
    assert!(et == 0 && ht == vec![vec![1, 1, 0], vec![0, 1, 1], vec![0, 0, 1]] && p1 == (0, 1) && p2 == (0, 1));
    let (ca, cb, ck) = (coxeter_poly(2, &a2).0, coxeter_poly(2, &b2).0, coxeter_poly(2, &vec![]).0);
    assert!(ca == cb && cb != ck);
    let c3: Vec<Vec<i64>> = cox[3..6].iter().map(|(_, n, ar)| coxeter_poly(*n, ar).0).collect();
    assert!(c3.iter().all(|c| *c == c3[0]));
    assert!(ca == vec![1; 3] && c3[0] == vec![1; 4]);    // A_n: (x^(n+1) - 1)/(x - 1)
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
A_2, 1 -> 2: T = 11 + 10; summands 2 = vertices 2; Ext^1(T, T) total 0
  Hom(T_a, T_b): [[1, 1], [0, 1]]; dim End(T) = 3
  M = 10: Hom(T, M) = 11, Ext^1(T, M) = 00, torsion; reflection gives (1, 1)
  M = 01: Hom(T, M) = 00, Ext^1(T, M) = 01, torsion-free; reflection gives (0, -1)
  M = 11: Hom(T, M) = 10, Ext^1(T, M) = 00, torsion; reflection gives (1, 0)
  B-modules made: ['01', '10', '11']; End over B of each: [(1, 0)]
  Euler form kept, <s x, s y>_B = <x, y>_A, on all 625 pairs in [-2, 2]^2: True
  over B: Hom(01, 10) + Hom(01, 11) = 0: torsion 01 maps to nothing torsion-free
A_3, 1 -> 2 -> 3: T = 111 + 011 + 010; summands 3 = vertices 3; Ext^1(T, T) total 0
  Hom(T_a, T_b): [[1, 0, 0], [1, 1, 1], [0, 0, 1]]; dim End(T) = 5
  M = 100: Hom(T, M) = 100, Ext^1(T, M) = 000, torsion; reflection gives (1, 0, 0)
  M = 010: Hom(T, M) = 011, Ext^1(T, M) = 000, torsion; reflection gives (0, 1, 1)
  M = 001: Hom(T, M) = 000, Ext^1(T, M) = 001, torsion-free; reflection gives (0, 0, -1)
  M = 110: Hom(T, M) = 111, Ext^1(T, M) = 000, torsion; reflection gives (1, 1, 1)
  M = 011: Hom(T, M) = 010, Ext^1(T, M) = 000, torsion; reflection gives (0, 1, 0)
  M = 111: Hom(T, M) = 110, Ext^1(T, M) = 000, torsion; reflection gives (1, 1, 0)
  B-modules made: ['001', '010', '011', '100', '110', '111']; End over B of each: [(1, 0)]
  Euler form kept, <s x, s y>_B = <x, y>_A, on all 15625 pairs in [-2, 2]^3: True
tilted: T = 001 + 111 + 100 over A_3; Ext^1(T, T) total 0; Hom(T_a, T_b): [[1, 1, 0], [0, 1, 1], [0, 0, 1]]; dim End = 5
Coxeter polynomial of A_2: 1 -> 2: coefficients [1, 1, 1]; dim of path algebra 3
Coxeter polynomial of A_2: 2 -> 1: coefficients [1, 1, 1]; dim of path algebra 3
Coxeter polynomial of k x k: coefficients [1, 2, 1]; dim of path algebra 2
Coxeter polynomial of A_3: 1 -> 2 -> 3: coefficients [1, 1, 1, 1]; dim of path algebra 6
Coxeter polynomial of A_3: 1 -> 2 <- 3: coefficients [1, 1, 1, 1]; dim of path algebra 5
Coxeter polynomial of A_3: 1 <- 2 -> 3: coefficients [1, 1, 1, 1]; dim of path algebra 5
mistake 1, T = S1 + S2: Ext^1(S1, S2) = 1, so T is not tilting
mistake 2, APR at the non-simple P2 = 011: T = 111 + 001 + 110 has Ext^1(110, 001) = 1
mistake 3, T = P1 alone: summands 1 against 2 vertices; End(T) = Q, dim 1
mistake 4, Hom(T, -) alone: Hom(T, 01) = 00; Ext^1(T, 01) = 01
ALL CHECKS PASS
```

### Lean

Lean proves the APR tilt's dimension vector facts at every sink of every quiver, and checks the card's small examples.

- Take a sink k of a quiver Q, and let $`Q'`$ be Q with the arrows at k turned round. Then $`\langle s_k x, s_k y\rangle_{Q'} = \langle x, y\rangle_Q`$ for all integer vectors x and y.
- Take the same k, Q and $`Q'`$. Then Q and $`Q'`$ have the same Coxeter polynomial.
- Vertex 2 is a sink of $`1 \to 2`$, and turning its arrow round gives $`2 \to 1`$.
- The Euler form of A is $`x_1 y_1 + x_2 y_2 - x_1 y_2`$. For B the last term is $`x_2 y_1`$ instead.
- The Euler form of `10` against `01` is −1, the one gluing $`\mathrm{Ext}^1(S_1, S_2)`$.
- $`s_2`$ sends `10` to `11`, `01` to (0, −1), and `11` to `10`.
- Vertex 3 is a sink of $`1 \to 2 \to 3`$, and turning its arrow round gives $`1 \to 2 \leftarrow 3`$.
- $`s_3`$ gives the last column of Step 6's table, for all six indecomposables.
- The Coxeter polynomial is $`x^2 + x + 1`$ for both orientations of $`A_2`$. It is $`(x + 1)^2`$ for $`\mathbb{Q} \times \mathbb{Q}`$.
- It is $`x^3 + x^2 + x + 1`$ for all three orientations of $`A_3`$.

Hom and Ext, the tests (T1) to (T3), and the torsion classes are left to the Python and Rust checks.

```lean
-- Tilting in outline: on dimension vectors the APR tilt at a sink k of a quiver is the reflection s_k, which carries the Euler form of the quiver to the Euler form of the quiver with the arrows at k turned round and keeps the Coxeter polynomial, as Happel's derived equivalence must.
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

open Matrix Polynomial

/-! A quiver on a finite vertex set `V` is recorded by its arrow-count matrix: `Q i j` is the
number of arrows `i → j`. Dimension vectors, and their differences, are maps `V → ℤ`. -/

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- The Euler form of a quiver: `⟨x, y⟩_Q = ∑ᵢ xᵢ yᵢ − ∑_{a : i → j} xᵢ yⱼ`. -/
def eulerForm (Q : Matrix V V ℕ) (x y : V → ℤ) : ℤ :=
  ∑ i, x i * y i - ∑ i, ∑ j, (Q i j : ℤ) * x i * y j

/-- Vertex `k` is a sink: no arrow leaves `k`. -/
abbrev IsSink (Q : Matrix V V ℕ) (k : V) : Prop := ∀ j, Q k j = 0

/-- The quiver with every arrow at `k` turned round: each arrow `i → k` becomes `k → i`. -/
def reverseAt (Q : Matrix V V ℕ) (k : V) : Matrix V V ℕ :=
  fun i j => if j = k then 0 else if i = k then Q j k else Q i j

/-- The reflection `s_k` on dimension vectors:
`s_k(d)_k = ∑_{i → k} dᵢ − d_k`, and `s_k(d)_j = d_j` for `j ≠ k`. -/
def reflect (Q : Matrix V V ℕ) (k : V) (d : V → ℤ) : V → ℤ :=
  Function.update d k (∑ i, (Q i k : ℤ) * d i - d k)

/-- The matrix of the Euler form, `E = I − Q`, so that `⟨x, y⟩_Q = xᵀ E y`. -/
def eulerMatrix (Q : Matrix V V ℕ) : Matrix V V ℤ := 1 - Q.map (fun n : ℕ => (n : ℤ))

/-- The Coxeter matrix `Φ = −C Eᵀ`, with `C = E⁻¹` (the path-count matrix of an acyclic quiver). -/
noncomputable def coxeterMatrix (Q : Matrix V V ℕ) : Matrix V V ℤ :=
  -((eulerMatrix Q)⁻¹ * (eulerMatrix Q)ᵀ)

/-- The Coxeter polynomial: the characteristic polynomial of `Φ`. -/
noncomputable def coxeterPoly (Q : Matrix V V ℕ) : ℤ[X] := (coxeterMatrix Q).charpoly

lemma sk_reflect_eq (Q : Matrix V V ℕ) (k : V) (d : V → ℤ) :
    reflect Q k d = fun i => d i + if i = k then (∑ j, (Q j k : ℤ) * d j - 2 * d k) else 0 := by
  funext i
  by_cases h : i = k
  · subst h; simp [_root_.reflect]; ring
  · simp [_root_.reflect, h]

omit [Fintype V] in
lemma reverseAt_cast (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k) (i j : V) :
    ((reverseAt Q k i j : ℕ) : ℤ) = (Q i j : ℤ) + (if i = k then (Q j k : ℤ) else 0)
      - (if j = k then (Q i k : ℤ) else 0) := by
  by_cases hj : j = k
  · subst hj
    by_cases hi : i = j
    · subst hi; simp [reverseAt, hk i]
    · simp [reverseAt, hi]
  · by_cases hi : i = k
    · subst hi; simp [reverseAt, hj, hk j]
    · simp [reverseAt, hj, hi]


/-- The matrix of the reflection `s_k`. -/
def reflMat (Q : Matrix V V ℕ) (k : V) : Matrix V V ℤ :=
  fun i j => if i = k then (Q j k : ℤ) - (if j = k then 1 else 0) else (1 : Matrix V V ℤ) i j

lemma reflMat_mulVec (Q : Matrix V V ℕ) (k : V) (d : V → ℤ) :
    reflMat Q k *ᵥ d = _root_.reflect Q k d := by
  funext i
  by_cases h : i = k
  · subst h
    simp [reflMat, mulVec, dotProduct, _root_.reflect, sub_mul, Finset.sum_sub_distrib]
  · simp [reflMat, mulVec, dotProduct, _root_.reflect, h, Matrix.one_apply]

lemma sk_reflect_reflect (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k) (d : V → ℤ) :
    _root_.reflect Q k (_root_.reflect Q k d) = d := by
  have hkk : (Q k k : ℤ) = 0 := by simp [hk k]
  rw [sk_reflect_eq Q k (_root_.reflect Q k d), sk_reflect_eq Q k d]
  funext i
  by_cases h : i = k
  · subst h
    simp only [ite_true, mul_add, mul_ite, mul_zero, Finset.sum_add_distrib, Finset.sum_ite_eq',
      Finset.mem_univ, hkk, zero_mul]
    ring
  · simp [h]

lemma reflMat_mul_self (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k) :
    reflMat Q k * reflMat Q k = 1 := by
  rw [Matrix.ext_iff_mulVec]
  intro v
  rw [← Matrix.mulVec_mulVec, reflMat_mulVec, reflMat_mulVec, sk_reflect_reflect Q k hk,
    Matrix.one_mulVec]

lemma eulerForm_eq (Q : Matrix V V ℕ) (x y : V → ℤ) :
    eulerForm Q x y = x ⬝ᵥ (eulerMatrix Q *ᵥ y) := by
  simp only [eulerForm, eulerMatrix, Matrix.sub_mulVec, Matrix.one_mulVec, dotProduct_sub]
  congr 1
  simp only [dotProduct, mulVec, Matrix.map_apply, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

lemma matrix_entry_eq (A : Matrix V V ℤ) (i j : V) :
    A i j = Pi.single i 1 ⬝ᵥ (A *ᵥ Pi.single j 1) := by
  simp


lemma coxeterPoly_of (Q : Matrix V V ℕ) (B P : Matrix V V ℤ) (hB : B * eulerMatrix Q = 1)
    (hP : -(B * (eulerMatrix Q)ᵀ) = P) : coxeterPoly Q = P.charpoly := by
  rw [coxeterPoly, coxeterMatrix, Matrix.inv_eq_left_inv hB, hP]

lemma charpoly_three (M : Matrix (Fin 3) (Fin 3) ℤ) :
    M.charpoly = (X - C (M 0 0)) * (X - C (M 1 1)) * (X - C (M 2 2))
      - (X - C (M 0 0)) * C (M 1 2) * C (M 2 1)
      - C (M 0 1) * C (M 1 0) * (X - C (M 2 2))
      - C (M 0 1) * C (M 1 2) * C (M 2 0)
      - C (M 0 2) * C (M 1 0) * C (M 2 1)
      - C (M 0 2) * (X - C (M 1 1)) * C (M 2 0) := by
  rw [Matrix.charpoly, Matrix.det_fin_three]
  simp
  ring


/-- The card's APR tilt read on dimension vectors (Steps 5 and 6): at a sink `k` of a quiver
`Q`, the map `[M] ↦ [Hom(T, M)] − [Ext¹(T, M)]` is the reflection `s_k`, and it carries the
Euler form of `Q` exactly onto the Euler form of the quiver with the arrows at `k` turned
round: `⟨s_k x, s_k y⟩_{Q'} = ⟨x, y⟩_Q` for all integer vectors `x`, `y`. This is the number
Happel's derived equivalence between the two path algebras must keep. -/
theorem euler_form_reflect_at_sink (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k)
    (x y : V → ℤ) :
    eulerForm (reverseAt Q k) (reflect Q k x) (reflect Q k y) = eulerForm Q x y := by
  have hkk : (Q k k : ℤ) = 0 := by simp [hk k]
  have hkj : ∀ j, (Q k j : ℤ) = 0 := fun j => by simp [hk j]
  simp only [eulerForm, sk_reflect_eq, reverseAt_cast Q k hk]
  simp only [add_mul, mul_add, sub_mul, mul_sub, ite_mul, mul_ite, zero_mul, mul_zero,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, hkk]
  simp only [↓reduceIte, Finset.sum_ite_irrel, Finset.sum_const_zero, Finset.sum_ite_eq',
    Finset.mem_univ, hkk, hkj, ite_self, zero_mul, add_zero, sub_zero]
  simp only [sub_self, ite_self, zero_add, add_zero, Finset.sum_const_zero]
  have e1 : ∑ i, (Q i k : ℤ) * x k * y i = x k * ∑ j, (Q j k : ℤ) * y j := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  have e2 : ∀ c : ℤ, ∑ i, ((Q i k : ℤ) * c) * y i = c * ∑ j, (Q j k : ℤ) * y j := fun c => by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  have e4 : ∑ i, y k * (Q i k : ℤ) * x i = (∑ i, (Q i k : ℤ) * x i) * y k := by
    rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => by ring
  simp only [Finset.sum_sub_distrib, e1, e2]
  ring_nf
  rw [e4]
  ring

/-- Step 7 of the card: the Coxeter polynomial, a derived invariant, does not change when the
arrows at a sink are turned round; so reflecting at sinks, which reaches every orientation of a
tree, never changes it. -/
theorem coxeter_poly_reverse_at_sink (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k) :
    coxeterPoly (reverseAt Q k) = coxeterPoly Q := by
  have hconj : (reflMat Q k)ᵀ * eulerMatrix (reverseAt Q k) * reflMat Q k = eulerMatrix Q := by
    ext i j
    rw [matrix_entry_eq ((reflMat Q k)ᵀ * eulerMatrix (reverseAt Q k) * reflMat Q k) i j,
      matrix_entry_eq (eulerMatrix Q) i j, ← Matrix.mulVec_mulVec,
      ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose,
      ← eulerForm_eq, ← eulerForm_eq, reflMat_mulVec, reflMat_mulVec,
      euler_form_reflect_at_sink Q k hk]
  set S := reflMat Q k with hS
  have hSS : S * S = 1 := reflMat_mul_self Q k hk
  have hSinv : S⁻¹ = S := Matrix.inv_eq_left_inv hSS
  have hStS : Sᵀ * Sᵀ = 1 := by rw [← Matrix.transpose_mul, hSS, Matrix.transpose_one]
  have hStinv : (Sᵀ)⁻¹ = Sᵀ := Matrix.inv_eq_left_inv hStS
  unfold coxeterPoly coxeterMatrix
  rw [← hconj]
  set E := eulerMatrix (reverseAt Q k)
  rw [Matrix.mul_inv_rev, Matrix.mul_inv_rev, hSinv, hStinv, Matrix.transpose_mul,
    Matrix.transpose_mul, Matrix.transpose_transpose]
  have : S * (E⁻¹ * Sᵀ) * (Sᵀ * (Eᵀ * S)) = S * (E⁻¹ * Eᵀ * S) := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc Sᵀ Sᵀ, hStS, Matrix.one_mul]
  rw [this, ← Matrix.mul_neg S, Matrix.charpoly_mul_comm S, Matrix.neg_mul, Matrix.mul_assoc,
    hSS, Matrix.mul_one]

/-! The card's quivers. Vertex `0` is the card's vertex 1, and so on. -/

/-- `1 → 2`. -/
def quiverA2 : Matrix (Fin 2) (Fin 2) ℕ := !![0, 1; 0, 0]
/-- `1 → 2 → 3`, the house example. -/
def quiverA3 : Matrix (Fin 3) (Fin 3) ℕ := !![0, 1, 0; 0, 0, 1; 0, 0, 0]
/-- `1 ← 2 → 3`. -/
def quiverA3Source : Matrix (Fin 3) (Fin 3) ℕ := !![0, 0, 0; 1, 0, 1; 0, 0, 0]

-- Vertex 2 is a sink of 1 → 2, and turning its arrow round gives 2 → 1.
example : IsSink quiverA2 1 := by decide
example : reverseAt quiverA2 1 = !![0, 0; 1, 0] := by decide
-- The Euler forms: ⟨x, y⟩_A = x₁y₁ + x₂y₂ − x₁y₂ and ⟨x, y⟩_B = x₁y₁ + x₂y₂ − x₂y₁.
example (x y : Fin 2 → ℤ) :
    eulerForm quiverA2 x y = x 0 * y 0 + x 1 * y 1 - x 0 * y 1 := by
  simp [eulerForm, Fin.sum_univ_two, quiverA2]
example (x y : Fin 2 → ℤ) :
    eulerForm (reverseAt quiverA2 1) x y = x 0 * y 0 + x 1 * y 1 - x 1 * y 0 := by
  simp [eulerForm, Fin.sum_univ_two, quiverA2, reverseAt]
-- ⟨S₁, S₂⟩ = −1: the one gluing Ext¹(S₁, S₂) of "what breaks".
example : eulerForm quiverA2 ![1, 0] ![0, 1] = -1 := by decide
-- The reflection s₂ on A's three indecomposables: 10 ↦ 11, 01 ↦ 0(−1), 11 ↦ 10.
example : reflect quiverA2 1 ![1, 0] = ![1, 1] := by decide
example : reflect quiverA2 1 ![0, 1] = ![0, -1] := by decide
example : reflect quiverA2 1 ![1, 1] = ![1, 0] := by decide
-- The house example: vertex 3 is a sink of 1 → 2 → 3, and the tilt gives 1 → 2 ← 3.
example : IsSink quiverA3 2 := by decide
example : reverseAt quiverA3 2 = !![0, 1, 0; 0, 0, 0; 0, 1, 0] := by decide
-- The table of Step 6: s₃ on the six indecomposables of 1 → 2 → 3.
example : reflect quiverA3 2 ![1, 0, 0] = ![1, 0, 0] := by decide
example : reflect quiverA3 2 ![0, 1, 0] = ![0, 1, 1] := by decide
example : reflect quiverA3 2 ![0, 0, 1] = ![0, 0, -1] := by decide
example : reflect quiverA3 2 ![1, 1, 0] = ![1, 1, 1] := by decide
example : reflect quiverA3 2 ![0, 1, 1] = ![0, 1, 0] := by decide
example : reflect quiverA3 2 ![1, 1, 1] = ![1, 1, 0] := by decide
-- Coxeter polynomials: x² + x + 1 for both orientations of A₂, (x + 1)² for Q × Q,
-- and x³ + x² + x + 1 for all three orientations of A₃.
example : coxeterPoly quiverA2 = X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 1; 0, 1] !![0, -1; 1, -1] (by decide) (by decide),
    Matrix.charpoly_fin_two]
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
example : coxeterPoly (reverseAt quiverA2 1) = X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 0; 1, 1] !![-1, 1; -1, 0] (by decide) (by decide),
    Matrix.charpoly_fin_two]
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
example : coxeterPoly (0 : Matrix (Fin 2) (Fin 2) ℕ) = X ^ 2 + 2 * X + 1 := by
  rw [coxeterPoly_of _ !![1, 0; 0, 1] !![-1, 0; 0, -1] (by decide) (by decide),
    Matrix.charpoly_fin_two]
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
example : coxeterPoly quiverA3 = X ^ 3 + X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 1, 1; 0, 1, 1; 0, 0, 1] !![0, 0, -1; 1, 0, -1; 0, 1, -1]
    (by decide) (by decide), charpoly_three]
  simp
  ring
example : coxeterPoly (reverseAt quiverA3 2) = X ^ 3 + X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 1, 0; 0, 1, 0; 0, 1, 1] !![0, -1, 1; 1, -1, 1; 1, -1, 0]
    (by decide) (by decide), charpoly_three]
  simp
  ring
example : coxeterPoly quiverA3Source = X ^ 3 + X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 0, 0; 1, 1, 1; 0, 0, 1] !![-1, 1, 0; -1, 1, -1; 0, 1, -1]
    (by decide) (by decide), charpoly_three]
  simp
  ring

#print axioms sk_reflect_eq
#print axioms reverseAt_cast
#print axioms reflMat_mulVec
#print axioms sk_reflect_reflect
#print axioms reflMat_mul_self
#print axioms eulerForm_eq
#print axioms matrix_entry_eq
#print axioms coxeterPoly_of
#print axioms charpoly_three
#print axioms euler_form_reflect_at_sink
#print axioms coxeter_poly_reverse_at_sink
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'sk_reflect_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'reverseAt_cast' depends on axioms: [propext]
'reflMat_mulVec' depends on axioms: [propext, Classical.choice, Quot.sound]
'sk_reflect_reflect' depends on axioms: [propext, Classical.choice, Quot.sound]
'reflMat_mul_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'eulerForm_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'matrix_entry_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'coxeterPoly_of' depends on axioms: [propext, Classical.choice, Quot.sound]
'charpoly_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'euler_form_reflect_at_sink' depends on axioms: [propext, Classical.choice, Quot.sound]
'coxeter_poly_reverse_at_sink' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: does the identity tilt change anything?** In the first `study` call set T to `["11", "01"]` (A itself), the reflection to `lambda d: d` and B to `A2`. Every module is torsion, Hom gives back M's own dimension vector, and B is A. The final asserts, which pin the APR numbers, then stop the run.
> - **Guess first: the Coxeter polynomial of $`1 \to 2 \to 3 \to 4`$.** Add `("A_4", 4, [(0, 1), (1, 2), (2, 3)])` to `cox`. It prints coefficients `[1, 1, 1, 1, 1]` and a path algebra of dimension 10.
> - **Guess first: is the Kronecker quiver derived equivalent to $`A_2`$?** Add `("Kronecker", 2, [(0, 1), (0, 1)])`. Coefficients `[1, -2, 1]`, that is $`(x - 1)^2`$, against $`x^2 + x + 1`$: no.
> - **Guess first: a star with three arms.** Add `("D_4", 4, [(0, 3), (1, 3), (2, 3)])`. Coefficients `[1, 1, 0, 1, 1]`, dimension 7.

---

## The usual mistake

> [!warning]
> **Reading a tilt as a module equivalence.** It is not. $`\mathrm{Hom}(T, -)`$ sends `01` to `00`: the simple projective vanishes from the module category. A tilt is an equivalence only of derived categories, where `01` reappears one degree up. Modules over A and B match in halves, never all at once.
>
> Smaller traps:
> - **Forgetting the "op".** $`\mathrm{End}_A(T)`$ itself is the path algebra of the quiver with arrows the other way. On $`1 \to 2 \to 3`$ that is $`1 \leftarrow 2 \to 3`$, not the $`1 \to 2 \leftarrow 3`$ that Hom out of T produces.
> - **Tilting at a projective that is not simple.** $`\tau^{-1}P_2 =`$ `110` on $`1 \to 2 \to 3`$ has $`\mathrm{Ext}^1`$ = 1 into $`P_3`$, so the swap fails (T2).
> - **Counting summands with repeats.** $`P_1 \oplus P_1`$ has two summands but one kind; (T3) counts kinds. With one kind, $`\mathrm{End}`$ is a matrix ring over $`\mathbb{Q}`$, Morita equivalent to $`\mathbb{Q}`$, with 1 simple against A's 2.

---

## Where you meet it in real life

- **Algebraic geometry.** On the projective line, the sheaf $`\mathcal{O} \oplus \mathcal{O}(1)`$ is a tilting object whose endomorphism algebra is the Kronecker algebra. So sheaves on the line and modules over the Kronecker quiver have equivalent derived categories ([The Kronecker quiver](04-kronecker-quiver-and-tame-representation-type.md)).
- **Modular representations of finite groups.** Broué's abelian defect group conjecture predicts derived equivalences between blocks of group algebras, built from tilting complexes. It is proved for many families and open in general as of 2026-11-30.
- **Topological data analysis.** A zigzag of spaces (each step a map forwards or backwards) gives a representation of a type A quiver with mixed orientations. Carlsson and de Silva use reflection functors, the APR tilts of this card, to show that each such module splits into intervals, the bars of its barcode.
- **Mathematical physics.** Seiberg duality, which relates two quiver gauge theories in string theory, matches a tilt between their quivers (Berenstein and Douglas, 2002).

> **Say it back**
> A tilting module is a set of building blocks with projective dimension at most 1, no gluings between them, and as many kinds as the algebra has simples. Its self-maps form a new algebra B. Maps out of T match half of A's modules with half of B's, and gluings out of T match the other halves, one degree up. Happel's theorem joins the halves into an equivalence of derived categories, and Rickard's theorem says every derived equivalence comes from a tilting complex. At a sink of a quiver the simplest tilt is the reflection functor: on $`1 \to 2`$ it gives $`2 \to 1`$.

---

## What this builds on

- [Auslander-Reiten theory](05-auslander-reiten-sequences-and-the-ar-quiver.md): the translate $`\tau^{-1}`$ and the almost split sequence that defines the APR tilting module.
- [Derived categories](../10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md): the category in which A and B become the same, with Ext as shifted Hom.
- [Triangulated categories](../10-Derived%20Functors%20and%20Derived%20Categories/10-triangulated-categories.md): the structure a derived equivalence must keep, and the triangles that show T generates.
- [Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md): equivalence of module categories by a progenerator, the case of Rickard's theorem with no shifts.
- [Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md): the reflection functors and the dimension vectors as positive roots.
- [Global dimension](../13-Ring%20Constructions/08-global-dimension-of-rings.md): projective dimension, and why path algebras are hereditary.

---

## Where this goes next

- [Hopf algebras](07-hopf-algebras-from-groups.md): the shelf turns from comparing module categories to giving one category a tensor product of modules.
- [Equivalence of categories](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): the general notion of "the same category" that Happel's and Rickard's theorems instance.
- [Stable infinity-categories in outline](../../24-Computability%20and%20complexity/09-Toposes%20and%20Higher%20Categories/12-stable-infinity-categories-in-outline.md): a setting where derived categories and their equivalences carry their cones canonically.

The question this card leaves open: which tilts can be undone and redone one summand at a time, the question that cluster categories organise.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Assem, Simson and Skowroński, [*Elements of the Representation Theory of Associative Algebras*, Vol. 1](https://doi.org/10.1017/CBO9780511614309) (Cambridge, 2006): chapter VI on tilting modules, torsion pairs and the Brenner–Butler theorem; chapter VIII on tilted algebras.
- Happel, [*Triangulated Categories in the Representation of Finite Dimensional Algebras*](https://doi.org/10.1017/CBO9780511629228) (Cambridge, 1988): the derived equivalence of a tilting module, chapter III, and orientations of trees.
- Brenner and Butler, [Generalizations of the Bernstein-Gelfand-Ponomarev reflection functors](https://doi.org/10.1007/BFb0088461), Representation Theory II, Lecture Notes in Mathematics 832 (1980) 103–169: the original torsion-pair theorem.
- Auslander, Platzeck and Reiten, [Coxeter functors without diagrams](https://doi.org/10.1090/S0002-9947-1979-0530043-2), Trans. Amer. Math. Soc. 250 (1979) 1–46: the APR tilting module and its match with reflection functors.
- Rickard, [Morita theory for derived categories](https://doi.org/10.1112/jlms/s2-39.3.436), J. London Math. Soc. (2) 39 (1989) 436–456: tilting complexes and the derived Morita theorem.
