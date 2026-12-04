# Quivers and path algebras: a directed graph's paths, multiplied by joining end to start, form an algebra whose modules are exactly the ways of placing a vector space at each vertex and a linear map on each arrow

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → Quivers and path algebras

---

## General Overview

Three delivery depots, A, B and C, are grouped by distance at three thresholds. At 5 km each depot is its own group. At 10 km, A and B join. At 20 km all three are one group. Give each group one basis vector, and the record becomes spaces of dimensions 3, 2 and 1, joined by two "merge" maps.

What is the record made of? It splits into three pieces that cannot be split further: a group that lives through all three thresholds, one absorbed at 20 km, and one absorbed at 10 km. Written by where each piece lives, they are `111`, `110` and `100`: the record's **barcode**.

The record has a shape: dots 1 → 2 → 3, a vector space on each dot and a linear map on each arrow. A directed graph used this way is a **quiver**, and the data is a **representation** of it. The trick is to turn the quiver into an algebra, the **path algebra**, whose basis is its paths. Its modules are then exactly the representations, so ring theory (projective modules, Ext, unique splitting) applies to dots and arrows.

For 1 → 2 → 3 the path algebra is 6-dimensional: the lower triangular 3 by 3 matrices. Its modules are built from six indecomposable pieces, `100`, `010`, `001`, `110`, `011` and `111`.

**The paths of a quiver, multiplied by joining one's end to the next one's start, form an algebra whose modules are exactly the representations; it is always hereditary, finite-dimensional exactly when there is no directed cycle, and the Euler form of the graph gives dim Hom minus dim Ext¹ for any two representations.**

**What kind of fact this is:** quiver, path algebra and representation are definitions. "Finite-dimensional exactly when acyclic", "modules are representations", the standard resolution, heredity and the Euler-form identity are theorems, proved on this card in Why it works. The field is the rationals $`\mathbb{Q}`$, and the checks work exactly.

### The picture: the depot record as a representation

```mermaid
flowchart LR
    V1["vertex 1, 5 km<br/>Q^3: groups A, B, C"] -->|"arrow a: merge A and B<br/>matrix [[1, 1, 0], [0, 0, 1]]"| V2["vertex 2, 10 km<br/>Q^2: groups AB, C"]
    V2 -->|"arrow b: merge all<br/>matrix [[1, 1]]"| V3["vertex 3, 20 km<br/>Q^1: group ABC"]
```

The quiver is the two arrows. The representation is the spaces in the boxes and the matrices on the arrows.

---

## The formula

Notation first, in words.

- $`k`$ is the field; here $`k = \mathbb{Q}`$.
- A **quiver** $`Q`$ is a finite directed graph; loops and repeated arrows are allowed ([Directed graphs](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/06-directed-graphs-and-topological-order.md)). $`Q_0`$ is its vertex set, $`Q_1`$ its arrow set. Arrow $`a`$ runs from its source $`s(a)`$ to its target $`t(a)`$.
- A **path** is a run of arrows, each starting where the last ended; repeats are allowed, so it is what graph theory calls a walk. Each vertex i also has a **trivial path** $`e_i`$ of length 0.
- **Convention, fixed once:** paths are written right to left, as maps compose. With $`a\colon 1 \to 2`$ and $`b\colon 2 \to 3`$, "a, then b" is written $`ba`$.

The **path algebra** $`kQ`$ has the paths as a basis. Two paths multiply by joining, or give 0 if they do not meet:

```math
kQ = \bigoplus_{p \text{ a path}} k\,p, \qquad q \cdot p = \begin{cases} qp & \text{if } t(p) = s(q) \\ 0 & \text{otherwise} \end{cases}
```

**Read it aloud:** the path algebra is all combinations of paths, and q times p is "walk p, then walk q" when that walk exists, and zero when it does not.

So $`b \cdot a = ba`$, but $`a \cdot b = 0`$. The $`e_i`$ are **idempotents** (each equals its own square), and their sum is the algebra's 1. With $`A`$ the adjacency matrix ($`A_{ij}`$ counts arrows from i to j), $`(A^L)_{ij}`$ counts paths of length L ([The adjacency matrix](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/07-adjacency-matrix-and-walk-counting.md)), so

```math
\dim_k kQ = \sum_{i,j} C_{ij}, \qquad C = I + A + A^2 + \cdots = (I - A)^{-1} \ \text{ when } A^L = 0 \text{ for some } L
```

A **representation** $`M`$ puts a space $`M_i`$ at each vertex and a linear map $`M_a\colon M_{s(a)} \to M_{t(a)}`$ on each arrow. Its **dimension vector** $`d`$ lists the $`\dim M_i`$, written as a string such as `321`. Three kinds get names:

- $`S_i`$, the **simple** at i: $`k`$ at vertex i, 0 elsewhere.
- $`P_i = kQ\,e_i`$, the **projective** at i: spanned by the paths that start at i.
- $`I_i`$, the **injective** at i: at vertex j, one basis vector for each path from j to i. An arrow a out of j sends the vector of a path whose first arrow is a to the vector of the rest of that path, and every other basis vector to 0. It mirrors $`P_i`$: arrows are dropped from the front of paths instead of added at the end.

Every representation has a **standard resolution**, where $`P \otimes V`$ means one copy of $`P`$ per basis vector of the space $`V`$:

```math
0 \to \bigoplus_{a \in Q_1} P_{t(a)} \otimes M_{s(a)} \xrightarrow{\ g\ } \bigoplus_{i \in Q_0} P_i \otimes M_i \xrightarrow{\ f\ } M \to 0
```

**Read it aloud:** M is covered by one projective per vertex, the overlap is one projective per arrow, and the overlap has no overlap of its own.

That last clause says $`kQ`$ is **hereditary**. Counting dimensions in it gives the **Euler form**:

```math
\langle d, e \rangle = \sum_{i \in Q_0} d_i e_i - \sum_{a \in Q_1} d_{s(a)}\, e_{t(a)} = \dim \mathrm{Hom}(M, N) - \dim \mathrm{Ext}^1(M, N)
```

**Read it aloud:** multiply the dimension vectors vertex by vertex and add, subtract one product per arrow (source from the first, target from the second), and the result is the number of independent maps from M to N minus the number of independent ways to glue N under M ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md)).

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$ | the field the spaces live over | $`\mathbb{Q}`$ | — |
| $`Q`$, $`Q_0`$, $`Q_1`$, $`n`$ | the quiver, its vertices, its arrows, the number of vertices | 1 → 2 → 3; $`n = 3`$; arrows a, b | more arrows, more paths |
| $`s(a)`$, $`t(a)`$ | where arrow a starts and ends | $`s(a) = 1`$, $`t(a) = 2`$ | — |
| $`p`$, $`q`$, $`L`$, $`e_i`$ | paths; a path's length; the trivial path at vertex i, an idempotent | $`ba`$, length 2; $`e_1, e_2, e_3`$ | — |
| $`kQ`$ | the path algebra: paths as a basis | dimension 6 | a cycle makes it infinite |
| $`A`$, $`C`$, $`I`$, $`E_{ji}`$ | adjacency matrix; path counts $`C_{ij}`$ from i to j; identity; matrix unit for a path i → j | $`C`$ = `[[1, 1, 1], [0, 1, 1], [0, 0, 1]]` | each new arrow adds paths |
| $`M = (M_i, M_a)`$, $`r_{ij}`$ | a representation: spaces and maps; rank of its map from i to j | the depot record; $`r_{12} = 2`$ | a higher rank, a longer bar |
| $`d`$, $`e`$ | dimension vectors of M and N | `321` for the depots | — |
| $`S_i`$, $`P_i`$, $`I_i`$ | simple, projective, injective at i | $`P_1`$ = `111`, $`I_1 = S_1`$ = `100` | — |
| $`P \otimes V`$ | one copy of P per basis vector of V | for $`S_1`$: $`P_2 \otimes M_1`$, one copy of `011` | — |
| $`g`$, $`f`$, $`\delta`$, $`D`$ | the two maps of the standard resolution; the commuting test of Step 5; a derivation, the corner of a gluing | for $`S_1`$: dimensions 2 → 3 → 1; on 1 → 2, $`D(a) = 1`$ gives `11` | — |
| $`\langle d, e\rangle`$ | the Euler form | $`\langle 100, 010\rangle = -1`$ | more arrows push it down |

### When it holds

- **A field.** Over the integers, Ext picks up torsion that no dimension count sees ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md)).
- **No directed cycle, for finite dimension.** One loop gives paths $`e, x, x^2, \dots`$ without end: the polynomial ring $`k[x]`$.
- **No relations, for heredity.** Set $`ba = 0`$ and the standard resolution of $`S_1`$ is no longer exact on the left ([Bound quiver algebras](02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md)).
- **One composition convention.** Left to right mirrors everything: projectives sit on paths ending at i, and the matrices turn upper triangular. Mixing the two gives products that are not paths.
- **Finite-dimensional representations.** The Euler form counts dimensions, so they must be finite.

---

## Why it works

### Step 0: paths sort themselves by start and end

Multiplying by $`e_j`$ on the left keeps only the paths ending at j. Multiplying by $`e_i`$ on the right keeps only those starting at i. So the trivial paths cut the algebra into pieces $`e_j\, kQ\, e_i`$, each spanned by the paths from i to j.

That sorting is the engine. It makes the algebra a matrix-like ring, splits every module by vertex, and makes the projective at i the paths out of i.

### Step 1: the algebra, its size and its matrix picture

Joining walks is associative, and $`e_1 + e_2 + e_3`$ is a 1, since each path has one start and one end. On 1 → 2 → 3 the paths are $`e_1, e_2, e_3`$, then $`a, b`$, then $`ba`$: six. The adjacency matrix agrees: $`I + A + A^2`$ has six entries equal to 1, and $`A^3 = 0`$.

Send a path from i to j to the matrix unit $`E_{ji}`$, with a single 1 in row j, column i. Matrix units multiply like paths: $`E_{lj} E_{ji} = E_{li}`$, and the product is 0 when the inner indices differ ([Matrix multiplication](../../03-Algebra/04-Matrices/03-matrix-multiplication.md)). The six paths land on the six spots on or below the diagonal:

```math
x_1 e_1 + x_2 e_2 + x_3 e_3 + x_a\, a + x_b\, b + x_{ba}\, ba \ \longmapsto\ \begin{pmatrix} x_1 & 0 & 0 \\ x_a & x_2 & 0 \\ x_{ba} & x_b & x_3 \end{pmatrix}
```

