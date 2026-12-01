# Homotopy pushouts: why gluing two points along a circle should give a sphere, and Quillen adjunctions that carry such answers across

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Homotopy pushouts

---

## General Overview

Take a circle and two single points. Send the whole circle to the first point, and also to the second. Then glue: the **pushout** puts the two points side by side and fuses whatever the circle says is "the same" ([Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md)). The circle says the two points are the same point. So the answer is one point.

Now change the inputs a little. A disc (a filled-in circle) can be shrunk to its centre, so up to deformation a disc *is* a point. Swap each point for a disc and send the circle to each disc's rim. Gluing two discs along their rims gives a sphere: a beach ball made of a northern cap and a southern cap. A sphere is not a point. It encloses a hollow, and homology (a count of holes in each dimension) sees it: its group in dimension 2 is $`\mathbb{Z}`$, the whole numbers, where a point has 0.

So the ordinary pushout gave two different answers to two inputs that are the same up to deformation. That is a defect. Homotopy theory studies shapes only up to deformation, so it needs a gluing that never does this. That gluing is the **homotopy pushout**. Its recipe: before gluing, replace each map by an equivalent one that is a clean inclusion with room around it, such as the rim going into a disc. Then glue as usual.

The second idea is how to move such answers between worlds. Shapes can be built from simplices, as in [Simplicial sets](07-simplicial-sets-and-nerves.md), or as spaces. A **Quillen adjunction** is a pair of functors between two such worlds that carries the gluing recipe across intact. Geometric realisation and the singular simplicial set are the main example. They let the 3 corners, 3 edges and 2 triangles below stand in for the round sphere.

**Ordinary gluing can change its answer when a piece is swapped for an equivalent one; gluing after replacing one map by a cofibration, an inclusion with room to deform, never does, and Quillen adjunctions carry that safe gluing between model categories.**

**What kind of fact this is:** definitions (homotopy pushout, Quillen adjunction, Quillen equivalence) and theorems. The failure of the ordinary pushout is proved by the example. That the homotopy pushout does not depend on the replacement is proved for homology in a fold, and stated in general with its source, Hovey's cube lemma. That geometric realisation and the singular simplicial set form a Quillen equivalence is a theorem stated with its source, Quillen (1967) and Hovey (Chapter 3). The code computes homology exactly on small models; it illustrates the general theorems and does not prove them.

### The picture: one diagram, two gluings

```mermaid
flowchart LR
    subgraph ordinary["ordinary pushout"]
        P1["point"] --> R1["one point<br/>H2 = 0"]
        C1["circle S1"] --> P1
        C1 --> P2["point"]
        P2 --> R1
    end
    subgraph homotopy["homotopy pushout"]
        D1["disc D<br/>(rim glued in)"] --> R2["sphere S2<br/>H2 = Z"]
        C2["circle S1"] -->|"cofibration"| D1
        C2 -->|"cofibration"| D2["disc D"]
        D2 --> R2
    end
    ordinary -. "each corner swapped for an equivalent one" .- homotopy
```

Schematic. The left gluing crushes the circle and loses the hollow. The right one first replaces each map "circle to point" by "circle to disc", which is equivalent, then glues. Only the right-hand answer survives every such swap.

---

## The formula

Some words first, each from [Model categories](09-model-categories.md), in one line each:

- A **weak equivalence**, written $`\simeq`$ here, is a map that counts as "the same shape". (Model categories marks it with $`\sim`$ over the arrow and keeps $`\simeq`$ for homotopy between maps.) For spaces: a map that matches all homotopy groups (the groups of loops, and of spheres, up to deformation). The disc squeezed to its centre, $`D \to \ast`$, is one.
- A **cofibration**, written $`\rightarrowtail`$, is an inclusion with room around it. For spaces: gluing on cells one by one, as in [CW complexes](../../17-Topology/04-Homotopy/07-cw-complexes-and-gluing-cells.md). The rim $`S^1 \rightarrowtail D`$ glues on one 2-dimensional cell.
- A **span** is a diagram $`A \leftarrow S \rightarrow B`$: two maps out of a shared piece S. Its pushout $`A +_S B`$ is A and B side by side, with each point of S fusing its two images.

The homotopy pushout, written $`A +^h_S B`$, is the ordinary pushout after one replacement:

```math
A +^h_S B \;=\; A' +_S B, \qquad \text{where } S \rightarrowtail A' \xrightarrow{\;\simeq\;} A \text{ factors the map } S \to A
```

**Read it aloud:** to glue A and B along S up to deformation, first trade A for an equivalent A' into which S goes as a clean inclusion, then glue A' and B the ordinary way.

On the example, with $`\ast`$ for a point, $`D`$ the disc and $`S^2`$ the sphere:

```math
\ast +_{S^1} \ast = \ast, \qquad \ast +^h_{S^1} \ast \;=\; D +_{S^1} \ast \;=\; S^2 \;=\; D +_{S^1} D, \qquad H_2(\ast) = 0 \;\text{ but }\; H_2(S^2) = \mathbb{Z}
```

**Read it aloud:** gluing two points along a circle the ordinary way gives a point; replacing one point by a disc first gives the disc with its rim crushed, a sphere, and replacing both gives two discs on one rim, the same sphere, whose second homology is the whole numbers.

The second formula moves gluings between model categories. An adjunction $`F \dashv G`$ pairs a functor F from one model category M to another, N, with a functor G back, so that maps $`FX \to Y`$ match maps $`X \to GY`$ one for one ([Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md)). It is a **Quillen adjunction** when

```math
F \text{ keeps cofibrations and trivial cofibrations} \iff G \text{ keeps fibrations and trivial fibrations}
```

**Read it aloud:** the left functor keeps clean inclusions clean, which happens exactly when the right functor keeps the dual kind of map, the fibrations (maps along which paths and their deformations can be lifted); a "trivial" one is also a weak equivalence.

It is a **Quillen equivalence** when, for every cofibrant X (one whose map from the empty object is a cofibration) and fibrant Y (dually), a map $`FX \to Y`$ is a weak equivalence exactly when its partner $`X \to GY`$ is. The main example is $`\lvert - \rvert \dashv \mathrm{Sing}`$ between simplicial sets and spaces.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`S^1`$, $`D`$ or $`\Delta^2`$, $`S^2`$, $`\ast`$ | circle, disc (the solid triangle, nerve of 0 < 1 < 2), sphere, point | 3 corners and 3 edges; plus 1 triangle; 2 triangles on one rim | a circle of more edges: the same homology |
| $`A \leftarrow S \rightarrow B`$ | a span: a shared piece S mapped into A and B | point, circle, point | — |
| $`A +_S B`$ | the ordinary pushout: glue A and B along S | one point | — |
| $`S \rightarrowtail A'`$ | a cofibration: an inclusion with room, here gluing on cells | the rim into the disc | — |
| $`\simeq`$ | a weak equivalence: same shape up to deformation | disc to point | — |
| $`A +^h_S B`$ | the homotopy pushout | the sphere | — |
| $`\Sigma X`$ | the suspension: $`\ast +^h_X \ast`$, X with a cone above and below | $`\Sigma S^1 = S^2`$ | $`\Sigma S^n = S^{n+1}`$ |
| $`H_n`$, $`H(D, S^1)`$, $`\mathbb{Z}`$, $`\mathbb{Z}/2`$, $`\cong`$ | homology in dimension n; relative homology, D with its rim crushed; the whole numbers; the integers mod 2; "is isomorphic to" | $`H_2(S^2) = \mathbb{Z}`$ | a new hollow adds a $`\mathbb{Z}`$ |
| $`f`$, $`i`$, $`p`$; M, N | maps: f any map to be replaced, i one tested for lifting against p; M, N two model categories | $`S^1 \to \ast`$; simplicial sets and spaces | — |
| $`\chi`$ | Euler characteristic: corners minus edges plus triangles | 3 − 3 + 2 = 2 | — |
| $`F \dashv G`$, $`\mathbf{L}F`$, $`\mathbf{R}G`$ | an adjunction; its derived functors, F after a cofibrant replacement and G after a fibrant one | realisation and Sing | — |
| $`\lvert X \rvert`$, $`\mathrm{Sing}\, Y`$ | geometric realisation: a space with one cell per nondegenerate simplex; the singular set: all maps of simplices into a space Y | the 3, 3, 2 cells become a round sphere | — |
| $`\mathrm{colim}`$, $`\mathrm{hocolim}`$ | the colimit of a diagram; its homotopy version | pushout of the span | — |

