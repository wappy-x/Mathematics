# Bass-Serre theory: a group acting on a tree without flipping an edge is assembled from its vertex and edge stabilisers by amalgams and HNN extensions

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Bass-Serre theory

---

## General Overview

Draw the fractions on a line, with 1/0 standing for infinity. Join two fractions p/q and r/s by a semicircle above the line whenever ps − qr = ±1: 0/1 and 1/1, or 1/2 and 1/1. A fraction joined to 1/0 gets a vertical half-line instead; that happens for every whole number. The semicircles never cross. They cut the upper half-plane into curved triangles whose corners are fractions. This is the **Farey tessellation**.

Now put a black dot in every triangle and a white dot on every side, and join each black dot to the white dots on its three sides. The result is a **tree** (a connected graph with no cycle, [Trees](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/01-trees.md)). Black dots have 3 neighbours, white dots 2.

The 2-by-2 whole-number matrices of determinant 1, the group $`\mathrm{SL}(2,\mathbb{Z})`$, move fractions to fractions and keep the "ps − qr = ±1" rule. So they move triangles to triangles and the tree onto itself. The matrix $`U`$ = `[[0, -1], [1, 1]]` sends ∞ to 0, 0 to −1 and −1 back to ∞. It turns the triangle with corners ∞, 0, −1 like a wheel, and three turns bring the triangle home. The matrix itself has order 6: $`U^3 = -I`$ (the identity matrix, negated), which moves no fraction, so $`U^6 = I`$.

Bass-Serre theory reads the whole group off one black dot, one white dot and the line between them. The matrices fixing the black dot form a cyclic group of 6, those fixing the white dot a cyclic group of 4, and they share only $`\pm I`$. From that, every matrix is, up to sign, a unique alternating word in two small matrices, and every finite subgroup is a moved copy of part of one of the two cyclic groups.

**When a group acts on a tree without swapping the two ends of any edge, the tree's shape modulo the group and the stabilisers of its vertices and edges determine the group: with one edge left in the quotient, the group is an amalgam of the two vertex stabilisers over the edge stabiliser, or an HNN extension when the edge's two ends merge.**

**What kind of fact this is:** a theorem. The one-edge case is proved on this card in Why it works. The general case, for any quotient graph, is stated with its source (Serre, *Trees*, Chapter I). The code illustrates the proof on finitely many matrices.

### The picture: the Farey tessellation and its tree

<p align="center"><img src="../figures/bass-serre-trees.svg" alt="Grey Farey semicircles over the line from -2 to 2, with a red tree through them: black dots in the triangles, white dots on the sides. Labels t0, e0 and t1 mark the top row." width="420"></p>

Drawn to scale. Grey: Farey sides between fractions with denominators up to 8. Red: the tree, its edges arcs of circles. The black dot $`t_0`$ (triangle ∞, 0, −1) is at $`(-0.5, 0.866)`$, the white dot $`e_0`$ (side 0 to ∞) at $`(0, 1)`$, the black dot $`t_1`$ at $`(0.5, 0.866)`$, and the white dot on the side 1 to ∞ at $`(1, 1)`$. Vertices near the line are left out where they crowd.

---

## The formula

A group $`G`$ **acts** on a tree $`X`$ when each member $`g`$ moves vertices to vertices, $`x \mapsto g \cdot x`$, keeping which pairs are joined. The **stabiliser** $`G_x`$ of a vertex or edge $`x`$ is the subgroup of members that fix it. The action has **no inversions** when no member swaps the two ends of an edge. The **quotient graph** $`G \backslash X`$ has one vertex for each orbit of vertices and one edge for each orbit of edges.

The fundamental theorem, in the case of one edge. Let $`e`$ be an edge with ends $`v`$ and $`w`$, and suppose every edge of $`X`$ is $`g \cdot e`$ for some $`g`$. Then:

```math
G \cong G_v *_{G_e} G_w \ \text{ if } v, w \text{ lie in different orbits}, \qquad G \cong G_v *_{\varphi} \ \text{ if } w = t \cdot v
```

**Read it aloud:** if the quotient is one edge with two ends, the group is the two vertex stabilisers glued along the edge stabiliser; if the quotient is one loop, the group is the vertex stabiliser with one new letter $`t`$, where $`\varphi(h) = t h t^{-1}`$ carries a second copy of the edge stabiliser, $`t^{-1} G_e t`$, onto $`G_e`$.

The left case is an **amalgam** ([Amalgamated free products](08-amalgamated-free-products-and-sl2z.md)): all words in the two groups, with only the shared subgroup identified. The right case is an **HNN extension** ([HNN extensions](09-hnn-extensions-and-baumslag-solitar-groups.md)). For the Farey tree, with $`S`$ = `[[0, -1], [1, 0]]`:

```math
\mathrm{SL}(2,\mathbb{Z}) = \langle S \rangle *_{\{\pm I\}} \langle U \rangle \cong \mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6, \qquad g = \pm U^{a_0} S U^{a_1} S \cdots S U^{a_k}, \quad d(t_0, g \cdot t_0) = 2k
```

**Read it aloud:** every matrix is plus or minus exactly one alternating word in $`S`$ and the powers $`U`$, $`U^2`$, and the tree distance it moves the black dot is twice the number of $`S`$'s.

Here $`a_0`$ and $`a_k`$ are 0, 1 or 2, and the inner exponents $`a_1, \dots, a_{k-1}`$ are 1 or 2.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`X`$; $`H`$, $`F`$ | the group and the tree it acts on; a subgroup; a finite subgroup | $`\mathrm{SL}(2,\mathbb{Z})`$; the Farey tree; $`\langle S \rangle`$ | — |
| p/q; $`g \cdot x`$; $`h`$ | a fraction, the pair (p, q) up to sign; where $`g`$ = `[[a, b], [c, d]]` sends $`x`$, with p/q going to (ap + bq)/(cp + dq); a matrix that moves a chosen vertex | $`U \cdot e_0 = \{-1, 0\}`$; $`T`$ moves $`e_0`$ to $`\{1, \infty\}`$ | — |
| $`v`$, $`w`$, $`e`$; $`t_0`$, $`t_1`$, $`e_0`$ | an edge $`e`$ and its ends; the triangles ∞, 0, −1 and ∞, 0, 1, and their shared side from 0 to ∞ | black, black, white dots | — |
| $`G_x`$ | the stabiliser: members fixing $`x`$ | $`G_{t_0} = \langle U \rangle`$, 6 members | a bigger stabiliser means a bigger glued piece |
| $`G_e`$ | the edge stabiliser, the glue | $`\{I, -I\}`$ | more shared, fewer distinct words |
| $`A *_C B`$ | amalgam: words in $`A`$ and $`B`$ with their shared subgroup $`C`$ identified; in the proof $`A = G_v`$, $`B = G_w`$, $`C = G_e`$ | $`\mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6`$ | — |
| $`G_v *_{\varphi}`$, $`t`$, $`\varphi`$ | HNN extension; its new letter; the match $`\varphi(h) = t h t^{-1}`$ of $`t^{-1} G_e t`$ onto $`G_e`$ | the line under translation: $`\mathbb{Z}`$ | — |
| $`G \backslash X`$ | the quotient graph: one vertex per vertex orbit, one edge per edge orbit | one edge, two vertices | more edges, more gluings |
| $`S`$, $`T`$, $`U`$ | `[[0, -1], [1, 0]]`, `[[1, 1], [0, 1]]`, and $`U = ST`$ | orders 4, infinite, 6 | — |
| $`I`$, $`-I`$; $`\mathrm{PSL}(2,\mathbb{Z})`$; $`\Gamma(2)`$ | the identity matrix and its negative, which fixes every fraction; the group with $`g`$ and $`-g`$ counted as one; the matrices equal to $`I`$ modulo 2 | $`S^2 = U^3 = -I`$; $`\mathbb{Z}/2 * \mathbb{Z}/3`$; free of rank 2 | — |
| $`\mathbb{Z}/n`$, $`\langle g \rangle`$; $`\mathbb{Q}_p`$ | the cyclic group of $`n`$ members; all powers of $`g`$; the p-adic numbers, named once in Where this goes next | $`\langle S \rangle \cong \mathbb{Z}/4`$ | — |
| $`k`$, $`a_i`$, $`d`$; $`x_j`$, $`g_j`$, $`u_j`$, $`P_j`$, $`\varepsilon_j`$ | number of $`S`$'s in a word, the exponents of $`U`$, tree distance in edges; in the proofs, a word's letters, the word multiplied up to letter $`j`$, the end each letter fixes, the walk's vertices, the signs $`\pm 1`$ on $`t`$ | $`T = -SU`$: $`k = 1`$, $`d = 2`$ | each $`S`$ adds 2 to $`d`$ |

### When it holds

- **No inversions.** If some member swaps an edge's ends, the quotient misreads the group: on the tree of triangles alone, $`S`$ swaps $`t_0`$ and $`t_1`$. A vertex at the middle of every edge removes all inversions, which is why the Farey tree has white dots.
- **A tree, not any graph.** The rotation group $`\mathbb{Z}/3`$ turning a triangle-shaped graph has quotient one vertex and one loop, with trivial stabilisers. Read as an HNN extension, that gives $`\mathbb{Z}`$, not $`\mathbb{Z}/3`$. The cycle lets a word come home that a tree would not.
- **One edge orbit, for this statement.** A bigger quotient graph needs the general theorem: amalgams along a spanning tree of the quotient, one HNN letter for each remaining edge (Serre, Chapter I, Section 5).
- **A finite group, for the fixed-point step.** The infinite group $`\langle T \rangle`$ moves $`t_0`$ by 2, 4, 6 and 8 edges in four steps and fixes no vertex.

---

## Why it works

### Step 0: in a tree, a path that never turns back never comes home

A tree has exactly one route between two vertices. A walk that never steps straight back along the edge it just used is that route, so its two ends are different. Two consequences carry the whole theory.

- **Generation.** The tree is connected, so the stabilisers along a path reach everywhere: they generate the group.
- **No hidden rules.** An alternating word in the two stabilisers traces a walk that never turns back. Its end is not its start, so the word is not the identity.

### Step 1: read the graph of groups off the action

**Orbits.** Every Farey side has ends a = (p, q) and b = (r, s) with ps − qr = 1. The matrix with columns a and b sends ∞ to a and 0 to b, so it moves $`e_0`$ onto that side, and $`t_0`$ or $`t_1`$ onto each triangle beside it. The code finds such a matrix for all 94 black dots, 93 white dots and 186 edges within 10 steps of $`t_0`$.

So the quotient is one edge with two ends. A black dot never lands on a white dot, since a matrix keeps the number of neighbours. For the same reason no matrix swaps an edge's ends: there are no inversions.

**Stabilisers.** A matrix fixing $`t_0`$ permutes its corners ∞, 0, −1, and where it sends ∞ and 0 fixes it up to sign. Determinant 1 keeps the corners' cyclic order, so only the 3 rotations occur, each with two signs: the 6 powers of $`U`$. In the same way $`G_{e_0}`$ is the 4 powers of $`S`$. A brute-force search of all 116 matrices with entries from −3 to 3 finds exactly these.

$`U`$ turns the sides of $`t_0`$: $`\{0, \infty\} \to \{-1, 0\} \to \{-1, \infty\}`$. A finite group fixing a vertex is what the fixed-point theorem of [CAT(0) spaces](02-cat0-spaces-and-the-bruhat-tits-fixed-point-theorem.md) predicts, since a tree is a CAT(0) space.

The edge between $`t_0`$ and $`e_0`$ is fixed by both: $`G_e = \langle U \rangle \cap \langle S \rangle = \{I, -I\}`$. The **graph of groups** is this segment with its labels: $`\mathbb{Z}/6`$ at one end, $`\mathbb{Z}/4`$ at the other, $`\mathbb{Z}/2`$ on the edge.

### Step 2: the two stabilisers generate the group

Let $`H`$ be the subgroup generated by $`G_v`$ and $`G_w`$. The vertices $`H \cdot v`$ and $`H \cdot w`$, joined by the edges $`H \cdot e`$, form a connected piece of the tree, and the fold shows no edge leaves it, so it is the whole tree. Then any $`g`$ sends $`v`$ to some $`h \cdot v`$ with $`h`$ in $`H`$, so $`h^{-1} g`$ lies in $`G_v`$, and $`g`$ lies in $`H`$.

For the Farey tree, $`S`$ and $`U`$ generate $`\mathrm{SL}(2,\mathbb{Z})`$. The code confirms it on the box: all 116 matrices with entries from −3 to 3 are ± a word with at most 4 $`S`$'s.

### Step 3: alternating words never collapse

Take a word $`x_1 x_2 \cdots x_n`$ whose letters alternate between $`G_v`$ and $`G_w`$, none in $`G_e`$. Each letter fixes one end of an edge and moves the edge, so the word walks along $`n`$ edges and never turns back. By Step 0 it ends away from its start, so the word is not 1. Two different normal forms therefore give two different members. [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md) proves the same normal form by algebra; here the tree makes it visible.

The word $`U^{a_0} S U^{a_1} \cdots S U^{a_k}`$ moves $`t_0`$ exactly $`2k`$ edges. The code builds all 138 normal forms with up to 4 $`S`$'s, gets 276 different matrices with the signs, and finds every distance equal to $`2k`$ by searching the tree.

<details>
<summary>Detailed proof: the two stabilisers generate, and alternating words are never 1</summary>

Write $`A = G_v`$, $`B = G_w`$ and $`C = G_e`$, where $`e`$ joins $`v`$ to $`w`$, every edge is some $`g \cdot e`$, and $`v`$, $`w`$ lie in different orbits. With no inversions, a member fixes $`e`$ exactly when it fixes both ends, so $`C = A \cap B`$.

*Edges at v.* An edge at $`v`$ is $`g \cdot e`$ for some $`g`$. Its end $`v`$ is $`g \cdot v`$ or $`g \cdot w`$. The second is impossible, since $`v`$ and $`w`$ lie in different orbits. So $`g`$ fixes $`v`$: every edge at $`v`$ is $`a \cdot e`$ with $`a`$ in $`A`$. The same holds at $`w`$ with $`B`$.

*Generation.* Let $`H = \langle A, B \rangle`$ and let $`Y`$ be the subgraph with vertices $`H \cdot v \cup H \cdot w`$ and edges $`H \cdot e`$. It is connected. Each $`h \cdot v`$ is joined to $`h \cdot w`$ by $`h \cdot e`$. Write $`h`$ as a word in members of $`A`$ and $`B`$ and add one letter $`y`$ at a time. If $`y`$ is in $`A`$, then $`hy \cdot v = h \cdot v`$. If $`y`$ is in $`B`$, then $`hy \cdot w = h \cdot w`$, so $`hy \cdot v`$ is two edges from $`h \cdot v`$ inside $`Y`$. By induction every $`h \cdot v`$ is joined to $`v`$. Take any edge at a vertex $`h \cdot v`$ of $`Y`$. It is $`h \cdot f`$ for an edge $`f`$ at $`v`$, so $`f = a \cdot e`$ and the edge is $`ha \cdot e`$, inside $`Y`$. The same holds at $`h \cdot w`$. A connected subgraph that every edge at its vertices stays inside is the whole connected tree. So $`g \cdot v = h \cdot v`$ for some $`h`$ in $`H`$, and $`g = h (h^{-1} g)`$ with $`h^{-1} g`$ in $`A`$.