**Finite exactly when acyclic.** A directed cycle can be walked round forever, giving infinitely many paths. Without one, the vertices can be listed with every arrow pointing forward, so a path has at most $`n - 1`$ arrows and $`A^n = 0`$ ([Directed graphs](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/06-directed-graphs-and-topological-order.md)). Then $`C(I - A)`$ telescopes to $`I - A^n = I`$.

The **Kronecker quiver**, two arrows from 1 to 2, has four paths. Its algebra is the shape `[[k, 0], [k^2, k]]`, with one corner dimension per arrow ([The Kronecker quiver](04-kronecker-quiver-and-tame-representation-type.md)).

### Step 2: modules are representations

Take a left module $`M`$ over $`kQ`$ and put $`M_i = e_i M`$. The $`e_i`$ are idempotents that multiply to 0 in pairs and add to 1, so $`M = M_1 \oplus M_2 \oplus M_3`$. An arrow $`a\colon i \to j`$ equals $`e_j\, a\, e_i`$, so it carries $`M_i`$ into $`M_j`$: a linear map $`M_a`$.

Back the other way: let a path act on its start's summand by running the arrow maps along it, and by 0 on the other summands. Joining paths is composing maps, so this is a module. The two constructions undo each other.

Maps match too. A module map commutes with each $`e_i`$, so it is a family $`F_i\colon M_i \to N_i`$. It commutes with each arrow, so $`F_j M_a = N_a F_i`$. The checks compute Hom both ways, and the two agree on all 36 pairs of the six pieces.

### Step 3: simples, projectives, injectives

For an acyclic quiver the paths of length at least 1 span the Jacobson radical (here, the largest ideal whose powers reach 0), and removing them leaves one $`k`$ per vertex. So the simple modules are the $`S_i`$.

Since $`1 = e_1 + e_2 + e_3`$, the algebra splits as $`kQ = P_1 \oplus P_2 \oplus P_3`$, so each $`P_i`$ is a summand of a free module: projective. $`P_i = kQ\,e_i`$ holds, at vertex j, the paths from i to j. Its dimension vector is row i of $`C`$: $`P_1`$ = `111`, $`P_2`$ = `011`, $`P_3`$ = `001`. A map out of $`P_i`$ is fixed by where it sends $`e_i`$, which may be any vector of $`M_i`$:

```math
\mathrm{Hom}(P_i, M) \cong e_i M = M_i
```

The top of $`P_i`$ (what is left after dividing by the radical) is $`S_i`$, so $`P_i`$ is the projective cover of $`S_i`$, one of the principal indecomposables of [Semiperfect rings and projective covers](../12-Noncommutative%20Rings/10-semiperfect-rings-and-projective-covers.md).

The injective $`I_i`$ is the mirror image, with dimension vector column i of $`C`$: `100`, `110`, `111`. The checks confirm Hom out of $`P_i`$ and into $`I_i`$ both have the dimension of $`M_i`$, and that Ext¹ out of every $`P_i`$ and into every $`I_i`$ is 0.

### Step 4: the standard resolution, and why path algebras are hereditary

The map $`f`$ is the action, $`p \otimes m \mapsto p\,m`$, onto since $`e_i \otimes m \mapsto m`$. The map $`g`$ records that an arrow can act in two places:

```math
g(p \otimes m) = pa \otimes m - p \otimes M_a m \quad \text{for } p \in P_{t(a)},\ m \in M_{s(a)}
```

Both terms go to $`p\,a\,m`$, so $`f g = 0`$. Exactness needs two more facts: g is one to one, and whatever f kills comes from g.

<details>
<summary>Detailed proof: the standard resolution is exact</summary>

**g is one to one.** In a nonzero $`x`$, take the terms $`p \otimes m`$ with p of greatest length L. Each yields $`pa \otimes m`$ of length L + 1 in $`g(x)`$, and every other term has length at most L, so nothing cancels them. Different arrows give different paths pa, since a path remembers its first arrow. So $`g(x) \ne 0`$.

**Whatever f kills comes from g.** A path of positive length is $`p'a`$, with a its first arrow, and

$`\displaystyle p'a \otimes m \;=\; g(p' \otimes m) + p' \otimes M_a m,`$

with $`p'`$ shorter. Repeating, every element of the middle term is an image under g plus an element of $`\bigoplus_i e_i \otimes M_i`$. On that piece f is one to one. So if $`f(y) = 0`$, the piece is 0 and y lies in the image of g.

</details>

Each $`P \otimes V`$ is a sum of projectives, so every module has a projective resolution of length at most 1. That is global dimension at most 1: **hereditary** ([Global dimension](../13-Ring%20Constructions/08-global-dimension-of-rings.md)). So $`\mathrm{Ext}^2 = 0`$ throughout, and submodules of projectives are projective.

On $`S_1`$ the resolution is $`0 \to P_2 \to P_1 \to S_1 \to 0`$, dimensions 2 → 3 → 1. The checks build g and f as matrices for all six pieces and find g one to one, f onto, $`fg = 0`$ and the dimensions adding up.

### Step 5: the Euler form counts Hom minus Ext

Apply $`\mathrm{Hom}(-, N)`$ to the standard resolution. By Step 3, $`\mathrm{Hom}(P_i \otimes M_i, N)`$ is the linear maps $`M_i \to N_i`$, of dimension $`d_i e_i`$, and the arrow terms give the maps $`M_{s(a)} \to N_{t(a)}`$. Projectives have no Ext, so the long exact sequence stops after four terms (Ringel, 1976):

```math
0 \to \mathrm{Hom}(M, N) \to \bigoplus_{i} \mathrm{Hom}_k(M_i, N_i) \xrightarrow{\ \delta\ } \bigoplus_{a} \mathrm{Hom}_k(M_{s(a)}, N_{t(a)}) \to \mathrm{Ext}^1(M, N) \to 0
```

Here $`\delta`$ sends a family $`(F_i)`$ to $`F_{t(a)} M_a - N_a F_{s(a)}`$ on each arrow: how far it is from commuting. Dimensions in an exact sequence alternate to zero, so Hom minus Ext¹ is the dimension of the first sum of linear maps minus that of the second: the Euler form. In matrix form it is $`d^{\mathsf{T}} (I - A)\, e`$. The checks confirm $`C(I - A) = I`$, so the projective $`P_i`$, whose dimension vector is row i of $`C`$, has $`\langle \dim P_i, e\rangle = e_i`$: this matches $`\mathrm{Hom}(P_i, N) = N_i`$ and $`\mathrm{Ext}^1(P_i, N) = 0`$.

Computing Ext¹ as the cokernel of $`\delta`$ makes the identity hold by counting alone, so the checks also find Ext¹ a second way, from gluings. Glue N under M by putting $`N_i \oplus M_i`$ at each vertex. Each path p then acts by its action on N, its action on M, and a corner $`D(p)`$ from M to N. The action multiplies correctly exactly when $`D(qp) = q\,D(p) + D(q)\,p`$ for every pair of paths: D is a **derivation**. Choosing a different copy of M inside the gluing changes D only by an **inner** derivation, one built from a single linear map from M to N. So Ext¹ is the derivations modulo the inner ones. This road uses all 36 products of paths and never the four-term sequence. It agrees with the cokernel of $`\delta`$ on all 36 pairs of the six pieces, and Hom minus this Ext¹ equals the Euler form on all 36.

On the quiver 1 → 2, $`\langle (1, 0), (0, 1)\rangle = -1`$. There is no map from $`S_1`$ to $`S_2`$, so $`\dim \mathrm{Ext}^1(S_1, S_2) = 1`$. The gluing is $`P_1`$ = `11` with an isomorphism on the arrow. It is not the split sum $`S_1 \oplus S_2`$: its endomorphisms have dimension 1, the split sum's 2. On the Kronecker quiver the count is $`-2`$: one gluing per arrow.

### Step 6: the six pieces of 1 → 2 → 3, and the depot barcode

Each piece is a run of 1s with identity maps. Each has endomorphism dimension 1, so a local endomorphism ring, so it is indecomposable, and the Krull-Schmidt theorem makes splittings unique ([Local rings and Krull-Schmidt](../12-Noncommutative%20Rings/09-noncommutative-local-rings-and-krull-schmidt.md)). That there are no others is [Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md). The full Hom and Ext¹ table is in the code output; for example Ext¹(`010`, `001`) = 1, glued as `011`.

For the depots, write $`r_{ij}`$ for the rank of the map from vertex i to vertex j, with $`r_{ii} = \dim M_i`$ and $`r = 0`$ off the quiver. The bar from i to j appears

```math
r_{ij} - r_{i-1,\,j} - r_{i,\,j+1} + r_{i-1,\,j+1}
```

times. With $`r_{12} = 2`$, $`r_{23} = 1`$, $`r_{13} = 1`$, the bars are `100`, `110` and `111`, once each. The checks confirm it by Hom: for each of the six pieces, dim Hom from the record into it equals the sum, over the three bars, of dim Hom from that bar into it: 6 of 6.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| paths of 1 → 2 → 3 | lengths 0, 1, 2: 3 + 2 + 1 | **6** |
| a product | $`E_{32} E_{21} = E_{31}`$, so $`b \cdot a = ba`$ | $`ba`$, row 3, column 1 |
| the other order | $`E_{21} E_{32} = 0`$ | $`a \cdot b = 0`$ |
| path counts | $`C = I + A + A^2`$ | `[[1, 1, 1], [0, 1, 1], [0, 0, 1]]` |
| projectives | rows of $`C`$ | `111`, `011`, `001` |
| injectives | columns of $`C`$ | `100`, `110`, `111` |
| resolution of $`S_1`$ | $`\dim P_1 - \dim P_2 = 3 - 2`$ | 1 = $`\dim S_1`$ |
| Euler form on 1 → 2 | $`\langle (1, 0), (0, 1) \rangle = 0 - 1 \cdot 1`$ | $`-1`$ |
| Ext¹ on 1 → 2 | Hom is 0, so Ext¹ is $`0 - (-1)`$ | **1** |
| Kronecker | $`\langle (1, 0), (0, 1) \rangle = 0 - 2`$ | Ext¹ = **2** |
| depot ranks | $`r_{12}, r_{23}, r_{13}`$ | 2, 1, 1 |
| depot barcode | rank formula | **`100` + `110` + `111`** |