### When it holds

- **The replacement must be a weak equivalence.** Swap the circle-to-point map for the circle into a cylinder, which is a cofibration but not equivalent to a point. Gluing two cylinders end to end gives a longer cylinder, with no hollow and one loop: the wrong answer.
- **One leg is enough, if every object is cofibrant.** Replacing only one map gives $`D +_{S^1} \ast`$, the disc with its rim crushed, which is again a sphere. In spaces and simplicial sets every object of interest is cofibrant. In a general model category, both pieces must first be made cofibrant.
- **The inputs are only known up to equivalence.** The homotopy pushout is unique up to weak equivalence, not up to equality. The 3, 3, 2 model and a round sphere are different spaces with the same answer.
- **A Quillen adjunction needs the lifting condition, not just an adjunction.** Every adjunction keeps colimits on the left. A Quillen one also keeps cofibrations, so it is guaranteed to keep homotopy pushouts; for other adjunctions nothing guarantees it.

---

## Why it works

### Step 0: gluing reads the exact maps, so give them room first

The ordinary pushout fuses points exactly where the maps say. Crushing the circle to a point leaves no trace of the circle. A disc remembers the circle as its rim, with the inside as a buffer, so gluing two discs keeps a hollow where the circle was.

The fix is general. Never glue along a map that crushes; first factor it as a clean inclusion followed by a weak equivalence. Every model category guarantees this factorisation ([Model categories](09-model-categories.md) states it as an axiom).

### Step 1: the ordinary pushout breaks under an equivalence

Compare two spans. The first is $`\ast \leftarrow S^1 \rightarrow \ast`$. The second is $`D \leftarrow S^1 \rightarrow D`$. Squeezing each disc to its centre maps the second span to the first, and each corner map ($`D \to \ast`$, the circle to itself, $`D \to \ast`$) is a weak equivalence.

The pushouts are $`S^2`$ and $`\ast`$. The induced map $`S^2 \to \ast`$ is not a weak equivalence, because $`H_2(S^2) = \mathbb{Z}`$ and $`H_2(\ast) = 0`$. So the pushout is not a functor "up to deformation". That is the proof, by example.

### Step 2: build the replacement by gluing on a cell

The map $`S^1 \to \ast`$ factors as

```math
S^1 \rightarrowtail D \xrightarrow{\;\simeq\;} \ast
```

The first map glues one 2-cell along the circle, so it is a cofibration. The second squeezes the disc to its centre, a weak equivalence. For any map $`f: S \to A`$ of CW complexes the **mapping cylinder** gives such a factorisation: S at one end of a cylinder, glued to A at the other ([Cofibrations](../../17-Topology/04-Homotopy/11-cofibrations-mapping-cylinders-and-mapping-cones.md)). For the map to a point, the mapping cylinder is the cone on S, and the cone on a circle is the disc.

### Step 3: gluing along cofibrations does not see the swap

**The gluing lemma.** Take a map between two spans, $`A \leftarrow S \rightarrow B`$ to $`A' \leftarrow S' \rightarrow B'`$. Suppose each corner map is a weak equivalence, every object is cofibrant, and in each span one leg is a cofibration. Then the induced map of pushouts is a weak equivalence. Hovey calls this the cube lemma.

So the replaced pushout does not depend on which replacement was chosen. Any two replacements map to a common third, and the lemma makes all the maps between their pushouts equivalences.

<details>
<summary>Detailed proof: the gluing lemma for homology, by exact sequences and the five lemma</summary>

Work with CW complexes, where a cofibration is the inclusion of a subcomplex, and with homology in place of weak equivalence. Let S be a subcomplex of A, glue A to B along a cellular map from S, and call the result X. Do the same for the primed span, giving X'.

Gluing leaves the cells of A outside S untouched. So crushing B in X gives the same space as crushing S in A, and excision ([Mayer-Vietoris and exact sequences](../../17-Topology/05-Homology/06-mayer-vietoris-and-long-exact-sequences.md) proves it for subcomplexes) gives $`H_n(X, B) \cong H_n(A, S)`$.

Each pair has its long exact sequence, for example:

$`\displaystyle \cdots \to H_n(S) \to H_n(A) \to H_n(A, S) \to H_{n-1}(S) \to H_{n-1}(A) \to \cdots`$

The map of spans maps each sequence to its primed copy, and every square commutes. The five lemma says: if the four outer maps in a commuting ladder of exact rows are isomorphisms, so is the middle one.

- In the sequence of $`(A, S)`$, the maps on $`H(S)`$ and $`H(A)`$ are isomorphisms, so the map on $`H_n(A, S)`$ is one.
- By excision, so is the map on $`H_n(X, B)`$.
- In the sequence of $`(X, B)`$, the maps on $`H(B)`$ and $`H(X, B)`$ are isomorphisms, so the map on $`H_n(X)`$ is one.

The ordinary pushout $`\ast +_{S^1} \ast`$ escapes this argument: the circle is not a subcomplex of a point, so there is no pair $`(A, S)`$ to excise. That is where Step 1's counterexample lives.

For weak equivalences in place of homology isomorphisms, the general statement and its proof are Hovey, Section 5.2.

</details>

### Step 4: compute the sphere's hollow

With both maps replaced, the pushout is two discs on one rim. Mayer-Vietoris finishes it. The discs have no homology above dimension 0, so the connecting map gives

```math
H_2(S^2) \;\cong\; H_1(S^1) \;=\; \mathbb{Z}
```

The hollow of the sphere is the loop of the circle, moved up one dimension. [Homology of spheres, and degree](../../17-Topology/05-Homology/07-homology-of-spheres-and-degree.md) proves the same answer another way.

The code also writes the hollow down. The north triangle and the south triangle (tagged N and S in the code) have the same rim, $`(1,2) - (0,2) + (0,1)`$. So north minus south has boundary 0: a 2-cycle (a sum of triangles with no rim left over). Nothing 3-dimensional exists to fill it, so it is not a boundary, and it generates $`H_2 = \mathbb{Z}`$.

The same recipe with a point at both ends is the suspension: $`\ast +^h_X \ast = \Sigma X`$. Its homology is that of X, one step up. The checks run it for $`S^0`$ (two points), $`S^1`$ and $`S^2`$ and get $`S^1`$, $`S^2`$ and $`S^3`$.

### Step 5: a homotopy pushout is a derived colimit

A pushout is the colimit of a span. Taking colimits is a functor from span-shaped diagrams to the model category, left adjoint to the functor that sends an object to the constant span. It is also the left Kan extension along the map from the span's shape to a single point ([Kan extensions](../07-Category%20Theory%20in%20Outline/12-kan-extensions.md)).

Spans form a model category of their own. With the structure that Dwyer and Spalinski use, a span is cofibrant when S is cofibrant and both legs are cofibrations, and colim is then a left Quillen functor (the left half of a Quillen adjunction). The **homotopy colimit** is its left derived functor: replace the diagram by a cofibrant one, then take the colimit. The homotopy pushout is the case of a span, and the replacement of Step 2 is that cofibrant replacement.