*No collapse.* Let $`x_1, \dots, x_n`$ alternate between $`A \setminus C`$ and $`B \setminus C`$, with $`n \ge 1`$. Let $`u_j`$ be $`v`$ if $`x_j`$ is in $`A`$, else $`w`$, let $`u_{n+1}`$ be the end not equal to $`u_n`$, and let $`g_j = x_1 \cdots x_j`$ with $`g_0 = 1`$. Set $`P_j = g_{j-1} \cdot u_j`$ for $`j = 1, \dots, n + 1`$.

Since $`x_j`$ fixes $`u_j`$, $`P_{j+1} = g_{j-1} x_j \cdot u_{j+1}`$ is joined to $`P_j`$ by the edge $`g_{j-1} x_j \cdot e`$. The edge into $`P_j`$ is $`g_{j-1} \cdot e`$. The two are equal only if $`x_j \cdot e = e`$, that is $`x_j`$ in $`C`$, which is excluded. So $`P_1, \dots, P_{n+1}`$ is a walk of $`n`$ edges that never turns back, and in a tree its ends are $`n`$ apart.

If $`g_n = 1`$ then $`P_{n+1} = u_{n+1}`$, which is $`u_1`$ or a neighbour of it. Distance $`n`$ then forces $`n = 1`$, and then $`g_1 = x_1`$ is not in $`C`$, so not 1. Either way $`g_n \ne 1`$. If two normal forms named one member, one times the inverse of the other would cancel to such a word equal to 1: impossible.

</details>

### Step 4: one vertex orbit gives an HNN extension

If the edge's ends lie in one orbit, $`w = t \cdot v`$ for some $`t`$. The quotient is one vertex with one loop. The edge stabiliser $`G_e`$ fixes $`v`$, and so does $`t^{-1} G_e t`$, which fixes $`t^{-1} \cdot w = v`$; the match $`\varphi(h) = t h t^{-1}`$ carries this second copy onto $`G_e`$. In the notation of [HNN extensions](09-hnn-extensions-and-baumslag-solitar-groups.md), $`G \cong G_v *_{\varphi}`$ with stable letter $`t`$. The fold reruns Steps 2 and 3 with $`t`$ as an extra letter: there, only a pinch turns the walk back.

The smallest case: the whole numbers act on the line graph, n joined to n + 1, by shifting. One vertex orbit, one edge orbit, trivial stabilisers: the HNN extension of the trivial group is $`\mathbb{Z}`$ itself. The Baumslag-Solitar groups of [HNN extensions](09-hnn-extensions-and-baumslag-solitar-groups.md) act on trees in this way, with vertex stabilisers $`\mathbb{Z}`$.

<details>
<summary>Detailed proof: one vertex orbit gives an HNN extension</summary>

Each edge $`g \cdot e`$ runs from $`g \cdot v`$ to $`g \cdot w`$; with no inversions, the direction does not depend on $`g`$.

*Generation.* An edge at $`v`$ is $`g \cdot e`$ with $`g \cdot v = v`$ or $`g \cdot w = v`$, so $`g`$ lies in $`G_v`$ or in $`G_v t^{-1}`$. The fold above then runs with $`H = \langle G_v, t \rangle`$, since $`h \cdot e`$ joins $`h \cdot v`$ to $`ht \cdot v`$, and gives $`G = H`$.

*No collapse.* Take $`x_0\, t^{\varepsilon_1} x_1 \cdots t^{\varepsilon_n} x_n`$ with each $`x_j`$ in $`G_v`$, signs $`\varepsilon_j = \pm 1`$, $`n \ge 1`$ and no pinch. Let $`g_j`$ be the word multiplied up to $`x_j`$, and $`P_j = g_j \cdot v`$, so $`P_0 = v`$. As $`x_j`$ fixes $`v`$, step $`j`$ runs forwards along $`g_{j-1} \cdot e`$ if $`\varepsilon_j = 1`$, backwards along $`g_{j-1} t^{-1} \cdot e`$ if $`\varepsilon_j = -1`$.

Two steps the same way never share an edge, since its ends differ. Forwards then backwards share one only if $`t\, x_j\, t^{-1}`$ fixes $`e`$, so $`x_j`$ is in $`t^{-1} G_e t`$; backwards then forwards, only if $`x_j`$ is in $`G_e`$. Either is a pinch. So the walk never turns back, $`P_n`$ is $`n`$ edges from $`v`$, and the word is not 1.

So $`G_v *_{\varphi}`$, which maps onto $`G`$ because $`t h t^{-1} = \varphi(h)`$ holds there, maps one-to-one: a member outside $`G_v`$ reduces, pinch by pinch, to such a word.

</details>

### Step 5: a finite group fixes a vertex, so it hides in a stabiliser

A finite group $`F`$ acting on a tree without inversions fixes a vertex. The orbit of a vertex is finite. The routes between its points form a finite subtree that $`F`$ maps to itself. Strip all its leaves (vertices with one neighbour) at once, again and again; $`F`$ maps each smaller tree to itself. What remains is one vertex, which $`F`$ fixes, or one edge, whose ends $`F`$ cannot swap, so it fixes both.

A vertex fixed by $`F`$ is $`h \cdot t_0`$ or $`h \cdot e_0`$, by Step 1. Then $`h^{-1} F h`$ fixes $`t_0`$ or $`e_0`$, so it lies in $`\langle U \rangle \cong \mathbb{Z}/6`$ or $`\langle S \rangle \cong \mathbb{Z}/4`$. **Every finite subgroup of $`\mathrm{SL}(2,\mathbb{Z})`$ is conjugate into $`\mathbb{Z}/4`$ or $`\mathbb{Z}/6`$.**

Of finite order, the box holds $`I`$, $`-I`$, and 12, 10 and 12 matrices of orders 3, 4 and 6. Each fixes exactly one vertex, a white dot for order 4 and a black dot for orders 3 and 6, and the matrix moving that vertex home conjugates it into $`\langle S \rangle`$ or $`\langle U \rangle`$.

### Step 6: free actions give free groups

If every stabiliser is trivial, the gluing adds no relations and the group is free. That is the [Nielsen-Schreier](../../17-Topology/04-Homotopy/10-nielsen-schreier-and-covers-of-graphs.md) theorem from the other side: a free group acts freely on its Cayley tree, so every subgroup does too, and is free.

The matrices congruent to $`I`$ modulo 2 form $`\Gamma(2)`$. Its only finite-order members are $`\pm I`$, which fix every fraction, so modulo $`\pm I`$ it acts freely. It has index 6 in $`\mathrm{PSL}(2,\mathbb{Z}) = \mathrm{SL}(2,\mathbb{Z})/\{\pm I\}`$: reducing entries modulo 2 gives 6 different matrices, and $`\pm I`$ both reduce to $`I`$. The quotient graph has 6/3 = 2 black vertices, 6/2 = 3 white ones and 6 edges, so the image of $`\Gamma(2)`$ is free of rank 6 − 5 + 1 = 2.

The Euler characteristic of a graph of groups gives the same rank. It adds $`1/|G_v|`$ for each vertex and subtracts $`1/|G_e|`$ for each edge. For $`\mathrm{PSL}(2,\mathbb{Z}) = \mathbb{Z}/2 * \mathbb{Z}/3`$ that is $`1/2 + 1/3 - 1 = -1/6`$. Index 6 multiplies it to −1, and a free group of rank $`r`$ has $`1 - r = -1`$, so $`r = 2`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`U = ST`$ | `[[0, -1], [1, 0]]` times `[[1, 1], [0, 1]]` | `[[0, -1], [1, 1]]` |
| $`U`$ on the corners of $`t_0`$ | ∞ = (1, 0) to (0, 1) = 0; 0 to (−1, 1) = −1; −1 to (−1, 0) = ∞ | turns $`t_0`$ |
| $`U^3`$ and $`S^2`$ | three turns of the wheel; S applied twice | both $`-I`$ |
| edge group | $`\langle U \rangle \cap \langle S \rangle`$ | $`\{I, -I\} \cong \mathbb{Z}/2`$ |
| a matrix of order 4 | $`g`$ = `[[1, -2], [1, -1]]`: trace 0, $`g^2 = -I`$ | order 4 |
| its fixed white dot | $`g`$ sends ∞ to 1/1 = 1, and 1 to −1/0 = ∞ | the side $`\{1, \infty\} = T \cdot e_0`$ |
| move it home | $`T^{-1} g T`$ | **$`S`$** |

The order-4 matrix `[[1, -2], [1, -1]]` equals $`T S T^{-1}`$: its subgroup is $`\langle S \rangle \cong \mathbb{Z}/4`$, moved by $`T`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Read the picture as the free product $`\mathbb{Z}/4 * \mathbb{Z}/6`$ | $`S^2 = U^3 = -I`$, so $`S^2 U^{-3} = I`$: a reduced word of length 2 equals 1 | the edge group $`\{\pm I\}`$ is glued, not dropped |
| Use the tree of triangles only, no white dots | $`S`$ swaps $`t_0`$ and $`t_1`$ and fixes no triangle; one vertex orbit suggests an HNN letter, yet $`S^4 = I`$ | $`S`$ inverts an edge; the theorem needs no inversions |
| Apply the fixed-point step to the infinite $`\langle T \rangle`$ | $`d(t_0, T^n \cdot t_0)`$ = 2, 4, 6, 8 for n = 1 to 4; no fixed vertex | an infinite group need not fix anything |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code builds the Farey tree from fractions alone and takes two roads to each claim.

- **The tree.** A breadth-first search out to 10 steps, against a layer count, 187, and edges = vertices − 1.
- **The stabilisers.** A brute-force search of the 116 box matrices, against the powers of $`U`$ and $`S`$.
- **The amalgam.** 276 distinct signed normal forms, against tree distances found by search.
- **Finite subgroups.** A fixed vertex found by search, against a conjugation into a stabiliser.
- **$`\Gamma(2)`$.** The quotient graph from orbit labels modulo 2, against the Euler characteristic from the stabilisers' orders times the index 6.

### Python