The depot record is one group lasting to 20 km, one absorbed at 20 km, and one absorbed at 10 km, and no other splitting of it exists.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| A directed cycle: one loop | 6 paths to length 5, 11 to length 10; $`A^{10}`$ = `[[1]]` | the path algebra is $`k[x]`$, infinite-dimensional |
| A relation $`ba = 0`$ | dimension 5; for $`S_1`$, g has rank 1 on a 2-dimensional space | g is not one to one: the algebra is not hereditary |
| Euler form with arrows reversed | $`\langle S_1, S_2\rangle = 0`$, $`\langle S_2, S_1\rangle = -1`$ | the true Ext¹ are 1 and 0: the form is not symmetric |
| Projectives from paths ending at i | `100`, `110`, `111`; Ext¹(`100`, `010`) = 1 | those are the injectives, and `100` glues, so it is not projective |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. Every rank is found by exact integer row reduction over $`\mathbb{Q}`$, so no rounding enters. The checks take four independent roads:

1. Path counts by growing paths one arrow at a time, against the sum of adjacency-matrix powers.
2. Products by joining paths, against products of matrix units.
3. Hom by matrices commuting with all six paths (the module side), against families of vertex maps commuting with the arrows (the representation side). Hom from $`P_i`$ and into $`I_i`$ is checked against the dimension vector.
4. Ext¹ from the map $`\delta`$, against Ext¹ as derivations modulo inner derivations, which uses every product of paths and never $`\delta`$; then Hom minus that Ext¹ against the Euler form. Ext¹ is also tested where the answer is known another way: zero out of projectives and into injectives, and nonzero for a gluing whose endomorphisms differ from the split sum's.

The standard resolution is built as two explicit matrices for each of the six pieces, and its ranks are checked.

### Python