Dually, a **homotopy pullback** replaces one map by a fibration before taking the pullback. The pullback of $`\ast \to S^1 \leftarrow \ast`$ (both maps to one point) is a point. The homotopy pullback replaces one map by the real line wound round the circle. The result is the fibre of that winding map over the point: a copy of the integers, one point per winding number, as counted in [The circle's fundamental group is the integers](../../17-Topology/04-Homotopy/04-fundamental-group-of-the-circle.md).

### Step 6: Quillen adjunctions carry the recipe across

Take an adjunction $`F \dashv G`$ between model categories M and N. The two conditions in the formula are equivalent because of how lifting works. A lifting square of $`Fi`$ against p in N matches, through the adjunction, a lifting square of i against $`Gp`$ in M, and lifts match lifts. Cofibrations are exactly the maps that lift against trivial fibrations, and so on, so F keeps one kind exactly when G keeps the other.

<details>
<summary>Detailed proof: F keeps cofibrations exactly when G keeps trivial fibrations</summary>

Let $`i: A \to B`$ be a map in M and $`p: X \to Y`$ a map in N. A commuting square from $`Fi`$ to p is a pair of maps $`FA \to X`$ and $`FB \to Y`$ that agree. The adjunction turns each into its partner, $`A \to GX`$ and $`B \to GY`$. Because the matching respects composition, the partners form a commuting square from i to $`Gp`$.

A diagonal $`FB \to X`$ that solves the first square has a partner $`B \to GX`$ that solves the second, and back again. So $`Fi`$ lifts against p exactly when i lifts against $`Gp`$.

In a model category, the cofibrations are exactly the maps that lift against every trivial fibration. Suppose G keeps trivial fibrations, and let i be a cofibration. For each trivial fibration p in N, $`Gp`$ is a trivial fibration, so i lifts against it, so $`Fi`$ lifts against p. So $`Fi`$ is a cofibration. The converse and the other pair run the same way. This is Hovey, Lemma 1.3.4.

</details>

Three consequences follow, each stated with Hovey, Chapter 1, as the source:

- **F keeps homotopy pushouts.** F is a left adjoint, so it keeps pushouts. It keeps cofibrations and cofibrant objects, so a span ready for safe gluing stays ready.
- **The derived functors are adjoint.** $`\mathbf{L}F`$ (replace by a cofibrant object, then apply F) is left adjoint to $`\mathbf{R}G`$ (replace by a fibrant one, then apply G) on the homotopy categories, where weak equivalences are made invertible.
- **A Quillen equivalence makes the two homotopy theories the same.** Then $`\mathbf{L}F`$ and $`\mathbf{R}G`$ are inverse equivalences of homotopy categories.

The main example is geometric realisation $`\lvert - \rvert`$, which builds a space with one cell for each nondegenerate simplex, and its right adjoint $`\mathrm{Sing}`$. $`\mathrm{Sing}\, Y`$ has one n-simplex for each continuous map from the solid n-simplex into Y ([Kan complexes](08-kan-complexes-and-geometric-realisation.md)). Realisation keeps cofibrations, because a one-to-one map of simplicial sets realises to a cell inclusion. It keeps weak equivalences too, since in simplicial sets those are defined as the maps whose realisation is one. Quillen proved in 1967 that the pair is a Quillen equivalence.

That is why the code may compute in simplicial sets. $`\mathrm{Sing}(S^2)`$ has uncountably many simplices. The glued simplicial set has 3, 3 and 2 nondegenerate ones, and realisation carries its homotopy pushout to the round one.

---

## Worked numbers, by hand

The house example supplies the pieces. The nerve of 0 < 1 < 2 is the solid triangle $`\Delta^2`$, a disc. It has 3, 6 and 10 simplices in dimensions 0, 1 and 2, degenerate ones included. Its rim, the circle, has 3, 6 and 9.

| Step | Arithmetic | Value |
| --- | --- | --- |
| circle: corners, edges | the rim of the triangle | 3, 3 |
| disc: corners, edges, triangles | the rim plus one triangle | 3, 3, 1 |
| ordinary pushout $`\ast +_{S^1} \ast`$ | everything fused to one corner | 1 point, $`H_2 = 0`$ |
| homotopy pushout, nondegenerate cells | 3 + 3 − 3, 3 + 3 − 3, 1 + 1 − 0 | 3, 3, 2 |
| all simplices, level by level | 3 + 3 − 3, 6 + 6 − 6, 10 + 10 − 9 | 3, 6, 11 |
| Euler characteristic | 3 − 3 + 2 | 2 |
| homology rank by rank, Smith normal form | $`H_0`$, $`H_1`$, $`H_2`$ | 1, 0, 1 |
| rank of $`H_2`$, Euler road | 2 − 1 + 0: χ, less one connected piece, plus rank $`H_1`$, the circle's 1 piece less 1 | 1 |
| the hollow | $`H_2(S^2) \cong H_1(S^1)`$ | **$`\mathbb{Z}`$, against 0 for the ordinary pushout** |

Two inputs that are the same up to deformation glue to a point one way and to a sphere the other. Only the sphere is the answer that survives every swap of a piece for an equivalent one.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Glue without replacing: $`\ast +_{S^1} \ast`$ | one point: $`H = \mathbb{Z}`$, no $`H_2`$, $`\chi = 1`$ | the circle was crushed, so its loop left no trace |
| Replace by a cofibration that is not an equivalence: the circle into a cylinder | a long cylinder: $`H = \mathbb{Z}, \mathbb{Z}, 0`$, $`\chi = 0`$ | the cylinder is not a point, so the input changed |
| Count degenerate simplices in $`\chi`$ | 3 − 6 + 11 = 8 | degenerate simplices are not cells; only the 3, 3, 2 count |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code stores each space as a finite list of simplices, each a tuple of corners with a tag, so two triangles may share one rim. It computes homology over the integers with a Smith normal form written out: row and column moves that make the boundary matrix diagonal. It takes four roads to the sphere's answer. Smith normal form gives every homology group. The Euler characteristic gives the rank of $`H_2`$ without it: 2 from the cell counts, less 1 for one connected piece (found by walking along edges), plus the rank of $`H_1`$, which Mayer-Vietoris equates with the circle's pieces less 1, here 0. Mayer-Vietoris itself (reduced homology of the glued space equals that of the shared piece one step up) is checked on the sphere and on three suspensions. An explicit 2-cycle shows the hollow directly. A separate count of the nerve of 0 < 1 < 2, with its degenerate simplices, checks the cells 3, 3, 2. Relative homology $`H(D, S^1)`$ stands in for the disc with its rim crushed.

### Python

```python
# Homotopy pushouts -- the check behind the card.  Nothing is imported.
# A space is a finite list of simplices: a tuple of vertices plus a tag, so two
# triangles may share one rim.  Homology is computed over the integers by Smith
# normal form, written out.  Other roads: the Euler characteristic with the pieces
# counted, Mayer-Vietoris, and an explicit cycle; the nerve of 0 < 1 < 2, counted
# with its degenerate simplices, checks the cells.
E = ""

def face(K, s, i):                          # face i: drop vertex i, keep the tag if that face has it
    sub = s[0][:i] + s[0][i + 1:]
    return (sub, s[1]) if (sub, s[1]) in K else (sub, E)

def cells(K, d, sub=()):                    # the d-dimensional simplices not in sub
    return sorted(s for s in K if len(s[0]) == d + 1 and s not in sub)

def bd(K, d, sub=()):                       # boundary matrix C_d -> C_(d-1), relative to sub
    rows, cols = cells(K, d - 1, sub), cells(K, d, sub)
    idx = {s: r for r, s in enumerate(rows)}
    M = [[0] * len(cols) for _ in rows]
    for c, s in enumerate(cols):
        for i in range(d + 1):
            f = face(K, s, i)
            if f in idx:
                M[idx[f]][c] += (-1) ** i
    return M

def divisors(M):                            # Smith normal form: the nonzero diagonal, made positive
    A, out = [r[:] for r in M if any(r)], []
    while A and A[0]:
        p = [(abs(x), r, c) for r, row in enumerate(A) for c, x in enumerate(row) if x]
        if not p:
            break
        _, r, c = min(p)
        A[0], A[r] = A[r], A[0]
        for row in A:
            row[0], row[c] = row[c], row[0]
        for r in range(1, len(A)):
            q = A[r][0] // A[0][0]
            A[r] = [x - q * y for x, y in zip(A[r], A[0])]
        for c in range(1, len(A[0])):
            q = A[0][c] // A[0][0]
            for row in A:
                row[c] -= q * row[0]
        if any(row[0] for row in A[1:]) or any(A[0][1:]):
            continue
        bad = [r for r in range(1, len(A)) if any(x % A[0][0] for x in A[r][1:])]
        if bad:
            A[0] = [x + y for x, y in zip(A[0], A[bad[0]])]
            continue
        out.append(abs(A[0][0]))
        A = [row[1:] for row in A[1:]]
    return out

def homology(K, sub=()):                    # list of (rank, torsion) for d = 0 .. top
    top = max(len(s[0]) for s in K) - 1
    dv = [divisors(bd(K, d, sub)) if d > 0 else [] for d in range(top + 2)]
    return [(len(cells(K, d, sub)) - len(dv[d]) - len(dv[d + 1]), [t for t in dv[d + 1] if t > 1])
            for d in range(top + 1)]

def show(H):
    return ", ".join(" + ".join(["Z"] * b + [f"Z/{t}" for t in tor]) or "0" for b, tor in H)

def counts(K):
    return [len(cells(K, d)) for d in range(max(len(s[0]) for s in K))]

def euler(c):
    return sum((-1) ** d * x for d, x in enumerate(c))

def pieces(K):                              # connected pieces: each corner takes the least label along edges
    lab = {s[0][0]: s[0][0] for s in K if len(s[0]) == 1}
    for _ in lab:
        for (a, b), t in [s for s in K if len(s[0]) == 2]:
            lab[a] = lab[b] = min(lab[a], lab[b])
    return sum(1 for v in lab if lab[v] == v)

def all_faces(v, tag=E):                    # a simplex with all its faces; only the top one tagged
    return {(tuple(x for k, x in enumerate(v) if m >> k & 1), tag if m == 2 ** len(v) - 1 else E)
            for m in range(1, 2 ** len(v))}

def sphere(n):                              # boundary of the simplex on n + 2 vertices
    return set().union(*(all_faces(tuple(x for x in range(n + 2) if x != k)) for k in range(n + 2)))

def cone(K, a):                             # join every simplex to a new last vertex a
    return K | {((a,), E)} | {(s[0] + (a,), E) for s in K}

S1 = sphere(1)
DN, DS = S1 | {((0, 1, 2), "N")}, S1 | {((0, 1, 2), "S")}
S2 = DN | DS                                # the pushout of D <- S1 -> D: union along the shared rim
PT = {((0,), E)}
print(f"circle S1, the rim of the nerve's triangle: cells {counts(S1)}; H = {show(homology(S1))}")
print(f"disc D: cells {counts(DN)}; H = {show(homology(DN))}; point: H = {show(homology(PT))}")
print(f"ordinary pushout point <- S1 -> point: cells {counts(PT)}; H = {show(homology(PT))}; Euler {euler(counts(PT))}")
print(f"homotopy pushout D <- S1 -> D: cells {counts(S2)}; H = {show(homology(S2))}")
c, H = counts(S2), homology(S2)
r2 = euler(c) - pieces(S2) + pieces(S1) - 1  # rank H_2 = chi - rank H_0 + rank H_1; H_1 by Mayer-Vietoris
print(f"  Euler road: from cells {euler(c)}, pieces {pieces(S2)}, rank H_1 by Mayer-Vietoris {pieces(S1) - 1}, so rank H_2 = {r2}")
def bvec(s):                                # the boundary of one triangle, as signed edges
    return {face(S2, s, i)[0]: (-1) ** i for i in range(3)}
bN, bS = bvec(((0, 1, 2), "N")), bvec(((0, 1, 2), "S"))
z = [bN.get(e[0], 0) - bS.get(e[0], 0) for e in cells(S2, 1)]
print(f"  boundary of each triangle: (1, 2) - (0, 2) + (0, 1); boundary of N - S: {z}")
HR = homology(DN, S1)
print(f"one leg replaced, H(D, S1), the disc with its rim crushed: {show(HR)}")
CY = [(0, 1, 3), (1, 3, 4), (1, 2, 4), (2, 4, 5), (0, 2, 5), (0, 3, 5)]
TU = set().union(*(all_faces(t) for t in CY))
TU2 = TU | set().union(*(all_faces(tuple(sorted(x + 3 if x > 2 else x for x in t))) for t in CY))
HC = homology(TU2)
print(f"wrong replacement, S1 -> cylinder, glued twice: cells {counts(TU2)}; H = {show(HC)}; "
      f"Euler {euler(counts(TU2))}")
susp = []
for n in range(3):
    X = cone(sphere(n), 100) | cone(sphere(n), 101)
    hS, hX = homology(sphere(n)), homology(X)
    rS = [b - (d == 0) for d, (b, _) in enumerate(hS)]
    rX = [b - (d == 0) for d, (b, _) in enumerate(hX)]
    susp.append(rX == [0] + rS)
    print(f"point <- S{n} -> point, homotopy pushout: cells {counts(X)}; H = {show(hX)}; "
          f"reduced H(X) is reduced H(S{n}) one step up: {'yes' if susp[-1] else 'no'}")
def mono(k):                                # order-preserving maps [k] -> [2], as tuples
    return [(a,) for a in range(3)] if k == 0 else [t + (b,) for t in mono(k - 1) for b in range(t[-1], 3)]
tot = [len(mono(k)) for k in range(3)]
rim = [sum(1 for t in mono(k) if len(set(t)) < 3) for k in range(3)]
push = [2 * a - b for a, b in zip(tot, rim)]                # |A| + |B| - |S|, level by level
nd = [2 * sum(1 for t in mono(k) if len(set(t)) == k + 1)
      - sum(1 for t in mono(k) if len(set(t)) == k + 1 < 3) for k in range(3)]
print(f"nerve of 0<1<2, all simplices {tot}; its rim {rim}; levelwise pushout {push}")
print(f"nondegenerate simplices of the pushout {nd}; Euler {euler(nd)}; "
      f"with degenerate ones counted {euler(push)}")
assert homology(DN) == homology(PT) + [(0, [])] * 2          # D -> point: same homology
assert H == [(1, []), (0, []), (1, [])] and r2 == H[2][0] and pieces(S2) == H[0][0]  # SNF against Euler
assert homology(PT)[0] == (1, []) and len(homology(PT)) == 1 and H[2][0] == 1     # 0 against Z
assert z == [0, 0, 0] and len(cells(S2, 3)) == 0 and H[2][0] >= 1                  # an explicit cycle
assert [b for b, _ in HR] == [0, 0, 1] == [b - (d == 0) for d, (b, _) in enumerate(H)]
assert [b for b, _ in HC] == [1, 1, 0] and all(susp)                               # Mayer-Vietoris
assert nd == counts(S2) and push == [3, 6, 11] and euler(push) == 8 != euler(nd)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
circle S1, the rim of the nerve's triangle: cells [3, 3]; H = Z, Z
disc D: cells [3, 3, 1]; H = Z, 0, 0; point: H = Z
ordinary pushout point <- S1 -> point: cells [1]; H = Z; Euler 1
homotopy pushout D <- S1 -> D: cells [3, 3, 2]; H = Z, 0, Z
  Euler road: from cells 2, pieces 1, rank H_1 by Mayer-Vietoris 0, so rank H_2 = 1
  boundary of each triangle: (1, 2) - (0, 2) + (0, 1); boundary of N - S: [0, 0, 0]
one leg replaced, H(D, S1), the disc with its rim crushed: 0, 0, Z
wrong replacement, S1 -> cylinder, glued twice: cells [9, 21, 12]; H = Z, Z, 0; Euler 0
point <- S0 -> point, homotopy pushout: cells [4, 4]; H = Z, Z; reduced H(X) is reduced H(S0) one step up: yes
point <- S1 -> point, homotopy pushout: cells [5, 9, 6]; H = Z, 0, Z; reduced H(X) is reduced H(S1) one step up: yes
point <- S2 -> point, homotopy pushout: cells [6, 14, 16, 8]; H = Z, 0, 0, Z; reduced H(X) is reduced H(S2) one step up: yes
nerve of 0<1<2, all simplices [3, 6, 10]; its rim [3, 6, 9]; levelwise pushout [3, 6, 11]
nondegenerate simplices of the pushout [3, 3, 2]; Euler 2; with degenerate ones counted 8
ALL CHECKS PASS
```

### Rust

```rust
// Homotopy pushouts -- the check behind the card.  std only, no crates.
// A space is a finite list of simplices: a tuple of vertices plus a tag, so two
// triangles may share one rim.  Homology is computed over the integers by Smith
// normal form, written out.  Other roads: the Euler characteristic with the pieces
// counted, Mayer-Vietoris, and an explicit cycle; the nerve of 0 < 1 < 2, counted
// with its degenerate simplices, checks the cells.
use std::collections::{BTreeMap, BTreeSet};
type S = (Vec<usize>, &'static str);
type K = BTreeSet<S>;
const E: &str = "";

fn face(k: &K, s: &S, i: usize) -> S { // face i: drop vertex i, keep the tag if that face has it
    let mut sub = s.0.clone();
    sub.remove(i);
    let t = (sub.clone(), s.1);
    if k.contains(&t) { t } else { (sub, E) }
}
fn cells(k: &K, d: usize, sub: &K) -> Vec<S> {
    k.iter().filter(|s| s.0.len() == d + 1 && !sub.contains(*s)).cloned().collect()
}
fn bd(k: &K, d: usize, sub: &K) -> Vec<Vec<i64>> { // boundary matrix C_d -> C_(d-1), relative to sub
    let (rows, cols) = (cells(k, d - 1, sub), cells(k, d, sub));
    let mut m = vec![vec![0i64; cols.len()]; rows.len()];
    for (c, s) in cols.iter().enumerate() {
        for i in 0..=d {
            if let Some(r) = rows.iter().position(|x| *x == face(k, s, i)) {
                m[r][c] += if i % 2 == 0 { 1 } else { -1 };
            }
        }
    }
    m
}
fn divisors(m: Vec<Vec<i64>>) -> Vec<i64> { // Smith normal form: the nonzero diagonal, made positive
    let mut a: Vec<Vec<i64>> = m.into_iter().filter(|r| r.iter().any(|&x| x != 0)).collect();
    let mut out = vec![];
    while !a.is_empty() && !a[0].is_empty() {
        let mut best: Option<(i64, usize, usize)> = None;
        for (r, row) in a.iter().enumerate() {
            for (c, &x) in row.iter().enumerate() {
                if x != 0 && best.map_or(true, |b| (x.abs(), r, c) < b) { best = Some((x.abs(), r, c)); }
            }
        }
        let Some((_, r, c)) = best else { break };
        a.swap(0, r);
        for row in a.iter_mut() { row.swap(0, c); }
        for r in 1..a.len() {
            let q = a[r][0].div_euclid(a[0][0]);
            for c in 0..a[0].len() { let y = a[0][c]; a[r][c] -= q * y; }
        }
        for c in 1..a[0].len() {
            let q = a[0][c].div_euclid(a[0][0]);
            for row in a.iter_mut() { let y = row[0]; row[c] -= q * y; }
        }
        if a[1..].iter().any(|row| row[0] != 0) || a[0][1..].iter().any(|&x| x != 0) { continue; }
        let p = a[0][0];
        if let Some(b) = (1..a.len()).find(|&r| a[r][1..].iter().any(|&x| x % p != 0)) {
            for c in 0..a[0].len() { let y = a[b][c]; a[0][c] += y; }
            continue;
        }
        out.push(p.abs());
        a = a[1..].iter().map(|row| row[1..].to_vec()).collect();
    }
    out
}
fn top(k: &K) -> usize { k.iter().map(|s| s.0.len()).max().unwrap() - 1 }
fn homology(k: &K, sub: &K) -> Vec<(i64, Vec<i64>)> {
    let t = top(k);
    let dv: Vec<Vec<i64>> = (0..t + 2).map(|d| if d > 0 { divisors(bd(k, d, sub)) } else { vec![] }).collect();
    (0..=t).map(|d| (cells(k, d, sub).len() as i64 - dv[d].len() as i64 - dv[d + 1].len() as i64,
        dv[d + 1].iter().cloned().filter(|&x| x > 1).collect())).collect()
}
fn show(h: &[(i64, Vec<i64>)]) -> String {
    h.iter().map(|(b, tor)| {
        let mut p: Vec<String> = (0..*b).map(|_| "Z".to_string()).collect();
        p.extend(tor.iter().map(|t| format!("Z/{}", t)));
        if p.is_empty() { "0".to_string() } else { p.join(" + ") }
    }).collect::<Vec<_>>().join(", ")
}
fn counts(k: &K) -> Vec<i64> { (0..=top(k)).map(|d| cells(k, d, &K::new()).len() as i64).collect() }
fn euler(c: &[i64]) -> i64 { c.iter().enumerate().map(|(d, x)| if d % 2 == 0 { *x } else { -*x }).sum() }
fn pieces(k: &K) -> i64 { // connected pieces: each corner takes the least label along edges
    let mut lab: BTreeMap<usize, usize> = k.iter().filter(|s| s.0.len() == 1).map(|s| (s.0[0], s.0[0])).collect();
    for _ in 0..lab.len() { for s in k.iter().filter(|s| s.0.len() == 2) { let m = lab[&s.0[0]].min(lab[&s.0[1]]); lab.insert(s.0[0], m); lab.insert(s.0[1], m); } }
    lab.iter().filter(|(v, l)| v == l).count() as i64
}
fn fmt(v: &[i64]) -> String { format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn all_faces(v: &[usize], tag: &'static str) -> K { // a simplex with all its faces; only the top one tagged
    let n = v.len();
    (1..1usize << n).map(|m| ((0..n).filter(|k| m >> k & 1 == 1).map(|k| v[k]).collect(),
        if m == (1 << n) - 1 { tag } else { E })).collect()
}
fn sphere(n: usize) -> K { // boundary of the simplex on n + 2 vertices
    (0..n + 2).flat_map(|k| all_faces(&(0..n + 2).filter(|&x| x != k).collect::<Vec<_>>(), E)).collect()
}
fn cone(k: &K, a: usize) -> K { // join every simplex to a new last vertex a
    let mut out = k.clone();
    out.insert((vec![a], E));
    for s in k { let mut v = s.0.clone(); v.push(a); out.insert((v, E)); }
    out
}
fn mono(k: usize) -> Vec<Vec<usize>> { // order-preserving maps [k] -> [2], as tuples
    if k == 0 { return (0..3).map(|a| vec![a]).collect(); }
    mono(k - 1).into_iter().flat_map(|t| { let l = t[t.len() - 1];
        (l..3).map(move |b| { let mut u = t.clone(); u.push(b); u }) }).collect()
}
fn distinct(t: &[usize]) -> usize { t.iter().collect::<BTreeSet<_>>().len() }
fn betti(h: &[(i64, Vec<i64>)]) -> Vec<i64> { h.iter().map(|x| x.0).collect() }

fn main() {
    let none = K::new();
    let s1 = sphere(1);
    let mut dn = s1.clone(); dn.insert((vec![0, 1, 2], "N"));
    let mut ds = s1.clone(); ds.insert((vec![0, 1, 2], "S"));
    let s2: K = dn.union(&ds).cloned().collect(); // the pushout of D <- S1 -> D
    let pt: K = [(vec![0], E)].into_iter().collect();
    println!("circle S1, the rim of the nerve's triangle: cells {}; H = {}", fmt(&counts(&s1)), show(&homology(&s1, &none)));
    println!("disc D: cells {}; H = {}; point: H = {}", fmt(&counts(&dn)), show(&homology(&dn, &none)), show(&homology(&pt, &none)));
    println!("ordinary pushout point <- S1 -> point: cells {}; H = {}; Euler {}", fmt(&counts(&pt)), show(&homology(&pt, &none)), euler(&counts(&pt)));
    let (c, h) = (counts(&s2), homology(&s2, &none));
    println!("homotopy pushout D <- S1 -> D: cells {}; H = {}", fmt(&c), show(&h));
    let r2 = euler(&c) - pieces(&s2) + pieces(&s1) - 1; // rank H_2 = chi - rank H_0 + rank H_1; H_1 by Mayer-Vietoris
    println!("  Euler road: from cells {}, pieces {}, rank H_1 by Mayer-Vietoris {}, so rank H_2 = {}", euler(&c), pieces(&s2), pieces(&s1) - 1, r2);
    let bvec = |s: S| -> BTreeMap<Vec<usize>, i64> {
        (0..3).map(|i| (face(&s2, &s, i).0, if i % 2 == 0 { 1 } else { -1 })).collect() };
    let (bn, bs) = (bvec((vec![0, 1, 2], "N")), bvec((vec![0, 1, 2], "S")));
    let z: Vec<i64> = cells(&s2, 1, &none).iter()
        .map(|e| bn.get(&e.0).copied().unwrap_or(0) - bs.get(&e.0).copied().unwrap_or(0)).collect();
    println!("  boundary of each triangle: (1, 2) - (0, 2) + (0, 1); boundary of N - S: {}", fmt(&z));
    let hr = homology(&dn, &s1);
    println!("one leg replaced, H(D, S1), the disc with its rim crushed: {}", show(&hr));
    let cy = [[0, 1, 3], [1, 3, 4], [1, 2, 4], [2, 4, 5], [0, 2, 5], [0, 3, 5]];
    let mut tu2 = K::new();
    for t in cy.iter() {
        tu2.extend(all_faces(t, E));
        let mut u: Vec<usize> = t.iter().map(|&x| if x > 2 { x + 3 } else { x }).collect();
        u.sort();
        tu2.extend(all_faces(&u, E));
    }
    let hc = homology(&tu2, &none);
    println!("wrong replacement, S1 -> cylinder, glued twice: cells {}; H = {}; Euler {}", fmt(&counts(&tu2)), show(&hc), euler(&counts(&tu2)));
    let mut susp = vec![];
    for n in 0..3 {
        let x: K = cone(&sphere(n), 100).union(&cone(&sphere(n), 101)).cloned().collect();
        let (hs, hx) = (homology(&sphere(n), &none), homology(&x, &none));
        let rs: Vec<i64> = hs.iter().enumerate().map(|(d, b)| b.0 - (d == 0) as i64).collect();
        let rx: Vec<i64> = hx.iter().enumerate().map(|(d, b)| b.0 - (d == 0) as i64).collect();
        let mut up = vec![0]; up.extend(rs);
        susp.push(rx == up);
        println!("point <- S{} -> point, homotopy pushout: cells {}; H = {}; reduced H(X) is reduced H(S{}) one step up: {}",
            n, fmt(&counts(&x)), show(&hx), n, if rx == up { "yes" } else { "no" });
    }
    let tot: Vec<i64> = (0..3).map(|k| mono(k).len() as i64).collect();
    let rim: Vec<i64> = (0..3).map(|k| mono(k).iter().filter(|t| distinct(t) < 3).count() as i64).collect();
    let push: Vec<i64> = tot.iter().zip(&rim).map(|(a, b)| 2 * a - b).collect(); // |A| + |B| - |S|
    let nd: Vec<i64> = (0..3).map(|k| {
        let f = mono(k).iter().filter(|t| distinct(t) == k + 1).count() as i64;
        2 * f - if k + 1 < 3 { f } else { 0 } }).collect();
    println!("nerve of 0<1<2, all simplices {}; its rim {}; levelwise pushout {}", fmt(&tot), fmt(&rim), fmt(&push));
    println!("nondegenerate simplices of the pushout {}; Euler {}; with degenerate ones counted {}", fmt(&nd), euler(&nd), euler(&push));
    let mut pt3 = homology(&pt, &none); pt3.extend(vec![(0, vec![]), (0, vec![])]);
    assert!(homology(&dn, &none) == pt3); // D -> point: same homology
    assert!(h == vec![(1, vec![]), (0, vec![]), (1, vec![])] && r2 == h[2].0 && pieces(&s2) == h[0].0); // Smith form against Euler
    assert!(homology(&pt, &none) == vec![(1, vec![])] && h[2].0 == 1); // 0 against Z
    assert!(z == vec![0, 0, 0] && cells(&s2, 3, &none).is_empty() && h[2].0 >= 1); // an explicit cycle
    let rh: Vec<i64> = h.iter().enumerate().map(|(d, b)| b.0 - (d == 0) as i64).collect();
    assert!(betti(&hr) == vec![0, 0, 1] && rh == vec![0, 0, 1]);
    assert!(betti(&hc) == vec![1, 1, 0] && susp.iter().all(|&b| b)); // Mayer-Vietoris
    assert!(nd == c && push == vec![3, 6, 11] && euler(&push) == 8 && euler(&push) != euler(&nd));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
circle S1, the rim of the nerve's triangle: cells [3, 3]; H = Z, Z
disc D: cells [3, 3, 1]; H = Z, 0, 0; point: H = Z
ordinary pushout point <- S1 -> point: cells [1]; H = Z; Euler 1
homotopy pushout D <- S1 -> D: cells [3, 3, 2]; H = Z, 0, Z
  Euler road: from cells 2, pieces 1, rank H_1 by Mayer-Vietoris 0, so rank H_2 = 1
  boundary of each triangle: (1, 2) - (0, 2) + (0, 1); boundary of N - S: [0, 0, 0]
one leg replaced, H(D, S1), the disc with its rim crushed: 0, 0, Z
wrong replacement, S1 -> cylinder, glued twice: cells [9, 21, 12]; H = Z, Z, 0; Euler 0
point <- S0 -> point, homotopy pushout: cells [4, 4]; H = Z, Z; reduced H(X) is reduced H(S0) one step up: yes
point <- S1 -> point, homotopy pushout: cells [5, 9, 6]; H = Z, 0, Z; reduced H(X) is reduced H(S1) one step up: yes
point <- S2 -> point, homotopy pushout: cells [6, 14, 16, 8]; H = Z, 0, 0, Z; reduced H(X) is reduced H(S2) one step up: yes
nerve of 0<1<2, all simplices [3, 6, 10]; its rim [3, 6, 9]; levelwise pushout [3, 6, 11]
nondegenerate simplices of the pushout [3, 3, 2]; Euler 2; with degenerate ones counted 8
ALL CHECKS PASS
```

### Lean

Lean proves the two Quillen conditions equivalent for every adjunction between model categories, and that the ordinary pushout of spaces is a point.

- Take an adjunction $`F \dashv G`$ between model categories. Then F keeps cofibrations and trivial cofibrations exactly when G keeps fibrations and trivial fibrations.
- Take any adjunction $`F \dashv G`$, a map i and a map p. Then $`Fi`$ lifts against p exactly when i lifts against $`Gp`$.
- Take the span $`\ast \leftarrow S^1 \rightarrow \ast`$ of spaces, with the circle as the unit circle in the plane. Then its ordinary pushout is a single point.
- The nerve of 0 < 1 < 2 has 3, 6 and 10 simplices in dimensions 0, 1 and 2. Its rim has 3, 6 and 9.
- The disc has 3 nondegenerate edges and 1 nondegenerate triangle.
- Lean also redoes the table's arithmetic: cells 3, 3, 2, Euler characteristic 2, or 8 with degenerate simplices counted.

Homology itself, including the sphere's $`H_2 = \mathbb{Z}`$ and the three suspensions, is left to the Python and Rust checks.

```lean
-- Homotopy pushouts: for an adjunction between model categories the left adjoint keeps cofibrations and trivial cofibrations exactly when its right adjoint keeps fibrations and trivial fibrations, lifts match lifts across any adjunction, and the ordinary pushout of point <- circle -> point in spaces is a point.
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.CategoryTheory.LiftingProperties.Adjunction
import Mathlib.Topology.Category.TopCat.Sphere
import Mathlib.Topology.Category.TopCat.Limits.Basic
import Mathlib.Data.Fintype.Pi

open CategoryTheory Limits HomotopicalAlgebra

universe v₁ v₂ u₁ u₂

/-- Quillen adjunction, the two equivalent conditions: for an adjunction `F ⊣ G` between model
categories, the left functor `F` keeps cofibrations and trivial cofibrations exactly when the
right functor `G` keeps fibrations and trivial fibrations. -/
theorem quillen_adjunction_left_iff_right
    {C : Type u₁} [Category.{v₁} C] [ModelCategory C]
    {D : Type u₂} [Category.{v₂} D] [ModelCategory D]
    {F : C ⥤ D} {G : D ⥤ C} (adj : F ⊣ G) :
    ((∀ ⦃A B : C⦄ (i : A ⟶ B), cofibrations C i → cofibrations D (F.map i)) ∧
      (∀ ⦃A B : C⦄ (i : A ⟶ B), trivialCofibrations C i → trivialCofibrations D (F.map i))) ↔
    ((∀ ⦃X Y : D⦄ (p : X ⟶ Y), fibrations D p → fibrations C (G.map p)) ∧
      (∀ ⦃X Y : D⦄ (p : X ⟶ Y), trivialFibrations D p → trivialFibrations C (G.map p))) := by
  constructor
  · rintro ⟨hc, htc⟩
    refine ⟨fun X Y p hp => ?_, fun X Y p hp => ?_⟩
    · rw [← trivialCofibrations_rlp] at hp ⊢
      intro A B i hi
      exact (adj.hasLiftingProperty_iff i p).1 (hp _ (htc i hi))
    · rw [← cofibrations_rlp] at hp ⊢
      intro A B i hi
      exact (adj.hasLiftingProperty_iff i p).1 (hp _ (hc i hi))
  · rintro ⟨hf, htf⟩
    refine ⟨fun A B i hi => ?_, fun A B i hi => ?_⟩
    · rw [← trivialFibrations_llp] at hi ⊢
      intro X Y p hp
      exact (adj.hasLiftingProperty_iff i p).2 (hi _ (htf p hp))
    · rw [← fibrations_llp] at hi ⊢
      intro X Y p hp
      exact (adj.hasLiftingProperty_iff i p).2 (hi _ (hf p hp))

/-- Across an adjunction `F ⊣ G`, a lifting square of `F i` against `p` matches a lifting
square of `i` against `G p`, and lifts match lifts: `F i` has the lifting property against `p`
exactly when `i` has it against `G p`. -/
theorem lifting_property_iff_across_adjunction
    {C : Type u₁} [Category.{v₁} C] {D : Type u₂} [Category.{v₂} D]
    {F : C ⥤ D} {G : D ⥤ C} (adj : F ⊣ G)
    {A B : C} {X Y : D} (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty (F.map i) p ↔ HasLiftingProperty i (G.map p) := by
  exact adj.hasLiftingProperty_iff i p

/-- The ordinary pushout of point <- circle -> point, in topological spaces, is a point:
gluing two points along a circle sent to each of them gives a terminal space. -/
theorem pushout_point_circle_point_is_point :
    Nonempty (IsTerminal (pushout (terminal.from (TopCat.sphere.{0} 1))
      (terminal.from (TopCat.sphere.{0} 1)))) := by
  have hx : (EuclideanSpace.single (0 : Fin 2) (1 : ℝ)) ∈
      Metric.sphere (0 : EuclideanSpace ℝ (Fin 2)) 1 := by
    simp
  let x0 : TopCat.sphere.{0} 1 := ULift.up ⟨_, hx⟩
  let s : ⊤_ TopCat.{0} ⟶ TopCat.sphere.{0} 1 := TopCat.ofHom (ContinuousMap.const _ x0)
  have : IsSplitEpi (terminal.from (TopCat.sphere.{0} 1)) :=
    IsSplitEpi.mk' ⟨s, terminal.hom_ext _ _⟩
  let hc := PushoutCocone.isColimitMkIdId (terminal.from (TopCat.sphere.{0} 1))
  exact ⟨IsTerminal.ofIso terminalIsTerminal
    (hc.coconePointUniqueUpToIso (colimit.isColimit _))⟩

-- The nerve of 0 < 1 < 2: its k-simplices are the order-preserving maps [k] → [2];
-- 3, 6 and 10 of them in dimensions 0, 1 and 2.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 => ∀ a b, a ≤ b → f a ≤ f b)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => ∀ a b, a ≤ b → f a ≤ f b)).card = 6 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => ∀ a b, a ≤ b → f a ≤ f b)).card = 10 := by
  decide

-- Its rim, the circle: the simplices that miss a vertex, 3, 6 and 9 of them.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 =>
    (∀ a b, a ≤ b → f a ≤ f b) ∧ ∃ c, ∀ a, f a ≠ c)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 =>
    (∀ a b, a ≤ b → f a ≤ f b) ∧ ∃ c, ∀ a, f a ≠ c)).card = 6 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 =>
    (∀ a b, a ≤ b → f a ≤ f b) ∧ ∃ c, ∀ a, f a ≠ c)).card = 9 := by
  decide

-- Nondegenerate simplices of the disc (strictly increasing maps): 3, 3 and 1.
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => ∀ a b, a < b → f a < f b)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => ∀ a b, a < b → f a < f b)).card = 1 := by
  decide

-- The homotopy pushout D +_{S¹} D, level by level: all simplices 3 + 3 − 3, 6 + 6 − 6,
-- 10 + 10 − 9; nondegenerate cells 3, 3, 1 + 1 = 2.
example : (3 + 3 - 3, 6 + 6 - 6, 10 + 10 - 9) = (3, 6, 11) := by norm_num
example : (3 + 3 - 3, 3 + 3 - 3, 1 + 1 - 0) = (3, 3, 2) := by norm_num

-- Euler characteristic: 3 − 3 + 2 = 2 from the cells; 3 − 6 + 11 = 8 if degenerate
-- simplices were wrongly counted; the ordinary pushout, one point, has 1.
example : (3 : ℤ) - 3 + 2 = 2 := by norm_num
example : (3 : ℤ) - 6 + 11 = 8 := by norm_num
-- Rank of H₂ by the Euler road: χ − (pieces) + rank H₁ = 2 − 1 + 0 = 1.
example : (2 : ℤ) - 1 + 0 = 1 := by norm_num

#print axioms quillen_adjunction_left_iff_right
#print axioms lifting_property_iff_across_adjunction
#print axioms pushout_point_circle_point_is_point
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'quillen_adjunction_left_iff_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'lifting_property_iff_across_adjunction' depends on axioms: [propext, Classical.choice, Quot.sound]
'pushout_point_circle_point_is_point' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: one more suspension.** Change `range(3)` to `range(4)` in the suspension loop. The circle's homology climbs once more: $`\ast +^h_{S^3} \ast`$ has cells 7, 20, 30, 25, 10 and $`H = \mathbb{Z}, 0, 0, 0, \mathbb{Z}`$, the 4-sphere. The run still passes.
> - **Guess first: glue a disc to itself.** Give the south triangle the tag `"N"`. The two triangles become one, the glued space is a single disc with cells 3, 3, 1 and $`H = \mathbb{Z}, 0, 0`$, and the second assert stops the run.
> - **Guess first: drop the signs.** Replace `(-1) ** i` in `bd` by `1`. The circle then reads $`\mathbb{Z}/2, 0`$: no loop, and a false 2-torsion in dimension 0. The first assert stops the run. Signs are what make a rim cancel round a loop.

---

## The usual mistake

> [!warning]
> **Gluing first and asking about shape afterwards.** The ordinary pushout depends on the exact maps, not on the shapes up to deformation. Two point-like discs glued along a circle make a sphere, two points make a point. Any computation that will be read up to homotopy (homology, homotopy groups, a derived tensor product) must replace one leg by a cofibration first. Here the difference is $`H_2 = \mathbb{Z}`$ against 0.
>
> - **Replacing by an inclusion that is not an equivalence.** The circle into a cylinder is a cofibration, but the cylinder is not a point. Two cylinders glued end to end give $`H = \mathbb{Z}, \mathbb{Z}, 0`$ instead of $`\mathbb{Z}, 0, \mathbb{Z}`$.
> - **Thinking both legs must be replaced.** When every object is cofibrant, one leg is enough: the disc with its rim crushed already has $`H_2 = \mathbb{Z}`$, the same as two discs.
> - **Calling every adjunction a Quillen adjunction.** Every left adjoint keeps pushouts. A left Quillen functor, which also keeps cofibrations and trivial cofibrations, is guaranteed to keep homotopy pushouts; for any other left adjoint that has to be checked.
> - **Counting degenerate simplices as cells.** The glued simplicial set has 11 simplices in dimension 2 but only 2 cells; counting all of them gives an Euler characteristic of 8, not 2.

---

## Where you meet it in real life

- **Building spaces from cells.** Attaching a cell along its rim is a homotopy pushout, because the rim of a disc is a cofibration. That is why [CW complexes](../../17-Topology/04-Homotopy/07-cw-complexes-and-gluing-cells.md) can be read up to deformation.
- **Mayer-Vietoris.** The long exact sequence is the homology of a homotopy pushout. It holds for two pieces meeting in a subcomplex because that union is already a homotopy pushout.
- **Topological data analysis.** The nerve theorem says a space covered by open pieces, whose nonempty overlaps of any number of pieces are all contractible, has the shape of the cover's nerve. It is a statement about a homotopy colimit, and it underlies how persistent homology reads shapes off point clouds.
- **Derived tensor products in algebra.** The pushout of commutative rings is the tensor product. Its derived version replaces one ring by a free resolution first, and the Tor groups record what the plain tensor product loses.
- **Homotopy type theory.** Pushouts there are homotopy pushouts by construction. The suspension of the circle, defined as such a pushout, is the 2-sphere.

> **Say it back**
> Gluing two points along a circle gives a point, but gluing two discs along their rims gives a sphere, though a disc is a point up to deformation. So the ordinary pushout is not homotopy invariant. The homotopy pushout first replaces one map by a cofibration followed by a weak equivalence, here the circle into the disc, then glues. The gluing lemma makes that answer independent of the choice: the sphere, with $`H_2 = \mathbb{Z}`$. A Quillen adjunction is an adjunction whose left side keeps cofibrations, so it carries homotopy pushouts across, and realisation with Sing is a Quillen equivalence between simplicial sets and spaces.

---

## What this builds on

- [Model categories](09-model-categories.md): weak equivalences, cofibrations, fibrations and the factorisation axiom that builds every replacement here.
- [Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md): the ordinary pushout as gluing, and the count (size of A) + (size of B) − (size of S), used level by level.
- [Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md): matching maps $`FX \to Y`$ with maps $`X \to GY`$, and why a left adjoint keeps pushouts.
- [Kan extensions](../07-Category%20Theory%20in%20Outline/12-kan-extensions.md): a colimit as a left Kan extension to a point; the homotopy colimit is its derived version.
- [CW complexes](../../17-Topology/04-Homotopy/07-cw-complexes-and-gluing-cells.md): gluing cells along their rims, the model of a cofibration in spaces.
- [Cofibrations](../../17-Topology/04-Homotopy/11-cofibrations-mapping-cylinders-and-mapping-cones.md): the mapping cylinder, which turns any map into a cofibration followed by a deformation.
- [Homology of spheres, and degree](../../17-Topology/05-Homology/07-homology-of-spheres-and-degree.md): $`H_2(S^2) = \mathbb{Z}`$, the number that tells the two gluings apart.
- [Mayer-Vietoris and exact sequences](../../17-Topology/05-Homology/06-mayer-vietoris-and-long-exact-sequences.md): the exact sequence behind the gluing lemma and the computation of the hollow.
- [Simplicial sets](07-simplicial-sets-and-nerves.md) and [Kan complexes](08-kan-complexes-and-geometric-realisation.md): the nerve of 0 < 1 < 2, geometric realisation and the singular simplicial set.

## Where this goes next

- [Quasi-categories](11-quasi-categories.md), the next card: simplicial sets with horn fillers in the middle, where homotopy colimits become plain colimits and no replacement is needed.
- [Stable infinity-categories in outline](12-stable-infinity-categories-in-outline.md): settings where homotopy pushouts and homotopy pullbacks are the same squares, so gluing and cutting become one operation.

The question this card leaves open: a model category fixes the replacements by hand, so is there a setting where gluing is homotopy invariant from the start?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Quillen, Daniel G. *Homotopical Algebra*. Lecture Notes in Mathematics 43. Springer, 1967. [doi:10.1007/BFb0097438](https://doi.org/10.1007/BFb0097438). Model categories, derived functors of adjoint pairs, and the equivalence of simplicial sets and spaces.
- Dwyer, W. G., and J. Spalinski. "Homotopy Theories and Model Categories." In *Handbook of Algebraic Topology*, edited by I. M. James, 73–126. Elsevier, 1995. [doi:10.1016/B978-044481779-2/50003-1](https://doi.org/10.1016/B978-044481779-2/50003-1). Sections 9 and 10: Quillen functors, and homotopy pushouts as derived functors of the pushout.
- Hovey, Mark. *Model Categories*. Mathematical Surveys and Monographs 63. American Mathematical Society, 1999. [doi:10.1090/surv/063](https://doi.org/10.1090/surv/063). Chapter 1: Quillen adjunctions and equivalences; Chapter 3: realisation and Sing; Section 5.2: the cube lemma.
- Riehl, Emily. *Categorical Homotopy Theory*. Cambridge University Press, 2014. [doi:10.1017/CBO9781107261457](https://doi.org/10.1017/CBO9781107261457). Homotopy colimits as derived functors of colimits.