```python
# Bass-Serre trees -- the check behind the card.  Standard library only.
# SL(2, Z) acts on the Farey tree: one vertex for each Farey triangle (3
# neighbours) and one for each Farey edge (2 neighbours).  A fraction p/q is
# the whole-number pair (p, q) up to sign; 1/0 is infinity.  A matrix
# [[a, b], [c, d]] is the tuple (a, b, c, d) and sends p/q to (ap+bq)/(cp+dq).
from itertools import product
from math import gcd

def mul(g, h):
    a, b, c, d = g
    e, f, k, l = h
    return (a * e + b * k, a * f + b * l, c * e + d * k, c * f + d * l)

def inv(g): return (g[3], -g[1], -g[2], g[0])

def power(g, n):
    out = (1, 0, 0, 1)
    for _ in range(n):
        out = mul(out, g)
    return out

def frac(p, q):                                # lowest terms, bottom made >= 0
    k = gcd(p, q)
    p, q = p // k, q // k
    return (p, q) if q > 0 or (q == 0 and p > 0) else (-p, -q)

def vert(pts):                                 # a tree vertex: 2 or 3 fractions
    return tuple(sorted(frac(p, q) for p, q in pts))

def act(g, v):
    a, b, c, d = g
    return vert([(a * p + b * q, c * p + d * q) for p, q in v])

def nbrs(v):
    if len(v) == 3:                            # a triangle meets its 3 sides
        return [vert([v[i], v[j]]) for i, j in ((0, 1), (0, 2), (1, 2))]
    (p, q), (r, s) = v                         # a Farey edge lies in 2 triangles
    return [vert([v[0], v[1], (p + r, q + s)]), vert([v[0], v[1], (p - r, q - s)])]

def mob(g, z):                                 # g on a point z of the upper half-plane
    return (g[0] * z + g[1]) / (g[2] * z + g[3])

def name(v):
    return "{" + ", ".join("inf" if q == 0 else f"{p}" if q == 1 else f"{p}/{q}" for p, q in v) + "}"

I, S, T = (1, 0, 0, 1), (0, -1, 1, 0), (1, 1, 0, 1)
U, NEG, P = mul(S, T), (-1, 0, 0, -1), 2          # P: the prime of Gamma(P)
t0, e0, t1 = vert([(1, 0), (0, 1), (-1, 1)]), vert([(1, 0), (0, 1)]), vert([(1, 0), (0, 1), (1, 1)])
R, dist, queue = 10, {t0: 0}, [t0]             # road 1: breadth-first search
for v in queue:
    for w in nbrs(v) if dist[v] < R else []:
        if w not in dist:
            dist[w] = dist[v] + 1
            queue.append(w)
edges = {tuple(sorted((v, w))) for v in dist for w in nbrs(v) if w in dist}
layers, n = [1, 3], 3                          # road 2: count layers, no search
while len(layers) <= R:
    n = n * (1 if len(layers) % 2 == 0 else 2)
    layers.append(n)
print(f"ball of radius {R} round t0 = {name(t0)}: {len(dist)} vertices, {len(edges)} edges")
print(f"layer count 1 + 3 + 3 + 6 + 6 + ... = {sum(layers)}; edges = vertices - 1: {len(edges) == len(dist) - 1}")
box = [g for g in product(range(-3, 4), repeat=4) if g[0] * g[3] - g[1] * g[2] == 1]
stab_t = sorted(g for g in box if act(g, t0) == t0)
stab_e = sorted(g for g in box if act(g, e0) == e0)
print(f"SL(2, Z) matrices with entries -3..3: {len(box)}")
print(f"fixing t0: {len(stab_t)}; powers of U = ST = {U}: {sorted(power(U, k) for k in range(6)) == stab_t}")
print(f"fixing e0 = {name(e0)}: {len(stab_e)}; powers of S = {S}: {sorted(power(S, k) for k in range(4)) == stab_e}")
print(f"fixing both, the edge group: {sorted(set(stab_t) & set(stab_e))}")
print(f"U sends {name(e0)} -> {name(act(U, e0))} -> {name(act(power(U, 2), e0))}; U^3 = {power(U, 3)}")

def mover(v):                                  # some h in SL(2, Z) with h.base = v
    base = t0 if len(v) == 3 else e0
    for (p, q), (r, s), sg in product(v, v, (1, -1)):
        h = (p, sg * r, q, sg * s)
        if h[0] * h[3] - h[1] * h[2] == 1 and act(h, base) == v:
            return h

tv, ev = [v for v in dist if len(v) == 3], [v for v in dist if len(v) == 2]
orbits_ok = all(mover(v) for v in dist)
emover = {}
for e, t in (sorted(x, key=len) for x in edges):
    emover[(e, t)] = next(mul(mover(t), power(U, k)) for k in range(3) if act(mul(mover(t), power(U, k)), e0) == e)
print(f"T-vertices {len(tv)}, E-vertices {len(ev)}; each one h.t0 or h.e0: {orbits_ok}")
print(f"edges {len(emover)}, each h.(e0, t0): {len(emover) == len(edges)}; quotient = 2 vertices, 1 edge")
words = []                                     # normal forms U^a0 S U^a1 S ... S U^ak
for k in range(5):
    for ends in product(range(3), repeat=2 if k else 1):
        for mids in product((1, 2), repeat=max(k - 1, 0)):
            exps = (ends[0],) + mids + (ends[-1],) if k else ends
            g = power(U, exps[0])
            for a in exps[1:]:
                g = mul(mul(g, S), power(U, a))
            words.append((k, g))
mats = {g for _, g in words} | {mul(NEG, g) for _, g in words}
tree_ok = all(dist[act(g, t0)] == 2 * k for k, g in words)
print(f"normal forms with up to 4 S's: {len(words)}; with signs {2 * len(words)}, distinct matrices {len(mats)}")
print(f"tree distance d(t0, g.t0) = 2 x (number of S's) for every one: {tree_ok}")
inside = [g for g in box if g in mats]
print(f"box matrices that are +- a normal form: {len(inside)} of {len(box)}")
finite = {}
for g in box:
    order = next((n for n in range(1, 13) if power(g, n) == I), 0)
    if order:
        fixed = [v for v in dist if act(g, v) == v]
        h = mover(fixed[0])
        c = mul(mul(inv(h), g), h)
        finite.setdefault(order, []).append((g, fixed, c in stab_t + stab_e))
print(f"finite-order matrices in the box, by order: {[(o, len(finite[o])) for o in sorted(finite)]}")
fixed_ok = all(f and ok for o in finite for _, f, ok in finite[o])
print(f"each fixes a tree vertex and h^-1 g h lies in <U> or <S>: {fixed_ok}")
kinds = sorted({(o, len(f), len(f[0])) for o in (3, 4, 6) for _, f, _ in finite[o]})
print(f"(order, vertices fixed, fractions in that vertex): {kinds}")
g4 = (1, -2, 1, -1); print(f"example g = {g4}: order 4, fixes {name(act(T, e0))} = T.e0, T^-1 g T = {mul(mul(inv(T), g4), T)}")
labels = {len(b): set() for b in (t0, e0)}     # Gamma(P): matrices = I mod P
for v in dist:
    h = mover(v)
    labels[len(v)].add(frozenset(tuple(x % P for x in mul(h, m)) for m in (stab_t if len(v) == 3 else stab_e)))
glab = {frozenset(tuple(x % P for x in mul(h, m)) for m in (I, NEG)) for h in emover.values()}
red = lambda gs: {tuple(x % P for x in g) for g in gs}  # index of Gamma(P) in PSL(2, Z)
qv, qe, idx = len(labels[3]) + len(labels[2]), len(glab), len(red(box)) // len(red((I, NEG)))
torsion = [g for o in finite for g, _, _ in finite[o] if o > 2 and all(x % P == y for x, y in zip(g, I))]
print(f"Gamma({P}) quotient graph: {qv} vertices, {qe} edges, rank {qe - qv + 1}; torsion beyond -I: {len(torsion)}")
ov, ow, oe = len(stab_e) // 2, len(stab_t) // 2, len(set(stab_t) & set(stab_e)) // 2   # stabiliser orders modulo +-I
num, den = idx * (ow * oe + ov * oe - ov * ow), ov * ow * oe                  # idx x (1/ov + 1/ow - 1/oe)
print(f"Euler characteristic {idx} x (1/{ov} + 1/{ow} - 1/{oe}) = {num // den}, rank 1 - ({num // den}) = {1 - num // den}")
print(f"mistake 1, free product Z/4 * Z/6: S^2 = {power(S, 2)} and U^3 = {power(U, 3)} coincide")
flips = act(S, t0) == t1 and act(S, t1) == t0
print(f"mistake 2, triangles-only tree: S swaps t0 and t1 = {name(t1)}: {flips}; "
      f"S fixes a triangle: {any(act(S, v) == v for v in tv)}; S^4 = {power(S, 4)}")
tn = [dist[act(power(T, n), t0)] for n in range(1, 5)]
print(f"mistake 3, infinite <T>: d(t0, T^n.t0) for n = 1..4 = {tn}; fixes a vertex: {any(act(T, v) == v for v in dist)}")
om = complex(-0.5, 3 ** 0.5 / 2)               # fixed by U: the centre of t0
pts = [mob(U, om), mob(S, 1j), mob(S, om), mob(T, 1j)]           # + 0.0 clears a -0.0
print("figure, U.omega, S.i, S.omega, T.i = " + ", ".join(f"({z.real + 0.0:.6f},{z.imag:.6f})" for z in pts))
assert len(dist) == sum(layers) and len(edges) == len(dist) - 1      # a tree, two counts
assert stab_t == sorted(power(U, k) for k in range(6)) and len(stab_e) == 4 and orbits_ok
assert len(mats) == 2 * len(words) and tree_ok and len(inside) == len(box)
assert fixed_ok and sorted(finite) == [1, 2, 3, 4, 6] and kinds == [(3, 1, 3), (4, 1, 2), (6, 1, 3)] and not torsion and num % den == 0 and qe - qv + 1 == 1 - num // den
assert flips and tn == [2, 4, 6, 8] and power(S, 2) == power(U, 3) == NEG
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
ball of radius 10 round t0 = {-1, 0, inf}: 187 vertices, 186 edges
layer count 1 + 3 + 3 + 6 + 6 + ... = 187; edges = vertices - 1: True
SL(2, Z) matrices with entries -3..3: 116
fixing t0: 6; powers of U = ST = (0, -1, 1, 1): True
fixing e0 = {0, inf}: 4; powers of S = (0, -1, 1, 0): True
fixing both, the edge group: [(-1, 0, 0, -1), (1, 0, 0, 1)]
U sends {0, inf} -> {-1, 0} -> {-1, inf}; U^3 = (-1, 0, 0, -1)
T-vertices 94, E-vertices 93; each one h.t0 or h.e0: True
edges 186, each h.(e0, t0): True; quotient = 2 vertices, 1 edge
normal forms with up to 4 S's: 138; with signs 276, distinct matrices 276
tree distance d(t0, g.t0) = 2 x (number of S's) for every one: True
box matrices that are +- a normal form: 116 of 116
finite-order matrices in the box, by order: [(1, 1), (2, 1), (3, 12), (4, 10), (6, 12)]
each fixes a tree vertex and h^-1 g h lies in <U> or <S>: True
(order, vertices fixed, fractions in that vertex): [(3, 1, 3), (4, 1, 2), (6, 1, 3)]
example g = (1, -2, 1, -1): order 4, fixes {inf, 1} = T.e0, T^-1 g T = (0, -1, 1, 0)
Gamma(2) quotient graph: 5 vertices, 6 edges, rank 2; torsion beyond -I: 0
Euler characteristic 6 x (1/2 + 1/3 - 1/1) = -1, rank 1 - (-1) = 2
mistake 1, free product Z/4 * Z/6: S^2 = (-1, 0, 0, -1) and U^3 = (-1, 0, 0, -1) coincide
mistake 2, triangles-only tree: S swaps t0 and t1 = {0, inf, 1}: True; S fixes a triangle: False; S^4 = (1, 0, 0, 1)
mistake 3, infinite <T>: d(t0, T^n.t0) for n = 1..4 = [2, 4, 6, 8]; fixes a vertex: False
figure, U.omega, S.i, S.omega, T.i = (-0.500000,0.866025), (0.000000,1.000000), (0.500000,0.866025), (1.000000,1.000000)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Bass-Serre trees -- the same check as the Python, in Rust.  No crates.
// SL(2, Z) acts on the Farey tree: one vertex for each Farey triangle (3
// neighbours) and one for each Farey edge (2 neighbours).  A fraction p/q is
// the whole-number pair (p, q) up to sign; 1/0 is infinity.  A matrix
// [[a, b], [c, d]] is the tuple (a, b, c, d) and sends p/q to (ap+bq)/(cp+dq).
use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};

type Mat = (i64, i64, i64, i64);
type Vert = Vec<(i64, i64)>;
fn mul(g: Mat, h: Mat) -> Mat {
    (g.0 * h.0 + g.1 * h.2, g.0 * h.1 + g.1 * h.3, g.2 * h.0 + g.3 * h.2, g.2 * h.1 + g.3 * h.3)
}
fn inv(g: Mat) -> Mat { (g.3, -g.1, -g.2, g.0) }
fn power(g: Mat, n: usize) -> Mat { (0..n).fold((1, 0, 0, 1), |o, _| mul(o, g)) }
fn det(g: Mat) -> i64 { g.0 * g.3 - g.1 * g.2 }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }

fn frac(p: i64, q: i64) -> (i64, i64) {          // lowest terms, bottom made >= 0
    let k = gcd(p, q); let (p, q) = (p / k, q / k);
    if q > 0 || (q == 0 && p > 0) { (p, q) } else { (-p, -q) }
}
fn vert(pts: &[(i64, i64)]) -> Vert {            // a tree vertex: 2 or 3 fractions
    let mut v: Vert = pts.iter().map(|&(p, q)| frac(p, q)).collect(); v.sort(); v
}
fn act(g: Mat, v: &Vert) -> Vert {
    let pts: Vec<(i64, i64)> = v.iter().map(|&(p, q)| (g.0 * p + g.1 * q, g.2 * p + g.3 * q)).collect();
    vert(&pts)
}
fn nbrs(v: &Vert) -> Vec<Vert> {
    if v.len() == 3 {                             // a triangle meets its 3 sides
        return [(0, 1), (0, 2), (1, 2)].iter().map(|&(i, j)| vert(&[v[i], v[j]])).collect();
    }
    let ((p, q), (r, s)) = (v[0], v[1]);          // a Farey edge lies in 2 triangles
    vec![vert(&[v[0], v[1], (p + r, q + s)]), vert(&[v[0], v[1], (p - r, q - s)])]
}
fn mob(g: Mat, z: (f64, f64)) -> (f64, f64) {      // g on a point z of the upper half-plane
    let (a, b, c, d) = (g.0 as f64, g.1 as f64, g.2 as f64, g.3 as f64);
    let (nr, ni, dr, di) = (a * z.0 + b, a * z.1, c * z.0 + d, c * z.1);
    let den = dr * dr + di * di;
    ((nr * dr + ni * di) / den, (ni * dr - nr * di) / den)
}
fn name(v: &Vert) -> String {
    let s: Vec<String> = v.iter().map(|&(p, q)|
        if q == 0 { "inf".to_string() } else if q == 1 { format!("{}", p) } else { format!("{}/{}", p, q) }).collect();
    format!("{{{}}}", s.join(", "))
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }
fn mover(v: &Vert, t0: &Vert, e0: &Vert) -> Option<Mat> {   // some h with h.base = v
    let base = if v.len() == 3 { t0 } else { e0 };
    for &(p, q) in v { for &(r, s) in v { for sg in [1, -1] {
        let h = (p, sg * r, q, sg * s);
        if det(h) == 1 && act(h, base) == *v { return Some(h) }
    } } }
    None
}
const P: i64 = 2;                                  // the prime of Gamma(P)
fn red(g: Mat) -> Mat { (g.0.rem_euclid(P), g.1.rem_euclid(P), g.2.rem_euclid(P), g.3.rem_euclid(P)) }
fn main() {
    let (i, s, t): (Mat, Mat, Mat) = ((1, 0, 0, 1), (0, -1, 1, 0), (1, 1, 0, 1));
    let (u, neg) = (mul(s, t), (-1, 0, 0, -1));
    let (t0, e0, t1) = (vert(&[(1, 0), (0, 1), (-1, 1)]), vert(&[(1, 0), (0, 1)]), vert(&[(1, 0), (0, 1), (1, 1)]));
    let (mut dist, mut queue): (HashMap<Vert, usize>, Vec<Vert>) = (HashMap::new(), vec![t0.clone()]);
    let (r, mut qi) = (10, 0);
    dist.insert(t0.clone(), 0);                   // road 1: breadth-first search
    while qi < queue.len() {
        let v = queue[qi].clone(); qi += 1;
        if dist[&v] < r { for w in nbrs(&v) { if !dist.contains_key(&w) {
            dist.insert(w.clone(), dist[&v] + 1);
            queue.push(w);
        } } }
    }
    let mut edges: BTreeSet<(Vert, Vert)> = BTreeSet::new();
    for v in &queue { for w in nbrs(v) { if dist.contains_key(&w) {
        edges.insert(if *v < w { (v.clone(), w) } else { (w, v.clone()) });
    } } }
    let (mut layers, mut n) = (vec![1usize, 3], 3usize);   // road 2: count layers, no search
    while layers.len() <= r { n *= if layers.len() % 2 == 0 { 1 } else { 2 }; layers.push(n); }
    let total: usize = layers.iter().sum();
    println!("ball of radius {} round t0 = {}: {} vertices, {} edges", r, name(&t0), queue.len(), edges.len());
    println!("layer count 1 + 3 + 3 + 6 + 6 + ... = {}; edges = vertices - 1: {}", total, tf(edges.len() == queue.len() - 1));
    let boxm: Vec<Mat> = (0..2401).map(|x| (x / 343 - 3, x / 49 % 7 - 3, x / 7 % 7 - 3, x % 7 - 3))
        .filter(|&g| det(g) == 1).collect();
    let stab_t: Vec<Mat> = boxm.iter().copied().filter(|&g| act(g, &t0) == t0).collect();
    let stab_e: Vec<Mat> = boxm.iter().copied().filter(|&g| act(g, &e0) == e0).collect();
    let cyc = |g: Mat, k: usize| { let mut c: Vec<Mat> = (0..k).map(|j| power(g, j)).collect(); c.sort(); c };
    let both: Vec<Mat> = stab_t.iter().copied().filter(|g| stab_e.contains(g)).collect();
    println!("SL(2, Z) matrices with entries -3..3: {}", boxm.len());
    println!("fixing t0: {}; powers of U = ST = {:?}: {}", stab_t.len(), u, tf(cyc(u, 6) == stab_t));
    println!("fixing e0 = {}: {}; powers of S = {:?}: {}", name(&e0), stab_e.len(), s, tf(cyc(s, 4) == stab_e));
    println!("fixing both, the edge group: {:?}", both);
    println!("U sends {} -> {} -> {}; U^3 = {:?}", name(&e0), name(&act(u, &e0)), name(&act(power(u, 2), &e0)), power(u, 3));
    let mv = |v: &Vert| mover(v, &t0, &e0);
    let tv: Vec<&Vert> = queue.iter().filter(|v| v.len() == 3).collect(); let ev = queue.len() - tv.len();
    let orbits_ok = queue.iter().all(|v| mv(v).is_some());
    let mut emover: BTreeMap<(Vert, Vert), Mat> = BTreeMap::new();
    for (x, y) in &edges {
        let (e, tt) = if x.len() == 2 { (x, y) } else { (y, x) };
        let h = (0..3).map(|k| mul(mv(tt).unwrap(), power(u, k))).find(|&h| act(h, &e0) == *e).unwrap();
        emover.insert((e.clone(), tt.clone()), h);
    }
    println!("T-vertices {}, E-vertices {}; each one h.t0 or h.e0: {}", tv.len(), ev, tf(orbits_ok));
    println!("edges {}, each h.(e0, t0): {}; quotient = 2 vertices, 1 edge", emover.len(), tf(emover.len() == edges.len()));
    let mut words: Vec<(usize, Mat)> = Vec::new(); // normal forms U^a0 S U^a1 S ... S U^ak
    for k in 0..5usize {
        let ends: Vec<Vec<usize>> = if k == 0 { (0..3).map(|a| vec![a]).collect() }
            else { (0..9).map(|x| vec![x / 3, x % 3]).collect() };
        for en in &ends { for code in 0..(1usize << (k.max(1) - 1)) {
            let mut exps = vec![en[0]];
            for j in (0..k.max(1) - 1).rev() { exps.push(1 + ((code >> j) & 1)) }
            if k > 0 { exps.push(en[1]) }
            let g = exps[1..].iter().fold(power(u, exps[0]), |g, &a| mul(mul(g, s), power(u, a)));
            words.push((k, g));
        } }
    }
    let mut mats: HashSet<Mat> = words.iter().map(|w| w.1).collect();
    mats.extend(words.iter().map(|w| mul(neg, w.1)));
    let tree_ok = words.iter().all(|&(k, g)| dist[&act(g, &t0)] == 2 * k);
    println!("normal forms with up to 4 S's: {}; with signs {}, distinct matrices {}", words.len(), 2 * words.len(), mats.len());
    println!("tree distance d(t0, g.t0) = 2 x (number of S's) for every one: {}", tf(tree_ok));
    let inside = boxm.iter().filter(|g| mats.contains(g)).count();
    println!("box matrices that are +- a normal form: {} of {}", inside, boxm.len());
    let mut finite: BTreeMap<usize, Vec<(Mat, Vec<Vert>, bool)>> = BTreeMap::new();
    for &g in &boxm {
        if let Some(order) = (1..13).find(|&n| power(g, n) == i) {
            let fixed: Vec<Vert> = queue.iter().filter(|v| act(g, v) == **v).cloned().collect();
            let h = mv(&fixed[0]).unwrap(); let c = mul(mul(inv(h), g), h);
            finite.entry(order).or_default().push((g, fixed, stab_t.contains(&c) || stab_e.contains(&c)));
        }
    }
    let counts: Vec<(usize, usize)> = finite.iter().map(|(o, l)| (*o, l.len())).collect();
    println!("finite-order matrices in the box, by order: {:?}", counts);
    let fixed_ok = finite.values().flatten().all(|(_, f, ok)| !f.is_empty() && *ok);
    println!("each fixes a tree vertex and h^-1 g h lies in <U> or <S>: {}", tf(fixed_ok));
    let kinds: Vec<(usize, usize, usize)> = [3usize, 4, 6].iter().flat_map(|o| finite[o].iter()
        .map(move |(_, f, _)| (*o, f.len(), f[0].len()))).collect::<BTreeSet<_>>().into_iter().collect();
    println!("(order, vertices fixed, fractions in that vertex): {:?}", kinds);
    let g4: Mat = (1, -2, 1, -1); println!("example g = {:?}: order 4, fixes {} = T.e0, T^-1 g T = {:?}", g4, name(&act(t, &e0)), mul(mul(inv(t), g4), t));
    let mut labels: BTreeMap<usize, BTreeSet<Vec<Mat>>> = BTreeMap::new();   // Gamma(P): = I mod P
    for v in &queue {
        let (h, st) = (mv(v).unwrap(), if v.len() == 3 { &stab_t } else { &stab_e });
        let lab: BTreeSet<Mat> = st.iter().map(|&x| red(mul(h, x))).collect();
        labels.entry(v.len()).or_default().insert(lab.into_iter().collect());
    }
    let glab: BTreeSet<Vec<Mat>> = emover.values().map(|&h| { let mut l = vec![red(h), red(mul(neg, h))]; l.sort(); l.dedup(); l }).collect();
    let rset = |gs: &[Mat]| gs.iter().map(|&g| red(g)).collect::<BTreeSet<Mat>>().len() as i64;   // index of Gamma(P) in PSL(2, Z)
    let (qv, qe, idx) = ((labels[&3].len() + labels[&2].len()) as i64, glab.len() as i64, rset(&boxm) / rset(&[i, neg]));
    let torsion = finite.iter().filter(|(o, _)| **o > 2).flat_map(|(_, l)| l.iter()).filter(|(g, _, _)| red(*g) == i).count();
    println!("Gamma({}) quotient graph: {} vertices, {} edges, rank {}; torsion beyond -I: {}", P, qv, qe, qe - qv + 1, torsion);
    let (ov, ow, oe) = (stab_e.len() as i64 / 2, stab_t.len() as i64 / 2, both.len() as i64 / 2); // stabiliser orders modulo +-I
    let (num, den) = (idx * (ow * oe + ov * oe - ov * ow), ov * ow * oe); // idx x (1/ov + 1/ow - 1/oe)
    println!("Euler characteristic {} x (1/{} + 1/{} - 1/{}) = {}, rank 1 - ({}) = {}", idx, ov, ow, oe, num / den, num / den, 1 - num / den);
    println!("mistake 1, free product Z/4 * Z/6: S^2 = {:?} and U^3 = {:?} coincide", power(s, 2), power(u, 3));
    let flips = act(s, &t0) == t1 && act(s, &t1) == t0;
    println!("mistake 2, triangles-only tree: S swaps t0 and t1 = {}: {}; S fixes a triangle: {}; S^4 = {:?}",
             name(&t1), tf(flips), tf(tv.iter().any(|v| act(s, v) == **v)), power(s, 4));
    let tn: Vec<usize> = (1..5).map(|n| dist[&act(power(t, n), &t0)]).collect();
    println!("mistake 3, infinite <T>: d(t0, T^n.t0) for n = 1..4 = {:?}; fixes a vertex: {}", tn, tf(queue.iter().any(|v| act(t, v) == *v)));
    let om = (-0.5, 3f64.sqrt() / 2.0);           // fixed by U: the centre of t0
    let pts = [mob(u, om), mob(s, (0.0, 1.0)), mob(s, om), mob(t, (0.0, 1.0))];
    let f: Vec<String> = pts.iter().map(|z| format!("({:.6},{:.6})", z.0 + 0.0, z.1)).collect();
    println!("figure, U.omega, S.i, S.omega, T.i = {}", f.join(", "));
    assert!(queue.len() == total && edges.len() == queue.len() - 1);        // a tree, two counts
    assert!(stab_t == cyc(u, 6) && stab_e.len() == 4 && orbits_ok);
    assert!(mats.len() == 2 * words.len() && tree_ok && inside == boxm.len());
    assert!(fixed_ok && counts.iter().map(|c| c.0).collect::<Vec<_>>() == vec![1, 2, 3, 4, 6]
            && kinds == vec![(3, 1, 3), (4, 1, 2), (6, 1, 3)] && torsion == 0 && num % den == 0 && qe - qv + 1 == 1 - num / den);
    assert!(flips && tn == vec![2, 4, 6, 8] && power(s, 2) == neg && power(u, 3) == neg);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
ball of radius 10 round t0 = {-1, 0, inf}: 187 vertices, 186 edges
layer count 1 + 3 + 3 + 6 + 6 + ... = 187; edges = vertices - 1: True
SL(2, Z) matrices with entries -3..3: 116
fixing t0: 6; powers of U = ST = (0, -1, 1, 1): True
fixing e0 = {0, inf}: 4; powers of S = (0, -1, 1, 0): True
fixing both, the edge group: [(-1, 0, 0, -1), (1, 0, 0, 1)]
U sends {0, inf} -> {-1, 0} -> {-1, inf}; U^3 = (-1, 0, 0, -1)
T-vertices 94, E-vertices 93; each one h.t0 or h.e0: True
edges 186, each h.(e0, t0): True; quotient = 2 vertices, 1 edge
normal forms with up to 4 S's: 138; with signs 276, distinct matrices 276
tree distance d(t0, g.t0) = 2 x (number of S's) for every one: True
box matrices that are +- a normal form: 116 of 116
finite-order matrices in the box, by order: [(1, 1), (2, 1), (3, 12), (4, 10), (6, 12)]
each fixes a tree vertex and h^-1 g h lies in <U> or <S>: True
(order, vertices fixed, fractions in that vertex): [(3, 1, 3), (4, 1, 2), (6, 1, 3)]
example g = (1, -2, 1, -1): order 4, fixes {inf, 1} = T.e0, T^-1 g T = (0, -1, 1, 0)
Gamma(2) quotient graph: 5 vertices, 6 edges, rank 2; torsion beyond -I: 0
Euler characteristic 6 x (1/2 + 1/3 - 1/1) = -1, rank 1 - (-1) = 2
mistake 1, free product Z/4 * Z/6: S^2 = (-1, 0, 0, -1) and U^3 = (-1, 0, 0, -1) coincide
mistake 2, triangles-only tree: S swaps t0 and t1 = {0, inf, 1}: True; S fixes a triangle: False; S^4 = (1, 0, 0, 1)
mistake 3, infinite <T>: d(t0, T^n.t0) for n = 1..4 = [2, 4, 6, 8]; fixes a vertex: False
figure, U.omega, S.i, S.omega, T.i = (-0.500000,0.866025), (0.000000,1.000000), (0.500000,0.866025), (1.000000,1.000000)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the fundamental theorem's two one-edge cases for every tree, and the finite-subgroup theorem for $`\mathrm{SL}(2,\mathbb{Z})`$.

- Suppose $`G`$ acts on a tree without inversions, with one edge orbit, and the ends $`v`$, $`w`$ of an edge lie in different orbits. Then $`G_v *_{G_e} G_w`$ maps one-to-one onto $`G`$, each letter to itself.
- Suppose the same, except that the ends share an orbit, $`w = t \cdot v`$. Then $`G_v *_{\varphi}`$, with new letter $`t`$, maps one-to-one onto $`G`$, each letter to itself.
- Take any finite subgroup $`F`$ of $`\mathrm{SL}(2,\mathbb{Z})`$. Then some conjugate of $`F`$ lies in $`\langle S \rangle`$ or in $`\langle U \rangle`$.
- Take $`S`$ and $`T`$ as above. Then $`U = ST`$ is `[[0, -1], [1, 1]]`, $`U^3 = S^2 = -I`$ and $`U^6 = S^4 = I`$.
- Take $`g`$ = `[[1, -2], [1, -1]]`. Then $`g^2 = -I`$ and $`T^{-1} g T = S`$.
- The layer counts out to 10 steps add to 187 vertices, and 187 − 1 = 186 edges.
- Count the normal forms with up to 4 $`S`$'s. Then 3 + 9 + 18 + 36 + 72 = 138, and the signs double it to 276.
- Take the $`\Gamma(2)`$ quotient graph, with 5 vertices and 6 edges. Then its rank is 6 − 5 + 1 = 2.
- Take the Euler characteristic $`6 \times (1/2 + 1/3 - 1) = -1`$. Then the rank is $`1 - (-1) = 2`$ again.

Building the tree, searching the box and measuring distances are left to the Python and Rust checks.

```lean
-- Bass-Serre theory: a group acting on a tree without inversions with one edge orbit is the amalgam of its two vertex stabilisers over the edge stabiliser, or an HNN extension of one vertex stabiliser, and every finite subgroup of SL(2, Z) is conjugate into the subgroup generated by S or by U = ST.
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.HNNExtension
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic

open MulAction Matrix
open scoped MatrixGroups

variable {G V : Type*} [Group G] [MulAction G V]

/-- In a forest, a path stays a path when extended at its start by an edge that does not
double back along the path's first edge. -/
theorem bs_cons_isPath {X : SimpleGraph V} (hX : X.IsAcyclic) {a b c : V} (p : X.Walk a b)
    (hp : p.IsPath) (h : X.Adj c a) (hne : p.snd ≠ c) : (SimpleGraph.Walk.cons h p).IsPath := by
  rw [SimpleGraph.Walk.cons_isPath_iff]
  exact ⟨hp, fun hc => hne (hX.eq_snd_of_adj_start hp h.symm hc).symm⟩

#print axioms bs_cons_isPath

/-- In a forest, a path between the two ends of an edge has length one. -/
theorem bs_path_length_adj {X : SimpleGraph V} (hX : X.IsAcyclic) {a b : V} (p : X.Walk a b)
    (hp : p.IsPath) (h : X.Adj a b) : p.length = 1 := by
  have := (hX.subsingleton_path a b).elim ⟨p, hp⟩ (SimpleGraph.Path.singleton h)
  have := congrArg (fun q : X.Path a b => q.1.length) this
  simpa using this

#print axioms bs_path_length_adj

/-- A path from a vertex to itself has length zero. -/
theorem bs_path_length_self {X : SimpleGraph V} {a : V} (p : X.Walk a a)
    (hp : p.IsPath) : p.length = 0 := by
  rw [SimpleGraph.Walk.isPath_iff_nil] at hp
  exact SimpleGraph.Walk.length_eq_zero_iff.mpr hp

#print axioms bs_path_length_self

/-- In a connected graph, a set of vertices containing one vertex and closed under taking
neighbours is everything. -/
theorem bs_connected_closed {X : SimpleGraph V} (hX : X.Connected) (S : Set V)
    (hS : ∀ a b, X.Adj a b → a ∈ S → b ∈ S) (a : V) (ha : a ∈ S) (b : V) : b ∈ S := by
  obtain ⟨p⟩ := hX.preconnected a b
  induction p with
  | nil => exact ha
  | cons h p ih => exact ih (hS _ _ h ha)

#print axioms bs_connected_closed

/-- The action of one group element as a graph map. -/
def bsHom {X : SimpleGraph V} (hadj : ∀ (g : G) (a b : V), X.Adj a b → X.Adj (g • a) (g • b))
    (g : G) : X →g X := ⟨fun a => g • a, fun h => hadj g _ _ h⟩