```python
# Quivers and path algebras -- the check behind the card.  Nothing is imported.  Field: the rationals Q,
# worked exactly by integer row reduction.  Paths are written right to left: "ba" means arrow a first, then b.
def rank(rows):                                     # exact rank over Q
    m, rk = [r[:] for r in rows], 0
    for c in range(len(m[0]) if m else 0):
        piv = next((i for i in range(rk, len(m)) if m[i][c]), None)
        if piv is not None:
            m[rk], m[piv] = m[piv], m[rk]
            for i in range(len(m)):
                if i != rk and m[i][c]:
                    f, g = m[i][c], m[rk][c]
                    m[i] = [g * x - f * y for x, y in zip(m[i], m[rk])]
            rk += 1
    return rk

def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def end(p, arr): return arr[p[1][-1]][1] if p[1] else p[0]          # a path is (start vertex, arrows in order walked)
def times(q, p, arr): return (p[0], p[1] + q[1]) if end(p, arr) == q[0] else None   # q * p = first p, then q; None is zero
def euler(d, e, arr): return sum(x * y for x, y in zip(d, e)) - sum(d[s] * e[t] for s, t in arr)

def paths(n, arr, top):                             # road one: grow paths an arrow at a time
    level, out = [(i, ()) for i in range(n)], []
    for _ in range(top + 1):
        out += level
        level = [(s, w + (k,)) for s, w in level for k, (u, v) in enumerate(arr) if u == end((s, w), arr)]
    return out

def walks(n, arr, top):                             # road two: add up the entries of I + A + ... + A^top
    A = [[arr.count((i, j)) for j in range(n)] for i in range(n)]
    P, total = [[int(i == j) for j in range(n)] for i in range(n)], 0
    for _ in range(top + 1):
        total, P = total + sum(map(sum, P)), mul(P, A)
    return total, P, A

def rep(n, arr, B, d, maps):                        # a representation, and the action of each path on V
    off, N = [sum(d[:i]) for i in range(n)], sum(d)
    def act(p):
        X = [[int(i == j and off[p[0]] <= i < off[p[0]] + d[p[0]]) for j in range(N)] for i in range(N)]
        for k in p[1]:
            s, t = arr[k]
            Y = [[maps[k][r - off[t]][c - off[s]] if off[t] <= r < off[t] + d[t] and off[s] <= c < off[s] + d[s]
                  else 0 for c in range(N)] for r in range(N)]
            X = mul(Y, X)
        return X
    return d, maps, {p: act(p) for p in B}

def hom_module(M, N, B):                            # road one to Hom: F with F p = p F for every path p
    m, n = sum(M[0]), sum(N[0])                     # unknown F[R][K] is entry R * m + K
    eqs = [[M[2][p][K][c] * (R == r) - N[2][p][r][R] * (K == c) for R in range(n) for K in range(m)]
           for p in B for r in range(n) for c in range(m)]
    return n * m - rank(eqs)

def delta(M, N, arr):                               # road two: (phi_i) -> phi_t M_a - N_a phi_s
    d, e = M[0], N[0]
    keys = [(v, R, K) for v in range(len(d)) for R in range(e[v]) for K in range(d[v])]
    rows = [[(M[1][k][K][c] if v == t and R == r else 0) - (N[1][k][r][R] if v == s and K == c else 0)
             for v, R, K in keys] for k, (s, t) in enumerate(arr) for r in range(e[t]) for c in range(d[s])]
    rk = rank(rows) if rows and keys else 0
    return len(keys) - rk, len(rows) - rk           # dim Hom, dim Ext^1

def ext_der(M, N, B, arr):                          # road three to Ext^1: derivations D(qp) = q D(p) + D(q) p,
    n, m = sum(N[0]), sum(M[0])                     # less the inner ones p F - F p; unknown D(p)[R][K]
    eqs = [[((p, R, K) == (times(q, w, arr), r, c)) - (p == w and K == c) * N[2][q][r][R] - (p == q and R == r) * M[2][w][K][c]
            for p in B for R in range(n) for K in range(m)] for q in B for w in B for r in range(n) for c in range(m)]
    return len(B) * n * m - rank(eqs) - (n * m - hom_module(M, N, B))

Q3, K2, L1, A2 = [(0, 1), (1, 2)], [(0, 1), (0, 1)], [(0, 0)], [(0, 1)]
B3, a, b = paths(3, Q3, 5), (0, (0,)), (1, (1,))
nm = lambda p: "".join("ab"[k] for k in reversed(p[1])) or f"e{p[0] + 1}" if p else "0"
total, cube, A = walks(3, Q3, 2)
C = [[sum(1 for p in B3 if p[0] == i and end(p, Q3) == j) for j in range(3)] for i in range(3)]
IA = [[int(i == j) - A[i][j] for j in range(3)] for i in range(3)]
unit = {p: [[int((r, c) == (end(p, Q3), p[0])) for c in range(3)] for r in range(3)] for p in B3}
prods = [(q, p, times(q, p, Q3)) for q in B3 for p in B3]
hits = sum(mul(unit[q], unit[p]) == (unit[r] if r else [[0] * 3] * 3) for q, p, r in prods)
spots = sorted((end(p, Q3) + 1, p[0] + 1) for p in B3)
print(f"paths of 1->2->3 by length {[sum(len(p[1]) == L for p in B3) for L in range(3)]}, total {len(B3)}; by adjacency powers {walks(3, Q3, 5)[0]}")
print(f"b*a = {nm(times(b, a, Q3))}, a*b = {nm(times(a, b, Q3))}, a*e1 = {nm(times(a, (0, ()), Q3))}, e1*a = {nm(times((0, ()), a, Q3))}")
print(f"path i->j as matrix unit E_ji: products agree {hits} of {len(prods)}; (row, column) spots {spots}")
print(f"Kronecker 1=>2: {len(paths(2, K2, 5))} paths, {walks(2, K2, 5)[0]} by adjacency powers")
print(f"one loop: paths up to length 5: {len(paths(1, L1, 5))}, up to 10: {walks(1, L1, 10)[0]}; A^10 = {walks(1, L1, 9)[1]}")
print(f"1->2->3: A^3 = {cube}; path counts C = {C}; C(I - A) = {mul(C, IA)}")
iv = lambda i, j: [int(i <= v <= j) for v in range(3)]
six = [rep(3, Q3, B3, d, [[[1] * d[s] for _ in range(d[t])] for s, t in Q3]) for d in (iv(0, 0), iv(1, 1), iv(2, 2), iv(0, 1), iv(1, 2), iv(0, 2))]
lab = ["".join(map(str, X[0])) for X in six]
axioms = sum(mul(X[2][q], X[2][p]) == (X[2][r] if r else [[0] * sum(X[0])] * sum(X[0])) for X in six for q, p, r in prods)
print(f"module axioms (qp) m = q (p m) on the six indecomposables: {axioms} of {6 * len(prods)}")
HE = {(i, j): delta(six[i], six[j], Q3) for i in range(6) for j in range(6)}
print("dim Hom(M, N) / dim Ext^1(M, N), row M, column N:  " + "  ".join(lab))
for i in range(6):
    print(f"  {lab[i]}:  " + "  ".join(f"{HE[(i, j)][0]}/{HE[(i, j)][1]}" for j in range(6)))
agree = sum(hom_module(six[i], six[j], B3) == HE[(i, j)][0] for i in range(6) for j in range(6))
ED = {(i, j): ext_der(six[i], six[j], B3, Q3) for i in range(6) for j in range(6)}   # Ext^1 by derivations
dext, eul = sum(ED[k] == HE[k][1] for k in HE), sum(euler(six[i][0], six[j][0], Q3) == hom_module(six[i], six[j], B3) - ED[(i, j)] for i, j in HE)
P, I = ["".join(map(str, r)) for r in C], ["".join(str(C[r][c]) for r in range(3)) for c in range(3)]
print(f"P_i, paths starting at i: {' '.join(P)}; I_i, paths ending at i: {' '.join(I)}")
yoneda = sum(hom_module(six[lab.index(P[i])], X, B3) == X[0][i] and hom_module(X, six[lab.index(I[i])], B3) == X[0][i]
             for i in range(3) for X in six)
print(f"Hom by module maps = Hom by vertex maps: {agree} of 36; Hom(P_i, M) = M_i = Hom(M, I_i): {yoneda} of 18\n"
      f"Ext^1 by derivations = Ext^1 by delta: {dext} of 36; Hom - Ext^1 by derivations = Euler form: {eul} of 36")
proj, inj = all(HE[(lab.index(x), j)][1] == 0 for x in P for j in range(6)), all(HE[(j, lab.index(x))][1] == 0 for x in I for j in range(6))
print(f"Ext^1(P_i, N) = 0 for all N: {'yes' if proj else 'no'}; Ext^1(M, I_i) = 0 for all M: {'yes' if inj else 'no'}; End dims {[HE[(i, i)][0] for i in range(6)]}")
std = []
for X in six:
    d, off = X[0], [sum(X[0][:i]) for i in range(3)]
    U = [(k, p, m) for k, (s, t) in enumerate(Q3) for p in B3 if p[0] == t for m in range(d[s])]
    W = [(p, m) for p in B3 for m in range(d[p[0]])]
    g = [[0] * len(U) for _ in W]
    for col, (k, p, m) in enumerate(U):
        g[W.index((times(p, (Q3[k][0], (k,)), Q3), m))][col] += 1        # p a (x) m
        for x in range(d[Q3[k][1]]):
            g[W.index((p, x))][col] -= X[1][k][x][m]                   # minus p (x) a m
    f = [[X[2][p][r][off[p[0]] + m] for p, m in W] for r in range(sum(d))]
    std.append((len(U), len(W), sum(d), rank(g), rank(f), mul(f, g) == [[0] * len(U) for _ in f]))
print("standard resolution, dims U -> W -> M and ranks of g, f:\n  " + "; ".join(f"{l}: {u}->{w}->{m}, {rg},{rf}" for l, (u, w, m, rg, rf, z) in zip(lab, std)))
B2 = paths(2, A2, 3)
S1, S2 = rep(2, A2, B2, [1, 0], [[]]), rep(2, A2, B2, [0, 1], [[[]]])
P1, split = rep(2, A2, B2, [1, 1], [[[1]]]), rep(2, A2, B2, [1, 1], [[[0]]])
KS1, KS2 = rep(2, K2, [], [1, 0], [[], []]), rep(2, K2, [], [0, 1], [[[]], [[]]])
print(f"1->2: <(1,0),(0,1)> = {euler((1, 0), (0, 1), A2)}, Ext^1(S1, S2) = {delta(S1, S2, A2)[1]}; End of 11 with map 1: {hom_module(P1, P1, B2)}, with map 0: {hom_module(split, split, B2)}")
print(f"Kronecker: <(1,0),(0,1)> = {euler((1, 0), (0, 1), K2)}, Ext^1(S1, S2) = {delta(KS1, KS2, K2)[1]}")
cl = rep(3, Q3, B3, [3, 2, 1], [[[1, 1, 0], [0, 0, 1]], [[1, 1]]])
r12, r23, r13 = rank(cl[1][0]), rank(cl[1][1]), rank(mul(cl[1][1], cl[1][0]))
bars = [3 - r12, 2 - r23 - r12 + r13, 1 - r23, r12 - r13, r23 - r13, r13]
additive = sum(delta(cl, X, Q3)[0] == sum(bars[i] * HE[(i, j)][0] for i in range(6)) for j, X in enumerate(six))
print(f"clusters 3 -> 2 -> 1: ranks {r12}, {r23}, {r13}; bars {' '.join(f'{l}:{m}' for l, m in zip(lab, bars))}; Hom(M, X) additive {additive} of 6")
print(f"mistake, Euler arrows reversed: <S1,S2> = {euler((1, 0), (0, 1), [(1, 0)])}, <S2,S1> = {euler((0, 1), (1, 0), [(1, 0)])}; true Ext^1 {delta(S1, S2, A2)[1]} and {delta(S2, S1, A2)[1]}")
print(f"mistake, paths ending at i as projectives: {' '.join(I)}; Ext^1(100, 010) = {HE[(0, 1)][1]}")
Bb = [p for p in B3 if p[1] != (0, 1)]                # the relation ba = 0 removes the path ba
gb = [[int(times(p, a, Q3) == q) for p in Bb if p[0] == 1] for q in Bb if q[0] == 0]
print(f"mistake, relation ba = 0: dim {len(Bb)}; S1: U = {len(gb[0])}, W = {len(gb)}, rank g = {rank(gb)}, not injective")
assert total == len(B3) == 6 and walks(2, K2, 5)[0] == len(paths(2, K2, 5)) == 4   # two roads to path counts
assert hits == 36 and spots == [(r, c) for r in range(1, 4) for c in range(1, r + 1)]   # lower triangular
assert mul(C, IA) == [[int(i == j) for j in range(3)] for i in range(3)] and cube == [[0] * 3] * 3
assert axioms == 216 and agree == 36 and yoneda == 18 and dext == eul == 36   # module side = representation side
assert proj and inj and P == ["111", "011", "001"] and I == ["100", "110", "111"]
assert all(rg == u and rf == m and u + m == w and z for u, w, m, rg, rf, z in std)   # heredity
assert delta(S1, S2, A2)[1] == 1 and hom_module(P1, P1, B2) == 1 < hom_module(split, split, B2)
assert delta(KS1, KS2, K2)[1] == 2 and bars == [1, 0, 0, 1, 0, 1] and additive == 6 and rank(gb) < len(gb[0])
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
paths of 1->2->3 by length [3, 2, 1], total 6; by adjacency powers 6
b*a = ba, a*b = 0, a*e1 = a, e1*a = 0
path i->j as matrix unit E_ji: products agree 36 of 36; (row, column) spots [(1, 1), (2, 1), (2, 2), (3, 1), (3, 2), (3, 3)]
Kronecker 1=>2: 4 paths, 4 by adjacency powers
one loop: paths up to length 5: 6, up to 10: 11; A^10 = [[1]]
1->2->3: A^3 = [[0, 0, 0], [0, 0, 0], [0, 0, 0]]; path counts C = [[1, 1, 1], [0, 1, 1], [0, 0, 1]]; C(I - A) = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
module axioms (qp) m = q (p m) on the six indecomposables: 216 of 216
dim Hom(M, N) / dim Ext^1(M, N), row M, column N:  100  010  001  110  011  111
  100:  1/0  0/1  0/0  0/0  0/1  0/0
  010:  0/0  1/0  0/1  1/0  0/0  0/0
  001:  0/0  0/0  1/0  0/0  1/0  1/0
  110:  1/0  0/0  0/1  1/0  0/1  0/0
  011:  0/0  1/0  0/0  1/0  1/0  1/0
  111:  1/0  0/0  0/0  1/0  0/0  1/0
P_i, paths starting at i: 111 011 001; I_i, paths ending at i: 100 110 111
Hom by module maps = Hom by vertex maps: 36 of 36; Hom(P_i, M) = M_i = Hom(M, I_i): 18 of 18
Ext^1 by derivations = Ext^1 by delta: 36 of 36; Hom - Ext^1 by derivations = Euler form: 36 of 36
Ext^1(P_i, N) = 0 for all N: yes; Ext^1(M, I_i) = 0 for all M: yes; End dims [1, 1, 1, 1, 1, 1]
standard resolution, dims U -> W -> M and ranks of g, f:
  100: 2->3->1, 2,1; 010: 1->2->1, 1,1; 001: 0->1->1, 0,1; 110: 3->5->2, 3,2; 011: 1->3->2, 1,2; 111: 3->6->3, 3,3
1->2: <(1,0),(0,1)> = -1, Ext^1(S1, S2) = 1; End of 11 with map 1: 1, with map 0: 2
Kronecker: <(1,0),(0,1)> = -2, Ext^1(S1, S2) = 2
clusters 3 -> 2 -> 1: ranks 2, 1, 1; bars 100:1 010:0 001:0 110:1 011:0 111:1; Hom(M, X) additive 6 of 6
mistake, Euler arrows reversed: <S1,S2> = 0, <S2,S1> = -1; true Ext^1 1 and 0
mistake, paths ending at i as projectives: 100 110 111; Ext^1(100, 010) = 1
mistake, relation ba = 0: dim 5; S1: U = 2, W = 2, rank g = 1, not injective
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Quivers and path algebras -- the same check as the Python, in Rust.  No crates.  Field: the rationals Q, worked
// exactly by integer row reduction (i128, checked, each row divided by its gcd).  Paths are written right to left: "ba" is a, then b.
type M = Vec<Vec<i64>>;
type P = (usize, Vec<usize>);                       // a path: start vertex, arrows in order walked
type Q = Vec<(usize, usize)>;

fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn rank(rows: &M) -> usize {                        // exact rank over Q
    let mut m: Vec<Vec<i128>> = rows.iter().map(|r| r.iter().map(|&x| x as i128).collect()).collect();
    let (mut rk, nc) = (0, if m.is_empty() { 0 } else { m[0].len() });
    for c in 0..nc {
        if let Some(piv) = (rk..m.len()).find(|&i| m[i][c] != 0) {
            m.swap(rk, piv); for i in 0..m.len() {
                if i != rk && m[i][c] != 0 {
                    let (f, g) = (m[i][c], m[rk][c]); let row: Vec<i128> = (0..nc).map(|j| g.checked_mul(m[i][j]).unwrap() - f.checked_mul(m[rk][j]).unwrap()).collect();
                    let h = row.iter().fold(0, |h, &x| gcd(h, x)).max(1); m[i] = row.iter().map(|&x| x / h).collect();
                }
            }
            rk += 1;
        }
    }
    rk
}
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn end(p: &P, q: &Q) -> usize { match p.1.last() { Some(&k) => q[k].1, None => p.0 } }
fn paths(n: usize, q: &Q, top: usize) -> Vec<P> {   // road one: grow paths an arrow at a time
    let (mut level, mut out): (Vec<P>, Vec<P>) = ((0..n).map(|i| (i, vec![])).collect(), vec![]);
    for _ in 0..=top {
        out.extend(level.clone());
        level = level.iter().flat_map(|p| (0..q.len()).filter(move |&k| q[k].0 == end(p, q))
            .map(move |k| (p.0, [p.1.clone(), vec![k]].concat()))).collect();
    }
    out
}
fn times(qq: &P, p: &P, q: &Q) -> Option<P> { if end(p, q) == qq.0 { Some((p.0, [p.1.clone(), qq.1.clone()].concat())) } else { None } }   // qq * p = first p, then qq; None is zero
fn walks(n: usize, q: &Q, top: usize) -> (i64, M, M) {   // road two: entries of I + A + ... + A^top
    let a: M = (0..n).map(|i| (0..n).map(|j| q.iter().filter(|&&e| e == (i, j)).count() as i64).collect()).collect();
    let (mut p, mut total) = (eye(n), 0);
    for _ in 0..=top { total += p.iter().flatten().sum::<i64>(); p = mul(&p, &a); }
    (total, p, a)
}
struct Rep { d: Vec<usize>, maps: Vec<M>, act: Vec<M> }   // act[i] is basis path i acting on V
fn rep(q: &Q, b: &[P], d: Vec<usize>, maps: Vec<M>) -> Rep {
    let off: Vec<usize> = (0..d.len()).map(|i| d[..i].iter().sum()).collect();
    let nn: usize = d.iter().sum();
    let inside = |v: usize, i: usize| off[v] <= i && i < off[v] + d[v];
    let act = b.iter().map(|p| {
        let mut x: M = (0..nn).map(|i| (0..nn).map(|j| (i == j && inside(p.0, i)) as i64).collect()).collect();
        for &k in &p.1 {
            let (s, t) = q[k];
            let y: M = (0..nn).map(|r| (0..nn).map(|c| if inside(t, r) && inside(s, c) { maps[k][r - off[t]][c - off[s]] } else { 0 }).collect()).collect();
            x = mul(&y, &x);
        }
        x
    }).collect();
    Rep { d, maps, act }
}
fn hom_module(m: &Rep, n: &Rep) -> usize {          // road one to Hom: F with F p = p F for every path p
    let (dm, dn): (usize, usize) = (m.d.iter().sum(), n.d.iter().sum());
    let mut eqs: M = vec![];
    for p in 0..m.act.len() { for r in 0..dn { for c in 0..dm {
        eqs.push((0..dn * dm).map(|v| { let (rr, kk) = (v / dm, v % dm);
            m.act[p][kk][c] * (rr == r) as i64 - n.act[p][r][rr] * (kk == c) as i64 }).collect());
    }}}
    dn * dm - rank(&eqs)
}
fn delta(m: &Rep, n: &Rep, q: &Q) -> (usize, usize) {   // road two: (phi_i) -> phi_t M_a - N_a phi_s
    let (d, e) = (&m.d, &n.d);
    let keys: Vec<(usize, usize, usize)> = (0..d.len()).flat_map(|v| (0..e[v]).flat_map(move |rr| (0..d[v]).map(move |kk| (v, rr, kk)))).collect();
    let mut rows: M = vec![];
    for (k, &(s, t)) in q.iter().enumerate() { for r in 0..e[t] { for c in 0..d[s] {
        rows.push(keys.iter().map(|&(v, rr, kk)| (if v == t && rr == r { m.maps[k][kk][c] } else { 0 })
            - (if v == s && kk == c { n.maps[k][r][rr] } else { 0 })).collect());
    }}}
    let rk = if rows.is_empty() || keys.is_empty() { 0 } else { rank(&rows) };
    (keys.len() - rk, rows.len() - rk)               // dim Hom, dim Ext^1
}
fn ext_der(m: &Rep, n: &Rep, b: &[P], q: &Q) -> usize {   // road three to Ext^1: derivations D(xw) = x D(w) + D(x) w,
    let (dn, dm, nb, mut eqs) = (n.d.iter().sum::<usize>(), m.d.iter().sum::<usize>(), b.len(), M::new());   // less inner x F - F x
    for i in 0..nb { for j in 0..nb { let xw = times(&b[i], &b[j], q).map(|y| b.iter().position(|z| *z == y).unwrap());
        for r in 0..dn { for c in 0..dm { eqs.push((0..nb * dn * dm).map(|u| { let (p, rr, kk) = (u / (dn * dm), u % (dn * dm) / dm, u % dm);
            (xw == Some(p) && rr == r && kk == c) as i64 - (p == j && kk == c) as i64 * n.act[i][r][rr] - (p == i && rr == r) as i64 * m.act[j][kk][c] }).collect()); }}}}
    nb * dn * dm + hom_module(m, n) - rank(&eqs) - dn * dm   // dim Der minus dim Inn, Inn = Hom_k / Hom
}
fn euler(d: &[i64], e: &[i64], q: &Q) -> i64 { d.iter().zip(e).map(|(x, y)| x * y).sum::<i64>() - q.iter().map(|&(s, t)| d[s] * e[t]).sum::<i64>() }
fn nm(p: &Option<P>) -> String { match p { None => "0".into(), Some((s, w)) if w.is_empty() => format!("e{}", s + 1),
              Some((_, w)) => w.iter().rev().map(|&k| if k == 0 { 'a' } else { 'b' }).collect() } }

fn main() {
    let (q3, k2, l1, a2): (Q, Q, Q, Q) = (vec![(0, 1), (1, 2)], vec![(0, 1), (0, 1)], vec![(0, 0)], vec![(0, 1)]);
    let b3 = paths(3, &q3, 5);
    let (a, b, e1): (P, P, P) = ((0, vec![0]), (1, vec![1]), (0, vec![]));
    let (total, cube, am) = walks(3, &q3, 2);
    let c: M = (0..3).map(|i| (0..3).map(|j| b3.iter().filter(|p| p.0 == i && end(p, &q3) == j).count() as i64).collect()).collect();
    let ia: M = (0..3).map(|i| (0..3).map(|j| (i == j) as i64 - am[i][j]).collect()).collect();
    let unit = |p: &P| -> M { (0..3).map(|r| (0..3).map(|cc| ((r, cc) == (end(p, &q3), p.0)) as i64).collect()).collect() };
    let pos = |b: &[P], x: &P| b.iter().position(|y| y == x).unwrap();
    let prods: Vec<(usize, usize, Option<P>)> = (0..6).flat_map(|i| (0..6).map(move |j| (i, j))).map(|(i, j)| (i, j, times(&b3[i], &b3[j], &q3))).collect();
    let hits = prods.iter().filter(|(i, j, r)| mul(&unit(&b3[*i]), &unit(&b3[*j])) == r.as_ref().map(|x| unit(x)).unwrap_or(vec![vec![0; 3]; 3])).count();
    let mut spots: Vec<(usize, usize)> = b3.iter().map(|p| (end(p, &q3) + 1, p.0 + 1)).collect(); spots.sort();
    let bylen: Vec<usize> = (0..3).map(|l| b3.iter().filter(|p| p.1.len() == l).count()).collect();
    println!("paths of 1->2->3 by length {:?}, total {}; by adjacency powers {}", bylen, b3.len(), walks(3, &q3, 5).0);
    println!("b*a = {}, a*b = {}, a*e1 = {}, e1*a = {}", nm(&times(&b, &a, &q3)), nm(&times(&a, &b, &q3)), nm(&times(&a, &e1, &q3)), nm(&times(&e1, &a, &q3)));
    println!("path i->j as matrix unit E_ji: products agree {} of {}; (row, column) spots {:?}", hits, prods.len(), spots);
    println!("Kronecker 1=>2: {} paths, {} by adjacency powers", paths(2, &k2, 5).len(), walks(2, &k2, 5).0);
    println!("one loop: paths up to length 5: {}, up to 10: {}; A^10 = {:?}", paths(1, &l1, 5).len(), walks(1, &l1, 10).0, walks(1, &l1, 9).1);
    println!("1->2->3: A^3 = {:?}; path counts C = {:?}; C(I - A) = {:?}", cube, c, mul(&c, &ia));
    let ivs = [(0, 0), (1, 1), (2, 2), (0, 1), (1, 2), (0, 2)];
    let six: Vec<Rep> = ivs.iter().map(|&(i, j)| { let d: Vec<usize> = (0..3).map(|v| (i <= v && v <= j) as usize).collect();
        let maps = q3.iter().map(|&(s, t)| vec![vec![1; d[s]]; d[t]]).collect(); rep(&q3, &b3, d, maps) }).collect();
    let lab: Vec<String> = six.iter().map(|x| x.d.iter().map(|v| v.to_string()).collect()).collect();
    let axioms = six.iter().map(|x| { let nn: usize = x.d.iter().sum();
        prods.iter().filter(|(i, j, r)| mul(&x.act[*i], &x.act[*j]) == r.as_ref().map(|y| x.act[pos(&b3, y)].clone()).unwrap_or(vec![vec![0; nn]; nn])).count() }).sum::<usize>();
    println!("module axioms (qp) m = q (p m) on the six indecomposables: {} of {}", axioms, 6 * prods.len());
    let he: Vec<Vec<(usize, usize)>> = (0..6).map(|i| (0..6).map(|j| delta(&six[i], &six[j], &q3)).collect()).collect();
    println!("dim Hom(M, N) / dim Ext^1(M, N), row M, column N:  {}", lab.join("  "));
    for i in 0..6 { println!("  {}:  {}", lab[i], (0..6).map(|j| format!("{}/{}", he[i][j].0, he[i][j].1)).collect::<Vec<_>>().join("  ")); }
    let agree = (0..36).filter(|&x| hom_module(&six[x / 6], &six[x % 6]) == he[x / 6][x % 6].0).count();
    let ed: Vec<Vec<usize>> = (0..6).map(|i| (0..6).map(|j| ext_der(&six[i], &six[j], &b3, &q3)).collect()).collect();   // Ext^1 by derivations
    let dext = (0..36).filter(|&x| ed[x / 6][x % 6] == he[x / 6][x % 6].1).count(); let dv = |x: &Rep| -> Vec<i64> { x.d.iter().map(|&v| v as i64).collect() }; let eul = (0..36).filter(|&x| euler(&dv(&six[x / 6]), &dv(&six[x % 6]), &q3) == hom_module(&six[x / 6], &six[x % 6]) as i64 - ed[x / 6][x % 6] as i64).count();
    let pl: Vec<String> = c.iter().map(|r| r.iter().map(|v| v.to_string()).collect()).collect(); let il: Vec<String> = (0..3).map(|cc| (0..3).map(|r| c[r][cc].to_string()).collect()).collect();
    println!("P_i, paths starting at i: {}; I_i, paths ending at i: {}", pl.join(" "), il.join(" "));
    let li = |s: &String| lab.iter().position(|x| x == s).unwrap();
    let yoneda = (0..3).flat_map(|i| six.iter().map(move |x| (i, x))).filter(|&(i, x)|
        hom_module(&six[li(&pl[i])], x) == x.d[i] && hom_module(x, &six[li(&il[i])]) == x.d[i]).count();
    println!("Hom by module maps = Hom by vertex maps: {} of 36; Hom(P_i, M) = M_i = Hom(M, I_i): {} of 18", agree, yoneda);
    println!("Ext^1 by derivations = Ext^1 by delta: {} of 36; Hom - Ext^1 by derivations = Euler form: {} of 36", dext, eul);
    let proj = pl.iter().all(|x| (0..6).all(|j| he[li(x)][j].1 == 0)); let inj = il.iter().all(|x| (0..6).all(|j| he[j][li(x)].1 == 0)); let yn = |t: bool| if t { "yes" } else { "no" };
    println!("Ext^1(P_i, N) = 0 for all N: {}; Ext^1(M, I_i) = 0 for all M: {}; End dims {:?}", yn(proj), yn(inj), (0..6).map(|i| he[i][i].0).collect::<Vec<_>>());
    let mut std = vec![];
    for x in &six {
        let d = &x.d; let off: Vec<usize> = (0..3).map(|i| d[..i].iter().sum()).collect();
        let u: Vec<(usize, &P, usize)> = q3.iter().enumerate().flat_map(|(k, &(s, t))| b3.iter().filter(move |p| p.0 == t).flat_map(move |p| (0..d[s]).map(move |m| (k, p, m)))).collect();
        let w: Vec<(&P, usize)> = b3.iter().flat_map(|p| (0..d[p.0]).map(move |m| (p, m))).collect();
        let wpos = |p: &P, m: usize| w.iter().position(|&(pp, mm)| pp == p && mm == m).unwrap();
        let mut g: M = vec![vec![0; u.len()]; w.len()];
        for (col, &(k, p, m)) in u.iter().enumerate() {
            g[wpos(&times(p, &(q3[k].0, vec![k]), &q3).unwrap(), m)][col] += 1;     // p a (x) m
            for xx in 0..d[q3[k].1] { g[wpos(p, xx)][col] -= x.maps[k][xx][m]; }      // minus p (x) a m
        }
        let f: M = (0..d.iter().sum()).map(|r| w.iter().map(|&(p, m)| x.act[pos(&b3, p)][r][off[p.0] + m]).collect()).collect();
        let z = u.is_empty() || mul(&f, &g).iter().flatten().all(|&v| v == 0); std.push((u.len(), w.len(), d.iter().sum::<usize>(), rank(&g), rank(&f), z));
    }
    println!("standard resolution, dims U -> W -> M and ranks of g, f:\n  {}", lab.iter().zip(&std).map(|(l, &(u, w, m, rg, rf, _))| format!("{}: {}->{}->{}, {},{}", l, u, w, m, rg, rf)).collect::<Vec<_>>().join("; "));
    let b2 = paths(2, &a2, 3); let (s1, s2) = (rep(&a2, &b2, vec![1, 0], vec![vec![]]), rep(&a2, &b2, vec![0, 1], vec![vec![vec![]]]));
    let (p1, split) = (rep(&a2, &b2, vec![1, 1], vec![vec![vec![1]]]), rep(&a2, &b2, vec![1, 1], vec![vec![vec![0]]]));
    let (ks1, ks2) = (rep(&k2, &[], vec![1, 0], vec![vec![], vec![]]), rep(&k2, &[], vec![0, 1], vec![vec![vec![]], vec![vec![]]]));
    println!("1->2: <(1,0),(0,1)> = {}, Ext^1(S1, S2) = {}; End of 11 with map 1: {}, with map 0: {}", euler(&[1, 0], &[0, 1], &a2), delta(&s1, &s2, &a2).1, hom_module(&p1, &p1), hom_module(&split, &split));
    println!("Kronecker: <(1,0),(0,1)> = {}, Ext^1(S1, S2) = {}", euler(&[1, 0], &[0, 1], &k2), delta(&ks1, &ks2, &k2).1);
    let cl = rep(&q3, &b3, vec![3, 2, 1], vec![vec![vec![1, 1, 0], vec![0, 0, 1]], vec![vec![1, 1]]]);
    let (r12, r23, r13) = (rank(&cl.maps[0]) as i64, rank(&cl.maps[1]) as i64, rank(&mul(&cl.maps[1], &cl.maps[0])) as i64);
    let bars = vec![3 - r12, 2 - r23 - r12 + r13, 1 - r23, r12 - r13, r23 - r13, r13];
    let additive = (0..6).filter(|&j| delta(&cl, &six[j], &q3).0 as i64 == (0..6).map(|i| bars[i] * he[i][j].0 as i64).sum::<i64>()).count();
    println!("clusters 3 -> 2 -> 1: ranks {}, {}, {}; bars {}; Hom(M, X) additive {} of 6", r12, r23, r13, lab.iter().zip(&bars).map(|(l, m)| format!("{}:{}", l, m)).collect::<Vec<_>>().join(" "), additive);
    println!("mistake, Euler arrows reversed: <S1,S2> = {}, <S2,S1> = {}; true Ext^1 {} and {}", euler(&[1, 0], &[0, 1], &vec![(1, 0)]), euler(&[0, 1], &[1, 0], &vec![(1, 0)]), delta(&s1, &s2, &a2).1, delta(&s2, &s1, &a2).1);
    println!("mistake, paths ending at i as projectives: {}; Ext^1(100, 010) = {}", il.join(" "), he[0][1].1);
    let bb: Vec<&P> = b3.iter().filter(|p| p.1 != vec![0, 1]).collect();   // the relation ba = 0 removes ba
    let gb: M = bb.iter().filter(|qq| qq.0 == 0).map(|qq| bb.iter().filter(|p| p.0 == 1).map(|p| (times(p, &a, &q3).as_ref() == Some(*qq)) as i64).collect()).collect();
    println!("mistake, relation ba = 0: dim {}; S1: U = {}, W = {}, rank g = {}, not injective", bb.len(), gb[0].len(), gb.len(), rank(&gb));
    assert!(total == 6 && b3.len() == 6 && walks(2, &k2, 5).0 == 4 && paths(2, &k2, 5).len() == 4);   // two roads to path counts
    assert!(hits == 36 && spots == (1..4).flat_map(|r| (1..=r).map(move |cc| (r, cc))).collect::<Vec<_>>());   // lower triangular
    assert!(mul(&c, &ia) == eye(3) && cube == vec![vec![0; 3]; 3]);
    assert!(axioms == 216 && agree == 36 && yoneda == 18 && dext == 36 && eul == 36);   // module side = representation side
    assert!(proj && inj && pl == ["111", "011", "001"] && il == ["100", "110", "111"]);
    assert!(std.iter().all(|&(u, w, m, rg, rf, z)| rg == u && rf == m && u + m == w && z));   // heredity
    assert!(delta(&s1, &s2, &a2).1 == 1 && hom_module(&p1, &p1) == 1 && 1 < hom_module(&split, &split));
    assert!(delta(&ks1, &ks2, &k2).1 == 2 && bars == vec![1, 0, 0, 1, 0, 1] && additive == 6 && rank(&gb) < gb[0].len());
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
paths of 1->2->3 by length [3, 2, 1], total 6; by adjacency powers 6
b*a = ba, a*b = 0, a*e1 = a, e1*a = 0
path i->j as matrix unit E_ji: products agree 36 of 36; (row, column) spots [(1, 1), (2, 1), (2, 2), (3, 1), (3, 2), (3, 3)]
Kronecker 1=>2: 4 paths, 4 by adjacency powers
one loop: paths up to length 5: 6, up to 10: 11; A^10 = [[1]]
1->2->3: A^3 = [[0, 0, 0], [0, 0, 0], [0, 0, 0]]; path counts C = [[1, 1, 1], [0, 1, 1], [0, 0, 1]]; C(I - A) = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
module axioms (qp) m = q (p m) on the six indecomposables: 216 of 216
dim Hom(M, N) / dim Ext^1(M, N), row M, column N:  100  010  001  110  011  111
  100:  1/0  0/1  0/0  0/0  0/1  0/0
  010:  0/0  1/0  0/1  1/0  0/0  0/0
  001:  0/0  0/0  1/0  0/0  1/0  1/0
  110:  1/0  0/0  0/1  1/0  0/1  0/0
  011:  0/0  1/0  0/0  1/0  1/0  1/0
  111:  1/0  0/0  0/0  1/0  0/0  1/0
P_i, paths starting at i: 111 011 001; I_i, paths ending at i: 100 110 111
Hom by module maps = Hom by vertex maps: 36 of 36; Hom(P_i, M) = M_i = Hom(M, I_i): 18 of 18
Ext^1 by derivations = Ext^1 by delta: 36 of 36; Hom - Ext^1 by derivations = Euler form: 36 of 36
Ext^1(P_i, N) = 0 for all N: yes; Ext^1(M, I_i) = 0 for all M: yes; End dims [1, 1, 1, 1, 1, 1]
standard resolution, dims U -> W -> M and ranks of g, f:
  100: 2->3->1, 2,1; 010: 1->2->1, 1,1; 001: 0->1->1, 0,1; 110: 3->5->2, 3,2; 011: 1->3->2, 1,2; 111: 3->6->3, 3,3
1->2: <(1,0),(0,1)> = -1, Ext^1(S1, S2) = 1; End of 11 with map 1: 1, with map 0: 2
Kronecker: <(1,0),(0,1)> = -2, Ext^1(S1, S2) = 2
clusters 3 -> 2 -> 1: ranks 2, 1, 1; bars 100:1 010:0 001:0 110:1 011:0 111:1; Hom(M, X) additive 6 of 6
mistake, Euler arrows reversed: <S1,S2> = 0, <S2,S1> = -1; true Ext^1 1 and 0
mistake, paths ending at i as projectives: 100 110 111; Ext^1(100, 010) = 1
mistake, relation ba = 0: dim 5; S1: U = 2, W = 2, rank g = 1, not injective
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the path counts behind the size of $`kQ`$, for every finite quiver, and checks the card's small examples.

- Take a finite quiver and a field $`k`$. Then $`kQ`$, as a space with the paths as a basis, is finite-dimensional exactly when there is no directed cycle.
- Take a finite quiver with adjacency matrix $`A`$. Then $`(A^L)_{ij}`$ counts the paths of length L from i to j.
- Suppose a finite quiver with n vertices has no directed cycle. Then every path has at most $`n - 1`$ arrows, and $`A^n = 0`$.
- Take 1 → 2 → 3. Then $`A^3 = 0`$, and the entries of $`C = I + A + A^2`$ add up to six paths.
- Take the same quiver. Then $`C(I - A) = I`$.
- Take the Kronecker quiver. Then $`A^2 = 0`$, and $`I + A`$ counts four paths.
- Take the dimension vectors (1, 0) and (0, 1). Then the Euler form is $`-1`$ on 1 → 2, and $`-2`$ on the Kronecker quiver.

Multiplication, modules as representations, the standard resolution, heredity and Hom minus Ext¹ are left to the Python and Rust checks.

```lean
-- Quivers and path algebras: the path algebra of a finite quiver over a field is finite-dimensional exactly when the quiver has no directed cycle, and its paths from i to j of length L are counted by the adjacency matrix power A^L.
import Mathlib.Combinatorics.Quiver.Path
import Mathlib.LinearAlgebra.Finsupp.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Finite.Sigma