/-- The path of a reduced word in an HNN extension. -/
theorem bs_hnn_walk {X : SimpleGraph V} (hX : X.IsAcyclic)
    (hadj : ∀ (g : G) (a b : V), X.Adj a b → X.Adj (g • a) (g • b))
    (v : V) (t : G) (hv1 : X.Adj v (t • v)) :
    ∀ L : List (ℤˣ × G), (∀ x ∈ L, x.2 • v = v) →
      L.IsChain (fun a b => (t ^ (a.1 : ℤ) * a.2 * t ^ (b.1 : ℤ)) • v ≠ v) →
      ∃ p : X.Walk v ((L.map (fun x => t ^ (x.1 : ℤ) * x.2)).prod • v),
        p.IsPath ∧ p.length = L.length ∧ ∀ x ∈ L.head?, p.snd = t ^ (x.1 : ℤ) • v := by
  have hu : ∀ u : ℤˣ, X.Adj v (t ^ (u : ℤ) • v) := by
    intro u
    rcases Int.units_eq_one_or u with rfl | rfl
    · simpa using hv1
    · have := hadj t⁻¹ _ _ hv1
      simp only [inv_smul_smul] at this
      simpa using this.symm
  intro L
  induction L with
  | nil =>
    intro _ _
    exact ⟨SimpleGraph.Walk.nil.copy rfl (by simp), by simp, by simp, by simp⟩
  | cons x L ih =>
    intro hL hc
    obtain ⟨p, hp, hl, hs⟩ := ih (fun y hy => hL y (List.mem_cons_of_mem _ hy)) hc.tail
    have hx : x.2 • v = v := hL x List.mem_cons_self
    set k := t ^ (x.1 : ℤ) * x.2 with hk
    have hkv : k • v = t ^ (x.1 : ℤ) • v := by rw [hk, mul_smul, hx]
    obtain ⟨q, hq, hql, hqs⟩ : ∃ q : X.Walk (t ^ (x.1 : ℤ) • v)
        (((x :: L).map (fun x => t ^ (x.1 : ℤ) * x.2)).prod • v),
        q.IsPath ∧ q.length = p.length ∧ q.snd = k • p.snd := by
      have h1 : (bsHom hadj k) v = t ^ (x.1 : ℤ) • v := hkv
      have h2 : (bsHom hadj k) ((L.map (fun x => t ^ (x.1 : ℤ) * x.2)).prod • v) =
          ((x :: L).map (fun x => t ^ (x.1 : ℤ) * x.2)).prod • v := by
        change k • ((L.map (fun x => t ^ (x.1 : ℤ) * x.2)).prod • v) = _
        simp [List.map_cons, List.prod_cons, mul_smul, k]
      refine ⟨(p.map (bsHom hadj k)).copy h1 h2, ?_, ?_, ?_⟩
      · rw [SimpleGraph.Walk.isPath_copy]
        exact hp.map (fun a b h => by simpa [bsHom] using h)
      · rw [SimpleGraph.Walk.length_copy, SimpleGraph.Walk.length_map]
      · rw [SimpleGraph.Walk.snd, SimpleGraph.Walk.getVert_copy, SimpleGraph.Walk.getVert_map]
        rfl
    refine ⟨SimpleGraph.Walk.cons (hu x.1) q, ?_, ?_, ?_⟩
    · refine bs_cons_isPath hX q hq _ ?_
      rw [hqs]
      cases L with
      | nil =>
        have : p.snd = (([] : List (ℤˣ × G)).map (fun x => t ^ (x.1 : ℤ) * x.2)).prod • v :=
          SimpleGraph.Walk.getVert_of_length_le p (by simp [hl])
        rw [this]
        simpa [hkv] using (hu x.1).ne'
      | cons y L =>
        rw [hs y rfl, ← mul_smul, hk]
        exact List.isChain_cons_cons.1 hc |>.1
    · simp [hql, hl]
    · intro y hy
      simp at hy
      subst hy
      simp

#print axioms bs_hnn_walk

/-- The path of a reduced word in an amalgam. -/
theorem bs_amalg_walk {X : SimpleGraph V} (hX : X.IsAcyclic)
    (hadj : ∀ (g : G) (a b : V), X.Adj a b → X.Adj (g • a) (g • b))
    (v w : V) (hvw : X.Adj v w) :
    ∀ (L : List (Bool × G)) (i : Bool),
      (∀ x ∈ L, x.2 • cond x.1 v w = cond x.1 v w ∧ x.2 • cond (!x.1) v w ≠ cond (!x.1) v w) →
      L.IsChain (fun a b => a.1 ≠ b.1) → (∀ x ∈ L.head?, x.1 = i) →
      ∃ (b : V) (p : X.Walk (cond i v w) b), p.IsPath ∧ p.length = L.length ∧
        (b = (L.map Prod.snd).prod • v ∨ b = (L.map Prod.snd).prod • w) ∧
        ∀ x ∈ L.head?, p.snd = x.2 • cond (!i) v w := by
  have hP : ∀ i : Bool, X.Adj (cond i v w) (cond (!i) v w) := by
    intro i; cases i
    · exact hvw.symm
    · exact hvw
  intro L
  induction L with
  | nil =>
    intro i _ _ _
    refine ⟨cond i v w, SimpleGraph.Walk.nil, SimpleGraph.Walk.IsPath.nil, rfl, ?_, by simp⟩
    cases i <;> simp
  | cons x L ih =>
    intro i hL hc hh
    have hxi : x.1 = i := hh x rfl
    have hx := hL x List.mem_cons_self
    rw [hxi] at hx
    have hh' : ∀ y ∈ L.head?, y.1 = !i := by
      intro y hy
      have := List.isChain_cons_cons.1 (show (x :: y :: L.tail).IsChain _ by
        cases L with
        | nil => simp at hy
        | cons z L => simp at hy; subst hy; exact hc) |>.1
      rw [hxi] at this
      cases i <;> cases h : y.1 <;> simp_all
    obtain ⟨b, p, hp, hl, hb, hs⟩ := ih (!i) (fun y hy => hL y (List.mem_cons_of_mem _ hy))
      hc.tail hh'
    have e : X.Adj (cond i v w) (x.2 • cond (!i) v w) := by
      have := hadj x.2 _ _ (hP i)
      rwa [hx.1] at this
    let q : X.Walk (x.2 • cond (!i) v w) (x.2 • b) := p.map (bsHom hadj x.2)
    have hq : q.IsPath := hp.map (fun a b h => by simpa [bsHom] using h)
    have hqs : q.snd = x.2 • p.snd :=
      SimpleGraph.Walk.getVert_map (f := bsHom hadj x.2) (p := p) 1
    have hql : q.length = p.length := SimpleGraph.Walk.length_map (f := bsHom hadj x.2) (p := p)
    refine ⟨x.2 • b, SimpleGraph.Walk.cons e q, ?_, ?_, ?_, ?_⟩
    · refine bs_cons_isPath hX q hq e ?_
      rw [hqs]
      cases L with
      | nil =>
        have h0 : p.length = 0 := by simpa using hl
        have : p.snd = b := SimpleGraph.Walk.getVert_of_length_le p (by simp [h0])
        rw [this, ← SimpleGraph.Walk.eq_of_length_eq_zero h0]
        exact e.ne'
      | cons y L =>
        rw [hs y rfl]
        intro hxy
        have hy := hL y (by simp)
        have hy1 : y.1 = !i := hh' y rfl
        rw [hy1, Bool.not_not] at hy
        apply hy.2
        have : y.2 • cond i v w = x.2⁻¹ • cond i v w := by
          rw [Bool.not_not] at hxy
          exact eq_inv_smul_iff.mpr hxy
        rw [this, inv_smul_eq_iff, hx.1]
    · rw [SimpleGraph.Walk.length_cons, hql, hl]; rfl
    · rcases hb with hb | hb
      · left; simp [hb, mul_smul]
      · right; simp [hb, mul_smul]
    · intro y hy
      simp at hy; subst hy
      simp

#print axioms bs_amalg_walk

/-- Every element of an amalgam with injective maps is a base element times a reduced word. -/
theorem bs_pushout_normal {ι : Type*} {Gi : ι → Type*} [∀ i, Group (Gi i)] {H : Type*} [Group H]
    {φ : ∀ i, H →* Gi i} (hφ : ∀ i, Function.Injective (φ i)) (x : Monoid.PushoutI φ) :
    ∃ (h : H) (w : Monoid.CoprodI.Word Gi), (∀ l ∈ w.toList, l.2 ∉ (φ l.1).range) ∧
      x = Monoid.PushoutI.base φ h * Monoid.PushoutI.ofCoprodI w.prod := by
  classical
  obtain ⟨d⟩ := Monoid.PushoutI.NormalWord.transversal_nonempty φ hφ
  let wd : Monoid.PushoutI.NormalWord d := x • Monoid.PushoutI.NormalWord.empty
  refine ⟨wd.head, wd.toWord, ?_, ?_⟩
  · intro l hl hr
    have hs := wd.normalized l.1 l.2 hl
    have h1 := wd.ne_one l hl
    apply h1
    have := (d.compl l.1).1 (a₁ := (⟨l.2, hr⟩, ⟨1, d.one_mem l.1⟩))
      (a₂ := (⟨1, (φ l.1).range.one_mem⟩, ⟨l.2, hs⟩)) (by simp)
    simpa using congrArg (fun p => (p.1 : Gi l.1)) this
  · have : wd.prod = x := by
      simp [wd, Monoid.PushoutI.NormalWord.prod_smul, Monoid.PushoutI.NormalWord.prod_empty]
    rw [← this]
    rfl

#print axioms bs_pushout_normal

/-- The image of a word under the lift from an amalgam. -/
theorem bs_lift_ofCoprodI {ι : Type*} {Gi : ι → Type*} [∀ i, Group (Gi i)] {H K : Type*}
    [Group H] [Group K] {φ : ∀ i, H →* Gi i} (f : ∀ i, Gi i →* K) (k : H →* K)
    (hf : ∀ i, (f i).comp (φ i) = k) (w : Monoid.CoprodI.Word Gi) :
    Monoid.PushoutI.lift f k hf (Monoid.PushoutI.ofCoprodI w.prod) =
      (w.toList.map fun l => f l.1 l.2).prod := by
  rw [Monoid.CoprodI.Word.prod, map_list_prod, map_list_prod, List.map_map, List.map_map]
  congr 1

#print axioms bs_lift_ofCoprodI

/-- Every element of an HNN extension is the product of a reduced word. -/
theorem bs_hnn_normal {G : Type*} [Group G] {A B : Subgroup G} (φ : A ≃* B)
    (x : HNNExtension G A B φ) :
    ∃ w : HNNExtension.NormalWord.ReducedWord G A B, x = w.prod φ := by
  classical
  obtain ⟨d⟩ := HNNExtension.NormalWord.TransversalPair.nonempty G A B
  let wd : HNNExtension.NormalWord d := x • HNNExtension.NormalWord.empty
  refine ⟨wd.toReducedWord, ?_⟩
  have : wd.prod φ = x := by
    simp [wd, HNNExtension.NormalWord.prod_smul, HNNExtension.NormalWord.prod_empty]
  rw [← this]

#print axioms bs_hnn_normal

/-- In a forest, no path of length two or more joins two ends of one edge. -/
theorem bs_short_path {X : SimpleGraph V} (hX : X.IsAcyclic) {v w : V} (hvw : X.Adj v w)
    (a b : V) (ha : a = v ∨ a = w) (hb : b = v ∨ b = w) (p : X.Walk a b) (hp : p.IsPath)
    (hl : 2 ≤ p.length) : False := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · have := bs_path_length_self p hp; omega
  · have := bs_path_length_adj hX p hp hvw; omega
  · have := bs_path_length_adj hX p hp hvw.symm; omega
  · have := bs_path_length_self p hp; omega

#print axioms bs_short_path

/-- The amalgam theorem, for any choice of the inclusion maps of the edge group. -/
theorem bs_amalgam_main
    (X : SimpleGraph V) (hX : X.IsTree)
    (hadj : ∀ (g : G) (a b : V), X.Adj a b → X.Adj (g • a) (g • b))
    (v w : V) (hvw : X.Adj v w)
    (hedge : ∀ a b : V, X.Adj a b →
      ∃ g : G, (g • v = a ∧ g • w = b) ∨ (g • v = b ∧ g • w = a))
    (horb : ∀ g : G, g • v ≠ w)
    (φ : ∀ i : Bool, ↥(stabilizer G v ⊓ stabilizer G w) →*
      ↥(cond i (stabilizer G v) (stabilizer G w)))
    (hf : ∀ i, (cond i (stabilizer G v) (stabilizer G w)).subtype.comp (φ i) =
      (stabilizer G v ⊓ stabilizer G w).subtype) :
    Function.Bijective
      (Monoid.PushoutI.lift (φ := φ)
        (fun i => (cond i (stabilizer G v) (stabilizer G w)).subtype)
        (stabilizer G v ⊓ stabilizer G w).subtype hf) := by
  classical
  have hX' := hX.isAcyclic
  have hφ : ∀ i x, (cond i (stabilizer G v) (stabilizer G w)).subtype (φ i x) = (x : G) :=
    fun i x => DFunLike.congr_fun (hf i) x
  refine ⟨?_, ?_⟩
  · rw [injective_iff_map_eq_one]
    intro x hx
    obtain ⟨h, wd, hred, rfl⟩ := bs_pushout_normal (fun i a b hab => Subtype.ext (by
      have := congrArg (cond i (stabilizer G v) (stabilizer G w)).subtype hab
      rwa [hφ, hφ] at this)) x
    rw [map_mul, Monoid.PushoutI.lift_base, bs_lift_ofCoprodI] at hx
    have hyh := eq_inv_of_mul_eq_one_right hx
    set y := (wd.toList.map fun l =>
      ((cond l.1 (stabilizer G v) (stabilizer G w)).subtype l.2)).prod with hy
    have hyv : y • v = v := by
      rw [hyh]; exact (mem_stabilizer_iff.mp (inv_mem h.2.1))
    have hyw : y • w = w := by
      rw [hyh]; exact (mem_stabilizer_iff.mp (inv_mem h.2.2))
    by_cases hnil : wd.toList = []
    · have hw : wd = Monoid.CoprodI.Word.empty := by
        ext1; exact hnil
      subst hw
      have : y = 1 := by simp [hy, Monoid.CoprodI.Word.empty]
      rw [this, mul_one] at hx
      have h1 : h = 1 := Subtype.ext hx
      simp [h1, Monoid.CoprodI.Word.prod_empty]
    · exfalso
      obtain ⟨l, rest, hl⟩ := List.exists_cons_of_ne_nil hnil
      let L : List (Bool × G) := wd.toList.map
        (fun l => (l.1, (cond l.1 (stabilizer G v) (stabilizer G w)).subtype l.2))
      have hLy : (L.map Prod.snd).prod = y := by
        simp [L, hy, List.map_map, Function.comp_def]
      have hcond : ∀ x ∈ L, x.2 • cond x.1 v w = cond x.1 v w ∧
          x.2 • cond (!x.1) v w ≠ cond (!x.1) v w := by
        intro x hxL
        simp only [L, List.mem_map] at hxL
        obtain ⟨⟨i, g⟩, hgl, rfl⟩ := hxL
        have hr := hred ⟨i, g⟩ hgl
        cases i
        · refine ⟨mem_stabilizer_iff.mp g.2, fun heq => hr ⟨⟨(g : G), heq, g.2⟩, Subtype.ext (hφ _ _)⟩⟩
        · refine ⟨mem_stabilizer_iff.mp g.2, fun heq => hr ⟨⟨(g : G), g.2, heq⟩, Subtype.ext (hφ _ _)⟩⟩
      have hchain : L.IsChain (fun a b => a.1 ≠ b.1) := by
        simp only [L, List.isChain_map]
        exact wd.chain_ne
      obtain ⟨b, p, hp, hlen, hb, hs⟩ :=
        bs_amalg_walk hX' hadj v w hvw L l.1 hcond hchain (by simp [L, hl])
      rw [hLy, hyv, hyw] at hb
      have hLne : L.head? = some (l.1, (cond l.1 (stabilizer G v) (stabilizer G w)).subtype l.2) := by
        simp [L, hl]
      have hsnd := hs _ (by rw [hLne]; rfl)
      have hc1 := hcond _ (List.mem_of_mem_head? hLne)
      have hP : X.Adj (cond (!l.1) v w) (cond l.1 v w) := by
        cases l.1
        · exact hvw
        · exact hvw.symm
      have hq := bs_cons_isPath hX' p hp hP (by rw [hsnd]; exact hc1.2)
      have hlen2 : (SimpleGraph.Walk.cons hP p).length = L.length + 1 := by simp [hlen]
      have hLlen : 1 ≤ L.length := by simp [L, hl]
      refine bs_short_path hX' hvw _ _ ?_ hb _ hq (by omega)
      cases l.1 <;> simp
  · have hGv : ∀ x ∈ stabilizer G v,
        x ∈ (Monoid.PushoutI.lift (φ := φ)
          (fun i => (cond i (stabilizer G v) (stabilizer G w)).subtype)
          (stabilizer G v ⊓ stabilizer G w).subtype hf).range :=
      fun x hx => ⟨Monoid.PushoutI.of (φ := φ) true ⟨x, hx⟩, by rw [Monoid.PushoutI.lift_of]; rfl⟩
    have hGw : ∀ x ∈ stabilizer G w,
        x ∈ (Monoid.PushoutI.lift (φ := φ)
          (fun i => (cond i (stabilizer G v) (stabilizer G w)).subtype)
          (stabilizer G v ⊓ stabilizer G w).subtype hf).range :=
      fun x hx => ⟨Monoid.PushoutI.of (φ := φ) false ⟨x, hx⟩, by rw [Monoid.PushoutI.lift_of]; rfl⟩
    set R := (Monoid.PushoutI.lift (φ := φ)
          (fun i => (cond i (stabilizer G v) (stabilizer G w)).subtype)
          (stabilizer G v ⊓ stabilizer G w).subtype hf).range with hRdef
    have hcl : ∀ a b, X.Adj a b → a ∈ {a : V | ∃ h ∈ R, a = h • v ∨ a = h • w} →
        b ∈ {a : V | ∃ h ∈ R, a = h • v ∨ a = h • w} := by
      rintro a b hab ⟨h, hR, ha⟩
      have hab' := hadj h⁻¹ a b hab
      rcases ha with rfl | rfl
      · rw [inv_smul_smul] at hab'
        obtain ⟨g, hg⟩ := hedge _ _ hab'
        rcases hg with ⟨hg1, hg2⟩ | ⟨hg1, hg2⟩
        · exact ⟨h * g, mul_mem hR (hGv g hg1), Or.inr (by rw [mul_smul, hg2, smul_inv_smul])⟩
        · exact absurd (by rw [← hg2, inv_smul_smul]) (horb g⁻¹)
      · rw [inv_smul_smul] at hab'
        obtain ⟨g, hg⟩ := hedge _ _ hab'
        rcases hg with ⟨hg1, hg2⟩ | ⟨hg1, hg2⟩
        · exact absurd hg1 (horb g)
        · exact ⟨h * g, mul_mem hR (hGw g hg2), Or.inl (by rw [mul_smul, hg1, smul_inv_smul])⟩
    intro g
    obtain ⟨h, hR, hh⟩ := bs_connected_closed hX.connected _ hcl v ⟨1, one_mem _, Or.inl (one_smul _ _).symm⟩ (g • v)
    rcases hh with hh | hh
    · have hm : h⁻¹ * g ∈ stabilizer G v := by
        rw [mem_stabilizer_iff, mul_smul, hh, inv_smul_smul]
      have : g ∈ R := by
        have := mul_mem hR (hGv _ hm)
        rwa [mul_inv_cancel_left] at this
      exact this
    · exact absurd (by rw [mul_smul, hh, inv_smul_smul]) (horb (h⁻¹ * g))

#print axioms bs_amalgam_main

/-- The HNN theorem, for any proof that the stable letter conjugates as required. -/
theorem bs_hnn_main
    (X : SimpleGraph V) (hX : X.IsTree)
    (hadj : ∀ (g : G) (a b : V), X.Adj a b → X.Adj (g • a) (g • b))
    (hinv : ∀ (g : G) (a b : V), X.Adj a b → ¬ (g • a = b ∧ g • b = a))
    (v w : V) (hvw : X.Adj v w)
    (hedge : ∀ a b : V, X.Adj a b →
      ∃ g : G, (g • v = a ∧ g • w = b) ∨ (g • v = b ∧ g • w = a))
    (t : G) (ht : t • v = w)
    (φ : ↥(((stabilizer G v ⊓ stabilizer G w).map (MulAut.conj t⁻¹).toMonoidHom).subgroupOf
            (stabilizer G v)) ≃*
         ↥((stabilizer G v ⊓ stabilizer G w).subgroupOf (stabilizer G v)))
    (hl : ∀ a : ↥(((stabilizer G v ⊓ stabilizer G w).map
        (MulAut.conj t⁻¹).toMonoidHom).subgroupOf (stabilizer G v)),
      t * (stabilizer G v).subtype (a : stabilizer G v) =
      (stabilizer G v).subtype (φ a : stabilizer G v) * t) :
    Function.Bijective (HNNExtension.lift (φ := φ) (stabilizer G v).subtype t hl) := by
  classical
  have hX' := hX.isAcyclic
  refine ⟨?_, ?_⟩
  · rw [injective_iff_map_eq_one]
    intro x hx
    obtain ⟨wr, rfl⟩ := bs_hnn_normal φ x
    simp only [HNNExtension.NormalWord.ReducedWord.prod, map_mul, map_list_prod, List.map_map,
      Function.comp_def, map_zpow, HNNExtension.lift_t, HNNExtension.lift_of,
      Subgroup.coe_subtype] at hx
    let L : List (ℤˣ × G) := wr.toList.map (fun x => (x.1, (x.2 : G)))
    have hLy : (L.map (fun x => t ^ (x.1 : ℤ) * x.2)).prod =
        (wr.toList.map (fun x => t ^ (x.1 : ℤ) * (x.2 : G))).prod := by
      simp [L, List.map_map, Function.comp_def]
    have hcond : ∀ x ∈ L, x.2 • v = v := by
      intro x hx
      simp only [L, List.mem_map] at hx
      obtain ⟨y, _, rfl⟩ := hx
      exact mem_stabilizer_iff.mp y.2.2
    have hchain : L.IsChain (fun a b => (t ^ (a.1 : ℤ) * a.2 * t ^ (b.1 : ℤ)) • v ≠ v) := by
      simp only [L, List.isChain_map]
      refine wr.chain.imp ?_
      intro a b hab hc
      have ha2 : (a.2 : G) • v = v := mem_stabilizer_iff.mp a.2.2
      rcases Int.units_eq_one_or a.1 with h1 | h1 <;>
        rcases Int.units_eq_one_or b.1 with h2 | h2 <;>
        rw [h1, h2] at hc <;> simp only [Units.val_one, Units.val_neg, zpow_one, zpow_neg] at hc
      · apply hinv (t * a.2) v w hvw
        refine ⟨by rw [mul_smul, ha2, ht], ?_⟩
        rw [← ht, ← mul_smul]; exact hc
      · refine absurd (h1.symm.trans ((hab ?_).trans h2)) (by decide)
        rw [h1, HNNExtension.toSubgroup_one, Subgroup.mem_subgroupOf, Subgroup.mem_map]
        refine ⟨t * a.2 * t⁻¹, ⟨mem_stabilizer_iff.mpr hc, mem_stabilizer_iff.mpr ?_⟩, ?_⟩
        · rw [← ht, ← mul_smul, mul_assoc, mul_assoc, inv_mul_cancel, mul_one, mul_smul, ha2]
        · simp [mul_assoc]
      · refine absurd (h1.symm.trans ((hab ?_).trans h2)) (by decide)
        rw [h1, HNNExtension.toSubgroup_neg_one, Subgroup.mem_subgroupOf]
        refine ⟨a.2.2, mem_stabilizer_iff.mpr ?_⟩
        rw [← ht, ← mul_smul]
        have := congrArg (t • ·) hc
        simpa [mul_smul] using this
      · apply hinv (t * (a.2 : G)⁻¹) v w hvw
        refine ⟨by rw [mul_smul, inv_smul_eq_iff.mpr ha2.symm, ht], ?_⟩
        rw [← ht, ← mul_smul]
        have e : t * (a.2 : G)⁻¹ * t = (t⁻¹ * a.2 * t⁻¹)⁻¹ := by group
        rw [e, inv_smul_eq_iff]
        exact hc.symm
    obtain ⟨p, hp, hlen, -⟩ := bs_hnn_walk hX' hadj v t (by rw [ht]; exact hvw) L hcond hchain
    have hyv : (L.map (fun x => t ^ (x.1 : ℤ) * x.2)).prod • v = v := by
      rw [hLy, eq_inv_of_mul_eq_one_right hx]
      exact inv_smul_eq_iff.mpr (mem_stabilizer_iff.mp wr.head.2).symm
    have h0 := bs_path_length_self (p.copy rfl hyv) (by rwa [SimpleGraph.Walk.isPath_copy])
    rw [SimpleGraph.Walk.length_copy, hlen] at h0
    have hnil : wr.toList = [] := by simpa [L] using h0
    rw [hnil] at hx
    simp only [List.map_nil, List.prod_nil, mul_one] at hx
    have : wr.head = 1 := Subtype.ext hx
    simp only [HNNExtension.NormalWord.ReducedWord.prod, hnil, this, List.map_nil, map_one,
      one_mul]
    exact List.prod_nil
  · have hGv : ∀ x ∈ stabilizer G v,
        x ∈ (HNNExtension.lift (φ := φ) (stabilizer G v).subtype t hl).range :=
      fun x hx => ⟨HNNExtension.of ⟨x, hx⟩, by rw [HNNExtension.lift_of]; rfl⟩
    have htR : t ∈ (HNNExtension.lift (φ := φ) (stabilizer G v).subtype t hl).range :=
      ⟨HNNExtension.t, HNNExtension.lift_t _ _ _⟩
    set R := (HNNExtension.lift (φ := φ) (stabilizer G v).subtype t hl).range with hRdef
    have hcl : ∀ a b, X.Adj a b → a ∈ {a : V | ∃ h ∈ R, a = h • v} →
        b ∈ {a : V | ∃ h ∈ R, a = h • v} := by
      rintro a b hab ⟨h, hR, rfl⟩
      have hab' := hadj h⁻¹ _ b hab
      rw [inv_smul_smul] at hab'
      obtain ⟨g, hg⟩ := hedge _ _ hab'
      rcases hg with ⟨hg1, hg2⟩ | ⟨hg1, hg2⟩
      · refine ⟨h * g * t, mul_mem (mul_mem hR (hGv g hg1)) htR, ?_⟩
        rw [mul_smul, mul_smul, ht, hg2, smul_inv_smul]
      · have hgt : g * t ∈ stabilizer G v := by
          rw [mem_stabilizer_iff, mul_smul, ht, hg2]
        have hgR : g ∈ R := by
          have := mul_mem (hGv _ hgt) (inv_mem htR)
          rwa [mul_inv_cancel_right] at this
        exact ⟨h * g, mul_mem hR hgR, by rw [mul_smul, hg1, smul_inv_smul]⟩
    intro g
    obtain ⟨h, hR, hh⟩ := bs_connected_closed hX.connected _ hcl v ⟨1, one_mem _, (one_smul _ _).symm⟩ (g • v)
    have hm : h⁻¹ * g ∈ stabilizer G v := by
      rw [mem_stabilizer_iff, mul_smul, hh, inv_smul_smul]
    have : g ∈ R := by
      have := mul_mem hR (hGv _ hm)
      rwa [mul_inv_cancel_left] at this
    exact this

#print axioms bs_hnn_main

/-- The binary quadratic form `p x² + b x y + r y²`. -/
def bqf (p b r : ℤ) (v : ℤ × ℤ) : ℤ := p * v.1 ^ 2 + b * v.1 * v.2 + r * v.2 ^ 2