open Quiver Matrix

universe u v

variable {V : Type u} [Quiver.{v + 1} V]

/-- The vector space underlying the path algebra `kQ`: all finite `k`-combinations of the
paths of `Q` (from any vertex to any vertex), with the paths as a basis. -/
abbrev PathSpace (k : Type*) [Field k] (V : Type u) [Quiver.{v + 1} V] :=
  (Σ a b : V, Path a b) →₀ k

/-- The adjacency matrix of a finite quiver: entry `(i, j)` is the number of arrows `i ⟶ j`. -/
def adjMatrix (V : Type u) [Quiver.{v + 1} V] [∀ a b : V, Fintype (a ⟶ b)] : Matrix V V ℕ :=
  fun i j => Fintype.card (i ⟶ j)

namespace QuiverPathCount

/-- The set of vertices visited by a path. -/
def verts [DecidableEq V] {a : V} : ∀ {b : V}, Path a b → Finset V
  | _, Path.nil => {a}
  | _, Path.cons p (c := c) _ => insert c (verts p)

lemma path_of_mem_verts [DecidableEq V] {a : V} :
    ∀ {b : V} (p : Path a b) {x : V}, x ∈ verts p → Nonempty (Path x b)
  | _, Path.nil, x, hx => by
      simp only [verts, Finset.mem_singleton] at hx
      subst hx
      exact ⟨Path.nil⟩
  | _, Path.cons p e, x, hx => by
      simp only [verts, Finset.mem_insert] at hx
      rcases hx with hx | hx
      · subst hx
        exact ⟨Path.nil⟩
      · obtain ⟨r⟩ := path_of_mem_verts p hx
        exact ⟨r.cons e⟩