/-- A matrix of `SL(2, ℤ)` acting on integer column vectors. -/
def slAct (g : SL(2, ℤ)) (v : ℤ × ℤ) : ℤ × ℤ :=
  ((g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * v.1 + (g : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * v.2,
   (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 * v.1 + (g : Matrix (Fin 2) (Fin 2) ℤ) 1 1 * v.2)

theorem slAct_mul (g h : SL(2, ℤ)) (v : ℤ × ℤ) : slAct (g * h) v = slAct g (slAct h v) := by
  simp only [slAct, Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
  ext <;> simp <;> ring

#print axioms slAct_mul

theorem slAct_one (v : ℤ × ℤ) : slAct 1 v = v := by
  simp [slAct]

#print axioms slAct_one

theorem slAct_ne_zero (g : SL(2, ℤ)) (v : ℤ × ℤ) (hv : v ≠ 0) : slAct g v ≠ 0 := by
  intro h
  apply hv
  have := congrArg (slAct g⁻¹) h
  rwa [← slAct_mul, inv_mul_cancel, slAct_one, show slAct g⁻¹ 0 = 0 by simp [slAct]] at this

#print axioms slAct_ne_zero

/-- A small value of a reduced form forces small arguments. -/
theorem bqf_small (p b r x y : ℤ) (hp : 0 < p) (hb : |b| ≤ p) (hpr : p ≤ r)
    (h : bqf p b r (x, y) ≤ p) : |x| ≤ 1 ∧ |y| ≤ 1 := by
  simp only [bqf] at h
  have h1 : -(p * (|x| * |y|)) ≤ b * x * y := by
    have := neg_abs_le (b * x * y)
    rw [abs_mul, abs_mul] at this
    have : |b| * |x| * |y| ≤ p * (|x| * |y|) := by
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_right hb (by positivity)
    linarith
  have hx2 : x ^ 2 = |x| ^ 2 := (sq_abs x).symm
  have hy2 : y ^ 2 = |y| ^ 2 := (sq_abs y).symm
  have hy2' : p * y ^ 2 ≤ r * y ^ 2 := mul_le_mul_of_nonneg_right hpr (sq_nonneg y)
  have key : p * (|x| ^ 2 - |x| * |y| + |y| ^ 2) ≤ p * 1 := by nlinarith
  have key' : |x| ^ 2 - |x| * |y| + |y| ^ 2 ≤ 1 := le_of_mul_le_mul_left key hp
  have ha := abs_nonneg x
  have hb' := abs_nonneg y
  generalize |x| = X at *
  generalize |y| = Y at *
  constructor
  · by_contra hc
    have hc' : 2 ≤ X := by omega
    nlinarith [sq_nonneg (2 * Y - X), mul_le_mul hc' hc' (by norm_num) ha]
  · by_contra hc
    have hc' : 2 ≤ Y := by omega
    nlinarith [sq_nonneg (2 * X - Y), mul_le_mul hc' hc' (by norm_num) hb']

#print axioms bqf_small

/-- The entries `[[a, b], [c, d]]` form a power of `U = [[0, -1], [1, 1]]`. -/
def inU (a b c d : ℤ) : Prop :=
  (a = 1 ∧ b = 0 ∧ c = 0 ∧ d = 1) ∨ (a = 0 ∧ b = -1 ∧ c = 1 ∧ d = 1) ∨
  (a = -1 ∧ b = -1 ∧ c = 1 ∧ d = 0) ∨ (a = -1 ∧ b = 0 ∧ c = 0 ∧ d = -1) ∨
  (a = 0 ∧ b = 1 ∧ c = -1 ∧ d = -1) ∨ (a = 1 ∧ b = 1 ∧ c = -1 ∧ d = 0)

/-- The entries `[[a, b], [c, d]]` form a power of `S = [[0, -1], [1, 0]]`. -/
def inS (a b c d : ℤ) : Prop :=
  (a = 1 ∧ b = 0 ∧ c = 0 ∧ d = 1) ∨ (a = 0 ∧ b = -1 ∧ c = 1 ∧ d = 0) ∨
  (a = -1 ∧ b = 0 ∧ c = 0 ∧ d = -1) ∨ (a = 0 ∧ b = 1 ∧ c = -1 ∧ d = 0)

/-- The integer matrices of determinant one keeping a reduced positive form. -/
theorem bqf_stab (p b r α β γ δ : ℤ) (hp : 0 < p) (hb : |b| ≤ p) (hpr : p ≤ r)
    (hdet : α * δ - β * γ = 1)
    (h10 : bqf p b r (α, γ) = p) (h01 : bqf p b r (β, δ) = r)
    (h11 : bqf p b r (α + β, γ + δ) = p + b + r) (hinv : bqf p b r (δ, -γ) = p) :
    (b = p ∧ p = r → inU α β γ δ) ∧ (b = -p ∧ p = r → inU δ (-γ) (-β) α) ∧
      (¬ (b = p ∧ p = r) → ¬ (b = -p ∧ p = r) → inS α β γ δ) := by
  obtain ⟨hα, hγ⟩ := bqf_small p b r α γ hp hb hpr h10.le
  obtain ⟨hδ, -⟩ := bqf_small p b r δ (-γ) hp hb hpr hinv.le
  rw [abs_le] at hα hγ hδ
  have hβ : -1 ≤ β ∧ β ≤ 1 := by
    have hδ' : δ = -1 ∨ δ = 0 ∨ δ = 1 := by omega
    rcases hδ' with hd | hd | hd
    · subst hd
      simp only [bqf] at h01
      have : β * (p * β - b) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h
      · omega
      · have : |p * β| = |b| := by rw [show p * β = b by linarith]
        rw [abs_mul, abs_of_pos hp] at this
        have : p * |β| ≤ p * 1 := by linarith
        have := le_of_mul_le_mul_left this hp
        rw [abs_le] at this; exact this
    · subst hd
      have : β * γ = -1 := by linarith
      rcases (show γ = -1 ∨ γ = 0 ∨ γ = 1 by omega) with hg | hg | hg <;> subst hg <;> omega
    · subst hd
      simp only [bqf] at h01
      have : β * (p * β + b) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h
      · omega
      · have : |p * β| = |b| := by rw [show p * β = -b by linarith, abs_neg]
        rw [abs_mul, abs_of_pos hp] at this
        have : p * |β| ≤ p * 1 := by linarith
        have := le_of_mul_le_mul_left this hp
        rw [abs_le] at this; exact this
  obtain ⟨hα1, hα2⟩ := hα
  obtain ⟨hβ1, hβ2⟩ := hβ
  obtain ⟨hγ1, hγ2⟩ := hγ
  obtain ⟨hδ1, hδ2⟩ := hδ
  have hb' := abs_le.1 hb
  simp only [bqf, inU, inS] at *
  interval_cases α <;> interval_cases β <;> interval_cases γ <;> interval_cases δ <;> omega

#print axioms bqf_stab

/-- Lagrange reduction: every positive definite binary form is equivalent under `SL(2, ℤ)` to a
reduced one, `|b| ≤ p ≤ r`. -/
theorem bqf_reduce : ∀ (n : ℕ) (p b r : ℤ), p.toNat ≤ n →
    (∀ v : ℤ × ℤ, v ≠ 0 → 0 < bqf p b r v) →
    ∃ g : SL(2, ℤ), ∃ p' b' r' : ℤ, 0 < p' ∧ |b'| ≤ p' ∧ p' ≤ r' ∧
      ∀ v, bqf p b r (slAct g v) = bqf p' b' r' v := by
  intro n
  induction n with
  | zero =>
    intro p b r hn hpos
    have := hpos (1, 0) (by simp)
    simp [bqf] at this
    omega
  | succ n ih =>
    intro p b r hn hpos
    have hp : 0 < p := by simpa [bqf] using hpos (1, 0) (by simp)
    set q := (b + p) / (2 * p) with hq
    have hm := Int.emod_add_mul_ediv (b + p) (2 * p)
    have hm1 := Int.emod_nonneg (b + p) (show 2 * p ≠ 0 by omega)
    have hm2 := Int.emod_lt_of_pos (b + p) (show 0 < 2 * p by omega)
    set b1 := b - 2 * p * q with hb1
    set r1 := p * q ^ 2 - b * q + r with hr1
    have hb1' : -p ≤ b1 ∧ b1 < p := by
      constructor <;> linarith
    let g1 : SL(2, ℤ) := ⟨!![1, -q; 0, 1], by simp [Matrix.det_fin_two]⟩
    have hg1 : ∀ v, bqf p b r (slAct g1 v) = bqf p b1 r1 v := by
      intro v
      simp only [bqf, slAct, g1, hb1, hr1]
      simp
      ring
    by_cases hpr : p ≤ r1
    · exact ⟨g1, p, b1, r1, hp, abs_le.2 ⟨hb1'.1, hb1'.2.le⟩, hpr, hg1⟩
    · rw [not_le] at hpr
      have hpos1 : ∀ v : ℤ × ℤ, v ≠ 0 → 0 < bqf r1 (-b1) p v := by
        intro v hv
        have : bqf r1 (-b1) p v = bqf p b r (slAct (g1 * ModularGroup.S) v) := by
          rw [slAct_mul, hg1]
          simp [bqf, slAct, ModularGroup.coe_S]
          ring
        rw [this]
        exact hpos _ (slAct_ne_zero _ _ hv)
      have hr1pos : 0 < r1 := by simpa [bqf] using hpos1 (1, 0) (by simp)
      obtain ⟨g2, p', b', r', h1, h2, h3, h4⟩ := ih r1 (-b1) p (by omega) hpos1
      refine ⟨g1 * ModularGroup.S * g2, p', b', r', h1, h2, h3, ?_⟩
      intro v
      rw [slAct_mul, slAct_mul, hg1, ← h4]
      simp [bqf, slAct, ModularGroup.coe_S]
      ring

#print axioms bqf_reduce

/-- Entries that form a power of `U` give a member of `⟨U⟩`. -/
theorem slU_mem (k : SL(2, ℤ))
    (h : inU ((k : Matrix (Fin 2) (Fin 2) ℤ) 0 0) ((k : Matrix (Fin 2) (Fin 2) ℤ) 0 1)
      ((k : Matrix (Fin 2) (Fin 2) ℤ) 1 0) ((k : Matrix (Fin 2) (Fin 2) ℤ) 1 1)) :
    k ∈ Subgroup.zpowers (ModularGroup.S * ModularGroup.T) := by
  rw [Subgroup.mem_zpowers_iff]
  rcases h with ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩ |
    ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
  · refine ⟨0, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide
  · refine ⟨1, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide
  · refine ⟨2, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide
  · refine ⟨3, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide
  · refine ⟨4, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide
  · refine ⟨5, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide

#print axioms slU_mem

/-- Entries that form a power of `S` give a member of `⟨S⟩`. -/
theorem slS_mem (k : SL(2, ℤ))
    (h : inS ((k : Matrix (Fin 2) (Fin 2) ℤ) 0 0) ((k : Matrix (Fin 2) (Fin 2) ℤ) 0 1)
      ((k : Matrix (Fin 2) (Fin 2) ℤ) 1 0) ((k : Matrix (Fin 2) (Fin 2) ℤ) 1 1)) :
    k ∈ Subgroup.zpowers ModularGroup.S := by
  rw [Subgroup.mem_zpowers_iff]
  rcases h with ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
  · refine ⟨0, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide
  · refine ⟨1, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide
  · refine ⟨2, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide
  · refine ⟨3, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> decide

#print axioms slS_mem

/-- Conjugating by `S` moves the entries of `[[a, b], [c, d]]` to `[[d, -c], [-b, a]]`. -/
theorem conjS_entries (k : SL(2, ℤ)) :
    ((ModularGroup.S * k * ModularGroup.S⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![(k : Matrix (Fin 2) (Fin 2) ℤ) 1 1, -(k : Matrix (Fin 2) (Fin 2) ℤ) 1 0;
         -(k : Matrix (Fin 2) (Fin 2) ℤ) 0 1, (k : Matrix (Fin 2) (Fin 2) ℤ) 0 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [ModularGroup.coe_S, Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two, Matrix.vecMul, dotProduct]

#print axioms conjS_entries

/-- **Fundamental theorem of Bass-Serre theory, one edge, two vertex orbits.**
Let `G` act on a tree `X` keeping which pairs of vertices are joined, with no inversions
(no member swaps the two ends of an edge). Let `e` be an edge with ends `v` and `w` such that
every edge of `X` is `g • e` for some `g`, and `v`, `w` lie in different orbits. Then the natural
map from the amalgam `G_v *_{G_e} G_w` (the two vertex stabilisers glued along the edge
stabiliser `G_e = G_v ∩ G_w`) to `G` is an isomorphism. -/
theorem one_edge_orbit_two_vertex_orbits_is_amalgam
    (X : SimpleGraph V) (hX : X.IsTree)
    (hadj : ∀ (g : G) (a b : V), X.Adj a b → X.Adj (g • a) (g • b))
    (hinv : ∀ (g : G) (a b : V), X.Adj a b → ¬ (g • a = b ∧ g • b = a))
    (v w : V) (hvw : X.Adj v w)
    (hedge : ∀ a b : V, X.Adj a b →
      ∃ g : G, (g • v = a ∧ g • w = b) ∨ (g • v = b ∧ g • w = a))
    (horb : ∀ g : G, g • v ≠ w) :
    Function.Bijective
      (Monoid.PushoutI.lift
        (G := fun i : Bool => ↥(cond i (stabilizer G v) (stabilizer G w)))
        (φ := fun i => Subgroup.inclusion
          (show stabilizer G v ⊓ stabilizer G w ≤ cond i (stabilizer G v) (stabilizer G w) by
            cases i
            · exact inf_le_right
            · exact inf_le_left))
        (fun i => (cond i (stabilizer G v) (stabilizer G w)).subtype)
        (stabilizer G v ⊓ stabilizer G w).subtype
        (fun i => rfl)) := by
  exact bs_amalgam_main X hX hadj v w hvw hedge horb _ _

/-- **Fundamental theorem of Bass-Serre theory, one edge, one vertex orbit.**
Let `G` act on a tree `X` keeping which pairs are joined, with no inversions, and let `e` be an
edge with ends `v` and `w = t • v` such that every edge is `g • e` for some `g`. With
`G_e = G_v ∩ G_w`, the match `φ(h) = t h t⁻¹` carries `t⁻¹ G_e t` onto `G_e`, both inside `G_v`.
Then the natural map from the HNN extension `G_v *_φ` with stable letter `t` to `G` is an
isomorphism. -/
theorem one_edge_orbit_one_vertex_orbit_is_hnn_extension
    (X : SimpleGraph V) (hX : X.IsTree)
    (hadj : ∀ (g : G) (a b : V), X.Adj a b → X.Adj (g • a) (g • b))
    (hinv : ∀ (g : G) (a b : V), X.Adj a b → ¬ (g • a = b ∧ g • b = a))
    (v w : V) (hvw : X.Adj v w)
    (hedge : ∀ a b : V, X.Adj a b →
      ∃ g : G, (g • v = a ∧ g • w = b) ∨ (g • v = b ∧ g • w = a))
    (t : G) (ht : t • v = w)
    (φ : ↥(((stabilizer G v ⊓ stabilizer G w).map (MulAut.conj t⁻¹).toMonoidHom).subgroupOf
            (stabilizer G v)) ≃*
         ↥((stabilizer G v ⊓ stabilizer G w).subgroupOf (stabilizer G v)))
    (hφ : ∀ a, (((φ a : stabilizer G v) : G)) = t * ((a : stabilizer G v) : G) * t⁻¹) :
    Function.Bijective
      (HNNExtension.lift (φ := φ) (stabilizer G v).subtype t
        (fun a => by simp only [Subgroup.coe_subtype, hφ, inv_mul_cancel_right])) := by
  exact bs_hnn_main X hX hadj hinv v w hvw hedge t ht φ _

/-- **Finite subgroups of SL(2, Z).** Every finite subgroup of `SL(2, ℤ)` is conjugate into
`⟨S⟩ ≅ ℤ/4` or into `⟨U⟩ ≅ ℤ/6`, where `S = [[0, -1], [1, 0]]`, `T = [[1, 1], [0, 1]]` and
`U = S T = [[0, -1], [1, 1]]`. -/
theorem finite_subgroup_SL2Z_conjugate_into_Z4_or_Z6
    (F : Subgroup SL(2, ℤ)) [Finite F] :
    ∃ g : SL(2, ℤ),
      (∀ x ∈ F, g * x * g⁻¹ ∈ Subgroup.zpowers ModularGroup.S) ∨
      (∀ x ∈ F, g * x * g⁻¹ ∈ Subgroup.zpowers (ModularGroup.S * ModularGroup.T)) := by
  classical
  have := Fintype.ofFinite F
  -- the averaged form `Q(v) = Σ_{h ∈ F} |h v|²`
  have hQ : ∃ p b r : ℤ, ∀ v, bqf p b r v =
      ∑ h : F, ((slAct h v).1 ^ 2 + (slAct h v).2 ^ 2) := by
    refine ⟨∑ h : F, (((h : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 0 0 ^ 2 +
        ((h : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 1 0 ^ 2),
      ∑ h : F, (2 * (((h : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 0 0 *
        ((h : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 0 1 +
        ((h : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 1 0 *
        ((h : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 1 1)),
      ∑ h : F, (((h : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 0 1 ^ 2 +
        ((h : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 1 1 ^ 2), ?_⟩
    intro v
    simp only [bqf, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun h _ => ?_)
    simp only [slAct]
    ring
  obtain ⟨p, b, r, hQ⟩ := hQ
  have hpos : ∀ v : ℤ × ℤ, v ≠ 0 → 0 < bqf p b r v := by
    intro v hv
    rw [hQ]
    have h1 : (slAct ((1 : F) : SL(2, ℤ)) v).1 ^ 2 + (slAct ((1 : F) : SL(2, ℤ)) v).2 ^ 2 ≤
        ∑ h : F, ((slAct h v).1 ^ 2 + (slAct h v).2 ^ 2) :=
      Finset.single_le_sum (f := fun h : F => (slAct h v).1 ^ 2 + (slAct h v).2 ^ 2)
        (fun h _ => by positivity) (Finset.mem_univ _)
    have h2 : 0 < (slAct ((1 : F) : SL(2, ℤ)) v).1 ^ 2 + (slAct ((1 : F) : SL(2, ℤ)) v).2 ^ 2 := by
      rw [OneMemClass.coe_one, slAct_one]
      rcases v with ⟨x, y⟩
      by_contra hc
      apply hv
      have hx : x = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
      have hy : y = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
      simp [hx, hy]
    omega
  have hinvar : ∀ f ∈ F, ∀ v, bqf p b r (slAct f v) = bqf p b r v := by
    intro f hf v
    rw [hQ, hQ]
    simp only [← slAct_mul]
    exact Fintype.sum_equiv (Equiv.mulRight (⟨f, hf⟩ : F)) _ _ (fun h => rfl)
  obtain ⟨g, p', b', r', hp', hb', hpr', hg⟩ := bqf_reduce p.toNat p b r le_rfl hpos
  have hk : ∀ x ∈ F, ∀ v, bqf p' b' r' (slAct (g⁻¹ * x * g) v) = bqf p' b' r' v := by
    intro x hx v
    rw [← hg, ← hg, ← slAct_mul, show g * (g⁻¹ * x * g) = x * g by group,
      slAct_mul, hinvar x hx]
  have hst : ∀ x ∈ F, _ := fun x hx => by
    set k := g⁻¹ * x * g with hkdef
    have hdet : (k : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * (k : Matrix (Fin 2) (Fin 2) ℤ) 1 1 -
        (k : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * (k : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 1 := by
      have := k.2
      rw [Matrix.det_fin_two] at this
      exact this
    have e := hk x hx
    rw [← hkdef] at e
    refine bqf_stab p' b' r' _ _ _ _ hp' hb' hpr' hdet ?_ ?_ ?_ ?_
    · have := e (1, 0); simp only [slAct, bqf] at this ⊢; linear_combination this
    · have := e (0, 1); simp only [slAct, bqf] at this ⊢; linear_combination this
    · have := e (1, 1); simp only [slAct, bqf] at this ⊢; linear_combination this
    · have := e ((k : Matrix (Fin 2) (Fin 2) ℤ) 1 1, -(k : Matrix (Fin 2) (Fin 2) ℤ) 1 0)
      simp only [slAct] at this
      rw [← this]
      have h1 : (k : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * (k : Matrix (Fin 2) (Fin 2) ℤ) 1 1 +
          (k : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * -(k : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 1 := by
        linarith
      have h2 : (k : Matrix (Fin 2) (Fin 2) ℤ) 1 0 * (k : Matrix (Fin 2) (Fin 2) ℤ) 1 1 +
          (k : Matrix (Fin 2) (Fin 2) ℤ) 1 1 * -(k : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 0 := by
        ring
      rw [h1, h2]
      simp [bqf]
  by_cases h1 : b' = p' ∧ p' = r'
  · refine ⟨g⁻¹, Or.inr fun x hx => ?_⟩
    rw [inv_inv]
    exact slU_mem _ ((hst x hx).1 h1)
  by_cases h2 : b' = -p' ∧ p' = r'
  · refine ⟨ModularGroup.S * g⁻¹, Or.inr fun x hx => ?_⟩
    rw [show ModularGroup.S * g⁻¹ * x * (ModularGroup.S * g⁻¹)⁻¹ =
      ModularGroup.S * (g⁻¹ * x * g) * ModularGroup.S⁻¹ by group]
    apply slU_mem
    rw [conjS_entries]
    simpa using (hst x hx).2.1 h2
  · refine ⟨g⁻¹, Or.inl fun x hx => ?_⟩
    rw [inv_inv]
    exact slS_mem _ ((hst x hx).2.2 h1 h2)

open ModularGroup in
-- U = S T = [[0, -1], [1, 1]]
example : ((S * T : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![0, -1; 1, 1] := by decide

open ModularGroup in
-- U^3 = S^2 = -I, the edge group's non-identity member
example : (S * T) ^ 3 = (-1 : SL(2, ℤ)) ∧ S ^ 2 = (-1 : SL(2, ℤ)) := by decide

open ModularGroup in
-- U has order 6 and S has order 4: U^6 = S^4 = I
example : (S * T) ^ 6 = (1 : SL(2, ℤ)) ∧ S ^ 4 = (1 : SL(2, ℤ)) := by decide

-- the order-4 matrix g = [[1, -2], [1, -1]]: g^2 = -I, and T⁻¹ g T = S
example : (!![1, -2; 1, -1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, -2; 1, -1] = -1 := by decide
example : (!![1, -1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, -2; 1, -1] * !![1, 1; 0, 1] =
    !![0, -1; 1, 0] := by decide

-- the ball of radius 10 in the Farey tree: layer counts and edges = vertices - 1
example : 1 + 3 + 3 + 6 + 6 + 12 + 12 + 24 + 24 + 48 + 48 = 187 ∧ 187 - 1 = 186 := by decide

-- normal forms with up to 4 S's: 3 + 9 + 18 + 36 + 72 = 138, so 276 with signs
example : 3 + 9 + 18 + 36 + 72 = 138 ∧ 2 * 138 = 276 := by decide

-- Gamma(2): quotient graph with 5 vertices and 6 edges has rank 6 - 5 + 1 = 2
example : (6 : ℤ) - 5 + 1 = 2 := by norm_num

-- Euler characteristic: 6 x (1/2 + 1/3 - 1) = -1, so the rank is 1 - (-1) = 2
example : (6 : ℚ) * (1 / 2 + 1 / 3 - 1) = -1 ∧ (1 : ℚ) - (-1) = 2 := by norm_num

#print axioms one_edge_orbit_two_vertex_orbits_is_amalgam
#print axioms one_edge_orbit_one_vertex_orbit_is_hnn_extension
#print axioms finite_subgroup_SL2Z_conjugate_into_Z4_or_Z6
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'bs_cons_isPath' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_path_length_adj' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_path_length_self' depends on axioms: [propext, Quot.sound]
'bs_connected_closed' does not depend on any axioms
'bs_hnn_walk' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_amalg_walk' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_pushout_normal' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_lift_ofCoprodI' depends on axioms: [propext, Quot.sound]
'bs_hnn_normal' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_short_path' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_amalgam_main' depends on axioms: [propext, Classical.choice, Quot.sound]
'bs_hnn_main' depends on axioms: [propext, Classical.choice, Quot.sound]
'slAct_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'slAct_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'slAct_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'bqf_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'bqf_stab' depends on axioms: [propext, Classical.choice, Quot.sound]
'bqf_reduce' depends on axioms: [propext, Classical.choice, Quot.sound]
'slU_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'slS_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'conjS_entries' depends on axioms: [propext, Classical.choice, Quot.sound]
'one_edge_orbit_two_vertex_orbits_is_amalgam' depends on axioms: [propext, Classical.choice, Quot.sound]
'one_edge_orbit_one_vertex_orbit_is_hnn_extension' depends on axioms: [propext, Classical.choice, Quot.sound]
'finite_subgroup_SL2Z_conjugate_into_Z4_or_Z6' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: with the search radius `R` raised from 10 to 12, how many tree vertices? **379**, and still edges = vertices − 1.
> - Guess first: set `P = 3` for $`\Gamma(3)`$. Its image has index 12 in $`\mathrm{PSL}(2,\mathbb{Z})`$, so the quotient has 4 + 6 = **10 vertices and 12 edges, rank 3**, matching $`1 - 12 \times (-1/6) = 3`$ on the Euler line. Both roads move together, so all checks still pass.
> - Guess first: allow at most 3 $`S`$'s, `range(4)` in place of `range(5)`. There are **66** normal forms, and only **100 of 116** box matrices are reached: some matrices with entries up to 3 need four $`S`$'s, and the assert stops the run.

---

## The usual mistake

> [!warning]
> **"The vertex groups are $`\mathbb{Z}/4`$ and $`\mathbb{Z}/6`$, so $`\mathrm{SL}(2,\mathbb{Z})`$ is $`\mathbb{Z}/4 * \mathbb{Z}/6`$."** The edge group is part of the answer: $`S^2 = U^3 = -I`$, so $`S^2 U^{-3}`$ is 1 here but not in the free product. The right statement is $`\mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6`$; dividing by $`\pm I`$ first gives the free product $`\mathrm{PSL}(2,\mathbb{Z}) = \mathbb{Z}/2 * \mathbb{Z}/3`$.
>
> - **Skipping the white dots.** Then $`S`$ swaps $`t_0`$ and $`t_1`$, and an HNN reading would need a letter of infinite order, yet $`S^4 = I`$.
> - **"Conjugate into" read as "inside".** The box has 10 matrices of order 4, and only $`S`$ and $`-S`$ lie in $`\langle S \rangle`$. The rest, such as `[[1, -2], [1, -1]]` $`= T S T^{-1}`$, are moved copies.
> - **Counting $`S`$'s as distance.** Each $`S`$ moves $`t_0`$ 2 edges, through a white dot, not 1: $`T = -SU`$ has one $`S`$ and moves $`t_0`$ by 2.

---

## Where you meet it in real life

- **Modular forms.** The quotient of the upper half-plane by $`\mathrm{SL}(2,\mathbb{Z})`$ has two corner points, of angles $`\pi`$ and $`2\pi/3`$, fixed by $`S`$ and $`U`$. The genus formula for a congruence subgroup counts their images, starting from the finite subgroups found here.
- **Expander networks.** Lubotzky, Phillips and Sarnak built Ramanujan graphs, networks that mix nearly as well as possible, as quotients of the (p + 1)-regular tree by arithmetic groups.
- **Continued fractions.** A walk in the Farey tree toward a fraction turns left and right in runs, and the run lengths are the fraction's continued-fraction digits. The normal form of a matrix in $`S`$ and $`U`$ is such a walk written as a word.
- **Cutting 3-manifolds.** The JSJ decomposition cuts a 3-dimensional manifold along tori into simpler pieces, and its fundamental group (loops up to deformation) becomes a graph of groups with one vertex group per piece.

> **Say it back**
> A group acting on a tree without swapping the ends of any edge is built from its vertex and edge stabilisers. With one edge in the quotient, it is the two vertex stabilisers glued along the edge stabiliser, or, when the ends share an orbit, an HNN extension. The proof is that a walk in a tree that never turns back cannot close: stabilisers along paths generate the group, and alternating words never collapse. On the Farey tree, $`\mathrm{SL}(2,\mathbb{Z})`$ is $`\mathbb{Z}/4`$ and $`\mathbb{Z}/6`$ glued along $`\pm I`$. A finite group fixes a vertex of any tree it acts on, so every finite subgroup of $`\mathrm{SL}(2,\mathbb{Z})`$ is a conjugate of part of $`\mathbb{Z}/4`$ or $`\mathbb{Z}/6`$.

---

## What this builds on

- [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md): amalgams, their normal forms, and $`\mathrm{SL}(2,\mathbb{Z})`$ as one; this card gets the same answer from a tree.
- [HNN extensions](09-hnn-extensions-and-baumslag-solitar-groups.md): HNN extensions and the stable letter, the one-vertex case here.
- [CAT(0) spaces](02-cat0-spaces-and-the-bruhat-tits-fixed-point-theorem.md): a bounded orbit in a CAT(0) space has a fixed centre; a tree is the simplest CAT(0) space, which gives Step 5.
- [Nielsen-Schreier](../../17-Topology/04-Homotopy/10-nielsen-schreier-and-covers-of-graphs.md): subgroups of free groups are free, by covering graphs; Step 6 reaches it from free actions on trees.
- [Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md): the language of lifting behind the general theorem, where a graph of groups is unrolled into its tree.
- [Trees](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/01-trees.md): one route between any two vertices and edges = vertices − 1, the two facts the code tests.

## Where this goes next

- [Coxeter groups](11-coxeter-groups.md): the next card on the shelf; groups generated by reflections. Their two-generator infinite case $`\mathbb{Z}/2 * \mathbb{Z}/2`$ acts on a line, the simplest tree, once each edge is cut at its midpoint.
- [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md): $`\mathrm{SL}(2,\mathbb{Z})`$ on the hyperbolic plane itself, where the quotient has area $`\pi/3`$ and the Farey tree is a spine.
- [Kleinian and Schottky groups](14-kleinian-and-schottky-groups.md): free groups of Möbius maps built by ping-pong, the free-product case of Step 3.
- [Arithmetic groups](15-arithmetic-groups-and-congruence-subgroups.md): congruence subgroups such as $`\Gamma(2)`$, and $`\mathrm{SL}(2, \mathbb{Q}_p)`$, over the p-adic numbers $`\mathbb{Q}_p`$, acting on the (p + 1)-regular tree, where Ihara's theorem lives.

This card leaves open how to find a tree for a given group. Stallings' theorem on ends answers that for splittings over finite subgroups: a finitely generated group with more than one end has one.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Serre, Jean-Pierre. *Trees*. Springer, 1980. [doi:10.1007/978-3-642-61856-7](https://doi.org/10.1007/978-3-642-61856-7). Chapter I: amalgams and trees, the structure theorem for groups acting on trees without inversions, fixed points of finite groups, and $`\mathrm{SL}(2,\mathbb{Z})`$ as $`\mathbb{Z}/4 *_{\mathbb{Z}/2} \mathbb{Z}/6`$. Chapter II: $`\mathrm{SL}(2)`$ over a field with a discrete valuation, acting on its tree.
- Bass, Hyman. "Covering theory for graphs of groups." *Journal of Pure and Applied Algebra* 89 (1993), 3–47. [doi:10.1016/0022-4049(93)90085-8](https://doi.org/10.1016/0022-4049(93)90085-8). Graphs of groups as covering spaces: the tree is the universal cover of the graph of groups.
- Ihara, Yasutaka. "On discrete subgroups of the two by two projective linear group over p-adic fields." *Journal of the Mathematical Society of Japan* 18 (1966), 219–235. [doi:10.2969/jmsj/01830219](https://doi.org/10.2969/jmsj/01830219). Torsion-free discrete subgroups of $`\mathrm{PSL}(2)`$ over a p-adic field with compact quotient are free.