lemma card_verts_of_acyclic [DecidableEq V] (h : ∀ (a : V) (p : Path a a), p.length = 0)
    {a : V} : ∀ {b : V} (p : Path a b), (verts p).card = p.length + 1
  | _, Path.nil => by simp [verts]
  | _, Path.cons p (b := b) (c := c) e => by
      have hc : c ∉ verts p := by
        intro hc
        obtain ⟨r⟩ := path_of_mem_verts p hc
        have := h c (r.cons e)
        simp at this
      simp only [verts, Path.length_cons]
      rw [Finset.card_insert_of_notMem hc, card_verts_of_acyclic h p]

lemma length_lt_card_of_acyclic [Fintype V] (h : ∀ (a : V) (p : Path a a), p.length = 0)
    {a b : V} (p : Path a b) : p.length < Fintype.card V := by
  classical
  have h1 := card_verts_of_acyclic h p
  have h2 := Finset.card_le_univ (verts p)
  omega

/-- Paths of length `L + 1` ending at `c` split as a path of length `L` and a last arrow. -/
def succEquiv (i c : V) (L : ℕ) :
    {p : Path i c // p.length = L + 1} ≃ Σ b : V, {q : Path i b // q.length = L} × (b ⟶ c) where
  toFun x :=
    match x with
    | ⟨Path.cons q e, hp⟩ => ⟨_, ⟨q, by simpa using hp⟩, e⟩
  invFun y := ⟨y.2.1.1.cons y.2.2, by simp [y.2.1.2]⟩
  left_inv x := by
    rcases x with ⟨p, hp⟩
    cases p with
    | nil => simp at hp
    | cons q e => rfl
  right_inv y := by
    rcases y with ⟨b, ⟨q, hq⟩, e⟩
    rfl

lemma finite_paths_of_length [Fintype V] [∀ a b : V, Fintype (a ⟶ b)] (i : V) (L : ℕ) :
    ∀ j : V, Finite {p : Path i j // p.length = L} := by
  induction L with
  | zero =>
    intro j
    refine Finite.of_injective (fun _ => ()) ?_
    rintro ⟨p, hp⟩ ⟨q, hq⟩ _
    have hij := Path.eq_of_length_zero p hp
    subst hij
    obtain rfl := Path.eq_nil_of_length_zero p hp
    obtain rfl := Path.eq_nil_of_length_zero q hq
    rfl
  | succ L ih =>
    intro j
    have : ∀ b, Finite {q : Path i b // q.length = L} := ih
    have : Finite (Σ b : V, {q : Path i b // q.length = L} × (b ⟶ j)) := inferInstance
    exact Finite.of_equiv _ (succEquiv i j L).symm

lemma card_paths_zero [DecidableEq V] (i j : V) :
    Nat.card {p : Path i j // p.length = 0} = if i = j then 1 else 0 := by
  split_ifs with hij
  · subst hij
    rw [Nat.card_eq_one_iff_exists]
    refine ⟨⟨Path.nil, rfl⟩, ?_⟩
    rintro ⟨q, hq⟩
    exact Subtype.ext (Path.eq_nil_of_length_zero q hq)
  · rw [Nat.card_eq_zero]
    left
    exact ⟨fun ⟨p, hp⟩ => hij (Path.eq_of_length_zero p hp)⟩

/-- Repeating a cycle `n` times. -/
def cyclePow {a : V} (p : Path a a) : ℕ → Path a a
  | 0 => Path.nil
  | n + 1 => (cyclePow p n).comp p

lemma length_cyclePow {a : V} (p : Path a a) (n : ℕ) :
    (cyclePow p n).length = n * p.length := by
  induction n with
  | zero => simp [cyclePow]
  | succ n ih => simp [cyclePow, Path.length_comp, ih, Nat.succ_mul]

end QuiverPathCount

open QuiverPathCount

/-- **Finite exactly when acyclic.** For a finite quiver `Q` (finitely many vertices and
finitely many arrows, loops and repeated arrows allowed) and a field `k`, the path algebra
`kQ`, which has the paths of `Q` as a basis, is finite-dimensional over `k` exactly when `Q`
has no directed cycle, that is, when every path from a vertex back to itself is the trivial
path of length 0. -/
theorem path_algebra_finite_dimensional_iff_acyclic (k : Type*) [Field k]
    [Fintype V] [∀ a b : V, Fintype (a ⟶ b)] :
    FiniteDimensional k (PathSpace k V) ↔ ∀ (a : V) (p : Path a a), p.length = 0 := by
  classical
  constructor
  · intro hfd
    have hfin : Finite (Σ a b : V, Path a b) :=
      Module.Finite.finite_basis (Finsupp.basisSingleOne : Module.Basis _ k (PathSpace k V))
    intro a p
    by_contra hp
    have hinj : Function.Injective
        (fun n : ℕ => (⟨a, a, cyclePow p n⟩ : Σ a b : V, Path a b)) := by
      intro m n hmn
      have := congrArg (fun x : (Σ a b : V, Path a b) => x.2.2.length) hmn
      simp only [length_cyclePow] at this
      exact Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hp) this
    have : Finite ℕ := Finite.of_injective _ hinj
    exact not_finite ℕ
  · intro h
    have hpath : ∀ a b : V, Finite (Path a b) := by
      intro a b
      have : ∀ L : Fin (Fintype.card V), Finite {q : Path a b // q.length = L} :=
        fun L => finite_paths_of_length a L b
      have : Finite (Σ L : Fin (Fintype.card V), {q : Path a b // q.length = L}) :=
        Finite.instSigma
      let f : Path a b → Σ L : Fin (Fintype.card V), {q : Path a b // q.length = L} :=
        fun p => ⟨⟨p.length, length_lt_card_of_acyclic h p⟩, ⟨p, rfl⟩⟩
      let g : (Σ L : Fin (Fintype.card V), {q : Path a b // q.length = L}) → Path a b :=
        fun x => x.2.1
      have hgf : Function.LeftInverse g f := fun _ => rfl
      exact Finite.of_injective f hgf.injective
    have := hpath
    exact Module.Finite.of_basis (Finsupp.basisSingleOne : Module.Basis _ k (PathSpace k V))

/-- **Paths are counted by adjacency powers.** In a finite quiver with adjacency matrix `A`
(`A i j` counts the arrows from `i` to `j`), the number of paths of length `L` from `i` to `j`
is the entry `(A ^ L) i j`. -/
theorem card_paths_of_length_eq_adjMatrix_pow [Fintype V] [DecidableEq V]
    [∀ a b : V, Fintype (a ⟶ b)] (L : ℕ) (i j : V) :
    Nat.card {p : Path i j // p.length = L} = (adjMatrix V ^ L) i j := by
  induction L generalizing j with
  | zero =>
    rw [card_paths_zero, pow_zero, Matrix.one_apply]
  | succ L ih =>
    have : ∀ b, Finite {q : Path i b // q.length = L} := fun b => finite_paths_of_length i L b
    rw [Nat.card_congr (succEquiv i j L), Nat.card_sigma, pow_succ, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Nat.card_prod, ih, Nat.card_eq_fintype_card]
    rfl

/-- **No cycle, so no long paths.** If a finite quiver with `n` vertices has no directed cycle,
then every path has at most `n - 1` arrows, so the `n`-th power of its adjacency matrix is 0. -/
theorem adjMatrix_pow_card_eq_zero_of_acyclic [Fintype V] [DecidableEq V]
    [∀ a b : V, Fintype (a ⟶ b)] (h : ∀ (a : V) (p : Path a a), p.length = 0) :
    adjMatrix V ^ Fintype.card V = 0 := by
  ext i j
  rw [← card_paths_of_length_eq_adjMatrix_pow, Matrix.zero_apply, Nat.card_eq_zero]
  left
  exact ⟨fun ⟨p, hp⟩ => by
    have := length_lt_card_of_acyclic h p
    omega⟩

/-! Worked whole-number examples from the card. -/

-- 1 → 2 → 3: adjacency matrix, A^3 = 0, path counts C = I + A + A^2, six paths in all.
example : (!![0, 1, 0; 0, 0, 1; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℕ) ^ 3 = 0 := by decide
example : (1 + !![0, 1, 0; 0, 0, 1; 0, 0, 0] + !![0, 1, 0; 0, 0, 1; 0, 0, 0] ^ 2 :
    Matrix (Fin 3) (Fin 3) ℕ) = !![1, 1, 1; 0, 1, 1; 0, 0, 1] := by decide
example : ∑ i : Fin 3, ∑ j : Fin 3, (!![1, 1, 1; 0, 1, 1; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℕ) i j
    = 6 := by decide
-- C (I - A) = I on 1 → 2 → 3.
example : (!![1, 1, 1; 0, 1, 1; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℤ) *
    (1 - !![0, 1, 0; 0, 0, 1; 0, 0, 0]) = 1 := by decide
-- Kronecker quiver, two arrows 1 → 2: A^2 = 0 and I + A has entries summing to 4 paths.
example : (!![0, 2; 0, 0] : Matrix (Fin 2) (Fin 2) ℕ) ^ 2 = 0 := by decide
example : ∑ i : Fin 2, ∑ j : Fin 2, ((1 + !![0, 2; 0, 0] : Matrix (Fin 2) (Fin 2) ℕ)) i j
    = 4 := by decide
-- Euler form ⟨d, e⟩ = dᵀ (I - A) e: on 1 → 2, ⟨(1, 0), (0, 1)⟩ = -1; on the Kronecker quiver, -2.
example : (![1, 0] : Fin 2 → ℤ) ⬝ᵥ ((1 - !![0, 1; 0, 0]) *ᵥ ![0, 1]) = -1 := by decide
example : (![1, 0] : Fin 2 → ℤ) ⬝ᵥ ((1 - !![0, 2; 0, 0]) *ᵥ ![0, 1]) = -2 := by decide

#print axioms path_of_mem_verts
#print axioms card_verts_of_acyclic
#print axioms length_lt_card_of_acyclic
#print axioms finite_paths_of_length
#print axioms card_paths_zero
#print axioms length_cyclePow
#print axioms path_algebra_finite_dimensional_iff_acyclic
#print axioms card_paths_of_length_eq_adjMatrix_pow
#print axioms adjMatrix_pow_card_eq_zero_of_acyclic
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'QuiverPathCount.path_of_mem_verts' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuiverPathCount.card_verts_of_acyclic' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuiverPathCount.length_lt_card_of_acyclic' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuiverPathCount.finite_paths_of_length' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuiverPathCount.card_paths_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuiverPathCount.length_cyclePow' depends on axioms: [propext]
'path_algebra_finite_dimensional_iff_acyclic' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_paths_of_length_eq_adjMatrix_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'adjMatrix_pow_card_eq_zero_of_acyclic' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run the Python. Several asserts are pinned to 1 → 2 → 3, so expect some changes to stop the run.
> - **Guess first: add an arrow c from 1 to 3.** Set `Q3` to `[(0, 1), (1, 2), (0, 2)]`. The paths go to 7, with lengths `[3, 3, 1]`, and the spot (3, 1) is now hit twice: the corner holds a 2-dimensional space, as in the Kronecker quiver. $`P_1`$ becomes `112`, not one of the six pieces, so the run stops with a `ValueError` at the projectives.
> - **Guess first: merge B and C first.** Change the first depot matrix to `[[1, 0, 0], [0, 1, 1]]`. The ranks stay 2, 1, 1, and the barcode stays `100` + `110` + `111`: which pair merges first does not change it here. All checks pass.
> - **Guess first: count loop paths further.** Change `walks(1, L1, 10)` to `walks(1, L1, 20)`. It prints 21: one new path per length, forever.
> - **Guess first: write paths left to right.** In `times`, change `p[1] + q[1]` to `q[1] + p[1]`. The product of two joinable paths becomes a word that is not a path, and the run stops with a `KeyError`.

---

## The usual mistake

> [!warning]
> **Mixing the two ways of writing paths.** Right to left, $`P_i`$ is spanned by the paths starting at i. Slip into left to right and the "projectives" become the paths ending at i: `100`, `110`, `111` on 1 → 2 → 3. Those are the injectives, and `100` has Ext¹(`100`, `010`) = 1, so it is not projective. Fix one convention and state it.
>
> - **Reversing the arrows in the Euler form.** The arrow term takes the source from the first vector and the target from the second. Reversed, it gives $`\langle S_1, S_2 \rangle = 0`$ and $`\langle S_2, S_1 \rangle = -1`$ on 1 → 2, against true Ext¹ of 1 and 0.
> - **Reading the Euler form as Ext alone.** It is Hom minus Ext¹. On 1 → 2, $`-1`$ means one gluing only because $`\mathrm{Hom}(S_1, S_2) = 0`$.
> - **Calling every finite-dimensional algebra a path algebra.** Impose $`ba = 0`$ on 1 → 2 → 3: the dimension drops to 5, g has rank 1 on a 2-dimensional space for $`S_1`$, and heredity fails.
> - **Forgetting the cycle test.** One loop makes $`k[x]`$: 6 paths up to length 5, 11 up to length 10, no end.

---

## Where you meet it in real life

- **Topological data analysis.** Data grouped at rising thresholds is a representation of the line quiver 1 → 2 → ⋯ → n, and its barcode is the standard plotted summary. The depot record is the three-threshold case. Carlsson and de Silva use quiver theory directly for thresholds that go up and down.
- **Matrix pencils.** A pair of same-shaped matrices $`(X, Y)`$ is a representation of the Kronecker quiver. Kronecker's canonical form for $`sX + tY`$, used for generalized eigenvalue problems and differential-algebraic equations in control engineering, is its splitting into indecomposables.
- **The structure of algebras.** Over an algebraically closed field, every basic finite-dimensional algebra (one with no two isomorphic indecomposable projectives) is a path algebra divided by relations ([Bound quiver algebras](02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md)).
- **Classification problems in linear algebra.** A subspace inside a space, a chain of maps, four subspaces of one space: each is the representations of one quiver, and [Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md) says which have finitely many answers.

> **Say it back**
> A quiver is a directed graph, and a representation puts a vector space on each dot and a linear map on each arrow. The paths, multiplied by joining end to start, form the path algebra, whose modules are exactly the representations. With no directed cycle it is finite-dimensional; for 1 → 2 → 3 it is the lower triangular 3 by 3 matrices. Every representation has a two-step resolution by the projectives $`P_i`$, the paths out of i, so path algebras are hereditary. Counting dimensions in it gives the Euler form, Hom minus Ext¹ from dimension vectors alone.

---

## What this builds on

- [Semiperfect rings and projective covers](../12-Noncommutative%20Rings/10-semiperfect-rings-and-projective-covers.md): idempotents splitting a ring into columns, projective covers, and the basic ring; $`P_i = kQ\,e_i`$ are its principal indecomposables.
- [Local rings and Krull-Schmidt](../12-Noncommutative%20Rings/09-noncommutative-local-rings-and-krull-schmidt.md): a local endomorphism ring means indecomposable, and splittings into indecomposables are unique.
- [Global dimension](../13-Ring%20Constructions/08-global-dimension-of-rings.md): projective dimension, and hereditary as global dimension at most 1.
- [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md): Ext¹ from a resolution, and Ext¹ as the gluings of one module under another.
- [Directed graphs](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/06-directed-graphs-and-topological-order.md): directed cycles, and the forward listing that a graph without them allows.
- [The adjacency matrix](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/07-adjacency-matrix-and-walk-counting.md): powers of the adjacency matrix count walks of each length.
- [Matrix multiplication](../../03-Algebra/04-Matrices/03-matrix-multiplication.md): how matrix units multiply, the model for joining paths.

## Where this goes next

- [Bound quiver algebras](02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md): path algebras divided by relations, and how every basic finite-dimensional algebra arises this way.
- [Gabriel's theorem](03-gabriels-theorem-and-finite-representation-type.md): the quivers with finitely many indecomposables are the Dynkin diagrams, and the indecomposables match the positive roots.
- [The Kronecker quiver](04-kronecker-quiver-and-tame-representation-type.md): two arrows give infinitely many indecomposables, sorted into families by one parameter.
- [Auslander-Reiten theory](05-auslander-reiten-sequences-and-the-ar-quiver.md): the almost split sequences that link the six barcodes of 1 → 2 → 3.
- [Tilting in outline](06-tilting-modules-and-derived-equivalences-in-outline.md): turning arrows round changes the modules but keeps the derived category.

The Euler form gives Hom minus Ext¹ from dimension vectors alone. Which dimension vectors carry an indecomposable representation, and how many?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Assem, Ibrahim, Daniel Simson and Andrzej Skowroński. *Elements of the Representation Theory of Associative Algebras, Vol. 1*. London Mathematical Society Student Texts 65, Cambridge University Press, 2006. [doi:10.1017/CBO9780511614309](https://doi.org/10.1017/CBO9780511614309). Path algebras, representations as modules, the standard resolution and heredity (chapters II and III).
- Schiffler, Ralf. *Quiver Representations*. CMS Books in Mathematics, Springer, 2014. [doi:10.1007/978-3-319-09204-1](https://doi.org/10.1007/978-3-319-09204-1). Representations, projective and injective representations, the standard resolution and the Euler form, worked on small quivers.
- Etingof, Pavel, et al. *Introduction to Representation Theory*. Student Mathematical Library 59, American Mathematical Society, 2011. [doi:10.1090/stml/059](https://doi.org/10.1090/stml/059). Quiver representations and the Euler form as a quadratic form (chapter 6).
- Ringel, Claus Michael. "Representations of K-species and bimodules." *Journal of Algebra* 41 (1976), 269–302. [doi:10.1016/0021-8693(76)90184-8](https://doi.org/10.1016/0021-8693(76)90184-8). The four-term exact sequence for Hom and Ext¹ used in Step 5.
- Carlsson, Gunnar, and Vin de Silva. "Zigzag Persistence." *Foundations of Computational Mathematics* 10 (2010), 367–405. [doi:10.1007/s10208-010-9066-0](https://doi.org/10.1007/s10208-010-9066-0). Barcodes as indecomposable representations of line quivers, the data-analysis use.
